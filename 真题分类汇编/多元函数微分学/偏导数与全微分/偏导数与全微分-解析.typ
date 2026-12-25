#import "../../template.typ": collection
#show: collection.with(title: "偏导数与全微分分类汇编", subject: "偏导数与全微分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：偏导数与全微分

#ezexam.question(label: n => [1987 数一 3])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上可微，对于 $[0,1]$ 上的每一个 $x$，函数 $f(x)$ 的值都在开区间 $(0,1)$ 内，且 $f'(x)!=1$，证明在 $(0,1)$ 内有且仅有一个 $x$，使 $f(x)=x$.
#ezexam.solution(show-number: false)[
由欲证结论，易联想构造辅助函数 $F(x)=f(x)-x$，用零点定理去证 $F(x)$ 存在零点；而唯一性常用反证法证之. 由题设显见 $F(x)=f(x)-x in C[0,1]$，又
$ 0<f(x)<1 arrow.r F(0)=f(0)>0,quad F(1)=f(1)-1<0. $
根据闭区间上连续函数的零点定理，知至少存在一个 $xi in (0,1)$，使得
$ F(xi)=f(xi)-xi=0, $
即 $f(xi)=xi$. 下面用反证法证明唯一性. 假设存在 $x_1,x_2 in (0,1)$，且不妨设 $x_1<x_2$，使得 $f(x_1)=x_1,f(x_2)=x_2$，即有 $F(x_1)=F(x_2)=0$. 显见 $F(x)$ 在 $[x_1,x_2]$ 上满足罗尔定理的三个条件，于是存在 $eta in (x_1,x_2) subset (0,1)$，使得
$ F'(eta)=0, $
即 $f'(eta)=1$，这与题设 $f'(x)!=1$ 相矛盾，故唯一性也成立. 注：（1）判断零点存在性直接的方法是应用连续函数零点定理. 条件是：闭区间 $[a,b]$、其上的连续函数 $f(x)$、区间端点值异号 $f(a)f(b)<0$. 结论是存在 $xi in (a,b)$，使得 $f(xi)=0$.
（2）使用罗尔定理可证明导数存在零点. 条件是 $f(x)$ 在 $[a,b]$ 上连续、在 $(a,b)$ 内可导、端点值相同 $f(a)=f(b)$；结论是存在 $xi in (a,b)$，使 $f'(xi)=0$（在 $x=xi$ 处有水平切线）.
]
]

#ezexam.question(label: n => [1987 数一 4])[
设 $f,g$ 为连续可微函数，$u=f(x,x y),v=g(x+x y)$，求 $(partial u)/(partial x) dot (partial v)/(partial x)$.
#ezexam.solution(show-number: false)[
由复合函数求导法则得
$ frac(partial u,partial x)&=f'_1 frac(partial,partial x)(x)+f'_2 frac(partial,partial x)(x y)=f'_1+y f'_2, \
frac(partial v,partial x)&=g'frac(partial,partial x)(x+x y)=g'(1+y). $
所以
$ frac(partial u,partial x)dot frac(partial v,partial x)=(f'_1+y f'_2)g'(1+y). $
注：$v=g(x+x y)$ 中的 $g$ 是一元函数 $v=g(t)$ 与二元函数 $t=x+x y$ 的复合函数，因此它对 $t$ 的导数应记为 $g'$ 而不是 $g'_x$.
]
]

#ezexam.question(label: n => [1987 数三 2（2）、数四 2（2）])[
若 $f(x)$ 在 $(a,b)$ 内可导且 $a<x_1<x_2<b$，则至少存在一点 $xi$，使得（　）.
#choices([$f(b)-f(a)=f'(xi)(b-a) (a<xi<b)$],[$f(b)-f(x_1)=f'(xi)(b-x_1) (x_1<xi<b)$],[$f(x_2)-f(x_1)=f'(xi)(x_2-x_1) (x_1<xi<x_2)$],[$f(x_2)-f(a)=f'(xi)(x_2-a) (a<xi<x_2)$])
#ezexam.solution(show-number: false)[
由题设 $f(x)$ 在 $(a,b)$ 内可导，则 $f(x)$ 在闭区间 $[x_1,x_2]$ 上连续，开区间 $(x_1,x_2)$ 内可导，满足拉格朗日中值定理的条件，故存在 $xi in (x_1,x_2)$，使得
$ f(x_2)-f(x_1)=f'(xi)(x_2-x_1), $
所以选 C.

A 中 $f(x)$ 在 $[a,b]$ 上不一定连续；B 中 $f(x)$ 在 $[x_1,b]$ 上不一定连续；D 中 $f(x)$ 在 $[a,x_2]$ 上也不一定连续，均不满足拉格朗日中值定理的条件，因此 A、B、D 均不一定成立. 注　对于微分中值定理，一定要注意其条件：$f(x)$ 在闭区间 $[a,b]$ 上连续，开区间 $(a,b)$ 上可导.
]
]

#ezexam.question(label: n => [1987 数三 7、数四 9])[
设 $z=arctan (x+y)/(x-y)$，求 $dif z$.
#ezexam.solution(show-number: false)[
解法一
$ (partial z)/(partial x)=1/(1+((x+y)/(x-y))^2) dot ((x-y)-(x+y))/(x-y)^2=-(y)/(x^2+y^2), $
$ (partial z)/(partial y)=1/(1+((x+y)/(x-y))^2) dot ((x-y)+(x+y))/(x-y)^2=x/(x^2+y^2). $
故
$ dif z=(partial z)/(partial x)dif x+(partial z)/(partial y)dif y=1/(x^2+y^2)(-y dif x+x dif y). $

解法二
$ dif z=dif(arctan((x+y)/(x-y)))=1/(1+((x+y)/(x-y))^2)dif((x+y)/(x-y)) $
$ = (x-y)^2/((x-y)^2+(x+y)^2) dot ((x-y)(dif x+dif y)-(x+y)(dif x-dif y))/(x-y)^2 $
$ =(-y dif x+x dif y)/(x^2+y^2). $

注　解法二利用了一阶全微分形式不变性和全微分四则运算.
]
]

#ezexam.question(label: n => [1988 数一 5])[
设 $u=y f(x/y)+x g(y/x)$，其中函数 $f,g$ 具有二阶连续导数，求 $x(partial^2 u)/(partial x^2)+y(partial^2 u)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
由复合函数求导法则得
$ frac(partial u,partial x)=f'(x/y)+g(y/x)-frac(y,x)g'(y/x). $
再求二阶偏导数得
$ frac(partial^2 u,partial x^2)&=frac(1,y)f''-frac(y,x^2)g'+frac(y,x^2)g'+frac(y^2,x^3)g'' \
&=frac(1,y)f''+frac(y^2,x^3)g'', \
frac(partial^2 u,partial x partial y)&=-frac(x,y^2)f''+frac(1,x)g'-frac(1,x)g'-frac(y,x^2)g'' \
&=-frac(x,y^2)f''-frac(y,x^2)g''. $
故 $x frac(partial^2 u,partial x^2)+y frac(partial^2 u,partial x partial y)=0$. 注：这里 $f(x/y),g(y/x)$ 都是一元函数与二元函数的复合函数，求二阶偏导时要注意 $f'$ 和 $g'$ 也是复合函数.
]
]

#ezexam.question(label: n => [1988 数三 5])[
设 $u+e^u=x y$，求 $(partial^2 u)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
$u$ 为隐函数方程 $u+e^u=x y$ 确定，需先求出 $frac(partial u,partial x)$、$frac(partial u,partial y)$. 对 $u+e^u=x y$ 两端求全微分得
$ dif u+e^u dif u=x dif y+y dif x,quad dif u=frac(x dif y+y dif x,1+e^u). $
故 $frac(partial u,partial x)=frac(y,1+e^u),frac(partial u,partial y)=frac(x,1+e^u)$.
$ frac(partial^2 u,partial x partial y)&=frac(partial,partial y)(frac(y,1+e^u))=frac(1+e^u-y e^u frac(partial u,partial y),(1+e^u)^2) \
&=frac((1+e^u)^2-x y e^u,(1+e^u)^3)=frac(1,1+e^u)-frac(x y e^u,(1+e^u)^3). $
注：也可直接由公式求两个偏导. $F(x,y,u)=u+e^u-x y=0$，则
$ frac(partial u,partial x)=-frac(F'_x,F'_u)=frac(y,1+e^u),quad frac(partial u,partial y)=-frac(F'_y,F'_u)=frac(x,1+e^u). $
]
]

#ezexam.question(label: n => [1988 数四 7])[
设 $u=e^(x/y)$，求 $(partial^2 u)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
$ frac(partial u,partial x)=e^(x/y) dot frac(1,y), $
$ frac(partial^2 u,partial x partial y)=frac(e^(x/y) dot (-frac(x,y^2))y-e^(x/y),y^2)=e^(x/y)(-frac(x,y^3)-frac(1,y^2)). $
]
]

#ezexam.question(label: n => [1989 数一 3（1）])[
设 $z=f(x-y)+g(x,x y)$，其中函数 $f(t)$ 二阶可导，$g(u,v)$ 具有连续的二阶偏导数，求 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
先对 $x$ 求偏导，得
$ frac(partial z,partial x)=f'(x-y)+frac(partial g,partial u)+y frac(partial g,partial v). $
再对 $y$ 求偏导，得
$ frac(partial^2 z,partial x partial y)=-f''(x-y)+x frac(partial^2 g,partial u partial v)+x y frac(partial^2 g,partial v^2)+frac(partial g,partial v). $
其中 $g$ 的各偏导均在 $(u,v)=(x,x y)$ 处取值. 注：混合偏导连续时，求导次序可以交换，可根据计算的繁简选择次序.
]
]

#ezexam.question(label: n => [1989 数三 2（2）])[
在下列等式中，正确的结果是（　）.
#choices([$integral f'(x)dif x=f(x)$],[$integral dif f(x)=f(x)$],[$(dif)/(dif x)integral f(x)dif x=f(x)$],[$dif integral f(x)dif x=f(x)$])
#ezexam.solution(show-number: false)[
本题考查不定积分的性质.
$ frac(dif,dif x)integral f(x)dif x=(integral f(x)dif x)'=f(x). $
故选 C. A、B 缺少积分常数；D 中的微分应为 $dif integral f(x)dif x=f(x)dif x$.
]
]

#ezexam.question(label: n => [1989 数三 3（2）])[
已知 $z=f(u,v),u=x+y,v=x y$，且 $f(u,v)$ 的二阶偏导数都连续. 求 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
由复合函数求导法则，
$ frac(partial z,partial x)=frac(partial f,partial u)frac(partial u,partial x)+frac(partial f,partial v)frac(partial v,partial x)=f_u+y f_v. $
再对 $y$ 求偏导数，得
$ frac(partial^2 z,partial x partial y)&=frac(partial,partial y)(f_u+y f_v) \
&=f_(u u)u_y+f_(u v)v_y+f_v+y(f_(v u)u_y+f_(v v)v_y) \
&=f_(u u)+x f_(u v)+f_v+y f_(v u)+x y f_(v v) \
&=f_(u u)+(x+y)f_(u v)+x y f_(v v)+f_v. $
最后一步利用了二阶偏导数连续时混合偏导数相等. 注：也可利用一阶微分形式的不变性求解，大家可试求之.
]
]

#ezexam.question(label: n => [1989 数四 2（2）])[
在下列等式中，正确的结果是（　）.
#choices([$(dif)/(dif x)integral f(x)dif x=f(x)$],[$integral f'(x)dif x=f(x)$],[$integral dif f(x)=f(x)$],[$dif integral f(x)dif x=f(x)$])
#ezexam.solution(show-number: false)[
本题考查不定积分的性质.
$ frac(dif,dif x)integral f(x)dif x=(integral f(x)dif x)'=f(x). $
故选 A. B、C 缺少积分常数；D 中的微分应为 $dif integral f(x)dif x=f(x)dif x$.
]
]

#ezexam.question(label: n => [1989 数四 3（2）])[
已知 $z=a^(sqrt(x^2-y^2))$，其中 $a>0,a!=1$，求 $dif z$.
#ezexam.solution(show-number: false)[
解法一：
$ frac(partial z,partial x)=a^(sqrt(x^2-y^2))ln a frac(x,sqrt(x^2-y^2))=frac(x z ln a,sqrt(x^2-y^2)), $
$ frac(partial z,partial y)=a^(sqrt(x^2-y^2))ln a frac(-y,sqrt(x^2-y^2))=frac(-y z ln a,sqrt(x^2-y^2)). $
故
$ dif z=frac(partial z,partial x)dif x+frac(partial z,partial y)dif y=frac(z ln a,sqrt(x^2-y^2))(x dif x-y dif y). $
解法二：
$ dif z&=dif a^(sqrt(x^2-y^2))=a^(sqrt(x^2-y^2))ln a dif sqrt(x^2-y^2) \
&=a^(sqrt(x^2-y^2))ln a frac(1,2sqrt(x^2-y^2))dif(x^2-y^2) \
&=frac(z ln a,sqrt(x^2-y^2))(x dif x-y dif y). $
]
]

#ezexam.question(label: n => [1990 数一 3（2）])[
设 $z=f(2x-y,y sin x)$，其中 $f(u,v)$ 具有连续的二阶偏导数，求 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
$ frac(partial z,partial x)=2f_u+y f_v cos x. $
再对 $y$ 求偏导，得
$ frac(partial^2 z,partial x partial y)&=-2f_(u u)+2f_(u v)sin x+f_v cos x-y f_(v u)cos x+y f_(v v)cos x sin x \
&=-2f_(u u)+(2sin x-y cos x)f_(u v)+y f_(v v)sin x cos x+f_v cos x. $
其中各偏导均在 $(u,v)=(2x-y,y sin x)$ 处取值.
]
]

#ezexam.question(label: n => [1990 数三 4、数四 4])[
某公司可通过电台及报纸两种方式做销售某种商品的广告，根据统计资料，销售收入 $R$（万元）与电台广告费用 $x_1$（万元）及报纸广告费用 $x_2$（万元）之间的关系有如下经验公式：$R=15+14x_1+32x_2-8x_1 x_2-2x_1^2-10x_2^2$.

（1）在广告费用不限的情况下，求最优广告策略；

（2）若提供的广告费用为1.5万元，求相应的最优广告策略.
#ezexam.solution(show-number: false)[
分析：最佳广告策略是使利润最大. 第一问为无条件极值，第二问为条件极值，可用拉格朗日乘数法.
（1）利润函数为
$ pi=R-(x_1+x_2)=15+13x_1+31x_2-8x_1x_2-2x_1^2-10x_2^2. $
由极值的必要条件，
$ cases(frac(partial pi,partial x_1)=13-8x_2-4x_1=0,frac(partial pi,partial x_2)=31-8x_1-20x_2=0). $
解得 $x_1=0.75,x_2=1.25$（万元）. 驻点唯一，实际问题必有最大值，所以最佳策略为电台广告投入 $0.75$ 万元、报纸广告投入 $1.25$ 万元.
（2）在约束 $x_1+x_2=1.5$ 下，作
$ L=pi+lambda(x_1+x_2-1.5). $
必要条件为
$ cases(13-8x_2-4x_1+lambda=0,31-8x_1-20x_2+lambda=0,x_1+x_2-1.5=0). $
解得 $x_1=0,x_2=1.5$，即全部广告费 $1.5$ 万元投入报纸广告为最佳策略.
]
]

#ezexam.question(label: n => [1990 数四 3（3）])[
设 $x^2+z^2=y phi(z/y)$，其中 $phi$ 为可微函数，求 $(partial z)/(partial y)$.
#ezexam.solution(show-number: false)[
解法一：设 $F(x,y,z)=x^2+z^2-y phi(z/y)$，则
$ F'_y=-phi(z/y)+z/y phi'(z/y), quad F'_z=2z-phi'(z/y). $
所以
$ frac(partial z,partial y)=-frac(F'_y,F'_z)=frac(y phi(z/y)-z phi'(z/y),2y z-y phi'(z/y)). $
解法二：将原式两边同时对 $y$ 求偏导，得
$ 2z frac(partial z,partial y)=phi(z/y)+y phi'(z/y)(frac(1,y)frac(partial z,partial y)-frac(z,y^2)). $
故
$ frac(partial z,partial y)=frac(phi(z/y)-z/y phi'(z/y),2z-phi'(z/y))=frac(y phi(z/y)-z phi'(z/y),2y z-y phi'(z/y)). $
]
]

#ezexam.question(label: n => [1991 数四 1（1）、数五 1（1）])[
设 $z=e^(sin(x y))$，则 $dif z=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由全微分与复合函数求导法则，$dif z=e^(sin(x y))cos(x y)(y dif x+x dif y)$.
]
]

#ezexam.question(label: n => [1992 数一 3（2）])[
设 $z=f(e^x sin y,x^2+y^2)$，其中 $f$ 具有二阶连续偏导数，求 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
令 $u=e^x sin y,v=x^2+y^2$，则
$ frac(partial z,partial x)=e^x sin y f_u'(u,v)+2x f_v'(u,v). $
再对 $y$ 求导，得
$ frac(partial^2 z,partial x partial y)&=e^x sin y(f_(u u)''e^x cos y+f_(u v)''2y)+e^x cos y f_u' \
&quad+2x(f_(v u)''e^x cos y+f_(v v)''2y) \
&=frac(1,2)e^(2x)sin(2y)f_(u u)''+2e^x(y sin y+x cos y)f_(u v)''+4x y f_(v v)''+e^x cos y f_u'. $
注：主要抓住 $u=e^x sin y,v=x^2+y^2$ 的关系. $f_u',f_v'$ 仍是复合函数，求二阶偏导数时仍要使用复合函数求导法.
]
]

#ezexam.question(label: n => [1992 数一 6])[
设 $f''(x)<0,f(0)=0$，证明对任何 $x_1>0,x_2>0$，有 $f(x_1+x_2)<f(x_1)+f(x_2)$.
#ezexam.solution(show-number: false)[
分析：可用拉格朗日中值定理，或用导数单调性证明. 证法一：由拉格朗日中值定理，
$ f(x_1)-f(0)=x_1 f'(xi_1), quad 0<xi_1<x_1, $
$ f(x_2+x_1)-f(x_2)=x_1 f'(xi_2), quad x_2<xi_2<x_1+x_2. $
不妨设 $x_1<=x_2$，则 $xi_1<xi_2$. 因 $f''(x)<0$，$f'(x)$ 单调减，所以 $f'(xi_2)<f'(xi_1)$. 乘以正数 $x_1$ 并代入，又由 $f(0)=0$，得 $f(x_1+x_2)<f(x_1)+f(x_2)$. 证法二：令 $F(x)=f(x+x_2)-f(x)$，则 $F(0)=f(x_2)$，且
$ F'(x)=f'(x+x_2)-f'(x)=x_2 f''(xi)<0, quad x<xi<x+x_2. $
因此 $F$ 单调减，$F(x_1)<F(0)$，即得结论.
]
]

#ezexam.question(label: n => [1992 数三 5、数四 6])[
设 $z=sin(x y)+phi(x,x/y)$，求 $(partial^2 z)/(partial x partial y)$，其中 $phi(u,v)$ 有二阶偏导数.
#ezexam.solution(show-number: false)[
利用复合函数求偏导公式. 记 $u=x,v=x/y$，则
$ frac(partial z,partial x)=y cos(x y)+phi_u+frac(1,y)phi_v. $
因此
$ frac(partial^2 z,partial x partial y)&=cos(x y)-x y sin(x y)-frac(x,y^2)phi_(u v)-frac(1,y^2)phi_v+frac(1,y)(-frac(x,y^2))phi_(v v) \
&=cos(x y)-x y sin(x y)-frac(x,y^2)phi_(u v)-frac(1,y^2)phi_v-frac(x,y^3)phi_(v v). $
]
]

#ezexam.question(label: n => [1992 数二 8])[
已知 $f''(x)<0,f(0)=0$. 试证：对任意的二正数 $x_1$ 和 $x_2$，恒有 $f(x_1+x_2)<f(x_1)+f(x_2)$ 成立.
#ezexam.solution(show-number: false)[
分析　利用微分中值定理和函数单调性证明，也可构造一个新的辅助函数，并利用此函数的单调性证明. 解法一　由微分中值定理，有
$ f(x_1)-f(0)=x_1 f'(xi_1), quad 0<xi_1<x_1, $
$ f(x_1+x_2)-f(x_2)=x_1 f'(xi_2), quad x_2<xi_2<x_1+x_2, $
不妨设 $x_1<=x_2$（若不然，则交换上面两式中的 $x_1,x_2$ 即可），从而 $xi_1<xi_2$. 由 $f''(x)<0$ 知 $f'(x)$ 单调减少，故 $f'(xi_2)<f'(xi_1)$，而 $x_1>0$，所以
$ f(x_1+x_2)-f(x_2)<f(x_1)-f(0), $
由 $f(0)=0$ 即得 $f(x_1+x_2)<f(x_1)+f(x_2)$. 解法二　令 $F(x)=f(x+x_2)-f(x)$，则
$ F'(x)=f'(x+x_2)-f'(x)=x_2 f''(x+theta x_2)<0, quad 0<theta<1. $
所以 $F(x)$ 单调减少，又 $x_1>0$，故 $F(x_1)<F(0)$，即
$ f(x_1+x_2)-f(x_1)<f(x_2)-f(0), $
由 $f(0)=0$，即得 $f(x_1+x_2)<f(x_1)+f(x_2)$.
]
]

#ezexam.question(label: n => [1993 数二 4（1）])[
设 $z=x^3 f(x y,y/x)$，$f$ 具有连续二阶偏导数，求 $(partial z)/(partial y)$、$(partial^2 z)/(partial y^2)$ 及 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
以 $f_1,f_2,f_(11),f_(12),f_(22)$ 表示 $f$ 对两个自变量的偏导数，均在 $(x y,y/x)$ 处取值. 由链式法则，
$ z_y=x^4 f_1+x^2 f_2, $
$ z_(y y)=x^5 f_(11)+2x^3 f_(12)+x f_(22), $
$ z_(x y)=4x^3 f_1+2x f_2+x^4 y f_(11)-y f_(22). $
其中混合偏导连续，故 $f_(12)=f_(21)$，交叉项抵消.
]
]

#ezexam.question(label: n => [1994 数一 1（3）、数二 1（3）])[
设 $u=e^(-x)sin(x/y)$，则 $(partial^2 u)/(partial x partial y)$ 在点 $(2,1/pi)$ 处的值为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$u_y=-x e^(-x)cos(x/y)/y^2$，所以 $u_(x y)=e^(-x)((x-1)cos(x/y)/y^2+x sin(x/y)/y^3)$. 代入得 $(pi/e)^2$.
]
]

#ezexam.question(label: n => [1994 数二 4（1）])[
在椭圆 $x^2+4y^2=4$ 上求一点，使其到直线 $2x+3y-6=0$ 的距离最短.
#ezexam.solution(show-number: false)[
令 $x=2cos t$，$y=sin t$，则 $2x+3y=4cos t+3sin t<=5<6$. 因此距离最小时，$cos t=4/5$、$sin t=3/5$，所求点为 $(8/5,3/5)$，最短距离为 $1/sqrt(13)$.
]
]

#ezexam.question(label: n => [1994 数四 5、数五 4])[
已知 $f(x,y)=x^2 arctan(y/x)-y^2 arctan(x/y)$，求 $(partial^2 f)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
先求得 $f_x=2x arctan(y/x)-y$，再对 $y$ 求导，得 $f_(x y)=2x^2/(x^2+y^2)-1=(x^2-y^2)/(x^2+y^2)$.
]
]

#ezexam.question(label: n => [1995 数MBA 1（3）])[
设 $z=x e^(x y)$，则 $x (partial z)/(partial x)-y (partial z)/(partial y)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $z_x=e^(x y)(1+x y)$、$z_y=x^2 e^(x y)$，得所求为 $x e^(x y)=z$.
]
]

#ezexam.question(label: n => [1995 数一 3（1）、数二 3（1）])[
设 $u=f(x,y,z)$，$phi(x^2,e^y,z)=0$，$y=sin x$，其中 $f,phi$ 都具有一阶连续偏导数，且 $partial phi/partial z≠0$. 求 $(dif u)/(dif x)$.
#ezexam.solution(show-number: false)[
由隐函数求导，$z'=-(2x phi_1'+e^(sin x)cos x phi_2')/phi_3'$. 故
$ (dif u)/(dif x)=f_x+f_y cos x-f_z(2x phi_1'+e^(sin x)cos x phi_2')/phi_3'. $
其中 $phi_i'$ 表示 $phi$ 对第 $i$ 个自变量的偏导数.
]
]

#ezexam.question(label: n => [1996 数一 2（1）])[
已知 $((x+a y)dif x+y dif y)/(x+y)^2$ 为某函数的全微分，则 $a$ 等于（　）.
#choices[$-1$][0][1][2]
#ezexam.solution(show-number: false)[
D. 令 $P=(x+a y)/(x+y)^2$、$Q=y/(x+y)^2$，由 $P_y=Q_x$ 得 $(a-2)x-a y=-2y$，所以 $a=2$.
]
]

#ezexam.question(label: n => [1996 数一 4（2）])[
设变换 $cases(u=x-2y,v=x+a y)$ 可把方程 $6(partial^2 z)/(partial x^2)+(partial^2 z)/(partial x partial y)-(partial^2 z)/(partial y^2)=0$ 化简为 $(partial^2 z)/(partial u partial v)=0$，求常数 $a$.
#ezexam.solution(show-number: false)[
由链式法则，$z_(x x)=z_(u u)+2z_(u v)+z_(v v)$，$z_(x y)=-2z_(u u)+(a-2)z_(u v)+a z_(v v)$，$z_(y y)=4z_(u u)-4a z_(u v)+a^2 z_(v v)$. 代入得
$ (10+5a)z_(u v)+(6+a-a^2)z_(v v)=0. $
要求 $6+a-a^2=0$ 且 $10+5a≠0$，故 $a=3$.
]
]

#ezexam.question(label: n => [1996 数三 3（3）])[
设 $cases(x=integral_0^t f(u^2)dif u,y=[f(t^2)]^2)$，其中 $f(u)$ 具有二阶导数且 $f(u)≠0$，求 $(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
由 $x'_t=f(t^2)$、$y'_t=4t f(t^2)f'(t^2)$，得 $(dif y)/(dif x)=4t f'(t^2)$，因此
$ (dif^2 y)/(dif x^2)=(4f'(t^2)+8t^2 f''(t^2))/f(t^2). $
]
]

#ezexam.question(label: n => [1996 数五 4])[
设 $f(x,y)=integral_0^(x y)e^(-t^2)dif t$，求 $x/y (partial^2 f)/(partial x^2)-2(partial^2 f)/(partial x partial y)+y/x (partial^2 f)/(partial y^2)$.
#ezexam.solution(show-number: false)[
由微积分基本定理和链式法则，
$ f_(x x)=-2x y^3 e^(-x^2 y^2), quad f_(y y)=-2x^3 y e^(-x^2 y^2), $
$ f_(x y)=(1-2x^2 y^2)e^(-x^2 y^2). $
代入后四次项相消，结果为 $-2e^(-x^2 y^2)$.
]
]

#ezexam.question(label: n => [1996 数四 4])[
设函数 $z=f(u)$，方程 $u=phi(u)+integral_y^x p(t)dif t$ 确定 $u$ 是 $x,y$ 的函数，其中 $f,phi$ 可微，$p,phi'$ 连续，且 $phi'(u)≠1$. 求 $p(y)(partial z)/(partial x)+p(x)(partial z)/(partial y)$.
#ezexam.solution(show-number: false)[
隐式求导得 $u_x=p(x)/(1-phi'(u))$、$u_y=-p(y)/(1-phi'(u))$. 再由 $z_x=f'(u)u_x$、$z_y=f'(u)u_y$，两项相消，所求为0.
]
]

#ezexam.question(label: n => [1996 数四 6])[
设 $f(x)$ 在 $[0,1]$ 上可微，且 $f(1)=2integral_0^(1/2)x f(x)dif x$. 证明存在 $xi in (0,1)$，使 $f(xi)+xi f'(xi)=0$.
#ezexam.solution(show-number: false)[
令 $F(x)=x f(x)$. 积分中值定理给出 $eta in (0,1/2)$，使 $2integral_0^(1/2)F(x)dif x=F(eta)$. 于是 $F(1)=F(eta)$，由罗尔定理，存在 $xi in (eta,1)$ 使 $F'(xi)=f(xi)+xi f'(xi)=0$.
]
]

#ezexam.question(label: n => [1997 数一 2（1）])[
二元函数 $f(x,y)=cases((x y)/(x^2+y^2) & quad (x,y)≠(0,0),0 & quad (x,y)=(0,0))$ 在点 $(0,0)$ 处（　）.
#choices[连续，偏导数存在][连续，偏导数不存在][不连续，偏导数存在][不连续，偏导数不存在]
#ezexam.solution(show-number: false)[
C. 沿 $y=x≠0$ 有 $f(x,x)=1/2$，故不连续；沿两坐标轴恒为0，故两个偏导数均存在且为0.
]
]

#ezexam.question(label: n => [1997 数一 3（3）])[
在某一人群中推广新技术是通过其中已掌握新技术的人进行的. 设该人群的总人数为 $N$，在 $t=0$ 时刻已掌握新技术的人数为 $x_0$，在任意时刻 $t$ 已掌握新技术的人数为 $x(t)$（将 $x(t)$ 视为连续可微变量），其变化率与已掌握新技术人数和未掌握新技术人数之积成正比，比例常数 $k>0$. 求 $x(t)$.
#ezexam.solution(show-number: false)[
依题意，$x'=k x(N-x)$，$x(0)=x_0$. 分离变量积分，得 $ln(x/(N-x))=k N t+C$. 代入初值得
$ x(t)=(N x_0 e^(k N t))/(N-x_0+x_0 e^(k N t)). $
该式也包含 $x_0=0$ 和 $x_0=N$ 时的常数解.
]
]

#ezexam.question(label: n => [1997 数一 4（2）])[
设函数 $f(u)$ 具有二阶连续导数，而 $z=f(e^x sin y)$ 满足方程 $(partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=e^(2x)z$. 求 $f(u)$.
#ezexam.solution(show-number: false)[
令 $u=e^x sin y$，链式法则给出
$ z_(x x)=f''(u)e^(2x)sin^2 y+f'(u)e^x sin y, $
$ z_(y y)=f''(u)e^(2x)cos^2 y-f'(u)e^x sin y. $
相加并代入方程得 $f''(u)-f(u)=0$，所以 $f(u)=C_1 e^u+C_2 e^(-u)$.
]
]

#ezexam.question(label: n => [1997 数三 4、数四 4])[
设 $u=f(x,y,z)$ 有连续偏导数，$y=y(x)$ 和 $z=z(x)$ 分别由方程 $e^(x y)-y=0$ 和 $e^z-x z=0$ 所确定. 求 $(dif u)/(dif x)$.
#ezexam.solution(show-number: false)[
隐式求导得 $y'=y^2/(1-x y)$、$z'=z/(x z-x)$. 由复合函数求导法则，
$ (dif u)/(dif x)=(partial f)/(partial x)+y^2/(1-x y)(partial f)/(partial y)+z/(x z-x)(partial f)/(partial z). $
]
]

#ezexam.question(label: n => [1998 数一 1（2）])[
设 $z=1/x f(x y)+y phi(x+y)$，$f,phi$ 具有二阶连续导数，则 $frac(partial^2 z,partial x partial y)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y f''(x y)+phi'(x+y)+y phi''(x+y)$.
]
]

#ezexam.question(label: n => [1998 数三 3、数四 4])[
设 $z=(x^2+y^2)e^(-arctan frac(y,x))$，求 $dif z$ 与 $frac(partial^2 z,partial x partial y)$.
#ezexam.solution(show-number: false)[
$ frac(partial z,partial x)&=2x e^(-arctan frac(y,x))-(x^2+y^2)e^(-arctan frac(y,x))(frac(1,1+frac(y^2,x^2)))(-frac(y,x^2)) \
&=(2x+y)e^(-arctan frac(y,x)), quad "（1分）" \
frac(partial z,partial y)&=2y e^(-arctan frac(y,x))-(x^2+y^2)e^(-arctan frac(y,x))(frac(1,1+frac(y^2,x^2)))frac(1,x) quad "（2分）" \
&=(2y-x)e^(-arctan frac(y,x)). $
所以
$ dif z=e^(-arctan frac(y,x))[(2x+y)dif x+(2y-x)dif y]. quad "（3分）" $
$ frac(partial^2 z,partial x partial y)&=e^(-arctan frac(y,x))-(2x+y)e^(-arctan frac(y,x))(frac(1,1+frac(y^2,x^2)))frac(1,x) \
&=frac(y^2-x y-x^2,x^2+y^2)e^(-arctan frac(y,x)). quad "（5分）" $
]
]

#ezexam.question(label: n => [2000 数一 4])[
设 $z=f(x y,frac(x,y))+g(frac(y,x))$，其中 $f$ 具有二阶连续偏导数，$g$ 具有二阶连续导数，求 $frac(partial^2 z,partial x partial y)$.
#ezexam.solution(show-number: false)[
$ frac(partial z,partial x)=y f'_1+frac(1,y)f'_2-frac(y,x^2)g', quad "（2分）" $
$ frac(partial^2 z,partial x partial y)&=f'_1+y(x f''_(11)-frac(x,y^2)f''_(12))-frac(1,y^2)f'_2+frac(1,y)(x f''_(21)-frac(x,y^2)f''_(22)) \
& quad -frac(1,x^2)g'-frac(y,x^3)g'' \
&=f'_1-frac(1,y^2)f'_2+x y f''_(11)-frac(x,y^3)f''_(22)-frac(1,x^2)g'-frac(y,x^3)g''. quad "（5分）" $
]
]

#ezexam.question(label: n => [2000 数一 6])[
设对于半空间 $x>0$ 内任意的光滑有向封闭曲面 $S$，都有
$ ∯_S x f(x)dif y dif z-x y f(x)dif z dif x-e^(2x)z dif x dif y=0, $
其中函数 $f(x)$ 在 $(0,+infinity)$ 内具有连续的一阶导数，且 $lim_(x->0^+) f(x)=1$. 求 $f(x)$.
#ezexam.solution(show-number: false)[
由题设和高斯公式得
$ 0&=∯_S x f(x)dif y dif z-x y f(x)dif z dif x-e^(2x)z dif x dif y \
&=plus.minus integral.triple_V (x f'(x)+f(x)-x f(x)-e^(2x))dif V, quad "（1分）" $
其中 $V$ 为 $S$ 围成的有界闭区域，当有向曲面 $S$ 的法向量指向外侧时，取“$+$”号，当有向曲面 $S$ 的法向量指向内侧时，取“$-$”号. 由 $S$ 的任意性，知
$ x f'(x)+f(x)-x f(x)-e^(2x)=0,quad x>0, quad "（2分）" $
即 $f'(x)+(frac(1,x)-1)f(x)=frac(1,x)e^(2x),quad x>0$. 按一阶线性非齐次微分方程通解公式，有
$ f(x)&=e^(integral(1-frac(1,x))dif x)[integral frac(1,x)e^(2x)dot e^(integral(frac(1,x)-1)dif x)dif x+C] \
&=frac(e^x,x)[integral frac(1,x)e^(2x)dot x e^(-x)dif x+C] \
&=frac(e^x,x)(e^x+C). quad "（5分）" $
由于 $lim_(x->0^+) f(x)=lim_(x->0^+)[frac(e^(2x)+C e^x,x)]=1$，故必有 $lim_(x->0^+)(e^(2x)+C e^x)=0$，即 $C+1=0$，从而 $C=-1$. 于是
$ f(x)=frac(e^x,x)(e^x-1). quad "（7分）" $
]
]

#ezexam.question(label: n => [2000 数三 1（1）])[
设 $z=f(x y,frac(x,y))+g(frac(y,x))$，其中 $f,g$ 均可微，则 $frac(partial z,partial x)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y f'_1+frac(1,y)f'_2-frac(y,x^2)g'$.
]
]

#ezexam.question(label: n => [2001 数一 4])[
设函数 $z=f(x,y)$ 在点 $(1,1)$ 处可微，且 $f(1,1)=1$，$frac(partial f,partial x)|_((1,1))=2$，$frac(partial f,partial y)|_((1,1))=3$，$phi(x)=f(x,f(x,x))$，求 $frac(dif,dif x)phi^3(x)|_(x=1)$.
#ezexam.solution(show-number: false)[
$ phi(1)=f(1,f(1,1))=f(1,1)=1, $
$ frac(dif,dif x)phi^3(x)|_(x=1)&=[3phi^2(x)frac(dif phi(x),dif x)]|_(x=1) \
&=3phi^2(x)[f'_1(x,f(x,x))+f'_2(x,f(x,x))(f'_1(x,x)+f'_2(x,x))]|_(x=1) \
&=3dot 1dot [2+3(2+3)]=51. $
]
]

#ezexam.question(label: n => [2001 数三 1（1）、数四 1（1）])[
设生产函数为 $Q=A L^alpha K^beta$，其中 $Q$ 是产出量，$L$ 是劳动投入量，$K$ 是资本投入量，而 $A,alpha,beta$ 均为大于零的参数，则当 $Q=1$ 时 $K$ 关于 $L$ 的弹性为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-alpha/beta$.
]
]

#ezexam.question(label: n => [2001 数三 2（2）、数四 2（2）])[
设 $g(x)=integral_0^x f(u) dif u$，其中
$ f(x)=cases(1/2 (x^2+1) & #text[若] 0<=x<1,1/3 (x-1) & #text[若] 1<=x<=2), $
则 $g(x)$ 在区间 $(0,2)$ 内（　）.
#choices[无界.][递减.][不连续.][连续.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2001 数三 3、数四 3])[
设 $u=f(x,y,z)$ 有连续的一阶偏导数，又函数 $y=y(x)$ 及 $z=z(x)$ 分别由下列两式确定：
$ e^(x y)-x y=2 quad #text[和] quad e^x=integral_0^(x-z) (sin t)/t dif t, $
求 $(dif u)/(dif x)$.
#ezexam.solution(show-number: false)[
*解*
$ (dif u)/(dif x)=(partial f)/(partial x)+(partial f)/(partial y)(dif y)/(dif x)+(partial f)/(partial z)(dif z)/(dif x). quad (*) $
由 $e^(x y)-x y=2$ 两边对 $x$ 求导，得
$ e^(x y)(y+x (dif y)/(dif x))-(y+x (dif y)/(dif x))=0, $
即 $(dif y)/(dif x)=-y/x$. 又由 $e^x=integral_0^(x-z) (sin t)/t dif t$ 两边对 $x$ 求导，得
$ e^x=(sin(x-z))/(x-z)dot (1-(dif z)/(dif x)), $
即 $(dif z)/(dif x)=1-(e^x (x-z))/(sin(x-z))$；将其代入（\*）式，得
$ (dif u)/(dif x)=(partial f)/(partial x)-y/x (partial f)/(partial y)+[1-(e^x (x-z))/(sin(x-z))](partial f)/(partial z). $
]
]

#ezexam.question(label: n => [2001 数四 1（2）])[
设 $z=e^(-x)-f(x-2y)$，且当 $y=0$ 时，$z=x^2$，则 $(partial z)/(partial x)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2(x-2y)-e^(-x)+e^(2y-x)$.
]
]

#ezexam.question(label: n => [2001 数四 8])[
设函数 $f(x)$ 在 $(0,+infinity)$ 内连续，$f(1)=5/2$，且对所有 $x,t in (0,+infinity)$，满足条件
$ integral_1^(x t) f(u) dif u=t integral_1^x f(u) dif u+x integral_1^t f(u) dif u, $
求 $f(x)$.
#ezexam.solution(show-number: false)[
*解* 由题意可知，等式的每一项都是 $x$ 的可导函数. 于是等式两边对 $x$ 求导，得
$ t f(x t)=t f(x)+integral_1^t f(u) dif u. quad (1) $
在（1）式中，令 $x=1$，由 $f(1)=5/2$，得
$ t f(t)=5/2 t+integral_1^t f(u) dif u, quad (2) $
则 $f(t)$ 是 $(0,+infinity)$ 内的可导函数.（2）式两边对 $t$ 求导，得
$ f(t)+t f'(t)=5/2+f(t), $
即 $f'(t)=5/(2t)$. 上式两边求积分，得 $f(t)=5/2 ln t+c$. 由 $f(1)=5/2$，得 $c=5/2$. 故 $f(x)=5/2(ln x+1)$.
]
]

#ezexam.question(label: n => [2002 数一 2（1）])[
考虑二元函数 $f(x,y)$ 的下面4条性质：

① $f(x,y)$ 在点 $(x_0,y_0)$ 处连续，

② $f(x,y)$ 在点 $(x_0,y_0)$ 处的两个偏导数连续，

③ $f(x,y)$ 在点 $(x_0,y_0)$ 处可微，

④ $f(x,y)$ 在点 $(x_0,y_0)$ 处的两个偏导数存在. 若用“$P => Q$”表示可由性质 $P$ 推出性质 $Q$，则有（　）.
#choices[②$=>$③$=>$①.][③$=>$②$=>$①.][③$=>$④$=>$①.][③$=>$①$=>$④.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2003 数三 2（2）])[
设可微函数 $f(x,y)$ 在点 $(x_0,y_0)$ 取得极小值，则下列结论正确的是（　）.
#choices[$f(x_0,y)$ 在 $y=y_0$ 处的导数等于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数大于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数小于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数不存在.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2003 数三 4、数四 4])[
设 $f(u,v)$ 具有二阶连续偏导数，且满足 $(partial^2 f)/(partial u^2)+(partial^2 f)/(partial v^2)=1$，又 $g(x,y)=f[x y,1/2(x^2-y^2)]$，求 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial y^2)$.
#ezexam.solution(show-number: false)[
解
$ (partial g)/(partial x)=y (partial f)/(partial u)+x (partial f)/(partial v), \
(partial g)/(partial y)=x (partial f)/(partial u)-y (partial f)/(partial v). $
故
$ (partial^2 g)/(partial x^2)=y^2 (partial^2 f)/(partial u^2)+2x y (partial^2 f)/(partial u partial v)+x^2 (partial^2 f)/(partial v^2)+(partial f)/(partial v), \
(partial^2 g)/(partial y^2)=x^2 (partial^2 f)/(partial u^2)-2x y (partial^2 f)/(partial u partial v)+y^2 (partial^2 f)/(partial v^2)-(partial f)/(partial v). $
所以
$ (partial^2 g)/(partial x^2)+(partial^2 g)/(partial y^2)&=(x^2+y^2)(partial^2 f)/(partial u^2)+(x^2+y^2)(partial^2 f)/(partial v^2) \
&=x^2+y^2. $
]
]

#ezexam.question(label: n => [2003 数二 4])[
设函数 $y=y(x)$ 由参数方程
$ cases(x=1+2t^2,y=integral_1^(1+2 ln t) e^u/u dif u) quad (t>1) $
所确定，求 $lr((dif^2 y)/(dif x^2))|_(x=9)$.
#ezexam.solution(show-number: false)[
解 因为
$ (dif y)/(dif t)=e^(1+2 ln t)/(1+2 ln t) dot 2/t=(2e t)/(1+2 ln t), quad (dif x)/(dif t)=4t, $
所以
$ (dif y)/(dif x)=((2e t)/(1+2 ln t))/(4t)=e/(2(1+2 ln t)), $
$ (dif^2 y)/(dif x^2)&=dif/(dif t)((dif y)/(dif x)) dot 1/((dif x)/(dif t)) \
&=e/2 dot (-1)/(1+2 ln t)^2 dot 2/t dot 1/(4t)=-e/(4t^2 (1+2 ln t)^2). $
当 $x=9$ 时，$t=2$，故
$ lr((dif^2 y)/(dif x^2))|_(x=9)=-e/(16(1+2 ln 2)^2). $
]
]

#ezexam.question(label: n => [2003 数四 2（3）])[
设可微函数 $f(x,y)$ 在点 $(x_0,y_0)$ 取得极小值，则下列结论正确的是（　）.
#choices[$f(x_0,y)$ 在 $y=y_0$ 处的导数大于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数等于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数小于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数不存在.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2004 数三 2])[
函数 $f(u,v)$ 由关系式 $f[x g(y),y]=x+g(y)$ 确定，其中函数 $g(y)$ 可微，且 $g(y)!=0$，则 $(partial^2 f)/(partial u partial v)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-(g'(v))/([g(v)]^2)$.
]
]

#ezexam.question(label: n => [2004 数二 21])[
设 $z=f(x^2-y^2,e^(x y))$，其中 $f$ 具有连续二阶偏导数，求 $(partial z)/(partial x),(partial z)/(partial y),(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
解
$ (partial z)/(partial x)&=2x f'_1+y e^(x y)f'_2, \
(partial z)/(partial y)&=-2y f'_1+x e^(x y)f'_2, \
(partial^2 z)/(partial x partial y)&=2x[f''_(11)dot(-2y)+f''_(12)dot x e^(x y)]+e^(x y)f'_2+x y e^(x y)f'_2 \
&quad+y e^(x y)[f''_(21)dot(-2y)+f''_(22)dot x e^(x y)] \
&=-4x y f''_(11)+2(x^2-y^2)e^(x y)f''_(12)+x y e^(2x y)f''_(22)+e^(x y)(1+x y)f'_2. $
]
]

#ezexam.question(label: n => [2005 数一 3])[
设函数 $u(x,y,z)=1+x^2/6+y^2/12+z^2/18$，单位向量 $bold(n)=1/sqrt(3){1,1,1}$，则 $lr((partial u)/(partial bold(n)))|_((1,2,3))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(3)/3$.
]
]

#ezexam.question(label: n => [2005 数一 9、数二 11])[
设函数 $u(x,y)=phi(x+y)+phi(x-y)+integral_(x-y)^(x+y)psi(t)dif t$，其中函数 $phi$ 具有二阶导数，$psi$ 具有一阶导数，则必有
#choices([$(partial^2 u)/(partial x^2)=-(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x^2)=(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x partial y)=(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x partial y)=(partial^2 u)/(partial x^2)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数三 3、数四 3])[
设二元函数 $z=x e^(x+y)+(x+1)ln(1+y)$，则 $dif z|_((1,0))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2e dif x+(e+2)dif y$.
]
]

#ezexam.question(label: n => [2005 数三 16、数四 16])[
设 $f(u)$ 具有二阶连续导数，且 $g(x,y)=f(y/x)+y f(x/y)$，求 $x^2(partial^2 g)/(partial x^2)-y^2(partial^2 g)/(partial y^2)$.
#ezexam.solution(show-number: false)[
由已知条件可得
$ (partial g)/(partial x)=-y/x^2 f'(y/x)+f'(x/y), $
$ (partial^2 g)/(partial x^2)=(2y)/x^3 f'(y/x)+y^2/x^4 f''(y/x)+1/y f''(x/y), $
$ (partial g)/(partial y)=1/x f'(y/x)+f(x/y)-x/y f'(x/y), $
$ (partial^2 g)/(partial y^2)=1/x^2 f''(y/x)-x/y^2 f'(x/y)+x/y^2 f'(x/y)+x^2/y^3 f''(x/y) \
=1/x^2 f''(y/x)+x^2/y^3 f''(x/y), $
所以
$ x^2(partial^2 g)/(partial x^2)-y^2(partial^2 g)/(partial y^2) \
=(2y)/x f'(y/x)+y^2/x^2 f''(y/x)+x^2/y f''(x/y)-y^2/x^2 f''(y/x)-x^2/y f''(x/y) \
=(2y)/x f'(y/x). $
]
]

#ezexam.question(label: n => [2006 数一 18、数二 20])[
设函数 $f(u)$ 在 $(0,+infinity)$ 内具有二阶导数，且 $z=f(sqrt(x^2+y^2))$ 满足等式 $(partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=0$.

（Ⅰ）验证 $f''(u)+f'(u)/u=0$；

（Ⅱ）若 $f(1)=0,f'(1)=1$，求函数 $f(u)$ 的表达式.
#ezexam.solution(show-number: false)[
（Ⅰ）由 $z=f(u),u=sqrt(x^2+y^2)$，得
$ (partial z)/(partial x)=f' dot x/sqrt(x^2+y^2), $
$ (partial^2 z)/(partial x^2)=f'' dot x^2/(x^2+y^2)+f' dot y^2/(x^2+y^2)^(3/2), $
$ (partial z)/(partial y)=f' dot y/sqrt(x^2+y^2), $
$ (partial^2 z)/(partial y^2)=f'' dot y^2/(x^2+y^2)+f' dot x^2/(x^2+y^2)^(3/2). $
所以根据题设条件可得 $f''+1/sqrt(x^2+y^2) dot f'=0$，即 $f''(u)+f'(u)/u=0$.

（Ⅱ）由（Ⅰ）及 $f'(1)=1$，得 $f'(u)=1/u$，所以 $f(u)=ln u+C$. 由 $f(1)=0$，得 $C=0$，因此 $f(u)=ln u$.
]
]

#ezexam.question(label: n => [2006 数三 3、数四 3])[
设函数 $f(u)$ 可微，且 $f'(0)=1/2$，则 $z=f(4x^2-y^2)$ 在点 $(1,2)$ 处的全微分 $dif z|_((1,2))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$4dif x-2dif y$.
]
]

#ezexam.question(label: n => [2007 数一 6])[
设曲线 $L:f(x,y)=1$（$f(x,y)$ 具有一阶连续偏导数）过第二象限内的点 $M$ 和第四象限内的点 $N$，$Gamma$ 为 $L$ 上从点 $M$ 到点 $N$ 的一段弧，则下列积分小于零的是
#choices([$integral_Gamma f(x,y)dif x$.],[$integral_Gamma f(x,y)dif y$.],[$integral_Gamma f(x,y)dif s$.],[$integral_Gamma f'_x(x,y)dif x+f'_y(x,y)dif y$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2007 数一 12])[
设 $f(u,v)$ 为二元可微函数，$z=f(x^y,y^x)$，则 $(partial z)/(partial x)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y x^(y-1)f'_1+y^x ln y f'_2$.
]
]

#ezexam.question(label: n => [2007 数二 15、数三 13、数四 13])[
设 $f(u,v)$ 是二元可微函数，$z=f(y/x,x/y)$，则 $x(partial z)/(partial x)-y(partial z)/(partial y)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2(-y/x f'_1+x/y f'_2)$.
]
]

#ezexam.question(label: n => [2008 数一 17])[
已知曲线 $C: cases(x^2+y^2-2z^2=0, x+y+3z=5)$，求 $C$ 上距离 $x O y$ 面最远的点和最近的点.
#ezexam.solution(show-number: false)[
解　点 $(x,y,z)$ 到 $x O y$ 面的距离为 $abs(z)$，故求 $C$ 上距离 $x O y$ 面最远点和最近点的坐标，等价于求函数 $H=z^2$ 在条件 $x^2+y^2-2z^2=0$ 与 $x+y+3z=5$ 下的最大值点和最小值点. 令 $L(x,y,z,lambda,mu)=z^2+lambda(x^2+y^2-2z^2)+mu(x+y+3z-5)$. 由
$ cases(L'_x=2lambda x+mu=0, L'_y=2lambda y+mu=0, L'_z=2z-4lambda z+3mu=0, x^2+y^2-2z^2=0, x+y+3z=5) $
得 $x=y$，从而
$ cases(2x^2-2z^2=0, 2x+3z=5), $
解得
$ cases(x=-5,y=-5,z=5), quad "或" quad cases(x=1,y=1,z=1). $
根据几何意义，曲线 $C$ 上存在距离 $x O y$ 面最远的点和最近的点，故所求点依次为 $(-5,-5,5)$ 和 $(1,1,1)$.
]
]

#ezexam.question(label: n => [2008 数二 13])[
设 $z=(y/x)^(x/y)$，则 $lr.|(partial z)/(partial x)|_((1,2))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$sqrt(2)/2 (ln 2-1)$.
]
]

#ezexam.question(label: n => [2008 数二 16])[
设函数 $y=y(x)$ 由参数方程 $cases(x=x(t),y=integral_0^(t^2) ln(1+u)dif u)$ 确定，其中 $x(t)$ 是初值问题 $cases((dif x)/(dif t)-2t e^(-x)=0,lr.|x|_(t=0)=0)$ 的解. 求 $(dif^2 y)/(dif x^2)$.
#ezexam.solution(show-number: false)[
解　由 $(dif x)/(dif t)-2t e^(-x)=0$ 得 $e^x dif x=2t dif t$，积分并由条件 $lr.|x|_(t=0)=0$，得 $e^x=1+t^2$，即 $x=ln(1+t^2)$.
$ (dif y)/(dif x)=((dif y)/(dif t))/((dif x)/(dif t))=(ln(1+t^2)dot 2t)/(2t/(1+t^2))=(1+t^2)ln(1+t^2), $
$ (dif^2 y)/(dif x^2)=dif/(dif x)((dif y)/(dif x))=(dif/(dif t)[(1+t^2)ln(1+t^2)])/((dif x)/(dif t)) \
=(2t ln(1+t^2)+2t)/(2t/(1+t^2))=(1+t^2)[ln(1+t^2)+1]. $
]
]

#ezexam.question(label: n => [2009 数一 9])[
设函数 $f(u,v)$ 具有二阶连续偏导数，$z=f(x,x y)$，则 $(partial^2 z)/(partial x partial y)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x f''_(12)+f'_2+x y f''_(22)$.
]
]

#ezexam.question(label: n => [2009 数三 10])[
设 $z=(x+e^y)^x$，则 $(partial z)/(partial x)|_((1,0))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1+2ln 2$.
]
]

#ezexam.question(label: n => [2009 数二 17])[
设 $z=f(x+y,x-y,x y)$，其中 $f$ 具有二阶连续偏导数，求 $dif z$ 与 $(partial^2 z)/(partial x partial y)$.
#ezexam.solution(show-number: false)[
解　由于 $(partial z)/(partial x)=f'_1+f'_2+y f'_3$，$(partial z)/(partial y)=f'_1-f'_2+x f'_3$，所以
$ dif z=(partial z)/(partial x)dif x+(partial z)/(partial y)dif y \
=(f'_1+f'_2+y f'_3)dif x+(f'_1-f'_2+x f'_3)dif y, $
$ (partial^2 z)/(partial x partial y)=f''_(11)-f''_(12)+x f''_(13)+f''_(21)-f''_(22)+x f''_(23) \
+f'_3+y(f''_(31)-f''_(32)+x f''_(33)) \
=f''_(11)+(x+y)f''_(13)-f''_(22)+(x-y)f''_(23)+x y f''_(33)+f'_3. $
]
]

#ezexam.question(label: n => [2010 数一 9])[
设 $cases(x=e^(-t),y=integral_0^t ln(1+u^2)dif u)$，则 $(dif^2 y)/(dif x^2)|_(t=0)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.
]
]

#ezexam.question(label: n => [2010 数二 19])[
设函数 $u=f(x,y)$ 具有二阶连续偏导数，且满足等式 $4(partial^2 u)/(partial x^2)+12(partial^2 u)/(partial x partial y)+5(partial^2 u)/(partial y^2)=0$. 确定 $a,b$ 的值，使等式在变换 $xi=x+a y,eta=x+b y$ 下简化为 $(partial^2 u)/(partial xi partial eta)=0$.
#ezexam.solution(show-number: false)[
解
$ (partial u)/(partial x)=(partial u)/(partial xi)+(partial u)/(partial eta), $
$ (partial^2 u)/(partial x^2)=(partial^2 u)/(partial xi^2)+2(partial^2 u)/(partial xi partial eta)+(partial^2 u)/(partial eta^2), $
$ (partial u)/(partial y)=a(partial u)/(partial xi)+b(partial u)/(partial eta), $
$ (partial^2 u)/(partial y^2)=a^2(partial^2 u)/(partial xi^2)+2a b(partial^2 u)/(partial xi partial eta)+b^2(partial^2 u)/(partial eta^2), $
$ (partial^2 u)/(partial x partial y)=a(partial^2 u)/(partial xi^2)+(a+b)(partial^2 u)/(partial xi partial eta)+b(partial^2 u)/(partial eta^2). $
将以上各式代入原等式，得
$ (5a^2+12a+4)(partial^2 u)/(partial xi^2)+[10a b+12(a+b)+8](partial^2 u)/(partial xi partial eta) \
+(5b^2+12b+4)(partial^2 u)/(partial eta^2)=0. $
由题意，令 $cases(5a^2+12a+4=0,5b^2+12b+4=0)$，解得
$ cases(a=-2,b=-2/5),quad cases(a=-2/5,b=-2),quad cases(a=-2,b=-2),quad cases(a=-2/5,b=-2/5). $
由 $10a b+12(a+b)+8!=0$，舍去 $cases(a=-2,b=-2),cases(a=-2/5,b=-2/5)$，故 $a=-2,b=-2/5$ 或 $a=-2/5,b=-2$.
]
]

#ezexam.question(label: n => [2011 数一 11])[
设函数 $F(x,y)=integral_0^(x y)(sin t)/(1+t^2)dif t$，则 $((partial^2 F)/(partial x^2))|_((x=0,y=2))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
4.
]
]

#ezexam.question(label: n => [2011 数一 16、数二 17])[
设函数 $z=f(x y,y g(x))$，其中函数 $f$ 具有二阶连续偏导数，函数 $g(x)$ 可导，且在 $x=1$ 处取得极值 $g(1)=1$. 求 $((partial^2 z)/(partial x partial y))|_((x=1,y=1))$.
#ezexam.solution(show-number: false)[
解　由题意 $g'(1)=0$. 因为
$ (partial z)/(partial x)=y f'_1+y g'(x)f'_2, $
$ (partial^2 z)/(partial x partial y)=f'_1+y[x f''_(11)+g(x)f''_(12)]+g'(x)f'_2+y g'(x)[x f''_(21)+g(x)f''_(22)], $
所以
$ ((partial^2 z)/(partial x partial y))|_((x=1,y=1))=f'_1(1,1)+f''_(11)(1,1)+f''_(12)(1,1). $
]
]

#ezexam.question(label: n => [2011 数三 10])[
设函数 $z=(1+x/y)^(x/y)$，则 $dif z|_((1,1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(1+2ln 2)(dif x-dif y)$.
]
]

#ezexam.question(label: n => [2012 数二 5])[
设函数 $f(x,y)$ 可微，且对任意 $x,y$ 都有 $(partial f(x,y))/(partial x)>0,(partial f(x,y))/(partial y)<0$，则使不等式 $f(x_1,y_1)<f(x_2,y_2)$ 成立的一个充分条件是
#choices([$x_1>x_2,y_1<y_2$.],[$x_1>x_2,y_1>y_2$.],[$x_1<x_2,y_1<y_2$.],[$x_1<x_2,y_1>y_2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数二 11])[
设 $z=f(ln x+1/y)$，其中函数 $f(u)$ 可微，则 $x(partial z)/(partial x)+y^2(partial z)/(partial y)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
0.
]
]

#ezexam.question(label: n => [2013 数二 5])[
设 $z=y/x f(x y)$，其中函数 $f$ 可微，则 $x/y (partial z)/(partial x)+(partial z)/(partial y)=$
#choices([$2y f'(x y)$.],[$-2y f'(x y)$.],[$2/x f(x y)$.],[$-2/x f(x y)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2013 数二 19])[
求曲线 $x^3-x y+y^3=1 (x>=0,y>=0)$ 上的点到坐标原点的最长距离与最短距离.
#ezexam.solution(show-number: false)[
设 $(x,y)$ 为曲线上的点，目标函数为 $f(x,y)=x^2+y^2$. 构造拉格朗日函数
$ L(x,y,lambda)=x^2+y^2+lambda(x^3-x y+y^3-1). $
令
$ (partial L)/(partial x)=2x+(3x^2-y)lambda=0, quad "①" $
$ (partial L)/(partial y)=2y+(3y^2-x)lambda=0, quad "②" $
$ (partial L)/(partial lambda)=x^3-x y+y^3-1=0. quad "③" $
当 $x>0,y>0$ 时，由①、②得
$ x/y=(3x^2-y)/(3y^2-x), $
即 $3x y(y-x)=(x+y)(x-y)$，得 $y=x$ 或 $3x y=-(x+y)$（由于 $x>0,y>0$，舍去）. 将 $y=x$ 代入③得 $2x^3-x^2-1=0$，即 $(2x^2+x+1)(x-1)=0$，所以 $(1,1)$ 为唯一可能的极值点，此时 $sqrt(x^2+y^2)=sqrt(2)$. 当 $x=0,y=1$ 或 $x=1,y=0$ 时，$sqrt(x^2+y^2)=1$. 故所求最长距离为 $sqrt(2)$，最短距离为1.
]
]

#ezexam.question(label: n => [2014 数一 17、数二 18])[
设函数 $f(u)$ 具有2阶连续导数，$z=f(e^x cos y)$ 满足
$ (partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=(4z+e^x cos y)e^(2x). $
若 $f(0)=0,f'(0)=0$，求 $f(u)$ 的表达式.
#ezexam.solution(show-number: false)[
因为
$ (partial z)/(partial x)=f'(e^x cos y)e^x cos y, $
$ (partial^2 z)/(partial x^2)=f''(e^x cos y)e^(2x)cos^2 y+f'(e^x cos y)e^x cos y, $
$ (partial z)/(partial y)=-f'(e^x cos y)e^x sin y, $
$ (partial^2 z)/(partial y^2)=f''(e^x cos y)e^(2x)sin^2 y-f'(e^x cos y)e^x cos y, $
所以所给方程化为
$ f''(e^x cos y)e^(2x)=[4f(e^x cos y)+e^x cos y]e^(2x). $
从而函数 $f(u)$ 满足方程 $f''(u)=4f(u)+u$. 对应的齐次方程通解为 $f(u)=C_1 e^(2u)+C_2 e^(-2u)$，非齐次方程的一个特解为 $-u/4$，故通解为
$ f(u)=C_1 e^(2u)+C_2 e^(-2u)-u/4. $
由 $f(0)=0,f'(0)=0$ 得 $cases(C_1+C_2=0,2C_1-2C_2-1/4=0)$，解得 $C_1=1/16,C_2=-1/16$. 故
$ f(u)=1/16(e^(2u)-e^(-2u)-4u). $
]
]

#ezexam.question(label: n => [2014 数三 17])[
设函数 $f(u)$ 具有连续导数，且 $z=f(e^x cos y)$ 满足
$ cos y (partial z)/(partial x)-sin y (partial z)/(partial y)=(4z+e^x cos y)e^x. $
若 $f(0)=0$，求 $f(u)$ 的表达式.
#ezexam.solution(show-number: false)[
因为 $(partial z)/(partial x)=f'(e^x cos y)e^x cos y,(partial z)/(partial y)=-f'(e^x cos y)e^x sin y$，所以所给方程化为
$ f'(e^x cos y)e^x=[4f(e^x cos y)+e^x cos y]e^x, $
即函数 $f(u)$ 满足方程 $f'(u)-4f(u)=u$. 该方程的通解为 $f(u)=C e^(4u)-u/4-1/16$. 又 $f(0)=0$，得 $C=1/16$. 故 $f(u)=1/16(e^(4u)-4u-1)$.
]
]

#ezexam.question(label: n => [2014 数二 21])[
已知函数 $f(x,y)$ 满足 $(partial f)/(partial y)=2(y+1)$，且 $f(y,y)=(y+1)^2-(2-y)ln y$，求曲线 $f(x,y)=0$ 所围图形绕直线 $y=-1$ 旋转所成旋转体的体积.
#ezexam.solution(show-number: false)[
由 $(partial f)/(partial y)=2(y+1)$ 得 $f(x,y)=(y+1)^2+g(x)$. 又 $f(y,y)=(y+1)^2-(2-y)ln y$，得 $g(y)=-(2-y)ln y$，因此
$ f(x,y)=(y+1)^2-(2-x)ln x. $
于是，曲线 $f(x,y)=0$ 的方程为 $(y+1)^2=(2-x)ln x (1<=x<=2)$. 其所围图形绕直线 $y=-1$ 旋转所成旋转体的体积
$ V&=pi integral_1^2(y+1)^2 dif x=pi integral_1^2(2-x)ln x dif x \
&=pi[-1/2(2-x)^2 ln x+1/4 x^2-2x+2ln x]_1^2 \
&=(2ln 2-5/4)pi. $
]
]

#ezexam.question(label: n => [2015 数二 5])[
设函数 $f(u,v)$ 满足 $f(x+y,y/x)=x^2-y^2$，则 $(partial f)/(partial u)|_(u=1,v=1)$ 与 $(partial f)/(partial v)|_(u=1,v=1)$ 依次是
#choices([$1/2,0$.], [$0,1/2$.], [$-1/2,0$.], [$0,-1/2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2016 数二 6、数三 2])[
已知函数 $f(x,y)=e^x/(x-y)$，则（　）.
#choices([$f_x'-f_y'=0$],[$f_x'+f_y'=0$],[$f_x'-f_y'=f$],[$f_x'+f_y'=f$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2017 数一 15、数二 16])[
设函数 $f(u,v)$ 具有2阶连续偏导数，$y=f(e^x,cos x)$，求 $(dif y)/(dif x)|_(x=0)$，$(dif^2 y)/(dif x^2)|_(x=0)$.
#ezexam.solution(show-number: false)[
解　因为 $y=f(e^x,cos x)$，所以
$ (dif y)/(dif x)&=(partial f(u,v))/(partial u)e^x-(partial f(u,v))/(partial v)sin x, \
(dif^2 y)/(dif x^2)&=(partial f(u,v))/(partial u)e^x+((partial^2 f(u,v))/(partial u^2)e^x-(partial^2 f(u,v))/(partial u partial v)sin x)e^x \
&quad -(partial f(u,v))/(partial v)cos x-((partial^2 f(u,v))/(partial u partial v)e^x-(partial^2 f(u,v))/(partial v^2)sin x)sin x. $
当 $x=0$ 时，$u=e^0=1$，$v=cos 0=1$，所以
$ (dif y)/(dif x)|_(x=0)&=(partial f(1,1))/(partial u), \
(dif^2 y)/(dif x^2)|_(x=0)&=(partial f(1,1))/(partial u)+(partial^2 f(1,1))/(partial u^2)-(partial f(1,1))/(partial v). $
]
]

#ezexam.question(label: n => [2017 数二 12、数三 12])[
设函数 $f(x,y)$ 具有一阶连续偏导数，且 $dif f(x,y)=y e^y dif x+x(1+y)e^y dif y$，$f(0,0)=0$，则 $f(x,y)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x y e^y$.
]
]

#ezexam.question(label: n => [2017 数二 5])[
设 $f(x,y)$ 具有一阶偏导数，且对任意的 $(x,y)$ 都有 $(partial f(x,y))/(partial x)>0$，$(partial f(x,y))/(partial y)<0$，则（　）.
#choices([$f(0,0)>f(1,1)$],[$f(0,0)<f(1,1)$],[$f(0,1)>f(1,0)$],[$f(0,1)<f(1,0)$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数一 9])[
设函数 $f(u)$ 可导，$z=f(sin y-sin x)+x y$，则 $1/(cos x) dot (partial z)/(partial x)+1/(cos y) dot (partial z)/(partial y)=$#fillin[].
#ezexam.solution(show-number: false)[
$y/(cos x)+x/(cos y)$.
]
]

#ezexam.question(label: n => [2019 数三 16])[
设函数 $f(u,v)$ 具有二阶连续偏导数，函数 $g(x,y)=x y-f(x+y,x-y)$，求 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial x partial y)+(partial^2 g)/(partial y^2)$.
#ezexam.solution(show-number: false)[
由复合函数求导，
$ g_x=y-f_u(x+y,x-y)-f_v(x+y,x-y), $
$ g_y=x-f_u(x+y,x-y)+f_v(x+y,x-y), $
$ g_(x x)=-f_(u u)-2f_(u v)-f_(v v), quad g_(x y)=1-f_(u u)+f_(v v), $
$ g_(y y)=-f_(u u)+2f_(u v)-f_(v v). $
上式的偏导数均在 $(x+y,x-y)$ 处取值，故所求为 $1-3f_(u u)(x+y,x-y)-f_(v v)(x+y,x-y)$.
]
]

#ezexam.question(label: n => [2019 数二 11])[
设函数 $f(u)$ 可导，$z=y f(y^2/x)$，则 $2x(partial z)/(partial x)+y(partial z)/(partial y)=$#fillin[].
#ezexam.solution(show-number: false)[
$y f(y^2/x)$.
]
]

#ezexam.question(label: n => [2019 数二 20])[
已知函数 $u(x,y)$ 满足 $2(partial^2 u)/(partial x^2)-2(partial^2 u)/(partial y^2)+3(partial u)/(partial x)+3(partial u)/(partial y)=0$，求 $a,b$ 的值，使在变换 $u(x,y)=v(x,y)e^(a x+b y)$ 之下，上述等式可化为函数 $v(x,y)$ 的不含一阶偏导数的等式.
#ezexam.solution(show-number: false)[
由乘积求导，
$ u_x=e^(a x+b y)(v_x+a v), quad u_(x x)=e^(a x+b y)(v_(x x)+2a v_x+a^2 v), $
$ u_y=e^(a x+b y)(v_y+b v), quad u_(y y)=e^(a x+b y)(v_(y y)+2b v_y+b^2 v). $
代入原方程并整理得
$ 2v_(x x)-2v_(y y)+(4a+3)v_x+(3-4b)v_y+(2a^2-2b^2+3a+3b)v=0. $
令 $4a+3=0,3-4b=0$，解得 $a=-3/4,b=3/4$. 此时方程化为 $v_(x x)-v_(y y)=0$.
]
]

#ezexam.question(label: n => [2020 数一 12])[
设函数 $f(x,y)=integral_0^(x y)e^(x t^2)dif t$，则 $(partial^2 f)/(partial x partial y)|_((1,1))=$#fillin[].
#ezexam.solution(show-number: false)[
$4e$.
]
]

#ezexam.question(label: n => [2020 数二 11、数三 9])[
设 $z=arctan[x y+sin(x+y)]$，则 $dif z|_((0,pi))=$#fillin[].
#ezexam.solution(show-number: false)[
$(pi-1)dif x-dif y$.
]
]

#ezexam.question(label: n => [2021 数一 2、数二 6、数三 4])[
设函数 $f(x,y)$ 可微，且 $f(x+1,e^x)=x(x+1)^2$，$f(x,x^2)=2x^2 ln x$，则 $dif f(1,1)=$（　）.
#choices([$dif x+dif y$.],[$dif x-dif y$.],[$dif y$.],[$-dif y$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数一 2])[
设函数 $z=x y f(y/x)$，其中 $f(u)$ 可导. 若 $x(partial z)/(partial x)+y(partial z)/(partial y)=y^2(ln y-ln x)$，则（　）.
#choices([$f(1)=1/2,f'(1)=0$.],[$f(1)=0,f'(1)=1/2$.],[$f(1)=1/2,f'(1)=1$.],[$f(1)=0,f'(1)=1$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数三 1])[
已知函数 $f(x,y)=ln(y+abs(x sin y))$，则（　）.
#choices([$f_x(0,1)$ 不存在，$f_y(0,1)$ 存在.],[$f_x(0,1)$ 存在，$f_y(0,1)$ 不存在.],[$f_x(0,1),f_y(0,1)$ 均存在.],[$f_x(0,1),f_y(0,1)$ 均不存在.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2023 数三 12])[
已知函数 $f(x,y)$ 满足 $dif f(x,y)=(x dif y-y dif x)/(x^2+y^2)$，$f(1,1)=pi/4$，则 $f(sqrt(3),3)=$#fillin[].
#ezexam.solution(show-number: false)[
$pi/3$. 分析　本题考查全微分公式、全微分与偏导数的关系，以及基本积分方法. 解法1　由题设得 $f_x=-y/(x^2+y^2)$，$f_y=x/(x^2+y^2)$. 对 $x$ 积分得 $f=-arctan(x/y)+g(y)$，再由第二式得 $g'(y)=0$. 由 $f(1,1)=pi/4$ 知 $C=pi/2$，所以 $f(sqrt(3),3)=-pi/6+pi/2=pi/3$. 解法2　
$ dif f=(x dif y-y dif x)/(x^2+y^2)=1/(1+y^2/x^2)dif(y/x)=dif(arctan(y/x)). $
所以 $f=arctan(y/x)+C$，由已知得 $C=0$，故 $f(sqrt(3),3)=arctan sqrt(3)=pi/3$. 典型错误　不熟悉反三角函数求导、积分及特殊角的三角函数值；把两个偏导数的表达式搞错.
]
]

#ezexam.question(label: n => [2024 数一 12])[
设函数 $f(u,v)$ 具有2阶连续偏导数，且 $dif f|_((1,1))=3 dif u+4 dif v$. 令 $y=f(cos x,1+x^2)$，则 $(dif^2 y)/(dif x^2)|_(x=0)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$5$.
]
]

#ezexam.question(label: n => [2024 数二 5])[
已知函数 $f(x,y)=cases((x^2+y^2) dot sin(1/(x y))&x y!=0,0&x y=0)$，则在点 $(0,0)$ 处（　）.
#choices([$(partial f(x,y))/(partial x)$ 连续，$f(x,y)$ 可微.],[$(partial f(x,y))/(partial x)$ 连续，$f(x,y)$ 不可微.],[$(partial f(x,y))/(partial x)$ 不连续，$f(x,y)$ 可微.],[$(partial f(x,y))/(partial x)$ 不连续，$f(x,y)$ 不可微.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2024 数二 20])[
已知函数 $f(u,v)$ 具有2阶连续偏导数，且函数 $g(x,y)=f(2x+y,3x-y)$ 满足 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial x partial y)-6(partial^2 g)/(partial y^2)=1$.

（1）求 $(partial^2 f)/(partial u partial v)$；

（2）若 $(partial f(u,0))/(partial u)=u e^(-u)$，$f(0,v)=1/50 v^2-1$，求 $f(u,v)$ 的表达式.
#ezexam.solution(show-number: false)[
解　（1）由已知可得，$f(u,v)=g(1/5 u+1/5 v,3/5 u-2/5 v)$. 从而
$ (partial f)/(partial u)=(partial g)/(partial x) dot (partial x)/(partial u)+(partial g)/(partial y) dot (partial y)/(partial u)=1/5 (partial g)/(partial x)+3/5 (partial g)/(partial y)， $
所以
$ (partial^2 f)/(partial u partial v)=1/5 (partial^2 g)/(partial x^2)(partial x)/(partial v)+1/5 (partial^2 g)/(partial x partial y)(partial y)/(partial v)+3/5 (partial^2 g)/(partial y partial x)(partial x)/(partial v)+3/5 (partial^2 g)/(partial y^2)(partial y)/(partial v) $
$ =1/25((partial^2 g)/(partial x^2)+(partial^2 g)/(partial x partial y)-6(partial^2 g)/(partial y^2))=1/25. $

（2）由（1）知，$f(u,v)=1/25 u v+h_1(u)+h_2(v)$. 由题设可知 $h_1'(u)=u e^(-u)$，$h_2(v)+h_1(0)=1/50 v^2-1$. 由 $h_1'(u)=u e^(-u)$ 得 $h_1(u)-h_1(0)=-(u+1)e^(-u)+1$. 所以 $h_1(u)+h_2(v)=-(u+1)e^(-u)+1/50 v^2$. 综上可知，$f(u,v)=1/25 u v+1/50 v^2-(u+1)e^(-u)$.
]
]

#ezexam.question(label: n => [2025 数一 13])[
已知函数 $u(x,y,z)=x y^2 z^3$，向量 $bold(n)=(2,2,-1)$，则 $(partial u)/(partial bold(n))|_((1,1,1))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1$.
]
]

#ezexam.question(label: n => [2025 数一 18])[
已知函数 $f(u)$ 在区间 $(0,+infinity)$ 内具有2阶导数，记 $g(x,y)=f(x/y)$. 若 $g(x,y)$ 满足 $x^2(partial^2 g)/(partial x^2)+x y (partial^2 g)/(partial x partial y)+y^2(partial^2 g)/(partial y^2)=1$，且 $g(x,x)=1$，$(partial g)/(partial x)|_((x,x))=2/x$，求 $f(u)$.
#ezexam.solution(show-number: false)[
解　由 $g(x,y)=f(x/y)$，得 $(partial g)/(partial x)=1/y f'$，$(partial g)/(partial y)=-x/y^2 f'$，
$ (partial^2 g)/(partial x^2)=1/y^2 f''，quad (partial^2 g)/(partial x partial y)=-x/y^3 f''-1/y^2 f'，quad (partial^2 g)/(partial y^2)=x^2/y^4 f''+(2x)/y^3 f'. $
将方程 $x^2(partial^2 g)/(partial x^2)+x y (partial^2 g)/(partial x partial y)+y^2(partial^2 g)/(partial y^2)=1$ 化为 $f(u)$ 满足的方程，得
$ u^2 f''(u)+u f'(u)=1. $
求解得
$ f'(u)=e^(-integral 1/u dif u)(C_1+integral 1/u^2 e^(integral 1/u dif u) dif u)=1/u(C_1+ln u)， $
$ f(u)=1/2 ln^2 u+C_1 ln u+C_2. $
由题设知 $f(1)=1,f'(1)=2$，所以 $C_1=2,C_2=1$. 故 $f(u)=1/2 ln^2 u+2ln u+1$.
]
]

#ezexam.question(label: n => [2025 数一 19、数二 21、数三 20])[
设函数 $f(x)$ 在区间 $(a,b)$ 内可导. 证明：导函数 $f'(x)$ 在 $(a,b)$ 内严格单调增加的充分必要条件是：

对 $(a,b)$ 内任意的 $x_1,x_2,x_3$，当 $x_1<x_2<x_3$ 时，$(f(x_2)-f(x_1))/(x_2-x_1)<(f(x_3)-f(x_2))/(x_3-x_2)$.
#ezexam.solution(show-number: false)[
解　必要性：由题设知，函数 $f(x)$ 在区间 $(a,b)$ 内可导，所以对 $(a,b)$ 内的 $x_1,x_2,x_3$，当 $x_1<x_2<x_3$ 时，根据拉格朗日中值定理，存在 $xi in (x_1,x_2)$，$eta in (x_2,x_3)$，使得
$ (f(x_2)-f(x_1))/(x_2-x_1)=f'(xi)，quad (f(x_3)-f(x_2))/(x_3-x_2)=f'(eta). $
因为 $f'(x)$ 在 $(a,b)$ 内严格单调增加，所以 $f'(xi)<f'(eta)$，故
$ (f(x_2)-f(x_1))/(x_2-x_1)<(f(x_3)-f(x_2))/(x_3-x_2). $

充分性：对任意的 $x in (a,b)$，$y in (a,b)$，$x<y$，取 $c in (x,y)$. 设 $h>0$ 且 $x-h in (a,b)$，$y+h in (a,b)$，由题设知
$ (f(x-h)-f(x))/(-h)<(f(c)-f(x))/(c-x)<(f(y)-f(c))/(y-c)<(f(y+h)-f(y))/h. $
因为 $f(x)$ 在 $(a,b)$ 内可导，所以
$ lim_(h->0^+) (f(x-h)-f(x))/(-h)=f'(x)，quad lim_(h->0^+) (f(y+h)-f(y))/h=f'(y). $
根据极限的保号性，得 $f'(x)<=(f(c)-f(x))/(c-x)<(f(y)-f(c))/(y-c)<=f'(y)$. 故 $f'(x)<f'(y)$. 综上可知，$f'(x)$ 在 $(a,b)$ 内严格单调增加.
]
]

#ezexam.question(label: n => [2025 数二 14])[
已知函数 $y=y(x)$ 由 $cases(x=ln(1+2t),2t-integral_1^(y+t^2) e^(-u^2) dif u=0)$ 确定，则 $(dif y)/(dif x)|_(t=0)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e$.
]
]

#ezexam.question(label: n => [2026 数一 18])[
设函数 $f(u)$ 在区间 $(0,+infinity)$ 内具有3阶连续导数，且存在可微函数 $F(x,y)$ 使得 $dif F(x,y)=f(x y)/(x^2 y) dif x+f''(x y)/(x y^2) dif y$（$x y>0$）.

（1）证明：$f''(u)/u-f(u)/u=C$，$C$ 为常数；

（2）设 $f(1)=1,f'(1)=-1,f''(1)=0$，求 $f(u)$ 的表达式.
#ezexam.solution(show-number: false)[
（1）证　因为 $f(u)$ 具有3阶连续导数，且 $dif F=f(x y)/(x^2 y) dif x+f''(x y)/(x y^2) dif y$，所以
$ partial/partial x (f''(x y)/(x y^2))=partial/partial y (f(x y)/(x^2 y)). $
从而 $f^((3))(x y)/(x y)-f''(x y)/(x^2 y^2)=f'(x y)/(x y)-f(x y)/(x^2 y^2)$. 故 $f^((3))(u)/u-f''(u)/u^2=f'(u)/u-f(u)/u^2$，即 $(f''(u)/u)'=(f(u)/u)'$，所以 $f''(u)/u-f(u)/u=C$.

（2）解　由（1）及 $f(1)=1,f''(1)=0$ 得 $f''(u)-f(u)=-u$，解得 $f(u)=C_1 e^u+C_2 e^(-u)+u$. 由初始条件得 $C_1=-1/e,C_2=e$，所以 $f(u)=e^(-u+1)-e^(u-1)+u$.
]
]

#ezexam.question(label: n => [2026 数二 14])[
已知函数 $f(x,y)$ 可微，且 $dif f(0,0)=pi dif x+3dif y$. 记 $g(x)=f(ln x,sin pi x)$，则 $g'(1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-2pi$.
]
]
