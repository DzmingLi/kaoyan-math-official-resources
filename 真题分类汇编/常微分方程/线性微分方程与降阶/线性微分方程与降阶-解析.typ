#import "../../template.typ": collection
#show: collection.with(title: "线性微分方程与降阶分类汇编", subject: "线性微分方程与降阶")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：线性微分方程与降阶

*可降阶与变量代换*

#ezexam.question(label: n => [1998 数二 5])[
利用代换 $y=frac(u,cos x)$ 将方程
$ y'' cos x-2y' sin x+3y cos x=e^x $
化简，并求出原方程的通解.
#ezexam.solution(show-number: false)[
*解法1* 由 $u=y cos x$ 两端对 $x$ 求导，得
$ u'&=y' cos x-y sin x, \
u''&=y'' cos x-2y' sin x-y cos x. quad "（2分）" $
于是原方程化为
$ u''+4u=e^x, quad "（3分）" $
其通解为 $u=C_1 cos 2x+C_2 sin 2x+frac(e^x,5)$（$C_1,C_2$ 为任意常数）. 从而原方程的通解为
$ y=C_1 frac(cos 2x,cos x)+2C_2 sin x+frac(e^x,5cos x). quad "（5分）" $
*解法2* $y=u sec x$，
$ y'&=u' sec x+u sec x dot tan x, \
y''&=u'' sec x+2u' sec x dot tan x+u sec x dot tan^2 x+u sec^3 x. quad "（2分）" $
代入原方程得 $u''+4u=e^x$. （3分）

以下同解法1.
]
]

#ezexam.question(label: n => [2000 数一 1（3）])[
微分方程 $x y''+3y'=0$ 的通解为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=c_1+frac(c_2,x^2)$.
]
]

#ezexam.question(label: n => [2002 数一 1（3）、数二 1（3）])[
微分方程 $y y''+y'^2=0$ 满足初始条件 $y|_(x=0)=1,y'|_(x=0)=1/2$ 的特解是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=sqrt(x+1)$ 或 $y^2=x+1$.
]
]

#ezexam.question(label: n => [2003 数一 7、数二 6])[
设函数 $y=y(x)$ 在 $(-infinity,+infinity)$ 内具有二阶导数，且 $y'!=0$，$x=x(y)$ 是 $y=y(x)$ 的反函数.

（1）试将 $x=x(y)$ 所满足的微分方程 $(dif^2 x)/(dif y^2)+(y+sin x)((dif x)/(dif y))^3=0$ 变换为 $y=y(x)$ 满足的微分方程；

（2）求变换后的微分方程满足初始条件 $y(0)=0,y'(0)=3/2$ 的解.
#ezexam.solution(show-number: false)[
*解* （1）由反函数导数公式知 $(dif x)/(dif y)=1/y'$，即 $y'(dif x)/(dif y)=1$. 上式两端关于 $x$ 求导，得
$ y''(dif x)/(dif y)+(dif^2 x)/(dif y^2)(y')^2=0, $
所以 $(dif^2 x)/(dif y^2)=-(((dif x)/(dif y))y'')/(y')^2=-y''/(y')^3$. 代入原微分方程得 $y''-y=sin x$.（\*）

（2）方程（\*）所对应的齐次方程 $y''-y=0$ 的通解为 $Y=C_1 e^x+C_2 e^(-x)$. 设方程（\*）的特解为 $y^*=A cos x+B sin x$，代入方程（\*）求得 $A=0,B=-1/2$，故 $y^*=-1/2 sin x$，从而 $y''-y=sin x$ 的通解是
$ y(x)=C_1 e^x+C_2 e^(-x)-1/2 sin x. $
由 $y(0)=0,y'(0)=3/2$，得 $C_1=1,C_2=-1$，故所初值问题的解为
$ y(x)=e^x-e^(-x)-1/2 sin x. $
]
]

#ezexam.question(label: n => [2005 数二 18])[
用变量变换 $x=cos t (0<t<pi)$ 化简方程 $(1-x^2)y''-x y'+y=0$，并求其满足 $y|_(x=0)=1,y'|_(x=0)=2$ 的特解.
#ezexam.solution(show-number: false)[
$ y'=(dif y)/(dif x)=(dif y)/(dif t) dot 1/((dif x)/(dif t))=-1/(sin t)(dif y)/(dif t), $
$ y''=(dif^2 y)/(dif x^2)=dif/(dif t)((dif y)/(dif x)) dot 1/((dif x)/(dif t)) \
=(cos t/(sin^2 t)(dif y)/(dif t)-1/(sin t)(dif^2 y)/(dif t^2))(-1/(sin t)) \
=1/(sin^2 t)(dif^2 y)/(dif t^2)-cos t/(sin^3 t)(dif y)/(dif t). $
将 $y',y''$ 代入原方程，得
$ (1-cos^2 t)(1/(sin^2 t)(dif^2 y)/(dif t^2)-cos t/(sin^3 t)(dif y)/(dif t))+cos t/(sin t)(dif y)/(dif t)+y=0, $
即 $(dif^2 y)/(dif t^2)+y=0$，其特征方程为 $lambda^2+1=0$，解得 $lambda=plus.minus i$，于是此方程的通解为 $y=C_1 cos t+C_2 sin t$，从而原方程的通解为 $y=C_1 x+C_2 sqrt(1-x^2)$. 由 $y|_(x=0)=1,y'|_(x=0)=2$ 得 $C_1=2,C_2=1$，故所求方程的特解为 $y=2x+sqrt(1-x^2)$.
]
]

#ezexam.question(label: n => [2007 数二 19])[
求微分方程 $y''(x+y'^2)=y'$ 满足初始条件 $y(1)=y'(1)=1$ 的特解.
#ezexam.solution(show-number: false)[
解　令 $y'=p$，则 $y''=p'$，原方程化为 $p'(x+p^2)=p$，即 $(dif x)/(dif p)-x/p=p$，于是
$ x=e^(integral 1/p dif p)(integral p e^(-integral 1/p dif p)dif p+C_1) \
=p(integral dif p+C_1)=p(p+C_1). $
因 $p|_(x=1)=y'(1)=1$，得 $C_1=0$，故 $p^2=x$. 由 $y'(1)=1$ 知，应取 $p=sqrt(x)$，即 $(dif y)/(dif x)=sqrt(x)$，解得 $y=2/3 x^(3/2)+C_2$，又由 $y(1)=1$ 得 $C_2=1/3$，故 $y=2/3 x^(3/2)+1/3$.
]
]

#ezexam.question(label: n => [2026 数二 21])[
求微分方程 $x^2 y''-2x y'-(y')^2=0$（$x>2$）满足条件 $y|_(x=3)=1/2$，$y'|_(x=3)=-9$ 的解.
#ezexam.solution(show-number: false)[
解　令 $y'=p$，则 $y''=p'$，原方程可化为 $p'=2p/x+p^2/x^2$. 令 $u=p/x$，则 $p'=x u'+u$，代入得 $x u'=u+u^2$. 解得 $u/(u+1)=C_1 x$，即 $u=(C_1 x)/(1-C_1 x)$，于是 $y'=(C_1 x^2)/(1-C_1 x)$. 由 $y'|_(x=3)=-9$ 得 $C_1=1/2$，所以 $y'=x^2/(2-x)$. 解得 $y=-1/2(x+2)^2-4ln(x-2)+C_2$. 由 $y|_(x=3)=1/2$ 得 $C_2=13$. 故所求解为 $y=-1/2 x^2-2x-4ln(x-2)+11$（$x>2$）.
]
]

*线性方程解的性质与结构*

#ezexam.question(label: n => [1988 数一 2（2）、数二 2（5）])[
设 $y=f(x)$ 是方程 $y''-2y'+4y=0$ 的一个解且 $f(x_0)>0,f'(x_0)=0$，则函数 $f(x)$ 在点 $x_0$ 处（　）.
#choices([取得极大值.],[取得极小值.],[某邻域内单调增加.],[某邻域内单调减少.])
#ezexam.solution(show-number: false)[
由 $f''(x)-2f'(x)+4f(x)=0$，得
$ f''(x_0)=2f'(x_0)-4f(x_0)=-4f(x_0)<0. $
故 $f(x)$ 在 $x_0$ 处取得极大值，应选 A.
]
]

#ezexam.question(label: n => [1989 数一 2（3）])[
设线性无关的函数 $y_1,y_2,y_3$ 都是二阶非齐次线性方程 $y''+p(x)y'+q(x)y=f(x)$ 的解，$C_1,C_2$ 是任意常数，则该非齐次方程的通解是（　）.
#choices([$C_1 y_1+C_2 y_2+y_3$],[$C_1 y_1+C_2 y_2-(C_1+C_2)y_3$],[$C_1 y_1+C_2 y_2-(1-C_1-C_2)y_3$],[$C_1 y_1+C_2 y_2+(1-C_1-C_2)y_3$])
#ezexam.solution(show-number: false)[
非齐次方程的通解等于相应齐次方程的通解加上非齐次方程的一个特解.
A 中 $C_1y_1+C_2y_2$ 不是齐次方程的通解.
B 可写成 $C_1(y_1-y_3)+C_2(y_2-y_3)$，它是齐次方程的解，不能作为非齐次方程的通解.
C 可写成 $C_1(y_1+y_3)+C_2(y_2+y_3)-y_3$，其中 $y_1+y_3,y_2+y_3$ 不是齐次方程的解.
D 可写成 $C_1(y_1-y_3)+C_2(y_2-y_3)+y_3$，故选 D. 注：$y_1-y_3,y_2-y_3$ 是相应齐次方程的两个线性无关的解. 若
$ lambda_1(y_1-y_3)+lambda_2(y_2-y_3)=0, $
则 $lambda_1y_1+lambda_2y_2-(lambda_1+lambda_2)y_3=0$. 由 $y_1,y_2,y_3$ 线性无关，得 $lambda_1=lambda_2=0$.
]
]

#ezexam.question(label: n => [1994 数三 2（3）])[
设 $y=f(x)$ 是满足微分方程 $y''+y'-e^(sin x)=0$ 的解，且 $f'(x_0)=0$，则 $f(x)$ 在（　）.
#choices[$x_0$ 的某个邻域内单调增加][$x_0$ 的某个邻域内单调减少][$x_0$ 处取得极小值][$x_0$ 处取得极大值]
#ezexam.solution(show-number: false)[
C.$f''(x_0)=e^(sin x_0)>0$，由二阶导数判别法得结论.
]
]

#ezexam.question(label: n => [2013 数一 10])[
设 $y_1=e^(3x)-x e^(2x),y_2=e^x-x e^(2x),y_3=-x e^(2x)$ 是某二阶常系数非齐次线性微分方程的3个解，则该方程的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=C_1 e^x+C_2 e^(3x)-x e^(2x)$.
]
]

#ezexam.question(label: n => [2013 数二 13])[
已知 $y_1=e^(3x)-x e^(2x),y_2=e^x-x e^(2x),y_3=-x e^(2x)$ 是某二阶常系数非齐次线性微分方程的3个解，则该方程满足条件 $y|_(x=0)=0,y'|_(x=0)=1$ 的解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-e^x+e^(3x)-x e^(2x)$.
]
]

#ezexam.question(label: n => [2016 数二 19])[
已知 $y_1(x)=e^x$，$y_2(x)=u(x)e^x$ 是二阶微分方程
$ (2x-1)y''-(2x+1)y'+2y=0 $
的两个解. 若 $u(-1)=e$，$u(0)=-1$，求 $u(x)$，并写出该微分方程的通解.
#ezexam.solution(show-number: false)[
解　将 $y_2(x)=u(x)e^x$ 代入原方程整理得
$ (2x-1)u''+(2x-3)u'=0. $
令 $u'(x)=z$，则 $(2x-1)z'+(2x-3)z=0$，解得 $z=tilde(C)_1(2x-1)e^(-x)$，从而
$ u(x)=integral tilde(C)_1(2x-1)e^(-x)dif x=-tilde(C)_1[(2x-1)e^(-x)+2e^(-x)]+tilde(C)_2. $
由 $u(-1)=e$，$u(0)=-1$，得 $tilde(C)_1=1$，$tilde(C)_2=0$，所以 $u(x)=-(2x+1)e^(-x)$. 所以原微分方程的通解为 $y=C_1 e^x-C_2(2x+1)$.
]
]

#ezexam.question(label: n => [2026 数二 2])[
设 $y_1(x),y_2(x)$ 是某2阶非齐次线性微分方程的两个特解. 若常数 $lambda,mu$ 使得 $2lambda y_1(x)+mu y_2(x)$ 是该方程的解，$lambda y_1(x)-2mu y_2(x)$ 是该方程对应的齐次方程的解，则（　）.
#choices([$lambda=1/5,mu=2/5$.],[$lambda=2/5,mu=1/5$.],[$lambda=1/4,mu=1/2$.],[$lambda=1/2,mu=1/4$.])
#ezexam.solution(show-number: false)[
B.
]
]

*常系数线性微分方程*

#ezexam.question(label: n => [1987 数一 5])[
求微分方程 $y'''+6y''+(9+a^2)y'=1$ 的通解，其中常数 $a>0$.
#ezexam.solution(show-number: false)[
所给方程为三阶线性常系数非齐次方程，特征方程
$ r^3+6r^2+(9+a^2)r=0 $
的三个根为 $r_1=0,r_(2,3)=-3 plus.minus a i$. 齐次方程的通解为
$ Y=C_1+e^(-3x)(C_2 cos a x+C_3 sin a x). $
由于 $r=0$ 为单根，可设非齐次方程的特解为 $y^*=A x$，则 $(y^*)'=A,(y^*)''=0,(y^*)'''=0$. 代入原方程得 $A=frac(1,9+a^2)$，即特解为 $y^*=frac(x,9+a^2)$，故原方程的通解为
$ y=frac(x,9+a^2)+C_1+e^(-3x)(C_2 cos a x+C_3 sin a x). $
]
]

#ezexam.question(label: n => [1987 数二 11])[
求微分方程 $y''+2y'+y=x e^x$ 的通解.
#ezexam.solution(show-number: false)[
特征方程 $r^2+2r+1=0$ 的两个根为 $r_1=r_2=-1$；非齐次项写成 $x e^(lambda x)$，则 $lambda=1$，它不是特征方程的根，设非齐次方程的特解为
$ Y=(a x+b)e^x, $
代入原方程并比较系数，得 $a=1/4,b=-1/4$，故所求通解为
$ y=(c_1+c_2 x)e^(-x)+1/4(x-1)e^x. $
]
]

#ezexam.question(label: n => [1988 数二 10])[
设函数 $y=y(x)$ 满足微分方程 $y''-3y'+2y=2e^x$，其图形在点 $(0,1)$ 处的切线与曲线 $y=x^2-x+1$ 在该点处的切线重合，求函数 $y$ 的解析表达式.
#ezexam.solution(show-number: false)[
特征方程
$ r^2-3r+2=(r-1)(r-2)=0 $
的根为 $r_1=1,r_2=2$. 原方程右边 $2e^x=2e^(lambda x)$ 中的 $lambda=1=r_1$，故可设非齐次方程的特解为 $Y=x dot a e^x$，代入原方程并比较系数，得 $a=-2$. 原方程的通解为
$ y=c_1 e^x+c_2 e^(2x)-2x e^x. $
又曲线 $f(x)=c_1 e^x+c_2 e^(2x)-2x e^x$ 与曲线 $y=x^2-x+1$ 在点 $(0,1)$ 处相切，则
$ f(0)=c_1+c_2=1. $
又
$ f'(0)=(c_1 e^x+c_2 e^(2x)-2x e^x)'|_(x=0)=(x^2-x+1)'|_(x=0), $
得 $c_1+2c_2-2=-1$. 两式联立可解得 $c_1=1,c_2=0$，故所求函数
$ y=f(x)=e^x(1-2x). $
]
]

#ezexam.question(label: n => [1989 数三 3（3）])[
求微分方程 $y''+5y'+6y=2e^(-x)$ 的通解.
#ezexam.solution(show-number: false)[
对应齐次方程 $y''+5y'+6y=0$ 的特征方程为 $lambda^2+5lambda+6=0$，根为 $-2,-3$，所以齐次方程的通解为
$ Y=C_1 e^(-2x)+C_2 e^(-3x). $
右端为 $2e^(-x)$，$-1$ 不是特征方程的根，设特解为 $y^*=A e^(-x)$. 代入原方程得 $A=1$，所以 $y^*=e^(-x)$. 原方程的通解为
$ y=Y+y^*=C_1 e^(-2x)+C_2 e^(-3x)+e^(-x). $
]
]

#ezexam.question(label: n => [1989 数二 2（5）])[
微分方程 $y''-y=e^x+1$ 的一个特解应具有形式（式中 $a,b$ 为常数）（　）.
#choices([$a e^x+b$],[$a x e^x+b$],[$a e^x+b x$],[$a x e^x+b x$])
#ezexam.solution(show-number: false)[
特征方程的两个根是 $r_1=1,r_2=-1$.

$y''-y=e^x$ 有特解 $Y_1=x dot a e^x$，$y''-y=1$ 有特解 $Y_2=b$. 由叠加原理，原方程必有特解
$ Y=Y_1+Y_2=a x e^x+b. $
应选 B.
]
]

#ezexam.question(label: n => [1990 数一 3（3）])[
求微分方程 $y''+4y'+4y=e^(-2x)$ 的通解（一般解）.
#ezexam.solution(show-number: false)[
所给方程为二阶常系数线性非齐次方程. 特征方程
$ r^2+4r+4=(r+2)^2=0 $
有二重根 $r=-2$. 非齐次项为 $e^(-2x)$，故设特解为 $y^*=a x^2 e^(-2x)$. 代入方程得 $a=frac(1,2)$，因此通解为
$ y=(C_1+C_2x)e^(-2x)+frac(1,2)x^2 e^(-2x). $
]
]

#ezexam.question(label: n => [1990 数二 8])[
求微分方程 $y''+4y'+4y=e^(a x)$ 之通解，其中 $a$ 为实数.
#ezexam.solution(show-number: false)[
特征方程 $r^2+4r+4=0$ 的根为 $r_1=r_2=-2$. 当 $lambda=a!=-2$ 时，设非齐次解 $Y=A e^(a x)$，代入方程可得 $A=1/(a+2)^2$. 当 $lambda=a=-2$ 时，设非齐次解 $Y=x^2 dot A e^(a x)$，代入方程可得 $A=1/2$. 所求通解为
$ y=(c_1+c_2 x)e^(-2x)+e^(a x)/(a+2)^2 quad (a!=-2), $
$ y=(c_1+c_2 x)e^(-2x)+x^2/2 e^(-2x) quad (a=-2). $
]
]

#ezexam.question(label: n => [1991 数三 5])[
求微分方程 $y''+y=x+cos x$ 的通解.
#ezexam.solution(show-number: false)[
齐次方程通解为 $C_1 cos x+C_2 sin x$. 方程 $y''+y=x$ 的一个特解为 $y_1=x$. 对 $y''+y=cos x$，设 $y_2=E x cos x+D x sin x$，代入比较系数得 $E=0,D=1/2$. 所以通解为
$ y=C_1 cos x+C_2 sin x+x+x/2 sin x. $
]
]

#ezexam.question(label: n => [1992 数一 4])[
求微分方程 $y''+2y'-3y=e^(-3x)$ 的通解.
#ezexam.solution(show-number: false)[
特征方程 $r^2+2r-3=(r-1)(r+3)=0$ 的两个根为 $r_1=1,r_2=-3$. 非齐次项为 $e^(-3x)$，且 $-3$ 为单特征根，故非齐次方程有特解 $Y=x a e^(-3x)$. 代入方程，得 $a=-1/4$. 所以通解为
$ y=c_1 e^x+c_2 e^(-3x)-frac(x,4)e^(-3x). $
]
]

#ezexam.question(label: n => [1992 数二 5])[
求微分方程 $y''-3y'+2y=x e^x$ 的通解.
#ezexam.solution(show-number: false)[
特征方程 $r^2-3r+2=0$ 的两个根是 $r_1=1,r_2=2$；由右边项 $x e^(lambda x)$，$lambda=1=r_1$，设非齐次方程的特解
$ Y=x dot(a x+b)e^x, $
代入方程可得 $a=-1/2,b=-1$. 所求通解为
$ y=c_1 e^x+c_2 e^(2x)-x/2(x+2)e^x. $
]
]

#ezexam.question(label: n => [1993 数三 4])[
设二阶常系数线性微分方程 $y''+alpha y'+beta y=gamma e^x$ 的一个特解为 $y=e^(2x)+(1+x)e^x$，试确定常数 $alpha,beta,gamma$，并求该方程的通解.
#ezexam.solution(show-number: false)[
将特解代入并比较 $e^(2x)$、$e^x$、$x e^x$ 的系数，得
$ cases(4+2alpha+beta=0,3+2alpha+beta=gamma,1+alpha+beta=0). $
解得 $alpha=-3$、$beta=2$、$gamma=-1$. 齐次方程的特征根为1和2，且 $x e^x$ 为非齐次方程的一个特解，故通解为
$ y=C_1 e^x+C_2 e^(2x)+x e^x. $
]
]

#ezexam.question(label: n => [1994 数三 6])[
求微分方程 $y''+a^2 y=sin x$ 的通解，其中常数 $a>0$.
#ezexam.solution(show-number: false)[
对应齐次通解为 $C_1 cos(a x)+C_2 sin(a x)$. 当 $a≠1$ 时，待定系数法得特解 $sin x/(a^2-1)$；当 $a=1$ 时，特解为 $-x cos x/2$. 故
$ y=cases(C_1 cos(a x)+C_2 sin(a x)+sin x/(a^2-1) & quad a≠1,C_1 cos x+C_2 sin x-x cos x/2 & quad a=1). $
]
]

#ezexam.question(label: n => [1994 数四 4])[
设函数 $y=y(x)$ 满足条件 $cases(y''+4y'+4y=0,y(0)=2, y'(0)=-4)$，求广义积分 $integral_0^infinity y(x)dif x$.
#ezexam.solution(show-number: false)[
特征方程有二重根 $-2$，通解为 $(C_1+C_2 x)e^(-2x)$. 由初值得 $C_1=2$、$C_2=0$，故积分为 $integral_0^infinity 2e^(-2x)dif x=1$.
]
]

#ezexam.question(label: n => [1995 数三 1（2）])[
微分方程 $y''+y=-2x$ 的通解为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
齐次解为 $C_1 cos x+C_2 sin x$，特解为 $-2x$，故 $y=-2x+C_1 cos x+C_2 sin x$.
]
]

#ezexam.question(label: n => [1996 数一 1（3）])[
微分方程 $y''-2y'+2y=e^x$ 的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
特征根为 $1±i$，特解可取 $e^x$，故 $y=e^x (C_1 cos x+C_2 sin x+1)$.
]
]

#ezexam.question(label: n => [1996 数三 1（3）])[
微分方程 $y''+2y'+5y=0$ 的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
特征根为 $-1±2i$，故 $y=e^(-x)(C_1 cos 2x+C_2 sin 2x)$.
]
]

#ezexam.question(label: n => [1996 数三 3（5）])[
求微分方程 $y''+y'=x^2$ 的通解.
#ezexam.solution(show-number: false)[
齐次通解为 $C_1+C_2 e^(-x)$，设多项式特解为 $a x^3+b x^2+c x$，代入得 $a=1/3,b=-1,c=2$. 故 $y=x^3/3-x^2+2x+C_1+C_2 e^(-x)$.
]
]

#ezexam.question(label: n => [1999 数一 1（3）、数二 1（5）])[
$y''-4y=e^(2x)$ 的通解为 $y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$C_1 e^(-2x)+(C_2+frac(1,4)x)e^(2x)$，其中 $C_1,C_2$ 为任意常数.
]
]

#ezexam.question(label: n => [2000 数三 3])[
求微分方程 $y''-2y'-e^(2x)=0$ 满足条件 $y(0)=1,y'(0)=1$ 的解.
#ezexam.solution(show-number: false)[
齐次方程 $y''-2y'=0$ 的特征方程为
$ lambda^2-2lambda=0. $
由此求得特征根 $lambda_1=0,lambda_2=2$. （1分）

对应齐次方程的通解为 $overline(y)=C_1+C_2 e^(2x)$. （2分）

设非齐次方程的特解为 $y^*=A x e^(2x)$，则 （3分）
$ (y^*)'=(A+2A x)e^(2x),quad (y^*)''=4A(1+x)e^(2x). $
代入原方程，求得 $A=frac(1,2)$，从而 $y^*=frac(1,2)x e^(2x)$. 于是，原方程的通解为
$ y=overline(y)+y^*=C_1+(C_2+frac(1,2)x)e^(2x). quad "（5分）" $
将 $y(0)=1$ 和 $y'(0)=1$ 代入通解，求得 $C_1=frac(3,4),C_2=frac(1,4)$. 从而，所求解为
$ y=frac(3,4)+frac(1,4)(1+2x)e^(2x). quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数二 2（5）])[
具有特解 $y_1=e^(-x),y_2=2x e^(-x),y_3=3e^x$ 的3阶常系数齐次线性微分方程是（　）.
#choices[$y'''-y''-y'+y=0$.][$y'''+y''-y'-y=0$.][$y'''-6y''+11y'-6y=0$.][$y'''-2y''-y'+2y=0$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2001 数一 1（1）])[
设 $y=e^x (C_1 sin x+C_2 cos x)$（$C_1,C_2$ 为任意常数）为某二阶常系数线性齐次微分方程的通解，则该方程为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y''-2y'+2y=0$.
]
]

#ezexam.question(label: n => [2004 数二 11])[
微分方程 $y''+y=x^2+1+sin x$ 的特解形式可设为
#choices([$y^*=a x^2+b x+c+x(A sin x+B cos x)$.],[$y^*=x(a x^2+b x+c+A sin x+B cos x)$.],[$y^*=a x^2+b x+c+A sin x$.],[$y^*=a x^2+b x+c+A cos x$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2006 数二 10])[
函数 $y=C_1 e^x+C_2 e^(-2x)+x e^x$ 满足的一个微分方程是
#choices([$y''-y'-2y=3x e^x$.],[$y''-y'-2y=3e^x$.],[$y''+y'-2y=3x e^x$.],[$y''+y'-2y=3e^x$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2007 数一 13、数二 14])[
二阶常系数非齐次线性微分方程 $y''-4y'+3y=2e^(2x)$ 的通解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$C_1 e^(3x)+C_2 e^x-2e^(2x)$.
]
]

#ezexam.question(label: n => [2008 数一 3、数二 3])[
在下列微分方程中，以 $y=C_1 e^x+C_2 cos 2x+C_3 sin 2x$（$C_1,C_2,C_3$ 为任意常数）为通解的是（　）.
#choices([$y'''+y''-4y'-4y=0$], [$y'''+y''+4y'+4y=0$], [$y'''-y''-4y'+4y=0$], [$y'''-y''+4y'-4y=0$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2009 数一 10])[
若二阶常系数线性齐次微分方程 $y''+a y'+b y=0$ 的通解为 $y=(C_1+C_2 x)e^x$，则非齐次方程 $y''+a y'+b y=x$ 满足条件 $y(0)=2,y'(0)=0$ 的解为 $y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$x(1-e^x)+2$.
]
]

#ezexam.question(label: n => [2010 数一 15])[
求微分方程 $y''-3y'+2y=2x e^x$ 的通解.
#ezexam.solution(show-number: false)[
解　对应齐次方程 $y''-3y'+2y=0$ 的两个特征根为 $r_1=1,r_2=2$，其通解为 $Y=C_1 e^x+C_2 e^(2x)$. 设原方程的特解形式为 $y^*=x(a x+b)e^x$，则
$ (y^*)'=[a x^2+(2a+b)x+b]e^x, $
$ (y^*)''=[a x^2+(4a+b)x+2a+2b]e^x, $
代入原方程得 $a=-1,b=-2$，故所求通解为 $y=C_1 e^x+C_2 e^(2x)-x(x+2)e^x$.
]
]

#ezexam.question(label: n => [2010 数二 9])[
3阶常系数线性齐次微分方程 $y'''-2y''+y'-2y=0$ 的通解为 $y=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$C_1 e^(2x)+C_2 cos x+C_3 sin x$.
]
]

#ezexam.question(label: n => [2011 数二 4])[
微分方程 $y''-lambda^2 y=e^(lambda x)+e^(-lambda x)(lambda>0)$ 的特解形式为
#choices([$a(e^(lambda x)+e^(-lambda x))$.],[$a x(e^(lambda x)+e^(-lambda x))$.],[$x(a e^(lambda x)+b e^(-lambda x))$.],[$x^2(a e^(lambda x)+b e^(-lambda x))$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2013 数三 12])[
微分方程 $y''-y'+1/4 y=0$ 的通解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(C_1+C_2 x)e^(x/2)$.
]
]

#ezexam.question(label: n => [2015 数一 2])[
设 $y=1/2 e^(2x)+(x-1/3)e^x$ 是二阶常系数非齐次线性微分方程 $y''+a y'+b y=c e^x$ 的一个特解，则
#choices([$a=-3,b=2,c=-1$.], [$a=3,b=2,c=-1$.], [$a=-3,b=2,c=1$.], [$a=3,b=2,c=1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2015 数二 12、数三 12])[
设函数 $y=y(x)$ 是微分方程 $y''+y'-2y=0$ 的解，且在 $x=0$ 处 $y(x)$ 取得极值 3，则 $y(x)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2e^x+e^(-2x)$.
]
]

#ezexam.question(label: n => [2016 数一 16])[
设函数 $y(x)$ 满足方程 $y''+2y'+k y=0$，其中 $0<k<1$.

（Ⅰ）证明：反常积分 $integral_0^infinity y(x)dif x$ 收敛；

（Ⅱ）若 $y(0)=1,y'(0)=1$，求 $integral_0^infinity y(x)dif x$ 的值.
#ezexam.solution(show-number: false)[
（Ⅰ）微分方程 $y''+2y'+k y=0$ 的特征方程为 $lambda^2+2lambda+k=0$. 解得 $lambda_1=-1+sqrt(1-k),lambda_2=-1-sqrt(1-k)$. 因为 $0<k<1$，所以 $lambda_1<0,lambda_2<0$，从而 $integral_0^infinity e^(lambda_1 x)dif x$ 与 $integral_0^infinity e^(lambda_2 x)dif x$ 收敛. 由于 $lambda_1!=lambda_2$，所以 $y(x)=C_1 e^(lambda_1 x)+C_2 e^(lambda_2 x)$，其中 $C_1$ 与 $C_2$ 是任意常数. 综上可知，反常积分 $integral_0^infinity y(x)dif x$ 收敛.
（Ⅱ）由（Ⅰ）知，$lambda_1<0,lambda_2<0$，所以
$ lim_(x->+infinity)y(x)=lim_(x->+infinity)(C_1 e^(lambda_1 x)+C_2 e^(lambda_2 x))=0, $
$ lim_(x->+infinity)y'(x)=lim_(x->+infinity)(C_1 lambda_1 e^(lambda_1 x)+C_2 lambda_2 e^(lambda_2 x))=0. $
又 $y(0)=1,y'(0)=1$，所以
$ integral_0^infinity y(x)dif x&=integral_0^infinity[-1/k(y''(x)+2y'(x))]dif x \
&=-1/k(y'(x)+2y(x))|_0^infinity \
&=3/k. $
]
]

#ezexam.question(label: n => [2017 数一 10])[
微分方程 $y''+2y'+3y=0$ 的通解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e^(-x)(C_1 cos(sqrt(2)x)+C_2 sin(sqrt(2)x))$.
]
]

#ezexam.question(label: n => [2017 数二 4])[
微分方程 $y''-4y'+8y=e^(2x)(1+cos 2x)$ 的特解可设为 $y=$（　）.
#choices([$A e^(2x)+e^(2x)(B cos 2x+C sin 2x)$],[$A x e^(2x)+e^(2x)(B cos 2x+C sin 2x)$],[$A e^(2x)+x e^(2x)(B cos 2x+C sin 2x)$],[$A x e^(2x)+x e^(2x)(B cos 2x+C sin 2x)$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2019 数二 4、数三 3])[
已知微分方程 $y''+a y'+b y=c e^x$ 的通解为 $y=(C_1+C_2 x)e^(-x)+e^x$，则 $a,b,c$ 依次为（　）.
#choices([$1,0,1$.],[$1,0,2$.],[$2,1,3$.],[$2,1,4$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2020 数二 13])[
设 $y=y(x)$ 满足 $y''+2y'+y=0$，且 $y(0)=0,y'(0)=1$，则 $integral_0^infinity y(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$1$.
]
]

#ezexam.question(label: n => [2020 数三 17])[
设函数 $y=f(x)$ 满足 $y''+2y'+5y=0$，且 $f(0)=1,f'(0)=-1$.

（1）求 $f(x)$ 的表达式；

（2）设 $a_n=integral_(n pi)^infinity f(x)dif x$，求 $sum_(n=1)^infinity a_n$.
#ezexam.solution(show-number: false)[
（1）特征方程 $r^2+2r+5=0$，通解为 $y=e^(-x)(C_1 cos 2x+C_2 sin 2x)$. 由初值条件得 $C_1=1,C_2=0$，故 $f(x)=e^(-x)cos 2x$.

（2）两次分部积分得
$ a_n=integral_(n pi)^infinity e^(-x)cos 2x dif x=e^(-n pi)-4a_n. $
故 $a_n=e^(-n pi)/5$，从而
$ sum_(n=1)^infinity a_n=e^(-pi)/(5(1-e^(-pi)))=1/(5(e^pi-1)). $
]
]

#ezexam.question(label: n => [2021 数二 15])[
微分方程 $y^((3))-y=0$ 的通解为 $y=$#fillin[].
#ezexam.solution(show-number: false)[
$C_1 e^x+C_2 e^(-x/2)cos(sqrt(3)x/2)+C_3 e^(-x/2)sin(sqrt(3)x/2)$.
]
]

#ezexam.question(label: n => [2022 数二 14])[
微分方程 $y^((3))-2y''+5y'=0$ 的通解 $y(x)=$#fillin[].
#ezexam.solution(show-number: false)[
$C_1 e^x cos 2x+C_2 e^x sin 2x+C_3$. 分析　本题考查高阶常系数齐次线性微分方程的解的结构. 解　特征方程为 $lambda^3-2lambda^2+5lambda=0$，根为0、$1+2i$、$1-2i$，所以通解为上述表达式. 典型错误　特征方程或特征根计算错误；通解形式写错.
]
]

#ezexam.question(label: n => [2023 数一 2、数二 4、数三 3])[
若微分方程 $y''+a y'+b y=0$ 的解在 $(-infinity,+infinity)$ 上有界，则（　）.
#choices([$a<0,b>0$.],[$a>0,b>0$.],[$a=0,b>0$.],[$a=0,b<0$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2025 数二 3])[
如果对微分方程 $y''-2a y'+(a+2)y=0$ 的任一解 $y(x)$，反常积分 $integral_0^(+infinity) y(x) dif x$ 均收敛，那么 $a$ 的取值范围是（　）.
#choices([$(-2,-1]$],[$(-infinity,-1]$],[$(-2,0)$],[$(-infinity,0)$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2026 数三 14])[
微分方程 $y''-2y'=e^x$ 满足条件 $y(0)=1,y'(0)=1$ 的解为 $y=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$e^(2x)-e^x+1$.
]
]

*欧拉方程*

#ezexam.question(label: n => [2004 数一 4])[
欧拉方程 $x^2 (dif^2 y)/(dif x^2)+4x (dif y)/(dif x)+2y=0 (x>0)$ 的通解为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$y=C_1/x+C_2/x^2$.
]
]

#ezexam.question(label: n => [2021 数一 13])[
欧拉方程 $x^2 y''+x y'-4y=0$ 满足条件 $y(1)=1,y'(1)=2$ 的解为 $y=$#fillin[].
#ezexam.solution(show-number: false)[
$x^2$.
]
]

#ezexam.question(label: n => [2024 数二 18])[
设 $y(x)$ 为微分方程 $x^2 y''+x y'-9y=0$ 满足条件 $y|_(x=1)=2$，$y'|_(x=1)=6$ 的解.

（1）利用变换 $x=e^t$ 将上述方程化为常系数线性方程，并求 $y(x)$；

（2）计算 $integral_1^2 y(x)sqrt(4-x^2) dif x$.
#ezexam.solution(show-number: false)[
解　（1）$y'=(dif y)/(dif x)=e^(-t)(dif y)/(dif t)$，
$ y''=(dif(e^(-t)(dif y)/(dif t)))/(dif x)=e^(-2t)(dif^2 y)/(dif t^2)-e^(-2t)(dif y)/(dif t). $
将 $y',y''$ 代入方程 $x^2 y''+x y'-9y=0$，化简得 $(dif^2 y)/(dif t^2)-9y=0$，解得
$ y=C_1 e^(3t)+C_2 e^(-3t)=C_1 x^3+C_2/x^3. $
由已知 $y|_(x=1)=2$，$y'|_(x=1)=6$，得 $C_1=2,C_2=0$，所以 $y(x)=2x^3$.

（2）令 $x=2sin theta$（$pi/6<=theta<=pi/2$），则
$ integral_1^2 y(x)sqrt(4-x^2) dif x=integral_1^2 2x^3 sqrt(4-x^2) dif x $
$ =64 integral_(pi/6)^(pi/2) sin^3 theta cos^2 theta dif theta $
$ =-64 integral_(pi/6)^(pi/2) (cos^2 theta-cos^4 theta) dif(cos theta) $
$ =-64(1/3 cos^3 theta-1/5 cos^5 theta)|_(pi/6)^(pi/2)=(22sqrt(3))/5. $
]
]

*补充题目*

#ezexam.question(label: n => [1997 数二 3（4）])[
求微分方程 $(3x^2+2x y-y^2)dif x+(x^2-2x y)dif y=0$ 的通解.
#ezexam.solution(show-number: false)[
该式是全微分：$dif(x^3+x^2 y-x y^2)=0$. 因此通解为 $x^3+x^2 y-x y^2=C$.
]
]

#ezexam.question(label: n => [1999 数二 5])[
求初值问题 $cases((y+sqrt(x^2+y^2))dif x-x dif y=0 quad (x>0),y|_(x=1)=0)$ 的解.
#ezexam.solution(show-number: false)[
原方程可化为 $frac(dif y,dif x)=frac(y+sqrt(x^2+y^2),x)$，令 $y=x u$，得
$ u+x frac(dif u,dif x)=u+sqrt(1+u^2), quad "（3分）" $
即 $frac(dif u,sqrt(1+u^2))=frac(dif x,x)$. 解得
$ ln(u+sqrt(1+u^2))=ln(C x), quad "（5分）" $
其中 $C>0$ 为任意常数，从而 $u+sqrt(1+u^2)=C x$，即 $frac(y,x)+sqrt(1+frac(y^2,x^2))=C x$，亦即
$ y+sqrt(x^2+y^2)=C x^2. quad "（6分）" $
将 $y|_(x=1)=0$ 代入，得 $C=1$，故初值问题的解为 $y+sqrt(x^2+y^2)=x^2$，化简得
$ y=frac(1,2)x^2-frac(1,2). quad "（7分）" $
注：不化简不扣分.
]
]

#ezexam.question(label: n => [2001 数二 5])[
设 $rho=rho(x)$ 是抛物线 $y=sqrt(x)$ 上任一点 $M(x,y) (x>=1)$ 处的曲率半径，$s=s(x)$ 是该抛物线上介于点 $A(1,1)$ 与 $M$ 之间的弧长，计算 $3rho (dif^2 rho)/(dif s^2)-((dif rho)/(dif s))^2$ 的值.（在直角坐标系下曲率公式为 $K=|y''|/(1+y'^2)^(3/2)$）
#ezexam.solution(show-number: false)[
*解* $y'=1/(2sqrt(x))$，$y''=-1/(4sqrt(x^3))$，抛物线在点 $M(x,y)$ 处的曲率半径
$ rho=rho(x)=1/K=(1+y'^2)^(3/2)/|y''|=1/2 (4x+1)^(3/2). $
抛物线上 $overparen(A M)$ 的弧长
$ s=s(x)=integral_1^x sqrt(1+y'^2) dif x=integral_1^x sqrt(1+1/(4x)) dif x. $
故
$ (dif rho)/(dif s)&=frac((dif rho)/(dif x),(dif s)/(dif x))=(1/2 dot 3/2 (4x+1)^(1/2) dot 4)/sqrt(1+1/(4x))=6sqrt(x), \
(dif^2 rho)/(dif s^2)&=(dif)/(dif x)((dif rho)/(dif s))dot frac(1,(dif s)/(dif x))=6/(2sqrt(x))dot 1/sqrt(1+1/(4x))=6/sqrt(4x+1). $
因此
$ 3rho (dif^2 rho)/(dif s^2)-((dif rho)/(dif s))^2=3dot 1/2 (4x+1)^(3/2) dot 6/sqrt(4x+1)-36x=9. $
]
]

#ezexam.question(label: n => [2002 数一 7、数三 7])[
（1）验证函数 $y(x)=1+x^3/(3!)+x^6/(6!)+x^9/(9!)+dots+x^(3n)/((3n)!)+dots (-infinity<x<+infinity)$ 满足微分方程 $y''+y'+y=e^x$；

（2）利用（1）的结果求幂级数 $sum_(n=0)^infinity x^(3n)/((3n)!)$ 的和函数.
#ezexam.solution(show-number: false)[
*解* （1）因为
$ y(x)=1+x^3/(3!)+x^6/(6!)+x^9/(9!)+dots+x^(3n)/((3n)!)+dots, \
y'(x)=x^2/(2!)+x^5/(5!)+x^8/(8!)+dots+x^(3n-1)/((3n-1)!)+dots, \
y''(x)=x+x^4/(4!)+x^7/(7!)+dots+x^(3n-2)/((3n-2)!)+dots, $
所以 $y''+y'+y=e^x$.

（2）与 $y''+y'+y=e^x$ 相应的齐次微分方程为 $y''+y'+y=0$，其特征方程为 $lambda^2+lambda+1=0$，特征根为 $lambda_(1,2)=-1/2 plus.minus sqrt(3)/2 i$. 因此齐次微分方程的通解为
$ Y=e^(-x/2)[C_1 cos(sqrt(3)/2 x)+C_2 sin(sqrt(3)/2 x)]. $
设非齐次微分方程的特解为 $y^*=A e^x$，将 $y^*$ 代入方程 $y''+y'+y=e^x$ 得 $A=1/3$，于是 $y^*=1/3 e^x$，方程通解为
$ y=Y+y^*=e^(-x/2)[C_1 cos(sqrt(3)/2 x)+C_2 sin(sqrt(3)/2 x)]+1/3 e^x. $
当 $x=0$ 时，有
$ cases(y(0)=1=C_1+1/3,y'(0)=0=-1/2 C_1+sqrt(3)/2 C_2+1/3); $
由此，得 $C_1=2/3,C_2=0$. 于是幂级数 $sum_(n=0)^infinity x^(3n)/((3n)!)$ 的和函数为
$ y(x)=2/3 e^(-x/2)cos(sqrt(3)/2 x)+1/3 e^x quad (-infinity<x<+infinity). $
]
]

#ezexam.question(label: n => [2021 数三 20])[
设 $n$ 为正整数，$y=y_n(x)$ 是微分方程 $x y'-(n+1)y=0$ 满足条件 $y_n(1)=1/(n(n+1))$ 的解.

（1）求 $y_n(x)$；

（2）求级数 $sum_(n=1)^infinity y_n(x)$ 的收敛域及和函数.
#ezexam.solution(show-number: false)[
（1）分离变量得 $dif y/y=(n+1)dif x/x$，故 $y=C x^(n+1)$. 由初值条件得 $y_n(x)=x^(n+1)/(n(n+1))$.

（2）比值法得收敛半径为1，两端点的级数均收敛，所以收敛域为 $[-1,1]$. 在 $-1<=x<1$ 上，利用 $sum_(n=1)^infinity x^n/n=-ln(1-x)$，积分得
$ S(x)=-integral_0^x ln(1-t)dif t=x+(1-x)ln(1-x). $
在 $x=1$ 时，$S(1)=sum_(n=1)^infinity 1/(n(n+1))=1$. 因而和函数为
$ S(x)=cases(x+(1-x)ln(1-x) & -1<=x<1,1 & x=1). $
]
]

#ezexam.question(label: n => [2022 数二 12])[
已知函数 $y=y(x)$ 由方程 $x^2+x y+y^3=3$ 确定，则 $y''(1)=$#fillin[].
#ezexam.solution(show-number: false)[
$-31/32$. 分析　本题考查隐函数求导. 解　方程给出 $y(1)+y(1)^3=2$，所以 $y(1)=1$. 求导得 $2x+y+x y'+3y^2 y'=0$，代入得 $y'(1)=-3/4$. 再次求导得 $2+2y'+(x+3y^2)y''+6y(y')^2=0$，代入初值得 $y''(1)=-31/32$. 典型错误　二阶求导出错；代数方程计算错误.
]
]
