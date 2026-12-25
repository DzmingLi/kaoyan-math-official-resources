#import "../../template.typ": collection
#show: collection.with(title: "线性方程组分类汇编", subject: "线性方程组")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：线性方程组

#ezexam.question(label: n => [1987 数一 8])[
问 $a,b$ 为何值时，线性方程组
$ cases(x_1+x_2+x_3+x_4=0,x_2+2x_3+2x_4=1,-x_2+(a-3)x_3-2x_4=b,3x_1+2x_2+x_3+a x_4=-1) $
有唯一解，无解，有无穷多解？并求出有无穷多解时的通解.
]

#ezexam.question(label: n => [1987 数三 12、数四 12])[
解线性方程组
$ cases(2x_1-x_2+4x_3-3x_4=-4,x_1+x_3-x_4=-3,3x_1+x_2+x_3=1,7x_1+7x_3-3x_4=3). $
]

#ezexam.question(label: n => [1988 数三 十三])[
设线性方程组为
$ cases(x_1+x_2+2x_3+3x_4=1,x_1+3x_2+6x_3+x_4=3,3x_1-x_2-k_1 x_3+15x_4=3,x_1-5x_2-10x_3+12x_4=k_2). $
问 $k_1$ 与 $k_2$ 各取何值，方程组无解？有唯一解？有无穷多解？有无穷多解时，求其一般解.
]

#ezexam.question(label: n => [1988 数四 12])[
已知线性方程组为
$ cases(x_1+x_2+2x_3+3x_4=1,x_1+3x_2+6x_3+x_4=3,3x_1-x_2-k_1 x_3+15x_4=3,x_1-5x_2-10x_3+12x_4=k_2). $
问 $k_1$ 与 $k_2$ 各取何值，方程组无解？有唯一解？有无穷多解？有无穷多解时，求其一般解.
]

#ezexam.question(label: n => [1989 数一 7])[
问 $lambda$ 为何值时，线性方程组
$ cases(x_1+x_3=lambda,4x_1+x_2+2x_3=lambda+2,6x_1+x_2+4x_3=2lambda+3) $
有解，并求出解的一般形式.
]

#ezexam.question(label: n => [1989 数三 1（3）])[
齐次线性方程组
$ cases(lambda x_1+x_2+x_3=0,x_1+lambda x_2+x_3=0,x_1+x_2+x_3=0) $
只有零解，则 $lambda$ 应满足的条件是 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1989 数四 2（4）])[
设 $n$ 元齐次线性方程组 $A x=0$ 的系数矩阵 $A$ 的秩为 $r$，则 $A x=0$ 有非零解的充分必要条件是（　）.
#choices([$r=n$],[$r<n$],[$r>=n$],[$r>n$])
]

#ezexam.question(label: n => [1990 数一 2（5）])[
已知 $beta_1,beta_2$ 是非齐次线性方程组 $A x=b$ 的两个不同的解，$alpha_1,alpha_2$ 是对应齐次线性方程组 $A x=0$ 的基础解系，$k_1,k_2$ 为任意常数，则方程组 $A x=b$ 的通解（一般解）必是（　）.
#choices([$k_1 alpha_1+k_2(alpha_1+alpha_2)+(beta_1-beta_2)/2$],[$k_1 alpha_1+k_2(alpha_1-alpha_2)+(beta_1+beta_2)/2$],[$k_1 alpha_1+k_2(beta_1+beta_2)+(beta_1-beta_2)/2$],[$k_1 alpha_1+k_2(beta_1-beta_2)+(beta_1+beta_2)/2$])
]

#ezexam.question(label: n => [1990 数三 1（4）、数四 1（4）])[
若线性方程组
$ cases(x_1+x_2=-a_1,x_2+x_3=a_2,x_3+x_4=-a_3,x_4+x_1=a_4) $
有解，则常数 $a_1,a_2,a_3,a_4$ 应满足条件 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1990 数三 6、数四 8])[
已知线性方程组
$ cases(x_1+x_2+x_3+x_4+x_5=a,3x_1+2x_2+x_3+x_4-3x_5=0,x_2+2x_3+2x_4+6x_5=b,5x_1+4x_2+3x_3+3x_4-x_5=2) $
（1）$a,b$ 为何值时，方程组有解？

（2）方程组有解时，求出方程组的导出组的一个基础解系；

（3）方程组有解时，求出方程组的全部解.
]

#ezexam.question(label: n => [1991 数五 2（4）])[
设 $A$ 是 $m times n$ 矩阵，$A x=0$ 是非齐次线性方程组 $A x=b$ 所对应的齐次线性方程组，则下列结论正确的是
#choices([若 $A x=0$ 仅有零解，则 $A x=b$ 有唯一解.],[若 $A x=0$ 有非零解，则 $A x=b$ 有无穷多个解.],[若 $A x=b$ 有无穷多个解，则 $A x=0$ 仅有零解.],[若 $A x=b$ 有无穷多个解，则 $A x=0$ 有非零解.])
]

#ezexam.question(label: n => [1992 数一 2（5）])[
在使 $xi_1=mat(1;0;2),xi_2=mat(0;1;-1)$ 都是线性方程组 $A x=0$ 的解，只要系数矩阵 $A$ 为（　）.
#choices([$mat(-1,1,2)$],[$mat(2,0,-1;0,1,1)$],[$mat(-1,0,2;0,1,-1)$],[$mat(4,-2,-2;0,1,1)$])
]

#ezexam.question(label: n => [1992 数三 2（3）])[
设 $A$ 为 $m times n$ 矩阵，齐次线性方程组 $A x=0$ 仅有零解的充分条件是（　）.
#choices([$A$ 的列向量线性无关.],[$A$ 的列向量线性相关.],[$A$ 的行向量线性无关.],[$A$ 的行向量线性相关.])
]

#ezexam.question(label: n => [1992 数四 11])[
设线性方程组
$ cases(x_1+2x_2-2x_3=0,2x_1-x_2+lambda x_3=0,3x_1+x_2-x_3=0) $
的系数矩阵为 $A$，三阶矩阵 $B!=O$，且 $A B=O$. 试求 $lambda$ 的值.
]

#ezexam.question(label: n => [1993 数一 1（5）、数二 1（5）])[
设 $n$ 阶矩阵 $A$ 的各行元素之和均为零，且 $A$ 的秩为 $n-1$，则线性方程组 $A X=0$ 的通解为 #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1993 数四 8])[
$k$ 为何值时，线性方程组
$ cases(x_1+x_2+k x_3=4,-x_1+k x_2+x_3=k^2,x_1-x_2+2x_3=-4) $
有唯一解、无解、有无穷多组解？在有解情况下，求出其全部解.
]

#ezexam.question(label: n => [1994 数一 8])[
设四元线性齐次方程组（Ⅰ）为 $cases(x_1+x_2=0,x_2-x_4=0)$，又已知线性齐次方程组（Ⅱ）的通解为 $k_1(0,1,1,0)+k_2(-1,2,2,1)$.

（1）求线性方程组（Ⅰ）的基础解系；

（2）问方程组（Ⅰ）和（Ⅱ）是否有非零公共解？若有，求出所有非零公共解；若没有，说明理由.
]

#ezexam.question(label: n => [1994 数二 8（1）])[
求线性方程组（Ⅰ）的基础解系；
]

#ezexam.question(label: n => [1994 数二 8（2）])[
问方程组（Ⅰ）和（Ⅱ）是否有非零公共解？若有，求出所有非零公共解；若没有，说明理由.
]

#ezexam.question(label: n => [1994 数五 9])[
设 $alpha_1,alpha_2,alpha_3$ 是齐次线性方程组 $A X=0$ 的一个基础解系. 证明 $alpha_1+alpha_2,alpha_2+alpha_3,alpha_3+alpha_1$ 也是该方程组的一个基础解系.
]

#ezexam.question(label: n => [1994 数四 9])[
设线性方程组
$ cases(x_1+a_1 x_2+a_1^2 x_3=a_1^3,x_1+a_2 x_2+a_2^2 x_3=a_2^3,x_1+a_3 x_2+a_3^2 x_3=a_3^3,x_1+a_4 x_2+a_4^2 x_3=a_4^3). $
（1）证明，若 $a_1,a_2,a_3,a_4$ 两两不相等，则此线性方程组无解；

（2）设 $a_1=a_3=k$，$a_2=a_4=-k$（$k≠0$），且已知 $beta_1=(-1,1,1)^T$、$beta_2=(1,1,-1)^T$ 是该方程组的两个解，写出此方程组的通解.
]

#ezexam.question(label: n => [1995 数MBA 9])[
$lambda$ 取何值时，线性方程组
$ cases(2x_1-4x_2+5x_3+3x_4=1,3x_1-6x_2+4x_3+2x_4=2,4x_1-8x_2+3x_3+x_4=lambda) $
有解？当方程组有解时，求其全部解，并用其导出组的基础解系表示.
]

#ezexam.question(label: n => [1995 数二 8（1）])[
设方程组 $cases(x_1+3x_2+2x_3+x_4=1,x_2+a x_3-a x_4=-1,x_1+2x_2+3x_4=3)$，问 $a$ 为何值时方程组有解？并在有解时求出方程组的通解.
]

#ezexam.question(label: n => [1995 数五 2（4）])[
设矩阵 $A_(m times n)$ 的秩为 $op("rank")A=m<n$，$I_m$ 为 $m$ 阶单位矩阵，下述结论中正确的是（　）.
#choices[$A$ 的任意 $m$ 个列向量必线性无关][$A$ 的任意一个 $m$ 阶子式不等于零][$A$ 通过初等行变换，必可以化为 $(I_m,0)$ 的形式][非齐次线性方程组 $A X=b$ 必有无穷多解]
]

#ezexam.question(label: n => [1995 数五 9])[
讨论 $lambda$ 取何值时，线性方程组
$ cases(lambda x_1+x_2+x_3=lambda-3,x_1+lambda x_2+x_3=-2,x_1+x_2+lambda x_3=-2) $
无解、有唯一解、有无穷多解；有无穷多解时，用其导出组的基础解系表示全部解.
]

#ezexam.question(label: n => [1996 数五 9])[
已知线性方程组
$ cases(x_1+x_2-2x_3+3x_4=0,2x_1+x_2-6x_3+4x_4=-1,3x_1+2x_2+p x_3+7x_4=-1,x_1-x_2-6x_3-x_4=t). $
讨论参数 $p,t$ 取何值时方程组有解、无解；当有解时，试用其导出组的基础解系表示通解.
]

#ezexam.question(label: n => [1996 数四 1（4）])[
设
$ A=mat(1,1,1,dots,1;a_1,a_2,a_3,dots,a_n;a_1^2,a_2^2,a_3^2,dots,a_n^2;dots.v,dots.v,dots.v,dots.down,dots.v;a_1^(n-1),a_2^(n-1),a_3^(n-1),dots,a_n^(n-1)), $
$ X=(x_1,x_2,dots,x_n)^T, quad B=(1,1,dots,1)^T, $
其中 $a_i≠a_j$（$i≠j$），则线性方程组 $A^T X=B$ 的解是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [1996 数四 10])[
设向量 $alpha_1,alpha_2,dots,alpha_t$ 是齐次线性方程组 $A X=0$ 的一个基础解系，$beta$ 不是该方程组的解，即 $A beta≠0$. 证明向量组 $beta,beta+alpha_1,dots,beta+alpha_t$ 线性无关.
]

#ezexam.question(label: n => [1997 数一 7（1）])[
设 $B$ 是秩为2的 $5 times 4$ 矩阵，$alpha_1=(1,1,2,3)^T$、$alpha_2=(-1,1,4,-1)^T$、$alpha_3=(5,-1,-8,9)^T$ 是齐次线性方程组 $B x=0$ 的解向量. 求 $B x=0$ 的解空间的一个标准正交基.
]

#ezexam.question(label: n => [1997 数二 4])[
$lambda$ 取何值时，方程组
$ cases(2x_1+lambda x_2-x_3=1,lambda x_1-x_2+x_3=2,4x_1+5x_2-5x_3=-1) $
无解、有唯一解或有无穷多解？并在有无穷多解时写出方程组的通解.
]

#ezexam.question(label: n => [1997 数四 2（4）])[
非齐次线性方程组 $A X=b$ 中未知量个数为 $n$，方程个数为 $m$，系数矩阵 $A$ 的秩为 $r$，则（　）.
#choices[$r=m$ 时，方程组 $A X=b$ 有解][$r=n$ 时，方程组 $A X=b$ 有唯一解][$m=n$ 时，方程组 $A X=b$ 有唯一解][$r<n$ 时，方程组 $A X=b$ 有无穷多解]
]

#ezexam.question(label: n => [1998 数一 11])[
设 $A$ 是 $n$ 阶矩阵，若存在正整数 $k$，使线性方程组 $A^k bold(x)=0$ 有解向量 $bold(alpha)$，且 $A^(k-1)bold(alpha)!=0$. 试证：向量组 $bold(alpha),A bold(alpha),dots,A^(k-1)bold(alpha)$ 是线性无关的.
]

#ezexam.question(label: n => [1998 数一 12])[
已知线性方程组
$ "（Ⅰ）" cases(a_(11)x_1+a_(12)x_2+dots+a_(1 comma 2n)x_(2n)=0,a_(21)x_1+a_(22)x_2+dots+a_(2 comma 2n)x_(2n)=0,dots,a_(n 1)x_1+a_(n 2)x_2+dots+a_(n comma 2n)x_(2n)=0) $
的一个基础解系为 $(b_(11),b_(12),dots,b_(1 comma 2n))^"T",(b_(21),b_(22),dots,b_(2 comma 2n))^"T",dots,(b_(n 1),b_(n 2),dots,b_(n comma 2n))^"T"$. 试写出线性方程组
$ "（Ⅱ）" cases(b_(11)y_1+b_(12)y_2+dots+b_(1 comma 2n)y_(2n)=0,b_(21)y_1+b_(22)y_2+dots+b_(2 comma 2n)y_(2n)=0,dots,b_(n 1)y_1+b_(n 2)y_2+dots+b_(n comma 2n)y_(2n)=0) $
的通解，并说明理由.
]

#ezexam.question(label: n => [1998 数三 2（3）])[
齐次线性方程组
$ cases(lambda x_1+x_2+lambda^2 x_3=0,x_1+lambda x_2+x_3=0,x_1+x_2+lambda x_3=0) $
的系数矩阵记为 $A$. 若存在三阶矩阵 $B!=0$ 使得 $A B=0$，则（　）.
#choices[$lambda=-2$ 且 $|B|=0$.][$lambda=-2$ 且 $|B|!=0$.][$lambda=1$ 且 $|B|=0$.][$lambda=1$ 且 $|B|!=0$.]
]

#ezexam.question(label: n => [1998 数四 10])[
已知下列非齐次线性方程组（Ⅰ）、（Ⅱ）
$ "（Ⅰ）" cases(x_1+x_2-2x_4=-6,4x_1-x_2-x_3-x_4=1,3x_1-x_2-x_3=3); $
$ "（Ⅱ）" cases(x_1+m x_2-x_3-x_4=-5,n x_2-x_3-2x_4=-11,x_3-2x_4=-t+1). $
（1）求解方程组（Ⅰ），用其导出组的基础解系表示通解；

（2）当方程组（Ⅱ）中的参数 $m,n,t$ 为何值时，方程组（Ⅰ）与（Ⅱ）同解.
]

#ezexam.question(label: n => [1999 数四 10])[
已知线性方程组
$ cases(x_1+x_2+x_3=0,a x_1+b x_2+c x_3=0,a^2 x_1+b^2 x_2+c^2 x_3=0). $
（1）$a,b,c$ 满足何种关系时，方程组仅有零解？

（2）$a,b,c$ 满足何种关系时，方程组有无穷多组解，并用基础解系表示全部解.
]

#ezexam.question(label: n => [2000 数三 2（3）])[
设 $alpha_1,alpha_2,alpha_3$ 是四元非齐次线性方程组 $A X=b$ 的三个解向量，且秩$(A)=3$，$alpha_1=(1,2,3,4)^T$，$alpha_2+alpha_3=(0,1,2,3)^T$，$c$ 表示任意常数，则线性方程组 $A X=b$ 的通解 $X=$（　）.
#choices[$mat(1;2;3;4)+c mat(1;1;1;1)$.][$mat(1;2;3;4)+c mat(0;1;2;3)$.][$mat(1;2;3;4)+c mat(2;3;4;5)$.][$mat(1;2;3;4)+c mat(3;4;5;6)$.]
]

#ezexam.question(label: n => [2000 数三 2（4）])[
设 $A$ 为 $n$ 阶实矩阵，$A^T$ 是 $A$ 的转置矩阵，则对于线性方程组（Ⅰ）：$A X=O$ 和（Ⅱ）：$A^T A X=O$，必有（　）.
#choices[（Ⅱ）的解是（Ⅰ）的解，（Ⅰ）的解也是（Ⅱ）的解.][（Ⅱ）的解是（Ⅰ）的解，但（Ⅰ）的解不是（Ⅱ）的解.][（Ⅰ）的解不是（Ⅱ）的解，（Ⅱ）的解也不是（Ⅰ）的解.][（Ⅰ）的解是（Ⅱ）的解，但（Ⅱ）的解不是（Ⅰ）的解.]
]

#ezexam.question(label: n => [2001 数一 9])[
设 $alpha_1,alpha_2,dots,alpha_s$ 为线性方程组 $A x=0$ 的一个基础解系，$beta_1=t_1 alpha_1+t_2 alpha_2,beta_2=t_1 alpha_2+t_2 alpha_3,dots,beta_s=t_1 alpha_s+t_2 alpha_1$，其中 $t_1,t_2$ 为实常数. 试问 $t_1,t_2$ 满足什么关系时，$beta_1,beta_2,dots,beta_s$ 也为 $A x=0$ 的一个基础解系.
]

#ezexam.question(label: n => [2001 数三 2（4）])[
设 $A$ 是 $n$ 阶矩阵，$alpha$ 是 $n$ 维列向量. 若秩 $mat(A,alpha;alpha^T,0)=$ 秩 $(A)$，则线性方程组（　）.
#choices[$A X=alpha$ 必有无穷多解.][$A X=alpha$ 必有唯一解.][$mat(A,alpha;alpha^T,0)mat(X;y)=0$ 仅有零解.][$mat(A,alpha;alpha^T,0)mat(X;y)=0$ 必有非零解.]
]

#ezexam.question(label: n => [2001 数三 9、数四 9])[
设矩阵 $A=mat(1,1,a;1,a,1;a,1,1)$，$beta=mat(1;1;-2)$，已知线性方程组 $A X=beta$ 有解但不唯一，试求（1）$a$ 的值；（2）正交矩阵 $Q$，使 $Q^T A Q$ 为对角矩阵.
]

#ezexam.question(label: n => [2001 数二 12])[
已知 $alpha_1,alpha_2,alpha_3,alpha_4$ 是线性方程组 $A X=0$ 的一个基础解系，若 $beta_1=alpha_1+t alpha_2,beta_2=alpha_2+t alpha_3,beta_3=alpha_3+t alpha_4,beta_4=alpha_4+t alpha_1$，讨论实数 $t$ 满足什么关系时，$beta_1,beta_2,beta_3,beta_4$ 也是 $A X=0$ 的一个基础解系.
]

#ezexam.question(label: n => [2001 数四 10])[
设 $alpha_i=(a_(i 1),a_(i 2),dots,a_(i n))^T (i=1,2,dots,r;r<n)$ 是 $n$ 维实向量，且 $alpha_1,alpha_2,dots,alpha_r$ 线性无关. 已知 $beta=(b_1,b_2,dots,b_n)^T$ 是线性方程组
$ cases(a_11 x_1+a_12 x_2+dots+a_(1n) x_n=0,a_21 x_1+a_22 x_2+dots+a_(2n) x_n=0,dots quad dots quad dots quad dots,a_(r 1)x_1+a_(r 2)x_2+dots+a_(r n)x_n=0) $
的非零解向量. 试判断向量组 $alpha_1,alpha_2,dots,alpha_r,beta$ 的线性相关性.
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
]

#ezexam.question(label: n => [2002 数一 9、数二 12])[
已知4阶方阵 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$，$alpha_1,alpha_2,alpha_3,alpha_4$ 均为4维列向量，其中 $alpha_2,alpha_3,alpha_4$ 线性无关，$alpha_1=2alpha_2-alpha_3$. 如果 $beta=alpha_1+alpha_2+alpha_3+alpha_4$，求线性方程组 $A x=beta$ 的通解.
]

#ezexam.question(label: n => [2002 数三 2（3）])[
设 $A$ 是 $m times n$ 矩阵，$B$ 是 $n times m$ 矩阵，则线性方程组 $(A B)x=0$（　）.
#choices[当 $n>m$ 时仅有零解.][当 $n>m$ 时必有非零解.][当 $m>n$ 时仅有零解.][当 $m>n$ 时必有非零解.]
]

#ezexam.question(label: n => [2002 数三 9])[
设齐次线性方程组
$ cases(a x_1+b x_2+b x_3+dots+b x_n=0,b x_1+a x_2+b x_3+dots+b x_n=0,dots quad dots quad dots,b x_1+b x_2+b x_3+dots+a x_n=0), $
其中 $a!=0,b!=0,n>=2$. 试讨论 $a,b$ 为何值时，方程组仅有零解、有无穷多组解？在有无穷多组解时，求出全部解，并用基础解系表示全部解.
]

#ezexam.question(label: n => [2002 数四 9])[
设四元齐次线性方程组（Ⅰ）为
$ cases(2x_1+3x_2-x_3=0,x_1+2x_2+x_3-x_4=0). $
且已知另一四元齐次线性方程组（Ⅱ）的一个基础解系为
$ alpha_1=(2,-1,a+2,1)^T, quad alpha_2=(-1,2,4,a+8)^T. $
（1）求方程组（Ⅰ）的一个基础解系；

（2）当 $a$ 为何值时，方程组（Ⅰ）与（Ⅱ）有非零公共解？在有非零公共解时，求出全部非零公共解.
]

#ezexam.question(label: n => [2003 数一 2（5）])[
设有齐次线性方程组 $A x=0$ 和 $B x=0$，其中 $A,B$ 均为 $m times n$ 矩阵. 现有4个命题：

① 若 $A x=0$ 的解均是 $B x=0$ 的解，则秩$(A)>=$秩$(B)$；

② 若秩$(A)>=$秩$(B)$，则 $A x=0$ 的解均是 $B x=0$ 的解；

③ 若 $A x=0$ 与 $B x=0$ 同解，则秩$(A)=$秩$(B)$；

④ 若秩$(A)=$秩$(B)$，则 $A x=0$ 与 $B x=0$ 同解. 以上命题中正确的是（　）.
#choices[①②.][①③.][②④.][③④.]
]

#ezexam.question(label: n => [2003 数三 9])[
已知齐次线性方程组
$ cases((a_1+b)x_1+a_2 x_2+a_3 x_3+dots+a_n x_n=0,a_1 x_1+(a_2+b)x_2+a_3 x_3+dots+a_n x_n=0,a_1 x_1+a_2 x_2+(a_3+b)x_3+dots+a_n x_n=0,dots,a_1 x_1+a_2 x_2+a_3 x_3+dots+(a_n+b)x_n=0), $
其中 $sum_(i=1)^n a_i != 0$. 试讨论 $a_1,a_2,dots,a_n$ 和 $b$ 满足何种关系时，

（1）方程组仅有零解；

（2）方程组有非零解. 在有非零解时，求此方程组的一个基础解系.
]

#ezexam.question(label: n => [2004 数一 20])[
设有齐次线性方程组
$ cases((1+a)x_1+x_2+dots+x_n=0,2x_1+(2+a)x_2+dots+2x_n=0,dots,n x_1+n x_2+dots+(n+a)x_n=0) quad (n>=2) $
试问 $a$ 取何值时，该方程组有非零解，并求其通解.
]

#ezexam.question(label: n => [2004 数三 13])[
设 $n$ 阶矩阵 $A$ 的伴随矩阵 $A^*!=O$，若 $xi_1,xi_2,xi_3,xi_4$ 是非齐次线性方程组 $A bold(x)=bold(b)$ 的互不相等的解，则对应的齐次线性方程组 $A bold(x)=bold(0)$ 的基础解系
#choices[不存在.][仅含一个非零解向量.][含有两个线性无关的解向量.][含有三个线性无关的解向量.]
]

#ezexam.question(label: n => [2004 数二 22])[
设有齐次线性方程组
$ cases((1+a)x_1+x_2+x_3+x_4=0,2x_1+(2+a)x_2+2x_3+2x_4=0,3x_1+3x_2+(3+a)x_3+3x_4=0,4x_1+4x_2+4x_3+(4+a)x_4=0), $
试问 $a$ 取何值时，该方程组有非零解，并求其通解.
]

#ezexam.question(label: n => [2004 数四 5])[
设 $A=(a_(i j))_(3 times 3)$ 是实正交矩阵，且 $a_(11)=1,bold(b)=(1,0,0)^"T"$，则线性方程组 $A bold(x)=bold(b)$ 的解是#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2004 数四 20])[
设线性方程组
$ cases(x_1+lambda x_2+mu x_3+x_4=0,2x_1+x_2+x_3+2x_4=0,3x_1+(2+lambda)x_2+(4+mu)x_3+4x_4=1). $
已知 $(1,-1,1,-1)^"T"$ 是该方程组的一个解，试求：

（Ⅰ）方程组的全部解，并用对应的齐次线性方程组的基础解系表示全部解；

（Ⅱ）该方程组满足 $x_2=x_3$ 的全部解.
]

#ezexam.question(label: n => [2005 数一 21、数二 23])[
已知三阶矩阵 $A$ 的第1行是 $(a,b,c)$，$a,b,c$ 不全为零，矩阵 $B=mat(1,2,3;2,4,6;3,6,k)$（$k$ 为常数），且 $A B=O$，求线性方程组 $A bold(x)=bold(0)$ 的通解.
]

#ezexam.question(label: n => [2005 数三 20、数四 20])[
已知齐次线性方程组
$ ("i")cases(x_1+2x_2+3x_3=0,2x_1+3x_2+5x_3=0,x_1+x_2+a x_3=0) $
和
$ ("ii")cases(x_1+b x_2+c x_3=0,2x_1+b^2 x_2+(c+1)x_3=0) $
同解，求 $a,b,c$ 的值.
]

#ezexam.question(label: n => [2006 数一 20、数二 22])[
已知非齐次线性方程组
$ cases(x_1+x_2+x_3+x_4=-1,4x_1+3x_2+5x_3-x_4=-1,a x_1+x_2+3x_3+b x_4=1) $
有三个线性无关的解.

（Ⅰ）证明方程组系数矩阵 $A$ 的秩 $r(A)=2$；

（Ⅱ）求 $a,b$ 的值及方程组的通解.
]

#ezexam.question(label: n => [2007 数一 21、数二 23、数三 21、数四 21])[
设线性方程组
$ cases(x_1+x_2+x_3=0,x_1+2x_2+a x_3=0,x_1+4x_2+a^2 x_3=0) quad "①" $
与方程
$ x_1+2x_2+x_3=a-1 quad "②" $
有公共解，求 $a$ 的值及所有公共解.
]

#ezexam.question(label: n => [2008 数一 21、数二 22、数三 20、数四 20])[
设 $n$ 元线性方程组 $A bold(x)=bold(b)$，其中
$ A=mat(2a,1,,,;a^2,2a,1,,;,a^2,2a,1,;,,dots.down,dots.down,dots.down;,,,a^2,2a,1;,,,,a^2,2a)_(n times n), quad bold(x)=mat(x_1;x_2; dots.v;x_n), quad bold(b)=mat(1;0; dots.v;0). $
（Ⅰ）证明行列式 $abs(A)=(n+1)a^n$；

（Ⅱ）当 $a$ 为何值时，该方程组有唯一解，并求 $x_1$；

（Ⅲ）当 $a$ 为何值时，该方程组有无穷多解，并求通解.
]

#ezexam.question(label: n => [2010 数一 20、数二 22、数三 20])[
设 $A=mat(lambda,1,1;0,lambda-1,0;1,1,lambda),bold(b)=mat(a;1;1)$. 已知线性方程组 $A bold(x)=bold(b)$ 存在2个不同的解，

（Ⅰ）求 $lambda,a$；

（Ⅱ）求方程组 $A bold(x)=bold(b)$ 的通解.
]

#ezexam.question(label: n => [2011 数一 6、数二 8])[
设 $A=(alpha_1,alpha_2,alpha_3,alpha_4)$ 是4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $(1,0,1,0)^T$ 是方程组 $A x=0$ 的一个基础解系，则 $A^* x=0$ 的基础解系可为
#choices([$alpha_1,alpha_3$.],[$alpha_1,alpha_2$.],[$alpha_1,alpha_2,alpha_3$.],[$alpha_2,alpha_3,alpha_4$.])
]

#ezexam.question(label: n => [2011 数三 6])[
设 $A$ 为 $4 times 3$ 矩阵，$eta_1,eta_2,eta_3$ 是非齐次线性方程组 $A x=beta$ 的3个线性无关的解，$k_1,k_2$ 为任意常数，则 $A x=beta$ 的通解为
#choices([$(eta_2+eta_3)/2+k_1(eta_2-eta_1)$.],[$(eta_2-eta_3)/2+k_1(eta_2-eta_1)$.],[$(eta_2+eta_3)/2+k_1(eta_2-eta_1)+k_2(eta_3-eta_1)$.],[$(eta_2-eta_3)/2+k_1(eta_2-eta_1)+k_2(eta_3-eta_1)$.])
]

#ezexam.question(label: n => [2014 数一 20、数二 22、数三 20])[
设 $A=mat(1,-2,3,-4;0,1,-1,1;1,2,0,-3)$，$E$ 为3阶单位矩阵.

（Ⅰ）求方程组 $A x=0$ 的一个基础解系；

（Ⅱ）求满足 $A B=E$ 的所有矩阵 $B$.
]

#ezexam.question(label: n => [2015 数一 5、数二 7、数三 5])[
设矩阵 $A=mat(1,1,1;1,2,a;1,4,a^2),b=mat(1;d;d^2)$，若集合 $Omega={1,2}$，则线性方程组 $A x=b$ 有无穷多解的充分必要条件为
#choices([$a in.not Omega,d in.not Omega$.], [$a in.not Omega,d in Omega$.], [$a in Omega,d in.not Omega$.], [$a in Omega,d in Omega$.])
]

#ezexam.question(label: n => [2019 数一 6])[
如图所示，有3张平面两两相交，交线相互平行，它们的方程 $a_(i 1)x+a_(i 2)y+a_(i 3)z=d_i$（$i=1,2,3$）组成的线性方程组的系数矩阵与增广矩阵分别记为 $A,bold(A)$，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({import cetz.draw: *; line((0,0),(3,0),(3.2,.5),(.2,.5),close:true); line((.4,-.5),(2.4,1.7),(2.6,2.1),(.6,-.1),close:true); line((.5,1.5),(2.5,-.7),(2.7,-.3),(.7,1.9),close:true)})
#choices([$r(A)=2,r(bold(A))=3$.],[$r(A)=2,r(bold(A))=2$.],[$r(A)=1,r(bold(A))=2$.],[$r(A)=1,r(bold(A))=1$.])
]

#ezexam.question(label: n => [2019 数一 13])[
设 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3)$ 为3阶矩阵，$bold(alpha)_1,bold(alpha)_2$ 线性无关，且 $bold(alpha)_3=-bold(alpha)_1+2bold(alpha)_2$，则线性方程组 $A bold(x)=bold(0)$ 的通解为#fillin[].
]

#ezexam.question(label: n => [2019 数二 7、数三 5])[
设 $A$ 是4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若线性方程组 $A bold(x)=bold(0)$ 的基础解系中只有2个向量，则 $r(A^*)=$（　）.
#choices([$0$.],[$1$.],[$2$.],[$3$.])
]

#ezexam.question(label: n => [2019 数三 13])[
已知矩阵 $A=mat(1,0,-1;1,1,-1;0,1,a^2-1)$，$bold(b)=(0,1,a)^T$. 若线性方程组 $A bold(x)=bold(b)$ 有无穷多个解，则 $a=$#fillin[].
]

#ezexam.question(label: n => [2020 数一 5])[
若矩阵 $A$ 经初等列变换化成 $B$，则（　）.
#choices([存在矩阵 $P$，使得 $P A=B$.],[存在矩阵 $P$，使得 $B P=A$.],[存在矩阵 $P$，使得 $P B=A$.],[方程组 $A bold(x)=bold(0)$ 与 $B bold(x)=bold(0)$ 同解.])
]

#ezexam.question(label: n => [2021 数三 6])[
设 $A=(bold(alpha)_1,bold(alpha)_2,bold(alpha)_3,bold(alpha)_4)$ 为4阶正交矩阵. 若矩阵 $B=mat(bold(alpha)_1^T;bold(alpha)_2^T;bold(alpha)_3^T)$，$bold(beta)=(1,1,1)^T$，$k$ 表示任意常数，则线性方程组 $B bold(x)=bold(beta)$ 的通解为（　）.
#choices([$bold(alpha)_2+bold(alpha)_3+bold(alpha)_4+k bold(alpha)_1$.],[$bold(alpha)_1+bold(alpha)_3+bold(alpha)_4+k bold(alpha)_2$.],[$bold(alpha)_1+bold(alpha)_2+bold(alpha)_4+k bold(alpha)_3$.],[$bold(alpha)_1+bold(alpha)_2+bold(alpha)_3+k bold(alpha)_4$.])
]

#ezexam.question(label: n => [2022 数一 6])[
设 $A,B$ 为 $n$ 阶矩阵，$E$ 为单位矩阵. 若方程组 $A bold(x)=bold(0)$ 与 $B bold(x)=bold(0)$ 同解，则（　）.
#choices([方程组 $mat(A,O;E,B)bold(y)=bold(0)$ 只有零解.],[方程组 $mat(E,A;O,A B)bold(y)=bold(0)$ 只有零解.],[方程组 $mat(A,B;O,B)bold(y)=bold(0)$ 与 $mat(B,A;O,A)bold(y)=bold(0)$ 同解.],[方程组 $mat(A B,B;O,A)bold(y)=bold(0)$ 与 $mat(B A,A;O,B)bold(y)=bold(0)$ 同解.])
]

#ezexam.question(label: n => [2022 数二 9、数三 6])[
设矩阵 $A=mat(1,1,1;1,a,a^2;1,b,b^2)$，$bold(b)=(1,2,4)^T$，则线性方程组 $A bold(x)=bold(b)$ 解的情况为（　）.
#choices([无解.],[有解.],[有无穷多解或无解.],[有唯一解或无解.])
]

#ezexam.question(label: n => [2023 数二 16、数三 15])[
已知线性方程组 $cases(a x_1+x_3=1,x_1+a x_2+x_3=0,x_1+2x_2+a x_3=0,a x_1+b x_2=2)$ 有解，其中 $a,b$ 为常数. 若 $abs(mat(a,0,1;1,a,1;1,2,a))=4$，则 $abs(mat(1,a,1;1,2,a;a,b,0))=$#fillin[].
]

#ezexam.question(label: n => [2024 数三 21])[
设矩阵 $A=mat(1,-1,0,-1;1,1,0,3;2,1,2,6)$，$B=mat(1,0,1,2;1,-1,a,a-1;2,-3,2,-2)$，向量 $bold(alpha)=mat(0;2;3)$，$bold(beta)=mat(1;0;-1)$.

（1）证明：方程组 $A bold(x)=bold(alpha)$ 的解均为方程组 $B bold(x)=bold(beta)$ 的解；

（2）若方程组 $A bold(x)=bold(alpha)$ 与方程组 $B bold(x)=bold(beta)$ 不同解，求 $a$ 的值.
]

#ezexam.question(label: n => [2025 数一 15])[
设矩阵 $A=mat(delim:"[",4,2,-3;a,3,-4;b,5,-7)$. 若方程组 $A^2 bold(x)=bold(0)$ 与 $A bold(x)=bold(0)$ 不同解，则 $a-b=$#fillin(len: 4em)[].
]
