#import "../../template.typ": collection
#show: collection.with(title: "线性方程组分类汇编", subject: "线性方程组")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：线性方程组

#ezexam.question(label: n => [1987 数一 8])[
问 $a,b$ 为何值时，线性方程组
$ cases(x_1+x_2+x_3+x_4=0,x_2+2x_3+2x_4=1,-x_2+(a-3)x_3-2x_4=b,3x_1+2x_2+x_3+a x_4=-1) $
有唯一解，无解，有无穷多解？并求出有无穷多解时的通解.
#ezexam.solution(show-number: false)[
线性方程组有解的充要条件是系数矩阵的秩等于增广矩阵的秩. 利用此理论，通过初等行变换化增广矩阵为阶梯形矩阵，根据阶梯形矩阵中最后一个阶梯所表示的方程是为“$0=0$”或“$0=d!=0$”判定参数为何值时线性方程组是否有解. 对增广矩阵作初等行变换，有
$ mat(augment: #(vline: 4),1,1,1,1,0;0,1,2,2,1;0,-1,a-3,-2,b;3,2,1,a,-1) \
arrow.r mat(augment: #(vline: 4),1,1,1,1,0;0,1,2,2,1;0,-1,a-3,-2,b;0,-1,-2,a-3,-1) \
arrow.r mat(augment: #(vline: 4),1,1,1,1,0;0,1,2,2,1;0,0,a-1,0,b+1;0,0,0,a-1,0). $
因此，当 $a!=1$ 时，$r(A)=r(overline(A))=4$，方程组有唯一解. 当 $a=1,b!=-1$ 时，$r(A)=2,r(overline(A))=3$，方程组无解. 当 $a=1,b=-1$ 时，$r(A)=r(overline(A))=2$，方程组有无穷多组解. 方程组的通解为
$ (-1,1,0,0)^T+k_1(1,-2,1,0)^T+k_2(1,-2,0,1)^T, $
$k_1,k_2$ 为任意常数.
]
]

#ezexam.question(label: n => [1987 数三 12、数四 12])[
解线性方程组
$ cases(2x_1-x_2+4x_3-3x_4=-4,x_1+x_3-x_4=-3,3x_1+x_2+x_3=1,7x_1+7x_3-3x_4=3). $
#ezexam.solution(show-number: false)[
对增广矩阵作初等行变换：
$ overline(A)=mat(2,-1,4,-3,-4;1,0,1,-1,-3;3,1,1,0,1;7,0,7,-3,3) arrow.r mat(1,0,1,-1,-3;2,-1,4,-3,-4;3,1,1,0,1;7,0,7,-3,3) $
$ arrow.r mat(1,0,1,-1,-3;0,-1,2,-1,2;0,1,-2,3,10;0,0,0,4,24) arrow.r mat(1,0,1,0,3;0,1,-2,0,-8;0,0,0,1,6;0,0,0,0,0). $
故与原方程组同解的方程组为
$ cases(x_1+x_3=3,x_2-2x_3=-8,x_4=6). $
取 $x_3$ 为自由未知量，得通解为
$ mat(x_1;x_2;x_3;x_4)=mat(3;-8;0;6)+k mat(-1;2;1;0), $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [1988 数三 十三])[
设线性方程组为
$ cases(x_1+x_2+2x_3+3x_4=1,x_1+3x_2+6x_3+x_4=3,3x_1-x_2-k_1 x_3+15x_4=3,x_1-5x_2-10x_3+12x_4=k_2). $
问 $k_1$ 与 $k_2$ 各取何值，方程组无解？有唯一解？有无穷多解？有无穷多解时，求其一般解.
#ezexam.solution(show-number: false)[
化增广矩阵为阶梯形：
$ overline(A)&=mat(augment: #(vline:4),1,1,2,3,1;1,3,6,1,3;3,-1,-k_1,15,3;1,-5,-10,12,k_2) \
&arrow.r mat(augment: #(vline:4),1,1,2,3,1;0,2,4,-2,2;0,-4,-6-k_1,6,0;0,-6,-12,9,k_2-1) \
&arrow.r dots arrow.r mat(augment: #(vline:4),1,1,2,0,-k_2-4;0,1,2,0,(k_2+8)/3;0,0,2-k_1,0,2(1-k_2)/3;0,0,0,1,(k_2+5)/3). $
可见，当 $k_1=2$ 且 $k_2!=1$ 时，$r(A)=3,r(overline(A))=4$，即 $r(A)!=r(overline(A))$，此时方程组无解；当 $k_1!=2$ 时，$r(A)=r(overline(A))=4$，此时方程组有唯一解；当 $k_1=2$ 且 $k_2=1$ 时，$r(A)=r(overline(A))=3<4$，此时方程组有无穷多解：
$ mat(augment: #(vline:4),1,1,2,0,-5;0,1,2,0,3;0,0,0,0,0;0,0,0,1,2) arrow.r mat(augment: #(vline:4),1,0,0,0,-8;0,1,2,0,3;0,0,0,0,0;0,0,0,1,2). $
其等价方程组为 $cases(x_1=-8,x_2+2x_3=3,x_4=2)$. 取 $x_3$ 为自由未知量，得通解为
$ mat(x_1;x_2;x_3;x_4)=mat(-8;3;0;2)+k mat(0;-2;1;0), $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [1988 数四 12])[
已知线性方程组为
$ cases(x_1+x_2+2x_3+3x_4=1,x_1+3x_2+6x_3+x_4=3,3x_1-x_2-k_1 x_3+15x_4=3,x_1-5x_2-10x_3+12x_4=k_2). $
问 $k_1$ 与 $k_2$ 各取何值，方程组无解？有唯一解？有无穷多解？有无穷多解时，求其一般解.
#ezexam.solution(show-number: false)[
化增广矩阵为阶梯形：
$ overline(A)&=mat(augment: #(vline:4),1,1,2,3,1;1,3,6,1,3;3,-1,-k_1,15,3;1,-5,-10,12,k_2) \
&arrow.r mat(augment: #(vline:4),1,1,2,3,1;0,2,4,-2,2;0,-4,-6-k_1,6,0;0,-6,-12,9,k_2-1) \
&arrow.r dots arrow.r mat(augment: #(vline:4),1,1,2,0,-k_2-4;0,1,2,0,(k_2+8)/3;0,0,2-k_1,0,2(1-k_2)/3;0,0,0,1,(k_2+5)/3). $
可见，当 $k_1=2$ 且 $k_2!=1$ 时，$r(A)=3,r(overline(A))=4$，即 $r(A)!=r(overline(A))$，此时方程组无解；当 $k_1!=2$ 时，$r(A)=r(overline(A))=4$，此时方程组有唯一解；当 $k_1=2$ 且 $k_2=1$ 时，$r(A)=r(overline(A))=3<4$，此时方程组有无穷多解：
$ mat(augment: #(vline:4),1,1,2,0,-5;0,1,2,0,3;0,0,0,0,0;0,0,0,1,2) arrow.r mat(augment: #(vline:4),1,0,0,0,-8;0,1,2,0,3;0,0,0,0,0;0,0,0,1,2). $
其等价方程组为 $cases(x_1=-8,x_2+2x_3=3,x_4=2)$. 取 $x_3$ 为自由未知量，得通解为
$ mat(x_1;x_2;x_3;x_4)=mat(-8;3;0;2)+k mat(0;-2;1;0), $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [1989 数一 7])[
问 $lambda$ 为何值时，线性方程组
$ cases(x_1+x_3=lambda,4x_1+x_2+2x_3=lambda+2,6x_1+x_2+4x_3=2lambda+3) $
有解，并求出解的一般形式.
#ezexam.solution(show-number: false)[
对增广矩阵作初等行变换：
$ mat(augment:#(vline:3),1,0,1,lambda;4,1,2,lambda+2;6,1,4,2lambda+3) \
arrow.r mat(augment:#(vline:3),1,0,1,lambda;0,1,-2,-3lambda+2;0,1,-2,-4lambda+3) \
arrow.r mat(augment:#(vline:3),1,0,1,lambda;0,1,-2,-3lambda+2;0,0,0,-lambda+1). $
方程组有解当且仅当 $lambda=1$. 此时等价于
$ cases(x_1+x_3=1,x_2-2x_3=-1). $
令 $x_3=k$，得一般解
$ mat(x_1;x_2;x_3)=k mat(-1;2;1)+mat(1;-1;0). $
]
]

#ezexam.question(label: n => [1989 数三 1（3）])[
齐次线性方程组
$ cases(lambda x_1+x_2+x_3=0,x_1+lambda x_2+x_3=0,x_1+x_2+x_3=0) $
只有零解，则 $lambda$ 应满足的条件是 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
齐次线性方程组只有零解的充要条件是系数行列式不为零，即
$ mat(delim:"|",lambda,1,1;1,lambda,1;1,1,1)=(1-lambda)^2!=0. $
因此 $lambda!=1$.
]
]

#ezexam.question(label: n => [1989 数四 2（4）])[
设 $n$ 元齐次线性方程组 $A x=0$ 的系数矩阵 $A$ 的秩为 $r$，则 $A x=0$ 有非零解的充分必要条件是（　）.
#choices([$r=n$],[$r<n$],[$r>=n$],[$r>n$])
#ezexam.solution(show-number: false)[
由线性方程组解的判别定理，当 $r<n$ 时，$|A|=0$，故方程组 $A x=0$ 有非零解；另一方面，若 $A x=0$ 有非零解，则必有 $|A|=0$，所以 $r<n$. 故选 B.
]
]

#ezexam.question(label: n => [1990 数一 2（5）])[
已知 $beta_1,beta_2$ 是非齐次线性方程组 $A x=b$ 的两个不同的解，$alpha_1,alpha_2$ 是对应齐次线性方程组 $A x=0$ 的基础解系，$k_1,k_2$ 为任意常数，则方程组 $A x=b$ 的通解（一般解）必是（　）.
#choices([$k_1 alpha_1+k_2(alpha_1+alpha_2)+(beta_1-beta_2)/2$],[$k_1 alpha_1+k_2(alpha_1-alpha_2)+(beta_1+beta_2)/2$],[$k_1 alpha_1+k_2(beta_1+beta_2)+(beta_1-beta_2)/2$],[$k_1 alpha_1+k_2(beta_1-beta_2)+(beta_1+beta_2)/2$])
#ezexam.solution(show-number: false)[
本题考查解的性质与结构. $A bold(x)=bold(b)$ 的通解形式为 $k_1bold(eta)_1+k_2bold(eta)_2+bold(xi)$，其中 $bold(eta)_1,bold(eta)_2$ 为对应齐次方程组的基础解系，$bold(xi)$ 为非齐次方程组的一个特解. 由解的性质可知，$alpha_1,alpha_1+alpha_2,alpha_1-alpha_2,frac(beta_1-beta_2,2),beta_1-beta_2$ 都是齐次方程组的解，而 $frac(beta_1+beta_2,2)$ 是非齐次方程组的解. 又 $alpha_1,alpha_1-alpha_2$ 线性无关，故 B 正确.
]
]

#ezexam.question(label: n => [1990 数三 1（4）、数四 1（4）])[
若线性方程组
$ cases(x_1+x_2=-a_1,x_2+x_3=a_2,x_3+x_4=-a_3,x_4+x_1=a_4) $
有解，则常数 $a_1,a_2,a_3,a_4$ 应满足条件 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
解法一：有解时，系数矩阵 $A$ 与增广矩阵 $overline(A)$ 秩相同. 由于
$ |A|=mat(delim:"|",1,1,0,0;0,1,1,0;0,0,1,1;1,0,0,1)=0, $
其秩小于 $4$，所以增广矩阵的秩也小于 $4$，于是
$ mat(delim:"|",1,1,0,-a_1;0,1,1,a_2;0,0,1,-a_3;1,0,0,a_4)=0, $
即 $a_1+a_2+a_3+a_4=0$. 解法二：化增广矩阵，得
$ mat(augment:#(vline:4),1,1,0,0,-a_1;0,1,1,0,a_2;0,0,1,1,-a_3;1,0,0,1,a_4) \
arrow.r mat(augment:#(vline:4),1,1,0,0,-a_1;0,1,1,0,a_2;0,0,1,1,-a_3;0,-1,0,1,a_1+a_4) \
arrow.r mat(augment:#(vline:4),1,1,0,0,-a_1;0,1,1,0,a_2;0,0,1,1,-a_3;0,0,0,0,a_1+a_2+a_3+a_4). $
所以有解的条件为 $a_1+a_2+a_3+a_4=0$.
]
]

#ezexam.question(label: n => [1990 数三 6、数四 8])[
已知线性方程组
$ cases(x_1+x_2+x_3+x_4+x_5=a,3x_1+2x_2+x_3+x_4-3x_5=0,x_2+2x_3+2x_4+6x_5=b,5x_1+4x_2+3x_3+3x_4-x_5=2) $
（1）$a,b$ 为何值时，方程组有解？

（2）方程组有解时，求出方程组的导出组的一个基础解系；

（3）方程组有解时，求出方程组的全部解.
#ezexam.solution(show-number: false)[
（1）考虑增广矩阵：
$ mat(augment:#(vline:5),1,1,1,1,1,a;3,2,1,1,-3,0;0,1,2,2,6,b;5,4,3,3,-1,2) \
arrow.r mat(augment:#(vline:5),1,1,1,1,1,a;0,1,2,2,6,3a;0,0,0,0,0,b-3a;0,0,0,0,0,2-2a). $
当且仅当 $b-3a=0,2-2a=0$，即 $a=1,b=3$ 时有解.
（2）此时继续变换，得
$ mat(augment:#(vline:5),1,0,-1,-1,-5,-2;0,1,2,2,6,3;0,0,0,0,0,0;0,0,0,0,0,0). $
 #block(breakable:false)[
对应的齐次方程组的一个基础解系为
$ bold(xi)_1=mat(1;-2;1;0;0), quad bold(xi)_2=mat(1;-2;0;1;0), quad bold(xi)_3=mat(5;-6;0;0;1). $
]
（3）令 $x_3=x_4=x_5=0$，得特解 $bold(eta)=(-2,3,0,0,0)^T$. 故全部解为
$ bold(x)=bold(eta)+C_1bold(xi)_1+C_2bold(xi)_2+C_3bold(xi)_3, $
其中 $C_1,C_2,C_3$ 为任意常数.
]
]

#ezexam.question(label: n => [1991 数五 2（4）])[
设 $A$ 是 $m times n$ 矩阵，$A x=0$ 是非齐次线性方程组 $A x=b$ 所对应的齐次线性方程组，则下列结论正确的是
#choices([若 $A x=0$ 仅有零解，则 $A x=b$ 有唯一解.],[若 $A x=0$ 有非零解，则 $A x=b$ 有无穷多个解.],[若 $A x=b$ 有无穷多个解，则 $A x=0$ 仅有零解.],[若 $A x=b$ 有无穷多个解，则 $A x=0$ 有非零解.])
#ezexam.solution(show-number: false)[
*D.* 取非齐次方程的两个不同解 $x_1,x_2$，则 $A(x_1-x_2)=0$，且 $x_1-x_2!=0$，故对应齐次方程有非零解.A、B项均缺少非齐次方程相容的条件.
]
]

#ezexam.question(label: n => [1992 数一 2（5）])[
在使 $xi_1=mat(1;0;2),xi_2=mat(0;1;-1)$ 都是线性方程组 $A x=0$ 的解，只要系数矩阵 $A$ 为（　）.
#choices([$mat(-1,1,2)$],[$mat(2,0,-1;0,1,1)$],[$mat(-1,0,2;0,1,-1)$],[$mat(4,-2,-2;0,1,1)$])
#ezexam.solution(show-number: false)[
解法一：$xi_1,xi_2$ 为线性无关的两个解，所以 $A x=0$ 至少有两个线性无关的解，故 $3-r(A)>=2$，即 $r(A)<=1$. 显然只有 A 项正确. 解法二：把四个答案直接代入 $A x=0$，验证 $xi_1,xi_2$ 均为其解，只有 A 项. 注：掌握齐次方程组基础解系中的向量个数 $n-r(A)$. 本题矩阵秩为 1 的三行矩阵也可选择验证代入法.
]
]

#ezexam.question(label: n => [1992 数三 2（3）])[
设 $A$ 为 $m times n$ 矩阵，齐次线性方程组 $A x=0$ 仅有零解的充分条件是（　）.
#choices([$A$ 的列向量线性无关.],[$A$ 的列向量线性相关.],[$A$ 的行向量线性无关.],[$A$ 的行向量线性相关.])
#ezexam.solution(show-number: false)[
由解的判定定理，$A x=0$ 仅有零解当且仅当 $r(A)=n$，即 $A$ 的 $n$ 个列向量线性无关，故选 A. 注：$A$ 为 $m times n$ 矩阵，未知量个数为 $n$. 行秩与列秩相等，但行向量组与列向量组的线性相关性可不同.
]
]

#ezexam.question(label: n => [1992 数四 11])[
设线性方程组
$ cases(x_1+2x_2-2x_3=0,2x_1-x_2+lambda x_3=0,3x_1+x_2-x_3=0) $
的系数矩阵为 $A$，三阶矩阵 $B!=O$，且 $A B=O$. 试求 $lambda$ 的值.
#ezexam.solution(show-number: false)[
令 $B=(b_1,b_2,b_3)$，则 $A B=(A b_1,A b_2,A b_3)=O$，故 $A b_j=0$（$j=1,2,3$）. 又 $B!=O$，所以至少一列非零，说明 $A x=0$ 有非零解，故 $r(A)<3$，即
$ |A|=abs(mat(1,2,-2;2,-1,lambda;3,1,-1))=0. $
解得 $lambda=1$. 注：$A B=O$ 把关系式常带出现，它意味着 $B$ 的列均为 $A x=0$ 的解，可从矩阵运算、线性方程组角度分析.
]
]

#ezexam.question(label: n => [1993 数一 1（5）、数二 1（5）])[
设 $n$ 阶矩阵 $A$ 的各行元素之和均为零，且 $A$ 的秩为 $n-1$，则线性方程组 $A X=0$ 的通解为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
向量 $(1,1,dots,1)^T$ 为非零解，解空间维数为 $n-(n-1)=1$，故通解为 $X=k(1,1,dots,1)^T$，$k$ 为任意常数.
]
]

#ezexam.question(label: n => [1993 数四 8])[
$k$ 为何值时，线性方程组
$ cases(x_1+x_2+k x_3=4,-x_1+k x_2+x_3=k^2,x_1-x_2+2x_3=-4) $
有唯一解、无解、有无穷多组解？在有解情况下，求出其全部解.
#ezexam.solution(show-number: false)[
对增广矩阵作初等行变换，化为
$ mat(1,1,k,4;0,2,k-2,8;0,0,(1+k)(4-k)/2,k(k-4)). $
当 $k≠-1,4$ 时有唯一解，回代得
$ x_1=(k^2+2k)/(k+1), quad x_2=(k^2+2k+4)/(k+1), quad x_3=(-2k)/(k+1). $
当 $k=-1$ 时，最后一行对应 $0=5$，故无解. 当 $k=4$ 时，方程组等价于 $x_1+3x_3=0$、$x_2+x_3=4$，有无穷多组解：
$ X=(0,4,0)^T+c(-3,-1,1)^T, quad c∈bold(upright(R)). $
]
]

#ezexam.question(label: n => [1994 数一 8])[
设四元线性齐次方程组（Ⅰ）为 $cases(x_1+x_2=0,x_2-x_4=0)$，又已知线性齐次方程组（Ⅱ）的通解为 $k_1(0,1,1,0)+k_2(-1,2,2,1)$.

（1）求线性方程组（Ⅰ）的基础解系；

（2）问方程组（Ⅰ）和（Ⅱ）是否有非零公共解？若有，求出所有非零公共解；若没有，说明理由.
#ezexam.solution(show-number: false)[
（1）由 $x_1=-x_2$、$x_4=x_2$，基础解系可取 $(0,0,1,0)$、$(-1,1,0,1)$.

（2）将（Ⅱ）的通解代入（Ⅰ），两式均给出 $k_1+k_2=0$. 所以所有非零公共解为 $k(-1,1,1,1)$，其中 $k≠0$.
]
]

#ezexam.question(label: n => [1994 数二 8（1）])[
求线性方程组（Ⅰ）的基础解系；
#ezexam.solution(show-number: false)[

]
]

#ezexam.question(label: n => [1994 数二 8（2）])[
问方程组（Ⅰ）和（Ⅱ）是否有非零公共解？若有，求出所有非零公共解；若没有，说明理由.
#ezexam.solution(show-number: false)[
（1）由 $x_1=-x_2$、$x_4=x_2$，基础解系可取 $(0,0,1,0)$、$(-1,1,0,1)$.

（2）将（Ⅱ）的通解代入（Ⅰ），两式均给出 $k_1+k_2=0$. 所以所有非零公共解为 $k(-1,1,1,1)$，其中 $k≠0$.
]
]

#ezexam.question(label: n => [1994 数五 9])[
设 $alpha_1,alpha_2,alpha_3$ 是齐次线性方程组 $A X=0$ 的一个基础解系. 证明 $alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$ 也是该方程组的一个基础解系.
#ezexam.solution(show-number: false)[
三向量均为原方程组的解，其关于原基础解系的系数矩阵为 $mat(1,0,1;1,1,0;0,1,1)$，行列式为2，故三向量线性无关. 解空间维数为3，所以它们构成基础解系.
]
]

#ezexam.question(label: n => [1994 数四 9])[
设线性方程组
$ cases(x_1+a_1 x_2+a_1^2 x_3=a_1^3,x_1+a_2 x_2+a_2^2 x_3=a_2^3,x_1+a_3 x_2+a_3^2 x_3=a_3^3,x_1+a_4 x_2+a_4^2 x_3=a_4^3). $
（1）证明，若 $a_1,a_2,a_3,a_4$ 两两不相等，则此线性方程组无解；

（2）设 $a_1=a_3=k$，$a_2=a_4=-k$（$k≠0$），且已知 $beta_1=(-1,1,1)^T$、$beta_2=(1,1,-1)^T$ 是该方程组的两个解，写出此方程组的通解.
#ezexam.solution(show-number: false)[
（1）增广矩阵是四阶范德蒙矩阵，其行列式为 $product_(1<=i<j<=4)(a_j-a_i)≠0$，秩为4，而系数矩阵秩至多为3，故无解.

（2）系数矩阵仅有两种不同的行 $(1,k,k^2)$、$(1,-k,k^2)$，因 $k≠0$，秩为2. 齐次解空间维数为1，$beta_2-beta_1=(2,0,-2)^T$ 是其非零解. 故通解为 $X=(-1,1,1)^T+c(2,0,-2)^T$，$c$ 为任意常数.
]
]

#ezexam.question(label: n => [1995 数MBA 9])[
$lambda$ 取何值时，线性方程组
$ cases(2x_1-4x_2+5x_3+3x_4=1,3x_1-6x_2+4x_3+2x_4=2,4x_1-8x_2+3x_3+x_4=lambda) $
有解？当方程组有解时，求其全部解，并用其导出组的基础解系表示.
#ezexam.solution(show-number: false)[
增广矩阵行化简为
$ mat(1,-2,-1,-1,1;0,0,7,5,2-lambda;0,0,0,0,lambda-3). $
所以当且仅当 $lambda=3$ 时有解. 继续化简，得 $x_1=6/7+2x_2+2x_4/7$、$x_3=-1/7-5x_4/7$. 导出组的基础解系可取 $(2,1,0,0)^T$、$(2,0,-5,7)^T$，全部解为
$ X=(6/7,0,-1/7,0)^T+c_1(2,1,0,0)^T+c_2(2,0,-5,7)^T, $
其中 $c_1,c_2$ 为任意常数.
]
]

#ezexam.question(label: n => [1995 数二 8（1）])[
设方程组 $cases(x_1+3x_2+2x_3+x_4=1,x_2+a x_3-a x_4=-1,x_1+2x_2+3x_4=3)$，问 $a$ 为何值时方程组有解？并在有解时求出方程组的通解.
#ezexam.solution(show-number: false)[
消元得到 $(a-2)(x_3-x_4)=1$，所以 $a≠2$ 时有解. 令 $x_4=k$，回代得
$ X=k(-3,0,1,1)^T+((7a-10)/(a-2),(2-2a)/(a-2),1/(a-2),0)^T, $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [1995 数五 2（4）])[
设矩阵 $A_(m times n)$ 的秩为 $op("rank")A=m<n$，$I_m$ 为 $m$ 阶单位矩阵，下述结论中正确的是（　）.
#choices[$A$ 的任意 $m$ 个列向量必线性无关][$A$ 的任意一个 $m$ 阶子式不等于零][$A$ 通过初等行变换，必可以化为 $(I_m,0)$ 的形式][非齐次线性方程组 $A X=b$ 必有无穷多解]
#ezexam.solution(show-number: false)[
D. 系数矩阵满行秩，所以任意 $b$ 均使方程组相容；自由变量个数为 $n-m>0$，故必有无穷多解.
]
]

#ezexam.question(label: n => [1995 数五 9])[
讨论 $lambda$ 取何值时，线性方程组
$ cases(lambda x_1+x_2+x_3=lambda-3,x_1+lambda x_2+x_3=-2,x_1+x_2+lambda x_3=-2) $
无解、有唯一解、有无穷多解；有无穷多解时，用其导出组的基础解系表示全部解.
#ezexam.solution(show-number: false)[
系数行列式为 $(lambda-1)^2(lambda+2)$，所以 $lambda!=1,-2$ 时有唯一解.

$lambda=-2$ 时，将三式相加得 $0=-9$，无解.$lambda=1$ 时，三式均为 $x_1+x_2+x_3=-2$，全部解为
$ X=(-2,0,0)^T+c_1(-1,1,0)^T+c_2(-1,0,1)^T, $
其中 $c_1,c_2$ 为任意常数，后两个向量构成导出组的基础解系.
]
]

#ezexam.question(label: n => [1996 数五 9])[
已知线性方程组
$ cases(x_1+x_2-2x_3+3x_4=0,2x_1+x_2-6x_3+4x_4=-1,3x_1+2x_2+p x_3+7x_4=-1,x_1-x_2-6x_3-x_4=t). $
讨论参数 $p,t$ 取何值时方程组有解、无解；当有解时，试用其导出组的基础解系表示通解.
#ezexam.solution(show-number: false)[
增广矩阵行变换后为
$ mat(1,0,-4,1,-1;0,1,2,2,1;0,0,p+8,0,0;0,0,0,0,t+2). $
故 $t≠-2$ 时无解；$t=-2$ 时有解. 当 $t=-2$、$p=-8$ 时，通解为
$ X=vec(-1,1,0,0)+c_1 vec(4,-2,1,0)+c_2 vec(-1,-2,0,1). $
当 $t=-2$、$p≠-8$ 时，通解为
$ X=vec(-1,1,0,0)+c vec(-1,-2,0,1). $
其中 $c_1,c_2,c$ 为任意常数；常数系数后的向量分别构成导出组的基础解系.
]
]

#ezexam.question(label: n => [1996 数四 1（4）])[
设
$ A=mat(1,1,1,dots,1;a_1,a_2,a_3,dots,a_n;a_1^2,a_2^2,a_3^2,dots,a_n^2;dots.v,dots.v,dots.v,dots.down,dots.v;a_1^(n-1),a_2^(n-1),a_3^(n-1),dots,a_n^(n-1)), $
$ X=(x_1,x_2,dots,x_n)^T, quad B=(1,1,dots,1)^T, $
其中 $a_i≠a_j$（$i≠j$），则线性方程组 $A^T X=B$ 的解是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
范德蒙德行列式 $det A=product_(i<j)(a_j-a_i)≠0$，故解唯一. 直接代入可得 $X=(1,0,dots,0)^T$.
]
]

#ezexam.question(label: n => [1996 数四 10])[
设向量 $alpha_1,alpha_2,dots,alpha_t$ 是齐次线性方程组 $A X=0$ 的一个基础解系，$beta$ 不是该方程组的解，即 $A beta≠0$. 证明向量组 $beta,beta+alpha_1,dots,beta+alpha_t$ 线性无关.
#ezexam.solution(show-number: false)[
设 $k beta+sum_(i=1)^t k_i(beta+alpha_i)=0$. 左乘 $A$，得 $(k+sum k_i)A beta=0$，所以 $k+sum k_i=0$. 代回得 $sum k_i alpha_i=0$，由基础解系线性无关知所有 $k_i=0$，继而 $k=0$. 因此所给向量组线性无关.
]
]

#ezexam.question(label: n => [1997 数一 7（1）])[
设 $B$ 是秩为2的 $5 times 4$ 矩阵，$alpha_1=(1,1,2,3)^T$、$alpha_2=(-1,1,4,-1)^T$、$alpha_3=(5,-1,-8,9)^T$ 是齐次线性方程组 $B x=0$ 的解向量. 求 $B x=0$ 的解空间的一个标准正交基.
#ezexam.solution(show-number: false)[
解空间维数为 $4-2=2$，且 $alpha_1,alpha_2$ 线性无关. 施密特正交化得
$ beta_1=alpha_1, quad beta_2=alpha_2-1/3 alpha_1=2/3 (-2,1,5,-3)^T. $
因此所求标准正交基为 $epsilon_1=(1,1,2,3)^T/sqrt(15)$、$epsilon_2=(-2,1,5,-3)^T/sqrt(39)$.
]
]

#ezexam.question(label: n => [1997 数二 4])[
$lambda$ 取何值时，方程组
$ cases(2x_1+lambda x_2-x_3=1,lambda x_1-x_2+x_3=2,4x_1+5x_2-5x_3=-1) $
无解、有唯一解或有无穷多解？并在有无穷多解时写出方程组的通解.
#ezexam.solution(show-number: false)[
系数行列式为 $(lambda-1)(5lambda+4)$. 当 $lambda≠1$ 且 $lambda≠-4/5$ 时，有唯一解. 当 $lambda=-4/5$ 时，第二式乘以 $-5$ 后左端等于第三式左端，右端却分别为 $-10$、$-1$，故无解. 当 $lambda=1$ 时，消元得 $x_1=1$、$x_2-x_3=-1$，有无穷多解，通解为
$ (x_1,x_2,x_3)^T=(1,-1,0)^T+k(0,1,1)^T, quad k in bold(upright(R)). $
]
]

#ezexam.question(label: n => [1997 数四 2（4）])[
非齐次线性方程组 $A X=b$ 中未知量个数为 $n$，方程个数为 $m$，系数矩阵 $A$ 的秩为 $r$，则（　）.
#choices[$r=m$ 时，方程组 $A X=b$ 有解][$r=n$ 时，方程组 $A X=b$ 有唯一解][$m=n$ 时，方程组 $A X=b$ 有唯一解][$r<n$ 时，方程组 $A X=b$ 有无穷多解]
#ezexam.solution(show-number: false)[
A.$r=m$ 意味着列向量张成 $bold(upright(R))^m$，任意右端 $b$ 都可表示为这些列的线性组合，故有解. 其余条件不能保证相容.
]
]

#ezexam.question(label: n => [1998 数一 11])[
设 $A$ 是 $n$ 阶矩阵，若存在正整数 $k$，使线性方程组 $A^k bold(x)=0$ 有解向量 $bold(alpha)$，且 $A^(k-1)bold(alpha)!=0$. 试证：向量组 $bold(alpha),A bold(alpha),dots,A^(k-1)bold(alpha)$ 是线性无关的.
#ezexam.solution(show-number: false)[
设有常数 $lambda_1,lambda_2,dots,lambda_k$，使得
$ lambda_1 bold(alpha)+lambda_2 A bold(alpha)+dots+lambda_k A^(k-1)bold(alpha)=0, $
则有
$ A^(k-1)(lambda_1 bold(alpha)+lambda_2 A bold(alpha)+dots+lambda_k A^(k-1)bold(alpha))=0, quad "（2分）" $
从而有 $lambda_1 A^(k-1)bold(alpha)=0$. 由于 $A^(k-1)bold(alpha)!=0$，所以 $lambda_1=0$. 类似可证得 $lambda_2=lambda_3=dots=lambda_k=0$，因此向量组 $bold(alpha),A bold(alpha),dots,A^(k-1)bold(alpha)$ 线性无关. （4分）
]
]

#ezexam.question(label: n => [1998 数一 12])[
已知线性方程组
$ "（Ⅰ）" cases(a_(11)x_1+a_(12)x_2+dots+a_(1 comma 2n)x_(2n)=0,a_(21)x_1+a_(22)x_2+dots+a_(2 comma 2n)x_(2n)=0,dots,a_(n 1)x_1+a_(n 2)x_2+dots+a_(n comma 2n)x_(2n)=0) $
的一个基础解系为 $(b_(11),b_(12),dots,b_(1 comma 2n))^"T",(b_(21),b_(22),dots,b_(2 comma 2n))^"T",dots,(b_(n 1),b_(n 2),dots,b_(n comma 2n))^"T"$. 试写出线性方程组
$ "（Ⅱ）" cases(b_(11)y_1+b_(12)y_2+dots+b_(1 comma 2n)y_(2n)=0,b_(21)y_1+b_(22)y_2+dots+b_(2 comma 2n)y_(2n)=0,dots,b_(n 1)y_1+b_(n 2)y_2+dots+b_(n comma 2n)y_(2n)=0) $
的通解，并说明理由.
#ezexam.solution(show-number: false)[
（Ⅱ）的通解为
$ bold(y)=c_1(a_(11),a_(12),dots,a_(1 comma 2n))^"T"+c_2(a_(21),a_(22),dots,a_(2 comma 2n))^"T"+dots+c_n (a_(n 1),a_(n 2),dots,a_(n comma 2n))^"T", $
其中 $c_1,c_2,dots,c_n$ 为任意常数. （2分）

理由：方程组（Ⅰ）、（Ⅱ）的系数矩阵分别记为 $A,B$，则由（Ⅰ）的已知基础解系可知 $A B^"T"=0$，于是 $B A^"T"=(A B^"T")^"T"=0$，因此可知 $A$ 的 $n$ 个行向量的转置向量为（Ⅱ）的 $n$ 个解向量. （3分）

由于 $B$ 的秩为 $n$，故（Ⅱ）的解空间维数为 $2n-n=n$，又 $A$ 的秩为 $2n$ 与（Ⅰ）的解空间维数之差，即为 $n$，故 $A$ 的 $n$ 个行向量线性无关，从而它们的转置向量构成（Ⅱ）的一个基础解系，于是得到（Ⅱ）的上述通解. （5分）
]
]

#ezexam.question(label: n => [1998 数三 2（3）])[
齐次线性方程组
$ cases(lambda x_1+x_2+lambda^2 x_3=0,x_1+lambda x_2+x_3=0,x_1+x_2+lambda x_3=0) $
的系数矩阵记为 $A$. 若存在三阶矩阵 $B!=0$ 使得 $A B=0$，则（　）.
#choices[$lambda=-2$ 且 $|B|=0$.][$lambda=-2$ 且 $|B|!=0$.][$lambda=1$ 且 $|B|=0$.][$lambda=1$ 且 $|B|!=0$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [1998 数四 10])[
已知下列非齐次线性方程组（Ⅰ）、（Ⅱ）
$ "（Ⅰ）" cases(x_1+x_2-2x_4=-6,4x_1-x_2-x_3-x_4=1,3x_1-x_2-x_3=3); $
$ "（Ⅱ）" cases(x_1+m x_2-x_3-x_4=-5,n x_2-x_3-2x_4=-11,x_3-2x_4=-t+1). $
（1）求解方程组（Ⅰ），用其导出组的基础解系表示通解；

（2）当方程组（Ⅱ）中的参数 $m,n,t$ 为何值时，方程组（Ⅰ）与（Ⅱ）同解.
#ezexam.solution(show-number: false)[
（1）设方程组（Ⅰ）的系数矩阵为 $A_1$，增广矩阵为 $overline(A)_1$，对 $overline(A)_1$ 作初等行变换，得
$ overline(A)_1=mat(augment:#4,1,1,0,-2,-6;4,-1,-1,-1,1;3,-1,-1,0,3)->mat(augment:#4,1,0,0,-1,-2;0,1,0,-1,-4;0,0,1,-2,-5). $
由于秩 $(A_1)=$ 秩 $(overline(A)_1)=3<4$，所以方程组有无穷多组解，且通解为
$ X=vec(-2,-4,-5,0)+k vec(1,1,2,1) quad (k "为任意常数"). quad "（3分）" $
（2）将通解 $X$ 代入（Ⅱ）的第一个方程，得
$ (-2+k)+m(-4+k)-(-5+2k)-k=-5, $
解得 $m=2$. 将通解 $X$ 代入（Ⅱ）的第二个方程，得 $n(-4+k)-(-5+2k)-2k=-11$，从而 $n=4$. 将通解 $X$ 代入（Ⅱ）的第三个方程，得 $(-5+2k)-2k=-t+1$，解得 $t=6$. 因此，方程组（Ⅱ）的参数 $m=2,n=4,t=6$. （5分）

即当 $m=2,n=4,t=6$ 时，方程组（Ⅰ）的全部解都是方程组（Ⅱ）的解. 这时，方程组（Ⅱ）化为
$ "（Ⅱ）" cases(x_1+2x_2-x_3-x_4=-5,4x_2-x_3-2x_4=-11,x_3-2x_4=-5). $
设方程组（Ⅱ）的系数矩阵为 $A_2$，增广矩阵为 $overline(A)_2$，对 $overline(A)_2$ 施以初等行变换，得
$ overline(A)_2=mat(augment:#4,1,2,-1,-1,-5;0,4,-1,-2,-11;0,0,1,-2,-5)->mat(augment:#4,1,0,0,-1,-2;0,1,0,-1,-4;0,0,1,-2,-5). quad "（6分）" $
于是方程组（Ⅱ）的通解为
$ X=vec(-2,-4,-5,0)+k vec(1,1,2,1) quad (k "为任意常数"). $
显然，方程组（Ⅰ）、（Ⅱ）的解完全相同，即方程组（Ⅰ）、（Ⅱ）同解. （7分）
]
]

#ezexam.question(label: n => [1999 数四 10])[
已知线性方程组
$ cases(x_1+x_2+x_3=0,a x_1+b x_2+c x_3=0,a^2 x_1+b^2 x_2+c^2 x_3=0). $
（1）$a,b,c$ 满足何种关系时，方程组仅有零解？

（2）$a,b,c$ 满足何种关系时，方程组有无穷多组解，并用基础解系表示全部解.
#ezexam.solution(show-number: false)[
系数行列式
$ D=mat(delim:"|",1,1,1;a,b,c;a^2,b^2,c^2)=(a-b)(b-c)(c-a). quad "（2分）" $
（1）当 $a!=b,b!=c,c!=a$ 时，$D!=0$，方程组仅有零解
$ x_1=x_2=x_3=0. quad "（3分）" $
（2）下面分四种情况：

$1 degree.$ 当 $a=b!=c$ 时，同解方程组为
$ cases(x_1+x_2+x_3=0,x_3=0). $
方程组有无穷多组解，全部解为
$ k_1(1,-1,0)^T quad (k_1 "为任意常数"). quad "（5分）" $
$2 degree.$ 当 $a=c!=b$ 时，同解方程组为
$ cases(x_1+x_2+x_3=0,x_2=0). $
方程组有无穷多组解，全部解为
$ k_2(1,0,-1)^T quad (k_2 "为任意常数"). quad "（6分）" $
$3 degree.$ 当 $b=c!=a$ 时，同解方程组为
$ cases(x_1+x_2+x_3=0,x_1=0). $
方程组有无穷多组解，全部解为
$ k_3(0,1,-1)^T quad (k_3 "为任意常数"). quad "（7分）" $
$4 degree.$ 当 $a=b=c$ 时，同解方程组为
$ x_1+x_2+x_3=0, $
方程组有无穷多组解，全部解为
$ k_4(-1,1,0)^T+k_5(-1,0,1)^T quad (k_4,k_5 "为任意常数"). quad "（9分）" $
]
]

#ezexam.question(label: n => [2000 数三 2（3）])[
设 $alpha_1,alpha_2,alpha_3$ 是四元非齐次线性方程组 $A X=b$ 的三个解向量，且秩$(A)=3$，$alpha_1=(1,2,3,4)^T$，$alpha_2+alpha_3=(0,1,2,3)^T$，$c$ 表示任意常数，则线性方程组 $A X=b$ 的通解 $X=$（　）.
#choices[$mat(1;2;3;4)+c mat(1;1;1;1)$.][$mat(1;2;3;4)+c mat(0;1;2;3)$.][$mat(1;2;3;4)+c mat(2;3;4;5)$.][$mat(1;2;3;4)+c mat(3;4;5;6)$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2000 数三 2（4）])[
设 $A$ 为 $n$ 阶实矩阵，$A^T$ 是 $A$ 的转置矩阵，则对于线性方程组（Ⅰ）：$A X=O$ 和（Ⅱ）：$A^T A X=O$，必有（　）.
#choices[（Ⅱ）的解是（Ⅰ）的解，（Ⅰ）的解也是（Ⅱ）的解.][（Ⅱ）的解是（Ⅰ）的解，但（Ⅰ）的解不是（Ⅱ）的解.][（Ⅰ）的解不是（Ⅱ）的解，（Ⅱ）的解也不是（Ⅰ）的解.][（Ⅰ）的解是（Ⅱ）的解，但（Ⅱ）的解不是（Ⅰ）的解.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2001 数一 9])[
设 $alpha_1,alpha_2,dots,alpha_s$ 为线性方程组 $A x=0$ 的一个基础解系，$beta_1=t_1 alpha_1+t_2 alpha_2,beta_2=t_1 alpha_2+t_2 alpha_3,dots,beta_s=t_1 alpha_s+t_2 alpha_1$，其中 $t_1,t_2$ 为实常数. 试问 $t_1,t_2$ 满足什么关系时，$beta_1,beta_2,dots,beta_s$ 也为 $A x=0$ 的一个基础解系.
#ezexam.solution(show-number: false)[
*解* 由于 $beta_i (i=1,2,dots,s)$ 为 $alpha_1,alpha_2,dots,alpha_s$ 的线性组合，所以 $beta_i (i=1,2,dots,s)$ 均为 $A x=0$ 的解. 设 $k_1 beta_1+k_2 beta_2+dots+k_s beta_s=0$，#fillin(len: 4em)[]（1）

即 $(t_1 k_1+t_2 k_s)alpha_1+(t_2 k_1+t_1 k_2)alpha_2+dots+(t_2 k_(s-1)+t_1 k_s)alpha_s=0$，由于 $alpha_1,alpha_2,dots,alpha_s$ 线性无关，因此有
$ cases(t_1 k_1+t_2 k_s=0,t_2 k_1+t_1 k_2=0,dots,t_2 k_(s-1)+t_1 k_s=0). quad (2) $
因为系数行列式
$ mat(delim: "|",t_1,0,dots,0,t_2;t_2,t_1,0,dots,0;0,t_2,t_1,dots,0;dots.v,dots.v,dots.v,dots.v,dots.v;0,0,dots,t_2,t_1)_(s times s)=t_1^s+(-1)^(s+1) t_2^s, $
所以当 $t_1^s+(-1)^(s+1) t_2^s != 0$，即当 $s$ 为偶数，$t_1 != plus.minus t_2$；$s$ 为奇数，$t_1 != -t_2$ 时，方程组（2）只有零解 $k_1=k_2=dots=k_s=0$，从而 $beta_1,beta_2,dots,beta_s$ 线性无关. 此时 $beta_1,beta_2,dots,beta_s$ 也为 $A x=0$ 的一个基础解系.
]
]

#ezexam.question(label: n => [2001 数三 2（4）])[
设 $A$ 是 $n$ 阶矩阵，$alpha$ 是 $n$ 维列向量. 若秩 $mat(A,alpha;alpha^T,0)=$ 秩 $(A)$，则线性方程组（　）.
#choices[$A X=alpha$ 必有无穷多解.][$A X=alpha$ 必有唯一解.][$mat(A,alpha;alpha^T,0)mat(X;y)=0$ 仅有零解.][$mat(A,alpha;alpha^T,0)mat(X;y)=0$ 必有非零解.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2001 数三 9、数四 9])[
设矩阵 $A=mat(1,1,a;1,a,1;a,1,1)$，$beta=mat(1;1;-2)$，已知线性方程组 $A X=beta$ 有解但不唯一，试求（1）$a$ 的值；（2）正交矩阵 $Q$，使 $Q^T A Q$ 为对角矩阵.
#ezexam.solution(show-number: false)[
*解法1* （1）对线性方程组 $A X=beta$ 的增广矩阵作行的初等变换，有
$ (A beta)=mat(augment:#3,1,1,a,1;1,a,1,1;a,1,1,-2) -> mat(augment:#3,1,1,a,1;0,a-1,1-a,0;0,0,(a-1)(a+2),a+2). $
因为方程组 $A X=beta$ 有解但不唯一，所以秩 $(A)=$ 秩 $(A beta)<3$，故 $a=-2$.

（2）由（1），有 $A=mat(1,1,-2;1,-2,1;-2,1,1)$.

$A$ 的特征多项式 $|lambda E-A|=lambda (lambda-3)(lambda+3)$，故 $A$ 的特征值为 $lambda_1=3,lambda_2=-3,lambda_3=0$. 对应的特征向量依次是
$ alpha_1=(1,0,-1)^T, quad alpha_2=(1,-2,1)^T, quad alpha_3=(1,1,1)^T. $
将 $alpha_1,alpha_2,alpha_3$ 单位化，得
$ beta_1=(1/sqrt(2),0,-1/sqrt(2))^T, quad beta_2=(1/sqrt(6),-2/sqrt(6),1/sqrt(6))^T, quad beta_3=(1/sqrt(3),1/sqrt(3),1/sqrt(3))^T. $
令
$ Q=mat(1/sqrt(2),1/sqrt(6),1/sqrt(3);0,-2/sqrt(6),1/sqrt(3);-1/sqrt(2),1/sqrt(6),1/sqrt(3)), $
则有 $Q^T A Q=mat(3,0,0;0,-3,0;0,0,0)$.

*解法2* （1）因为线性方程组 $A X=beta$ 有解但不唯一，所以
$ |A|=mat(delim:"|",1,1,a;1,a,1;a,1,1)=-(a-1)^2(a+2)=0. $
当 $a=1$ 时，秩 $(A)$ 不等于秩 $(A beta)$，此时方程组无解；当 $a=-2$ 时，秩 $(A)$ 等于秩 $(A beta)$，此时方程组的解存在但不唯一. 于是，$a=-2$.

（2）同解法1.
]
]

#ezexam.question(label: n => [2001 数二 12])[
已知 $alpha_1,alpha_2,alpha_3,alpha_4$ 是线性方程组 $A X=0$ 的一个基础解系，若 $beta_1=alpha_1+t alpha_2,beta_2=alpha_2+t alpha_3,beta_3=alpha_3+t alpha_4,beta_4=alpha_4+t alpha_1$，讨论实数 $t$ 满足什么关系时，$beta_1,beta_2,beta_3,beta_4$ 也是 $A X=0$ 的一个基础解系.
#ezexam.solution(show-number: false)[
*解* 由于齐次线性方程组解的线性组合仍是该方程组的解，故 $beta_1,beta_2,beta_3,beta_4$ 是 $A X=0$ 的解. 因此，当且仅当 $beta_1,beta_2,beta_3,beta_4$ 线性无关时，$beta_1,beta_2,beta_3,beta_4$ 是基础解系. 又
$ (beta_1,beta_2,beta_3,beta_4)=(alpha_1,alpha_2,alpha_3,alpha_4)mat(1,0,0,t;t,1,0,0;0,t,1,0;0,0,t,1), $
故 $beta_1,beta_2,beta_3,beta_4$ 线性无关当且仅当
$ mat(delim:"|",1,0,0,t;t,1,0,0;0,t,1,0;0,0,t,1) != 0, $
即 $t^4-1 != 0$，亦即 $t != plus.minus 1$. 所以 $t != plus.minus 1$ 时，$beta_1,beta_2,beta_3,beta_4$ 是 $A X=0$ 的基础解系.
]
]

#ezexam.question(label: n => [2001 数四 10])[
设 $alpha_i=(a_(i 1),a_(i 2),dots,a_(i n))^T (i=1,2,dots,r;r<n)$ 是 $n$ 维实向量，且 $alpha_1,alpha_2,dots,alpha_r$ 线性无关. 已知 $beta=(b_1,b_2,dots,b_n)^T$ 是线性方程组
$ cases(a_11 x_1+a_12 x_2+dots+a_(1n) x_n=0,a_21 x_1+a_22 x_2+dots+a_(2n) x_n=0,dots quad dots quad dots quad dots,a_(r 1)x_1+a_(r 2)x_2+dots+a_(r n)x_n=0) $
的非零解向量. 试判断向量组 $alpha_1,alpha_2,dots,alpha_r,beta$ 的线性相关性.
#ezexam.solution(show-number: false)[
*解* 设有一组数 $k_1,k_2,dots,k_r,k$，使得
$ k_1 alpha_1+k_2 alpha_2+dots+k_r alpha_r+k beta=0 quad (*) $
成立. 因为 $beta=(b_1,b_2,dots,b_n)^T$ 是线性方程组
$ cases(a_11 x_1+a_12 x_2+dots+a_(1n)x_n=0,a_21 x_1+a_22 x_2+dots+a_(2n)x_n=0,dots quad dots quad dots quad dots,a_(r 1)x_1+a_(r 2)x_2+dots+a_(r n)x_n=0) $
的解，且 $beta != 0$，故有 $alpha_i^T beta=0 (i=1,2,dots,r)$，即 $beta^T alpha_i=0 (i=1,2,dots,r)$，于是，由
$ k_1 beta^T alpha_1+k_2 beta^T alpha_2+dots+k_r beta^T alpha_r+k beta^T beta=0, $
得 $k beta^T beta=0$. 但 $beta^T beta != 0$，故 $k=0$. 从而（\*）式为 $k_1 alpha_1+k_2 alpha_2+dots+k_r alpha_r=0$. 由于向量组 $alpha_1,alpha_2,dots,alpha_r$ 线性无关，所以有 $k_1=k_2=dots=k_r=0$. 因此，向量组 $alpha_1,alpha_2,dots,alpha_r,beta$ 线性无关.
]
]

#ezexam.question(label: n => [2002 数一 2（4）])[
设有三张不同平面的方程 $a_(i 1)x+a_(i 2)y+a_(i 3)z=b_i,i=1,2,3$，它们所组成的线性方程组的系数矩阵与增广矩阵的秩都为2，则这三张平面可能的位置关系为（　）.
#import "@preview/cetz:0.5.2"
#let planes(kind)=cetz.canvas({
 import cetz.draw: *
 set-style(stroke:.65pt,fill:white)
 if kind=="A" {
  line((-.7,-1),(.65,-1),(.65,1),(-.7,1),close:true)
  line((-1.15,-.2),(.3,-.2),(1.1,.25),(-.35,.25),close:true)
  line((-.45,-1.2),(.4,-.75),(.4,1.2),(-.45,.8),close:true)
  line((0,-.2),(0,.25),stroke:(dash:"dashed"))
 } else if kind=="B" {
  line((-.25,-1.2),(.4,-1.2),(.25,1.2),(-.4,1.2),close:true)
  line((-1.2,.85),(-.5,.85),(1.2,-.85),(.5,-.85),close:true)
  line((-1.2,-.85),(-.5,-.85),(1.2,.85),(.5,.85),close:true)
  line((-.35,0),(.35,0))
 } else if kind=="C" {
  line((-1.2,-.9),(1.2,-.9),(1.25,-.5),(-1.15,-.5),close:true)
  line((-1,1),(-1,.6),(1,-1.25),(1,-.8),close:true)
  line((-1,-1.25),(-1,-.8),(1,1),(1,.6),close:true)
 } else {
  line((-1.2,.9),(1.1,-.7),(1.1,-1.2),(-1.2,.4),close:true)
  line((-1.25,-.75),(.1,.25),(.1,1),(-1.25,0),close:true)
  line((-.15,-1.25),(1.2,-.25),(1.2,.5),(-.15,-.5),close:true)
 }
})
#choices[#box(planes("A"))][#box(planes("B"))][#box(planes("C"))][#box(planes("D"))]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2002 数一 9、数二 12])[
已知4阶方阵 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$，$alpha_1,alpha_2,alpha_3,alpha_4$ 均为4维列向量，其中 $alpha_2,alpha_3,alpha_4$ 线性无关，$alpha_1=2alpha_2-alpha_3$. 如果 $beta=alpha_1+alpha_2+alpha_3+alpha_4$，求线性方程组 $A x=beta$ 的通解.
#ezexam.solution(show-number: false)[
*解法1* 令 $x=mat(x_1;x_2;x_3;x_4)$，则由 $A x=(alpha_1,alpha_2,alpha_3,alpha_4)mat(x_1;x_2;x_3;x_4)=beta$ 得
$ x_1 alpha_1+x_2 alpha_2+x_3 alpha_3+x_4 alpha_4=alpha_1+alpha_2+alpha_3+alpha_4, $
将 $alpha_1=2alpha_2-alpha_3$ 代入上式，整理后得
$ (2x_1+x_2-3)alpha_2+(-x_1+x_3)alpha_3+(x_4-1)alpha_4=0. $
由 $alpha_2,alpha_3,alpha_4$ 线性无关，知
$ cases(2x_1+x_2-3=0,-x_1+x_3=0,x_4-1=0). $
解此方程组得 $x=mat(0;3;0;1)+k mat(1;-2;1;0)$，其中 $k$ 为任意常数.

*解法2* 由 $alpha_2,alpha_3,alpha_4$ 线性无关和 $alpha_1=2alpha_2-alpha_3+0alpha_4$，故 $A$ 的秩为3，因此 $A x=0$ 的基础解系中只包含一个向量. 由 $alpha_1-2alpha_2+alpha_3+0alpha_4=0$ 知 $mat(1;-2;1;0)$ 为齐次线性方程组 $A x=0$ 的一个解，所以其通解为 $x=k mat(1;-2;1;0)$，$k$ 为任意常数. 再由
$ beta=alpha_1+alpha_2+alpha_3+alpha_4=(alpha_1,alpha_2,alpha_3,alpha_4)mat(1;1;1;1)=A mat(1;1;1;1) $
知 $mat(1;1;1;1)$ 为非齐次线性方程组 $A x=beta$ 的一个特解，于是 $A x=beta$ 的通解为
$ x=mat(1;1;1;1)+k mat(1;-2;1;0), $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2002 数三 2（3）])[
设 $A$ 是 $m times n$ 矩阵，$B$ 是 $n times m$ 矩阵，则线性方程组 $(A B)x=0$（　）.
#choices[当 $n>m$ 时仅有零解.][当 $n>m$ 时必有非零解.][当 $m>n$ 时仅有零解.][当 $m>n$ 时必有非零解.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2002 数三 9])[
设齐次线性方程组
$ cases(a x_1+b x_2+b x_3+dots+b x_n=0,b x_1+a x_2+b x_3+dots+b x_n=0,dots quad dots quad dots,b x_1+b x_2+b x_3+dots+a x_n=0), $
其中 $a!=0,b!=0,n>=2$. 试讨论 $a,b$ 为何值时，方程组仅有零解、有无穷多组解？在有无穷多组解时，求出全部解，并用基础解系表示全部解.
#ezexam.solution(show-number: false)[
*解* 方程组的系数行列式
$ |A|=mat(delim:"|",a,b,b,dots,b;b,a,b,dots,b;b,b,a,dots,b;dots.v,dots.v,dots.v,,dots.v;b,b,b,dots,a)=[a+(n-1)b](a-b)^(n-1). $
（1）当 $a!=b$ 且 $a!=(1-n)b$ 时，方程组仅有零解.

（2）当 $a=b$ 时，对系数矩阵 $A$ 作行初等变换，有
$ A=mat(a,a,a,dots,a;a,a,a,dots,a;dots.v,dots.v,dots.v,,dots.v;a,a,a,dots,a)->mat(1,1,1,dots,1;0,0,0,dots,0;dots.v,dots.v,dots.v,,dots.v;0,0,0,dots,0). $
原方程组的同解方程组为 $x_1+x_2+dots+x_n=0$，其基础解系为
$ alpha_1=(-1,1,0,dots,0)^T, quad alpha_2=(-1,0,1,dots,0)^T,dots, \
alpha_(n-1)=(-1,0,0,dots,1)^T. $
方程组的全部解是 $x=c_1 alpha_1+c_2 alpha_2+dots+c_(n-1)alpha_(n-1)$（$c_1,c_2,dots,c_(n-1)$ 为任意常数）.

（3）当 $a=(1-n)b$ 时，对系数矩阵 $A$ 作行初等变换，有
$ A=mat((1-n)b,b,b,dots,b,b;b,(1-n)b,b,dots,b,b;b,b,(1-n)b,dots,b,b;dots.v,dots.v,dots.v,,dots.v,dots.v;b,b,b,dots,b,(1-n)b) \
->mat(1-n,1,1,dots,1,1;1,1-n,1,dots,1,1;1,1,1-n,dots,1,1;dots.v,dots.v,dots.v,,dots.v,dots.v;1,1,1,dots,1,1-n) \
->mat(1,0,0,dots,0,-1;0,1,0,dots,0,-1;0,0,1,dots,0,-1;dots.v,dots.v,dots.v,,dots.v,dots.v;0,0,0,dots,1,-1;0,0,0,dots,0,0). $
原方程组的同解方程组为
$ cases(x_1=x_n,x_2=x_n,dots quad dots,x_(n-1)=x_n). $
其基础解系为 $beta=(1,1,dots,1)^T$. 方程组的全部解是 $x=c beta$（$c$ 为任意常数）.
]
]

#ezexam.question(label: n => [2002 数四 9])[
设四元齐次线性方程组（Ⅰ）为
$ cases(2x_1+3x_2-x_3=0,x_1+2x_2+x_3-x_4=0). $
且已知另一四元齐次线性方程组（Ⅱ）的一个基础解系为
$ alpha_1=(2,-1,a+2,1)^T, quad alpha_2=(-1,2,4,a+8)^T. $
（1）求方程组（Ⅰ）的一个基础解系；

（2）当 $a$ 为何值时，方程组（Ⅰ）与（Ⅱ）有非零公共解？在有非零公共解时，求出全部非零公共解.
#ezexam.solution(show-number: false)[
*解法1* （1）对方程组（Ⅰ）的系数矩阵作行初等变换，有
$ A=mat(2,3,-1,0;1,2,1,-1)->mat(1,0,-5,3;0,1,3,-2). $
得方程组（Ⅰ）的同解方程组
$ cases(x_1=5x_3-3x_4,x_2=-3x_3+2x_4). $
由此可得方程组（Ⅰ）的一个基础解系为
$ beta_1=(5,-3,1,0)^T,beta_2=(-3,2,0,1)^T. $
（2）由题设条件，方程组（Ⅱ）的全部解为
$ mat(x_1;x_2;x_3;x_4)=k_1 alpha_1+k_2 alpha_2=mat(2k_1-k_2;-k_1+2k_2;(a+2)k_1+4k_2;k_1+(a+8)k_2) quad #text[①] $
（$k_1,k_2$ 为任意常数）. 将上式代入方程组（Ⅰ），得
$ cases((a+1)k_1=0,(a+1)k_1-(a+1)k_2=0). quad #text[②] $
要使方程组（Ⅰ）与（Ⅱ）有非零公共解，只需关于 $k_1,k_2$ 的方程组②有非零解. 因为
$ mat(delim:"|",a+1,0;a+1,-(a+1))=-(a+1)^2, $
所以，当 $a!=-1$ 时，方程组（Ⅰ）与（Ⅱ）无非零公共解. 当 $a=-1$ 时，方程组②有非零解，且 $k_1,k_2$ 为不全为零的任意常数. 此时，由①可得方程组（Ⅰ）与（Ⅱ）的全部非零公共解为
$ mat(x_1;x_2;x_3;x_4)=k_1 mat(2;-1;1;1)+k_2 mat(-1;2;4;7) $
（$k_1,k_2$ 为不全为零的任意常数）.

*解法2* （1）对方程组（Ⅰ）的系数矩阵作行初等变换，有
$ A=mat(2,3,-1,0;1,2,1,-1)->mat(-2,-3,1,0;-3,-5,0,1). $
得方程组（Ⅰ）的同解方程组 $cases(x_3=2x_1+3x_2,x_4=3x_1+5x_2)$. 由此可得方程组（Ⅰ）的一个基础解系为
$ beta_1=(1,0,2,3)^T,beta_2=(0,1,3,5)^T. $
（2）设方程组（Ⅰ）与（Ⅱ）的公共解为 $eta$，则有数 $k_1,k_2,k_3,k_4$，使得
$ eta=k_1 beta_1+k_2 beta_2=k_3 alpha_1+k_4 alpha_2. $
由此得线性方程组
$ #text[（Ⅲ）] quad cases(-k_1+2k_3-k_4=0,-k_2-k_3+2k_4=0,-2k_1-3k_2+(a+2)k_3+4k_4=0,-3k_1-5k_2+k_3+(a+8)k_4=0). $
对方程组（Ⅲ）的系数矩阵作行初等变换，有
$ mat(-1,0,2,-1;0,-1,-1,2;-2,-3,a+2,4;-3,-5,1,a+8)->mat(1,0,-2,1;0,1,1,-2;0,0,a+1,0;0,0,0,a+1). $
由此可知，当 $a!=-1$ 时，方程组（Ⅲ）仅有零解，故方程组（Ⅰ）与（Ⅱ）无非零公共解. 当 $a=-1$ 时，方程组（Ⅲ）的同解方程组为 $cases(k_1=2k_3-k_4,k_2=-k_3+2k_4)$. 令 $k_3=c_1,k_4=c_2$，得方程组（Ⅰ）与（Ⅱ）的非零公共解为
$ eta=c_1 mat(2;-1;1;1)+c_2 mat(-1;2;4;7) $
（$c_1,c_2$ 为不全为零的任意常数）.
]
]

#ezexam.question(label: n => [2003 数一 2（5）])[
设有齐次线性方程组 $A x=0$ 和 $B x=0$，其中 $A,B$ 均为 $m times n$ 矩阵. 现有4个命题：

① 若 $A x=0$ 的解均是 $B x=0$ 的解，则秩$(A)>=$秩$(B)$；

② 若秩$(A)>=$秩$(B)$，则 $A x=0$ 的解均是 $B x=0$ 的解；

③ 若 $A x=0$ 与 $B x=0$ 同解，则秩$(A)=$秩$(B)$；

④ 若秩$(A)=$秩$(B)$，则 $A x=0$ 与 $B x=0$ 同解. 以上命题中正确的是（　）.
#choices[①②.][①③.][②④.][③④.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2003 数三 9])[
已知齐次线性方程组
$ cases((a_1+b)x_1+a_2 x_2+a_3 x_3+dots+a_n x_n=0,a_1 x_1+(a_2+b)x_2+a_3 x_3+dots+a_n x_n=0,a_1 x_1+a_2 x_2+(a_3+b)x_3+dots+a_n x_n=0,dots,a_1 x_1+a_2 x_2+a_3 x_3+dots+(a_n+b)x_n=0), $
其中 $sum_(i=1)^n a_i != 0$. 试讨论 $a_1,a_2,dots,a_n$ 和 $b$ 满足何种关系时，

（1）方程组仅有零解；

（2）方程组有非零解. 在有非零解时，求此方程组的一个基础解系.
#ezexam.solution(show-number: false)[
解 方程组的系数行列式
$ |A|=mat(delim:"|",a_1+b,a_2,a_3,dots,a_n;a_1,a_2+b,a_3,dots,a_n;a_1,a_2,a_3+b,dots,a_n;dots.v,dots.v,dots.v,,dots.v;a_1,a_2,a_3,dots,a_n+b)=b^(n-1)(b+sum_(i=1)^n a_i). $
（1）当 $b != 0$ 且 $b+sum_(i=1)^n a_i != 0$ 时，$op("秩")(A)=n$，方程组仅有零解.

（2）当 $b=0$ 时，原方程组的同解方程组为
$ a_1 x_1+a_2 x_2+dots+a_n x_n=0. $
由 $sum_(i=1)^n a_i != 0$ 可知，$a_i (i=1,2,dots,n)$ 不全为零. 不妨设 $a_1 != 0$，得原方程组的一个基础解系为
$ alpha_1=(-a_2/a_1,1,0,dots,0)^T, quad alpha_2=(-a_3/a_1,0,1,dots,0)^T, \
 dots, quad alpha_(n-1)=(-a_n/a_1,0,0,dots,1)^T. $
当 $b=-sum_(i=1)^n a_i$ 时，有 $b != 0$，原方程组的系数矩阵可化为
$ mat(a_1-sum_(i=1)^n a_i,a_2,a_3,dots,a_n;-1,1,0,dots,0;-1,0,1,dots,0;dots.v,dots.v,dots.v,,dots.v;-1,0,0,dots,1) \
->mat(-1,1,0,dots,0;-1,0,1,dots,0;dots.v,dots.v,dots.v,,dots.v;-1,0,0,dots,1;0,0,0,dots,0). $
由此得原方程组的同解方程组为
$ x_2=x_1,x_3=x_1,dots,x_n=x_1. $
原方程组的一个基础解系为
$ alpha=(1,1,dots,1)^T. $
]
]

#ezexam.question(label: n => [2004 数一 20])[
设有齐次线性方程组
$ cases((1+a)x_1+x_2+dots+x_n=0,2x_1+(2+a)x_2+dots+2x_n=0,dots,n x_1+n x_2+dots+(n+a)x_n=0) quad (n>=2) $
试问 $a$ 取何值时，该方程组有非零解，并求其通解.
#ezexam.solution(show-number: false)[
解法1　对方程组的系数矩阵 $A$ 作初等行变换，有
$ A=mat(1+a,1,1,dots,1;2,2+a,2,dots,2;dots.v,dots.v,dots.v,,dots.v;n,n,n,dots,n+a) \
->mat(1+a,1,1,dots,1;-2a,a,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n a,0,0,dots,a)=B. $
当 $a=0$ 时，$r(A)=1<n$，故方程组有非零解，其同解方程组为 $x_1+x_2+dots+x_n=0$，由此得基础解系为
$ eta_1=(-1,1,0,dots,0)^"T",quad eta_2=(-1,0,1,dots,0)^"T",dots, \
eta_(n-1)=(-1,0,0,dots,1)^"T", $
于是方程组的通解为 $bold(x)=k_1 eta_1+dots+k_(n-1) eta_(n-1)$，其中 $k_1,dots,k_(n-1)$ 为任意常数. 当 $a!=0$ 时，对矩阵 $B$ 作初等行变换，有
$ B->mat(1+a,1,1,dots,1;-2,1,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n,0,0,dots,1) \
->mat(a+(n(n+1))/2,0,0,dots,0;-2,1,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n,0,0,dots,1), $
可知 $a=-(n(n+1))/2$ 时，$r(A)=n-1<n$，故方程组也有非零解，其同解方程组为
$ cases(-2x_1+x_2=0,-3x_1+x_3=0,dots,-n x_1+x_n=0), $
由此得基础解系为 $eta=(1,2,dots,n)^"T"$，于是方程组的通解为 $bold(x)=k eta$，其中 $k$ 为任意常数. 解法2　方程组的系数行列式为
$ |A|=mat(delim:"|",1+a,1,1,dots,1;2,2+a,2,dots,2;dots.v,dots.v,dots.v,,dots.v;n,n,n,dots,n+a)=[a+(n(n+1))/2]a^(n-1). $
当 $|A|=0$，即 $a=0$ 或 $a=-(n(n+1))/2$ 时，方程组有非零解. 当 $a=0$ 时，对系数矩阵 $A$ 作初等行变换，有
$ A=mat(1,1,1,dots,1;2,2,2,dots,2;dots.v,dots.v,dots.v,,dots.v;n,n,n,dots,n) \
->mat(1,1,1,dots,1;0,0,0,dots,0;dots.v,dots.v,dots.v,,dots.v;0,0,0,dots,0), $
故方程组的同解方程组为 $x_1+x_2+dots+x_n=0$，由此得基础解系为
$ eta_1=(-1,1,0,dots,0)^"T",quad eta_2=(-1,0,1,dots,0)^"T",dots, \
eta_(n-1)=(-1,0,0,dots,1)^"T", $
于是方程组的通解为 $bold(x)=k_1 eta_1+dots+k_(n-1) eta_(n-1)$，其中 $k_1,dots,k_(n-1)$ 为任意常数. 当 $a=-(n(n+1))/2$ 时，对系数矩阵 $A$ 作初等行变换，有
$ A=mat(1+a,1,1,dots,1;2,2+a,2,dots,2;dots.v,dots.v,dots.v,,dots.v;n,n,n,dots,n+a) \
->mat(1+a,1,1,dots,1;-2a,a,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n a,0,0,dots,a) \
->mat(1+a,1,1,dots,1;-2,1,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n,0,0,dots,1) \
->mat(0,0,0,dots,0;-2,1,0,dots,0;dots.v,dots.v,dots.v,,dots.v;-n,0,0,dots,1), $
故方程组的同解方程组为
$ cases(-2x_1+x_2=0,-3x_1+x_3=0,dots,-n x_1+x_n=0), $
由此得基础解系为 $eta=(1,2,dots,n)^"T"$，于是方程组的通解为 $bold(x)=k eta$，其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2004 数三 13])[
设 $n$ 阶矩阵 $A$ 的伴随矩阵 $A^*!=O$，若 $xi_1,xi_2,xi_3,xi_4$ 是非齐次线性方程组 $A bold(x)=bold(b)$ 的互不相等的解，则对应的齐次线性方程组 $A bold(x)=bold(0)$ 的基础解系
#choices[不存在.][仅含一个非零解向量.][含有两个线性无关的解向量.][含有三个线性无关的解向量.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2004 数二 22])[
设有齐次线性方程组
$ cases((1+a)x_1+x_2+x_3+x_4=0,2x_1+(2+a)x_2+2x_3+2x_4=0,3x_1+3x_2+(3+a)x_3+3x_4=0,4x_1+4x_2+4x_3+(4+a)x_4=0), $
试问 $a$ 取何值时，该方程组有非零解，并求其通解.
#ezexam.solution(show-number: false)[
解法1　对方程组的系数矩阵 $A$ 作初等行变换，有
$ A=mat(1+a,1,1,1;2,2+a,2,2;3,3,3+a,3;4,4,4,4+a) \
->mat(1+a,1,1,1;-2a,a,0,0;-3a,0,a,0;-4a,0,0,a)=B. $
当 $a=0$ 时，$r(A)=1<4$，故方程组有非零解，其同解方程组为
$ x_1+x_2+x_3+x_4=0, $
由此得基础解系为
$ eta_1=(-1,1,0,0)^"T",quad eta_2=(-1,0,1,0)^"T",quad eta_3=(-1,0,0,1)^"T", $
于是所求方程组的通解为 $bold(x)=k_1 eta_1+k_2 eta_2+k_3 eta_3$，其中 $k_1,k_2,k_3$ 为任意常数. 当 $a!=0$ 时，
$ B->mat(1+a,1,1,1;-2,1,0,0;-3,0,1,0;-4,0,0,1)->mat(a+10,0,0,0;-2,1,0,0;-3,0,1,0;-4,0,0,1), $
可知当 $a=-10$ 时，$r(A)=3<4$，故方程组也有非零解，其同解方程组为
$ cases(-2x_1+x_2=0,-3x_1+x_3=0,-4x_1+x_4=0), $
由此得基础解系为 $eta=(1,2,3,4)^"T"$，于是所求方程组的通解为 $bold(x)=k eta$，其中 $k$ 为任意常数. 解法2　方程组的系数行列式
$ |A|=mat(delim:"|",1+a,1,1,1;2,2+a,2,2;3,3,3+a,3;4,4,4,4+a)=(a+10)a^3. $
当 $|A|=0$，即 $a=0$ 或 $a=-10$ 时，方程组有非零解. 当 $a=0$ 时，对系数矩阵 $A$ 作初等行变换，有
$ A=mat(1,1,1,1;2,2,2,2;3,3,3,3;4,4,4,4)->mat(1,1,1,1;0,0,0,0;0,0,0,0;0,0,0,0), $
故方程组的同解方程组为 $x_1+x_2+x_3+x_4=0$，其基础解系为
$ eta_1=(-1,1,0,0)^"T",quad eta_2=(-1,0,1,0)^"T",quad eta_3=(-1,0,0,1)^"T", $
于是所求方程组的通解为 $bold(x)=k_1 eta_1+k_2 eta_2+k_3 eta_3$，其中 $k_1,k_2,k_3$ 为任意常数. 当 $a=-10$ 时，对 $A$ 作初等行变换，有
$ A=mat(-9,1,1,1;2,-8,2,2;3,3,-7,3;4,4,4,-6)->mat(-9,1,1,1;20,-10,0,0;30,0,-10,0;40,0,0,-10) \
->mat(-9,1,1,1;-2,1,0,0;-3,0,1,0;-4,0,0,1)->mat(0,0,0,0;-2,1,0,0;-3,0,1,0;-4,0,0,1), $
故方程组的同解方程组为 $cases(x_2=2x_1,x_3=3x_1,x_4=4x_1)$，其基础解系为 $eta=(1,2,3,4)^"T"$，于是所求方程组的通解为 $bold(x)=k eta$，其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2004 数四 5])[
设 $A=(a_(i j))_(3 times 3)$ 是实正交矩阵，且 $a_(11)=1,bold(b)=(1,0,0)^"T"$，则线性方程组 $A bold(x)=bold(b)$ 的解是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$(1,0,0)^"T"$.
]
]

#ezexam.question(label: n => [2004 数四 20])[
设线性方程组
$ cases(x_1+lambda x_2+mu x_3+x_4=0,2x_1+x_2+x_3+2x_4=0,3x_1+(2+lambda)x_2+(4+mu)x_3+4x_4=1). $
已知 $(1,-1,1,-1)^"T"$ 是该方程组的一个解，试求：

（Ⅰ）方程组的全部解，并用对应的齐次线性方程组的基础解系表示全部解；

（Ⅱ）该方程组满足 $x_2=x_3$ 的全部解.
#ezexam.solution(show-number: false)[
解　将 $(1,-1,1,-1)^"T"$ 代入方程组，得 $lambda=mu$. 对方程组的增广矩阵施以初等行变换，得
$ overline(A)=mat(augment:#4,1,lambda,lambda,1,0;2,1,1,2,0;3,2+lambda,4+lambda,4,1) \
->mat(augment:#4,1,0,-2lambda,1-lambda,-lambda;0,1,3,1,1;0,0,2(2lambda-1),2lambda-1,2lambda-1). $
（Ⅰ）当 $lambda!=1/2$ 时，有
$ overline(A)->mat(augment:#4,1,0,0,1,0;0,1,0,-1/2,-1/2;0,0,1,1/2,1/2). $
因 $r(overline(A))=r(A)=3<4$，故方程组有无穷多解，全部解为
$ xi=(0,-1/2,1/2,0)^"T"+k(-2,1,-1,2)^"T", $
其中 $k$ 为任意常数. 当 $lambda=1/2$ 时，有
$ overline(A)->mat(augment:#4,1,0,-1,1/2,-1/2;0,1,3,1,1;0,0,0,0,0). $
因 $r(overline(A))=r(A)=2<4$，故方程组有无穷多解，全部解为
$ xi=(-1/2,1,0,0)^"T"+k_1(1,-3,1,0)^"T"+k_2(-1,-2,0,2)^"T", $
其中 $k_1,k_2$ 为任意常数.

（Ⅱ）当 $lambda!=1/2$ 时，由于 $x_2=x_3$，即 $-1/2+k=1/2-k$，解得 $k=1/2$，方程组的解为
$ xi=(0,-1/2,1/2,0)^"T"+1/2(-2,1,-1,2)^"T"=(-1,0,0,1)^"T". $
当 $lambda=1/2$ 时，由于 $x_2=x_3$，即 $1-3k_1-2k_2=k_1$，解得 $k_1=1/4-1/2 k_2$，故全部解为
$ xi=(-1/4,1/4,1/4,0)^"T"+k_2(-3/2,-1/2,-1/2,2)^"T", $
其中 $k_2$ 为任意常数. 注　在题（Ⅱ）中，当 $lambda=1/2$ 时，解得 $k_2=1/2-2k_1$，全部解也可以表示为
$ xi=(-1,0,0,1)^"T"+k_1(3,1,1,-4)^"T", $
其中 $k_1$ 为任意常数.
]
]

#ezexam.question(label: n => [2005 数一 21、数二 23])[
已知三阶矩阵 $A$ 的第1行是 $(a,b,c)$，$a,b,c$ 不全为零，矩阵 $B=mat(1,2,3;2,4,6;3,6,k)$（$k$ 为常数），且 $A B=O$，求线性方程组 $A bold(x)=bold(0)$ 的通解.
#ezexam.solution(show-number: false)[
解　由于 $A B=O$，故 $r(A)+r(B)<=3$，又由 $a,b,c$ 不全为零，可知 $r(A)>=1$. 当 $k!=9$ 时，$r(B)=2$，于是 $r(A)=1$；当 $k=9$ 时，$r(B)=1$，于是 $r(A)=1$ 或 $r(A)=2$. 对于 $k!=9$，由 $A B=O$ 可得 $A mat(1;2;3)=bold(0)$ 和 $A mat(3;6;k)=bold(0)$. 由于 $eta_1=(1,2,3)^"T",eta_2=(3,6,k)^"T"$ 线性无关，故 $eta_1,eta_2$ 为 $A bold(x)=bold(0)$ 的一个基础解系，于是 $A bold(x)=bold(0)$ 的通解为 $bold(x)=c_1 eta_1+c_2 eta_2$，其中 $c_1,c_2$ 为任意常数. 对于 $k=9$，分别就 $r(A)=2$ 和 $r(A)=1$ 进行讨论. 如果 $r(A)=2$，则 $A bold(x)=bold(0)$ 的基础解系由一个向量构成. 又因为 $A mat(1;2;3)=bold(0)$，所以 $A bold(x)=bold(0)$ 的通解为 $bold(x)=c_1(1,2,3)^"T"$，其中 $c_1$ 为任意常数. 如果 $r(A)=1$，则 $A bold(x)=bold(0)$ 的基础解系由两个向量构成. 又因为 $A$ 的第1行为 $(a,b,c)$，且 $a,b,c$ 不全为零，所以 $A bold(x)=bold(0)$ 等价于 $a x_1+b x_2+c x_3=0$. 不妨设 $a!=0$，$eta_1=(-b,a,0)^"T",eta_2=(-c,0,a)^"T"$ 是 $A bold(x)=bold(0)$ 的两个线性无关的解，故 $A bold(x)=bold(0)$ 的通解为 $bold(x)=c_1 eta_1+c_2 eta_2$，其中 $c_1,c_2$ 为任意常数.
]
]

#ezexam.question(label: n => [2005 数三 20、数四 20])[
已知齐次线性方程组
$ ("i")cases(x_1+2x_2+3x_3=0,2x_1+3x_2+5x_3=0,x_1+x_2+a x_3=0) $
和
$ ("ii")cases(x_1+b x_2+c x_3=0,2x_1+b^2 x_2+(c+1)x_3=0) $
同解，求 $a,b,c$ 的值.
#ezexam.solution(show-number: false)[
方程组（ii）的未知量个数大于方程的个数，故方程组（ii）有无穷多个解. 因为方程组（i）与（ii）同解，所以方程组（i）的系数矩阵的秩小于3. 对方程组（i）的系数矩阵施以初等行变换
$ mat(1,2,3;2,3,5;1,1,a)->mat(1,0,1;0,1,1;0,0,a-2), $
从而 $a=2$. 此时，方程组（i）的系数矩阵可化为
$ mat(1,2,3;2,3,5;1,1,2)->mat(1,0,1;0,1,1;0,0,0), $
故 $(-1,-1,1)^T$ 是方程组（i）的一个基础解系. 将 $x_1=-1,x_2=-1,x_3=1$ 代入方程组（ii）可得 $b=1,c=2$ 或 $b=0,c=1$. 当 $b=1,c=2$ 时，对方程组（ii）的系数矩阵施以初等行变换，有
$ mat(1,1,2;2,1,3)->mat(1,0,1;0,1,1), $
故方程组（i）与（ii）同解. 当 $b=0,c=1$ 时，方程组（ii）的系数矩阵可化为
$ mat(1,0,1;2,0,2)->mat(1,0,1;0,0,0), $
故方程组（i）与（ii）的解不相同. 综上所述，当 $a=2,b=1,c=2$ 时，方程组（i）与（ii）同解.
]
]

#ezexam.question(label: n => [2006 数一 20、数二 22])[
已知非齐次线性方程组
$ cases(x_1+x_2+x_3+x_4=-1,4x_1+3x_2+5x_3-x_4=-1,a x_1+x_2+3x_3+b x_4=1) $
有三个线性无关的解.

（Ⅰ）证明方程组系数矩阵 $A$ 的秩 $r(A)=2$；

（Ⅱ）求 $a,b$ 的值及方程组的通解.
#ezexam.solution(show-number: false)[
（Ⅰ）设 $xi_1,xi_2,xi_3$ 是该线性方程组的三个线性无关的解，则 $xi_1-xi_2,xi_1-xi_3$ 是对应的齐次线性方程组 $A x=bold(0)$ 的两个线性无关的解，因而 $4-r(A)>=2$，即 $r(A)<=2$. 又 $A$ 有一个二阶子式 $mat(delim:"|",1,1;4,3)!=0$，于是 $r(A)>=2$，因此 $r(A)=2$.

（Ⅱ）对增广矩阵 $overline(A)$ 施以初等行变换，有
$ overline(A)=mat(augment:#4,1,1,1,1,-1;4,3,5,-1,-1;a,1,3,b,1) \
->mat(augment:#4,1,1,1,1,-1;0,-1,1,-5,3;0,1-a,3-a,b-a,1+a) \
->mat(augment:#4,1,0,2,-4,2;0,1,-1,5,-3;0,0,4-2a,4a+b-5,4-2a)=B. $
因 $r(A)=2$，故 $4-2a=0,4a+b-5=0$，即 $a=2,b=-3$. 此时 $B=mat(augment:#4,1,0,2,-4,2;0,1,-1,5,-3;0,0,0,0,0)$，可得方程组通解为
$ x=mat(2;-3;0;0)+k_1 mat(-2;1;1;0)+k_2 mat(4;-5;0;1), $
其中 $k_1,k_2$ 为任意常数.
]
]

#ezexam.question(label: n => [2007 数一 21、数二 23、数三 21、数四 21])[
设线性方程组
$ cases(x_1+x_2+x_3=0,x_1+2x_2+a x_3=0,x_1+4x_2+a^2 x_3=0) quad "①" $
与方程
$ x_1+2x_2+x_3=a-1 quad "②" $
有公共解，求 $a$ 的值及所有公共解.
#ezexam.solution(show-number: false)[
解法1　因为方程组①与②的公共解，即为联立方程组
$ cases(x_1+x_2+x_3=0,x_1+2x_2+a x_3=0,x_1+4x_2+a^2 x_3=0,x_1+2x_2+x_3=a-1) quad "③" $
的解. 对方程组③的增广矩阵 $overline(A)$ 施以初等行变换，有
$ overline(A)=mat(1,1,1,0;1,2,a,0;1,4,a^2,0;1,2,1,a-1,augment:#3) \
->mat(1,0,1,1-a;0,1,0,a-1;0,0,a-1,1-a;0,0,0,(a-1)(a-2),augment:#3)=B. $
由于方程组③有解，故③的系数矩阵的秩等于增广矩阵 $overline(A)$ 的秩，于是 $(a-1)(a-2)=0$，即 $a=1$ 或 $a=2$. 当 $a=1$ 时，
$ B=mat(1,0,1,0;0,1,0,0;0,0,0,0;0,0,0,0,augment:#3), $
因此①与②的公共解为 $x=k mat(-1;0;1)$，其中 $k$ 为任意常数. 当 $a=2$ 时，
$ B=mat(1,0,1,-1;0,1,0,1;0,0,1,-1;0,0,0,0,augment:#3) \
->mat(1,0,0,0;0,1,0,1;0,0,1,-1;0,0,0,0,augment:#3), $
因此①与②的公共解为 $x=mat(0;1;-1)$. 解法2　方程组①的系数行列式
$ det(mat(1,1,1;1,2,a;1,4,a^2))=(a-1)(a-2). $
当 $a!=1,a!=2$ 时，方程组①只有零解，但此时 $x=(0,0,0)^T$ 不是方程②的解. 当 $a=1$ 时，对方程组①的系数矩阵施以初等行变换，
$ mat(1,1,1;1,2,1;1,4,1)->mat(1,0,1;0,1,0;0,0,0), $
因此①的通解为 $x=k mat(-1;0;1)$，其中 $k$ 为任意常数. 此解也满足方程②，所以方程组①与②的所有公共解为 $x=k mat(-1;0;1)$，其中 $k$ 为任意常数. 当 $a=2$ 时，对线性方程组①的系数矩阵施以初等行变换，
$ mat(1,1,1;1,2,2;1,4,4)->mat(1,0,0;0,1,1;0,0,0), $
因此①的通解为 $x=k mat(0;-1;1)$，其中 $k$ 为任意常数. 将此解代入方程②，得 $k=-1$，所以方程组①与②的所有公共解为 $x=mat(0;1;-1)$. 所以 $a=1$ 或 $a=2$.
]
]

#ezexam.question(label: n => [2008 数一 21、数二 22、数三 20、数四 20])[
设 $n$ 元线性方程组 $A bold(x)=bold(b)$，其中
$ A=mat(2a,1,,,;a^2,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_(n times n), quad bold(x)=mat(x_1;x_2; dots.v;x_n), quad bold(b)=mat(1;0; dots.v;0). $
（Ⅰ）证明行列式 $abs(A)=(n+1)a^n$；

（Ⅱ）当 $a$ 为何值时，该方程组有唯一解，并求 $x_1$；

（Ⅲ）当 $a$ 为何值时，该方程组有无穷多解，并求通解.
#ezexam.solution(show-number: false)[
（Ⅰ）证法1　记
$ D_n=abs(A)=mat(delim:"|",2a,1,,,;a^2,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_n, $
以下用数学归纳法证明 $D_n=(n+1)a^n$. 当 $n=1$ 时，$D_1=2a$，结论成立. 当 $n=2$ 时，$D_2=mat(delim:"|",2a,1;a^2,2a)=3a^2$，结论成立. 假设结论对小于 $n$ 的情况成立. 将 $D_n$ 按第1行展开，得
$ D_n=2a D_(n-1)-mat(delim:"|",a^2,1,,,;0,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_(n-1) \
=2a D_(n-1)-a^2 D_(n-2) \
=2a n a^(n-1)-a^2(n-1)a^(n-2)=(n+1)a^n, $
故 $abs(A)=(n+1)a^n$. 证法2
$ abs(A)=mat(delim:"|",2a,1,,,;a^2,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_n $
$ arrow.r.long^(r_2-1/2 a r_1) mat(delim:"|",2a,1,,,;0,3/2 a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_n $
$ arrow.r.long^(r_3-2/3 a r_2) mat(delim:"|",2a,1,,,;0,3/2 a,1,,;,0,4/3 a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_n=dots $
$ arrow.r.long^(r_n-(n-1)/n a r_(n-1)) mat(delim:"|",2a,1,,,;0,3/2 a,1,,;,0,4/3 a,1,;,,dots.down,dots.down,dots.down;,,,0,n/(n-1) a,1;,,,,0,(n+1)/n a)_n=(n+1)a^n. $
（Ⅱ）解　当 $a!=0$ 时，方程组系数行列式 $D_n!=0$，故方程组有唯一解. 由克莱姆法则，将 $D_n$ 的第1列换成 $bold(b)$，得行列式为
$ mat(delim:"|",1,1,,,;0,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_n \
=mat(delim:"|",2a,1,,,;a^2,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_(n-1) \
=D_(n-1) \
=n a^(n-1), $
所以
$ x_1=D_(n-1)/D_n=n/((n+1)a). $
（Ⅲ）解　当 $a=0$ 时，方程组为
$ mat(0,1,,,;,0,1,,;,,dots.down,dots.down,;,,,0,1;,,,,0)mat(x_1;x_2;dots.v;x_(n-1);x_n)=mat(1;0;dots.v;0;0), $
此时方程组系数矩阵的秩和增广矩阵的秩均为 $n-1$，所以方程组有无穷多解. 其通解为
$ bold(x)=(0,1,0,dots,0)^T+k(1,0,0,dots,0)^T, $
其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2010 数一 20、数二 22、数三 20])[
设 $A=mat(lambda,1,1;0,lambda-1,0;1,1,lambda),bold(b)=mat(a;1;1)$. 已知线性方程组 $A bold(x)=bold(b)$ 存在2个不同的解，

（Ⅰ）求 $lambda,a$；

（Ⅱ）求方程组 $A bold(x)=bold(b)$ 的通解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）设 $eta_1,eta_2$ 为 $A bold(x)=bold(b)$ 的2个不同的解，则 $eta_1-eta_2$ 是 $A bold(x)=0$ 的一个非零解，故 $|A|=(lambda-1)^2(lambda+1)=0$，于是 $lambda=1$ 或 $lambda=-1$. 当 $lambda=1$ 时，因为 $r(A)!=r(A,bold(b))$，所以 $A bold(x)=bold(b)$ 无解，舍去. 当 $lambda=-1$ 时，对 $A bold(x)=bold(b)$ 的增广矩阵施以初等行变换：
$ (A,bold(b))=mat(-1,1,1,a;0,-2,0,1;1,1,-1,1,augment:#3) \
->mat(1,0,-1,3/2;0,1,0,-1/2;0,0,0,a+2,augment:#3)=B, $
因为 $A bold(x)=bold(b)$ 有解，所以 $a=-2$.
（Ⅱ）当 $lambda=-1,a=-2$ 时，$B=mat(1,0,-1,3/2;0,1,0,-1/2;0,0,0,0,augment:#3)$，所以 $A bold(x)=bold(b)$ 的通解为 $bold(x)=1/2 mat(3;-1;0)+k mat(1;0;1)$，其中 $k$ 为任意常数.
]
]

#ezexam.question(label: n => [2011 数一 6、数二 8])[
设 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$ 是4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $(1,0,1,0)^T$ 是方程组 $A x=0$ 的一个基础解系，则 $A^* x=0$ 的基础解系可为
#choices([$alpha_1,alpha_3$.],[$alpha_1,alpha_2$.],[$alpha_1,alpha_2,alpha_3$.],[$alpha_2,alpha_3,alpha_4$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2011 数三 6])[
设 $A$ 为 $4 times 3$ 矩阵，$eta_1,eta_2,eta_3$ 是非齐次线性方程组 $A x=beta$ 的3个线性无关的解，$k_1,k_2$ 为任意常数，则 $A x=beta$ 的通解为
#choices([$(eta_2+eta_3)/2+k_1(eta_2-eta_1)$.],[$(eta_2-eta_3)/2+k_1(eta_2-eta_1)$.],[$(eta_2+eta_3)/2+k_1(eta_2-eta_1)+k_2(eta_3-eta_1)$.],[$(eta_2-eta_3)/2+k_1(eta_2-eta_1)+k_2(eta_3-eta_1)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2014 数一 20、数二 22、数三 20])[
设 $A=mat(1,-2,3,-4;0,1,-1,1;1,2,0,-3)$，$E$ 为3阶单位矩阵.

（Ⅰ）求方程组 $A x=0$ 的一个基础解系；

（Ⅱ）求满足 $A B=E$ 的所有矩阵 $B$.
#ezexam.solution(show-number: false)[
（Ⅰ）对矩阵 $A$ 施以初等行变换
$ A=mat(1,-2,3,-4;0,1,-1,1;1,2,0,-3)arrow.r mat(1,0,0,1;0,1,0,-2;0,0,1,-3), $
则方程组 $A x=0$ 的一个基础解系为 $alpha=mat(-1;2;3;1)$.

（Ⅱ）对矩阵 $(A colon E)$ 施以初等行变换
$ &mat(1,-2,3,-4,1,0,0;0,1,-1,1,0,1,0;1,2,0,-3,0,0,1,augment: #4) \
&arrow.r mat(1,0,0,1,2,6,-1;0,1,0,-2,-1,-3,1;0,0,1,-3,-1,-4,1,augment: #4). $
记 $E=(e_1,e_2,e_3)$，则
$ A x=e_1 $ 的通解为 $x=mat(2;-1;-1;0)+k_1 alpha$；

$ A x=e_2 $ 的通解为 $x=mat(6;-3;-4;0)+k_2 alpha$；

$ A x=e_3 $ 的通解为 $x=mat(-1;1;1;0)+k_3 alpha$，其中 $k_1,k_2,k_3$ 为任意常数. 于是，所求矩阵为
$ B=mat(2,6,-1;-1,-3,1;-1,-4,1;0,0,0)+(k_1 alpha,k_2 alpha,k_3 alpha), $
$k_1,k_2,k_3$ 为任意常数.
]
]

#ezexam.question(label: n => [2015 数一 5、数二 7、数三 5])[
设矩阵 $A=mat(1,1,1;1,2,a;1,4,a^2),b=mat(1;d;d^2)$，若集合 $Omega={1,2}$，则线性方程组 $A x=b$ 有无穷多解的充分必要条件为
#choices([$a in.not Omega,d in.not Omega$.], [$a in.not Omega,d in Omega$.], [$a in Omega,d in.not Omega$.], [$a in Omega,d in Omega$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2019 数一 6])[
如图所示，有3张平面两两相交，交线相互平行，它们的方程 $a_(i 1)x+a_(i 2)y+a_(i 3)z=d_i$（$i=1,2,3$）组成的线性方程组的系数矩阵与增广矩阵分别记为 $A,bold(A)$，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({import cetz.draw: *; line((0,0),(3,0),(3.2,.5),(.2,.5),close:true); line((.4,-.5),(2.4,1.7),(2.6,2.1),(.6,-.1),close:true); line((.5,1.5),(2.5,-.7),(2.7,-.3),(.7,1.9),close:true)})
#choices([$r(A)=2,r(bold(A))=3$.],[$r(A)=2,r(bold(A))=2$.],[$r(A)=1,r(bold(A))=2$.],[$r(A)=1,r(bold(A))=1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2019 数一 13])[
设 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)$ 为3阶矩阵，$bold(alpha)_1,bold(alpha)_2$ 线性无关，且 $bold(alpha)_3=-bold(alpha)_1+2bold(alpha)_2$，则线性方程组 $A bold(x)=bold(0)$ 的通解为#fillin[].
#ezexam.solution(show-number: false)[
$bold(x)=k(1,-2,1)^T$，$k in bold(R)$.
]
]

#ezexam.question(label: n => [2019 数二 7、数三 5])[
设 $A$ 是4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若线性方程组 $A bold(x)=bold(0)$ 的基础解系中只有2个向量，则 $r(A^*)=$（　）.
#choices([$0$.],[$1$.],[$2$.],[$3$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2019 数三 13])[
已知矩阵 $A=mat(1,0,-1;1,1,-1;0,1,a^2-1)$，$bold(b)=(0,1,a)^T$. 若线性方程组 $A bold(x)=bold(b)$ 有无穷多个解，则 $a=$#fillin[].
#ezexam.solution(show-number: false)[
$1$.
]
]

#ezexam.question(label: n => [2020 数一 5])[
若矩阵 $A$ 经初等列变换化成 $B$，则（　）.
#choices([存在矩阵 $P$，使得 $P A=B$.],[存在矩阵 $P$，使得 $B P=A$.],[存在矩阵 $P$，使得 $P B=A$.],[方程组 $A bold(x)=bold(0)$ 与 $B bold(x)=bold(0)$ 同解.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2021 数三 6])[
设 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$ 为4阶正交矩阵. 若矩阵 $B=mat(bold(alpha)_1^T;bold(alpha)_2^T;bold(alpha)_3^T)$，$bold(beta)=(1,1,1)^T$，$k$ 表示任意常数，则线性方程组 $B bold(x)=bold(beta)$ 的通解为（　）.
#choices([$bold(alpha)_2+bold(alpha)_3+bold(alpha)_4+k bold(alpha)_1$.],[$bold(alpha)_1+bold(alpha)_3+bold(alpha)_4+k bold(alpha)_2$.],[$bold(alpha)_1+bold(alpha)_2+bold(alpha)_4+k bold(alpha)_3$.],[$bold(alpha)_1+bold(alpha)_2+bold(alpha)_3+k bold(alpha)_4$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2022 数一 6])[
设 $A,B$ 为 $n$ 阶矩阵，$E$ 为单位矩阵. 若方程组 $A bold(x)=bold(0)$ 与 $B bold(x)=bold(0)$ 同解，则（　）.
#choices([方程组 $mat(A,O;E,B)bold(y)=bold(0)$ 只有零解.],[方程组 $mat(E,A;O,A B)bold(y)=bold(0)$ 只有零解.],[方程组 $mat(A,B;O,B)bold(y)=bold(0)$ 与 $mat(B,A;O,A)bold(y)=bold(0)$ 同解.],[方程组 $mat(A B,B;O,A)bold(y)=bold(0)$ 与 $mat(B A,A;O,B)bold(y)=bold(0)$ 同解.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数二 9、数三 6])[
设矩阵 $A=mat(1,1,1;1,a,a^2;1,b,b^2)$，$bold(b)=(1,2,4)^T$，则线性方程组 $A bold(x)=bold(b)$ 解的情况为（　）.
#choices([无解.],[有解.],[有无穷多解或无解.],[有唯一解或无解.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2023 数二 16、数三 15])[
已知线性方程组 $cases(a x_1+x_3=1,x_1+a x_2+x_3=0,x_1+2x_2+a x_3=0,a x_1+b x_2=2)$ 有解，其中 $a,b$ 为常数. 若 $abs(mat(a,0,1;1,a,1;1,2,a))=4$，则 $abs(mat(1,a,1;1,2,a;a,b,0))=$#fillin[].
#ezexam.solution(show-number: false)[
$8$. 分析　本题考查线性方程组、克拉默法则及同解关系. 解　记原方程组前三式的系数行列式为 $d=4$，用克拉默法则得
$ x_1=(a^2-2)/4，quad x_2=(1-a)/4，quad x_3=(2-a)/4. $
记后三式的系数行列式为 $D$，其相应分子行列式分别为 $2(a^2-2)$、$2(1-a)$、$2(2-a)$. 由同解关系得到 $D=2d=8$. 典型错误　先解出 $a=-1$ 或2，再分别求解全部未知数和行列式，计算量大且容易出错.
]
]

#ezexam.question(label: n => [2024 数三 21])[
设矩阵 $A=mat(1,-1,0,-1;1,1,0,3;2,1,2,6)$，$B=mat(1,0,1,2;1,-1,a,a-1;2,-3,2,-2)$，向量 $bold(alpha)=mat(0;2;3)$，$bold(beta)=mat(1;0;-1)$.

（1）证明：方程组 $A bold(x)=bold(alpha)$ 的解均为方程组 $B bold(x)=bold(beta)$ 的解；

（2）若方程组 $A bold(x)=bold(alpha)$ 与方程组 $B bold(x)=bold(beta)$ 不同解，求 $a$ 的值.
#ezexam.solution(show-number: false)[
解　（1）对 $A bold(x)=bold(alpha)$ 的增广矩阵施以初等行变换
$ (A quad bold(alpha))=mat(augment: #4,1,-1,0,-1,0;1,1,0,3,2;2,1,2,6,3) arrow.r mat(augment: #4,1,0,0,1,1;0,1,0,2,1;0,0,1,1,0)， $
得 $A bold(x)=bold(alpha)$ 的通解为
$ bold(x)=mat(1;1;0;0)+k mat(-1;-2;-1;1)=mat(1-k;1-2k;-k;k)， $
其中 $k$ 为任意常数. 将 $A bold(x)=bold(alpha)$ 的通解代入 $B bold(x)$ 得
$ B bold(x)=mat(1,0,1,2;1,-1,a,a-1;2,-3,2,-2) mat(1-k;1-2k;-k;k)=mat(1;0;-1)=bold(beta)， $
所以方程组 $A bold(x)=bold(alpha)$ 的解均为方程组 $B bold(x)=bold(beta)$ 的解.

（2）对 $B bold(x)=bold(beta)$ 的增广矩阵施以初等行变换
$ (B quad bold(beta))=mat(augment: #4,1,0,1,2,1;1,-1,a,a-1,0;2,-3,2,-2,-1) arrow.r mat(augment: #4,1,0,1,2,1;0,1,1-a,3-a,1;0,0,a-1,a-1,0). $
当 $a!=1$ 时，再经初等行变换
$ (B quad bold(beta)) arrow.r mat(augment: #4,1,0,1,2,1;0,1,1-a,3-a,1;0,0,a-1,a-1,0) arrow.r mat(augment: #4,1,0,0,1,1;0,1,0,2,1;0,0,1,1,0)， $
得方程组 $B bold(x)=bold(beta)$ 通解为
$ bold(x)=mat(1;1;0;0)+k mat(-1;-2;-1;1)， $
其中 $k$ 为任意常数. 所以方程组 $A bold(x)=bold(alpha)$ 与方程组 $B bold(x)=bold(beta)$ 同解. 当 $a=1$ 时，经初等行变换
$ (B quad bold(beta)) arrow.r mat(augment: #4,1,0,1,2,1;0,1,0,2,1;0,0,0,0,0)， $
知 $r(A quad bold(alpha))!=r(B quad bold(beta))$，所以方程组 $A bold(x)=bold(alpha)$ 与方程组 $B bold(x)=bold(beta)$ 不同解. 综上可知，$a=1$.
]
]

#ezexam.question(label: n => [2025 数一 15])[
设矩阵 $A=mat(delim:"[",4,2,-3;a,3,-4;b,5,-7)$. 若方程组 $A^2 bold(x)=bold(0)$ 与 $A bold(x)=bold(0)$ 不同解，则 $a-b=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-4$.
]
]
