#import "../../template.typ": collection
#show: collection.with(title: "微分方程的应用分类汇编", subject: "微分方程的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：微分方程的应用

*几何应用*

#ezexam.question(label: n => [1998 数三 8])[
设函数 $f(x)$ 在 $[1,+infinity)$ 上连续. 若由曲线 $y=f(x)$，直线 $x=1,x=t$（$t>1$）与 $x$ 轴所围成的平面图形绕 $x$ 轴旋转一周所成的旋转体体积为
$ V(t)=frac(pi,3)[t^2 f(t)-f(1)]. $
试求 $y=f(x)$ 所满足的微分方程，并求该微分方程满足条件 $y|_(x=2)=frac(2,9)$ 的解.
]

#ezexam.question(label: n => [2002 数二 6])[
求微分方程 $x dif y+(x-2y) dif x=0$ 的一个解 $y=y(x)$，使得由曲线 $y=y(x)$ 与直线 $x=1,x=2$ 以及 $x$ 轴所围成的平面图形绕 $x$ 轴旋转一周的旋转体体积最小.
]

#ezexam.question(label: n => [2009 数二 18])[
设非负函数 $y=y(x)(x>=0)$ 满足微分方程 $x y''-y'+2=0$. 当曲线 $y=y(x)$ 过原点时，其与直线 $x=1$ 及 $y=0$ 围成的平面区域 $D$ 的面积为2，求 $D$ 绕 $y$ 轴旋转所得旋转体的体积.
]

#ezexam.question(label: n => [2009 数二 20])[
设 $y=y(x)$ 是区间 $(-pi,pi)$ 内过点 $(-pi/sqrt(2),pi/sqrt(2))$ 的光滑曲线. 当 $-pi<x<0$ 时，曲线上任一点处的法线都过原点；当 $0<=x<pi$ 时，函数 $y(x)$ 满足 $y''+y+x=0$. 求函数 $y(x)$ 的表达式.
]

#ezexam.question(label: n => [2014 数二 16])[
已知函数 $y=y(x)$ 满足微分方程 $x^2+y^2 y'=1-y'$，且 $y(2)=0$，求 $y(x)$ 的极大值与极小值.
]

#ezexam.question(label: n => [2019 数二 17、数三 17])[
设函数 $y(x)$ 是微分方程 $y'-x y=1/(2sqrt(x))e^(x^2/2)$ 满足条件 $y(1)=sqrt(e)$ 的特解.

（1）求 $y(x)$；

（2）设平面区域 $D={(x,y) | 1<=x<=2,0<=y<=y(x)}$，求 $D$ 绕 $x$ 轴旋转所得旋转体的体积.
]

#ezexam.question(label: n => [2021 数二 20])[
设 $y=y(x)$（$x>0$）是微分方程 $x y'-6y=-6$ 满足条件 $y(sqrt(3))=10$ 的解.

（1）求 $y(x)$；

（2）设 $P$ 为曲线 $y=y(x)$ 上一点，记曲线 $y=y(x)$ 在点 $P$ 处的法线在 $y$ 轴上的截距为 $I_P$. 当 $I_P$ 最小时，求点 $P$ 的坐标.
]

#ezexam.question(label: n => [2022 数二 18])[
设函数 $y(x)$ 是微分方程 $2x y'-4y=2ln x-1$ 满足条件 $y(1)=1/4$ 的解，求曲线 $y=y(x)$（$1<=x<=e$）的弧长.
]

*物理与经济应用*

#ezexam.question(label: n => [1993 数一 9、数二 9])[
设物体 $A$ 从点 $(0,1)$ 出发，以速度大小为常数 $v$ 沿 $y$ 轴正向运动. 物体 $B$ 从点 $(-1,0)$ 与 $A$ 同时出发，其速度大小为 $2v$，方向始终指向 $A$. 试建立物体 $B$ 的运动轨迹所满足的微分方程，并写出初始条件.
]

#ezexam.question(label: n => [1998 数一 5、数二 7])[
从船上向海中沉放某种探测仪器，按探测要求，需确定仪器的下沉深度 $y$（从海平面算起）与下沉速度 $v$ 之间的函数关系. 设仪器在重力作用下，从海平面由静止开始铅直下沉，在下沉过程中还受到阻力和浮力的作用. 仪器的质量为 $m$，体积为 $B$，海水的比重为 $rho$，仪器所受的阻力与速度成正比，比例系数为 $k>0$. 建立 $y$ 与 $v$ 所满足的微分方程，并求出函数关系 $y=y(v)$.
]
