# Majda 型紧状态延拓命题：一个固定解析守恒律的有限点梯度爆破

研究记录日期：2026-12-05。

## 结论与范围

本文证明以下存在性定理。

**定理。** 存在一个固定的连通开集 \(\widehat\Omega\subset\mathbb R^3\)、一个固定的实解析通量 \(\widehat F:\widehat\Omega\to\mathbb R^3\)，以及一个固定初值
\[
v_0\in C_c^\infty(\mathbb R;\mathbb R^3),
\]
使得：

1. 对每个 \(v\in\widehat\Omega\)，\(D\widehat F(v)\) 的三个特征值恰为 \(-1,0,1\)；
2. 守恒律 \(v_t+\partial_x\widehat F(v)=0\) 有经典解 \(v\) 定义于全部 \(0\le t<1,\ x\in\mathbb R\)，且每个 \(T<1\) 上各阶导数一致有界；
3. 存在固定紧集 \(\widehat K\Subset\widehat\Omega\)，使所有这些解值都在 \(\widehat K\) 内；
4. 在固定空间点 \(x=0\)，
   \[
   |\partial_xv(t,0)|=\frac{\sqrt2}{1-t}.
   \]

因此，允许一般开状态域、只假设光滑守恒形式与严格双曲性时，完全线性退化不能保证“紧状态范围蕴含经典解延拓”。这里甚至全部特征值都是互异常数，初值属于所有通常的 \(H^s(\mathbb R)\)。

**必须保留的范围限制。** 本文状态域是包含一个紧圆柱曲面的环形邻域。第 7 节证明，这个具体系统不能保持严格实双曲性延拓到包含该圆柱的凸状态域，也不存在覆盖全部圆柱的严格凸熵（本文指 Hessian 处处正定）。解在奇点的终端状态不收敛。因此，本文没有解决另加“通量在凸域或全空间上严格双曲”“存在全局严格凸熵”或“解在终端连续延拓”等条件的版本。

关于历史表述：Li 2009 第 5 节将 Majda 的猜想转述为完全线性退化系统应有光滑整体解，除非解逃离所有紧状态集；第 4 节 (4.14)–(4.15) 给出了相应的先验估计问题。本文在允许一般开状态域的表述下，否定这个明确的紧状态延拓命题。此次核对了 Li 原文，以及 Majda 1984 书籍和第 3 章的官方公开页面；没有取得该书 §3.5 的完整正文，故不将未经核对的隐含约定当作已排除的假设。来源列于文末。

## 1. 构造思路

首先安排一个二维状态曲面上的通量，使
\[
z(t,x)=(1-t+ix)^i
\]
成为前两个实分量的精确解。这一表达式的模有界，而相位在 \((t,x)=(1,0)\) 附近无限旋转。增加第三分量 \(x/\sqrt{(1-t)^2+x^2}\)，可使曲面上的切向通量数据与严格双曲矩阵相容。

随后把三个特征多项式系数固定为 \(0,-1,0\)。它们对通量的未知法向导数恰好是仿射的，而且其系数矩阵处处可逆。解析 Cauchy–Kowalevski 定理于是把曲面上的数据延拓成一个真正定义于开状态域的解析通量。

最后，用有限传播和小梯度外部解，把精确初值局部化为一个固定的紧支撑光滑扰动。所有截断参数仅选定一次，不取参数极限。

## 2. 固定解析通量的完整定义

### 2.1 状态坐标

定义
\[
G(\theta,\phi,n)=
\left(e^{-\theta}\cos\phi,\ e^{-\theta}\sin\phi,\ \sin\theta+n\right),
\qquad
\theta\in(-2,2),\quad \phi\in\mathbb S^1.
\tag{2.1}
\]
记 \(r=e^{-\theta}\)、\(c=\cos\theta\)、\(s=\sin\theta\)，以及正交标架
\[
e_r=(\cos\phi,\sin\phi,0)^T,\quad
e_\phi=(-\sin\phi,\cos\phi,0)^T,\quad e_z=(0,0,1)^T,
\]
\[
E(\phi)=[e_r,e_\phi,e_z].
\]
这是单值的解析圆柱坐标：\(\theta=-\log\sqrt{u_1^2+u_2^2}\)，\(n=u_3-\sin\theta\)，而 \(\phi\) 是圆周变量。特别地，它不要求在圆周上选择实值角度支路。

将通量写成旋转等变形式
\[
F(G(\theta,\phi,n))=E(\phi)B(\theta,n),\qquad
B=(\alpha,\beta,\gamma)^T.
\tag{2.2}
\]
初始曲面上的值规定为
\[
B(\theta,0)=(0,-r,c)^T.
\tag{2.3}
\]
即
\[
F(G(\theta,\phi,0))=(r\sin\phi,-r\cos\phi,\cos\theta).
\tag{2.4}
\]

### 2.2 一个显式的解析 Cauchy 问题

对未知 \(B\) 定义
\[
a=-\frac{B_\theta}{r},\qquad
b=\frac1r(-\beta,\alpha,0)^T,\qquad d=\frac cr.
\]
对于任意列向量 \(a,b\in\mathbb R^3\)，令
\[
M(a,b,d)=
\begin{pmatrix}
d&0&1\\
d b_2-a_3&-d b_1-b_3&a_1+b_2\\
(a\times b)_1&(a\times b)_2&(a\times b)_3
\end{pmatrix},
\]
\[
q(a,b)=
\begin{pmatrix}
-a_1-b_2\\
-1-a_1b_2+b_1a_2\\
0
\end{pmatrix}.
\tag{2.5}
\]
通量由以下固定 Cauchy 问题唯一确定：
\[
\boxed{\quad
B_n=M(a,b,d)^{-1}q(a,b),\qquad
B(\theta,0)=(0,-e^{-\theta},\cos\theta)^T.
\quad}
\tag{2.6}
\]
这里唯一的自变量是 \((\theta,n)\)；圆周周期性已由 (2.2) 自动保证。

这也是不依赖任何自由函数的具体定义。若需要逐项计算，可写
\[
B(\theta,n)=\sum_{m=0}^\infty \frac{n^m}{m!}B_m(\theta),
\]
从规定的 \(B_0\) 开始，递归取
\[
B_{m+1}(\theta)
=\left.\partial_n^m\{M(a,b,d)^{-1}q(a,b)\}\right|_{n=0}.
\tag{2.7}
\]
右侧只涉及已经确定的 \(B_0,\ldots,B_m\) 及其 \(\theta\) 导数。下面验证 CK 定理保证其局部收敛。

### 2.3 谱约束为什么恰好成立

令 \(A=DF\)，\(p=B_n\)。因为
\[
G_\theta=-r e_r+c e_z,\quad G_\phi=r e_\phi,\quad G_n=e_z,
\]
链式法则给出
\[
E^TAE=[a+d p,\ b,\ p].
\tag{2.8}
\]
直接展开得到
\[
\begin{aligned}
\operatorname{tr}A&=a_1+b_2+d p_1+p_3,\\
\sigma_2(A)&=a_1b_2-b_1a_2
 +(d b_2-a_3)p_1+(-d b_1-b_3)p_2+(a_1+b_2)p_3,\\
\det A&=(a\times b)\cdot p.
\end{aligned}
\tag{2.9}
\]
\(\sigma_2\) 表示三个二阶主子式之和。因此 \(Mp=q\) 等价于
\[
\operatorname{tr}A=0,\qquad \sigma_2(A)=-1,\qquad \det A=0.
\tag{2.10}
\]
从而在整个定义域上，
\[
\boxed{\det(\mu I-DF)=\mu^3-\mu,\qquad
\operatorname{spec}DF=\{-1,0,1\}.}
\tag{2.11}
\]

### 2.4 非特征性与统一开邻域

在 \(n=0\) 上，
\[
a=(0,-1,s/r)^T,\qquad b=(1,0,0)^T,
\]
因而
\[
M_0=
\begin{pmatrix}
c/r&0&1\\
-s/r&-c/r&0\\
0&s/r&1
\end{pmatrix},\qquad
\boxed{\det M_0=-\frac1{r^2}\ne0.}
\tag{2.12}
\]
对应的唯一法向导数为
\[
p=(2rs,2rc,-2cs)^T.
\tag{2.13}
\]
右端在规定初始一阶 jet 附近是解析函数，故标准解析 CK 定理适用。它在每个 \(\theta\in(-2,2)\) 附近给出唯一解析解。取覆盖紧区间 \([-7/4,7/4]\) 的有限组区间，并缩小共同的 \(n\) 宽度。在这些乘积邻域的每一个连通交集上，两个解析解在 \(n=0\) 附近由 CK 唯一性相同，再由解析唯一性在整个交集相同。因此存在一个固定 \(\varepsilon>0\)，使 (2.6) 在
\[
|\theta|<7/4,\qquad |n|<\varepsilon
\]
上有单值解析解，并可令 \(M\) 在其上可逆。

由 (2.2) 定义
\[
\Omega=G\bigl((-7/4,7/4)\times\mathbb S^1\times(-\varepsilon,\varepsilon)\bigr).
\tag{2.14}
\]
这给出了一个固定的解析通量 \(F:\Omega\to\mathbb R^3\)，满足 (2.11)。

若要求对定义域的宽度也作确定选择，可把 \(\varepsilon\) 取为 \(1/N\)，其中 \(N\ge2\) 是使上述唯一解析 germ 在 \(|\theta|<15/8,\ |n|<2/N\) 上延拓且 \(M\) 可逆的最小整数。有限覆盖保证这样的 \(N\) 存在。这个选择不影响以下任何计算。

定义固定紧集
\[
K=\{G(\theta,\phi,0):|\theta|\le\pi/2,\ \phi\in\mathbb S^1\}.
\tag{2.15}
\]
由于 \(\pi/2<7/4\)，确有 \(K\Subset\Omega\)，不是接近状态域边界导致的退化。

## 3. 有限点爆破的精确解

对 \(0\le t<1\)，令
\[
\tau=1-t,\qquad w=\tau+ix,\qquad z=w^i=\exp(i\operatorname{Log}w),
\]
其中 \(\operatorname{Log}\) 是右半平面上的解析对数。定义
\[
\boxed{
\bar u(t,x)=
\left(\Re w^i,\ \Im w^i,\ \frac{x}{\sqrt{\tau^2+x^2}}\right).
}
\tag{3.1}
\]
它对应于
\[
\theta=\arctan(x/\tau),\qquad
\phi=\tfrac12\log(\tau^2+x^2),\qquad n=0.
\tag{3.2}
\]
所以 \(\bar u(t,x)\in K\)。由 (2.4)，
\[
F_1(\bar u)+iF_2(\bar u)=-iz,\qquad
F_3(\bar u)=\frac{\tau}{\sqrt{\tau^2+x^2}}.
\tag{3.3}
\]
直接求导：
\[
z_t=-i w^{i-1},\qquad z_x=-w^{i-1},\qquad
z_t+\partial_x(-iz)=0,
\]
\[
\partial_t\frac{x}{\sqrt{\tau^2+x^2}}
=\frac{x\tau}{(\tau^2+x^2)^{3/2}},\qquad
\partial_x\frac{\tau}{\sqrt{\tau^2+x^2}}
=-\frac{x\tau}{(\tau^2+x^2)^{3/2}}.
\]
因此 (3.1) 是真正的守恒律经典解：
\[
\bar u_t+\partial_xF(\bar u)=0.
\tag{3.4}
\]

初值为
\[
\bar u_0(x)=\left(\Re(1+ix)^i,\Im(1+ix)^i,\frac{x}{\sqrt{1+x^2}}\right).
\tag{3.5}
\]
对每个 \(m\ge0\)，
\[
\partial_x^m(1+ix)^i
=i^m\prod_{j=0}^{m-1}(i-j)(1+ix)^{i-m},
\]
\[
\left|\partial_x^m(1+ix)^i\right|
\le e^{\pi/2}\prod_{j=0}^{m-1}\sqrt{1+j^2}(1+x^2)^{-m/2}.
\tag{3.6}
\]
第三分量及其任意阶导数也有界。故 \(\bar u_0\in BUC^\infty\)，不存在初始导数非一致连续的问题。每个 \(T<1\) 上的解同样具有任意阶一致有界导数。

在 \(x=0\)，
\[
\bar u(t,0)=(\cos\log\tau,\sin\log\tau,0),
\]
\[
\boxed{
\bar u_x(t,0)=\frac1\tau(-\cos\log\tau,-\sin\log\tau,1),\qquad
|\bar u_x(t,0)|=\frac{\sqrt2}{\tau}.
}
\tag{3.7}
\]
另一方面，
\[
|\bar u(t,x)|\le\sqrt{e^\pi+1},\qquad
\frac{\sqrt2}{1-t}\le\|\bar u_x(t)\|_\infty
\le\frac{\sqrt{e^\pi+1}}{1-t}.
\tag{3.8}
\]
所有状态还满足更强的固定紧集约束 (2.15)。

## 4. 小梯度外部解：不需要凸状态域或凸熵

### 4.1 显式对称化子

设 \(A=DF\)，\(\lambda_i\in\{-1,0,1\}\)。定义全局单值的谱投影
\[
P_i(u)=\prod_{j\ne i}\frac{A(u)-\lambda_jI}{\lambda_i-\lambda_j}.
\tag{4.1}
\]
它们满足 \(\sum_iP_i=I\)、\(P_iA=\lambda_iP_i\)。因此
\[
S(u)=\sum_iP_i(u)^TP_i(u)
\tag{4.2}
\]
光滑正定，且
\[
S\ge\tfrac13 I,\qquad
SA=\sum_i\lambda_iP_i^TP_i
\]
为对称矩阵。这个 \(S\) 不要求是熵的 Hessian。

故标准一维对称化双曲系统的局部 \(H^s\) 理论适用，\(s>3/2\)。非凸状态域不会阻碍此处的局部理论。具体地，在任一固定紧状态邻域上取 \(\chi\in C_c^\infty(\Omega)\)，满足 \(0\le\chi\le1\) 且等于 1 于该邻域；将
\[
S_{\rm ext}=I+\chi(S-I),\qquad B_{\rm ext}=\chi SA
\]
延拓到整个 \(\mathbb R^3\)。第一项处处正定，第二项对称，因此辅助系数 \(S_{\rm ext}^{-1}B_{\rm ext}\) 全局可对称化，并在需要的邻域等于 \(A\)。辅助方程外部不必保持守恒性或原来的谱；状态自举保证实际使用的解从不进入被改动的区域。

### 4.2 定量引理

记 \(u_*=(1,0,0)=G(0,0,0)\)。固定
\[
\rho=\tfrac18\min\{1,\operatorname{dist}(K,\mathbb R^3\setminus\Omega)\}>0,
\]
\[
K_a=\{u:\operatorname{dist}(u,K)\le a\}.
\]
于是 \(K_{2\rho}\Subset\Omega\)。

**引理。** 存在仅依赖固定通量与 \(K,\rho\) 的 \(\delta_*>0\)，使得若
\[
v_0-u_*\in C_c^\infty,\qquad v_0(\mathbb R)\subset K,\qquad
\|v_0'\|_\infty\le\delta_*,
\]
则初值 \(v_0\) 的解存在到时间 2，保持在 \(K_\rho\)，且梯度一致有界。

**证明。** 写 \(q=v_x\)，\(w_i=P_i(v)q\)，\(D_i=\partial_t+\lambda_i\partial_x\)。从
\[
q_t+Aq_x=-DA[q]q
\]
以及 \(P_i(\lambda_iI-A)=0\)，准确得到
\[
\boxed{
D_iw_i
=DP_i[(\lambda_iI-A)q]q-P_iDA[q]q.
}
\tag{4.3}
\]
所有范数取 Euclidean 诱导范数；设
\[
A_*=\sup_{K_{2\rho}}\|A\|,\quad
C_1=\max\{1,\max_i\sup_{K_{2\rho}}\|P_i\|\},
\]
\[
B_*=\max_i\sup_{K_{2\rho}}
\bigl(\|DP_i\|(1+A_*)+\|P_i\|\|DA\|\bigr),
\]
\[
C_0=9\max\{1,B_*\},\qquad C_2=3\max\{1,A_*\},
\]
\[
\delta_*=\min\left\{1,\frac1{8C_0C_1},\frac{\rho}{16C_2C_1}\right\}.
\tag{4.4}
\]
在状态位于 \(K_{2\rho}\) 的存在区间上，令
\[
M(t)=\max_i\|w_i(t)\|_\infty,\qquad M_0=M(0).
\]
因为 \(|q|\le3M\)，沿直线特征积分 (4.3) 可得
\[
M(t)\le M_0+C_0\int_0^tM(s)^2\,ds,\qquad M_0\le C_1\|v_0'\|_\infty.
\]
于是
\[
M(t)\le\frac{M_0}{1-C_0M_0t}\le2M_0\quad(0\le t\le2),
\tag{4.5}
\]
并且
\[
|v(t,x)-v_0(x)|
\le\int_0^t|Av_x|(s,x)\,ds
\le C_2\int_0^tM(s)\,ds
\le4C_2M_0\le\rho/4.
\tag{4.6}
\]
局部存在启动自举，(4.6) 排除退出 \(K_{2\rho}\)；(4.5) 给出梯度界。标准高阶能量估计的系数由紧状态范围与 \(\|v_x\|_\infty\) 控制，故不能在时间 2 之前终止。每一个固定初值都具有有限的各阶 Sobolev 范数，这里不要求它们对下面的截断长度一致有界。引理得证。

## 5. 一个完全固定的紧支撑初值

### 5.1 固定截断与固定整数

为避免“任选一族参数”的歧义，先固定以下具体截断：
\[
\omega(s)=
\begin{cases}e^{-1/s},&s>0,\\0,&s\le0,\end{cases}\qquad
\zeta(s)=\frac{\omega(s)}{\omega(s)+\omega(1-s)}.
\]
定义
\[
\chi_{\rm out}(s)=1-\zeta\!\left(\frac{s^2-9}{7}\right),\qquad
\chi_{\rm in}(s)=\zeta(2s-1).
\tag{5.1}
\]
于是 \(\chi_{\rm out}=1\) 于 \([-3,3]\)，等于 0 于 \(\mathbb R\setminus(-4,4)\)；\(\chi_{\rm in}=0\) 于 \((-\infty,1/2]\)，等于 1 于 \([1,\infty)\)。

记
\[
\theta_0(x)=\arctan x,\qquad \psi_0(x)=\tfrac12\log(1+x^2).
\]
对暂时的整数 \(L\ge2\)，令
\[
\beta_L(x)=\chi_{\rm out}(x/L),\quad
\alpha_L^\pm(x)=\chi_{\rm in}(\pm x/L)\chi_{\rm out}(x/L),
\]
\[
\Phi_L(x)=G(\beta_L\theta_0,\beta_L\psi_0,0),\qquad
\Phi_L^\pm(x)=G(\alpha_L^\pm\theta_0,\alpha_L^\pm\psi_0,0).
\tag{5.2}
\]
这些初值都取值于 \(K\)，并在 \([-4L,4L]\) 外等于同一 \(u_*\)。

辅助数据的非恒定部分仅位于 \(L/2\le|x|\le4L\)。在那里
\[
|\theta_0|\le\pi/2,\quad |\theta_0'|\le4/L^2,\quad
|\psi_0|\le\log(5L),\quad |\psi_0'|\le2/L,
\]
且 \(|(\alpha_L^\pm)'|\le C/L\)。由于 \(G_\theta,G_\phi\) 在相关参数圆柱上有统一界，
\[
\max_\pm\|(\Phi_L^\pm)'\|_\infty
\le C\frac{1+\log L}{L}\longrightarrow0.
\tag{5.3}
\]
现在定义 **一个固定整数**
\[
\boxed{
L_*=\min\left\{L\in\mathbb N:L\ge2,\
\max_\pm\|(\Phi_L^\pm)'\|_\infty\le\delta_*\right\}.
}
\tag{5.4}
\]
(5.3) 保证该集合非空。这是根据已完全定义的通量、紧集和截断给出的确定规则。下文固定 \(L=L_*\)，再也不取 \(L\to\infty\)。

### 5.2 有限传播与光滑拼接

小梯度引理给出辅助数据 \(\Phi_L^\pm\) 的解 \(u^\pm\)，定义于 \(0\le t\le2\)，且取值于 \(K_\rho\)。

在初始区间 \([L,3L]\) 上，\(\Phi_L^+=\bar u_0\)；在 \([-3L,-L]\) 上，\(\Phi_L^-=\bar u_0\)。所有特征速度都位于 \([-1,1]\)，有限传播与唯一性给出
\[
u^+(t,x)=\bar u(t,x)\quad\text{于 } L+t<x<3L-t,
\tag{5.5}
\]
\[
u^-(t,x)=\bar u(t,x)\quad\text{于 } -3L+t<x<-L-t,
\tag{5.6}
\]
其中 \(0\le t<1\)。

这里的有限传播并不需要凸状态域。两个解之差满足
\[
w_t+A(u)w_x=-[A(u)-A(\widetilde u)]\widetilde u_x.
\]
在相关紧状态集上，系数差有统一 Lipschitz 界，可先任意光滑延拓系数来证明这个界；不需要沿连接两状态的线段保持双曲性。用 \(S(u)\) 对称化后，在左右边界以速度 1 收缩的区间上作能量估计。因 \(S(u)A(u)\) 的广义特征值在 \([-1,1]\)，边界项有正确符号。每个 \(T<1\) 上其余系数有界，零初始差与 Gronwall 不等式即给出 (5.5)–(5.6)。

由于 \(L\ge2\)，这些重合区域包含固定接缝 \(x=\pm2L\) 的开邻域。定义
\[
u_L(t,x)=
\begin{cases}
u^-(t,x),&x\le-2L,\\
\bar u(t,x),&|x|\le2L,\\
u^+(t,x),&x\ge2L.
\end{cases}
\tag{5.7}
\]
三段在开重叠区域相同，故所得解是光滑经典解，没有分布型接缝。其初值恰为 \(\Phi_L\)，其所有状态在固定 \(K_\rho\Subset\Omega\) 内。

最后进行常数平移：
\[
v=u_L-u_*,\qquad
\widehat F(v)=F(v+u_*)-F(u_*),\qquad
\widehat\Omega=\Omega-u_*.
\tag{5.8}
\]
于是固定初值为
\[
\boxed{
v_0(x)=G\!\left(
\chi_{\rm out}(x/L_*)\arctan x,\
\tfrac12\chi_{\rm out}(x/L_*)\log(1+x^2),\
0\right)-(1,0,0).
}
\tag{5.9}
\]
它属于 \(C_c^\infty\)，因此属于每个 \(H^s(\mathbb R)\)。该固定系统的解始终在
\[
\widehat K=K_\rho-u_*\Subset\widehat\Omega
\]
内，且在 \(x=0\) 有
\[
|\partial_xv(t,0)|=\frac{\sqrt2}{1-t}.
\]
这完成主定理证明。

有限传播还给出 \(\operatorname{supp}v(t,\cdot)\subset[-4L-t,4L+t]\)。每个 \(t<1\) 上解都是光滑紧支撑函数；其初值的 Sobolev 正则性和衰减性都没有缺口。

## 6. 梯度的其他范数也发散

在中央精确解区域，令 \(\xi=x/\tau\)，则
\[
|\bar u_x(t,x)|=\tau^{-1}g(\xi),\qquad
g(\xi)^2=\frac{e^{-2\arctan\xi}}{1+\xi^2}+\frac1{(1+\xi^2)^3}.
\tag{6.1}
\]
当 \(\xi\to+\infty\) 时 \(g(\xi)=e^{-\pi/2}/\xi+O(\xi^{-2})\)；当 \(\xi\to-\infty\) 时 \(g(\xi)=e^{\pi/2}/|\xi|+O(|\xi|^{-2})\)。

对 \(1<p<\infty\)，设
\[
I_p=\int_{\mathbb R}g(\xi)^p\,d\xi\in(0,\infty).
\]
辅助解的梯度在固定支撑内一致有界，故
\[
\|\partial_xv(t)\|_p^p
=\tau^{1-p}\int_{-2L/\tau}^{2L/\tau}g(\xi)^p\,d\xi+O(1),
\]
\[
\boxed{
\|\partial_xv(t)\|_p
=I_p^{1/p}(1-t)^{1/p-1}(1+o(1)).
}
\tag{6.2}
\]
特别地，
\[
I_2=\sinh\pi+\frac{3\pi}{8},
\qquad
\|\partial_xv(t)\|_2
\sim\sqrt{\sinh\pi+3\pi/8}\,(1-t)^{-1/2}.
\]
对于 \(p=1\)，两端的系数相加给出
\[
\boxed{
\|\partial_xv(t)\|_1
=2\cosh(\pi/2)\log\frac1{1-t}+O(1).
}
\tag{6.3}
\]
\(L^\infty\) 范数按 \((1-t)^{-1}\) 发散。与此同时，平移后状态 \(v\) 有固定紧范围和统一有限支撑，所以 \(v\) 的所有 \(L^p\) 范数均有统一界。

## 7. 两项已证明的本质障碍

### 7.1 此系统不能严格双曲地填补状态域中的孔

曲面上的 Jacobian 在旋转标架中为
\[
A_0(\theta)=
\begin{pmatrix}
2cs&1&2rs\\
2c^2-1&0&2rc\\
s(1-2c^2)/r&0&-2cs
\end{pmatrix}.
\tag{7.1}
\]
在中心状态圆周 \(\Gamma=\{(\cos\phi,\sin\phi,0)\}\) 上，
\[
A(\Gamma(\phi))=E(\phi)A_*E(\phi)^{-1},\qquad
A_*=\begin{pmatrix}0&1&0\\1&0&2\\0&0&0\end{pmatrix}.
\tag{7.2}
\]

假设该矩阵场能在圆周所张成的闭圆盘上连续延拓，并始终具有三个互异实特征值。将特征值按大小排序。圆盘可缩，故三个有序实特征线丛都平凡，可以选择连续特征标架 \(R\)。

固定 \(A_*\) 的有序特征标架 \(R_0\)。圆周上必有
\[
R(\phi)=E(\phi)R_0D(\phi),
\]
其中 \(D(\phi)\) 是连续周期的可逆对角矩阵。改变 \(R_0\) 各列的固定符号后，其对角元均为正。正对角矩阵空间可缩，因此该边界标架回路与 \(E(\phi)R_0\) 同伦；右乘固定 \(R_0^{-1}\) 后，它与完整的 \(2\pi\) 平面旋转回路同伦。

但这个回路在 \(GL^+(3,\mathbb R)\) 中不可缩。极分解把问题归约到 \(SO(3)\)；该旋转回路在单位四元数双覆盖中的提升
\[
q(\phi)=\cos(\phi/2)+\mathbf k\sin(\phi/2)
\]
从 \(1\) 走到 \(-1\)，所以不是可缩回路。另一方面，\(R\) 已经定义于整个圆盘，其边界必须可缩，矛盾。

结论：即使允许圆柱之外的特征值变化，也不能将本例延拓到任何包含 \(K\) 的凸状态域或整个 \(\mathbb R^3\)，同时保持严格实双曲性。这是已证明的拓扑障碍，不是尚未找到一个方便延拓公式。

### 7.2 此系统没有覆盖整个紧范围的严格凸熵

若 \((\eta,Q)\) 是熵对，则 \(DQ=D\eta\,DF\)。混合偏导对称性给出必要条件
\[
D^2\eta(u)A(u)\quad\text{对称}.
\tag{7.3}
\]
由 (2.2)，通量旋转等变。若在 \(K\) 的某个邻域有单值 \(C^2\) 熵且 Hessian 正定，可先缩到一个旋转不变邻域，再将熵对旋转平均。平均后的 Hessian 仍正定，且仍满足 (7.3)。故可假定 \(\eta=h(r,z)\)。

在 \((e_r,e_\phi,e_z)\) 标架中，
\[
\mathcal H=D^2\eta=
\begin{pmatrix}
h_{rr}&0&h_{rz}\\
0&h_r/r&0\\
h_{rz}&0&h_{zz}
\end{pmatrix}.
\tag{7.4}
\]
正定性要求 \(h_{rr}>0\)、\(h_r/r>0\)。由 (7.1)，比较 \((\mathcal HA)_{12}\) 和 \((\mathcal HA)_{21}\) 得
\[
h_{rr}=(2\cos^2\theta-1)\frac{h_r}{r}.
\tag{7.5}
\]
不存在遗漏的 \(h_{rz}\) 项，因为 \(A_{32}=0\)。取例如 \(\theta=\pi/2\)，右端为负而左端为正，矛盾。因此不存在覆盖全部 \(K\) 的严格凸熵。

这不与第 4 节的正定对称化子矛盾：光滑正定对称化子不必是一个全局函数的 Hessian。

## 8. 奇性性质、剩余问题与研究方向

在奇点处
\[
\bar u(t,0)=(\cos\log(1-t),\sin\log(1-t),0).
\]
例如沿 \(1-t=e^{-2\pi n}\) 与 \(1-t=e^{-(2\pi n+\pi)}\) 两列时间，它分别趋于 \((1,0,0)\) 和 \((-1,0,0)\)。所以解没有终端 \(C^0\) 极限。这是保持紧状态范围的无限旋转奇性；它并非具有单一终端状态的通常几何冲击。

已证明的结果不依赖初始数据低正则性、不依赖无穷远波包、不依赖状态逼近双曲区域边界，也不依赖一族不同系统或初值的参数极限。

仍未解决的加强版本是：

- 通量在包含全部解值的凸域或整个状态空间上处处严格双曲；
- 系统具有覆盖全部解值的严格凸熵；
- 解本身在有限终点连续收敛而仅梯度发散。

对第一个版本，继续尝试直接延拓本例已被第 7.1 节排除；必须更换状态嵌入或增大维数并重新解决守恒律的谱约束。对第二个版本，必须同时解决 \(D^2\eta\,DF\) 对称这一可积性条件；任意代数对称化子不能代替它。对第三个版本，必须替换无限旋转机制，并仍保持非特征的恒谱法向延拓。

另行探索过用四维的两个旋转平面抵消三维标架的 \(\mathbb Z_2\) 回路障碍；目前没有完成凸状态域上的通量延拓，因此不将它列作已成立的反例。相关研究笔记可保留为下一阶段起点。

## 9. 可复核性与标准定理的使用

配套脚本 verify_majda_r3_counterexample.py 使用 SymPy 做精确恒等式检查：

1. 一般法向补全矩阵的三个谱不变量；
2. 初始非特征行列式 \(-1/r^2\) 与特征多项式 \(\mu^3-\mu\)；
3. 精确解的三个守恒律残差；
4. 中心完整梯度及其模平方 \(2/(1-t)^2\)；
5. 严格凸熵矛盾中的矩阵恒等式。

运行：

    python3 scripts/verify_majda_r3_counterexample.py

符号脚本没有承担、也不能代替 CK 存在与拼接、双曲方程局部存在与延拓、有限传播及拓扑论证。正文对这些步骤分别给出了假设核查与论证。使用的标准定理是解析 CK 定理、光滑对称化双曲系统的局部 Sobolev 理论与能量延拓判据，以及 \(SO(3)\) 的四元数双覆盖。

未使用 Lean，也未以数值实验代替存在性或爆破证明。

## 来源与检索边界

这里只核对原始问题的表述与书籍背景，没有检索后续解答或现成反例。数学构造与上述证明是本次独立推导。

1. Tatsien Li (Daqian Li), “Mechanism of the Formation of Singularities for Quasilinear Hyperbolic Systems”, International Journal of Numerical Analysis and Modeling 6 (2009), 520–531。重点 §4, (4.14)–(4.15)，及 §5 对 Majda 猜想的转述。
   https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf
2. A. Majda, Compressible Fluid Flow and Systems of Conservation Laws in Several Space Variables, Applied Mathematical Sciences 53, Springer, 1984。官方公开书籍介绍将状态空间描述为开子集。
   https://link.springer.com/book/10.1007/978-1-4612-1116-7
3. 同书第 3 章 “The Formation of Shock Waves in Smooth Solutions”, pp. 81–110。官方公开摘要列出 \(H^s\)、\(s>N/2+1\) 及 \(H^s_{\rm ul}\) 初值框架。完整 §3.5 正文未取得。
   https://link.springer.com/chapter/10.1007/978-1-4612-1116-7_3
