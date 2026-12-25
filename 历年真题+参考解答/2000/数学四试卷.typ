#import "../template.typ": exam
#show: exam.with(year: 2000, subject: "四", title: "2000年全国硕士研究生入学考试")
#import "@preview/ezexam:0.3.1" as ezexam
#ezexam.mode-state.update(ezexam.HANDOUTS)
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)


= 一、填空题（本题共5小题，每小题3分，满分15分）
#ezexam.counter-question.step()

（1）$integral frac(arcsin sqrt(x),sqrt(x))dif x=$ #fillin(len: 3em)[].


（2）若 $a>0,b>0$ 均为常数，则 $lim_(x->0)(frac(a^x+b^x,2))^(3/x)=$ #fillin(len: 3em)[].


（3）设 $alpha=(1,0,-1)^T$，矩阵 $A=alpha alpha^T$，$n$ 为正整数，则 $|a E-A^n|=$ #fillin(len: 3em)[].


（4）已知四阶矩阵 $A$ 相似于 $B$，$A$ 的特征值为2，3，4，5.$E$ 为四阶单位矩阵，则 $|B-E|=$ #fillin(len: 3em)[].


（5）假设随机变量 $X$ 在区间 $[-1,2]$ 上服从均匀分布，随机变量
$ Y=cases(1 quad "若" X>0,0 quad "若" X=0,-1 quad "若" X<0), $
则方差 $D Y=$ #fillin(len: 3em)[].


= 二、选择题（本题共5小题，每小题3分，满分15分）
#ezexam.counter-question.step()

（1）设对任意的 $x$，总有 $phi(x)<=f(x)<=g(x)$，且 $lim_(x->infinity)[g(x)-phi(x)]=0$，则 $lim_(x->infinity)f(x)$（　）.
#choices[存在且一定等于零.][存在但不一定为零.][一定不存在.][不一定存在.]


（2）设函数 $f(x)$ 在点 $x=a$ 处可导，则函数 $|f(x)|$ 在点 $x=a$ 处不可导的充分条件是（　）.
#choices[$f(a)=0$ 且 $f'(a)=0$.][$f(a)=0$ 且 $f'(a)!=0$.][$f(a)>0$ 且 $f'(a)>0$.][$f(a)<0$ 且 $f'(a)<0$.]


（3）设 $alpha_1,alpha_2,alpha_3$ 是四元非齐次线性方程组 $A X=b$ 的三个解向量，且秩$(A)=3$，$alpha_1=(1,2,3,4)^T$，$alpha_2+alpha_3=(0,1,2,3)^T$，$c$ 表示任意常数，则线性方程组 $A X=b$ 的通解 $X=$（　）.
#choices[$mat(1;2;3;4)+c mat(1;1;1;1)$.][$mat(1;2;3;4)+c mat(0;1;2;3)$.][$mat(1;2;3;4)+c mat(2;3;4;5)$.][$mat(1;2;3;4)+c mat(3;4;5;6)$.]


（4）设 $A,B,C$ 三个事件两两独立，则 $A,B,C$ 相互独立的充分必要条件是（　）.
#choices[$A$ 与 $B C$ 独立.][$A B$ 与 $A union C$ 独立.][$A B$ 与 $A C$ 独立.][$A union B$ 与 $A union C$ 独立.]


（5）在电炉上安装了4个温控器，其显示温度的误差是随机的.在使用过程中，只要有两个温控器显示的温度不低于临界温度 $t_0$，电炉就断电.以 $E$ 表示事件“电炉断电”，设 $T_((1))<=T_((2))<=T_((3))<=T_((4))$ 为4个温控器显示的按递增顺序排列的温度值，则事件 $E$ 等于事件（　）.
#choices[${T_((1))>=t_0}$.][${T_((2))>=t_0}$.][${T_((3))>=t_0}$.][${T_((4))>=t_0}$.]


#ezexam.question(label: n => [三、])[
（本题满分6分）已知 $Z=u^v$，$u=ln sqrt(x^2+y^2)$，$v=arctan frac(y,x)$，求 $dif Z$.



]

#ezexam.question(label: n => [四、])[
（本题满分6分）计算 $I=integral_1^(+infinity)frac(dif x,e^(1+x)+e^(3-x))$.



]

#ezexam.question(label: n => [五、])[
（本题满分6分）假设某企业在两个相互分割的市场上出售同一种产品，两个市场的需求函数分别是
$ p_1=18-2Q_1,quad p_2=12-Q_2, $
其中 $p_1$ 和 $p_2$ 分别表示该产品在两个市场的价格（单位：万元/吨），$Q_1$ 和 $Q_2$ 分别表示该产品在两个市场的销售量（即需求量，单位：吨），并且该企业生产这种产品的总成本函数是
$ C=2Q+5, $
其中 $Q$ 表示该产品在两个市场的销售总量，即 $Q=Q_1+Q_2$.

（1）如果该企业实行价格差别策略，试确定两个市场上该产品的销售量和价格，使该企业获得最大利润；

（2）如果该企业实行价格无差别策略，试确定两个市场上该产品的销售量及其统一的价格，使该企业的总利润最大化；并比较两种价格策略下的总利润大小.



]

#ezexam.question(label: n => [六、])[
（本题满分7分）求函数 $y=(x-1)e^(pi/2+arctan x)$ 的单调区间和极值，并求该函数图形的渐近线.



]

#ezexam.question(label: n => [七、])[
（本题满分6分）设
$ f(x,y)=cases(x^2 y quad "若" 1<=x<=2 comma 0<=y<=x,0 quad "其他"). $
求 $integral.double_D f(x,y)dif x dif y$，其中 $D={(x,y)|x^2+y^2>=2x}$.



]

#ezexam.question(label: n => [八、])[
（本题满分6分）设函数 $f(x)$ 在 $[0,pi]$ 上连续，且 $integral_0^pi f(x)dif x=0$，$integral_0^pi f(x)cos x dif x=0$.试证明：在 $(0,pi)$ 内至少存在两个不同的点 $xi_1,xi_2$，使 $f(xi_1)=f(xi_2)=0$.



]

#ezexam.question(label: n => [九、])[
（本题满分8分）设向量组 $alpha_1=(a,2,10)^T,alpha_2=(-2,1,5)^T,alpha_3=(-1,1,4)^T,beta=(1,b,c)^T$.试问：当 $a,b,c$ 满足什么条件时，

（1）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，且表示唯一？

（2）$beta$ 不能由 $alpha_1,alpha_2,alpha_3$ 线性表出？

（3）$beta$ 可由 $alpha_1,alpha_2,alpha_3$ 线性表出，但表示不唯一？并求出一般表达式.



]

#ezexam.question(label: n => [十、])[
（本题满分9分）设矩阵 $A=mat(1,-1,1;x,4,y;-3,-3,5)$，已知 $A$ 有三个线性无关的特征向量，$lambda=2$ 是 $A$ 的二重特征值.试求可逆矩阵 $P$，使得 $P^(-1)A P$ 为对角形矩阵.



]

#ezexam.question(label: n => [十一、])[
（本题满分8分）设二维随机变量 $(X,Y)$ 的密度函数为
$ f(x,y)=frac(1,2)[phi_1(x,y)+phi_2(x,y)], $
其中 $phi_1(x,y)$ 和 $phi_2(x,y)$ 都是二维正态密度函数，且它们对应的二维随机变量的相关系数分别为 $frac(1,3)$ 和 $-frac(1,3)$，它们的边缘密度函数所对应的随机变量的数学期望都是零，方差都是1.

（1）求随机变量 $X$ 和 $Y$ 的密度函数 $f_1(x)$ 和 $f_2(y)$，及 $X$ 和 $Y$ 的相关系数 $rho$（可以直接利用二维正态密度的性质）.

（2）问 $X$ 和 $Y$ 是否独立？为什么？



]

#ezexam.question(label: n => [十二、])[
（本题满分8分）设 $A,B$ 是二随机事件；随机变量
$ X=cases(1 quad "若" A "出现",-1 quad "若" A "不出现"),quad Y=cases(1 quad "若" B "出现",-1 quad "若" B "不出现"), $
试证明随机变量 $X$ 和 $Y$ 不相关的充分必要条件是 $A$ 与 $B$ 相互独立.


]
