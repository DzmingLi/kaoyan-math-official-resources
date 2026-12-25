#import "../../template.typ": collection
#show: collection.with(title: "反常积分分类汇编", subject: "反常积分")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：反常积分

#ezexam.question(label: n => [1987 数三 2（3）、数四 2（3）])[
下列广义积分收敛的是（　）.
#choices([$integral_e^(+infinity) (ln x)/x dif x$],[$integral_e^(+infinity) 1/(x ln x)dif x$],[$integral_e^(+infinity)1/(x(ln x)^2)dif x$],[$integral_e^(+infinity)1/(x sqrt(ln x))dif x$])
#ezexam.solution(show-number: false)[
令 $t=ln x$，则四个积分可化为
$ integral_1^(+infinity) t dif t, quad integral_1^(+infinity) 1/t dif t, quad integral_1^(+infinity) 1/t^2 dif t, quad integral_1^(+infinity) 1/t^(1/2) dif t. $
故由 $integral_1^(+infinity) 1/x^alpha dif x$（$alpha>0$）的收敛性判别准则可知 C 收敛. 注　此题考查对广义积分 $integral_1^(+infinity) 1/x^alpha dif x$（$alpha>0$）敛散性的掌握.
]
]

#ezexam.question(label: n => [1988 数三 2（1）、数四 2（1）])[
设 $f(x)=integral_0^x e^(-t^2/2)dif t,-infinity<x<+infinity$，则：① $f'(x)=$ #fillin(len: 4em)[]，② $f(x)$ 的单调性是 #fillin(len: 4em)[]，③ 奇偶性是 #fillin(len: 4em)[]，④ 其图形的拐点是 #fillin(len: 4em)[]，⑤ 凹凸区间是 #fillin(len: 4em)[]，⑥ 水平渐近线是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
① 根据变上限求导公式，$f'(x)=e^(-x^2/2)$.
② 当 $x in (-infinity,+infinity)$ 时，$f'(x)>0$，故 $f(x)$ 单调增加.
③ 因为
$ f(-x)=integral_0^(-x)e^(-t^2/2)dif t=-integral_0^x e^(-u^2/2)dif u=-f(x), $
所以 $f(x)$ 为奇函数.
④ $f''(x)=-x e^(-x^2/2)$，令 $f''(x)=0$，解得 $x=0$，而 $f(0)=0$，故拐点为 $(0,0)$.
⑤ 当 $x<0$ 时，$f''(x)>0$；当 $x>0$ 时，$f''(x)<0$，故 $f(x)$ 图形当 $x<0$ 时凹，当 $x>0$ 时凸.
⑥ 因为
$ lim_(x->+infinity)integral_0^x e^(-t^2/2)dif t=sqrt(pi/2),quad lim_(x->-infinity)integral_0^x e^(-t^2/2)dif t=-sqrt(pi/2), $
所以有两条水平渐近线 $y=sqrt(pi/2)$ 和 $y=-sqrt(pi/2)$. 注：第⑥问关键要知道泊松积分 $integral_0^(+infinity)e^(-x^2)dif x=frac(sqrt(pi),2)$，推导如下：令 $I=integral_0^(+infinity)e^(-x^2)dif x$，则
$ I^2&=integral_0^(+infinity)e^(-x^2)dif x dot integral_0^(+infinity)e^(-y^2)dif y \
&=integral_0^(+infinity)integral_0^(+infinity)e^(-(x^2+y^2))dif x dif y \
&=integral.double_(x>=0,y>=0)e^(-(x^2+y^2))dif sigma. $
将直角坐标系变换到极坐标系，得
$ I^2=integral_0^(pi/2)integral_0^(+infinity)e^(-r^2)r dif r dif theta=frac(pi,2)(-frac(1,2))e^(-r^2)|_0^(+infinity)=frac(pi,4). $
因此 $I=frac(sqrt(pi),2)$，从而
$ integral_0^(+infinity)e^(-t^2/2)dif t=sqrt(2)integral_0^(+infinity)e^(-(t/sqrt(2))^2)dif(t/sqrt(2))=sqrt(2)integral_0^(+infinity)e^(-x^2)dif x=sqrt(pi/2). $
]
]

#ezexam.question(label: n => [1989 数一 6、数二 6])[
证明方程 $ln x=x/e-integral_0^pi sqrt(1-cos(2x))dif x$ 在区间 $(0,+infinity)$ 内有且仅有两个不同实根.
#ezexam.solution(show-number: false)[
$ integral_0^pi sqrt(1-cos 2x)dif x=integral_0^pi sqrt(2)|sin x|dif x=2sqrt(2). $
令 $F(x)=ln x-frac(x,e)+2sqrt(2)$，则 $F'(x)=frac(1,x)-frac(1,e)$，其唯一零点为 $x=e$. 因为
$ F(e^(-3))<0, quad F(e)=2sqrt(2)>0, quad F(e^4)<0, $
由零点存在定理知，在 $(e^(-3),e)$ 与 $(e,e^4)$ 中各至少有一个零点. 又 $F'(x)>0$ 在 $(0,e)$ 上成立，$F'(x)<0$ 在 $(e,+infinity)$ 上成立，所以这两个区间中各至多有一个零点. 因此原方程有且仅有两个不同实根. 注：本题只须知道定积分为正数，其具体值不是必需的.
]
]

#ezexam.question(label: n => [1995 数四 2（2）、数五 2（2）])[
下列广义积分发散的是（　）.
#choices[$integral_(-1)^1 1/sin x dif x$][$integral_(-1)^1 1/sqrt(1-x^2)dif x$][$integral_0^infinity e^(-x^2)dif x$][$integral_2^infinity 1/(x ln^2 x)dif x$]
#ezexam.solution(show-number: false)[
A.$1/sin x∼1/x$，在0两侧的广义积分分别发散；其余三个积分均收敛.
]
]

#ezexam.question(label: n => [1995 数四 6])[
计算 $integral_(-infinity)^(+infinity)integral_(-infinity)^(+infinity)min{x,y}e^(-(x^2+y^2))dif x dif y$.
#ezexam.solution(show-number: false)[
按 $x<=y$ 和 $y<=x$ 分区并利用对称性，
$ I=2integral_(-infinity)^infinity e^(-y^2)dif y integral_(-infinity)^y x e^(-x^2)dif x=-integral_(-infinity)^infinity e^(-2y^2)dif y=-sqrt(pi/2). $
]
]

#ezexam.question(label: n => [2004 数二 3])[
$integral_1^(+infinity) (dif x)/(x sqrt(x^2-1))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$pi/2$.
]
]

#ezexam.question(label: n => [2005 数四 9])[
下列结论中正确的是
#choices([$integral_1^(+infinity)(dif x)/(x(x+1))$ 与 $integral_0^1(dif x)/(x(x+1))$ 都收敛.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 与 $integral_0^1(dif x)/(x(x+1))$ 都发散.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 发散，$integral_0^1(dif x)/(x(x+1))$ 收敛.],[$integral_1^(+infinity)(dif x)/(x(x+1))$ 收敛，$integral_0^1(dif x)/(x(x+1))$ 发散.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2010 数一 3、数二 4])[
设 $m,n$ 均是正整数，则反常积分 $integral_0^1 (root(m,ln^2(1-x)))/(root(n,x))dif x$ 的收敛性
#choices([仅与 $m$ 的取值有关.],[仅与 $n$ 的取值有关.],[与 $m,n$ 的取值都有关.],[与 $m,n$ 的取值都无关.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2013 数二 4])[
设函数 $f(x)=cases(1/(x-1)^(alpha-1) & 1<x<e,1/(x ln^(alpha+1)x) & x>=e)$. 若反常积分 $integral_1^infinity f(x)dif x$ 收敛，则
#choices([$alpha<-2$.],[$alpha>2$.],[$-2<alpha<0$.],[$0<alpha<2$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2015 数二 1])[
下列反常积分中收敛的是
#choices([$integral_2^infinity 1/sqrt(x)dif x$.], [$integral_2^infinity (ln x)/x dif x$.], [$integral_2^infinity 1/(x ln x)dif x$.], [$integral_2^infinity x/e^x dif x$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2016 数一 1])[
若反常积分 $integral_0^infinity 1/(x^a(1+x)^b)dif x$ 收敛，则
#choices([$a<1$ 且 $b>1$.], [$a>1$ 且 $b>1$.], [$a<1$ 且 $a+b>1$.], [$a>1$ 且 $a+b>1$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2016 数二 3])[
反常积分① $integral_(-infinity)^0 1/x^2 e^(1/x) dif x$，② $integral_0^(+infinity) 1/x^2 e^(1/x) dif x$ 的敛散性为（　）.
#choices([①收敛，②收敛.],[①收敛，②发散.],[①发散，②收敛.],[①发散，②发散.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2019 数二 3])[
下列反常积分发散的是（　）.
#choices([$integral_0^infinity x e^(-x)dif x$.],[$integral_0^infinity x e^(-x^2)dif x$.],[$integral_0^infinity (arctan x)/(1+x^2)dif x$.],[$integral_0^infinity x/(1+x^2)dif x$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2020 数一 11])[
若函数 $f(x)$ 满足 $f''(x)+a f'(x)+f(x)=0$（$a>0$），且 $f(0)=m,f'(0)=n$，则 $integral_0^infinity f(x)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$a m+n$.
]
]

#ezexam.question(label: n => [2021 数一 11])[
求 $integral_0^infinity dif x/(x^2+2x+2)=$#fillin[].
#ezexam.solution(show-number: false)[
$pi/4$.
]
]

#ezexam.question(label: n => [2021 数二 11])[
求 $integral_(-infinity)^infinity abs(x)3^(-x^2)dif x=$#fillin[].
#ezexam.solution(show-number: false)[
$1/(ln 3)$.
]
]

#ezexam.question(label: n => [2022 数三 14])[
已知函数 $f(x)=cases(e^x & 0<=x<=1,0 & "其他")$，则 $integral_(-infinity)^infinity dif x integral_(-infinity)^infinity f(x)f(y-x)dif y=$#fillin[].
#ezexam.solution(show-number: false)[
$(e-1)^2$. 分析　本题考查二重反常积分. 解　根据函数的支集，区域为 $D={(x,y)|0<=x<=1,0<=y-x<=1}$. 所以
$ integral_(-infinity)^(+infinity)dif x integral_(-infinity)^(+infinity)f(x)f(y-x)dif y=integral_0^1 dif x integral_x^(x+1)e^y dif y $
$ =integral_0^1(e^(x+1)-e^x)dif x=(e-1)^2. $

典型错误　未观察 $f(y-x)$ 的支集，把区域误写成 $0<=x<=1,0<=y<=1$.
]
]

#ezexam.question(label: n => [2022 数二 5])[
设 $p$ 为常数，若反常积分 $integral_0^1 (ln x)/(x^p(1-x)^(1-p))dif x$ 收敛，则 $p$ 的取值范围是（　）.
#choices([$(-1,1)$.],[$(-1,2)$.],[$(-infinity,1)$.],[$(-infinity,2)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2023 数二 6])[
若函数 $f(a)=integral_2^infinity 1/(x(ln x)^(a+1))dif x$ 在 $a=a_0$ 处取得最小值，则 $a_0=$（　）.
#choices([$-1/(ln(ln 2))$.],[$-ln(ln 2)$.],[$1/(ln 2)$.],[$ln 2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数三 12])[
$integral_2^(+infinity) 5/(x^4+3x^2-4) dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(ln 3)/2-pi/8$.
]
]

#ezexam.question(label: n => [2024 数二 7])[
设非负函数 $f(x)$ 在 $[0,+infinity)$ 上连续，给出以下三个命题：

① 若 $integral_0^(+infinity) f^2(x) dif x$ 收敛，则 $integral_0^(+infinity) f(x) dif x$ 收敛.

② 若存在 $p>1$，使得 $lim_(x->+infinity) x^p f(x)$ 存在，则 $integral_0^(+infinity) f(x) dif x$ 收敛.

③ 若 $integral_0^(+infinity) f(x) dif x$ 收敛，则存在 $p>1$，使得 $lim_(x->+infinity) x^p f(x)$ 存在. 其中真命题的个数为（　）.
#choices([0.],[1.],[2.],[3.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数一 3])[
设函数 $f(x)$ 在区间 $[0,+infinity)$ 上可导，则（　）.
#choices([当 $lim_(x->+infinity) f(x)$ 存在时，$lim_(x->+infinity) f'(x)$ 存在.],[当 $lim_(x->+infinity) f'(x)$ 存在时，$lim_(x->+infinity) f(x)$ 存在.],[当 $lim_(x->+infinity) (integral_0^x f(t) dif t)/x$ 存在时，$lim_(x->+infinity) f(x)$ 存在.],[当 $lim_(x->+infinity) f(x)$ 存在时，$lim_(x->+infinity) (integral_0^x f(t) dif t)/x$ 存在.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2025 数二 11、数三 12])[
设 $integral_1^(+infinity) a/(x(2x+a)) dif x=ln 2$，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2$.
]
]

#ezexam.question(label: n => [2026 数一 14])[
$integral_1^(+infinity) ln(x+1)/x^2 dif x=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2ln 2$.
]
]

#ezexam.question(label: n => [2026 数二 11、数三 13])[
设 $p$ 为常数，若反常积分 $integral_0^(+infinity) arctan x/(x^p(x+1)) dif x$ 收敛，则 $p$ 的取值范围是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(0,2)$.
]
]
