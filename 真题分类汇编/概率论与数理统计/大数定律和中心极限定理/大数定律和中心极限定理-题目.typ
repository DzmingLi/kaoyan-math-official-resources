#import "../../template.typ": collection
#show: collection.with(title: "大数定律和中心极限定理分类汇编", subject: "大数定律和中心极限定理")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：大数定律和中心极限定理

#ezexam.question(label: n => [1989 数三 1（5）])[
设随机变量 $X$ 的数学期望 $E(X)=mu$，方差 $D(X)=sigma^2$，则由切比雪夫（Chebyshev）不等式，有 $P{abs(X-mu)>=3sigma}<=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 1（4）])[
设随机变量 $X$ 和 $Y$ 的数学期望分别为 $-2$ 和2，方差分别为1和4，而相关系数为 $-0.5$，则根据切比雪夫不等式 $P{|X+Y|>=6}<=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2001 数三 11、数四 11])[
一生产线生产的产品成箱包装，每箱的重量是随机的. 假设每箱平均重50千克，标准差为5千克. 若用最大载重量为5吨的汽车承运，试利用中心极限定理说明每辆车最多可以装多少箱，才能保障不超载的概率大于0.977.（$Phi(2)=0.977$，其中 $Phi(x)$ 是标准正态分布函数.）
]

#ezexam.question(label: n => [2001 数四 1（5）])[
设随机变量 $X$ 和 $Y$ 的数学期望都是2，方差分别为1和4，而相关系数为0.5，则根据切比雪夫不等式 $P{|X-Y|>=6}<=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2002 数四 2（5）])[
设随机变量 $X_1,X_2,dots,X_n$ 相互独立，$S_n=X_1+X_2+dots+X_n$，则根据列维－林德伯格（Levy－Lindberg）中心极限定理，当 $n$ 充分大时，$S_n$ 近似服从正态分布，只要 $X_1,X_2,dots,X_n$（　）.
#choices[有相同的数学期望.][有相同的方差.][服从同一指数分布.][服从同一离散型分布.]
]

#ezexam.question(label: n => [2003 数三 1（6）])[
设总体 $X$ 服从参数为2的指数分布，$X_1,X_2,dots,X_n$ 为来自总体 $X$ 的简单随机样本，则当 $n->infinity$ 时，$Y_n=1/n sum_(i=1)^n X_i^2$ 依概率收敛于#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2020 数一 8])[
设 $X_1,X_2,dots,X_100$ 为来自总体 $X$ 的简单随机样本，其中 $P{X=0}=P{X=1}=1/2$. $Phi(x)$ 表示标准正态分布函数，则利用中心极限定理可得 $P{sum_(i=1)^100 X_i<=55}$ 的近似值为（　）.
#choices([$1-Phi(1)$.],[$Phi(1)$.],[$1-Phi(0.2)$.],[$Phi(0.2)$.])
]

#ezexam.question(label: n => [2022 数一 9])[
设随机变量 $X_1,X_2,dots,X_n$ 独立同分布，且 $X_1$ 的4阶矩存在. 记 $mu_k=E(X_1^k)$（$k=1,2,3,4$），则由切比雪夫不等式，对任意 $epsilon>0$，有 $P{abs(1/n sum_(i=1)^n X_i^2-mu_2)>=epsilon}<= $（　）.
#choices([$(mu_4-mu_2^2)/(n epsilon^2)$.],[$(mu_4-mu_2^2)/(sqrt(n)epsilon^2)$.],[$(mu_2-mu_1^2)/(n epsilon^2)$.],[$(mu_2-mu_1^2)/(sqrt(n)epsilon^2)$.])
]

#ezexam.question(label: n => [2022 数三 9])[
设随机变量序列 $X_1,X_2,dots,X_n,dots$ 独立同分布，且 $X_1$ 的概率密度为 $f(x)=cases(1-abs(x) & abs(x)<1,0 & "其他")$，则当 $n->infinity$ 时，$1/n sum_(i=1)^n X_i^2$ 依概率收敛于（　）.
#choices([$1/8$.],[$1/6$.],[$1/3$.],[$1/2$.])
]
