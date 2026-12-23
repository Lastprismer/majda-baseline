"""Exact algebra for the local convex-entropy obstruction.

Uses SymPy. The analytic and stability arguments are in
entropy_obstruction_round4.md. This verifies neither PDE existence nor
general entropy-implies-richness.
"""

import sympy as sp


def zero(expr):
    result = sp.trigsimp(sp.expand_trig(sp.simplify(expr)))
    result = sp.trigsimp(sp.expand(result))
    assert result == 0, result


theta = sp.symbols("theta", real=True)
radius = sp.symbols("radius", positive=True)
sine, cosine = sp.sin(theta), sp.cos(theta)
speeds = (-1, 0, 1)
right = sp.Matrix([
    [radius*(cosine-sine), -2*cosine*radius, radius*(cosine+sine)],
    [-radius*(cosine+sine), 2*sine*radius, radius*(cosine-sine)],
    [sine*(cosine+sine), cosine*cosine-sine*sine, sine*(sine-cosine)],
])
expected = [
    2*sp.sin(theta)-2*sp.sin(3*theta)+3*sp.cos(theta)-sp.cos(3*theta),
    -(2*sp.sin(theta)+sp.cos(theta))*sp.cos(2*theta),
    -2*sp.sin(theta)-2*sp.sin(3*theta)-sp.cos(theta)-sp.cos(3*theta),
]

for i, speed in enumerate(speeds):
    j, k = [index for index in range(3) if index != i]
    y = sp.Matrix([-speed*radius, -radius])
    radius_squared = (1+speed*speed)*radius*radius
    d = sine+speed*cosine
    e = cosine-speed*sine
    hessian = (2*d+e)*y*y.T/radius_squared**2 - d*sp.eye(2)/radius_squared
    coefficient = -(speeds[j]-speed)*(speeds[k]-speed)*(
        right[:2, j].T*hessian*right[:2, k]
    )[0]
    zero(coefficient-expected[i])

assert [sp.simplify(b.subs(theta, 0)) for b in expected] == [2, -1, -2]
assert [sp.simplify(b.subs(theta, -sp.pi/4)) for b in expected] == [
    2*sp.sqrt(2), 0, 2*sp.sqrt(2)
]
at_reference = [sp.simplify(b.subs(theta, -sp.pi/3)) for b in expected]
assert at_reference == [
    sp.Rational(5, 2)-sp.sqrt(3),
    sp.Rational(1, 4)-sp.sqrt(3)/2,
    sp.Rational(1, 2)+sp.sqrt(3),
]
kappas = [at_reference[0], -2*at_reference[1], at_reference[2]]
assert all(sp.simplify(kappa-sp.Rational(3, 4)).is_positive for kappa in kappas)
print("PASS: all three mixed-Hessian coefficient formulas.")
print("PASS: center and theta=-pi/4 exact values.")
print("PASS: theta=-pi/3 entropy coefficients all exceed 3/4.")

lam1, lam2, lam3, constant, slope = sp.symbols("lam1 lam2 lam3 constant slope")
weighted = (
    (lam3-lam2)*(constant+lam1*slope)
    -(lam3-lam1)*(constant+lam2*slope)
    +(lam2-lam1)*(constant+lam3*slope)
)
assert sp.expand(weighted) == 0
print("PASS: general unequal-speed entropy compatibility identity.")

a, b, c = sp.symbols("a b c")
zero(1/(c-a)-1/(c-b)-(a-b)/((c-a)*(c-b)))
print("PASS: exact triangular commutator coefficient.")
print("All exact algebra checks passed.")
