#import "../../template.typ": collection
#show: collection.with(title: "曲面积分分类汇编", subject: "曲面积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：曲面积分

#ezexam.question(label: n => [1987 数一 6])[
计算曲面积分
$ I=integral.double_Sigma x(8y+1)dif y dif z+2(1-y^2)dif z dif x-4y z dif x dif y, $
其中 $Sigma$ 是由曲线 $cases(z=sqrt(y-1),x=0) (1<=y<=3)$ 绕 $y$ 轴旋转一周而成的曲面，其法向量与 $y$ 轴正向的夹角大于 $pi/2$.
#ezexam.solution(show-number: false)[
$Sigma$ 的方程为 $y=x^2+z^2+1$. 补充平面 $Sigma_1:y=3$，方向向右；$Sigma_1$ 向 $x O z$ 面的投影域为 $D_(x z):x^2+z^2<=2$. 设 $Sigma$ 和 $Sigma_1$ 所围成区域为 $Omega$. 由高斯公式，得
$ I&=integral.triple_Omega(8y+1-4y-4y)dif V \
&quad-integral.double_(Sigma_1) x(8y+1)dif y dif z+2(1-y^2)dif z dif x-4y z dif x dif y \
&=integral.triple_Omega dif V-integral.double_(Sigma_1) x(8y+1)dif y dif z+2(1-y^2)dif z dif x-4y z dif x dif y. $
用截面法，
$ integral.triple_Omega dif V=integral_1^3 dif y integral.double_(x^2+z^2<=y-1)dif x dif z=pi integral_1^3(y-1)dif y=2pi. $
而补充平面的曲面积分为
$ integral.double_(D_(x z))2(1-3^2)dif z dif x=-32pi. $
故 $I=2pi-(-32pi)=34pi$.
]
]

#ezexam.question(label: n => [1988 数一 6])[
设 $Sigma$ 为曲面 $x^2+y^2+z^2=1$ 的外侧，计算曲面积分
$ I=integral.surf_Sigma x^3 dif y dif z+y^3 dif z dif x+z^3 dif x dif y. $
#ezexam.solution(show-number: false)[
设 $Sigma$ 所围区域记为 $Omega$. 用高斯公式，有
$ I&=3integral.triple_Omega (x^2+y^2+z^2)dif V \
&=3integral_0^(2pi)dif theta integral_0^pi sin phi dif phi integral_0^1 r^2 dot r^2 dif r=frac(12,5)pi. $
]
]

#ezexam.question(label: n => [1989 数一 9])[
设半径为 $R$ 的球面 $Sigma$ 的球心在定球面 $x^2+y^2+z^2=a^2 (a>0)$ 上，问当 $R$ 为何值时，球面 $Sigma$ 在定球面内部的那部分的面积最大？
#ezexam.solution(show-number: false)[
分析：这是二重积分与极值的结合题. 先利用二重积分求球面在定球内部那部分的面积，再把它看作 $R$ 的函数求最大值. 为计算方便，不妨把球心放在 $z$ 轴上. 设球面 $Sigma$ 的方程为 $x^2+y^2+(z-a)^2=R^2$，两球面交线满足
$ cases(x^2+y^2+z^2=a^2,x^2+y^2+(z-a)^2=R^2), $
从而 $x^2+y^2=frac(R^2,4a^2)(4a^2-R^2)$. 交线在 $x O y$ 平面上的投影围成区域 $D_(x y)$，所求部分的方程为 $z=a-sqrt(R^2-x^2-y^2)$. 面积为
$ S(R)&=integral.double_(D_(x y))sqrt(1+z_x^2+z_y^2)dif x dif y \
&=integral.double_(D_(x y))frac(R,sqrt(R^2-x^2-y^2))dif x dif y \
&=integral_0^(2pi)dif theta integral_0^(R/(2a)sqrt(4a^2-R^2))frac(r R,sqrt(R^2-r^2))dif r \
&=2pi R^2-frac(pi R^3,a), quad 0<R<2a. $
于是
$ S'(R)=4pi R-frac(3pi R^2,a), quad S''(R)=4pi-frac(6pi R,a). $
令 $S'(R)=0$，得唯一驻点 $R=frac(4,3)a$. 因为 $S''(frac(4,3)a)=-4pi<0$，所以当 $R=frac(4,3)a$ 时面积最大. 注：① 求曲面面积的步骤是写出曲面方程 $z=f(x,y)$，求出其在坐标平面上的投影区域，计算面积微元 $sqrt(1+z_x^2+z_y^2)dif sigma$，再积分.
② 曲面在坐标平面上的投影区域，一般由曲面边界线的投影围成.
]
]

#ezexam.question(label: n => [1990 数一 5])[
求曲面积分
$ I=integral.double_S y z dif z dif x+2dif x dif y $
其中 $S$ 是球面 $x^2+y^2+z^2=4$ 外侧在 $z>=0$ 的部分.
#ezexam.solution(show-number: false)[
解法一：补充平面 $S_1:z=0,x^2+y^2<=4$，法向量与 $z$ 轴负向同向. 记 $S$ 与 $S_1$ 所围区域为 $Omega$，由高斯公式有
$ I&=integral.triple_Omega z dif x dif y dif z-integral.double_(S_1)y z dif z dif x+2dif x dif y \
&=integral_0^(2pi)dif theta integral_0^(pi/2)dif phi integral_0^2 rho cos phi dot rho^2 sin phi dif rho-integral.double_(S_1)2dif x dif y \
&=4pi-(-2integral.double_(x^2+y^2<=4)dif x dif y)=4pi-(-8pi)=12pi. $
解法二：$S$ 在 $x y$ 平面上的投影区域为 $D_(x y):x^2+y^2<=4$. $S$ 取上侧，故
$ I=integral.double_(D_(x y))[y z(-frac(partial z,partial y))+2]dif x dif y. $
由球面方程，得 $frac(partial z,partial y)=-frac(y,z)$，代入可得
$ I&=integral.double_(D_(x y))(y^2+2)dif x dif y \
&=integral_0^(2pi)sin^2 theta dif theta integral_0^2 r^3 dif r+8pi=4pi+8pi=12pi. $
注：对坐标的曲面积分常通过高斯公式转化为三重积分. 有时也可利用曲面的法向量将其转化为
$ integral.double_(D_(x y))(-z_x P-z_y Q+R)dif x dif y, $
其中 $z=z(x,y)$ 为曲面方程，再投影到坐标平面计算二重积分.
]
]

#ezexam.question(label: n => [1992 数一 5])[
计算曲面积分 $integral.double_Sigma(x^3+a z^2)dif y dif z+(y^3+a x^2)dif z dif x+(z^3+a y^2)dif x dif y$，其中 $Sigma$ 为上半球面 $z=sqrt(a^2-x^2-y^2)$ 的上侧.
#ezexam.solution(show-number: false)[
补充平面 $Sigma_0:z=0,x^2+y^2<=a^2$，方向向下. 由 $Sigma$ 与 $Sigma_0$ 所围区域记为 $Omega$，根据高斯公式，
$ I&=integral.triple_Omega 3(x^2+y^2+z^2)dif V+integral.double_(x^2+y^2<=a^2)a y^2 dif x dif y \
&=3integral_0^(2pi)dif theta integral_0^(pi/2)sin phi dif phi integral_0^a r^4 dif r+integral_0^(2pi)a sin^2 theta dif theta integral_0^a r^3 dif r \
&=frac(6,5)pi a^5+frac(1,4)pi a^5=frac(29,20)pi a^5. $
]
]

#ezexam.question(label: n => [1993 数一 4、数二 4（2）])[
计算 $integral.double_Sigma 2x z dif y dif z+y z dif z dif x-z^2 dif x dif y$，其中 $Sigma$ 是由曲面 $z=sqrt(x^2+y^2)$ 与 $z=sqrt(2-x^2-y^2)$ 所围立体的表面外侧.
#ezexam.solution(show-number: false)[
向量场 $(2x z,y z,-z^2)$ 的散度为 $2z+z-2z=z$. 由高斯公式及球坐标变换，原积分为
$ integral.triple_Omega z dif V=integral_0^(2pi)dif theta integral_0^(pi/4)sin phi cos phi dif phi integral_0^sqrt(2)r^3 dif r=pi/2. $
]
]

#ezexam.question(label: n => [1994 数一 4、数二 4（2）])[
计算曲面积分 $integral.double_S (x dif y dif z+z^2 dif x dif y)/(x^2+y^2+z^2)$，其中 $S$ 为柱面 $x^2+y^2=R^2$ 及平面 $z=R$、$z=-R$（$R>0$）所围成的封闭曲面的外侧.
#ezexam.solution(show-number: false)[
将 $S$ 分为上底 $S_1$、下底 $S_2$ 和侧面 $S_3$. 两底面上第一项为零，第二项因定向相反而抵消；侧面上第二项为零.
#cetz.canvas({
 import cetz.draw: *
 circle((0,1.4),radius:(1,.3))
 circle((0,-1.4),radius:(1,.3))
 line((-1,-1.4),(-1,1.4)); line((1,-1.4),(1,1.4))
 line((0,-1.8),(0,2),mark:(end:"stealth")); content((.2,2),$z$)
 line((0,0),(1.8,0),mark:(end:"stealth")); content((1.9,0),$y$)
 line((0,0),(-1.4,-1.8),mark:(end:"stealth")); content((-1.5,-1.9),$x$)
 content((1.3,1.4),$S_1$); content((1.3,-1.4),$S_2$); content((1.3,.7),$S_3$)
 content((-.2,.15),$O$); content((.2,1.15),$R$); content((.25,-1.2),$-R$)
})
将侧面投影到 $y O z$ 平面，得
$ I=2 integral_(-R)^R sqrt(R^2-y^2)dif y integral_(-R)^R 1/(R^2+z^2)dif z=pi^2 R/2. $
]
]

#ezexam.question(label: n => [1995 数一 4（1）、数二 4（1）])[
计算曲面积分 $integral.double_Sigma z dif S$，其中 $Sigma$ 为锥面 $z=sqrt(x^2+y^2)$ 在柱体 $x^2+y^2<=2x$ 内的部分.
#ezexam.solution(show-number: false)[
$dif S=sqrt(2)dif x dif y$，投影区域的极坐标表示为 $-pi/2<=theta<=pi/2$、$0<=r<=2cos theta$. 故
$ I=sqrt(2)integral_(-pi/2)^(pi/2)dif theta integral_0^(2cos theta)r^2 dif r=32sqrt(2)/9. $
]
]

#ezexam.question(label: n => [1996 数一 4（1）])[
计算曲面积分 $integral.double_S (2x+z)dif y dif z+z dif x dif y$，其中 $S$ 为有向曲面 $z=x^2+y^2$（$0<=z<=1$），其法向量与 $z$ 轴正向的夹角为锐角.
#ezexam.solution(show-number: false)[
取向上的面积向量 $(-2x,-2y,1)dif x dif y$，在单位圆盘 $D$ 上积分，得
$ I=integral.double_D [-2x(2x+x^2+y^2)+x^2+y^2]dif x dif y. $
由对称性，奇函数项为零，$integral.double_D x^2 dif x dif y=pi/4$，$integral.double_D (x^2+y^2)dif x dif y=pi/2$，因此 $I=-pi/2$.
]
]

#ezexam.question(label: n => [1998 数一 6])[
计算曲面积分
$ integral.double_Sigma frac(a x dif y dif z+(z+a)^2 dif x dif y,sqrt(x^2+y^2+z^2)), $
其中 $Sigma$ 是下半球面 $z=-sqrt(a^2-x^2-y^2)$ 的上侧，$a>0$.
#ezexam.solution(show-number: false)[
*解法1* 记所求积分为 $I$，则
$ I=frac(1,a) integral.double_Sigma a x dif y dif z+(z+a)^2 dif x dif y. quad "（1分）" $
补一块有向平面 $S^-: cases(x^2+y^2<=a^2,z=0)$，其法向量与 $z$ 轴正向相反，从而
$ I&=frac(1,a)[∯_(Sigma+S^-) a x dif y dif z+(z+a)^2 dif x dif y-integral.double_(S^-) a x dif y dif z+(z+a)^2 dif x dif y] quad "（2分）" \
&=frac(1,a)[-integral.triple_Omega (3a+2z) dif v+integral.double_D a^2 dif x dif y]. quad "（4分）" $
其中 $Omega$ 为 $Sigma+S^-$ 围成的空间区域，$D$ 为 $z=0$ 上的圆域 $x^2+y^2<=a^2$. 因此
$ I&=frac(1,a)[-2 pi a^4-2 integral.triple_Omega z dif v+pi a^4] \
&=frac(1,a)[-pi a^4-2 integral_0^(2 pi) dif theta integral_0^a r dif r integral_(-sqrt(a^2-r^2))^0 z dif z] \
&=-frac(pi,2)a^3. quad "（7分）" $
*解法2*
$ I=frac(1,a) integral.double_Sigma a x dif y dif z+(z+a)^2 dif x dif y. quad "（1分）" $
记
$ I_1=frac(1,a) integral.double_Sigma a x dif y dif z=-2 integral.double_(D_(y z)) sqrt(a^2-(y^2+z^2)) dif y dif z, $
其中 $D_(y z)$ 是 $y O z$ 面上的半圆域 $y^2+z^2<=a^2$，$z<=0$. 用极坐标得
$ I_1=-2 integral_pi^(2 pi) dif theta integral_0^a sqrt(a^2-r^2)r dif r=-frac(2,3)pi a^3. quad "（4分）" $
又记
$ I_2&=frac(1,a) integral.double_Sigma (z+a)^2 dif x dif y \
&=frac(1,a) integral.double_(D_(x y)) [a-sqrt(a^2-(x^2+y^2))]^2 dif x dif y \
&=frac(1,a) integral_0^(2 pi) dif theta integral_0^a (2a^2-2a sqrt(a^2-r^2)-r^2)r dif r=frac(pi,6)a^3, $
其中 $D_(x y)$ 为 $x O y$ 面上的圆域 $x^2+y^2<=a^2$，故
$ I=I_1+I_2=-frac(pi,2)a^3. quad "（7分）" $
]
]

#ezexam.question(label: n => [2004 数一 17])[
计算曲面积分
$ I=integral.double_Sigma 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y, $
其中 $Sigma$ 是曲面 $z=1-x^2-y^2 (z>=0)$ 的上侧.
#ezexam.solution(show-number: false)[
解　取 $Sigma_1$ 为 $x O y$ 平面上被圆 $x^2+y^2=1$ 所围部分的下侧，记 $Omega$ 为由 $Sigma$ 与 $Sigma_1$ 围成的空间闭区域，则
$ I=&integral.double_(Sigma+Sigma_1) 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y \
&-integral.double_(Sigma_1) 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y. $
由高斯公式知
$ &integral.double_(Sigma+Sigma_1) 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y \
=&integral.triple_Omega 6(x^2+y^2+z) dif x dif y dif z \
=&6integral_0^(2pi) dif theta integral_0^1 dif r integral_0^(1-r^2)(z+r^2)r dif z \
=&12pi integral_0^1 [1/2 r(1-r^2)^2+r^3(1-r^2)] dif r=2pi, $
而
$ &integral.double_(Sigma_1) 2x^3 dif y dif z+2y^3 dif z dif x+3(z^2-1) dif x dif y \
=&-integral.double_(x^2+y^2<=1)(-3) dif x dif y=3pi, $
因此 $I=2pi-3pi=-pi$.
]
]

#ezexam.question(label: n => [2005 数一 4])[
设 $Omega$ 是由锥面 $z=sqrt(x^2+y^2)$ 与半球面 $z=sqrt(R^2-x^2-y^2)$ 围成的空间区域，$Sigma$ 是 $Omega$ 的整个边界的外侧，则 $integral.double_Sigma x dif y dif z+y dif z dif x+z dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(2-sqrt(2))pi R^3$.
]
]

#ezexam.question(label: n => [2006 数一 3])[
设 $Sigma$ 是锥面 $z=sqrt(x^2+y^2) (0<=z<=1)$ 的下侧，则 $integral.double_Sigma x dif y dif z+2y dif z dif x+3(z-1)dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2pi$.
]
]

#ezexam.question(label: n => [2007 数一 14])[
设曲面 $Sigma:|x|+|y|+|z|=1$，则 $integral.surf_Sigma(x+|y|)dif S=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4/3 sqrt(3)$.
]
]

#ezexam.question(label: n => [2007 数一 18])[
计算曲面积分
$ I=integral.double_Sigma x z dif y dif z+2z y dif z dif x+3x y dif x dif y, $
其中 $Sigma$ 为曲面 $z=1-x^2-y^2/4 (0<=z<=1)$ 的上侧.
#ezexam.solution(show-number: false)[
解　取 $Sigma_1$ 为 $x O y$ 平面上被椭圆 $x^2+y^2/4=1$ 所围部分的下侧，记 $Omega$ 为由 $Sigma$ 和 $Sigma_1$ 围成的空间闭区域. 根据高斯公式，得
$ I_1&=integral.surf_(Sigma+Sigma_1) x z dif y dif z+2z y dif z dif x+3x y dif x dif y \
&=integral.triple_Omega(z+2z+0)dif x dif y dif z \
&=integral_0^1 3z dif z integral.double_(x^2+y^2/4<=1-z)dif x dif y \
&=integral_0^1 6pi z(1-z)dif z=pi. $
又
$ I_2&=integral.double_(Sigma_1)x z dif y dif z+2z y dif z dif x+3x y dif x dif y \
&=-3integral.double_(x^2+y^2/4<=1)x y dif x dif y=0, $
所以 $I=I_1-I_2=pi$.
]
]

#ezexam.question(label: n => [2008 数一 12])[
设曲面 $Sigma$ 是 $z=sqrt(4-x^2-y^2)$ 的上侧，则 $integral.double_Sigma x y dif y dif z+x dif z dif x+x^2 dif x dif y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4pi$.
]
]

#ezexam.question(label: n => [2009 数一 19])[
计算曲面积分 $I=integral.surf_Sigma (x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2)$，其中 $Sigma$ 是曲面 $2x^2+2y^2+z^2=4$ 的外侧.
#ezexam.solution(show-number: false)[
解　取 $Sigma_1:x^2+y^2+z^2=1$ 的外侧，$Omega$ 为 $Sigma$ 与 $Sigma_1$ 之间的部分.
$ I=integral.surf_Sigma (x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2) \
=integral.surf_(Sigma-Sigma_1)(x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2) \
+integral.surf_(Sigma_1)(x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2). $
根据高斯公式，可得
$ integral.surf_(Sigma-Sigma_1)(x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2) \
=integral.triple_Omega 0 dif x dif y dif z=0, $
$ integral.surf_(Sigma_1)(x dif y dif z+y dif z dif x+z dif x dif y)/(x^2+y^2+z^2)^(3/2) \
=integral.surf_(Sigma_1)x dif y dif z+y dif z dif x+z dif x dif y \
=integral.triple_(x^2+y^2+z^2<=1)3 dif x dif y dif z=4pi, $
所以 $I=4pi$.
]
]

#ezexam.question(label: n => [2010 数一 19])[
设 $P$ 为椭球面 $S:x^2+y^2+z^2-y z=1$ 上的动点，若 $S$ 在点 $P$ 处的切平面与 $x O y$ 面垂直，求点 $P$ 的轨迹 $C$，并计算曲面积分 $I=integral.double_Sigma ((x+sqrt(3))|y-2z|)/(sqrt(4+y^2+z^2-4y z))dif S$，其中 $Sigma$ 是椭球面 $S$ 位于曲线 $C$ 上方的部分.
#ezexam.solution(show-number: false)[
解　椭球面 $S$ 上点 $P(x,y,z)$ 处的法向量是 $bold(n)={2x,2y-z,2z-y}$，点 $P$ 处的切平面与 $x O y$ 面垂直的充要条件是 $bold(n) dot bold(k)=0(bold(k)={0,0,1})$，即 $2z-y=0$，所以点 $P$ 的轨迹 $C$ 的方程为
$ cases(2z-y=0,x^2+y^2+z^2-y z=1),quad "即" cases(2z-y=0,x^2+3/4 y^2=1). $
取 $D={(x,y)|x^2+3/4 y^2<=1}$，记 $Sigma$ 的方程为 $z=z(x,y),(x,y) in D$，由于
$ sqrt(1+((partial z)/(partial x))^2+((partial z)/(partial y))^2) \
=sqrt(1+((2x)/(y-2z))^2+((2y-z)/(y-2z))^2) \
=(sqrt(4+y^2+z^2-4y z))/(|y-2z|), $
所以
$ I=integral.double_D ((x+sqrt(3))|y-2z|)/(sqrt(4+y^2+z^2-4y z)) sqrt(1+((partial z)/(partial x))^2+((partial z)/(partial y))^2)dif x dif y \
=integral.double_D(x+sqrt(3))dif x dif y \
=sqrt(3)integral.double_D dif x dif y=2pi. $
]
]

#ezexam.question(label: n => [2012 数一 12])[
设 $Sigma={(x,y,z)|x+y+z=1,x>=0,y>=0,z>=0}$，则 $integral.double_Sigma y^2 dif S=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(3)/12$.
]
]

#ezexam.question(label: n => [2013 数一 19])[
设直线 $L$ 过点 $A(1,0,0)$ 和 $B(0,1,1)$，将 $L$ 绕 $z$ 轴旋转一周得到曲面 $Sigma$，由 $Sigma$ 与平面 $z=0,z=2$ 所围成的立体为 $Omega$. 求：

（Ⅰ）曲面 $Sigma$ 的方程；

（Ⅱ）立体 $Omega$ 的形心坐标.
#ezexam.solution(show-number: false)[
（Ⅰ）直线 $L$ 的方程为 $(x-1)/1=y/(-1)=z/(-1)$，参数方程为
$ x=1+t,quad y=-t,quad z=-t. $
曲面 $Sigma$ 上点的坐标满足 $x^2+y^2=(1+t)^2+t^2,z=-t$，消去 $t$ 得
$ x^2+y^2-2z^2+2z=1. $

（Ⅱ）由于 $Omega$ 关于 $z$ 轴对称，故形心坐标中的 $overline(x)=overline(y)=0$. 记 $D_z={(x,y) bar x^2+y^2<=2z^2-2z+1}$，则
$ integral.triple_Omega dif x dif y dif z&=integral_0^2 dif z integral.double_(D_z)dif x dif y \
&=pi integral_0^2(2z^2-2z+1)dif z=(10pi)/3, $
$ integral.triple_Omega z dif x dif y dif z&=integral_0^2 z dif z integral.double_(D_z)dif x dif y \
&=pi integral_0^2 z(2z^2-2z+1)dif z=(14pi)/3. $
于是 $overline(z)=7/5$，故形心坐标为 $(0,0,7/5)$.
]
]

#ezexam.question(label: n => [2014 数一 18])[
设 $Sigma$ 为曲面 $z=x^2+y^2 (z<=1)$ 的上侧，计算曲面积分
$ I=integral.double_Sigma(x-1)^3 dif y dif z+(y-1)^3 dif z dif x+(z-1)dif x dif y. $
#ezexam.solution(show-number: false)[
设 $Sigma_1$ 为平面 $z=1$ 上被 $cases(x^2+y^2=1,z=1)$ 所围部分的下侧，$Sigma_1$ 与 $Sigma$ 所围成的空间区域记为 $Omega$，则
$ &integral.double_(Sigma+Sigma_1)(x-1)^3 dif y dif z+(y-1)^3 dif z dif x+(z-1)dif x dif y \
&=-integral.triple_Omega[3(x-1)^2+3(y-1)^2+1]dif x dif y dif z. $
由于
$ integral.double_(Sigma_1)(x-1)^3 dif y dif z+(y-1)^3 dif z dif x+(z-1)dif x dif y=0, $
$ integral.triple_Omega x dif x dif y dif z=integral.triple_Omega y dif x dif y dif z=0, $
所以 $I=-integral.triple_Omega(3x^2+3y^2+7)dif x dif y dif z$.
$ &integral.triple_Omega(3x^2+3y^2+7)dif x dif y dif z \
&=integral_0^(2pi)dif theta integral_0^1 dif r integral_(r^2)^1(3r^2+7)r dif z \
&=2pi integral_0^1 r(1-r^2)(3r^2+7)dif r=4pi. $
于是 $I=-4pi$.
]
]

#ezexam.question(label: n => [2016 数一 18])[
设有界区域 $Omega$ 由平面 $2x+y+2z=2$ 与三个坐标平面围成，$Sigma$ 为 $Omega$ 整个表面的外侧，计算曲面积分
$ I=integral.double_Sigma (x^2+1)dif y dif z-2y dif z dif x+3z dif x dif y. $
#ezexam.solution(show-number: false)[
根据高斯公式得 $I=integral.triple_Omega (2x+1)dif x dif y dif z$. 因为 $integral.triple_Omega dif x dif y dif z=1/3 times 1/2 times 2 times 1 times 1=1/3$，
$ integral.triple_Omega x dif x dif y dif z&=integral_0^1 dif x integral_0^(2(1-x))dif y integral_0^(1-x-y/2)x dif z \
&=integral_0^1 dif x integral_0^(2(1-x))x(1-x-y/2)dif y \
&=integral_0^1 x(1-x)^2 dif x \
&=1/12, $
所以 $I=2times 1/12+1/3=1/2$.
]
]

#ezexam.question(label: n => [2018 数一 17])[
设 $Sigma$ 是曲面 $x=sqrt(1-3y^2-3z^2)$ 的前侧，计算曲面积分
$ I=integral.double_Sigma x dif y dif z+(y^3+2) dif z dif x+z^3 dif x dif y. $
#ezexam.solution(show-number: false)[
解　设 $Sigma_1$ 为平面 $x=0$ 被 $cases(3y^2+3z^2=1,x=0)$ 所围部分的后侧，$Omega$ 为 $Sigma$ 与 $Sigma_1$ 所围的立体. 根据高斯公式，
$ integral.double_(Sigma+Sigma_1) x dif y dif z+(y^3+2) dif z dif x+z^3 dif x dif y \
 =integral.triple_Omega (1+3y^2+3z^2) dif x dif y dif z. $
设 $y=r cos theta,z=r sin theta$，则
$ integral.triple_Omega (1+3y^2+3z^2) dif x dif y dif z \
 =integral_0^(2pi) dif theta integral_0^(sqrt(3)/3) dif r integral_0^sqrt(1-3r^2) (1+3r^2)r dif x \
 =2pi integral_0^(sqrt(3)/3) r(1+3r^2)sqrt(1-3r^2) dif r. $
设 $sqrt(1-3r^2)=t$，则
$ 2pi integral_0^(sqrt(3)/3) r(1+3r^2)sqrt(1-3r^2) dif r \
 =(2pi)/3 integral_0^1 (2-t^2)t^2 dif t=(14pi)/45. $
又 $integral.double_(Sigma_1) x dif y dif z+(y^3+2) dif z dif x+z^3 dif x dif y=0$，所以 $I=(14pi)/45$.
]
]

#ezexam.question(label: n => [2019 数一 12])[
设 $Sigma$ 为曲面 $x^2+y^2+4z^2=4$（$z>=0$）的上侧，则 $integral.double_Sigma sqrt(4-x^2-4z^2)dif x dif y=$#fillin[].
#ezexam.solution(show-number: false)[
$32/3$.
]
]

#ezexam.question(label: n => [2020 数一 18])[
设 $Sigma$ 为曲面 $z=sqrt(x^2+y^2)$（$1<=x^2+y^2<=4$）的下侧，$f(x)$ 是连续函数，计算
$ I=integral.double_Sigma [x f(x y)+2x-y]dif y dif z+[y f(x y)+2y+x]dif z dif x+[z f(x y)+z]dif x dif y. $
#ezexam.solution(show-number: false)[
下侧的法向量为 $(x,y,-z)$，故
$ I=integral.double_Sigma frac((x^2+y^2-z^2)f(x y)+2x^2+2y^2-z^2,sqrt(2(x^2+y^2)))dif S
=sqrt(2)/2 integral.double_Sigma sqrt(x^2+y^2)dif S. $
投影区域 $D={(x,y) | 1<=x^2+y^2<=4}$，曲面面积因子为 $sqrt(2)$. 因而
$ I=integral.double_D sqrt(x^2+y^2)dif x dif y=integral_0^(2pi)dif theta integral_1^2 r^2 dif r=14pi/3. $
]
]

#ezexam.question(label: n => [2021 数一 14])[
设 $Sigma$ 为空间区域 ${(x,y,z) | x^2+4y^2<=4,0<=z<=2}$ 表面的外侧，则曲面积分 $integral.double_Sigma x^2 dif y dif z+y^2 dif z dif x+z dif x dif y=$#fillin[].
#ezexam.solution(show-number: false)[
$4pi$.
]
]

#ezexam.question(label: n => [2022 数一 19])[
已知 $Sigma$ 为曲面 $4x^2+y^2+z^2=1$（$x>=0,y>=0,z>=0$）的上侧，$L$ 为 $Sigma$ 的边界曲线，其正向与 $Sigma$ 的正法向量满足右手法则，计算曲线积分 $I=integral_L (y z^2-cos z)dif x+2x z^2 dif y+(2x y z+x sin z)dif z$.
#ezexam.solution(show-number: false)[
分析　本题考查斯托克斯公式、曲面积分化为二重积分、路径可加性及曲线积分. 解法1　记 $P=y z^2-cos z$，$Q=2x z^2$，$R=2x y z+x sin z$. 根据斯托克斯公式，
$ I=integral.surf_Sigma(-2x z)dif y dif z+z^2 dif x dif y. $
记 $D={(x,y)|4x^2+y^2<=1,x>=0,y>=0}$，曲面上 $z=sqrt(1-4x^2-y^2)$，取上侧，则
$ I=integral.double_D [2x sqrt(1-4x^2-y^2)z_x+1-4x^2-y^2]dif x dif y=integral.double_D(1-12x^2-y^2)dif x dif y. $
令 $x=r/2 cos theta,y=r sin theta$，得
$ I=1/2 integral_0^(pi/2)dif theta integral_0^1(1-r^2)r dif r-integral_0^(pi/2)dif theta integral_0^1 r^3 cos^2 theta dif r=pi/16-pi/16=0. $

解法2　边界分为三段：$L_x$ 在 $x=0$ 面，由 $(0,1,0)$ 至 $(0,0,1)$；$L_y$ 在 $y=0$ 面，由 $(0,0,1)$ 至 $(1/2,0,0)$；$L_z$ 在 $z=0$ 面，由 $(1/2,0,0)$ 至 $(0,1,0)$. 第一段积分为0. 第二段
$ I_y=integral_(L_y)(-cos z)dif x+x sin z dif z=integral_(L_y)dif(-x cos z)=-1/2. $
第三段 $I_z=-integral_(L_z)dif x=1/2$，故 $I=0$. 典型错误　斯托克斯公式使用错误；曲面积分化为二重积分错误；不能选择适当方法或基本运算出错.
]
]

#ezexam.question(label: n => [2023 数一 19])[
设空间有界区域 $Omega$ 由柱面 $x^2+y^2=1$ 与平面 $z=0$ 和 $x+z=1$ 围成，$Sigma$ 为 $Omega$ 边界面的外侧，计算曲面积分 $I=integral.surf_Sigma 2x z dif y dif z+x z cos y dif z dif x+3y z sin x dif x dif y$.
#ezexam.solution(show-number: false)[
分析　本题考查第二型曲面积分的计算和高斯公式的应用. 解法1　根据高斯公式，
$ I=integral.triple_Omega(2z-x z sin y+3y sin x)dif x dif y dif z. $
由于 $Omega$ 关于 $x O z$ 坐标面对称，后两项的积分均为0. 记 $D={(x,y) | x^2+y^2<=1}$，则
$ I=integral.double_D dif x dif y integral_0^(1-x)2z dif z=integral.double_D(1+x^2)dif x dif y=pi+1/2 integral_0^(2pi)dif theta integral_0^1 r^3 dif r=5pi/4. $

解法2　将边界分为三部分：
$ Sigma_1={(x,y,z)|z=0,x^2+y^2<=1}， $
$ Sigma_2={(x,y,z)|x^2+y^2=1,0<=z<=1-x}， $
$ Sigma_3={(x,y,z)|x+z=1,x^2+y^2<=1}. $
记相应曲面积分为 $I_1,I_2,I_3$. 其中 $I_1=0$. 由对称性，$Sigma_2$ 上后两项为零，故
$ I_2=integral_(-1)^1 dif y integral_0^(1-sqrt(1-y^2))2z sqrt(1-y^2)dif z-integral_(-1)^1 dif y integral_0^(1+sqrt(1-y^2))2z(-sqrt(1-y^2))dif z $
$ =7pi/8-8/3+7pi/8+8/3=7pi/4. $
在 $Sigma_3$ 上，第二项为零，第三项积分因奇偶性为零，故
$ I_3=integral_(-1)^1 dif y integral_(1-sqrt(1-y^2))^(1+sqrt(1-y^2))2z(1-z)dif z=-pi/2. $
于是 $I=0+7pi/4-pi/2=5pi/4$. 典型错误　使用高斯公式时偏导数求错或积分区域搞错；将三重积分化为累次积分时表达式错误；误用斯托克斯公式；将曲面积分与三重积分混淆.
]
]

#ezexam.question(label: n => [2025 数一 20])[
设 $Sigma$ 是由直线 $cases(x=0,y=0)$ 绕直线 $cases(x=t,y=t,z=t)$（$t$ 为参数）旋转一周得到的曲面，$Sigma_1$ 是 $Sigma$ 介于平面 $x+y+z=0$ 与 $x+y+z=1$ 之间部分的外侧. 计算曲面积分 $I=integral.double_(Sigma_1) x dif y dif z+(y+1) dif z dif x+(z+2) dif x dif y$.
#ezexam.solution(show-number: false)[
解　设 $Sigma_2$ 为平面 $x+y+z=1$ 被曲面 $Sigma$ 所截有限部分的上侧，$Omega$ 为 $Sigma_1$ 与 $Sigma_2$ 所围的有界区域. 由题设知，$Omega$ 是以原点为顶点、$Sigma_2$ 为底面的圆锥，其高为 $sqrt(3)/3$，底面半径为 $sqrt(6)/3$. 根据高斯公式得
$ integral.double_(Sigma_1+Sigma_2) x dif y dif z+(y+1) dif z dif x+(z+2) dif x dif y=3integral.triple_Omega dif x dif y dif z=(2sqrt(3))/9 pi. $
因为 $Sigma_2$ 的正向单位法向量为 $(sqrt(3)/3,sqrt(3)/3,sqrt(3)/3)$，所以
$ integral.double_(Sigma_2) x dif y dif z+(y+1) dif z dif x+(z+2) dif x dif y $
$ =integral.double_(Sigma_2) sqrt(3)/3(x+y+z+3) dif S=(4sqrt(3))/3 integral.double_(Sigma_2) dif S=(8sqrt(3))/9 pi. $
综上可知，$I=(2sqrt(3))/9 pi-(8sqrt(3))/9 pi=-(2sqrt(3))/3 pi$.
]
]
