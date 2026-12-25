#import "../../template.typ": collection
#show: collection.with(title: "方向导数与梯度分类汇编", subject: "方向导数与梯度")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：方向导数与梯度

#ezexam.question(label: n => [1992 数一 1（2）])[
函数 $u=ln(x^2+y^2+z^2)$ 在点 $M(1,2,-2)$ 处的梯度 $op("grad")u|_M=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数一 1（4）])[
函数 $u=ln(x+sqrt(y^2+z^2))$ 在 $A(1,0,1)$ 点处沿 $A$ 点指向 $B(3,-2,2)$ 点方向的方向导数为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数一 4])[
确定常数 $lambda$，使在右半平面 $x>0$ 上的向量
$ bold(A)(x,y)=2x y(x^4+y^2)^lambda bold(i)-x^2(x^4+y^2)^lambda bold(j) $
为某二元函数 $u(x,y)$ 的梯度，并求 $u(x,y)$.
]

#ezexam.question(label: n => [2002 数一 8])[
设有一小山，取它的底面所在的平面为 $x O y$ 坐标面，其底部所占的区域为 $D={(x,y)|x^2+y^2-x y<=75}$，小山的高度函数为 $h(x,y)=75-x^2-y^2+x y$.

（1）设 $M(x_0,y_0)$ 为区域 $D$ 上一点，问 $h(x,y)$ 在该点沿平面上什么方向的方向导数最大？若记此方向导数的最大值为 $g(x_0,y_0)$，试写出 $g(x_0,y_0)$ 的表达式.

（2）现欲利用此小山开展攀岩活动，为此需要在山脚寻找一上山坡度最大的点作为攀登的起点. 也就是说，要在 $D$ 的边界线 $x^2+y^2-x y=75$ 上找出使（1）中的 $g(x,y)$ 达到最大值的点. 试确定攀登起点的位置.
]

#ezexam.question(label: n => [2008 数一 2])[
函数 $f(x,y)=arctan(x/y)$ 在点 $(0,1)$ 处的梯度等于（　）.
#choices([$bold(i)$], [$-bold(i)$], [$bold(j)$], [$-bold(j)$])
]

#ezexam.question(label: n => [2012 数一 11])[
$lr(op("grad")(x y+z/y))|_(2,1,1)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 17])[
已知函数 $f(x,y)=x+y+x y$，曲线 $C:x^2+y^2+x y=3$，求 $f(x,y)$ 在曲线 $C$ 上的最大方向导数.
]

#ezexam.question(label: n => [2017 数一 3])[
函数 $f(x,y,z)=x^2 y+z^2$ 在点 $(1,2,0)$ 处沿向量 $n=(1,2,2)$ 的方向导数为（　）.
#choices([12.],[6.],[4.],[2.])
]

#ezexam.question(label: n => [2019 数一 16])[
设 $a,b$ 为实数，函数 $z=2+a x^2+b y^2$ 在点 $(3,4)$ 处的所有方向导数中，方向 $bold(l)=-3bold(i)-4bold(j)$ 的方向导数最大，最大值为10.

（1）求 $a,b$；

（2）求曲面 $z=2+a x^2+b y^2$（$z>=0$）的面积.
]

#ezexam.question(label: n => [2022 数一 11])[
函数 $f(x,y)=x^2+2y^2$ 在点 $(0,1)$ 的最大方向导数为#fillin[].
]
