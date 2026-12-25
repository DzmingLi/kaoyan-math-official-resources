#import "../../template.typ": collection
#show: collection.with(title: "空间平面与直线分类汇编", subject: "空间平面与直线")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：空间平面与直线

#ezexam.question(label: n => [1987 数一 1（2）])[
由曲线 $y=ln x$ 与两直线 $y=e+1-x$ 及 $y=0$ 所围成的平面图形的面积是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
如图，所求面积
$ A&=integral_1^e ln x dif x+integral_e^(e+1)(e+1-x)dif x \
&=(x ln x)|_1^e-integral_1^e 1 dif x+((e+1)x-frac(x^2,2))|_e^(e+1)=frac(3,2). $
#align(center)[#image("assets/1987-数一-1987-数学一-面积.svg", width: 48mm)]
]
]

#ezexam.question(label: n => [1987 数一 1（3）])[
与两直线 $cases(x=1,y=-1+t,z=2+t)$ 及 $(x+1)/1=(y+2)/2=(z+1)/1$ 都平行且过原点的平面方程为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
题设中两条直线的方向向量分别为 $s_1=(0,1,1)$ 和 $s_2=(1,2,1)$，则所求平面的法向量
$ n=s_1 times s_2=(-1,1,-1). $
故所求过原点的平面方程为
$ (-1)(x-0)+1(y-0)+(-1)(z-0)=0, $
即 $x-y+z=0$.
]
]

#ezexam.question(label: n => [1988 数一 4])[
设函数 $f(x)$ 在区间 $[a,b]$ 上连续，且在 $(a,b)$ 内有 $f'(x)>0$，证明：在 $(a,b)$ 内存在唯一的 $xi$，使曲线 $y=f(x)$ 与两直线 $y=f(xi),x=a$ 所围平面图形面积 $S_1$ 是曲线 $y=f(x)$ 与两直线 $y=f(xi),x=b$ 所围平面图形面积 $S_2$ 的3倍.
#ezexam.solution(show-number: false)[
先证存在性. 对任意 $t in (a,b)$，有
$ S_1(t)=integral_a^t[f(t)-f(x)]dif x,quad S_2(t)=integral_t^b[f(x)-f(t)]dif x. $
作辅助函数 $F(t)=S_1(t)-3S_2(t)$. 因为 $f'(x)>0$，故 $f(x)$ 严格增加，$f(a)<f(x)<f(b)$，所以
$ F(a)&=-3integral_a^b[f(x)-f(a)]dif x<0, \
F(b)&=integral_a^b[f(b)-f(x)]dif x>0. $
由连续函数零点定理，存在 $xi in (a,b)$，使 $F(xi)=0$，即 $S_1(xi)=3S_2(xi)$. 再证唯一性. 因为
$ F'(t)&=frac(dif,dif t)[f(t)(t-a)-integral_a^t f(x)dif x \
&quad-3integral_t^b f(x)dif x+3f(t)(b-t)] \
&=f'(t)[(t-a)+3(b-t)]>0, $
故 $F(t)$ 在 $(a,b)$ 内严格增加，$F(t)=0$ 的根唯一，即满足条件的 $xi$ 唯一.
]
]

#ezexam.question(label: n => [1990 数一 1（1）])[
过点 $M(1,2,-1)$ 且与直线 $cases(x=-t+2,y=3t-4,z=t-1)$ 垂直的平面方程是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
已知直线的方向向量为 $bold(s)=(-1,3,1)$，所求平面的法向量与 $bold(s)$ 平行，可取 $bold(n)=bold(s)$. 平面方程为
$ -(x-1)+3(y-2)+(z+1)=0, $
即 $x-3y-z+4=0$.
]
]

#ezexam.question(label: n => [1990 数三 1（3）、数四 1（3）])[
曲线 $y=x^2$ 与直线 $y=x+2$ 所围成的平面图形的面积为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
联立 $y=x^2,y=x+2$，得交点 $(-1,1)$ 和 $(2,4)$. 所求面积为
$ A=integral_(-1)^2[(x+2)-x^2]dif x=[frac(1,2)x^2+2x-frac(1,3)x^3]_(-1)^2=frac(9,2). $
]
]

#ezexam.question(label: n => [1991 数一 1（3）、数二 1（3）])[
已知两条直线的方程是
$ l_1: (x-1)/1=(y-2)/0=(z-3)/(-1), quad l_2:(x+2)/2=(y-1)/1=z/1. $
则过 $l_1$ 且平行于 $l_2$ 的平面方程是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
两直线的方向向量分别为 $(1,0,-1)$、$(2,1,1)$，其叉积为 $(1,-3,1)$. 所求平面经过 $(1,2,3)$，故为 $x-3y+z+2=0$.
]
]

#ezexam.question(label: n => [1993 数一 1（2）、数二 1（2）])[
由曲线 $cases(3x^2+2y^2=12,z=0)$ 绕 $y$ 轴旋转一周得到的旋转面在点 $(0,sqrt(3),sqrt(2))$ 处的指向外侧的单位法向量为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
旋转面为 $3x^2+2y^2+3z^2=12$，外法向量可取 $(6x,4y,6z)$. 代入该点并单位化，得 $1/sqrt(5)(0,sqrt(2),sqrt(3))$.
]
]

#ezexam.question(label: n => [1993 数一 2（3）、数二 2（3）])[
设有直线 $l_1:(x-1)/1=(y-5)/(-2)=(z+8)/1$ 与 $l_2:cases(x-y=6,2y+z=3)$，则 $l_1$ 与 $l_2$ 的夹角为（　）.
#choices[$pi/6$][$pi/4$][$pi/3$][$pi/2$]
#ezexam.solution(show-number: false)[
C. 方向向量分别取 $(1,-2,1)$ 与 $(1,1,-2)$，夹角余弦为 $abs(1-2-2)/6=1/2$.
]
]

#ezexam.question(label: n => [1995 数一 2（1）、数二 2（1）])[
设有直线 $L:cases(x+3y+2z+1=0,2x-y-10z+3=0)$ 及平面 $pi:4x-2y+z-2=0$，则直线 $L$（　）.
#choices[平行于 $pi$][在 $pi$ 上][垂直于 $pi$][与 $pi$ 斜交]
#ezexam.solution(show-number: false)[
C.$L$ 的方向向量可取 $(1,3,2)times(2,-1,-10)=(-28,14,-7)$，与平面法向量 $(4,-2,1)$ 平行.
]
]

#ezexam.question(label: n => [1996 数一 1（2）])[
设一平面经过原点及点 $(6,-3,2)$，且与平面 $4x-y+2z=8$ 垂直，则此平面方程为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
法向量须同时垂直于 $(6,-3,2)$ 与 $(4,-1,2)$，可取 $(2,2,-3)$，故平面方程为 $2x+2y-3z=0$.
]
]

#ezexam.question(label: n => [2000 数二 10])[
设曲线 $y=a x^2$（$a>0,x>=0$）与 $y=1-x^2$ 交于点 $A$，过坐标原点 $O$ 和点 $A$ 的直线与曲线 $y=a x^2$ 围成一平面图形. 问 $a$ 为何值时，该图形绕 $x$ 轴旋转一周所得的旋转体体积最大？最大体积是多少？
#ezexam.solution(show-number: false)[
当 $x>=0$ 时，由 $cases(y=a x^2,y=1-x^2)$ 解得 $x=frac(1,sqrt(1+a)),y=frac(a,1+a)$， （1分）
故直线 $O A$ 的方程为
$ y=frac(a x,sqrt(1+a)). quad "（2分）" $
旋转体的体积
$ V&=pi integral_0^(frac(1,sqrt(1+a)))(frac(a^2 x^2,1+a)-a^2 x^4)dif x \
&=pi[frac(a^2,3(1+a))x^3-frac(a^2,5)x^5]|_0^(frac(1,sqrt(1+a))) \
&=frac(2pi,15)dot frac(a^2,(1+a)^(5/2)). quad "（4分）" $
$ frac(dif V,dif a)&=frac(2pi,15)dot frac(2a(1+a)^(5/2)-a^2 dot frac(5,2)(1+a)^(3/2),(1+a)^5) \
&=frac(pi(4a-a^2),15(1+a)^(7/2)) quad (a>0). $
令 $frac(dif V,dif a)=0$，并由 $a>0$ 得唯一驻点 $a=4$. （6分）

由题意知此旋转体在 $a=4$ 时取最大值，其最大体积为
$ V=frac(2pi,15)dot frac(16,5^(5/2))=frac(32sqrt(5),1875)pi. quad "（8分）" $
]
]

#ezexam.question(label: n => [2001 数三 6])[
已知抛物线 $y=p x^2+q x$（其中 $p<0,q>0$）在第一象限内与直线 $x+y=5$ 相切，且此抛物线与 $x$ 轴所围成的平面图形的面积为 $S$.（1）问 $p$ 和 $q$ 为何值时，$S$ 达到最大值？（2）求出此最大值.
#ezexam.solution(show-number: false)[
*解* 依题意知，抛物线如图所示，求得它与 $x$ 轴交点的横坐标为：$x_1=0$，$x_2=-q/p$.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 let pts=range(0,76).map(i=>{let x=i*3.75/75;(x*.6,(-.8*x*x+3*x)*.6)})
 line(..pts,close:true,fill:rgb("eeeeee"))
 line((-.7,0),(3.65,0),mark:(end:">"));line((0,-.6),(0,3.55),mark:(end:">"))
 line((-.1,3.1),(3.4,-.4));line(..range(0,86).map(i=>{let x=-.12+i*4.05/85;(x*.6,(-.8*x*x+3*x)*.6)}))
 content((3.7,-.1),$x$);content((-.15,3.6),$y$);content((-.16,-.15),$O$);content((-.18,3),$5$);content((3,.18),$5$);content((2.3,-.45),$-q/p$);content((1.1,.7),$S$);content((1.5,2.65),$x+y=5$)
})
面积
$ S=integral_0^(-q/p) (p x^2+q x) dif x=lr((p/3 x^3+q/2 x^2)|)_0^(-q/p)=q^3/(6p^2). quad (*) $
因直线 $x+y=5$ 与抛物线 $y=p x^2+q x$ 相切，故它们有唯一公共点. 由方程组
$ cases(x+y=5,y=p x^2+q x), $
得 $p x^2+(q+1)x-5=0$，其判别式必等于零，即
$ Delta=(q+1)^2+20p=0, quad p=-1/20 (1+q)^2. $
将 $p$ 代入（\*）式得 $S(q)=(200q^3)/(3(q+1)^4)$. 令 $S'(q)=(200q^2(3-q))/(3(q+1)^5)=0$，得驻点 $q=3$. 当 $0<q<3$ 时，$S'(q)>0$；当 $q>3$ 时，$S'(q)<0$. 于是，当 $q=3$ 时，$S(q)$ 取极大值，即最大值. 此时，$p=-4/5$，从而最大值 $S=225/32$.
]
]

#ezexam.question(label: n => [2002 数三 6])[
设 $D_1$ 是由抛物线 $y=2x^2$ 和直线 $x=a,x=2$ 及 $y=0$ 所围成的平面区域；$D_2$ 是由抛物线 $y=2x^2$ 和直线 $y=0,x=a$ 所围成的平面区域，其中 $0<a<2$.

（1）试求 $D_1$ 绕 $x$ 轴旋转而成的旋转体体积 $V_1$；$D_2$ 绕 $y$ 轴旋转而成的旋转体体积 $V_2$；

（2）问当 $a$ 为何值时，$V_1+V_2$ 取得最大值？试求此最大值.
#ezexam.solution(show-number: false)[
*解* （1）
$ V_1=pi integral_a^2 (2x^2)^2 dif x=(4pi)/5 (32-a^5); \
V_2=pi a^2 dot 2a^2-pi integral_0^(2a^2) y/2 dif y=2pi a^4-pi a^4=pi a^4. $
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.65pt)
 line((0,0),..range(0,41).map(i=>{let x=1.3*i/40;(x,.7*x*x)}),(1.3,0),close:true,fill:luma(80%))
 line((1.3,0),(1.3,.7*1.3*1.3),..range(1,41).map(i=>{let x=1.3+.7*i/40;(x,.7*x*x)}),(2,0),close:true,fill:luma(92%))
 line((-.3,0),(2.7,0),mark:(end:">"));line((0,-.3),(0,3.2),mark:(end:">"))
 content((2.7,0),$x$,anchor:"north");content((0,3.2),$y$,anchor:"east");content((0,0),$O$,anchor:"north-east")
 content((1.3,0),$a$,anchor:"north");content((2,0),[2],anchor:"north");content((2,2.8),$y=2x^2$,anchor:"west")
 content((.9,.25),$D_2$);content((1.65,.55),$D_1$)
})
（2）设 $V=V_1+V_2=(4pi)/5 (32-a^5)+pi a^4$. 由 $V'=4pi a^3(1-a)=0$，得区间 $(0,2)$ 内的唯一驻点 $a=1$. 当 $0<a<1$ 时，$V'>0$；当 $a>1$ 时，$V'<0$. 因此 $a=1$ 是极大值点即最大值点. 此时 $V_1+V_2$ 取得最大值，等于 $129/5 pi$.
]
]

#ezexam.question(label: n => [2003 数一 10、数二 12])[
已知平面上三条不同直线的方程分别为
$ l_1:a x+2b y+3c=0, \
l_2:b x+2c y+3a=0, \
l_3:c x+2a y+3b=0. $
试证这三条直线交于一点的充分必要条件为 $a+b+c=0$.
#ezexam.solution(show-number: false)[
*证法1* 必要性：设三直线 $l_1,l_2,l_3$ 交于一点，则线性方程组
$ cases(a x+2b y=-3c,b x+2c y=-3a,c x+2a y=-3b) quad #text[（\*）] $
有唯一解，故系数矩阵 $A=mat(a,2b;b,2c;c,2a)$ 与增广矩阵 $overline(A)=mat(a,2b,-3c;b,2c,-3a;c,2a,-3b)$ 的秩均为2，于是 $|overline(A)|=0$. 由于
$ |overline(A)|&=mat(delim:"|",a,2b,-3c;b,2c,-3a;c,2a,-3b) \
&=6(a+b+c)[a^2+b^2+c^2-a b-a c-b c] \
&=3(a+b+c)[(a-b)^2+(b-c)^2+(c-a)^2], $
但 $(a-b)^2+(b-c)^2+(c-a)^2!=0$，故 $a+b+c=0$. 充分性：由 $a+b+c=0$，则从必要性的证明可知，$|overline(A)|=0$，故秩$(overline(A))<3$. 由于
$ mat(delim:"|",a,2b;b,2c)=2(a c-b^2)=-2[a(a+b)+b^2]=-2[(a+1/2 b)^2+3/4 b^2]!=0, $
故秩$(A)=2$. 于是，秩$(A)=$秩$(overline(A))=2$. 因此方程组（\*）有唯一解，即三直线 $l_1,l_2,l_3$ 交于一点.

*证法2* 必要性：设三直线交于一点 $(x_0,y_0)$，则 $mat(x_0;y_0;1)$ 为 $A x=0$ 的非零解，其中 $A=mat(a,2b,3c;b,2c,3a;c,2a,3b)$. 于是 $|A|=0$. 而
$ |A|&=mat(delim:"|",a,2b,3c;b,2c,3a;c,2a,3b) \
&=-6(a+b+c)[a^2+b^2+c^2-a b-b c-a c] \
&=-3(a+b+c)[(a-b)^2+(b-c)^2+(c-a)^2], $
但 $(a-b)^2+(b-c)^2+(c-a)^2!=0$，故 $a+b+c=0$. 充分性：考虑线性方程组
$ cases(a x+2b y=-3c,b x+2c y=-3a,c x+2a y=-3b). quad #text[（\*）] $
将方程组（\*）的三个方程相加，并由 $a+b+c=0$ 可知，方程组（\*）等价于方程组
$ cases(a x+2b y=-3c,b x+2c y=-3a). quad #text[（\*\*）] $
因为
$ mat(delim:"|",a,2b;b,2c)=2(a c-b^2)=-2[a(a+b)+b^2]=-[a^2+b^2+(a+b)^2]!=0. $
故方程组（\*\*）有唯一解，所以方程组（\*）有唯一解，即三直线 $l_1,l_2,l_3$ 交于一点.
]
]

#ezexam.question(label: n => [2006 数一 4])[
点 $(2,1,0)$ 到平面 $3x+4y+5z=0$ 的距离 $d=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(2)$.
]
]

#ezexam.question(label: n => [2011 数三 12])[
曲线 $y=sqrt(x^2-1)$，直线 $x=2$ 及 $x$ 轴所围的平面图形绕 $x$ 轴旋转所成的旋转体的体积为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(4pi)/3$.
]
]

#ezexam.question(label: n => [2012 数三 12])[
由曲线 $y=4/x$ 和直线 $y=x$ 及 $y=4x$ 在第一象限中围成的平面图形的面积为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4ln 2$.
]
]

#ezexam.question(label: n => [2013 数二 16、数三 16])[
设 $D$ 是由曲线 $y=x^(1/3)$、直线 $x=a (a>0)$ 及 $x$ 轴所围成的平面图形，$V_x,V_y$ 分别是 $D$ 绕 $x$ 轴、$y$ 轴旋转一周所得旋转体的体积. 若 $V_y=10V_x$，求 $a$ 的值.
#ezexam.solution(show-number: false)[
$ V_x=pi integral_0^a x^(2/3)dif x=(3pi a^(5/3))/5, $
$ V_y&=pi a^(7/3)-pi integral_0^(a^(1/3))y^6 dif y \
&=pi a^(7/3)-(pi a^(7/3))/7=(6pi a^(7/3))/7. $
由 $V_y=10V_x$，即 $(6pi a^(7/3))/7=10 dot (3pi a^(5/3))/5$，解得 $a=7sqrt(7)$.
]
]

#ezexam.question(label: n => [2013 数二 21])[
设曲线 $L$ 的方程为 $y=1/4 x^2-1/2 ln x (1<=x<=e)$.

（Ⅰ）求 $L$ 的弧长；

（Ⅱ）设 $D$ 是由曲线 $L$、直线 $x=1,x=e$ 及 $x$ 轴所围平面图形，求 $D$ 的形心的横坐标.
#ezexam.solution(show-number: false)[
（Ⅰ）$y'=1/2(x-1/x)$，则 $L$ 的弧长
$ s&=integral_1^e sqrt(1+(y')^2)dif x=1/2 integral_1^e(x+1/x)dif x \
&=1/2(x^2/2+ln x)|_1^e=(e^2+1)/4. $

（Ⅱ）
$ integral_1^e x(1/4 x^2-1/2 ln x)dif x&=(1/16 x^4-1/4 x^2 ln x+1/8 x^2)|_1^e \
&=1/16(e^2+1)(e^2-3), $
$ integral_1^e(1/4 x^2-1/2 ln x)dif x&=(1/12 x^3-1/2 x ln x+1/2 x)|_1^e \
&=1/12 e^3-7/12. $
所以 $D$ 的形心的横坐标为 $(3(e^2+1)(e^2-3))/(4(e^3-7))$.
]
]

#ezexam.question(label: n => [2015 数二 16])[
设 $A>0,D$ 是由曲线段 $y=A sin x$（$0<=x<=pi/2$）及直线 $y=0,x=pi/2$ 所围成的平面区域，$V_1,V_2$ 分别表示 $D$ 绕 $x$ 轴与绕 $y$ 轴旋转所成旋转体的体积. 若 $V_1=V_2$，求 $A$ 的值.
#ezexam.solution(show-number: false)[
$ V_1=pi integral_0^(pi/2) A^2 sin^2 x dif x=pi A^2 integral_0^(pi/2)(1-cos 2x)/2 dif x=pi^2 A^2/4. $
由 $A>0$，可得
$ V_2&=2pi integral_0^(pi/2)x dot A sin x dif x \
&=-2pi A integral_0^(pi/2)x dif cos x \
&=-2pi A(x cos x|_0^(pi/2)-integral_0^(pi/2)cos x dif x) \
&=2pi A. $
因为 $V_1=V_2$，即 $pi^2 A^2/4=2pi A$，所以 $A=8/pi$.
]
]
