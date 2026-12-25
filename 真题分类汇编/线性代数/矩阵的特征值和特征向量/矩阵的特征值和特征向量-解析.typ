#import "../../template.typ": collection
#show: collection.with(title: "矩阵的特征值和特征向量分类汇编", subject: "矩阵的特征值和特征向量")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：矩阵的特征值和特征向量

#ezexam.question(label: n => [1987 数三 十三])[
求方阵 $mat(-3,-1,2;0,-1,4;-1,0,1)$ 的实特征值与对应的特征向量.
#ezexam.solution(show-number: false)[
分析　求具体矩阵的特征值和特征向量，就是求解特征方程 $abs(lambda E-A)=0$ 和齐次线性方程组 $(lambda E-A)x=0$.

$ abs(lambda E-A)=mat(delim: "|", lambda+3,1,-2;0,lambda+1,-4;1,0,lambda-1) $
$ =mat(delim: "|", lambda+3,1,0;0,lambda+1,2(lambda-1);1,0,lambda-1) $
$ =(lambda-1)mat(delim: "|", lambda+3,1,0;0,lambda+1,2;1,0,1)=(lambda-1)(lambda^2+4lambda+5)=0, $
得实特征值为 $lambda=1$. 由 $A x=lambda x$，即
$ (lambda E-A)x=(E-A)x=mat(4,1,-2;0,2,-4;1,0,0)mat(x_1;x_2;x_3)=0, $
解得基础解系为 $alpha=(0,2,1)^T$. 故属于特征值 $lambda=1$ 的所有特征向量为 $k(0,2,1)^T$，其中 $k!=0$ 为任意常数.
]
]

#ezexam.question(label: n => [1987 数四 十三])[
求矩阵 $A=mat(-3,-1,2;0,-1,4;-1,0,4)$ 的实特征值与对应的特征向量.
#ezexam.solution(show-number: false)[
分析　求具体矩阵的特征值和特征向量，就是求解特征方程 $abs(lambda E-A)=0$ 和齐次线性方程组 $(lambda E-A)x=0$.

$ abs(lambda E-A)=mat(delim: "|", lambda+3,1,-2;0,lambda+1,-4;1,0,lambda-1) $
$ =mat(delim: "|", lambda+3,1,0;0,lambda+1,2(lambda-1);1,0,lambda-1) $
$ =(lambda-1)mat(delim: "|", lambda+3,1,0;0,lambda+1,2;1,0,1)=(lambda-1)(lambda^2+4lambda+5)=0, $
得实特征值为 $lambda=1$. 由 $A x=lambda x$，即
$ (lambda E-A)x=(E-A)x=mat(4,1,-2;0,2,-4;1,0,0)mat(x_1;x_2;x_3)=0, $
解得基础解系为 $alpha=(0,2,1)^T$. 故属于特征值 $lambda=1$ 的所有特征向量为 $k(0,2,1)^T$，其中 $k!=0$ 为任意常数.
]
]

#ezexam.question(label: n => [1989 数一 8])[
假设 $lambda$ 为 $n$ 阶可逆矩阵 $A$ 的一个特征值，证明：

（1）$1/lambda$ 为 $A^(-1)$ 的特征值；

（2）$abs(A)/lambda$ 为 $A$ 的伴随矩阵 $A^*$ 的特征值.
#ezexam.solution(show-number: false)[
（1）设 $A bold(x)=lambda bold(x),bold(x)!=bold(0)$. 因 $A$ 可逆，$lambda!=0$. 左乘 $A^(-1)$，得 $bold(x)=lambda A^(-1)bold(x)$，即
$ A^(-1)bold(x)=frac(1,lambda)bold(x). $
所以 $frac(1,lambda)$ 为 $A^(-1)$ 的特征值.
（2）由 $A^(-1)=A^* /|A|$，得
$ A^*bold(x)=frac(|A|,lambda)bold(x). $
所以 $frac(|A|,lambda)$ 为 $A^*$ 的特征值. 注：讨论抽象矩阵的特征值，常从定义出发，利用矩阵之间的关系求其特征值和特征向量之间的关系.
]
]

#ezexam.question(label: n => [1989 数三 9、数四 8])[
设 $A=mat(-1,2,2;2,-1,-2;2,-2,-1)$.

（1）试求矩阵 $A$ 的特征值；（2分）

（2）利用（1）小题的结果，求矩阵 $E+A^(-1)$ 的特征值，其中 $E$ 是三阶单位矩阵.（3分）
#ezexam.solution(show-number: false)[
（1）特征方程为
$ |lambda E-A|&=mat(delim:"|",lambda+1,-2,-2;-2,lambda+1,2;-2,2,lambda+1) \
&=mat(delim:"|",lambda+1,-2,-2;lambda-1,lambda-1,0;-2,2,lambda+1) \
&=(lambda-1)^2(lambda+5)=0. $
故 $A$ 的特征值为 $1,1,-5$.
（2）设 $lambda$ 为 $A$ 的特征值，$x$ 为相应的非零特征向量，则 $A x=lambda x$，从而 $A^(-1)x=frac(1,lambda)x$，故
$ (E+A^(-1))x=(1+frac(1,lambda))x. $
因此 $E+A^(-1)$ 的特征值为 $2,2,4/5$. 注：已知 $A$ 的特征值，求 $A^*$、$A^(-1)$ 及有关矩阵的特征值，可从 $A x=lambda x$ 出发讨论.
]
]

#ezexam.question(label: n => [1990 数三 8])[
设 $A$ 为 $n$ 阶矩阵，$lambda_1$ 和 $lambda_2$ 是 $A$ 的两个不同的特征值，$x_1,x_2$ 是分别属于 $lambda_1$ 和 $lambda_2$ 的特征向量. 试证明 $x_1+x_2$ 不是 $A$ 的特征向量.
#ezexam.solution(show-number: false)[
反证法：若 $bold(x)_1+bold(x)_2$ 是对应特征值 $lambda$ 的特征向量，则
$ A(bold(x)_1+bold(x)_2)=lambda(bold(x)_1+bold(x)_2). $
又 $A bold(x)_1=lambda_1bold(x)_1,A bold(x)_2=lambda_2bold(x)_2$，所以
$ (lambda_1-lambda)bold(x)_1+(lambda_2-lambda)bold(x)_2=bold(0). $
因不同特征值对应的特征向量线性无关，得 $lambda_1=lambda_2=lambda$，与假设矛盾. 注：抽象矩阵的特征值、特征向量问题，往往从定义入手.
]
]

#ezexam.question(label: n => [1990 数四 7])[
设方阵 $A$ 满足条件 $A^T A=E$，其中 $A^T$ 是 $A$ 的转置矩阵，$E$ 为单位阵. 试证明 $A$ 的实特征向量所对应的特征值的绝对值等于1.
#ezexam.solution(show-number: false)[
设 $x$ 是 $A$ 的实特征向量，对应特征值为 $lambda$，则 $A x=lambda x$，$x^T A^T=lambda x^T$. 因而
$ x^T A^T A x=lambda^2 x^T x, quad x^T x=lambda^2 x^T x, quad (lambda^2-1)x^T x=0. $
因为 $x$ 为实特征向量，故 $x^T x>0$，所以 $lambda^2-1=0$，即 $|lambda|=1$. 注：抽象矩阵满足一定关系式，讨论其特征值、特征向量问题时一般用定义.
]
]

#ezexam.question(label: n => [1991 数五 12])[
已知向量 $alpha=(1,k,1)^T$ 是矩阵 $A=mat(2,1,1;1,2,1;1,1,2)$ 的逆矩阵 $A^(-1)$ 的特征向量，试求常数 $k$ 的值.
#ezexam.solution(show-number: false)[
设对应特征值为 $lambda$，则 $A^(-1)alpha=lambda alpha$，即 $alpha=lambda A alpha$. 比较分量得
$ lambda(3+k)=1, quad lambda(2+2k)=k. $
消去 $lambda$ 得 $k^2+k-2=0$，故 $k=-2$ 或 $k=1$；对应的 $lambda$ 分别为1和 $1/4$.
]
]

#ezexam.question(label: n => [1992 数一 9])[
设3阶矩阵 $A$ 的特征值为 $lambda_1=1,lambda_2=2,lambda_3=3$，对应的特征向量依次为 $xi_1=mat(1;1;1),xi_2=mat(1;2;4),xi_3=mat(1;3;9)$，又向量 $beta=mat(1;2;3)$.

（1）将 $beta$ 用 $xi_1,xi_2,xi_3$ 线性表出.

（2）求 $A^n beta$（$n$ 为自然数）.
#ezexam.solution(show-number: false)[
（1）设 $beta=x_1 xi_1+x_2 xi_2+x_3 xi_3$，对增广矩阵进行行变换：
$ mat(augment:#(vline:3),1,1,1,1;1,2,3,1;1,4,9,3) -> mat(augment:#(vline:3),1,1,1,1;0,1,2,0;0,3,8,2) -> mat(augment:#(vline:3),1,1,1,1;0,1,2,0;0,0,1,1). $
解得 $x_1=2,x_2=-2,x_3=1$，所以 $beta=2xi_1-2xi_2+xi_3$.
（2）方法一：由 $A xi_i=lambda_i xi_i$ 得 $A^n xi_i=lambda_i^n xi_i$，因此
$ A^n beta&=2A^n xi_1-2A^n xi_2+A^n xi_3 \
&=2 mat(1;1;1)-2 dot 2^n mat(1;2;4)+3^n mat(1;3;9) \
&=mat(2-2^(n+1)+3^n;2-2^(n+2)+3^(n+1);2-2^(n+3)+3^(n+2)). $
方法二：用相似对角化，令 $P=(xi_1,xi_2,xi_3)$，则 $P^(-1)A P=mat(1,0,0;0,2,0;0,0,3)$，所以
$ A^n=P mat(1,0,0;0,2^n,0;0,0,3^n)P^(-1). $
$ A^n beta&=mat(1,1,1;1,2,3;1,4,9)mat(1,0,0;0,2^n,0;0,0,3^n)frac(1,2)mat(6,-5,1;-6,8,-2;2,-3,1)mat(1;1;3) \
&=mat(2-2^(n+1)+3^n;2-2^(n+2)+3^(n+1);2-2^(n+3)+3^(n+2)). $
注：相似对角化可用于求 $A^n$，但本题解法一利用特征值与特征向量更为简单.
]
]

#ezexam.question(label: n => [1992 数四 1（4）])[
矩阵 $A=mat(1,1,1,1;1,1,1,1;1,1,1,1;1,1,1,1)$ 的非零特征值是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由
$ |lambda E-A|&=abs(mat(lambda-1,-1,-1,-1;-1,lambda-1,-1,-1;-1,-1,lambda-1,-1;-1,-1,-1,lambda-1)) \
&=abs(mat(lambda-4,-1,-1,-1;lambda-4,lambda-1,-1,-1;lambda-4,-1,lambda-1,-1;lambda-4,-1,-1,lambda-1))=(lambda-4)lambda^3=0, $
得 $lambda=4$ 或 $0$，所以非零特征值为 $4$. 注：若 $r(A)=1$，则矩阵的特征值为 $lambda_1=sum_(i=1)^n a_(i i),lambda_2=dots=lambda_n=0$.
]
]

#ezexam.question(label: n => [1993 数五 2（4）])[
设 $lambda=2$ 是非奇异矩阵 $A$ 的一个特征值，则矩阵 $(1/3 A^2)^(-1)$ 有一特征值等于（　）.
#choices[$4/3$][$3/4$][$1/2$][$1/4$]
#ezexam.solution(show-number: false)[
B. 矩阵为 $3A^(-2)$，对应特征值为 $3/lambda^2=3/4$.
]
]

#ezexam.question(label: n => [1993 数四 2（3）])[
$n$ 阶方阵 $A$ 具有 $n$ 个不同的特征值是 $A$ 与对角阵相似的（　）.
#choices[充分必要条件][充分而非必要条件][必要而非充分条件][既非充分也非必要条件]
#ezexam.solution(show-number: false)[
B. 不同特征值对应的特征向量线性无关，故此条件充分；单位矩阵可以对角化但特征值重复，故不必要.
]
]

#ezexam.question(label: n => [1994 数二 8（1）])[
设 $A$ 是 $n$ 阶方阵，$2,4,dots,2n$ 是 $A$ 的 $n$ 个特征值，$I$ 是 $n$ 阶单位阵，计算行列式 $det(A-3I)$ 的值.
#ezexam.solution(show-number: false)[
$A-3I$ 的特征值为 $-1,1,3,dots,2n-3$，故
$ det(A-3I)=product_(k=1)^n (2k-3)=-(2n-3)!!. $
]
]

#ezexam.question(label: n => [1994 数四 10、数五 10])[
设 $A=mat(0,0,1;x,1,y;1,0,0)$ 有三个线性无关的特征向量，求 $x$ 和 $y$ 应满足的条件.
#ezexam.solution(show-number: false)[
特征多项式为 $(lambda-1)^2(lambda+1)$. 可对角化要求特征值1的特征子空间维数为2，即 $op("rank")(I-A)=1$. 矩阵 $I-A$ 的非零行 $(1,0,-1)$、$(-x,0,-y)$ 成比例，等价于 $x+y=0$. 这也是充分条件.
]
]

#ezexam.question(label: n => [1995 数一 8、数二 8（2）])[
设三阶实对称矩阵 $A$ 的特征值为 $lambda_1=-1$、$lambda_2=lambda_3=1$，对应于 $lambda_1$ 的特征向量为 $xi_1=(0,1,1)^T$，求 $A$.
#ezexam.solution(show-number: false)[
令 $v=xi_1/sqrt(2)$. 实对称矩阵在 $v$ 的正交补上作用为恒等映射，因此 $A=I-2v v^T=mat(1,0,0;0,0,-1;0,-1,0)$.
]
]

#ezexam.question(label: n => [1996 数五 10])[
设有4阶矩阵 $A$ 满足条件 $det(sqrt(2)I+A)=0$、$A A^T=2I$、$det A<0$，其中 $I$ 是4阶单位阵. 求方阵 $A$ 的伴随矩阵 $A^*$ 的一个特征值.
#ezexam.solution(show-number: false)[
第一式表明 $A$ 有特征值 $lambda=-sqrt(2)$. 第二式给出 $(det A)^2=16$，结合 $det A<0$ 得 $det A=-4$. 故 $A^*=(det A)A^(-1)$ 有特征值 $(det A)/lambda=2sqrt(2)$.
]
]

#ezexam.question(label: n => [1996 数四 9])[
设矩阵 $A=mat(0,1,0,0;1,0,0,0;0,0,y,1;0,0,1,2)$.

（1）已知 $A$ 的一个特征值为3，求 $y$；

（2）求矩阵 $P$，使 $(A P)^T(A P)$ 为对角矩阵.
#ezexam.solution(show-number: false)[
（1）$det(lambda I-A)=(lambda^2-1)[(lambda-y)(lambda-2)-1]$，代入3得 $y=2$.

（2）此时 $A^T A=A^2=mat(1,0,0,0;0,1,0,0;0,0,5,4;0,0,4,5)$. 配方得 $X^T A^2 X=x_1^2+x_2^2+5(x_3+4x_4/5)^2+9x_4^2/5$. 因此可取
$ P=mat(1,0,0,0;0,1,0,0;0,0,1,-4/5;0,0,0,1), $
则 $(A P)^T(A P)=op("diag")(1,1,5,9/5)$.
]
]

#ezexam.question(label: n => [1997 数一 7（2）])[
已知 $xi=(1,1,-1)^T$ 是矩阵 $A=mat(2,-1,2;5,a,3;-1,b,-2)$ 的一个特征向量.

（i）试确定参数 $a,b$ 及特征向量 $xi$ 所对应的特征值；

（ii）问 $A$ 能否相似于对角阵？说明理由.
#ezexam.solution(show-number: false)[
（i）由 $A xi=lambda xi$ 得 $-1=lambda$、$a+2=lambda$、$b+1=-lambda$，故 $a=-3$、$b=0$、$lambda=-1$.

（ii）此时 $det(lambda I-A)=(lambda+1)^3$，而 $op("r")(A+I)=2$，所以唯一特征值 $-1$ 的特征子空间仅为一维，$A$ 不能相似于对角阵.
]
]

#ezexam.question(label: n => [1997 数三 10])[
设三阶实对称矩阵 $A$ 的特征值是1、2、3；矩阵 $A$ 属于特征值1、2的特征向量分别是 $alpha_1=(-1,-1,1)^T$、$alpha_2=(1,-2,-1)^T$.

（1）求 $A$ 属于特征值3的特征向量；

（2）求矩阵 $A$.
#ezexam.solution(show-number: false)[
（1）实对称矩阵不同特征值的特征向量正交. 解 $alpha_1^T alpha_3=alpha_2^T alpha_3=0$，得 $alpha_3=k(1,0,1)^T$，$k≠0$.

（2）取 $P=mat(-1,1,1;-1,-2,0;1,-1,1)$，则
$ P^(-1)=mat(-1/3,-1/3,1/3;1/6,-1/3,-1/6;1/2,0,1/2). $
于是
$ A=P op("diag")(1,2,3)P^(-1)=1/6 mat(13,-2,5;-2,10,2;5,2,13). $
]
]

#ezexam.question(label: n => [1998 数一 1（4）])[
设 $A$ 为 $n$ 阶矩阵，$|A|!=0$，$A^*$ 为 $A$ 的伴随矩阵，$E$ 为 $n$ 阶单位矩阵. 若 $A$ 有特征值 $lambda$，则 $(A^*)^2+E$ 必有特征值#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(frac(|A|,lambda))^2+1$.
]
]

#ezexam.question(label: n => [1998 数三 9、数四 9])[
设向量 $bold(alpha)=(a_1,a_2,dots,a_n)^"T"$，$bold(beta)=(b_1,b_2,dots,b_n)^"T"$ 都是非零向量，且满足条件 $bold(alpha)^"T" bold(beta)=0$. 记 $n$ 阶矩阵 $A=bold(alpha)bold(beta)^"T"$. 求：

（1）$A^2$；

（2）矩阵 $A$ 的特征值和特征向量.
#ezexam.solution(show-number: false)[
（1）由 $A=bold(alpha)bold(beta)^"T"$ 和 $bold(alpha)^"T" bold(beta)=0$，有
$ A^2=A A&=(bold(alpha)bold(beta)^"T")(bold(alpha)bold(beta)^"T") \
&=bold(alpha)(bold(beta)^"T" bold(alpha))bold(beta)^"T"=(bold(beta)^"T" bold(alpha))bold(alpha)bold(beta)^"T" quad "（1分）" \
&=(bold(alpha)^"T" bold(beta))bold(alpha)bold(beta)^"T"=O, $
即 $A^2$ 为 $n$ 阶零矩阵. （3分）

（2）设 $lambda$ 为 $A$ 的任一特征值，$A$ 的属于特征值 $lambda$ 的特征向量为 $bold(x)$（$bold(x)!=0$），则 $A bold(x)=lambda bold(x)$. 于是
$ A^2 bold(x)=lambda A bold(x)=lambda^2 bold(x). quad "（4分）" $
因为 $A^2=O$，所以 $lambda^2 bold(x)=0$，因为 $bold(x)!=0$，故 $lambda=0$，即矩阵 $A$ 的特征值全为零. （5分）

不妨设向量 $bold(alpha),bold(beta)$ 中分量 $a_1!=0,b_1!=0$，对齐次线性方程组 $(0E-A)bold(x)=0$ 的系数矩阵施以初等行变换：
$ -A=mat(-a_1 b_1,-a_1 b_2,dots,-a_1 b_n;-a_2 b_1,-a_2 b_2,dots,-a_2 b_n;dots.v,dots.v,,dots.v;-a_n b_1,-a_n b_2,dots,-a_n b_n) ->mat(b_1,b_2,dots,b_n;0,0,dots,0;dots.v,dots.v,,dots.v;0,0,dots,0). quad "（6分）" $
由此可得该方程组的基础解系为：
$ bold(alpha)_1=(-frac(b_2,b_1),1,0,dots,0)^"T", quad bold(alpha)_2=(-frac(b_3,b_1),0,1,dots,0)^"T", dots, \
bold(alpha)_(n-1)=(-frac(b_n,b_1),0,0,dots,1)^"T". quad "（8分）" $
于是 $A$ 的属于特征值 $lambda=0$ 的全部特征向量为 $c_1 bold(alpha)_1+c_2 bold(alpha)_2+dots+c_(n-1)bold(alpha)_(n-1)$（$c_1,c_2,dots,c_(n-1)$ 是不全为零的任意常数）. （9分）
]
]

#ezexam.question(label: n => [1999 数一 1（4）])[
设 $n$ 阶矩阵 $A$ 的元素全为1，则 $A$ 的 $n$ 个特征值是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$n,underbrace(0 comma dots comma 0,n-1"个")$.
]
]

#ezexam.question(label: n => [1999 数一 10])[
设矩阵 $A=mat(a,-1,c;5,b,3;1-c,0,-a)$，其行列式 $|A|=-1$，又 $A$ 的伴随矩阵 $A^*$ 有一个特征值 $lambda_0$，属于 $lambda_0$ 的一个特征向量为 $bold(alpha)=(-1,-1,1)^"T"$，求 $a,b,c$ 和 $lambda_0$ 的值.
#ezexam.solution(show-number: false)[
根据题设可得
$ A A^*=|A|E=-E quad "（1分）" $
和
$ A^* bold(alpha)=lambda_0 bold(alpha). quad "（2分）" $
于是 $A A^* bold(alpha)=A(lambda_0 bold(alpha))=lambda_0 A bold(alpha)$. 又 $A A^* bold(alpha)=-E bold(alpha)=-bold(alpha)$，所以 $lambda_0 A bold(alpha)=-bold(alpha)$，即
$ lambda_0 mat(a,-1,c;5,b,3;1-c,0,-a)vec(-1,-1,1)=-vec(-1,-1,1). quad "（4分）" $
由此可得
$ cases(lambda_0(-a+1+c)=1 & quad "（1）",lambda_0(-5-b+3)=1 & quad "（2）",lambda_0(-1+c-a)=-1 & quad "（3）"). $
由（1）和（3）解得 $lambda_0=1$. （5分）

将 $lambda_0=1$ 代入（2）和（1），得 $b=-3,a=c$. 由 $|A|=-1$ 和 $a=c$，有
$ mat(delim:"|",a,-1,a;5,-3,3;1-a,0,-a)=a-3=-1, $
故 $a=c=2$. 因此
$ a=2,b=-3,c=2,lambda_0=1. quad "（8分）" $
]
]

#ezexam.question(label: n => [1999 数三 2（4）、数四 2（4）])[
设 $A,B$ 为 $n$ 阶矩阵，且 $A$ 与 $B$ 相似，$E$ 为 $n$ 阶单位矩阵，则（　）.
#choices[$lambda E-A=lambda E-B$.][$A$ 与 $B$ 有相同的特征值和特征向量.][$A$ 与 $B$ 都相似于一个对角矩阵.][对任意常数 $t$，$t E-A$ 与 $t E-B$ 相似.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [1999 数三 9])[
设矩阵 $A=mat(a,-1,c;5,b,3;1-c,0,-a)$，且 $|A|=-1$. 又设 $A$ 的伴随矩阵 $A^*$ 有特征值 $lambda_0$，属于 $lambda_0$ 的特征向量为 $alpha=(-1,-1,1)^T$，求 $a,b,c$ 及 $lambda_0$ 的值.
#ezexam.solution(show-number: false)[
由 $A^* alpha=lambda_0 alpha$，$A A^*=|A|E=-E$， （1分）
有 $A A^* alpha=lambda_0 A alpha$，从而 $-alpha=lambda_0 A alpha$，或
$ lambda_0 mat(a,-1,c;5,b,3;1-c,0,-a)mat(-1;-1;1)=-mat(-1;-1;1). quad "（3分）" $
由此可得
$ cases(lambda_0(-a+1+c)=1 quad "（1）",lambda_0(-5-b+3)=1 quad "（2）",lambda_0(-1+c-a)=-1 quad "（3）"). quad "（4分）" $
由（1）和（3），解得 $lambda_0=1$. （5分）

将 $lambda_0=1$ 代入（2）和（1），得
$ b=-3,quad a=c. quad "（7分）" $
由 $|A|=-1$ 和 $a=c$，有
$ mat(delim:"|",a,-1,a;5,-3,3;1-a,0,-a)=a-3=-1, quad "（8分）" $
故 $a=c=2$. 因此
$ a=2,b=-3,c=2,lambda_0=1. quad "（9分）" $
]
]

#ezexam.question(label: n => [2000 数一 11])[
某试验性生产线每年一月份进行熟练工与非熟练工的人数统计，然后将 $frac(1,6)$ 熟练工支援其他生产部门，其缺额由招收新的非熟练工补齐. 新、老非熟练工经过培训及实践至年终考核有 $frac(2,5)$ 成为熟练工. 设第 $n$ 年一月份统计时熟练工和非熟练工所占百分比分别为 $x_n$ 和 $y_n$，记成向量 $mat(x_n;y_n)$.

（1）求 $mat(x_(n+1);y_(n+1))$ 与 $mat(x_n;y_n)$ 的关系式并写成矩阵形式：$mat(x_(n+1);y_(n+1))=A mat(x_n;y_n)$；

（2）验证 $eta_1=mat(4;1),eta_2=mat(-1;1)$ 是 $A$ 的两个线性无关的特征向量，并求出相应的特征值；

（3）当 $mat(x_1;y_1)=mat(frac(1,2);frac(1,2))$ 时，求 $mat(x_(n+1);y_(n+1))$.
#ezexam.solution(show-number: false)[
（1）$cases(x_(n+1)=frac(5,6)x_n+frac(2,5)(frac(1,6)x_n+y_n),y_(n+1)=frac(3,5)(frac(1,6)x_n+y_n))$. 化简得 $cases(x_(n+1)=frac(9,10)x_n+frac(2,5)y_n,y_(n+1)=frac(1,10)x_n+frac(3,5)y_n)$，

即 $mat(x_(n+1);y_(n+1))=mat(frac(9,10),frac(2,5);frac(1,10),frac(3,5))mat(x_n;y_n)$，于是
$ A=mat(frac(9,10),frac(2,5);frac(1,10),frac(3,5)). quad "（3分）" $
（2）令 $P=(eta_1,eta_2)=mat(4,-1;1,1)$，则由 $|P|=5!=0$ 知，$eta_1,eta_2$ 线性无关. 因 $A eta_1=mat(4;1)=eta_1$，故 $eta_1$ 为 $A$ 的特征向量，且相应的特征值 $lambda_1=1$. 因 $A eta_2=mat(-frac(1,2);frac(1,2))=frac(1,2)eta_2$，故 $eta_2$ 为 $A$ 的特征向量，且相应的特征值 $lambda_2=frac(1,2)$. （4分）

（3）
$ mat(x_(n+1);y_(n+1))=A mat(x_n;y_n)=A^2 mat(x_(n-1);y_(n-1))=dots=A^n mat(x_1;y_1)=A^n mat(frac(1,2);frac(1,2)). quad "（5分）" $
由 $P^(-1)A P=mat(lambda_1,0;0,lambda_2)$，有 $A=P mat(lambda_1,0;0,lambda_2)P^(-1)$. 于是
$ A^n=P mat(lambda_1,0;0,lambda_2)^n P^(-1). quad "（6分）" $
又 $P^(-1)=frac(1,5)mat(1,1;-1,4)$，故
$ A^n&=frac(1,5)mat(4,-1;1,1)mat(1,0;0,(frac(1,2))^n)mat(1,1;-1,4) \
&=frac(1,5)mat(4+(frac(1,2))^n,4-4(frac(1,2))^n;1-(frac(1,2))^n,1+4(frac(1,2))^n). $
因此
$ mat(x_(n+1);y_(n+1))=A^n mat(frac(1,2);frac(1,2))=frac(1,10)mat(8-3(frac(1,2))^n;2+3(frac(1,2))^n). quad "（8分）" $
]
]

#ezexam.question(label: n => [2000 数三 1（3）])[
若四阶矩阵 $A$ 与 $B$ 相似，矩阵 $A$ 的特征值为 $frac(1,2),frac(1,3),frac(1,4),frac(1,5)$，则行列式 $|B^(-1)-E|=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
24.
]
]

#ezexam.question(label: n => [2002 数一 10])[
设 $A,B$ 为同阶方阵，

（1）如果 $A,B$ 相似，试证 $A,B$ 的特征多项式相等.

（2）举一个二阶方阵的例子说明（1）的逆命题不成立.

（3）当 $A,B$ 均为实对称矩阵时，试证（1）的逆命题成立.
#ezexam.solution(show-number: false)[
*证* （1）若 $A,B$ 相似，那么存在可逆矩阵 $P$，使 $P^(-1)A P=B$. 故
$ |lambda E-B| &= |lambda E-P^(-1)A P|=|P^(-1)lambda E P-P^(-1)A P| \
&=|P^(-1)(lambda E-A)P|=|P^(-1)||lambda E-A||P| \
&=|P^(-1)||P||lambda E-A|=|lambda E-A|. $
（2）令 $A=mat(0,1;0,0)$，$B=mat(0,0;0,0)$，那么 $|lambda E-A|=lambda^2=|lambda E-B|$，但 $A,B$ 不相似. 否则，存在可逆矩阵 $P$，使 $P^(-1)A P=B=O$，从而 $A=P O P^(-1)=O$，矛盾.

（3）由 $A,B$ 均为实对称矩阵知，$A,B$ 均相似于对角阵. 若 $A,B$ 的特征多项式相等，记特征多项式的根为 $lambda_1,dots,lambda_n$，则有
$ A #text[相似于] mat(lambda_1,,;,dots.down,;,,lambda_n), quad B #text[也相似于] mat(lambda_1,,;,dots.down,;,,lambda_n), $
即存在可逆矩阵 $P,Q$ 使
$ P^(-1)A P=mat(lambda_1,,;,dots.down,;,,lambda_n)=Q^(-1)B Q. $
于是 $(P Q^(-1))^(-1)A(P Q^(-1))=B$. 由 $P Q^(-1)$ 为可逆矩阵知，$A$ 与 $B$ 相似.
]
]

#ezexam.question(label: n => [2002 数三 2（4）])[
设 $A$ 是 $n$ 阶实对称矩阵，$P$ 是 $n$ 阶可逆矩阵. 已知 $n$ 维列向量 $alpha$ 是 $A$ 的属于特征值 $lambda$ 的特征向量，则矩阵 $(P^(-1)A P)^T$ 属于特征值 $lambda$ 的特征向量是（　）.
#choices[$P^(-1)alpha$.][$P^T alpha$.][$P alpha$.][$(P^(-1))^T alpha$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2002 数二 1（5）])[
矩阵 $mat(0,-2,-2;2,2,-2;-2,-2,2)$ 的非零特征值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
4.
]
]

#ezexam.question(label: n => [2003 数一 9])[
设矩阵 $A=mat(3,2,2;2,3,2;2,2,3),P=mat(0,1,0;1,0,1;0,0,1),B=P^(-1)A^* P$，求 $B+2E$ 的特征值与特征向量，其中 $A^*$ 为 $A$ 的伴随矩阵，$E$ 为3阶单位矩阵.
#ezexam.solution(show-number: false)[
*解法1* 经计算可得
$ A^*=mat(5,-2,-2;-2,5,-2;-2,-2,5), quad P^(-1)=mat(0,1,-1;1,0,0;0,0,1), \
B=P^(-1)A^* P=mat(7,0,0;-2,5,-4;-2,-2,3). $
从而
$ B+2E=mat(9,0,0;-2,7,-4;-2,-2,5), \
|lambda E-(B+2E)|=mat(delim:"|",lambda-9,0,0;2,lambda-7,4;2,2,lambda-5)=(lambda-9)^2(lambda-3), $
故 $B+2E$ 的特征值为9，9，3. 当 $lambda_1=lambda_2=9$ 时，对应的线性无关特征向量可取为 $eta_1=mat(-1;1;0),eta_2=mat(-2;0;1)$，所以对应于特征值9的全部特征向量为
$ k_1 eta_1+k_2 eta_2=k_1 mat(-1;1;0)+k_2 mat(-2;0;1), $
其中 $k_1,k_2$ 是不全为零的任意常数. 当 $lambda_3=3$ 时，对应的一个特征向量为 $eta_3=mat(0;1;1)$，所以对应于特征值3的全部特征向量为 $k_3 eta_3=k_3 mat(0;1;1)$，其中 $k_3$ 是不为零的任意常数.

*解法2* 设 $A$ 的特征值为 $lambda$，对应的特征向量为 $eta$，即 $A eta=lambda eta$. 由于 $|A|=7!=0$，所以 $lambda!=0$. 又因 $A^* A=|A|E$，故有 $A^* eta=|A|/lambda eta$. 于是有
$ B(P^(-1)eta)=P^(-1)A^* P(P^(-1)eta)=|A|/lambda (P^(-1)eta), \
(B+2E)P^(-1)eta=(|A|/lambda+2)P^(-1)eta. $
因此，$|A|/lambda+2$ 为 $B+2E$ 的特征值，对应的特征向量为 $P^(-1)eta$. 由于
$ |lambda E-A|=mat(delim:"|",lambda-3,-2,-2;-2,lambda-3,-2;-2,-2,lambda-3)=(lambda-1)^2(lambda-7), $
故 $A$ 的特征值为 $lambda_1=lambda_2=1,lambda_3=7$. 当 $lambda_1=lambda_2=1$ 时，对应的线性无关特征向量可取为 $eta_1=mat(-1;1;0),eta_2=mat(-1;0;1)$. 当 $lambda_3=7$ 时，对应的一个特征向量为 $eta_3=mat(1;1;1)$. 由 $P^(-1)=mat(0,1,-1;1,0,0;0,0,1)$，得
$ P^(-1)eta_1=mat(1;-1;0),quad P^(-1)eta_2=mat(-1;-1;1),quad P^(-1)eta_3=mat(0;1;1). $
因此，$B+2E$ 的三个特征值分别为9，9，3. 对应于特征值9的全部特征向量为
$ k_1 P^(-1)eta_1+k_2 P^(-1)eta_2=k_1 mat(1;-1;0)+k_2 mat(-1;-1;1), $
其中 $k_1,k_2$ 是不全为零的任意常数；对应于特征值3的全部特征向量为 $k_3 P^(-1)eta_3=k_3 mat(0;1;1)$，其中 $k_3$ 是不为零的任意常数.
]
]

#ezexam.question(label: n => [2003 数二 11])[
若矩阵 $A=mat(2,2,0;8,2,a;0,0,6)$ 相似于对角矩阵 $Lambda$，试确定常数 $a$ 的值；并求可逆矩阵 $P$ 使 $P^(-1) A P=Lambda$.
#ezexam.solution(show-number: false)[
解 矩阵 $A$ 的特征多项式为
$ |lambda E-A|&=mat(delim:"|",lambda-2,-2,0;-8,lambda-2,-a;0,0,lambda-6) \
&=(lambda-6)[(lambda-2)^2-16]=(lambda-6)^2 (lambda+2), $
故 $A$ 的特征值 $lambda_1=lambda_2=6,lambda_3=-2$. 由于 $A$ 相似于对角矩阵 $Lambda$，故对应于 $lambda_1=lambda_2=6$ 应有两个线性无关的特征向量，因此矩阵 $6E-A$ 的秩应为1. 从而有
$ 6E-A=mat(4,-2,0;-8,4,-a;0,0,0)->mat(2,-1,0;0,0,a;0,0,0), $
知 $a=0$. 于是对应于 $lambda_1=lambda_2=6$ 的两个线性无关特征向量可取为
$ xi_1=mat(0;0;1),xi_2=mat(1;2;0). $
当 $lambda_3=-2$ 时
$ lambda E-A=mat(-4,-2,0;-8,-4,0;0,0,-8)->mat(2,1,0;0,0,1;0,0,0), $
解方程组 $cases(2x_1+x_2=0,x_3=0)$，得对应于 $lambda_3=-2$ 的特征向量 $xi_3=mat(1;-2;0)$. 令 $P=mat(0,1,1;0,2,-2;1,0,0)$，则 $P$ 可逆，并有 $P^(-1) A P=Lambda$.
]
]

#ezexam.question(label: n => [2003 数四 2（4）])[
设矩阵 $B=mat(0,0,1;0,1,0;1,0,0)$，已知矩阵 $A$ 相似于 $B$，则 $op("秩")(A-2E)$ 与 $op("秩")(A-E)$ 之和等于（　）.
#choices[2.][3.][4.][5.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数四 10])[
设矩阵 $A=mat(2,1,1;1,2,1;1,1,a)$ 可逆，向量 $alpha=mat(1;b;1)$ 是矩阵 $A^*$ 的一个特征向量，$lambda$ 是 $alpha$ 对应的特征值，其中 $A^*$ 是矩阵 $A$ 的伴随矩阵. 试求 $a,b$ 和 $lambda$ 的值.
#ezexam.solution(show-number: false)[
解 矩阵 $A^*$ 的属于特征值 $lambda$ 的特征向量为 $alpha$，由于矩阵 $A$ 可逆，故 $A^*$ 可逆. 于是 $lambda != 0,|A| != 0$，且
$ A^* alpha=lambda alpha. $
两边同时左乘矩阵 $A$，得
$ A A^* alpha=lambda A alpha, quad A alpha=|A|/lambda alpha, $
即
$ mat(2,1,1;1,2,1;1,1,a)mat(1;b;1)=|A|/lambda mat(1;b;1), $
由此，得方程组
$ cases(3+b=|A|/lambda & #text[①],2+2b=|A|/lambda b & #text[②],a+b+1=|A|/lambda & #text[③]). $
由式①，②解得 $b=1$ 或 $b=-2$；由式①，③解得 $a=2$. 由于
$ |A|=mat(delim:"|",2,1,1;1,2,1;1,1,a)=3a-2=4, $
根据①式知，特征向量 $alpha$ 所对应的特征值
$ lambda=|A|/(3+b)=4/(3+b). $
所以，当 $b=1$ 时，$lambda=1$；当 $b=-2$ 时，$lambda=4$.
]
]

#ezexam.question(label: n => [2004 数一 21、数二 23])[
设矩阵 $A=mat(1,2,-3;-1,4,-3;1,a,5)$ 的特征方程有一个二重根，求 $a$ 的值，并讨论 $A$ 是否可相似对角化.
#ezexam.solution(show-number: false)[
解　$A$ 的特征多项式为
$ &mat(delim:"|",lambda-1,-2,3;1,lambda-4,3;-1,-a,lambda-5) \
=&mat(delim:"|",lambda-2,2-lambda,0;1,lambda-4,3;-1,-a,lambda-5) \
=&(lambda-2)mat(delim:"|",1,-1,0;1,lambda-4,3;-1,-a,lambda-5) \
=&(lambda-2)mat(delim:"|",1,0,0;1,lambda-3,3;-1,-a-1,lambda-5) \
=&(lambda-2)(lambda^2-8lambda+18+3a). $
若 $lambda=2$ 是特征方程的二重根，则有 $2^2-16+18+3a=0$，解得 $a=-2$. 当 $a=-2$ 时，$A$ 的特征值为2，2，6，矩阵 $2E-A=mat(1,-2,3;1,-2,3;-1,2,-3)$ 的秩为1，故 $lambda=2$ 对应的线性无关的特征向量有两个，从而 $A$ 可相似对角化. 若 $lambda=2$ 不是特征方程的二重根，则 $lambda^2-8lambda+18+3a$ 为完全平方，从而 $18+3a=16$，解得 $a=-2/3$. 当 $a=-2/3$ 时，$A$ 的特征值为2，4，4，矩阵 $4E-A=mat(3,-2,3;1,0,3;-1,2/3,-1)$ 的秩为2，故 $lambda=4$ 对应的线性无关的特征向量只有一个，从而 $A$ 不可相似对角化.
]
]

#ezexam.question(label: n => [2004 数三 21])[
设 $n$ 阶矩阵
$ A=mat(1,b,dots,b;b,1,dots,b;dots.v,dots.v,,dots.v;b,b,dots,1). $
（Ⅰ）求 $A$ 的特征值和特征向量；

（Ⅱ）求可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵.
#ezexam.solution(show-number: false)[
解　（Ⅰ）（ⅰ）当 $b!=0$ 时，
$ |lambda E-A|=mat(delim:"|",lambda-1,-b,dots,-b;-b,lambda-1,dots,-b;dots.v,dots.v,,dots.v;-b,-b,dots,lambda-1) \
=[lambda-1-(n-1)b][lambda-(1-b)]^(n-1). $
故 $A$ 的特征值为 $lambda_1=1+(n-1)b,lambda_2=dots=lambda_n=1-b$. 对于 $lambda_1=1+(n-1)b$，设 $A$ 的属于特征值 $lambda_1$ 的一个特征向量为 $xi_1$，则
$ mat(1,b,dots,b;b,1,dots,b;dots.v,dots.v,,dots.v;b,b,dots,1)xi_1=[1+(n-1)b]xi_1, $
解得 $xi_1=(1,1,dots,1)^"T"$，所以全部特征向量为 $k xi_1=k(1,1,dots,1)^"T"$（$k$ 为任意非零常数）. 对于 $lambda_2=dots=lambda_n=1-b$，解齐次线性方程组 $[(1-b)E-A]bold(x)=bold(0)$，由
$ (1-b)E-A=mat(-b,-b,dots,-b;-b,-b,dots,-b;dots.v,dots.v,,dots.v;-b,-b,dots,-b) \
->mat(1,1,dots,1;0,0,dots,0;dots.v,dots.v,,dots.v;0,0,dots,0), $
解得基础解系
$ xi_2=(1,-1,0,dots,0)^"T", \
xi_3=(1,0,-1,dots,0)^"T", \
dots \
xi_n=(1,0,0,dots,-1)^"T", $
故全部特征向量为 $k_2 xi_2+k_3 xi_3+dots+k_n xi_n$（$k_2,dots,k_n$ 是不全为零的常数）.

（ⅱ）当 $b=0$ 时，特征值 $lambda_1=dots=lambda_n=1$，任意非零列向量均为特征向量.

（Ⅱ）（ⅰ）当 $b!=0$ 时，$A$ 有 $n$ 个线性无关的特征向量，令 $P=(xi_1,xi_2,dots,xi_n)$，则
$ P^(-1)A P=op("diag"){1+(n-1)b,1-b,dots,1-b}. $
（ⅱ）当 $b=0$ 时，$A=E$，对任意可逆矩阵 $P$，均有 $P^(-1)A P=E$. 注　$xi_1=(1,1,dots,1)^"T"$ 也可由求解齐次线性方程组 $(lambda_1 E-A)bold(x)=bold(0)$ 得出.
]
]

#ezexam.question(label: n => [2004 数四 21])[
设三阶实对称矩阵 $A$ 的秩为2，$lambda_1=lambda_2=6$ 是 $A$ 的二重特征值. 若 $alpha_1=(1,1,0)^"T",alpha_2=(2,1,1)^"T",alpha_3=(-1,2,-3)^"T"$ 都是 $A$ 的属于特征值6的特征向量.

（Ⅰ）求 $A$ 的另一特征值和对应的特征向量；

（Ⅱ）求矩阵 $A$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）因为 $lambda_1=lambda_2=6$ 是 $A$ 的二重特征值，故 $A$ 的属于特征值6的线性无关的特征向量有两个. 由题设可得 $alpha_1,alpha_2,alpha_3$ 的一个极大无关组为 $alpha_1,alpha_2$，故 $alpha_1,alpha_2$ 为 $A$ 的属于特征值6的线性无关的特征向量. 由 $r(A)=2$ 可知，$|A|=0$，所以 $A$ 的另一特征值 $lambda_3=0$. 设 $lambda_3=0$ 所对应的特征向量为 $alpha=(x_1,x_2,x_3)^"T"$，则有 $alpha_1^"T" alpha=0,alpha_2^"T" alpha=0$，即
$ cases(x_1+x_2=0,2x_1+x_2+x_3=0), $
解得此方程组的基础解系为 $alpha=(-1,1,1)^"T"$，即 $A$ 的属于特征值 $lambda_3=0$ 的特征向量为 $c alpha=c(-1,1,1)^"T"$（$c$ 为不为零的任意常数）.

（Ⅱ）令矩阵 $P=(alpha_1,alpha_2,alpha)$，则
$ P^(-1)A P=mat(6,0,0;0,6,0;0,0,0), $
所以 $A=P mat(6,0,0;0,6,0;0,0,0)P^(-1)$. 又 $P^(-1)=mat(0,1,-1;1/3,-1/3,2/3;-1/3,1/3,1/3)$，故 $A=mat(4,2,2;2,4,-2;2,-2,4)$.
]
]

#ezexam.question(label: n => [2005 数一 11、数二 13])[
设 $lambda_1,lambda_2$ 是矩阵 $A$ 的两个不同的特征值，对应的特征向量分别为 $alpha_1,alpha_2$，则 $alpha_1,A(alpha_1+alpha_2)$ 线性无关的充分必要条件是
#choices([$lambda_1!=0$.],[$lambda_2!=0$.],[$lambda_1=0$.],[$lambda_2=0$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2005 数三 13])[
设 $lambda_1,lambda_2$ 是矩阵 $A$ 的两个不同的特征值，对应的特征向量分别为 $alpha_1,alpha_2$，则 $alpha_1,A(alpha_1+alpha_2)$ 线性无关的充分必要条件是
#choices([$lambda_1=0$.],[$lambda_2=0$.],[$lambda_1!=0$.],[$lambda_2!=0$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2005 数四 21])[
设 $A$ 为三阶矩阵，$alpha_1,alpha_2,alpha_3$ 是线性无关的三维列向量，且满足
$ A alpha_1=alpha_1+alpha_2+alpha_3,A alpha_2=2alpha_2+alpha_3,A alpha_3=2alpha_2+3alpha_3. $
（Ⅰ）求矩阵 $B$，使得 $A(alpha_1,alpha_2,alpha_3)=(alpha_1,alpha_2,alpha_3)B$；

（Ⅱ）求矩阵 $A$ 的特征值；

（Ⅲ）求可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵.
#ezexam.solution(show-number: false)[
（Ⅰ）由题设条件，有
$ A(alpha_1,alpha_2,alpha_3)=(alpha_1,alpha_2,alpha_3)mat(1,0,0;1,2,2;1,1,3), $
可知 $B=mat(1,0,0;1,2,2;1,1,3)$.

（Ⅱ）因为 $alpha_1,alpha_2,alpha_3$ 是线性无关的三维列向量，可知矩阵 $C=(alpha_1,alpha_2,alpha_3)$ 可逆，所以 $C^(-1)A C=B$，即矩阵 $A$ 与 $B$ 相似. 由此可得矩阵 $A$ 与 $B$ 有相同的特征值. 由
$ |lambda E-B|=mat(delim:"|",lambda-1,0,0;-1,lambda-2,-2;-1,-1,lambda-3)=(lambda-1)^2(lambda-4)=0, $
得知矩阵 $B$ 的特征值，也即矩阵 $A$ 的特征值 $lambda_1=lambda_2=1,lambda_3=4$.

（Ⅲ）对应于 $lambda_1=lambda_2=1$，解齐次线性方程组 $(E-B)X=bold(0)$，得基础解系 $xi_1=(-1,1,0)^T,xi_2=(-2,0,1)^T$；对应于 $lambda_3=4$，解齐次线性方程组 $(4E-B)X=bold(0)$，得基础解系 $xi_3=(0,1,1)^T$. 令矩阵 $Q=(xi_1,xi_2,xi_3)=mat(-1,-2,0;1,0,1;0,1,1)$，则 $Q^(-1)B Q=mat(1,0,0;0,1,0;0,0,4)$. 因 $Q^(-1)B Q=Q^(-1)C^(-1)A C Q=(C Q)^(-1)A(C Q)$，记矩阵
$ P=C Q=(alpha_1,alpha_2,alpha_3)mat(-1,-2,0;1,0,1;0,1,1) \
=(-alpha_1+alpha_2,-2alpha_1+alpha_3,alpha_2+alpha_3), $
故 $P$ 即为所求的可逆矩阵.
]
]

#ezexam.question(label: n => [2006 数一 21、数二 23])[
设三阶实对称矩阵 $A$ 的各行元素之和均为3，向量 $alpha_1=(-1,2,-1)^T,alpha_2=(0,-1,1)^T$ 是线性方程组 $A x=bold(0)$ 的两个解.

（Ⅰ）求 $A$ 的特征值与特征向量；

（Ⅱ）求正交矩阵 $Q$ 和对角矩阵 $Lambda$，使得 $Q^T A Q=Lambda$.
#ezexam.solution(show-number: false)[
（Ⅰ）由于矩阵 $A$ 的各行元素之和均为3，所以 $A mat(1;1;1)=mat(3;3;3)=3mat(1;1;1)$. 因为 $A alpha_1=bold(0),A alpha_2=bold(0)$，即 $A alpha_1=0alpha_1,A alpha_2=0alpha_2$，故 $lambda_1=lambda_2=0$ 是 $A$ 的二重特征值，$alpha_1,alpha_2$ 为 $A$ 的属于特征值0的两个线性无关的特征向量；$lambda_3=3$ 是 $A$ 的一个特征值，$alpha_3=(1,1,1)^T$ 为 $A$ 的属于特征值3的特征向量. 总之，$A$ 的特征值为0，0，3. 属于特征值0的全体特征向量为 $k_1 alpha_1+k_2 alpha_2$（$k_1,k_2$ 不全为零），属于特征值3的全体特征向量为 $k_3 alpha_3 (k_3!=0)$.

（Ⅱ）对 $alpha_1,alpha_2$ 正交化. 令 $xi_1=alpha_1=(-1,2,-1)^T$，
$ xi_2=alpha_2-(alpha_2,xi_1)/(xi_1,xi_1)xi_1=1/2(-1,0,1)^T. $
再分别将 $xi_1,xi_2,alpha_3$ 单位化，得
$ beta_1=xi_1/norm(xi_1)=1/sqrt(6)(-1,2,-1)^T, $
$ beta_2=xi_2/norm(xi_2)=1/sqrt(2)(-1,0,1)^T, $
$ beta_3=alpha_3/norm(alpha_3)=1/sqrt(3)(1,1,1)^T. $
令
$ Q=(beta_1,beta_2,beta_3)=mat(-1/sqrt(6),-1/sqrt(2),1/sqrt(3);2/sqrt(6),0,1/sqrt(3);-1/sqrt(6),1/sqrt(2),1/sqrt(3)), $
$ Lambda=mat(0,0,0;0,0,0;0,0,3), $
那么 $Q$ 为正交矩阵，且 $Q^T A Q=Lambda$.
]
]

#ezexam.question(label: n => [2006 数三 21、数四 21])[
设三阶实对称矩阵 $A$ 的各行元素之和均为3，向量 $alpha_1=(-1,2,-1)^T,alpha_2=(0,-1,1)^T$ 是线性方程组 $A x=bold(0)$ 的两个解.

（Ⅰ）求 $A$ 的特征值与特征向量；

（Ⅱ）求正交矩阵 $Q$ 和对角矩阵 $Lambda$，使得 $Q^T A Q=Lambda$；

（Ⅲ）求 $A$ 及 $(A-3/2 E)^6$，其中 $E$ 为三阶单位矩阵.
#ezexam.solution(show-number: false)[
（Ⅰ）由于矩阵 $A$ 的各行元素之和均为3，所以 $A mat(1;1;1)=mat(3;3;3)=3mat(1;1;1)$. 因为 $A alpha_1=bold(0),A alpha_2=bold(0)$，即 $A alpha_1=0alpha_1,A alpha_2=0alpha_2$，故 $lambda_1=lambda_2=0$ 是 $A$ 的二重特征值，$alpha_1,alpha_2$ 为 $A$ 的属于特征值0的两个线性无关的特征向量；$lambda_3=3$ 是 $A$ 的一个特征值，$alpha_3=(1,1,1)^T$ 为 $A$ 的属于特征值3的特征向量. 总之，$A$ 的特征值为0，0，3. 属于特征值0的全体特征向量为 $k_1 alpha_1+k_2 alpha_2$（$k_1,k_2$ 不全为零），属于特征值3的全体特征向量为 $k_3 alpha_3 (k_3!=0)$.

（Ⅱ）对 $alpha_1,alpha_2$ 正交化. 令 $xi_1=alpha_1=(-1,2,-1)^T$，
$ xi_2=alpha_2-(alpha_2,xi_1)/(xi_1,xi_1)xi_1=1/2(-1,0,1)^T. $
再分别将 $xi_1,xi_2,alpha_3$ 单位化，得
$ beta_1=xi_1/norm(xi_1)=1/sqrt(6)(-1,2,-1)^T, $
$ beta_2=xi_2/norm(xi_2)=1/sqrt(2)(-1,0,1)^T, $
$ beta_3=alpha_3/norm(alpha_3)=1/sqrt(3)(1,1,1)^T. $
令
$ Q=(beta_1,beta_2,beta_3)=mat(-1/sqrt(6),-1/sqrt(2),1/sqrt(3);2/sqrt(6),0,1/sqrt(3);-1/sqrt(6),1/sqrt(2),1/sqrt(3)), $
$ Lambda=mat(0,0,0;0,0,0;0,0,3), $
那么 $Q$ 为正交矩阵，且 $Q^T A Q=Lambda$.
（Ⅲ）因 $Q^T A Q=Lambda$，且 $Q$ 为正交矩阵，故 $A=Q Lambda Q^T$，
$ A=mat(-1/sqrt(6),-1/sqrt(2),1/sqrt(3);2/sqrt(6),0,1/sqrt(3);-1/sqrt(6),1/sqrt(2),1/sqrt(3))
 mat(0,0,0;0,0,0;0,0,3)mat(-1/sqrt(6),2/sqrt(6),-1/sqrt(6);-1/sqrt(2),0,1/sqrt(2);1/sqrt(3),1/sqrt(3),1/sqrt(3)) \
=mat(1,1,1;1,1,1;1,1,1). $
由 $A=Q Lambda Q^T$，得 $A-3/2 E=Q(Lambda-3/2 E)Q^T$，所以 $(A-3/2 E)^6=Q(Lambda-3/2 E)^6 Q^T=(3/2)^6 E$.
]
]

#ezexam.question(label: n => [2007 数一 22、数二 24、数三 22、数四 22])[
设3阶实对称矩阵 $A$ 的特征值 $lambda_1=1,lambda_2=2,lambda_3=-2$，且 $alpha_1=(1,-1,1)^T$ 是 $A$ 的属于 $lambda_1$ 的一个特征向量. 记 $B=A^5-4A^3+E$，其中 $E$ 为3阶单位矩阵.

（Ⅰ）验证 $alpha_1$ 是矩阵 $B$ 的特征向量，并求 $B$ 的全部特征值与特征向量；

（Ⅱ）求矩阵 $B$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由 $A alpha_1=lambda_1 alpha_1$，知
$ B alpha_1=(A^5-4A^3+E)alpha_1 \
=(lambda_1^5-4lambda_1^3+1)alpha_1=-2alpha_1, $
故 $alpha_1$ 是 $B$ 的属于特征值 $-2$ 的一个特征向量. 因为 $A$ 的全部特征值为 $lambda_1,lambda_2,lambda_3$，所以 $B$ 的全部特征值为 $lambda_i^5-4lambda_i^3+1 (i=1,2,3)$，即 $B$ 的全部特征值为 $-2,1,1$. 由 $B alpha_1=-2alpha_1$，知 $B$ 的属于特征值 $-2$ 的全部特征向量为 $k_1 alpha_1$，其中 $k_1$ 是不为零的任意常数. 因为 $A$ 是实对称矩阵，所以 $B$ 也是实对称矩阵. 设 $(x_1,x_2,x_3)^T$ 为 $B$ 的属于特征值1的任一特征向量. 因为实对称矩阵属于不同特征值的特征向量正交，所以 $(x_1,x_2,x_3)alpha_1=0$，即 $x_1-x_2+x_3=0$. 解得该方程组的基础解系为 $alpha_2=(1,1,0)^T,alpha_3=(-1,0,1)^T$，故 $B$ 的属于特征值1的全部特征向量为 $k_2 alpha_2+k_3 alpha_3$，其中 $k_2,k_3$ 为不全为零的常数.

（Ⅱ）令 $P=(alpha_1,alpha_2,alpha_3)=mat(1,1,-1;-1,1,0;1,0,1)$，那么
$ P^(-1)=mat(1/3,-1/3,1/3;1/3,2/3,1/3;-1/3,1/3,2/3). $
因为 $P^(-1)B P=mat(-2,0,0;0,1,0;0,0,1)$，所以
$ B=P mat(-2,0,0;0,1,0;0,0,1)P^(-1)=mat(0,1,-1;1,0,1;-1,1,0). $
]
]

#ezexam.question(label: n => [2008 数一 13])[
设 $A$ 为2阶矩阵，$alpha_1,alpha_2$ 为线性无关的2维列向量，$A alpha_1=0$，$A alpha_2=2alpha_1+alpha_2$，则 $A$ 的非零特征值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2008 数三 13])[
设3阶矩阵 $A$ 的特征值为 $1,2,2$，$E$ 为3阶单位矩阵，则 $abs(4A^(-1)-E)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
3.
]
]

#ezexam.question(label: n => [2008 数二 23、数三 21、数四 21])[
设 $A$ 为3阶矩阵，$alpha_1,alpha_2$ 为 $A$ 的分别属于特征值 $-1,1$ 的特征向量，向量 $alpha_3$ 满足 $A alpha_3=alpha_2+alpha_3$.

（Ⅰ）证明 $alpha_1,alpha_2,alpha_3$ 线性无关；

（Ⅱ）令 $P=(alpha_1,alpha_2,alpha_3)$，求 $P^(-1)A P$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）设存在数 $k_1,k_2,k_3$ 使得
$ k_1 alpha_1+k_2 alpha_2+k_3 alpha_3=0. quad "①" $
用 $A$ 左乘①的两边，并由 $A alpha_1=-alpha_1$，$A alpha_2=alpha_2$，得
$ -k_1 alpha_1+(k_2+k_3)alpha_2+k_3 alpha_3=0. quad "②" $
①−②得
$ 2k_1 alpha_1-k_3 alpha_2=0. quad "③" $
因为 $alpha_1,alpha_2$ 是 $A$ 的属于不同特征值的特征向量，所以 $alpha_1,alpha_2$ 线性无关，从而 $k_1=k_3=0$. 代入①得 $k_2 alpha_2=0$，由于 $alpha_2!=0$，所以 $k_2=0$，故 $alpha_1,alpha_2,alpha_3$ 线性无关.

（Ⅱ）由题设，可得
$ A P=A(alpha_1,alpha_2,alpha_3)=(A alpha_1,A alpha_2,A alpha_3) \
=(alpha_1,alpha_2,alpha_3)mat(-1,0,0;0,1,1;0,0,1)=P mat(-1,0,0;0,1,1;0,0,1). $
由（Ⅰ），$P$ 为可逆矩阵，从而
$ P^(-1)A P=mat(-1,0,0;0,1,1;0,0,1). $
]
]

#ezexam.question(label: n => [2008 数二 14])[
设3阶矩阵 $A$ 的特征值为 $2,3,lambda$. 若行列式 $abs(2A)=-48$，则 $lambda=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2008 数四 13])[
设3阶矩阵 $A$ 的特征值互不相同. 若行列式 $abs(A)=0$，则 $A$ 的秩为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2009 数一 13])[
若3维列向量 $alpha,beta$ 满足 $alpha^T beta=2$，其中 $alpha^T$ 为 $alpha$ 的转置，则矩阵 $beta alpha^T$ 的非零特征值为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2009 数三 13])[
设 $alpha=(1,1,1)^T,beta=(1,0,k)^T$. 若矩阵 $alpha beta^T$ 相似于 $mat(3,0,0;0,0,0;0,0,0)$，则 $k=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2009 数二 14])[
设 $alpha,beta$ 为3维列向量，$beta^T$ 为 $beta$ 的转置. 若矩阵 $alpha beta^T$ 相似于 $mat(2,0,0;0,0,0;0,0,0)$，则 $beta^T alpha=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2010 数一 6、数二 8、数三 6])[
设 $A$ 为4阶实对称矩阵，且 $A^2+A=O$. 若 $A$ 的秩为3，则 $A$ 相似于
#choices([$mat(1,0,0,0;0,1,0,0;0,0,1,0;0,0,0,0)$.],[$mat(1,0,0,0;0,1,0,0;0,0,-1,0;0,0,0,0)$.],[$mat(1,0,0,0;0,-1,0,0;0,0,-1,0;0,0,0,0)$.],[$mat(-1,0,0,0;0,-1,0,0;0,0,-1,0;0,0,0,0)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2011 数一 21、数二 23、数三 21])[
设 $A$ 为3阶实对称矩阵，$A$ 的秩为2，且
$ A mat(1,1;0,0;-1,1)=mat(-1,1;0,0;1,1). $
（Ⅰ）求 $A$ 的所有特征值与特征向量；
（Ⅱ）求矩阵 $A$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由于 $A$ 的秩为2，故0是 $A$ 的一个特征值. 由题设可得
$ A vec(1,0,-1)=-vec(1,0,-1),quad A vec(1,0,1)=vec(1,0,1). $
所以 −1 是 $A$ 的一个特征值，且属于 −1 的特征向量为 $k_1 vec(1,0,-1)$，$k_1$ 为任意非零常数；1也是 $A$ 的一个特征值，且属于1的特征向量为 $k_2 vec(1,0,1)$，$k_2$ 为任意非零常数. 设 $vec(x_1,x_2,x_3)$ 是 $A$ 的属于0的特征向量，由于 $A$ 为实对称矩阵，则
$ (1,0,-1)vec(x_1,x_2,x_3)=0,quad (1,0,1)vec(x_1,x_2,x_3)=0, $
即 $cases(x_1-x_3=0,x_1+x_3=0)$，于是属于0的特征向量为 $k_3 vec(0,1,0)$，$k_3$ 为任意非零常数.
（Ⅱ）令 $P=mat(1,1,0;0,0,1;-1,1,0)$，则 $P^(-1)A P=mat(-1,0,0;0,1,0;0,0,0)$，于是
$ A=P mat(-1,0,0;0,1,0;0,0,0)P^(-1) $
$ =mat(1,1,0;0,0,1;-1,1,0)mat(-1,0,0;0,1,0;0,0,0)mat(1/2,0,-1/2;1/2,0,1/2;0,1,0) $
$ =mat(0,0,1;0,0,0;1,0,0). $
]
]

#ezexam.question(label: n => [2015 数一 21、数二 23、数三 21])[
设矩阵 $A=mat(0,2,-3;-1,3,-3;1,-2,a)$ 相似于矩阵 $B=mat(1,-2,0;0,b,0;0,3,1)$.

（Ⅰ）求 $a,b$ 的值；

（Ⅱ）求可逆矩阵 $P$，使 $P^(-1)A P$ 为对角矩阵.
#ezexam.solution(show-number: false)[
（Ⅰ）由于矩阵 $A$ 与矩阵 $B$ 相似，所以 $upright("tr")(A)=upright("tr")(B),abs(A)=abs(B)$. 于是 $3+a=2+b,2a-3=b$，解得 $a=4,b=5$.
（Ⅱ）由（Ⅰ）知 $A=mat(0,2,-3;-1,3,-3;1,-2,4),B=mat(1,-2,0;0,5,0;0,3,1)$. 由于矩阵 $A$ 与矩阵 $B$ 相似，所以
$ abs(lambda E-A)=abs(lambda E-B)=(lambda-1)^2(lambda-5). $
故 $A$ 的特征值为 $lambda_1=lambda_2=1,lambda_3=5$. 当 $lambda_1=lambda_2=1$ 时，解方程组 $(E-A)x=0$，得线性无关的特征向量 $xi_1=mat(2;1;0),xi_2=mat(-3;0;1)$. 当 $lambda_3=5$ 时，解方程组 $(5E-A)x=0$，得特征向量 $xi_3=mat(-1;-1;1)$. 令 $P=(xi_1,xi_2,xi_3)=mat(2,-3,-1;1,0,-1;0,1,1)$，则
$ P^(-1)A P=mat(1,0,0;0,1,0;0,0,5), $
故 $P$ 为所求可逆矩阵.
]
]

#ezexam.question(label: n => [2015 数二 14、数三 13])[
设 3 阶矩阵 $A$ 的特征值为 $2,-2,1$，$B=A^2-A+E$，其中 $E$ 为 3 阶单位矩阵，则行列式 $abs(B)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
21.
]
]

#ezexam.question(label: n => [2017 数一 20、数二 22、数三 20])[
设3阶矩阵 $A=(alpha_1,alpha_2,alpha_3)$ 有3个不同的特征值，且 $alpha_3=alpha_1+2alpha_2$.

（Ⅰ）证明 $r(A)=2$；

（Ⅱ）若 $beta=alpha_1+alpha_2+alpha_3$，求方程组 $A x=beta$ 的通解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）由 $alpha_3=alpha_1+2alpha_2$，知 $alpha_1,alpha_2,alpha_3$ 线性相关，故 $r(A)<=2$. 又因为 $A$ 有3个不同的特征值，所以 $A$ 至少有2个不为零的特征值，从而 $r(A)>=2$. 故 $r(A)=2$.
（Ⅱ）由 $alpha_1+2alpha_2-alpha_3=0$，知 $A mat(1;2;-1)=0$，故 $mat(1;2;-1)$ 为方程组 $A x=0$ 的一个解. 又 $r(A)=2$，所以 $mat(1;2;-1)$ 为 $A x=0$ 的一个基础解系. 因为 $beta=alpha_1+alpha_2+alpha_3=A mat(1;1;1)$，所以 $mat(1;1;1)$ 为方程组 $A x=beta$ 的一个特解. 故 $A x=beta$ 的通解为 $x=mat(1;1;1)+k mat(1;2;-1)$，其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2017 数二 14])[
设矩阵 $A=mat(4,1,-2;1,2,a;3,1,-1)$ 的一个特征向量为 $mat(1;1;2)$，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2018 数一 13])[
设 2 阶矩阵 $A$ 有两个不同特征值，$alpha_1,alpha_2$ 是 $A$ 的线性无关的特征向量，且满足 $A^2(alpha_1+alpha_2)=alpha_1+alpha_2$，则 $|A|=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2018 数二 14])[
设 $A$ 为 3 阶矩阵，$alpha_1,alpha_2,alpha_3$ 为线性无关的向量组. 若 $A alpha_1=2alpha_1+alpha_2+alpha_3$，$A alpha_2=alpha_2+2alpha_3$，$A alpha_3=-alpha_2+alpha_3$，则 $A$ 的实特征值为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2020 数一 21、数二 23、数三 21])[
设 $A$ 为2阶矩阵，$P=(bold(alpha),A bold(alpha))$，其中 $bold(alpha)$ 是非零向量且不是 $A$ 的特征向量.

（1）证明 $P$ 为可逆矩阵；

（2）若 $A^2 bold(alpha)+A bold(alpha)-6bold(alpha)=bold(0)$，求 $P^(-1)A P$，并判断 $A$ 是否相似于对角矩阵.
#ezexam.solution(show-number: false)[
（1）若 $P$ 不可逆，则 $bold(alpha),A bold(alpha)$ 线性相关. 由 $bold(alpha)!=bold(0)$，存在 $lambda_0$ 使 $A bold(alpha)=lambda_0 bold(alpha)$，与题设矛盾. 故 $P$ 可逆.

（2）由已知关系，
$ A P=(A bold(alpha),6bold(alpha)-A bold(alpha))=P mat(0,6;1,-1). $
故 $P^(-1)A P=mat(0,6;1,-1)$. 特征多项式为 $(lambda-2)(lambda+3)$，有两个不同特征值，故 $A$ 相似于 $op("diag")(2,-3)$.
]
]

#ezexam.question(label: n => [2020 数二 8、数三 6])[
设 $A$ 为3阶矩阵，$bold(alpha)_1,bold(alpha)_2$ 为 $A$ 的属于特征值1的线性无关的特征向量，$bold(alpha)_3$ 为 $A$ 的属于特征值−1的特征向量，则满足 $P^(-1)A P=op("diag")(1,-1,1)$ 的可逆矩阵 $P$ 可为（　）.
#choices([$(bold(alpha)_1+bold(alpha)_3,bold(alpha)_2,-bold(alpha)_3)$.],[$(bold(alpha)_1+bold(alpha)_2,bold(alpha)_2,-bold(alpha)_3)$.],[$(bold(alpha)_1+bold(alpha)_3,-bold(alpha)_3,bold(alpha)_2)$.],[$(bold(alpha)_1+bold(alpha)_2,-bold(alpha)_3,bold(alpha)_2)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2021 数二 22、数三 21])[
设矩阵 $A=mat(2,1,0;1,2,0;1,a,b)$ 仅有两个不同的特征值. 若 $A$ 相似于对角矩阵，求 $a,b$ 的值，并求可逆矩阵 $P$，使 $P^(-1)A P$ 为对角矩阵.
#ezexam.solution(show-number: false)[
特征多项式为 $(lambda-b)(lambda-1)(lambda-3)$，所以只有两个不同特征值时 $b=1$ 或 $b=3$. 当 $b=1$ 时，为使重特征值1的特征子空间为二维，须 $r(E-A)=1$，即 $a=1$. 对应特征向量为 $(-1,1,0)^T$、$(0,0,1)^T$，特征值3的特征向量为 $(1,1,1)^T$. 可取
$ P=mat(-1,0,1;1,0,1;0,1,1), quad P^(-1)A P=op("diag")(1,1,3). $
当 $b=3$ 时，须 $r(3E-A)=1$，即 $a=-1$. 对应特征向量为 $(1,1,0)^T$、$(0,0,1)^T$，特征值1的特征向量为 $(-1,1,1)^T$. 可取
$ P=mat(1,0,-1;1,0,1;0,1,1), quad P^(-1)A P=op("diag")(3,3,1). $
]
]

#ezexam.question(label: n => [2022 数一 5])[
下述四个条件中，3阶矩阵 $A$ 可对角化的一个充分但不必要条件是（　）.
#choices([$A$ 有3个互不相等的特征值.],[$A$ 有3个线性无关的特征向量.],[$A$ 有3个两两线性无关的特征向量.],[$A$ 的属于不同特征值的特征向量正交.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2022 数二 8、数三 5])[
设 $A$ 为3阶矩阵，$Lambda=op("diag")(1,-1,0)$，则 $A$ 的特征值为1、−1、0的充分必要条件是（　）.
#choices([存在可逆矩阵 $P,Q$，使得 $A=P Lambda Q$.],[存在可逆矩阵 $P$，使得 $A=P Lambda P^(-1)$.],[存在正交矩阵 $Q$，使得 $A=Q Lambda Q^(-1)$.],[存在可逆矩阵 $P$，使得 $A=P Lambda P^T$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 6])[
下列矩阵中不能相似于对角矩阵的是（　）.
#choices([$mat(1,1,a;0,2,2;0,0,3)$.],[$mat(1,1,a;1,2,0;a,0,3)$.],[$mat(1,1,a;0,2,0;0,0,2)$.],[$mat(1,1,a;0,2,2;0,0,2)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数二 10])[
设 $A,B$ 为2阶矩阵，且 $A B=B A$，则“$A$ 有两个不相等的特征值”是“$B$ 可对角化”的（　）.
#choices([充分必要条件.],[充分不必要条件.],[必要不充分条件.],[既不充分也不必要条件.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数一 21])[
设矩阵 $A=mat(delim:"[",0,-1,-2;-1,0,2;-1,-1,a)$. 已知1是 $A$ 的特征多项式的重根.

（1）求 $a$ 的值；

（2）求所有满足 $A bold(alpha)=bold(alpha)+bold(beta)$，$A^2 bold(alpha)=bold(alpha)+2bold(beta)$ 的非零列向量 $bold(alpha),bold(beta)$.
#ezexam.solution(show-number: false)[
解　（1）$A$ 的特征多项式为
$ abs(lambda E-A)=abs(mat(delim:"[",lambda,1,2;1,lambda,-2;1,1,lambda-a))=(lambda-1)[lambda^2+(1-a)lambda+4-a]. $
由题设知1是 $A$ 的特征多项式的重根，所以 $1+(1-a) times 1+4-a=0$，解得 $a=3$.

（2）由题设得 $bold(beta)=A bold(alpha)-bold(alpha)$，$A^2 bold(alpha)-A bold(alpha)=bold(beta)$，于是 $A bold(beta)=A^2 bold(alpha)-A bold(alpha)=bold(beta)$. 由（1）可得 $A$ 的特征多项式为 $(lambda-1)^3$，故1为 $A$ 的3重特征值. 解线性方程组 $(E-A)bold(x)=bold(0)$，得两个线性无关特征向量 $bold(alpha)_1=mat(delim:"[",-1;1;0)$，$bold(alpha)_2=mat(delim:"[",2;0;1)$. 因此，$bold(beta)=mat(delim:"[",-k+2l;k;l)$，其中 $k,l$ 不同时为0. 再由题设，可知 $bold(alpha)$ 为线性方程组 $(A-E)bold(x)=bold(beta)$ 的非零解. 对增广矩阵施以初等行变换，得
$ (A-E quad bold(beta)) arrow.r mat(delim:"[",augment: #3,-1,-1,2,-k+2l;0,0,0,2l-2k;0,0,0,k-l). $
故 $(A-E)bold(x)=bold(beta)$ 有非零解当且仅当 $k=l!=0$. 综上，满足方程的非零列向量为
$ bold(beta)=mat(delim:"[",k;k;k)，quad bold(alpha)=mat(delim:"[",-k-p+2q;p;q)， $
其中 $k,p,q in bold(upright(R))$，且 $k!=0$.
]
]

#ezexam.question(label: n => [2025 数三 6])[
设 $A$ 为3阶矩阵，则“$A^3-A^2$ 可对角化”是“$A$ 可对角化”的（　）.
#choices([充分但不必要条件.],[必要但不充分条件.],[充分必要条件.],[既不充分也不必要条件.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数二 8])[
设矩阵 $mat(1,2,0;2,a,0;0,0,b)$ 有一个正特征值和两个负特征值，则（　）.
#choices([$a>4,b>0$],[$a<4,b>0$],[$a>4,b<0$],[$a<4,b<0$])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数一 15])[
设矩阵 $A=mat(1,0,0;2,a,2;0,2,a)$，$B=mat(a,-1,-1;-1,2,1;-1,-1,a)$，记 $m(X)$ 为3阶矩阵 $X$ 的实特征值中的最大值. 若 $m(A)<m(B)$，则 $a$ 的取值范围是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(-infinity,0)$.
]
]

#ezexam.question(label: n => [2026 数二 10、数三 7])[
设3阶矩阵 $A,B$ 满足 $A B+B A=A^2+B^2$，且 $A!=B$，则下列结论错误的是（　）.
#choices([$(A-B)^3=O$.],[$A-B$ 只有零特征值.],[$A,B$ 不能都是对角矩阵.],[$A-B$ 只有一个线性无关的特征向量.])
#ezexam.solution(show-number: false)[
D.
]
]
