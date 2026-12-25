#import "../../template.typ": collection
#show: collection.with(title: "多元函数求导法则分类汇编", subject: "多元函数求导法则")
#import "@preview/ezexam:0.3.1" as ezexam
#import "@preview/cetz:0.5.2"
#let choices = ezexam.choices.with(r-gap: 1.3em)
#let fillin = ezexam.fillin.with(placeholder: [])
#ezexam.answer-state.update(false)

= 历年真题：多元函数求导法则

#ezexam.question(label: n => [1991 数一 1（2）、数二 1（2）])[
由方程 $x y z+sqrt(x^2+y^2+z^2)=sqrt(2)$ 所确定的函数 $z=z(x,y)$ 在点 $(1,0,-1)$ 处的全微分 $dif z=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [1991 数五 6])[
已知 $x y=x f(z)+y g(z)$，$x f'(z)+y g'(z)!=0$，其中 $z=z(x,y)$ 是 $x$ 和 $y$ 的函数，求证
$ [x-g(z)](partial z)/(partial x)=[y-f(z)](partial z)/(partial y). $
]

#ezexam.question(label: n => [1993 数四 3、数五 3])[
设 $z=f(x,y)$ 是由方程 $z-y-x+x e^(z-y-x)=0$ 所确定的二元函数，求 $dif z$.
]

#ezexam.question(label: n => [1999 数一 3])[
设 $y=y(x),z=z(x)$ 是由方程 $z=x f(x+y)$ 和 $F(x,y,z)=0$ 所确定的函数，其中 $f$ 和 $F$ 分别具有一阶连续导数和一阶连续偏导数，求 $frac(dif z,dif x)$.
]

#ezexam.question(label: n => [2002 数三 4、数四 4])[
设函数 $u=f(x,y,z)$ 有连续偏导数，且 $z=z(x,y)$ 由方程 $x e^x-y e^y=z e^z$ 所确定，求 $dif u$.
]

#ezexam.question(label: n => [2004 数二 4])[
设函数 $z=z(x,y)$ 由方程 $z=e^(2x-3z)+2y$ 确定，则 $3(partial z)/(partial x)+(partial z)/(partial y)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2005 数一 10])[
设有三元方程 $x y-z ln y+e^(x z)=1$，根据隐函数存在定理，存在点 $(0,1,1)$ 的一个邻域，在此邻域内该方程
#choices([只能确定一个具有连续偏导数的隐函数 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $y=y(x,z)$ 和 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $x=x(y,z)$ 和 $z=z(x,y)$.],[可确定两个具有连续偏导数的隐函数 $x=x(y,z)$ 和 $y=y(x,z)$.])
]

#ezexam.question(label: n => [2008 数三 16、数四 18])[
设 $z=z(x,y)$ 是由方程 $x^2+y^2-z=phi(x+y+z)$ 所确定的函数，其中 $phi$ 具有二阶导数，且 $phi'!=-1$.

（Ⅰ）求 $dif z$；

（Ⅱ）记 $u(x,y)=1/(x-y)((partial z)/(partial x)-(partial z)/(partial y))$，求 $(partial u)/(partial x)$.
]

#ezexam.question(label: n => [2010 数一 2、数二 5])[
设函数 $z=z(x,y)$ 由方程 $F(y/x,z/x)=0$ 确定，其中 $F$ 为可微函数，且 $F'_2!=0$，则 $x(partial z)/(partial x)+y(partial z)/(partial y)=$
#choices([$x$.],[$z$.],[$-x$.],[$-z$.])
]

#ezexam.question(label: n => [2013 数三 10])[
设函数 $z=z(x,y)$ 由方程 $(z+y)^x=x y$ 确定，则 $(partial z)/(partial x)|_((1,2))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2014 数二 11])[
设 $z=z(x,y)$ 是由方程 $e^(2y z)+x+y^2+z=7/4$ 确定的函数，则 $dif z|_((1/2,1/2))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数一 11])[
若函数 $z=z(x,y)$ 由方程 $e^z+x y z+x+cos x=2$ 确定，则 $dif z|_((0,1))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2015 数二 13、数三 11])[
若函数 $z=z(x,y)$ 由方程 $e^(x+2y+3z)+x y z=1$ 确定，则 $dif z|_((0,0))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2016 数一 11、数三 11])[
设函数 $f(u,v)$ 可微，$z=z(x,y)$ 由方程 $(x+1)z-y^2=x^2 f(x-z,y)$ 确定，则 $dif z|_((0,1))=$ #fillin(len: 4em)[].
]

#ezexam.question(label: n => [2018 数二 13])[
设函数 $z=z(x,y)$ 由方程 $ln z+e^(z-1)=x y$ 确定，则 $lr((partial z)/(partial x) bar.v)_(2,1/2)=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2021 数二 13])[
设函数 $z=z(x,y)$ 由方程 $(x+1)z+y ln z-arctan(2x y)=1$ 确定，则 $(partial z)/(partial x)|_((0,2))=$#fillin[].
]

#ezexam.question(label: n => [2023 数二 13])[
设函数 $z=z(x,y)$ 由 $e^z+x z=2x-y$ 确定，则 $(partial^2 z)/(partial x^2)|_((1,1))=$#fillin[].
]

#ezexam.question(label: n => [2024 数三 18])[
设函数 $z=z(x,y)$ 由方程 $z+e^x-y ln(1+z^2)=0$ 确定，求 $((partial^2 z)/(partial x^2)+(partial^2 z)/(partial y^2))|_((0,0))$.
]

#ezexam.question(label: n => [2025 数三 14])[
已知函数 $z=z(x,y)$ 由 $z+ln z-integral_y^x t e^(-t^2) dif t=1$ 确定，则 $(partial^2 z)/(partial x^2)|_((1,1))=$#fillin(len: 4em)[].
]

#ezexam.question(label: n => [2025 数二 1])[
设函数 $z=z(x,y)$ 由 $z+ln z-integral_y^x e^(-t^2) dif t=0$ 确定，则 $(partial z)/(partial x)+(partial z)/(partial y)=$（　）.
#choices([$z/(z+1)(e^(-x^2)-e^(-y^2))$],[$z/(z+1)(e^(-x^2)+e^(-y^2))$],[$-z/(z+1)(e^(-x^2)-e^(-y^2))$],[$-z/(z+1)(e^(-x^2)+e^(-y^2))$])
]

#ezexam.question(label: n => [2026 数一 1、数二 3、数三 2])[
设函数 $z=z(x,y)$ 由方程 $x-a z=e^(y+a z)$（$a$ 是非零常数）确定，则（　）.
#choices([$(partial z)/(partial x)-(partial z)/(partial y)=1/a$],[$(partial z)/(partial x)+(partial z)/(partial y)=1/a$],[$(partial z)/(partial x)-(partial z)/(partial y)=-1/a$],[$(partial z)/(partial x)+(partial z)/(partial y)=-1/a$])
]
