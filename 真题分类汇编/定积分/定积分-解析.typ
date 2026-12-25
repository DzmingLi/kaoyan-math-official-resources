#import "../template.typ": collection
#show: collection.with(title: "积分分类汇编", subject: "定积分汇编（含解析）")
#import "@preview/ezexam:0.3.1" as ezexam
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：定积分


*新增真题* 

#ezexam.question(label: n => [1987 数二 1（4）])[
$integral f'(x)dif x=$ #fillin(len: 4em)[]，$integral_a^b f'(2x)dif x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ integral f'(x)dif x=f(x)+C; $
$ integral_a^b f'(2x)dif x=1/2 integral_a^b f'(2x)dif(2x)
=1/2 f(2x)|_a^b=1/2(f(2b)-f(2a)). $
]
]

#ezexam.question(label: n => [1987 数二 7])[
求 $integral_0^1 x arcsin x dif x$.
#ezexam.solution(show-number: false)[
令 $x=sin t$，则 $dif x=cos t dif t$.
$ "原式"=1/2 integral_0^(pi/2) t sin(2t)dif t
=-1/4 (t cos(2t)-1/2 sin(2t))|_0^(pi/2)=pi/8. $
]
]

#ezexam.question(label: n => [1987 数四 6])[
求 $integral_(1/2)^1 e^(sqrt(2x-1))dif x$.
#ezexam.solution(show-number: false)[
令 $t=sqrt(2x-1)$，则 $x=(t^2+1)/2$，$dif x=t dif t$.
$ integral_(1/2)^1 e^(sqrt(2x-1))dif x=integral_0^1 t e^t dif t
=(t-1)e^t|_0^1=1. $
]
]

#ezexam.question(label: n => [1988 数二 1（4）])[
$integral_0^4 e^(sqrt(x))dif x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $sqrt(x)=t$，则 $x=t^2$，$dif x=2t dif t$，
$ "原式"=integral_0^2 e^t dot 2t dif t=2integral_0^2 t dif(e^t)
=2(t e^t|_0^2-integral_0^2 e^t dif t)=2(e^2+1). $
]
]

#ezexam.question(label: n => [1988 数二 6])[
设 $x>=-1$，求 $integral_(-1)^x(1-abs(t))dif t$.
#ezexam.solution(show-number: false)[
当 $-1<=x<0$ 时，$-1<=t<=x<0$，$abs(t)=-t$，
$ integral_(-1)^x (1-abs(t))dif t=integral_(-1)^x (1+t)dif t=1/2(1+x)^2; $
当 $x>=0$ 时，
$ integral_(-1)^x(1-abs(t))dif t=integral_(-1)^0(1+t)dif t+integral_0^x(1-t)dif t
=1-1/2(1-x)^2. $
]
]

#ezexam.question(label: n => [1988 数三 4、数四 6])[
求 $integral_0^3 1/((1+x)sqrt(x))dif x$.
#ezexam.solution(show-number: false)[
$ integral_0^3 dif x/((1+x)sqrt(x))=2integral_0^3 dif(sqrt(x))/(1+x)
=2arctan sqrt(x)|_0^3=2/3 pi. $
]
]

#ezexam.question(label: n => [1989 数二 1（2）])[
$integral_0^pi t sin t dif t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ integral_0^pi t sin t dif t=integral_0^pi t dif(-cos t)
=-t cos t|_0^pi+integral_0^pi cos t dif t=pi+0=pi. $
]
]

#ezexam.question(label: n => [1989 数二 3（5）])[
已知 $f(2)=1/2,f'(2)=0$ 及 $integral_0^2 f(x)dif x=1$，求 $integral_0^1 x^2 f''(2x)dif x$.
#ezexam.solution(show-number: false)[
*分析* 被积函数中若出现 $f(x)$ 的导数，则一般采用分部积分法.
$ integral_0^1 x^2 f''(2x)dif x=1/2 integral_0^1 x^2 dif(f'(2x)) \
=1/2 x^2 f'(2x)|_0^1-integral_0^1 x f'(2x)dif x \
=-1/2 integral_0^1 x dif(f(2x))
=-1/2 x f(2x)|_0^1+1/2 integral_0^1 f(2x)dif x \
=-1/4+1/4 integral_0^2 f(t)dif t=0. $
]
]

#ezexam.question(label: n => [1989 数三 5])[
已知函数
$ f(x)=cases(x & 0<=x<=1,2-x & 1<x<=2), $
试计算下列各题.

（1）$S_0=integral_0^2 f(x)e^(-x)dif x$；（4分）

（2）$S_1=integral_2^4 f(x-2)e^(-x)dif x$；（2分）

（3）$S_n=integral_(2n)^(2n+2)f(x-2n)e^(-x)dif x (n=2,3,dots)$；（1分）

（4）$S=sum_(n=0)^infinity S_n$.（2分）
#ezexam.solution(show-number: false)[
*分析* $f(x)$ 是分段函数，因此应分段求积分.（2）、（3）中被积函数含有中间变量，需进行变量代换化为（1）的情形.

（1）由题设
$ S_0=integral_0^1 x e^(-x)dif x+integral_1^2(2-x)e^(-x)dif x. $
而
$ integral_0^1 x e^(-x)dif x=-x e^(-x)|_0^1+integral_0^1 e^(-x)dif x=1-2e^(-1), $
$ integral_1^2(2-x)e^(-x)dif x=-(2-x)e^(-x)|_1^2-integral_1^2 e^(-x)dif x=e^(-2). $
故 $S_0=1-2e^(-1)+e^(-2)=(1-e^(-1))^2$.

（2）令 $t=x-2$，则
$ S_1=integral_2^4 f(x-2)e^(-x)dif x=integral_0^2 f(t)e^(-t-2)dif t
=S_0 e^(-2)=(e-1)^2 e^(-4). $

（3）令 $t=x-2n$，则
$ S_n=integral_0^2 f(t)e^(-t-2n)dif t=S_0 e^(-2n)=(e-1)^2 e^(-2n-2). $

（4）$ S=sum_(n=0)^infinity S_n=sum_(n=0)^infinity S_0 e^(-2n)
=S_0 sum_(n=0)^infinity(e^(-2))^n=S_0/(1-e^(-2))=(e-1)/(e+1). $
]
]

#ezexam.question(label: n => [1990 数一 3（1）])[
求 $integral_0^1 (ln(1+x))/(2-x)^2 dif x$.
#ezexam.solution(show-number: false)[
$ "原式"=integral_0^1 ln(1+x)dif(1/(2-x))
=ln(1+x)/(2-x)|_0^1-integral_0^1 dif x/((1+x)(2-x)) \
=ln 2-1/3 integral_0^1(1/(2-x)+1/(1+x))dif x \
=ln 2-1/3 ln((1+x)/(2-x))|_0^1=1/3 ln 2. $
]
]

#ezexam.question(label: n => [1990 数二 1（3）])[
$integral_0^1 x sqrt(1-x)dif x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $sqrt(1-x)=t$，则 $x=1-t^2$，$dif x=-2t dif t$.
$ "原式"=integral_1^0(1-t^2)dot t dot(-2t dif t)
=2integral_0^1(t^2-t^4)dif t=2(1/3-1/5)=4/15. $
]
]

#ezexam.question(label: n => [1990 数二 6])[
设 $f(x)=integral_1^x (ln t)/(1+t)dif t$，其中 $x>0$，求 $f(x)+f(1/x)$.
#ezexam.solution(show-number: false)[
*解法一* 令 $t=1/u$，则
$ f(1/x)=integral_1^(1/x)(ln t)/(1+t)dif t
=integral_1^x (ln u)/(u(u+1))dif u
=integral_1^x ((ln t)/t-(ln t)/(t+1))dif t, $
故
$ f(x)+f(1/x)=integral_1^x (ln t)/(1+t)dif t
+integral_1^x((ln t)/t-(ln t)/(t+1))dif t \
=integral_1^x (ln t)/t dif t=1/2 ln^2 x. $

*解法二* 令 $F(x)=f(x)+f(1/x)$，则
$ F'(x)=(ln x)/(1+x)+(ln(1/x))/(1+1/x) dot (-1/x^2)=(ln x)/x. $
由牛顿—莱布尼茨公式，
$ F(x)-F(1)=integral_1^x (ln x)/x dif x=1/2 ln^2 x. $
而 $F(1)=0$，故 $F(x)=1/2 ln^2 x$.
]
]

#ezexam.question(label: n => [1992 数一 3（3）、数二 4])[
设 $f(x)=cases(1+x^2 & x<=0,e^(-x) & x>0)$，求 $integral_1^3 f(x-2)dif x$.
#ezexam.solution(show-number: false)[
令 $x-2=t$，则
$ "原式"=integral_(-1)^1 f(t)dif t=integral_(-1)^0(1+t^2)dif t+integral_0^1 e^(-t)dif t
=7/3-1/e. $
]
]

#ezexam.question(label: n => [1992 数二 1（4）])[
$integral_1^(+infinity)(dif x)/(x(x^2+1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ "原式"=integral_1^(+infinity)((x^2+1)-x^2)/(x(x^2+1))dif x
=integral_1^(+infinity)(1/x-x/(x^2+1))dif x \
=[ln x-1/2 ln(x^2+1)]_1^(+infinity)
=lim_(x->+infinity)ln(x/sqrt(x^2+1))+1/2 ln 2=1/2 ln 2. $
]
]

#ezexam.question(label: n => [1992 数二 3（4）])[
求 $integral_0^pi sqrt(1-sin x)dif x$.
#ezexam.solution(show-number: false)[
$ "原式"=integral_0^pi sqrt((sin(x/2)-cos(x/2))^2)dif x
=integral_0^pi abs(sin(x/2)-cos(x/2))dif x \
=integral_0^(pi/2)(cos(x/2)-sin(x/2))dif x
+integral_(pi/2)^pi(sin(x/2)-cos(x/2))dif x \
=2[sin(x/2)+cos(x/2)]_0^(pi/2)-2[cos(x/2)+sin(x/2)]_(pi/2)^pi
=4(sqrt(2)-1). $
]
]

*直接积分求值*

#ezexam.question(label: n => [1991 数三 3（2）])[
计算 $integral_1^4 (dif x)/(x(1+sqrt(x)))$.
#ezexam.solution(show-number: false)[
令 $t=sqrt(x)$，则 $x=t^2$，$dif x=2t dif t$，所以
$ I=2 integral_1^2 (dif t)/(t(1+t))=2 integral_1^2(1/t-1/(1+t))dif t=2ln(4/3). $
]
]

#ezexam.question(label: n => [1991 数五 4])[
（5分）

求定积分 $I=integral_(-1)^1 (2x+abs(x)+1)^2 dif x$.
#ezexam.solution(show-number: false)[
按 $x=0$ 分段，
$ I=integral_(-1)^0(x+1)^2 dif x+integral_0^1(3x+1)^2 dif x=1/3+7=22/3. $
]
]

#ezexam.question(label: n => [1993 数三 3（3）])[
求 $integral_0^(pi/4) x/(1+cos 2x)dif x$.
#ezexam.solution(show-number: false)[
由 $1+cos 2x=2cos^2 x$，分部积分得
$ I=1/2 integral_0^(pi/4)x dif(tan x)=1/2[x tan x+ln cos x]_0^(pi/4)=pi/8-1/4 ln 2. $
]
]

#ezexam.question(label: n => [1994 数三 3（2）])[
计算 $integral_0^1 x(1-x^4)^(3/2)dif x$.
#ezexam.solution(show-number: false)[
令 $x^2=sin t$，得 $I=1/2 integral_0^(pi/2)cos^4 t dif t=3pi/32$.
]
]

#ezexam.question(label: n => [1994 数四 1（1）、数五 1（1）])[
$integral_(-2)^2 (x+abs(x))/(2+x^2)dif x=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
奇函数部分积分为零，故原式 $=2integral_0^2 x/(2+x^2)dif x=ln 3$.
]
]

#ezexam.question(label: n => [1996 数三 1（2）])[
$integral_(-1)^1 (x+sqrt(1-x^2))^2 dif x=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
展开为 $1+2x sqrt(1-x^2)$，第二项为奇函数，积分为0，故答案为2.
]
]

#ezexam.question(label: n => [1996 数三 3（1）])[
计算 $integral_0^(ln 2)sqrt(1-e^(-2x))dif x$.
#ezexam.solution(show-number: false)[
令 $t=e^x$，积分成为 $integral_1^2 sqrt(t^2-1)/t^2 dif t$.分部积分得
$ [-sqrt(t^2-1)/t+ln(t+sqrt(t^2-1))]_1^2=ln(2+sqrt(3))-sqrt(3)/2. $
]
]

#ezexam.question(label: n => [2000 数一 1（1）])[
$integral_0^1 sqrt(2x-x^2)dif x=$ #underline[　　　].
#ezexam.solution(show-number: false)[
$frac(pi,4)$.
]
]

#ezexam.question(label: n => [2001 数二 1（3）])[
$integral_(-pi/2)^(pi/2) (x^3+sin^2 x)cos^2 x dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$pi/8$.
]
]

#ezexam.question(label: n => [2003 数四 1（2）])[
$integral_(-1)^1 (|x|+x)e^(-|x|) dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$2(1-2e^(-1))$.
]
]

#ezexam.question(label: n => [2004 数三 3、数四 3])[
设 $f(x)=cases(x e^(x^2) & -1/2<=x<1/2,-1 & x>=1/2)$，则 $integral_(1/2)^2 f(x-1)dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$-1/2$.
]
]

#ezexam.question(label: n => [2005 数二 3])[
定积分 $integral_0^1 (x dif x)/((2-x^2)sqrt(1-x^2))=$#h(3em).
#ezexam.solution(show-number: false)[
$pi/4$.
]
]

#ezexam.question(label: n => [2007 数一 11])[
$integral_1^2 1/x^3 e^(1/x)dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$sqrt(e)/2$.
]
]

#ezexam.question(label: n => [2008 数二 17])[
（本题满分9分）
计算 $integral_0^1 (x^2 arcsin x)/sqrt(1-x^2)dif x$.
#ezexam.solution(show-number: false)[
解　由于 $lim_(x->1^-) (x^2 arcsin x)/sqrt(1-x^2)=+infinity$，故 $integral_0^1 (x^2 arcsin x)/sqrt(1-x^2)dif x$ 是反常积分.

令 $arcsin x=t$，有 $x=sin t$，$t in [0,pi/2)$，
$ integral_0^1 (x^2 arcsin x)/sqrt(1-x^2)dif x \
=integral_0^(pi/2) (t sin^2 t)/(cos t)cos t dif t \
=integral_0^(pi/2) t sin^2 t dif t \
=integral_0^(pi/2) (t/2-(t cos 2t)/2)dif t \
=lr.|t^2/4|_0^(pi/2)-1/4 integral_0^(pi/2) t dif(sin 2t) \
=pi^2/16-lr.|(t sin 2t)/4|_0^(pi/2)+1/4 integral_0^(pi/2) sin 2t dif t \
=pi^2/16-lr.|1/8 cos 2t|_0^(pi/2)=pi^2/16+1/4. $
]
]

#ezexam.question(label: n => [2010 数一 10])[
$integral_0^(pi^2)sqrt(x)cos sqrt(x)dif x=$ \_\_\_\_.
#ezexam.solution(show-number: false)[
$-4pi$.
]
]

#ezexam.question(label: n => [2012 数一 10])[
$integral_0^2 x sqrt(2x-x^2)dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$pi/2$.
]
]

#ezexam.question(label: n => [2015 数一 10])[
$integral_(-pi/2)^(pi/2)((sin x)/(1+cos x)+abs(x))dif x=$ #underline[　　　].
#ezexam.solution(show-number: false)[
$pi^2/4$.
]
]

#ezexam.question(label: n => [2017 数三 9])[
$integral_(-pi)^pi (sin^3 x+sqrt(pi^2-x^2))dif x=$＿＿＿＿.
#ezexam.solution(show-number: false)[
$pi^3/2$.
]
]

*反常积分求值*

#ezexam.question(label: n => [1991 数二 4（1）])[
求 $integral_3^(+infinity) (dif x)/((x-1)^4 sqrt(x^2-2x))$.
#ezexam.solution(show-number: false)[
令 $x-1=sec theta$，则 $dif x=sec theta tan theta dif theta$，上下限分别为 $pi/3$、$pi/2$.因此
$ I=integral_(pi/3)^(pi/2) cos^3 theta dif theta
=integral_(pi/3)^(pi/2)(1-sin^2 theta)cos theta dif theta=2/3-(3sqrt(3))/8. $
]
]

#ezexam.question(label: n => [1991 数三 1（3）])[
$integral_1^(+infinity)(ln x)/x^2 dif x=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
分部积分得 $integral_1^R (ln x)/x^2 dif x=1-(ln R+1)/R$，令 $R arrow +infinity$，得答案为1.
]
]

#ezexam.question(label: n => [1993 数三 3（4）])[
求 $integral_0^(+infinity)x/(1+x)^3 dif x$.
#ezexam.solution(show-number: false)[
$ I=lim_(b arrow +infinity)[-1/(1+x)+1/(2(1+x)^2)]_0^b=1/2. $
]
]

#ezexam.question(label: n => [1994 数四 4])[
（5分）

设函数 $y=y(x)$ 满足条件 $cases(y''+4y'+4y=0,y(0)=2, y'(0)=-4)$，求广义积分 $integral_0^infinity y(x)dif x$.
#ezexam.solution(show-number: false)[
特征方程有二重根 $-2$，通解为 $(C_1+C_2 x)e^(-2x)$.由初值得 $C_1=2$、$C_2=0$，故积分为 $integral_0^infinity 2e^(-2x)dif x=1$.
]
]

#ezexam.question(label: n => [1996 数四 5、数五 5])[
计算 $integral_0^infinity (x e^(-x))/(1+e^(-x))^2 dif x$.
#ezexam.solution(show-number: false)[
*1996 数四 5 解答*

分部积分得
$ I=[-x/(1+e^x)]_0^infinity+integral_0^infinity 1/(1+e^x)dif x. $
边界项为0.令 $t=e^x$，得 $I=integral_1^infinity 1/(t(1+t))dif t=ln 2$.

]
]

#ezexam.question(label: n => [1997 数二 1（4）])[
$integral_0^infinity (dif x)/(x^2+4x+8)=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
$I=[1/2 arctan((x+2)/2)]_0^infinity=pi/8$.
]
]

#ezexam.question(label: n => [1998 数二 6])[
（本题满分6分）

计算积分 $integral_(frac(1,2))^(frac(3,2)) frac(dif x,sqrt(|x-x^2|))$.
#ezexam.solution(show-number: false)[
注意到被积函数内有绝对值号且 $x=1$ 是其无穷间断点，故
$ "原式"=integral_(frac(1,2))^1 frac(dif x,sqrt(x-x^2))+integral_1^(frac(3,2)) frac(dif x,sqrt(x^2-x)). quad "（1分）" $
$ integral_(frac(1,2))^1 frac(dif x,sqrt(x-x^2))&=integral_(frac(1,2))^1 frac(dif x,sqrt(frac(1,4)-(x-frac(1,2))^2)) \
&=arcsin(2x-1)|_(frac(1,2))^1=arcsin 1=frac(pi,2). quad "（3分）" $
$ integral_1^(frac(3,2)) frac(dif x,sqrt(x^2-x))&=integral_1^(frac(3,2)) frac(dif x,sqrt((x-frac(1,2))^2-frac(1,4))) \
&=ln[(x-frac(1,2))+sqrt((x-frac(1,2))^2-frac(1,4))]_1^(frac(3,2)) \
&=ln(2+sqrt(3)). quad "（5分）" $
因此
$ integral_(frac(1,2))^(frac(3,2)) frac(dif x,sqrt(|x-x^2|))=frac(pi,2)+ln(2+sqrt(3)). quad "（6分）" $
]
]

#ezexam.question(label: n => [1999 数二 4])[
（本题满分6分）

计算 $integral_1^(+infinity) frac(arctan x,x^2)dif x$.
#ezexam.solution(show-number: false)[
$ "原式"&=-integral_1^(+infinity) arctan x dif(frac(1,x)) \
&=-frac(1,x)arctan x|_1^(+infinity)+integral_1^(+infinity) frac(1,x(1+x^2))dif x \
&=frac(pi,4)+lim_(b -> +infinity)integral_1^b (frac(1,x)-frac(x,1+x^2))dif x quad "（2分）" \
&=frac(pi,4)+lim_(b -> +infinity)[ln b-frac(1,2)ln(1+b^2)+frac(1,2)ln 2] \
&=frac(pi,4)+frac(1,2)ln 2+lim_(b -> +infinity)ln frac(b,sqrt(1+b^2)) quad "（4分）" \
&=frac(pi,4)+frac(1,2)ln 2. quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数二 1（3）])[
$integral_2^(+infinity)frac(dif x,(x+7)sqrt(x-2))=$ #underline[　　　].
#ezexam.solution(show-number: false)[
$frac(pi,3)$.
]
]

#ezexam.question(label: n => [2000 数三 1（2）])[
$integral_1^(+infinity)frac(dif x,e^x+e^(2-x))=$ #underline[　　　].
#ezexam.solution(show-number: false)[
$frac(pi,4e)$.
]
]

#ezexam.question(label: n => [2000 数四 4])[
（本题满分6分）计算 $I=integral_1^(+infinity)frac(dif x,e^(1+x)+e^(3-x))$.
#ezexam.solution(show-number: false)[
$ I&=integral_1^(+infinity)frac(e^(x-3),e^(2(x-1))+1)dif x quad "（2分）" \
&=e^(-2)integral_1^(+infinity)frac(dif e^(x-1),1+e^(2(x-1))) quad "（4分）" \
&=e^(-2)dot arctan e^(x-1)|_1^(+infinity) \
&=e^(-2)(frac(pi,2)-frac(pi,4)) \
&=frac(pi,4)e^(-2). quad "（6分）" $
]
]

#ezexam.question(label: n => [2002 数一 1（1）])[
$integral_e^(+infinity) (dif x)/(x ln^2 x)=$#h(3em).
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2006 数二 3])[
反常积分 $integral_0^(+infinity)(x dif x)/(1+x^2)^2=$#h(3em).
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2011 数二 12])[
设函数 $f(x)=cases(lambda e^(-lambda x) & x>0,0 & x<=0),lambda>0$，则 $integral_(-infinity)^(+infinity)x f(x)dif x=$ \_\_\_\_.
#ezexam.solution(show-number: false)[
$1/lambda$.
]
]

#ezexam.question(label: n => [2013 数一 12、数三 11])[
$integral_1^infinity (ln x)/(1+x)^2 dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$ln 2$.
]
]

#ezexam.question(label: n => [2014 数二 9])[
$integral_(-infinity)^1 1/(x^2+2x+5)dif x=$#h(3em).
#ezexam.solution(show-number: false)[
$(3pi)/8$.
]
]

#ezexam.question(label: n => [2016 数一 16])[
（本题满分 10 分）设函数 $y(x)$ 满足方程 $y''+2y'+k y=0$，其中 $0<k<1$.

（Ⅰ）证明：反常积分 $integral_0^infinity y(x)dif x$ 收敛；

（Ⅱ）若 $y(0)=1,y'(0)=1$，求 $integral_0^infinity y(x)dif x$ 的值.
#ezexam.solution(show-number: false)[
（Ⅰ）微分方程 $y''+2y'+k y=0$ 的特征方程为 $lambda^2+2lambda+k=0$.
解得 $lambda_1=-1+sqrt(1-k),lambda_2=-1-sqrt(1-k)$.
因为 $0<k<1$，所以 $lambda_1<0,lambda_2<0$，从而 $integral_0^infinity e^(lambda_1 x)dif x$ 与 $integral_0^infinity e^(lambda_2 x)dif x$ 收敛.
由于 $lambda_1!=lambda_2$，所以 $y(x)=C_1 e^(lambda_1 x)+C_2 e^(lambda_2 x)$，其中 $C_1$ 与 $C_2$ 是任意常数.综上可知，反常积分 $integral_0^infinity y(x)dif x$ 收敛.
（Ⅱ）由（Ⅰ）知，$lambda_1<0,lambda_2<0$，所以
$ lim_(x->+infinity)y(x)=lim_(x->+infinity)(C_1 e^(lambda_1 x)+C_2 e^(lambda_2 x))=0, $
$ lim_(x->+infinity)y'(x)=lim_(x->+infinity)(C_1 lambda_1 e^(lambda_1 x)+C_2 lambda_2 e^(lambda_2 x))=0. $
又 $y(0)=1,y'(0)=1$，所以
$ integral_0^infinity y(x)dif x&=integral_0^infinity[-1/k(y''(x)+2y'(x))]dif x \
&=-1/k(y'(x)+2y(x))|_0^infinity \
&=3/k. $
]
]

#ezexam.question(label: n => [2017 数二 11])[
$integral_0^(+infinity)ln(1+x)/(1+x)^2 dif x=$＿＿＿＿.
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2018 数二 11])[
$integral_5^(+infinity) 1/(x^2-4x+3) dif x=$\_\_\_\_\_\_.
#ezexam.solution(show-number: false)[
$(ln 2)/2$.
]
]

*由函数关系求积分*

#ezexam.question(label: n => [1991 数三 8])[
（9分）

设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内满足 $f(x)=f(x-pi)+sin x$，且 $f(x)=x$，$x in [0,pi)$.计算 $integral_pi^(3pi) f(x)dif x$.
#ezexam.solution(show-number: false)[
*解一* 将函数关系代入并令 $t=x-pi$，得
$ I=integral_pi^(3pi)[f(x-pi)+sin x]dif x=integral_0^(2pi) f(t)dif t. $
再将 $[pi,2pi]$ 上的积分用关系式展开，有
$ I=integral_0^pi t dif t+integral_pi^(2pi)[f(t-pi)+sin t]dif t
=pi^2/2+pi^2/2-2=pi^2-2. $
*解二* 分段写为 $f(x)=cases(x-pi+sin x,&pi<=x<2pi,x-2pi,&2pi<=x<3pi)$，直接积分得
$ I=integral_pi^(2pi)(x-pi+sin x)dif x+integral_(2pi)^(3pi)(x-2pi)dif x=pi^2-2. $
]
]

#ezexam.question(label: n => [1995 数三 7])[
设 $f(x)=integral_0^x (sin t)/(pi-t)dif t$，计算 $integral_0^pi f(x)dif x$.
#ezexam.solution(show-number: false)[
*1995 数三 7 解答*

交换积分次序，得
$ integral_0^pi dif x integral_0^x (sin t)/(pi-t)dif t=integral_0^pi (sin t)/(pi-t)(pi-t)dif t=2. $

]
]

#ezexam.question(label: n => [1995 数四 8、数五 5])[
设 $f(x),g(x)$ 在区间 $[-a,a]$（$a>0$）上连续，$g(x)$ 为偶函数，且 $f(x)+f(-x)=A$（$A$ 为常数）.

（1）证明 $integral_(-a)^a f(x)g(x)dif x=A integral_0^a g(x)dif x$；

（2）利用（1）的结论计算 $integral_(-pi/2)^(pi/2)abs(sin x)arctan(e^x)dif x$.
#ezexam.solution(show-number: false)[
*1995 数四 8 解答*

（1）将负半轴积分作代换 $x=-t$，得原式 $=integral_0^a [f(x)+f(-x)]g(x)dif x=A integral_0^a g(x)dif x$.

（2）取 $f(x)=arctan(e^x)$，$g(x)=abs(sin x)$.由于 $arctan(e^x)+arctan(e^(-x))=pi/2$，所求积分为 $pi/2 integral_0^(pi/2)sin x dif x=pi/2$.

]
]

#ezexam.question(label: n => [1997 数三 1（2）])[
若 $f(x)=1/(1+x^2)+sqrt(1-x^2)integral_0^1 f(x)dif x$，则 $integral_0^1 f(x)dif x=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
记所求积分为 $I$，两边在 $[0,1]$ 上积分得 $I=pi/4+pi/4 I$，故 $I=pi/(4-pi)$.
]
]

#ezexam.question(label: n => [1997 数四 1（2）])[
设 $f(x)=1/(1+x^2)+x^3 integral_0^1 f(x)dif x$，则 $integral_0^1 f(x)dif x=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
*1997 数四 1（2） 解答*

记所求积分为 $I$，两边积分得 $I=pi/4+I/4$，故 $I=pi/3$.

]
]

#ezexam.question(label: n => [1999 数三 1（1）])[
设 $f(x)$ 有一个原函数 $frac(sin x,x)$，则 $integral_(frac(pi,2))^pi x f'(x)dif x=$ #underline[　　　].
#ezexam.solution(show-number: false)[
$frac(4,pi)-1$.
]
]

#ezexam.question(label: n => [1999 数三 7])[
（本题满分6分）设函数 $f(x)$ 连续，且 $integral_0^x t f(2x-t)dif t=frac(1,2)arctan x^2$.已知 $f(1)=1$，求 $integral_1^2 f(x)dif x$ 的值.
#ezexam.solution(show-number: false)[
令 $u=2x-t$，则 $t=2x-u$，$dif t=-dif u$， （1分）
$ integral_0^x t f(2x-t)dif t&=-integral_(2x)^x (2x-u)f(u)dif u \
&=2x integral_x^(2x) f(u)dif u-integral_x^(2x) u f(u)dif u. quad "（2分）" $
于是
$ 2x integral_x^(2x) f(u)dif u-integral_x^(2x) u f(u)dif u=frac(1,2)arctan x^2. quad "（3分）" $
两边对 $x$ 求导，得
$ 2integral_x^(2x) f(u)dif u+2x[2f(2x)-f(x)]-[2x f(2x)dot 2-x f(x)]=frac(x,1+x^4), $
即
$ 2integral_x^(2x) f(u)dif u=frac(x,1+x^4)+x f(x). quad "（5分）" $
令 $x=1$，得 $2integral_1^2 f(u)dif u=frac(1,2)+1=frac(3,2)$，故
$ integral_1^2 f(x)dif x=frac(3,4). quad "（6分）" $
]
]

#ezexam.question(label: n => [1999 数四 7])[
（本题满分6分）已知 $f(x)$ 连续，$integral_0^x t f(x-t)dif t=1-cos x$，求 $integral_0^(frac(pi,2)) f(x)dif x$ 的值.
#ezexam.solution(show-number: false)[
令 $x-t=u$，有
$ integral_0^x t f(x-t)dif t=integral_0^x (x-u)f(u)dif u. quad "（2分）" $
于是
$ x integral_0^x f(u)dif u-integral_0^x u f(u)dif u=1-cos x. quad "（3分）" $
两边对 $x$ 求导，得
$ integral_0^x f(u)dif u=sin x. quad "（4分）" $
在上式中，令 $x=frac(pi,2)$，得
$ integral_0^(frac(pi,2)) f(x)dif x=1. quad "（6分）" $
]
]

#ezexam.question(label: n => [2001 数二 7])[
（本题满分7分）设函数 $f(x),g(x)$ 满足 $f'(x)=g(x),g'(x)=2e^x-f(x)$，且 $f(0)=0,g(0)=2$，求 $integral_0^pi [g(x)/(1+x)-f(x)/(1+x)^2] dif x$.
#ezexam.solution(show-number: false)[
*解法1* 由 $f'(x)=g(x)$ 得 $f''(x)=g'(x)=2e^x-f(x)$，于是有
$ cases(f''(x)+f(x)=2e^x,f(0)=0,f'(0)=2), $
解之得 $f(x)=sin x-cos x+e^x$.

又
$ integral_0^pi [g(x)/(1+x)-f(x)/(1+x)^2] dif x &= integral_0^pi (g(x)(1+x)-f(x))/(1+x)^2 dif x \
&= integral_0^pi (f'(x)(1+x)-f(x))/(1+x)^2 dif x \
&= integral_0^pi dif f(x)/(1+x) \
&= lr(f(x)/(1+x)|)_0^pi=f(pi)/(1+pi)-f(0)=(1+e^pi)/(1+pi). $
*解法2* 同解法1，得 $f(x)=sin x-cos x+e^x$.

又
$ integral_0^pi [g(x)/(1+x)-f(x)/(1+x)^2] dif x &= integral_0^pi g(x)/(1+x) dif x+integral_0^pi f(x) dif 1/(1+x) \
&= integral_0^pi g(x)/(1+x) dif x+lr(f(x)dot 1/(1+x)|)_0^pi-integral_0^pi f'(x)/(1+x) dif x \
&= f(pi)/(1+pi)-f(0)+integral_0^pi g(x)/(1+x) dif x-integral_0^pi g(x)/(1+x) dif x \
&= (1+e^pi)/(1+pi). $
]
]

#ezexam.question(label: n => [2005 数一 17、数二 17])[
如下图所示，曲线 $C$ 的方程为 $y=f(x)$，点 $(3,2)$ 是它的一个拐点，直线 $l_1$ 与 $l_2$ 分别是曲线 $C$ 在点 $(0,0)$ 与 $(3,2)$ 处的切线，其交点为 $(2,4)$.设函数 $f(x)$ 具有三阶连续导数，计算定积分 $integral_0^3(x^2+x)f'''(x)dif x$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 for i in range(1,6) {line((i,0),(i,5),stroke:.3pt);line((0,i),(5,i),stroke:.3pt)}
 line((-.4,0),(5.6,0),mark:(end:">"));line((0,-.4),(0,5.7),mark:(end:">"))
 line((0,0),(2.4,4.8));line((1.6,4.8),(4,0))
 bezier((0,0),(3,2),(.7,1.4),(2,4));bezier((3,2),(4.3,1.3),(3.4,1.2),(3.8,1.2))
 for i in range(1,5){content((i,-.1),[ #i ],anchor:"north");content((-.1,i),[ #i ],anchor:"east")}
 content((-.1,-.1),$O$,anchor:"north-east");content((5.6,0),$x$,anchor:"north");content((0,5.7),$y$,anchor:"east");content((2.5,4.5),$l_1$);content((1.4,4.5),$l_2$);content((1.2,1.5),$C$);content((4.1,1.7),$y=f(x)$)
})
#ezexam.solution(show-number: false)[
解
$ integral_0^3(x^2+x)f'''(x)dif x \
=lr((x^2+x)f''(x))|_0^3-integral_0^3(2x+1)f''(x)dif x \
=-integral_0^3(2x+1)f''(x)dif x \
=-lr((2x+1)f'(x))|_0^3+2integral_0^3 f'(x)dif x \
=-[7 times (-2)-2]+2integral_0^3 f'(x)dif x \
=16+2f(x)|_0^3=16+4=20. $
]
]

#ezexam.question(label: n => [2008 数二 2、数三 2、数四 4])[
如图，曲线段的方程为 $y=f(x)$，函数 $f(x)$ 在区间 $[0,a]$ 上有连续的导数，则定积分 $integral_0^a x f'(x)dif x$ 等于（　）.
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-0.3,0),(3.8,0),mark:(end:"stealth"));line((0,-0.3),(0,3.8),mark:(end:"stealth"))
 line((0,3),(3,3),(3,0));line((0,0.6),(3,3));bezier((0,0.6),(3,3),(0.9,2.2),(1.9,3))
 content((3.9,0),$x$);content((0,4),$y$);content((-0.2,-0.2),$O$)
 content((3.65,3.1),$A(a,f(a))$);content((3,-0.35),$B(a,0)$)
 content((-0.9,3),$C(0,f(a))$);content((-0.2,0.6),$D$);content((0.8,2.7),$y=f(x)$)
})
#choices([曲边梯形 $A B O D$ 的面积], [梯形 $A B O D$ 的面积], [曲边三角形 $A C D$ 的面积], [三角形 $A C D$ 的面积])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2008 数三 10])[
设 $f(x+1/x)=(x+x^3)/(1+x^4)$，则 $integral_2^(2sqrt(2)) f(x)dif x=$#h(2cm).
#ezexam.solution(show-number: false)[
$1/2 ln 3$.
]
]

#ezexam.question(label: n => [2013 数一 15])[
（本题满分10分）设 $f(x)=integral_1^x (ln(t+1))/t dif t$，求 $integral_0^1 f(x)/sqrt(x)dif x$.
#ezexam.solution(show-number: false)[
由题设可知 $f'(x)=(ln(x+1))/x,f(1)=0$.由分部积分法得
$ integral_0^1 f(x)/sqrt(x)dif x&=2sqrt(x)f(x)|_0^1-2integral_0^1 sqrt(x)f'(x)dif x \
&=-2integral_0^1 (ln(x+1))/sqrt(x)dif x \
&=-4sqrt(x)ln(x+1)|_0^1+4integral_0^1 sqrt(x)/(x+1)dif x \
&=-4ln 2+4integral_0^1 sqrt(x)/(x+1)dif x. $
令 $u=sqrt(x)$，则
$ integral_0^1 sqrt(x)/(x+1)dif x&=2integral_0^1 u^2/(u^2+1)dif u \
&=2(u-arctan u)|_0^1=2-pi/2. $
因此
$ integral_0^1 f(x)/sqrt(x)dif x=8-2pi-4ln 2. $
]
]

#ezexam.question(label: n => [2016 数二 21])[
（本题满分11分）
已知函数 $f(x)$ 在 $[0,3pi/2]$ 上连续，在 $(0,3pi/2)$ 内是函数 $cos x/(2x-3pi)$ 的一个原函数，且 $f(0)=0$.

（Ⅰ）求 $f(x)$ 在区间 $[0,3pi/2]$ 上的平均值；

（Ⅱ）证明 $f(x)$ 在区间 $(0,3pi/2)$ 内存在唯一零点.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$f(x)$ 在区间 $[0,3pi/2]$ 上的平均值
$ overline(f)&=2/(3pi)integral_0^(3pi/2)f(x)dif x \
 &=2/(3pi)integral_0^(3pi/2)(integral_0^x cos t/(2t-3pi)dif t)dif x \
 &=2/(3pi)integral_0^(3pi/2)dif t integral_t^(3pi/2)cos t/(2t-3pi)dif x \
 &=-1/(3pi)integral_0^(3pi/2)cos t dif t=1/(3pi). $
（Ⅱ）由题意，得 $f'(x)=cos x/(2x-3pi)$，$x in (0,3pi/2)$.
当 $0<x<pi/2$ 时，因为 $f'(x)<0$，所以 $f(x)<f(0)=0$，故 $f(x)$ 在 $(0,pi/2)$ 内无零点，且 $f(pi/2)<0$.
由积分中值定理，存在 $x_0 in [0,3pi/2]$，使得 $f(x_0)=overline(f)=1/(3pi)>0$.由于当 $x in (0,pi/2]$ 时 $f(x)<0$，所以 $x_0 in (pi/2,3pi/2]$.
根据连续函数介值定理，存在 $xi in (pi/2,x_0) subset (pi/2,3pi/2]$，使得 $f(xi)=0$.又因为当 $pi/2<x<3pi/2$ 时，$f'(x)>0$，所以 $f(x)$ 在 $(pi/2,3pi/2)$ 内至多有一个零点.
综上所述，$f(x)$ 在 $(0,3pi/2)$ 内存在唯一的零点.
]
]

#ezexam.question(label: n => [2018 数一 10])[
设函数 $f(x)$ 具有 2 阶连续导数.若曲线 $y=f(x)$ 过点 $(0,0)$ 且与曲线 $y=2^x$ 在点 $(1,2)$ 处相切，则 $integral_0^1 x f''(x) dif x=$\_\_\_\_\_\_.
#ezexam.solution(show-number: false)[
$2(ln 2-1)$.
]
]

*含参数的积分条件*

#ezexam.question(label: n => [1993 数四 4、数五 4])[
（7分）

已知 $lim_(x arrow infinity)((x-a)/(x+a))^x=integral_a^(+infinity)4x^2 e^(-2x)dif x$，求常数 $a$ 的值.
#ezexam.solution(show-number: false)[
左边为 $e^(-2a)$.右边两次分部积分，得
$ integral_a^(+infinity)4x^2 e^(-2x)dif x=[-(2x^2+2x+1)e^(-2x)]_a^(+infinity)=(2a^2+2a+1)e^(-2a). $
因此 $2a^2+2a=0$，得 $a=0$ 或 $a=-1$.
]
]

#ezexam.question(label: n => [1995 数五 1（1）])[
设 $lim_(x arrow infinity)((1+x)/x)^(a x)=integral_(-infinity)^a t e^t dif t$，则 $a=$ ＿＿＿＿.
#ezexam.solution(show-number: false)[
*1995 数五 1（1） 解答*

左端为 $e^a$，右端为 $(a-1)e^a$，因此 $a=2$.

]
]

#ezexam.question(label: n => [2009 数二 10])[
已知 $integral_(-infinity)^(+infinity)e^(k|x|)dif x=1$，则 $k=$ \_\_\_\_.
#ezexam.solution(show-number: false)[
−2.
]
]

#ezexam.question(label: n => [2014 数三 11])[
设 $integral_0^a x e^(2x)dif x=1/4$，则 $a=$#h(3em).
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2018 数二 16])[
（本题满分 10 分）

已知连续函数 $f(x)$ 满足 $integral_0^x f(t) dif t+integral_0^x t f(x-t) dif t=a x^2$.

（Ⅰ）求 $f(x)$；

（Ⅱ）若 $f(x)$ 在区间 $[0,1]$ 上的平均值为 1，求 $a$ 的值.
#ezexam.solution(show-number: false)[
解　（Ⅰ）令 $u=x-t$，则
$ integral_0^x t f(x-t) dif t=integral_0^x (x-u)f(u) dif u \
 =x integral_0^x f(u) dif u-integral_0^x u f(u) dif u. $
由题设知
$ integral_0^x f(t) dif t+x integral_0^x f(u) dif u-integral_0^x u f(u) dif u=a x^2. $
对上式两端求导得
$ f(x)+integral_0^x f(u) dif u=2a x, $
所以 $f(x)$ 可导，$f(0)=0$，且 $f'(x)+f(x)=2a$.

于是，
$ f(x)=e^(-x)(C+integral 2a e^x dif x)=C e^(-x)+2a. $
由 $f(0)=0$，得 $C=-2a$，从而 $f(x)=2a(1-e^(-x))$.

（Ⅱ）$integral_0^1 2a(1-e^(-x)) dif x=(2a)/e$，由题设得 $(2a)/e=1$，故 $a=e/2$.
]
]

*变限积分表达式*

#ezexam.question(label: n => [1991 数三 2（2）])[
设函数 $f(x)=cases(x^2,&0<=x<=1,2-x,&1<x<=2)$，记 $F(x)=integral_0^x f(t)dif t$（$0<=x<=2$），则
#choices(
[$F(x)=cases(x^3/3,&0<=x<=1,1/3+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,-7/6+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,x^3/3+2x-x^2/2,&1<x<=2)$.],
[$F(x)=cases(x^3/3,&0<=x<=1,2x-x^2/2,&1<x<=2)$.])
#ezexam.solution(show-number: false)[
*B.* 当 $0<=x<=1$ 时，$F(x)=x^3/3$；当 $1<x<=2$ 时，$F(x)=integral_0^1 t^2 dif t+integral_1^x(2-t)dif t=-7/6+2x-x^2/2$.
]
]

#ezexam.question(label: n => [1993 数三 2（3）])[
已知 $f(x)=cases(x^2 & 0<=x<1, 1 & 1<=x<=2)$，设 $F(x)=integral_1^x f(t)dif t$（$0<=x<=2$），则 $F(x)$ 为（　）.
#choices[$cases(x^3/3 & 0<=x<1, x & 1<=x<=2)$][$cases(x^3/3-1/3 & 0<=x<1, x & 1<=x<=2)$][$cases(x^3/3 & 0<=x<1, x-1 & 1<=x<=2)$][$cases(x^3/3-1/3 & 0<=x<1, x-1 & 1<=x<=2)$]
#ezexam.solution(show-number: false)[
D.当 $0<=x<1$ 时，$F(x)=-integral_x^1 t^2 dif t=(x^3-1)/3$；当 $1<=x<=2$ 时，$F(x)=integral_1^x 1 dif t=x-1$.
]
]

#ezexam.question(label: n => [2000 数二 4])[
（本题满分5分）设 $x O y$ 平面上有正方形 $D={(x,y)|0<=x<=1,0<=y<=1}$ 及直线 $l:x+y=t$（$t>=0$），若 $S(t)$ 表示正方形 $D$ 位于直线 $l$ 左下方部分的面积，试求 $integral_0^x S(t)dif t$（$x>=0$）.
#ezexam.solution(show-number: false)[
由题设知
$ S(t)=cases(frac(1,2)t^2 quad 0<=t<=1,-frac(1,2)t^2+2t-1 quad 1<t<=2,1 quad t>2). quad "（2分）" $
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 line((0,0),(1.5,0),(0,1.5),close:true,fill:luma(85%))
 line((0,2),(2,2),(2,0))
 line((-0.4,1.9),(1.9,-0.4))
 line((-0.3,0),(3,0),mark:(end:">"));line((0,-0.25),(0,2.7),mark:(end:">"))
 content((3,-0.15),$x$);content((-0.15,2.7),$y$);content((-0.15,-0.15),$O$)
 content((-0.15,2),$1$);content((2.13,0.15),$1$);content((2.2,-0.55),$x+y=t$)
})
所以，当 $0<=x<=1$ 时，
$ integral_0^x S(t)dif t=integral_0^x frac(1,2)t^2 dif t=frac(1,6)x^3; $
当 $1<x<=2$ 时，
$ integral_0^x S(t)dif t=integral_0^1 S(t)dif t+integral_1^x S(t)dif t=-frac(x^3,6)+x^2-x+frac(1,3); $
当 $x>2$ 时，
$ integral_0^x S(t)dif t=integral_0^2 S(t)dif t+integral_2^x S(t)dif t=x-1. quad "（4分）" $
因此
$ integral_0^x S(t)dif t=cases(frac(1,6)x^3 quad 0<=x<=1,-frac(1,6)x^3+x^2-x+frac(1,3) quad 1<x<=2,x-1 quad x>2). quad "（5分）" $
]
]

#ezexam.question(label: n => [2002 数二 4])[
（本题满分7分）设 $f(x)=cases(2x+3/2 x^2 & -1<=x<0,(x e^x)/(e^x+1)^2 & 0<=x<=1)$，求函数 $F(x)=integral_(-1)^x f(t) dif t$ 的表达式.
#ezexam.solution(show-number: false)[
*解* 当 $-1<=x<0$ 时，
$ F(x)=integral_(-1)^x (2t+3/2 t^2) dif t=lr((t^2+1/2 t^3)|)_(-1)^x=1/2 x^3+x^2-1/2. $
当 $0<=x<=1$ 时，
$ F(x)&=integral_(-1)^x f(t) dif t=integral_(-1)^0 f(t) dif t+integral_0^x f(t) dif t \
&=lr((t^2+1/2 t^3)|)_(-1)^0+integral_0^x (t e^t)/(e^t+1)^2 dif t \
&=-1/2-integral_0^x t dif(1/(e^t+1)) \
&=-1/2-lr(t/(e^t+1)|)_0^x+integral_0^x (dif t)/(e^t+1) \
&=-1/2-x/(e^x+1)+integral_0^x (dif e^t)/(e^t (e^t+1)) \
&=-1/2-x/(e^x+1)+lr(ln(e^t/(e^t+1))|)_0^x \
&=-1/2-x/(e^x+1)+ln(e^x/(e^x+1))+ln 2. $
所以 $F(x)=cases(1/2 x^3+x^2-1/2 & -1<=x<0,ln(e^x/(e^x+1))-x/(e^x+1)+ln 2-1/2 & 0<=x<=1)$.
]
]

*补充题目*

#ezexam.question(label: n => [1987 数一 2（2）])[
设 $f(x)$ 为已知连续函数，$I=t integral_0^(s/t) f(t x)dif x$，其中 $t>0,s>0$，则 $I$ 的值（　）.
#choices([依赖于 $s$ 和 $t$.],[依赖于 $s,t$ 和 $x$.],[依赖于 $t,x$，不依赖于 $s$.],[依赖于 $s$，不依赖于 $t$.])
#ezexam.solution(show-number: false)[
积分与积分变量 $x$ 无关，故排除 B、C. 对于 A、D，由于 $f(t x)$ 中含有 $t$，应先做变量代换. 设 $t x=u$，$t dif x=dif u$；当 $x=0$ 时，$u=0$；当 $x=frac(s,t)$ 时，$u=s$. 于是 $I=integral_0^s f(u)dif u$，故选 D.
]
]

#ezexam.question(label: n => [1987 数三 1（2）、数四 1（3）])[
$integral_(-pi)^pi x^4 sin x dif x=0$.（　）
#ezexam.solution(show-number: false)[
此题正确，因为被积函数 $f(x)=x^4 sin x$ 在对称区间 $[-pi,pi]$ 上为奇函数，从而积分为零.
]
]

#ezexam.question(label: n => [1987 数二 2（4）])[
设 $I=t integral_0^(s/t)f(t x)dif x$，其中 $f(x)$ 连续，$s>0,t>0$，则 $I$ 的值（　）.
#choices([依赖于 $s,t$.],[依赖于 $s,t,x$.],[依赖于 $t,x$，不依赖于 $s$.],[依赖于 $s$，不依赖于 $t$.])
#ezexam.solution(show-number: false)[
首先，积分值 $I$ 不依赖积分变量 $x$，由于被积函数中含有参量 $t$，故可先换元，令 $u=t x$，得
$ I=t integral_0^s f(u)dot (dif u)/t=integral_0^s f(u)dif u. $
可见 $I$ 依赖于 $s$ 而不依赖于 $t$，应选 D.
]
]

#ezexam.question(label: n => [1988 数一 1（2）、数二 1（5）])[
设 $f(x)$ 连续且 $integral_0^(x^3-1)f(t)dif t=x$，则 $f(7)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
对等式两边求导得
$ f(x^3-1) dot 3x^2=1,quad f(x^3-1)=frac(1,3x^2). $
令 $x^3-1=7$，得 $x=2$，所以 $f(7)=frac(1,12)$.
]
]

#ezexam.question(label: n => [1988 数三 1（3）、数四 1（3）])[
对任意实数 $a$，等式 $integral_0^a f(x)dif x=-integral_0^a f(a-x)dif x$ 总成立.（　）
#ezexam.solution(show-number: false)[
错误. 令 $x=a-t$，则
$ integral_0^a f(x)dif x=-integral_a^0 f(a-t)dif t=integral_0^a f(a-t)dif t=integral_0^a f(a-x)dif x. $
或取 $f(x)=1$，则 $integral_0^a f(x)dif x=integral_0^a dif x=a$，而 $-integral_0^a f(a-x)dif x=-integral_0^a dif x=-a$，故原式不一定成立.
]
]

#ezexam.question(label: n => [1988 数三 7、数四 8])[
求 $integral_0^(pi/6)dif y integral_y^(pi/6)(cos x)/x dif x$.
#ezexam.solution(show-number: false)[
交换积分次序得
$ "原式"&=integral_0^(pi/6)dif x integral_0^x frac(cos x,x)dif y \
&=integral_0^(pi/6)frac(cos x,x)x dif x=integral_0^(pi/6)cos x dif x=frac(1,2). $
注：本题也可用分部积分法，令 $u=integral_y^(pi/6)frac(cos x,x)dif x,v=y$ 来求之，但相对交换积分次序求解要复杂得多.
]
]

#ezexam.question(label: n => [1988 数二 2（2）])[
若 $f(x)$ 与 $g(x)$ 在 $(-infinity,+infinity)$ 上皆可导，且 $f(x)<g(x)$，则必有（　）.
#choices([$f(-x)>g(-x)$],[$f'(x)<g'(x)$],[$lim_(x->x_0)f(x)<lim_(x->x_0)g(x)$],[$integral_0^x f(t)dif t>integral_0^x g(t)dif t$])
#ezexam.solution(show-number: false)[
由可导知必连续，从而
$ lim_(x->x_0)f(x)=f(x_0), quad lim_(x->x_0)g(x)=g(x_0). $
又由题设 $f(x)<g(x)$，$x in bold(R)$，故 $f(x_0)<g(x_0)$. 选 C.
]
]

#ezexam.question(label: n => [1989 数一 1（2）、数二 1（5）])[
设 $f(x)$ 是连续函数，且 $f(x)=x+2integral_0^1 f(t)dif t$，则 $f(x)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
因为 $f(x)$ 连续，所以可积. 记 $integral_0^1 f(t)dif t=a$，则 $f(x)=x+2a$. 将等式两边从 $0$ 到 $1$ 积分，得
$ integral_0^1(x+2a)dif x=integral_0^1 f(t)dif t=a, $
即 $frac(1,2)+2a=a$，所以 $a=-frac(1,2)$，故 $f(x)=x-1$. 注：当定积分的上下限为常数时，积分值为常数.
]
]

#ezexam.question(label: n => [1989 数一 5、数二 5])[
设 $f(x)=sin x-integral_0^x(x-t)f(t)dif t$，其中 $f$ 为连续函数，求 $f(x)$.
#ezexam.solution(show-number: false)[
对等式求导，得
$ f'(x)&=cos x-[x integral_0^x f(t)dif t-integral_0^x t f(t)dif t]' \
&=cos x-integral_0^x f(t)dif t-x f(x)+x f(x) \
&=cos x-integral_0^x f(t)dif t. $
再求导，得 $f''(x)+f(x)=-sin x$，初始条件为 $f(0)=0,f'(0)=1$. 齐次方程的特征根为 $plus.minus i$，通解为 $C_1cos x+C_2sin x$. 由于共振，设特解为 $y^*=x(a cos x+b sin x)$，代入方程得 $a=frac(1,2),b=0$. 所以
$ f(x)=C_1cos x+C_2sin x+frac(1,2)x cos x. $
由初始条件，得 $C_1=0,C_2=frac(1,2)$，故
$ f(x)=frac(1,2)(sin x+x cos x). $
]
]

#ezexam.question(label: n => [1989 数三 6])[
假设函数 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $f'(x)<=0$. 记
$ F(x)=1/(x-a)integral_a^x f(t)dif t $
证明在 $(a,b)$ 内，$F'(x)<=0$.
#ezexam.solution(show-number: false)[
解法一：$F(x)$ 连续且可导，
$ F'(x)&=frac(f(x),x-a)-frac(integral_a^x f(t)dif t,(x-a)^2) \
&=frac((x-a)f(x)-integral_a^x f(t)dif t,(x-a)^2) \
&=frac(integral_a^x (f(x)-f(t))dif t,(x-a)^2). $
由 $f'(x)<=0$，$f(x)$ 单调不增，故上式的积分不大于零，从而 $F'(x)<=0$，$F(x)$ 单调不增. 解法二：
$ F'(x)=frac(1,x-a)(f(x)-frac(1,x-a)integral_a^x f(t)dif t). $
由积分中值定理，存在 $xi$，$a<xi<x$，使得
$ f(xi)=frac(1,x-a)integral_a^x f(t)dif t. $
因此 $F'(x)=frac(1,x-a)(f(x)-f(xi))<=0$，因为 $x>xi$ 且 $f$ 单调不增. 注：解法一的关键是将 $(x-a)f(x)$ 写成 $integral_a^x f(x)dif t$.
]
]

#ezexam.question(label: n => [1990 数一 1（4）])[
积分 $integral_0^2 dif x integral_x^2 e^(-y^2)dif y$ 的值等于 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
分析：这是先对 $y$、再对 $x$ 的累次积分. 因为 $integral e^(-y^2)dif y$ 没有初等形式的原函数，不能直接计算，可考虑交换积分次序. 解法一：积分区域为 $D:0<=x<=2,x<=y<=2$，如图.
#align(center)[#image("assets/1990-数一-1990-数学一-交换积分次序.svg",width:45mm)]
交换积分次序，得
$ "原式"=integral_0^2 dif y integral_0^y e^(-y^2)dif x=integral_0^2 y e^(-y^2)dif y=frac(1,2)(1-e^(-4)). $
解法二：使用分部积分法，
$ "原式"&=[x integral_x^2 e^(-y^2)dif y]_0^2-integral_0^2 x dif(integral_x^2 e^(-y^2)dif y) \
&=integral_0^2 x e^(-x^2)dif x=frac(1,2)(1-e^(-4)). $
注：如果先被积的函数为 $e^(plus.minus x^2),sin x^2,cos x^2,frac(sin x,x),frac(cos x,x),e^(1/x),frac(1,ln x)$ 等形式时，要考虑交换积分次序.
]
]

#ezexam.question(label: n => [1990 数三 3（1）])[
求函数 $I(x)=integral_e^x (ln t)/(t^2-2t+1)dif t$ 在区间 $[e,e^2]$ 上的最大值.
#ezexam.solution(show-number: false)[
先求最大值点，再代入积分计算.
$ I'(x)=frac(ln x,x^2-2x+1)=frac(ln x,(1-x)^2)>0, quad x in [e,e^2]. $
所以最大值在 $x=e^2$ 处取得. 由分部积分，
$ I(e^2)&=integral_e^(e^2)frac(ln t,(t-1)^2)dif t=-integral_e^(e^2)ln t dif(frac(1,t-1)) \
&=-[frac(ln t,t-1)]_e^(e^2)+integral_e^(e^2)frac(dif t,t(t-1)) \
&=-frac(2,e^2-1)+frac(1,e-1)+integral_e^(e^2)(frac(1,t-1)-frac(1,t))dif t \
&=frac(1,e+1)+ln frac(e+1,e)=ln(1+e)-frac(e,1+e). $
]
]

#ezexam.question(label: n => [1990 数二 1（4）])[
下列两个积分的大小关系是：$integral_(-2)^(-1)e^(-x^3)dif x$ #fillin(len: 4em)[] $integral_(-2)^(-1)e^(x^3)dif x$.
#ezexam.solution(show-number: false)[
由于 $e^(-x^3),e^(x^3)$ 在 $[-2,-1]$ 连续且 $e^(-x^3)>e^(x^3)$，
$ integral_(-2)^(-1)e^(-x^3)dif x>integral_(-2)^(-1)e^(x^3)dif x. $

注　此题考察定积分比较定理：若 $f(x),g(x)$ 在 $[a,b]$ 连续，且 $f(x)>=g(x)$，则
$ integral_a^b f(x)dif x>=integral_a^b g(x)dif x. $
]
]

#ezexam.question(label: n => [1991 数一 2（2）、数二 2（2）])[
若连续函数 $f(x)$ 满足关系式 $f(x)=integral_0^(2x) f(t/2) dif t+ln 2$，则 $f(x)$ 等于
#choices([$e^x ln 2$.],[$e^(2x) ln 2$.],[$e^x+ln 2$.],[$e^(2x)+ln 2$.])
#ezexam.solution(show-number: false)[
*B.* 对等式求导得 $f'(x)=2 f(x)$，且 $f(0)=ln 2$，故 $f(x)=e^(2x) ln 2$.
]
]

#ezexam.question(label: n => [1991 数一 6、数二 6])[
设函数 $f(x)$ 在 $[0,1]$ 上连续，$(0,1)$ 内可导，且 $3 integral_(2/3)^1 f(x)dif x=f(0)$，证明在 $(0,1)$ 内存在一点 $c$，使 $f'(c)=0$.
#ezexam.solution(show-number: false)[
由积分中值定理，存在 $c_1 in [2/3,1]$，使 $integral_(2/3)^1 f(x)dif x=f(c_1)/3$，故 $f(c_1)=f(0)$. 对 $[0,c_1]$ 应用罗尔定理，存在 $c in (0,c_1) subset (0,1)$ 使 $f'(c)=0$.
]
]

#ezexam.question(label: n => [1992 数三 6])[
求连续函数 $f(x)$，使它满足 $f(x)+2integral_0^x f(t)dif t=x^2$.
#ezexam.solution(show-number: false)[
两端求导，得 $f'(x)+2f(x)=2x$. 通解为
$ f(x)=e^(-2x)(integral 2x e^(2x)dif x+C)=C e^(-2x)+x-frac(1,2). $
将 $x=0$ 代入原方程，得 $f(0)=0$，所以 $C=1/2$. 所求函数为
$ f(x)=frac(1,2)e^(-2x)+x-frac(1,2). $
注：未知函数出现在积分号内的方程称为积分方程. 一般先令 $x$ 取适当值确定初始条件，再利用变上限积分求导，将问题化为微分方程初值问题.
]
]

#ezexam.question(label: n => [1992 数四 5])[
求连续函数 $f(x)$ 使它满足 $integral_0^1 f(t x)dif t=f(x)+x sin x$.
#ezexam.solution(show-number: false)[
分析：积分变量中含 $x$，须先换元，将其化为变上限积分，再对 $x$ 求导. 令 $u=t x$，则 $integral_0^1 f(t x)dif t=frac(1,x)integral_0^x f(u)dif u$，从而
$ integral_0^x f(u)dif u=x f(x)+x^2 sin x. $
两边求导，得 $f(x)=f(x)+x f'(x)+2x sin x+x^2 cos x$，因此
$ f'(x)=-(2sin x+x cos x), $
$ f(x)=-integral (2sin x+x cos x)dif x+C=cos x-x sin x+C. $
注：不能因积分上下限为常数，就误认 $integral_0^1 f(t x)dif t$ 与 $x$ 无关. 应先换元，让自由变量与积分变量一致，再作判断.
]
]

#ezexam.question(label: n => [1993 数三 8])[
设 $f'(x)$ 在 $[0,a]$ 上连续，且 $f(0)=0$，证明：
$ abs(integral_0^a f(x)dif x)<=(M a^2)/2, quad M=max_(0<=x<=a)abs(f'(x)). $
#ezexam.solution(show-number: false)[
证一：由中值定理，对每个 $x∈(0,a]$，存在 $xi∈(0,x)$ 使 $f(x)=f'(xi)x$，故 $abs(f(x))<=M x$. 于是
$ abs(integral_0^a f(x)dif x)<=integral_0^a abs(f(x))dif x<=integral_0^a M x dif x=(M a^2)/2. $
证二：由 $f(x)=integral_0^x f'(t)dif t$ 直接得到 $abs(f(x))<=M x$，再积分即得同样结论.
]
]

#ezexam.question(label: n => [1994 数一 2（1）、数二 2（1）、数三 2（5）])[
设 $M=integral_(-pi/2)^(pi/2)(sin x)/(1+x^2)cos^4 x dif x$，$N=integral_(-pi/2)^(pi/2)(sin^3 x+cos^4 x)dif x$，$P=integral_(-pi/2)^(pi/2)(x^2 sin^3 x-cos^4 x)dif x$，则有（　）.
#choices[$N<P<M$][$M<P<N$][$N<M<P$][$P<M<N$]
#ezexam.solution(show-number: false)[
D. 利用奇偶性得 $M=0$，$N=integral_(-pi/2)^(pi/2)cos^4 x dif x>0$，$P=-N<0$.
]
]

#ezexam.question(label: n => [1994 数三 1（3）])[
$(dif)/(dif x)(integral_0^(cos 3x)f(t)dif t)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由变上限积分求导及链式法则，答案为 $-3sin 3x f(cos 3x)$.
]
]

#ezexam.question(label: n => [1994 数三 7])[
设 $f(x)$ 在 $[0,1]$ 上连续且递减，证明：当 $0<lambda<1$ 时，$integral_0^lambda f(x)dif x>=lambda integral_0^1 f(x)dif x$.
#ezexam.solution(show-number: false)[
由单调性，$integral_0^lambda f(x)dif x>=lambda f(lambda)$，$integral_lambda^1 f(x)dif x<=(1-lambda)f(lambda)$. 因此
$ integral_0^lambda f(x)dif x-lambda integral_0^1 f(x)dif x=(1-lambda)integral_0^lambda f(x)dif x-lambda integral_lambda^1 f(x)dif x>=0. $
]
]

#ezexam.question(label: n => [1994 数五 2（2）])[
设函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，且 $f(x)>0$，则方程 $integral_a^x f(t)dif t+integral_b^x 1/f(t)dif t=0$ 在开区间 $(a,b)$ 内的根有（　）.
#choices[0个][1个][2个][无穷多个]
#ezexam.solution(show-number: false)[
B. 左端记为 $F(x)$，则 $F(a)<0$、$F(b)>0$，且 $F'(x)=f(x)+1/f(x)>0$. 由零点定理及严格单调性，恰有一根.
]
]

#ezexam.question(label: n => [1995 数一 1（2）、数二 1（2）])[
$(dif)/(dif x)integral_(x^2)^0 x cos(t^2)dif t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
用乘积及变上限积分求导法则，得 $integral_(x^2)^0 cos(t^2)dif t-2x^2 cos(x^4)$.
]
]

#ezexam.question(label: n => [1995 数一 3（2）])[
设函数 $f(x)$ 在区间 $[0,1]$ 上连续，并设 $integral_0^1 f(x)dif x=A$，求 $integral_0^1 dif x integral_x^1 f(x)f(y)dif y$.
#ezexam.solution(show-number: false)[
被积函数关于 $x,y$ 对称，故三角形上的积分为整个单位正方形积分的一半，即 $1/2(integral_0^1 f(x)dif x)^2=A^2/2$.
]
]

#ezexam.question(label: n => [1995 数三 4])[
求函数 $f(x)=integral_0^(x^2)(2-t)e^(-t)dif t$ 的最大值和最小值.
#ezexam.solution(show-number: false)[
$f$ 为偶函数，且 $f'(x)=2x(2-x^2)e^(-x^2)$. 在正半轴上先增后减，$f(0)=0$，$lim_(x arrow infinity)f(x)=1$. 因此在 $x=±sqrt(2)$ 处取得最大值 $1+e^(-2)$；在 $x=0$ 处取得最小值0.
]
]

#ezexam.question(label: n => [1995 数四 4])[
已知连续函数 $f(x)$ 满足 $f(x)=integral_0^(3x)f(t/3)dif t+e^(2x)$，求 $f(x)$.
#ezexam.solution(show-number: false)[
求导得 $f'-3f=2e^(2x)$，由原式得 $f(0)=1$. 方程通解为 $C e^(3x)-2e^(2x)$，故 $C=3$，$f(x)=3e^(3x)-2e^(2x)$.
]
]

#ezexam.question(label: n => [1996 数五 8])[
设 $f(x)$ 在 $[a,b]$ 上连续，在 $(a,b)$ 内可导，且 $1/(b-a)integral_a^b f(x)dif x=f(b)$. 求证：在 $(a,b)$ 内至少存在一点 $xi$，使 $f'(xi)=0$.
#ezexam.solution(show-number: false)[
由积分中值定理，存在 $c in (a,b)$，使 $f(c)=1/(b-a)integral_a^b f(x)dif x=f(b)$. 对 $[c,b]$ 应用罗尔定理，存在 $xi in (c,b) subset (a,b)$，使 $f'(xi)=0$.
]
]

#ezexam.question(label: n => [1997 数一 2（2）])[
设在区间 $[a,b]$ 上 $f(x)>0$、$f'(x)<0$、$f''(x)>0$. 令 $S_1=integral_a^b f(x)dif x$、$S_2=f(b)(b-a)$、$S_3=1/2 [f(a)+f(b)](b-a)$，则（　）.
#choices[$S_1<S_2<S_3$][$S_2<S_1<S_3$][$S_3<S_1<S_2$][$S_2<S_3<S_1$]
#ezexam.solution(show-number: false)[
B. 由严格递减性知 $S_2<S_1$；由 $f''>0$，曲线位于端点弦的下方，故 $S_1<S_3$.
]
]

#ezexam.question(label: n => [1997 数一 2（3）、数二 2（4）])[
设 $F(x)=integral_x^(x+2pi)e^(sin t)sin t dif t$，则 $F(x)$（　）.
#choices[为正常数][为负常数][恒为零][不为常数]
#ezexam.solution(show-number: false)[
A. 被积函数以 $2pi$ 为周期，故积分为常数. 将后半周期换元，可写成 $integral_0^pi (e^(sin t)-e^(-sin t))sin t dif t>0$.
]
]

#ezexam.question(label: n => [1997 数一 5])[
设 $f(x)$ 连续，$phi(x)=integral_0^1 f(x t)dif t$，且 $lim_(x arrow 0)f(x)/x=A$（$A$ 为常数）. 求 $phi'(x)$ 并讨论 $phi'(x)$ 在 $x=0$ 处的连续性.
#ezexam.solution(show-number: false)[
由题设 $f(0)=phi(0)=0$. 当 $x≠0$ 时换元得 $phi(x)=1/x integral_0^x f(u)dif u$，所以
$ phi'(x)=cases((x f(x)-integral_0^x f(u)dif u)/x^2 & quad x≠0,A/2 & quad x=0). $
其中 $phi'(0)=lim_(x arrow 0)(integral_0^x f(u)dif u)/x^2=A/2$. 又
$ lim_(x arrow 0)phi'(x)=A-A/2=A/2=phi'(0), $
故 $phi'$ 在0处连续.
]
]

#ezexam.question(label: n => [1997 数二 2（2）])[
设在区间 $[a,b]$ 上 $f(x)>0$、$f'(x)<0$、$f''(x)>0$. 令 $S_1=integral_a^b f(x)dif x$、$S_2=f(b)(b-a)$、$S_3=1/2 [f(a)+f(b)](b-a)$，则（　）.
#choices[$S_1<S_2<S_3$][$S_2<S_3<S_1$][$S_3<S_1<S_2$][$S_2<S_1<S_3$]
#ezexam.solution(show-number: false)[
D. 由严格递减性知 $S_2<S_1$；由 $f''>0$，曲线位于端点弦的下方，故 $S_1<S_3$.
]
]

#ezexam.question(label: n => [1997 数二 7])[
已知函数 $f(x)$ 连续，且 $lim_(x arrow 0)f(x)/x=2$. 设 $phi(x)=integral_0^1 f(x t)dif t$，求 $phi'(x)$，并讨论 $phi'(x)$ 的连续性.
#ezexam.solution(show-number: false)[
由题设 $f(0)=phi(0)=0$. 当 $x≠0$ 时，$phi(x)=1/x integral_0^x f(u)dif u$，故
$ phi'(x)=cases((x f(x)-integral_0^x f(u)dif u)/x^2 & quad x≠0,1 & quad x=0). $
这里 $phi'(0)=lim_(x arrow 0)(integral_0^x f(u)dif u)/x^2=1$.$x≠0$ 处导函数连续，且 $lim_(x arrow 0)phi'(x)=2-1=1=phi'(0)$，所以 $phi'$ 处处连续.
]
]

#ezexam.question(label: n => [1998 数一 1（3）])[
设 $l$ 为椭圆 $x^2/4+y^2/3=1$，其周长记为 $a$，则 $integral.cont_l (2x y+3x^2+4y^2) dif s=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$12a$.
]
]

#ezexam.question(label: n => [1998 数一 2（1）])[
设 $f(x)$ 连续，则 $frac(dif,dif x) integral_0^x t f(x^2-t^2) dif t=$ （　）.
#choices[$x f(x^2)$.][$-x f(x^2)$.][$2x f(x^2)$.][$-2x f(x^2)$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [1998 数二 1（4）])[
设 $f(x)$ 连续，则 $frac(dif,dif x) integral_0^x t f(x^2-t^2) dif t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x f(x^2)$.
]
]

#ezexam.question(label: n => [1999 数一 1（2）])[
$frac(dif,dif x)integral_0^x sin(x-t)^2 dif t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sin x^2$.
]
]

#ezexam.question(label: n => [2000 数一 9、数二 8])[
设函数 $f(x)$ 在 $[0,pi]$ 上连续，且 $integral_0^pi f(x)dif x=0$，$integral_0^pi f(x)cos x dif x=0$. 试证：在 $(0,pi)$ 内至少存在两个不同的点 $xi_1,xi_2$，使 $f(xi_1)=f(xi_2)=0$.
#ezexam.solution(show-number: false)[
*证法1* 令 $F(x)=integral_0^x f(t)dif t$，$0<=x<=pi$， （1分）
则有 $F(0)=0,F(pi)=0$. 又因为
$ 0&=integral_0^pi f(x)cos x dif x=integral_0^pi cos x dif F(x) \
&=F(x)cos x|_0^pi+integral_0^pi F(x)sin x dif x \
&=integral_0^pi F(x)sin x dif x, $
所以存在 $xi in (0,pi)$，使 $F(xi)sin xi=0$. 因若不然，则在 $(0,pi)$ 内或 $F(x)sin x$ 恒为正，或 $F(x)sin x$ 恒为负，均与 $integral_0^pi F(x)sin x dif x=0$ 矛盾. 但当 $xi in (0,pi)$ 时，$sin xi!=0$，故 $F(xi)=0$. 由上证得 $F(0)=F(xi)=F(pi)=0$（$0<xi<pi$）. （4分）

再对 $F(x)$ 在区间 $[0,xi],[xi,pi]$ 上分别用罗尔定理，知至少存在 $xi_1 in (0,xi),xi_2 in (xi,pi)$，使
$ F'(xi_1)=F'(xi_2)=0, $
即 $f(xi_1)=f(xi_2)=0$. （6分）

*证法2* 由 $integral_0^pi f(x)dif x=0$ 知，存在 $xi_1 in (0,pi)$，使 $f(xi_1)=0$. 因若不然，则在 $(0,pi)$ 内或 $f(x)$ 恒为正，或 $f(x)$ 恒为负，均与 $integral_0^pi f(x)dif x=0$ 矛盾. （1分）

若在 $(0,pi)$ 内 $f(x)=0$ 仅有一个实根 $x=xi_1$，则由 $integral_0^pi f(x)dif x=0$ 推知，$f(x)$ 在 $(0,xi_1)$ 内与 $(xi_1,pi)$ 内异号，不妨设在 $(0,xi_1)$ 内 $f(x)>0$，在 $(xi_1,pi)$ 内 $f(x)<0$. 于是再由 $integral_0^pi f(x)cos x dif x=0$ 与 $integral_0^pi f(x)dif x=0$ 及 $cos x$ 在 $[0,pi]$ 上的单调性知：
$ 0&=integral_0^pi f(x)(cos x-cos xi_1)dif x \
&=integral_0^(xi_1) f(x)(cos x-cos xi_1)dif x+integral_(xi_1)^pi f(x)(cos x-cos xi_1)dif x \
&>0, $
得出矛盾. （5分）

从而推知，在 $(0,pi)$ 内除 $xi_1$ 外，$f(x)=0$ 至少还有另一实根 $xi_2$，故知存在 $xi_1,xi_2 in (0,pi)$，$xi_1!=xi_2$，使 $f(xi_1)=f(xi_2)=0$. （6分）

注：证法1中的 $xi$ 和证法2中的 $xi_1$ 也可用积分中值定理得到.
]
]

#ezexam.question(label: n => [2000 数三 8])[
设函数 $f(x)$ 在 $[0,pi]$ 上连续，且 $integral_0^pi f(x)dif x=0$，$integral_0^pi f(x)cos x dif x=0$. 试证明：在 $(0,pi)$ 内至少存在两个不同的点 $xi_1,xi_2$，使 $f(xi_1)=f(xi_2)=0$.
#ezexam.solution(show-number: false)[
*证法1* 令 $F(x)=integral_0^x f(t)dif t$，$0<=x<=pi$， （1分）
则有 $F(0)=0,F(pi)=0$. 又因为
$ 0&=integral_0^pi f(x)cos x dif x=integral_0^pi cos x dif F(x) \
&=F(x)cos x|_0^pi+integral_0^pi F(x)sin x dif x \
&=integral_0^pi F(x)sin x dif x, $
所以存在 $xi in (0,pi)$，使 $F(xi)sin xi=0$. 因若不然，则在 $(0,pi)$ 内或 $F(x)sin x$ 恒为正，或 $F(x)sin x$ 恒为负，均与 $integral_0^pi F(x)sin x dif x=0$ 矛盾. 但当 $xi in (0,pi)$ 时，$sin xi!=0$，故 $F(xi)=0$. 由上证得 $F(0)=F(xi)=F(pi)=0$（$0<xi<pi$）. （4分）

再对 $F(x)$ 在区间 $[0,xi],[xi,pi]$ 上分别用罗尔定理，知至少存在 $xi_1 in (0,xi),xi_2 in (xi,pi)$，使
$ F'(xi_1)=F'(xi_2)=0, $
即 $f(xi_1)=f(xi_2)=0$. （6分）

*证法2* 由 $integral_0^pi f(x)dif x=0$ 知，存在 $xi_1 in (0,pi)$，使 $f(xi_1)=0$. 因若不然，则在 $(0,pi)$ 内或 $f(x)$ 恒为正，或 $f(x)$ 恒为负，均与 $integral_0^pi f(x)dif x=0$ 矛盾. （1分）

若在 $(0,pi)$ 内 $f(x)=0$ 仅有一个实根 $x=xi_1$，则由 $integral_0^pi f(x)dif x=0$ 推知，$f(x)$ 在 $(0,xi_1)$ 内与 $(xi_1,pi)$ 内反号，不妨设在 $(0,xi_1)$ 内 $f(x)>0$，在 $(xi_1,pi)$ 内 $f(x)<0$. 于是再由 $integral_0^pi f(x)cos x dif x=0$ 与 $integral_0^pi f(x)dif x=0$ 及 $cos x$ 在 $[0,pi]$ 上的单调性知：
$ 0&=integral_0^pi f(x)(cos x-cos xi_1)dif x \
&=integral_0^(xi_1) f(x)(cos x-cos xi_1)dif x+integral_(xi_1)^pi f(x)(cos x-cos xi_1)dif x \
&>0, $
得出矛盾. （5分）

从而推知，在 $(0,pi)$ 内除 $xi_1$ 外，$f(x)=0$ 至少还有另一实根 $xi_2$，故知存在 $xi_1,xi_2 in (0,pi)$，$xi_1!=xi_2$，使 $f(xi_1)=f(xi_2)=0$. （6分）

注：证法1中的 $xi$ 和证法2中的 $xi_1$ 也可用积分中值定理得到.
]
]

#ezexam.question(label: n => [2000 数二 11])[
函数 $f(x)$ 在 $[0,+infinity)$ 上可导，$f(0)=1$，且满足等式
$ f'(x)+f(x)-frac(1,x+1)integral_0^x f(t)dif t=0, $
（1）求导数 $f'(x)$；

（2）证明：当 $x>=0$ 时，成立不等式：$e^(-x)<=f(x)<=1$.
#ezexam.solution(show-number: false)[
（1）由题设知 $(x+1)f'(x)+(x+1)f(x)-integral_0^x f(t)dif t=0$. 上式两边对 $x$ 求导，得 $(x+1)f''(x)=-(x+2)f'(x)$. （2分）

设 $u=f'(x)$，则有 $frac(dif u,dif x)=-frac(x+2,x+1)u$，

解之得 $f'(x)=u=frac(C e^(-x),x+1)$. 由 $f(0)=1$ 及 $f'(0)+f(0)=0$，知 $f'(0)=-1$，从而 $C=-1$，

因此
$ f'(x)=-frac(e^(-x),x+1). quad "（4分）" $
（2）*证法1* 当 $x>=0$ 时，$f'(x)<0$，即 $f(x)$ 单调减少，又 $f(0)=1$，所以
$ f(x)<=f(0)=1. quad "（5分）" $
设 $phi(x)=f(x)-e^(-x)$，则 $phi(0)=0$，$phi'(x)=f'(x)+e^(-x)=frac(x,x+1)e^(-x)$. 当 $x>=0$ 时，$phi'(x)>=0$，即 $phi(x)$ 单调增加，因而
$ phi(x)>=phi(0)=0,quad "即有" f(x)>=e^(-x). $
综上所述，当 $x>=0$ 时，成立不等式 $e^(-x)<=f(x)<=1$. （8分）

*证法2* 由于 $integral_0^x f'(t)dif t=f(x)-f(0)=f(x)-1$，

所以
$ f(x)=1-integral_0^x frac(e^(-t),t+1)dif t. quad "（5分）" $
注意到当 $x>=0$ 时，
$ 0<=integral_0^x frac(e^(-t),t+1)dif t<=integral_0^x e^(-t)dif t=1-e^(-x), quad "（7分）" $
因而 $e^(-x)<=f(x)<=1$. （8分）
]
]

#ezexam.question(label: n => [2001 数一 1（3）])[
交换二次积分的积分次序：$integral_(-1)^0 dif y integral_2^(1-y) f(x,y)dif x=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$integral_1^2 dif x integral_0^(1-x) f(x,y)dif y$.
]
]

#ezexam.question(label: n => [2001 数三 7])[
设 $f(x)$ 在 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且满足
$ f(1)=k integral_0^(1/k) x e^(1-x) f(x) dif x quad (k>1), $
证明至少存在一点 $xi in (0,1)$，使得 $f'(xi)=(1-xi^(-1))f(xi)$.
#ezexam.solution(show-number: false)[
*证* 由 $f(1)=k integral_0^(1/k) x e^(1-x) f(x) dif x$ 及积分中值定理，知至少存在一点 $xi_1 in [0,1/k] subset [0,1)$，使得
$ f(1)=k integral_0^(1/k) x e^(1-x) f(x) dif x=xi_1 e^(1-xi_1) f(xi_1). $
在 $[xi_1,1]$ 上，令 $phi(x)=x e^(1-x) f(x)$. 那么，$phi(x)$ 在 $[xi_1,1]$ 上连续，在 $(xi_1,1)$ 内可导，且 $phi(xi_1)=f(1)=phi(1)$. 由罗尔定理知，至少存在一点 $xi in (xi_1,1) subset (0,1)$，使得
$ phi'(xi)=e^(1-xi) [f(xi)-xi f(xi)+xi f'(xi)]=0, $
即 $f'(xi)=(1-xi^(-1))f(xi)$.
]
]

#ezexam.question(label: n => [2001 数四 7])[
设 $f(x)$ 在区间 $[0,1]$ 上连续，在 $(0,1)$ 内可导，且满足
$ f(1)=3integral_0^(1/3) e^(1-x^2) f(x) dif x, $
证明存在 $xi in (0,1)$，使得 $f'(xi)=2xi f(xi)$.
#ezexam.solution(show-number: false)[
*证* 由积分中值定理，得
$ f(1)=e^(1-xi_1^2) f(xi_1), quad xi_1 in [0,1/3]. $
令 $F(x)=e^(1-x^2) f(x)$，则 $F(x)$ 在 $[xi_1,1]$ 上连续，在 $(xi_1,1)$ 内可导，且
$ F(1)=f(1)=e^(1-xi_1^2) f(xi_1)=F(xi_1). $
由罗尔定理，在 $(xi_1,1)$ 内至少有一点 $xi$，使得
$ F'(xi)=e^(1-xi^2) [f'(xi)-2xi f(xi)]=0. $
于是 $f'(xi)=2xi f(xi)$，$xi in (xi_1,1) subset (0,1)$.
]
]

#ezexam.question(label: n => [2002 数三 8、数四 8])[
设函数 $f(x),g(x)$ 在 $[a,b]$ 上连续，且 $g(x)>0$. 利用闭区间上连续函数性质，证明存在一点 $xi in [a,b]$，使
$ integral_a^b f(x)g(x) dif x=f(xi)integral_a^b g(x) dif x. $
#ezexam.solution(show-number: false)[
*证明* 因为 $f(x),g(x)$ 在 $[a,b]$ 上连续，且 $g(x)>0$，由最值定理，知 $f(x)$ 在 $[a,b]$ 上有最大值 $M$ 和最小值 $m$，即 $m<=f(x)<=M$，故
$ m g(x)<=f(x)g(x)<=M g(x). \
integral_a^b m g(x) dif x<=integral_a^b f(x)g(x) dif x<=integral_a^b M g(x) dif x, \
m<=(integral_a^b f(x)g(x) dif x)/(integral_a^b g(x) dif x)<=M. $
由介值定理知，存在 $xi in [a,b]$，使
$ f(xi)=(integral_a^b f(x)g(x) dif x)/(integral_a^b g(x) dif x), $
即 $integral_a^b f(x)g(x) dif x=f(xi)integral_a^b g(x) dif x$.
]
]

#ezexam.question(label: n => [2003 数二 2（5）])[
设 $I_1=integral_0^(pi/4) (tan x)/x dif x,I_2=integral_0^(pi/4) x/(tan x) dif x$，则（　）.
#choices[$I_1>I_2>1$.][$1>I_1>I_2$.][$I_2>I_1>1$.][$1>I_2>I_1$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2003 数二 10])[
设函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，在开区间 $(a,b)$ 内可导，且 $f'(x)>0$. 若极限 $lim_(x->a^+) f(2x-a)/(x-a)$ 存在，证明：

（1）在 $(a,b)$ 内 $f(x)>0$；

（2）在 $(a,b)$ 内存在点 $xi$，使
$ (b^2-a^2)/(integral_a^b f(x) dif x)=(2xi)/f(xi); $
（3）在 $(a,b)$ 内存在与（2）中 $xi$ 相异的点 $eta$，使
$ f'(eta)(b^2-a^2)=(2xi)/(xi-a) integral_a^b f(x) dif x. $
#ezexam.solution(show-number: false)[
证 （1）因为 $lim_(x->a^+) f(2x-a)/(x-a)$ 存在，故 $lim_(x->a^+) f(2x-a)=0$. 由 $f(x)$ 在 $[a,b]$ 上连续，从而 $f(a)=0$. 又 $f'(x)>0$ 知 $f(x)$ 在 $(a,b)$ 内单调增加，故
$ f(x)>f(a)=0,x in (a,b). $
（2）设 $F(x)=x^2,g(x)=integral_a^x f(t) dif t (a<=x<=b)$，则 $g'(x)=f(x)>0$，故 $F(x),g(x)$ 满足柯西中值定理的条件，于是在 $(a,b)$ 内存在点 $xi$，使
$ (F(b)-F(a))/(g(b)-g(a))=(b^2-a^2)/(integral_a^b f(t) dif t-integral_a^a f(t) dif t)=lr(((x^2)')/((integral_a^x f(t) dif t)'))|_(x=xi), $
即
$ (b^2-a^2)/(integral_a^b f(x) dif x)=(2xi)/f(xi). $
（3）因 $f(xi)=f(xi)-0=f(xi)-f(a)$，在 $[a,xi]$ 上应用拉格朗日中值定理，知在 $(a,xi)$ 内存在一点 $eta$，使 $f(xi)=f'(eta)(xi-a)$，从而由（2）的结论得
$ (b^2-a^2)/(integral_a^b f(x) dif x)=(2xi)/(f'(eta)(xi-a)), $
即有
$ f'(eta)(b^2-a^2)=(2xi)/(xi-a) integral_a^b f(x) dif x. $
]
]

#ezexam.question(label: n => [2004 数三 17])[
设 $f(x),g(x)$ 在 $[a,b]$ 上连续，且满足
$ integral_a^x f(t)dif t>=integral_a^x g(t)dif t,quad x in [a,b), \
integral_a^b f(t)dif t=integral_a^b g(t)dif t. $
证明：$integral_a^b x f(x)dif x<=integral_a^b x g(x)dif x$.
#ezexam.solution(show-number: false)[
证　令 $F(x)=f(x)-g(x),G(x)=integral_a^x F(t)dif t$. 由题设知
$ G(x)>=0,quad x in [a,b], \
G(a)=G(b)=0,G'(x)=F(x), $
从而 $integral_a^b x F(x)dif x=integral_a^b x dif G(x)$
$ =x G(x)|_a^b-integral_a^b G(x)dif x=-integral_a^b G(x)dif x. $
由于 $G(x)>=0,x in [a,b]$，故有 $-integral_a^b G(x)dif x<=0$，即 $integral_a^b x F(x)dif x<=0$，因此 $integral_a^b x f(x)dif x<=integral_a^b x g(x)dif x$.
]
]

#ezexam.question(label: n => [2005 数三 19、数四 19])[
设 $f(x),g(x)$ 在 $[0,1]$ 上的导数连续，且 $f(0)=0,f'(x)>=0,g'(x)>=0$. 证明：对任意 $a in [0,1]$，有
$ integral_0^a g(x)f'(x)dif x+integral_0^1 f(x)g'(x)dif x>=f(a)g(1). $
#ezexam.solution(show-number: false)[
证法1　设
$ F(x)=integral_0^x g(t)f'(t)dif t+integral_0^1 f(t)g'(t)dif t-f(x)g(1),quad x in [0,1], $
则 $F(x)$ 在 $[0,1]$ 上的导数连续，并且
$ F'(x)=g(x)f'(x)-f'(x)g(1)=f'(x)[g(x)-g(1)]. $
由于 $x in [0,1]$ 时，$f'(x)>=0,g'(x)>=0$，因此 $F'(x)<=0$，即 $F(x)$ 在 $[0,1]$ 上单调递减. 注意到
$ F(1)=integral_0^1 g(t)f'(t)dif t+integral_0^1 f(t)g'(t)dif t-f(1)g(1), $
而
$ integral_0^1 g(t)f'(t)dif t=integral_0^1 g(t)dif f(t) \
=lr(g(t)f(t))|_0^1-integral_0^1 f(t)g'(t)dif t \
=f(1)g(1)-integral_0^1 f(t)g'(t)dif t, $
故 $F(1)=0$. 因此 $x in [0,1]$ 时，$F(x)>=0$，由此可得对任意 $a in [0,1]$，有
$ integral_0^a g(x)f'(x)dif x+integral_0^1 f(x)g'(x)dif x>=f(a)g(1). $

证法2　因为
$ integral_0^a g(x)f'(x)dif x=lr(g(x)f(x))|_0^a-integral_0^a f(x)g'(x)dif x \
=f(a)g(a)-integral_0^a f(x)g'(x)dif x, $
则
$ integral_0^a g(x)f'(x)dif x+integral_0^1 f(x)g'(x)dif x \
=f(a)g(a)-integral_0^a f(x)g'(x)dif x+integral_0^1 f(x)g'(x)dif x \
=f(a)g(a)+integral_a^1 f(x)g'(x)dif x. $
由于 $x in [0,1]$ 时，$f'(x)>=0$，因此 $f(x)$ 在 $[0,1]$ 上单调递增，$f(x)>=f(a),x in [a,1]$. 又由于 $x in [0,1]$ 时，$g'(x)>=0$，因此
$ f(x)g'(x)>=f(a)g'(x),quad x in [a,1], $
$ integral_a^1 f(x)g'(x)dif x>=integral_a^1 f(a)g'(x)dif x=f(a)[g(1)-g(a)], $
从而
$ integral_0^a g(x)f'(x)dif x+integral_0^1 f(x)g'(x)dif x
>=f(a)g(a)+f(a)[g(1)-g(a)]=f(a)g(1). $
]
]

#ezexam.question(label: n => [2006 数一 8、数二 11])[
设 $f(x,y)$ 为连续函数，则 $integral_0^(pi/4)dif theta integral_0^1 f(r cos theta,r sin theta)r dif r$ 等于
#choices([$integral_0^(sqrt(2)/2)dif x integral_x^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^(sqrt(2)/2)dif x integral_0^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^(sqrt(2)/2)dif y integral_y^(sqrt(1-y^2))f(x,y)dif x$.],[$integral_0^(sqrt(2)/2)dif y integral_0^(sqrt(1-y^2))f(x,y)dif x$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2006 数二 2])[
设函数 $f(x)=cases(1/x^3 integral_0^x sin(t^2)dif t & x!=0,a & x=0)$ 在 $x=0$ 处连续，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/3$.
]
]

#ezexam.question(label: n => [2006 数四 9])[
设函数 $f(x),g(x)$ 在 $[0,1]$ 上连续，且 $f(x)<=g(x)$，则对任意的 $c in (0,1)$，必有
#choices([$integral_(1/2)^c f(x)dif x>=integral_(1/2)^c g(x)dif x$.],[$integral_(1/2)^c f(x)dif x<=integral_(1/2)^c g(x)dif x$.],[$integral_c^1 f(x)dif x>=integral_c^1 g(x)dif x$.],[$integral_c^1 f(x)dif x<=integral_c^1 g(x)dif x$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2007 数一 3、数二 3、数三 3、数四 3])[
如下图，连续函数 $y=f(x)$ 在区间 $[-3,-2],[2,3]$ 上的图形分别是直径为1的上、下半圆周，在区间 $[-2,0],[0,2]$ 上的图形分别是直径为2的下、上半圆周. 设 $F(x)=integral_0^x f(t)dif t$，则下列结论正确的是
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-3.4,0),(3.7,0),mark:(end:">"));line((0,-1.3),(0,1.6),mark:(end:">"))
 for (c,r,s) in ((-2.5,.5,1),(-1,1,-1),(1,1,1),(2.5,.5,-1)) {
  let pts=range(81).map(i=>{let t=i*180deg/80;(c - r*calc.cos(t),s*r*calc.sin(t))})
  line(..pts)
 }
 for i in (-3,-2,-1,1,2,3){content((i,-.1),[#i],anchor:"north")}
 content((-.1,-.1),$O$,anchor:"north-east");content((3.7,0),$x$,anchor:"north");content((0,1.6),$y$,anchor:"east")
})
#choices([$F(3)=-3/4 F(-2)$.],[$F(3)=5/4 F(2)$.],[$F(-3)=3/4 F(2)$.],[$F(-3)=-5/4 F(-2)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2007 数二 8、数三 4、数四 4])[
设函数 $f(x,y)$ 连续，则二次积分 $integral_(pi/2)^pi dif x integral_(sin x)^1 f(x,y)dif y$ 等于
#choices([$integral_0^1 dif y integral_(pi+arcsin y)^pi f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi-arcsin y)^pi f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi/2)^(pi+arcsin y) f(x,y)dif x$.],[$integral_0^1 dif y integral_(pi/2)^(pi-arcsin y) f(x,y)dif x$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2007 数四 20])[
设函数 $f(x)$ 具有连续的一阶导数，且满足
$ f(x)=integral_0^x (x^2-t^2)f'(t)dif t+x^2, $
求 $f(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解　$ f(x)=x^2 integral_0^x f'(t)dif t-integral_0^x t^2 f'(t)dif t+x^2, $
$ f'(x)=2x integral_0^x f'(t)dif t+x^2 f'(x)-x^2 f'(x)+2x=2x[f(x)-f(0)]+2x. $
由题设知 $f(0)=0$，故有
$ f'(x)-2x f(x)=2x, $
从而得
$ f(x)=e^(-integral -2x dif x)[integral 2x e^(integral -2x dif x)dif x+C] \
=e^(x^2)[integral 2x e^(-x^2)dif x+C] \
=e^(x^2)(-e^(-x^2)+C)=-1+C e^(x^2). $
将 $f(0)=0$ 代入上式，得 $C=1$，所以
$ f(x)=e^(x^2)-1. $
]
]

#ezexam.question(label: n => [2008 数三 1、数四 2])[
设函数 $f(x)$ 在区间 $[-1,1]$ 上连续，则 $x=0$ 是函数 $g(x)=(integral_0^x f(t)dif t)/x$ 的（　）.
#choices([跳跃间断点], [可去间断点], [无穷间断点], [振荡间断点])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2008 数二 20])[
（Ⅰ）证明积分中值定理：若函数 $f(x)$ 在闭区间 $[a,b]$ 上连续，则至少存在一点 $eta in [a,b]$，使得 $integral_a^b f(x)dif x=f(eta)(b-a)$；

（Ⅱ）若函数 $phi(x)$ 具有二阶导数，且满足 $phi(2)>phi(1)$，$phi(2)>integral_2^3 phi(x)dif x$，则至少存在一点 $xi in (1,3)$，使得 $phi''(xi)<0$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）设 $M$ 与 $m$ 是连续函数 $f(x)$ 在 $[a,b]$ 上的最大值与最小值，即
$ m<=f(x)<=M, quad x in [a,b]. $
由定积分性质，有
$ m(b-a)<=integral_a^b f(x)dif x<=M(b-a), $
即 $m<=1/(b-a)integral_a^b f(x)dif x<=M$. 由连续函数介值定理可知，至少存在一点 $eta in [a,b]$，使得 $f(eta)=1/(b-a)integral_a^b f(x)dif x$，即
$ integral_a^b f(x)dif x=f(eta)(b-a). $
（Ⅱ）由（Ⅰ）的结论，可知至少存在一点 $eta in [2,3]$，使
$ integral_2^3 phi(x)dif x=phi(eta)(3-2)=phi(eta). $
又由 $phi(2)>integral_2^3 phi(x)dif x=phi(eta)$ 知，$2<eta<=3$. 对 $phi(x)$ 在 $[1,2]$ 和 $[2,eta]$ 上分别应用拉格朗日中值定理，并注意到 $phi(1)<phi(2)$，$phi(eta)<phi(2)$，得
$ phi'(xi_1)=(phi(2)-phi(1))/(2-1)>0, quad 1<xi_1<2, $
$ phi'(xi_2)=(phi(eta)-phi(2))/(eta-2)<0, quad 2<xi_2<eta<=3. $
在 $[xi_1,xi_2]$ 上对导函数 $phi'(x)$ 应用拉格朗日中值定理，有
$ phi''(xi)=(phi'(xi_2)-phi'(xi_1))/(xi_2-xi_1)<0, quad xi in (xi_1,xi_2) subset (1,3). $
]
]

#ezexam.question(label: n => [2008 数四 11])[
$integral_1^e dif x integral_0^1 x^y ln x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/2$.
]
]

#ezexam.question(label: n => [2008 数四 16])[
设函数 $f(x)=integral_0^1 abs(t(t-x))dif t$（$0<x<1$），求 $f(x)$ 的极值、单调区间及曲线 $y=f(x)$ 的凹凸区间.
#ezexam.solution(show-number: false)[
解　$ f(x)=integral_0^x t(x-t)dif t+integral_x^1 t(t-x)dif t=1/3 x^3-x/2+1/3. $
令 $f'(x)=x^2-1/2=0$，得 $x=sqrt(2)/2$，$x=-sqrt(2)/2$（舍去）. 因 $f''(x)=2x>0$（$0<x<1$），故 $x=sqrt(2)/2$ 为 $f(x)$ 的极小值点，极小值 $f(sqrt(2)/2)=1/3 (1-sqrt(2)/2)$，且曲线 $y=f(x)$ 在 $(0,1)$ 内是凹的. 由 $f'(x)=x^2-1/2$ 知，$f(x)$ 在 $(0,sqrt(2)/2)$ 内单调递减，在 $(sqrt(2)/2,1)$ 内单调递增.
]
]

#ezexam.question(label: n => [2009 数一 3、数二 6、数三 4])[
设函数 $y=f(x)$ 在区间 $[-1,3]$ 上的图形如下，则函数 $F(x)=integral_0^x f(t)dif t$ 的图形为
#import "@preview/cetz:0.5.2": canvas, draw
#canvas({
 import draw: *
 line((-1.3,0),(3.4,0),mark:(end:">"));line((0,-1.5),(0,2.7),mark:(end:">"))
 line((-1,1),(0,1));circle((0,1),radius:.04,fill:white)
 bezier((0,-1),(1,0),(.4,-.7),(.8,-.3));bezier((1,0),(2,2),(1.3,1.1),(1.6,1.7))
 line((2,0),(3,0));circle((2,0),radius:.04,fill:white)
 line((-1,0),(-1,1),stroke:(dash:"dashed"));line((2,0),(2,2),stroke:(dash:"dashed"))
 for i in (-1,1,2,3){content((i,-.15),[#i])}
 content((-.2,-.2),$O$);content((-.15,1),[1]);content((-.15,2),[2]);content((-.2,-1),[−1]);content((3.4,-.15),$x$);content((-.2,2.7),$f(x)$)
})
#let graph-option(k) = canvas({
 import draw: *
 scale(.7)
 line((-1.3,0),(3.4,0),mark:(end:">"));line((0,-1.3),(0,1.8),mark:(end:">"))
 let h=if k==2 {1} else {0}
 line((-1,if k==0 {1} else if k==2 {0} else {-1}),(0,h))
 bezier((0,h),(1,h - 0.75),(.45,h - 0.45),(.75,h - 0.85))
 bezier((1,h - 0.75),(2,if k==1 {.5} else if k==2 {1.5} else {.5}),(1.35,h - 0.7),(1.7,h + 0.05))
 if k==1 {line((2,0),(3,0));line((2,0),(2,.5),stroke:(dash:"dashed"))} else {line((2,if k==2 {1.5} else {.5}),(3,if k==2 {1.5} else {.5}))}
 for i in (-1,1,2,3){content((i,-.12),[#i])}
 content((-.15,-.15),$O$);content((3.4,-.1),$x$);content((-.2,1.8),$F(x)$)
})
#choices(columns: 2, box(graph-option(0)), box(graph-option(1)), box(graph-option(2)), box(graph-option(3)))
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2009 数三 3])[
使不等式 $integral_1^x (sin t)/t dif t>ln x$ 成立的 $x$ 的范围是
#choices([$(0,1)$.],[$(1,pi/2)$.],[$(pi/2,pi)$.],[$(pi,+infinity)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2009 数二 4])[
设函数 $f(x,y)$ 连续，则 $integral_1^2 dif x integral_x^2 f(x,y)dif y+integral_1^2 dif y integral_2^(4-y)f(x,y)dif x=$
#choices([$integral_1^2 dif x integral_1^(4-x)f(x,y)dif y$.],[$integral_1^2 dif x integral_x^(4-x)f(x,y)dif y$.],[$integral_1^2 dif y integral_1^(4-y)f(x,y)dif x$.],[$integral_1^2 dif y integral_y^2 f(x,y)dif x$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2010 数一 16、数二 15])[
求函数 $f(x)=integral_1^(x^2)(x^2-t)e^(-t^2)dif t$ 的单调区间与极值.
#ezexam.solution(show-number: false)[
解　$f(x)$ 的定义域为 $(-infinity,+infinity)$，由于
$ f(x)=x^2 integral_1^(x^2)e^(-t^2)dif t-integral_1^(x^2)t e^(-t^2)dif t, $
$ f'(x)=2x integral_1^(x^2)e^(-t^2)dif t+2x^3 e^(-x^4)-2x^3 e^(-x^4) \
=2x integral_1^(x^2)e^(-t^2)dif t, $
所以 $f(x)$ 的驻点为 $x=0,plus.minus 1$. 列表讨论如下：
#table(columns:8,[$x$],[$(-infinity,-1)$],[−1],[$(-1,0)$],[0],[$(0,1)$],[1],[$(1,+infinity)$],[$f'(x)$],[−],[0],[+],[0],[−],[0],[+],[$f(x)$],[↘],[极小],[↗],[极大],[↘],[极小],[↗])
因此，$f(x)$ 的单调增加区间为 $(-1,0)$ 及 $(1,+infinity)$，单调减少区间为 $(-infinity,-1)$ 及 $(0,1)$；极小值为 $f(plus.minus 1)=0$，极大值为 $f(0)=integral_0^1 t e^(-t^2)dif t=1/2(1-e^(-1))$.
]
]

#ezexam.question(label: n => [2010 数三 19])[
设函数 $f(x)$ 在 $[0,3]$ 上连续，在 $(0,3)$ 内存在二阶导数，且 $2f(0)=integral_0^2 f(x)dif x=f(2)+f(3)$.

（Ⅰ）证明存在 $eta in(0,2)$，使 $f(eta)=f(0)$；

（Ⅱ）证明存在 $xi in(0,3)$，使 $f''(xi)=0$.
#ezexam.solution(show-number: false)[
证　（Ⅰ）设 $F(x)=integral_0^x f(t)dif t(0<=x<=2)$，则 $integral_0^2 f(x)dif x=F(2)-F(0)$. 根据拉格朗日中值定理，存在 $eta in(0,2)$，使 $F(2)-F(0)=2F'(eta)=2f(eta)$，即 $integral_0^2 f(x)dif x=2f(eta)$. 由题设知 $integral_0^2 f(x)dif x=2f(0)$，故 $f(eta)=f(0)$.
（Ⅱ）$(f(2)+f(3))/2$ 介于 $f(x)$ 在 $[2,3]$ 上的最小值与最大值之间，根据连续函数的介值定理，存在 $zeta in[2,3]$，使 $f(zeta)=(f(2)+f(3))/2$. 由题设 $(f(2)+f(3))/2=f(0)$，故 $f(zeta)=f(0)$. 由于 $f(0)=f(eta)=f(zeta)$，且 $0<eta<zeta<=3$，根据罗尔定理，存在 $xi_1 in(0,eta),xi_2 in(eta,zeta)$，使 $f'(xi_1)=0,f'(xi_2)=0$，从而存在 $xi in(xi_1,xi_2) subset (0,3)$，使得 $f''(xi)=0$.
]
]

#ezexam.question(label: n => [2011 数一 4、数二 6、数三 4])[
设 $I=integral_0^(pi/4)ln(sin x)dif x,J=integral_0^(pi/4)ln(cot x)dif x,K=integral_0^(pi/4)ln(cos x)dif x$，则 $I,J,K$ 的大小关系为
#choices([$I<J<K$.],[$I<K<J$.],[$J<I<K$.],[$K<I<J$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2012 数一 4、数二 4])[
设 $I_k=integral_0^(k pi)e^(x^2)sin x dif x (k=1,2,3)$，则有
#choices([$I_1<I_2<I_3$.],[$I_3<I_2<I_1$.],[$I_2<I_3<I_1$.],[$I_2<I_1<I_3$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数三 3])[
设函数 $f(t)$ 连续，则二次积分 $integral_0^(pi/2)dif theta integral_(2cos theta)^2 f(r^2)r dif r=$
#choices([$integral_0^2 dif x integral_sqrt(2x-x^2)^sqrt(4-x^2)sqrt(x^2+y^2)f(x^2+y^2)dif y$.],[$integral_0^2 dif x integral_sqrt(2x-x^2)^sqrt(4-x^2)f(x^2+y^2)dif y$.],[$integral_0^2 dif y integral_(1+sqrt(1-y^2))^sqrt(4-y^2)sqrt(x^2+y^2)f(x^2+y^2)dif x$.],[$integral_0^2 dif y integral_(1+sqrt(1-y^2))^sqrt(4-y^2)f(x^2+y^2)dif x$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2012 数二 19、数三 19])[
已知函数 $f(x)$ 满足方程 $f''(x)+f'(x)-2f(x)=0$ 及 $f''(x)+f(x)=2e^x$.

（Ⅰ）求 $f(x)$ 的表达式；

（Ⅱ）求曲线 $y=f(x^2)integral_0^x f(-t^2)dif t$ 的拐点.
#ezexam.solution(show-number: false)[
解　（Ⅰ）联立 $cases(f''(x)+f'(x)-2f(x)=0,f''(x)+f(x)=2e^x)$，得 $f'(x)-3f(x)=-2e^x$. 因此
$ f(x)=e^(integral 3dif x)[integral(-2e^x)e^(-integral 3dif x)dif x+C]=e^x+C e^(3x), $
代入 $f''(x)+f(x)=2e^x$，得 $C=0$，所以 $f(x)=e^x$.

（Ⅱ）
$ y&=f(x^2)integral_0^x f(-t^2)dif t=e^(x^2)integral_0^x e^(-t^2)dif t, \
 y'&=2x e^(x^2)integral_0^x e^(-t^2)dif t+1, \
 y''&=2x+2(1+2x^2)e^(x^2)integral_0^x e^(-t^2)dif t. $
当 $x<0$ 时，$y''<0$；当 $x>0$ 时，$y''>0$. 又 $y(0)=0$，所以曲线的拐点为 $(0,0)$.
]
]

#ezexam.question(label: n => [2013 数一 4])[
设 $L_1,L_2,L_3,L_4$ 分别为圆周 $x^2+y^2=1$、圆周 $x^2+y^2=2$、椭圆 $x^2+2y^2=2$ 和椭圆 $2x^2+y^2=2$，方向均为逆时针方向. 记 $I_i=integral_(L_i)(y+y^3/6)dif x+(2x-x^3/3)dif y$，则 $I_1,I_2,I_3,I_4$ 中最大的为
#choices([$I_1$.],[$I_2$.],[$I_3$.],[$I_4$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2014 数一 3])[
设 $f(x,y)$ 是连续函数，则 $integral_0^1 dif y integral_(-sqrt(1-y^2))^(1-y)f(x,y)dif x=$
#choices([$integral_0^1 dif x integral_0^(x-1)f(x,y)dif y+integral_(-1)^0 dif x integral_0^(sqrt(1-x^2))f(x,y)dif y$.],[$integral_0^1 dif x integral_0^(1-x)f(x,y)dif y+integral_(-1)^0 dif x integral_(-sqrt(1-x^2))^0 f(x,y)dif y$.],[$integral_0^(pi/2)dif theta integral_0^(1/(cos theta+sin theta))f(r cos theta,r sin theta)dif r+integral_(pi/2)^pi dif theta integral_0^1 f(r cos theta,r sin theta)dif r$.],[$integral_0^(pi/2)dif theta integral_0^(1/(cos theta+sin theta))f(r cos theta,r sin theta)r dif r+integral_(pi/2)^pi dif theta integral_0^1 f(r cos theta,r sin theta)r dif r$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2014 数一 4])[
若 $integral_(-pi)^pi(x-a_1 cos x-b_1 sin x)^2 dif x=min_(a,b in bold(upright(R))){integral_(-pi)^pi(x-a cos x-b sin x)^2 dif x}$，则 $a_1 cos x+b_1 sin x=$
#choices([$2sin x$.],[$2cos x$.],[$2pi sin x$.],[$2pi cos x$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2014 数三 12])[
二次积分 $integral_0^1 dif y integral_y^1(e^(x^2)/x-e^(y^2))dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(e-1)/2$.
]
]

#ezexam.question(label: n => [2014 数二 19、数三 19])[
设函数 $f(x),g(x)$ 在区间 $[a,b]$ 上连续，且 $f(x)$ 单调增加，$0<=g(x)<=1$. 证明：

（Ⅰ）$0<=integral_a^x g(t)dif t<=x-a,x in [a,b]$；

（Ⅱ）$integral_a^(a+integral_a^b g(t)dif t)f(x)dif x<=integral_a^b f(x)g(x)dif x$.
#ezexam.solution(show-number: false)[
（Ⅰ）因为 $0<=g(x)<=1$，所以当 $x in [a,b]$ 时，有
$ integral_a^x 0 dif t<=integral_a^x g(t)dif t<=integral_a^x 1 dif t, $
即 $0<=integral_a^x g(t)dif t<=x-a$.

（Ⅱ）令
$ F(x)=integral_a^(a+integral_a^x g(u)dif u)f(t)dif t-integral_a^x f(t)g(t)dif t,quad x in [a,b]. $
因为 $f(x),g(x)$ 在区间 $[a,b]$ 上连续，所以 $F(x)$ 在区间 $[a,b]$ 上可导，且
$ F'(x)=[f(a+integral_a^x g(u)dif u)-f(x)]g(x). $
由（Ⅰ）知 $a+integral_a^x g(u)dif u<=x$，又因为 $f(x)$ 单调增加，且 $g(x)>=0$，所以 $F'(x)<=0$，从而 $F(x)$ 在区间 $[a,b]$ 上单调减少. 又 $F(a)=0$，故 $F(b)<=0$，即
$ integral_a^(a+integral_a^b g(t)dif t)f(x)dif x<=integral_a^b f(x)g(x)dif x. $
]
]

#ezexam.question(label: n => [2015 数二 11、数三 10])[
设函数 $f(x)$ 连续，$phi(x)=integral_0^(x^2)x f(t)dif t$. 若 $phi(1)=1,phi'(1)=5$，则 $f(1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2015 数二 19])[
已知函数 $f(x)=integral_x^1 sqrt(1+t^2)dif t+integral_1^(x^2)sqrt(1+t)dif t$，求 $f(x)$ 零点的个数.
#ezexam.solution(show-number: false)[
$f'(x)=-sqrt(1+x^2)+2x sqrt(1+x^2)$，令 $f'(x)=0$，得驻点 $x=1/2$. 当 $x<1/2$ 时，$f'(x)<0,f(x)$ 单调减少；当 $x>1/2$ 时，$f'(x)>0,f(x)$ 单调增加. 因为 $f(1)=0$，所以 $f(x)$ 在 $(1/2,+infinity)$ 存在唯一零点. 又 $f(1/2)<f(1)=0,lim_(x->-infinity)f(x)=+infinity$，所以 $f(x)$ 在 $(-infinity,1/2)$ 存在唯一零点. 综上可知 $f(x)$ 有且仅有 2 个零点.
]
]

#ezexam.question(label: n => [2016 数三 18])[
设函数 $f(x)$ 连续，且满足
$ integral_0^x f(x-t)dif t=integral_0^x(x-t)f(t)dif t+e^(-x)-1, $
求 $f(x)$.
#ezexam.solution(show-number: false)[
解　令 $u=x-t$，则 $integral_0^x f(x-t)dif t=integral_0^x f(u)dif u$. 由题设 $integral_0^x f(u)dif u=x integral_0^x f(t)dif t-integral_0^x t f(t)dif t+e^(-x)-1$，
求导得 $f(x)=integral_0^x f(t)dif t-e^(-x)$，且 $f(0)=-1$. 因此 $f'(x)-f(x)=e^(-x)$，从而
$ f(x)=e^(integral dif x)(C+integral e^(-x)e^(-integral dif x)dif x)=C e^x-e^(-x)/2. $
由 $f(0)=-1$，得 $C=-1/2$，所以 $f(x)=-1/2(e^x+e^(-x))$.
]
]

#ezexam.question(label: n => [2017 数二 2])[
设二阶可导函数 $f(x)$ 满足 $f(1)=f(-1)=1$，$f(0)=-1$，且 $f''(x)>0$，则（　）.
#choices([$integral_(-1)^1 f(x)dif x>0$],[$integral_(-1)^1 f(x)dif x<0$],[$integral_(-1)^0 f(x)dif x>integral_0^1 f(x)dif x$],[$integral_(-1)^0 f(x)dif x<integral_0^1 f(x)dif x$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2017 数二 13])[
$integral_0^1 dif y integral_y^1 tan x/x dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-ln cos 1$.
]
]

#ezexam.question(label: n => [2018 数一 4、数二 5、数三 3])[
设 $M=integral_(-pi/2)^(pi/2) (1+x)^2/(1+x^2) dif x$，$N=integral_(-pi/2)^(pi/2) (1+x)/e^x dif x$，$K=integral_(-pi/2)^(pi/2) (1+sqrt(cos x)) dif x$，则（　）.
#choices([$M>N>K$], [$M>K>N$], [$K>M>N$], [$K>N>M$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2018 数二 4、数三 2])[
设函数 $f(x)$ 在 $[0,1]$ 上二阶可导，且 $integral_0^1 f(x) dif x=0$，则（　）.
#choices([当 $f'(x)<0$ 时，$f(1/2)<0$.], [当 $f''(x)<0$ 时，$f(1/2)<0$.], [当 $f'(x)>0$ 时，$f(1/2)<0$.], [当 $f''(x)>0$ 时，$f(1/2)<0$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2018 数二 6])[
$integral_(-1)^0 dif x integral_(-x)^(2-x^2) (1-x y) dif y+integral_0^1 dif x integral_x^(2-x^2) (1-x y) dif y=$（　）.
#choices([$5/3$], [$5/6$], [$7/3$], [$7/6$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2019 数一 18、数三 19])[
设 $a_n=integral_0^1 x^n sqrt(1-x^2)dif x$（$n=0,1,2,dots$）.

（1）证明：数列 $a_n$ 单调减少，且 $a_n=(n-1)/(n+2)a_(n-2)$（$n=2,3,dots$）；

（2）求 $lim_(n->infinity)a_n/a_(n-1)$.
#ezexam.solution(show-number: false)[
（1）$a_(n+1)-a_n=integral_0^1 x^n(x-1)sqrt(1-x^2)dif x<0$，故单调减少. 分部积分得
$ a_n=-1/3 [x^(n-1)(1-x^2)^(3/2)]_0^1+(n-1)/3 integral_0^1 x^(n-2)(1-x^2)^(3/2)dif x
=(n-1)/3 a_(n-2)-(n-1)/3 a_n. $
整理得 $a_n=(n-1)/(n+2)a_(n-2)$.

（2）由单调性及 $a_n>0$，
$ (n-1)/(n+2)<a_n/a_(n-1)<1. $
由夹逼准则，所求极限为1.
]
]

#ezexam.question(label: n => [2019 数三 11])[
已知函数 $f(x)=integral_1^x sqrt(1+t^4)dif t$，则 $integral_0^1 x^3 f(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$(1-2sqrt(2))/18$.
]
]

#ezexam.question(label: n => [2019 数二 13])[
设函数 $f(x)=x integral_1^x (sin t^2)/t dif t$，则 $integral_0^1 f(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$(cos 1-1)/4$.
]
]

#ezexam.question(label: n => [2019 数二 21])[
已知函数 $f(x)$ 在 $[0,1]$ 上具有二阶导数，且 $f(0)=0,f(1)=1$，$integral_0^1 f(x)dif x=1$. 证明：

（1）存在 $xi in (0,1)$，使得 $f'(xi)=0$；

（2）存在 $eta in (0,1)$，使得 $f''(eta)<-2$.
#ezexam.solution(show-number: false)[
（1）由 $f$ 连续且 $f(0)=0$，存在 $delta in (0,1)$，使 $0<=x<=delta$ 时 $f(x)<1/2$. 若处处 $f(x)<=1$，则
$ integral_0^1 f(x)dif x<=delta/2+(1-delta)=1-delta/2<1, $
矛盾. 故最大值大于1，由端点值可知最大值在内点 $xi$ 取到，且 $f'(xi)=0,f(xi)>1$.

（2）在 $[0,xi]$ 上使用泰勒公式，存在 $eta in (0,xi)$，使
$ 0=f(0)=f(xi)-xi f'(xi)+1/2 xi^2 f''(eta). $
故 $f''(eta)=-2f(xi)/xi^2<-2$.
]
]

#ezexam.question(label: n => [2020 数一 1、数二 1])[
当 $x->0^+$ 时，下列无穷小量中最高阶的是（　）.
#choices([$integral_0^x(e^(t^2)-1)dif t$.],[$integral_0^x ln(1+sqrt(t^3))dif t$.],[$integral_0^(sin x)sin t^2 dif t$.],[$integral_0^(1-cos x)sqrt(sin^3 t)dif t$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2020 数三 3])[
设奇函数 $f(x)$ 在 $(-infinity,+infinity)$ 上具有连续导数，则（　）.
#choices([$integral_0^x [cos f(t)+f'(t)]dif t$ 是奇函数.],[$integral_0^x [cos f(t)+f'(t)]dif t$ 是偶函数.],[$integral_0^x [cos f'(t)+f(t)]dif t$ 是奇函数.],[$integral_0^x [cos f'(t)+f(t)]dif t$ 是偶函数.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2020 数二 3])[
求 $integral_0^1 (arcsin sqrt(x))/sqrt(x(1-x))dif x=$（　）.
#choices([$pi^2/4$.],[$pi^2/8$.],[$pi/4$.],[$pi/8$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2020 数二 10])[
求 $integral_0^1 dif y integral_(sqrt(y))^1 sqrt(x^3+1)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$2/9(2sqrt(2)-1)$.
]
]

#ezexam.question(label: n => [2020 数二 16])[
已知函数 $f(x)$ 连续且 $lim_(x->0)f(x)/x=1$，$g(x)=integral_0^1 f(x t)dif t$，求 $g'(x)$ 并证明 $g'(x)$ 在 $x=0$ 处连续.
#ezexam.solution(show-number: false)[
由已知极限及连续性，$f(0)=0$，故 $g(0)=0$. 当 $x!=0$ 时，换元 $u=x t$ 得 $g(x)=1/x integral_0^x f(u)dif u$，故
$ g'(x)=f(x)/x-1/x^2 integral_0^x f(u)dif u. $
由导数定义及洛必达法则，
$ g'(0)=lim_(x->0)frac(integral_0^x f(u)dif u,x^2)=lim_(x->0)f(x)/(2x)=1/2. $
又 $lim_(x->0)g'(x)=1-1/2=1/2=g'(0)$，故在0处连续.
]
]

#ezexam.question(label: n => [2020 数二 20])[
设函数 $f(x)=integral_1^x e^(t^2)dif t$.

（1）证明：存在 $xi in (1,2)$，使得 $f(xi)=(2-xi)e^(xi^2)$；

（2）证明：存在 $eta in (1,2)$，使得 $f(2)=ln 2 dot eta e^(eta^2)$.
#ezexam.solution(show-number: false)[
（1）因为 $f(1)=0$、$f'(x)=e^(x^2)>0$，故 $f(2)>0$. 令 $g(x)=f(x)-(2-x)e^(x^2)$，则 $g(1)<0,g(2)>0$. 由零点定理存在 $xi in (1,2)$，使 $g(xi)=0$，即所求等式.

（2）在 $[1,2]$ 上对 $f(x)$ 与 $ln x$ 应用柯西中值定理，存在 $eta in (1,2)$，使
$ (f(2)-f(1))/(ln 2-ln 1)=f'(eta)/(1/eta)=eta e^(eta^2). $
即 $f(2)=ln 2 dot eta e^(eta^2)$.
]
]

#ezexam.question(label: n => [2021 数一 17、数二 17])[
求极限 $lim_(x->0)[(1+integral_0^x e^(t^2)dif t)/(e^x-1)-1/(sin x)]$.
#ezexam.solution(show-number: false)[
通分并利用等价无穷小量，原极限等于
$ lim_(x->0)frac((1+integral_0^x e^(t^2)dif t)sin x-e^x+1,x^2). $
洛必达法则得
$ lim_(x->0)frac((1+integral_0^x e^(t^2)dif t)cos x+e^(x^2)sin x-e^x,2x)
=lim_(x->0)frac((1+integral_0^x e^(t^2)dif t)cos x-e^x,2x)+1/2. $
对前项再用洛必达法则得0，故极限为 $1/2$.
]
]

#ezexam.question(label: n => [2021 数二 1、数三 1])[
当 $x->0$ 时，$integral_0^(x^2)(e^(t^3)-1)dif t$ 是 $x^7$ 的（　）.
#choices([低阶无穷小.],[等价无穷小.],[高阶无穷小.],[同阶但非等价无穷小.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2021 数三 12])[
求 $integral_(sqrt(5))^5 x/sqrt(abs(x^2-9))dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$6$.
]
]

#ezexam.question(label: n => [2021 数二 14])[
已知函数 $f(t)=integral_1^(t^2)dif x integral_(sqrt(x))^t sin(x/y)dif y$，则 $f'(pi/2)=$#fillin[].
#ezexam.solution(show-number: false)[
$pi/2 cos(2/pi)$.
]
]

#ezexam.question(label: n => [2022 数一 4、数二 7、数三 4])[
已知 $I_1=integral_0^1 x/(2(1+cos x))dif x$，$I_2=integral_0^1 ln(1+x)/(1+cos x)dif x$，$I_3=integral_0^1 2x/(1+sin x)dif x$，则（　）.
#choices([$I_1<I_2<I_3$.],[$I_2<I_1<I_3$.],[$I_1<I_3<I_2$.],[$I_3<I_2<I_1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2022 数一 12])[
求 $integral_1^(e^2)(ln x)/sqrt(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$4$. 分析　本题考查分部积分法、基本积分公式与牛顿—莱布尼茨公式. 解　
$ integral_1^(e^2)(ln x)/sqrt(x)dif x=2sqrt(x)ln x|_1^(e^2)-integral_1^(e^2)2sqrt(x)/x dif x=2e ln e^2-4sqrt(x)|_1^(e^2)=4. $

典型错误　对数运算不熟练，不能正确化简.
]
]

#ezexam.question(label: n => [2022 数一 20、数二 21])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内具有2阶连续导数. 证明：$f''(x)>=0$ 的充分必要条件是：对不同的实数 $a,b$，$f((a+b)/2)<=1/(b-a)integral_a^b f(x)dif x$.
#ezexam.solution(show-number: false)[
必要性：记 $c=(a+b)/2$，由泰勒公式及 $f''>=0$，有 $f(x)>=f(c)+f'(c)(x-c)$. 对 $a<b$ 在 $[a,b]$ 上积分，线性项积分为0，得 $integral_a^b f(x)dif x>=f(c)(b-a)$，即所求不等式. $a>b$ 时同理. 充分性：若某点 $x_0$ 有 $f''(x_0)<0$，由连续性存在 $delta>0$，使 $[x_0-delta,x_0+delta]$ 内 $f''<0$. 对 $0<abs(x-x_0)<=delta$，泰勒公式得 $f(x)<f(x_0)+f'(x_0)(x-x_0)$. 在该对称区间积分，得到
$ 1/(2delta)integral_(x_0-delta)^(x_0+delta)f(x)dif x<f(x_0), $
与题设不等式矛盾. 故处处 $f''>=0$. 必要性另证　由 $f''>=0$，$f'$ 单调不减. 记 $c=(a+b)/2$，由牛顿—莱布尼茨公式得
$ f(x)-f(c)=integral_c^x f'(t)dif t>=f'(c)(x-c). $
在两端点之间积分，即得所求不等式. 充分性另证　对任意 $x_0$ 和 $delta>0$，条件给出 $integral_(x_0-delta)^(x_0+delta)f(x)dif x-2delta f(x_0)>=0$. 连续用洛必达法则，
$ lim_(delta->0^+)(integral_(x_0-delta)^(x_0+delta)f(x)dif x-2delta f(x_0))/delta^3 $
$ =lim_(delta->0^+)(f(x_0+delta)+f(x_0-delta)-2f(x_0))/(3delta^2) $
$ =lim_(delta->0^+)(f'(x_0+delta)-f'(x_0-delta))/(6delta)=f''(x_0)/3. $
所以 $f''(x_0)>=0$，由任意性得结论. 典型错误　不会运用条件 $f''>=0$；泰勒公式的展开点或余项错误；混淆充分性与必要性.
]
]

#ezexam.question(label: n => [2022 数二 4、数三 3])[
设函数 $f(t)$ 连续，令 $F(x,y)=integral_0^(x-y)(x-y-t)f(t)dif t$，则（　）.
#choices([$F_x=F_y,F_(x x)=F_(y y)$.],[$F_x=F_y,F_(x x)=-F_(y y)$.],[$F_x=-F_y,F_(x x)=F_(y y)$.],[$F_x=-F_y,F_(x x)=-F_(y y)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数三 12])[
求 $integral_0^2 (2x-4)/(x^2+2x+4)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$ln 3-pi/sqrt(3)$. 分析　本题考查有理函数积分. 解　
$ integral_0^2(2x-4)/(x^2+2x+4)dif x=integral_0^2(2x+2)/(x^2+2x+4)dif x-integral_0^2 6/((x+1)^2+3)dif x $
$ =[ln(x^2+2x+4)-6/sqrt(3)arctan((x+1)/sqrt(3))]|_0^2=ln 3-pi/sqrt(3). $

典型错误　反正切基本积分公式不熟悉；运算出错.
]
]

#ezexam.question(label: n => [2022 数二 2])[
求 $integral_0^2 dif y integral_y^2 y/sqrt(1+x^3)dif x=$（　）.
#choices([$sqrt(2)/6$.],[$1/3$.],[$sqrt(2)/3$.],[$2/3$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数二 13])[
求 $integral_0^1 (2x+3)/(x^2-x+1)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$8sqrt(3)pi/9$. 分析　本题考查定积分性质与有理函数积分. 解　将被积函数拆分为
$ (2x+3)/(x^2-x+1)=(2x-1)/(x^2-x+1)+4/((x-1/2)^2+3/4). $
第一项在 $[0,1]$ 积分为0，第二项积分得
$ 8/sqrt(3)arctan((2x-1)/sqrt(3))|_0^1=8sqrt(3)pi/9. $

典型错误　没有利用对称性；不熟悉反正切基本积分公式.
]
]

#ezexam.question(label: n => [2023 数一 14、数二 15])[
设连续函数 $f(x)$ 满足 $f(x+2)-f(x)=x$，$integral_0^2 f(x)dif x=0$，则 $integral_1^3 f(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$1/2$. 分析　本题考查定积分的区间可加性、变量替换及相关计算. 解法1　
$ integral_1^3 f(x) dif x=integral_0^2 f(x) dif x-integral_0^1 f(x) dif x+integral_2^3 f(x) dif x. $
作 $x=t+2$，并利用已知条件，得
$ integral_1^3 f(x) dif x=integral_0^1[f(t+2)-f(t)]dif t=integral_0^1 t dif t=1/2. $

解法2　取差分方程 $f(x+2)-f(x)=x$ 的解 $f(x)=1/4 x^2-1/2 x+C$，由 $integral_0^2 f(x)dif x=0$ 得 $C=1/6$，代入计算仍得 $1/2$. 典型错误　找不到正确的区间分割与变量替换，或计算出错.
]
]

#ezexam.question(label: n => [2024 数一 1])[
已知函数 $f(x)=integral_0^x e^(cos t) dif t$，$g(x)=integral_0^(sin x) e^(t^2) dif t$，则（　）.
#choices([$f(x)$ 是奇函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是奇函数.],[$f(x)$ 与 $g(x)$ 均是奇函数.],[$f(x)$ 与 $g(x)$ 均是周期函数.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2024 数一 19、数二 21、数三 20])[
设函数 $f(x)$ 具有2阶导数，且 $f'(0)=f'(1)$，$abs(f''(x))<=1$. 证明：

（1）当 $x in (0,1)$ 时，$abs(f(x)-f(0)(1-x)-f(1)x)<=x(1-x)/2$；

（2）$abs(integral_0^1 f(x) dif x-(f(0)+f(1))/2)<=1/12$.
#ezexam.solution(show-number: false)[
解　（1）因为 $f(x)$ 具有2阶导数，当 $x in (0,1)$ 时，根据泰勒公式，存在 $xi_1,xi_2 in (0,1)$，使得
$ f(x)=f(0)+f'(0)x+1/2 f''(xi_1)x^2， $
$ f(x)=f(1)+f'(1)(x-1)+1/2 f''(xi_2)(x-1)^2. $
所以
$ (x-1)f(x)=f(0)(x-1)+f'(0)x(x-1)+1/2 f''(xi_1)x^2(x-1)， $
$ x f(x)=f(1)x+f'(1)(x-1)x+1/2 f''(xi_2)(x-1)^2 x. $
因为 $f'(0)=f'(1)$，所以
$ f(x)-f(0)(1-x)-f(1)x=x(1-x)/2 [x f''(xi_1)+(1-x)f''(xi_2)]. $
又因为 $abs(f''(x))<=1$，所以当 $x in (0,1)$ 时，
$ abs(f(x)-f(0)(1-x)-f(1)x)<=x(1-x)/2 [x abs(f''(xi_1))+(1-x)abs(f''(xi_2))] $
$ <=x(1-x)/2. $
（2）因为
$ integral_0^1 [f(x)-f(0)(1-x)-f(1)x] dif x=integral_0^1 f(x) dif x-(f(0)+f(1))/2， $
所以由定积分的性质和（1）可得
$ abs(integral_0^1 f(x) dif x-(f(0)+f(1))/2)<=integral_0^1 abs(f(x)-f(0)(1-x)-f(1)x) dif x $
$ <=integral_0^1 x(1-x)/2 dif x=1/12. $
]
]

#ezexam.question(label: n => [2024 数三 2])[
设 $I=integral_a^(a+k pi) abs(sin x) dif x$，$k$ 为整数，则 $I$ 的值（　）.
#choices([只与 $a$ 有关.],[只与 $k$ 有关.],[与 $a,k$ 均有关.],[与 $a,k$ 均无关.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2024 数二 6、数三 3])[
设 $f(x,y)$ 是连续函数，则 $integral_(pi/6)^(pi/2) dif x integral_(sin x)^1 f(x,y) dif y=$（　）.
#choices([$integral_(1/2)^1 dif y integral_(pi/6)^(arcsin y) f(x,y) dif x$],[$integral_(1/2)^1 dif y integral_(arcsin y)^(pi/2) f(x,y) dif x$],[$integral_0^(1/2) dif y integral_(pi/6)^(arcsin y) f(x,y) dif x$],[$integral_0^(1/2) dif y integral_(arcsin y)^(pi/2) f(x,y) dif x$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数三 11])[
当 $x->0$ 时，$integral_0^x ((1+t^2)sin t^2)/(1+cos^2 t) dif t$ 与 $x^k$ 是同阶无穷小，则 $k=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3$.
]
]

#ezexam.question(label: n => [2024 数二 3])[
设函数 $f(x)=integral_0^(sin x) sin t^3 dif t$，$g(x)=integral_0^x f(t) dif t$，则（　）.
#choices([$f(x)$ 是奇函数，$g(x)$ 是奇函数.],[$f(x)$ 是奇函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是偶函数.],[$f(x)$ 是偶函数，$g(x)$ 是奇函数.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2025 数一 1、数二 2、数三 2])[
已知函数 $f(x)=integral_0^x e^(t^2) sin t dif t$，$g(x)=integral_0^x e^(t^2) dif t dot sin^2 x$，则（　）.
#choices([$x=0$ 是 $f(x)$ 的极值点，也是 $g(x)$ 的极值点.],[$x=0$ 是 $f(x)$ 的极值点，$(0,0)$ 是曲线 $y=g(x)$ 的拐点.],[$x=0$ 是 $g(x)$ 的极值点，$(0,0)$ 是曲线 $y=f(x)$ 的拐点.],[$(0,0)$ 是曲线 $y=f(x)$ 的拐点，也是曲线 $y=g(x)$ 的拐点.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数一 4、数二 5])[
设函数 $f(x,y)$ 连续，则 $integral_(-2)^2 dif x integral_(4-x^2)^4 f(x,y) dif y=$（　）.
#choices([$integral_0^4 [integral_(-2)^(-sqrt(4-y)) f(x,y) dif x+integral_(sqrt(4-y))^2 f(x,y) dif x] dif y$],[$integral_0^4 [integral_(-2)^(sqrt(4-y)) f(x,y) dif x+integral_(-sqrt(4-y))^2 f(x,y) dif x] dif y$],[$integral_0^4 [integral_(-2)^(-sqrt(4-y)) f(x,y) dif x+integral_2^(sqrt(4-y)) f(x,y) dif x] dif y$],[$2integral_0^4 dif y integral_(-sqrt(4-y))^2 f(x,y) dif x$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2025 数一 17、数二 17、数三 17])[
计算 $integral_0^1 1/((x+1)(x^2-2x+2)) dif x$.
#ezexam.solution(show-number: false)[
解　令 $1/((x+1)(x^2-2x+2))=a/(x+1)+(b x+c)/(x^2-2x+2)$，得 $a(x^2-2x+2)+(x+1)(b x+c)=1$. 所以 $cases(a+b=0,2a-b-c=0,2a+c=1)$，解得 $a=1/5,b=-1/5,c=3/5$. 因为 $integral_0^1 1/(x+1) dif x=ln 2$，
$ integral_0^1 (x-3)/(x^2-2x+2) dif x=integral_0^1 (x-1)/(x^2-2x+2) dif x-integral_0^1 2/(1+(x-1)^2) dif x $
$ =1/2 ln(x^2-2x+2)|_0^1-2arctan(x-1)|_0^1=-1/2 ln 2-pi/2， $
所以
$ integral_0^1 1/((x+1)(x^2-2x+2)) dif x=1/5 integral_0^1 1/(x+1) dif x-1/5 integral_0^1 (x-3)/(x^2-2x+2) dif x $
$ =1/10(3ln 2+pi). $
]
]

#ezexam.question(label: n => [2025 数三 4])[
设函数 $f(x)$ 连续，则 $integral_0^1 dif y integral_0^y f(x) dif x=$（　）.
#choices([$integral_0^1 x f(x) dif x$],[$integral_0^1 (1+x)f(x) dif x$],[$integral_0^1 (x-1)f(x) dif x$],[$integral_0^1 (1-x)f(x) dif x$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数一 20])[
设可导函数 $f(x)$ 严格单调递增且满足 $integral_(-1)^1 f(x) dif x=0$. 记 $a=integral_0^1 f(x) dif x$.

（1）证明 $a>0$；

（2）令 $F(x)=a(1-x^2)+integral_1^x f(t) dif t$，证明：存在 $xi in (-1,1)$，使得 $F''(xi)=0$.
#ezexam.solution(show-number: false)[
（1）证　由连续性及严格单调递增性，
$ integral_(-1)^0 f(x) dif x=integral_0^1 f(x-1) dif x<integral_0^1 f(x) dif x， $
因此 $integral_(-1)^1 f(x) dif x<2integral_0^1 f(x) dif x$，即 $0<2a$，所以 $a>0$.

（2）解　$F(x)$ 具有2阶导数，且 $F(1)=F(-1)=F(0)=0$. 根据罗尔定理，存在 $xi_1 in (-1,0),xi_2 in (0,1)$，使得 $F'(xi_1)=F'(xi_2)=0$. 从而存在 $xi in (xi_1,xi_2) subset (-1,1)$，使得 $F''(xi)=0$.
]
]

#ezexam.question(label: n => [2026 数二 6、数三 3])[
已知函数 $f(x)=integral_1^(x^3) e^t/(1+t^2) dif t$，$f$ 的反函数为 $g$，则（　）.
#choices([$g(0)=1,g'(0)=3/2 e$.],[$g(0)=1,g'(0)=2/(3e)$.],[$g(1)=0,g'(1)=3/2 e$.],[$g(1)=0,g'(1)=2/(3e)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2026 数三 4])[
设 $t$ 时刻某证券的交易单价为 $p(t)$，某机构持有该证券的份额为 $q(t)$. 若该机构在 $t in [0,T]$ 持续购入一定份额该证券，则这些证券的平均购入价格为（　）.
#choices([$1/T integral_0^T p(t) dif t$],[$1/(q(T)-q(0)) integral_0^T p(t) dif t$],[$1/T integral_0^T p(t)q'(t) dif t$],[$1/(q(T)-q(0)) integral_0^T p(t)q'(t) dif t$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数三 11])[
$integral_0^1 x(x-1)(x-1/2) dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$0$.
]
]

#ezexam.question(label: n => [2026 数二 18、数三 18])[
已知函数 $g(x)$ 连续. 设 $f(x)=integral_0^(x^2) g(x t) dif t$，求 $f'(x)$ 的表达式，并判断 $f'(x)$ 在 $x=0$ 处的连续性.
#ezexam.solution(show-number: false)[
解　当 $x!=0$ 时，令 $u=x t$，则 $f(x)=1/x integral_0^(x^3) g(u) dif u$. 因为 $g(u)$ 连续，所以 $f'(x)=-1/x^2 integral_0^(x^3) g(u) dif u+3x g(x^3)$（$x!=0$）. 依题设 $f(0)=0$，所以
$ f'(0)=lim_(x->0) (f(x)-f(0))/x=lim_(x->0) (integral_0^(x^3) g(u) dif u)/x^2=lim_(x->0) (g(x^3) dot 3x^2)/(2x)=0. $
综上，
$ f'(x)=cases(-1/x^2 integral_0^(x^3) g(u) dif u+3x g(x^3) & x!=0,0 & x=0). $
因 $g$ 连续，$lim_(x->0) f'(x)=0=f'(0)$，故 $f'(x)$ 在 $x=0$ 处连续.
]
]

#ezexam.question(label: n => [2026 数二 17])[
计算 $I=integral_(-1)^1 dif x integral_(abs(x))^(sqrt(2-x^2)) y sin sqrt(x^2+y^2) dif y$.
#ezexam.solution(show-number: false)[
解　记 $D={(x,y) bar.v abs(x)<=y<=sqrt(2-x^2),-1<=x<=1}$，则 $I=integral.double_D y sin sqrt(x^2+y^2) dif x dif y$. 在极坐标系下，
$ I=integral_(pi/4)^(3pi/4) dif theta integral_0^(sqrt(2)) r sin theta sin r dot r dif r=sqrt(2)integral_0^(sqrt(2)) r^2 sin r dif r $
$ =sqrt(2)(-r^2 cos r|_0^(sqrt(2))+2integral_0^(sqrt(2)) r cos r dif r) $
$ =-2sqrt(2)cos sqrt(2)+2sqrt(2)(r sin r+cos r)|_0^(sqrt(2))=4sin sqrt(2)-2sqrt(2). $
]
]
