#!/usr/bin/env python3
"""Exact symbolic checks for the constant-spectrum convex-entropy non-rich model.

This checks finite algebraic identities, not the analytic global-existence proof.
Run: python3 scripts/verify_convex_entropy_nonrich_model.py
"""
import sympy as s


def zero(expr):
    if isinstance(expr, s.MatrixBase):
        assert all(s.simplify(e) == 0 for e in expr), expr
    else:
        assert s.simplify(expr) == 0, expr


# 1. Reconstruct Jenssen--Kogan Example 6.17's beta family.
x, y, z = s.symbols('x y z', positive=True)
K1, K2 = s.symbols('K1 K2', real=True)
p = s.Matrix([x, y, z])
R = s.Matrix([[0, x, 1], [y, 0, 1], [z, z, 0]])
Phi = K1 * (x*s.log(x) + y*s.log(y) - x*s.log(z)) + K2*(x-y)*s.log(z)
beta = s.diag((K1-K2)*(x+y), K2*(x+y), K1*(x+y)/(x*y))
zero(R.T * s.hessian(Phi, p) * R - beta)
zero(R.det() - z*(x+y))

# The consulted arXiv display uses -z log z in place of -x log z.
printed = K1 * (x*s.log(x) + y*s.log(y) - z*s.log(z)) + K2*(x-y)*s.log(z)
printed_gram_at_one = (R.T*s.hessian(printed, p)*R).subs(
    {x: 1, y: 1, z: 1, K1: 2, K2: 1})
assert printed_gram_at_one == s.Matrix([[-2, -2, 2], [-2, 2, 2], [2, 2, 4]])
print('PASS: beta family reconstruction and exact audit of the displayed potential.')

# 2. A definite Hessian pencil with generalized eigenvalues (-1,+1,0).
h = 2*x*(s.log(x)-1) + 2*y*(s.log(y)-1) - (x+y)*s.log(z)
g = (x-y)*s.log(z)
Hh, Hg = s.hessian(h, p), s.hessian(g, p)
zero(R.T*Hh*R - s.diag(x+y, x+y, 2*(x+y)/(x*y)))
zero(R.T*Hg*R - s.diag(-(x+y), x+y, 0))
zero(Hg*R - Hh*R*s.diag(-1, 1, 0))
u = s.Matrix([s.diff(h, pi) for pi in p])
F = s.Matrix([s.diff(g, pi) for pi in p])
zero(u - s.Matrix([2*s.log(x)-s.log(z), 2*s.log(y)-s.log(z), -(x+y)/z]))
zero(F - s.Matrix([s.log(z), -s.log(z), (x-y)/z]))
zero(p.dot(u) - h - (x+y))
zero(p.dot(F) - g - (x-y))
print('PASS: definite Hessian pencil, conservative variables and Legendre entropy pair.')

# The global inverse can be checked without asking a CAS to simplify logs.
a, b, rho = s.symbols('a b rho', positive=True)
xinv, yinv, zinv = a*(a+b)/rho, b*(a+b)/rho, (a+b)**2/rho**2
zero(xinv**2/zinv - a**2)
zero(yinv**2/zinv - b**2)
zero((xinv+yinv)/zinv-rho)
print('PASS: global inverse identities on the positive octant / convex half-space.')

# 3. The explicit conserved variables (v,w,rho).
v, w = s.symbols('v w', real=True)
U = s.Matrix([v, w, rho])
E = s.exp(w)
T = (E-1)/(E+1)
S = 1-T**2
flux = s.Matrix([0, v + 2*s.log(1+E)-w-2*s.log(rho), -rho*T])
A = flux.jacobian(U)
zero(A-s.Matrix([[0,0,0],[1,T,-2/rho],[0,-rho*S/2,-T]]))
lam = s.symbols('lam')
zero(A.charpoly(lam).as_expr()-lam*(lam**2-1))
eta = s.exp(v)*(2+E+1/E)/rho
q = s.exp(v)*(E-1/E)/rho
Deta = s.Matrix([[s.diff(eta, ui) for ui in U]])
Dq = s.Matrix([[s.diff(q, ui) for ui in U]])
zero(Dq-Deta*A)
metric = s.Matrix([[1,T,-1/rho],[T,(1+T**2)/2,-T/rho],[-1/rho,-T/rho,2/rho**2]])
zero(s.hessian(eta,U)-eta*metric)
a1, a2, a3 = s.symbols('a1 a2 a3', real=True)
a_vec = s.Matrix([a1,a2,a3])
zero((a_vec.T*metric*a_vec)[0] - ((a1+T*a2-a3/rho)**2+S*a2**2/2+(a3/rho)**2))
print('PASS: exact spectrum and globally positive Hessian entropy pair.')

# 4. Non-richness: brackets have nonzero components in a third eigendirection.
r0 = s.Matrix([1,-T,rho*S/2])
rplus = s.Matrix([0,1,rho*(T-1)/2])
rminus = s.Matrix([0,1,rho*(T+1)/2])
zero(A*r0)
zero(A*rplus-rplus)
zero(A*rminus+rminus)

def bracket(X,Y):
    return Y.jacobian(U)*X-X.jacobian(U)*Y

zero(bracket(rplus,rminus))
zero(bracket(r0,rplus)-S*(rplus+rminus)/4)
zero(bracket(r0,rminus)-S*(rplus+rminus)/4)
print('PASS: global eigenframe and precise non-rich Lie-bracket identities.')

# 5. Positive variables and semilinear reduction with stationary c=v_x.
X = s.exp(v)*(1+E)/rho
Y = s.exp(v)*(1+1/E)/rho
H = X*Y/(X+Y)
zero(X/Y-E)
zero(s.exp(v)*(1/X+1/Y)-rho)
zero(eta-(X+Y))
zero(q-(X-Y))
dv,dw,dr = s.symbols('dv dw dr', real=True)
Ux = s.Matrix([dv,dw,dr])
Ut = -A*Ux
DX = s.Matrix([[s.diff(X,ui) for ui in U]])
DY = s.Matrix([[s.diff(Y,ui) for ui in U]])
zero((DX*(Ut+Ux))[0]-dv*H)
zero((DY*(Ut-Ux))[0]+dv*H)
print('PASS: global positive-coordinate inverse and exact semilinear reduction.')

# 6. Exact identities used for the estimates; all variables below are positive.
XX,YY = s.symbols('XX YY', positive=True)
HH = XX*YY/(XX+YY)
HX,HY = s.diff(HH,XX), s.diff(HH,YY)
zero(HX-YY**2/(XX+YY)**2)
zero(HY-XX**2/(XX+YY)**2)
zero(1-HX-HY-2*XX*YY/(XX+YY)**2)
zero(XX-HH-XX**2/(XX+YY))
zero(YY-HH-YY**2/(XX+YY))
zero((XX+YY)/4-HH-(XX-YY)**2/(4*(XX+YY)))
print('PASS: source positivity, uniform Jacobian bound, and harmonic-mean bounds.')
print('All exact algebra checks passed. The global C1 theorem requires the analytic proof in the report.')
