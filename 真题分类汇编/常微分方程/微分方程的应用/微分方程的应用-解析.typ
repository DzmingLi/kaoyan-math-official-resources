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

*补充题目*

#ezexam.question(label: n => [1995 数三 3（6）])[
设单位质点在水平面内作直线运动，初速度 $v|_(t=0)=v_0$. 已知阻力与速度成正比（比例常数为1），问 $t$ 为多少时此质点的速度为 $v_0/3$？并求到此时刻该质点所经过的路程.
#ezexam.solution(show-number: false)[
由 $v'+v=0$、$v(0)=v_0$ 得 $v=v_0 e^(-t)$. 故 $t=ln 3$，路程为 $integral_0^(ln 3)v_0 e^(-t)dif t=2v_0/3$.
]
]

#ezexam.question(label: n => [1999 数一 7、数二 6])[
为清除井底的污泥，用缆绳将抓斗放入井底，抓起污泥后提出井口（见图）. 已知井深30 m，抓斗自重400 N，缆绳每米重50 N，抓斗抓起的污泥重2000 N，提升速度为3 m/s，在提升过程中，污泥以20 N/s的速率从抓斗缝隙中漏掉. 现将抓起污泥的抓斗提升至井口，问克服重力需作多少焦耳的功？

（说明：①1 N × 1 m = 1 J；m、N、s、J分别表示米、牛顿、秒、焦耳.②抓斗的高度及位于井口上方的缆绳长度忽略不计.）
#import "@preview/cetz:0.5.2"
#let well-diagram(axis: false) = cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 line((-1.3,3),(0,3),(0,0),(0.8,0),(0.8,3),(1.1,3))
 for y in range(0,16) {let t=y*0.2; line((-0.1,t),(0,t+0.1));line((0.8,t),(0.9,t+0.1))}
 circle((-0.9,3.45),radius:0.22);circle((0.1,3.45),radius:0.22)
 line((-1.08,3),(-0.9,3.45),(-0.72,3));line((-0.25,3),(0.1,3.45))
 line((-0.9,3.67),(0.1,3.67));line((0.32,3.45),(0.32,1.65))
 line((0.16,1.65),(0.48,1.65),(0.58,1.35),(0.06,1.35),close:true)
 for x in (0.22,0.32,0.42) {line((x,1.48),(x,0.95),stroke:(dash:"dashed"))}
 if axis {
  line((1.45,0),(1.45,3.6),mark:(end:">"));content((1.52,3.75),$x$)
  for (y,t) in ((0,[$0$]),(1.5,[$x$]),(1.75,[$x+dif x$]),(3,[$30$])) {
   line((1.4,y),(1.5,y));content((1.8,y),t)
  }
 }
})
#well-diagram()
#ezexam.solution(show-number: false)[
作 $x$ 轴如图所示，将抓起污泥的抓斗提升至井口需作功 $w=w_1+w_2+w_3$，其中 $w_1$ 是克服抓斗自重所作的功；$w_2$ 是克服缆绳重力所作的功；$w_3$ 为提出污泥所作的功.
#well-diagram(axis: true)
由题意知
$ w_1=400times 30=12000. quad "（1分）" $
将抓斗由 $x$ 处提升到 $x+dif x$ 处，克服缆绳重力所作的功为 $dif w_2=50(30-x)dif x$，从而
$ w_2=integral_0^30 50(30-x)dif x=22500. quad "（3分）" $
在时间间隔 $[t,t+dif t]$ 内提升污泥需作功为 $dif w_3=3(2000-20t)dif t$，将污泥从井底提升至井口共需时间 $frac(30,3)=10$，所以
$ w_3=integral_0^10 3(2000-20t)dif t=57000. quad "（5分）" $
因此，共需作功
$ w=12000+22500+57000=91500 quad ("J"). quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数二 7])[
某湖泊的水量为 $V$，每年排入湖泊内含污染物 $A$ 的污水量为 $frac(V,6)$，流入湖泊内不含 $A$ 的水量为 $frac(V,6)$，流出湖泊的水量为 $frac(V,3)$. 已知1999年底湖中 $A$ 的含量为 $5m_0$，超过国家规定指标. 为了治理污染，从2000年初起，限定排入湖泊中含 $A$ 污水的浓度不超过 $frac(m_0,V)$. 问至多需经过多少年，湖泊中污染物 $A$ 的含量降至 $m_0$ 以内？（注：设湖水中 $A$ 的浓度是均匀的.）
#ezexam.solution(show-number: false)[
设从2000年初（令此时 $t=0$）开始，第 $t$ 年湖泊中污染物 $A$ 的总量为 $m$，浓度为 $frac(m,V)$，则在时间间隔 $[t,t+dif t]$ 内，排入湖泊中 $A$ 的量为 $frac(m_0,V)dot frac(V,6)dif t=frac(m_0,6)dif t$，流出湖泊的水中 $A$ 的量为 $frac(m,V)dot frac(V,3)dif t=frac(m,3)dif t$，因而在此时间间隔内湖泊中污染物 $A$ 的改变量
$ dif m=(frac(m_0,6)-frac(m,3))dif t. quad "（3分）" $
由分离变量法解得
$ m=frac(m_0,2)-C e^(-t/3), $
代入初始条件
$ m|_(t=0)=5m_0,quad "得" C=-frac(9,2)m_0. $
于是
$ m=frac(m_0,2)(1+9e^(-t/3)). quad "（6分）" $
令 $m=m_0$，得 $t=6ln 3$，

即至多需经过 $6ln 3$ 年，湖泊中污染物 $A$ 的含量降至 $m_0$ 以内. （7分）
]
]

#ezexam.question(label: n => [2001 数一 8])[
设有一高度为 $h(t)$（$t$ 为时间）的雪堆在融化过程中，其侧面满足方程 $z=h(t)-(2(x^2+y^2))/h(t)$（设长度单位为厘米，时间单位为小时），已知体积减少的速率与侧面积成正比（比例系数0.9），问高度为130（厘米）的雪堆全部融化需多少小时？
#ezexam.solution(show-number: false)[
*解* 记 $V$ 为雪堆体积，$S$ 为雪堆的侧面积，则
$ V &= integral_0^(h(t)) dif z integral.double_(x^2+y^2 <= 1/2 [h^2(t)-h(t)z]) dif x dif y \
&= integral_0^(h(t)) 1/2 pi [h^2(t)-h(t)z] dif z=pi/4 h^3(t), \
S &= integral.double_(x^2+y^2 <= h^2(t)/2) sqrt(1+(z'_x)^2+(z'_y)^2) dif x dif y \
&= integral.double_(x^2+y^2 <= h^2(t)/2) sqrt(1+(16(x^2+y^2))/h^2(t)) dif x dif y \
&= (2pi)/h(t) integral_0^(h(t)/sqrt(2)) [h^2(t)+16r^2]^(1/2) r dif r=(13pi h^2(t))/12. $
由题意知 $(dif V)/(dif t)=-0.9S$，所以 $(dif h(t))/(dif t)=-13/10$，因此 $h(t)=-13/10 t+C$. 由 $h(0)=130$ 得 $h(t)=-13/10 t+130$. 令 $h(t)->0$ 得 $t=100$（小时）. 因此高度为130厘米的雪堆全部融化所需时间为100小时.
]
]

#ezexam.question(label: n => [2001 数二 9])[
一个半球体状的雪堆，其体积融化的速率与半球面面积 $S$ 成正比，比例常数 $K>0$. 假设在融化过程中雪堆始终保持半球体状，已知半径为 $r_0$ 的雪堆在开始融化的3小时内，融化了其体积的 $7/8$，问雪堆全部融化需要多少小时？
#ezexam.solution(show-number: false)[
*解法1* 设雪堆在时刻 $t$ 的体积 $V=2/3 pi r^3$，侧面积 $S=2pi r^2$，由题设知
$ (dif V)/(dif t)=2pi r^2 (dif r)/(dif t)=-K S=-2pi K r^2, $
于是 $(dif r)/(dif t)=-K$，积分得 $r=-K t+C$，由 $r|_(t=0)=r_0$，有 $r=r_0-K t$. 又 $V|_(t=3)=1/8 V|_(t=0)$，即 $2/3 pi (r_0-3K)^3=1/8 dot 2/3 pi r_0^3$，这样 $K=1/6 r_0$，从而 $r=r_0-1/6 r_0 t$. 因雪堆全部融化时 $r=0$，故得 $t=6$，即雪堆全部融化需6小时.

*解法2* 设雪堆在时刻 $t$ 的体积 $V=2/3 pi r^3$，侧面积 $S=2pi r^2$，从而 $S=root(3,18pi V^2)$. 由题设知 $(dif V)/(dif t)=-K S=-root(3,18pi V^2)K$，即
$ (dif V)/root(3,V^2)=-root(3,18pi)K dif t. $
积分得 $3root(3,V)=-root(3,18pi)K t+C$. 设 $V|_(t=0)=V_0$，得 $C=3root(3,V_0)$，故有 $3root(3,V)=3root(3,V_0)-root(3,18pi)K t$. 又由 $V|_(t=3)=1/8 V_0$ 得 $3/2 root(3,V_0)=3root(3,V_0)-3root(3,18pi)K$，从而 $K=root(3,V_0)/(2root(3,18pi))$，故 $3root(3,V)=3root(3,V_0)-1/2 root(3,V_0)t$. 令 $V=0$，得 $t=6$，即雪堆全部融化需6小时.
]
]

#ezexam.question(label: n => [2004 数一 16、数二 20])[
某种飞机在机场降落时，为了减少滑行距离，在触地的瞬间，飞机尾部张开减速伞，以增大阻力，使飞机迅速减速并停下. 现有一质量为9000 kg的飞机，着陆时的水平速度为700 km/h. 经测试，减速伞打开后，飞机所受的总阻力与飞机的速度成正比（比例系数为 $k=6.0 times 10^6$）. 问从着陆点算起，飞机滑行的最长距离是多少？

注　kg表示千克，km/h表示千米/小时.
#ezexam.solution(show-number: false)[
解　由题设，飞机的质量 $m=9000$ kg，着陆时的速度 $v_0=700$ km/h. 从飞机接触跑道开始计时，设 $t$ 时刻飞机的滑行距离为 $x(t)$，速度为 $v(t)$. 法1　根据牛顿第二定律，得 $m (dif v)/(dif t)=-k v$，又
$ (dif v)/(dif t)=(dif v)/(dif x) dot (dif x)/(dif t)=v (dif v)/(dif x), $
由以上二式得 $dif x=-m/k dif v$. 积分得 $x(t)=-m/k v+C$. 由于 $v(0)=v_0,x(0)=0$，故得 $C=m/k v_0$，从而
$ x(t)=m/k(v_0-v(t)). $
当 $v(t)->0$ 时，
$ x(t)->(m v_0)/k=(9000 times 700)/(6.0 times 10^6) ("km")=1.05 ("km"). $
所以，飞机滑行的最长距离为1.05 km. 法2　根据牛顿第二定律，得 $m (dif v)/(dif t)=-k v$，所以
$ (dif v)/v=-k/m dif t. $
两端积分得通解 $v=C e^(-k/m t)$，代入初始条件 $v|_(t=0)=v_0$，解得 $C=v_0$，故 $v(t)=v_0 e^(-k/m t)$. 飞机滑行的最长距离为
$ x=integral_0^(+infinity) v(t) dif t=lr(- (m v_0)/k e^(-k/m t))|_0^(+infinity)=(m v_0)/k=1.05 ("km"). $

法3　根据牛顿第二定律，得
$ m (dif^2 x)/(dif t^2)=-k (dif x)/(dif t),quad (dif^2 x)/(dif t^2)+k/m (dif x)/(dif t)=0, $
其特征方程为 $r^2+k/m r=0$，解之得 $r_1=0,r_2=-k/m$，故
$ x=C_1+C_2 e^(-k/m t). $
由 $x|_(t=0)=0,v|_(t=0)=lr((dif x)/(dif t))|_(t=0)=lr(- (k C_2)/m e^(-k/m t))|_(t=0)=v_0$，得 $C_1=-C_2=(m v_0)/k$. 于是 $x(t)=(m v_0)/k (1-e^(-k/m t))$. 当 $t->+infinity$ 时，$x(t)->(m v_0)/k=1.05 ("km")$. 所以，飞机滑行的最长距离为1.05 km.
]
]

#ezexam.question(label: n => [2015 数二 20])[
已知高温物体置于低温介质中，任一时刻该物体温度对时间的变化率与该时刻物体和介质的温差成正比. 现将一初始温度为 120 ℃ 的物体在 20 ℃ 恒温介质中冷却，30 min 后该物体温度降至 30 ℃. 若要将该物体的温度继续降至 21 ℃，还需冷却多长时间？
#ezexam.solution(show-number: false)[
设该物体在 $t$ 时刻的温度为 $T(t)$（℃），由题意得 $dif T/dif t=-k(T-20)$，其中 $k$ 为比例系数，$k>0$. 解得 $T=C e^(-k t)+20$. 将初始条件 $T(0)=120$ 代入上式，解得 $C=100$. 故 $T=100e^(-k t)+20$. 将 $t=30,T=30$ 代入上式得 $k=(ln 10)/30$. 所以 $T=100e^(-(ln 10)/30 t)+20$. 令 $T=21$，得 $t=60$. 因此要降至 21 ℃，还需 $60-30=30$（min）.
]
]
