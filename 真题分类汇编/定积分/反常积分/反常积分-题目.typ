#import "../../template.typ": collection
#show: collection.with(title: "反常积分分类汇编", subject: "反常积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：反常积分

#ezexam.question(label: n => [1987 数三 2（3）、数四 2（3）])[
下列广义积分收敛的是（　）.
#choices([$integral_e^(+infinity) (ln x)/x dif x$],[$integral_e^(+infinity) 1/(x ln x)dif x$],[$integral_e^(+infinity)1/(x(ln x)^2)dif x$],[$integral_e^(+infinity)1/(x sqrt(ln x))dif x$])
]

#ezexam.question(label: n => [1988 数三 2（1）、数四 2（1）])[
设 $f(x)=integral_0^x e^(-t^2/2)dif t,-infinity<x<+infinity$，则：① $f'(x)=$ #fillin(len: 4em)[]，② $f(x)$ 的单调性是 #fillin(len: 4em)[]，③ 奇偶性是 #fillin(len: 4em)[]，④ 其图形的拐点是 #fillin(len: 4em)[]，⑤ 凹凸区间是 #fillin(len: 4em)[]，⑥ 水平渐近线是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数一 6、数二 6])[
证明方程 $ln x=x/e-integral_0^pi sqrt(1-cos(2x))dif x$ 在区间 $(0,+infinity)$ 内有且仅有两个不同实根.
]

#ezexam.question(label: n => [1995 数四 2（2）、数五 2（2）])[
下列广义积分发散的是（　）.
#choices[$integral_(-1)^1 1/sin x dif x$][$integral_(-1)^1 1/sqrt(1-x^2)dif x$][$integral_0^infinity e^(-x^2)dif x$][$integral_2^infinity 1/(x ln^2 x)dif x$]
]

#ezexam.question(label: n => [1995 数四 6])[
计算 $integral_(-infinity)^(+infinity)integral_(-infinity)^(+infinity)min{x,y}e^(-(x^2+y^2))dif x dif y$.
]

#ezexam.question(label: n => [2004 数二 3])[
$integral_1^(+infinity) (dif x)/(x sqrt(x^2-1))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数四 9])[
下列结论中正确的是
#choices([$integral_1^(+infinity)(dif x)/(x(x+1))$ 与 $integral_0^1(dif x)/(x(x+1))$ 都收敛.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 与 $integral_0^1(dif x)/(x(x+1))$ 都发散.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 发散，$integral_0^1(dif x)/(x(x+1))$ 收敛.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 收敛，$integral_0^1(dif x)/(x(x+1))$ 发散.])
]

#ezexam.question(label: n => [2010 数一 3、数二 4])[
设 $m,n$ 均是正整数，则反常积分 $integral_0^1 (root(m,ln^2(1-x)))/(root(n,x))dif x$ 的收敛性
#choices([仅与 $m$ 的取值有关.],[仅与 $n$ 的取值有关.],[与 $m,n$ 的取值都有关.],[与 $m,n$ 的取值都无关.])
]

#ezexam.question(label: n => [2013 数二 4])[
设函数 $f(x)=cases(1/(x-1)^(alpha-1) & 1<x<e,1/(x ln^(alpha+1)x) & x>=e)$. 若反常积分 $integral_1^infinity f(x)dif x$ 收敛，则
#choices([$alpha<-2$.],[$alpha>2$.],[$-2<alpha<0$.],[$0<alpha<2$.])
]

#ezexam.question(label: n => [2015 数二 1])[
下列反常积分中收敛的是
#choices([$integral_2^infinity 1/sqrt(x)dif x$.], [$integral_2^infinity (ln x)/x dif x$.], [$integral_2^infinity 1/(x ln x)dif x$.], [$integral_2^infinity x/e^x dif x$.])
]

#ezexam.question(label: n => [2016 数一 1])[
若反常积分 $integral_0^infinity 1/(x^a(1+x)^b)dif x$ 收敛，则
#choices([$a<1$ 且 $b>1$.], [$a>1$ 且 $b>1$.], [$a<1$ 且 $a+b>1$.], [$a>1$ 且 $a+b>1$.])
]

#ezexam.question(label: n => [2016 数二 3])[
反常积分① $integral_(-infinity)^0 1/x^2 e^(1/x) dif x$，② $integral_0^(+infinity) 1/x^2 e^(1/x) dif x$ 的敛散性为（　）.
#choices([①收敛，②收敛.],[①收敛，②发散.],[①发散，②收敛.],[①发散，②发散.])
]

#ezexam.question(label: n => [2019 数二 3])[
下列反常积分发散的是（　）.
#choices([$integral_0^infinity x e^(-x)dif x$.],[$integral_0^infinity x e^(-x^2)dif x$.],[$integral_0^infinity (arctan x)/(1+x^2)dif x$.],[$integral_0^infinity x/(1+x^2)dif x$.])
]

#ezexam.question(label: n => [2020 数一 11])[
若函数 $f(x)$ 满足 $f''(x)+a f'(x)+f(x)=0$（$a>0$），且 $f(0)=m,f'(0)=n$，则 $integral_0^infinity f(x)dif x=$#fillin[].
]

#ezexam.question(label: n => [2021 数一 11])[
求 $integral_0^infinity dif x/(x^2+2x+2)=$#fillin[].
]

#ezexam.question(label: n => [2021 数二 11])[
求 $integral_(-infinity)^infinity abs(x)3^(-x^2)dif x=$#fillin[].
]

#ezexam.question(label: n => [2022 数三 14])[
已知函数 $f(x)=cases(e^x & 0<=x<=1,0 & "其他")$，则 $integral_(-infinity)^infinity dif x integral_(-infinity)^infinity f(x)f(y-x)dif y=$#fillin[].
]

#ezexam.question(label: n => [2022 数二 5])[
设 $p$ 为常数，若反常积分 $integral_0^1 (ln x)/(x^p(1-x)^(1-p))dif x$ 收敛，则 $p$ 的取值范围是（　）.
#choices([$(-1,1)$.],[$(-1,2)$.],[$(-infinity,1)$.],[$(-infinity,2)$.])
]

#ezexam.question(label: n => [2023 数二 6])[
若函数 $f(a)=integral_2^infinity 1/(x(ln x)^(a+1))dif x$ 在 $a=a_0$ 处取得最小值，则 $a_0=$（　）.
#choices([$-1/(ln(ln 2))$.],[$-ln(ln 2)$.],[$1/(ln 2)$.],[$ln 2$.])
]

#ezexam.question(label: n => [2024 数三 12])[
$integral_2^(+infinity) 5/(x^4+3x^2-4) dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2024 数二 7])[
设非负函数 $f(x)$ 在 $[0,+infinity)$ 上连续，给出以下三个命题：

① 若 $integral_0^(+infinity) f^2(x) dif x$ 收敛，则 $integral_0^(+infinity) f(x) dif x$ 收敛.

② 若存在 $p>1$，使得 $lim_(x->+infinity) x^p f(x)$ 存在，则 $integral_0^(+infinity) f(x) dif x$ 收敛.

③ 若 $integral_0^(+infinity) f(x) dif x$ 收敛，则存在 $p>1$，使得 $lim_(x->+infinity) x^p f(x)$ 存在. 其中真命题的个数为（　）.
#choices([0.],[1.],[2.],[3.])
]

#ezexam.question(label: n => [2025 数一 3])[
设函数 $f(x)$ 在区间 $[0,+infinity)$ 上可导，则（　）.
#choices([当 $lim_(x->+infinity) f(x)$ 存在时，$lim_(x->+infinity) f'(x)$ 存在.],[当 $lim_(x->+infinity) f'(x)$ 存在时，$lim_(x->+infinity) f(x)$ 存在.],[当 $lim_(x->+infinity) (integral_0^x f(t) dif t)/x$ 存在时，$lim_(x->+infinity) f(x)$ 存在.],[当 $lim_(x->+infinity) f(x)$ 存在时，$lim_(x->+infinity) (integral_0^x f(t) dif t)/x$ 存在.])
]

#ezexam.question(label: n => [2025 数二 11、数三 12])[
设 $integral_1^(+infinity) a/(x(2x+a)) dif x=ln 2$，则 $a=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数一 14])[
$integral_1^(+infinity) ln(x+1)/x^2 dif x=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2026 数二 11、数三 13])[
设 $p$ 为常数，若反常积分 $integral_0^(+infinity) arctan x/(x^p(x+1)) dif x$ 收敛，则 $p$ 的取值范围是#fillin(len: 4em)[].
]
