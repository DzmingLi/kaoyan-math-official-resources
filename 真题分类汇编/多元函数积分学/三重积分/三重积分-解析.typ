#import "../../template.typ": collection
#show: collection.with(title: "三重积分分类汇编", subject: "三重积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：三重积分

#ezexam.question(label: n => [1988 数一 2（3）])[
设空间区域 $Omega_1: x^2+y^2+z^2<=R^2,z>=0,Omega_2:x^2+y^2+z^2<=R^2,x>=0,y>=0,z>=0$，则（　）.
#choices([$integral.triple_(Omega_1)x dif V=4integral.triple_(Omega_2)x dif V$],[$integral.triple_(Omega_1)y dif V=4integral.triple_(Omega_2)y dif V$],[$integral.triple_(Omega_1)z dif V=4integral.triple_(Omega_2)z dif V$],[$integral.triple_(Omega_1)x y z dif V=4integral.triple_(Omega_2)x y z dif V$])
#ezexam.solution(show-number: false)[
$Omega_1$ 关于 $x O z$ 面、$y O z$ 面对称，凡被积函数关于 $y$ 或 $x$ 为奇函数的积分均为 0，因此选项 A、B、D 的左端积分均为 0，而右端均大于 0，故 A、B、D 被排除，应选 C. 或从下面的结论也能得到答案：若 $Omega$ 关于 $y z$ 平面与 $z x$ 平面对称，被积函数 $f(x,y,z)$ 对 $x,y$ 均是偶函数，则 $Omega$ 上的积分可化成 $Omega_1$ 上积分的 4 倍，即
$ integral.triple_Omega f(x,y,z)dif V=4integral.triple_(Omega_1) f(x,y,z)dif V, $
其中 $Omega_1=Omega inter {x>=0,y>=0}$. 这里 $f(x,y,z)=z$ 满足这个条件. 注：设 $Omega$ 关于 $x O y$ 平面对称，则
$ integral.triple_Omega f(x,y,z)dif V=cases(0 & f(x,y,-z)=-f(x,y,z),2integral.triple_(Omega_1) f(x,y,z)dif V & f(x,y,-z)=f(x,y,z)), $
其中 $Omega_1$ 为 $Omega$ 位于 $z>=0$ 的部分.
]
]

#ezexam.question(label: n => [1989 数一 3（3）])[
计算三重积分 $integral.triple_Omega(x+z)dif V$，其中 $Omega$ 是由曲面 $z=sqrt(x^2+y^2)$ 与 $z=sqrt(1-x^2-y^2)$ 所围成的区域.
#ezexam.solution(show-number: false)[
积分区域关于 $y O z$ 平面对称，$x$ 是关于 $x$ 的奇函数，因此 $integral.triple_Omega x dif V=0$，原式等于 $integral.triple_Omega z dif V$. 使用球坐标，积分限为 $0<=theta<=2pi,0<=phi<=pi/4,0<=rho<=1$，于是
$ "原式"&=integral_0^(2pi)dif theta integral_0^(pi/4)dif phi integral_0^1 rho cos phi dot rho^2 sin phi dif rho \
&=integral_0^(2pi)dif theta integral_0^(pi/4)cos phi sin phi dif phi integral_0^1 rho^3 dif rho=frac(pi,8). $
注：积分区域与球面、圆锥面有关，或被积函数含有 $sqrt(x^2+y^2+z^2)$ 时，常用球坐标. 先确定 $rho,theta,phi$ 的几何意义，再写体积微元和积分限.
]
]

#ezexam.question(label: n => [1991 数一 3（3）、数二 3（3）])[
求 $integral.triple_Omega (x^2+y^2+z) dif v$，其中 $Omega$ 是由曲线 $cases(y^2=2z,x=0)$ 绕 $z$ 轴旋转一周而成的曲面与平面 $z=4$ 所围成的立体.
#ezexam.solution(show-number: false)[
*解一* 用柱坐标，$0<=z<=4$，$0<=r<=sqrt(2z)$，故
$ I=integral_0^4 dif z integral_0^(2pi) dif theta integral_0^sqrt(2z)(r^2+z)r dif r
=4pi integral_0^4 z^2 dif z=256pi/3. $
*解二* 改变积分次序：
$ I=2pi integral_0^sqrt(8) r dif r integral_(r^2/2)^4(r^2+z) dif z
=2pi integral_0^sqrt(8)(4r^3+8r-5r^5/8)dif r=256pi/3. $
]
]

#ezexam.question(label: n => [1997 数一 3（1）])[
计算 $I=integral.triple_Omega (x^2+y^2)dif v$，其中 $Omega$ 为平面曲线 $cases(y^2=2z,x=0)$ 绕 $z$ 轴旋转一周形成的曲面与平面 $z=8$ 所围成的区域.
#ezexam.solution(show-number: false)[
用柱坐标 $x=r cos theta$、$y=r sin theta$，区域为 $0<=theta<=2pi$、$0<=r<=4$、$r^2/2<=z<=8$，故
$ I=integral_0^(2pi)dif theta integral_0^4 r^3 dif r integral_(r^2/2)^8 dif z=2pi integral_0^4 r^3(8-r^2/2)dif r=1024pi/3. $
]
]

#ezexam.question(label: n => [2000 数一 8])[
设有一半径为 $R$ 的球体，$P_0$ 是此球的表面上的一个定点，球体上任一点的密度与该点到 $P_0$ 距离的平方成正比（比例常数 $k>0$），求球体的重心位置.
#ezexam.solution(show-number: false)[
*解法1* 设所考虑的球体为 $Omega$，以 $Omega$ 的球心为原点 $O$，射线 $O P_0$ 为正 $x$ 轴建立直角坐标系，则点 $P_0$ 的坐标为 $(R,0,0)$，球面的方程为
$ x^2+y^2+z^2=R^2. $
#import "@preview/cetz:0.5.2"
#let sphere-diagram(origin-bottom:false)=cetz.canvas({
 import cetz.draw: *
 set-style(stroke:0.6pt)
 let cy=if origin-bottom {1.3}else{0}
 circle((0,cy),radius:1.3)
 for (a,b) in ((0,180),(180,360)) {
  let dash=if a==0 {"dashed"}else{"solid"}
  line(..range(0,51).map(i=>{let t=(a+(b - a)*i/50)*1deg;(1.3*calc.cos(t),cy+0.48*calc.sin(t))}),stroke:(dash:dash))
  line(..range(0,51).map(i=>{let t=(a+(b - a)*i/50)*1deg;(-0.55*calc.sin(t),cy+1.3*calc.cos(t))}),stroke:(dash:dash))
 }
 line((-1.6,0),(1.8,0),mark:(end:">"));line((0,-1.6+cy),(0,1.8+cy),mark:(end:">"))
 line(if origin-bottom {(0,0)}else{(1.6,1.6)},(-1.55,-1.55),mark:(end:">"))
 content((1.85,-0.15),$y$);content((0.15,1.85+cy),$z$);content((-1.7,-1.55),$x$)
 content((-0.37,cy+0.75),$Omega$)
 if origin-bottom {circle((0,cy),radius:0.025,fill:black);content((0.2,cy),$tilde(O)$);content((0.2,-0.2),$P_0$)}else{content((0.18,-0.17),$O$);content((-0.85,-0.75),$P_0$)}
})
#sphere-diagram()
设 $Omega$ 的重心位置为 $(overline(x),overline(y),overline(z))$，由对称性，得
$ overline(y)=0,quad overline(z)=0, quad "（2分）" $
$ overline(x)=frac(integral.triple_Omega x dot k[(x-R)^2+y^2+z^2]dif V,integral.triple_Omega k[(x-R)^2+y^2+z^2]dif V). $
而
$ integral.triple_Omega [(x-R)^2+y^2+z^2]dif V \
&=integral.triple_Omega (x^2+y^2+z^2)dif V+integral.triple_Omega R^2 dif V \
&=8integral_0^(pi/2)dif theta integral_0^(pi/2)dif phi integral_0^R r^2 dot r^2 sin phi dif r+frac(4,3)pi R^5 \
&=frac(32,15)pi R^5, quad "（4分）" $
$ integral.triple_Omega x[(x-R)^2+y^2+z^2]dif V&=-2R integral.triple_Omega x^2 dif V \
&=-frac(2R,3)integral.triple_Omega (x^2+y^2+z^2)dif V \
&=-frac(8,15)pi R^6, quad "（6分）" $
故 $overline(x)=-frac(R,4)$. 因此，球体 $Omega$ 的重心位置为 $(-frac(R,4),0,0)$. （7分）

*解法2* 设所考虑的球体为 $Omega$，球心为 $tilde(O)$，以定点 $P_0$ 为原点，射线 $P_0 tilde(O)$ 为正 $z$ 轴建立直角坐标系，则球面的方程为
$ x^2+y^2+z^2=2R z. $
#sphere-diagram(origin-bottom:true)
设 $Omega$ 的重心位置为 $(overline(x),overline(y),overline(z))$，由对称性，得
$ overline(x)=0,quad overline(y)=0, quad "（2分）" $
$ overline(z)=frac(integral.triple_Omega k z(x^2+y^2+z^2)dif V,integral.triple_Omega k(x^2+y^2+z^2)dif V). $
$ integral.triple_Omega (x^2+y^2+z^2)dif V&=4integral_0^(pi/2)dif theta integral_0^(pi/2)dif phi integral_0^(2R cos phi)r^4 sin phi dif r \
&=frac(32,15)pi R^5, quad "（4分）" $
而
$ integral.triple_Omega z(x^2+y^2+z^2)dif V&=4integral_0^(pi/2)dif theta integral_0^(pi/2)dif phi integral_0^(2R cos phi)r^5 sin phi cos phi dif r \
&=frac(64,3)pi R^6 integral_0^(pi/2)cos^7 phi sin phi dif phi \
&=frac(8,3)pi R^6, quad "（6分）" $
故 $overline(z)=frac(5,4)R$. 因此，球体 $Omega$ 的重心位置为 $(0,0,frac(5,4)R)$. （7分）
]
]

#ezexam.question(label: n => [2003 数一 8])[
设函数 $f(x)$ 连续且恒大于零，
$ F(t)=(integral.triple_(Omega(t)) f(x^2+y^2+z^2) dif v)/(integral.double_(D(t)) f(x^2+y^2) dif sigma), quad G(t)=(integral.double_(D(t)) f(x^2+y^2) dif sigma)/(integral_(-t)^t f(x^2) dif x), $
其中 $Omega(t)={(x,y,z)|x^2+y^2+z^2<=t^2},D(t)={(x,y)|x^2+y^2<=t^2}$.

（1）讨论 $F(t)$ 在区间 $(0,+infinity)$ 内的单调性.

（2）证明当 $t>0$ 时，$F(t)>2/pi G(t)$.
#ezexam.solution(show-number: false)[
（1）*解* 因为
$ F(t)=(integral_0^(2pi) dif theta integral_0^pi dif phi integral_0^t f(r^2)r^2 sin phi dif r)/(integral_0^(2pi) dif theta integral_0^t f(r^2)r dif r)=(2integral_0^t f(r^2)r^2 dif r)/(integral_0^t f(r^2)r dif r), \
F'(t)=2(t f(t^2)integral_0^t f(r^2)r(t-r) dif r)/([integral_0^t f(r^2)r dif r]^2), $
所以在 $(0,+infinity)$ 上 $F'(t)>0$，故 $F(t)$ 在 $(0,+infinity)$ 内单调增加.

（2）*证* 因为 $G(t)=(pi integral_0^t f(r^2)r dif r)/(integral_0^t f(r^2) dif r)$，要证明 $t>0$ 时 $F(t)>2/pi G(t)$，只需证明 $t>0$ 时，$F(t)-2/pi G(t)>0$，即
$ integral_0^t f(r^2)r^2 dif r integral_0^t f(r^2) dif r-[integral_0^t f(r^2)r dif r]^2>0. $
令
$ g(t)=integral_0^t f(r^2)r^2 dif r integral_0^t f(r^2) dif r-[integral_0^t f(r^2)r dif r]^2, $
则 $g'(t)=f(t^2)integral_0^t f(r^2)(t-r)^2 dif r>0$，故 $g(t)$ 在 $(0,+infinity)$ 内单调增加. 因为 $g(t)$ 在 $t=0$ 处连续，所以当 $t>0$ 时，有 $g(t)>g(0)$. 又 $g(0)=0$，故当 $t>0$ 时，$g(t)>0$. 因此，当 $t>0$ 时，$F(t)>2/pi G(t)$.
]
]

#ezexam.question(label: n => [2009 数一 12])[
设 $Omega={(x,y,z)|x^2+y^2+z^2<=1}$，则 $integral.triple_Omega z^2 dif x dif y dif z=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4/15 pi$.
]
]

#ezexam.question(label: n => [2010 数一 12])[
设 $Omega={(x,y,z)|x^2+y^2<=z<=1}$，则 $Omega$ 的形心的竖坐标 $overline(z)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2/3$.
]
]

#ezexam.question(label: n => [2015 数一 12])[
设 $Omega$ 是由平面 $x+y+z=1$ 与三个坐标平面所围成的空间区域，则 $integral.triple_Omega(x+2y+3z)dif x dif y dif z=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/4$.
]
]

#ezexam.question(label: n => [2026 数一 4])[
已知有界区域 $Omega$ 由曲面 $z=sqrt(4-x^2-y^2)$ 与 $z=sqrt(x^2+y^2)$ 围成，函数 $f(u)$ 连续，则 $integral.triple_Omega f(x^2+y^2+z^2) dif x dif y dif z=$（　）.
#choices([$integral_0^(2pi) dif theta integral_0^2 dif r integral_r^(sqrt(4-r^2)) f(r^2+z^2)r dif z$],[$integral_0^(2pi) dif theta integral_0^(sqrt(2)) dif r integral_0^(sqrt(4-r^2)) f(r^2+z^2)r dif z$],[$integral_0^(2pi) dif theta integral_0^(pi/4) dif phi integral_0^2 f(r^2)r^2 sin phi dif r$],[$integral_0^(2pi) dif theta integral_0^(pi/2) dif phi integral_0^2 f(r^2)r^2 sin phi dif r$])
#ezexam.solution(show-number: false)[
C.
]
]
