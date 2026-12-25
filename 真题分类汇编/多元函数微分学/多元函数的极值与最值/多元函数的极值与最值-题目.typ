#import "../../template.typ": collection
#show: collection.with(title: "多元函数的极值与最值分类汇编", subject: "多元函数的极值与最值")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：多元函数的极值与最值

#ezexam.question(label: n => [1991 数三 2（3）])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内有定义，$x_0!=0$ 是函数 $f(x)$ 的极大点，则
#choices([$x_0$ 必是 $f(x)$ 的驻点.],[$-x_0$ 必是 $-f(-x)$ 的极小点.],[$-x_0$ 必是 $-f(x)$ 的极小点.],[对一切 $x$ 都有 $f(x)<=f(x_0)$.])
]

#ezexam.question(label: n => [1994 数五 6])[
某养殖场饲养两种鱼，若甲种鱼放养 $x$（万尾），乙种鱼放养 $y$（万尾），收获时两种鱼的收获量分别为 $(3-alpha x-beta y)x$ 和 $(4-beta x-2alpha y)y$（$alpha>beta>0$）. 求使产鱼总量最大的放养数.
]

#ezexam.question(label: n => [1996 数三 6])[
设函数 $y=y(x)$ 由方程 $2y^3-2y^2+2x y-x^2=1$ 确定. 求 $y(x)$ 的驻点，并判断是否为极值点.
]

#ezexam.question(label: n => [1999 数三 5、数四 5])[
设生产某种产品必须投入两种要素，$x_1$ 和 $x_2$ 分别为两要素的投入量，$Q$ 为产出量，若生产函数为 $Q=2x_1^alpha x_2^beta$，其中 $alpha,beta$ 为正常数，且 $alpha+beta=1$. 假设两种要素的价格分别为 $p_1$ 和 $p_2$，试问：当产出量为12时，两要素各投入多少可以使得投入总费用最小？
]

#ezexam.question(label: n => [2003 数一 2（3）])[
已知函数 $f(x,y)$ 在点 $(0,0)$ 的某个邻域内连续，且 $lim_((x,y)->(0,0)) (f(x,y)-x y)/(x^2+y^2)^2=1$，则（　）.
#choices[点 $(0,0)$ 不是 $f(x,y)$ 的极值点.][点 $(0,0)$ 是 $f(x,y)$ 的极大值点.][点 $(0,0)$ 是 $f(x,y)$ 的极小值点.][根据所给条件无法判断点 $(0,0)$ 是否为 $f(x,y)$ 的极值点.]
]

#ezexam.question(label: n => [2003 数四 6])[
设 $a>1,f(t)=a^t-a t$ 在 $(-infinity,+infinity)$ 内的驻点为 $t(a)$. 问 $a$ 为何值时，$t(a)$ 最小？并求出最小值.
]

#ezexam.question(label: n => [2004 数一 19])[
设 $z=z(x,y)$ 是由 $x^2-6x y+10y^2-2y z-z^2+18=0$ 确定的函数，求 $z=z(x,y)$ 的极值点和极值.
]

#ezexam.question(label: n => [2005 数二 20])[
已知函数 $z=f(x,y)$ 的全微分 $dif z=2x dif x-2y dif y$，并且 $f(1,1)=2$，求 $f(x,y)$ 在椭圆域 $D={(x,y)|x^2+y^2/4<=1}$ 上的最大值和最小值.
]

#ezexam.question(label: n => [2006 数一 10、数二 12、数三 11、数四 11])[
设 $f(x,y)$ 与 $phi(x,y)$ 均为可微函数，且 $phi'_y(x,y)!=0$. 已知 $(x_0,y_0)$ 是 $f(x,y)$ 在约束条件 $phi(x,y)=0$ 下的一个极值点，下列选项正确的是
#choices([若 $f'_x(x_0,y_0)=0$，则 $f'_y(x_0,y_0)=0$.],[若 $f'_x(x_0,y_0)=0$，则 $f'_y(x_0,y_0)!=0$.],[若 $f'_x(x_0,y_0)!=0$，则 $f'_y(x_0,y_0)=0$.],[若 $f'_x(x_0,y_0)!=0$，则 $f'_y(x_0,y_0)!=0$.])
]

#ezexam.question(label: n => [2009 数一 15、数三 15])[
求二元函数 $f(x,y)=x^2(2+y^2)+y ln y$ 的极值.
]

#ezexam.question(label: n => [2009 数二 3])[
设函数 $z=f(x,y)$ 的全微分为 $dif z=x dif x+y dif y$，则点 $(0,0)$
#choices([不是 $f(x,y)$ 的连续点.],[不是 $f(x,y)$ 的极值点.],[是 $f(x,y)$ 的极大值点.],[是 $f(x,y)$ 的极小值点.])
]

#ezexam.question(label: n => [2011 数三 16])[
已知函数 $f(u,v)$ 具有二阶连续偏导数，$f(1,1)=2$ 是 $f(u,v)$ 的极值，$z=f(x+y,f(x,y))$，求 $((partial^2 z)/(partial x partial y))|_((1,1))$.
]

#ezexam.question(label: n => [2011 数二 3])[
函数 $f(x)=ln |(x-1)(x-2)(x-3)|$ 的驻点个数为
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2014 数二 6])[
设函数 $u(x,y)$ 在有界闭区域 $D$ 上连续，在 $D$ 的内部具有2阶连续偏导数，且满足 $(partial^2 u)/(partial x partial y)!=0$ 及 $(partial^2 u)/(partial x^2)+(partial^2 u)/(partial y^2)=0$，则
#choices([$u(x,y)$ 的最大值和最小值都在 $D$ 的边界上取得.],[$u(x,y)$ 的最大值和最小值都在 $D$ 的内部取得.],[$u(x,y)$ 的最大值在 $D$ 的内部取得，最小值在 $D$ 的边界上取得.],[$u(x,y)$ 的最小值在 $D$ 的内部取得，最大值在 $D$ 的边界上取得.])
]

#ezexam.question(label: n => [2017 数三 2])[
二元函数 $z=x y(3-x-y)$ 的极值点是（　）.
#choices([$(0,0)$],[$(0,3)$],[$(3,0)$],[$(1,1)$])
]

#ezexam.question(label: n => [2022 数一 13])[
当 $x>=0,y>=0$ 时，$x^2+y^2<=k e^(x+y)$ 恒成立，则 $k$ 的取值范围是#fillin[].
]

#ezexam.question(label: n => [2022 数三 18])[
设某产品的产量 $Q$ 由资本投入量 $x$ 和劳动投入量 $y$ 决定，生产函数为 $Q=12x^(1/2)y^(1/6)$，该产品的销售单价 $p$ 与 $Q$ 的关系为 $p=1160-1.5Q$. 若单位资本投入和单位劳动投入的价格分别为6和8，求利润最大时的产量.
]

#ezexam.question(label: n => [2022 数二 20])[
已知可微函数 $f(u,v)$ 满足 $(partial f)/(partial u)-(partial f)/(partial v)=2(u-v)e^(-(u+v))$，且 $f(u,0)=u^2 e^(-u)$.

（1）记 $g(x,y)=f(x,y-x)$，求 $(partial g)/(partial x)$；

（2）求 $f(u,v)$ 的表达式和极值.
]

#ezexam.question(label: n => [2025 数二 19])[
设函数 $f(x,y)$ 可微且满足 $dif f(x,y)=-2x e^(-y) dif x+e^(-y)(x^2-y-1) dif y$，$f(0,0)=2$，求 $f(x,y)$，并求 $f(x,y)$ 的极值.
]
