#import "../../template.typ": collection
#show: collection.with(title: "多元函数的极值与最值分类汇编", subject: "多元函数的极值与最值")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：多元函数的极值与最值

#ezexam.question(label: n => [1991 数三 2（3）])[
设函数 $f(x)$ 在 $(-infinity,+infinity)$ 内有定义，$x_0!=0$ 是函数 $f(x)$ 的极大点，则
#choices([$x_0$ 必是 $f(x)$ 的驻点.],[$-x_0$ 必是 $-f(-x)$ 的极小点.],[$-x_0$ 必是 $-f(x)$ 的极小点.],[对一切 $x$ 都有 $f(x)<=f(x_0)$.])
#ezexam.solution(show-number: false)[
*B.* 在 $x_0$ 的某邻域内 $f(x)<=f(x_0)$，故在 $-x_0$ 的相应邻域内 $-f(-x)>=-f(x_0)$. 极值点不一定可导，也不一定是全局最大值点.
]
]

#ezexam.question(label: n => [1994 数五 6])[
某养殖场饲养两种鱼，若甲种鱼放养 $x$（万尾），乙种鱼放养 $y$（万尾），收获时两种鱼的收获量分别为 $(3-alpha x-beta y)x$ 和 $(4-beta x-2alpha y)y$（$alpha>beta>0$）. 求使产鱼总量最大的放养数.
#ezexam.solution(show-number: false)[
总产量 $z=3x+4y-alpha x^2-2alpha y^2-2beta x y$. 由 $z_x=3-2alpha x-2beta y=0$、$z_y=4-4alpha y-2beta x=0$，解得
$ x_0=(3alpha-2beta)/(2alpha^2-beta^2), quad y_0=(4alpha-3beta)/(2(2alpha^2-beta^2)). $
海森矩阵负定，因此此驻点为唯一最大值点. 由 $alpha>beta>0$，两个放养数均为正，故分别按上述数值放养.
]
]

#ezexam.question(label: n => [1996 数三 6])[
设函数 $y=y(x)$ 由方程 $2y^3-2y^2+2x y-x^2=1$ 确定. 求 $y(x)$ 的驻点，并判断是否为极值点.
#ezexam.solution(show-number: false)[
隐式求导得 $(3y^2-2y+x)y'+y-x=0$. 令 $y'=0$，得 $y=x$，代入得 $(x-1)(2x^2+x+1)=0$，唯一驻点为 $x=1$、$y=1$. 再求导，在该点得到 $2y''-1=0$，所以 $y''=1/2>0$，是极小值点.
]
]

#ezexam.question(label: n => [1999 数三 5、数四 5])[
设生产某种产品必须投入两种要素，$x_1$ 和 $x_2$ 分别为两要素的投入量，$Q$ 为产出量，若生产函数为 $Q=2x_1^alpha x_2^beta$，其中 $alpha,beta$ 为正常数，且 $alpha+beta=1$. 假设两种要素的价格分别为 $p_1$ 和 $p_2$，试问：当产出量为12时，两要素各投入多少可以使得投入总费用最小？
#ezexam.solution(show-number: false)[
需要在产出量 $2x_1^alpha x_2^beta=12$ 的条件下，求总费用 $p_1 x_1+p_2 x_2$ 的最小值. 作拉格朗日函数
$ F(x_1,x_2,lambda)=p_1 x_1+p_2 x_2+lambda(12-2x_1^alpha x_2^beta). quad "（2分）" $
令
$ cases(frac(partial F,partial x_1)=p_1-2lambda alpha x_1^(alpha-1)x_2^beta=0 quad "（1）",frac(partial F,partial x_2)=p_2-2lambda beta x_1^alpha x_2^(beta-1)=0 quad "（2）",frac(partial F,partial lambda)=12-2x_1^alpha x_2^beta=0 quad "（3）"). quad "（3分）" $
由（1）、（2）得
$ frac(p_2,p_1)=frac(beta x_1,alpha x_2), quad x_1=frac(p_2 alpha,p_1 beta)x_2. $
代入（3）得
$ x_2=6(frac(p_1 beta,p_2 alpha))^alpha,quad x_1=6(frac(p_2 alpha,p_1 beta))^beta. quad "（5分）" $
因驻点唯一，且实际问题存在最小值，故上述计算结果说明，当两种生产要素的投入量分别为
$ x_1=6(frac(p_2 alpha,p_1 beta))^beta,quad x_2=6(frac(p_1 beta,p_2 alpha))^alpha $
时，投入总费用最小. （6分）
]
]

#ezexam.question(label: n => [2003 数一 2（3）])[
已知函数 $f(x,y)$ 在点 $(0,0)$ 的某个邻域内连续，且 $lim_((x,y)->(0,0)) (f(x,y)-x y)/(x^2+y^2)^2=1$，则（　）.
#choices[点 $(0,0)$ 不是 $f(x,y)$ 的极值点.][点 $(0,0)$ 是 $f(x,y)$ 的极大值点.][点 $(0,0)$ 是 $f(x,y)$ 的极小值点.][根据所给条件无法判断点 $(0,0)$ 是否为 $f(x,y)$ 的极值点.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2003 数四 6])[
设 $a>1,f(t)=a^t-a t$ 在 $(-infinity,+infinity)$ 内的驻点为 $t(a)$. 问 $a$ 为何值时，$t(a)$ 最小？并求出最小值.
#ezexam.solution(show-number: false)[
解 由 $f'(t)=a^t ln a-a=0$，得唯一驻点
$ t(a)=1-(ln ln a)/(ln a). $
考察函数 $t(a)=1-(ln ln a)/(ln a)$ 在 $a>1$ 时的最小值. 令
$ t'(a)=-(1/a-1/a ln ln a)/(ln a)^2=-(1-ln ln a)/(a(ln a)^2)=0, $
得唯一驻点 $a=e^e$. 当 $a>e^e$ 时，$t'(a)>0$；当 $a<e^e$ 时，$t'(a)<0$，因此
$ t(e^e)=1-1/e $
为极小值，从而是最小值.
]
]

#ezexam.question(label: n => [2004 数一 19])[
设 $z=z(x,y)$ 是由 $x^2-6x y+10y^2-2y z-z^2+18=0$ 确定的函数，求 $z=z(x,y)$ 的极值点和极值.
#ezexam.solution(show-number: false)[
解　因为 $x^2-6x y+10y^2-2y z-z^2+18=0$，所以
$ 2x-6y-2y (partial z)/(partial x)-2z (partial z)/(partial x)=0, \
-6x+20y-2z-2y (partial z)/(partial y)-2z (partial z)/(partial y)=0. $
令 $cases((partial z)/(partial x)=0,(partial z)/(partial y)=0)$，得 $cases(x-3y=0,-3x+10y-z=0)$，故 $cases(x=3y,z=y)$. 将上式代入 $x^2-6x y+10y^2-2y z-z^2+18=0$，可得
$ cases(x=9,y=3,z=3) quad #text[或] quad cases(x=-9,y=-3,z=-3). $
由于
$ 2-2y (partial^2 z)/(partial x^2)-2((partial z)/(partial x))^2-2z (partial^2 z)/(partial x^2)=0, \
-6-2(partial z)/(partial x)-2y(partial^2 z)/(partial x partial y)-2(partial z)/(partial y) dot (partial z)/(partial x)-2z(partial^2 z)/(partial x partial y)=0, \
20-2(partial z)/(partial y)-2(partial z)/(partial y)-2y(partial^2 z)/(partial y^2)-2((partial z)/(partial y))^2-2z(partial^2 z)/(partial y^2)=0, $
所以
$ A=lr((partial^2 z)/(partial x^2))|_((9,3,3))=1/6,quad B=lr((partial^2 z)/(partial x partial y))|_((9,3,3))=-1/2, \
C=lr((partial^2 z)/(partial y^2))|_((9,3,3))=5/3, $
故 $A C-B^2=1/36>0$，又 $A=1/6>0$，从而点 $(9,3)$ 是 $z(x,y)$ 的极小值点，极小值为 $z(9,3)=3$. 类似地，由
$ A=lr((partial^2 z)/(partial x^2))|_((-9,-3,-3))=-1/6,quad B=lr((partial^2 z)/(partial x partial y))|_((-9,-3,-3))=1/2, \
C=lr((partial^2 z)/(partial y^2))|_((-9,-3,-3))=-5/3, $
可知 $A C-B^2=1/36>0$，又 $A=-1/6<0$，所以点 $(-9,-3)$ 是 $z(x,y)$ 的极大值点，极大值为 $z(-9,-3)=-3$.
]
]

#ezexam.question(label: n => [2005 数二 20])[
已知函数 $z=f(x,y)$ 的全微分 $dif z=2x dif x-2y dif y$，并且 $f(1,1)=2$，求 $f(x,y)$ 在椭圆域 $D={(x,y)|x^2+y^2/4<=1}$ 上的最大值和最小值.
#ezexam.solution(show-number: false)[
解法1　由 $dif z=2x dif x-2y dif y$ 可知 $z=f(x,y)=x^2-y^2+C$，再由 $f(1,1)=2$，得 $C=2$，故 $z=f(x,y)=x^2-y^2+2$. 令 $(partial f)/(partial x)=2x=0,(partial f)/(partial y)=-2y=0$，解得驻点 $(0,0)$. 在椭圆 $x^2+y^2/4=1$ 上，$z=x^2-(4-4x^2)+2$，即 $z=5x^2-2 (-1<=x<=1)$，其最大值为 $z|_(x=plus.minus 1)=3$，最小值为 $z|_(x=0)=-2$. 再与 $f(0,0)=2$ 比较，可知 $f(x,y)$ 在椭圆域 $D$ 上的最大值为3，最小值为 $-2$. 解法2　同解法1得驻点 $(0,0)$. 用拉格朗日乘数法求此函数在椭圆 $x^2+y^2/4=1$ 上的极值. 设
$ L=x^2-y^2+2+lambda(x^2+y^2/4-1), $
令
$ cases(L'_x=2x+2lambda x=0,L'_y=-2y+lambda/2 y=0,L'_lambda=x^2+y^2/4-1=0). $
解得4个可能的极值点 $(0,2),(0,-2),(1,0)$ 和 $(-1,0)$. 又 $f(0,2)=-2,f(0,-2)=-2,f(1,0)=3,f(-1,0)=3$，再与 $f(0,0)=2$ 比较，得 $f(x,y)$ 在 $D$ 上的最大值为3，最小值为 $-2$.
]
]

#ezexam.question(label: n => [2006 数一 10、数二 12、数三 11、数四 11])[
设 $f(x,y)$ 与 $phi(x,y)$ 均为可微函数，且 $phi'_y(x,y)!=0$. 已知 $(x_0,y_0)$ 是 $f(x,y)$ 在约束条件 $phi(x,y)=0$ 下的一个极值点，下列选项正确的是
#choices([若 $f'_x(x_0,y_0)=0$，则 $f'_y(x_0,y_0)=0$.],[若 $f'_x(x_0,y_0)=0$，则 $f'_y(x_0,y_0)!=0$.],[若 $f'_x(x_0,y_0)!=0$，则 $f'_y(x_0,y_0)=0$.],[若 $f'_x(x_0,y_0)!=0$，则 $f'_y(x_0,y_0)!=0$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2009 数一 15、数三 15])[
求二元函数 $f(x,y)=x^2(2+y^2)+y ln y$ 的极值.
#ezexam.solution(show-number: false)[
解　$f'_x(x,y)=2x(2+y^2),f'_y(x,y)=2x^2 y+ln y+1$. 令 $cases(f'_x(x,y)=0,f'_y(x,y)=0)$，解得唯一驻点 $(0,1/e)$. 由于
$ A=f''_(x x)(0,1/e)=2(2+y^2)|_((0,1/e))=2(2+1/e^2), $
$ B=f''_(x y)(0,1/e)=4x y|_((0,1/e))=0, $
$ C=f''_(y y)(0,1/e)=(2x^2+1/y)|_((0,1/e))=e, $
所以 $B^2-A C=-2e(2+1/e^2)<0$，且 $A>0$，从而 $f(0,1/e)$ 是 $f(x,y)$ 的极小值，极小值为 $f(0,1/e)=-1/e$.
]
]

#ezexam.question(label: n => [2009 数二 3])[
设函数 $z=f(x,y)$ 的全微分为 $dif z=x dif x+y dif y$，则点 $(0,0)$
#choices([不是 $f(x,y)$ 的连续点.],[不是 $f(x,y)$ 的极值点.],[是 $f(x,y)$ 的极大值点.],[是 $f(x,y)$ 的极小值点.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2011 数三 16])[
已知函数 $f(u,v)$ 具有二阶连续偏导数，$f(1,1)=2$ 是 $f(u,v)$ 的极值，$z=f(x+y,f(x,y))$，求 $((partial^2 z)/(partial x partial y))|_((1,1))$.
#ezexam.solution(show-number: false)[
解
$ (partial z)/(partial x)=f'_1(x+y,f(x,y))+f'_2(x+y,f(x,y)) dot f'_1(x,y), $
$ (partial^2 z)/(partial x partial y)=f''_(11)(x+y,f(x,y))+f''_(12)(x+y,f(x,y)) dot f'_2(x,y) $
$ +f''_(12)(x,y) dot f'_2(x+y,f(x,y))+f'_1(x,y)[f''_(21)(x+y,f(x,y))+f''_(22)(x+y,f(x,y)) dot f'_2(x,y)]. $
由题意知 $f'_1(1,1)=0,f'_2(1,1)=0$，从而
$ ((partial^2 z)/(partial x partial y))|_((1,1))=f''_(11)(2,2)+f'_2(2,2)f''_(12)(1,1). $
]
]

#ezexam.question(label: n => [2011 数二 3])[
函数 $f(x)=ln |(x-1)(x-2)(x-3)|$ 的驻点个数为
#choices([0.],[1.],[2.],[3.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2014 数二 6])[
设函数 $u(x,y)$ 在有界闭区域 $D$ 上连续，在 $D$ 的内部具有2阶连续偏导数，且满足 $(partial^2 u)/(partial x partial y)!=0$ 及 $(partial^2 u)/(partial x^2)+(partial^2 u)/(partial y^2)=0$，则
#choices([$u(x,y)$ 的最大值和最小值都在 $D$ 的边界上取得.],[$u(x,y)$ 的最大值和最小值都在 $D$ 的内部取得.],[$u(x,y)$ 的最大值在 $D$ 的内部取得，最小值在 $D$ 的边界上取得.],[$u(x,y)$ 的最小值在 $D$ 的内部取得，最大值在 $D$ 的边界上取得.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2017 数三 2])[
二元函数 $z=x y(3-x-y)$ 的极值点是（　）.
#choices([$(0,0)$],[$(0,3)$],[$(3,0)$],[$(1,1)$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数一 13])[
当 $x>=0,y>=0$ 时，$x^2+y^2<=k e^(x+y)$ 恒成立，则 $k$ 的取值范围是#fillin[].
#ezexam.solution(show-number: false)[
$k>=4e^(-2)$. 分析　本题考查二元函数最大值及问题转化. 解　原不等式等价于 $k>=(x^2+y^2)e^(-x-y)$ 的最大值. 记 $f=(x^2+y^2)e^(-x-y)$，令其两个偏导为零，得驻点 $(0,0)$ 和 $(1,1)$. 边界上 $max_(x>=0)f(x,0)=f(2,0)=4/e^2$，同理 $max_(y>=0)f(0,y)=4/e^2$. 又 $f(1,1)=2/e^2$，所以区域上的最大值为 $4/e^2$. 因此 $k in [4e^(-2),+infinity)$. 典型错误　只考虑驻点而忽略边界；漏掉端点；把求范围写成只求一个值.
]
]

#ezexam.question(label: n => [2022 数三 18])[
设某产品的产量 $Q$ 由资本投入量 $x$ 和劳动投入量 $y$ 决定，生产函数为 $Q=12x^(1/2)y^(1/6)$，该产品的销售单价 $p$ 与 $Q$ 的关系为 $p=1160-1.5Q$. 若单位资本投入和单位劳动投入的价格分别为6和8，求利润最大时的产量.
#ezexam.solution(show-number: false)[
分析　本题考查利用数学知识建立经济学模型. 收益为 $R=Q p=13920x^(1/2)y^(1/6)-216x y^(1/3)$，成本为 $6x+8y$，故利润为
$ L=13920x^(1/2)y^(1/6)-216x y^(1/3)-6x-8y. $
令偏导数为0，得
$ cases(6960x^(-1/2)y^(1/6)-216y^(1/3)=6,2320x^(1/2)y^(-5/6)-72x y^(-2/3)=8). $
由 $x>0,y>0$ 解得唯一驻点 $(256,64)$，此时 $Q=384$. 故利润最大时的产量为384. 典型错误　不熟悉经济学名词，不能写出利润与产量的关系；数据较大而出现计算错误.
]
]

#ezexam.question(label: n => [2022 数二 20])[
已知可微函数 $f(u,v)$ 满足 $(partial f)/(partial u)-(partial f)/(partial v)=2(u-v)e^(-(u+v))$，且 $f(u,0)=u^2 e^(-u)$.

（1）记 $g(x,y)=f(x,y-x)$，求 $(partial g)/(partial x)$；

（2）求 $f(u,v)$ 的表达式和极值.
#ezexam.solution(show-number: false)[
分析　本题考查复合函数求导及二元函数极值.

（1）由复合函数求导，
$ g_x=f_u(x,y-x)-f_v(x,y-x)=(4x-2y)e^(-y). $
（2）对 $x$ 积分得 $g(x,y)=(2x^2-2x y)e^(-y)+h(y)$. 由 $g(y,y)=f(y,0)=y^2 e^(-y)$，得 $h(y)=y^2 e^(-y)$，故 $f(u,v)=(u^2+v^2)e^(-(u+v))$. 其一阶偏导为 $f_u=(-u^2-v^2+2u)e^(-(u+v))$、$f_v=(-u^2-v^2+2v)e^(-(u+v))$，驻点为 $(0,0)$、$(1,1)$. 二阶偏导为
$ f_(u u)=(u^2+v^2-4u+2)e^(-(u+v)), $
$ f_(u v)=(u^2+v^2-2u-2v)e^(-(u+v)), $
$ f_(v v)=(u^2+v^2-4v+2)e^(-(u+v)). $
在 $(0,0)$ 处，$A=C=2,B=0$，故为极小值点，极小值为0. 在 $(1,1)$ 处，$A=C=0,B=-2/e^2$，$A C-B^2<0$，故不是极值点. 典型错误　混淆 $x,y,u,v,y-x$ 的关系；把对 $x$ 积分后的任意函数 $h(y)$ 误写成常数；极值计算或判别错误.
]
]

#ezexam.question(label: n => [2025 数二 19])[
设函数 $f(x,y)$ 可微且满足 $dif f(x,y)=-2x e^(-y) dif x+e^(-y)(x^2-y-1) dif y$，$f(0,0)=2$，求 $f(x,y)$，并求 $f(x,y)$ 的极值.
#ezexam.solution(show-number: false)[
解　由题设得，$(partial f)/(partial x)=-2x e^(-y)$，$(partial f)/(partial y)=e^(-y)(x^2-y-1)$. 由 $(partial f)/(partial x)=-2x e^(-y)$，得 $f(x,y)=-x^2 e^(-y)+g(y)$，代入 $(partial f)/(partial y)=e^(-y)(x^2-y-1)$，得 $g'(y)=-e^(-y)(y+1)$，所以 $g(y)=-integral e^(-y)(y+1) dif y=e^(-y)(y+2)+C$. 从而 $f(x,y)=e^(-y)(y-x^2+2)+C$. 因为 $f(0,0)=2$，所以 $C=0$. 故 $f(x,y)=e^(-y)(y-x^2+2)$. 由 $(partial f)/(partial x)=0$，$(partial f)/(partial y)=0$，解得 $cases(x=0,y=-1)$. 又 $(partial^2 f)/(partial x^2)=-2e^(-y)$，$(partial^2 f)/(partial x partial y)=2x e^(-y)$，$(partial^2 f)/(partial y^2)=e^(-y)(-x^2+y)$，所以
$ A=(partial^2 f)/(partial x^2)|_((0,-1))=-2e，quad B=(partial^2 f)/(partial x partial y)|_((0,-1))=0，quad C=(partial^2 f)/(partial y^2)|_((0,-1))=-e. $
由于 $A<0,A C-B^2>0$，所以 $(0,-1)$ 是函数 $f(x,y)$ 的极大值点，极大值为 $f(0,-1)=e$.
]
]
