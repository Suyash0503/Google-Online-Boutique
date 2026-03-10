import networkx as nx
import matplotlib.pyplot as plt
import numpy as np
import csv

def create_microservices_graph():
    G = nx.DiGraph()

    services = [
        'frontend',
        'cartservice',
        'productcatalogservice',
        'currencyservice',
        'paymentservice',
        'shippingservice',
        'emailservice',
        'checkoutservice',
        'recommendationservice',
        'adservice',
        'redis-cart'
    ]

    G.add_nodes_from(services)

    edges = [
        ('frontend', 'cartservice'),
        ('frontend', 'productcatalogservice'),
        ('frontend', 'currencyservice'),
        ('frontend', 'checkoutservice'),
        ('frontend', 'recommendationservice'),
        ('frontend', 'adservice'),
        ('frontend', 'shippingservice'),

        ('cartservice', 'redis-cart'),

        ('checkoutservice', 'cartservice'),
        ('checkoutservice', 'productcatalogservice'),
        ('checkoutservice', 'currencyservice'),
        ('checkoutservice', 'paymentservice'),
        ('checkoutservice', 'shippingservice'),
        ('checkoutservice', 'emailservice'),

        ('recommendationservice', 'productcatalogservice'),

        ('shippingservice', 'currencyservice'),
    ]

    G.add_edges_from(edges)
    return G

def comprehensive_analysis(G):
    betweenness = nx.betweenness_centrality(G, normalized=True)
    in_degree = dict(G.in_degree())
    out_degree = dict(G.out_degree())

    n = len(G.nodes())
    in_degree_centrality = {node: deg/(n-1) for node, deg in in_degree.items()}
    out_degree_centrality = {node: deg/(n-1) for node, deg in out_degree.items()}

    pagerank = nx.pagerank(G)

    try:
        closeness = nx.closeness_centrality(G)
    except Exception:
        closeness = {node: 0 for node in G.nodes()}

    return {
        'betweenness': betweenness,
        'in_degree': in_degree,
        'out_degree': out_degree,
        'in_degree_centrality': in_degree_centrality,
        'out_degree_centrality': out_degree_centrality,
        'pagerank': pagerank,
        'closeness': closeness
    }

def print_comprehensive_report(G, metrics):
    print("\n" + "="*100)
    print("COMPREHENSIVE NETWORK ANALYSIS")
    print("="*100)

    print("\n{:<25} {:>10} {:>12} {:>12} {:>12} {:>12}".format(
        "Service", "Between.", "In-Degree", "Out-Degree", "PageRank", "Closeness"))
    print("-"*100)

    for service in sorted(G.nodes()):
        print("{:<25} {:>10.4f} {:>12d} {:>12d} {:>12.4f} {:>12.4f}".format(
            service,
            metrics['betweenness'][service],
            metrics['in_degree'][service],
            metrics['out_degree'][service],
            metrics['pagerank'][service],
            metrics['closeness'][service]
        ))

def create_multi_metric_visualization(G, metrics):
    fig, axes = plt.subplots(2, 2, figsize=(20, 16))
    fig.suptitle('Microservices Architecture - Multi-Metric Analysis',
                 fontsize=20, fontweight='bold', y=0.995)

    pos = nx.spring_layout(G, k=3, iterations=50, seed=42)

    ax = axes[0, 0]
    betweenness_sizes = [5000 * (1 + metrics['betweenness'][node] * 10) for node in G.nodes()]
    betweenness_colors = [metrics['betweenness'][node] for node in G.nodes()]
    nx.draw_networkx_nodes(G, pos, node_size=betweenness_sizes,
                           node_color=betweenness_colors, cmap='YlOrRd',
                           alpha=0.9, ax=ax)
    nx.draw_networkx_labels(G, pos, font_size=8, font_weight='bold', ax=ax)
    nx.draw_networkx_edges(G, pos, edge_color='gray', arrows=True,
                           arrowsize=10, width=1.5, alpha=0.5, ax=ax)
    ax.set_title('Betweenness Centrality')
    ax.axis('off')

    ax = axes[0, 1]
    in_degree_sizes = [1000 * (1 + metrics['in_degree'][node]) for node in G.nodes()]
    in_degree_colors = [metrics['in_degree'][node] for node in G.nodes()]
    nx.draw_networkx_nodes(G, pos, node_size=in_degree_sizes,
                           node_color=in_degree_colors, cmap='Blues',
                           alpha=0.9, ax=ax)
    nx.draw_networkx_labels(G, pos, font_size=8, font_weight='bold', ax=ax)
    nx.draw_networkx_edges(G, pos, edge_color='gray', arrows=True,
                           arrowsize=10, width=1.5, alpha=0.5, ax=ax)
    ax.set_title('In-Degree')
    ax.axis('off')

    ax = axes[1, 0]
    out_degree_sizes = [1000 * (1 + metrics['out_degree'][node]) for node in G.nodes()]
    out_degree_colors = [metrics['out_degree'][node] for node in G.nodes()]
    nx.draw_networkx_nodes(G, pos, node_size=out_degree_sizes,
                           node_color=out_degree_colors, cmap='Greens',
                           alpha=0.9, ax=ax)
    nx.draw_networkx_labels(G, pos, font_size=8, font_weight='bold', ax=ax)
    nx.draw_networkx_edges(G, pos, edge_color='gray', arrows=True,
                           arrowsize=10, width=1.5, alpha=0.5, ax=ax)
    ax.set_title('Out-Degree')
    ax.axis('off')

    ax = axes[1, 1]
    pagerank_sizes = [20000 * metrics['pagerank'][node] for node in G.nodes()]
    pagerank_colors = [metrics['pagerank'][node] for node in G.nodes()]
    nx.draw_networkx_nodes(G, pos, node_size=pagerank_sizes,
                           node_color=pagerank_colors, cmap='Purples',
                           alpha=0.9, ax=ax)
    nx.draw_networkx_labels(G, pos, font_size=8, font_weight='bold', ax=ax)
    nx.draw_networkx_edges(G, pos, edge_color='gray', arrows=True,
                           arrowsize=10, width=1.5, alpha=0.5, ax=ax)
    ax.set_title('PageRank')
    ax.axis('off')

    plt.tight_layout()
    return plt

def main():
    print("\nBuilding graph...")
    G = create_microservices_graph()
    print(f"Graph created: {G.number_of_nodes()} services, {G.number_of_edges()} edges")

    print("Calculating metrics...")
    metrics = comprehensive_analysis(G)

    print_comprehensive_report(G, metrics)

    print("\nCreating visualization...")
    plot_obj = create_multi_metric_visualization(G, metrics)

    viz_file = 'microservices_comprehensive_analysis.png'
    plot_obj.savefig(viz_file, dpi=300, bbox_inches='tight', facecolor='white')
    print(f"Visualization saved: {viz_file}")

    csv_file = 'comprehensive_metrics.csv'
    with open(csv_file, 'w', newline='') as f:
        writer = csv.writer(f)
        writer.writerow(['Service', 'Betweenness', 'In_Degree', 'Out_Degree', 'PageRank', 'Closeness'])

        for service in G.nodes():
            writer.writerow([
                service,
                f"{metrics['betweenness'][service]:.6f}",
                metrics['in_degree'][service],
                metrics['out_degree'][service],
                f"{metrics['pagerank'][service]:.6f}",
                f"{metrics['closeness'][service]:.6f}"
            ])

    print(f"CSV report saved: {csv_file}")

    plt.show()

if __name__ == "__main__":
    main()