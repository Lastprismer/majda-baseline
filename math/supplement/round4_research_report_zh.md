# Majda 研究第四轮：凸熵、可约性与三族反馈的真实分界

日期：2026-12-05。

## 一、结论与成果定位

本轮没有把一般“严格凸熵版本”的紧状态梯度继续性问题解决，也没有构造出满足这一附加条件的新爆破反例。取得的主要进展是：

1. 独立审计现有 Lean 工程，确认主反例的核心存在性、真实守恒律、紧状态范围与有限时梯度爆破已得到无条件形式化；同时精确划清形式化没有覆盖的加强结论。
2. 对原爆破通量证明了一个更强的局部结论：在一片实际被解访问的开状态区域内，每个凸熵都只能是仿射函数；这个障碍在通量的 C² 小扰动下保持。它比原先的全圆周平均或拓扑障碍更直接。
3. 从 Jenssen–Kogan 的已知 β 系统出发，构造并完整验证一个凸半空间上的解析守恒律：常谱、严格凸熵、处处不能完全对角化，但任意紧状态 C_b¹ 初值都整体正则。因此，“凸熵强迫完整 Riemann 坐标”这条候选证明路线被明确否定。
4. 将恒谱守恒律的非线性写成精确的三族相互作用公式；完整可对角化等价于向量特征波自由传播。在三分量情形，一条全局闭的非退化左特征一形式已经足以切断可能的放大反馈。
5. 核读用户补充的 Qu 2011 全文：一致局部总变差不集中与超线性 Orlicz 控制已是该文结果，不作为新定理。原反例的梯度 weak-L¹ 范数有界，但强 L¹ 范数对数发散，因而不能解决强 L¹ 端点。
6. 对旧精确解所在柱面作了完整的面内动力学分类。这解释了反例的 Riccati 放大及无限绕行，也证明继续修改同一个面内轮廓并不能回答任意扰动稳定性。
7. 对“凸熵是否至少迫使一个特征族可积”这一更难的候选，构造了一个明确的八阶 Hessian 铅笔 jet：三个 Frobenius 障碍在基点都非零，恒谱行列式约束的零到六次项全部消失。第七次残差明确非零，因此这是有限阶相容性进展，不是新的恒谱系统。

这里把“已知定理”“本轮独立重推”“新应用”“尚未完成的结构问题”分开记录。没有完成文献优先权调查，因此不把下文任何结果称为该领域首次发现。新模型的整体正则性落在 Li 已讨论的两步完全可约机制内；其主要作用是明确分离凸熵、完整可对角化与奇性三者。

## 二、现有反例和 Lean 证明准确完成了什么

### 2.1 原始猜想的范围

Majda 1984 原书 §3.2 印刷 p.89 的 (3.31)，结合 p.81 的 (3.2a)，在一般开状态域的框架下包含一个明确的全称断言。既有固定三分量通量及固定初值反驳了这个断言：解在一个固定紧集内取值，却在 t=1、x=0 发生空间和时间一阶导数爆破。

原句中的 “typically” 没有给出拓扑或测度定义，因此原反例及现有形式化均不等于一个关于泛型性或任意扰动稳定性的结论。全空间处处双曲、凸状态域、正 Hessian 熵、终端连续性也不能从原反例自动获得；这些是应当分别研究的更强版本。

### 2.2 本次实际审计

本次运行了 lean/scripts/Axioms.lean，成功审计 299 个 Majda 声明的递归公理依赖。只出现通常的 propext、Classical.choice、Quot.sound。主定理 Majda.majda_counterexample 没有将通量存在、PDE 或紧性作为外部假设；它真正存在量化同一个开域和同一个通量。

关键通量拼接也已证明：对残差映射 H(u,f)=(u,Q(u,f))，先在紧根图上证明单射，再扩大到开邻域，最后应用逆函数定理并取 Q=0 切片，得到单值光滑通量。真实 DF 的谱、全球左右框架、光滑正定对称化子和经典 PDE 均来自实际导数。

形式化覆盖固定 uniformly local H² 初值、终止前局部时间正则性、真正的 Lebesgue 本质上确界爆破及不存在 C¹ 延拓。它没有形式化数值管宽、解析性、紧支撑局部化、Nash 通量、凸熵障碍或本轮新模型。Lean 中 F 的全函数类型也不表示 Ω 外光滑或双曲。详细核验见配套 lean_scope_audit.md。

## 三、恒谱守恒律的非线性只能经由第三个特征族

设
\[
u_t+\partial_xF(u)=0,\qquad A=DF,\qquad
\lambda_1,\ldots,\lambda_m\ \text{为互异实常数}.
\]
记 B=D²F，P_i 为谱投影，r_i、ℓ_i 为互为对偶的局部右、左特征框架。

对 Ar_i=λ_i r_i 沿任意方向 h 微分，再左乘 ℓ_i，得到
\[
\ell_i B(h,r_i)=0.
\]
由于 B 对称，当 i≠j 时，
\[
\boxed{P_iB(r_i,r_j)=P_jB(r_i,r_j)=0.}
\tag{3.1}
\]
所以混合 Hessian 只能投向第三个特征族。这一结论同时使用了特征值恒定和守恒形式。

令 w_i=P_i(u)u_x、D_i=∂_t+λ_i∂_x。对谱投影求导可得
\[
\boxed{
\begin{aligned}
D_iw_i={}&
\sum_{j\ne i}\sum_{k\notin\{i,j\}}
\frac{\lambda_i-\lambda_j}{\lambda_i-\lambda_k}
P_kB(w_i,w_j)\\
&+\sum_{\substack{j<k\\j,k\ne i}}
\frac{(\lambda_j-\lambda_k)^2}
{(\lambda_i-\lambda_j)(\lambda_i-\lambda_k)}
P_iB(w_j,w_k).
\end{aligned}}
\tag{3.2}
\]
这里每项都涉及三个不同特征族；不存在同族平方项。

一个直接推导是先写
\[
D_iw_i
=\sum_{j,k}(\lambda_i-\lambda_j)DP_i[w_j]w_k
-P_iB\Bigl(\sum_jw_j,\sum_kw_k\Bigr).
\]
当 k≠i 时，
\[
DP_i[v]w_k=\frac{P_iB(v,w_k)}{\lambda_i-\lambda_k};
\]
当 k=i 时，
\[
DP_i[v]w_i
=\sum_{k\ne i}\frac{P_kB(v,w_i)}{\lambda_i-\lambda_k}.
\]
代入并使用 (3.1)，两个不同输入的系数相加就是 (3.2) 的第二项。

### 3.1 完整可对角化的等价字典

在上述假设下，下列条件等价：

- Haantjes 张量 H_A 为零；
- Nijenhuis 张量 N_A 为零；
- 存在局部完整 Riemann 坐标；
- B(r_i,r_j)=0 对所有 i≠j 成立；
- 所有向量值一形式 P_i du 闭合；
- A²du 闭合，即 A² 局部也是某个映射的 Jacobian；
- 每个经典解的向量特征波 w_i 精确自由传播。

Haantjes 对角化判据属于成熟理论 [FK]。这里的恒谱保守结构将它化成容易计算的 Hessian 条件：
\[
N_A(v,w)=B(Av,w)-B(Aw,v),
\]
\[
P_kH_A(v_i,v_j)
=(\lambda_i-\lambda_j)(\lambda_k-\lambda_i)(\lambda_k-\lambda_j)
P_kB(v_i,v_j).
\]
又有 d(A²du)=−N_A。

在局部 Riemann 坐标 u=Φ(a) 中，
\[
\partial_i(F\circ\Phi)=\lambda_i\partial_i\Phi.
\]
交换混合导数得到 Φ_ij=0（i≠j），于是
\[
\Phi(a)=c+\sum_i\gamma_i(a_i),\qquad
F(\Phi(a))=d+\sum_i\lambda_i\gamma_i(a_i).
\]
因此
\[
\boxed{
w_i(t,x)=P_i(u_0(x-\lambda_it))u_0'(x-\lambda_it).}
\tag{3.3}
\]
谱投影是全局定义的，局部坐标在交叠处不会改变 w_i；所以这一公式不要求全局 Riemann 坐标或单连通状态域。

特别地，
\[
\|u_x(t)\|_\infty
\le\sum_i\|P_i(u_0)u_0'\|_\infty.
\]
原变量还有精确公式
\[
u(t,x)=u_0(0)+
\sum_i\int_0^{x-\lambda_it}P_i(u_0(s))u_0'(s)\,ds.
\]
这是一条针对已存在经典解的恒等式；若右边离开双曲状态域，不能据它宣称域内整体存在。紧状态范围排除了这一问题。

### 3.2 两种常速度自动不能产生紧状态梯度爆破

这一点甚至允许特征值有常重数。若 A 可对角化且只有两个不同常值 a,b，定义
\[
V_a(u)=\frac{F(u)-bu}{a-b},\qquad
V_b(u)=\frac{F(u)-au}{b-a}.
\]
由 A²=(a+b)A−abI 可知 DV_a=P_a、DV_b=P_b，且 V_a+V_b=u。于是
\[
\boxed{
u(t,x)=V_a(u_0(x-at))+V_b(u_0(x-bt)).}
\tag{3.4}
\]
因此，至少三个不同传播速度是本类紧状态梯度爆破的必要条件。它不只是对分量数的计数。

## 四、一条闭的左特征一形式足以切断三分量反馈

下面的判据不要求凸熵，也不要求完整可对角化。它与已知可约系统的正则机制一致；这里给出不依赖全局完整坐标的原变量证明，不主张文献首创。

**定理。** 设 m=3，F 光滑且常简单谱。解的值域包含于固定 K⊂⊂Ω。假设 K 的某个邻域上存在光滑一形式 α，满足
\[
\alpha A=\lambda_0\alpha,\qquad d\alpha=0,\qquad
\alpha(u)\ne0.
\tag{4.1}
\]
则任意有界 C¹ 初值的经典解在有限时间内不能发生紧状态梯度爆破。

**证明。** 将 α 拉回时空：
\[
u^*\alpha=a(t,x)(dx-\lambda_0dt),\qquad
a=\alpha(u)u_x.
\]
闭合性给出 D_0a=0，因此
\[
a(t,x)=\alpha(u_0(x-\lambda_0t))u_0'(x-\lambda_0t).
\]
在 K 上，α 在 E_0=Ran P_0 上一致非退化。具体可取
\[
r^\#_0(u)=\frac{P_0(u)\alpha(u)^T}{|\alpha(u)|^2},
\qquad P_0u_x=r^\#_0a.
\]
故 w_0=P_0u_x 一致有界。

其余两族记为 +、−。由 dα=0 及 α(r_±)=0 得 α([r_+,r_-])=0。对特征方程求导给出
\[
\ell_0[r_+,r_-]
=\frac{\lambda_+-\lambda_-}
{(\lambda_0-\lambda_+)(\lambda_0-\lambda_-)}
\ell_0B(r_+,r_-).
\]
于是 P_0B(r_+,r_-)=0；另两投影由 (3.1) 已为零，故
\[
B(r_+,r_-)=0.
\]
现在 (3.2) 中 D_+w_+ 与 D_-w_- 的每一剩余项都含 w_0。取 K 上系数界可得
\[
|D_\pm w_\pm|
\le C_K|w_0|(|w_+|+|w_-|).
\]
沿直线特征积分并用 Gronwall，得到
\[
\sup_{0\le s\le t}
\max(\|w_+(s)\|_\infty,\|w_-(s)\|_\infty)
\le M_0e^{C'_Kt}.
\]
加上 w_0 的界即得 u_x 的界。对 C¹ 解，波方程可用分布形式和特征积分解释，或由光滑逼近获得。证毕。

若有全局标量 Riemann 不变量 R，且 dR 不消失，可取 α=dR。闭 α 不必精确，因此定理也允许某些具有周期的状态域。

不能删除“在 K 邻域上存在同一条闭且非退化的 α”而只保留局部 Frobenius 可积性。局部积分因子能否在全状态轨道上拼合，是另一个全局问题；本轮没有证明它自动成立。

## 五、一个严格凸熵、常谱、non-rich 的全局正则系统

### 5.1 明确通量

取凸状态域
\[
\mathcal D=\mathbb R^2\times(0,\infty),\qquad U=(v,w,\rho).
\]
考虑
\[
\boxed{
\begin{aligned}
v_t&=0,\\
w_t+\partial_x\!\left[v+2\log(2\cosh(w/2))-2\log\rho\right]&=0,\\
\rho_t-\partial_x\!\left[\rho\tanh(w/2)\right]&=0.
\end{aligned}}
\tag{5.1}
\]
通量在整个 D 上解析。令 s=tanh(w/2)、σ=1−s²>0，其 Jacobian 为
\[
A=
\begin{pmatrix}
0&0&0\\
1&s&-2/\rho\\
0&-\rho\sigma/2&-s
\end{pmatrix}.
\]
右下块的迹为零、行列式为 −1，所以
\[
\det(\lambda I-A)=\lambda(\lambda^2-1).
\]
特征速度处处是 −1、0、1。

### 5.2 全局严格凸熵

定义
\[
\boxed{
\eta=\frac{2e^v(1+\cosh w)}{\rho},\qquad
q=\frac{2e^v\sinh w}{\rho}.}
\tag{5.2}
\]
直接计算 Dq=Dη A。更重要的是，对任意方向 (a,b,c)，
\[
\boxed{
D^2\eta[(a,b,c),(a,b,c)]
=\eta\left[
(a+sb-c/\rho)^2+\frac{\sigma}{2}b^2+(c/\rho)^2
\right].}
\tag{5.3}
\]
右边除零向量外严格为正，故 η 在整个凸域严格凸。

### 5.3 处处不能完整对角化

一组右特征向量为
\[
r_0=(1,-s,\rho\sigma/2),\quad
r_+=(0,1,\rho(s-1)/2),\quad
r_-=(0,1,\rho(s+1)/2).
\]
其 Lie 括号满足
\[
[r_+,r_-]=0,\qquad
[r_0,r_+]=[r_0,r_-]=\frac{\sigma}{4}(r_++r_-).
\tag{5.4}
\]
由于 σ>0，span(r_0,r_+) 与 span(r_0,r_−) 处处不满足 Frobenius 条件。这排除了两族的局部 Riemann 不变量，因而排除了完整 Riemann 坐标。零速族有全局不变量 v。

这已严格否定
\[
\text{正 Hessian 熵＋常简单谱}\Longrightarrow\text{rich}.
\]

### 5.4 任意紧状态 C_b¹ 初值的整体正则性

作全局变量变换
\[
X=\frac{e^v(1+e^w)}{\rho},\qquad
Y=\frac{e^v(1+e^{-w})}{\rho}.
\]
其逆为
\[
w=\log(X/Y),\qquad
\rho=e^v(1/X+1/Y).
\tag{5.5}
\]
因此 (v,w,ρ)↔(v,X,Y) 是 D 与 R×(0,∞)² 间的微分同胚。

记 c(x)=v_0'(x)。链式法则将系统化成
\[
\boxed{
X_t+X_x=c(x)H(X,Y),\qquad
Y_t-Y_x=-c(x)H(X,Y),\qquad
H(X,Y)=\frac{XY}{X+Y}.}
\tag{5.6}
\]
这里 v=v_0(x)，η=X+Y、q=X−Y，两个源项相消给出熵守恒。

设初始状态函数及一阶导数有界，且 infρ_0>0。于是存在 0<m≤M，使 m≤X_0,Y_0≤M。令 C=||v_0'||∞。沿两族特征，
\[
|D_+\log X|\le C,\qquad |D_-\log Y|\le C,
\]
因此
\[
\boxed{me^{-Ct}\le X,Y\le Me^{Ct}.}
\tag{5.7}
\]

若对空间直接求导，会遇到并未假定存在的 v_0''。改为对时间求导，置 P=X_t、Q=Y_t：
\[
D_+P=c(H_XP+H_YQ),\qquad
D_-Q=-c(H_XP+H_YQ).
\]
而
\[
H_X=\frac{Y^2}{(X+Y)^2},\qquad
H_Y=\frac{X^2}{(X+Y)^2},\qquad H_X+H_Y\le1.
\]
令
\[
P_*=\max\{\|cH(X_0,Y_0)-X_0'\|_\infty,
\|Y_0'-cH(X_0,Y_0)\|_\infty\}.
\]
特征积分和 Gronwall 给出
\[
\max(\|P(t)\|_\infty,\|Q(t)\|_\infty)\le P_*e^{Ct}.
\]
再利用
\[
X_x=cH-P,\qquad Y_x=Q+cH
\]
以及 H≤Me^{Ct}/2，得到
\[
\boxed{
\max(\|X_x(t)\|_\infty,\|Y_x(t)\|_\infty)
\le(P_*+CM/2)e^{Ct}.}
\tag{5.8}
\]

由逆变换，设 V=||v_0||∞，
\[
|v|\le V,\quad |w|\le\log(M/m)+2Ct,
\]
\[
\frac{2e^{-V}}M e^{-Ct}\le\rho\le\frac{2e^V}m e^{Ct}.
\tag{5.9}
\]
所以每个有限时间区间内，状态都处于 D 中某个紧集，所有一阶导数有界。

为使证明确实适用于 C_b¹，可分别对 v_0、X_0、Y_0 用正核磨光，保持 m,M 与 C 的统一界。先由特征积分方程和 H 的 Lipschitz 性，得到 X_n、Y_n 在每个有限传播锥内局部一致收敛。其时间导数满足上面的线性方程，系数与初值均局部一致收敛，故 P_n、Q_n 也局部一致收敛。最后由 X_{n,x}=c_nH−P_n、Y_{n,x}=Q_n+c_nH 回收空间导数的局部一致收敛。极限就是 C¹ 解。该论证不要求初始一阶导数在全直线上一致连续。特征积分方程的差估计给出唯一性。

### 5.5 来源和研究意义

构造起点是 [JK] Example 6.17 的两参数 β-family。独立重构可取
\[
h(X,Y,Z)=2X(\log X-1)+2Y(\log Y-1)-(X+Y)\log Z,
\]
\[
g(X,Y,Z)=(X-Y)\log Z.
\]
在已知框架
\[
R_1=(0,Y,Z),\quad R_2=(X,0,Z),\quad R_3=(1,1,0)
\]
中，
\[
R^TD^2hR=\operatorname{diag}
\left(X+Y,X+Y,\frac{2(X+Y)}{XY}\right)>0,
\]
\[
R^TD^2gR=\operatorname{diag}(-(X+Y),X+Y,0).
\]
两个 Hessian 的广义特征值因而恒定。取守恒变量 u=∇h 和通量 F(u)=∇g(p(u))，Legendre 熵是 X+Y；再作线性守恒变量变换即得 (5.1)。

这个构造将 β 系统、确定号 Hessian 铅笔和守恒律联系起来，是后续寻找熵类例子的具体工具。所查 arXiv 版本有一处势函数显示式与其 β-family 不相容；我们以直接 Hessian 重构及精确检查确定所用公式，详见配套报告，不依赖对原文公式的未经验证照抄。

取 z_+=log X、z_−=log Y 后，(5.6) 正是 Li 2009 (4.5) 的两步完全可约形；该文 p.527 已明确说明恒谱两步类有正面结果 [Li]。因此本例整体正则性不应被标成超越这一已知理论的一般新定理。

更进一步，对这个已知两参数 β-family 作任意正定选择并改变另一 Hessian 的参数，总会保留一个固定的线性左特征方向。相应系统仍化成两个移动变量受同一个平移变量驱动的半线性方程。因此，继续在这一 family 内调参数不能找到不可约的反馈爆破。

## 六、原爆破通量在开区域内稳定地排斥凸熵

这是本轮对旧反例的一个新的、严格的结构应用。

### 6.1 一般三族代数约束

对任意三分量严格双曲光滑守恒律，不要求常谱，取 λ_1<λ_2<λ_3。若 H=D²η 是熵 Hessian，则 HA 对称，因此 H(r_i,r_j)=0（i≠j）。记
\[
\beta_i=H(r_i,r_i),\qquad
b_i=\ell_iD^2F[r_j,r_k],\quad\{i,j,k\}=\{1,2,3\}.
\]
微分 HA=(HA)^T，利用 D³η 全对称，消去唯一的三混合三阶导数，得到
\[
\boxed{
(\lambda_3-\lambda_2)b_1\beta_1
-(\lambda_3-\lambda_1)b_2\beta_2
+(\lambda_2-\lambda_1)b_3\beta_3=0.}
\tag{6.1}
\]
这属于已知 β 系统的代数相容性 [JK]。若三个系数同号且非零，则 β_i≥0 迫使 β_i=0，因而 H=0。该结论与特征向量归一化无关。

### 6.2 对固定旧通量的精确应用

回忆旧通量由
\[
\psi_\lambda(F(u)-\lambda u)=0,\qquad \lambda=-1,0,1
\]
确定，其中
\[
\Theta_\lambda(y)=-\frac12\log\frac{y_1^2+y_2^2}{1+\lambda^2},
\quad
\psi_\lambda(y)=y_3-\cos\Theta_\lambda(y)+\lambda\sin\Theta_\lambda(y).
\]
在柱面
\[
G(\theta,\phi,0)=(e^{-\theta}\cos\phi,e^{-\theta}\sin\phi,\sin\theta)
\]
上，
\[
F(G)=(e^{-\theta}\sin\phi,-e^{-\theta}\cos\phi,\cos\theta).
\]
旧构造已证明同一个光滑解析通量在固定柱面的开邻域上存在。

对隐式方程二次微分得到
\[
\ell_i B(r_j,r_k)
=-(\lambda_j-\lambda_i)(\lambda_k-\lambda_i)
D^2\psi_i(F-\lambda_i u)[r_j,r_k].
\tag{6.2}
\]
代入旧框架，得到
\[
\begin{aligned}
b_-&=2\sin\theta-2\sin3\theta+3\cos\theta-\cos3\theta,\\
b_0&=-(2\sin\theta+\cos\theta)\cos2\theta,\\
b_+&=-2\sin\theta-2\sin3\theta-\cos\theta-\cos3\theta.
\end{aligned}
\tag{6.3}
\]

选取实际被解访问的状态
\[
u^\dagger=(e^{\pi/3},0,-\sqrt3/2)
=u(1/2,-\sqrt3/2).
\]
它对应 θ=−π/3、φ=0。于是
\[
b_-=\frac52-\sqrt3,\quad
b_0=\frac14-\frac{\sqrt3}{2},\quad
b_+=\frac12+\sqrt3.
\]
代入 (6.1)：
\[
\boxed{
\left(\frac52-\sqrt3\right)\beta_-
+\left(\sqrt3-\frac12\right)\beta_0
+\left(\sqrt3+\frac12\right)\beta_+=0.}
\tag{6.4}
\]
三个系数都大于 3/4，故任意半正定 H 必为零。

严格正号在 u^\dagger 的一个闭包位于 Ω 内的小开球 V 上保持。因此每个凸熵在 V 上都只能是仿射函数。这不是只排除全局单值熵，也不依赖状态域的洞。

系数连续依赖 F 的前两阶导数；简单实谱在小扰动下保持。所以存在 F 的一个 C² 邻域，使其中所有通量在 V 上都没有非仿射凸熵，即使扰动后特征值不再恒定。

这里稳定的是“无凸熵”障碍，不是奇解动力学。不能据此宣称爆破对数据或通量任意小扰动稳定。

以上先对 C³ 熵作普通微分即可。对 C² 熵，可对 HA=(HA)^T 作分布微分，在同一线性组合中消去全部 D³η 分布，余下连续函数 (6.1) 必逐点为零，得到相同结论。

## 七、Qu 全文把临界端点定位得更精确

用户补充的文件确为 Peng Qu, JDE 251 (2011), 2066–2081，DOI 10.1016/j.jde.2011.07.005。已核读全文 [Qu]。

其 Theorems 1、2、2′ 的 L^p 梯度条件严格为 1<p≤∞，不包含 p=1。更关键的是，p.2077 的 (34) 已使用
\[
\boxed{
\lim_{\delta\downarrow0}
\sup_{t<T,x}\int_{x-\delta}^{x+\delta}|u_x(t,y)|\,dy=0}
\tag{7.1}
\]
这一一致局部总变差不集中条件。pp.2077–2078 的 (35) 与 Theorem 4′ 又包括超线性 Orlicz 控制。我们在取得全文前独立推得的这些准则属于重推，不是新增定理。

其机制可以直接理解：不同速度的交叉乘积具有小总变差吸收估计。若所有足够短区间的变差一致小，就可以在某个较晚但固定的时刻截取小变差辅助数据，用有限传播覆盖终止时刻，得到统一梯度界。该证明适用于紧状态 K⊂⊂Ω；这不等于把旧通量延拓成全空间双曲通量。

### 7.1 原反例恰好显示 weak-L¹ 不够

对旧固定紧支撑扰动版本，置 τ=1−t，有
\[
\sup_{t<1}\|u_x(t)\|_{L^{1,\infty}}<\infty,
\]
而
\[
\boxed{
\|u_x(t)\|_{L^1}
=2\cosh(\pi/2)\log\frac1{1-t}+O(1).}
\tag{7.2}
\]
原因是中心区有 |u_x|≲(τ²+x²)^(-1/2)，且 τ≪|x|≪1 时，
\[
|u_x|\sim\frac{e^{-\pi/2}}x\quad(x>0),\qquad
|u_x|\sim\frac{e^{\pi/2}}{|x|}\quad(x<0).
\]
截断辅助区的贡献保持有界。上述公式指固定紧支撑局部化解；未截断的显式解在每个时刻的全空间 L¹ 梯度本来就无穷，不能拿来声称有限强 L¹ 初始范数。

因此 weak-L¹ 控制不能代替 (7.1)，但强 L¹ 有界是否足够仍未由此解决。

### 7.2 强 L¹ 端点剩下的具体障碍

若假设 sup_{t<T}TV(u(t))≤M，由小变差继续性可取统一阈值 ε_K>0：每个有限位置的终端经典奇点附近，在所有足够晚的时刻，变差质量至少为 ε_K。于是对紧支撑扰动，终端经典奇点最多有 floor(M/ε_K) 个；任何变差测度弱星极限在每个这样的点都有至少 ε_K 的原子。

另外，
\[
\|u_t(t)\|_{L^1}\le \sup_K\|A\|\,TV(u(t))
\]
给出 L¹ 终端迹。但 |D_xu| 的集中原子可能在向量分布导数中相互抵消，因此 BV 终端迹不能自动排除隐藏振荡。这是当前端点论证缺少的一步。

简单相似形式 u=U(x/(T−t)) 无法提供反例，因为
\[
(yI+A(U))U'=0
\]
在除有限个 y=−λ_i 外的地方可逆，连续性迫使 U'≡0。若强 L¹ 端点失败，需要更复杂的集中机制，不能直接缩放一个固定光滑轮廓。

这里只断言本项目没有解决该端点、Qu 2011 没有包含它；没有把这自动升级为截至今天整个文献中的开放问题声明。

## 八、旧柱面内的动力学为何不足以回答稳定性

在 n=0、|θ|<π/2 的局部提升坐标内，原 PDE 给出
\[
\theta_t=\phi_x,\qquad \phi_t=-\theta_x,\qquad
\cos\theta\,\phi_x=\sin\theta\,\theta_x.
\]
所以 φ+log cosθ=f(t)。置 z=tanθ，得到
\[
z_x=-f'(t)=a(t),\qquad z_t=a(t)z.
\]
从而 z=a(t)x+b(t)，并满足
\[
a'=a^2,\qquad b'=ab,\qquad f'=-a.
\]
在局部矩形内，所有这类解都具有
\[
\theta=\arctan\frac{a_0x+b_0}{D},\qquad
\phi=f_0+\frac12\log\!\left(D^2+(a_0x+b_0)^2\right),
\quad D=1-a_0(t-t_0).
\tag{8.1}
\]
因此面内兼容解实际只有有限个参数，并不是任意 θ、φ 初值都能留在柱面上。当 a_0>0 且聚焦点位于空间区间中时，出现 Riccati 爆破；在相位覆盖上 φ→−∞，而投影状态沿圆周无限绕行，仍处于紧集。

原柱面不是对任意面上数据都不变的流形。离面扰动的反馈是稳定性研究中真正未处理的部分。单纯把 φ 提升到实数覆盖会把紧值域变成逃逸；覆盖映射不是保紧的全局状态微分同胚，不能据此消去原变量中的反例。

## 九、越过可约类的有限阶进展：八阶确定号 Hessian 铅笔

本节提供一个可独立复验的有限阶结论。它并没有解决精确 Hessian 铅笔的局部存在问题，但排除了若干看起来可能的低阶刚性解释。

这里 x,y,z 是熵变量的三个坐标，不是 PDE 的空间坐标。设
\[
S=x^2+z^2,\quad P=x^2z^2,\quad Y=y^2,\quad D=x^2-z^2.
\]
定义 h=Σ_{k=2}^8 h_k、g=Σ_{k=2}^8 g_k，其中各 h_k、g_k 为 k 次齐次多项式：
\[
\begin{aligned}
h_2&=(S+Y)/2,& h_3&=0,\\
h_4&=-SY/4+P/2,& h_5&=0,\\
h_6&=\frac3{16}S(Y^2-2SY+4P),\\
h_7&=xyzD\left(\frac95S+\frac34Y\right),\\
h_8&=\frac{79}{80}YS^3-\frac7{40}PS^2
+\frac98Y^2S^2-\frac{411}{40}PYS\\
&\qquad-\frac5{32}Y^3S+\frac{13}{5}P^2-\frac94PY^2,
\end{aligned}
\tag{9.1}
\]
\[
\begin{aligned}
g_2&=-D/2,&g_3&=xyz,\\
g_4&=DY/2,&g_5&=xyz(S/2-Y),\\
g_6&=\frac D2(SY-Y^2-P),\\
g_7&=xyz\left(Y^2-2SY-\frac{31}{20}S^2+\frac{28}{5}P\right),\\
g_8&=D\left(-\frac{37}{40}YS^2+\frac{44}{5}PY
+\frac3{10}PS-\frac32Y^2S+\frac12Y^3\right).
\end{aligned}
\tag{9.2}
\]

**有限阶命题。** 令 H=D²h、G=D²g。则
\[
H(0)=I,\quad G(0)=\operatorname{diag}(-1,0,1),\quad D^3h(0)=0,
\]
\[
\boxed{\det(G-\lambda H)=O(|(x,y,z)|^7),\qquad \lambda=-1,0,1.}
\tag{9.3}
\]
三个行列式的首个非零齐次项都恰好是七次。另一方面，取局部守恒变量 u=∇h(p)、通量 F(u)=∇g(p(u))，基点的三个混合系数都满足
\[
b_1=b_2=b_3=1.
\]
对应三个循环横向 Lie 括号系数分别为 −1/2、−1/2、−2，因此三个特征族在基点都没有局部 Riemann 不变量；这一非零性质对这个实际的截断多项式系统在小邻域中也保持。

**核验方法。** 对 (9.1)–(9.2) 作两次微分，用 3×3 行列式的六排列公式逐项相乘。三个多项式的所有总次数≤6 系数均精确为零。两个独立实现分别使用完整 SymPy 展开和稀疏截断多项式运算，已实际通过。作为防止把有限阶误当精确方程的证据，λ=0 的七次残差为
\[
\frac35xyz\left(
93x^4+150x^2y^2-240x^2z^2-70y^4+150y^2z^2+93z^4
\right),
\tag{9.4}
\]
它不恒为零。

H(0)=I 保证 H 在某个邻域正定，因此 Legendre 构造确实给出一个解析、严格凸熵、三族都不可积的局部守恒律。但是它的特征值只能断言
\[
\mu_i(p)=\lambda_i+O(|p|^7),
\]
不能断言恒定，也不能断言各场线性退化。本节的意义是：把“凸熵至少强迫一个可积族”证明为一般恒谱定理时，不能仅依靠已检查的这些有限阶条件。

### 9.1 一个更具体的精确降维候选

另有一个简单有理势
\[
\boxed{
g_*(x,y,z)=\frac{-x^2+2xyz+z^2}{2(1+y^2)}.}
\tag{9.5}
\]
它在整个实空间解析，满足 det D²g_*=0，且 x,z 主子式为 −1/(1+y²)，故 Hessian 的秩恰为二。一个核向量是
\[
\left(\frac{z+xy}{1+y^2},\ 1,\ \frac{-x+yz}{1+y^2}\right).
\]
现在只需寻找一个正定 Hessian 势 h，精确满足
\[
\boxed{
\det D^2(h+g_*)=0,\qquad \det D^2(h-g_*)=0.}
\tag{9.6}
\]
因为 det D²g_*=0，若 (9.6) 成立且 D²h>0，三个广义特征值就精确是 −1、0、1。

这把搜索降为“给定一个有理函数，解一对关于 h 的 Monge–Ampère 方程”。本轮验证了 g_* 的六阶 Taylor 截断可配上另一个六阶 h，使三行列式所有次数≤4 的项消失；但没有将这个特定 g_* 延拓为精确的 h，也没有把 (9.1)–(9.2) 的八阶证书误用于这一不同候选。

这个明确的问题比继续调可约模型的常数更值得研究。真正的下一步是证明相容系统的局部存在与收敛，或找到不能被自由 Taylor 系数吸收的不变量障碍；继续机械增高截断阶数本身不构成完成。

## 十、下一阶段的研究判断

继续调旧轮廓、继续改变 Example 6.17 的两个参数、或继续重复局部总变差不集中证明，边际价值都很低。前三部分已有明确障碍或成熟理论。

更值得研究的是一个有具体代数模型的边界：

\[
D^2h>0,\qquad
\operatorname{spec}\bigl((D^2h)^{-1}D^2g\bigr)
=\{\lambda_1,\lambda_2,\lambda_3\}.
\]

这一 Hessian 铅笔自动产生凸熵守恒律。问题是：能否使三个特征族同时没有局部 Riemann 不变量，并进一步产生无法由某个受控族切断的反馈？本轮已经排除了“凸熵强迫全部可积”的猜测，但尚未证明它强迫至少一个可积族，也没有构造完整的三族不可约熵系统。

该问题必须分成两个层次：先解决 Hessian 铅笔的局部相容性与几何结构，再讨论其 PDE 动力学。第九节的八阶证书已经超过仅检查点态 β 关系，但仍不等于全阶形式解，更不等于收敛的解析通量。相关计算和剩余缺口已单独记录，有限阶结果不混入精确恒谱定理。

另一条实质路线是强 L¹ 端点：寻找或排除有限点变差原子。现有对数绕行反例消耗无限总变差，不能靠参数微调回答这一问题。

## 十一、核验、文件与引用

配套笔记：

- lean_scope_audit.md：现有 Lean 的真实规格与公理审计。
- literature_structure.md：结构等价字典、全向量波公式、两速度结论。
- convex_entropy_nonrich_global_model.md：新显式模型、Hessian 铅笔、完整 C¹ 存在唯一性证明。
- convex_model_audit.md：上述模型的独立复核。
- entropy_obstruction_round4.md：原通量的局部稳定凸熵障碍。
- critical_variation.md：Qu 全文定位、小变差重证、weak-L¹ 与强 L¹ 端点。
- surface_dynamics_and_lift.md：柱面解的完整局部分类与覆盖解释。
- feedback_frontier.md：受控特征族判据及已知 β-family 的反馈限制。
- irreducible_entropy_frontier.md：八阶 jet、首个相容条件、明确有理候选与尚缺的存在论。
- finite_jet_audit.md：八阶证书的独立算法审计。

六个精确代数脚本已实际通过：

- verify_structure_dictionary.py；
- verify_entropy_obstruction.py；
- verify_convex_entropy_nonrich_model.py。
- verify_feedback_family.py；
- verify_irreducible_entropy_frontier.py；
- verify_finite_jet_independent.py。

这些脚本核验代数恒等式，不替代存在性、逼近和继续性证明；本轮新增结论没有声称已由 Lean 形式化。知识库以明确假设、状态、依赖和反例边记录结果，不把文献摘要当作完整定理。

### 参考资料

[Majda] A. Majda, Compressible Fluid Flow and Systems of Conservation Laws in Several Space Variables, Springer, 1984. 用户提供全文；本项目精确定位 §3.2 p.89 (3.31)、p.81 (3.2a) 及 pp.48–51 的存在论框架。

[Li] Tatsien Li, Mechanism of the Formation of Singularities for Quasilinear Hyperbolic Systems, International Journal of Numerical Analysis and Modeling 6 (2009), 520–530. §4 (4.5)、(4.14)–(4.15)，以及 §5。
https://www.math.ualberta.ca/ijnam/Volume-6-2009/No-3-09/2009-03-11.pdf

[Qu] Peng Qu, Mechanism of singularity formation for quasilinear hyperbolic systems with linearly degenerate characteristic fields, Journal of Differential Equations 251 (2011), 2066–2081. DOI 10.1016/j.jde.2011.07.005. 本轮已核读用户提供的全部 16 页，尤其 pp.2068–2069、2077–2078。
https://doi.org/10.1016/j.jde.2011.07.005

[JK] Helge Kristian Jenssen and Irina A. Kogan, Extensions for Systems of Conservation Laws, arXiv:1103.5250v2. §2.4、Observation 2.12、Example 6.17。本文以实际查阅版本及其页码为准。
https://arxiv.org/pdf/1103.5250

[FK] E. V. Ferapontov and K. R. Khusnutdinova, The Haantjes tensor and double waves for multi-dimensional systems of hydrodynamic type: a necessary condition for integrability, arXiv:nlin/0412064. Introduction, Theorem 1。
https://arxiv.org/pdf/nlin/0412064

[PY] Yue-Jun Peng and Yong-Fu Yang, Long-time behaviors and stability of entropy solutions for linearly degenerate hyperbolic systems of rich type, arXiv:1204.3676. 用于辨认 rich 类已有理论，不据其结论推断一般 non-rich 系统。
https://arxiv.org/pdf/1204.3676

[A] Sergey I. Agafonov, Duality for systems of conservation laws, arXiv:1908.00585. 特定 Temple 类与最大秩 web 的联系；本轮没有把它误用为所有常谱通量的分类。
https://arxiv.org/pdf/1908.00585
