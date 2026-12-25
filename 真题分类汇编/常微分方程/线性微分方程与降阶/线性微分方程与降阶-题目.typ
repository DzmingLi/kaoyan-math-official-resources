#import "../../template.typ": collection
#show: collection.with(title: "线性微分方程与降阶分类汇编", subject: "线性微分方程与降阶")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：线性微分方程与降阶

*可降阶与变量代换*

#ezexam.question(label: n => [1998 数二 5])[
利用代换 $y=frac(u,cos x)$ 将方程
$ y'' cos x-2y' sin x+3y cos x=e^x $
化简，并求出原方程的通解.
]

#ezexam.question(label: n => [2000 数一 1（3）])[
微分方程 $x y''+3y'=0$ 的通解为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数一 1（3）、数二 1（3）])[
微分方程 $y y''+y'^2=0$ 满足初始条件 $y|_(x=0)=1,y'|_(x=0)=1/2$ 的特解是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数一 7、数二 6])[
设函数 $y=y(x)$ 在 $(-infinity,+infinity)$ 内具有二阶导数，且 $y'!=0$，$x=x(y)$ 是 $y=y(x)$ 的反函数.

（1）试将 $x=x(y)$ 所满足的微分方程 $(dif^2 x)/(dif y^2)+(y+sin x)((dif x)/(dif y))^3=0$ 变换为 $y=y(x)$ 满足的微分方程；

（2）求变换后的微分方程满足初始条件 $y(0)=0,y'(0)=3/2$ 的解.
]

#ezexam.question(label: n => [2005 数二 18])[
用变量变换 $x=cos t (0<t<pi)$ 化简方程 $(1-x^2)y''-x y'+y=0$，并求其满足 $y|_(x=0)=1,y'|_(x=0)=2$ 的特解.
]

#ezexam.question(label: n => [2007 数二 19])[
求微分方程 $y''(x+y'^2)=y'$ 满足初始条件 $y(1)=y'(1)=1$ 的特解.
]

#ezexam.question(label: n => [2026 数二 21])[
求微分方程 $x^2 y''-2x y'-(y')^2=0$（$x>2$）满足条件 $y|_(x=3)=1/2$，$y'|_(x=3)=-9$ 的解.
]

*线性方程解的性质与结构*

#ezexam.question(label: n => [1988 数一 2（2）、数二 2（5）])[
设 $y=f(x)$ 是方程 $y''-2y'+4y=0$ 的一个解且 $f(x_0)>0,f'(x_0)=0$，则函数 $f(x)$ 在点 $x_0$ 处（　）.
#choices([取得极大值.],[取得极小值.],[某邻域内单调增加.],[某邻域内单调减少.])
]

#ezexam.question(label: n => [1989 数一 2（3）])[
设线性无关的函数 $y_1,y_2,y_3$ 都是二阶非齐次线性方程 $y''+p(x)y'+q(x)y=f(x)$ 的解，$C_1,C_2$ 是任意常数，则该非齐次方程的通解是（　）.
#choices([$C_1 y_1+C_2 y_2+y_3$],[$C_1 y_1+C_2 y_2-(C_1+C_2)y_3$],[$C_1 y_1+C_2 y_2-(1-C_1-C_2)y_3$],[$C_1 y_1+C_2 y_2+(1-C_1-C_2)y_3$])
]

#ezexam.question(label: n => [1994 数三 2（3）])[
设 $y=f(x)$ 是满足微分方程 $y''+y'-e^(sin x)=0$ 的解，且 $f'(x_0)=0$，则 $f(x)$ 在（　）.
#choices[$x_0$ 的某个邻域内单调增加][$x_0$ 的某个邻域内单调减少][$x_0$ 处取得极小值][$x_0$ 处取得极大值]
]

#ezexam.question(label: n => [2013 数一 10])[
设 $y_1=e^(3x)-x e^(2x),y_2=e^x-x e^(2x),y_3=-x e^(2x)$ 是某二阶常系数非齐次线性微分方程的3个解，则该方程的通解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2013 数二 13])[
已知 $y_1=e^(3x)-x e^(2x),y_2=e^x-x e^(2x),y_3=-x e^(2x)$ 是某二阶常系数非齐次线性微分方程的3个解，则该方程满足条件 $y|_(x=0)=0,y'|_(x=0)=1$ 的解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数二 19])[
已知 $y_1(x)=e^x$，$y_2(x)=u(x)e^x$ 是二阶微分方程
$ (2x-1)y''-(2x+1)y'+2y=0 $
的两个解. 若 $u(-1)=e$，$u(0)=-1$，求 $u(x)$，并写出该微分方程的通解.
]

#ezexam.question(label: n => [2026 数二 2])[
设 $y_1(x),y_2(x)$ 是某2阶非齐次线性微分方程的两个特解. 若常数 $lambda,mu$ 使得 $2lambda y_1(x)+mu y_2(x)$ 是该方程的解，$lambda y_1(x)-2mu y_2(x)$ 是该方程对应的齐次方程的解，则（　）.
#choices([$lambda=1/5,mu=2/5$.],[$lambda=2/5,mu=1/5$.],[$lambda=1/4,mu=1/2$.],[$lambda=1/2,mu=1/4$.])
]

*常系数线性微分方程*

#ezexam.question(label: n => [1987 数一 5])[
求微分方程 $y'''+6y''+(9+a^2)y'=1$ 的通解，其中常数 $a>0$.
]

#ezexam.question(label: n => [1987 数二 11])[
求微分方程 $y''+2y'+y=x e^x$ 的通解.
]

#ezexam.question(label: n => [1988 数二 10])[
设函数 $y=y(x)$ 满足微分方程 $y''-3y'+2y=2e^x$，其图形在点 $(0,1)$ 处的切线与曲线 $y=x^2-x+1$ 在该点处的切线重合，求函数 $y$ 的解析表达式.
]

#ezexam.question(label: n => [1989 数三 3（3）])[
求微分方程 $y''+5y'+6y=2e^(-x)$ 的通解.
]

#ezexam.question(label: n => [1989 数二 2（5）])[
微分方程 $y''-y=e^x+1$ 的一个特解应具有形式（式中 $a,b$ 为常数）（　）.
#choices([$a e^x+b$],[$a x e^x+b$],[$a e^x+b x$],[$a x e^x+b x$])
]

#ezexam.question(label: n => [1990 数一 3（3）])[
求微分方程 $y''+4y'+4y=e^(-2x)$ 的通解（一般解）.
]

#ezexam.question(label: n => [1990 数二 8])[
求微分方程 $y''+4y'+4y=e^(a x)$ 之通解，其中 $a$ 为实数.
]

#ezexam.question(label: n => [1991 数三 5])[
求微分方程 $y''+y=x+cos x$ 的通解.
]

#ezexam.question(label: n => [1992 数一 4])[
求微分方程 $y''+2y'-3y=e^(-3x)$ 的通解.
]

#ezexam.question(label: n => [1992 数二 5])[
求微分方程 $y''-3y'+2y=x e^x$ 的通解.
]

#ezexam.question(label: n => [1993 数三 4])[
设二阶常系数线性微分方程 $y''+alpha y'+beta y=gamma e^x$ 的一个特解为 $y=e^(2x)+(1+x)e^x$，试确定常数 $alpha,beta,gamma$，并求该方程的通解.
]

#ezexam.question(label: n => [1994 数三 6])[
求微分方程 $y''+a^2 y=sin x$ 的通解，其中常数 $a>0$.
]

#ezexam.question(label: n => [1994 数四 4])[
设函数 $y=y(x)$ 满足条件 $cases(y''+4y'+4y=0,y(0)=2, y'(0)=-4)$，求广义积分 $integral_0^infinity y(x)dif x$.
]

#ezexam.question(label: n => [1995 数三 1（2）])[
微分方程 $y''+y=-2x$ 的通解为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数一 1（3）])[
微分方程 $y''-2y'+2y=e^x$ 的通解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数三 1（3）])[
微分方程 $y''+2y'+5y=0$ 的通解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数三 3（5）])[
求微分方程 $y''+y'=x^2$ 的通解.
]

#ezexam.question(label: n => [1999 数一 1（3）、数二 1（5）])[
$y''-4y=e^(2x)$ 的通解为 $y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数三 3])[
求微分方程 $y''-2y'-e^(2x)=0$ 满足条件 $y(0)=1,y'(0)=1$ 的解.
]

#ezexam.question(label: n => [2000 数二 2（5）])[
具有特解 $y_1=e^(-x),y_2=2x e^(-x),y_3=3e^x$ 的3阶常系数齐次线性微分方程是（　）.
#choices[$y'''-y''-y'+y=0$.][$y'''+y''-y'-y=0$.][$y'''-6y''+11y'-6y=0$.][$y'''-2y''-y'+2y=0$.]
]

#ezexam.question(label: n => [2001 数一 1（1）])[
设 $y=e^x (C_1 sin x+C_2 cos x)$（$C_1,C_2$ 为任意常数）为某二阶常系数线性齐次微分方程的通解，则该方程为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数二 11])[
微分方程 $y''+y=x^2+1+sin x$ 的特解形式可设为
#choices([$y^*=a x^2+b x+c+x(A sin x+B cos x)$.],[$y^*=x(a x^2+b x+c+A sin x+B cos x)$.],[$y^*=a x^2+b x+c+A sin x$.],[$y^*=a x^2+b x+c+A cos x$.])
]

#ezexam.question(label: n => [2006 数二 10])[
函数 $y=C_1 e^x+C_2 e^(-2x)+x e^x$ 满足的一个微分方程是
#choices([$y''-y'-2y=3x e^x$.],[$y''-y'-2y=3e^x$.],[$y''+y'-2y=3x e^x$.],[$y''+y'-2y=3e^x$.])
]

#ezexam.question(label: n => [2007 数一 13、数二 14])[
二阶常系数非齐次线性微分方程 $y''-4y'+3y=2e^(2x)$ 的通解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2008 数一 3、数二 3])[
在下列微分方程中，以 $y=C_1 e^x+C_2 cos 2x+C_3 sin 2x$（$C_1,C_2,C_3$ 为任意常数）为通解的是（　）.
#choices([$y'''+y''-4y'-4y=0$], [$y'''+y''+4y'+4y=0$], [$y'''-y''-4y'+4y=0$], [$y'''-y''+4y'-4y=0$])
]

#ezexam.question(label: n => [2009 数一 10])[
若二阶常系数线性齐次微分方程 $y''+a y'+b y=0$ 的通解为 $y=(C_1+C_2 x)e^x$，则非齐次方程 $y''+a y'+b y=x$ 满足条件 $y(0)=2,y'(0)=0$ 的解为 $y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数一 15])[
求微分方程 $y''-3y'+2y=2x e^x$ 的通解.
]

#ezexam.question(label: n => [2010 数二 9])[
3阶常系数线性齐次微分方程 $y'''-2y''+y'-2y=0$ 的通解为 $y=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2011 数二 4])[
微分方程 $y''-lambda^2 y=e^(lambda x)+e^(-lambda x)(lambda>0)$ 的特解形式为
#choices([$a(e^(lambda x)+e^(-lambda x))$.],[$a x(e^(lambda x)+e^(-lambda x))$.],[$x(a e^(lambda x)+b e^(-lambda x))$.],[$x^2(a e^(lambda x)+b e^(-lambda x))$.])
]

#ezexam.question(label: n => [2013 数三 12])[
微分方程 $y''-y'+1/4 y=0$ 的通解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 2])[
设 $y=1/2 e^(2x)+(x-1/3)e^x$ 是二阶常系数非齐次线性微分方程 $y''+a y'+b y=c e^x$ 的一个特解，则
#choices([$a=-3,b=2,c=-1$.], [$a=3,b=2,c=-1$.], [$a=-3,b=2,c=1$.], [$a=3,b=2,c=1$.])
]

#ezexam.question(label: n => [2015 数二 12、数三 12])[
设函数 $y=y(x)$ 是微分方程 $y''+y'-2y=0$ 的解，且在 $x=0$ 处 $y(x)$ 取得极值 3，则 $y(x)=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数一 16])[
设函数 $y(x)$ 满足方程 $y''+2y'+k y=0$，其中 $0<k<1$.

（Ⅰ）证明：反常积分 $integral_0^infinity y(x)dif x$ 收敛；

（Ⅱ）若 $y(0)=1,y'(0)=1$，求 $integral_0^infinity y(x)dif x$ 的值.
]

#ezexam.question(label: n => [2017 数一 10])[
微分方程 $y''+2y'+3y=0$ 的通解为 $y=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数二 4])[
微分方程 $y''-4y'+8y=e^(2x)(1+cos 2x)$ 的特解可设为 $y=$（　）.
#choices([$A e^(2x)+e^(2x)(B cos 2x+C sin 2x)$],[$A x e^(2x)+e^(2x)(B cos 2x+C sin 2x)$],[$A e^(2x)+x e^(2x)(B cos 2x+C sin 2x)$],[$A x e^(2x)+x e^(2x)(B cos 2x+C sin 2x)$])
]

#ezexam.question(label: n => [2019 数二 4、数三 3])[
已知微分方程 $y''+a y'+b y=c e^x$ 的通解为 $y=(C_1+C_2 x)e^(-x)+e^x$，则 $a,b,c$ 依次为（　）.
#choices([$1,0,1$.],[$1,0,2$.],[$2,1,3$.],[$2,1,4$.])
]

#ezexam.question(label: n => [2020 数二 13])[
设 $y=y(x)$ 满足 $y''+2y'+y=0$，且 $y(0)=0,y'(0)=1$，则 $integral_0^infinity y(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2020 数三 17])[
设函数 $y=f(x)$ 满足 $y''+2y'+5y=0$，且 $f(0)=1,f'(0)=-1$.

（1）求 $f(x)$ 的表达式；

（2）设 $a_n=integral_(n pi)^infinity f(x)dif x$，求 $sum_(n=1)^infinity a_n$.
]

#ezexam.question(label: n => [2021 数二 15])[
微分方程 $y^((3))-y=0$ 的通解为 $y=$#fillin[].
]

#ezexam.question(label: n => [2022 数二 14])[
微分方程 $y^((3))-2y''+5y'=0$ 的通解 $y(x)=$#fillin[].
]

#ezexam.question(label: n => [2023 数一 2、数二 4、数三 3])[
若微分方程 $y''+a y'+b y=0$ 的解在 $(-infinity,+infinity)$ 上有界，则（　）.
#choices([$a<0,b>0$.],[$a>0,b>0$.],[$a=0,b>0$.],[$a=0,b<0$.])
]

#ezexam.question(label: n => [2025 数二 3])[
如果对微分方程 $y''-2a y'+(a+2)y=0$ 的任一解 $y(x)$，反常积分 $integral_0^(+infinity) y(x) dif x$ 均收敛，那么 $a$ 的取值范围是（　）.
#choices([$(-2,-1]$],[$(-infinity,-1]$],[$(-2,0)$],[$(-infinity,0)$])
]

#ezexam.question(label: n => [2026 数三 14])[
微分方程 $y''-2y'=e^x$ 满足条件 $y(0)=1,y'(0)=1$ 的解为 $y=$#fillin(len: 4em)[].
]

*欧拉方程*

#ezexam.question(label: n => [2004 数一 4])[
欧拉方程 $x^2 (dif^2 y)/(dif x^2)+4x (dif y)/(dif x)+2y=0 (x>0)$ 的通解为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2021 数一 13])[
欧拉方程 $x^2 y''+x y'-4y=0$ 满足条件 $y(1)=1,y'(1)=2$ 的解为 $y=$#fillin[].
]

#ezexam.question(label: n => [2024 数二 18])[
设 $y(x)$ 为微分方程 $x^2 y''+x y'-9y=0$ 满足条件 $y|_(x=1)=2$，$y'|_(x=1)=6$ 的解.

（1）利用变换 $x=e^t$ 将上述方程化为常系数线性方程，并求 $y(x)$；

（2）计算 $integral_1^2 y(x)sqrt(4-x^2) dif x$.
]

*补充题目*

#ezexam.question(label: n => [1997 数二 3（4）])[
求微分方程 $(3x^2+2x y-y^2)dif x+(x^2-2x y)dif y=0$ 的通解.
]

#ezexam.question(label: n => [1999 数二 5])[
求初值问题 $cases((y+sqrt(x^2+y^2))dif x-x dif y=0 quad (x>0),y|_(x=1)=0)$ 的解.
]

#ezexam.question(label: n => [2001 数二 5])[
设 $rho=rho(x)$ 是抛物线 $y=sqrt(x)$ 上任一点 $M(x,y) (x>=1)$ 处的曲率半径，$s=s(x)$ 是该抛物线上介于点 $A(1,1)$ 与 $M$ 之间的弧长，计算 $3rho (dif^2 rho)/(dif s^2)-((dif rho)/(dif s))^2$ 的值.（在直角坐标系下曲率公式为 $K=|y''|/(1+y'^2)^(3/2)$）
]

#ezexam.question(label: n => [2002 数一 7、数三 7])[
（1）验证函数 $y(x)=1+x^3/(3!)+x^6/(6!)+x^9/(9!)+dots+x^(3n)/((3n)!)+dots (-infinity<x<+infinity)$ 满足微分方程 $y''+y'+y=e^x$；

（2）利用（1）的结果求幂级数 $sum_(n=0)^infinity x^(3n)/((3n)!)$ 的和函数.
]

#ezexam.question(label: n => [2021 数三 20])[
设 $n$ 为正整数，$y=y_n(x)$ 是微分方程 $x y'-(n+1)y=0$ 满足条件 $y_n(1)=1/(n(n+1))$ 的解.

（1）求 $y_n(x)$；

（2）求级数 $sum_(n=1)^infinity y_n(x)$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2022 数二 12])[
已知函数 $y=y(x)$ 由方程 $x^2+x y+y^3=3$ 确定，则 $y''(1)=$#fillin[].
]
