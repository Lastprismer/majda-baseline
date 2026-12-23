"""Exact algebra for the degree-two-profile Nash-flux counterexample."""
import sympy as sp


def zero(expr):
    answer = sp.cancel(sp.trigsimp(sp.simplify(expr)))
    assert answer == 0, answer


q = sp.symbols("q", real=True)
s = 2*q/(1+q*q)
c = (1-q*q)/(1+q*q)
B = sp.Rational(11, 10)-2*s*c
a = sp.Rational(11, 10)*(c-1)+sp.Rational(10, 3)*s**3


def dtheta(expr):
    return sp.cancel((1+q*q)*sp.diff(expr, q)/2)


R = sp.cancel(-dtheta(B)+s*a)
A = sp.cancel(c*a)
Rp, Ap, Bp = map(dtheta, (R, A, B))
zero(dtheta(a)-s*(dtheta(Bp)-B))
zero(c*Ap+s*B+s*Rp)
zero(c*Bp-s*A+c*R)
zero(R-(2-4*s*s+sp.Rational(10, 3)*s**4
        +sp.Rational(11, 10)*s*(c-1)))
zero(B-(sp.Rational(1, 10)+(s-c)**2))
zero(Rp-(s*c*(-8+sp.Rational(40, 3)*s*s)
         +sp.Rational(11, 10)*(c*c-s*s-c)))
print("PASS: exact profile identities, positive B decomposition, R derivative.")

# Reference six-by-six Jacobian: radial row then third-component row for
# lambda=-1,0,1, columns (f1,f2,f3,theta_-1,theta_0,theta_1).
rr, aa, bb, rrp, aap, bbp, ss, cc = sp.symbols(
    "R A B Rp Ap Bp s c", real=True
)
matrix = sp.zeros(6)
for i, lam in enumerate((-1, 0, 1)):
    pp = aa-lam*rr
    kk = ss+lam*cc
    dd = pp*(aap-lam*rrp)+bb*bbp
    matrix[2*i, 0] = 2*pp
    matrix[2*i, 1] = 2*bb
    matrix[2*i, 3+i] = -2*dd
    matrix[2*i+1, 2] = 1
    matrix[2*i+1, 3+i] = kk
bracket = (
    aa*aap*cc**2 + aa*rrp*ss*cc + aap*rr*ss*cc
    + bb*bbp*cc**2 + rr*rrp*ss**2
)
zero(matrix.det()+16*bb*rr*bracket)
actual_bracket = bracket.subs({
    rr: R, aa: A, bb: B, rrp: Rp, aap: Ap, bbp: Bp, ss: s, cc: c
})
zero(actual_bracket+B*R)
zero(16*B**2*R**2*(2/(1+q*q))**3
     -128*B**2*R**2/(1+q*q)**3)
print("PASS: six-dimensional Jacobian is +16 B^2 R^2 in angle variables.")
print("PASS: in q variables it is +128 B^2 R^2/(1+q^2)^3.")

# Elimination of the three auxiliary derivatives in arbitrary pair equations.
ys = sp.symbols("y0:6")
cs = sp.symbols("C0:3")
rs = sp.symbols("S0:3")
general_jacobian = sp.zeros(6)
left_rows = []
for i in range(3):
    general_jacobian[2*i, 0] = 2*ys[2*i]
    general_jacobian[2*i, 1] = 2*ys[2*i+1]
    general_jacobian[2*i, 3+i] = -rs[i]
    general_jacobian[2*i+1, 2] = 1
    general_jacobian[2*i+1, 3+i] = -cs[i]
    left_rows.append([-2*cs[i]*ys[2*i], -2*cs[i]*ys[2*i+1], rs[i]])
zero(general_jacobian.det()+sp.Matrix(left_rows).det())
print("PASS: eliminating auxiliaries gives det J6 = -det L everywhere.")

z = sp.symbols("z", real=True)
zero(2-sp.Rational(51, 10)*z+sp.Rational(10, 3)*z*z
     -sp.Rational(197, 4000)
     -sp.Rational(10, 3)*(z-sp.Rational(153, 200))**2)
assert R.subs(q, 1) == sp.Rational(7, 30)
assert R.subs(q, -1) == sp.Rational(73, 30)
assert sp.Rational(7, 30)-sp.Rational(62, 5)/64 == sp.Rational(19, 480)
assert sp.Rational(197, 4000) > sp.Rational(19, 480)
assert sp.Rational(129, 128) < sp.Rational(65, 64)
print("PASS: rational constants in the elementary R >= 19/480 proof.")

state_jacobian = sp.Matrix.hstack(
    sp.Matrix([Rp, 0, c])*2/(1+q*q),
    sp.Matrix([0, R, 0]),
    sp.Matrix([-c, 0, Rp]),
)
zero(state_jacobian.det()-2*R*(Rp*Rp+c*c)/(1+q*q))
assert R.subs(q, 0) == 2
assert Rp.subs(q, 0) == 0
print("PASS: normal-coordinate Jacobian and R(0)=2, R_theta(0)=0.")

tau = sp.symbols("tau", positive=True)
x = sp.symbols("x", real=True)
rho = sp.sqrt(tau*tau+x*x)
theta = sp.atan(x/tau)
phase = -sp.log(tau*tau+x*x)/2
zero(sp.diff(theta, x)-tau/rho**2)
zero(sp.diff(phase, x)+x/rho**2)
zero(-sp.diff(theta, tau)-x/rho**2)
zero(-sp.diff(phase, tau)-tau/rho**2)
zero(sp.diff(theta, x).subs(x, 0)-1/tau)
zero(sp.diff(phase, x).subs(x, 0))
print("PASS: spacetime chain rule; center gradient is exactly (0,0,1/(1-t)).")
center_state = sp.Matrix([2*sp.cos(-sp.log(tau)), 2*sp.sin(-sp.log(tau)), 0])
center_dt = -center_state.diff(tau)
zero(center_dt.dot(center_dt)-4/tau**2)
print("PASS: center time-derivative norm is 2/(1-t).")
print("All exact checks passed; the written proof supplies IFT and localization.")
