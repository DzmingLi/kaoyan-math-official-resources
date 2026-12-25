#import "../../template.typ": collection
#show: collection.with(title: "假设检验分类汇编", subject: "假设检验")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：假设检验

#ezexam.question(label: n => [1998 数一 十五])[
设某次考试的考生成绩服从正态分布，从中随机地抽取36位考生的成绩，算得平均成绩为66.5分，标准差为15分. 问在显著性水平0.05下，是否可以认为这次考试全体考生的平均成绩为70分？并给出检验过程. 附表：$t$ 分布表
$ P{t(n)<=t_p (n)}=p $
#table(columns: 3, [$n slash p$], [0.95], [0.975], [35], [1.6896], [2.0301], [36], [1.6883], [2.0281])
#ezexam.solution(show-number: false)[
设该次考试的考生成绩为 $X$，则 $X tilde N(mu,sigma^2)$. 把从 $X$ 中抽取的容量为 $n$ 的样本均值记为 $overline(X)$，样本标准差记为 $S$. 本题是在显著性水平 $alpha=0.05$ 下检验假设
$ H_0:mu=70; quad H_1:mu!=70, quad "（1分）" $
拒绝域为
$ |t|=frac(|overline(X)-70|,S)sqrt(n)>=t_(1-frac(alpha,2)) (n-1). $
由 $n=36$，$overline(X)=66.5$，$S=15$，$t_(0.975) (36-1)=2.0301$，算得
$ |t|=frac(|66.5-70|sqrt(36),15)=1.4<2.0301, quad "（3分）" $
所以接受假设 $H_0:mu=70$，即在显著性水平0.05下，可以认为这次考试全体考生的平均成绩为70分. （4分）
]
]

#ezexam.question(label: n => [2021 数一 10])[
设 $X_1,X_2,dots,X_16$ 是来自总体 $N(mu,4)$ 的简单随机样本，考虑假设检验问题 $H_0:mu<=10,H_1:mu>10$. $Phi(x)$ 表示标准正态分布函数. 若该检验问题的拒绝域为 $W={overline(X)>11}$，其中 $overline(X)=1/16 sum_(i=1)^16 X_i$，则 $mu=11.5$ 时，该检验犯第二类错误的概率为（　）.
#choices([$1-Phi(0.5)$.],[$1-Phi(1)$.],[$1-Phi(1.5)$.],[$1-Phi(2)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数一 10])[
设 $X_1,X_2,dots,X_n$ 为来自正态总体 $N(mu,2)$ 的简单随机样本，记 $overline(X)=1/n sum_(i=1)^n X_i$，$z_alpha$ 表示标准正态分布的上侧 $alpha$ 分位数. 假设检验问题：$H_0:mu<=1,H_1:mu>1$ 的显著性水平为 $alpha$ 的检验的拒绝域为（　）.
#choices([${(X_1,X_2,dots,X_n) bar.v overline(X)>1+2/n z_alpha}$], [${(X_1,X_2,dots,X_n) bar.v overline(X)>1+sqrt(2)/n z_alpha}$], [${(X_1,X_2,dots,X_n) bar.v overline(X)>1+2/sqrt(n) z_alpha}$], [${(X_1,X_2,dots,X_n) bar.v overline(X)>1+sqrt(2/n) z_alpha}$])
#ezexam.solution(show-number: false)[
D.
]
]
