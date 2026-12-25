#import "../../template.typ": collection
#show: collection.with(title: "方向导数与梯度分类汇编", subject: "方向导数与梯度")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：方向导数与梯度

#ezexam.question(label: n => [1992 数一 1（2）])[
函数 $u=ln(x^2+y^2+z^2)$ 在点 $M(1,2,-2)$ 处的梯度 $op("grad")u|_M=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ "grad" u|_M&=frac(partial u,partial x)|_M bold(i)+frac(partial u,partial y)|_M bold(j)+frac(partial u,partial z)|_M bold(k) \
&=frac(2x,x^2+y^2+z^2)|_M bold(i)+frac(2y,x^2+y^2+z^2)|_M bold(j)+frac(2z,x^2+y^2+z^2)|_M bold(k) \
&=frac(2,9)bold(i)+frac(4,9)bold(j)-frac(4,9)bold(k)=frac(2,9)(1,2,-2). $
]
]

#ezexam.question(label: n => [1996 数一 1（4）])[
函数 $u=ln(x+sqrt(y^2+z^2))$ 在 $A(1,0,1)$ 点处沿 $A$ 点指向 $B(3,-2,2)$ 点方向的方向导数为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
单位方向向量为 $(2,-2,1)/3$，$nabla u(A)=(1/2,0,1/2)$，点乘得方向导数 $1/2$.
]
]

#ezexam.question(label: n => [1998 数一 4])[
确定常数 $lambda$，使在右半平面 $x>0$ 上的向量
$ bold(A)(x,y)=2x y(x^4+y^2)^lambda bold(i)-x^2(x^4+y^2)^lambda bold(j) $
为某二元函数 $u(x,y)$ 的梯度，并求 $u(x,y)$.
#ezexam.solution(show-number: false)[
令 $P=2x y(x^4+y^2)^lambda$，$Q=-x^2(x^4+y^2)^lambda$.$bold(A)$ 为梯度的充要条件为
$ frac(partial Q,partial x) equiv frac(partial P,partial y). quad "（1分）" $
此即 $4x(x^4+y^2)^lambda (lambda+1)=0$，解得 $lambda=-1$. （3分）

在右半平面内任取一点，例如 $(1,0)$，作为积分路径的起点，则
$ u(x,y)&=integral_((1,0))^((x,y)) frac(2x y dif x-x^2 dif y,x^4+y^2)+C quad "（4分）" \
&=integral_1^x frac(2x dot 0,x^4+y^2) dif x-integral_0^y frac(x^2,x^4+y^2) dif y+C \
&=-arctan frac(y,x^2)+C. quad "（6分）" $
注：不加 $C$ 不扣分.
]
]

#ezexam.question(label: n => [2002 数一 8])[
设有一小山，取它的底面所在的平面为 $x O y$ 坐标面，其底部所占的区域为 $D={(x,y)|x^2+y^2-x y<=75}$，小山的高度函数为 $h(x,y)=75-x^2-y^2+x y$.

（1）设 $M(x_0,y_0)$ 为区域 $D$ 上一点，问 $h(x,y)$ 在该点沿平面上什么方向的方向导数最大？若记此方向导数的最大值为 $g(x_0,y_0)$，试写出 $g(x_0,y_0)$ 的表达式.

（2）现欲利用此小山开展攀岩活动，为此需要在山脚寻找一上山坡度最大的点作为攀登的起点. 也就是说，要在 $D$ 的边界线 $x^2+y^2-x y=75$ 上找出使（1）中的 $g(x,y)$ 达到最大值的点. 试确定攀登起点的位置.
#ezexam.solution(show-number: false)[
*解* （1）由梯度的几何意义知，$h(x,y)$ 在点 $M(x_0,y_0)$ 处沿梯度
$ op("grad") h(x,y)|_((x_0,y_0))=(y_0-2x_0)i+(x_0-2y_0)j $
方向的方向导数最大，方向导数的最大值为该梯度的模，所以
$ g(x_0,y_0)=sqrt((y_0-2x_0)^2+(x_0-2y_0)^2)=sqrt(5x_0^2+5y_0^2-8x_0 y_0). $
（2）令 $f(x,y)=g^2(x,y)=5x^2+5y^2-8x y$，由题意，只需求 $f(x,y)$ 在约束条件 $75-x^2-y^2+x y=0$ 下的最大值点. 令 $L(x,y,lambda)=5x^2+5y^2-8x y+lambda (75-x^2-y^2+x y)$，则
$ cases(L'_x=10x-8y+lambda (y-2x)=0 & #text[①],L'_y=10y-8x+lambda (x-2y)=0 & #text[②],L'_lambda=75-x^2-y^2+x y=0 & #text[③]). $
①式与②式相加可得 $(x+y)(2-lambda)=0$，从而得 $y=-x$ 或 $lambda=2$. 若 $lambda=2$，则由①式得 $y=x$，再由③式得 $x=plus.minus 5sqrt(3),y=plus.minus 5sqrt(3)$. 若 $y=-x$，则由③式得 $x=plus.minus 5,y=minus.plus 5$. 于是得到4个可能的极值点
$ M_1(5,-5),M_2(-5,5),M_3(5sqrt(3),5sqrt(3)),M_4(-5sqrt(3),-5sqrt(3)). $
由于 $f(M_1)=f(M_2)=450$，$f(M_3)=f(M_4)=150$，故 $M_1(5,-5)$ 或 $M_2(-5,5)$ 可作为攀登的起点.
]
]

#ezexam.question(label: n => [2008 数一 2])[
函数 $f(x,y)=arctan(x/y)$ 在点 $(0,1)$ 处的梯度等于（　）.
#choices([$bold(i)$], [$-bold(i)$], [$bold(j)$], [$-bold(j)$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2012 数一 11])[
$lr(op("grad")(x y+z/y))|_(2,1,1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$i+j+k$.
]
]

#ezexam.question(label: n => [2015 数一 17])[
已知函数 $f(x,y)=x+y+x y$，曲线 $C:x^2+y^2+x y=3$，求 $f(x,y)$ 在曲线 $C$ 上的最大方向导数.
#ezexam.solution(show-number: false)[
因为函数在每一点沿梯度方向的方向导数最大，且最大方向导数为该点梯度向量的长度，而
$ upright("grad")f(x,y)&=(1+y,1+x), \
abs(upright("grad")f(x,y))&=sqrt((1+x)^2+(1+y)^2), $
因此，问题转化为求 $sqrt((1+x)^2+(1+y)^2)$ 在条件 $x^2+y^2+x y=3$ 下的最大值. 令 $F(x,y,lambda)=(1+x)^2+(1+y)^2+lambda(x^2+y^2+x y-3)$，由
$ cases(F'_x=2(1+x)+lambda(2x+y)=0,F'_y=2(1+y)+lambda(2y+x)=0,F'_lambda=x^2+y^2+x y-3=0) $
解得 $cases(x=1,y=1),cases(x=-1,y=-1),cases(x=2,y=-1),cases(x=-1,y=2)$. 又 $abs(upright("grad")f(1,1))=2sqrt(2),abs(upright("grad")f(-1,-1))=0$，$abs(upright("grad")f(2,-1))=abs(upright("grad")f(-1,2))=3$，所以 $f(x,y)$ 在曲线 $C$ 上的最大方向导数为 3.
]
]

#ezexam.question(label: n => [2017 数一 3])[
函数 $f(x,y,z)=x^2 y+z^2$ 在点 $(1,2,0)$ 处沿向量 $n=(1,2,2)$ 的方向导数为（　）.
#choices([12.],[6.],[4.],[2.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数一 16])[
设 $a,b$ 为实数，函数 $z=2+a x^2+b y^2$ 在点 $(3,4)$ 处的所有方向导数中，方向 $bold(l)=-3bold(i)-4bold(j)$ 的方向导数最大，最大值为10.

（1）求 $a,b$；

（2）求曲面 $z=2+a x^2+b y^2$（$z>=0$）的面积.
#ezexam.solution(show-number: false)[
（1）在 $(3,4)$ 处的梯度为 $6a bold(i)+8b bold(j)$. 由题意，$6a=-3k$、$8b=-4k$（$k>0$），且 $sqrt(36a^2+64b^2)=10$. 解得 $a=b=-1$.

（2）曲面为 $z=2-x^2-y^2$，在 $x O y$ 平面上的投影为 $D={(x,y) | x^2+y^2<=2}$. 因而
$ S=integral.double_D sqrt(1+4x^2+4y^2)dif x dif y
=integral_0^(2pi)dif theta integral_0^(sqrt(2))r sqrt(1+4r^2)dif r
=pi/4 integral_1^9 sqrt(u)dif u=13pi/3. $
]
]

#ezexam.question(label: n => [2022 数一 11])[
函数 $f(x,y)=x^2+2y^2$ 在点 $(0,1)$ 的最大方向导数为#fillin[].
#ezexam.solution(show-number: false)[
$4$. 分析　本题考查梯度的概念与几何意义及方向导数. 解　$f_x=2x,f_y=4y$，所以在 $(0,1)$ 处梯度为 $(0,4)$. 梯度向量的长度即为该点方向导数的最大值，因此为4. 典型错误　把梯度向量、方向导数与全微分混淆.
]
]
