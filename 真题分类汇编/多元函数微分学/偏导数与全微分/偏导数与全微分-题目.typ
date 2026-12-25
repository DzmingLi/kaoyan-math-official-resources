#import "../../template.typ": collection
#show: collection.with(title: "偏导数与全微分分类汇编", subject: "偏导数与全微分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：偏导数与全微分

#ezexam.question(label: n => [1987 数一 3])[
设函数 $f(x)$ 在闭区间 $[0,1]$ 上可微，对于 $[0,1]$ 上的每一个 $x$，函数 $f(x)$ 的值都在开区间 $(0,1)$ 内，且 $f'(x)!=1$，证明在 $(0,1)$ 内有且仅有一个 $x$，使 $f(x)=x$.
]

#ezexam.question(label: n => [1987 数一 4])[
设 $f,g$ 为连续可微函数，$u=f(x,x y),v=g(x+x y)$，求 $(partial u)/(partial x) dot (partial v)/(partial x)$.
]

#ezexam.question(label: n => [1987 数三 2（2）、数四 2（2）])[
若 $f(x)$ 在 $(a,b)$ 内可导且 $a<x_1<x_2<b$，则至少存在一点 $xi$，使得（　）.
#choices([$f(b)-f(a)=f'(xi)(b-a) (a<xi<b)$],[$f(b)-f(x_1)=f'(xi)(b-x_1) (x_1<xi<b)$],[$f(x_2)-f(x_1)=f'(xi)(x_2-x_1) (x_1<xi<x_2)$],[$f(x_2)-f(a)=f'(xi)(x_2-a) (a<xi<x_2)$])
]

#ezexam.question(label: n => [1987 数三 7、数四 9])[
设 $z=arctan (x+y)/(x-y)$，求 $dif z$.
]

#ezexam.question(label: n => [1988 数一 5])[
设 $u=y f(x/y)+x g(y/x)$，其中函数 $f,g$ 具有二阶连续导数，求 $x(partial^2 u)/(partial x^2)+y(partial^2 u)/(partial x partial y)$.
]

#ezexam.question(label: n => [1988 数三 5])[
设 $u+e^u=x y$，求 $(partial^2 u)/(partial x partial y)$.
]

#ezexam.question(label: n => [1988 数四 7])[
设 $u=e^(x/y)$，求 $(partial^2 u)/(partial x partial y)$.
]

#ezexam.question(label: n => [1989 数一 3（1）])[
设 $z=f(x-y)+g(x,x y)$，其中函数 $f(t)$ 二阶可导，$g(u,v)$ 具有连续的二阶偏导数，求 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [1989 数三 2（2）])[
在下列等式中，正确的结果是（　）.
#choices([$integral f'(x)dif x=f(x)$],[$integral dif f(x)=f(x)$],[$(dif)/(dif x)integral f(x)dif x=f(x)$],[$dif integral f(x)dif x=f(x)$])
]

#ezexam.question(label: n => [1989 数三 3（2）])[
已知 $z=f(u,v),u=x+y,v=x y$，且 $f(u,v)$ 的二阶偏导数都连续. 求 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [1989 数四 2（2）])[
在下列等式中，正确的结果是（　）.
#choices([$(dif)/(dif x)integral f(x)dif x=f(x)$],[$integral f'(x)dif x=f(x)$],[$integral dif f(x)=f(x)$],[$dif integral f(x)dif x=f(x)$])
]

#ezexam.question(label: n => [1989 数四 3（2）])[
已知 $z=a^(sqrt(x^2-y^2))$，其中 $a>0,a!=1$，求 $dif z$.
]

#ezexam.question(label: n => [1990 数一 3（2）])[
设 $z=f(2x-y,y sin x)$，其中 $f(u,v)$ 具有连续的二阶偏导数，求 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [1990 数三 4、数四 4])[
某公司可通过电台及报纸两种方式做销售某种商品的广告，根据统计资料，销售收入 $R$（万元）与电台广告费用 $x_1$（万元）及报纸广告费用 $x_2$（万元）之间的关系有如下经验公式：$R=15+14x_1+32x_2-8x_1 x_2-2x_1^2-10x_2^2$.

（1）在广告费用不限的情况下，求最优广告策略；

（2）若提供的广告费用为1.5万元，求相应的最优广告策略.
]

#ezexam.question(label: n => [1990 数四 3（3）])[
设 $x^2+z^2=y phi(z/y)$，其中 $phi$ 为可微函数，求 $(partial z)/(partial y)$.
]

#ezexam.question(label: n => [1991 数四 1（1）、数五 1（1）])[
设 $z=e^(sin(x y))$，则 $dif z=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1992 数一 3（2）])[
设 $z=f(e^x sin y,x^2+y^2)$，其中 $f$ 具有二阶连续偏导数，求 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [1992 数一 6])[
设 $f''(x)<0,f(0)=0$，证明对任何 $x_1>0,x_2>0$，有 $f(x_1+x_2)<f(x_1)+f(x_2)$.
]

#ezexam.question(label: n => [1992 数三 5、数四 6])[
设 $z=sin(x y)+phi(x,x/y)$，求 $(partial^2 z)/(partial x partial y)$，其中 $phi(u,v)$ 有二阶偏导数.
]

#ezexam.question(label: n => [1992 数二 8])[
已知 $f''(x)<0,f(0)=0$. 试证：对任意的二正数 $x_1$ 和 $x_2$，恒有 $f(x_1+x_2)<f(x_1)+f(x_2)$ 成立.
]

#ezexam.question(label: n => [1993 数二 4（1）])[
设 $z=x^3 f(x y,y/x)$，$f$ 具有连续二阶偏导数，求 $(partial z)/(partial y)$、$(partial^2 z)/(partial y^2)$ 及 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [1994 数一 1（3）、数二 1（3）])[
设 $u=e^(-x)sin(x/y)$，则 $(partial^2 u)/(partial x partial y)$ 在点 $(2,1/pi)$ 处的值为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1994 数二 4（1）])[
在椭圆 $x^2+4y^2=4$ 上求一点，使其到直线 $2x+3y-6=0$ 的距离最短.
]

#ezexam.question(label: n => [1994 数四 5、数五 4])[
已知 $f(x,y)=x^2 arctan(y/x)-y^2 arctan(x/y)$，求 $(partial^2 f)/(partial x partial y)$.
]

#ezexam.question(label: n => [1995 数MBA 1（3）])[
设 $z=x e^(x y)$，则 $x (partial z)/(partial x)-y (partial z)/(partial y)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数一 3（1）、数二 3（1）])[
设 $u=f(x,y,z)$，$phi(x^2,e^y,z)=0$，$y=sin x$，其中 $f,phi$ 都具有一阶连续偏导数，且 $partial phi/partial z≠0$. 求 $(dif u)/(dif x)$.
]

#ezexam.question(label: n => [1996 数一 2（1）])[
已知 $((x+a y)dif x+y dif y)/(x+y)^2$ 为某函数的全微分，则 $a$ 等于（　）.
#choices[$-1$][0][1][2]
]

#ezexam.question(label: n => [1996 数一 4（2）])[
设变换 $cases(u=x-2y,v=x+a y)$ 可把方程 $6(partial^2 z)/(partial x^2)+(partial^2 z)/(partial x partial y)-(partial^2 z)/(partial y^2)=0$ 化简为 $(partial^2 z)/(partial u partial v)=0$，求常数 $a$.
]

#ezexam.question(label: n => [1996 数三 3（3）])[
设 $cases(x=integral_0^t f(u^2)dif u,y=[f(t^2)]^2)$，其中 $f(u)$ 具有二阶导数且 $f(u)≠0$，求 $(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [1996 数五 4])[
设 $f(x,y)=integral_0^(x y)e^(-t^2)dif t$，求 $x/y (partial^2 f)/(partial x^2)-2(partial^2 f)/(partial x partial y)+y/x (partial^2 f)/(partial y^2)$.
]

#ezexam.question(label: n => [1996 数四 4])[
设函数 $z=f(u)$，方程 $u=phi(u)+integral_y^x p(t)dif t$ 确定 $u$ 是 $x,y$ 的函数，其中 $f,phi$ 可微，$p,phi'$ 连续，且 $phi'(u)≠1$. 求 $p(y)(partial z)/(partial x)+p(x)(partial z)/(partial y)$.
]

#ezexam.question(label: n => [1996 数四 6])[
设 $f(x)$ 在 $[0,1]$ 上可微，且 $f(1)=2integral_0^(1/2)x f(x)dif x$. 证明存在 $xi in (0,1)$，使 $f(xi)+xi f'(xi)=0$.
]

#ezexam.question(label: n => [1997 数一 2（1）])[
二元函数 $f(x,y)=cases((x y)/(x^2+y^2) & quad (x,y)≠(0,0),0 & quad (x,y)=(0,0))$ 在点 $(0,0)$ 处（　）.
#choices[连续，偏导数存在][连续，偏导数不存在][不连续，偏导数存在][不连续，偏导数不存在]
]

#ezexam.question(label: n => [1997 数一 3（3）])[
在某一人群中推广新技术是通过其中已掌握新技术的人进行的. 设该人群的总人数为 $N$，在 $t=0$ 时刻已掌握新技术的人数为 $x_0$，在任意时刻 $t$ 已掌握新技术的人数为 $x(t)$（将 $x(t)$ 视为连续可微变量），其变化率与已掌握新技术人数和未掌握新技术人数之积成正比，比例常数 $k>0$. 求 $x(t)$.
]

#ezexam.question(label: n => [1997 数一 4（2）])[
设函数 $f(u)$ 具有二阶连续导数，而 $z=f(e^x sin y)$ 满足方程 $(partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=e^(2x)z$. 求 $f(u)$.
]

#ezexam.question(label: n => [1997 数三 4、数四 4])[
设 $u=f(x,y,z)$ 有连续偏导数，$y=y(x)$ 和 $z=z(x)$ 分别由方程 $e^(x y)-y=0$ 和 $e^z-x z=0$ 所确定. 求 $(dif u)/(dif x)$.
]

#ezexam.question(label: n => [1998 数一 1（2）])[
设 $z=1/x f(x y)+y phi(x+y)$，$f,phi$ 具有二阶连续导数，则 $frac(partial^2 z,partial x partial y)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1998 数三 3、数四 4])[
设 $z=(x^2+y^2)e^(-arctan frac(y,x))$，求 $dif z$ 与 $frac(partial^2 z,partial x partial y)$.
]

#ezexam.question(label: n => [2000 数一 4])[
设 $z=f(x y,frac(x,y))+g(frac(y,x))$，其中 $f$ 具有二阶连续偏导数，$g$ 具有二阶连续导数，求 $frac(partial^2 z,partial x partial y)$.
]

#ezexam.question(label: n => [2000 数一 6])[
设对于半空间 $x>0$ 内任意的光滑有向封闭曲面 $S$，都有
$ ∯_S x f(x)dif y dif z-x y f(x)dif z dif x-e^(2x)z dif x dif y=0, $
其中函数 $f(x)$ 在 $(0,+infinity)$ 内具有连续的一阶导数，且 $lim_(x->0^+) f(x)=1$. 求 $f(x)$.
]

#ezexam.question(label: n => [2000 数三 1（1）])[
设 $z=f(x y,frac(x,y))+g(frac(y,x))$，其中 $f,g$ 均可微，则 $frac(partial z,partial x)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数一 4])[
设函数 $z=f(x,y)$ 在点 $(1,1)$ 处可微，且 $f(1,1)=1$，$frac(partial f,partial x)|_((1,1))=2$，$frac(partial f,partial y)|_((1,1))=3$，$phi(x)=f(x,f(x,x))$，求 $frac(dif,dif x)phi^3(x)|_(x=1)$.
]

#ezexam.question(label: n => [2001 数三 1（1）、数四 1（1）])[
设生产函数为 $Q=A L^alpha K^beta$，其中 $Q$ 是产出量，$L$ 是劳动投入量，$K$ 是资本投入量，而 $A,alpha,beta$ 均为大于零的参数，则当 $Q=1$ 时 $K$ 关于 $L$ 的弹性为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 2（2）、数四 2（2）])[
设 $g(x)=integral_0^x f(u) dif u$，其中
$ f(x)=cases(1/2 (x^2+1) & #text[若] 0<=x<1,1/3 (x-1) & #text[若] 1<=x<=2), $
则 $g(x)$ 在区间 $(0,2)$ 内（　）.
#choices[无界.][递减.][不连续.][连续.]
]

#ezexam.question(label: n => [2001 数三 3、数四 3])[
设 $u=f(x,y,z)$ 有连续的一阶偏导数，又函数 $y=y(x)$ 及 $z=z(x)$ 分别由下列两式确定：
$ e^(x y)-x y=2 quad #text[和] quad e^x=integral_0^(x-z) (sin t)/t dif t, $
求 $(dif u)/(dif x)$.
]

#ezexam.question(label: n => [2001 数四 1（2）])[
设 $z=e^(-x)-f(x-2y)$，且当 $y=0$ 时，$z=x^2$，则 $(partial z)/(partial x)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数四 8])[
设函数 $f(x)$ 在 $(0,+infinity)$ 内连续，$f(1)=5/2$，且对所有 $x,t in (0,+infinity)$，满足条件
$ integral_1^(x t) f(u) dif u=t integral_1^x f(u) dif u+x integral_1^t f(u) dif u, $
求 $f(x)$.
]

#ezexam.question(label: n => [2002 数一 2（1）])[
考虑二元函数 $f(x,y)$ 的下面4条性质：

① $f(x,y)$ 在点 $(x_0,y_0)$ 处连续，

② $f(x,y)$ 在点 $(x_0,y_0)$ 处的两个偏导数连续，

③ $f(x,y)$ 在点 $(x_0,y_0)$ 处可微，

④ $f(x,y)$ 在点 $(x_0,y_0)$ 处的两个偏导数存在. 若用“$P => Q$”表示可由性质 $P$ 推出性质 $Q$，则有（　）.
#choices[②$=>$③$=>$①.][③$=>$②$=>$①.][③$=>$④$=>$①.][③$=>$①$=>$④.]
]

#ezexam.question(label: n => [2003 数三 2（2）])[
设可微函数 $f(x,y)$ 在点 $(x_0,y_0)$ 取得极小值，则下列结论正确的是（　）.
#choices[$f(x_0,y)$ 在 $y=y_0$ 处的导数等于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数大于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数小于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数不存在.]
]

#ezexam.question(label: n => [2003 数三 4、数四 4])[
设 $f(u,v)$ 具有二阶连续偏导数，且满足 $(partial^2 f)/(partial u^2)+(partial^2 f)/(partial v^2)=1$，又 $g(x,y)=f[x y,1/2(x^2-y^2)]$，求 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial y^2)$.
]

#ezexam.question(label: n => [2003 数二 4])[
设函数 $y=y(x)$ 由参数方程
$ cases(x=1+2t^2,y=integral_1^(1+2 ln t) e^u/u dif u) quad (t>1) $
所确定，求 $lr((dif^2 y)/(dif x^2))|_(x=9)$.
]

#ezexam.question(label: n => [2003 数四 2（3）])[
设可微函数 $f(x,y)$ 在点 $(x_0,y_0)$ 取得极小值，则下列结论正确的是（　）.
#choices[$f(x_0,y)$ 在 $y=y_0$ 处的导数大于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数等于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数小于零.][$f(x_0,y)$ 在 $y=y_0$ 处的导数不存在.]
]

#ezexam.question(label: n => [2004 数三 2])[
函数 $f(u,v)$ 由关系式 $f[x g(y),y]=x+g(y)$ 确定，其中函数 $g(y)$ 可微，且 $g(y)!=0$，则 $(partial^2 f)/(partial u partial v)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数二 21])[
设 $z=f(x^2-y^2,e^(x y))$，其中 $f$ 具有连续二阶偏导数，求 $(partial z)/(partial x),(partial z)/(partial y),(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [2005 数一 3])[
设函数 $u(x,y,z)=1+x^2/6+y^2/12+z^2/18$，单位向量 $bold(n)=1/sqrt(3){1,1,1}$，则 $lr((partial u)/(partial bold(n)))|_((1,2,3))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数一 9、数二 11])[
设函数 $u(x,y)=phi(x+y)+phi(x-y)+integral_(x-y)^(x+y)psi(t)dif t$，其中函数 $phi$ 具有二阶导数，$psi$ 具有一阶导数，则必有
#choices([$(partial^2 u)/(partial x^2)=-(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x^2)=(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x partial y)=(partial^2 u)/(partial y^2)$.],[$(partial^2 u)/(partial x partial y)=(partial^2 u)/(partial x^2)$.])
]

#ezexam.question(label: n => [2005 数三 3、数四 3])[
设二元函数 $z=x e^(x+y)+(x+1)ln(1+y)$，则 $dif z|_((1,0))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数三 16、数四 16])[
设 $f(u)$ 具有二阶连续导数，且 $g(x,y)=f(y/x)+y f(x/y)$，求 $x^2(partial^2 g)/(partial x^2)-y^2(partial^2 g)/(partial y^2)$.
]

#ezexam.question(label: n => [2006 数一 18、数二 20])[
设函数 $f(u)$ 在 $(0,+infinity)$ 内具有二阶导数，且 $z=f(sqrt(x^2+y^2))$ 满足等式 $(partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=0$.

（Ⅰ）验证 $f''(u)+f'(u)/u=0$；

（Ⅱ）若 $f(1)=0,f'(1)=1$，求函数 $f(u)$ 的表达式.
]

#ezexam.question(label: n => [2006 数三 3、数四 3])[
设函数 $f(u)$ 可微，且 $f'(0)=1/2$，则 $z=f(4x^2-y^2)$ 在点 $(1,2)$ 处的全微分 $dif z|_((1,2))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数一 6])[
设曲线 $L:f(x,y)=1$（$f(x,y)$ 具有一阶连续偏导数）过第二象限内的点 $M$ 和第四象限内的点 $N$，$Gamma$ 为 $L$ 上从点 $M$ 到点 $N$ 的一段弧，则下列积分小于零的是
#choices([$integral_Gamma f(x,y)dif x$.],[$integral_Gamma f(x,y)dif y$.],[$integral_Gamma f(x,y)dif s$.],[$integral_Gamma f'_x(x,y)dif x+f'_y(x,y)dif y$.])
]

#ezexam.question(label: n => [2007 数一 12])[
设 $f(u,v)$ 为二元可微函数，$z=f(x^y,y^x)$，则 $(partial z)/(partial x)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2007 数二 15、数三 13、数四 13])[
设 $f(u,v)$ 是二元可微函数，$z=f(y/x,x/y)$，则 $x(partial z)/(partial x)-y(partial z)/(partial y)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数一 17])[
已知曲线 $C: cases(x^2+y^2-2z^2=0, x+y+3z=5)$，求 $C$ 上距离 $x O y$ 面最远的点和最近的点.
]

#ezexam.question(label: n => [2008 数二 13])[
设 $z=(y/x)^(x/y)$，则 $lr.|(partial z)/(partial x)|_((1,2))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数二 16])[
设函数 $y=y(x)$ 由参数方程 $cases(x=x(t),y=integral_0^(t^2) ln(1+u)dif u)$ 确定，其中 $x(t)$ 是初值问题 $cases((dif x)/(dif t)-2t e^(-x)=0,lr.|x|_(t=0)=0)$ 的解. 求 $(dif^2 y)/(dif x^2)$.
]

#ezexam.question(label: n => [2009 数一 9])[
设函数 $f(u,v)$ 具有二阶连续偏导数，$z=f(x,x y)$，则 $(partial^2 z)/(partial x partial y)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数三 10])[
设 $z=(x+e^y)^x$，则 $(partial z)/(partial x)|_((1,0))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数二 17])[
设 $z=f(x+y,x-y,x y)$，其中 $f$ 具有二阶连续偏导数，求 $dif z$ 与 $(partial^2 z)/(partial x partial y)$.
]

#ezexam.question(label: n => [2010 数一 9])[
设 $cases(x=e^(-t),y=integral_0^t ln(1+u^2)dif u)$，则 $(dif^2 y)/(dif x^2)|_(t=0)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数二 19])[
设函数 $u=f(x,y)$ 具有二阶连续偏导数，且满足等式 $4(partial^2 u)/(partial x^2)+12(partial^2 u)/(partial x partial y)+5(partial^2 u)/(partial y^2)=0$. 确定 $a,b$ 的值，使等式在变换 $xi=x+a y,eta=x+b y$ 下简化为 $(partial^2 u)/(partial xi partial eta)=0$.
]

#ezexam.question(label: n => [2011 数一 11])[
设函数 $F(x,y)=integral_0^(x y)(sin t)/(1+t^2)dif t$，则 $((partial^2 F)/(partial x^2))|_((x=0,y=2))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数一 16、数二 17])[
设函数 $z=f(x y,y g(x))$，其中函数 $f$ 具有二阶连续偏导数，函数 $g(x)$ 可导，且在 $x=1$ 处取得极值 $g(1)=1$. 求 $((partial^2 z)/(partial x partial y))|_((x=1,y=1))$.
]

#ezexam.question(label: n => [2011 数三 10])[
设函数 $z=(1+x/y)^(x/y)$，则 $dif z|_((1,1))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2012 数二 5])[
设函数 $f(x,y)$ 可微，且对任意 $x,y$ 都有 $(partial f(x,y))/(partial x)>0,(partial f(x,y))/(partial y)<0$，则使不等式 $f(x_1,y_1)<f(x_2,y_2)$ 成立的一个充分条件是
#choices([$x_1>x_2,y_1<y_2$.],[$x_1>x_2,y_1>y_2$.],[$x_1<x_2,y_1<y_2$.],[$x_1<x_2,y_1>y_2$.])
]

#ezexam.question(label: n => [2012 数二 11])[
设 $z=f(ln x+1/y)$，其中函数 $f(u)$ 可微，则 $x(partial z)/(partial x)+y^2(partial z)/(partial y)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数二 5])[
设 $z=y/x f(x y)$，其中函数 $f$ 可微，则 $x/y (partial z)/(partial x)+(partial z)/(partial y)=$
#choices([$2y f'(x y)$.],[$-2y f'(x y)$.],[$2/x f(x y)$.],[$-2/x f(x y)$.])
]

#ezexam.question(label: n => [2013 数二 19])[
求曲线 $x^3-x y+y^3=1 (x>=0,y>=0)$ 上的点到坐标原点的最长距离与最短距离.
]

#ezexam.question(label: n => [2014 数一 17、数二 18])[
设函数 $f(u)$ 具有2阶连续导数，$z=f(e^x cos y)$ 满足
$ (partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2)=(4z+e^x cos y)e^(2x). $
若 $f(0)=0,f'(0)=0$，求 $f(u)$ 的表达式.
]

#ezexam.question(label: n => [2014 数三 17])[
设函数 $f(u)$ 具有连续导数，且 $z=f(e^x cos y)$ 满足
$ cos y (partial z)/(partial x)-sin y (partial z)/(partial y)=(4z+e^x cos y)e^x. $
若 $f(0)=0$，求 $f(u)$ 的表达式.
]

#ezexam.question(label: n => [2014 数二 21])[
已知函数 $f(x,y)$ 满足 $(partial f)/(partial y)=2(y+1)$，且 $f(y,y)=(y+1)^2-(2-y)ln y$，求曲线 $f(x,y)=0$ 所围图形绕直线 $y=-1$ 旋转所成旋转体的体积.
]

#ezexam.question(label: n => [2015 数二 5])[
设函数 $f(u,v)$ 满足 $f(x+y,y/x)=x^2-y^2$，则 $(partial f)/(partial u)|_(u=1,v=1)$ 与 $(partial f)/(partial v)|_(u=1,v=1)$ 依次是
#choices([$1/2,0$.], [$0,1/2$.], [$-1/2,0$.], [$0,-1/2$.])
]

#ezexam.question(label: n => [2016 数二 6、数三 2])[
已知函数 $f(x,y)=e^x/(x-y)$，则（　）.
#choices([$f_x'-f_y'=0$],[$f_x'+f_y'=0$],[$f_x'-f_y'=f$],[$f_x'+f_y'=f$])
]

#ezexam.question(label: n => [2017 数一 15、数二 16])[
设函数 $f(u,v)$ 具有2阶连续偏导数，$y=f(e^x,cos x)$，求 $(dif y)/(dif x)|_(x=0)$，$(dif^2 y)/(dif x^2)|_(x=0)$.
]

#ezexam.question(label: n => [2017 数二 12、数三 12])[
设函数 $f(x,y)$ 具有一阶连续偏导数，且 $dif f(x,y)=y e^y dif x+x(1+y)e^y dif y$，$f(0,0)=0$，则 $f(x,y)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数二 5])[
设 $f(x,y)$ 具有一阶偏导数，且对任意的 $(x,y)$ 都有 $(partial f(x,y))/(partial x)>0$，$(partial f(x,y))/(partial y)<0$，则（　）.
#choices([$f(0,0)>f(1,1)$],[$f(0,0)<f(1,1)$],[$f(0,1)>f(1,0)$],[$f(0,1)<f(1,0)$])
]

#ezexam.question(label: n => [2019 数一 9])[
设函数 $f(u)$ 可导，$z=f(sin y-sin x)+x y$，则 $1/(cos x) dot (partial z)/(partial x)+1/(cos y) dot (partial z)/(partial y)=$#fillin[].
]

#ezexam.question(label: n => [2019 数三 16])[
设函数 $f(u,v)$ 具有二阶连续偏导数，函数 $g(x,y)=x y-f(x+y,x-y)$，求 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial x partial y)+(partial^2 g)/(partial y^2)$.
]

#ezexam.question(label: n => [2019 数二 11])[
设函数 $f(u)$ 可导，$z=y f(y^2/x)$，则 $2x(partial z)/(partial x)+y(partial z)/(partial y)=$#fillin[].
]

#ezexam.question(label: n => [2019 数二 20])[
已知函数 $u(x,y)$ 满足 $2(partial^2 u)/(partial x^2)-2(partial^2 u)/(partial y^2)+3(partial u)/(partial x)+3(partial u)/(partial y)=0$，求 $a,b$ 的值，使在变换 $u(x,y)=v(x,y)e^(a x+b y)$ 之下，上述等式可化为函数 $v(x,y)$ 的不含一阶偏导数的等式.
]

#ezexam.question(label: n => [2020 数一 12])[
设函数 $f(x,y)=integral_0^(x y)e^(x t^2)dif t$，则 $(partial^2 f)/(partial x partial y)|_((1,1))=$#fillin[].
]

#ezexam.question(label: n => [2020 数二 11、数三 9])[
设 $z=arctan[x y+sin(x+y)]$，则 $dif z|_((0,pi))=$#fillin[].
]

#ezexam.question(label: n => [2021 数一 2、数二 6、数三 4])[
设函数 $f(x,y)$ 可微，且 $f(x+1,e^x)=x(x+1)^2$，$f(x,x^2)=2x^2 ln x$，则 $dif f(1,1)=$（　）.
#choices([$dif x+dif y$.],[$dif x-dif y$.],[$dif y$.],[$-dif y$.])
]

#ezexam.question(label: n => [2022 数一 2])[
设函数 $z=x y f(y/x)$，其中 $f(u)$ 可导. 若 $x(partial z)/(partial x)+y(partial z)/(partial y)=y^2(ln y-ln x)$，则（　）.
#choices([$f(1)=1/2,f'(1)=0$.],[$f(1)=0,f'(1)=1/2$.],[$f(1)=1/2,f'(1)=1$.],[$f(1)=0,f'(1)=1$.])
]

#ezexam.question(label: n => [2023 数三 1])[
已知函数 $f(x,y)=ln(y+abs(x sin y))$，则（　）.
#choices([$f_x(0,1)$ 不存在，$f_y(0,1)$ 存在.],[$f_x(0,1)$ 存在，$f_y(0,1)$ 不存在.],[$f_x(0,1),f_y(0,1)$ 均存在.],[$f_x(0,1),f_y(0,1)$ 均不存在.])
]

#ezexam.question(label: n => [2023 数三 12])[
已知函数 $f(x,y)$ 满足 $dif f(x,y)=(x dif y-y dif x)/(x^2+y^2)$，$f(1,1)=pi/4$，则 $f(sqrt(3),3)=$#fillin[].
]

#ezexam.question(label: n => [2024 数一 12])[
设函数 $f(u,v)$ 具有2阶连续偏导数，且 $dif f|_((1,1))=3 dif u+4 dif v$. 令 $y=f(cos x,1+x^2)$，则 $(dif^2 y)/(dif x^2)|_(x=0)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数二 5])[
已知函数 $f(x,y)=cases((x^2+y^2) dot sin(1/(x y))&x y!=0,0&x y=0)$，则在点 $(0,0)$ 处（　）.
#choices([$(partial f(x,y))/(partial x)$ 连续，$f(x,y)$ 可微.],[$(partial f(x,y))/(partial x)$ 连续，$f(x,y)$ 不可微.],[$(partial f(x,y))/(partial x)$ 不连续，$f(x,y)$ 可微.],[$(partial f(x,y))/(partial x)$ 不连续，$f(x,y)$ 不可微.])
]

#ezexam.question(label: n => [2024 数二 20])[
已知函数 $f(u,v)$ 具有2阶连续偏导数，且函数 $g(x,y)=f(2x+y,3x-y)$ 满足 $(partial^2 g)/(partial x^2)+(partial^2 g)/(partial x partial y)-6(partial^2 g)/(partial y^2)=1$.

（1）求 $(partial^2 f)/(partial u partial v)$；

（2）若 $(partial f(u,0))/(partial u)=u e^(-u)$，$f(0,v)=1/50 v^2-1$，求 $f(u,v)$ 的表达式.
]

#ezexam.question(label: n => [2025 数一 13])[
已知函数 $u(x,y,z)=x y^2 z^3$，向量 $bold(n)=(2,2,-1)$，则 $(partial u)/(partial bold(n))|_((1,1,1))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数一 18])[
已知函数 $f(u)$ 在区间 $(0,+infinity)$ 内具有2阶导数，记 $g(x,y)=f(x/y)$. 若 $g(x,y)$ 满足 $x^2(partial^2 g)/(partial x^2)+x y (partial^2 g)/(partial x partial y)+y^2(partial^2 g)/(partial y^2)=1$，且 $g(x,x)=1$，$(partial g)/(partial x)|_((x,x))=2/x$，求 $f(u)$.
]

#ezexam.question(label: n => [2025 数一 19、数二 21、数三 20])[
设函数 $f(x)$ 在区间 $(a,b)$ 内可导. 证明：导函数 $f'(x)$ 在 $(a,b)$ 内严格单调增加的充分必要条件是：

对 $(a,b)$ 内任意的 $x_1,x_2,x_3$，当 $x_1<x_2<x_3$ 时，$(f(x_2)-f(x_1))/(x_2-x_1)<(f(x_3)-f(x_2))/(x_3-x_2)$.
]

#ezexam.question(label: n => [2025 数二 14])[
已知函数 $y=y(x)$ 由 $cases(x=ln(1+2t),2t-integral_1^(y+t^2) e^(-u^2) dif u=0)$ 确定，则 $(dif y)/(dif x)|_(t=0)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数一 18])[
设函数 $f(u)$ 在区间 $(0,+infinity)$ 内具有3阶连续导数，且存在可微函数 $F(x,y)$ 使得 $dif F(x,y)=f(x y)/(x^2 y) dif x+f''(x y)/(x y^2) dif y$（$x y>0$）.

（1）证明：$f''(u)/u-f(u)/u=C$，$C$ 为常数；

（2）设 $f(1)=1,f'(1)=-1,f''(1)=0$，求 $f(u)$ 的表达式.
]

#ezexam.question(label: n => [2026 数二 14])[
已知函数 $f(x,y)$ 可微，且 $dif f(0,0)=pi dif x+3dif y$. 记 $g(x)=f(ln x,sin pi x)$，则 $g'(1)=$#fillin(len: 4em)[].
]
