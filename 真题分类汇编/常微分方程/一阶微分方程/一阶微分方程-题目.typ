#import "../../template.typ": collection
#show: collection.with(title: "一阶微分方程分类汇编", subject: "一阶微分方程")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：一阶微分方程

*求解题*

#ezexam.question(label: n => [1987 数二 10])[
求微分方程 $x (dif y)/(dif x)=x-y$ 满足条件 $y|_(x=sqrt(2))=0$ 的特解.
]

#ezexam.question(label: n => [1988 数二 9])[
求微分方程 $y'+1/x y=1/(x(x^2+1))$ 的通解.
]

#ezexam.question(label: n => [1989 数二 4])[
求微分方程 $x y'+(1-x)y=e^(2x) (0<x<+infinity)$ 满足 $y(1)=0$ 的解.
]

#ezexam.question(label: n => [1990 数三 3（4）])[
求微分方程 $y'+y cos x=(ln x)e^(-sin x)$ 的通解.
]

#ezexam.question(label: n => [1990 数二 3（5）])[
求微分方程 $x ln x dif y+(y-ln x)dif x=0$ 满足条件 $y|_(x=e)=1$ 的特解.
]

#ezexam.question(label: n => [1991 数三 3（5）])[
求微分方程 $x y'+y=x e^x$ 满足 $y(1)=1$ 的特解.
]

#ezexam.question(label: n => [1991 数四 5])[
求微分方程 $x y (dif y)/(dif x)=x^2+y^2$ 满足条件 $y|_(x=e)=2e$ 的特解.
]

#ezexam.question(label: n => [1992 数一 1（4）])[
微分方程 $y'+y tan x=cos x$ 的通解为 $y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数二 3（5）])[
求微分方程 $(y-x^3)dif x-2x dif y=0$ 的通解.
]

#ezexam.question(label: n => [1993 数一 3（3）、数二 3（3）])[
求微分方程 $x^2 y'+x y=y^2$ 满足初始条件 $y|_(x=1)=1$ 的特解.
]

#ezexam.question(label: n => [1993 数三 3（5）])[
求微分方程 $(x^2-1)dif y+(2x y-cos x)dif x=0$ 满足初始条件 $y|_(x=0)=1$ 的特解.
]

#ezexam.question(label: n => [1994 数一 5、数二 5])[
设 $f(x)$ 具有二阶连续导数，$f(0)=0$，$f'(0)=1$，且 $[x y(x+y)-f(x)y]dif x+[f'(x)+x^2 y]dif y=0$ 为一全微分方程，求 $f(x)$ 及此全微分方程的通解.
]

#ezexam.question(label: n => [1994 数三 1（5）])[
微分方程 $y dif x+(x^2-4x)dif y=0$ 的通解为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数四 8])[
求微分方程 $(dif y)/(dif x)=(y-sqrt(x^2+y^2))/x$ 的通解.
]

#ezexam.question(label: n => [1999 数三 6])[
设有微分方程 $y'-2y=phi(x)$，其中
$ phi(x)=cases(2 quad "若" x<1,0 quad "若" x>1). $
试求在 $(-infinity,+infinity)$ 内的连续函数 $y=y(x)$，使之在 $(-infinity,1)$ 和 $(1,+infinity)$ 内都满足所给方程，且满足条件 $y(0)=0$.
]

#ezexam.question(label: n => [2001 数二 1（4）])[
过点 $(1/2,0)$ 且满足关系式 $y' arcsin x+y/sqrt(1-x^2)=1$ 的曲线方程为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数二 5])[
微分方程 $(y+x^3)dif x-2x dif y=0$ 满足 $y|_(x=1)=6/5$ 的特解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数四 17])[
设 $f(u,v)$ 具有连续偏导数，且满足 $f'_u(u,v)+f'_v(u,v)=u v$，求 $y(x)=e^(-2x)f(x,x)$ 所满足的一阶微分方程，并求其通解.
]

#ezexam.question(label: n => [2005 数一 2、数二 4])[
微分方程 $x y'+2y=x ln x$ 满足 $y(1)=-1/9$ 的解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数三 2、数四 2])[
微分方程 $x y'+y=0$ 满足初始条件 $y(1)=2$ 的特解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2006 数一 2、数二 4])[
微分方程 $y'=(y(1-x))/x$ 的通解是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数三 14、数四 14])[
微分方程 $(dif y)/(dif x)=y/x-1/2(y/x)^3$ 满足 $y|_(x=1)=1$ 的特解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数一 9、数三 12])[
微分方程 $x y'+y=0$ 满足条件 $y(1)=1$ 的解是 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 10、数四 12])[
微分方程 $(y+x^2 e^(-x))dif x-x dif y=0$ 的通解是 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数一 10、数二 10])[
微分方程 $y'+y=e^(-x)cos x$ 满足条件 $y(0)=0$ 的解为 $y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数二 12])[
微分方程 $y dif x+(x-3y^2)dif y=0$ 满足条件 $lr(y)|_(x=1)=1$ 的解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数一 11])[
微分方程 $x y'+y(ln x-ln y)=0$ 满足条件 $y(1)=e^3$ 的解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数一 3])[
若 $y=(1+x^2)^2-sqrt(1+x^2),y=(1+x^2)^2+sqrt(1+x^2)$ 是微分方程 $y'+p(x)y=q(x)$ 的两个解，则 $q(x)=$
#choices([$3x(1+x^2)$.], [$-3x(1+x^2)$.], [$x/(1+x^2)$.], [$-x/(1+x^2)$.])
]

#ezexam.question(label: n => [2016 数二 11])[
以 $y=x^2-e^x$ 和 $y=x^2$ 为特解的一阶非齐次线性微分方程为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2019 数一 10])[
微分方程 $2y y'-y^2-2=0$ 满足条件 $y(0)=1$ 的特解 $y=$#fillin[].
]

#ezexam.question(label: n => [2019 数一 15])[
设函数 $y(x)$ 是微分方程 $y'+x y=e^(-x^2/2)$ 满足条件 $y(0)=0$ 的特解.

（1）求 $y(x)$；

（2）求曲线 $y=y(x)$ 的凹凸区间及拐点.
]

#ezexam.question(label: n => [2022 数一 17、数三 17])[
设函数 $y(x)$ 是微分方程 $y'+1/(2sqrt(x))y=2+sqrt(x)$ 满足条件 $y(1)=3$ 的解，求曲线 $y=y(x)$ 的渐近线.
]

#ezexam.question(label: n => [2024 数一 14、数二 13])[
微分方程 $y'=1/(x+y)^2$ 满足条件 $y(1)=0$ 的解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数三 13])[
微分方程 $x y'-y+x^2 e^x=0$ 满足条件 $y(1)=-e$ 的解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数二 15])[
微分方程 $(2y-3x) dif x+(2x-5y) dif y=0$ 满足条件 $y(1)=1$ 的解为#fillin(len: 4em)[].
]

*性质与综合*

#ezexam.question(label: n => [1995 数三 5])[
设 $y=e^x$ 是微分方程 $x y'+p(x)y=x$ 的一个解，求此微分方程满足条件 $y|_(x=ln 2)=0$ 的特解.
]

#ezexam.question(label: n => [1996 数三 8])[
设 $f(x)$ 为连续函数.

（1）求初值问题 $cases(y'+a y=f(x),y(0)=0)$ 的解，其中 $a>0$；

（2）若 $abs(f(x))<=k$（$k$ 为常数），证明当 $x>=0$ 时 $abs(y(x))<=(k/a)(1-e^(-a x))$.
]

#ezexam.question(label: n => [2003 数三 7])[
设 $F(x)=f(x)g(x)$，其中函数 $f(x),g(x)$ 在 $(-infinity,+infinity)$ 内满足以下条件：
$ f'(x)=g(x),g'(x)=f(x), #text[且] f(0)=0,f(x)+g(x)=2e^x. $
（1）求 $F(x)$ 所满足的一阶微分方程；

（2）求出 $F(x)$ 的表达式.
]

#ezexam.question(label: n => [2003 数二 2（3）])[
已知 $y=x/ln x$ 是微分方程 $y'=y/x+phi(x/y)$ 的解，则 $phi(x/y)$ 的表达式为（　）.
#choices[$-y^2/x^2$.][$y^2/x^2$.][$-x^2/y^2$.][$x^2/y^2$.]
]

#ezexam.question(label: n => [2006 数三 10、数四 10])[
设非齐次线性微分方程 $y'+P(x)y=Q(x)$ 有两个不同的解 $y_1(x),y_2(x)$，$C$ 为任意常数，则该方程的通解是
#choices([$C[y_1(x)-y_2(x)]$.],[$y_1(x)+C[y_1(x)-y_2(x)]$.],[$C[y_1(x)+y_2(x)]$.],[$y_1(x)+C[y_1(x)+y_2(x)]$.])
]

#ezexam.question(label: n => [2010 数二 2、数三 2])[
设 $y_1,y_2$ 是一阶线性非齐次微分方程 $y'+p(x)y=q(x)$ 的两个特解，若常数 $lambda,mu$ 使 $lambda y_1+mu y_2$ 是该方程的解，$lambda y_1-mu y_2$ 是该方程对应的齐次方程的解，则
#choices([$lambda=1/2,mu=1/2$.],[$lambda=-1/2,mu=-1/2$.],[$lambda=2/3,mu=1/3$.],[$lambda=2/3,mu=2/3$.])
]

#ezexam.question(label: n => [2018 数一 18])[
已知微分方程 $y'+y=f(x)$，其中 $f(x)$ 是 $bold(upright(R))$ 上的连续函数.

（Ⅰ）若 $f(x)=x$，求方程的通解；

（Ⅱ）若 $f(x)$ 是周期为 $T$ 的函数，证明：方程存在唯一的以 $T$ 为周期的解.
]

*补充题目*

#ezexam.question(label: n => [1997 数二 3（5）])[
已知 $y_1=x e^x+e^(2x)$、$y_2=x e^x+e^(-x)$、$y_3=x e^x+e^(2x)-e^(-x)$ 是某二阶线性非齐次微分方程的三个解. 求此微分方程.
]

#ezexam.question(label: n => [2004 数三 19])[
设级数
$ x^4/(2 dot 4)+x^6/(2 dot 4 dot 6)+x^8/(2 dot 4 dot 6 dot 8)+dots quad (-infinity<x<+infinity) $
的和函数为 $S(x)$，求：

（Ⅰ）$S(x)$ 所满足的一阶微分方程；

（Ⅱ）$S(x)$ 的表达式.
]
