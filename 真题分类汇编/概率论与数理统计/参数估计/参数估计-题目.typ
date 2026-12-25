#import "../../template.typ": collection
#show: collection.with(title: "参数估计分类汇编", subject: "参数估计")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：参数估计

#ezexam.question(label: n => [1991 数四 十四])[
设总体 $X$ 的概率密度为
$ p(x;lambda)=cases(lambda alpha x^(alpha-1)e^(-lambda x^alpha)&x>0,0&x<=0), $
其中 $lambda>0$ 是未知参数，$alpha>0$ 是已知常数. 试根据来自总体 $X$ 的简单随机样本 $X_1,X_2,dots,X_n$，求 $lambda$ 的最大似然估计量 $hat(lambda)$.
]

#ezexam.question(label: n => [1992 数三 2（5）])[
设 $n$ 个随机变量 $X_1,X_2,dots,X_n$ 独立同分布，$D(X_1)=sigma^2,overline(X)=1/n sum_(i=1)^n X_i,S^2=1/(n-1)sum_(i=1)^n (X_i-overline(X))^2$，则（　）.
#choices([$S$ 是 $sigma$ 的无偏估计量.],[$S$ 是 $sigma$ 的最大似然估计量.],[$S$ 是 $sigma$ 的相合估计量（即一致估计量）.],[$S$ 与 $overline(X)$ 相互独立.])
]

#ezexam.question(label: n => [1993 数四 1（5）])[
设总体 $X$ 的方差为1，根据来自 $X$ 的容量为100的简单随机样本，测得样本均值为5，则 $X$ 的数学期望的置信度近似等于0.95的置信区间为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数四 1（5）])[
由正态总体 $X∼N(mu,0.9^2)$ 抽取容量为9的简单随机样本，得样本均值 $overline(X)=5$，则未知参数 $mu$ 的置信度为0.95的置信区间是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数一 10])[
设总体 $X$ 的概率密度为 $f(x)=cases((theta+1)x^theta & quad 0<x<1,0 & quad "其它")$，其中 $theta>-1$ 是未知参数.$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的一个容量为 $n$ 的简单随机样本. 分别用矩估计法和极大似然估计法求 $theta$ 的估计量.
]

#ezexam.question(label: n => [1999 数一 十三])[
设总体 $X$ 的概率密度为
$ f(x)=cases(frac(6x,theta^3)(theta-x) & quad 0<x<theta,0 & quad "其他"), $
$X_1,X_2,dots,X_n$ 是取自总体 $X$ 的简单随机样本.

（1）求 $theta$ 的矩估计量 $hat(theta)$；

（2）求 $hat(theta)$ 的方差 $D(hat(theta))$.
]

#ezexam.question(label: n => [2000 数一 十三])[
设某种元件的使用寿命 $X$ 的概率密度为
$ f(x;theta)=cases(2e^(-2(x-theta)) quad x>=theta,0 quad x<theta), $
其中 $theta>0$ 为未知参数. 又设 $x_1,x_2,dots,x_n$ 是 $X$ 的一组样本观测值，求参数 $theta$ 的最大似然估计值.
]

#ezexam.question(label: n => [2000 数三 11])[
假设0.50，1.25，0.80，2.00是来自总体 $X$ 的简单随机样本值. 已知 $Y=ln X$ 服从正态分布 $N(mu,1)$.

（1）求 $X$ 的数学期望 $E X$（记 $E X$ 为 $b$）；

（2）求 $mu$ 的置信度为0.95的置信区间；

（3）利用上述结果求 $b$ 的置信度为0.95的置信区间.
]

#ezexam.question(label: n => [2001 数一 1（5）])[
设随机变量 $X$ 的方差为2，则根据切比雪夫不等式有估计 $P{|X-E(X)|>=2}<=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数一 12])[
设总体 $X$ 的概率分布为
#table(columns:5,[$X$],[0],[1],[2],[3],[$P$],[$theta^2$],[$2theta (1-theta)$],[$theta^2$],[$1-2theta$])
其中 $theta (0<theta<1/2)$ 是未知参数，利用总体 $X$ 的如下样本值

3，1，3，0，3，1，2，3，

求 $theta$ 的矩估计值和最大似然估计值.
]

#ezexam.question(label: n => [2002 数三 1（5）])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(e^(-(x-theta)) & x>=theta,0 & x<theta), $
而 $X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，则未知参数 $theta$ 的矩估计量为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2003 数一 1（6）])[
已知一批零件的长度 $X$（单位：cm）服从正态分布 $N(mu,1)$，从中随机地抽取16个零件，得到长度的平均值为40（cm），则 $mu$ 的置信度为0.95的置信区间是#fillin(len: 4em)[].

（注：标准正态分布函数值 $Phi(1.96)=0.975,Phi(1.645)=0.95$.）
]

#ezexam.question(label: n => [2003 数一 12])[
设总体 $X$ 的概率密度为
$ f(x)=cases(2e^(-2(x-theta)) & x>theta,0 & x<=theta). $
其中 $theta>0$ 是未知参数. 从总体 $X$ 中抽取简单随机样本 $X_1,X_2,dots,X_n$，记 $hat(theta)=min(X_1,X_2,dots,X_n)$.

（1）求总体 $X$ 的分布函数 $F(x)$；

（2）求统计量 $hat(theta)$ 的分布函数 $F_(hat(theta))(x)$；

（3）如果用 $hat(theta)$ 作为 $theta$ 的估计量，讨论它是否具有无偏性.
]

#ezexam.question(label: n => [2004 数一 23])[
设总体 $X$ 的分布函数为
$ F(x;beta)=cases(1-1/x^beta & x>1,0 & x<=1), $
其中未知参数 $beta>1$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，求：

（Ⅰ）$beta$ 的矩估计量；

（Ⅱ）$beta$ 的最大似然估计量.
]

#ezexam.question(label: n => [2004 数三 23])[
设随机变量 $X$ 的分布函数为
$ F(x;alpha,beta)=cases(1-(alpha/x)^beta & x>alpha,0 & x<=alpha), $
其中参数 $alpha>0,beta>1$. 设 $X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，

（Ⅰ）当 $alpha=1$ 时，求未知参数 $beta$ 的矩估计量；

（Ⅱ）当 $alpha=1$ 时，求未知参数 $beta$ 的最大似然估计量；

（Ⅲ）当 $beta=2$ 时，求未知参数 $alpha$ 的最大似然估计量.
]

#ezexam.question(label: n => [2005 数三 14])[
设一批零件的长度服从正态分布 $N(mu,sigma^2)$，其中 $mu,sigma^2$ 均未知. 现从中随机抽取16个零件，测得样本均值 $overline(x)=20$（cm），样本标准差 $s=1$（cm），则 $mu$ 的置信度为0.90的置信区间是
#choices([$(20-1/4 t_0.05(16),20+1/4 t_0.05(16))$.],[$(20-1/4 t_0.1(16),20+1/4 t_0.1(16))$.],[$(20-1/4 t_0.05(15),20+1/4 t_0.05(15))$.],[$(20-1/4 t_0.1(15),20+1/4 t_0.1(15))$.])
]

#ezexam.question(label: n => [2005 数三 23])[
设 $X_1,X_2,dots,X_n (n>2)$ 为来自总体 $N(0,sigma^2)$ 的简单随机样本，其样本均值为 $overline(X)$. 记 $Y_i=X_i-overline(X),i=1,2,dots,n$.

（Ⅰ）求 $Y_i$ 的方差 $D Y_i,i=1,2,dots,n$；

（Ⅱ）求 $Y_1$ 与 $Y_n$ 的协方差 $op("Cov")(Y_1,Y_n)$；

（Ⅲ）若 $c(Y_1+Y_n)^2$ 是 $sigma^2$ 的无偏估计量，求常数 $c$.
]

#ezexam.question(label: n => [2006 数一 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta & 0<x<1,1-theta & 1<=x<2,0 & #text[其他]), $
其中 $theta$ 是未知参数 $(0<theta<1)$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，记 $N$ 为样本值 $x_1,x_2,dots,x_n$ 中小于1的个数. 求 $theta$ 的最大似然估计.
]

#ezexam.question(label: n => [2006 数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta & 0<x<1,1-theta & 1<=x<2,0 & #text[其他]), $
其中 $theta$ 是未知参数 $(0<theta<1)$，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，记 $N$ 为样本值 $x_1,x_2,dots,x_n$ 中小于1的个数. 求：

（Ⅰ）$theta$ 的矩估计；

（Ⅱ）$theta$ 的最大似然估计.
]

#ezexam.question(label: n => [2007 数一 24、数三 24])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(1/(2theta) & 0<x<theta,1/(2(1-theta)) & theta<=x<1,0 & "其他"), $
其中参数 $theta (0<theta<1)$ 未知，$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，$overline(X)$ 是样本均值.

（Ⅰ）求参数 $theta$ 的矩估计量 $hat(theta)$；

（Ⅱ）判断 $4overline(X)^2$ 是否为 $theta^2$ 的无偏估计量，并说明理由.
]

#ezexam.question(label: n => [2008 数一 23、数三 23])[
设 $X_1,X_2,dots,X_n$ 是总体 $N(mu,sigma^2)$ 的简单随机样本. 记
$ overline(X)=1/n sum_(i=1)^n X_i, quad S^2=1/(n-1)sum_(i=1)^n (X_i-overline(X))^2, quad T=overline(X)^2-1/n S^2. $
（Ⅰ）证明 $T$ 是 $mu^2$ 的无偏估计量；

（Ⅱ）当 $mu=0$，$sigma=1$ 时，求 $D T$.
]

#ezexam.question(label: n => [2009 数一 14])[
设 $X_1,X_2,dots,X_m$ 为来自二项分布总体 $B(n,p)$ 的简单随机样本，$overline(X)$ 和 $S^2$ 分别为样本均值和样本方差. 若 $overline(X)+k S^2$ 为 $n p^2$ 的无偏估计量，则 $k=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数一 23])[
设总体 $X$ 的概率密度为 $f(x)=cases(lambda^2 x e^(-lambda x) quad x>0,0 quad "其他")$，其中参数 $lambda(lambda>0)$ 未知，$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本.

（Ⅰ）求参数 $lambda$ 的矩估计量；

（Ⅱ）求参数 $lambda$ 的最大似然估计量.
]

#ezexam.question(label: n => [2010 数一 23])[
设总体 $X$ 的概率分布为
#table(columns:4,[$X$],[1],[2],[3],[$P$],[$1-theta$],[$theta-theta^2$],[$theta^2$])
其中参数 $theta in(0,1)$ 未知. 以 $N_i$ 表示来自总体 $X$ 的简单随机样本（样本容量为 $n$）中等于 $i$ 的个数 $(i=1,2,3)$. 试求常数 $a_1,a_2,a_3$，使 $T=sum_(i=1)^3 a_i N_i$ 为 $theta$ 的无偏估计量，并求 $T$ 的方差.
]

#ezexam.question(label: n => [2011 数一 23])[
设 $X_1,X_2,dots,X_n$ 为来自正态总体 $N(mu_0,sigma^2)$ 的简单随机样本，其中 $mu_0$ 已知，$sigma^2>0$ 未知，$overline(X)$ 和 $S^2$ 分别表示样本均值和样本方差.
（Ⅰ）求参数 $sigma^2$ 的最大似然估计 $hat(sigma)^2$；
（Ⅱ）计算 $E hat(sigma)^2$ 和 $D hat(sigma)^2$.
]

#ezexam.question(label: n => [2012 数一 23])[
设随机变量 $X$ 与 $Y$ 相互独立且分别服从正态分布 $N(mu,sigma^2)$ 与 $N(mu,2sigma^2)$，其中 $mu$ 是未知参数，$sigma>0$. 设 $Z=X-Y$.

（Ⅰ）求 $Z$ 的概率密度 $f(z;sigma^2)$；

（Ⅱ）设 $Z_1,Z_2,dots,Z_n$ 为来自总体 $Z$ 的简单随机样本，求 $sigma^2$ 的最大似然估计量 $hat(sigma)^2$；

（Ⅲ）证明 $hat(sigma)^2$ 为 $sigma^2$ 的无偏估计量.
]

#ezexam.question(label: n => [2013 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(theta^2/x^3 e^(-theta/x) & x>0,0 & "其他"), $
其中 $theta$ 为未知参数且大于零，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本.

（Ⅰ）求 $theta$ 的矩估计量；

（Ⅱ）求 $theta$ 的最大似然估计量.
]

#ezexam.question(label: n => [2014 数一 14、数三 14])[
设总体 $X$ 的概率密度为 $f(x;theta)=cases((2x)/(3theta^2) & theta<x<2theta,0 & "其他")$，其中 $theta$ 是未知参数，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本. 若 $c sum_(i=1)^n X_i^2$ 是 $theta^2$ 的无偏估计，则 $c=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(1/(1-theta) & theta<=x<=1,0 & "其他"), $
其中 $theta$ 为未知参数，$X_1,X_2,dots,X_n$ 为来自该总体的简单随机样本.

（Ⅰ）求 $theta$ 的矩估计量；

（Ⅱ）求 $theta$ 的最大似然估计量.
]

#ezexam.question(label: n => [2016 数一 14])[
设 $x_1,x_2,dots,x_n$ 为来自总体 $N(mu,sigma^2)$ 的简单随机样本，样本均值 $overline(x)=9.5$，参数 $mu$ 的置信度为 0.95 的双侧置信区间的置信上限为 10.8，则 $mu$ 的置信度为 0.95 的双侧置信区间为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数一 23])[
设总体 $X$ 的概率密度为
$ f(x;theta)=cases(3x^2/theta^3 & 0<x<theta,0 & "其他"), $
其中 $theta in(0,+infinity)$ 为未知参数，$X_1,X_2,X_3$ 为来自总体 $X$ 的简单随机样本，令 $T=max{X_1,X_2,X_3}$.

（Ⅰ）求 $T$ 的概率密度；

（Ⅱ）确定 $a$，使得 $a T$ 为 $theta$ 的无偏估计.
]

#ezexam.question(label: n => [2017 数一 23、数三 23])[
某工程师为了解一台天平的精度，用该天平对一物体的质量做 $n$ 次测量，该物体的质量 $mu$ 是已知的. 设 $n$ 次测量结果 $X_1,X_2,dots,X_n$ 相互独立且均服从正态分布 $N(mu,sigma^2)$，该工程师记录的是 $n$ 次测量的绝对误差 $Z_i=abs(X_i-mu)$（$i=1,2,dots,n$）. 利用 $Z_1,Z_2,dots,Z_n$ 估计 $sigma$.

（Ⅰ）求 $Z_1$ 的概率密度；

（Ⅱ）利用一阶矩求 $sigma$ 的矩估计量；

（Ⅲ）求 $sigma$ 的最大似然估计量.
]

#ezexam.question(label: n => [2018 数一 23、数三 23])[
设总体 $X$ 的概率密度为
$ f(x;sigma)=1/(2sigma)e^(-abs(x)/sigma),quad -infinity<x<+infinity, $
其中 $sigma in (0,+infinity)$ 为未知参数，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本. 记 $sigma$ 的最大似然估计量为 $hat(sigma)$.

（Ⅰ）求 $hat(sigma)$；

（Ⅱ）求 $E hat(sigma)$ 和 $D hat(sigma)$.
]

#ezexam.question(label: n => [2019 数一 23、数三 23])[
设总体 $X$ 的概率密度为 $f(x;sigma^2)=cases(A/sigma e^(-(x-mu)^2/(2sigma^2)) & x>=mu,0 & x<mu)$，其中 $mu$ 是已知参数，$sigma>0$ 是未知参数，$A$ 是常数. $X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本.

（1）求 $A$；

（2）求 $sigma^2$ 的最大似然估计量.
]

#ezexam.question(label: n => [2020 数一 23、数三 23])[
设某种元件的使用寿命 $T$ 的分布函数为 $F(t)=cases(1-e^(-(t/theta)^m) & t>=0,0 & "其他")$，其中 $theta,m$ 为参数且大于零.

（1）求概率 $P{T>t}$ 与 $P{T>s+t | T>s}$，其中 $s>0,t>0$；

（2）任取 $n$ 个这种元件做寿命试验，测得它们的寿命分别为 $t_1,t_2,dots,t_n$. 若 $m$ 已知，求 $theta$ 的最大似然估计值 $hat(theta)$.
]

#ezexam.question(label: n => [2021 数一 9])[
设 $(X_1,Y_1),(X_2,Y_2),dots,(X_n,Y_n)$ 为来自总体 $N(mu_1,mu_2;sigma_1^2,sigma_2^2;rho)$ 的简单随机样本，令 $theta=mu_1-mu_2$，$overline(X)=1/n sum X_i$，$overline(Y)=1/n sum Y_i$，$hat(theta)=overline(X)-overline(Y)$，则（　）.
#choices([$hat(theta)$ 是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$hat(theta)$ 不是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2)/n$.],[$hat(theta)$ 是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.],[$hat(theta)$ 不是 $theta$ 的无偏估计，$D(hat(theta))=(sigma_1^2+sigma_2^2-2rho sigma_1 sigma_2)/n$.])
]

#ezexam.question(label: n => [2021 数三 10])[
设总体 $X$ 的概率分布为 $P{X=1}=(1-theta)/2$，$P{X=2}=P{X=3}=(1+theta)/4$. 利用来自总体 $X$ 的样本值 $1,3,2,2,1,3,1,2$，可得 $theta$ 的最大似然估计值为（　）.
#choices([$1/4$.],[$3/8$.],[$1/2$.],[$5/8$.])
]

#ezexam.question(label: n => [2022 数一 22、数三 22])[
设 $X_1,X_2,dots,X_n$ 为来自均值为 $theta$ 的指数分布总体的简单随机样本，$Y_1,Y_2,dots,Y_m$ 为来自均值为 $2theta$ 的指数分布总体的简单随机样本，且两样本相互独立，其中 $theta>0$ 为未知参数. 利用样本 $X_1,dots,X_n,Y_1,dots,Y_m$，求 $theta$ 的最大似然估计量 $hat(theta)$，并求 $D(hat(theta))$.
]

#ezexam.question(label: n => [2023 数一 10])[
设 $X_1,X_2$ 为来自总体 $N(mu,sigma^2)$ 的简单随机样本，其中 $sigma>0$ 是未知参数. 若 $hat(sigma)=a abs(X_1-X_2)$ 为 $sigma$ 的无偏估计，则 $a=$（　）.
#choices([$sqrt(pi)/2$.],[$sqrt(2pi)/2$.],[$sqrt(pi)$.],[$sqrt(2pi)$.])
]

#ezexam.question(label: n => [2024 数一 22])[
设总体 $X$ 服从 $[0,theta]$ 上的均匀分布，其中 $theta in (0,+infinity)$ 为未知参数.$X_1,X_2,dots,X_n$ 是来自总体 $X$ 的简单随机样本，记 $X_((n))=max{X_1,X_2,dots,X_n}$，$T_c=c X_((n))$.

（1）求 $c$，使得 $T_c$ 是 $theta$ 的无偏估计；

（2）记 $h(c)=E(T_c-theta)^2$，求 $c$ 使得 $h(c)$ 最小.
]

#ezexam.question(label: n => [2026 数一 22、数三 22])[
假设某种元件的寿命服从指数分布，其均值 $theta$ 是未知参数. 为估计 $theta$，取 $n$ 个这种元件同时做寿命试验，试验到出现 $k$（$1<=k<=n$）个元件失效时停止.

（1）若 $k=1$，失效元件的寿命记为 $T$，（i）求 $T$ 的概率密度；（ii）确定 $a$，使得 $hat(theta)=a T$ 是 $theta$ 的无偏估计，并求 $D(hat(theta))$；

（2）已知 $k$ 个失效元件的寿命值分别为 $t_1,t_2,dots,t_k$，且 $t_1<=t_2<=dots<=t_k$，似然函数为 $L(theta)=1/theta^k e^(-1/theta [sum_(i=1)^k t_i+(n-k)t_k])$，求 $theta$ 的最大似然估计值.
]
