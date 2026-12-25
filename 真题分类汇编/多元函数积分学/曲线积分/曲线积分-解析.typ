#import "../../template.typ": collection
#show: collection.with(title: "曲线积分分类汇编", subject: "曲线积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：曲线积分

#ezexam.question(label: n => [1987 数一 1（4）])[
设 $L$ 为取正向的圆周 $x^2+y^2=9$，则曲线积分 $integral.cont_L (2x y-2y)dif x+(x^2-4x)dif y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
*解法一* 直接利用圆 $L$ 的参数式方程计算：
$ "原式"&=integral_0^(2pi)[(2 dot 3cos t dot 3sin t-6sin t)(-3sin t)+(9cos^2 t-12cos t)3cos t]dif t \
&=integral_0^(2pi)(-54sin^2 t cos t+18sin^2 t+27cos^3 t-36cos^2 t)dif t \
&=0+9integral_0^(2pi)(1-cos 2t)dif t+27integral_0^(2pi)(1-sin^2 t)dif(sin t) \
&quad-18integral_0^(2pi)(1+cos 2t)dif t \
&=(18pi-0)+27(0-0)-18(2pi+0)=-18pi. $
*解法二* $L$ 所围成区域为 $D:x^2+y^2<=3^2$. 根据格林公式，
$ "原式"&=integral.double_D[frac(partial,partial x)(x^2-4x)-frac(partial,partial y)(2x y-2y)]dif x dif y \
&=integral.double_D[(2x-4)-(2x-2)]dif x dif y=-2integral.double_D dif x dif y=-18pi. $
]
]

#ezexam.question(label: n => [1989 数一 1（3）])[
设平面曲线 $L$ 为下半圆周 $y=-sqrt(1-x^2)$，则曲线积分 $integral_L(x^2+y^2)dif s=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
解法一：$L$ 的方程为 $y=-sqrt(1-x^2),-1<=x<=1$，且
$ dif s=sqrt(1+y'^2)dif x=frac(dif x,sqrt(1-x^2)). $
所以
$ integral_L (x^2+y^2)dif s=integral_(-1)^1 frac(x^2+1-x^2,sqrt(1-x^2))dif x=arcsin x|_(-1)^1=pi. $
解法二：由 $L$ 的方程 $x^2+y^2=1,y<=0$，得
$ integral_L (x^2+y^2)dif s=integral_L 1dif s=pi. $
注：解法一是把对弧长的曲线积分化为参数的定积分. 当曲线用直角坐标方程 $y=f(x)$ 表示时，$dif s=sqrt(1+f'(x)^2)dif x$；用极坐标方程 $rho=rho(theta)$ 表示时，$dif s=sqrt(rho^2+rho'^2)dif theta$. 一般地，若曲线的参数方程为 $x=phi(t),y=psi(t),a<=t<=b$，则
$ integral_L f(x,y)dif s=integral_a^b f(phi(t),psi(t))sqrt(phi'(t)^2+psi'(t)^2)dif t. $
解法二利用曲线方程简化被积函数. 若在曲线上 $f(x,y)=k$，则曲线积分等于 $k$ 乘以曲线的弧长.
]
]

#ezexam.question(label: n => [1989 数一 3（2）])[
设曲线积分 $integral_C x y^2 dif x+y phi(x)dif y$ 与路径无关，其中 $phi(x)$ 具有连续的导数，且 $phi(0)=0$，计算 $integral_((0,0))^((1,1))x y^2 dif x+y phi(x)dif y$ 的值.
#ezexam.solution(show-number: false)[
记 $P=x y^2,Q=y phi(x)$，由积分与路径无关，得
$ frac(partial P,partial y)=frac(partial Q,partial x), quad 2x y=y phi'(x). $
所以 $phi(x)=x^2+C$. 由 $phi(0)=0$，得 $C=0$，即 $phi(x)=x^2$. 取路径 $(0,0)->(1,0)->(1,1)$，则
$ integral_((0,0))^((1,1))x y^2 dif x+x^2 y dif y=integral_0^1 0dif x+integral_0^1 y dif y=frac(1,2). $
]
]

#ezexam.question(label: n => [1991 数一 4、数二 4（3）])[
在过点 $O(0,0)$ 和 $A(pi,0)$ 的曲线族 $y=a sin x$（$a>0$）中，求一条曲线 $L$，使沿该曲线从 $O$ 到 $A$ 的积分 $integral_L (1+y^3) dif x+(2x+y) dif y$ 的值最小.
#ezexam.solution(show-number: false)[
代入 $y=a sin x$，得
$ I(a)=integral_0^pi [1+a^3 sin^3 x+(2x+a sin x)a cos x]dif x
=pi-4a+4a^3/3. $
令 $I'(a)=4(a^2-1)=0$，在 $a>0$ 内唯一驻点为 $a=1$. 其左侧导数为负，右侧为正，故取得最小值. 所求曲线为 $y=sin x$（$0<=x<=pi$）.
]
]

#ezexam.question(label: n => [1993 数一 2（4）、数二 2（4）])[
设曲线积分 $integral_l [f(x)-e^x]sin y dif x-f(x)cos y dif y$ 与路径无关，其中 $f(x)$ 具有一阶连续导数，且 $f(0)=0$，则 $f(x)$ 等于（　）.
#choices[$(e^(-x)-e^x)/2$][$(e^x-e^(-x))/2$][$(e^x+e^(-x))/2-1$][$1-(e^x+e^(-x))/2$]
#ezexam.solution(show-number: false)[
B. 由 $P_y=Q_x$ 得 $f'+f=e^x$，解得 $f=e^x/2+C e^(-x)$. 由 $f(0)=0$ 得 $C=-1/2$.
]
]

#ezexam.question(label: n => [1995 数一 6、数二 6])[
设函数 $Q(x,y)$ 在 $x O y$ 平面上具有一阶连续偏导数，曲线积分 $integral_L 2x y dif x+Q(x,y)dif y$ 与路径无关，并且对任意 $t$ 恒有
$ integral_((0,0))^((t,1))2x y dif x+Q(x,y)dif y=integral_((0,0))^((1,t))2x y dif x+Q(x,y)dif y. $
求 $Q(x,y)$.
#ezexam.solution(show-number: false)[
路径无关给出 $Q_x=2x$，所以 $Q=x^2+c(y)$. 两端积分分别为 $t^2+integral_0^1 c(y)dif y$ 与 $t+integral_0^t c(y)dif y$. 对 $t$ 求导得 $2t=1+c(t)$，故 $Q(x,y)=x^2+2y-1$.
]
]

#ezexam.question(label: n => [1997 数一 3（2）])[
计算曲线积分 $integral.cont_c (z-y)dif x+(x-z)dif y+(x-y)dif z$，其中 $c$ 是曲线 $cases(x^2+y^2=1,x-y+z=2)$，从 $z$ 轴正向往 $z$ 轴负向看 $c$ 的方向是顺时针的.
#ezexam.solution(show-number: false)[
令向量场 $F=(z-y,x-z,x-y)$，则 $op("rot")F=(0,0,2)$. 取平面 $x-y+z=2$ 内以 $c$ 为边界的曲面，法向量向下. 由斯托克斯公式，所求为
$ -2integral.double_(x^2+y^2<=1)dif x dif y=-2pi. $
]
]

#ezexam.question(label: n => [1999 数一 4])[
求 $I=integral_L (e^x sin y-b(x+y))dif x+(e^x cos y-a x)dif y$，其中 $a,b$ 为正的常数，$L$ 为从点 $A(2a,0)$ 沿曲线 $y=sqrt(2a x-x^2)$ 到点 $O(0,0)$ 的弧.
#ezexam.solution(show-number: false)[
*解法1* 添加从点 $O(0,0)$ 沿 $y=0$ 到点 $A(2a,0)$ 的有向直线段 $L_1$，
$ I&=integral_(L union L_1) (e^x sin y-b(x+y))dif x+(e^x cos y-a x)dif y \
&quad-integral_(L_1) (e^x sin y-b(x+y))dif x+(e^x cos y-a x)dif y. quad "（1分）" $
由格林公式，前一积分
$ I_1=integral.double_D (b-a)dif sigma=frac(pi,2)a^2(b-a), quad "（3分）" $
其中 $D$ 为 $L union L_1$ 所围成的半圆域. 直接计算后一积分可得
$ I_2=integral_0^(2a) (-b x)dif x=-2a^2 b. quad "（4分）" $
从而
$ I=I_1-I_2=frac(pi,2)a^2(b-a)+2a^2 b=(frac(pi,2)+2)a^2 b-frac(pi,2)a^3. quad "（5分）" $
*解法2*
$ I&=integral_L (e^x sin y-b(x+y))dif x+(e^x cos y-a x)dif y \
&=integral_L e^x sin y dif x+e^x cos y dif y-integral_L b(x+y)dif x+a x dif y. quad "（1分）" $
前一积分与路径无关，所以
$ integral_L e^x sin y dif x+e^x cos y dif y=e^x sin y|_((2a,0))^((0,0))=0. quad "（2分）" $
对后一积分，取 $L$ 的参数方程：$cases(x=a+a cos t,y=a sin t)$，$t$ 从0到 $pi$，得
$ integral_L b(x+y)dif x+a x dif y&=integral_0^pi (-a^2 b sin t-a^2 b sin t cos t \
&quad-a^2 b sin^2 t+a^3 cos t+a^3 cos^2 t)dif t \
&=-2a^2 b-frac(1,2)pi a^2 b+frac(1,2)pi a^3. quad "（4分）" $
从而 $I=(frac(pi,2)+2)a^2 b-frac(pi,2)a^3$. （5分）
]
]

#ezexam.question(label: n => [2000 数一 5])[
计算曲线积分 $I=integral.cont_L frac(x dif y-y dif x,4x^2+y^2)$，其中 $L$ 是以点 $(1,0)$ 为中心，$R$ 为半径的圆周（$R>1$），取逆时针方向.
#ezexam.solution(show-number: false)[
$ P=frac(-y,4x^2+y^2),quad Q=frac(x,4x^2+y^2), $
$ frac(partial P,partial y)=frac(y^2-4x^2,(4x^2+y^2)^2)=frac(partial Q,partial x),quad (x,y)!=(0,0). quad "（1分）" $
作足够小椭圆 $C:cases(x=frac(delta,2)cos theta,y=delta sin theta)$（$theta in [0,2pi]$，$C$ 取逆时针方向）. （2分）

于是由格林公式有
$ integral.cont_(L+C^-) frac(x dif y-y dif x,4x^2+y^2)=0, quad "（4分）" $
即得
$ integral.cont_L frac(x dif y-y dif x,4x^2+y^2)&=integral.cont_C frac(x dif y-y dif x,4x^2+y^2) \
&=integral_0^(2pi) frac(frac(1,2)delta^2,delta^2)dif theta=pi. quad "（6分）" $
]
]

#ezexam.question(label: n => [2001 数一 6])[
计算 $I=integral.cont_L (y^2-z^2)dif x+(2z^2-x^2)dif y+(3x^2-y^2)dif z$，其中 $L$ 是平面 $x+y+z=2$ 与柱面 $|x|+|y|=1$ 的交线，从 $z$ 轴正向看去，$L$ 为逆时针方向.
#ezexam.solution(show-number: false)[
记 $S$ 为平面 $x+y+z=2$ 上 $L$ 所围成部分的上侧，$D$ 为 $S$ 在 $x O y$ 坐标面上的投影，由斯托克斯公式得
$ I&=integral.double_S (-2y-4z)dif y dif z+(-2z-6x)dif z dif x+(-2x-2y)dif x dif y \
&=-frac(2,sqrt(3))integral.double_S (4x+2y+3z)dif S \
&=-2integral.double_D (x-y+6)dif x dif y \
&=-12integral.double_D dif x dif y \
&=-24. $
]
]

#ezexam.question(label: n => [2002 数一 6])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内具有一阶连续导数，$L$ 是上半平面（$y>0$）内的有向分段光滑曲线，其起点为 $(a,b)$，终点为 $(c,d)$. 记
$ I=integral_L 1/y [1+y^2 f(x y)] dif x+x/y^2 [y^2 f(x y)-1] dif y, $
（1）证明曲线积分 $I$ 与路径 $L$ 无关；

（2）当 $a b=c d$ 时，求 $I$ 的值.
#ezexam.solution(show-number: false)[
（1）*证* 因为
$ (partial)/(partial y){1/y [1+y^2 f(x y)]}=f(x y)-1/y^2+x y f'(x y)=(partial)/(partial x){x/y^2 [y^2 f(x y)-1]} $
在上半平面内处处成立，所以在上半平面内曲线积分 $I$ 与路径无关.

（2）*解法1* 由于 $I$ 与路径无关，故可取积分路径 $L$ 为由点 $(a,b)$ 到点 $(c,b)$ 再到点 $(c,d)$ 的折线段，所以
$ I &= integral_a^c 1/b [1+b^2 f(b x)] dif x+integral_b^d c/y^2 [y^2 f(c y)-1] dif y \
&= (c-a)/b+integral_a^c b f(b x) dif x+integral_b^d c f(c y) dif y+c/d-c/b \
&= c/d-a/b+integral_(a b)^(b c) f(t) dif t+integral_(b c)^(c d) f(t) dif t \
&= c/d-a/b+integral_(a b)^(c d) f(t) dif t. $
当 $a b=c d$ 时，$integral_(a b)^(c d) f(t) dif t=0$，由此得 $I=c/d-a/b$.

*解法2*
$ I=integral_L (dif x)/y-(x dif y)/y^2+integral_L y f(x y) dif x+x f(x y) dif y, \
integral_L (dif x)/y-(x dif y)/y^2=c/d-a/b. $
设 $F(x)$ 为 $f(x)$ 的一个原函数，则
$ integral_L y f(x y) dif x+x f(x y) dif y=integral_L f(x y) dif(x y)=F(c d)-F(a b), $
所以当 $a b=c d$ 时，$F(c d)-F(a b)=0$，由此得 $I=c/d-a/b$.
]
]

#ezexam.question(label: n => [2003 数一 5])[
已知平面区域 $D={(x,y)|0<=x<=pi,0<=y<=pi}$，$L$ 为 $D$ 的正向边界. 试证：

（1）$integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=integral.cont_L x e^(-sin y) dif y-y e^(sin x) dif x$；

（2）$integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x>=2pi^2$.
#ezexam.solution(show-number: false)[
*证法1* （1）
$ #text[左边]&=integral_0^pi pi e^(sin y) dif y-integral_pi^0 pi e^(-sin x) dif x=pi integral_0^pi (e^(sin x)+e^(-sin x)) dif x, \
#text[右边]&=integral_0^pi pi e^(-sin y) dif y-integral_pi^0 pi e^(sin x) dif x=pi integral_0^pi (e^(sin x)+e^(-sin x)) dif x, $
所以
$ integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=integral.cont_L x e^(-sin y) dif y-y e^(sin x) dif x. $
（2）由于 $e^(sin x)+e^(-sin x)>=2$，故由（1）得
$ integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=pi integral_0^pi (e^(sin x)+e^(-sin x)) dif x>=2pi^2. $
*证法2* （1）根据格林公式，得
$ integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=integral.double_D (e^(sin y)+e^(-sin x)) dif sigma, \
integral.cont_L x e^(-sin y) dif y-y e^(sin x) dif x=integral.double_D (e^(-sin y)+e^(sin x)) dif sigma. $
因为 $D$ 关于 $y=x$ 对称，所以
$ integral.double_D (e^(sin y)+e^(-sin x)) dif sigma=integral.double_D (e^(-sin y)+e^(sin x)) dif sigma, $
故
$ integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x=integral.cont_L x e^(-sin y) dif y-y e^(sin x) dif x. $
（2）由（1）知
$ integral.cont_L x e^(sin y) dif y-y e^(-sin x) dif x \
=integral.double_D (e^(sin y)+e^(-sin x)) dif sigma \
=integral.double_D (e^(sin x)+e^(-sin x)) dif sigma>=integral.double_D 2dif sigma=2pi^2. $
]
]

#ezexam.question(label: n => [2004 数一 3])[
设 $L$ 为正向圆周 $x^2+y^2=2$ 在第一象限中的部分，则曲线积分 $integral_L x dif y-2y dif x$ 的值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$3/2 pi$.
]
]

#ezexam.question(label: n => [2005 数一 19])[
设函数 $phi(y)$ 具有连续导数，在围绕原点的任意分段光滑简单闭曲线 $L$ 上，曲线积分 $integral.cont_L (phi(y)dif x+2x y dif y)/(2x^2+y^4)$ 的值为同一常数.

（Ⅰ）证明：对右半平面 $x>0$ 内的任意分段光滑简单闭曲线 $C$，有 $integral.cont_C(phi(y)dif x+2x y dif y)/(2x^2+y^4)=0$；

（Ⅱ）求函数 $phi(y)$ 的表达式.
#ezexam.solution(show-number: false)[
（Ⅰ）证　如下图所示，设 $C$ 是半平面 $x>0$ 内的任一分段光滑简单闭曲线，在 $C$ 上任意取定两点 $M,N$，作围绕原点的闭曲线 $overparen(M Q N R M)$，同时得到另一围绕原点的闭曲线 $overparen(M Q N P M)$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((-1.5,0),(3.7,0),mark:(end:">"));line((0,-1.4),(0,3.6),mark:(end:">"))
 bezier((1,2),(2.7,1.4),(1.4,3.6),(3.7,3.5),mark:(end:">"));bezier((2.7,1.4),(1,2),(1.6,.3),(.5,.8),mark:(end:">"))
 bezier((1,2),(2.7,1.4),(-3,-.5),(-.4,-3),stroke:(dash:"dashed"),mark:(end:">"))
 content((.85,2.1),$M$,anchor:"east");content((2.85,1.3),$N$);content((2,2.6),$R$);content((1.7,1.2),$P$);content((-.7,-1.1),$Q$);content((3,3),$C$);content((-.1,-.1),$O$,anchor:"north-east");content((3.7,0),$x$,anchor:"north");content((0,3.6),$y$,anchor:"east")
})
根据题设可知
$ integral.cont_(overparen(M Q N R M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)-integral.cont_(overparen(M Q N P M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)=0. $
根据第二类曲线积分的性质，利用上式可得
$ integral.cont_C (phi(y)dif x+2x y dif y)/(2x^2+y^4) \
=integral_(overparen(N R M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)+integral_(overparen(M P N))(phi(y)dif x+2x y dif y)/(2x^2+y^4) \
=integral_(overparen(N R M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)-integral_(overparen(N P M))(phi(y)dif x+2x y dif y)/(2x^2+y^4) \
=integral.cont_(overparen(M Q N R M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)-integral.cont_(overparen(M Q N P M))(phi(y)dif x+2x y dif y)/(2x^2+y^4)=0. $
（Ⅱ）解　设 $P=phi(y)/(2x^2+y^4),Q=(2x y)/(2x^2+y^4)$，$P,Q$ 在单连通区域 $x>0$ 内具有一阶连续偏导数. 由（Ⅰ）知，曲线积分 $integral_L(phi(y)dif x+2x y dif y)/(2x^2+y^4)$ 在该区域内与路径无关，故当 $x>0$ 时，总有 $(partial Q)/(partial x)=(partial P)/(partial y)$.
$ (partial Q)/(partial x)=(2y(2x^2+y^4)-4x dot 2x y)/(2x^2+y^4)^2=(-4x^2 y+2y^5)/(2x^2+y^4)^2, quad #text[①] \
(partial P)/(partial y)=(phi'(y)(2x^2+y^4)-4phi(y)y^3)/(2x^2+y^4)^2 \
=(2x^2 phi'(y)+phi'(y)y^4-4phi(y)y^3)/(2x^2+y^4)^2. quad #text[②] $
比较①、②两式的右端，得
$ phi'(y)=-2y, quad #text[③] \
phi'(y)y^4-4phi(y)y^3=2y^5. quad #text[④] $
由③得 $phi(y)=-y^2+C$，将 $phi(y)$ 代入④得 $2y^5-4C y^3=2y^5$，所以 $C=0$，从而 $phi(y)=-y^2$.
]
]

#ezexam.question(label: n => [2006 数一 19])[
设在上半平面 $D={(x,y)|y>0}$ 内，函数 $f(x,y)$ 具有连续偏导数，且对任意的 $t>0$ 都有 $f(t x,t y)=t^(-2)f(x,y)$. 证明：对 $D$ 内的任意分段光滑的有向简单闭曲线 $L$，都有
$ integral.cont_L y f(x,y)dif x-x f(x,y)dif y=0. $
#ezexam.solution(show-number: false)[
由格林公式知，对 $D$ 内的任意有向简单闭曲线 $L$，
$ integral.cont_L y f(x,y)dif x-x f(x,y)dif y=0 $
的充分必要条件是：对任意 $(x,y) in D$，有
$ 0=partial/(partial y)(y f(x,y))+partial/(partial x)(x f(x,y)) \
=2f(x,y)+y f'_2(x,y)+x f'_1(x,y). $
由于对任意的 $(x,y) in D$ 及 $t>0$ 都有 $f(t x,t y)=t^(-2)f(x,y)$，两边对 $t$ 求导，得
$ x f'_1(t x,t y)+y f'_2(t x,t y)=-2t^(-3)f(x,y). $
令 $t=1$，得 $2f(x,y)+x f'_1(x,y)+y f'_2(x,y)=0$，即
$ partial/(partial y)(y f(x,y))+partial/(partial x)(x f(x,y))=0, $
所以 $integral.cont_L y f(x,y)dif x-x f(x,y)dif y=0$.
]
]

#ezexam.question(label: n => [2008 数一 16])[
计算曲线积分 $integral_L sin 2x dif x+2(x^2-1)y dif y$，其中 $L$ 是曲线 $y=sin x$ 上从点 $(0,0)$ 到点 $(pi,0)$ 的一段.
#ezexam.solution(show-number: false)[
解法1　$ integral_L sin 2x dif x+2(x^2-1)y dif y \
=integral_0^pi [sin 2x+2(x^2-1)sin x dot cos x]dif x \
=integral_0^pi x^2 sin 2x dif x \
=lr.|-x^2/2 cos 2x|_0^pi+integral_0^pi x cos 2x dif x \
=-pi^2/2+lr.|x/2 sin 2x|_0^pi-1/2 integral_0^pi sin 2x dif x=-pi^2/2. $
解法2　取 $L_1$ 为 $x$ 轴上从点 $(pi,0)$ 到点 $(0,0)$ 的一段，$D$ 是由 $L$ 与 $L_1$ 围成的区域.
$ integral_L sin 2x dif x+2(x^2-1)y dif y \
=integral_(L+L_1) sin 2x dif x+2(x^2-1)y dif y-integral_(L_1) sin 2x dif x+2(x^2-1)y dif y \
=-integral.double_D 4x y dif x dif y-integral_pi^0 sin 2x dif x \
=-integral_0^pi dif x integral_0^(sin x) 4x y dif y-lr.|-1/2 cos 2x|_pi^0 \
=-integral_0^pi 2x sin^2 x dif x \
=-integral_0^pi x(1-cos 2x)dif x \
=lr.|-x^2/2|_0^pi+lr.|x/2 sin 2x|_0^pi-1/2 integral_0^pi sin 2x dif x=-pi^2/2. $
]
]

#ezexam.question(label: n => [2009 数一 11])[
已知曲线 $L:y=x^2(0<=x<=sqrt(2))$，则 $integral_L x dif s=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$13/6$.
]
]

#ezexam.question(label: n => [2010 数一 11])[
已知曲线 $L$ 的方程为 $y=1-|x|(x in[-1,1])$，起点是 $(-1,0)$，终点为 $(1,0)$，则曲线积分 $integral_L x y dif x+x^2 dif y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.
]
]

#ezexam.question(label: n => [2011 数一 12])[
设 $L$ 是柱面 $x^2+y^2=1$ 与平面 $z=x+y$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，则曲线积分 $integral.cont_L x z dif x+x dif y+y^2/2 dif z=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi$.
]
]

#ezexam.question(label: n => [2012 数一 19])[
已知 $L$ 是第一象限中从点 $(0,0)$ 沿圆周 $x^2+y^2=2x$ 到点 $(2,0)$，再沿圆周 $x^2+y^2=4$ 到点 $(0,2)$ 的曲线段. 计算曲线积分 $I=integral_L 3x^2 y dif x+(x^3+x-2y)dif y$.
#ezexam.solution(show-number: false)[
解　取 $L_1$ 为有向线段 $x=0,y$ 从2到0；由 $L$ 与 $L_1$ 围成的平面区域记为 $D$. 根据格林公式，得
$ I&=integral_L 3x^2 y dif x+(x^3+x-2y)dif y \
 &=integral_(L+L_1)3x^2 y dif x+(x^3+x-2y)dif y-integral_(L_1)3x^2 y dif x+(x^3+x-2y)dif y \
 &=integral.double_D[(partial(x^3+x-2y))/(partial x)-(partial(3x^2 y))/(partial y)]dif x dif y-integral_2^0(-2y)dif y \
 &=integral.double_D dif x dif y-integral_0^2 2y dif y=pi-pi/2-4=pi/2-4. $
]
]

#ezexam.question(label: n => [2014 数一 12])[
设 $L$ 是柱面 $x^2+y^2=1$ 与平面 $y+z=0$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，则曲线积分 $integral.cont_L z dif x+y dif z=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi$.
]
]

#ezexam.question(label: n => [2015 数一 19])[
已知曲线 $L$ 的方程为 $cases(z=sqrt(2-x^2-y^2),z=x)$，起点为 $A(0,sqrt(2),0)$，终点为 $B(0,-sqrt(2),0)$，计算曲线积分
$ I=integral_L(y+z)dif x+(z^2-x^2+y)dif y+x^2 y^2 dif z. $
#ezexam.solution(show-number: false)[
设 $L_1$ 是从点 $B$ 到点 $A$ 的直线段，$Sigma$ 为平面 $z=x$ 上由 $L$ 与 $L_1$ 围成的半圆面下侧，其法向量的方向余弦为 $(1/sqrt(2),0,-1/sqrt(2))$. 由 Stokes 公式
$ integral.cont_(L+L_1)(y+z)dif x+(z^2-x^2+y)dif y+x^2 y^2 dif z \
&=integral.double_Sigma mat(delim: "|",1/sqrt(2),0,-1/sqrt(2);partial/partial x,partial/partial y,partial/partial z;y+z,z^2-x^2+y,x^2 y^2)dif S \
&=1/sqrt(2)integral.double_Sigma(2x^2 y+1)dif S. $
由于曲面 $Sigma$ 关于 $x O z$ 平面对称，所以 $integral.double_Sigma 2x^2 y dif S=0$，故
$ integral.cont_(L+L_1)(y+z)dif x+(z^2-x^2+y)dif y+x^2 y^2 dif z \
&=1/sqrt(2)integral.double_Sigma dif S=sqrt(2)/2 pi. $
又 $L_1$ 的参数方程为 $x=0,y=y,z=0$（$y$ 从 $-sqrt(2)$ 到 $sqrt(2)$），所以
$ integral_(L_1)(y+z)dif x+(z^2-x^2+y)dif y+x^2 y^2 dif z \
&=integral_(-sqrt(2))^sqrt(2)y dif y=0. $
因此 $I=sqrt(2)/2 pi$.
]
]

#ezexam.question(label: n => [2016 数一 17])[
设函数 $f(x,y)$ 满足 $(partial f(x,y))/(partial x)=(2x+1)e^(2x-y)$，且 $f(0,y)=y+1$，$L_t$ 是从点 $(0,0)$ 到点 $(1,t)$ 的光滑曲线，计算曲线积分
$ I(t)=integral_(L_t) (partial f(x,y))/(partial x)dif x+(partial f(x,y))/(partial y)dif y, $
并求 $I(t)$ 的最小值.
#ezexam.solution(show-number: false)[
因为 $(partial f(x,y))/(partial x)=(2x+1)e^(2x-y)$，所以
$ f(x,y)&=integral (partial f(x,y))/(partial x)dif x \
&=integral (2x+1)e^(2x-y)dif x \
&=x e^(2x-y)+C(y). $
将 $f(0,y)=y+1$ 代入上式，得 $C(y)=y+1$. 所以 $f(x,y)=x e^(2x-y)+y+1$. 从而
$ I(t)&=integral_(L_t) (partial f(x,y))/(partial x)dif x+(partial f(x,y))/(partial y)dif y \
&=f(1,t)-f(0,0)=e^(2-t)+t. $
$I'(t)=-e^(2-t)+1$. 令 $I'(t)=0$ 得 $t=2$. 由于当 $t<2$ 时，$I'(t)<0,I(t)$ 单调减少；当 $t>2$ 时，$I'(t)>0,I(t)$ 单调增加，所以 $I(2)=3$ 是 $I(t)$ 在 $(-infinity,+infinity)$ 上的最小值.
]
]

#ezexam.question(label: n => [2017 数一 11])[
若曲线积分 $integral_L (x dif x-a y dif y)/(x^2+y^2-1)$ 在区域 $D={(x,y) bar.v x^2+y^2<1}$ 内与路径无关，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2018 数一 12])[
设 $L$ 为球面 $x^2+y^2+z^2=1$ 与平面 $x+y+z=0$ 的交线，则 $integral.cont_L x y dif s=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-pi/3$.
]
]

#ezexam.question(label: n => [2020 数一 16])[
计算曲线积分 $I=integral_L (4x-y)/(4x^2+y^2)dif x+(x+y)/(4x^2+y^2)dif y$，其中 $L$ 是 $x^2+y^2=2$，方向为逆时针方向.
#ezexam.solution(show-number: false)[
取 $L_1$ 为 $4x^2+y^2=1$，方向为顺时针. 由两曲线围成的环域内格林公式，被积函数的旋度为0，故
$ I=-integral_(L_1)(4x-y)dif x+(x+y)dif y. $
再对椭圆内部应用格林公式，得
$ I=integral.double_(4x^2+y^2<=1)2dif x dif y=pi. $
]
]

#ezexam.question(label: n => [2024 数一 20])[
已知有向曲线 $L$ 为球面 $x^2+y^2+z^2=2x$ 与平面 $2x-z-1=0$ 的交线，从 $z$ 轴正向往 $z$ 轴负向看去为逆时针方向，计算曲线积分 $integral.cont_L (6x y z-y z^2) dif x+2x^2 z dif y+x y z dif z$.
#ezexam.solution(show-number: false)[
解　记曲线 $L$ 在平面 $2x-z-1=0$ 上所围部分为 $Sigma$，上侧为正. 由斯托克斯公式得
$ integral.cont_L (6x y z-y z^2) dif x+2x^2 z dif y+x y z dif z $
$ =integral.double_Sigma (x z-2x^2) dif y dif z+(6x y-3y z) dif z dif x+(z^2-2x z) dif x dif y $
$ =1/sqrt(5) integral.double_Sigma [-2(x z-2x^2)+(z^2-2x z)] dif S $
$ =1/sqrt(5) integral.double_Sigma (2x-z)^2 dif S=1/sqrt(5) integral.double_Sigma dif S=(4sqrt(5))/25 pi. $
]
]

#ezexam.question(label: n => [2025 数一 14])[
已知有向曲线 $L$ 是沿抛物线 $y=1-x^2$ 从点 $(1,0)$ 到点 $(-1,0)$ 的一段，则曲线积分 $integral.cont_L (y+cos x) dif x+(2x+cos y) dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4/3-2sin 1$.
]
]

#ezexam.question(label: n => [2026 数一 19])[
设有向曲线 $L$ 为椭圆 $x^2+3y^2=1$ 上沿逆时针方向从点 $A(-1/2,-1/2)$ 到点 $B(1/2,1/2)$ 的部分，计算曲线积分
$ I=integral_L (e^(x^2)sin x-2x y) dif x+(6x-x^2-y cos^4 y) dif y. $
#ezexam.solution(show-number: false)[
解　从点 $B$ 到点 $A$ 的有向线段记为 $B A$，则它与 $L$ 构成逆时针封闭曲线，所围区域记为 $D$.
$ I=integral_(L+B A) (e^(x^2)sin x-2x y) dif x+(6x-x^2-y cos^4 y) dif y+integral_(A B) (e^(x^2)sin x-2x y) dif x+(6x-x^2-y cos^4 y) dif y. $
根据格林公式，第一项等于 $integral.double_D (6-2x+2x) dif x dif y=sqrt(3)pi$. 又第二项等于
$ integral_(-1/2)^(1/2) (e^(x^2)sin x-3x^2+6x-x cos^4 x) dif x=-integral_(-1/2)^(1/2) 3x^2 dif x=-1/4. $
所以 $I=sqrt(3)pi-1/4$.
]
]
