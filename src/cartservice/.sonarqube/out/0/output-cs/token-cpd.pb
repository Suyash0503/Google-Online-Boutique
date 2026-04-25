«b
SC:\Users\suyas\microservices-demo\src\cartservice\src\cartstore\AlloyDBCartStore.cs
	namespace 	
cartservice
 
. 
	cartstore 
{ 
public 

class 
AlloyDBCartStore !
:" #

ICartStore$ .
{ 
private 
readonly 
string 
	tableName  )
;) *
private 
readonly 
string 
connectionString  0
;0 1
public 
AlloyDBCartStore 
(  
IConfiguration  .
configuration/ <
)< =
{ 	&
SecretManagerServiceClient!! &
client!!' -
=!!. /&
SecretManagerServiceClient!!0 J
.!!J K
Create!!K Q
(!!Q R
)!!R S
;!!S T
var"" 
	projectId"" 
="" 
configuration"" )
["") *
$str""* 6
]""6 7
;""7 8
var## 
secretId## 
=## 
configuration## (
[##( )
$str##) >
]##> ?
;##? @
SecretVersionName$$ 
secretVersionName$$ /
=$$0 1
new$$2 5
SecretVersionName$$6 G
($$G H
	projectId$$H Q
,$$Q R
secretId$$S [
,$$[ \
$str$$] e
)$$e f
;$$f g'
AccessSecretVersionResponse&& '
result&&( .
=&&/ 0
client&&1 7
.&&7 8
AccessSecretVersion&&8 K
(&&K L
secretVersionName&&L ]
)&&] ^
;&&^ _
string(( 
alloyDBPassword(( "
=((# $
result((% +
.((+ ,
Payload((, 3
.((3 4
Data((4 8
.((8 9
ToStringUtf8((9 E
(((E F
)((F G
.((G H
TrimEnd((H O
(((O P
$char((P T
,((T U
$char((V Z
)((Z [
;(([ \
string,, 
alloyDBUser,, 
=,,  
$str,,! +
;,,+ ,
string-- 
databaseName-- 
=--  !
configuration--" /
[--/ 0
$str--0 G
]--G H
;--H I
string00 
primaryIPAddress00 #
=00$ %
configuration00& 3
[003 4
$str004 H
]00H I
;00I J
connectionString11 
=11 
$str11 &
+110 1
primaryIPAddress22 /
+220 1
$str33 +
+330 1
alloyDBUser44 *
+440 1
$str55 +
+550 1
alloyDBPassword66 .
+660 1
$str77 +
+770 1
databaseName88 +
;88+ ,
	tableName:: 
=:: 
configuration:: %
[::% &
$str::& :
]::: ;
;::; <
};; 	
public>> 

async>> 
Task>> 
AddItemAsync>> "
(>>" #
string>># )
userId>>* 0
,>>0 1
string>>2 8
	productId>>9 B
,>>B C
int>>D G
quantity>>H P
)>>P Q
{?? 
Console@@ 
.@@ 
	WriteLine@@ 
(@@ 
$"@@ 
$str@@ -
{@@- .
userId@@. 4
}@@4 5
$str@@5 <
"@@< =
)@@= >
;@@> ?
tryAA 
{BB 	
awaitCC 
usingCC 
varCC 

dataSourceCC &
=CC' (
NpgsqlDataSourceCC) 9
.CC9 :
CreateCC: @
(CC@ A
connectionStringCCA Q
)CCQ R
;CCR S
varEE 
fetchCmdEE 
=EE 
$"EE 
$strEE 2
{EE2 3
	tableNameEE3 <
}EE< =
$strEE= L
{EEL M
userIdEEM S
}EES T
$strEET e
{EEe f
	productIdEEf o
}EEo p
$strEEp q
"EEq r
;EEr s
varFF 
currentQuantityFF 
=FF  !
$numFF" #
;FF# $
varGG 
cmdReadGG 
=GG 

dataSourceGG $
.GG$ %
CreateCommandGG% 2
(GG2 3
fetchCmdGG3 ;
)GG; <
;GG< =
awaitHH 
usingHH 
(HH 
varHH 
readerHH #
=HH$ %
awaitHH& +
cmdReadHH, 3
.HH3 4
ExecuteReaderAsyncHH4 F
(HHF G
)HHG H
)HHH I
{II 
whileJJ 
(JJ 
awaitJJ 
readerJJ #
.JJ# $
	ReadAsyncJJ$ -
(JJ- .
)JJ. /
)JJ/ 0
currentQuantityKK #
+=KK$ &
readerKK' -
.KK- .
GetInt32KK. 6
(KK6 7
$numKK7 8
)KK8 9
;KK9 :
}LL 
varNN 
totalQuantityNN 
=NN 
quantityNN  (
+NN) *
currentQuantityNN+ :
;NN: ;
varQQ 
	insertCmdQQ 
=QQ 
$@"QQ 
$strQR 
{RR 
	tableNameRR &
}RR& '
$strRS' 
{SS 
userIdSS  
}SS  !
$strSS! %
{SS% &
	productIdSS& /
}SS/ 0
$strSS0 3
{SS3 4
totalQuantitySS4 A
}SSA B
$strSUB )
{UU) *
totalQuantityUU* 7
}UU7 8
$strUV8 
"VV 
;VV 
awaitXX 
usingXX 
(XX 
varXX 
	cmdInsertXX &
=XX' (

dataSourceXX) 3
.XX3 4
CreateCommandXX4 A
(XXA B
	insertCmdXXB K
)XXK L
)XXL M
{YY 
awaitZZ 
TaskZZ 
.ZZ 
RunZZ 
(ZZ 
(ZZ  
)ZZ  !
=>ZZ" $
{[[ 
return\\ 
	cmdInsert\\ $
.\\$ % 
ExecuteNonQueryAsync\\% 9
(\\9 :
)\\: ;
;\\; <
}]] 
)]] 
;]] 
}^^ 
}__ 	
catch`` 
(`` 
	Exception`` 
ex`` 
)`` 
{aa 	
throwbb 
newbb 
RpcExceptionbb "
(bb" #
newcc 
Statuscc 
(cc 

StatusCodecc %
.cc% &
FailedPreconditioncc& 8
,cc8 9
$"cc: <
$strcc< t
{cct u
exccu w
}ccw x
"ccx y
)ccy z
)ccz {
;cc{ |
}dd 	
}ee 
publichh 
asynchh 
Taskhh 
<hh 
Hipstershophh %
.hh% &
Carthh& *
>hh* +
GetCartAsynchh, 8
(hh8 9
stringhh9 ?
userIdhh@ F
)hhF G
{ii 	
Consolejj 
.jj 
	WriteLinejj 
(jj 
$"jj  
$strjj  ?
{jj? @
userIdjj@ F
}jjF G
"jjG H
)jjH I
;jjI J
Hipstershopkk 
.kk 
Cartkk 
cartkk !
=kk" #
newkk$ '
(kk' (
)kk( )
;kk) *
cartll 
.ll 
UserIdll 
=ll 
userIdll  
;ll  !
trymm 
{nn 
awaitoo 
usingoo 
varoo 

dataSourceoo  *
=oo+ ,
NpgsqlDataSourceoo- =
.oo= >
Createoo> D
(ooD E
connectionStringooE U
)ooU V
;ooV W
varqq 
cartFetchCmdqq  
=qq! "
$"qq# %
$strqq% E
{qqE F
	tableNameqqF O
}qqO P
$strqqP a
{qqa b
userIdqqb h
}qqh i
$strqqi j
"qqj k
;qqk l
varrr 
cmdrr 
=rr 

dataSourcerr $
.rr$ %
CreateCommandrr% 2
(rr2 3
cartFetchCmdrr3 ?
)rr? @
;rr@ A
awaitss 
usingss 
(ss 
varss  
readerss! '
=ss( )
awaitss* /
cmdss0 3
.ss3 4
ExecuteReaderAsyncss4 F
(ssF G
)ssG H
)ssH I
{tt 
whileuu 
(uu 
awaituu  
readeruu! '
.uu' (
	ReadAsyncuu( 1
(uu1 2
)uu2 3
)uu3 4
{vv 
Hipstershopww #
.ww# $
CartItemww$ ,
itemww- 1
=ww2 3
newww4 7
(ww7 8
)ww8 9
{xx 
	ProductIdyy %
=yy& '
readeryy( .
.yy. /
	GetStringyy/ 8
(yy8 9
$numyy9 :
)yy: ;
,yy; <
Quantityzz $
=zz% &
readerzz' -
.zz- .
GetInt32zz. 6
(zz6 7
$numzz7 8
)zz8 9
}{{ 
;{{ 
cart|| 
.|| 
Items|| "
.||" #
Add||# &
(||& '
item||' +
)||+ ,
;||, -
}}} 
}~~ 
await 
Task 
. 
Run 
( 
(  
)  !
=>" $
{
ÄÄ 
return
ÅÅ 
cart
ÅÅ 
;
ÅÅ  
}
ÇÇ 
)
ÇÇ 
;
ÇÇ 
}
ÉÉ 
catch
ÑÑ 
(
ÑÑ 
	Exception
ÑÑ 
ex
ÑÑ 
)
ÑÑ  
{
ÖÖ 
throw
ÜÜ 
new
ÜÜ 
RpcException
ÜÜ &
(
ÜÜ& '
new
áá 
Status
áá 
(
áá 

StatusCode
áá )
.
áá) * 
FailedPrecondition
áá* <
,
áá< =
$"
áá> @
$str
áá@ x
{
ááx y
ex
ááy {
}
áá{ |
"
áá| }
)
áá} ~
)
áá~ 
;áá Ä
}
àà 
return
ââ 
cart
ââ 
;
ââ 
}
ää 	
public
çç 
async
çç 
Task
çç 
EmptyCartAsync
çç (
(
çç( )
string
çç) /
userId
çç0 6
)
çç6 7
{
éé 	
Console
èè 
.
èè 
	WriteLine
èè 
(
èè 
$"
èè  
$str
èè  A
{
èèA B
userId
èèB H
}
èèH I
"
èèI J
)
èèJ K
;
èèK L
try
ëë 
{
íí 
await
ìì 
using
ìì 
var
ìì 

dataSource
ìì  *
=
ìì+ ,
NpgsqlDataSource
ìì- =
.
ìì= >
Create
ìì> D
(
ììD E
connectionString
ììE U
)
ììU V
;
ììV W
var
îî 
	deleteCmd
îî 
=
îî 
$"
îî  "
$str
îî" .
{
îî. /
	tableName
îî/ 8
}
îî8 9
$str
îî9 J
{
îîJ K
userId
îîK Q
}
îîQ R
$str
îîR S
"
îîS T
;
îîT U
await
ïï 
using
ïï 
(
ïï 
var
ïï  
cmd
ïï! $
=
ïï% &

dataSource
ïï' 1
.
ïï1 2
CreateCommand
ïï2 ?
(
ïï? @
	deleteCmd
ïï@ I
)
ïïI J
)
ïïJ K
{
ññ 
await
óó 
Task
óó 
.
óó 
Run
óó "
(
óó" #
(
óó# $
)
óó$ %
=>
óó& (
{
òò 
return
ôô 
cmd
ôô "
.
ôô" #"
ExecuteNonQueryAsync
ôô# 7
(
ôô7 8
)
ôô8 9
;
ôô9 :
}
öö 
)
öö 
;
öö 
}
õõ 
}
úú 
catch
ùù 
(
ùù 
	Exception
ùù 
ex
ùù 
)
ùù  
{
ûû 
throw
üü 
new
üü 
RpcException
üü &
(
üü& '
new
†† 
Status
†† 
(
†† 

StatusCode
†† )
.
††) * 
FailedPrecondition
††* <
,
††< =
$"
††> @
$str
††@ x
{
††x y
ex
††y {
}
††{ |
"
††| }
)
††} ~
)
††~ 
;†† Ä
}
°° 
}
¢¢ 	
public
§§ 
bool
§§ 
Ping
§§ 
(
§§ 
)
§§ 
{
•• 	
try
¶¶ 
{
ßß 
return
®® 
true
®® 
;
®® 
}
©© 
catch
™™ 
(
™™ 
	Exception
™™ 
)
™™ 
{
´´ 
return
¨¨ 
false
¨¨ 
;
¨¨ 
}
≠≠ 
}
ÆÆ 	
}
ØØ 
}∞∞ º
MC:\Users\suyas\microservices-demo\src\cartservice\src\cartstore\ICartStore.cs
	namespace 	
cartservice
 
. 
	cartstore 
{ 
public 

	interface 

ICartStore 
{ 
Task 
AddItemAsync 
( 
string  
userId! '
,' (
string) /
	productId0 9
,9 :
int; >
quantity? G
)G H
;H I
Task 
EmptyCartAsync 
( 
string "
userId# )
)) *
;* +
Task 
< 
Hipstershop 
. 
Cart 
> 
GetCartAsync +
(+ ,
string, 2
userId3 9
)9 :
;: ;
bool 
Ping 
( 
) 
; 
} 
} ¿<
QC:\Users\suyas\microservices-demo\src\cartservice\src\cartstore\RedisCartStore.cs
	namespace 	
cartservice
 
. 
	cartstore 
{ 
public 

class 
RedisCartStore 
:  !

ICartStore" ,
{ 
private 
readonly 
IDistributedCache *
_cache+ 1
;1 2
public 
RedisCartStore 
( 
IDistributedCache /
cache0 5
)5 6
{ 	
_cache 
= 
cache 
; 
} 	
public!! 
async!! 
Task!! 
AddItemAsync!! &
(!!& '
string!!' -
userId!!. 4
,!!4 5
string!!6 <
	productId!!= F
,!!F G
int!!H K
quantity!!L T
)!!T U
{"" 	
Console## 
.## 
	WriteLine## 
(## 
$"##  
$str##  @
{##@ A
userId##A G
}##G H
$str##H T
{##T U
	productId##U ^
}##^ _
$str##_ j
{##j k
quantity##k s
}##s t
"##t u
)##u v
;##v w
try%% 
{&& 
Hipstershop'' 
.'' 
Cart''  
cart''! %
;''% &
var(( 
value(( 
=(( 
await(( !
_cache((" (
.((( )
GetAsync(() 1
(((1 2
userId((2 8
)((8 9
;((9 :
if)) 
()) 
value)) 
==)) 
null)) !
)))! "
{** 
cart++ 
=++ 
new++ 
Hipstershop++ *
.++* +
Cart+++ /
(++/ 0
)++0 1
;++1 2
cart,, 
.,, 
UserId,, 
=,,  !
userId,," (
;,,( )
cart-- 
.-- 
Items-- 
.-- 
Add-- "
(--" #
new--# &
Hipstershop--' 2
.--2 3
CartItem--3 ;
{--< =
	ProductId--> G
=--H I
	productId--J S
,--S T
Quantity--U ]
=--^ _
quantity--` h
}--i j
)--j k
;--k l
}.. 
else// 
{00 
cart11 
=11 
Hipstershop11 &
.11& '
Cart11' +
.11+ ,
Parser11, 2
.112 3
	ParseFrom113 <
(11< =
value11= B
)11B C
;11C D
var22 
existingItem22 $
=22% &
cart22' +
.22+ ,
Items22, 1
.221 2
SingleOrDefault222 A
(22A B
i22B C
=>22D F
i22G H
.22H I
	ProductId22I R
==22S U
	productId22V _
)22_ `
;22` a
if33 
(33 
existingItem33 $
==33% '
null33( ,
)33, -
{44 
cart55 
.55 
Items55 "
.55" #
Add55# &
(55& '
new55' *
Hipstershop55+ 6
.556 7
CartItem557 ?
{55@ A
	ProductId55B K
=55L M
	productId55N W
,55W X
Quantity55Y a
=55b c
quantity55d l
}55m n
)55n o
;55o p
}66 
else77 
{88 
existingItem99 $
.99$ %
Quantity99% -
+=99. 0
quantity991 9
;999 :
}:: 
};; 
await<< 
_cache<< 
.<< 
SetAsync<< %
(<<% &
userId<<& ,
,<<, -
cart<<. 2
.<<2 3
ToByteArray<<3 >
(<<> ?
)<<? @
)<<@ A
;<<A B
}== 
catch>> 
(>> 
	Exception>> 
ex>> 
)>>  
{?? 
throw@@ 
new@@ 
RpcException@@ &
(@@& '
new@@' *
Status@@+ 1
(@@1 2

StatusCode@@2 <
.@@< =
FailedPrecondition@@= O
,@@O P
$"@@Q S
$str@@S n
{@@n o
ex@@o q
}@@q r
"@@r s
)@@s t
)@@t u
;@@u v
}AA 
}BB 	
publicDD 
asyncDD 
TaskDD 
EmptyCartAsyncDD (
(DD( )
stringDD) /
userIdDD0 6
)DD6 7
{EE 	
ConsoleFF 
.FF 
	WriteLineFF 
(FF 
$"FF  
$strFF  B
{FFB C
userIdFFC I
}FFI J
"FFJ K
)FFK L
;FFL M
tryHH 
{II 
varJJ 
cartJJ 
=JJ 
newJJ 
HipstershopJJ *
.JJ* +
CartJJ+ /
(JJ/ 0
)JJ0 1
;JJ1 2
awaitKK 
_cacheKK 
.KK 
SetAsyncKK %
(KK% &
userIdKK& ,
,KK, -
cartKK. 2
.KK2 3
ToByteArrayKK3 >
(KK> ?
)KK? @
)KK@ A
;KKA B
}LL 
catchMM 
(MM 
	ExceptionMM 
exMM 
)MM  
{NN 
throwOO 
newOO 
RpcExceptionOO &
(OO& '
newOO' *
StatusOO+ 1
(OO1 2

StatusCodeOO2 <
.OO< =
FailedPreconditionOO= O
,OOO P
$"OOQ S
$strOOS n
{OOn o
exOOo q
}OOq r
"OOr s
)OOs t
)OOt u
;OOu v
}PP 
}QQ 	
publicSS 
asyncSS 
TaskSS 
<SS 
HipstershopSS %
.SS% &
CartSS& *
>SS* +
GetCartAsyncSS, 8
(SS8 9
stringSS9 ?
userIdSS@ F
)SSF G
{TT 	
ConsoleUU 
.UU 
	WriteLineUU 
(UU 
$"UU  
$strUU  @
{UU@ A
userIdUUA G
}UUG H
"UUH I
)UUI J
;UUJ K
tryWW 
{XX 
varZZ 
valueZZ 
=ZZ 
awaitZZ !
_cacheZZ" (
.ZZ( )
GetAsyncZZ) 1
(ZZ1 2
userIdZZ2 8
)ZZ8 9
;ZZ9 :
if\\ 
(\\ 
value\\ 
!=\\ 
null\\ !
)\\! "
{]] 
return^^ 
Hipstershop^^ &
.^^& '
Cart^^' +
.^^+ ,
Parser^^, 2
.^^2 3
	ParseFrom^^3 <
(^^< =
value^^= B
)^^B C
;^^C D
}__ 
returnbb 
newbb 
Hipstershopbb &
.bb& '
Cartbb' +
(bb+ ,
)bb, -
;bb- .
}cc 
catchdd 
(dd 
	Exceptiondd 
exdd 
)dd  
{ee 
throwff 
newff 
RpcExceptionff &
(ff& '
newff' *
Statusff+ 1
(ff1 2

StatusCodeff2 <
.ff< =
FailedPreconditionff= O
,ffO P
$"ffQ S
$strffS n
{ffn o
exffo q
}ffq r
"ffr s
)ffs t
)fft u
;ffu v
}gg 
}hh 	
publicjj 
booljj 
Pingjj 
(jj 
)jj 
{kk 	
tryll 
{mm 
returnnn 
truenn 
;nn 
}oo 
catchpp 
(pp 
	Exceptionpp 
)pp 
{qq 
returnrr 
falserr 
;rr 
}ss 
}tt 	
}uu 
}vv íy
SC:\Users\suyas\microservices-demo\src\cartservice\src\cartstore\SpannerCartStore.cs
	namespace 	
cartservice
 
. 
	cartstore 
{ 
public 

class 
SpannerCartStore !
:" #

ICartStore$ .
{ 
private 
static 
readonly 
string  &
	TableName' 0
=1 2
$str3 >
;> ?
private 
static 
readonly 
string  &
DefaultInstanceName' :
=; <
$str= M
;M N
private 
static 
readonly 
string  &
DefaultDatabaseName' :
=; <
$str= D
;D E
private 
readonly 
string 
databaseString  .
;. /
public 
SpannerCartStore 
(  
IConfiguration  .
configuration/ <
)< =
{ 	
string   
spannerProjectId   #
=  $ %
configuration  & 3
[  3 4
$str  4 E
]  E F
;  F G
string!! 
spannerInstanceId!! $
=!!% &
configuration!!' 4
[!!4 5
$str!!5 G
]!!G H
;!!H I
string"" 
spannerDatabaseId"" $
=""% &
configuration""' 4
[""4 5
$str""5 G
]""G H
;""H I
string## #
spannerConnectionString## *
=##+ ,
configuration##- :
[##: ;
$str##; V
]##V W
;##W X*
SpannerConnectionStringBuilder$$ *
builder$$+ 2
=$$3 4
new$$5 8
($$8 9
)$$9 :
;$$: ;
if%% 
(%% 
!%% 
string%% 
.%% 
IsNullOrEmpty%% %
(%%% &#
spannerConnectionString%%& =
)%%= >
)%%> ?
{%%@ A
builder&& 
.&& 

DataSource&& "
=&&# $#
spannerConnectionString&&% <
;&&< =
databaseString'' 
=''  
builder''! (
.''( )
ToString'') 1
(''1 2
)''2 3
;''3 4
Console(( 
.(( 
	WriteLine(( !
(((! "
$"((" $
$str(($ @
{((@ A
databaseString((A O
}((O P
"((P Q
)((Q R
;((R S
return)) 
;)) 
}** 
if++ 
(++ 
string++ 
.++ 
IsNullOrEmpty++ $
(++$ %
spannerInstanceId++% 6
)++6 7
)++7 8
spannerInstanceId,, !
=,," #
DefaultInstanceName,,$ 7
;,,7 8
if-- 
(-- 
string-- 
.-- 
IsNullOrEmpty-- $
(--$ %
spannerDatabaseId--% 6
)--6 7
)--7 8
spannerDatabaseId.. !
=.." #
DefaultDatabaseName..$ 7
;..7 8
builder// 
.// 

DataSource// 
=//  
$"00 
$str00 
{00 
spannerProjectId00 ,
}00, -
$str00- 8
{008 9
spannerInstanceId009 J
}00J K
$str00K V
{00V W
spannerDatabaseId00W h
}00h i
"00i j
;00j k
databaseString11 
=11 
builder11 $
.11$ %
ToString11% -
(11- .
)11. /
;11/ 0
Console22 
.22 
	WriteLine22 
(22 
$"22  
$str22  B
{22B C
databaseString22C Q
}22Q R
$str22R S
"22S T
)22T U
;22U V
}33 	
public66 
async66 
Task66 
AddItemAsync66 &
(66& '
string66' -
userId66. 4
,664 5
string666 <
	productId66= F
,66F G
int66H K
quantity66L T
)66T U
{77 	
Console88 
.88 
	WriteLine88 
(88 
$"88  
$str88  1
{881 2
userId882 8
}888 9
$str889 @
"88@ A
)88A B
;88B C
try99 
{:: 
using;; 
SpannerConnection;; '
spannerConnection;;( 9
=;;: ;
new;;< ?
(;;? @
databaseString;;@ N
);;N O
;;;O P
await<< 
spannerConnection<< '
.<<' (,
 RunWithRetriableTransactionAsync<<( H
(<<H I
async<<I N
transaction<<O Z
=><<[ ]
{== 
int>> 
currentQuantity>> '
=>>( )
$num>>* +
;>>+ ,
var?? 
quantityLookup?? &
=??' (
spannerConnection??) :
.??: ;
CreateSelectCommand??; N
(??N O
$"@@ 
$str@@ (
{@@( )
	TableName@@) 2
}@@2 3
$str@@3 e
"@@e f
,@@f g
newAA &
SpannerParameterCollectionAA 6
{BB 
{CC 
$strCC &
,CC& '
SpannerDbTypeCC( 5
.CC5 6
StringCC6 <
}CC= >
,CC> ?
{DD 
$strDD )
,DD) *
SpannerDbTypeDD+ 8
.DD8 9
StringDD9 ?
}DD@ A
}EE 
)EE 
;EE 
quantityLookupFF "
.FF" #

ParametersFF# -
[FF- .
$strFF. 6
]FF6 7
.FF7 8
ValueFF8 =
=FF> ?
userIdFF@ F
;FFF G
quantityLookupGG "
.GG" #

ParametersGG# -
[GG- .
$strGG. 9
]GG9 :
.GG: ;
ValueGG; @
=GGA B
	productIdGGC L
;GGL M
quantityLookupHH "
.HH" #
TransactionHH# .
=HH/ 0
transactionHH1 <
;HH< =
usingII 
(II 
varII 
readerII %
=II& '
awaitII( -
quantityLookupII. <
.II< =
ExecuteReaderAsyncII= O
(IIO P
)IIP Q
)IIQ R
{JJ 
whileKK 
(KK 
awaitKK $
readerKK% +
.KK+ ,
	ReadAsyncKK, 5
(KK5 6
)KK6 7
)KK7 8
{KK9 :
currentQuantityLL +
+=LL, .
readerLL/ 5
.LL5 6
GetFieldValueLL6 C
<LLC D
intLLD G
>LLG H
(LLH I
$strLLI S
)LLS T
;LLT U
}MM 
}NN 
varPP 
cmdPP 
=PP 
spannerConnectionPP /
.PP/ 0'
CreateInsertOrUpdateCommandPP0 K
(PPK L
	TableNamePPL U
,PPU V
newQQ &
SpannerParameterCollectionQQ 6
{RR 
{SS 
$strSS &
,SS& '
SpannerDbTypeSS( 5
.SS5 6
StringSS6 <
}SS= >
,SS> ?
{TT 
$strTT )
,TT) *
SpannerDbTypeTT+ 8
.TT8 9
StringTT9 ?
}TT@ A
,TTA B
{UU 
$strUU (
,UU( )
SpannerDbTypeUU* 7
.UU7 8
Int64UU8 =
}UU> ?
}VV 
)VV 
;VV 
cmdWW 
.WW 

ParametersWW "
[WW" #
$strWW# +
]WW+ ,
.WW, -
ValueWW- 2
=WW3 4
userIdWW5 ;
;WW; <
cmdXX 
.XX 

ParametersXX "
[XX" #
$strXX# .
]XX. /
.XX/ 0
ValueXX0 5
=XX6 7
	productIdXX8 A
;XXA B
cmdYY 
.YY 

ParametersYY "
[YY" #
$strYY# -
]YY- .
.YY. /
ValueYY/ 4
=YY5 6
currentQuantityYY7 F
+YYG H
quantityYYI Q
;YYQ R
cmdZZ 
.ZZ 
TransactionZZ #
=ZZ$ %
transactionZZ& 1
;ZZ1 2
await[[ 
Task[[ 
.[[ 
Run[[ "
([[" #
([[# $
)[[$ %
=>[[& (
{\\ 
return]] 
cmd]] "
.]]" # 
ExecuteNonQueryAsync]]# 7
(]]7 8
)]]8 9
;]]9 :
}^^ 
)^^ 
;^^ 
}__ 
)__ 
;__ 
}`` 
catchaa 
(aa 
	Exceptionaa 
exaa 
)aa  
{bb 
throwcc 
newcc 
RpcExceptioncc &
(cc& '
newdd 
Statusdd 
(dd 

StatusCodedd )
.dd) *
FailedPreconditiondd* <
,dd< =
$"dd> @
$strdd@ ]
{dd] ^
databaseStringdd^ l
}ddl m
$strddm o
{ddo p
exddp r
}ddr s
"dds t
)ddt u
)ddu v
;ddv w
}ee 
}ff 	
publicii 
asyncii 
Taskii 
<ii 
Hipstershopii %
.ii% &
Cartii& *
>ii* +
GetCartAsyncii, 8
(ii8 9
stringii9 ?
userIdii@ F
)iiF G
{jj 	
Consolekk 
.kk 
	WriteLinekk 
(kk 
$"kk  
$strkk  ?
{kk? @
userIdkk@ F
}kkF G
"kkG H
)kkH I
;kkI J
Hipstershopll 
.ll 
Cartll 
cartll !
=ll" #
newll$ '
(ll' (
)ll( )
;ll) *
trymm 
{nn 
usingoo 
SpannerConnectionoo '
spannerConnectionoo( 9
=oo: ;
newoo< ?
(oo? @
databaseStringoo@ N
)ooN O
;ooO P
varpp 
cmdpp 
=pp 
spannerConnectionpp +
.pp+ ,
CreateSelectCommandpp, ?
(pp? @
$"qq 
$strqq $
{qq$ %
	TableNameqq% .
}qq. /
$strqq/ F
"qqF G
,qqG H
newrr &
SpannerParameterCollectionrr 2
{rr3 4
{ss 
$strss "
,ss" #
SpannerDbTypess$ 1
.ss1 2
Stringss2 8
}ss9 :
}tt 
)uu 
;uu 
cmdvv 
.vv 

Parametersvv 
[vv 
$strvv '
]vv' (
.vv( )
Valuevv) .
=vv/ 0
userIdvv1 7
;vv7 8
usingww 
varww 
readerww  
=ww! "
awaitww# (
cmdww) ,
.ww, -
ExecuteReaderAsyncww- ?
(ww? @
)ww@ A
;wwA B
whilexx 
(xx 
awaitxx 
readerxx #
.xx# $
	ReadAsyncxx$ -
(xx- .
)xx. /
)xx/ 0
{yy 
cart}} 
.}} 
UserId}} 
=}}  !
userId}}" (
;}}( )
Hipstershop 
.  
CartItem  (
item) -
=. /
new0 3
(3 4
)4 5
{
ÄÄ 
	ProductId
ÅÅ !
=
ÅÅ" #
reader
ÅÅ$ *
.
ÅÅ* +
GetFieldValue
ÅÅ+ 8
<
ÅÅ8 9
string
ÅÅ9 ?
>
ÅÅ? @
(
ÅÅ@ A
$str
ÅÅA L
)
ÅÅL M
,
ÅÅM N
Quantity
ÇÇ  
=
ÇÇ! "
reader
ÇÇ# )
.
ÇÇ) *
GetFieldValue
ÇÇ* 7
<
ÇÇ7 8
int
ÇÇ8 ;
>
ÇÇ; <
(
ÇÇ< =
$str
ÇÇ= G
)
ÇÇG H
}
ÉÉ 
;
ÉÉ 
cart
ÑÑ 
.
ÑÑ 
Items
ÑÑ 
.
ÑÑ 
Add
ÑÑ "
(
ÑÑ" #
item
ÑÑ# '
)
ÑÑ' (
;
ÑÑ( )
}
ÖÖ 
return
áá 
cart
áá 
;
áá 
}
àà 
catch
ââ 
(
ââ 
	Exception
ââ 
ex
ââ 
)
ââ  
{
ää 
throw
ãã 
new
ãã 
RpcException
ãã &
(
ãã& '
new
åå 
Status
åå 
(
åå 

StatusCode
åå )
.
åå) * 
FailedPrecondition
åå* <
,
åå< =
$"
åå> @
$str
åå@ ]
{
åå] ^
databaseString
åå^ l
}
åål m
$str
ååm o
{
ååo p
ex
ååp r
}
åår s
"
åås t
)
ååt u
)
ååu v
;
ååv w
}
çç 
}
éé 	
public
ëë 
async
ëë 
Task
ëë 
EmptyCartAsync
ëë (
(
ëë( )
string
ëë) /
userId
ëë0 6
)
ëë6 7
{
íí 	
Console
ìì 
.
ìì 
	WriteLine
ìì 
(
ìì 
$"
ìì  
$str
ìì  A
{
ììA B
userId
ììB H
}
ììH I
"
ììI J
)
ììJ K
;
ììK L
try
ïï 
{
ññ 
using
óó 
SpannerConnection
óó '
spannerConnection
óó( 9
=
óó: ;
new
óó< ?
(
óó? @
databaseString
óó@ N
)
óóN O
;
óóO P
await
òò 
Task
òò 
.
òò 
Run
òò 
(
òò 
(
òò  
)
òò  !
=>
òò" $
{
ôô 
var
öö 
cmd
öö 
=
öö 
spannerConnection
öö /
.
öö/ 0
CreateDmlCommand
öö0 @
(
öö@ A
$"
õõ 
$str
õõ &
{
õõ& '
	TableName
õõ' 0
}
õõ0 1
$str
õõ1 H
"
õõH I
,
õõI J
new
úú (
SpannerParameterCollection
úú 2
{
ùù 
{
ûû 
$str
ûû "
,
ûû" #
SpannerDbType
ûû$ 1
.
ûû1 2
String
ûû2 8
}
ûû9 :
}
üü 
)
üü 
;
üü 
cmd
†† 
.
†† 

Parameters
†† "
[
††" #
$str
††# +
]
††+ ,
.
††, -
Value
††- 2
=
††3 4
userId
††5 ;
;
††; <
return
°° 
cmd
°° 
.
°° "
ExecuteNonQueryAsync
°° 3
(
°°3 4
)
°°4 5
;
°°5 6
}
¢¢ 
)
¢¢ 
;
¢¢ 
}
££ 
catch
•• 
(
•• 
	Exception
•• 
ex
•• 
)
••  
{
¶¶ 
throw
ßß 
new
ßß 
RpcException
ßß &
(
ßß& '
new
®® 
Status
®® 
(
®® 

StatusCode
®® )
.
®®) * 
FailedPrecondition
®®* <
,
®®< =
$"
®®> @
$str
®®@ ]
{
®®] ^
databaseString
®®^ l
}
®®l m
$str
®®m o
{
®®o p
ex
®®p r
}
®®r s
"
®®s t
)
®®t u
)
®®u v
;
®®v w
}
©© 
}
™™ 	
public
¨¨ 
bool
¨¨ 
Ping
¨¨ 
(
¨¨ 
)
¨¨ 
{
≠≠ 	
try
ÆÆ 
{
ØØ 
return
∞∞ 
true
∞∞ 
;
∞∞ 
}
±± 
catch
≤≤ 
(
≤≤ 
	Exception
≤≤ 
)
≤≤ 
{
≥≥ 
return
¥¥ 
false
¥¥ 
;
¥¥ 
}
µµ 
}
∂∂ 	
}
∑∑ 
}∏∏ ì
@C:\Users\suyas\microservices-demo\src\cartservice\src\Program.cs
CreateHostBuilder 
( 
args 
) 
. 
Build 
( 
) 
.  
Run  #
(# $
)$ %
;% &
static 
IHostBuilder 
CreateHostBuilder %
(% &
string& ,
[, -
]- .
args/ 3
)3 4
=>5 7
Host 
. 	 
CreateDefaultBuilder	 
( 
args "
)" #
. 	$
ConfigureWebHostDefaults	 !
(! "

webBuilder" ,
=>- /
{ 	

webBuilder 
. 

UseStartup !
<! "
Startup" )
>) *
(* +
)+ ,
;, -
} 	
)	 

;
 ÿ
MC:\Users\suyas\microservices-demo\src\cartservice\src\services\CartService.cs
	namespace 	
cartservice
 
. 
services 
{ 
public 

class 
CartService 
: 
Hipstershop *
.* +
CartService+ 6
.6 7
CartServiceBase7 F
{ 
private 
readonly 
static 
Empty  %
Empty& +
=, -
new. 1
Empty2 7
(7 8
)8 9
;9 :
private 
readonly 

ICartStore #

_cartStore$ .
;. /
public 
CartService 
( 

ICartStore %
	cartStore& /
)/ 0
{ 	

_cartStore 
= 
	cartStore "
;" #
}   	
public"" 
async"" 
override"" 
Task"" "
<""" #
Empty""# (
>""( )
AddItem""* 1
(""1 2
AddItemRequest""2 @
request""A H
,""H I
ServerCallContext""J [
context""\ c
)""c d
{## 	
await$$ 

_cartStore$$ 
.$$ 
AddItemAsync$$ )
($$) *
request$$* 1
.$$1 2
UserId$$2 8
,$$8 9
request$$: A
.$$A B
Item$$B F
.$$F G
	ProductId$$G P
,$$P Q
request$$R Y
.$$Y Z
Item$$Z ^
.$$^ _
Quantity$$_ g
)$$g h
;$$h i
return%% 
Empty%% 
;%% 
}&& 	
public(( 
override(( 
Task(( 
<(( 
Cart(( !
>((! "
GetCart((# *
(((* +
GetCartRequest((+ 9
request((: A
,((A B
ServerCallContext((C T
context((U \
)((\ ]
{)) 	
return** 

_cartStore** 
.** 
GetCartAsync** *
(*** +
request**+ 2
.**2 3
UserId**3 9
)**9 :
;**: ;
}++ 	
public-- 
async-- 
override-- 
Task-- "
<--" #
Empty--# (
>--( )
	EmptyCart--* 3
(--3 4
EmptyCartRequest--4 D
request--E L
,--L M
ServerCallContext--N _
context--` g
)--g h
{.. 	
await// 

_cartStore// 
.// 
EmptyCartAsync// +
(//+ ,
request//, 3
.//3 4
UserId//4 :
)//: ;
;//; <
return00 
Empty00 
;00 
}11 	
}22 
}33 à
TC:\Users\suyas\microservices-demo\src\cartservice\src\services\HealthCheckService.cs
	namespace 	
cartservice
 
. 
services 
{ 
internal 
class 
HealthCheckService %
:& '

HealthBase( 2
{ 
private 

ICartStore 

_cartStore %
{& '
get( +
;+ ,
}- .
public 
HealthCheckService !
(" #

ICartStore# -
	cartStore. 7
)7 8
{ 	

_cartStore 
= 
	cartStore "
;" #
} 	
public!! 
override!! 
Task!! 
<!! 
HealthCheckResponse!! 0
>!!0 1
Check!!2 7
(!!7 8
HealthCheckRequest!!8 J
request!!K R
,!!R S
ServerCallContext!!T e
context!!f m
)!!m n
{"" 	
Console## 
.## 
	WriteLine## 
(## 
$str## <
)##< =
;##= >
return$$ 
Task$$ 
.$$ 

FromResult$$ "
($$" #
new$$# &
HealthCheckResponse$$' :
{$$; <
Status%% 
=%% 

_cartStore%% #
.%%# $
Ping%%$ (
(%%( )
)%%) *
?%%+ ,
HealthCheckResponse%%- @
.%%@ A
Types%%A F
.%%F G
ServingStatus%%G T
.%%T U
Serving%%U \
:%%] ^
HealthCheckResponse%%_ r
.%%r s
Types%%s x
.%%x y
ServingStatus	%%y Ü
.
%%Ü á

NotServing
%%á ë
}&& 
)&& 
;&& 
}'' 	
}(( 
})) ë+
@C:\Users\suyas\microservices-demo\src\cartservice\src\Startup.cs
	namespace 	
cartservice
 
{ 
public 

class 
Startup 
{ 
public 
Startup 
( 
IConfiguration %
configuration& 3
)3 4
{ 	
Configuration 
= 
configuration )
;) *
} 	
public 
IConfiguration 
Configuration +
{, -
get. 1
;1 2
}3 4
public 
void 
ConfigureServices %
(% &
IServiceCollection& 8
services9 A
)A B
{ 	
string 
redisAddress 
=  !
Configuration" /
[/ 0
$str0 <
]< =
;= >
string 
spannerProjectId #
=$ %
Configuration& 3
[3 4
$str4 E
]E F
;F G
string #
spannerConnectionString *
=+ ,
Configuration- :
[: ;
$str; V
]V W
;W X
string   #
alloyDBConnectionString   *
=  + ,
Configuration  - :
[  : ;
$str  ; O
]  O P
;  P Q
if"" 
("" 
!"" 
string"" 
."" 
IsNullOrEmpty"" %
(""% &
redisAddress""& 2
)""2 3
)""3 4
{## 
services$$ 
.$$ &
AddStackExchangeRedisCache$$ 3
($$3 4
options$$4 ;
=>$$< >
{%% 
options&& 
.&& 
Configuration&& )
=&&* +
redisAddress&&, 8
;&&8 9
}'' 
)'' 
;'' 
services(( 
.(( 
AddSingleton(( %
<((% &

ICartStore((& 0
,((0 1
RedisCartStore((2 @
>((@ A
(((A B
)((B C
;((C D
})) 
else** 
if** 
(** 
!** 
string** 
.** 
IsNullOrEmpty** *
(*** +
spannerProjectId**+ ;
)**; <
||**= ?
!**@ A
string**A G
.**G H
IsNullOrEmpty**H U
(**U V#
spannerConnectionString**V m
)**m n
)**n o
{++ 
services,, 
.,, 
AddSingleton,, %
<,,% &

ICartStore,,& 0
,,,0 1
SpannerCartStore,,2 B
>,,B C
(,,C D
),,D E
;,,E F
}-- 
else.. 
if.. 
(.. 
!.. 
string.. 
... 
IsNullOrEmpty.. *
(..* +#
alloyDBConnectionString..+ B
)..B C
)..C D
{// 
Console00 
.00 
	WriteLine00 !
(00! "
$str00" ?
)00? @
;00@ A
services11 
.11 
AddSingleton11 %
<11% &

ICartStore11& 0
,110 1
AlloyDBCartStore112 B
>11B C
(11C D
)11D E
;11E F
}22 
else33 
{44 
Console55 
.55 
	WriteLine55 !
(55! "
$str	55" Ñ
)
55Ñ Ö
;
55Ö Ü
services66 
.66 %
AddDistributedMemoryCache66 2
(662 3
)663 4
;664 5
services77 
.77 
AddSingleton77 %
<77% &

ICartStore77& 0
,770 1
RedisCartStore772 @
>77@ A
(77A B
)77B C
;77C D
}88 
services;; 
.;; 
AddGrpc;; 
(;; 
);; 
;;; 
}<< 	
public?? 
void?? 
	Configure?? 
(?? 
IApplicationBuilder?? 1
app??2 5
,??5 6
IWebHostEnvironment??7 J
env??K N
)??N O
{@@ 	
ifAA 
(AA 
envAA 
.AA 
IsDevelopmentAA !
(AA! "
)AA" #
)AA# $
{BB 
appCC 
.CC %
UseDeveloperExceptionPageCC -
(CC- .
)CC. /
;CC/ 0
}DD 
appFF 
.FF 

UseRoutingFF 
(FF 
)FF 
;FF 
appHH 
.HH 
UseEndpointsHH 
(HH 
	endpointsHH &
=>HH' )
{II 
	endpointsJJ 
.JJ 
MapGrpcServiceJJ (
<JJ( )
CartServiceJJ) 4
>JJ4 5
(JJ5 6
)JJ6 7
;JJ7 8
	endpointsKK 
.KK 
MapGrpcServiceKK (
<KK( )
cartserviceKK) 4
.KK4 5
servicesKK5 =
.KK= >
HealthCheckServiceKK> P
>KKP Q
(KKQ R
)KKR S
;KKS T
	endpointsMM 
.MM 
MapGetMM  
(MM  !
$strMM! $
,MM$ %
asyncMM& +
contextMM, 3
=>MM4 6
{NN 
awaitOO 
contextOO !
.OO! "
ResponseOO" *
.OO* +

WriteAsyncOO+ 5
(OO5 6
$str	OO6 ’
)
OO’ ÷
;
OO÷ ◊
}PP 
)PP 
;PP 
}QQ 
)QQ 
;QQ 
}RR 	
}SS 
}TT 