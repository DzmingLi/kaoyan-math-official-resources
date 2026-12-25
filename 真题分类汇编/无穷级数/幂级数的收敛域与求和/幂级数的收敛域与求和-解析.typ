#import "../../template.typ": collection
#show: collection.with(title: "幂级数的收敛域与求和分类汇编", subject: "幂级数的收敛域与求和")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：幂级数的收敛域与求和

#ezexam.question(label: n => [1988 数一 2（4）])[
设幂级数 $sum_(n=1)^infinity a_n(x-1)^n$ 在 $x=-1$ 处收敛，则此级数在 $x=2$ 处（　）.
#choices([条件收敛.],[绝对收敛.],[发散.],[收敛性不能确定.])
#ezexam.solution(show-number: false)[
由于 $sum_(n=1)^infinity a_n(x-1)^n$ 在 $x=-1$ 处收敛，则当 $|x-1|<|-1-1|=2$ 时，原级数绝对收敛. 而 $|2-1|=1<2$，则原级数在 $x=2$ 处绝对收敛，应选 B. 注：阿贝尔定理：若幂级数 $sum_(n=1)^infinity a_n x^n$ 在 $x_0!=0$ 处收敛，则其在满足 $|x|<|x_0|$ 的所有 $x$ 处绝对收敛. 它是揭示幂级数收敛性的一个重要命题，是确定幂级数收敛半径的依据.
]
]

#ezexam.question(label: n => [1988 数一 8])[
求幂级数 $sum_(n=1)^infinity (x-3)^n/(n 3^n)$ 的收敛域.
#ezexam.solution(show-number: false)[
由于
$ lim_(n->infinity)|frac(a_(n+1),a_n)|=lim_(n->infinity)frac(n 3^n,(n+1)3^(n+1))=frac(1,3), $
则 $R=3$，原幂级数在 $|x-3|<3$，即 $0<x<6$ 收敛. 当 $x=0$ 时，$sum_(n=1)^infinity frac((-3)^n,n 3^n)=sum_(n=1)^infinity frac((-1)^n,n)$ 收敛；当 $x=6$ 时，$sum_(n=1)^infinity frac(3^n,n 3^n)$ 发散. 故原幂级数收敛域为 $[0,6)$. 注：设 $R$ 为收敛半径，则 $(-R,R)$ 称为收敛区间，而收敛点的集合称为收敛域. 因此求幂级数的收敛域需讨论区间端点的级数敛散性.
]
]

#ezexam.question(label: n => [1989 数三 1（2）])[
幂级数 $sum_(n=0)^infinity x^n/sqrt(n+1)$ 的收敛域是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ a_n=1/sqrt(n+1),quad R=lim_(n->infinity)frac(a_n,a_(n+1))=lim_(n->infinity)frac(sqrt(n+2),sqrt(n+1))=1. $
当 $-1<x<1$ 时，级数绝对收敛. 当 $x=1$ 时，级数 $sum_(n=0)^infinity 1/sqrt(n+1)$ 发散；当 $x=-1$ 时，交错级数 $sum_(n=0)^infinity (-1)^n/sqrt(n+1)$ 满足莱布尼茨判别法的条件，收敛. 所以收敛域为 $[-1,1)$.
]
]

#ezexam.question(label: n => [1990 数一 4])[
求幂级数 $sum_(n=0)^infinity (2n+1)x^n$ 的收敛域，并求其和函数.
#ezexam.solution(show-number: false)[
分析：先求收敛半径，再确定端点处的敛散性. 利用熟知的几何级数及幂级数的性质求和函数. 解法一：（1）收敛半径为
$ R=lim_(n->infinity)|frac(a_n,a_(n+1))|=lim_(n->infinity)frac(2n+1,2n+3)=1. $
当 $x=plus.minus 1$ 时，一般项不趋于 $0$，级数均发散，故收敛域为 $(-1,1)$.
 #block(breakable:false)[
（2）
$ S(x)=sum_(n=0)^infinity(2n+1)x^n=sum_(n=0)^infinity 2n x^n+sum_(n=0)^infinity x^n. $
]
由 $sum_(n=0)^infinity x^n=frac(1,1-x)$，得
$ sum_(n=0)^infinity 2n x^n=2x sum_(n=1)^infinity n x^(n-1)=2x (sum_(n=0)^infinity x^n)'=frac(2x,(1-x)^2). $
所以
$ S(x)=frac(2x,(1-x)^2)+frac(1,1-x)=frac(1+x,(1-x)^2), quad |x|<1. $
解法二：考虑 $sum_(n=0)^infinity x^(2n+1)=frac(x,1-x^2),|x|<1$. 逐项求导，得
$ sum_(n=0)^infinity(2n+1)x^(2n)=(frac(x,1-x^2))'=frac(1+x^2,(1-x^2)^2). $
用 $x$ 替换 $x^2$，得 $sum_(n=0)^infinity(2n+1)x^n=frac(1+x,(1-x)^2),|x|<1$. 注：解法一根据级数的特点采用逐项求导法求和，再改变代换得到和函数. 逐项求导不改变收敛区间，只需再考察端点的收敛性.
]
]

#ezexam.question(label: n => [1990 数三 3（3）])[
求级数 $sum_(n=1)^infinity (x-3)^n/n^2$ 的收敛域.
#ezexam.solution(show-number: false)[
收敛半径为 $R=lim_(n->infinity)frac((n+1)^2,n^2)=1$，所以 $2<x<4$ 时收敛. 在 $x=2$ 处为交错级数 $sum_(n=1)^infinity frac((-1)^n,n^2)$，满足莱布尼茨条件，收敛. 在 $x=4$ 处为 $sum_(n=1)^infinity frac(1,n^2)$，收敛. 故收敛域为 $[2,4]$.
]
]

#ezexam.question(label: n => [1992 数三 1（2）])[
级数 $sum_(n=1)^infinity (x-2)^(2n)/(n 4^n)$ 的收敛域为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
分析：级数为缺项级数，可用比值判别法.
$x=2$ 时显然收敛；当 $x!=2$ 时，
$ lim_(n->infinity)|frac(u_(n+1)(x),u_n(x))|=lim_(n->infinity)frac(n,4(n+1))(x-2)^2=frac(1,4)(x-2)^2<1. $
解得 $0<x<4$，即级数在 $(0,4)$ 内收敛. 当 $x=0$ 或 $x=4$ 时，均得调和级数 $sum_(n=1)^infinity frac(1,n)$，发散. 故收敛域为 $(0,4)$.
]
]

#ezexam.question(label: n => [1995 数一 1（4）、数二 1（4）])[
幂级数 $sum_(n=1)^infinity n/(2^n+(-3)^n)x^(2n-1)$ 的收敛半径 $R=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
非零项的绝对值比值趋于 $x^2/3$，故在 $abs(x)<sqrt(3)$ 时收敛、$abs(x)>sqrt(3)$ 时发散，$R=sqrt(3)$.
]
]

#ezexam.question(label: n => [1997 数一 1（2）])[
设幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径为3，则幂级数 $sum_(n=1)^infinity n a_n(x-1)^(n+1)$ 的收敛区间为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
幂级数逐项求导不改变收敛半径，再乘 $(x-1)^2$ 也不改变半径，因此收敛区间为 $(-2,4)$.
]
]

#ezexam.question(label: n => [2000 数一 7])[
求幂级数 $sum_(n=1)^infinity frac(1,3^n+(-2)^n)frac(x^n,n)$ 的收敛区间，并讨论该区间端点处的收敛性.
#ezexam.solution(show-number: false)[
因为
$ lim_(n->infinity)frac([3^n+(-2)^n]n,[3^(n+1)+(-2)^(n+1)](n+1))=lim_(n->infinity)frac([1+(-frac(2,3))^n]n,3[1+(-frac(2,3))^(n+1)](n+1))=frac(1,3), quad "（2分）" $
所以收敛半径为3，收敛区间为 $(-3,3)$. （3分）

当 $x=3$ 时，因为 $frac(3^n,3^n+(-2)^n)dot frac(1,n)>frac(1,2n)$，且 $sum_(n=1)^infinity frac(1,n)$ 发散，所以原级数在点 $x=3$ 处发散. （4分）

当 $x=-3$ 时，由于
$ frac((-3)^n,3^n+(-2)^n)dot frac(1,n)=(-1)^n frac(1,n)-frac(2^n,3^n+(-2)^n)dot frac(1,n), $
且 $sum_(n=1)^infinity frac((-1)^n,n)$ 与 $sum_(n=1)^infinity frac(2^n,3^n+(-2)^n)dot frac(1,n)$ 都收敛，所以原级数在点 $x=-3$ 处收敛. （6分）
]
]

#ezexam.question(label: n => [2002 数三 2（2）])[
设有幂级数 $sum_(n=1)^infinity a_n x^n$ 与 $sum_(n=1)^infinity b_n x^n$，若 $lim_(n->infinity) a_(n+1)/a_n=3/sqrt(5),lim_(n->infinity) b_(n+1)/b_n=3$，则幂级数 $sum_(n=1)^infinity (a_n^2)/(b_n^2)x^n$ 的收敛半径为（　）.
#choices[5.][$sqrt(5)/3$.][$1/3$.][$1/5$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2003 数三 6])[
求幂级数 $1+sum_(n=1)^infinity (-1)^n x^(2n)/(2n) (|x|<1)$ 的和函数 $f(x)$ 及其极值.
#ezexam.solution(show-number: false)[
解
$ f'(x)=sum_(n=1)^infinity (-1)^n x^(2n-1)=-x/(1+x^2). $
上式两边从0到 $x$ 积分，得
$ f(x)-f(0)=-integral_0^x t/(1+t^2) dif t=-1/2 ln(1+x^2). $
由 $f(0)=1$，得
$ f(x)=1-1/2 ln(1+x^2), quad (|x|<1). $
令 $f'(x)=0$，求得唯一驻点 $x=0$. 由于
$ f''(x)=-(1-x^2)/(1+x^2)^2, quad f''(0)=-1<0, $
可见 $f(x)$ 在 $x=0$ 处取得极大值，且极大值为
$ f(0)=1. $
]
]

#ezexam.question(label: n => [2005 数一 16])[
求幂级数 $sum_(n=1)^infinity(-1)^(n-1)[1+1/(n(2n-1))]x^(2n)$ 的收敛区间与和函数 $f(x)$.
#ezexam.solution(show-number: false)[
解　因为 $lim_(n->infinity)((n+1)(2n+1)+1)/((n+1)(2n+1)) dot (n(2n-1))/(n(2n-1)+1)=1$，所以当 $x^2<1$ 时，原级数绝对收敛；当 $x^2>1$ 时，原级数发散. 因此原级数的收敛半径为1，收敛区间为 $(-1,1)$. 记 $S(x)=sum_(n=1)^infinity ((-1)^(n-1))/(2n(2n-1))x^(2n),x in (-1,1)$，则
$ S'(x)=sum_(n=1)^infinity ((-1)^(n-1))/(2n-1)x^(2n-1),x in (-1,1), \
S''(x)=sum_(n=1)^infinity(-1)^(n-1)x^(2n-2)=1/(1+x^2),x in (-1,1). $
由于 $S(0)=0,S'(0)=0$，所以
$ S'(x)=integral_0^x S''(t)dif t=integral_0^x 1/(1+t^2)dif t=arctan x, \
S(x)=integral_0^x S'(t)dif t=integral_0^x arctan t dif t=x arctan x-1/2 ln(1+x^2). $
又 $sum_(n=1)^infinity(-1)^(n-1)x^(2n)=x^2/(1+x^2),x in (-1,1)$，从而
$ f(x)=2S(x)+x^2/(1+x^2)=2x arctan x-ln(1+x^2)+x^2/(1+x^2),x in (-1,1). $
]
]

#ezexam.question(label: n => [2005 数三 18])[
求幂级数 $sum_(n=1)^infinity(1/(2n+1)-1)x^(2n)$ 在区间 $(-1,1)$ 内的和函数 $S(x)$.
#ezexam.solution(show-number: false)[
设 $S(x)=sum_(n=1)^infinity(1/(2n+1)-1)x^(2n),S_1(x)=sum_(n=1)^infinity x^(2n)/(2n+1),S_2(x)=sum_(n=1)^infinity x^(2n)$，则 $S(x)=S_1(x)-S_2(x),x in (-1,1)$. 由于
$ S_2(x)=sum_(n=1)^infinity x^(2n)=x^2/(1-x^2), $
$ [x S_1(x)]'=sum_(n=1)^infinity x^(2n)=x^2/(1-x^2),quad x in (-1,1), $
因此 $x S_1(x)=integral_0^x t^2/(1-t^2)dif t=-x+1/2 ln((1+x)/(1-x))$. 又由于 $S_1(0)=0$，故
$ S_1(x)=cases(-1+1/(2x)ln((1+x)/(1-x)) & |x| in (0,1),0 & x=0), $
所以
$ S(x)=S_1(x)-S_2(x)=cases(1/(2x)ln((1+x)/(1-x))-1/(1-x^2) & |x| in (0,1),0 & x=0). $
]
]

#ezexam.question(label: n => [2006 数三 19])[
求幂级数 $sum_(n=1)^infinity((-1)^(n-1)x^(2n+1))/(n(2n-1))$ 的收敛域及和函数 $s(x)$.
#ezexam.solution(show-number: false)[
因为
$ lim_(n->infinity)|u_(n+1)/u_n|=lim_(n->infinity)|-(x^(2n+3) dot n(2n-1))/((n+1)(2n+1)x^(2n+1))|=x^2, $
所以当 $x^2<1$ 即 $-1<x<1$ 时，原幂级数绝对收敛；当 $x=plus.minus 1$ 时，级数为 $plus.minus sum_(n=1)^infinity(-1)^(n-1)/(n(2n-1))$，显然收敛，故原幂级数的收敛域为 $[-1,1]$. 因
$ sum_(n=1)^infinity((-1)^(n-1)x^(2n+1))/(n(2n-1))=x sum_(n=1)^infinity((-1)^(n-1)x^(2n))/(n(2n-1)), $
设 $sum_(n=1)^infinity((-1)^(n-1)x^(2n))/(n(2n-1))=f(x),x in (-1,1)$，则
$ f'(x)=sum_(n=1)^infinity((-1)^(n-1)2n x^(2n-1))/(n(2n-1))=2sum_(n=1)^infinity((-1)^(n-1)x^(2n-1))/(2n-1), $
$ f''(x)=2sum_(n=1)^infinity(-1)^(n-1)x^(2n-2)=2/(1+x^2). $
因为 $f'(0)=0,f(0)=0$，所以
$ f'(x)=integral_0^x f''(t)dif t+f'(0)=integral_0^x 2/(1+t^2)dif t=2arctan x, $
$ f(x)=integral_0^x f'(t)dif t+f(0)=2integral_0^x arctan t dif t \
=2(lr(t arctan t)|_0^x-integral_0^x t/(1+t^2)dif t) \
=2x arctan x-ln(1+x^2),quad x in [-1,1], $
从而 $s(x)=2x^2 arctan x-x ln(1+x^2),x in [-1,1]$.
]
]

#ezexam.question(label: n => [2008 数一 11])[
已知幂级数 $sum_(n=0)^infinity a_n(x+2)^n$ 在 $x=0$ 处收敛，在 $x=-4$ 处发散，则幂级数 $sum_(n=0)^infinity a_n(x-3)^n$ 的收敛域为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(1,5]$.
]
]

#ezexam.question(label: n => [2009 数三 11])[
幂级数 $sum_(n=1)^infinity(e^n-(-1)^n)/n^2 x^n$ 的收敛半径为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e^(-1)$.
]
]

#ezexam.question(label: n => [2010 数一 18])[
求幂级数 $sum_(n=1)^infinity((-1)^(n-1))/(2n-1)x^(2n)$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
解　记 $u_n(x)=((-1)^(n-1))/(2n-1)x^(2n)$，由于
$ lim_(n->infinity)|u_(n+1)(x)/u_n(x)|=lim_(n->infinity)(2n-1)/(2n+1)x^2=x^2, $
所以当 $x^2<1$，即 $|x|<1$ 时，$sum_(n=1)^infinity u_n(x)$ 绝对收敛；当 $|x|>1$ 时，$sum_(n=1)^infinity u_n(x)$ 发散. 因此幂级数的收敛半径 $R=1$. 当 $x=plus.minus 1$ 时，原级数为 $sum_(n=1)^infinity((-1)^(n-1))/(2n-1)$，由莱布尼茨判别法知此级数收敛，因此幂级数的收敛域为 $[-1,1]$. 设 $S(x)=sum_(n=1)^infinity((-1)^(n-1))/(2n-1)x^(2n-1)(-1<=x<=1)$，则
$ S'(x)=sum_(n=1)^infinity(-1)^(n-1)x^(2n-2)=1/(1+x^2), $
又 $S(0)=0$，故 $S(x)=integral_0^x 1/(1+t^2)dif t=arctan x$，于是
$ sum_(n=1)^infinity((-1)^(n-1))/(2n-1)x^(2n)=x S(x)=x arctan x,quad x in[-1,1]. $
]
]

#ezexam.question(label: n => [2011 数一 2])[
设数列 ${a_n}$ 单调减少，$lim_(n->infinity)a_n=0$，$S_n=sum_(k=1)^n a_k(n=1,2,dots)$ 无界，则幂级数 $sum_(n=1)^infinity a_n(x-1)^n$ 的收敛域为
#choices([$(-1,1]$.],[$[-1,1)$.],[$[0,2)$.],[$(0,2]$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2012 数一 17])[
求幂级数 $sum_(n=0)^infinity (4n^2+4n+3)/(2n+1)x^(2n)$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
解　记 $a_n=(4n^2+4n+3)/(2n+1) (n=0,1,2,dots)$，因为 $lim_(n->infinity)a_(n+1)/a_n=1$，所以原级数的收敛半径为1. 又因为当 $x=±1$ 时，级数 $sum_(n=0)^infinity (4n^2+4n+3)/(2n+1)$ 发散，所以幂级数的收敛域是 $(-1,1)$. 记
$ S(x)=sum_(n=0)^infinity (4n^2+4n+3)/(2n+1)x^(2n)=sum_(n=0)^infinity(2n+1)x^(2n)+2sum_(n=0)^infinity x^(2n)/(2n+1). $
由于
$ sum_(n=0)^infinity(2n+1)x^(2n)&=lr(sum_(n=0)^infinity x^(2n+1))'=lr(x/(1-x^2))'=(1+x^2)/(1-x^2)^2 quad (-1<x<1), \
 sum_(n=0)^infinity x^(2n)/(2n+1)&=1/x sum_(n=0)^infinity x^(2n+1)/(2n+1)=1/x integral_0^x lr(sum_(n=0)^infinity t^(2n))dif t \
 &=1/x integral_0^x 1/(1-t^2)dif t=1/(2x)ln((1+x)/(1-x)) quad (0<|x|<1). $
又 $S(0)=3$，所以和函数
$ S(x)=cases((1+x^2)/(1-x^2)^2+1/x ln((1+x)/(1-x)) & 0<|x|<1,3 & x=0). $
]
]

#ezexam.question(label: n => [2013 数一 16])[
设幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数为 $S(x)$，其中 $a_0=3,a_1=1$，且 $a_(n-2)-n(n-1)a_n=0 (n>=2)$.

（Ⅰ）证明 $S''(x)-S(x)=0$；

（Ⅱ）求 $S(x)$ 的表达式.
#ezexam.solution(show-number: false)[
（Ⅰ）由 $a_0=3,a_1=1$ 及 $a_(n-2)=n(n-1)a_n$ 得
$ a_(2n)=3/((2n)!),quad a_(2n+1)=1/((2n+1)!). $
幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径为 $R=infinity$，故
$ S'(x)=sum_(n=1)^infinity n a_n x^(n-1),quad S''(x)=sum_(n=2)^infinity n(n-1)a_n x^(n-2). $
于是
$ S''(x)=sum_(n=2)^infinity a_(n-2)x^(n-2)=sum_(n=0)^infinity a_n x^n=S(x), $
即 $S''(x)-S(x)=0$.

（Ⅱ）微分方程的特征方程为 $r^2-1=0$，特征根为 $r_1=1,r_2=-1$，通解为
$ S(x)=C_1 e^x+C_2 e^(-x). $
由 $S(0)=a_0=3,S'(0)=a_1=1$ 得 $C_1+C_2=3,C_1-C_2=1$，所以 $C_1=2,C_2=1$. 因此
$ S(x)=2e^x+e^(-x). $
]
]

#ezexam.question(label: n => [2014 数三 18])[
求幂级数 $sum_(n=0)^infinity(n+1)(n+3)x^n$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
幂级数的系数 $a_n=(n+1)(n+3)$. 因为
$ lim_(n->infinity)|a_(n+1)/a_n|=lim_(n->infinity)((n+2)(n+4))/((n+1)(n+3))=1, $
所以收敛半径 $R=1$. 当 $x=+-1$ 时，级数 $sum_(n=0)^infinity(n+1)(n+3)$ 及 $sum_(n=0)^infinity(n+1)(n+3)(-1)^n$ 发散，故收敛域为 $(-1,1)$. 设 $S(x)=sum_(n=0)^infinity(n+1)(n+3)x^n,x in (-1,1)$，则
$ integral_0^x S(t)dif t&=sum_(n=0)^infinity(n+3)x^(n+1) \
&=sum_(n=0)^infinity(n+2)x^(n+1)+sum_(n=0)^infinity x^(n+1). $
其中 $sum_(n=0)^infinity x^(n+1)=x/(1-x)$，
$ sum_(n&=0)^infinity(n+2)x^(n+1)=(sum_(n=0)^infinity integral_0^x(n+2)t^(n+1)dif t)' \
&=(x^2/(1-x))'=(2x-x^2)/(1-x)^2. $
所以
$ S(x)=((2x-x^2)/(1-x)^2)'+(x/(1-x))'=(3-x)/(1-x)^3,quad x in (-1,1). $
]
]

#ezexam.question(label: n => [2015 数一 3])[
若级数 $sum_(n=1)^infinity a_n$ 条件收敛，则 $x=sqrt(3)$ 与 $x=3$ 依次为幂级数 $sum_(n=1)^infinity n a_n(x-1)^n$ 的
#choices([收敛点，收敛点.], [收敛点，发散点.], [发散点，收敛点.], [发散点，发散点.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2016 数三 19])[
求幂级数 $sum_(n=0)^infinity x^(2n+2)/((n+1)(2n+1))$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
解　因为
$ lim_(n->infinity)abs((x^(2n+4)/((n+2)(2n+3)))/(x^(2n+2)/((n+1)(2n+1))))=x^2, $
所以当 $abs(x)<1$ 时，幂级数绝对收敛；当 $abs(x)>1$ 时，幂级数发散. 又当 $x=plus.minus 1$ 时，级数 $sum_(n=0)^infinity 1/((n+1)(2n+1))$ 收敛，所以幂级数的收敛域为 $[-1,1]$. 记 $f(x)=sum_(n=0)^infinity x^(2n+2)/((n+1)(2n+1))$，$x in [-1,1]$，则
$ f'(x)=2sum_(n=0)^infinity x^(2n+1)/(2n+1),quad f''(x)=2sum_(n=0)^infinity x^(2n)=2/(1-x^2),quad x in (-1,1). $
因为 $f'(0)=0$，$f(0)=0$，所以当 $x in (-1,1)$ 时，
$ f'(x)&=integral_0^x f''(t)dif t=integral_0^x 2/(1-t^2)dif t=ln(1+x)-ln(1-x), \
f(x)&=integral_0^x f'(t)dif t=integral_0^x ln(1+t)dif t-integral_0^x ln(1-t)dif t \
&=(1+x)ln(1+x)+(1-x)ln(1-x). $
又 $f(1)=lim_(x->1^-)f(x)=2ln 2$，$f(-1)=lim_(x->-1^+)f(x)=2ln 2$，
所以 $f(x)=cases((1+x)ln(1+x)+(1-x)ln(1-x)&x in (-1,1),2ln 2&x=plus.minus 1)$.
]
]

#ezexam.question(label: n => [2017 数一 12])[
幂级数 $sum_(n=1)^infinity (-1)^(n-1)n x^(n-1)$ 在区间 $(-1,1)$ 内的和函数 $S(x)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/(1+x)^2$.
]
]

#ezexam.question(label: n => [2017 数三 19])[
设 $a_0=1$，$a_1=0$，$a_(n+1)=1/(n+1)(n a_n+a_(n-1))$（$n=1,2,3,dots$），$S(x)$ 为幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数.

（Ⅰ）证明幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径不小于1；

（Ⅱ）证明 $(1-x)S'(x)-x S(x)=0$（$x in (-1,1)$），并求 $S(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解　（Ⅰ）因为 $a_0=1$，$a_1=0$，$a_(n+1)=1/(n+1)(n a_n+a_(n-1))$，所以 $0<=a_(n+1)<=1$. 记 $R$ 为幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径. 当 $abs(x)<1$ 时，因为 $abs(a_n x^n)<=abs(x)^n$ 且级数 $sum_(n=0)^infinity x^n$ 收敛，所以幂级数 $sum_(n=0)^infinity a_n x^n$ 绝对收敛，于是 $(-1,1) subset.eq (-R,R)$，故 $R>=1$.
（Ⅱ）因为 $S(x)=sum_(n=0)^infinity a_n x^n$，所以
$ S'(x)=sum_(n=1)^infinity n a_n x^(n-1)=sum_(n=0)^infinity (n+1)a_(n+1)x^n. $
于是
$ (1-x)S'(x)-x S(x)
 &=sum_(n=0)^infinity (n+1)a_(n+1)x^n-sum_(n=0)^infinity (n+1)a_(n+1)x^(n+1)-sum_(n=0)^infinity a_n x^(n+1) \
 &=a_1+sum_(n=1)^infinity (n+1)a_(n+1)x^n-sum_(n=1)^infinity n a_n x^n-sum_(n=1)^infinity a_(n-1)x^n \
 &=a_1+sum_(n=1)^infinity[(n+1)a_(n+1)-n a_n-a_(n-1)]x^n=0. $
解方程 $(1-x)S'(x)-x S(x)=0$ 得 $S(x)=(C e^(-x))/(1-x)$. 由 $S(0)=a_0=1$ 得 $C=1$，故 $S(x)=e^(-x)/(1-x)$.
]
]

#ezexam.question(label: n => [2019 数一 11])[
幂级数 $sum_(n=0)^infinity (-1)^n/((2n)!)x^n$ 在 $(0,+infinity)$ 内的和函数 $S(x)=$#fillin[].
#ezexam.solution(show-number: false)[
$cos sqrt(x)$.
]
]

#ezexam.question(label: n => [2020 数一 4])[
设 $R$ 为幂级数 $sum_(n=1)^infinity a_n x^n$ 的收敛半径，$r$ 是实数，则（　）.
#choices([当 $sum_(n=1)^infinity a_(2n)r^(2n)$ 发散时，$abs(r)>=R$.],[当 $sum_(n=1)^infinity a_(2n)r^(2n)$ 收敛时，$abs(r)<=R$.],[当 $abs(r)>=R$ 时，$sum_(n=1)^infinity a_(2n)r^(2n)$ 发散.],[当 $abs(r)<=R$ 时，$sum_(n=1)^infinity a_(2n)r^(2n)$ 收敛.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2020 数一 17])[
设数列 $a_n$ 满足 $a_1=1,(n+1)a_(n+1)=(n+1/2)a_n$，证明：当 $abs(x)<1$ 时，幂级数 $sum_(n=1)^infinity a_n x^n$ 收敛，并求其和函数.
#ezexam.solution(show-number: false)[
由递推关系，$a_n!=0$ 且 $lim_(n->infinity)abs(a_(n+1)/a_n)=1$，故收敛半径为1. 当 $abs(x)<1$，记 $S(x)=sum_(n=1)^infinity a_n x^n$，则
$ S'(x)=1+sum_(n=1)^infinity(n+1)a_(n+1)x^n=1+x S'(x)+1/2 S(x). $
即 $S'(x)-S(x)/(2(1-x))=1/(1-x)$，解得 $S(x)=C/sqrt(1-x)-2$. 由 $S(0)=0$ 得 $C=2$，故
$ S(x)=2(1/sqrt(1-x)-1). $
]
]

#ezexam.question(label: n => [2020 数三 4])[
设幂级数 $sum_(n=1)^infinity a_n(x-2)^n$ 的收敛区间为 $(-2,6)$，则 $sum_(n=1)^infinity a_n(x+1)^(2n)$ 的收敛区间为（　）.
#choices([$(-2,6)$.],[$(-3,1)$.],[$(-5,3)$.],[$(-17,15)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2021 数一 18])[
设 $u_n(x)=e^(-n x)+x^(n+1)/(n(n+1))$（$n=1,2,dots$），求级数 $sum_(n=1)^infinity u_n(x)$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
由比值法，$sum x^(n+1)/(n(n+1))$ 的收敛半径为1，且两端点均绝对收敛，故收敛域为 $[-1,1]$. $sum e^(-n x)$ 的收敛域为 $(0,+infinity)$，所以原级数的收敛域为 $(0,1]$. 当 $0<x<=1$，$sum_(n=1)^infinity e^(-n x)=1/(e^x-1)$. 当 $0<x<1$，由 $sum_(n=0)^infinity x^n=1/(1-x)$ 积分，得 $sum_(n=0)^infinity x^(n+1)/(n+1)=-ln(1-x)$，再积分得
$ sum_(n=1)^infinity x^(n+1)/(n(n+1))=-integral_0^x ln(1-t)dif t=x+(1-x)ln(1-x). $
当 $x=1$，后一个级数的和为1. 因而
$ S(x)=cases(1/(e^x-1)+x+(1-x)ln(1-x) & 0<x<1,e/(e-1) & x=1). $
]
]

#ezexam.question(label: n => [2022 数一 14])[
已知级数 $sum_(n=1)^infinity n!/n^n e^(-n x)$ 的收敛域为 $(a,+infinity)$，则 $a=$#fillin[].
#ezexam.solution(show-number: false)[
$-1$. 分析　本题考查函数项级数的收敛域、比值判别法及极限运算. 解　记 $u_n(x)=n!/n^n e^(-n x)>0$，则
$ lim_(n->infinity)u_(n+1)(x)/u_n(x)=lim_(n->infinity)e^(-x)/(1+1/n)^n=e^(-x-1). $
因此 $x>-1$ 时收敛，$x<-1$ 时发散. 由给定的收敛域为开区间，可得 $a=-1$. 典型错误　比值极限计算错误.
]
]

#ezexam.question(label: n => [2022 数三 20])[
求幂级数 $sum_(n=0)^infinity ((-4)^n+1)/(4^n(2n+1))x^(2n)$ 的收敛域及和函数 $S(x)$.
#ezexam.solution(show-number: false)[
分析　本题考查根值判别法、收敛域、莱布尼茨定理、逐项求导与积分. 根值法得当 $abs(x)<1$ 时绝对收敛，当 $abs(x)>1$ 时通项不是无穷小量. 在 $abs(x)=1$ 时，级数为 $sum[(-1)^n/(2n+1)+1/(4^n(2n+1))]$，收敛. 故收敛域为 $[-1,1]$. 令 $S_1(x)=sum_(n=0)^infinity(-1)^n x^(2n+1)/(2n+1)$，$S_2(x)=sum_(n=0)^infinity x^(2n+1)/(4^n(2n+1))$. 逐项求导得 $S_1'=1/(1+x^2)$、$S_2'=4/(4-x^2)$，又二者在0处均为0，故 $S_1=arctan x$、$S_2=ln((2+x)/(2-x))$. 因而
$ S(x)=cases((arctan x)/x+1/x ln((2+x)/(2-x)) & 0<abs(x)<=1,2 & x=0). $

典型错误　不熟悉根值判别法；不掌握收敛区间内逐项求导性质；求导后的积分出错；没有单列 $S(0)=2$.
]
]

#ezexam.question(label: n => [2024 数一 3、数三 4])[
已知幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数为 $ln(2+x)$，则 $sum_(n=0)^infinity n a_(2n)=$（　）.
#choices([$-1/6$],[$-1/3$],[$1/6$],[$1/3$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2026 数一 2])[
幂级数 $sum_(n=1)^infinity ((3+(-1)^n)/4)^n x^(2n)$ 的收敛域是（　）.
#choices([$[-2,2]$],[$[-1,1]$],[$(-2,2)$],[$(-1,1)$])
#ezexam.solution(show-number: false)[
D.
]
]
