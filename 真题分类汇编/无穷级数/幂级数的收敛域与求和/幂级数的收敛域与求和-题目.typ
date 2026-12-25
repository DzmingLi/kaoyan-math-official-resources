#import "../../template.typ": collection
#show: collection.with(title: "幂级数的收敛域与求和分类汇编", subject: "幂级数的收敛域与求和")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：幂级数的收敛域与求和

#ezexam.question(label: n => [1988 数一 2（4）])[
设幂级数 $sum_(n=1)^infinity a_n(x-1)^n$ 在 $x=-1$ 处收敛，则此级数在 $x=2$ 处（　）.
#choices([条件收敛.],[绝对收敛.],[发散.],[收敛性不能确定.])
]

#ezexam.question(label: n => [1988 数一 8])[
求幂级数 $sum_(n=1)^infinity (x-3)^n/(n 3^n)$ 的收敛域.
]

#ezexam.question(label: n => [1989 数三 1（2）])[
幂级数 $sum_(n=0)^infinity x^n/sqrt(n+1)$ 的收敛域是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数一 4])[
求幂级数 $sum_(n=0)^infinity (2n+1)x^n$ 的收敛域，并求其和函数.
]

#ezexam.question(label: n => [1990 数三 3（3）])[
求级数 $sum_(n=1)^infinity (x-3)^n/n^2$ 的收敛域.
]

#ezexam.question(label: n => [1992 数三 1（2）])[
级数 $sum_(n=1)^infinity (x-2)^(2n)/(n 4^n)$ 的收敛域为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1995 数一 1（4）、数二 1（4）])[
幂级数 $sum_(n=1)^infinity n/(2^n+(-3)^n)x^(2n-1)$ 的收敛半径 $R=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1997 数一 1（2）])[
设幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径为3，则幂级数 $sum_(n=1)^infinity n a_n(x-1)^(n+1)$ 的收敛区间为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2000 数一 7])[
求幂级数 $sum_(n=1)^infinity frac(1,3^n+(-2)^n)frac(x^n,n)$ 的收敛区间，并讨论该区间端点处的收敛性.
]

#ezexam.question(label: n => [2002 数三 2（2）])[
设有幂级数 $sum_(n=1)^infinity a_n x^n$ 与 $sum_(n=1)^infinity b_n x^n$，若 $lim_(n->infinity) a_(n+1)/a_n=3/sqrt(5),lim_(n->infinity) b_(n+1)/b_n=3$，则幂级数 $sum_(n=1)^infinity (a_n^2)/(b_n^2)x^n$ 的收敛半径为（　）.
#choices[5.][$sqrt(5)/3$.][$1/3$.][$1/5$.]
]

#ezexam.question(label: n => [2003 数三 6])[
求幂级数 $1+sum_(n=1)^infinity (-1)^n x^(2n)/(2n) (|x|<1)$ 的和函数 $f(x)$ 及其极值.
]

#ezexam.question(label: n => [2005 数一 16])[
求幂级数 $sum_(n=1)^infinity(-1)^(n-1)[1+1/(n(2n-1))]x^(2n)$ 的收敛区间与和函数 $f(x)$.
]

#ezexam.question(label: n => [2005 数三 18])[
求幂级数 $sum_(n=1)^infinity(1/(2n+1)-1)x^(2n)$ 在区间 $(-1,1)$ 内的和函数 $S(x)$.
]

#ezexam.question(label: n => [2006 数三 19])[
求幂级数 $sum_(n=1)^infinity((-1)^(n-1)x^(2n+1))/(n(2n-1))$ 的收敛域及和函数 $s(x)$.
]

#ezexam.question(label: n => [2008 数一 11])[
已知幂级数 $sum_(n=0)^infinity a_n(x+2)^n$ 在 $x=0$ 处收敛，在 $x=-4$ 处发散，则幂级数 $sum_(n=0)^infinity a_n(x-3)^n$ 的收敛域为#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2009 数三 11])[
幂级数 $sum_(n=1)^infinity(e^n-(-1)^n)/n^2 x^n$ 的收敛半径为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2010 数一 18])[
求幂级数 $sum_(n=1)^infinity((-1)^(n-1))/(2n-1)x^(2n)$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2011 数一 2])[
设数列 ${a_n}$ 单调减少，$lim_(n->infinity)a_n=0$，$S_n=sum_(k=1)^n a_k(n=1,2,dots)$ 无界，则幂级数 $sum_(n=1)^infinity a_n(x-1)^n$ 的收敛域为
#choices([$(-1,1]$.],[$[-1,1)$.],[$[0,2)$.],[$(0,2]$.])
]

#ezexam.question(label: n => [2012 数一 17])[
求幂级数 $sum_(n=0)^infinity (4n^2+4n+3)/(2n+1)x^(2n)$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2013 数一 16])[
设幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数为 $S(x)$，其中 $a_0=3,a_1=1$，且 $a_(n-2)-n(n-1)a_n=0 (n>=2)$.

（Ⅰ）证明 $S''(x)-S(x)=0$；

（Ⅱ）求 $S(x)$ 的表达式.
]

#ezexam.question(label: n => [2014 数三 18])[
求幂级数 $sum_(n=0)^infinity(n+1)(n+3)x^n$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2015 数一 3])[
若级数 $sum_(n=1)^infinity a_n$ 条件收敛，则 $x=sqrt(3)$ 与 $x=3$ 依次为幂级数 $sum_(n=1)^infinity n a_n(x-1)^n$ 的
#choices([收敛点，收敛点.], [收敛点，发散点.], [发散点，收敛点.], [发散点，发散点.])
]

#ezexam.question(label: n => [2016 数三 19])[
求幂级数 $sum_(n=0)^infinity x^(2n+2)/((n+1)(2n+1))$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2017 数一 12])[
幂级数 $sum_(n=1)^infinity (-1)^(n-1)n x^(n-1)$ 在区间 $(-1,1)$ 内的和函数 $S(x)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2017 数三 19])[
设 $a_0=1$，$a_1=0$，$a_(n+1)=1/(n+1)(n a_n+a_(n-1))$（$n=1,2,3,dots$），$S(x)$ 为幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数.

（Ⅰ）证明幂级数 $sum_(n=0)^infinity a_n x^n$ 的收敛半径不小于1；

（Ⅱ）证明 $(1-x)S'(x)-x S(x)=0$（$x in (-1,1)$），并求 $S(x)$ 的表达式.
]

#ezexam.question(label: n => [2019 数一 11])[
幂级数 $sum_(n=0)^infinity (-1)^n/((2n)!)x^n$ 在 $(0,+infinity)$ 内的和函数 $S(x)=$#fillin[].
]

#ezexam.question(label: n => [2020 数一 4])[
设 $R$ 为幂级数 $sum_(n=1)^infinity a_n x^n$ 的收敛半径，$r$ 是实数，则（　）.
#choices([当 $sum_(n=1)^infinity a_(2n)r^(2n)$ 发散时，$abs(r)>=R$.],[当 $sum_(n=1)^infinity a_(2n)r^(2n)$ 收敛时，$abs(r)<=R$.],[当 $abs(r)>=R$ 时，$sum_(n=1)^infinity a_(2n)r^(2n)$ 发散.],[当 $abs(r)<=R$ 时，$sum_(n=1)^infinity a_(2n)r^(2n)$ 收敛.])
]

#ezexam.question(label: n => [2020 数一 17])[
设数列 $a_n$ 满足 $a_1=1,(n+1)a_(n+1)=(n+1/2)a_n$，证明：当 $abs(x)<1$ 时，幂级数 $sum_(n=1)^infinity a_n x^n$ 收敛，并求其和函数.
]

#ezexam.question(label: n => [2020 数三 4])[
设幂级数 $sum_(n=1)^infinity a_n(x-2)^n$ 的收敛区间为 $(-2,6)$，则 $sum_(n=1)^infinity a_n(x+1)^(2n)$ 的收敛区间为（　）.
#choices([$(-2,6)$.],[$(-3,1)$.],[$(-5,3)$.],[$(-17,15)$.])
]

#ezexam.question(label: n => [2021 数一 18])[
设 $u_n(x)=e^(-n x)+x^(n+1)/(n(n+1))$（$n=1,2,dots$），求级数 $sum_(n=1)^infinity u_n(x)$ 的收敛域及和函数.
]

#ezexam.question(label: n => [2022 数一 14])[
已知级数 $sum_(n=1)^infinity n!/n^n e^(-n x)$ 的收敛域为 $(a,+infinity)$，则 $a=$#fillin[].
]

#ezexam.question(label: n => [2022 数三 20])[
求幂级数 $sum_(n=0)^infinity ((-4)^n+1)/(4^n(2n+1))x^(2n)$ 的收敛域及和函数 $S(x)$.
]

#ezexam.question(label: n => [2024 数一 3、数三 4])[
已知幂级数 $sum_(n=0)^infinity a_n x^n$ 的和函数为 $ln(2+x)$，则 $sum_(n=0)^infinity n a_(2n)=$（　）.
#choices([$-1/6$],[$-1/3$],[$1/6$],[$1/3$])
]

#ezexam.question(label: n => [2026 数一 2])[
幂级数 $sum_(n=1)^infinity ((3+(-1)^n)/4)^n x^(2n)$ 的收敛域是（　）.
#choices([$[-2,2]$],[$[-1,1]$],[$(-2,2)$],[$(-1,1)$])
]
