"""Exact symbolic checks for the proposed R^3 annular-domain counterexample.

Requires SymPy. No numerical approximation is used in these checks. The script
does not replace the analytic Cauchy--Kowalevski existence/patching argument.
"""
import sympy as sp


def zero(expr):
    result = sp.trigsimp(sp.simplify(expr))
    assert result == 0, result


def check_general_normal_completion():
    a = sp.Matrix(sp.symbols("a1:4"))
    b = sp.Matrix(sp.symbols("b1:4"))
    p = sp.Matrix(sp.symbols("p1:4"))
    d = sp.symbols("d")
    matrix = sp.Matrix.hstack(a + d * p, b, p)
    completion = sp.Matrix([
        [d, 0, 1],
        [d * b[1] - a[2], -d * b[0] - b[2], a[0] + b[1]],
        list(a.cross(b)),
    ])
    rhs = sp.Matrix([
        -a[0] - b[1],
        -1 - a[0] * b[1] + b[0] * a[1],
        0,
    ])
    second = sum(
        matrix.extract([i, j], [i, j]).det()
        for i in range(3) for j in range(i + 1, 3)
    )
    equations = completion * p - rhs
    zero(sp.trace(matrix) - equations[0])
    zero(second + 1 - equations[1])
    zero(matrix.det() - equations[2])
    print("PASS: general normal-completion equations equal the spectral constraints")


def check_cylinder_initial_jet():
    theta = sp.symbols("theta", real=True)
    r = sp.symbols("r", positive=True)
    mu = sp.symbols("mu")
    c, s = sp.cos(theta), sp.sin(theta)
    p = sp.Matrix([2 * r * s, 2 * r * c, -2 * c * s])
    matrix = sp.Matrix.hstack(
        c / r * p + sp.Matrix([0, -1, s / r]),
        sp.Matrix([1, 0, 0]),
        p,
    )
    completion = sp.Matrix([
        [c / r, 0, 1],
        [-s / r, -c / r, 0],
        [0, s / r, 1],
    ])
    for entry in completion * p - sp.Matrix([0, -2, 0]):
        zero(entry)
    zero(completion.det() + 1 / r**2)
    zero((mu * sp.eye(3) - matrix).det() - (mu**3 - mu))
    print("PASS: completion determinant = -1/r^2; boundary characteristic polynomial = mu^3-mu")


def check_exact_solution():
    h = sp.symbols("h", positive=True)
    x = sp.symbols("x", real=True)
    w = h + sp.I * x
    z = w**sp.I
    complex_flux = -sp.I * z
    # h=1-t, so differentiation in t is minus differentiation in h.
    zero(-sp.diff(z, h) + sp.diff(complex_flux, x))
    third = x / sp.sqrt(h**2 + x**2)
    third_flux = h / sp.sqrt(h**2 + x**2)
    zero(-sp.diff(third, h) + sp.diff(third_flux, x))
    zero(sp.diff(z, x) + w**(sp.I - 1))
    zero(sp.diff(third, x) - h**2 / (h**2 + x**2)**sp.Rational(3, 2))
    zero(sp.diff(third, x).subs(x, 0) - 1 / h)
    theta = sp.atan(x / h)
    phi = sp.log(h**2 + x**2) / 2
    real_state = sp.Matrix([
        sp.exp(-theta) * sp.cos(phi),
        sp.exp(-theta) * sp.sin(phi),
        third,
    ])
    center_gradient = real_state.diff(x).subs(x, 0)
    claimed_gradient = sp.Matrix([
        -sp.cos(sp.log(h)) / h,
        -sp.sin(sp.log(h)) / h,
        1 / h,
    ])
    for entry in center_gradient - claimed_gradient:
        zero(entry)
    zero(center_gradient.dot(center_gradient) - 2 / h**2)
    print("PASS: all three conservation-law residuals vanish exactly")
    print("PASS: at x=0, squared Euclidean gradient norm is 2/h^2")


def check_entropy_symmetry_identity():
    theta = sp.symbols("theta", real=True)
    r = sp.symbols("r", positive=True)
    c, s = sp.cos(theta), sp.sin(theta)
    matrix = sp.Matrix([
        [2 * c * s, 1, 2 * r * s],
        [2 * c**2 - 1, 0, 2 * r * c],
        [s * (1 - 2 * c**2) / r, 0, -2 * c * s],
    ])
    h_rr, h_r_over_r, h_rz, h_zz = sp.symbols(
        "h_rr h_r_over_r h_rz h_zz", real=True
    )
    # Hessian of a rotationally invariant scalar h(r,z), in the orthonormal
    # cylindrical frame. The global averaging argument is not checked here.
    hessian = sp.Matrix([
        [h_rr, 0, h_rz],
        [0, h_r_over_r, 0],
        [h_rz, 0, h_zz],
    ])
    product = hessian * matrix
    antisymmetric_entry = product[0, 1] - product[1, 0]
    zero(antisymmetric_entry - (h_rr - (2 * c**2 - 1) * h_r_over_r))
    zero(antisymmetric_entry.subs(theta, sp.pi / 2) - (h_rr + h_r_over_r))
    print("PASS: (HA)_12-(HA)_21 = h_rr-(2 cos(theta)^2-1) h_r/r")
    print("PASS: at theta=pi/2 this entry is h_rr+h_r/r")


if __name__ == "__main__":
    check_general_normal_completion()
    check_cylinder_initial_jet()
    check_exact_solution()
    check_entropy_symmetry_identity()
    print("These checks verify algebra only; CK, topology, existence and localization require the written proofs.")
