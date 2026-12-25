#import "../../template.typ": collection
#show: collection.with(title: "三重积分分类汇编", subject: "三重积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：三重积分

#ezexam.question(label: n => [1988 数一 2（3）])[
设空间区域 $Omega_1: x^2+y^2+z^2<=R^2,z>=0,Omega_2:x^2+y^2+z^2<=R^2,x>=0,y>=0,z>=0$，则（　）.
#choices([$integral.triple_(Omega_1)x dif V=4integral.triple_(Omega_2)x dif V$],[$integral.triple_(Omega_1)y dif V=4integral.triple_(Omega_2)y dif V$],[$integral.triple_(Omega_1)z dif V=4integral.triple_(Omega_2)z dif V$],[$integral.triple_(Omega_1)x y z dif V=4integral.triple_(Omega_2)x y z dif V$])
]

#ezexam.question(label: n => [1989 数一 3（3）])[
计算三重积分 $integral.triple_Omega(x+z)dif V$，其中 $Omega$ 是由曲面 $z=sqrt(x^2+y^2)$ 与 $z=sqrt(1-x^2-y^2)$ 所围成的区域.
]

#ezexam.question(label: n => [1991 数一 3（3）、数二 3（3）])[
求 $integral.triple_Omega (x^2+y^2+z) dif v$，其中 $Omega$ 是由曲线 $cases(y^2=2z,x=0)$ 绕 $z$ 轴旋转一周而成的曲面与平面 $z=4$ 所围成的立体.
]

#ezexam.question(label: n => [1997 数一 3（1）])[
计算 $I=integral.triple_Omega (x^2+y^2)dif v$，其中 $Omega$ 为平面曲线 $cases(y^2=2z,x=0)$ 绕 $z$ 轴旋转一周形成的曲面与平面 $z=8$ 所围成的区域.
]

#ezexam.question(label: n => [2000 数一 8])[
设有一半径为 $R$ 的球体，$P_0$ 是此球的表面上的一个定点，球体上任一点的密度与该点到 $P_0$ 距离的平方成正比（比例常数 $k>0$），求球体的重心位置.
]

#ezexam.question(label: n => [2003 数一 8])[
设函数 $f(x)$ 连续且恒大于零，
$ F(t)=(integral.triple_(Omega(t)) f(x^2+y^2+z^2) dif v)/(integral.double_(D(t)) f(x^2+y^2) dif sigma), quad G(t)=(integral.double_(D(t)) f(x^2+y^2) dif sigma)/(integral_(-t)^t f(x^2) dif x), $
其中 $Omega(t)={(x,y,z)|x^2+y^2+z^2<=t^2},D(t)={(x,y)|x^2+y^2<=t^2}$.

（1）讨论 $F(t)$ 在区间 $(0,+infinity)$ 内的单调性.

（2）证明当 $t>0$ 时，$F(t)>2/pi G(t)$.
]

#ezexam.question(label: n => [2009 数一 12])[
设 $Omega={(x,y,z)|x^2+y^2+z^2<=1}$，则 $integral.triple_Omega z^2 dif x dif y dif z=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数一 12])[
设 $Omega={(x,y,z)|x^2+y^2<=z<=1}$，则 $Omega$ 的形心的竖坐标 $overline(z)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 12])[
设 $Omega$ 是由平面 $x+y+z=1$ 与三个坐标平面所围成的空间区域，则 $integral.triple_Omega(x+2y+3z)dif x dif y dif z=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数一 4])[
已知有界区域 $Omega$ 由曲面 $z=sqrt(4-x^2-y^2)$ 与 $z=sqrt(x^2+y^2)$ 围成，函数 $f(u)$ 连续，则 $integral.triple_Omega f(x^2+y^2+z^2) dif x dif y dif z=$（　）.
#choices([$integral_0^(2pi) dif theta integral_0^2 dif r integral_r^(sqrt(4-r^2)) f(r^2+z^2)r dif z$],[$integral_0^(2pi) dif theta integral_0^(sqrt(2)) dif r integral_0^(sqrt(4-r^2)) f(r^2+z^2)r dif z$],[$integral_0^(2pi) dif theta integral_0^(pi/4) dif phi integral_0^2 f(r^2)r^2 sin phi dif r$],[$integral_0^(2pi) dif theta integral_0^(pi/2) dif phi integral_0^2 f(r^2)r^2 sin phi dif r$])
]
