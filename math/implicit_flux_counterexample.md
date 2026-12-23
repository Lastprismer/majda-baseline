# An explicit finite-dimensional definition of the constant-spectrum flux

Research record, 2026-12-05.

This construction replaces the Cauchy–Kowalevski step of the preceding cylinder example by three explicit scalar equations and a uniform contraction. It supplies a fixed analytic flux on a completely specified open domain, together with a globally defined smooth left eigenframe. No Cauchy–Kowalevski theorem, angular analytic continuation, or unspecified neighborhood width is needed.

## 1. A general hypersurface construction

Let \(\lambda_1,\ldots,\lambda_N\) be distinct real constants. Let \(\psi_i\) be real-analytic scalar functions defined near points \(y_i^*\in\mathbb R^N\). Suppose \(u^*,f^*\) satisfy
\[
\psi_i(f^*-\lambda_i u^*)=0
\]
and the matrix with rows
\[
L_i^* = D\psi_i(f^*-\lambda_i u^*)
\]
is invertible. The analytic implicit function theorem gives a unique local analytic map \(F(u)\), with \(F(u^*)=f^*\), satisfying
\[
\psi_i(F(u)-\lambda_i u)=0.
\tag{1.1}
\]

Let \(L(u)\) have rows \(D\psi_i(F(u)-\lambda_i u)\). Differentiating (1.1) gives
\[
L(u)DF(u)=\operatorname{diag}(\lambda_1,\ldots,\lambda_N)L(u).
\tag{1.2}
\]
Thus \(DF=L^{-1}\operatorname{diag}(\lambda_i)L\): it has precisely the prescribed constant simple spectrum, and \(L\) is a smooth left eigenframe.

The construction is also a local normal form for constant-simple-spectrum fluxes. Indeed, if \(F\) has this spectrum, each map \(u\mapsto F(u)-\lambda_i u\) has constant rank \(N-1\). The constant-rank theorem puts its local image in an analytic hypersurface \(\psi_i=0\). Its nonzero normal is a left eigenvector for \(\lambda_i\); the \(N\) normals are independent because the eigenvalues are distinct. This converse is local only; it does not claim globally defined hypersurfaces for arbitrary fluxes.

## 2. Three explicit hypersurfaces

For \(\lambda\in\{-1,0,1\}\) and \(y=(y_1,y_2,y_3)\) with \(y_1^2+y_2^2>0\), define
\[
R(y)=\sqrt{y_1^2+y_2^2},\qquad
\Theta_\lambda(y)
=-\log\frac{R(y)}{\sqrt{1+\lambda^2}},
\]
\[
\boxed{
\psi_\lambda(y)
=y_3-\cos\Theta_\lambda(y)+\lambda\sin\Theta_\lambda(y).
}
\tag{2.1}
\]
These are single-valued real-analytic functions on their stated domains.

For \(u=(u_1,u_2,u_3)\), let
\[
r=\sqrt{u_1^2+u_2^2},\quad
\theta=-\log r,\quad
s=\sin\theta,\quad c=\cos\theta,\quad
n=u_3-\sin\theta.
\]
Fix the numerical constants
\[
\boxed{\delta=2^{-21},\qquad \varepsilon=2^{-32}.}
\tag{2.2}
\]
The fixed state domain is
\[
\boxed{
\Omega_{\rm imp}
=\{u:r>0,\ |\theta|<2,\ |n|<\varepsilon\}.
}
\tag{2.3}
\]
Define the reference vector
\[
F_{\rm ref}(u)=(u_2,-u_1,\cos\theta).
\tag{2.4}
\]
The flux \(F_{\rm imp}(u)\) will be the unique solution in the closed ball
\[
|f-F_{\rm ref}(u)|\le\delta
\tag{2.5}
\]
of the three explicit scalar equations
\[
\boxed{
\psi_\lambda(f-\lambda u)=0,\qquad \lambda=-1,0,1.
}
\tag{2.6}
\]
The next section proves existence, uniqueness in this ball, and analyticity throughout the fixed domain. Equations (2.2)–(2.6) are therefore a complete fixed definition of the PDE flux.

## 3. Uniform contraction and absence of branch ambiguity

### 3.1 Reference Jacobian

Use the orthogonal cylindrical frame \(E=[e_r,e_\phi,e_z]\). Put
\[
u=E(r,0,s+n)^T,\qquad f=E(B_0+h),\qquad
B_0=(0,-r,c)^T.
\]
The three equations become
\[
Q_\lambda(\theta,n,h)
=\psi_\lambda\bigl(B_0+h-\lambda(r,0,s+n)^T\bigr)=0.
\tag{3.1}
\]
They contain no angular coordinate.

At \(h=0\), the planar radius of the \(\lambda\)-th argument is
\(\sqrt{1+\lambda^2}\,r\). Hence
\[
\Theta_\lambda=\theta,\qquad
Q_\lambda(\theta,n,0)=-\lambda n.
\tag{3.2}
\]

Writing \(d_\lambda=\sin\Theta_\lambda+\lambda\cos\Theta_\lambda\), the gradient is
\[
D\psi_\lambda(y)
=\left(-d_\lambda\frac{y_1}{R^2},
        -d_\lambda\frac{y_2}{R^2},1\right).
\tag{3.3}
\]
Thus the reference Jacobian, ordered by \(\lambda=-1,0,1\), has rows
\[
\ell_\lambda^0
=\left(
\frac{\lambda(s+\lambda c)}{(1+\lambda^2)r},
\frac{s+\lambda c}{(1+\lambda^2)r},
1\right).
\tag{3.4}
\]
Explicitly,
\[
L_0=
\begin{pmatrix}
(c-s)/(2r)&-(c-s)/(2r)&1\\
0&s/r&1\\
(c+s)/(2r)&(c+s)/(2r)&1
\end{pmatrix},
\qquad
\boxed{\det L_0=-\frac1{2r^2}.}
\tag{3.5}
\]
Its inverse is
\[
\boxed{
L_0^{-1}=
\begin{pmatrix}
r(c-s)&-2cr&r(c+s)\\
-r(c+s)&2sr&r(c-s)\\
s(c+s)&c^2-s^2&s(s-c)
\end{pmatrix}.
}
\tag{3.6}
\]
The Frobenius norm identity is
\[
\|L_0^{-1}\|_F^2
=8r^2+1-2s^2+4s^4
\le8r^2+3.
\tag{3.7}
\]
For \(|\theta|\le2\), the elementary bound \(e<3\) gives \(1/9<r<9\). Consequently \(\|L_0^{-1}\|<26<256\). We use the coarser constant 256 below to keep all subsequent thresholds dyadic.

### 3.2 Hessian bound

Let \(v=y_\perp/R\). The planar Hessian of \(\psi_\lambda\) has radial eigenvalue
\[
\frac{d_\lambda+e_\lambda}{R^2},
\qquad e_\lambda=\cos\Theta_\lambda-\lambda\sin\Theta_\lambda,
\]
and tangential eigenvalue
\[
-\frac{d_\lambda}{R^2}.
\tag{3.8}
\]
All entries involving the third coordinate are zero. Since \(\lambda\in\{-1,0,1\}\),
\[
|d_\lambda|\le\sqrt2,\qquad
|d_\lambda+e_\lambda|\le2.
\tag{3.9}
\]
For \(|h|\le\delta\), each argument in (3.1) has planar radius
\[
R_\lambda\ge r-\delta>\frac1{16}.
\]
Therefore
\[
\|D^2\psi_\lambda\|\le512.
\tag{3.10}
\]
Stacking the three row estimates gives
\[
\|D_hQ(\theta,n,h)-L_0(\theta)\|
\le1024|h|.
\tag{3.11}
\]
The reference Jacobian is independent of \(n\), because the gradient (3.3) does not depend on \(y_3\).

### 3.3 Fixed-point map

Define
\[
\mathcal T_{\theta,n}(h)
=h-L_0(\theta)^{-1}Q(\theta,n,h).
\tag{3.12}
\]
On the closed ball \(|h|\le\delta\),
\[
\|D\mathcal T_{\theta,n}\|
\le256\cdot1024\delta=\frac18.
\tag{3.13}
\]
Moreover,
\[
|\mathcal T_{\theta,n}(0)|
\le256\sqrt2\,|n|
<512\varepsilon=\delta/4.
\tag{3.14}
\]
Thus
\[
|\mathcal T_{\theta,n}(h)|
\le\delta/4+\delta/8=3\delta/8<\delta.
\]
The contraction mapping theorem proves a unique root \(h(\theta,n)\) in the prescribed closed ball for every \(|\theta|<2,\ |n|<\varepsilon\).

This also gives an explicit uniformly convergent definition:
\[
h^{(0)}=0,\qquad
h^{(m+1)}
=h^{(m)}-L_0^{-1}Q(\theta,n,h^{(m)}).
\tag{3.15}
\]
The convergence factor is at most \(1/8\). In particular, the definition contains neither an unspecified root choice nor a continuation path.

The derivative \(D_hQ\) is invertible throughout this ball, since
\[
\|L_0^{-1}(D_hQ-L_0)\|\le1/8.
\]
The ordinary analytic implicit function theorem shows that the unique root is analytic locally in \((\theta,n)\). Uniqueness in the same fixed ball makes these local functions agree, so \(h\) is analytic on the whole parameter rectangle.

Returning to Cartesian coordinates gives a single-valued analytic \(F_{\rm imp}\) on \(\Omega_{\rm imp}\). Periodicity is automatic because the entire defining equation and root ball are rotation-equivariant. Equivalently, the Cartesian formulation (2.3)–(2.6) never requires an angular branch.

## 4. Exact spectrum, a global eigenframe, and a symmetrizer

Define \(L(u)\) to have rows
\[
\ell_\lambda(u)=D\psi_\lambda(F_{\rm imp}(u)-\lambda u),
\qquad\lambda=-1,0,1.
\tag{4.1}
\]
The preceding Jacobian estimate proves that \(L\) is invertible everywhere on the fixed domain. Differentiating (2.6) gives
\[
\ell_\lambda(u)(DF_{\rm imp}(u)-\lambda I)=0,
\]
or
\[
\boxed{
L\,DF_{\rm imp}
=\operatorname{diag}(-1,0,1)L.
}
\tag{4.2}
\]
This proves constant strict hyperbolicity everywhere, and supplies globally defined smooth left eigenvectors without an eigenline-orientation argument or a Kato transport construction.

The matrix
\[
S(u)=L(u)^TL(u)
\tag{4.3}
\]
is a smooth positive definite symmetrizer:
\[
S\,DF_{\rm imp}
=L^T\operatorname{diag}(-1,0,1)L
\]
is symmetric. For example, the above bounds imply \(\|L^{-1}\|<300\), so
\[
S\ge\frac1{90000}I
\]
throughout the entire fixed state domain. Uniform upper bounds also follow from (3.4) and (3.11). No entropy interpretation of \(S\) is asserted.

On the reference cylinder \(n=0\), the root is \(h=0\). Hence
\[
F_{\rm imp}(G(\theta,\phi,0))
=(r\sin\phi,-r\cos\phi,\cos\theta),
\tag{4.4}
\]
exactly the trace required by the explicit solution.

Its Jacobian there is
\[
E^TDF_{\rm imp}E=
\begin{pmatrix}
2cs&1&2rs\\
2c^2-1&0&2rc\\
s(1-2c^2)/r&0&-2cs
\end{pmatrix}.
\tag{4.5}
\]
This follows either by computing \(L_0^{-1}\operatorname{diag}(-1,0,1)L_0\), or by differentiating the implicit equations. Thus the previous topology and convex-entropy obstruction calculations remain applicable.

## 5. Exact solution and compact smooth initial data

Let
\[
\tau=1-t,\quad w=\tau+ix,\quad
\bar u(t,x)=
\left(\Re w^i,\Im w^i,\frac{x}{\sqrt{\tau^2+x^2}}\right),
\]
with the right-half-plane logarithm. Its states belong to the fixed compact cylinder
\[
K=G([-\pi/2,\pi/2]\times\mathbb S^1\times\{0\})
\Subset\Omega_{\rm imp}.
\]
The trace (4.4) gives
\[
F_{{\rm imp},1}(\bar u)+iF_{{\rm imp},2}(\bar u)
=-iw^i,\qquad
F_{{\rm imp},3}(\bar u)=\frac{\tau}{\sqrt{\tau^2+x^2}}.
\]
Direct differentiation proves \(\bar u_t+\partial_xF_{\rm imp}(\bar u)=0\), and
\[
|\bar u_x(t,0)|=\frac{\sqrt2}{1-t}.
\]
All initial derivatives are uniformly bounded.

The finite-propagation localization argument in the preceding report applies verbatim to this new fixed flux: it uses only smooth coefficients, the three constant speeds, a compact state neighborhood, and the explicit central solution. Choose the cutoff scale once from the corresponding fixed small-gradient threshold for \(F_{\rm imp}\), then translate the background state \((1,0,0)\). This gives one fixed datum in \(C_c^\infty\), compact state range, and the same center blow-up law. The fixed cutoff scale is chosen using this flux and this specified domain; no identity of cutoff choices with earlier versions is required.

For the new construction no assertion of equality with the earlier CK flux is needed. Both have the same cylinder trace and the same surface Jacobian, and the proof above is self-contained at the flux-construction step.

## 6. What this improves, and what it does not

The former proof used an analytic PDE theorem to construct the flux away from a prescribed surface. Here the flux is determined by three explicit scalar functions, a specified dyadic domain width, a specified root ball, and an elementary contraction with rate at most \(1/8\). The global smooth eigenframe and symmetrizer are explicit as well.

The construction retains the annular state domain, the absence of a global strictly convex entropy near the full state range, and the oscillatory terminal behavior. It does not supply a strictly hyperbolic flux on a convex state domain, nor a continuous terminal state.

The companion script verify_majda_implicit_flux.py verifies the finite algebraic and differential identities used here. Uniform contraction, analyticity, local hyperbolic existence, and finite-propagation gluing are proved in the text rather than inferred from numerical experiments.
