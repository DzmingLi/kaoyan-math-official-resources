#import "../../template.typ": collection
#show: collection.with(title: "微分方程的应用分类汇编", subject: "微分方程的应用")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：微分方程的应用

*几何应用*

#ezexam.question(label: n => [1998 数三 8])[
设函数 $f(x)$ 在 $[1,+infinity)$ 上连续. 若由曲线 $y=f(x)$，直线 $x=1,x=t$（$t>1$）与 $x$ 轴所围成的平面图形绕 $x$ 轴旋转一周所成的旋转体体积为
$ V(t)=frac(pi,3)[t^2 f(t)-f(1)]. $
试求 $y=f(x)$ 所满足的微分方程，并求该微分方程满足条件 $y|_(x=2)=frac(2,9)$ 的解.
#ezexam.solution(show-number: false)[
依题意得 $V(t)=pi integral_1^t f^2(x) dif x=frac(pi,3)[t^2 f(t)-f(1)]$，即
$ 3integral_1^t f^2(x) dif x=t^2 f(t)-f(1). quad "（2分）" $
两边对 $t$ 求导，得
$ 3f^2(t)=2t f(t)+t^2 f'(t). quad "（3分）" $
将上式改写为 $x^2 y'=3y^2-2x y$，即
$ frac(dif y,dif x)=3(frac(y,x))^2-2dot frac(y,x). quad "（*）" $
令 $frac(y,x)=u$，则有
$ x frac(dif u,dif x)=3u(u-1). quad "（4分）" $
当 $u!=0,u!=1$ 时，由 $frac(dif u,u(u-1))=frac(3dif x,x)$ 两边积分得
$ frac(u-1,u)=C x^3. quad "（5分）" $
从而（\*）式的通解为 $y-x=C x^3 y$（$C$ 为任意常数）. （6分）

由已知条件，求得 $C=-1$，从而所求的解为
$ y-x=-x^3 y. quad ("或" y=frac(x,1+x^3)). quad "（7分）" $
]
]

#ezexam.question(label: n => [2002 数二 6])[
求微分方程 $x dif y+(x-2y) dif x=0$ 的一个解 $y=y(x)$，使得由曲线 $y=y(x)$ 与直线 $x=1,x=2$ 以及 $x$ 轴所围成的平面图形绕 $x$ 轴旋转一周的旋转体体积最小.
#ezexam.solution(show-number: false)[
*解* 原方程可化为 $(dif y)/(dif x)-2/x y=-1$. 则
$ y=e^(integral 2/x dif x)[-integral e^(-integral 2/x dif x) dif x+C]=x^2(1/x+C)=x+C x^2. $
由曲线 $y=x+C x^2$ 与直线 $x=1,x=2$ 及 $x$ 轴所围成的平面图形绕 $x$ 轴旋转一周的旋转体体积为
$ V(C)=integral_1^2 pi (x+C x^2)^2 dif x=pi (31/5 C^2+15/2 C+7/3). $
令 $V'(C)=pi (62/5 C+15/2)=0$，得 $C=-75/124$. 又 $V''(C)=62/5 pi>0$，故 $C=-75/124$ 为唯一极小值点，也是最小值点，于是得
$ y=y(x)=x-75/124 x^2. $
]
]

#ezexam.question(label: n => [2009 数二 18])[
设非负函数 $y=y(x)(x>=0)$ 满足微分方程 $x y''-y'+2=0$. 当曲线 $y=y(x)$ 过原点时，其与直线 $x=1$ 及 $y=0$ 围成的平面区域 $D$ 的面积为2，求 $D$ 绕 $y$ 轴旋转所得旋转体的体积.
#ezexam.solution(show-number: false)[
解法1　记 $y'=p$，则 $y''=p'$，代入微分方程，当 $x>0$ 时，$p'-1/x p=-2/x$，解得
$ y'=p=e^(integral 1/x dif x)(integral -2/x e^(-integral 1/x dif x)dif x+C_1) \
=x(integral -2/x^2 dif x+C_1)=2+C_1 x, $
因此 $y=2x+1/2 C_1 x^2+C_2(x>0)$. 由已知 $y(0)=0$，有 $lim_(x->0^+)y=0$，于是 $C_2=0,y=2x+1/2 C_1 x^2$. 由于 $2=integral_0^1(2x+1/2 C_1 x^2)dif x=1+1/6 C_1$，所以 $C_1=6$，故 $y=2x+3x^2$. 由于 $x=1/3(sqrt(3y+1)-1),0<=y<=5$，故所求体积为
$ V=5pi-pi integral_0^5 x^2 dif y \
=5pi-pi/9 integral_0^5(sqrt(3y+1)-1)^2 dif y \
=5pi-(13pi)/6=(17pi)/6. $

解法2　（同解法1）$y=2x+3x^2$. 所求体积为
$ V=2pi integral_0^1 x y(x)dif x \
=2pi integral_0^1(2x^2+3x^3)dif x=(17pi)/6. $
]
]

#ezexam.question(label: n => [2009 数二 20])[
设 $y=y(x)$ 是区间 $(-pi,pi)$ 内过点 $(-pi/sqrt(2),pi/sqrt(2))$ 的光滑曲线. 当 $-pi<x<0$ 时，曲线上任一点处的法线都过原点；当 $0<=x<pi$ 时，函数 $y(x)$ 满足 $y''+y+x=0$. 求函数 $y(x)$ 的表达式.
#ezexam.solution(show-number: false)[
解　当 $-pi<x<0$ 时，设 $(x,y)$ 为曲线上任一点，由导数几何意义，法线斜率为 $k=-1/((dif y)/(dif x))$. 由题意，法线斜率为 $y/x$，所以有 $(dif y)/(dif x)=-x/y$. 分离变量，解得 $x^2+y^2=C$. 由初始条件 $y(-pi/sqrt(2))=pi/sqrt(2)$，得 $C=pi^2$，所以
$ y=sqrt(pi^2-x^2),quad -pi<x<0. quad "①" $
当 $0<=x<pi$ 时，$y''+y+x=0$ 的通解为
$ y=C_1 cos x+C_2 sin x-x,quad "②" $
$ y'=-C_1 sin x+C_2 cos x-1. quad "③" $
因为曲线 $y=y(x)$ 光滑，所以 $y(x)$ 连续且可导，由①式知
$ y(0)=lim_(x->0^-)y(x)=lim_(x->0^-)sqrt(pi^2-x^2)=pi, $
$ y'(0)=y'_-(0)=lim_(x->0^-)(sqrt(pi^2-x^2)-pi)/x=0, $
代入②、③式，得 $C_1=pi,C_2=1$，故 $y=pi cos x+sin x-x,0<=x<pi$. 因此
$ y(x)=cases(sqrt(pi^2-x^2) quad -pi<x<0,pi cos x+sin x-x quad 0<=x<pi). $
]
]

#ezexam.question(label: n => [2014 数二 16])[
已知函数 $y=y(x)$ 满足微分方程 $x^2+y^2 y'=1-y'$，且 $y(2)=0$，求 $y(x)$ 的极大值与极小值.
#ezexam.solution(show-number: false)[
由 $x^2+y^2 y'=1-y'$ 得 $y'=(1-x^2)/(1+y^2)$. 令 $y'=0$，得 $x=+-1$. 当 $x<-1$ 时，$y'<0$；当 $-1<x<1$ 时，$y'>0$；当 $x>1$ 时，$y'<0$. 因此，$x=-1$ 为极小值点，$x=1$ 为极大值点. 将原方程分离变量后得 $(1+y^2)dif y=(1-x^2)dif x$，其通解为 $x^3+y^3-3x+3y=C$. 又 $y(2)=0$，得 $C=2$. 故 $x^3+y^3-3x+3y=2$. 所以 $y(x)$ 的极小值为 $y(-1)=0$，$y(x)$ 的极大值为 $y(1)=1$.
]
]

#ezexam.question(label: n => [2019 数二 17、数三 17])[
设函数 $y(x)$ 是微分方程 $y'-x y=1/(2sqrt(x))e^(x^2/2)$ 满足条件 $y(1)=sqrt(e)$ 的特解.

（1）求 $y(x)$；

（2）设平面区域 $D={(x,y) | 1<=x<=2,0<=y<=y(x)}$，求 $D$ 绕 $x$ 轴旋转所得旋转体的体积.
#ezexam.solution(show-number: false)[
（1）由一阶线性方程通解公式，
$ y(x)=e^(x^2/2)(C+integral 1/(2sqrt(x))dif x)=e^(x^2/2)(sqrt(x)+C). $
由 $y(1)=sqrt(e)$ 得 $C=0$，故 $y(x)=sqrt(x)e^(x^2/2)$.

（2）旋转体体积为
$ V=pi integral_1^2 y^2(x)dif x=pi integral_1^2 x e^(x^2)dif x=pi/2(e^4-e). $
]
]

#ezexam.question(label: n => [2021 数二 20])[
设 $y=y(x)$（$x>0$）是微分方程 $x y'-6y=-6$ 满足条件 $y(sqrt(3))=10$ 的解.

（1）求 $y(x)$；

（2）设 $P$ 为曲线 $y=y(x)$ 上一点，记曲线 $y=y(x)$ 在点 $P$ 处的法线在 $y$ 轴上的截距为 $I_P$. 当 $I_P$ 最小时，求点 $P$ 的坐标.
#ezexam.solution(show-number: false)[
（1）方程化为 $y'-6y/x=-6/x$，解得 $y=C x^6+1$. 由 $y(sqrt(3))=10$ 得 $C=1/3$，故 $y=x^6/3+1$.

（2）在点 $P(x,y)$ 处的法线为 $Y-y=-(X-x)/(2x^5)$，故截距为 $I_P=1/(2x^4)+x^6/3+1$. 导数为 $-2/x^5+2x^5$，在 $0<x<1$ 时为负，在 $x>1$ 时为正，故最小值在 $x=1$ 取到，所求点为 $(1,4/3)$.
]
]

#ezexam.question(label: n => [2022 数二 18])[
设函数 $y(x)$ 是微分方程 $2x y'-4y=2ln x-1$ 满足条件 $y(1)=1/4$ 的解，求曲线 $y=y(x)$（$1<=x<=e$）的弧长.
#ezexam.solution(show-number: false)[
分析　本题考查一阶线性微分方程与曲线弧长. 方程化为 $y'-2y/x=(ln x-1/2)/x$. 通解为
$ y=x^2[C+integral(ln x-1/2)/x^3 dif x]=C x^2-1/2 ln x. $
由初值条件得 $C=1/4$，故 $y=x^2/4-ln x/2$. 因而弧长为
$ s=integral_1^e sqrt(1+(x/2-1/(2x))^2)dif x
=1/2 integral_1^e(x+1/x)dif x=(e^2+1)/4. $

典型错误　不熟悉一阶线性方程解法；不熟悉弧微分公式；计算错误.
]
]

*物理与经济应用*

#ezexam.question(label: n => [1993 数一 9、数二 9])[
设物体 $A$ 从点 $(0,1)$ 出发，以速度大小为常数 $v$ 沿 $y$ 轴正向运动. 物体 $B$ 从点 $(-1,0)$ 与 $A$ 同时出发，其速度大小为 $2v$，方向始终指向 $A$. 试建立物体 $B$ 的运动轨迹所满足的微分方程，并写出初始条件.
#ezexam.solution(show-number: false)[
设时刻 $t$，$B$ 位于 $(x,y)$，$A$ 位于 $(0,1+v t)$，则
$ y'=(y-1-v t)/x, quad x y''=-v (dif t)/(dif x). $
由 $2v=(dif s)/(dif t)=sqrt(1+(y')^2)(dif x)/(dif t)$ 得
$ (dif t)/(dif x)=1/(2v)sqrt(1+(y')^2). $
故所求方程和初始条件为
$ x y''+1/2 sqrt(1+(y')^2)=0, quad y(-1)=0, quad y'(-1)=1. $
#cetz.canvas({
  import cetz.draw: *
  let a = 1 + calc.sqrt(2)
  let f(u) = a * (1 - calc.sqrt(u)) - (1 - calc.pow(u, 1.5)) / (3 * a)
  let pts = range(101).map(i => { let u = 1 - i / 100; (-2 * u, 2 * f(u)) })
  line((-2.6, 0), (1.2, 0), mark: (end: ">"))
  line((0, -0.3), (0, 4.8), mark: (end: ">"))
  line(..pts)
  let u = 0.45
  let yb = f(u)
  let slope = (a / calc.sqrt(u) - calc.sqrt(u) / a) / 2
  line((-2 * u, 2 * yb), (0, 2 * (yb + u * slope)), stroke: (dash: "dashed"))
  content((-2, -0.25), $-1$)
  content((0.2, -0.2), $O$)
  content((1.3, -0.1), $x$)
  content((0.2, 4.8), $y$)
  content((0.2, 2), $1$)
  content((-2 * u - 0.2, 2 * yb), $B$)
  content((0.25, 2 * (yb + u * slope)), $A$)
})

由全概率公式，$P=10/12 dot 2/11+2/12 dot 1/11=1/6$.
]
]

#ezexam.question(label: n => [1998 数一 5、数二 7])[
从船上向海中沉放某种探测仪器，按探测要求，需确定仪器的下沉深度 $y$（从海平面算起）与下沉速度 $v$ 之间的函数关系. 设仪器在重力作用下，从海平面由静止开始铅直下沉，在下沉过程中还受到阻力和浮力的作用. 仪器的质量为 $m$，体积为 $B$，海水的比重为 $rho$，仪器所受的阻力与速度成正比，比例系数为 $k>0$. 建立 $y$ 与 $v$ 所满足的微分方程，并求出函数关系 $y=y(v)$.
#ezexam.solution(show-number: false)[
取沉放点为原点 $O$，$O y$ 轴的正向铅直向下，则由牛顿第二定律得
$ m frac(dif^2 y,dif t^2)=m g-B rho-k v. quad "（1分）" $
将 $frac(dif^2 y,dif t^2)=v frac(dif v,dif y)$ 代入，消去 $t$，得
$ m v frac(dif v,dif y)=m g-B rho-k v. quad "（2分）" $
分离变量得 $dif y=frac(m v,m g-B rho-k v) dif v$，积分得
$ y=-frac(m,k)v-frac(m(m g-B rho),k^2) ln(m g-B rho-k v)+C. quad "（4分）" $
由初始条件 $v|_(y=0)=0$，定出 $C=frac(m(m g-B rho),k^2) ln(m g-B rho)$. 所求函数为
$ y=-frac(m,k)v-frac(m(m g-B rho),k^2) ln frac(m g-B rho-k v,m g-B rho). quad "（6分）" $
]
]
