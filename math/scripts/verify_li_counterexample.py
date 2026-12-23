"""Exact symbolic checks for li_constant_spectrum_counterexample.md.

Requires SymPy. This checks finite algebraic identities, not the analytic
existence/energy/gluing arguments supplied in the accompanying proof.
Run: python verify_li_counterexample.py
"""

import sympy as sp


def check_zero(label, expression):
    if isinstance(expression, sp.MatrixBase):
        values = list(expression)
    else:
        values = [expression]
    for value in values:
        simplified = sp.trigsimp(sp.expand_trig(sp.expand(value)))
        assert simplified == 0, (label, simplified)
    print(f"PASS: {label}")


u1, u2, u3, a, b, c, z = sp.symbols("u1 u2 u3 a b c z", real=True)
u = sp.Matrix([u1, u2, u3])
M = sp.Matrix([
    [a, u1 / sp.sqrt(2), u3 / sp.sqrt(2)],
    [-u1 / sp.sqrt(2), b, u2],
    [-u3 / sp.sqrt(2), u2, c],
])
J = sp.diag(-1, 1, 1)
check_zero("J-self-adjoint matrix", J * M - M.T * J)

g1 = a + b + c
g2 = a*a + b*b + c*c - u1*u1 - u3*u3 + 2*u2*u2 - 2
g3 = a*b*c - a*u2*u2 + c*u1*u1/2 + b*u3*u3/2 - u1*u2*u3
check_zero("trace invariant", sp.trace(M) - g1)
check_zero("trace-square invariant", sp.trace(M*M) - 2 - g2)
check_zero("determinant invariant", M.det() - g3)

base = {u1: 0, u2: 0, u3: 0, a: 0, b: -1, c: 1}
jac = sp.Matrix([g1, g2, g3]).jacobian([a, b, c]).subs(base)
assert jac.det() == -4
print("PASS: implicit-function Jacobian determinant = -4")

def project(N):
    return sp.Matrix([sp.sqrt(2)*N[0, 1], N[1, 2], sp.sqrt(2)*N[0, 2]])

f = sp.Matrix([-c*u1 + u2*u3, -a*u2 - u1*u3/2, -b*u3 + u1*u2])
check_zero("flux equals projected matrix square on trace-zero set",
           (project(M*M) - f).subs(c, -a-b))

# Invariant form of the characteristic polynomial; setting g1=g2=g3=0
# makes it exactly z**3-z.
char_poly = M.charpoly()
char = char_poly.as_expr().subs(char_poly.gen, z)
invariant_char = z**3 - g1*z**2 + (g1*g1-g2-2)*z/2 - g3
check_zero("characteristic polynomial invariant identity", char-invariant_char)

# Taylor coefficients through total degree three.
abc_taylor = {
    a: (u1*u1-u3*u3)/2-u1*u2*u3,
    b: -1+(u2*u2-u1*u1)/2+u1*u2*u3/2,
    c: 1+(u3*u3-u2*u2)/2+u1*u2*u3/2,
}

def truncate_total(expr, max_degree):
    poly = sp.Poly(sp.expand(expr), u1, u2, u3)
    return sp.Add(*[
        coeff*u1**powers[0]*u2**powers[1]*u3**powers[2]
        for powers, coeff in poly.terms() if sum(powers) <= max_degree
    ])

for number, constraint in enumerate([g1, g2, g3], start=1):
    check_zero(f"diagonal Taylor expansion: constraint {number}",
               truncate_total(constraint.subs(abc_taylor), 3))

Lambda = sp.diag(-1, 0, 1)
Q = sp.Matrix([u2*u3, -u1*u3/2, u1*u2])
flux_2jet = sp.Matrix([truncate_total(item.subs(abc_taylor), 2) for item in f])
check_zero("normalized quadratic flux jet", flux_2jet-Lambda*u-Q)

# Tangent operator at the base point: all three independent pair directions.
D = sp.diag(0, -1, 1)
pair_basis = [M.diff(u1), M.diff(u2), M.diff(u3)]
for speed, direction in zip([-1, 0, 1], pair_basis):
    check_zero(f"base tangent eigenvalue {speed}",
               D*direction+direction*D-speed*direction)

# Exact finite Fourier identities. Slow x derivatives are independent symbols;
# time derivatives are eliminated using the three amplitude equations.
y, tau = sp.symbols("y tau", real=True)
b1, b2, b3, d1, d2, d3 = sp.symbols("b1 b2 b3 d1 d2 d3", real=True)
B = sp.Matrix([b1, b2, b3])
Bs = sp.Matrix([d1, d2, d3])
Bt = sp.Matrix([d1+b2*b3, b1*b3, -d3+b1*b2])
U = -2*sp.Matrix([b1*sp.sin(-y-tau), b2*sp.sin(2*y), b3*sp.sin(y-tau)])
W = -sp.Rational(3, 2)*sp.Matrix([
    b2*b3*sp.cos(3*y-tau), 0, b1*b2*sp.cos(-3*y-tau)
])
U_t_slow = U.jacobian(B)*Bt
U_s = U.jacobian(B)*Bs
QU = Q.subs({u1: U[0], u2: U[1], u3: U[2]}, simultaneous=True)
nonresonant = 6*sp.Matrix([
    b2*b3*sp.sin(3*y-tau), 0, b1*b2*sp.sin(-3*y-tau)
])
check_zero("leading profile solves fast linear equation", U.diff(tau)+Lambda*U.diff(y))
check_zero("only the two displayed nonresonant modes remain",
           U_t_slow+Lambda*U_s+QU.diff(y)-nonresonant)
check_zero("explicit corrector cancels nonresonant modes",
           W.diff(tau)+Lambda*W.diff(y)+nonresonant)
check_zero("center derivative of the second component", U.diff(y)[1].subs(y, 0)+4*b2)

print("\nAll exact symbolic checks passed.")
print("See the accompanying proof for constant spectrum away from the base,")
print("uniform energy estimates, exact solutions, and the fixed-data gluing.")
