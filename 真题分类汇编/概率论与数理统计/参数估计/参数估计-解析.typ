#import "../../template.typ": collection
#show: collection.with(title: "参数估计分类汇编", subject: "参数估计")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：参数估计

#ezexam.question(label: n => [1991 数四 十四])[
设总体 $X$ 的概率密度为
$ p(x;lambda)=cases(lambda alpha x^(alpha-1)e^(-lambda x^alpha)&x>0,0&x<=0), $
其中 $lambda>0$ 是未知参数，$alpha>0$ 是已知常数. 试根据来自总体 $X$ 的简单随机样本 $X_1,X_2,dots,X_n$，求 $lambda$ 的最大似然估计量 $hat(lambda)$.
#ezexam.solution(show-number: false)[
似然函数为
$ L(lambda)=(lambda alpha)^n e^(-lambda sum_(i=1)^n X_i^alpha) product_(i=1)^n X_i^(alpha-1). $
对数似然方程为 $dif/(dif lambda)ln L=n/lambda-sum_(i=1)^n X_i^alpha=0$，故
$ hat(lambda)=n/(sum_(i=1)^n X_i^alpha). $
又 $dif^2/(dif lambda^2)ln L=-n/lambda^2<0$，故该驻点确为最大值点.
]
]

#ezexam.question(label: n => [1992 数三 2（5）])[
设 $n$ 个随机变量 $X_1,X_2,dots,X_n$ 独立同分布，$D(X_1)=sigma^2,overline(X)=1/n sum_(i=1)^n X_i,S^2=1/(n-1)sum_(i=1)^n (X_i-overline(X))^2$，则（　）.
#choices([$S$ 是 $sigma$ 的无偏估计量.],[$S$ 是 $sigma$ 的最大似然估计量.],[$S$ 是 $sigma$ 的相合估计量（即一致估计量）.],[$S$ 与 $overline(X)$ 相互独立.])
#ezexam.solution(show-number: false)[
选 C，理由如下：
① $S^2$ 是 $sigma^2$ 的无偏估计，但 $S$ 不是 $sigma$ 的无偏估计，排除 A.
② 若总体为正态分布 $N(mu,sigma^2)$，则 $frac(n-1,n)S^2$ 是 $sigma^2$ 的最大似然估计，即 $sqrt(frac(n-1,n))S$ 是 $sigma$ 的最大似然估计，排除 B.
③ 若总体为正态分布，$overline(X)$ 与 $S^2$ 独立；一般总体不能保证独立，排除 D.
$S^2$ 是 $sigma^2$ 的相合估计，所以 $S$ 是 $sigma$ 的相合估计.
]
]

#ezexam.question(label: n => [1993 数四 1（5）])[
设总体 $X$ 的方差为1，根据来自 $X$ 的容量为100的简单随机样本，测得样本均值为5，则 $X$ 的数学期望的置信度近似等于0.95的置信区间为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由中心极限定理，近似置信区间为 $5±1.96/sqrt(100)$，即 $(4.804,5.196)$；采用正态临界值2近似时为 $(4.8,5.2)$.
]
]

#ezexam.question(label: n => [1996 数四 1（5）])[
由正态总体 $X∼N(mu,0.9^2)$ 抽取容量为9的简单随机样本，得样本均值 $overline(X)=5$，则未知参数 $mu$ 的置信度为0.95的置信区间是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
已知标准差，区间为 $overline(X)±1.96 times 0.9/sqrt(9)$，即 $(4.412,5.588)$.
]
]

#ezexam.question(label: n => [1997 数一 10])[
设总体 $X$ 的概率密度为 $f(x)=cases((theta+1)x^theta & quad 0<x<1,0 & quad "其它")$，其中 $theta>-1$ 是未知参数.$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的一个容量为 $n$ 的简单随机样本. 分别用矩估计法和极大似然估计法求 $theta$ 的估计量.
#ezexam.solution(show-number: false)[
由 $E X=(theta+1)/(theta+2)$，令其等于 $overline(X)$，得矩估计量
$ hat(theta)_M=(2overline(X)-1)/(1-overline(X)). $
在样本值均处于 $(0,1)$ 时，对数似然为 $ell(theta)=n ln(theta+1)+theta sum_(i=1)^n ln x_i$. 令 $ell'(theta)=n/(theta+1)+sum ln x_i=0$，且 $ell''(theta)<0$，得极大似然估计量
$ hat(theta)_L=-1-n/(sum_(i=1)^n ln X_i). $
]
]

#ezexam.question(label: n => [1999 数一 十三])[
设总体 $X$ 的概率密度为
$ f(x)=cases(frac(6x,theta^3)(theta-x) & quad 0<x<theta,0 & quad "其他"), $
$X_1,X_2,dots,X_n$ 是取自总体 $X$ 的简单随机样本.

（1）求 $theta$ 的矩估计量 $hat(theta)$；

（2）求 $hat(theta)$ 的方差 $D(hat(theta))$.
#ezexam.solution(show-number: false)[
（1）
$ E(X)=integral_(-infinity)^infinity x f(x)dif x=integral_0^theta frac(6x^2,theta^3)(theta-x)dif x=frac(theta,2). quad "（2分）" $
记 $overline(X)=frac(1,n)sum_(i=1)^n X_i$，令 $frac(theta,2)=overline(X)$，得 $theta$ 的矩估计量为
$ hat(theta)=2overline(X). quad "（3分）" $
（2）由于
$ E(X^2)&=integral_(-infinity)^infinity x^2 f(x)dif x=integral_0^theta frac(6x^3,theta^3)(theta-x)dif x=frac(6theta^2,20), \
D(X)&=E(X^2)-[E(X)]^2=frac(6theta^2,20)-(frac(theta,2))^2=frac(theta^2,20), quad "（5分）" $
所以 $hat(theta)=2overline(X)$ 的方差为
$ D(hat(theta))=D(2overline(X))=4D(overline(X))=frac(4,n)D(X)=frac(theta^2,5n). quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数一 十三])[
设某种元件的使用寿命 $X$ 的概率密度为
$ f(x;theta)=cases(2e^(-2(x-theta)) quad x>=theta,0 quad x<theta), $
其中 $theta>0$ 为未知参数. 又设 $x_1,x_2,dots,x_n$ 是 $X$ 的一组样本观测值，求参数 $theta$ 的最大似然估计值.
#ezexam.solution(show-number: false)[
似然函数为
$ L(theta)=L(x_1,x_2,dots,x_n;theta)=cases(2^n e^(-2sum_(i=1)^n (x_i-theta)) quad x_i>=theta quad (i=1,2,dots,n),0 quad "其他"). quad "（2分）" $
当 $x_i>=theta$（$i=1,2,dots,n$）时，$L(theta)>0$，取对数，得
$ ln L(theta)=n ln 2-2sum_(i=1)^n (x_i-theta). $
因为 $frac(dif ln L(theta),dif theta)=2n>0$，所以 $L(theta)$ 单调增加. （4分）

由于 $theta$ 必须满足 $theta<=x_i$（$i=1,2,dots,n$），因此当 $theta$ 取 $x_1,x_2,dots,x_n$ 中的最小值时，$L(theta)$ 取最大值. 所以 $theta$ 的最大似然估计值为
$ hat(theta)=min(x_1,x_2,dots,x_n). quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数三 11])[
假设0.50，1.25，0.80，2.00是来自总体 $X$ 的简单随机样本值. 已知 $Y=ln X$ 服从正态分布 $N(mu,1)$.

（1）求 $X$ 的数学期望 $E X$（记 $E X$ 为 $b$）；

（2）求 $mu$ 的置信度为0.95的置信区间；

（3）利用上述结果求 $b$ 的置信度为0.95的置信区间.
#ezexam.solution(show-number: false)[
（1）$Y$ 的概率密度为
$ f(y)=frac(1,sqrt(2pi))e^(-frac((y-mu)^2,2)),quad -infinity<y<+infinity. $
于是，（令 $t=y-mu$）
$ b=E X=E e^Y&=frac(1,sqrt(2pi))integral_(-infinity)^(+infinity)e^y e^(-frac((y-mu)^2,2))dif y quad "（2分）" \
&=frac(1,sqrt(2pi))integral_(-infinity)^(+infinity)e^(t+mu)e^(-frac(1,2)t^2)dif t \
&=e^(mu+frac(1,2))integral_(-infinity)^(+infinity)frac(1,sqrt(2pi))e^(-frac(1,2)(t-1)^2)dif t quad "（3分）" \
&=e^(mu+frac(1,2)). quad "（4分）" $
（2）当置信度 $1-alpha=0.95$ 时，$alpha=0.05$. 标准正态分布的水平为 $alpha=0.05$ 的双侧分位数等于1.96. 故由 $overline(Y) tilde N(mu,1/4)$，可得参数 $mu$ 的0.95置信区间为
$ (overline(Y)-1.96times frac(1,sqrt(4)),overline(Y)+1.96times frac(1,sqrt(4)))=(overline(Y)-0.98,overline(Y)+0.98). quad "（*）" quad "（5分）" $
其中 $overline(Y)$ 表示总体 $Y$ 的样本均值，于是，将
$ overline(Y)=frac(1,4)(ln 0.5+ln 0.8+ln 1.25+ln 2)=frac(1,4)ln 1=0 $
代入区间（\*）式的端点，得参数 $mu$ 的0.95置信区间为
$ (-0.98,0.98). quad "（6分）" $
（3）由 $e^x$ 的严格递增性，可见 $b$ 的置信度为0.95的置信区间为 $(e^(-0.48),e^(1.48))$. （8分）
]
]

#ezexam.question(label: n => [2001 数一 1（5）])[
设随机变量 $X$ 的方差为2，则根据切比雪夫不等式有估计 $P{|X-E(X)|>=2}<=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(1,2)$.
]
]

#ezexam.question(label: n => [2002 数一 12])[
设总体 $X$ 的概率分布为
#table(columns:5,[$X$],[0],[1],[2],[3],[$P$],[$theta^2$],[$2theta (1-theta)$],[$theta^2$],[$1-2theta$])
其中 $theta (0<theta<1/2)$ 是未知参数，利用总体 $X$ 的如下样本值

3，1，3，0，3，1，2，3，

求 $theta$ 的矩估计值和最大似然估计值.
#ezexam.solution(show-number: false)[
*解*
$ E X=0times theta^2+1times 2theta (1-theta)+2times theta^2+3times (1-2theta)=3-4theta, \
overline(x)=1/8 times (3+1+3+0+3+1+2+3)=2. $
令 $E X=overline(x)$，即 $3-4theta=2$，解得 $theta$ 的矩估计值为 $hat(theta)=1/4$. 对于给定的样本值，似然函数为
$ L(theta)=4theta^6(1-theta)^2(1-2theta)^4. \
ln L(theta)=ln 4+6ln theta+2ln(1-theta)+4ln(1-2theta), \
(dif ln L(theta))/(dif theta)=6/theta-2/(1-theta)-8/(1-2theta)=(6-28theta+24theta^2)/(theta (1-theta)(1-2theta)), $
令 $(dif ln L(theta))/(dif theta)=0$，解得 $theta_(1,2)=(7plus.minus sqrt(13))/12$. 因 $(7+sqrt(13))/12>1/2$ 不合题意，所以 $theta$ 的最大似然估计为
$ hat(theta)=(7-sqrt(13))/12. $
]
]

#ezexam.question(label: n => [2002 数三 1（5）])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(e^(-(x-theta)) & x>=theta,0 & x<theta), $
而 $X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，则未知参数 $theta$ 的矩估计量为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/n sum_(i=1)^n X_i-1$. 注：答 $overline(X)-1$ 者也对.
]
]

#ezexam.question(label: n => [2003 数一 1（6）])[
已知一批零件的长度 $X$（单位：cm）服从正态分布 $N(mu,1)$，从中随机地抽取16个零件，得到长度的平均值为40（cm），则 $mu$ 的置信度为0.95的置信区间是#fillin(len: 4em)[].

（注：标准正态分布函数值 $Phi(1.96)=0.975,Phi(1.645)=0.95$.）
#ezexam.solution(show-number: false)[
$(39.51,40.49)$.
]
]

#ezexam.question(label: n => [2003 数一 12])[
设总体 $X$ 的概率密度为
$ f(x)=cases(2e^(-2(x-theta)) & x>theta,0 & x<=theta). $
其中 $theta>0$ 是未知参数. 从总体 $X$ 中抽取简单随机样本 $X_1,X_2,dots,X_n$，记 $hat(theta)=min(X_1,X_2,dots,X_n)$.

（1）求总体 $X$ 的分布函数 $F(x)$；

（2）求统计量 $hat(theta)$ 的分布函数 $F_(hat(theta))(x)$；

（3）如果用 $hat(theta)$ 作为 $theta$ 的估计量，讨论它是否具有无偏性.
#ezexam.solution(show-number: false)[
*解* （1）
$ F(x)=integral_(-infinity)^x f(t) dif t=cases(1-e^(-2(x-theta)) & x>theta,0 & x<=theta). $
（2）
$ F_(hat(theta))(x)&=P{hat(theta)<=x}=P{min(X_1,X_2,dots,X_n)<=x} \
&=1-P{min(X_1,X_2,dots,X_n)>x} \
&=1-P{X_1>x,X_2>x,dots,X_n>x} \
&=1-P{X_1>x}P{X_2>x}dots P{X_n>x} \
&=1-[1-F(x)]^n=cases(1-e^(-2n(x-theta)) & x>theta,0 & x<=theta). $
（3）$hat(theta)$ 的概率密度为
$ f_(hat(theta))(x)=F'_(hat(theta))(x)=cases(2n e^(-2n(x-theta)) & x>theta,0 & x<=theta). $
因为
$ E hat(theta)=integral_(-infinity)^infinity x f_(hat(theta))(x) dif x=integral_theta^infinity 2n x e^(-2n(x-theta)) dif x=theta+1/(2n)!=theta, $
所以 $hat(theta)$ 作为 $theta$ 的估计量不具有无偏性.
]
]

#ezexam.question(label: n => [2004 数一 23])[
设总体 $X$ 的分布函数为
$ F(x;beta)=cases(1-1/x^beta & x>1,0 & x<=1), $
其中未知参数 $beta>1$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，求：

（Ⅰ）$beta$ 的矩估计量；

（Ⅱ）$beta$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
解　$X$ 的概率密度为
$ f(x;beta)=cases(beta/x^(beta+1) & x>1,0 & x<=1). $
（Ⅰ）由于
$ E X=integral_(-infinity)^(+infinity) x f(x;beta) dif x=integral_1^(+infinity) x dot beta/x^(beta+1) dif x=beta/(beta-1). $
令 $beta/(beta-1)=overline(X)$，解得 $beta=overline(X)/(overline(X)-1)$，所以参数 $beta$ 的矩估计量为 $hat(beta)=overline(X)/(overline(X)-1)$.

（Ⅱ）似然函数为
$ L(beta)=product_(i=1)^n f(x_i;beta)=cases(beta^n/(x_1 x_2 dots x_n)^(beta+1) & x_i>1 (i=1,2,dots,n),0 & #text[其他]). $
当 $x_i>1 (i=1,2,dots,n)$ 时，$L(beta)>0$，取对数得
$ ln L(beta)=n ln beta-(beta+1)sum_(i=1)^n ln x_i, $
两边对 $beta$ 求导，得
$ (dif ln L(beta))/(dif beta)=n/beta-sum_(i=1)^n ln x_i. $
令 $(dif ln L(beta))/(dif beta)=0$，可得 $beta=n/(sum_(i=1)^n ln x_i)$，
故 $beta$ 的最大似然估计量为 $hat(beta)=n/(sum_(i=1)^n ln X_i)$.
]
]

#ezexam.question(label: n => [2004 数三 23])[
设随机变量 $X$ 的分布函数为
$ F(x;alpha,beta)=cases(1-(alpha/x)^beta & x>alpha,0 & x<=alpha), $
其中参数 $alpha>0,beta>1$. 设 $X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，

（Ⅰ）当 $alpha=1$ 时，求未知参数 $beta$ 的矩估计量；

（Ⅱ）当 $alpha=1$ 时，求未知参数 $beta$ 的最大似然估计量；

（Ⅲ）当 $beta=2$ 时，求未知参数 $alpha$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
解　当 $alpha=1$ 时，$X$ 的概率密度为
$ f(x;beta)=cases(beta/x^(beta+1) & x>1,0 & x<=1). $
（Ⅰ）由于
$ E X=integral_(-infinity)^(+infinity)x f(x;beta)dif x=integral_1^(+infinity)x beta/x^(beta+1)dif x=beta/(beta-1), $
令 $beta/(beta-1)=overline(X)$，解得 $beta=overline(X)/(overline(X)-1)$，所以，参数 $beta$ 的矩估计量为 $hat(beta)=overline(X)/(overline(X)-1)$.

（Ⅱ）对于总体 $X$ 的样本值 $x_1,x_2,dots,x_n$，似然函数为
$ L(beta)=product_(i=1)^n f(x_i;beta)=cases(beta^n/(x_1 x_2 dots x_n)^(beta+1) & x_i>1 (i=1,2,dots,n),0 & #text[其他]). $
当 $x_i>1 (i=1,2,dots,n)$ 时，$L(beta)>0$，取对数得
$ ln L(beta)=n ln beta-(beta+1)sum_(i=1)^n ln x_i, $
两边对 $beta$ 求导数，得
$ (dif ln L(beta))/(dif beta)=n/beta-sum_(i=1)^n ln x_i. $
令 $(dif ln L(beta))/(dif beta)=0$，解得 $beta=n/(sum_(i=1)^n ln x_i)$，$beta$ 的最大似然估计量为 $hat(beta)=n/(sum_(i=1)^n ln X_i)$.

（Ⅲ）当 $beta=2$ 时，$X$ 的概率密度为
$ f(x;alpha)=cases((2alpha^2)/x^3 & x>alpha,0 & x<=alpha). $
对于总体 $X$ 的样本值 $x_1,x_2,dots,x_n$，似然函数为
$ L(alpha)=product_(i=1)^n f(x_i;alpha)=cases((2^n alpha^(2n))/(x_1 x_2 dots x_n)^3 & x_i>alpha (i=1,2,dots,n),0 & #text[其他]). $
当 $x_i>alpha (i=1,2,dots,n)$ 时，$alpha$ 越大，$L(alpha)$ 越大，因而 $alpha$ 的最大似然估计值为 $hat(alpha)=min{x_1,x_2,dots,x_n}$，则 $alpha$ 的最大似然估计量为 $hat(alpha)=min{X_1,X_2,dots,X_n}$.
]
]

#ezexam.question(label: n => [2005 数三 14])[
设一批零件的长度服从正态分布 $N(mu,sigma^2)$，其中 $mu,sigma^2$ 均未知. 现从中随机抽取16个零件，测得样本均值 $overline(x)=20$（cm），样本标准差 $s=1$（cm），则 $mu$ 的置信度为0.90的置信区间是
#choices([$(20-1/4 t_0.05(16),20+1/4 t_0.05(16))$.],[$(20-1/4 t_0.1(16),20+1/4 t_0.1(16))$.],[$(20-1/4 t_0.05(15),20+1/4 t_0.05(15))$.],[$(20-1/4 t_0.1(15),20+1/4 t_0.1(15))$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2005 数三 23])[
设 $X_1,X_2,dots,X_n (n>2)$ 为来自总体 $N(0,sigma^2)$ 的简单随机样本，其样本均值为 $overline(X)$. 记 $Y_i=X_i-overline(X),i=1,2,dots,n$.

（Ⅰ）求 $Y_i$ 的方差 $D Y_i,i=1,2,dots,n$；

（Ⅱ）求 $Y_1$ 与 $Y_n$ 的协方差 $op("Cov")(Y_1,Y_n)$；

（Ⅲ）若 $c(Y_1+Y_n)^2$ 是 $sigma^2$ 的无偏估计量，求常数 $c$.
#ezexam.solution(show-number: false)[
（Ⅰ）
$ D Y_i=D(X_i-overline(X))=D[(1-1/n)X_i-1/n sum_(k!=i)X_k]=(n-1)/n sigma^2,quad i=1,2,dots,n. $
（Ⅱ）
$ op("Cov")(Y_1,Y_n)&=E(Y_1-E Y_1)(Y_n-E Y_n) \
&=E(X_1-overline(X))(X_n-overline(X)) \
&=E(X_1 X_n)+E(overline(X)^2)-E(X_1 overline(X))-E(X_n overline(X)) \
&=E X_1 E X_n+D overline(X)-1/n E(X_1^2)-1/n sum_(i=2)^n E(X_1 X_i) \
&quad -1/n E(X_n^2)-1/n sum_(i=1)^(n-1)E(X_i X_n)=-1/n sigma^2. $
（Ⅲ）
$ E[c(Y_1+Y_n)^2]&=c D(Y_1+Y_n) \
&=c[D Y_1+D Y_n+2op("Cov")(Y_1,Y_n)] \
&=c((n-1)/n+(n-1)/n-2/n)sigma^2 \
&=(2(n-2))/n c sigma^2=sigma^2, $
故 $c=n/(2(n-2))$.
]
]

#ezexam.question(label: n => [2006 数一 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta & 0<x<1,1-theta & 1<=x<2,0 & #text[其他]), $
其中 $theta$ 是未知参数 $(0<theta<1)$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，记 $N$ 为样本值 $x_1,x_2,dots,x_n$ 中小于1的个数. 求 $theta$ 的最大似然估计.
#ezexam.solution(show-number: false)[
似然函数为 $L(theta)=product_(i=1)^n f(x_i;theta)=theta^N(1-theta)^(n-N)$，取对数，得
$ ln L(theta)=N ln theta+(n-N)ln(1-theta), $
两边对 $theta$ 求导，得
$ (dif ln L(theta))/(dif theta)=N/theta-(n-N)/(1-theta). $
令 $(dif ln L(theta))/(dif theta)=0$，得 $theta=N/n$，所以 $theta$ 的最大似然估计为 $hat(theta)=N/n$.
]
]

#ezexam.question(label: n => [2006 数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta & 0<x<1,1-theta & 1<=x<2,0 & #text[其他]), $
其中 $theta$ 是未知参数 $(0<theta<1)$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，记 $N$ 为样本值 $x_1,x_2,dots,x_n$ 中小于1的个数. 求：

（Ⅰ）$theta$ 的矩估计；

（Ⅱ）$theta$ 的最大似然估计.
#ezexam.solution(show-number: false)[
（Ⅰ）由于
$ E X=integral_(-infinity)^(+infinity)x f(x;theta)dif x=integral_0^1 theta x dif x+integral_1^2(1-theta)x dif x \
=1/2 theta+3/2(1-theta)=3/2-theta. $
令 $3/2-theta=overline(X)$，解得 $theta=3/2-overline(X)$，所以参数 $theta$ 的矩估计为 $hat(theta)=3/2-overline(X)$.

（Ⅱ）似然函数为 $L(theta)=product_(i=1)^n f(x_i;theta)=theta^N(1-theta)^(n-N)$，取对数，得
$ ln L(theta)=N ln theta+(n-N)ln(1-theta), $
两边对 $theta$ 求导，得
$ (dif ln L(theta))/(dif theta)=N/theta-(n-N)/(1-theta). $
令 $(dif ln L(theta))/(dif theta)=0$，得 $theta=N/n$，所以 $theta$ 的最大似然估计为 $hat(theta)=N/n$.
]
]

#ezexam.question(label: n => [2007 数一 24、数三 24])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(1/(2theta) & 0<x<theta,1/(2(1-theta)) & theta<=x<1,0 & "其他"), $
其中参数 $theta (0<theta<1)$ 未知，$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，$overline(X)$ 是样本均值.

（Ⅰ）求参数 $theta$ 的矩估计量 $hat(theta)$；

（Ⅱ）判断 $4overline(X)^2$ 是否为 $theta^2$ 的无偏估计量，并说明理由.
#ezexam.solution(show-number: false)[
解　（Ⅰ）
$ E X=integral_(-infinity)^(+infinity)x f(x;theta)dif x \
=integral_0^theta x/(2theta)dif x+integral_theta^1 x/(2(1-theta))dif x \
=1/4+theta/2. $
令 $overline(X)=E X$，即 $overline(X)=1/4+theta/2$，得 $theta$ 的矩估计量为 $hat(theta)=2overline(X)-1/2$.

（Ⅱ）因为
$ E(4overline(X)^2)=4E(overline(X)^2)=4[D overline(X)+(E overline(X))^2] \
=4[1/n D X+(1/4+1/2 theta)^2] \
=4/n D X+1/4+theta+theta^2, $
又 $D X>=0,theta>0$，所以 $E(4overline(X)^2)>theta^2$，即 $E(4overline(X)^2)!=theta^2$，因此 $4overline(X)^2$ 不是 $theta^2$ 的无偏估计量.
]
]

#ezexam.question(label: n => [2008 数一 23、数三 23])[
设 $X_1,X_2,dots,X_n$ 是总体 $N(mu,sigma^2)$ 的简单随机样本. 记
$ overline(X)=1/n sum_(i=1)^n X_i, quad S^2=1/(n-1)sum_(i=1)^n (X_i-overline(X))^2, quad T=overline(X)^2-1/n S^2. $
（Ⅰ）证明 $T$ 是 $mu^2$ 的无偏估计量；

（Ⅱ）当 $mu=0$，$sigma=1$ 时，求 $D T$.
#ezexam.solution(show-number: false)[
（Ⅰ）证　因为
$ E T=E(overline(X)^2-1/n S^2)=E overline(X)^2-1/n E S^2 \
=(E overline(X))^2+D overline(X)-1/n E S^2 \
=mu^2+sigma^2/n-sigma^2/n=mu^2, $
所以 $T$ 是 $mu^2$ 的无偏估计量.

（Ⅱ）解　当 $mu=0$，$sigma=1$ 时，有
$ D T=D(overline(X)^2-1/n S^2) quad ("注意" overline(X) "与" S^2 "独立") $
$ =D overline(X)^2+1/n^2 D S^2 \
=1/n^2 D(sqrt(n)overline(X))^2+1/n^2 dot 1/(n-1)^2 D[(n-1)S^2] \
=1/n^2 dot 2+1/n^2 dot 1/(n-1)^2 dot 2(n-1) \
=2/n^2 dot (1+1/(n-1))=2/(n(n-1)). $
]
]

#ezexam.question(label: n => [2009 数一 14])[
设 $X_1,X_2,dots,X_m$ 为来自二项分布总体 $B(n,p)$ 的简单随机样本，$overline(X)$ 和 $S^2$ 分别为样本均值和样本方差. 若 $overline(X)+k S^2$ 为 $n p^2$ 的无偏估计量，则 $k=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
−1.
]
]

#ezexam.question(label: n => [2009 数一 23])[
设总体 $X$ 的概率密度为 $f(x)=cases(lambda^2 x e^(-lambda x) quad x>0,0 quad "其他")$，其中参数 $lambda(lambda>0)$ 未知，$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本.

（Ⅰ）求参数 $lambda$ 的矩估计量；

（Ⅱ）求参数 $lambda$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$E X=integral_(-infinity)^(+infinity)x f(x)dif x=integral_0^(+infinity)lambda^2 x^2 e^(-lambda x)dif x=2/lambda$. 令 $overline(X)=E X$，即 $overline(X)=2/lambda$，得 $lambda$ 的矩估计量为 $hat(lambda)_1=2/overline(X)$.

（Ⅱ）设 $x_1,x_2,dots,x_n(x_i>0,i=1,2,dots,n)$ 为样本观测值，则似然函数为
$ L(x_1,x_2,dots,x_n;lambda)=lambda^(2n)e^(-lambda sum_(i=1)^n x_i)product_(i=1)^n x_i, $
$ ln L=2n ln lambda-lambda sum_(i=1)^n x_i+sum_(i=1)^n ln x_i, $
由 $(dif ln L)/(dif lambda)=(2n)/lambda-sum_(i=1)^n x_i=0$，得 $lambda$ 的最大似然估计量为 $hat(lambda)_2=2/overline(X)$.
]
]

#ezexam.question(label: n => [2010 数一 23])[
设总体 $X$ 的概率分布为
#table(columns:4,[$X$],[1],[2],[3],[$P$],[$1-theta$],[$theta-theta^2$],[$theta^2$])
其中参数 $theta in(0,1)$ 未知. 以 $N_i$ 表示来自总体 $X$ 的简单随机样本（样本容量为 $n$）中等于 $i$ 的个数 $(i=1,2,3)$. 试求常数 $a_1,a_2,a_3$，使 $T=sum_(i=1)^3 a_i N_i$ 为 $theta$ 的无偏估计量，并求 $T$ 的方差.
#ezexam.solution(show-number: false)[
解　记 $p_1=1-theta,p_2=theta-theta^2,p_3=theta^2$. 由于 $N_i~B(n,p_i),i=1,2,3$，故 $E N_i=n p_i$，于是
$ E T=a_1 E N_1+a_2 E N_2+a_3 E N_3 \
=n[a_1(1-theta)+a_2(theta-theta^2)+a_3 theta^2]. $
为使 $T$ 是 $theta$ 的无偏估计量，必有 $n[a_1(1-theta)+a_2(theta-theta^2)+a_3 theta^2]=theta$，因此
$ cases(a_1=0,a_2-a_1=1/n,a_3-a_2=0), $
由此得 $a_1=0,a_2=a_3=1/n$. 由于 $N_1+N_2+N_3=n$，故 $T=1/n(N_2+N_3)=1/n(n-N_1)=1-N_1/n$. 注意到 $N_1~B(n,1-theta)$，故 $D T=1/n^2 D N_1=(n(1-theta)theta)/n^2=(theta(1-theta))/n$.
]
]

#ezexam.question(label: n => [2011 数一 23])[
设 $X_1,X_2,dots,X_n$ 为来自正态总体 $N(mu_0,sigma^2)$ 的简单随机样本，其中 $mu_0$ 已知，$sigma^2>0$ 未知，$overline(X)$ 和 $S^2$ 分别表示样本均值和样本方差.
（Ⅰ）求参数 $sigma^2$ 的最大似然估计 $hat(sigma)^2$；
（Ⅱ）计算 $E hat(sigma)^2$ 和 $D hat(sigma)^2$.
#ezexam.solution(show-number: false)[
（Ⅰ）解　设 $x_1,x_2,dots,x_n$ 为样本观测值，则似然函数
$ L(sigma^2)=(2pi sigma^2)^(-n/2) dot e^(-1/(2sigma^2)sum_(i=1)^n(x_i-mu_0)^2), $
$ ln L(sigma^2)=-n/2 ln(2pi sigma^2)-1/(2sigma^2)sum_(i=1)^n(x_i-mu_0)^2. $
令 $(dif(ln L))/(dif(sigma^2))=0$，得
$ -n/(2sigma^2)+1/(2sigma^4)sum_(i=1)^n(x_i-mu_0)^2=0, $
从而得 $sigma^2$ 的最大似然估计
$ hat(sigma)^2=1/n sum_(i=1)^n(X_i-mu_0)^2. $
（Ⅱ）解法1　由于 $(n hat(sigma)^2)/sigma^2=(sum_(i=1)^n(X_i-mu_0)^2)/sigma^2 tilde.op chi^2(n)$，所以
$ E hat(sigma)^2=sigma^2/n dot n=sigma^2,quad D hat(sigma)^2=sigma^4/n^2 dot 2n=(2sigma^4)/n. $
解法2
$ E hat(sigma)^2=1/n sum_(i=1)^n E(X_i-mu_0)^2=sigma^2. $
$ D hat(sigma)^2=1/n^2 sum_(i=1)^n D(X_i-mu_0)^2=1/n D(X_1-mu_0)^2 $
$ =sigma^4/n D((X_1-mu_0)/sigma)^2=(2sigma^4)/n. $
]
]

#ezexam.question(label: n => [2012 数一 23])[
设随机变量 $X$ 与 $Y$ 相互独立且分别服从正态分布 $N(mu,sigma^2)$ 与 $N(mu,2sigma^2)$，其中 $mu$ 是未知参数，$sigma>0$. 设 $Z=X-Y$.

（Ⅰ）求 $Z$ 的概率密度 $f(z;sigma^2)$；

（Ⅱ）设 $Z_1,Z_2,dots,Z_n$ 为来自总体 $Z$ 的简单随机样本，求 $sigma^2$ 的最大似然估计量 $hat(sigma)^2$；

（Ⅲ）证明 $hat(sigma)^2$ 为 $sigma^2$ 的无偏估计量.
#ezexam.solution(show-number: false)[
解　（Ⅰ）因 $X$ 与 $Y$ 相互独立，所以 $Z=X-Y$ 服从正态分布，且 $E Z=0,D Z=D X+D Y=3sigma^2$，故得 $Z$ 的概率密度为
$ f(z;sigma^2)=1/(sqrt(6pi)sigma)e^(-z^2/(6sigma^2)),quad -infinity<z<+infinity. $

（Ⅱ）设 $z_1,z_2,dots,z_n$ 为样本 $Z_1,Z_2,dots,Z_n$ 的观测值，则似然函数为
$ L(sigma^2)&=product_(i=1)^n f(z_i;sigma^2)=(6pi sigma^2)^(-n/2)e^(-1/(6sigma^2)sum_(i=1)^n z_i^2), \
 ln L(sigma^2)&=-n/2 ln(6pi sigma^2)-1/(6sigma^2)sum_(i=1)^n z_i^2. $
令 $(dif(ln L))/(dif(sigma^2))=-n/(2sigma^2)+1/(6sigma^4)sum_(i=1)^n z_i^2=0$，解得 $sigma^2=1/(3n)sum_(i=1)^n z_i^2$，故 $sigma^2$ 的最大似然估计量为 $hat(sigma)^2=1/(3n)sum_(i=1)^n Z_i^2$.

（Ⅲ）因 $E hat(sigma)^2=1/(3n)sum_(i=1)^n E Z_i^2=1/3 E Z^2=1/3 D Z=sigma^2$，所以 $hat(sigma)^2$ 是 $sigma^2$ 的无偏估计量.
]
]

#ezexam.question(label: n => [2013 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta^2/x^3 e^(-theta/x) & x>0,0 & "其他"), $
其中 $theta$ 为未知参数且大于零，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本.

（Ⅰ）求 $theta$ 的矩估计量；

（Ⅱ）求 $theta$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
（Ⅰ）
$ E X &= integral_0^(+infinity)x dot theta^2/x^3 e^(-theta/x)dif x \ \
&= integral_0^(+infinity)theta^2/x^2 e^(-theta/x)dif x \ \
&= theta, $
所以 $theta$ 的矩估计量为 $hat(theta)=overline(X)$，其中 $overline(X)=1/n sum_(i=1)^n X_i$.

（Ⅱ）设 $x_1,x_2,dots,x_n$ 为样本观测值，似然函数为
$ L(theta)&=product_(i=1)^n f(x_i;theta) \
=cases(theta^(2n)/(x_1 x_2 dots x_n)^3 e^(-theta sum_(i=1)^n 1/x_i) & x_1,x_2,dots,x_n>0,0 & "其他"). $
当 $x_1,x_2,dots,x_n>0$ 时，
$ ln L(theta)=2n ln theta-theta sum_(i=1)^n 1/x_i-3sum_(i=1)^n ln x_i. $
令
$ (dif[ln L(theta)])/(dif theta)=(2n)/theta-sum_(i=1)^n 1/x_i=0, $
得 $theta$ 的最大似然估计值为 $hat(theta)=(2n)/(sum_(i=1)^n 1/x_i)$，所以 $theta$ 的最大似然估计量为
$ hat(theta)=(2n)/(sum_(i=1)^n 1/X_i). $
]
]

#ezexam.question(label: n => [2014 数一 14、数三 14])[
设总体 $X$ 的概率密度为 $f(x;theta)=cases((2x)/(3theta^2) & theta<x<2theta,0 & "其他")$，其中 $theta$ 是未知参数，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本. 若 $c sum_(i=1)^n X_i^2$ 是 $theta^2$ 的无偏估计，则 $c=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2/(5n)$.
]
]

#ezexam.question(label: n => [2015 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(1/(1-theta) & theta<=x<=1,0 & "其他"), $
其中 $theta$ 为未知参数，$X_1,X_2,dots,X_n$ 为来自该总体的简单随机样本.

（Ⅰ）求 $theta$ 的矩估计量；

（Ⅱ）求 $theta$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
（Ⅰ）由于总体 $X$ 服从区间 $[theta,1]$ 上的均匀分布，所以 $E X=(1+theta)/2$. 令 $(1+theta)/2=overline(X)$，其中 $overline(X)$ 为样本均值，得 $theta$ 的矩估计量 $hat(theta)=2overline(X)-1$.
（Ⅱ）记 $x_1,x_2,dots,x_n$ 为样本 $X_1,X_2,dots,X_n$ 的观测值，则似然函数为
$ L(theta)&=product_(i=1)^n f(x_i;theta) \
&=cases(1/(1-theta)^n & theta<=x_i<=1 (i=1,2,dots,n),0 & "其他") \
&=cases(1/(1-theta)^n & theta<=min{x_1,x_2,dots,x_n},0 & "其他"). $
由此可知，当 $theta=min{x_1,x_2,dots,x_n}$ 时，$L(theta)$ 达到最大，故 $theta$ 的最大似然估计量
$ hat(theta)=min{X_1,X_2,dots,X_n}. $
]
]

#ezexam.question(label: n => [2016 数一 14])[
设 $x_1,x_2,dots,x_n$ 为来自总体 $N(mu,sigma^2)$ 的简单随机样本，样本均值 $overline(x)=9.5$，参数 $mu$ 的置信度为 0.95 的双侧置信区间的置信上限为 10.8，则 $mu$ 的置信度为 0.95 的双侧置信区间为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(8.2,10.8)$.
]
]

#ezexam.question(label: n => [2016 数一 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(3x^2/theta^3 & 0<x<theta,0 & "其他"), $
其中 $theta in(0,+infinity)$ 为未知参数，$X_1,X_2,X_3$ 为来自总体 $X$ 的简单随机样本，令 $T=max{X_1,X_2,X_3}$.

（Ⅰ）求 $T$ 的概率密度；

（Ⅱ）确定 $a$，使得 $a T$ 为 $theta$ 的无偏估计.
#ezexam.solution(show-number: false)[
（Ⅰ）总体 $X$ 的分布函数为 $F(x)=cases(0 & x<0,x^3/theta^3 & 0<=x<theta,1 & x>=theta)$. 从而 $T$ 的分布函数为
$ F_T(z)=[F(z)]^3=cases(0 & z<0,z^9/theta^9 & 0<=z<theta,1 & z>=theta), $
所以 $T$ 的概率密度为 $f_T(z)=cases(9z^8/theta^9 & 0<z<theta,0 & "其他")$.
（Ⅱ）$E(T)=integral_(-infinity)^infinity z f_T(z)dif z=integral_0^theta (9z^9)/theta^9 dif z=9/10 theta$，从而 $E(a T)=9/10 a theta$. 令 $E(a T)=theta$，得 $a=10/9$. 所以当 $a=10/9$ 时，$a T$ 为 $theta$ 的无偏估计.
]
]

#ezexam.question(label: n => [2017 数一 23、数三 23])[
某工程师为了解一台天平的精度，用该天平对一物体的质量做 $n$ 次测量，该物体的质量 $mu$ 是已知的. 设 $n$ 次测量结果 $X_1,X_2,dots,X_n$ 相互独立且均服从正态分布 $N(mu,sigma^2)$，该工程师记录的是 $n$ 次测量的绝对误差 $Z_i=abs(X_i-mu)$（$i=1,2,dots,n$）. 利用 $Z_1,Z_2,dots,Z_n$ 估计 $sigma$.

（Ⅰ）求 $Z_1$ 的概率密度；

（Ⅱ）利用一阶矩求 $sigma$ 的矩估计量；

（Ⅲ）求 $sigma$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
解　（Ⅰ）$Z_1$ 的分布函数为
$ F(z)=P{Z_1<=z}=P{abs(X_1-mu)<=z}=cases(2Phi(z/sigma)-1&z>=0,0&z<0). $
所以 $Z_1$ 的概率密度为
$ f(z)=cases(2/(sqrt(2pi)sigma)e^(-z^2/(2sigma^2))&z>=0,0&z<0). $
（Ⅱ）$E Z_1=integral_(-infinity)^(+infinity)z f(z)dif z=2/(sqrt(2pi)sigma)integral_0^(+infinity)z e^(-z^2/(2sigma^2))dif z=2/sqrt(2pi)sigma$.
$sigma=sqrt(2pi)/2 E Z_1$，令 $overline(Z)=1/n sum_(i=1)^n Z_i$，得 $sigma$ 的矩估计量为 $hat(sigma)=sqrt(2pi)/2 overline(Z)$.
（Ⅲ）记 $z_1,z_2,dots,z_n$ 为样本 $Z_1,Z_2,dots,Z_n$ 的观测值，则似然函数为
$ L(sigma)=product_(i=1)^n f(z_i)=(2/sqrt(2pi))^n sigma^(-n)e^(-1/(2sigma^2)sum_(i=1)^n z_i^2), $
对数似然函数为 $ln L(sigma)=n ln(2/sqrt(2pi))-n ln sigma-1/(2sigma^2)sum_(i=1)^n z_i^2$. 令 $(dif ln L(sigma))/(dif sigma)=-n/sigma+1/sigma^3 sum_(i=1)^n z_i^2=0$，得 $sigma$ 的最大似然估计值为 $hat(sigma)=sqrt(1/n sum_(i=1)^n z_i^2)$，所以 $sigma$ 的最大似然估计量为 $hat(sigma)=sqrt(1/n sum_(i=1)^n Z_i^2)$.
]
]

#ezexam.question(label: n => [2018 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;sigma)=1/(2sigma)e^(-abs(x)/sigma),quad -infinity<x<+infinity, $
其中 $sigma in (0,+infinity)$ 为未知参数，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本. 记 $sigma$ 的最大似然估计量为 $hat(sigma)$.

（Ⅰ）求 $hat(sigma)$；

（Ⅱ）求 $E hat(sigma)$ 和 $D hat(sigma)$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）设 $x_1,x_2,dots,x_n$ 为样本观测值，似然函数为
$ L(sigma)=product_(i=1)^n f(x_i;sigma)=1/(2^n sigma^n)e^(-1/sigma sum_(i=1)^n abs(x_i)), $
则 $ln L(sigma)=-n ln 2-n ln sigma-1/sigma sum_(i=1)^n abs(x_i)$. 令 $(dif ln L(sigma))/(dif sigma)=-n/sigma+1/sigma^2 sum_(i=1)^n abs(x_i)=0$，解得
$ sigma=1/n sum_(i=1)^n abs(x_i), $
所以 $hat(sigma)=1/n sum_(i=1)^n abs(X_i)$.

（Ⅱ）由于
$ E abs(X)=integral_(-infinity)^(+infinity) abs(x)f(x;sigma) dif x \
 =integral_(-infinity)^(+infinity) abs(x)1/(2sigma)e^(-abs(x)/sigma) dif x \
 =1/sigma integral_0^(+infinity) x e^(-x/sigma) dif x=sigma, $
所以
$ E hat(sigma)=1/n sum_(i=1)^n E abs(X_i)=E abs(X)=sigma. $
又因为
$ E abs(X)^2=E X^2=integral_(-infinity)^(+infinity) x^2 f(x;sigma) dif x \
 =integral_(-infinity)^(+infinity) x^2 1/(2sigma)e^(-abs(x)/sigma) dif x \
 =1/sigma integral_0^(+infinity) x^2 e^(-x/sigma) dif x=2sigma^2, \
 D(abs(X))=E abs(X)^2-(E abs(X))^2=sigma^2, $
所以
$ D hat(sigma)=1/n^2 sum_(i=1)^n D(abs(X_i))=(D(abs(X)))/n=sigma^2/n. $
]
]

#ezexam.question(label: n => [2019 数一 23、数三 23])[
设总体 $X$ 的概率密度为 $f(x;sigma^2)=cases(A/sigma e^(-(x-mu)^2/(2sigma^2)) & x>=mu,0 & x<mu)$，其中 $mu$ 是已知参数，$sigma>0$ 是未知参数，$A$ 是常数. $X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本.

（1）求 $A$；

（2）求 $sigma^2$ 的最大似然估计量.
#ezexam.solution(show-number: false)[
（1）由密度积分为1，令 $t=(x-mu)/sigma$，得
$ 1=A integral_0^infinity e^(-t^2/2)dif t=A sqrt(2pi)/2. $
故 $A=sqrt(2/pi)$.

（2）记样本观测值为 $x_1,dots,x_n$，在各 $x_i>=mu$ 时，似然函数为
$ L(sigma^2)=(2/pi)^(n/2)(sigma^2)^(-n/2)e^(-sum_(i=1)^n (x_i-mu)^2/(2sigma^2)). $
其对数为
$ ln L=n/2 ln(2/pi)-n/2 ln sigma^2-1/(2sigma^2)sum_(i=1)^n(x_i-mu)^2. $
令关于 $sigma^2$ 的导数为零，得最大似然估计量
$ hat(sigma)^2=1/n sum_(i=1)^n(X_i-mu)^2. $
]
]

#ezexam.question(label: n => [2020 数一 23、数三 23])[
设某种元件的使用寿命 $T$ 的分布函数为 $F(t)=cases(1-e^(-(t/theta)^m) & t>=0,0 & "其他")$，其中 $theta,m$ 为参数且大于零.

（1）求概率 $P{T>t}$ 与 $P{T>s+t | T>s}$，其中 $s>0,t>0$；

（2）任取 $n$ 个这种元件做寿命试验，测得它们的寿命分别为 $t_1,t_2,dots,t_n$. 若 $m$ 已知，求 $theta$ 的最大似然估计值 $hat(theta)$.
#ezexam.solution(show-number: false)[
（1）$P{T>t}=e^(-t^m/theta^m)$，且
$ P{T>s+t | T>s}=P{T>s+t}/P{T>s}=e^(-((s+t)^m-s^m)/theta^m). $
（2）总体密度为 $f(t;theta)=m t^(m-1)/theta^m e^(-t^m/theta^m)$（$t>0$），其他处为0. 似然函数及其对数为
$ L(theta)=m^n theta^(-n m)product_(i=1)^n t_i^(m-1)e^(-sum_(i=1)^n t_i^m/theta^m), $
$ ln L=n ln m-n m ln theta+sum_(i=1)^n ln t_i^(m-1)-1/theta^m sum_(i=1)^n t_i^m. $
令导数为0，得 $-n m/theta+m/theta^(m+1)sum t_i^m=0$，故
$ hat(theta)=(1/n sum_(i=1)^n t_i^m)^(1/m). $
]
]

#ezexam.question(label: n => [2021 数一 9])[
设 $(X_1,Y_1),(X_2,Y_2),dots,(X_n,Y_n)$ 为来自总体 $N(mu_1,mu_2;sigma_1^2,sigma_2^2;rho)$ 的简单随机样本，令 $theta=mu_1-mu_2$，$overline(X)=1/n sum X_i$，$overline(Y)=1/n sum Y_i$，$hat(theta)=overline(X)-overline(Y)$，则（　）.
#choices([$hat(theta)$ 是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$hat(theta)$ 不是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$hat(theta)$ 是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.],[$hat(theta)$ 不是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2021 数三 10])[
设总体 $X$ 的概率分布为 $P{X=1}=(1-theta)/2$，$P{X=2}=P{X=3}=(1+theta)/4$. 利用来自总体 $X$ 的样本值 $1,3,2,2,1,3,1,2$，可得 $theta$ 的最大似然估计值为（　）.
#choices([$1/4$.],[$3/8$.],[$1/2$.],[$5/8$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2022 数一 22、数三 22])[
设 $X_1,X_2,dots,X_n$ 为来自均值为 $theta$ 的指数分布总体的简单随机样本，$Y_1,Y_2,dots,Y_m$ 为来自均值为 $2theta$ 的指数分布总体的简单随机样本，且两样本相互独立，其中 $theta>0$ 为未知参数. 利用样本 $X_1,dots,X_n,Y_1,dots,Y_m$，求 $theta$ 的最大似然估计量 $hat(theta)$，并求 $D(hat(theta))$.
#ezexam.solution(show-number: false)[
记观测值为 $x_1,dots,x_n,y_1,dots,y_m$，似然函数为
$ L(theta)=1/(2^m theta^(n+m))e^(-sum x_i/theta-sum y_j/(2theta)). $
取对数并求导，令 $-(n+m)/theta+sum x_i/theta^2+sum y_j/(2theta^2)=0$，得
$ hat(theta)=(2n overline(X)+m overline(Y))/(2(n+m)). $
由 $D(overline(X))=theta^2/n$、$D(overline(Y))=4theta^2/m$，及样本独立性，
$ D(hat(theta))=(4n^2 D(overline(X))+m^2 D(overline(Y)))/(4(n+m)^2)=theta^2/(n+m). $

分析　本题考查似然函数、最大似然估计，以及估计量方差、指数分布的性质. 典型错误　把不是同分布的两组样本错误地当作同分布；不会从联合概率密度构造似然函数；把均值为 $theta$ 的指数密度写成 $theta e^(-theta x)$，弄错参数意义；估计量方差计算错误.
]
]

#ezexam.question(label: n => [2023 数一 10])[
设 $X_1,X_2$ 为来自总体 $N(mu,sigma^2)$ 的简单随机样本，其中 $sigma>0$ 是未知参数. 若 $hat(sigma)=a abs(X_1-X_2)$ 为 $sigma$ 的无偏估计，则 $a=$（　）.
#choices([$sqrt(pi)/2$.],[$sqrt(2pi)/2$.],[$sqrt(pi)$.],[$sqrt(2pi)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数一 22])[
设总体 $X$ 服从 $[0,theta]$ 上的均匀分布，其中 $theta in (0,+infinity)$ 为未知参数.$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，记 $X_((n))=max{X_1,X_2,dots,X_n}$，$T_c=c X_((n))$.

（1）求 $c$，使得 $T_c$ 是 $theta$ 的无偏估计；

（2）记 $h(c)=E(T_c-theta)^2$，求 $c$ 使得 $h(c)$ 最小.
#ezexam.solution(show-number: false)[
解　（1）$X$ 的分布函数为 $F(x)=cases(0&x<0,x/theta&0<=x<theta,1&x>=theta)$，则 $X_((n))$ 的概率密度为
$ f_((n))(x)=n[F(x)]^(n-1) F'(x)=cases(n/theta^n x^(n-1)&0<=x<theta,0&"其他，") $
从而
$ E X_((n))=integral_(-infinity)^(+infinity) x f_((n))(x) dif x=integral_0^theta n/theta^n x^n dif x=n/(n+1)theta. $
故 $E T_c=(c n)/(n+1)theta$，所以当 $c=(n+1)/n$ 时，$T_c$ 是 $theta$ 的无偏估计.

（2）由（1）知
$ E X_((n))^2=integral_(-infinity)^(+infinity) x^2 f_((n))(x) dif x=integral_0^theta n/theta^n x^(n+1) dif x=n/(n+2)theta^2. $
则 $h(c)=E(T_c-theta)^2=theta^2 (n/(n+2)c^2-2n/(n+1)c+1)$. 所以当 $c=(n+2)/(n+1)$ 时，$h(c)$ 最小.
]
]

#ezexam.question(label: n => [2026 数一 22、数三 22])[
假设某种元件的寿命服从指数分布，其均值 $theta$ 是未知参数. 为估计 $theta$，取 $n$ 个这种元件同时做寿命试验，试验到出现 $k$（$1<=k<=n$）个元件失效时停止.

（1）若 $k=1$，失效元件的寿命记为 $T$，（i）求 $T$ 的概率密度；（ii）确定 $a$，使得 $hat(theta)=a T$ 是 $theta$ 的无偏估计，并求 $D(hat(theta))$；

（2）已知 $k$ 个失效元件的寿命值分别为 $t_1,t_2,dots,t_k$，且 $t_1<=t_2<=dots<=t_k$，似然函数为 $L(theta)=1/theta^k e^(-1/theta [sum_(i=1)^k t_i+(n-k)t_k])$，求 $theta$ 的最大似然估计值.
#ezexam.solution(show-number: false)[
解　（1）（i）设 $T_i$ 为第 $i$ 个元件的寿命，则分布函数为 $F(t)=cases(1-e^(-t/theta) & t>=0,0 & t<0)$. 从而 $T=min{T_1,T_2,dots,T_n}$ 的概率密度为
$ f_T(t)=n[1-F(t)]^(n-1)F'(t)=cases(n/theta e^(-n t/theta) & t>=0,0 & t<0). $

（ii）$E(hat(theta))=a E T=a theta/n$，故 $a=n$ 时是无偏估计.
$ D(hat(theta))=a^2 D T=n^2 theta^2/n^2=theta^2. $

（2）对数似然函数 $ln L(theta)=-k ln theta-1/theta [sum_(i=1)^k t_i+(n-k)t_k]$. 令 $(dif ln L(theta))/(dif theta)=-k/theta+1/theta^2 [sum_(i=1)^k t_i+(n-k)t_k]=0$，得
$ hat(theta)=1/k sum_(i=1)^k t_i+(n-k)/k t_k， $
从而 $theta$ 的最大似然估计值为上述结果.
]
]
