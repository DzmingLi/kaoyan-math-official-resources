#import "../../template.typ": collection
#show: collection.with(title: "一阶微分方程分类汇编", subject: "一阶微分方程")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：一阶微分方程

*求解题*

#ezexam.question(label: n => [1987 数二 10])[
求微分方程 $x (dif y)/(dif x)=x-y$ 满足条件 $y|_(x=sqrt(2))=0$ 的特解.
#ezexam.solution(show-number: false)[
所给方程为一阶线性非齐次方程，其标准形式为
$ y'+1/x y=1. $
通解为
$ y=e^(-integral 1/x dif x)(integral 1dot e^(integral 1/x dif x)dif x+C)=x/2+C/x. $
代入初始条件，得 $sqrt(2)/2+C/sqrt(2)=0$，故 $C=-1$. 则所求解为 $y=x/2-1/x$.
]
]

#ezexam.question(label: n => [1988 数二 9])[
求微分方程 $y'+1/x y=1/(x(x^2+1))$ 的通解.
#ezexam.solution(show-number: false)[
所给方程为一阶线性非齐次微分方程，通解为
$ y=e^(-integral (dif x)/x)[integral 1/(x(x^2+1))e^(integral (dif x)/x)dif x+C] $
$ =1/x(integral 1/(x^2+1)dif x+C)=1/x(arctan x+C). $
]
]

#ezexam.question(label: n => [1989 数二 4])[
求微分方程 $x y'+(1-x)y=e^(2x) (0<x<+infinity)$ 满足 $y(1)=0$ 的解.
#ezexam.solution(show-number: false)[
所给方程为一阶线性非齐次方程，标准形式为
$ y'+(1/x-1)y=1/x e^(2x), $
通解为
$ y=e^(-integral(1/x-1)dif x)(integral 1/x e^(2x)dot e^(integral(1/x-1)dif x)dif x+C) $
$ =e^x/x(integral e^x dif x+C)=e^x/x(e^x+C). $
代入初始条件 $y(1)=0$，得 $C=-e$，则所求解为 $y=e^x/x(e^x-e)$.
]
]

#ezexam.question(label: n => [1990 数三 3（4）])[
求微分方程 $y'+y cos x=(ln x)e^(-sin x)$ 的通解.
#ezexam.solution(show-number: false)[
分析：这是一个一阶线性非齐次方程，可用通解公式，或先将左端凑成一个函数的导数，再积分. 解法一：由通解公式，
$ y&=e^(-integral cos x dif x)[integral (ln x)e^(-sin x)e^(integral cos x dif x)dif x+C] \
&=e^(-sin x)(integral ln x dif x+C)=e^(-sin x)(x ln x-x+C). $
解法二：用积分因子 $e^(sin x)$ 乘方程两端，得
$ (y e^(sin x))'=ln x. $
积分得 $y e^(sin x)=C+x ln x-x$，再乘 $e^(-sin x)$，即得上述通解. 注：解法二实际上就是通解公式的推导过程.
]
]

#ezexam.question(label: n => [1990 数二 3（5）])[
求微分方程 $x ln x dif y+(y-ln x)dif x=0$ 满足条件 $y|_(x=e)=1$ 的特解.
#ezexam.solution(show-number: false)[
所给方程为一阶线性非齐次方程，其标准形式为
$ y'+1/(x ln x)y=1/x. $
通解为
$ y=e^(-integral 1/(x ln x)dif x)(integral 1/x e^(integral 1/(x ln x)dif x)dif x+C) $
$ =1/2 ln x+C/(ln x). $
代入初始条件 $y|_(x=e)=1$ 可得 $C=1/2$，所求特解为
$ y=(ln x)/2+1/(2ln x). $
]
]

#ezexam.question(label: n => [1991 数三 3（5）])[
求微分方程 $x y'+y=x e^x$ 满足 $y(1)=1$ 的特解.
#ezexam.solution(show-number: false)[
*解一* 齐次方程通解为 $y=C/x$. 用常数变易法设 $y=C(x)/x$，代入得 $C'(x)=x e^x$，故 $C(x)=(x-1)e^x+C_1$. 由 $y(1)=1$，得 $C_1=1$.

*解二* 方程化为 $y'+y/x=e^x$，积分因子为 $x$，于是 $(x y)'=x e^x$. 积分并代入初始条件，同得
$ y=((x-1)e^x+1)/x. $
]
]

#ezexam.question(label: n => [1991 数四 5])[
求微分方程 $x y (dif y)/(dif x)=x^2+y^2$ 满足条件 $y|_(x=e)=2e$ 的特解.
#ezexam.solution(show-number: false)[
方程化为 $y'=(1+(y/x)^2)/(y/x)$. 令 $y=u x$，得 $u+x u'=(1+u^2)/u$，即 $u dif u=(dif x)/x$. 积分得 $u^2/2=ln abs(x)+C$，故
$ y^2=2x^2(ln abs(x)+C). $
代入初始条件得 $C=1$，所求特解为 $y^2=2x^2(ln abs(x)+1)$；取满足初始条件的正支，可写为 $y=x sqrt(2ln x+2)$（$x>e^(-1)$）.
]
]

#ezexam.question(label: n => [1992 数一 1（4）])[
微分方程 $y'+y tan x=cos x$ 的通解为 $y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
这是求一阶非齐次线性方程的通解，可直接用通解公式，也可用常数变易法. 由通解公式，
$ y&=e^(-integral tan x dif x)(integral cos x e^(integral tan x dif x)dif x+C) \
&=cos x(integral cos x dot frac(1,cos x)dif x+C)=(x+C)cos x. $
]
]

#ezexam.question(label: n => [1992 数二 3（5）])[
求微分方程 $(y-x^3)dif x-2x dif y=0$ 的通解.
#ezexam.solution(show-number: false)[
所给方程是一阶线性方程，其标准形式为
$ y'-1/(2x)y=-x^2/2. $
通解为
$ y=e^(-integral(-1/(2x))dif x)(integral(-x^2/2)e^(integral(-1/(2x))dif x)dif x+C) $
$ =C sqrt(x)-1/5 x^3 quad ("其中" C "为常数"). $
]
]

#ezexam.question(label: n => [1993 数一 3（3）、数二 3（3）])[
求微分方程 $x^2 y'+x y=y^2$ 满足初始条件 $y|_(x=1)=1$ 的特解.
#ezexam.solution(show-number: false)[
解一：令 $y=x u$，得 $x u'=u^2-2u$，分离变量积分得
$ 1/2 ln abs((u-2)/u)=ln abs(x)+C_1, quad (y-2x)/y=C x^2. $
代入初始条件得 $C=-1$，故 $y=2x/(1+x^2)$. 解二：令 $z=1/y$，得 $z'-z/x=-1/x^2$，所以 $z=1/(2x)+C x$. 由初始条件得 $C=1/2$，同样得到上述特解.
]
]

#ezexam.question(label: n => [1993 数三 3（5）])[
求微分方程 $(x^2-1)dif y+(2x y-cos x)dif x=0$ 满足初始条件 $y|_(x=0)=1$ 的特解.
#ezexam.solution(show-number: false)[
方程可写成 $[(x^2-1)y]'=cos x$. 积分得 $(x^2-1)y=sin x+C$，由初始条件得 $C=-1$，故 $y=(sin x-1)/(x^2-1)$（$-1<x<1$）.
]
]

#ezexam.question(label: n => [1994 数一 5、数二 5])[
设 $f(x)$ 具有二阶连续导数，$f(0)=0$，$f'(0)=1$，且 $[x y(x+y)-f(x)y]dif x+[f'(x)+x^2 y]dif y=0$ 为一全微分方程，求 $f(x)$ 及此全微分方程的通解.
#ezexam.solution(show-number: false)[
由 $P_y=Q_x$ 得 $x^2+2x y-f(x)=f''(x)+2x y$，即 $f''+f=x^2$. 其通解为 $f=C_1 cos x+C_2 sin x+x^2-2$. 利用初值得
$ f(x)=2cos x+sin x+x^2-2. $
原方程为 $dif(-2y sin x+y cos x+x^2 y^2/2+2x y)=0$，故通解为
$ -2y sin x+y cos x+x^2 y^2/2+2x y=C. $
]
]

#ezexam.question(label: n => [1994 数三 1（5）])[
微分方程 $y dif x+(x^2-4x)dif y=0$ 的通解为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
分离变量得 $dif y/y=-dif x/(x(x-4))$，积分并整理得 $(x-4)y^4=C x$.
]
]

#ezexam.question(label: n => [1996 数四 8])[
求微分方程 $(dif y)/(dif x)=(y-sqrt(x^2+y^2))/x$ 的通解.
#ezexam.solution(show-number: false)[
令 $r=sqrt(x^2+y^2)$，沿解曲线有
$ (dif)/(dif x)(y+r)=y'+(x+y y')/r=0. $
故 $y+sqrt(x^2+y^2)=C$，其中 $C>0$. 等价地，$y=(C^2-x^2)/(2C)$，适用于不跨过0的区间.
]
]

#ezexam.question(label: n => [1999 数三 6])[
设有微分方程 $y'-2y=phi(x)$，其中
$ phi(x)=cases(2 quad "若" x<1,0 quad "若" x>1). $
试求在 $(-infinity,+infinity)$ 内的连续函数 $y=y(x)$，使之在 $(-infinity,1)$ 和 $(1,+infinity)$ 内都满足所给方程，且满足条件 $y(0)=0$.
#ezexam.solution(show-number: false)[
当 $x<1$ 时，微分方程为 $y'-2y=2$，其通解为
$ y&=e^(integral 2dif x)[integral 2e^(-integral 2dif x)dif x+C_1] quad "（1分）" \
&=e^(2x)[integral 2e^(-2x)dif x+C_1]=C_1 e^(2x)-1 quad (x<1). $
由 $y(0)=0$ 得 $C_1=1$，故
$ y=e^(2x)-1. quad "（3分）" $
当 $x>1$ 时，微分方程为 $y'-2y=0$，其通解为
$ y=C_2 e^(integral 2dif x)=C_2 e^(2x). quad "（4分）" $
由连续性，有
$ lim_(x->1^+) C_2 e^(2x)=lim_(x->1^-) (e^(2x)-1)=e^2-1, $
即 $C_2 e^2=e^2-1$，得 $C_2=1-e^(-2)$，故
$ y=(1-e^(-2))e^(2x). quad "（5分）" $
补充定义 $y|_(x=1)=e^2-1$，则所求连续函数为
$ y(x)=cases(e^(2x)-1 quad x<=1,(1-e^(-2))e^(2x) quad x>1). quad "（6分）" $
显然，这个函数满足全部条件.
]
]

#ezexam.question(label: n => [2001 数二 1（4）])[
过点 $(1/2,0)$ 且满足关系式 $y' arcsin x+y/sqrt(1-x^2)=1$ 的曲线方程为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y arcsin x=x-1/2$.
]
]

#ezexam.question(label: n => [2004 数二 5])[
微分方程 $(y+x^3)dif x-2x dif y=0$ 满足 $y|_(x=1)=6/5$ 的特解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=1/5 x^3+sqrt(x)$.
]
]

#ezexam.question(label: n => [2004 数四 17])[
设 $f(u,v)$ 具有连续偏导数，且满足 $f'_u(u,v)+f'_v(u,v)=u v$，求 $y(x)=e^(-2x)f(x,x)$ 所满足的一阶微分方程，并求其通解.
#ezexam.solution(show-number: false)[
解
$ y'&=-2e^(-2x)f(x,x)+e^(-2x)f'_u(x,x)+e^(-2x)f'_v(x,x) \
&=-2y+x^2 e^(-2x), $
因此，所求的一阶微分方程为 $y'+2y=x^2 e^(-2x)$，解得
$ y=e^(-integral 2 dif x)(integral x^2 e^(-2x)e^(integral 2dif x)dif x+C) \
=(x^3/3+C)e^(-2x) quad (C #text[为任意常数]). $
]
]

#ezexam.question(label: n => [2005 数一 2、数二 4])[
微分方程 $x y'+2y=x ln x$ 满足 $y(1)=-1/9$ 的解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=x/3(ln x-1/3)$.
]
]

#ezexam.question(label: n => [2005 数三 2、数四 2])[
微分方程 $x y'+y=0$ 满足初始条件 $y(1)=2$ 的特解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x y=2$.
]
]

#ezexam.question(label: n => [2006 数一 2、数二 4])[
微分方程 $y'=(y(1-x))/x$ 的通解是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=C x e^(-x)$.
]
]

#ezexam.question(label: n => [2007 数三 14、数四 14])[
微分方程 $(dif y)/(dif x)=y/x-1/2(y/x)^3$ 满足 $y|_(x=1)=1$ 的特解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x/sqrt(1+ln x)$.
]
]

#ezexam.question(label: n => [2008 数一 9、数三 12])[
微分方程 $x y'+y=0$ 满足条件 $y(1)=1$ 的解是 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/x$.
]
]

#ezexam.question(label: n => [2008 数二 10、数四 12])[
微分方程 $(y+x^2 e^(-x))dif x-x dif y=0$ 的通解是 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x(C-e^(-x))$.
]
]

#ezexam.question(label: n => [2011 数一 10、数二 10])[
微分方程 $y'+y=e^(-x)cos x$ 满足条件 $y(0)=0$ 的解为 $y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e^(-x)sin x$.
]
]

#ezexam.question(label: n => [2012 数二 12])[
微分方程 $y dif x+(x-3y^2)dif y=0$ 满足条件 $lr(y)|_(x=1)=1$ 的解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(x)$.
]
]

#ezexam.question(label: n => [2014 数一 11])[
微分方程 $x y'+y(ln x-ln y)=0$ 满足条件 $y(1)=e^3$ 的解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x e^(2x+1)$.
]
]

#ezexam.question(label: n => [2016 数一 3])[
若 $y=(1+x^2)^2-sqrt(1+x^2),y=(1+x^2)^2+sqrt(1+x^2)$ 是微分方程 $y'+p(x)y=q(x)$ 的两个解，则 $q(x)=$
#choices([$3x(1+x^2)$.], [$-3x(1+x^2)$.], [$x/(1+x^2)$.], [$-x/(1+x^2)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2016 数二 11])[
以 $y=x^2-e^x$ 和 $y=x^2$ 为特解的一阶非齐次线性微分方程为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y'-y=2x-x^2$.
]
]

#ezexam.question(label: n => [2019 数一 10])[
微分方程 $2y y'-y^2-2=0$ 满足条件 $y(0)=1$ 的特解 $y=$#fillin[].
#ezexam.solution(show-number: false)[
$sqrt(3e^x-2)$.
]
]

#ezexam.question(label: n => [2019 数一 15])[
设函数 $y(x)$ 是微分方程 $y'+x y=e^(-x^2/2)$ 满足条件 $y(0)=0$ 的特解.

（1）求 $y(x)$；

（2）求曲线 $y=y(x)$ 的凹凸区间及拐点.
#ezexam.solution(show-number: false)[
（1）由一阶线性微分方程的通解公式，
$ y=e^(-x^2/2)(C+integral e^(-x^2/2)e^(x^2/2)dif x)=e^(-x^2/2)(C+x). $
由 $y(0)=0$ 得 $C=0$，故 $y=x e^(-x^2/2)$.

（2）$y'=(1-x^2)e^(-x^2/2)$，$y''=x(x^2-3)e^(-x^2/2)$. 令 $y''=0$ 得 $x=0,plus.minus sqrt(3)$. 在 $x<-sqrt(3)$ 及 $0<x<sqrt(3)$ 时 $y''<0$；在 $-sqrt(3)<x<0$ 及 $x>sqrt(3)$ 时 $y''>0$. 因此凹区间为 $(-sqrt(3),0)$、$(sqrt(3),+infinity)$，凸区间为 $(-infinity,-sqrt(3))$、$(0,sqrt(3))$. 三个拐点为 $(-sqrt(3),-sqrt(3)e^(-3/2))$、$(0,0)$、$(sqrt(3),sqrt(3)e^(-3/2))$.
]
]

#ezexam.question(label: n => [2022 数一 17、数三 17])[
设函数 $y(x)$ 是微分方程 $y'+1/(2sqrt(x))y=2+sqrt(x)$ 满足条件 $y(1)=3$ 的解，求曲线 $y=y(x)$ 的渐近线.
#ezexam.solution(show-number: false)[
分析　本题考查一阶线性微分方程、换元与分部积分法及曲线渐近线. 解法1　根据通解公式，
$ y=e^(-sqrt(x))[C+integral(2+sqrt(x))e^(sqrt(x))dif x]. $
令 $sqrt(x)=t$，则
$ integral(2+sqrt(x))e^(sqrt(x))dif x=integral(4t+2t^2)e^t dif t=2t^2 e^t=2x e^(sqrt(x)). $
所以 $y=2x+C e^(-sqrt(x))$，由 $y(1)=3$ 得 $C=e$，故 $y=2x+e^(1-sqrt(x))$，$x>0$. 因为 $lim_(x->0^+)y=e$，所以无铅直渐近线；又 $lim_(x->infinity)(y-2x)=0$，所以斜渐近线为 $y=2x$. 解法2　方程两边乘 $e^(sqrt(x))$ 得 $(y e^(sqrt(x)))'=(2+sqrt(x))e^(sqrt(x))$，积分后同解法1. 典型错误　写错一阶线性方程通解公式；误以为找到特解 $2x$ 后通解就是 $2x+C$；不定积分算错；把渐近线写成曲线.
]
]

#ezexam.question(label: n => [2024 数一 14、数二 13])[
微分方程 $y'=1/(x+y)^2$ 满足条件 $y(1)=0$ 的解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y-arctan(x+y)+pi/4=0$.
]
]

#ezexam.question(label: n => [2025 数三 13])[
微分方程 $x y'-y+x^2 e^x=0$ 满足条件 $y(1)=-e$ 的解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-x e^x$.
]
]

#ezexam.question(label: n => [2025 数二 15])[
微分方程 $(2y-3x) dif x+(2x-5y) dif y=0$ 满足条件 $y(1)=1$ 的解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=2/5 x+1/5 sqrt(20-11x^2)$.
]
]

*性质与综合*

#ezexam.question(label: n => [1995 数三 5])[
设 $y=e^x$ 是微分方程 $x y'+p(x)y=x$ 的一个解，求此微分方程满足条件 $y|_(x=ln 2)=0$ 的特解.
#ezexam.solution(show-number: false)[
代入已知解得 $p(x)=x e^(-x)-x$. 齐次通解为 $C e^(x+e^(-x))$，所以原方程通解为 $y=e^x+C e^(x+e^(-x))$. 代入初值，$C=-e^(-1/2)$，故 $y=e^x-e^(x+e^(-x)-1/2)$.
]
]

#ezexam.question(label: n => [1996 数三 8])[
设 $f(x)$ 为连续函数.

（1）求初值问题 $cases(y'+a y=f(x),y(0)=0)$ 的解，其中 $a>0$；

（2）若 $abs(f(x))<=k$（$k$ 为常数），证明当 $x>=0$ 时 $abs(y(x))<=(k/a)(1-e^(-a x))$.
#ezexam.solution(show-number: false)[
（1）乘积分因子 $e^(a x)$ 后得 $(y e^(a x))'=e^(a x)f(x)$. 利用初值，
$ y(x)=e^(-a x)integral_0^x e^(a t)f(t)dif t. $
（2）当 $x>=0$ 时，$abs(y(x))<=k e^(-a x)integral_0^x e^(a t)dif t=(k/a)(1-e^(-a x))$.
]
]

#ezexam.question(label: n => [2003 数三 7])[
设 $F(x)=f(x)g(x)$，其中函数 $f(x),g(x)$ 在 $(-infinity,+infinity)$ 内满足以下条件：
$ f'(x)=g(x),g'(x)=f(x), #text[且] f(0)=0,f(x)+g(x)=2e^x. $
（1）求 $F(x)$ 所满足的一阶微分方程；

（2）求出 $F(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解 （1）由
$ F'(x)&=f'(x)g(x)+f(x)g'(x)=g^2(x)+f^2(x) \
&=[f(x)+g(x)]^2-2f(x)g(x)=(2e^x)^2-2F(x), $
可见 $F(x)$ 所满足的一阶微分方程为
$ F'(x)+2F(x)=4e^(2x). $
（2）
$ F(x)&=e^(-integral 2 dif x)[integral 4e^(2x) dot e^(integral 2 dif x) dif x+C] \
&=e^(-2x)[integral 4e^(4x) dif x+C]=e^(2x)+C e^(-2x). $
将 $F(0)=f(0)g(0)=0$ 代入上式，得 $C=-1$. 于是
$ F(x)=e^(2x)-e^(-2x). $
]
]

#ezexam.question(label: n => [2003 数二 2（3）])[
已知 $y=x/ln x$ 是微分方程 $y'=y/x+phi(x/y)$ 的解，则 $phi(x/y)$ 的表达式为（　）.
#choices[$-y^2/x^2$.][$y^2/x^2$.][$-x^2/y^2$.][$x^2/y^2$.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2006 数三 10、数四 10])[
设非齐次线性微分方程 $y'+P(x)y=Q(x)$ 有两个不同的解 $y_1(x),y_2(x)$，$C$ 为任意常数，则该方程的通解是
#choices([$C[y_1(x)-y_2(x)]$.],[$y_1(x)+C[y_1(x)-y_2(x)]$.],[$C[y_1(x)+y_2(x)]$.],[$y_1(x)+C[y_1(x)+y_2(x)]$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2010 数二 2、数三 2])[
设 $y_1,y_2$ 是一阶线性非齐次微分方程 $y'+p(x)y=q(x)$ 的两个特解，若常数 $lambda,mu$ 使 $lambda y_1+mu y_2$ 是该方程的解，$lambda y_1-mu y_2$ 是该方程对应的齐次方程的解，则
#choices([$lambda=1/2,mu=1/2$.],[$lambda=-1/2,mu=-1/2$.],[$lambda=2/3,mu=1/3$.],[$lambda=2/3,mu=2/3$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2018 数一 18])[
已知微分方程 $y'+y=f(x)$，其中 $f(x)$ 是 $bold(upright(R))$ 上的连续函数.

（Ⅰ）若 $f(x)=x$，求方程的通解；

（Ⅱ）若 $f(x)$ 是周期为 $T$ 的函数，证明：方程存在唯一的以 $T$ 为周期的解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）当 $f(x)=x$ 时，方程化为 $y'+y=x$，其通解为
$ y=e^(-x)(C+integral x e^x dif x) \
 =e^(-x)(C+x e^x-e^x)=C e^(-x)+x-1. $
（Ⅱ）方程 $y'+y=f(x)$ 的通解为
$ y=e^(-integral_0^x dif t)(C+integral_0^x e^(integral_0^t dif s) f(t) dif t), $
即 $y=e^(-x)(C+integral_0^x e^t f(t) dif t)$. 由 $y(x)=e^(-x)(C+integral_0^x e^t f(t) dif t)$，得
$ y(x+T)-y(x)=e^(-x)[(1/e^T-1)C+1/e^T integral_0^(x+T) e^t f(t) dif t-integral_0^x e^t f(t) dif t]. $
因为 $f(x)$ 是周期为 $T$ 的连续函数，所以
$ 1/e^T integral_0^(x+T) e^t f(t) dif t \
 =1/e^T integral_0^T e^t f(t) dif t+1/e^T integral_T^(x+T) e^t f(t) dif t \
 =1/e^T integral_0^T e^t f(t) dif t+1/e^T integral_0^x e^(u+T) f(u+T) dif u \
 =1/e^T integral_0^T e^t f(t) dif t+integral_0^x e^t f(t) dif t. $
从而
$ y(x+T)-y(x)=e^(-x)[(1/e^T-1)C+1/e^T integral_0^T e^t f(t) dif t]. $
所以，当且仅当 $C=1/(e^T-1) integral_0^T e^t f(t) dif t$ 时，$y(x+T)-y(x)=0$. 故方程存在唯一的以 $T$ 为周期的解.
]
]

*补充题目*

#ezexam.question(label: n => [1997 数二 3（5）])[
已知 $y_1=x e^x+e^(2x)$、$y_2=x e^x+e^(-x)$、$y_3=x e^x+e^(2x)-e^(-x)$ 是某二阶线性非齐次微分方程的三个解. 求此微分方程.
#ezexam.solution(show-number: false)[
解的差表明 $e^(2x)$、$e^(-x)$ 是对应齐次方程的两个线性无关解，故左端为 $y''-y'-2y$.$x e^x$ 是一个特解，代入左端得 $(1-2x)e^x$. 所以方程为 $y''-y'-2y=(1-2x)e^x$.
]
]

#ezexam.question(label: n => [2004 数三 19])[
设级数
$ x^4/(2 dot 4)+x^6/(2 dot 4 dot 6)+x^8/(2 dot 4 dot 6 dot 8)+dots quad (-infinity<x<+infinity) $
的和函数为 $S(x)$，求：

（Ⅰ）$S(x)$ 所满足的一阶微分方程；

（Ⅱ）$S(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$S(x)=x^4/(2 dot 4)+x^6/(2 dot 4 dot 6)+x^8/(2 dot 4 dot 6 dot 8)+dots$，易见 $S(0)=0$，
$ S'(x)&=x^3/2+x^5/(2 dot 4)+x^7/(2 dot 4 dot 6)+dots \
&=x(x^2/2+x^4/(2 dot 4)+x^6/(2 dot 4 dot 6)+dots) \
&=x[x^2/2+S(x)], $
因此 $S(x)$ 是初值问题 $y'=x y+x^3/2,y(0)=0$ 的解.

（Ⅱ）方程 $y'=x y+x^3/2$ 的通解为
$ y=e^(integral x dif x)(integral x^3/2 e^(-integral x dif x)dif x+C)=-x^2/2-1+C e^(x^2/2). $
由初始条件 $y(0)=0$，求得 $C=1$，故 $y=-x^2/2+e^(x^2/2)-1$，因此和函数 $S(x)=-x^2/2+e^(x^2/2)-1$.
]
]
