# 完全固定的紧支撑初值：显式管宽、系数界与 L=2^144

日期：2026-12-05。

本补充证明：有限维隐函数定义的三分量守恒律，可以搭配一个直接写出的固定 C_c^\infty 初值，产生紧状态范围内的有限点梯度爆破。全部辅助阈值与截断长度都采用下文给出的明确数值；不使用“充分小”“充分大”参数或最小整数的存在性选择。

## 1. 固定通量与状态域

记
\[
G(\theta,\phi,n)
=(e^{-\theta}\cos\phi,e^{-\theta}\sin\phi,\sin\theta+n),
\quad r=e^{-\theta},\quad s=\sin\theta,\quad c=\cos\theta.
\]
E(φ) 为列向量 (e_r,e_φ,e_z) 组成的旋转正交矩阵。对 λ=-1,0,1 定义
\[
\Theta_\lambda(y)
=-\frac12\log\frac{y_1^2+y_2^2}{1+\lambda^2},
\]
\[
\psi_\lambda(y)=y_3-\cos\Theta_\lambda(y)
+\lambda\sin\Theta_\lambda(y).
\]

固定数值
\[
\delta=2^{-21},\qquad \varepsilon=2^{-32}.
\]
通量满足
\[
\psi_\lambda(F(u)-\lambda u)=0,\quad \lambda=-1,0,1,
\]
并由下述唯一分支确定：
\[
F(G(\theta,\phi,n))=E(\phi)B(\theta,n),
\qquad
|B(\theta,n)-(0,-r,c)|\le\delta.
\]
状态域固定为
\[
\boxed{\Omega
=G((-2,2)\times\mathbb S^1\times(-2^{-32},2^{-32})).}
\tag{1.1}
\]

下面复核分支的统一存在性，并推导后续所需系数界。

## 2. 一致有限维隐函数估计

令 B₀=(0,-r,c)，并写
\[
T_\lambda(\theta,B)
=-\frac12\log
\frac{(B_1-\lambda r)^2+B_2^2}{1+\lambda^2},
\]
\[
Q_\lambda(\theta,n,B)
=B_3-\lambda(s+n)-\cos T_\lambda+\lambda\sin T_\lambda.
\]
在 n=0,B=B₀ 处，Q=0。D_BQ 的 λ 行为
\[
\widetilde\ell_{\lambda,0}
=\left(
\frac{\lambda(s+\lambda c)}{(1+\lambda^2)r},\
\frac{s+\lambda c}{(1+\lambda^2)r},\
1\right).
\]
按 λ=-1,0,1 排列成矩阵 \(\widetilde L_0\)，直接计算得
\[
\det\widetilde L_0=-\frac1{2r^2}.
\]

当 θ∈[-2,2] 时，1/9<r<9。各行的模平方至多 1+r⁻²，因此
\[
\|\widetilde L_0\|_F^2\le3(1+r^{-2})<246.
\]
设奇异值 σ₁≥σ₂≥σ₃，则
\[
\|\widetilde L_0^{-1}\|
=\frac{\sigma_1\sigma_2}{|\det\widetilde L_0|}
\le\frac{\|\widetilde L_0\|_F^2}{2|\det\widetilde L_0|}
\le3(r^2+1)<246<256.
\tag{2.1}
\]

当 |B−B₀|≤δ 时，每个 yλ=F−λu 的平面半径 Rλ 满足
\[
R_\lambda\ge r\sqrt{1+\lambda^2}-\delta
\ge r-\delta>1/16.
\]

对 ψλ 的平面径向变量，令
\[
d=\sin\Theta+\lambda\cos\Theta,\qquad
e=\cos\Theta-\lambda\sin\Theta.
\]
其 Hessian 的径向与切向特征值是
\[
(d+e)/R^2,\qquad-d/R^2.
\]
λ=1 时 d+e=2cosΘ；λ=-1 时 d+e=2sinΘ；λ=0 时 d+e=sinΘ+cosΘ。因而
\[
\|D^2\psi_\lambda\|\le2R^{-2}\le512.
\tag{2.2}
\]
第三坐标的所有二阶导数为零。

由均值积分和矩阵 Frobenius 范数，
\[
\|D_BQ-\widetilde L_0\|
\le\sqrt3\,512|B-B_0|
<1024|B-B_0|.
\tag{2.3}
\]
对 h=B−B₀，定义
\[
\mathcal T_{\theta,n}(h)
=h-\widetilde L_0^{-1}Q(\theta,n,B_0+h).
\]
其导数范数至多
\[
256\cdot1024\delta=2^{18}\delta=1/8.
\]
Q 对 n 仅有线性项 -λn，所以 (2.3) 与 n 无关。又
\[
Q(\theta,n,B_0)=-n(-1,0,1)^T,
\]
所以当 |n|≤ε 时，
\[
|\mathcal T_{\theta,n}(0)|
<256\sqrt2\,\varepsilon<512\varepsilon
=2^{-23}=\delta/4.
\]
因此 δ 闭球被映入半径 3δ/8 的球，压缩常数≤1/8。Banach 不动点定理给出同一球内唯一根 B，解析隐函数定理给出其对 θ,n 的解析性；唯一性使所有局部解析表示一致。

定义 L(u) 的 λ 行为
\[
\ell_\lambda(u)=D\psi_\lambda(F(u)-\lambda u).
\]
对隐式方程微分即得
\[
L\,DF=\Lambda L,\qquad \Lambda=\operatorname{diag}(-1,0,1).
\tag{2.4}
\]
Neumann 估计保证 L 可逆。故 A=DF=L⁻¹ΛL，全部特征值精确为 -1,0,1。

## 3. 全状态域上的 A 与 DA 粗界

在旋转标架中 L 与初始矩阵 L₀ 的差由 (2.3) 控制；旋转不改变范数。因此
\[
\|L\|<\sqrt{246}+2^{-11}<16,
\]
\[
\|L^{-1}\|
\le\frac{256}{1-1/8}<512.
\tag{3.1}
\]
于是
\[
\boxed{\|A\|<2^{13}.}
\tag{3.2}
\]

对物理状态变量 u 微分，有
\[
D\ell_\lambda[h]
=D^2\psi_\lambda(F-\lambda u)\,(A-\lambda I)h.
\]
故
\[
\|DL\|
\le\sqrt3\cdot512(\|A\|+1)
<2^{24}.
\tag{3.3}
\]
注意这是物理坐标中的全导数，已包含旋转标架的变化；没有丢弃角方向导数。

微分 LA=ΛL，得到
\[
DA[h]=L^{-1}\{\Lambda DL[h]-DL[h]A\}.
\]
因此
\[
\boxed{\|DA\|<2^9\cdot2^{24}\cdot2^{14}=2^{47}.}
\tag{3.4}
\]
以上所有界在整个固定 Ω 上成立。

## 4. 固定紧状态管与小梯度存在阈值

令
\[
K=\{G(\theta,\phi,0):|\theta|\le\pi/2,\ \phi\in\mathbb S^1\},
\qquad u_*=(1,0,0),
\]
\[
\boxed{\rho=2^{-40}.}
\tag{4.1}
\]
若 dist(u,K)≤2ρ，取最近 k∈K。连接线段上的平面半径大于
\[
1/9-2^{-39}>1/16.
\]
因此在线段上
\[
|D\theta|\le16,\qquad |Dn|\le17,
\]
其中 θ=-log√(u₁²+u₂²)，n=u₃−sinθ。由 n(k)=0，
\[
|n(u)|\le17\cdot2^{-39}<2^{-32},
\]
而
\[
|\theta(u)|\le\pi/2+2^{-35}<2.
\]
因此固定闭管
\[
K_{2\rho}=\{u:\operatorname{dist}(u,K)\le2\rho\}
\]
紧含于 Ω。

三个谱投影为
\[
P_-=(A^2-A)/2,\qquad P_0=I-A^2,\qquad P_+=(A^2+A)/2.
\]
由 (3.2)–(3.4) 可用统一粗界
\[
\|P_i\|\le2^{27},\qquad \|DP_i\|\le2^{62}.
\tag{4.2}
\]

对任意经典解记 q=u_x，w_i=P_i(u)q，M(t)=max_i||w_i(t)||∞。准确微分给出
\[
(\partial_t+\lambda_i\partial_x)w_i
=DP_i[(\lambda_iI-A)q]q-P_iDA[q]q.
\]
由于 |q|≤3M，系数界给出
\[
M(t)\le M_0+C_0\int_0^tM(s)^2\,ds,
\]
可直接取
\[
C_0=2^{81},\quad M_0\le C_1\|u'_0\|_\infty,\quad
C_1=2^{27},\quad |u_t|\le C_2M,\quad C_2=2^{15}.
\tag{4.3}
\]
核对 C₀：括号中的二次项系数小于
\[
2^{62}2^{14}+2^{27}2^{47}<2^{77},
\]
再乘 |q|²≤9M² 后仍小于 2⁸¹。

固定
\[
\boxed{\delta_*=2^{-112}.}
\tag{4.4}
\]
若 ||u'_0||∞≤δ*，则 M₀≤2⁻⁸⁵。因此对于 t≤2，
\[
C_0M_0t\le1/8,\qquad
M(t)\le\frac{M_0}{1-C_0M_0t}<2M_0,
\]
\[
|u(t,x)-u_0(x)|
\le C_2\int_0^tM(s)\,ds
\le4C_2M_0
\le2^{-68}<\rho/4.
\tag{4.5}
\]
局部对称双曲系统理论及有界梯度延拓判据，于是给出时间 2 之前的平滑存在性与紧状态范围。对称化子可取 LᵀL，或者谱投影平方和。初值减去 u* 后紧支撑，故各阶 Sobolev 范数有限。

## 5. 显式截断及其导数界

定义
\[
\omega(s)=\begin{cases}e^{-1/s},&s>0,\\0,&s\le0,\end{cases}
\qquad
\zeta(s)=\frac{\omega(s)}{\omega(s)+\omega(1-s)}.
\]
它在 s≤0 时为 0，在 s≥1 时为 1。

在 0<s<1，
\[
\zeta'=\zeta(1-\zeta)\{s^{-2}+(1-s)^{-2}\}.
\]
若 1/4≤s≤3/4，则 ζ'≤(1/4)·32=8。若 0<s<1/4，置 t=1/s>4，则
\[
\zeta\le e^{2-t}<9e^{-t},
\]
\[
\zeta'\le9(t^2+2)e^{-t}
\le162e^{-4}<16.
\]
这里 (t²+2)e⁻ᵗ 在 t≥4 上递减，且 e>2 已足以给出最后严格不等式。另一端由 ζ(1-s)=1-ζ(s) 的对称性处理。故
\[
\boxed{\|\zeta'\|_\infty\le16.}
\tag{5.1}
\]

固定
\[
\chi_{\rm out}(s)=1-\zeta((s^2-9)/7),\qquad
\chi_{\rm in}(s)=\zeta(2s-1).
\]
则 χout 在 [-3,3] 为 1，在 [-4,4] 外为 0；χin 在 s≤1/2 为 0，在 s≥1 为 1。此外
\[
\|\chi_{\rm out}'\|_\infty\le32,\qquad
\|\chi_{\rm in}'\|_\infty\le32.
\tag{5.2}
\]

令 θ₀(x)=atan x，ψ₀(x)=log(1+x²)/2。对 L≥2，设
\[
\beta_L(x)=\chi_{\rm out}(x/L),\qquad
\alpha_L^\pm(x)=\chi_{\rm in}(\pm x/L)\chi_{\rm out}(x/L),
\]
\[
\Phi_L(x)=G(\beta_L\theta_0,\beta_L\psi_0,0),\qquad
\Phi_L^\pm(x)=G(\alpha_L^\pm\theta_0,\alpha_L^\pm\psi_0,0).
\tag{5.3}
\]
这些数据都在 K 内，且在 [-4L,4L] 外等于 u*。

辅助数据的非恒定部分位于 L/2≤|x|≤4L。该区域中
\[
|\theta_0|<2,\quad |\theta'_0|\le2/L,\qquad
|\psi_0|\le2+\log L,\quad |\psi'_0|\le2/L,
\]
\[
|(\alpha_L^\pm)'|\le64/L.
\]
同时在参数圆柱上 ||Gθ||,||Gφ||<16。逐项求导得到
\[
\|(\Phi_L^\pm)'\|_\infty
\le\frac{16(260+64\log L)}{L}
\le2^{13}\frac{1+\log L}{L}.
\tag{5.4}
\]

## 6. 最终固定数据与光滑解

直接固定
\[
\boxed{L=2^{144}.}
\tag{6.1}
\]
因为 1+log L<145<256，
\[
\max_\pm\|(\Phi_L^\pm)'\|_\infty
<2^{21-144}=2^{-123}<\delta_*.
\]
两个辅助解 u± 因而光滑存在到时间 2，并保持在 Kρ 内。

中央精确解为
\[
\bar u(t,x)=
\left(
\Re(1-t+ix)^i,\;
\Im(1-t+ix)^i,\;
\frac{x}{\sqrt{(1-t)^2+x^2}}
\right).
\]
它满足原固定守恒律，值域在 K 内。初始时 u+ 与 \bar u 在 [L,3L] 重合，u− 与 \bar u 在 [-3L,-L] 重合。由于极端特征速度为 ±1，有限传播保证它们在 t<1 时分别于 x=2L、x=-2L 的开邻域内重合。

因此
\[
u(t,x)=
\begin{cases}
u^-(t,x),&x\le-2L,\\
\bar u(t,x),&|x|\le2L,\\
u^+(t,x),&x\ge2L
\end{cases}
\]
是全空间上的光滑经典解，初值恰为 ΦL，全部值域在固定 Kρ⊂⊂Ω 内。

作常数平移
\[
v=u-u_*,\qquad
\widehat F(v)=F(v+u_*)-F(u_*),
\]
最终初值就是下式，没有任何未指定参数：
\[
\boxed{
v_0(x)=
G\left(
\chi_{\rm out}(x/2^{144})\arctan x,\;
\frac12\chi_{\rm out}(x/2^{144})\log(1+x^2),\;
0
\right)-(1,0,0).
}
\tag{6.2}
\]
它属于 C_c^\infty，支撑包含于 [-2¹⁴⁶,2¹⁴⁶]。全部 t<1 上，
\[
v(t,x)\in K_\rho-u_*\Subset\Omega-u_*,
\qquad
\boxed{|v_x(t,0)|=\frac{\sqrt2}{1-t}.}
\]

L 的极大数值仅来自保守的统一粗界；没有声称它接近所需最小长度。它的作用是让反例中的全部选择都变成明确固定数字。唯一取极限的变量仍是 t↑1。
