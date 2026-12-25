#import "../../template.typ": collection
#show: collection.with(title: "空间曲面与曲线分类汇编", subject: "空间曲面与曲线")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：空间曲面与曲线

#ezexam.question(label: n => [1989 数一 2（2）])[
已知曲面 $z=4-x^2-y^2$ 上点 $P$ 处的切平面平行于平面 $2x+2y+z-1=0$，则点 $P$ 的坐标是（　）.
#choices([$(1,-1,2)$],[$(-1,1,2)$],[$(1,1,2)$],[$(-1,-1,2)$])
#ezexam.solution(show-number: false)[
曲面在 $P(x,y,z)$ 处的法向量为 $bold(n)_1=(2x,2y,1)$，已知平面的法向量为 $bold(n)_2=(2,2,1)$. 由两法向量平行，得
$ frac(2x,2)=frac(2y,2)=frac(1,1), $
所以 $x=y=1,z=2$，选 C. 注：两个平面平行，其法向量平行，不一定相等.
]
]

#ezexam.question(label: n => [1992 数一 7])[
在变力 $bold(F)=y z bold(i)+z x bold(j)+x y bold(k)$ 的作用下，质点由原点沿直线运动到椭球面 $x^2/a^2+y^2/b^2+z^2/c^2=1$ 第一卦限的点 $M(xi,eta,zeta)$，问当 $xi,eta,zeta$ 取何值时，力 $bold(F)$ 所作的功 $W$ 最大？并求出 $W$ 的最大值.
#ezexam.solution(show-number: false)[
先求 $W(xi,eta,zeta)$，再用拉格朗日乘数法求最大值. 直线段 $O M$ 的参数方程为 $x=xi t,y=eta t,z=zeta t,0<=t<=1$. 故
$ W=integral_(O M)y z dif x+z x dif y+x y dif z=integral_0^1 3xi eta zeta t^2 dif t=xi eta zeta. $
在约束 $xi^2/a^2+eta^2/b^2+zeta^2/c^2=1$（$xi,eta,zeta>0$）下，令
$ L=xi eta zeta+lambda(xi^2/a^2+eta^2/b^2+zeta^2/c^2-1). $
由 $L_xi=L_eta=L_zeta=L_lambda=0$ 得
$ cases(eta zeta=-2lambda xi/a^2,xi zeta=-2lambda eta/b^2,xi eta=-2lambda zeta/c^2,xi^2/a^2+eta^2/b^2+zeta^2/c^2=1). $
前三式分别乘以 $xi,eta,zeta$，得 $xi^2/a^2=eta^2/b^2=zeta^2/c^2=1/3$，从而唯一驻点为
$ xi=a/sqrt(3),quad eta=b/sqrt(3),quad zeta=c/sqrt(3). $
由实际意义判断，此时所做功最大，$W_max=frac(sqrt(3),9)a b c$. 注：也可用“正数之和为常数时，乘积在各数相等时最大”. 当 $xi/a=eta/b=zeta/c=1/sqrt(3)$ 时，乘积最大，结论同上.
]
]

#ezexam.question(label: n => [1994 数一 1（2）、数二 1（2）])[
曲面 $z-e^z+2x y=3$ 在点 $(1,2,0)$ 处的切平面方程为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $F=z-e^z+2x y-3$，则该点处梯度为 $(4,2,0)$，故切平面为 $2x+y-4=0$.
]
]

#ezexam.question(label: n => [1994 数一 7、数二 7])[
已知点 $A$ 与 $B$ 的直角坐标分别为 $(1,0,0)$ 和 $(0,1,1)$，线段 $A B$ 绕 $z$ 轴旋转一周所成的旋转曲面为 $S$. 求由 $S$ 及两平面 $z=0$、$z=1$ 所围成的立体体积.
#ezexam.solution(show-number: false)[
直线 $A B$ 可写为 $x=1-z$，$y=z$. 在高度 $z$ 处的截面半径为 $r(z)=sqrt((1-z)^2+z^2)$.
#cetz.canvas({
 import cetz.draw: *
 circle((0,0),radius:(1,.3)); circle((0,2),radius:(1,.3))
 bezier((-1,0),(-1,2),(-.5,.7),(-.5,1.3)); bezier((1,0),(1,2),(.5,.7),(.5,1.3))
 line((0,-.4),(0,2.7),mark:(end:"stealth")); content((.2,2.7),$z$)
 line((0,0),(1.7,0),mark:(end:"stealth")); content((1.8,0),$y$)
 line((0,0),(-1.2,-.9),mark:(end:"stealth")); content((-1.3,-1),$x$)
 line((-.7,-.21),(.8,2.18)); content((-.8,-.45),$A$); content((1,2.4),$B$)
 circle((0,1),radius:(.71,.22)); content((.25,1),$Q$); content((.2,-.2),$O$)
})
因此 $V=pi integral_0^1 (1-2z+2z^2)dif z=2pi/3$.
]
]

#ezexam.question(label: n => [1995 数二 3（2）])[
求曲面 $z=x^2/2+y^2$ 平行于平面 $2x+2y-z=0$ 的切平面方程.
#ezexam.solution(show-number: false)[
切点处法向量 $(x_0,2y_0,-1)$ 与 $(2,2,-1)$ 平行，故切点为 $(2,1,3)$，切平面为 $2x+2y-z-3=0$.
]
]

#ezexam.question(label: n => [1997 数一 4（1）])[
设直线 $l:cases(x+y+b=0,x+a y-z-3=0)$ 在平面 $pi$ 上，而平面 $pi$ 与曲面 $z=x^2+y^2$ 相切于点 $(1,-2,5)$. 求 $a,b$ 之值.
#ezexam.solution(show-number: false)[
切平面为 $2(x-1)-4(y+2)-(z-5)=0$，即 $2x-4y-z-5=0$. 将直线的 $y=-x-b$、$z=x+a(-x-b)-3$ 代入，得 $(5+a)x+(4+a)b-2=0$. 恒成立要求 $a=-5$、$b=-2$.
]
]

#ezexam.question(label: n => [1998 数一 3])[
求直线 $l:frac(x-1,1)=y/1=frac(z-1,-1)$ 在平面 $pi:x-y+2z-1=0$ 上的投影直线 $l_0$ 的方程，并求 $l_0$ 绕 $y$ 轴旋转一周所成曲面的方程.
#ezexam.solution(show-number: false)[
*解法 1* 设经过 $l$ 且垂直于平面 $pi$ 的平面方程为
$ pi_1:A(x-1)+B y+C(z-1)=0, $
则由条件可知
$ A-B+2C=0, quad A+B-C=0. $
由此解得 $A:B:C=-1:3:2$. 于是 $pi_1$ 的方程为
$ x-3y-2z+1=0. quad "（2分）" $
从而 $l_0$ 的方程为
$ l_0:cases(x-y+2z-1=0,x-3y-2z+1=0), quad "（3分）" $
即
$ cases(x=2y,z=-1/2(y-1)). $
于是 $l_0$ 绕 $y$ 轴旋转一周所成曲面的方程为
$ x^2+z^2=4y^2+1/4(y-1)^2, $
即
$ 4x^2-17y^2+4z^2+2y-1=0. quad "（5分）" $

*解法 2* 由于直线 $l$ 方程可写为
$ cases(x-y-1=0,y+z-1=0), $
所以过 $l$ 的平面方程可设为 $x-y-1+lambda(y+z-1)=0$，即 $x+(lambda-1)y+lambda z-(1+lambda)=0$. 由它与平面 $pi$ 垂直，得
$ 1-(lambda-1)+2lambda=0, quad "解得" lambda=-2. $
于是过 $l$ 且垂直于 $pi$ 的平面方程为
$ x-3y-2z+1=0. quad "（2分）" $
从而 $l_0$ 的方程为
$ l_0:cases(x-y+2z-1=0,x-3y-2z+1=0). quad "（3分）" $
（下同解法 1，略）
]
]

#ezexam.question(label: n => [2001 数一 2（2）])[
设函数 $f(x,y)$ 在点 $(0,0)$ 附近有定义，且 $f'_x (0,0)=3$，$f'_y (0,0)=1$，则（　）.
#choices[$dif z|_((0,0))=3dif x+dif y$.][曲面 $z=f(x,y)$ 在点 $(0,0,f(0,0))$ 的法向量为 $[3,1,1]$.][曲线 $cases(z=f(x,y),y=0)$ 在点 $(0,0,f(0,0))$ 的切向量为 $[1,0,3]$.][曲线 $cases(z=f(x,y),y=0)$ 在点 $(0,0,f(0,0))$ 的切向量为 $[3,0,1]$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数一 1（2）])[
曲面 $z=x^2+y^2$ 与平面 $2x+4y-z=0$ 平行的切平面的方程是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2x+4y-z=5$.
]
]

#ezexam.question(label: n => [2003 数二 9])[
有一平底容器，其内侧壁是由曲线 $x=phi(y) (y>=0)$ 绕 $y$ 轴旋转而成的旋转曲面（如图），容器的底面圆的半径为2 m. 根据设计要求，当以3 m³/min的速率向容器内注入液体时，液面的面积将以 $pi$ m²/min的速率均匀扩大（假设注入液体前，容器内无液体）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.7pt)
 line((-2.4,0),(2.7,0),mark:(end:">"));line((0,-.4),(0,3.7),mark:(end:">"))
 content((2.7,0),$x$,anchor:"north");content((0,3.7),$y$,anchor:"east");content((0,0),$O$,anchor:"north-west")
 for y in (0,1.5,3) {
  let r=calc.exp(y*.23)
  line(..range(0,61).map(i=>{let a=i*calc.pi/60;(r*calc.cos(a),y+.25*r*calc.sin(a))}),stroke:(dash:if y < 3 {"dashed"} else {"solid"}))
  line(..range(0,61).map(i=>{let a=calc.pi+i*calc.pi/60;(r*calc.cos(a),y+.25*r*calc.sin(a))}))
 }
 for s in (-1,1) {line(..range(0,61).map(i=>{let y=i/20;(s*calc.exp(y*.23),y)}))}
 line((0,1.5),(calc.exp(.345),1.5),stroke:(dash:"dashed"))
 content((0,1.5),$y$,anchor:"east");content((1.6,1.5),$x=phi(y)$,anchor:"west")
 content((-1,0),$-2$,anchor:"north-east");content((1,0),$2$,anchor:"north-west")
})
（1）根据 $t$ 时刻液面的面积，写出 $t$ 与 $phi(y)$ 之间的关系式；

（2）求曲线 $x=phi(y)$ 的方程.

（注：m表示长度单位米，min表示时间单位分.）
#ezexam.solution(show-number: false)[
解 （1）设在 $t$ 时刻，液面的高度为 $y$，则由题设知此时液面的面积为 $pi phi^2(y)=4 pi+pi t$，从而 $t=phi^2(y)-4$.

（2）液面的高度为 $y$ 时，液体的体积为 $pi integral_0^y phi^2(u) dif u=3t=3 phi^2(y)-12$. 上式两边对 $y$ 求导，得
$ pi phi^2(y)=6 phi(y)phi'(y), #text[即] pi phi(y)=6 phi'(y). $
解此微分方程，得
$ phi(y)=C e^(pi/6 y), #text[其中] C #text[为任意常数], $
由 $phi(0)=2$，知 $C=2$，故所求曲线方程为
$ x=2e^(pi/6 y). $
]
]

#ezexam.question(label: n => [2009 数一 17])[
椭球面 $S_1$ 是椭圆 $x^2/4+y^2/3=1$ 绕 $x$ 轴旋转而成，圆锥面 $S_2$ 是由过点 $(4,0)$ 且与椭圆 $x^2/4+y^2/3=1$ 相切的直线绕 $x$ 轴旋转而成.

（Ⅰ）求 $S_1$ 及 $S_2$ 的方程；

（Ⅱ）求 $S_1$ 与 $S_2$ 之间的立体体积.
#ezexam.solution(show-number: false)[
解　（Ⅰ）椭球面 $S_1$ 的方程为 $x^2/4+(y^2+z^2)/3=1$. 设切点为 $(x_0,y_0)$，则 $x^2/4+y^2/3=1$ 在 $(x_0,y_0)$ 处的切线方程为 $(x_0 x)/4+(y_0 y)/3=1$. 将 $x=4,y=0$ 代入切线方程得 $x_0=1$，从而 $y_0=plus.minus sqrt(3)/2 sqrt(4-x_0^2)=plus.minus 3/2$. 所以切线方程为 $x/4 plus.minus y/2=1$，从而圆锥面 $S_2$ 的方程为 $(x/4-1)^2=(y^2+z^2)/4$，即
$ (x-4)^2-4y^2-4z^2=0. $
（Ⅱ）$S_1$ 与 $S_2$ 之间的体积等于一个底面半径为 $3/2$、高为3的锥体体积 $9/4 pi$ 与部分椭球体体积 $V$ 之差，其中
$ V=(3pi)/4 integral_1^2(4-x^2)dif x=5/4 pi, $
故所求体积为 $9/4 pi-5/4 pi=pi$.
]
]

#ezexam.question(label: n => [2013 数一 2])[
曲面 $x^2+cos(x y)+y z+x=0$ 在点 $(0,1,-1)$ 处的切平面方程为
#choices([$x-y+z=-2$.],[$x+y+z=0$.],[$x-2y+z=-3$.],[$x-y-z=0$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2014 数一 9])[
曲面 $z=x^2(1-sin y)+y^2(1-sin x)$ 在点 $(1,0,1)$ 处的切平面方程为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2x-y-z=1$.
]
]

#ezexam.question(label: n => [2017 数一 19])[
设薄片型物体 $S$ 是圆锥面 $z=sqrt(x^2+y^2)$ 被柱面 $z^2=2x$ 割下的有限部分，其上任一点的密度为 $mu(x,y,z)=9sqrt(x^2+y^2+z^2)$. 记圆锥面与柱面的交线为 $C$.

（Ⅰ）求 $C$ 在 $x O y$ 平面上的投影曲线的方程；

（Ⅱ）求 $S$ 的质量 $M$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）圆锥面与柱面的交线 $C$ 的方程为 $cases(z=sqrt(x^2+y^2),z^2=2x)$，消去 $z$ 得 $C$ 到 $x O y$ 平面的投影柱面为 $x^2+y^2=2x$，故所求投影曲线的方程为 $cases(x^2+y^2=2x,z=0)$.
（Ⅱ）因为 $S$ 的密度为 $mu(x,y,z)=9sqrt(x^2+y^2+z^2)$，所以 $S$ 的质量为
$ M=integral.double_S 9sqrt(x^2+y^2+z^2)dif S. $
又 $S$ 在 $x O y$ 面上的投影区域为 $D={(x,y) bar.v x^2+y^2<=2x}$，所以
$ M&=9integral.double_D sqrt(2(x^2+y^2))sqrt(1+(x/sqrt(x^2+y^2))^2+(y/sqrt(x^2+y^2))^2)dif x dif y \
 &=18integral.double_D sqrt(x^2+y^2)dif x dif y \
 &=18integral_(-pi/2)^(pi/2)dif theta integral_0^(2cos theta)r dot r dif r \
 &=48integral_(-pi/2)^(pi/2)cos^3 theta dif theta=64. $
]
]

#ezexam.question(label: n => [2018 数一 2])[
过点 $(1,0,0)$、$(0,1,0)$，且与曲面 $z=x^2+y^2$ 相切的平面为（　）.
#choices([$z=0$ 与 $x+y-z=1$], [$z=0$ 与 $2x+2y-z=2$], [$x=y$ 与 $x+y-z=1$], [$x=y$ 与 $2x+2y-z=2$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2019 数一 19])[
设 $Omega$ 是由锥面 $x^2+(y-z)^2=(1-z)^2$（$0<=z<=1$）与平面 $z=0$ 围成的锥体，求 $Omega$ 的形心坐标.
#ezexam.solution(show-number: false)[
设形心为 $(overline(x),overline(y),overline(z))$. 锥体关于 $y O z$ 平面对称，故 $overline(x)=0$. 高度 $z$ 的截面为 $D_z={(x,y) | x^2+(y-z)^2<=(1-z)^2}$. 于是
$ V=integral_0^1 pi(1-z)^2 dif z=pi/3, $
$ integral.triple_Omega y dif x dif y dif z
=integral_0^1 dif z integral_0^(2pi)dif theta integral_0^(1-z)(z+r sin theta)r dif r=pi/12, $
$ integral.triple_Omega z dif x dif y dif z=integral_0^1 pi z(1-z)^2 dif z=pi/12. $
故形心为 $(0,1/4,1/4)$.
]
]

#ezexam.question(label: n => [2021 数二 19])[
设函数 $f(x)$ 满足 $integral f(x)/sqrt(x)dif x=x^2/6-x+C$，$L$ 为曲线 $y=f(x)$（$4<=x<=9$）. 记 $L$ 的长度为 $s$，$L$ 绕 $x$ 轴旋转所成旋转曲面的面积为 $A$，求 $s,A$.
#ezexam.solution(show-number: false)[
对已知原函数等式求导，得 $f(x)=x sqrt(x)/3-sqrt(x)$. 由此
$ sqrt(1+(f'(x))^2)=1/2(sqrt(x)+1/sqrt(x)). $
所以
$ s=1/2 integral_4^9(sqrt(x)+1/sqrt(x))dif x=22/3, $
$ A=2pi integral_4^9 f(x)sqrt(1+(f'(x))^2)dif x
=pi integral_4^9(x^2/3-2x/3-1)dif x=425pi/9. $
]
]

#ezexam.question(label: n => [2023 数一 12])[
曲面 $z=x+2y+ln(1+x^2+y^2)$ 在点 $(0,0,0)$ 处的切平面方程为#fillin[].
#ezexam.solution(show-number: false)[
$x+2y-z=0$. 分析　本题考查曲面切平面，是偏导数的基本应用. 解　原点处 $z_x=1,z_y=2$，所以切平面法向量可取 $(-1,-2,1)$，切平面为 $-x-2y+z=0$. 典型错误　求法向量时漏掉两个偏导数前面的负号；将切平面与直线方程混淆.
]
]

#ezexam.question(label: n => [2024 数一 18])[
已知函数 $f(x,y)=x^3+y^3-(x+y)^2+3$，设 $T$ 是曲面 $z=f(x,y)$ 在点 $(1,1)$ 处的切平面，$D$ 为 $T$ 与坐标平面所围有界区域在 $x O y$ 平面上的投影.

（1）求 $T$ 的方程；

（2）求 $f(x,y)$ 在 $D$ 上的最大值和最小值.
#ezexam.solution(show-number: false)[
解　（1）因为 $f(x,y)=x^3+y^3-(x+y)^2+3$，所以
$ (partial f)/(partial x)=3x^2-2(x+y)，quad (partial f)/(partial y)=3y^2-2(x+y)， $
$ (partial f(1,1))/(partial x)=-1，quad (partial f(1,1))/(partial y)=-1. $
所以 $T$ 的方程为 $x-1+y-1+z-1=0$，即 $x+y+z=3$.

（2）由（1）知，$T$ 与坐标平面所围有界区域在 $x O y$ 平面上的投影是
$ D={(x,y) bar.v 0<=x<=3,0<=y<=3-x}. $
令 $cases((partial f)/(partial x)=0,(partial f)/(partial y)=0)$，即 $cases(3x^2-2(x+y)=0,3y^2-2(x+y)=0)$，解得 $cases(x=0,y=0)$，或 $cases(x=4/3,y=4/3)$. 当 $(x,y) in {(x,y) bar.v 0<=x<=3,y=0}$ 时，$f(x,0)=x^3-x^2+3$，$x in [0,3]$. 令 $dif/(dif x)[f(x,0)]=3x^2-2x=0$，得 $x=0$ 或 $x=2/3$. 当 $(x,y) in {(x,y) bar.v 0<=y<=3,x=0}$ 时，同理可得 $y=0$ 或 $y=2/3$. 当 $(x,y) in {(x,y) bar.v 0<=x<=3,x+y=3}$ 时，$f(x,3-x)=x^3+(3-x)^3-6$，$x in [0,3]$. 令 $dif/(dif x)[f(x,3-x)]=3x^2-3(3-x)^2=0$，得 $x=3/2$. 综上，$f(x,y)$ 在 $D$ 上的可能最值点是 $(0,0)$，$(4/3,4/3)$，$(2/3,0)$，$(0,2/3)$，$(3,0)$，$(0,3)$，$(3/2,3/2)$. 又因为
$ f(0,0)=3，quad f(4/3,4/3)=17/27，quad f(2/3,0)=f(0,2/3)=77/27， $
$ f(3,0)=f(0,3)=21，quad f(3/2,3/2)=3/4， $
所以 $f(x,y)$ 在 $D$ 上的最大值为21，最小值为 $17/27$.
]
]
