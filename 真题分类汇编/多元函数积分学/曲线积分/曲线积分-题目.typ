#import "../../template.typ": collection
#show: collection.with(title: "曲线积分分类汇编", subject: "曲线积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：曲线积分

#ezexam.question(label: n => [1987 数一 1（4）])[
设 $L$ 为取正向的圆周 $x^2+y^2=9$，则曲线积分 $integral.cont_L (2x y-2y)dif x+(x^2-4x)dif y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 1（3）])[
设平面曲线 $L$ 为下半圆周 $y=-sqrt(1-x^2)$，则曲线积分 $integral_L(x^2+y^2)dif s=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 3（2）])[
设曲线积分 $integral_C x y^2 dif x+y phi(x)dif y$ 与路径无关，其中 $phi(x)$ 具有连续的导数，且 $phi(0)=0$，计算 $integral_((0,0))^((1,1))x y^2 dif x+y phi(x)dif y$ 的值.
]

#ezexam.question(label: n => [1991 数一 4、数二 4（3）])[
在过点 $O(0,0)$ 和 $A(pi,0)$ 的曲线族 $y=a sin x$（$a>0$）中，求一条曲线 $L$，使沿该曲线从 $O$ 到 $A$ 的积分 $integral_L (1+y^3) dif x+(2x+y) dif y$ 的值最小.
]

#ezexam.question(label: n => [1993 数一 2（4）、数二 2（4）])[
设曲线积分 $integral_l [f(x)-e^x]sin y dif x-f(x)cos y dif y$ 与路径无关，其中 $f(x)$ 具有一阶连续导数，且 $f(0)=0$，则 $f(x)$ 等于（　）.
#choices[$(e^(-x)-e^x)/2$][$(e^x-e^(-x))/2$][$(e^x+e^(-x))/2-1$][$1-(e^x+e^(-x))/2$]
]

#ezexam.question(label: n => [1995 数一 6、数二 6])[
设函数 $Q(x,y)$ 在 $x O y$ 平面上具有一阶连续偏导数，曲线积分 $integral_L 2x y dif x+Q(x,y)dif y$ 与路径无关，并且对任意 $t$ 恒有
$ integral_((0,0))^((t,1))2x y dif x+Q(x,y)dif y=integral_((0,0))^((1,t))2x y dif x+Q(x,y)dif y. $
求 $Q(x,y)$.
]

#ezexam.question(label: n => [1997 数一 3（2）])[
计算曲线积分 $integral.cont_c (z-y)dif x+(x-z)dif y+(x-y)dif z$，其中 $c$ 是曲线 $cases(x^2+y^2=1,x-y+z=2)$，从 $z$ 轴正向往 $z$ 轴负向看 $c$ 的方向是顺时针的.
]

#ezexam.question(label: n => [1999 数一 4])[
求 $I=integral_L (e^x sin y-b(x+y))dif x+(e^x cos y-a x)dif y$，其中 $a,b$ 为正的常数，$L$ 为从点 $A(2a,0)$ 沿曲线 $y=sqrt(2a x-x^2)$ 到点 $O(0,0)$ 的弧.
]

#ezexam.question(label: n => [2000 数一 5])[
计算曲线积分 $I=integral.cont_L frac(x dif y-y dif x,4x^2+y^2)$，其中 $L$ 是以点 $(1,0)$ 为中心，$R$ 为半径的圆周（$R>1$），取逆时针方向.
]

#ezexam.question(label: n => [2001 数一 6])[
计算 $I=integral.cont_L (y^2-z^2)dif x+(2z^2-x^2)dif y+(3x^2-y^2)dif z$，其中 $L$ 是平面 $x+y+z=2$ 与柱面 $|x|+|y|=1$ 的交线，从 $z$ 轴正向看去，$L$ 为逆时针方向.
]

#ezexam.question(label: n => [2002 数一 6])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内具有一阶连续导数，$L$ 是上半平面（$y>0$）内的有向分段光滑曲线，其起点为 $(a,b)$，终点为 $(c,d)$. 记
$ I=integral_L 1/y [1+y^2 f(x y)] dif x+x/y^2 [y^2 f(x y)-1] dif y, $
（1）证明曲线积分 $I$ 与路径 $L$ 无关；

（2）当 $a b=c d$ 时，求 $I$ 的值.
]

#ezexam.question(label: n => [2003 数一 5])[
已知平面区域 $D={(x,y)|0<=x<=pi,0<=y<=pi}$，$L$ 为 $D$ 的正向边界. 试证：

（1）$integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=integral.cont_L x e^(-sin y) dif y-y e^(sin x) dif x$；

（2）$integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x>=2pi^2$.
]

#ezexam.question(label: n => [2004 数一 3])[
设 $L$ 为正向圆周 $x^2+y^2=2$ 在第一象限中的部分，则曲线积分 $integral_L x dif y-2y dif x$ 的值为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数一 19])[
设函数 $phi(y)$ 具有连续导数，在围绕原点的任意分段光滑简单闭曲线 $L$ 上，曲线积分 $integral.cont_L (phi(y)dif x+2x y dif y)/(2x^2+y^4)$ 的值为同一常数.

（Ⅰ）证明：对右半平面 $x>0$ 内的任意分段光滑简单闭曲线 $C$，有 $integral.cont_C(phi(y)dif x+2x y dif y)/(2x^2+y^4)=0$；

（Ⅱ）求函数 $phi(y)$ 的表达式.
]

#ezexam.question(label: n => [2006 数一 19])[
设在上半平面 $D={(x,y)|y>0}$ 内，函数 $f(x,y)$ 具有连续偏导数，且对任意的 $t>0$ 都有 $f(t x,t y)=t^(-2)f(x,y)$. 证明：对 $D$ 内的任意分段光滑的有向简单闭曲线 $L$，都有
$ integral.cont_L y f(x,y)dif x-x f(x,y)dif y=0. $
]

#ezexam.question(label: n => [2008 数一 16])[
计算曲线积分 $integral_L sin 2x dif x+2(x^2-1)y dif y$，其中 $L$ 是曲线 $y=sin x$ 上从点 $(0,0)$ 到点 $(pi,0)$ 的一段.
]

#ezexam.question(label: n => [2009 数一 11])[
已知曲线 $L:y=x^2(0<=x<=sqrt(2))$，则 $integral_L x dif s=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数一 11])[
已知曲线 $L$ 的方程为 $y=1-|x|(x in[-1,1])$，起点是 $(-1,0)$，终点为 $(1,0)$，则曲线积分 $integral_L x y dif x+x^2 dif y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数一 12])[
设 $L$ 是柱面 $x^2+y^2=1$ 与平面 $z=x+y$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，则曲线积分 $integral.cont_L x z dif x+x dif y+y^2/2 dif z=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数一 19])[
已知 $L$ 是第一象限中从点 $(0,0)$ 沿圆周 $x^2+y^2=2x$ 到点 $(2,0)$，再沿圆周 $x^2+y^2=4$ 到点 $(0,2)$ 的曲线段. 计算曲线积分 $I=integral_L 3x^2 y dif x+(x^3+x-2y)dif y$.
]

#ezexam.question(label: n => [2014 数一 12])[
设 $L$ 是柱面 $x^2+y^2=1$ 与平面 $y+z=0$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，则曲线积分 $integral.cont_L z dif x+y dif z=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 19])[
已知曲线 $L$ 的方程为 $cases(z=sqrt(2-x^2-y^2),z=x)$，起点为 $A(0,sqrt(2),0)$，终点为 $B(0,-sqrt(2),0)$，计算曲线积分
$ I=integral_L(y+z)dif x+(z^2-x^2+y)dif y+x^2 y^2 dif z. $
]

#ezexam.question(label: n => [2016 数一 17])[
设函数 $f(x,y)$ 满足 $(partial f(x,y))/(partial x)=(2x+1)e^(2x-y)$，且 $f(0,y)=y+1$，$L_t$ 是从点 $(0,0)$ 到点 $(1,t)$ 的光滑曲线，计算曲线积分
$ I(t)=integral_(L_t) (partial f(x,y))/(partial x)dif x+(partial f(x,y))/(partial y)dif y, $
并求 $I(t)$ 的最小值.
]

#ezexam.question(label: n => [2017 数一 11])[
若曲线积分 $integral_L (x dif x-a y dif y)/(x^2+y^2-1)$ 在区域 $D={(x,y) bar.v x^2+y^2<1}$ 内与路径无关，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数一 12])[
设 $L$ 为球面 $x^2+y^2+z^2=1$ 与平面 $x+y+z=0$ 的交线，则 $integral.cont_L x y dif s=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2020 数一 16])[
计算曲线积分 $I=integral_L (4x-y)/(4x^2+y^2)dif x+(x+y)/(4x^2+y^2)dif y$，其中 $L$ 是 $x^2+y^2=2$，方向为逆时针方向.
]

#ezexam.question(label: n => [2024 数一 20])[
已知有向曲线 $L$ 为球面 $x^2+y^2+z^2=2x$ 与平面 $2x-z-1=0$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，计算曲线积分 $integral.cont_L (6x y z-y z^2) dif x+2x^2 z dif y+x y z dif z$.
]

#ezexam.question(label: n => [2025 数一 14])[
已知有向曲线 $L$ 是沿抛物线 $y=1-x^2$ 从点 $(1,0)$ 到点 $(-1,0)$ 的一段，则曲线积分 $integral.cont_L (y+cos x) dif x+(2x+cos y) dif y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数一 19])[
设有向曲线 $L$ 为椭圆 $x^2+3y^2=1$ 上沿逆时针方向从点 $A(-1/2,-1/2)$ 到点 $B(1/2,1/2)$ 的部分，计算曲线积分
$ I=integral_L (e^(x^2)sin x-2x y) dif x+(6x-x^2-y cos^4 y) dif y. $
]
