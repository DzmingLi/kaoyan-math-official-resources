#import "../../template.typ": collection
#show: collection.with(title: "多元函数求导法则分类汇编", subject: "多元函数求导法则")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(true)

= 历年真题：多元函数求导法则

#ezexam.question(label: n => [1991 数一 1（2）、数二 1（2）])[
由方程 $x y z+sqrt(x^2+y^2+z^2)=sqrt(2)$ 所确定的函数 $z=z(x,y)$ 在点 $(1,0,-1)$ 处的全微分 $dif z=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
令 $F=x y z+sqrt(x^2+y^2+z^2)-sqrt(2)$，则该点处 $F_x=1/sqrt(2)$，$F_y=-1$，$F_z=-1/sqrt(2)$. 由 $F_x dif x+F_y dif y+F_z dif z=0$，得 $dif z=dif x-sqrt(2) dif y$.
]
]

#ezexam.question(label: n => [1991 数五 6])[
已知 $x y=x f(z)+y g(z)$，$x f'(z)+y g'(z)!=0$，其中 $z=z(x,y)$ 是 $x$ 和 $y$ 的函数，求证
$ [x-g(z)](partial z)/(partial x)=[y-f(z)](partial z)/(partial y). $
#ezexam.solution(show-number: false)[
*证一* 分别对 $x,y$ 求偏导数，得
$ y-f(z)=[x f'(z)+y g'(z)]z_x, quad x-g(z)=[x f'(z)+y g'(z)]z_y. $
因公共系数非零，可分别解出
$ z_x=(y-f(z))/(x f'(z)+y g'(z)), quad z_y=(x-g(z))/(x f'(z)+y g'(z)). $
交叉相乘即得待证等式.

*证二* 直接将求导所得两式分别乘以 $z_y,z_x$，右侧相等，所以 $[y-f(z)]z_y=[x-g(z)]z_x$.
]
]

#ezexam.question(label: n => [1993 数四 3、数五 3])[
设 $z=f(x,y)$ 是由方程 $z-y-x+x e^(z-y-x)=0$ 所确定的二元函数，求 $dif z$.
#ezexam.solution(show-number: false)[
将方程两边微分，得
$ dif z-dif y-dif x+e^(z-y-x)dif x+x e^(z-y-x)(dif z-dif y-dif x)=0. $
整理得
$ dif z=(1+(x-1)e^(z-y-x))/(1+x e^(z-y-x))dif x+dif y. $
]
]

#ezexam.question(label: n => [1999 数一 3])[
设 $y=y(x),z=z(x)$ 是由方程 $z=x f(x+y)$ 和 $F(x,y,z)=0$ 所确定的函数，其中 $f$ 和 $F$ 分别具有一阶连续导数和一阶连续偏导数，求 $frac(dif z,dif x)$.
#ezexam.solution(show-number: false)[
分别在 $z=x f(x+y)$ 和 $F(x,y,z)=0$ 的两端对 $x$ 求导，得
$ cases(frac(dif z,dif x)=f+x(1+frac(dif y,dif x))f' & quad "（2分）",F_x+F_y frac(dif y,dif x)+F_z frac(dif z,dif x)=0 & quad "（3分）"). $
整理后得
$ cases(-x f'frac(dif y,dif x)+frac(dif z,dif x)=f+x f',F_y frac(dif y,dif x)+F_z frac(dif z,dif x)=-F_x). $
由此解得
$ frac(dif z,dif x)=frac((f+x f')F_y-x f'F_x,F_y+x f'F_z) quad (F_y+x f'F_z!=0). quad "（5分）" $
注：不写出条件 $F_y+x f'F_z!=0$ 不扣分.
]
]

#ezexam.question(label: n => [2002 数三 4、数四 4])[
设函数 $u=f(x,y,z)$ 有连续偏导数，且 $z=z(x,y)$ 由方程 $x e^x-y e^y=z e^z$ 所确定，求 $dif u$.
#ezexam.solution(show-number: false)[
*解法1* 设 $F(x,y,z)=x e^x-y e^y-z e^z$，则
$ F'_x=(x+1)e^x, quad F'_y=-(y+1)e^y, quad F'_z=-(z+1)e^z. $
故
$ (partial z)/(partial x)=-F'_x/F'_z=(x+1)/(z+1)e^(x-z), \
(partial z)/(partial y)=-F'_y/F'_z=-(y+1)/(z+1)e^(y-z), $
而
$ (partial u)/(partial x)=f'_x+f'_z (partial z)/(partial x)=f'_x+f'_z (x+1)/(z+1)e^(x-z), \
(partial u)/(partial y)=f'_y+f'_z (partial z)/(partial y)=f'_y-f'_z (y+1)/(z+1)e^(y-z), $
所以
$ dif u&=(partial u)/(partial x)dif x+(partial u)/(partial y)dif y \
&=(f'_x+f'_z (x+1)/(z+1)e^(x-z))dif x+(f'_y-f'_z (y+1)/(z+1)e^(y-z))dif y. $
*解法2* 在 $x e^x-y e^y=z e^z$ 两边微分，得
$ e^x dif x+x e^x dif x-e^y dif y-y e^y dif y=e^z dif z+z e^z dif z, $
故 $dif z=((1+x)e^x dif x-(1+y)e^y dif y)/((1+z)e^z)$. 由 $u=f(x,y,z)$，得 $dif u=f'_x dif x+f'_y dif y+f'_z dif z$，故
$ dif u=(f'_x+f'_z (x+1)/(z+1)e^(x-z))dif x+(f'_y-f'_z (y+1)/(z+1)e^(y-z))dif y. $
]
]

#ezexam.question(label: n => [2004 数二 4])[
设函数 $z=z(x,y)$ 由方程 $z=e^(2x-3z)+2y$ 确定，则 $3(partial z)/(partial x)+(partial z)/(partial y)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
2.
]
]

#ezexam.question(label: n => [2005 数一 10])[
设有三元方程 $x y-z ln y+e^(x z)=1$，根据隐函数存在定理，存在点 $(0,1,1)$ 的一个邻域，在此邻域内该方程
#choices([只能确定一个具有连续偏导数的隐函数 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $y=y(x,z)$ 和 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $x=x(y,z)$ 和 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $x=x(y,z)$ 和 $y=y(x,z)$.])
#ezexam.solution(show-number: false)[
D.
]
]

#ezexam.question(label: n => [2008 数三 16、数四 18])[
设 $z=z(x,y)$ 是由方程 $x^2+y^2-z=phi(x+y+z)$ 所确定的函数，其中 $phi$ 具有二阶导数，且 $phi'!=-1$.

（Ⅰ）求 $dif z$；

（Ⅱ）记 $u(x,y)=1/(x-y)((partial z)/(partial x)-(partial z)/(partial y))$，求 $(partial u)/(partial x)$.
#ezexam.solution(show-number: false)[
解法1　（Ⅰ）设 $F(x,y,z)=x^2+y^2-z-phi(x+y+z)$，则有
$ F'_x=2x-phi', quad F'_y=2y-phi', quad F'_z=-1-phi', $
由公式
$ (partial z)/(partial x)=-F'_x/F'_z, quad (partial z)/(partial y)=-F'_y/F'_z, $
得
$ (partial z)/(partial x)=(2x-phi')/(1+phi'), quad (partial z)/(partial y)=(2y-phi')/(1+phi'), $
所以
$ dif z=(partial z)/(partial x)dif x+(partial z)/(partial y)dif y=1/(1+phi')[(2x-phi')dif x+(2y-phi')dif y]. $
（Ⅱ）由于 $u(x,y)=2/(1+phi')$，所以
$ (partial u)/(partial x)=-2/(1+phi')^2 (1+(partial z)/(partial x))phi''=-(2(2x+1)phi'')/(1+phi')^3. $
解法2　（Ⅰ）对等式
$ x^2+y^2-z=phi(x+y+z) $
两端求微分得
$ 2x dif x+2y dif y-dif z=phi' dot (dif x+dif y+dif z), $
解出 $dif z$ 得
$ dif z=(2x-phi')/(1+phi')dif x+(2y-phi')/(1+phi')dif y. $
（Ⅱ）同解法1.
]
]

#ezexam.question(label: n => [2010 数一 2、数二 5])[
设函数 $z=z(x,y)$ 由方程 $F(y/x,z/x)=0$ 确定，其中 $F$ 为可微函数，且 $F'_2!=0$，则 $x(partial z)/(partial x)+y(partial z)/(partial y)=$
#choices([$x$.],[$z$.],[$-x$.],[$-z$.])
#ezexam.solution(show-number: false)[
B.
]
]

#ezexam.question(label: n => [2013 数三 10])[
设函数 $z=z(x,y)$ 由方程 $(z+y)^x=x y$ 确定，则 $(partial z)/(partial x)|_((1,2))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$2(1-ln 2)$.
]
]

#ezexam.question(label: n => [2014 数二 11])[
设 $z=z(x,y)$ 是由方程 $e^(2y z)+x+y^2+z=7/4$ 确定的函数，则 $dif z|_((1/2,1/2))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1/2(dif x+dif y)$.
]
]

#ezexam.question(label: n => [2015 数一 11])[
若函数 $z=z(x,y)$ 由方程 $e^z+x y z+x+cos x=2$ 确定，则 $dif z|_((0,1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-dif x$.
]
]

#ezexam.question(label: n => [2015 数二 13、数三 11])[
若函数 $z=z(x,y)$ 由方程 $e^(x+2y+3z)+x y z=1$ 确定，则 $dif z|_((0,0))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-1/3 dif x-2/3 dif y$.
]
]

#ezexam.question(label: n => [2016 数一 11、数三 11])[
设函数 $f(u,v)$ 可微，$z=z(x,y)$ 由方程 $(x+1)z-y^2=x^2 f(x-z,y)$ 确定，则 $dif z|_((0,1))=$ #fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$-dif x+2dif y$.
]
]

#ezexam.question(label: n => [2018 数二 13])[
设函数 $z=z(x,y)$ 由方程 $ln z+e^(z-1)=x y$ 确定，则 $lr((partial z)/(partial x) bar.v)_(2,1/2)=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/4$.
]
]

#ezexam.question(label: n => [2021 数二 13])[
设函数 $z=z(x,y)$ 由方程 $(x+1)z+y ln z-arctan(2x y)=1$ 确定，则 $(partial z)/(partial x)|_((0,2))=$#fillin[].
#ezexam.solution(show-number: false)[
$1$.
]
]

#ezexam.question(label: n => [2023 数二 13])[
设函数 $z=z(x,y)$ 由 $e^z+x z=2x-y$ 确定，则 $(partial^2 z)/(partial x^2)|_((1,1))=$#fillin[].
#ezexam.solution(show-number: false)[
$-3/2$. 分析　本题考查隐函数求导. 解　令 $x=y=1$，得 $e^z+z=1$，其左端严格递增，所以 $z=0$. 两边对 $x$ 求偏导，得 $e^z z_x+z+x z_x=2$，代入 $(1,1,0)$ 得 $z_x=1$. 再次求导得 $e^z z_x^2+e^z z_(x x)+2z_x+x z_(x x)=0$，代入得 $z_(x x)=-3/2$. 典型错误　二阶偏导计算错误；解代数方程时计算出错.
]
]

#ezexam.question(label: n => [2024 数三 18])[
设函数 $z=z(x,y)$ 由方程 $z+e^x-y ln(1+z^2)=0$ 确定，求 $((partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2))|_((0,0))$.
#ezexam.solution(show-number: false)[
解　将 $x=0,y=0$ 代入方程 $z+e^x-y ln(1+z^2)=0$，得 $z(0,0)=-1$. 在方程 $z+e^x=y ln(1+z^2)$ 的两边对 $x$ 求偏导数，得
$ (partial z)/(partial x)+e^x=(2y z)/(1+z^2)(partial z)/(partial x)， $
因此 $(partial z)/(partial x)|_((0,0))=-1$. 在方程 $z+e^x=y ln(1+z^2)$ 的两边对 $y$ 求偏导数，得
$ (partial z)/(partial y)=ln(1+z^2)+(2y z)/(1+z^2)(partial z)/(partial y)， $
因此 $(partial z)/(partial y)|_((0,0))=ln 2$. 在方程 $(partial z)/(partial x)+e^x=(2y z)/(1+z^2)(partial z)/(partial x)$ 的两边对 $x$ 求偏导数，得
$ (partial^2 z)/(partial x^2)+e^x=(2y z)/(1+z^2)(partial^2 z)/(partial x^2)+(2y(1-z^2))/((1+z^2)^2)((partial z)/(partial x))^2， $
因此 $(partial^2 z)/(partial x^2)|_((0,0))=-1$. 在方程 $(partial z)/(partial y)=ln(1+z^2)+(2y z)/(1+z^2)(partial z)/(partial y)$ 的两边对 $y$ 求偏导数，得
$ (partial^2 z)/(partial y^2)=(4z)/(1+z^2)(partial z)/(partial y)+(2y(1-z^2))/((1+z^2)^2)((partial z)/(partial y))^2+(2y z)/(1+z^2)(partial^2 z)/(partial y^2)， $
因此 $(partial^2 z)/(partial y^2)|_((0,0))=-2ln 2$. 综上可知，$((partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2))|_((0,0))=-1-2ln 2$.
]
]

#ezexam.question(label: n => [2025 数三 14])[
已知函数 $z=z(x,y)$ 由 $z+ln z-integral_y^x t e^(-t^2) dif t=1$ 确定，则 $(partial^2 z)/(partial x^2)|_((1,1))=$#fillin(len: 4em)[].
#ezexam.solution(show-number: false)[
$1/(8e^2)$.
]
]

#ezexam.question(label: n => [2025 数二 1])[
设函数 $z=z(x,y)$ 由 $z+ln z-integral_y^x e^(-t^2) dif t=0$ 确定，则 $(partial z)/(partial x)+(partial z)/(partial y)=$（　）.
#choices([$z/(z+1)(e^(-x^2)-e^(-y^2))$],[$z/(z+1)(e^(-x^2)+e^(-y^2))$],[$-z/(z+1)(e^(-x^2)-e^(-y^2))$],[$-z/(z+1)(e^(-x^2)+e^(-y^2))$])
#ezexam.solution(show-number: false)[
A.
]
]

#ezexam.question(label: n => [2026 数一 1、数二 3、数三 2])[
设函数 $z=z(x,y)$ 由方程 $x-a z=e^(y+a z)$（$a$ 是非零常数）确定，则（　）.
#choices([$(partial z)/(partial x)-(partial z)/(partial y)=1/a$],[$(partial z)/(partial x)+(partial z)/(partial y)=1/a$],[$(partial z)/(partial x)-(partial z)/(partial y)=-1/a$],[$(partial z)/(partial x)+(partial z)/(partial y)=-1/a$])
#ezexam.solution(show-number: false)[
A.
]
]
