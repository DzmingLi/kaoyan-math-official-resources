#import "../../template.typ": collection
#show: collection.with(title: "矩阵分类汇编", subject: "矩阵")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：矩阵

#ezexam.question(label: n => [1987 数一 7])[
设矩阵 $A$ 和 $B$ 满足关系式 $A B=A+2B$，其中 $A=mat(3,0,1;1,1,0;0,1,4)$，求矩阵 $B$.
#ezexam.solution(show-number: false)[
这是一个矩阵方程，对于矩阵方程应当先作恒等变形，然后再代入已知求解.
*解法一* 由已知 $A B=A+2B$，得 $(A-2E)B=A$.
$ A-2E&=mat(3,0,1;1,1,0;0,1,4)-2mat(1,0,0;0,1,0;0,0,1) \
&=mat(1,0,1;1,-1,0;0,1,2). $
且 $|A-2E|=mat(delim: "|",1,0,1;1,-1,0;0,1,2)=-1!=0$，故 $A-2E$ 可逆，所以
$ B&=(A-2E)^(-1)A=mat(2,-1,-1;2,-2,-1;-1,1,1)mat(3,0,1;1,1,0;0,1,4) \
&=mat(5,-2,-2;4,-3,-2;-2,2,3). $
*解法二* 可用初等行变换，由 $B=(A-2E)^(-1)A$ 直接求出 $B$，方法如下：
$ (A-2E dots.v A)&=mat(augment: #(vline: 3),1,0,1,3,0,1;1,-1,0,1,1,0;0,1,2,0,1,4) \
&arrow.r mat(augment: #(vline: 3),1,0,1,3,0,1;0,-1,-1,-2,1,-1;0,1,2,0,1,4) \
&arrow.r mat(augment: #(vline: 3),1,0,1,3,0,1;0,1,1,2,-1,1;0,0,1,-2,2,3) \
&arrow.r mat(augment: #(vline: 3),1,0,0,5,-2,-2;0,1,0,4,-3,-2;0,0,1,-2,2,3)=(E dots.v B). $
]
]

#ezexam.question(label: n => [1987 数三 1（4）])[
设 $D$ 是矩阵 $A$ 的 $r$ 阶非零子式且含 $D$ 的一切 $r+1$ 阶子式均为0，则矩阵 $A$ 的一切 $r+1$ 阶子式均为0.（　）
#ezexam.solution(show-number: false)[
由题设秩 $r(A)=r$，故矩阵 $A$ 的一切 $r+1$ 阶子式均为0. 正确.
]
]

#ezexam.question(label: n => [1987 数三 11、数四 11])[
设矩阵 $A=mat(4,2,3;1,1,0;-1,2,3)$，且 $A B=A+2B$，求矩阵 $B$.
#ezexam.solution(show-number: false)[
由 $A B=A+2B$，得 $(A-2E)B=A$. 由 $A=mat(4,2,3;1,1,0;-1,2,3)$，得
$ A-2E=mat(2,2,3;1,-1,0;-1,2,1). $
因为 $abs(A-2E)!=0$，所以 $A-2E$ 可逆，且由初等变换可求得其逆为
$ (A-2E)^(-1)=mat(1,-4,-3;1,-5,-3;-1,6,4). $
故
$ B=(A-2E)^(-1)A=mat(1,-4,-3;1,-5,-3;-1,6,4)mat(4,2,3;1,1,0;-1,2,3)=mat(3,-8,-6;2,-9,-6;-2,12,9). $

注　对矩阵方程，应先化简，再计算.
]
]

#ezexam.question(label: n => [1987 数四 1（4）])[
设 $A$ 为 $n$ 阶方阵，$k$ 为常数，则 $abs(k A)=k abs(A)$.（　）
#ezexam.solution(show-number: false)[
解　$ abs(k A)=mat(delim: "|", k a_(11),dots,k a_(1 n);dots,dots,dots;k a_(n 1),dots,k a_(n n))=k^n abs(A), $
故原题设错. 注　$abs(k A)=k^n abs(A)$，这个公式常被用到，也是易出错的地方.
]
]

#ezexam.question(label: n => [1988 数一 9])[
已知 $A P=P B$，其中 $B=mat(1,0,0;0,0,0;0,0,-1),P=mat(1,0,0;2,-1,0;2,1,1)$，求 $A,A^5$.
#ezexam.solution(show-number: false)[
由 $|P|=-1!=0$，可知 $P$ 可逆，求出
$ P^(-1)=mat(1,0,0;2,-1,0;-4,1,1). $
又由 $A P=P B$，可得
$ A&=P B P^(-1) \
&=mat(1,0,0;2,-1,0;2,1,1)mat(1,0,0;0,0,0;0,0,-1)mat(1,0,0;2,-1,0;-4,1,1) \
&=mat(1,0,0;2,0,0;6,-1,-1). $
又因为
$ A^5&=(P B P^(-1))^5 \
&=(P B P^(-1))(P B P^(-1))(P B P^(-1))(P B P^(-1))(P B P^(-1)) \
&=P B(P^(-1)P)B(P^(-1)P)B(P^(-1)P)B(P^(-1)P)B P^(-1) \
&=P B^5 P^(-1). $
而 $B$ 是对角矩阵，易知 $B^5=B$. 故
$ A^5=P B P^(-1)=A=mat(1,0,0;2,0,0;6,-1,-1). $
注：本题实质上是相似矩阵问题，利用相似矩阵求高次幂是一种重要的方法.
]
]

#ezexam.question(label: n => [1988 数一 10])[
已知矩阵 $A=mat(2,0,0;0,0,1;0,1,x)$ 与 $B=mat(2,0,0;0,y,0;0,0,-1)$ 相似.

（1）求 $x$ 与 $y$.

（2）求一个满足 $P^(-1)A P=B$ 的可逆阵 $P$.
#ezexam.solution(show-number: false)[
（1）因为 $A tilde B$，故 $|lambda E-A|=|lambda E-B|$ 对所有 $lambda$ 成立，即
$ mat(delim:"|",lambda-2,0,0;0,lambda,-1;0,-1,lambda-x)=mat(delim:"|",lambda-2,0,0;0,lambda-y,0;0,0,lambda+1), $
$ (lambda-2)[lambda(lambda-x)-1]=(lambda-2)(lambda-y)(lambda+1). $
可得 $x=0,y=1$.
（2）因为 $B$ 是对角矩阵，故知 $A$ 的特征值是 $lambda_1=2,lambda_2=1,lambda_3=-1$. 解方程组 $(lambda_i E-A)x=0$，得其相应的特征向量为 $alpha_1=(1,0,0)^T,alpha_2=(0,1,1)^T,alpha_3=(0,1,-1)^T$. 那么令
$ P=(alpha_1,alpha_2,alpha_3)=mat(1,0,0;0,1,1;0,1,-1), $
有 $P^(-1)A P=B$. 注：相似矩阵有相同的特征多项式.
]
]

#ezexam.question(label: n => [1988 数三 1（4）、数四 1（4）])[
若 $A$ 与 $B$ 均为 $n$ 阶非零方阵且 $A B=O$，则秩 $r(A)<n$.（　）
#ezexam.solution(show-number: false)[
可用反证法. 若秩 $r(A)=n$，即 $A$ 可逆，则 $A^(-1)A B=A^(-1)O$，即 $B=O$，与题设矛盾，所以必有 $r(A)<n$. 或由 $A B=O$，得 $B$ 的列向量是齐次方程组 $A x=0$ 的解. 由于 $B!=0$，则 $A x=0$ 有非零解，从而 $r(A)<n$. 故原命题正确.
]
]

#ezexam.question(label: n => [1988 数三 2（3）、数四 2（3）])[
设 $A=mat(0,0,0,1;0,0,1,0;0,1,0,0;1,0,0,0)$，则 $A^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
对增广矩阵作初等行变换，有
$ (A,E)&=mat(augment: #(vline:4),0,0,0,1,1,0,0,0;0,0,1,0,0,1,0,0;0,1,0,0,0,0,1,0;1,0,0,0,0,0,0,1) \
&tilde mat(augment: #(vline:4),1,0,0,0,0,0,0,1;0,1,0,0,0,0,1,0;0,0,1,0,0,1,0,0;0,0,0,1,1,0,0,0). $
所以 $A^(-1)=mat(0,0,0,1;0,0,1,0;0,1,0,0;1,0,0,0)$. 注：可用初等变换或分块矩阵求逆的方法. 若利用分块矩阵的公式
$ mat(O,A;B,O)^(-1)=mat(O,B^(-1);A^(-1),O), $
也可得到上述结果.
]
]

#ezexam.question(label: n => [1988 数三 11])[
设3阶方阵 $A$ 的伴随矩阵为 $A^*$，且 $abs(A)=1/2$，求 $abs((3A)^(-1)-2A^*)$.
#ezexam.solution(show-number: false)[
$A A^*=A^* A=|A|E$，所以 $A^*=|A|A^(-1)=frac(1,2)A^(-1)$. 于是
$ |(3A)^(-1)-2A^*|&=|frac(1,3)A^(-1)-2 dot frac(1,2)A^(-1)| \
&=|-frac(2,3)A^(-1)|=(-frac(2,3))^3|A^(-1)| \
&=-frac(8,27)times 2=-frac(16,27). $
注：涉及到 $A^*$ 的问题，首先应联想到关系式 $A A^*=A^* A=|A|E$.
]
]

#ezexam.question(label: n => [1988 数四 10])[
设 $n$ 阶方阵 $A$ 满足矩阵方程 $A^2-3A-2E=0$（$A$ 是给定的，$E$ 是 $n$ 阶单位阵），求证 $A$ 可逆，并求其逆.
#ezexam.solution(show-number: false)[
已知矩阵等式，要证 $A$ 可逆，可设法把已知等式改写为 $A B=E$ 的形式，则 $A$ 可逆，且 $A^(-1)=B$. 由 $A^2-3A-2E=O$，得 $A(A-3E)=2E$，即
$ A(frac(1,2)(A-3E))=E. $
所以 $A$ 可逆，且 $A^(-1)=frac(1,2)(A-3E)$. 注：矩阵可逆的证明，可根据定义. 只要能构造出另一个矩阵 $B$，使 $A B=E$，则 $A^(-1)=B$.
]
]

#ezexam.question(label: n => [1989 数一 1（5）])[
设矩阵 $A=mat(3,0,0;1,4,0;0,0,3),E=mat(1,0,0;0,1,0;0,0,1)$，则矩阵 $(A-2E)^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$ A-2E=mat(1,0,0;1,2,0;0,0,1). $
解法一：对增广矩阵作初等行变换：
$ mat(augment:#(vline:3),1,0,0,1,0,0;1,2,0,0,1,0;0,0,1,0,0,1) \
arrow.r mat(augment:#(vline:3),1,0,0,1,0,0;0,2,0,-1,1,0;0,0,1,0,0,1) \
arrow.r mat(augment:#(vline:3),1,0,0,1,0,0;0,1,0,-1/2,1/2,0;0,0,1,0,0,1). $
所以
$ (A-2E)^(-1)=mat(1,0,0;-1/2,1/2,0;0,0,1). $
解法二：将 $A-2E$ 看成分块对角矩阵，其中 $B=mat(1,0;1,2)$，则
$ B^(-1)=frac(1,2)mat(2,0;-1,1). $
于是仍得上述逆矩阵. 注：二阶可逆矩阵的逆可由 $B^(-1)=B^* /|B|$ 求得，其中
$ mat(a,b;c,d)^*=mat(d,-b;-c,a). $
]
]

#ezexam.question(label: n => [1989 数三 2（3）、数四 2（3）])[
设 $A$ 为 $n$ 阶方阵且 $abs(A)=0$，则（　）.
#choices([$A$ 中必有两行（列）的元素对应成比例.],[$A$ 中任意一行（列）向量是其余各行（列）向量的线性组合.],[$A$ 中必有一行（列）向量是其余各行（列）向量的线性组合.],[$A$ 中至少有一行（列）的元素全为0.])
#ezexam.solution(show-number: false)[
$n$ 阶行列式为零，则其列向量（或行向量）线性相关，至少有一个向量可由其余向量线性表示，故选 C. A、B、D 都是充分条件，而不是必要条件. 注：$|A|=0$ 与行向量（列向量）线性相关等价；$|A|!=0$ 与行向量（列向量）线性无关等价. 例如矩阵
$ mat(1,1,2;1,1,3;1,1,4) $
的第三列不能由其余两列线性表示，可排除 B. A、D 显然不对，反例很多.
]
]

#ezexam.question(label: n => [1989 数三 2（4）])[
设 $A$ 和 $B$ 均为 $n times n$ 矩阵，则必有（　）.
#choices([$abs(A+B)=abs(A)+abs(B)$],[$A B=B A$],[$abs(A B)=abs(B A)$],[$(A+B)^(-1)=A^(-1)+B^(-1)$])
#ezexam.solution(show-number: false)[
由行列式的乘法公式，
$ |A B|=|A| |B|=|B| |A|=|B A|. $
所以选 C. A、B、D 都容易举出反例说明不成立. 注：本题考查行列式、矩阵运算与代数运算的差异.
]
]

#ezexam.question(label: n => [1989 数三 7、数四 6])[
已知 $X=A X+B$，其中
$ A=mat(0,1,0;-1,1,1;-1,0,-1),quad B=mat(1,-1;2,0;5,-3), $
求矩阵 $X$.
#ezexam.solution(show-number: false)[
解法一：由 $X=A X+B$ 得 $(E-A)X=B$，而
$ E-A=mat(1,-1,0;1,0,-1;1,0,2) $
的行列式不为零，所以
$ X&=(E-A)^(-1)B \
&=mat(0,2/3,1/3;-1,2/3,1/3;0,-1/3,1/3)mat(1,-1;2,0;5,-3) \
&=mat(3,-1;2,0;1,-1). $
解法二：对增广矩阵 $((E-A),B)$ 作初等行变换，将左侧化为单位矩阵，右侧即为 $X$：
$ mat(augment:#(vline:3),1,-1,0,1,-1;1,0,-1,2,0;1,0,2,5,-3) arrow.r mat(augment:#(vline:3),1,0,0,3,-1;0,1,0,2,0;0,0,1,1,-1). $
故 $X=mat(3,-1;2,0;1,-1)$. 注：第二种解法省去一次矩阵乘法，计算简便且可减少出错. 对 $A X=B$，将 $(A,B)$ 作初等行变换为 $(E,A^(-1)B)$；对 $X A=B$，将 $mat(A;B)$ 作初等列变换为 $mat(E;B A^(-1))$.
]
]

#ezexam.question(label: n => [1990 数一 7])[
设四阶矩阵
$ B=mat(1,-1,0,0;0,1,-1,0;0,0,1,-1;0,0,0,1),quad C=mat(2,1,3,4;0,2,1,3;0,0,2,1;0,0,0,2) $
且矩阵 $A$ 满足关系式 $A(E-C^(-1)B)^T C^T=E$，其中 $E$ 为四阶单位矩阵，$C^(-1)$ 表示 $C$ 的逆矩阵，$C^T$ 表示 $C$ 的转置矩阵. 将上述关系式化简并求矩阵 $A$.
#ezexam.solution(show-number: false)[
由 $(A B)^T=B^T A^T$，得
$ A(E-C^(-1)B)^T C^T=A[C(E-C^(-1)B)]^T=A(C-B)^T. $
因此 $A(C-B)^T=E$，即 $A=[(C-B)^(-1)]^T$.
$ C-B=mat(1,2,3,4;0,1,2,3;0,0,1,2;0,0,0,1), $
$ (C-B)^(-1)=mat(1,-2,1,0;0,1,-2,1;0,0,1,-2;0,0,0,1), $
故
$ A=mat(1,0,0,0;-2,1,0,0;1,-2,1,0;0,1,-2,1). $
注：本题的难点在于化简矩阵方程时正确运用矩阵运算法则和技巧；这里用到了 $(A B)^T=B^T A^T$.
]
]

#ezexam.question(label: n => [1990 数三 7])[
已知对于 $n$ 阶方阵 $A$，存在自然数 $k$，使得 $A^k=O$，试证明矩阵 $E-A$ 可逆并写出其逆矩阵的表达式（$E$ 为 $n$ 阶单位阵）.
#ezexam.solution(show-number: false)[
因为 $A$ 与 $E$ 可交换，有
$ E-A^k=(E-A)(E+A+dots+A^(k-1)). $
由 $A^k=O$，得 $(E-A)(E+A+dots+A^(k-1))=E$，所以 $E-A$ 可逆，且
$ (E-A)^(-1)=E+A+dots+A^(k-1). $
注：这里使用了逆矩阵的定义. 也可由特征值证明：$A^k=O$ 意味着 $A$ 的特征值全为 $0$，因而 $E-A$ 的特征值全为 $1$，故可逆.
]
]

#ezexam.question(label: n => [1990 数四 2（4）])[
设 $A$ 是 $n$ 阶可逆矩阵，$A^*$ 是 $A$ 的伴随矩阵，则（　）.
#choices([$abs(A^*)=abs(A)^(n-1)$],[$abs(A^*)=abs(A)$],[$abs(A^*)=abs(A)^n$],[$abs(A^*)=abs(A^(-1))$])
#ezexam.solution(show-number: false)[
涉及伴随矩阵 $A^*$，首先想到公式 $A A^*=A^* A=|A|E$. 由于 $A$ 可逆，所以
$ A^*=|A|A^(-1), quad |A^*|=|\,|A|A^(-1)\,|=|A|^n |A^(-1)|=|A|^(n-1). $
故选 A.
]
]

#ezexam.question(label: n => [1991 数一 1（5）、数二 1（5）])[
设4阶方阵 $A=mat(5,2,0,0;2,1,0,0;0,0,1,-2;0,0,1,1)$，则 $A$ 的逆阵 $A^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
按两个二阶对角块分别求逆，得
$ A^(-1)=mat(1,-2,0,0;-2,5,0,0;0,0,1/3,2/3;0,0,-1/3,1/3). $
]
]

#ezexam.question(label: n => [1991 数一 2（5）、数二 2（5）])[
设 $n$ 阶方阵 $A$、$B$、$C$ 满足关系式 $A B C=E$，其中 $E$ 是 $n$ 阶单位阵，则必有
#choices([$A C B=E$.],[$C B A=E$.],[$B A C=E$.],[$B C A=E$.])
#ezexam.solution(show-number: false)[
*D.* 由 $A B C=E$ 知 $A$ 可逆，且 $B C=A^(-1)$，故 $B C A=E$.
]
]

#ezexam.question(label: n => [1991 数五 2（3）])[
设 $A,B$ 为 $n$ 阶方阵，满足等式 $A B=0$，则必有
#choices([$A=0$ 或 $B=0$.],[$A+B=0$.],[$abs(A)=0$ 或 $abs(B)=0$.],[$abs(A)+abs(B)=0$.])
#ezexam.solution(show-number: false)[
*C.* 由 $det(A B)=det A dot det B=0$，知两行列式中至少有一个为0. 矩阵本身不一定为零矩阵.
]
]

#ezexam.question(label: n => [1991 数五 10])[
设 $n$ 阶矩阵 $A$ 和 $B$ 满足条件 $A+B=A B$.

（1）证明 $A-E$ 为可逆矩阵，其中 $E$ 是 $n$ 阶单位矩阵；

（2）已知 $B=mat(1,-3,0;2,1,0;0,0,2)$，求矩阵 $A$.
#ezexam.solution(show-number: false)[
（1）由 $A+B=A B$，得 $(A-E)(B-E)=A B-A-B+E=E$，故 $A-E$ 可逆，其逆矩阵为 $B-E$.

（2）由上式 $A=E+(B-E)^(-1)$. 计算得
$ B-E=mat(0,-3,0;2,0,0;0,0,1), quad (B-E)^(-1)=mat(0,1/2,0;-1/3,0,0;0,0,1), $
所以 $A=mat(1,1/2,0;-1/3,1,0;0,0,2)$.
]
]

#ezexam.question(label: n => [1991 数四 1（4）])[
设 $A$ 和 $B$ 为可逆矩阵，$X=mat(0,A;B,0)$ 为分块矩阵，则 $X^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
按分块矩阵乘法验证可得 $X^(-1)=mat(0,B^(-1);A^(-1),0)$.
]
]

#ezexam.question(label: n => [1991 数四 2（3）])[
设 $A$ 为 $n$ 阶可逆矩阵，$lambda$ 是 $A$ 的一个特征根，则 $A$ 的伴随矩阵 $A^*$ 的特征根之一是
#choices([$lambda^(-1) abs(A)^n$.],[$lambda^(-1) abs(A)$.],[$lambda abs(A)$.],[$lambda abs(A)^n$.])
#ezexam.solution(show-number: false)[
*B.* 由 $A^*=det(A)A^(-1)$，若 $A v=lambda v$，则 $A^*v=(det(A)/lambda)v$. 这里 $abs(A)$ 表示行列式.
]
]

#ezexam.question(label: n => [1992 数一 1（5）])[
设 $A=mat(a_1 b_1,a_1 b_2,dots,a_1 b_n;a_2 b_1,a_2 b_2,dots,a_2 b_n;dots.v,dots.v,,dots.v;a_n b_1,a_n b_2,dots,a_n b_n)$，其中 $a_i!=0,b_i!=0 (i=1,2,dots,n)$. 则矩阵 $A$ 的秩 $r(A)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
注意到矩阵 $A$ 中任意两行都成比例，第 $i$ 行与第 $j$ 行之比为 $a_i/a_j$，因此 $A$ 中二阶子式全为零. 又因 $a_i!=0,b_i!=0$，$a_i b_i!=0$，故有一阶子式非零，所以 $r(A)=1$. 注：$A=mat(a_1;a_2;dots.v;a_n)(b_1,b_2,dots,b_n)$.
]
]

#ezexam.question(label: n => [1992 数三 1（4）])[
设 $A$ 为 $m$ 阶方阵，$B$ 为 $n$ 阶方阵，且 $abs(A)=a,abs(B)=b,C=mat(O,A;B,O)$，则 $abs(C)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
解法一：将 $C$ 中 $B$ 所在的 $n$ 列记为 $beta_1,dots,beta_n$，$A$ 所在的 $m$ 列记为 $alpha_1,dots,alpha_m$，则
$ C=(beta_1,dots,beta_n,alpha_1,dots,alpha_m). $
交换两列共 $m n$ 次，可将其化为分块对角矩阵 $mat(A,O;O,B)$，其行列式为 $|A||B|=a b$. 所以
$ |C|=(-1)^(m n)a b. $
解法二：$C$ 的 $n$ 阶子式 $|B|$ 的代数余子式为
$ (-1)^((m+1)+(m+2)+dots+(m+n)+1+2+dots+n)|A|=(-1)^(m n)|A|. $
由拉普拉斯展开定理，得 $|C|=|B|(-1)^(m n)|A|=(-1)^(m n)a b$. 注：解法一利用交换两列行列式变号，解法二利用拉普拉斯展开定理.
]
]

#ezexam.question(label: n => [1992 数三 9])[
设矩阵 $A$ 与 $B$ 相似，其中
$ A=mat(-2,0,0;2,x,2;3,1,1),quad B=mat(-1,0,0;0,2,0;0,0,y). $
（1）求 $x$ 和 $y$ 的值；

（2）求可逆矩阵 $P$，使得 $P^(-1)A P=B$.
#ezexam.solution(show-number: false)[
分析：相似矩阵具有相同的特征多项式.
（1）由 $A~B$，得
$ (lambda+2)[lambda^2-(x+1)lambda+(x-2)]=(lambda+1)(lambda-2)(lambda-y). $
令 $lambda=0$，得 $y=x-2$；令 $lambda=1$，得 $y=-2$，所以 $x=0$.
（2）此时特征值为 $lambda_1=-1,lambda_2=2,lambda_3=-2$. 对 $lambda_1=-1$，将 $lambda_1 E-A$ 化为阶梯形：
$ mat(1,0,0;-2,-1,-2;-3,-1,-2) arrow.r mat(1,0,0;0,1,2;0,0,0), $
得特征向量 $xi_1=(0,2,-1)^T$. 对 $lambda_2=2$：
$ mat(4,0,0;-2,2,-2;-3,-1,1) arrow.r mat(1,0,0;0,1,-1;0,0,0), $
得 $xi_2=(0,1,1)^T$. 对 $lambda_3=-2$：
$ mat(0,0,0;-2,-2,-2;-3,-1,-3) arrow.r mat(1,1,1;0,1,0;0,0,0), $
得 $xi_3=(1,0,-1)^T$. 所以可逆矩阵
$ P=(xi_1,xi_2,xi_3)=mat(0,0,1;2,1,0;-1,1,-1) $
满足 $P^(-1)A P=B$. 注：相似矩阵具有相同的特征多项式、特征值.
]
]

#ezexam.question(label: n => [1992 数三 10])[
已知三阶矩阵 $B!=O$，且 $B$ 的每一个向量都是以下方程组的解：
$ cases(x_1+2x_2-2x_3=0,2x_1-x_2+lambda x_3=0,3x_1+x_2-x_3=0) $
（1）求 $lambda$ 的值；

（2）证明 $abs(B)=0$.
#ezexam.solution(show-number: false)[
（1）因 $B!=O$，其中至少有一个非零列向量. 依题设，方程组有非零解，所以
$ |A|=mat(delim:"|",1,2,-2;2,-1,lambda;3,1,-1)=0. $
由此得 $lambda=1$.
（2）$B$ 的每个列向量都是原方程组的解，故 $A B=O$. 假设 $|B|!=0$，则 $B$ 可逆，两边右乘 $B^(-1)$，得 $A=O$，矛盾. 所以 $|B|=0$. 注：证明矩阵不可逆常用反证法. 要熟悉 $A B=O$ 当且仅当 $B$ 的列向量均为 $A x=0$ 的解，并意识到 $r(A)+r(B)<=n$.
]
]

#ezexam.question(label: n => [1992 数四 2（3）])[
设 $A,B,A+B,A^(-1)+B^(-1)$ 均为 $n$ 阶可逆矩阵，则 $(A^(-1)+B^(-1))^(-1)$ 等于（　）.
#choices([$A^(-1)+B^(-1)$],[$A+B$],[$A(A+B)^(-1)B$],[$(A+B)^(-1)$])
#ezexam.solution(show-number: false)[
采用排除法. $A,B$ 为两项明显干扰项，一般 $(A^(-1)+B^(-1))^(-1)$ 不等于 $A^(-1)+B^(-1)$ 或 $A+B$；不能把乘积的逆矩阵公式误用于和. 直接计算 C 项的逆矩阵，
$ [A(A+B)^(-1)B]^(-1)=B^(-1)(A+B)A^(-1)=A^(-1)+B^(-1). $
D 项也不成立，所以选 C. 注：一般 $(A^(-1)+B^(-1))^(-1)!=A+B$；不要将乘积与和的性质相混淆. $(A B)^(-1)=B^(-1)A^(-1)$.
]
]

#ezexam.question(label: n => [1992 数四 10])[
设矩阵 $A=mat(1,0,1;0,2,0;1,0,1)$，矩阵 $X$ 满足 $A X+E=A^2+X$，其中 $E$ 为三阶单位矩阵，试求出矩阵 $X$.
#ezexam.solution(show-number: false)[
由 $A X+E=A^2+X$ 得
$ (A-E)X=A^2-E=(A-E)(A+E). $
因为 $A-E=mat(0,0,1;0,1,0;1,0,0)$ 可逆，所以
$ X=(A-E)^(-1)(A-E)(A+E)=A+E=mat(2,0,1;0,3,0;1,0,2). $
注：利用 $A^2-E=(A-E)(A+E)$，再说明 $A-E$ 可逆；也可直接计算 $X=(A-E)^(-1)(A^2-E)$.
]
]

#ezexam.question(label: n => [1993 数一 2（5）、数二 2（5）])[
已知 $Q=mat(1,2,3;2,4,t;3,6,9)$，$P$ 为三阶非零矩阵，且满足 $P Q=0$，则（　）.
#choices[$t=6$ 时 $P$ 的秩必为1][$t=6$ 时 $P$ 的秩必为2][$t≠6$ 时 $P$ 的秩必为1][$t≠6$ 时 $P$ 的秩必为2]
#ezexam.solution(show-number: false)[
C.$t≠6$ 时 $op("rank")Q=2$，由 $P Q=0$ 得 $op("rank")P<=1$，又 $P≠0$，所以秩为1.
]
]

#ezexam.question(label: n => [1993 数四 1（4）、数五 1（4）])[
设4阶方阵 $A$ 的秩为2，则其伴随矩阵 $A^*$ 的秩为 #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$A$ 的所有三阶子式均为零，所以 $A^*=0$，秩为0.
]
]

#ezexam.question(label: n => [1993 数五 8])[
已知三阶矩阵 $A$ 的逆矩阵为
$ A^(-1)=mat(1,1,1;1,2,1;1,1,3), $
试求伴随矩阵 $A^*$ 的逆矩阵.
#ezexam.solution(show-number: false)[
由 $A^*=det(A)A^(-1)$，有 $(A^*)^(-1)=det(A^(-1))A$. 计算得
$ det(A^(-1))=2, quad A=mat(5/2,-1,-1/2;-1,1,0;-1/2,0,1/2). $
因此
$ (A^*)^(-1)=mat(5,-2,-1;-2,2,0;-1,0,1). $
]
]

#ezexam.question(label: n => [1994 数一 1（5）、数二 1（5）])[
已知 $alpha=(1,2,3)$，$beta=(1,1/2,1/3)$. 设 $A=alpha^T beta$，其中 $alpha^T$ 为 $alpha$ 的转置，则 $A^n=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $beta alpha^T=3$，得 $A^n=3^(n-1)A=3^(n-1)mat(1,1/2,1/3;2,1,2/3;3,3/2,1)$.
]
]

#ezexam.question(label: n => [1994 数一 9、数二 9])[
设 $A$ 为 $n$ 阶非零方阵，$A^*$ 是 $A$ 的伴随矩阵，$A^T$ 是 $A$ 的转置矩阵. 当 $A^*=A^T$ 时，证明 $det A≠0$.
#ezexam.solution(show-number: false)[
由 $A A^*=det(A)I$ 得 $A A^T=det(A)I$. 若 $det A=0$，则 $A A^T=0$，其各对角元为 $A$ 的相应行元素的平方和，因此各行均为零，矛盾于 $A≠0$. 故 $det A≠0$. 由 $P(overline(A) overline(B))=1-P(A)-P(B)+P(A B)$，得 $P(B)=1-p$.
]
]

#ezexam.question(label: n => [1994 数二 8（2）])[
设四元线性齐次方程组（Ⅰ）为 $cases(x_1+x_2=0,x_2-x_4=0)$，又已知线性齐次方程组（Ⅱ）的通解为 $k_1(0,1,1,0)+k_2(-1,2,2,1)$.
#ezexam.solution(show-number: false)[

]
]

#ezexam.question(label: n => [1994 数四 1（4）、数五 1（4）])[
设 $A=mat(0,a_1,0,dots,0;0,0,a_2,dots,0;dots,dots,dots,dots,dots;0,0,0,dots,a_(n-1);a_n,0,0,dots,0)$，其中 $a_i≠0$，$i=1,2,dots,n$，则 $A^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
直接验证矩阵乘积为单位矩阵，得
$ A^(-1)=mat(0,0,dots,0,1/a_n;1/a_1,0,dots,0,0;0,1/a_2,dots,0,0;dots,dots,dots,dots,dots;0,0,dots,1/a_(n-1),0). $
]
]

#ezexam.question(label: n => [1994 数五 2（3）])[
设 $A,B$ 都是 $n$ 阶非零矩阵，且 $A B=0$，则 $A$ 和 $B$ 的秩（　）.
#choices[必有一个等于零][都小于 $n$][一个小于 $n$，一个等于 $n$][都等于 $n$]
#ezexam.solution(show-number: false)[
B. 若其中之一可逆，等式即推出另一矩阵为零，矛盾. 故均不可逆，秩均小于 $n$.
]
]

#ezexam.question(label: n => [1994 数四 2（3）])[
设 $A$ 是 $m times n$ 矩阵，$C$ 是 $n$ 阶可逆矩阵，矩阵 $A$ 的秩为 $r$，矩阵 $B=A C$ 的秩为 $r_1$，则（　）.
#choices[$r>r_1$][$r<r_1$][$r=r_1$][$r$ 与 $r_1$ 的关系依 $C$ 而定]
#ezexam.solution(show-number: false)[
C. 矩阵右乘可逆矩阵不改变秩.
]
]

#ezexam.question(label: n => [1995 数MBA 8])[
设三维列向量 $alpha=(1,0,-1)^T$，三阶方阵 $A=3I-alpha alpha^T$，其中 $I$ 为三阶单位矩阵.

（1）求矩阵 $A$；

（2）$A$ 是否可逆？若可逆，求 $A^(-1)$.
#ezexam.solution(show-number: false)[
（1）直接计算得 $A=mat(2,0,1;0,3,0;1,0,2)$.

（2）$det A=9!=0$，所以可逆. 由初等行变换或伴随矩阵法，得 $A^(-1)=mat(2/3,0,-1/3;0,1/3,0;-1/3,0,2/3)$.
]
]

#ezexam.question(label: n => [1995 数一 1（5）、数二 1（5）])[
设三阶方阵 $A,B$ 满足 $A^(-1)B A=6A+B A$，且 $A=mat(1/3,0,0;0,1/4,0;0,0,1/7)$，则 $B=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
右乘 $A^(-1)$ 后得 $(A^(-1)-I)B=6I$，所以 $B=6(A^(-1)-I)^(-1)=mat(3,0,0;0,2,0;0,0,1)$.
]
]

#ezexam.question(label: n => [1995 数一 2（5）、数二 2（5）])[
设 $A=mat(a_11,a_12,a_13;a_21,a_22,a_23;a_31,a_32,a_33)$，$B=mat(a_21,a_22,a_23;a_11,a_12,a_13;a_31+a_11,a_32+a_12,a_33+a_13)$，$P_1=mat(0,1,0;1,0,0;0,0,1)$，$P_2=mat(1,0,0;0,1,0;1,0,1)$，则必有（　）.
#choices[$A P_1 P_2=B$][$A P_2 P_1=B$][$P_1 P_2 A=B$][$P_2 P_1 A=B$]
#ezexam.solution(show-number: false)[
C. 先左乘 $P_2$，把第一行加到第三行；再左乘 $P_1$，交换第一、二行，即得到 $B$.
]
]

#ezexam.question(label: n => [1995 数四 1（4）、数五 1（4）])[
设 $A=mat(1,0,0;2,2,0;3,4,5)$，$A^*$ 是 $A$ 的伴随矩阵，则 $(A^*)^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
由 $det A=10$、$A A^*=10I$，得 $(A^*)^(-1)=A/10=mat(1/10,0,0;1/5,1/5,0;3/10,2/5,1/2)$.
]
]

#ezexam.question(label: n => [1995 数五 2（3）])[
设 $n$ 维行向量 $alpha=(1/2,0,dots,0,1/2)$，$A=I-alpha^T alpha$，$B=I+2alpha^T alpha$，其中 $I$ 为 $n$ 阶单位矩阵，则 $A B=$（　）.
#choices[0][$-I$][$I$][$I+alpha^T alpha$]
#ezexam.solution(show-number: false)[
C. 记 $M=alpha^T alpha$，则 $M^2=alpha^T(alpha alpha^T)alpha=M/2$，故 $A B=(I-M)(I+2M)=I$.
]
]

#ezexam.question(label: n => [1995 数五 10])[
已知三阶矩阵 $A$ 满足 $A alpha_i=i alpha_i$（$i=1,2,3$），其中 $alpha_1=(1,2,2)^T$，$alpha_2=(2,-2,1)^T$，$alpha_3=(-2,-1,2)^T$. 求 $A$.
#ezexam.solution(show-number: false)[
令 $P=(alpha_1,alpha_2,alpha_3)$，则 $A P=P op("diag")(1,2,3)$. 三个向量两两正交，模长均为3，所以 $P^(-1)=P^T/9$，由此
$ A=1/9 P op("diag")(1,2,3)P^T=mat(7/3,0,-2/3;0,5/3,-2/3;-2/3,-2/3,2). $
]
]

#ezexam.question(label: n => [1996 数一 1（5）])[
设 $A$ 是 $4 times 3$ 矩阵，且秩 $r(A)=2$，而 $B=mat(1,0,2;0,2,0;-1,0,3)$，则 $r(A B)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
因为 $det B=10≠0$，右乘可逆矩阵不改变秩，所以 $r(A B)=2$.
]
]

#ezexam.question(label: n => [1996 数一 8])[
设 $A=I-xi xi^T$，其中 $I$ 是 $n$ 阶单位矩阵，$xi$ 是 $n$ 维非零列向量，$xi^T$ 是其转置. 证明：

（1）$A^2=A$ 的充要条件是 $xi^T xi=1$；

（2）当 $xi^T xi=1$ 时，$A$ 是不可逆矩阵.
#ezexam.solution(show-number: false)[
（1）$A^2-A=(xi^T xi-1)xi xi^T$. 因为 $xi≠0$，故 $xi xi^T≠0$，所以 $A^2=A$ 等价于 $xi^T xi=1$.

（2）此时 $A xi=xi-xi(xi^T xi)=0$，且 $xi≠0$，所以 $A$ 不可逆.
]
]

#ezexam.question(label: n => [1996 数四 2（3）、数五 2（3）])[
设 $n$ 阶矩阵 $A$ 非奇异（$n>=2$），$A^*$ 为伴随矩阵，则（　）.
#choices[$(A^*)^*=(det A)^(n-1)A$][$(A^*)^*=(det A)^(n+1)A$][$(A^*)^*=(det A)^(n-2)A$][$(A^*)^*=(det A)^(n+2)A$]
#ezexam.solution(show-number: false)[
C. 利用 $A^*=(det A)A^(-1)$，有 $det(A^*)=(det A)^(n-1)$、$(A^*)^(-1)=A/(det A)$，两式相乘即得.
]
]

#ezexam.question(label: n => [1997 数一 1（4）])[
设 $A=mat(1,2,-2;4,t,3;3,-1,1)$，$B$ 为三阶非零矩阵，且 $A B=0$，则 $t=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
因为 $B≠0$，$A$ 必须奇异.$det A=7t+21=0$，故 $t=-3$.
]
]

#ezexam.question(label: n => [1997 数一 8])[
设 $A$ 是 $n$ 阶可逆方阵，将 $A$ 的第 $i$ 行和第 $j$ 行对换后得到的矩阵记为 $B$.

（1）证明 $B$ 可逆；

（2）求 $A B^(-1)$.
#ezexam.solution(show-number: false)[
（1）$det B=-det A≠0$，故 $B$ 可逆.

（2）记 $E_(i j)$ 为将单位矩阵第 $i,j$ 行互换所得的初等矩阵. 则 $B=E_(i j)A$，且 $E_(i j)^(-1)=E_(i j)$，故 $A B^(-1)=A A^(-1)E_(i j)=E_(i j)$.
]
]

#ezexam.question(label: n => [1997 数三 2（4）])[
设 $A,B$ 为同阶可逆矩阵，则（　）.
#choices[$A B=B A$][存在可逆矩阵 $P$，使 $P^(-1)A P=B$][存在可逆矩阵 $C$，使 $C^T A C=B$][存在可逆矩阵 $P$ 和 $Q$，使 $P A Q=B$]
#ezexam.solution(show-number: false)[
D. 取 $P=B A^(-1)$、$Q=I$ 即可.
]
]

#ezexam.question(label: n => [1997 数三 9、数四 9])[
设 $A$ 为 $n$ 阶非奇异矩阵，$alpha$ 为 $n$ 维列向量，$b$ 为常数. 记分块矩阵
$ P=mat(I,0;-alpha^T A^*,det A), quad Q=mat(A,alpha;alpha^T,b), $
其中 $A^*$ 是矩阵 $A$ 的伴随矩阵，$I$ 为 $n$ 阶单位矩阵.

（1）计算并化简 $P Q$；

（2）证明：矩阵 $Q$ 可逆的充要条件是 $alpha^T A^(-1)alpha≠b$.
#ezexam.solution(show-number: false)[
（1）利用 $A^* A=(det A)I$，得
$ P Q=mat(A,alpha;0,(det A)(b-alpha^T A^(-1)alpha)). $
（2）因为 $det P=det A≠0$，上式取行列式得到
$ det Q=(det A)(b-alpha^T A^(-1)alpha). $
故 $det Q≠0$ 等价于 $alpha^T A^(-1)alpha≠b$，结论成立.
]
]

#ezexam.question(label: n => [1997 数二 3（6）])[
已知 $A=mat(1,1,-1;0,1,1;0,0,-1)$，且 $A^2-A B=I$，其中 $I$ 是三阶单位矩阵. 求矩阵 $B$.
#ezexam.solution(show-number: false)[
$det A=-1≠0$，故 $B=A-A^(-1)$. 计算得
$ A^(-1)=mat(1,-1,-2;0,1,1;0,0,-1), quad B=mat(0,2,1;0,0,0;0,0,0). $
]
]

#ezexam.question(label: n => [1997 数四 1（3）])[
设 $n$ 阶矩阵
$ A=mat(0,1,1,dots,1,1;1,0,1,dots,1,1;1,1,0,dots,1,1;dots.v,dots.v,dots.v,dots.down,dots.v,dots.v;1,1,1,dots,0,1;1,1,1,dots,1,0), $
则 $det A=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
记全1矩阵为 $J$，则 $A=J-I$.$J$ 的特征值为 $n$ 和 $n-1$ 个0，故 $A$ 的特征值为 $n-1$ 和 $n-1$ 个 $-1$，从而 $det A=(-1)^(n-1)(n-1)$.
]
]

#ezexam.question(label: n => [1997 数四 10])[
设矩阵 $A$ 与 $B$ 相似，且
$ A=mat(1,-1,1;2,4,-2;-3,-3,a), quad B=mat(2,0,0;0,2,0;0,0,b). $
（1）求 $a,b$ 的值；

（2）求可逆矩阵 $P$，使 $P^(-1)A P=B$.
#ezexam.solution(show-number: false)[
（1）$A$ 的特征多项式为 $(lambda-2)[lambda^2-(a+3)lambda+3(a-1)]$. 因2至少为二重特征值，代入后二次因子应为0，得 $a=5$. 此时多项式为 $(lambda-2)^2(lambda-6)$，所以 $b=6$.

（2）特征值2的特征子空间基为 $(1,-1,0)^T$、$(1,0,1)^T$；特征值6的一个特征向量为 $(1,-2,3)^T$. 故可取
$ P=mat(1,1,1;-1,0,-2;0,1,3), $
其列向量线性无关，且 $A P=P B$，因此 $P^(-1)A P=B$.
]
]

#ezexam.question(label: n => [1998 数一 2（4）])[
设矩阵 $mat(a_1,b_1,c_1;a_2,b_2,c_2;a_3,b_3,c_3)$ 是满秩的，则直线
$ frac(x-a_3,a_1-a_2)=frac(y-b_3,b_1-b_2)=frac(z-c_3,c_1-c_2) $
与直线
$ frac(x-a_1,a_2-a_3)=frac(y-b_1,b_2-b_3)=frac(z-c_1,c_2-c_3) $
（　）.
#choices[相交于一点.][重合.][平行但不重合.][异面.]
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [1998 数三 1（4）、数四 1（3）])[
设矩阵 $A,B$ 满足 $A^* B A=2B A-8E$，其中 $A=mat(1,0,0;0,-2,0;0,0,1)$，$E$ 为单位矩阵，$A^*$ 为 $A$ 的伴随矩阵，则 $B=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(2,0,0;0,-4,0;0,0,2)$.
]
]

#ezexam.question(label: n => [1998 数三 2（4）])[
设 $n$（$n>=3$）阶矩阵
$ A=mat(1,a,a,dots,a;a,1,a,dots,a;a,a,1,dots,a;dots.v,dots.v,dots.v,,dots.v;a,a,a,dots,1), $
若矩阵 $A$ 的秩为 $n-1$，则 $a$ 必为（　）.
#choices[1.][$frac(1,1-n)$.][$-1$.][$frac(1,n-1)$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1998 数二 2（5）])[
设 $A$ 是任一 $n$（$n>=3$）阶方阵，$A^*$ 是其伴随矩阵，又 $k$ 为常数，且 $k!=0,plus.minus 1$，则必有 $(k A)^*=$（　）.
#choices[$k A^*$.][$k^(n-1) A^*$.][$k^n A^*$.][$k^(-1) A^*$.]
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [1998 数二 12])[
设 $(2E-C^(-1)B)A^"T"=C^(-1)$，其中 $E$ 是4阶单位矩阵，$A^"T"$ 是4阶矩阵 $A$ 的转置矩阵，
$ B=mat(1,2,-3,-2;0,1,2,-3;0,0,1,2;0,0,0,1), quad C=mat(1,2,0,1;0,1,2,0;0,0,1,2;0,0,0,1), $
求 $A$.
#ezexam.solution(show-number: false)[
由题设得
$ C(2E-C^(-1)B)A^"T"=E, quad "（1分）" $
即 $(2C-B)A^"T"=E$. 由于
$ 2C-B=mat(1,2,3,4;0,1,2,3;0,0,1,2;0,0,0,1), quad |2C-B|=1!=0, $
故 $2C-B$ 可逆. 于是
$ A&=[(2C-B)^(-1)]^"T"=[(2C-B)^"T"]^(-1) quad "（3分）" \
&=mat(1,0,0,0;2,1,0,0;3,2,1,0;4,3,2,1)^(-1)=mat(1,0,0,0;-2,1,0,0;1,-2,1,0;0,1,-2,1). quad "（5分）" $
]
]

#ezexam.question(label: n => [1999 数三 1（3）])[
设 $A=mat(1,0,1;0,2,0;1,0,1)$，而 $n>=2$ 为正整数，则 $A^n-2A^(n-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$O$.
]
]

#ezexam.question(label: n => [1999 数二 11])[
设矩阵 $A=mat(1,1,-1;-1,1,1;1,-1,1)$，矩阵 $X$ 满足 $A^* X=A^(-1)+2X$，其中 $A^*$ 是 $A$ 的伴随矩阵，求矩阵 $X$.
#ezexam.solution(show-number: false)[
由原等式得 $(A^*-2E)X=A^(-1)$，其中 $E$ 是3阶单位矩阵，用矩阵 $A$ 左乘等式两端，得 $(|A|E-2A)X=E$，可见 $(|A|E-2A)$ 可逆，从而
$ X=(|A|E-2A)^(-1). quad "（3分）" $
由于
$ |A|=mat(delim:"|",1,1,-1;-1,1,1;1,-1,1)=4, \
|A|E-2A=2mat(1,-1,1;1,1,-1;-1,1,1), quad "（4分）" $
故
$ X=frac(1,2)mat(1,-1,1;1,1,-1;-1,1,1)^(-1)=frac(1,4)mat(1,1,0;0,1,1;1,0,1). quad "（6分）" $
]
]

#ezexam.question(label: n => [1999 数四 1（3）])[
设 $A=mat(1,0,1;0,2,0;1,0,1)$，而 $n>=2$ 为整数，则 $A^n-2A^(n-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$O$.
]
]

#ezexam.question(label: n => [1999 数四 1（4）])[
已知 $A B-B=A$，其中 $B=mat(1,-2,0;2,1,0;0,0,2)$，则 $A=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(1,frac(1,2),0;-frac(1,2),1,0;0,0,2)$.
]
]

#ezexam.question(label: n => [1999 数四 9])[
设矩阵 $A=mat(3,2,-2;-k,-1,k;4,2,-3)$. 问当 $k$ 为何值时，存在可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角矩阵？并求出 $P$ 和相应的对角矩阵.
#ezexam.solution(show-number: false)[
由
$ |lambda E-A|&=mat(delim:"|",lambda-3,-2,2;k,lambda+1,-k;-4,-2,lambda+3) \
&=mat(delim:"|",lambda-1,-2,2;0,lambda+1,-k;0,0,lambda+1)=(lambda+1)^2(lambda-1), $
可得 $A$ 的特征值 $lambda_1=lambda_2=-1,lambda_3=1$. （2分）

对于 $lambda_1=-1$，有
$ (-E-A)=mat(-4,-2,2;k,0,-k;-4,-2,2)->mat(-4,-2,2;k,0,-k;0,0,0). quad "（3分）" $
当 $k=0$ 时，有
$ (-E-A)->mat(-4,-2,2;0,0,0;0,0,0)->mat(1,frac(1,2),-frac(1,2);0,0,0;0,0,0). $
对应的特征向量为
$ alpha_1=(-1,2,0)^T,quad alpha_2=(1,0,2)^T. quad "（4分）" $
对于 $lambda_3=1$，有
$ (E-A)=mat(-2,-2,2;k,2,-k;-4,-2,4)->mat(1,0,-1;0,1,0;0,0,0). $
对应的特征向量为
$ alpha_3=(1,0,1)^T. quad "（6分）" $
因此，当 $k=0$ 时，令
$ P=mat(-1,1,1;2,0,0;0,2,1),quad "则" P^(-1)A P=mat(-1,0,0;0,-1,0;0,0,1). quad "（7分）" $
]
]

#ezexam.question(label: n => [2000 数一 1（4）])[
已知方程组 $mat(1,2,1;2,3,a+2;1,a,-2)mat(x_1;x_2;x_3)=mat(1;3;0)$ 无解，则 $a=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2000 数一 10])[
设矩阵 $A$ 的伴随矩阵 $A^*=mat(1,0,0,0;0,1,0,0;1,0,1,0;0,-3,0,8)$，且
$ A B A^(-1)=B A^(-1)+3E, $
其中 $E$ 为4阶单位矩阵，求矩阵 $B$.
#ezexam.solution(show-number: false)[
*解法1* 由 $|A^*|=|A|^(n-1)$，有 $|A|^3=8$，得 $|A|=2$. （2分）

又 $(A-E)B A^(-1)=3E$，有 $(A-E)B=3A$. 从而 $A^(-1)(A-E)B=3E$，由此得 $(E-A^(-1))B=3E$，即 $(E-frac(A^*,|A|))B=3E$，亦即 $(2E-A^*)B=6E$. 又 $2E-A^*$ 为可逆矩阵，于是
$ B=6(2E-A^*)^(-1). quad "（4分）" $
由 $2E-A^*=mat(1,0,0,0;0,1,0,0;-1,0,1,0;0,3,0,-6)$，有
$ (2E-A^*)^(-1)=mat(1,0,0,0;0,1,0,0;1,0,1,0;0,frac(1,2),0,-frac(1,6)). $
因此
$ B=mat(6,0,0,0;0,6,0,0;6,0,6,0;0,3,0,-1). quad "（6分）" $
*解法2* 由 $|A^*|=|A|^(n-1)$，有 $|A|^3=8$，得 $|A|=2$. （2分）

又 $A A^*=|A|E$，得
$ A&=|A|(A^*)^(-1)=2(A^*)^(-1) \
&=2mat(1,0,0,0;0,1,0,0;-1,0,1,0;0,frac(3,8),0,frac(1,8))=mat(2,0,0,0;0,2,0,0;-2,0,2,0;0,frac(3,4),0,frac(1,4)). quad "（3分）" $
可见 $A-E$ 为可逆矩阵，于是由 $(A-E)B A^(-1)=3E$ 有
$ B=3(A-E)^(-1)A. quad "（4分）" $
由 $A-E=mat(1,0,0,0;0,1,0,0;-2,0,1,0;0,frac(3,4),0,-frac(3,4))$，得
$ (A-E)^(-1)=mat(1,0,0,0;0,1,0,0;2,0,1,0;0,1,0,-frac(4,3)), quad "（5分）" $
因此
$ B&=3mat(1,0,0,0;0,1,0,0;2,0,1,0;0,1,0,-frac(4,3))mat(2,0,0,0;0,2,0,0;-2,0,2,0;0,frac(3,4),0,frac(1,4)) \
&=mat(6,0,0,0;0,6,0,0;6,0,6,0;0,3,0,-1). quad "（6分）" $
]
]

#ezexam.question(label: n => [2000 数二 1（5）])[
设 $A=mat(1,0,0,0;-2,3,0,0;0,-4,5,0;0,0,-6,7)$，$E$ 为4阶单位矩阵，且 $B=(E+A)^(-1)(E-A)$，则 $(E+B)^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(1,0,0,0;-1,2,0,0;0,-2,3,0;0,0,-3,4)$.
]
]

#ezexam.question(label: n => [2000 数二 12])[
设 $alpha=mat(1;2;1),beta=mat(1;frac(1,2);0),gamma=mat(0;0;8)$，$A=alpha beta^T,B=beta^T alpha$，其中 $beta^T$ 是 $beta$ 的转置，求解方程
$ 2B^2 A^2 x=A^4 x+B^4 x+gamma. $
#ezexam.solution(show-number: false)[
由题设得
$ A=mat(1;2;1)(1,frac(1,2),0)=mat(1,frac(1,2),0;2,1,0;1,frac(1,2),0),quad B=(1,frac(1,2),0)mat(1;2;1)=2. quad "（1分）" $
又 $A^2=alpha beta^T alpha beta^T=alpha(beta^T alpha)beta^T=2A$，$A^4=8A$. 代入原方程，得 $16A x=8A x+16x+gamma$，

即 $8(A-2E)x=gamma$（其中 $E$ 是3阶单位矩阵）. （3分）

令 $x=(x_1,x_2,x_3)^T$，代入上式，得到非齐次线性方程组
$ cases(-x_1+frac(1,2)x_2=0,2x_1-x_2=0,x_1+frac(1,2)x_2-2x_3=1), $
解其对应的齐次方程组，得通解
$ xi=k mat(1;2;1) quad (k "为任意常数"), quad "（4分）" $
显然，非齐次线性方程组的一个特解为
$ eta^*=mat(0;0;-frac(1,2)), quad "（5分）" $
于是所求方程的解为 $x=xi+eta^*$，即
$ x=k mat(1;2;1)+mat(0;0;-frac(1,2)) quad (k "为任意常数"). quad "（6分）" $
]
]

#ezexam.question(label: n => [2001 数一 1（4）])[
设矩阵 $A$ 满足 $A^2+A-4E=O$，其中 $E$ 为单位矩阵，则 $(A-E)^(-1)=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$frac(1,2)(A+2E)$.
]
]

#ezexam.question(label: n => [2001 数三 1（3）、数四 1（4）])[
设矩阵 $A=mat(k,1,1,1;1,k,1,1;1,1,k,1;1,1,1,k)$，且秩 $(A)=3$，则 $k=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-3$.
]
]

#ezexam.question(label: n => [2001 数三 2（3）、数四 2（3）])[
设
$ A=mat(a_11,a_12,a_13,a_14;a_21,a_22,a_23,a_24;a_31,a_32,a_33,a_34;a_41,a_42,a_43,a_44), quad B=mat(a_14,a_13,a_12,a_11;a_24,a_23,a_22,a_21;a_34,a_33,a_32,a_31;a_44,a_43,a_42,a_41), \
P_1=mat(0,0,0,1;0,1,0,0;0,0,1,0;1,0,0,0), quad P_2=mat(1,0,0,0;0,0,1,0;0,1,0,0;0,0,0,1), $
其中 $A$ 可逆，则 $B^(-1)$ 等于（　）.
#choices[$A^(-1) P_1 P_2$.][$P_1 A^(-1) P_2$.][$P_1 P_2 A^(-1)$.][$P_2 A^(-1) P_1$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2001 数二 1（5）])[
设方程 $mat(a,1,1;1,a,1;1,1,a)mat(x_1;x_2;x_3)=mat(1;1;-2)$ 有无穷多个解，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-2$.
]
]

#ezexam.question(label: n => [2001 数二 11])[
已知矩阵 $A=mat(1,0,0;1,1,0;1,1,1)$，$B=mat(0,1,1;1,0,1;1,1,0)$，且矩阵 $X$ 满足 $A X A+B X B=A X B+B X A+E$，其中 $E$ 是3阶单位阵，求 $X$.
#ezexam.solution(show-number: false)[
*解* 由题设的关系式得 $A X(A-B)+B X(B-A)=E$，即 $(A-B)X(A-B)=E$. 由于行列式 $|A-B|=mat(delim:"|",1,-1,-1;0,1,-1;0,0,1) != 0$，所以矩阵 $A-B$ 可逆，而
$ (A-B)^(-1)=mat(1,1,2;0,1,1;0,0,1), $
故 $X=[(A-B)^(-1)]^2=mat(1,2,5;0,1,2;0,0,1)$.
]
]

#ezexam.question(label: n => [2002 数二 11])[
已知 $A,B$ 为3阶矩阵，且满足 $2A^(-1)B=B-4E$，其中 $E$ 是3阶单位矩阵.

（1）证明：矩阵 $A-2E$ 可逆；

（2）若 $B=mat(1,-2,0;1,2,0;0,0,2)$，求矩阵 $A$.
#ezexam.solution(show-number: false)[
*解* （1）由 $2A^(-1)B=B-4E$ 知 $A B-2B-4A=O$，从而 $(A-2E)(B-4E)=8E$，或 $(A-2E)dot 1/8 (B-4E)=E$. 故 $A-2E$ 可逆，且 $(A-2E)^(-1)=1/8 (B-4E)$.

（2）由（1）知 $A=2E+8(B-4E)^(-1)$，而
$ (B-4E)^(-1)=mat(-3,-2,0;1,-2,0;0,0,-2)^(-1)=mat(-1/4,1/4,0;-1/8,-3/8,0;0,0,-1/2), $
故 $A=mat(0,2,0;-1,-1,0;0,0,-2)$.
]
]

#ezexam.question(label: n => [2002 数四 1（3）])[
设矩阵 $A=mat(1,-1;2,3),B=A^2-3A+2E$，则 $B^(-1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(0,1/2;-1,-1)$.
]
]

#ezexam.question(label: n => [2002 数四 2（3）])[
设 $A,B$ 为 $n$ 阶矩阵，$A^*,B^*$ 分别为 $A,B$ 对应的伴随矩阵. 分块矩阵 $C=mat(A,O;O,B)$，则 $C$ 的伴随矩阵 $C^*=$（　）.
#choices[$mat(|A|A^*,O;O,|B|B^*)$.][$mat(|B|B^*,O;O,|A|A^*)$.][$mat(|A|B^*,O;O,|B|A^*)$.][$mat(|B|A^*,O;O,|A|B^*)$.]
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2003 数三 1（4）、数四 1（5）])[
设 $n$ 维向量 $alpha=(a,0,dots,0,a)^T,a<0$；$E$ 为 $n$ 阶单位矩阵，矩阵
$ A=E-alpha alpha^T,B=E+1/a alpha alpha^T, $
其中 $A$ 的逆矩阵为 $B$，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1$.
]
]

#ezexam.question(label: n => [2003 数三 2（4）])[
设三阶矩阵 $A=mat(a,b,b;b,a,b;b,b,a)$，若 $A$ 的伴随矩阵的秩等于1，则必有（　）.
#choices[$a=b$ 或 $a+2b=0$.][$a=b$ 或 $a+2b != 0$.][$a != b$ 且 $a+2b=0$.][$a != b$ 且 $a+2b != 0$.]
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2003 数二 1（5）])[
设 $alpha$ 为3维列向量，$alpha^T$ 是 $alpha$ 的转置. 若 $alpha alpha^T=mat(1,-1,1;-1,1,-1;1,-1,1)$，则 $alpha^T alpha=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
3.
]
]

#ezexam.question(label: n => [2003 数四 1（4）])[
设 $A,B$ 均为三阶矩阵，$E$ 是三阶单位矩阵. 已知 $A B=2A+B,B=mat(2,0,2;0,4,0;2,0,2)$，则 $(A-E)^(-1)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(0,0,1;0,1,0;1,0,0)$.
]
]

#ezexam.question(label: n => [2004 数一 11、数二 13])[
设 $A$ 是三阶方阵，将 $A$ 的第1列与第2列交换得 $B$，再把 $B$ 的第2列加到第3列得 $C$，则满足 $A Q=C$ 的可逆矩阵 $Q$ 为
#choices([$mat(0,1,0;1,0,0;1,0,1)$.],[$mat(0,1,0;1,0,1;0,0,1)$.],[$mat(0,1,0;1,0,0;0,1,1)$.],[$mat(0,1,1;1,0,0;0,0,1)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2004 数四 4])[
设 $A=mat(0,-1,0;1,0,0;0,0,-1),B=P^(-1)A P$，其中 $P$ 为三阶可逆矩阵，则 $B^2004-2A^2=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(3,0,0;0,3,0;0,0,-1)$.
]
]

#ezexam.question(label: n => [2005 数一 12、数二 14])[
设 $A$ 为 $n (n>=2)$ 阶可逆矩阵，交换 $A$ 的第1行与第2行得矩阵 $B$，$A^*,B^*$ 分别为 $A,B$ 的伴随矩阵，则
#choices([交换 $A^*$ 的第1列与第2列得 $B^*$.],[交换 $A^*$ 的第1行与第2行得 $B^*$.],[交换 $A^*$ 的第1列与第2列得 $-B^*$.],[交换 $A^*$ 的第1行与第2行得 $-B^*$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2005 数三 12])[
设矩阵 $A=(a_(i j))_(3 times 3)$ 满足 $A^*=A^T$，其中 $A^*$ 为 $A$ 的伴随矩阵，$A^T$ 为 $A$ 的转置矩阵. 若 $a_11,a_12,a_13$ 为三个相等的正数，则 $a_11$ 为
#choices([$sqrt(3)/3$.],[3.],[$1/3$.],[$sqrt(3)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2005 数四 12])[
设 $A,B,C$ 均为 $n$ 阶矩阵，$E$ 为 $n$ 阶单位矩阵，若 $B=E+A B,C=A+C A$，则 $B-C$ 为
#choices([$E$.],[$-E$.],[$A$.],[$-A$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2006 数一 12、数二 14、数三 13、数四 12])[
设 $A$ 为三阶矩阵，将 $A$ 的第2行加到第1行得 $B$，再将 $B$ 的第1列的 $-1$ 倍加到第2列得 $C$，记 $P=mat(1,1,0;0,1,0;0,0,1)$，则
#choices([$C=P^(-1)A P$.],[$C=P A P^(-1)$.],[$C=P^T A P$.],[$C=P A P^T$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2006 数四 5])[
设矩阵 $A=mat(2,1;-1,2)$，$E$ 为二阶单位矩阵，矩阵 $B$ 满足 $B A=B+2E$，则 $B=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$mat(1,-1;1,1)$.
]
]

#ezexam.question(label: n => [2007 数一 15、数二 16、数三 15、数四 15])[
设矩阵 $A=mat(0,1,0,0;0,0,1,0;0,0,0,1;0,0,0,0)$，则 $A^3$ 的秩为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
1.
]
]

#ezexam.question(label: n => [2008 数一 5、数二 7、数三 5、数四 5])[
设 $A$ 为 $n$ 阶非零矩阵，$E$ 为 $n$ 阶单位矩阵. 若 $A^3=O$，则（　）.
#choices([$E-A$ 不可逆，$E+A$ 不可逆], [$E-A$ 不可逆，$E+A$ 可逆], [$E-A$ 可逆，$E+A$ 可逆], [$E-A$ 可逆，$E+A$ 不可逆])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2009 数二 8、数三 6])[
设 $A,P$ 均为3阶矩阵，$P^T$ 为 $P$ 的转置矩阵，且 $P^T A P=mat(1,0,0;0,1,0;0,0,2)$. 若 $P=(alpha_1,alpha_2,alpha_3),Q=(alpha_1+alpha_2,alpha_2,alpha_3)$，则 $Q^T A Q$ 为
#choices([$mat(2,1,0;1,1,0;0,0,2)$.],[$mat(1,1,0;1,2,0;0,0,2)$.],[$mat(2,0,0;0,1,0;0,0,2)$.],[$mat(1,0,0;0,2,0;0,0,2)$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2010 数一 5])[
设 $A$ 为 $m times n$ 矩阵，$B$ 为 $n times m$ 矩阵，$E$ 为 $m$ 阶单位矩阵. 若 $A B=E$，则
#choices([秩 $r(A)=m$，秩 $r(B)=m$.],[秩 $r(A)=m$，秩 $r(B)=n$.],[秩 $r(A)=n$，秩 $r(B)=m$.],[秩 $r(A)=n$，秩 $r(B)=n$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2010 数二 23、数三 21])[
设 $A=mat(0,-1,4;-1,3,a;4,a,0)$，正交矩阵 $Q$ 使得 $Q^T A Q$ 为对角矩阵. 若 $Q$ 的第1列为 $1/sqrt(6)(1,2,1)^T$，求 $a,Q$.
#ezexam.solution(show-number: false)[
解　由题设，$(1,2,1)^T$ 为 $A$ 的一个特征向量，于是
$ A mat(1;2;1)=mat(0,-1,4;-1,3,a;4,a,0)mat(1;2;1)=lambda_1 mat(1;2;1), $
解得 $a=-1,lambda_1=2$. 由于 $A$ 的特征多项式 $|lambda E-A|=(lambda-2)(lambda-5)(lambda+4)$，所以 $A$ 的特征值为2，5，−4. 属于特征值5的一个单位特征向量为 $1/sqrt(3)(1,-1,1)^T$；属于特征值−4的一个单位特征向量为 $1/sqrt(2)(-1,0,1)^T$. 令 $Q=mat(1/sqrt(6),1/sqrt(3),-1/sqrt(2);2/sqrt(6),-1/sqrt(3),0;1/sqrt(6),1/sqrt(3),1/sqrt(2))$.
]
]

#ezexam.question(label: n => [2011 数一 5、数二 7、数三 5])[
设 $A$ 为3阶矩阵，将 $A$ 的第2列加到第1列得矩阵 $B$，再交换 $B$ 的第2行与第3行得单位矩阵. 记
$ P_1=mat(1,0,0;1,1,0;0,0,1),quad P_2=mat(1,0,0;0,0,1;0,1,0), $
则 $A=$
#choices([$P_1 P_2$.],[$P_1^(-1)P_2$.],[$P_2 P_1$.],[$P_2 P_1^(-1)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2012 数一 6、数二 8、数三 6])[
设 $A$ 为3阶矩阵，$P$ 为3阶可逆矩阵，且 $P^(-1)A P=mat(1,0,0;0,1,0;0,0,2)$. 若 $P=(alpha_1,alpha_2,alpha_3),Q=(alpha_1+alpha_2,alpha_2,alpha_3)$，则 $Q^(-1)A Q=$
#choices([$mat(1,0,0;0,2,0;0,0,1)$.],[$mat(1,0,0;0,1,0;0,0,2)$.],[$mat(2,0,0;0,1,0;0,0,2)$.],[$mat(2,0,0;0,2,0;0,0,1)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2012 数一 13])[
设 $alpha$ 为3维单位列向量，$E$ 为3阶单位矩阵，则矩阵 $E-alpha alpha^T$ 的秩为#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2013 数一 6、数二 8、数三 6])[
矩阵 $mat(1,a,1;a,b,a;1,a,1)$ 与 $mat(2,0,0;0,b,0;0,0,0)$ 相似的充分必要条件为
#choices([$a=0,b=2$.],[$a=0,b$ 为任意常数.],[$a=2,b=0$.],[$a=2,b$ 为任意常数.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2013 数一 20、数二 22、数三 20])[
设 $A=mat(1,a;1,0),B=mat(0,1;1,b)$. 问 $a,b$ 为何值时，存在矩阵 $C$ 使得 $A C-C A=B$，并求所有矩阵 $C$.
#ezexam.solution(show-number: false)[
令 $C=mat(x_1,x_2;x_3,x_4)$，则 $A C-C A=B$ 等价于方程组
$ cases(-x_2+a x_3=0,-a x_1+x_2+a x_4=1,x_1-x_3-x_4=1,x_2-a x_3=b). $
其增广矩阵经初等行变换化为
$ &mat(0,-1,a,0,0;-a,1,0,a,1;1,0,-1,-1,1;0,1,-a,0,b,augment: #4) \
&arrow.r mat(1,0,-1,-1,1;0,1,-a,0,0;0,0,0,0,a+1;0,0,0,0,b,augment: #4). $
当 $a!=-1$ 或 $b!=0$ 时，方程组无解. 当 $a=-1,b=0$ 时，方程组的通解为
$ mat(x_1;x_2;x_3;x_4)=mat(1;0;0;0)+k_1 mat(1;-1;1;0)+k_2 mat(1;0;0;1). $
故当且仅当 $a=-1,b=0$ 时，存在矩阵 $C$，且所有矩阵为
$ C=mat(1+k_1+k_2,-k_1;k_1,k_2), $
其中 $k_1,k_2$ 为任意常数.
]
]

#ezexam.question(label: n => [2014 数一 21、数二 23、数三 21])[
证明 $n$ 阶矩阵 $mat(1,1,dots,1;1,1,dots,1;dots.v,dots.v,,dots.v;1,1,dots,1)$ 与 $mat(0,dots,0,1;0,dots,0,2;dots.v,,dots.v,dots.v;0,dots,0,n)$ 相似.
#ezexam.solution(show-number: false)[
设 $A=mat(1,1,dots,1;1,1,dots,1;dots.v,dots.v,,dots.v;1,1,dots,1),B=mat(0,dots,0,1;0,dots,0,2;dots.v,,dots.v,dots.v;0,dots,0,n)$. 因为
$ |lambda E-A|=mat(delim: "|", lambda-1,-1,dots,-1;-1,lambda-1,dots,-1;dots.v,dots.v,,dots.v;-1,-1,dots,lambda-1)=(lambda-n)lambda^(n-1), $
$ |lambda E-B|=mat(delim: "|", lambda,0,dots,-1;0,lambda,dots,-2;dots.v,dots.v,,dots.v;0,0,dots,lambda-n)=(lambda-n)lambda^(n-1), $
所以 $A$ 与 $B$ 有相同的特征值 $lambda_1=n,lambda_2=0$（$n-1$ 重）. 由于 $A$ 为实对称矩阵，所以 $A$ 相似于对角矩阵 $Lambda=mat(n,0,dots,0;0,0,dots,0;dots.v,dots.v,dots.down,dots.v;0,0,dots,0)$. 因为 $"r"(lambda_2 E-B)="r"(B)=1$，所以 $B$ 对应于特征值 $lambda_2=0$ 有 $n-1$ 个线性无关的特征向量，于是 $B$ 也相似于 $Lambda$. 故 $A$ 与 $B$ 相似.
]
]

#ezexam.question(label: n => [2015 数二 22、数三 20])[
设矩阵 $A=mat(a,1,0;1,a,-1;0,1,a)$，且 $A^3=O$.

（Ⅰ）求 $a$ 的值；

（Ⅱ）若矩阵 $X$ 满足 $X-X A^2-A X+A X A^2=E$，其中 $E$ 为 3 阶单位矩阵，求 $X$.
#ezexam.solution(show-number: false)[
（Ⅰ）由于 $A^3=O$，所以 $abs(A)=mat(delim: "|",a,1,0;1,a,-1;0,1,a)=a^3=0$，于是 $a=0$.
（Ⅱ）由于 $X-X A^2-A X+A X A^2=E$，所以 $(E-A)X(E-A^2)=E$. 由（Ⅰ）知 $E-A=mat(1,-1,0;-1,1,1;0,-1,1),E-A^2=mat(0,0,1;0,1,0;-1,0,2)$. 因为 $E-A,E-A^2$ 均可逆，所以
$ X&=(E-A)^(-1)(E-A^2)^(-1) \
&=mat(2,1,-1;1,1,-1;1,1,0)mat(2,0,-1;0,1,0;1,0,0) \
&=mat(3,1,-2;1,1,-1;2,1,-1). $
]
]

#ezexam.question(label: n => [2016 数一 5])[
设 $A,B$ 是可逆矩阵，且 $A$ 与 $B$ 相似，则下列结论错误的是
#choices([$A^T$ 与 $B^T$ 相似.], [$A^(-1)$ 与 $B^(-1)$ 相似.], [$A+A^T$ 与 $B+B^T$ 相似.], [$A+A^(-1)$ 与 $B+B^(-1)$ 相似.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2016 数一 20])[
设矩阵 $A=mat(1,-1,-1;2,a,1;-1,1,a),B=mat(2,2;1,a;-a-1,-2)$. 当 $a$ 为何值时，方程 $A X=B$ 无解、有唯一解、有无穷多解？在有解时，求解此方程.
#ezexam.solution(show-number: false)[
对矩阵 $(A bar.v B)$ 施以初等行变换
$ (A bar.v B)&=mat(1,-1,-1,2,2;2,a,1,1,a;-1,1,a,-a-1,-2,augment: #3) \
&arrow.r mat(1,-1,-1,2,2;0,a+2,3,-3,a-4;0,0,a-1,1-a,0,augment: #3)=C. $
当 $a!=1$ 且 $a!=-2$ 时，由于
$ C&arrow.r mat(1,-1,-1,2,2;0,a+2,3,-3,a-4;0,0,1,-1,0,augment: #3) \
&arrow.r mat(1,0,0,1,3a/(a+2);0,1,0,0,(a-4)/(a+2);0,0,1,-1,0,augment: #3), $
所以 $A X=B$ 有唯一解，且 $X=mat(1,3a/(a+2);0,(a-4)/(a+2);-1,0)$. 当 $a=1$ 时，由于
$ C=mat(1,-1,-1,2,2;0,3,3,-3,-3;0,0,0,0,0,augment: #3) arrow.r mat(1,0,0,1,1;0,1,1,-1,-1;0,0,0,0,0,augment: #3), $
所以 $A X=B$ 有无穷多解，且
$ X=mat(1,1;-1,-1;0,0)+mat(0,0;k_1,k_2;-k_1,-k_2), $
其中 $k_1,k_2$ 为任意常数. 当 $a=-2$ 时，由于
$ C=mat(1,-1,-1,2,2;0,0,3,-3,-6;0,0,-3,3,0,augment: #3) arrow.r mat(1,-1,-1,2,2;0,0,1,-1,0;0,0,0,0,1,augment: #3), $
所以 $A X=B$ 无解.
]
]

#ezexam.question(label: n => [2016 数一 21、数二 23、数三 21])[
已知矩阵 $A=mat(0,-1,1;2,-3,0;0,0,0)$.

（Ⅰ）求 $A^99$；

（Ⅱ）设 3 阶矩阵 $B=(alpha_1,alpha_2,alpha_3)$ 满足 $B^2=B A$. 记 $B^100=(beta_1,beta_2,beta_3)$，将 $beta_1,beta_2,beta_3$ 分别表示为 $alpha_1,alpha_2,alpha_3$ 的线性组合.
#ezexam.solution(show-number: false)[
（Ⅰ）因为
$ abs(lambda E-A)=mat(delim: "|",lambda,1,-1;-2,lambda+3,0;0,0,lambda)=lambda(lambda+1)(lambda+2), $
所以 $A$ 的特征值为 $lambda_1=-1,lambda_2=-2,lambda_3=0$. 当 $lambda_1=-1$ 时，解方程组 $(-E-A)x=0$，得特征向量 $xi_1=(1,1,0)^T$；当 $lambda_2=-2$ 时，解方程组 $(-2E-A)x=0$，得特征向量 $xi_2=(1,2,0)^T$；当 $lambda_3=0$ 时，解方程组 $A x=0$，得特征向量 $xi_3=(3,2,2)^T$. 令 $P=(xi_1,xi_2,xi_3)=mat(1,1,3;1,2,2;0,0,2)$，则 $P^(-1)A P=mat(-1,0,0;0,-2,0;0,0,0)$，所以
$ A^99&=P mat((-1)^99,0,0;0,(-2)^99,0;0,0,0)P^(-1) \
&=mat(1,1,3;1,2,2;0,0,2)mat((-1)^99,0,0;0,(-2)^99,0;0,0,0)mat(2,-1,-2;-1,1,1/2;0,0,1/2) \
&=mat(2^99-2,1-2^99,2-2^98;2^100-2,1-2^100,2-2^99;0,0,0). $
（Ⅱ）因为 $B^2=B A$，所以
$ B^100=B^98 B^2=B^99 A=B^97 B^2 A=B^98 A^2=dots=B A^99, $
即
$ (beta_1,beta_2,beta_3)=(alpha_1,alpha_2,alpha_3)mat(2^99-2,1-2^99,2-2^98;2^100-2,1-2^100,2-2^99;0,0,0). $
所以
$ cases(beta_1=(2^99-2)alpha_1+(2^100-2)alpha_2,beta_2=(1-2^99)alpha_1+(1-2^100)alpha_2,beta_3=(2-2^98)alpha_1+(2-2^99)alpha_2). $
]
]

#ezexam.question(label: n => [2016 数二 7、数三 5])[
设 $A,B$ 是可逆矩阵，且 $A$ 与 $B$ 相似，则下列结论错误的是（　）.
#choices([$A^T$ 与 $B^T$ 相似.],[$A^(-1)$ 与 $B^(-1)$ 相似.],[$A+A^T$ 与 $B+B^T$ 相似.],[$A+A^(-1)$ 与 $B+B^(-1)$ 相似.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2016 数二 22、数三 20])[
设矩阵 $A=mat(1,1,1-a;1,0,a;a+1,1,a+1)$，$beta=mat(0;1;2a-2)$，且方程组 $A x=beta$ 无解.

（Ⅰ）求 $a$ 的值；

（Ⅱ）求方程组 $A^T A x=A^T beta$ 的通解.
#ezexam.solution(show-number: false)[
解　（Ⅰ）对矩阵 $(A bar.v beta)$ 施以初等行变换
$ (A bar.v beta)=mat(1,1,1-a,0;1,0,a,1;a+1,1,a+1,2a-2,augment: #3)->mat(1,1,1-a,0;0,-1,2a-1,1;0,0,-a^2+2a,a-2,augment: #3), $
由方程组 $A x=beta$ 无解，知 $"秩"(A bar.v beta)>"秩" A$，即 $-a^2+2a=0$，且 $a-2 !=0$，解得 $a=0$.
（Ⅱ）对矩阵 $(A^T A bar.v A^T beta)$ 施以初等行变换
$ (A^T A bar.v A^T beta)=mat(3,2,2,-1;2,2,2,-2;2,2,2,-2,augment: #3)->mat(1,0,0,1;0,1,1,-2;0,0,0,0,augment: #3), $
所以，方程组 $A^T A x=A^T beta$ 的通解 $x=mat(1;-2;0)+k mat(0;-1;1)$（$k$ 为任意常数）.
]
]

#ezexam.question(label: n => [2016 数二 14])[
设矩阵 $mat(a,-1,-1;-1,a,-1;-1,-1,a)$ 与 $mat(1,1,0;0,-1,1;1,0,1)$ 等价，则 $a=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2017 数一 5、数三 5])[
设 $alpha$ 为 $n$ 维单位列向量，$E$ 为 $n$ 阶单位矩阵，则（　）.
#choices([$E-alpha alpha^T$ 不可逆.],[$E+alpha alpha^T$ 不可逆.],[$E+2alpha alpha^T$ 不可逆.],[$E-2alpha alpha^T$ 不可逆.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2017 数一 6、数二 8、数三 6])[
已知矩阵 $A=mat(2,0,0;0,2,1;0,0,1)$，$B=mat(2,1,0;0,2,0;0,0,1)$，$C=mat(1,0,0;0,2,0;0,0,2)$，则（　）.
#choices([$A$ 与 $C$ 相似，$B$ 与 $C$ 相似.],[$A$ 与 $C$ 相似，$B$ 与 $C$ 不相似.],[$A$ 与 $C$ 不相似，$B$ 与 $C$ 相似.],[$A$ 与 $C$ 不相似，$B$ 与 $C$ 不相似.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2017 数二 7])[
设 $A$ 为3阶矩阵，$P=(alpha_1,alpha_2,alpha_3)$ 为可逆矩阵，使得 $P^(-1)A P=mat(0,0,0;0,1,0;0,0,2)$，则 $A(alpha_1+alpha_2+alpha_3)=$（　）.
#choices([$alpha_1+alpha_2$],[$alpha_2+2alpha_3$],[$alpha_2+alpha_3$],[$alpha_1+2alpha_2$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2018 数一 5、数二 7、数三 5])[
下列矩阵中，与矩阵 $mat(1,1,0;0,1,1;0,0,1)$ 相似的为（　）.
#choices([$mat(1,1,-1;0,1,1;0,0,1)$], [$mat(1,0,-1;0,1,1;0,0,1)$], [$mat(1,1,-1;0,1,0;0,0,1)$], [$mat(1,0,-1;0,1,0;0,0,1)$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2018 数一 6、数二 8、数三 6])[
设 $A,B$ 为 $n$ 阶矩阵，记 $r(X)$ 为矩阵 $X$ 的秩，$(X quad Y)$ 表示分块矩阵，则（　）.
#choices([$r(A quad A B)=r(A)$], [$r(A quad B A)=r(A)$], [$r(A quad B)=max{r(A),r(B)}$], [$r(A quad B)=r(A^"T" B^"T")$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2018 数一 21、数二 23、数三 21])[
已知 $a$ 是常数，且矩阵 $A=mat(1,2,a;1,3,0;2,7,-a)$ 可经初等列变换化为矩阵 $B=mat(1,a,2;0,1,1;-1,1,1)$.

（Ⅰ）求 $a$；

（Ⅱ）求满足 $A P=B$ 的可逆矩阵 $P$.
#ezexam.solution(show-number: false)[
解　（Ⅰ）对矩阵 $A,B$ 分别施以初等行变换得
$ A=mat(1,2,a;1,3,0;2,7,-a) arrow mat(1,0,3a;0,1,-a;0,0,0), \
 B=mat(1,a,2;0,1,1;-1,1,1) arrow mat(1,0,0;0,1,1;0,0,2-a). $
由题设知 $a=2$.

（Ⅱ）由（Ⅰ）知 $a=2$. 对矩阵 $(A bar.v B)$ 施以初等行变换得
$ (A bar.v B)=mat(1,2,2,1,2,2;1,3,0,0,1,1;2,7,-2,-1,1,1;augment:#3) \
 arrow mat(1,0,6,3,4,4;0,1,-2,-1,-1,-1;0,0,0,0,0,0;augment:#3). $
记 $B=(beta_1,beta_2,beta_3)$，由于
$ A mat(-6;2;1)=0,quad A mat(3;-1;0)=beta_1, \
 A mat(4;-1;0)=beta_2,quad A mat(4;-1;0)=beta_3, $
故 $A X=B$ 的解为
$ X=mat(3-6k_1,4-6k_2,4-6k_3;-1+2k_1,-1+2k_2,-1+2k_3;k_1,k_2,k_3), $
其中 $k_1,k_2,k_3$ 为任意常数. 由于 $|X|=k_3-k_2$，所以满足 $A P=B$ 的可逆矩阵为
$ P=mat(3-6k_1,4-6k_2,4-6k_3;-1+2k_1,-1+2k_2,-1+2k_3;k_1,k_2,k_3),quad k_2!=k_3. $
]
]

#ezexam.question(label: n => [2019 数一 21、数二 23、数三 21])[
已知矩阵 $A=mat(-2,-2,1;2,x,-2;0,0,-2)$ 与 $B=mat(2,1,0;0,-1,0;0,0,y)$ 相似.

（1）求 $x,y$；

（2）求可逆矩阵 $P$ 使得 $P^(-1)A P=B$.
#ezexam.solution(show-number: false)[
（1）由相似矩阵的迹与行列式相等，$x-4=y+1$、$4x-8=-2y$，解得 $x=3,y=-2$.

（2）特征值为 $2,-1,-2$. $A$ 的对应特征向量可取 $bold(xi)_1=(1,-2,0)^T$、$bold(xi)_2=(-2,1,0)^T$、$bold(xi)_3=(1,-2,-4)^T$；$B$ 的对应特征向量可取 $bold(eta)_1=(1,0,0)^T$、$bold(eta)_2=(1,-3,0)^T$、$bold(eta)_3=(0,0,1)^T$. 记 $P_1=(bold(xi)_1,bold(xi)_2,bold(xi)_3)$，$P_2=(bold(eta)_1,bold(eta)_2,bold(eta)_3)$，则
$ P_1^(-1)A P_1=P_2^(-1)B P_2=op("diag")(2,-1,-2). $
取
$ P=P_1 P_2^(-1)=mat(1,1,1;-2,-1,-2;0,0,-4), $
即有 $P^(-1)A P=B$.
]
]

#ezexam.question(label: n => [2019 数三 12])[
以 $p_A,p_B$ 分别表示 $A,B$ 两种商品的价格，设商品 $A$ 的需求函数为 $Q_A=500-p_A^2-p_A p_B+2p_B^2$，则当 $p_A=10,p_B=20$ 时，商品 $A$ 的需求量对自身价格的弹性 $eta_(A A)$（$eta_(A A)>0$）为#fillin[].
#ezexam.solution(show-number: false)[
$0.4$.
]
]

#ezexam.question(label: n => [2021 数一 6])[
已知 $bold(alpha)_1=(1,0,1)^T$，$bold(alpha)_2=(1,2,1)^T$，$bold(alpha)_3=(3,1,2)^T$，记 $bold(beta)_1=bold(alpha)_1$，$bold(beta)_2=bold(alpha)_2-k bold(beta)_1$，$bold(beta)_3=bold(alpha)_3-l_1 bold(beta)_1-l_2 bold(beta)_2$. 若 $bold(beta)_1,bold(beta)_2,bold(beta)_3$ 两两正交，则 $l_1,l_2$ 依次为（　）.
#choices([$5/2,1/2$.],[$-5/2,1/2$.],[$5/2,-1/2$.],[$-5/2,-1/2$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2021 数一 7])[
设 $A,B$ 为 $n$ 阶实矩阵，下列结论不成立的是（　）.
#choices([$r(mat(A,O;O,A^T))=2r(A)$.],[$r(mat(A,A B;O,A^T))=2r(A)$.],[$r(mat(A,B A;O,A A^T))=2r(A)$.],[$r(mat(A,O;B A,A^T))=2r(A)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2021 数二 10、数三 7])[
已知矩阵 $A=mat(1,0,-1;2,-1,1;-1,2,-5)$. 若下三角可逆矩阵 $P$ 和上三角可逆矩阵 $Q$，使得 $P A Q$ 为对角矩阵，则 $P,Q$ 可以分别取（　）.
#choices([$mat(1,0,0;0,1,0;0,0,1),mat(1,0,1;0,1,3;0,0,1)$.],[$mat(1,0,0;2,-1,0;-3,2,1),mat(1,0,0;0,1,0;0,0,1)$.],[$mat(1,0,0;2,-1,0;-3,2,1),mat(1,0,1;0,1,3;0,0,1)$.],[$mat(1,0,0;0,1,0;1,3,1),mat(1,2,-3;0,-1,2;0,0,1)$.])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2022 数一 15])[
已知矩阵 $A$ 和 $E-A$ 可逆，其中 $E$ 为单位矩阵. 若矩阵 $B$ 满足 $(E-(E-A)^(-1))B=A$，则 $B-A=$#fillin[].
#ezexam.solution(show-number: false)[
$-E$. 分析　本题考查可逆矩阵及矩阵运算. 解　由原式得 $B-(E-A)^(-1)B=A$，移项并左乘 $E-A$ 得
$ (E-A)(B-A)=B. $
整理为 $A(B-A)=-A$，由于 $A$ 可逆，左乘 $A^(-1)$ 得 $B-A=-E$. 典型错误　矩阵运算不熟练.
]
]

#ezexam.question(label: n => [2022 数二 16、数三 15])[
设 $A$ 为3阶矩阵，交换 $A$ 的第2行和第3行，再将第2列的−1倍加到第1列，得到矩阵 $mat(-2,1,-1;1,-1,0;-1,0,0)$，则 $A^(-1)$ 的迹 $op("tr")(A^(-1))=$#fillin[].
#ezexam.solution(show-number: false)[
$-1$. 分析　本题考查初等变换、逆矩阵的迹与特征值. 解　用初等矩阵还原，得 $A=mat(-1,1,-1;-1,0,0;0,-1,0)$. 其特征多项式为 $(lambda+1)(lambda-i)(lambda+i)$，所以特征值为−1、$i$、$-i$. 逆矩阵的特征值为−1、$-i$、$i$，相加得 $op("tr")(A^(-1))=-1$. 典型错误　误把初等变换的方向倒置；只考虑实特征值；错误地使用 $op("tr")(A^(-1))=1/op("tr")(A)$，此式一般不成立.
]
]

#ezexam.question(label: n => [2023 数一 5])[
已知 $n$ 阶矩阵 $A,B,C$ 满足 $A B C=O$，$E$ 为 $n$ 阶单位矩阵. 记矩阵 $mat(O,A;B C,E)$、$mat(A B,C;O,E)$、$mat(E,A B;A B,O)$ 的秩分别为 $r_1,r_2,r_3$，则（　）.
#choices([$r_1<=r_2<=r_3$.],[$r_1<=r_3<=r_2$.],[$r_3<=r_1<=r_2$.],[$r_2<=r_1<=r_3$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数一 15])[
已知向量 $bold(alpha)_1=(1,0,1,1)^T$，$bold(alpha)_2=(-1,-1,0,1)^T$，$bold(alpha)_3=(0,1,-1,1)^T$，$bold(beta)=(1,1,1,-1)^T$，$bold(gamma)=k_1 bold(alpha)_1+k_2 bold(alpha)_2+k_3 bold(alpha)_3$. 若 $bold(gamma)^T bold(alpha)_i=bold(beta)^T bold(alpha)_i$（$i=1,2,3$），则 $k_1^2+k_2^2+k_3^2=$#fillin[].
#ezexam.solution(show-number: false)[
$11/9$. 分析　本题考查向量内积、正交向量组及利用正交性求线性组合系数. 解　三个向量两两正交，且 $bold(alpha)_i^"T"bold(alpha)_i=3$，所以
$ bold(beta)^"T"bold(alpha)_i=bold(gamma)^"T"bold(alpha)_i=3k_i. $
计算得与 $bold(beta)$ 的内积依次为 $1,-3,-1$，故 $k_1=1/3,k_2=-1,k_3=-1/3$. 因此 $k_1^2+k_2^2+k_3^2=11/9$. 典型错误　没有注意两两正交，计算过于复杂；内积计算错误.
]
]

#ezexam.question(label: n => [2023 数三 5])[
设 $A,B$ 为 $n$ 阶可逆矩阵，$E$ 为 $n$ 阶单位矩阵，$M^*$ 为矩阵 $M$ 的伴随矩阵，则 $mat(A,E;O,B)^*=$（　）.
#choices([$mat(abs(A)B^*,-B^* A^*;O,abs(B)A^*)$.],[$mat(abs(B)A^*,-A^* B^*;O,abs(A)B^*)$.],[$mat(abs(B)A^*,-B^* A^*;O,abs(A)B^*)$.],[$mat(abs(A)B^*,-A^* B^*;O,abs(B)A^*)$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2023 数二 22、数三 21])[
设矩阵 $A$ 满足：对任意 $x_1,x_2,x_3$ 均有 $A mat(x_1;x_2;x_3)=mat(x_1+x_2+x_3;2x_1-x_2+x_3;x_2-x_3)$.

（1）求 $A$；

（2）求可逆矩阵 $P$ 与对角矩阵 $Lambda$，使 $P^(-1)A P=Lambda$.
#ezexam.solution(show-number: false)[
分析　本题考查线性变换的矩阵表示、特征值与特征向量、矩阵相似对角化.

（1）由矩阵乘法定义，$A=mat(1,1,1;2,-1,1;0,1,-1)$.

（2）特征多项式为 $(lambda-2)(lambda+1)(lambda+2)$，对应特征向量可取 $(4,3,1)^T$、$(-1,0,2)^T$、$(0,-1,1)^T$. 因而
$ P=mat(4,-1,0;3,0,-1;1,2,1), quad Lambda=op("diag")(2,-1,-2), $
即有 $P^(-1)A P=Lambda$. 典型错误　把矩阵 $A$ 写错；求特征值和特征向量时计算错误. 本题只要求可逆矩阵，不要求正交矩阵，没有必要将特征向量单位化.
]
]

#ezexam.question(label: n => [2023 数二 8])[
设 $A,B$ 为 $n$ 阶可逆矩阵，$E$ 为 $n$ 阶单位矩阵，$M^*$ 为矩阵 $M$ 的伴随矩阵，则 $mat(A,E;O,B)^*=$（　）.
#choices([$mat(abs(A)B^*,-B^* A^*;O,abs(B)A^*)$.],[$mat(abs(A)B^*,-A^* B^*;O,abs(B)A^*)$.],[$mat(abs(B)A^*,-B^* A^*;O,abs(A)B^*)$.],[$mat(abs(B)A^*,-A^* B^*;O,abs(A)B^*)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2024 数一 5])[
在空间直角坐标系 $O-x y z$ 中，三张平面 $pi_i:a_i x+b_i y+c_i z=d_i$（$i=1,2,3$）的位置关系如图所示，记 $bold(alpha)_i=(a_i,b_i,c_i)$，$bold(beta)_i=(a_i,b_i,c_i,d_i)$. 若 $r(mat(delim:"[",bold(alpha)_1;bold(alpha)_2;bold(alpha)_3))=m$，$r(mat(delim:"[",bold(beta)_1;bold(beta)_2;bold(beta)_3))=n$，则（　）.
#import "@preview/cetz:0.5.2"
#cetz.canvas({
 import cetz.draw: *
 line((0,0),(1,-0.6),(3.4,-0.6),(2.4,0),close:true)
 line((0,0),(1,-0.6),(3.2,0.6),(2.2,1.2),close:true)
 line((0,0),(1,-0.6),(2,1.6),(1,2.2),close:true)
 line((0,0),(2.4,0),stroke:(dash:"dashed"))
 content((2.45,-0.33),$pi_1$);content((2.45,0.7),$pi_2$);content((1.18,1.55),$pi_3$)
})
#choices([$m=1,n=2$],[$m=n=2$],[$m=2,n=3$],[$m=n=3$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2024 数一 7])[
设 $A$ 是秩为2的3阶矩阵，$bold(alpha)$ 是满足 $A bold(alpha)=bold(0)$ 的非零向量. 若对满足 $bold(beta)^"T" bold(alpha)=0$ 的3维列向量 $bold(beta)$，均有 $A bold(beta)=bold(beta)$，则（　）.
#choices([$A^3$ 的迹为2.],[$A^3$ 的迹为5.],[$A^3$ 的迹为8.],[$A^3$ 的迹为9.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2024 数一 15])[
设实矩阵 $A=mat(delim:"[",a+1,a;a,a)$. 若对任意实向量 $bold(alpha)=mat(delim:"[",x_1;x_2)$，$bold(beta)=mat(delim:"[",y_1;y_2)$，$(bold(alpha)^"T" A bold(beta))^2<=bold(alpha)^"T" A bold(alpha) dot bold(beta)^"T" A bold(beta)$ 都成立，则 $a$ 的取值范围是#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$[0,+infinity)$.
]
]

#ezexam.question(label: n => [2024 数一 21])[
已知数列 $\{x_n\}$，$\{y_n\}$，$\{z_n\}$ 满足 $x_0=-1,y_0=0,z_0=2$，且
$ cases(x_n=-2x_(n-1)+2z_(n-1),y_n=-2y_(n-1)-2z_(n-1),z_n=-6x_(n-1)-3y_(n-1)+3z_(n-1))， $
记 $bold(alpha)_n=mat(delim:"[",x_n;y_n;z_n)$，写出满足 $bold(alpha)_n=A bold(alpha)_(n-1)$ 的矩阵 $A$，并求 $A^n$ 及 $x_n,y_n,z_n$（$n=1,2,dots$）.
#ezexam.solution(show-number: false)[
解　由题设得
$ mat(delim:"[",x_n;y_n;z_n)=mat(delim:"[",-2,0,2;0,-2,-2;-6,-3,3) mat(delim:"[",x_(n-1);y_(n-1);z_(n-1))， $
得矩阵 $A=mat(delim:"[",-2,0,2;0,-2,-2;-6,-3,3)$ 满足 $bold(alpha)_n=A bold(alpha)_(n-1)$. 因为
$ abs(lambda E-A)=abs(mat(delim:"[",lambda+2,0,-2;0,lambda+2,2;6,3,lambda-3))=lambda(lambda-1)(lambda+2)， $
所以矩阵 $A$ 的特征值为 $lambda_1=0,lambda_2=1,lambda_3=-2$. 当 $lambda_1=0$ 时，解方程组 $(0E-A)bold(x)=bold(0)$，得特征向量 $bold(xi)_1=mat(delim:"[",1;-1;1)$；
当 $lambda_2=1$ 时，解方程组 $(E-A)bold(x)=bold(0)$，得特征向量 $bold(xi)_2=mat(delim:"[",2;-2;3)$；
当 $lambda_3=-2$ 时，解方程组 $(-2E-A)bold(x)=bold(0)$，得特征向量 $bold(xi)_3=mat(delim:"[",-1;2;0)$. 令 $P=(bold(xi)_1,bold(xi)_2,bold(xi)_3)=mat(delim:"[",1,2,-1;-1,-2,2;1,3,0)$，则
$ P^(-1) A P=mat(delim:"[",0,0,0;0,1,0;0,0,-2)， $
即 $A=P mat(delim:"[",0,0,0;0,1,0;0,0,-2)P^(-1)$，从而得
$ A^n=P mat(delim:"[",0,0,0;0,1,0;0,0,-2)^n P^(-1) $
$ =mat(delim:"[",1,2,-1;-1,-2,2;1,3,0) mat(delim:"[",0,0,0;0,1,0;0,0,(-2)^n) mat(delim:"[",6,3,-2;-2,-1,1;1,1,0) $
$ =mat(delim:"[",-4-(-2)^n,-2-(-2)^n,2;4-(-2)^(n+1),2-(-2)^(n+1),-2;-6,-3,3). $
由递推式 $bold(alpha)_n=A bold(alpha)_(n-1)$ 知 $bold(alpha)_n=A^n bold(alpha)_0$，其中 $bold(alpha)_0=mat(delim:"[",-1;0;2)$，所以
$ bold(alpha)_n=A^n bold(alpha)_0=mat(delim:"[",-4-(-2)^n,-2-(-2)^n,2;4-(-2)^(n+1),2-(-2)^(n+1),-2;-6,-3,3) mat(delim:"[",-1;0;2) $
$ =mat(delim:"[",8+(-2)^n;-8+(-2)^(n+1);12). $
故 $x_n=8+(-2)^n$，$y_n=-8+(-2)^(n+1)$，$z_n=12$（$n=1,2,dots$）.
]
]

#ezexam.question(label: n => [2024 数二 8、数三 6])[
设 $A$ 为3阶矩阵，$P=mat(1,0,0;0,1,0;1,0,1)$. 若 $P^"T" A P^2=mat(a+2c,0,c;0,b,0;2c,0,c)$，则 $A=$（　）.
#choices([$mat(c,0,0;0,a,0;0,0,b)$],[$mat(b,0,0;0,c,0;0,0,a)$],[$mat(a,0,0;0,b,0;0,0,c)$],[$mat(c,0,0;0,b,0;0,0,a)$])
#ezexam.solution(show-number: false)[
C.
]
]

#ezexam.question(label: n => [2024 数三 15])[
设 $A$ 为3阶矩阵，$A^*$ 为 $A$ 的伴随矩阵，$E$ 为3阶单位矩阵. 若 $r(2E-A)=1$，$r(E+A)=2$，则 $abs(A^*)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$16$.
]
]

#ezexam.question(label: n => [2024 数二 9])[
设 $A$ 为4阶矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $A(A-A^*)=O$，且 $A!=A^*$，则 $r(A)$ 取值为（　）.
#choices([0或1.],[1或3.],[2或3.],[1或2.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2025 数一 7])[
设 $n$ 阶矩阵 $A,B,C$ 满足 $r(A)+r(B)+r(C)=r(A B C)+2n$，给出下列四个结论：

① $r(A B C)+n=r(A B)+r(C)$；② $r(A B)+n=r(A)+r(B)$；

③ $r(A)=r(B)=r(C)=n$；④ $r(A B)=r(B C)=n$. 其中正确结论的序号是（　）.
#choices([①②.],[①③.],[②④.],[③④.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2025 数三 5])[
已知 $A$ 是 $m times n$ 矩阵，$bold(beta)$ 是 $m$ 维非零列向量，若 $A$ 有 $k$ 阶非零子式，则（　）.
#choices([当 $k=m$ 时，$A bold(x)=bold(beta)$ 有解.],[当 $k=m$ 时，$A bold(x)=bold(beta)$ 无解.],[当 $k<m$ 时，$A bold(x)=bold(beta)$ 有解.],[当 $k<m$ 时，$A bold(x)=bold(beta)$ 无解.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2025 数二 9])[
下列矩阵中，可以经过若干初等行变换得到矩阵 $mat(1,1,0,1;0,0,1,2;0,0,0,0)$ 的是（　）.
#choices([$mat(1,1,0,1;1,2,1,3;2,3,1,4)$],[$mat(1,1,0,1;1,1,2,5;1,1,1,3)$],[$mat(1,0,0,1;0,1,0,3;0,1,0,0)$],[$mat(1,1,2,3;1,1,2,3;2,3,4,6)$])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2025 数二 10])[
设3阶矩阵 $A,B$ 满足 $r(A B)=r(B A)+1$，则（　）.
#choices([方程组 $(A+B)bold(x)=bold(0)$ 只有零解.],[方程组 $A bold(x)=bold(0)$ 与方程组 $B bold(x)=bold(0)$ 均只有零解.],[方程组 $A bold(x)=bold(0)$ 与方程组 $B bold(x)=bold(0)$ 没有公共非零解.],[方程组 $A B A bold(x)=bold(0)$ 与方程组 $B A B bold(x)=bold(0)$ 有公共非零解.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2026 数一 5、数二 8])[
单位矩阵经过若干次互换两行得到的矩阵称为置换矩阵. 设 $A$ 为 $n$ 阶置换矩阵，$A^*$ 为 $A$ 的伴随矩阵，则（　）.
#choices([$A^*$ 为置换矩阵.],[$A^(-1)$ 为置换矩阵.],[$A^(-1)=A^*$.],[$A^(-1)=-A^*$. ])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2026 数二 9、数三 5])[
设矩阵 $A=mat(1,0,1;0,0,1;1,1,3;1,1,1)$，$C=mat(2,0;1,1;1,1;a,b)$. 若存在矩阵 $B$ 满足 $A B=C$，则（　）.
#choices([$a=-1,b=-1$.],[$a=2,b=2$.],[$a=-1,b=2$.],[$a=2,b=-1$.])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2026 数三 6])[
设 $A$ 为3阶非零矩阵，$A^*$ 为 $A$ 的伴随矩阵. 若 $A^*=-2A$，则 $A^2=$（　）.
#choices([$mat(-4,0,0;0,-4,0;0,0,-4)$],[$mat(-4,0,0;0,-4,0;0,0,4)$],[$mat(-4,0,0;0,4,0;0,0,4)$],[$mat(4,0,0;0,4,0;0,0,4)$])
#ezexam.solution(show-number: false)[
D.
]
]
