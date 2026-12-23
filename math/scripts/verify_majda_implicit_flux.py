"""Exact checks for the finite-dimensional implicit constant-spectrum flux.

Requires SymPy. This verifies algebra/differentiation, not analytic existence.
The uniform contraction proof is in implicit_flux_counterexample.md.
"""

import sympy as sp


def zero(expr):
    result = sp.trigsimp(sp.simplify(expr))
    assert result == 0, result


def check_hypersurface_gradient_and_hessian():
    x, y, z = sp.symbols("x y z", real=True)
    lam = sp.symbols("lam", real=True)
    radius2 = x*x + y*y
    theta = -sp.log(radius2)/2 + sp.log(1 + lam*lam)/2
    psi = z - sp.cos(theta) + lam*sp.sin(theta)
    d = sp.sin(theta) + lam*sp.cos(theta)
    e = sp.cos(theta) - lam*sp.sin(theta)
    expected_gradient = [-d*x/radius2, -d*y/radius2, sp.Integer(1)]
    for variable, expected in zip((x, y, z), expected_gradient):
        zero(sp.diff(psi, variable) - expected)

    planar = sp.Matrix([x, y])
    # Radial eigenvalue (d+e)/R^2, tangential eigenvalue -d/R^2.
    expected_hessian = (
        (2*d + e) * planar * planar.T / radius2**2
        - d * sp.eye(2) / radius2
    )
    actual_hessian = sp.hessian(psi, (x, y))
    for entry in actual_hessian - expected_hessian:
        zero(entry)
    for variable in (x, y, z):
        zero(sp.diff(psi, variable, z))
    zero(sp.expand((1 - lam)**2 + (1 + lam)**2) - 2*(1 + lam*lam))
    print("PASS: all hypersurface gradients and radial/tangential Hessian formulas")


def check_reference_frame():
    theta = sp.symbols("theta", real=True)
    r = sp.symbols("r", positive=True)
    c, s = sp.cos(theta), sp.sin(theta)
    speeds = (-1, 0, 1)
    rows = [
        [lam*(s + lam*c)/((1 + lam*lam)*r),
         (s + lam*c)/((1 + lam*lam)*r), 1]
        for lam in speeds
    ]
    left = sp.Matrix(rows)
    inverse = sp.Matrix([
        [r*(c-s), -2*c*r, r*(c+s)],
        [-r*(c+s), 2*s*r, r*(c-s)],
        [s*(c+s), c*c-s*s, s*(s-c)],
    ])
    zero(left.det() + 1/(2*r*r))
    for entry in left*inverse - sp.eye(3):
        zero(entry)
    for entry in inverse*left - sp.eye(3):
        zero(entry)
    norm_squared = sum(entry*entry for entry in inverse)
    zero(norm_squared - (8*r*r + 1 - 2*s*s + 4*s**4))

    matrix = sp.Matrix([
        [2*c*s, 1, 2*r*s],
        [2*c*c-1, 0, 2*r*c],
        [s*(1-2*c*c)/r, 0, -2*c*s],
    ])
    for entry in left*matrix - sp.diag(*speeds)*left:
        zero(entry)
    mu = sp.symbols("mu")
    zero((mu*sp.eye(3)-matrix).det() - (mu**3-mu))
    normal_derivative = sp.Matrix([2*r*s, 2*r*c, -2*c*s])
    for entry in left*normal_derivative - sp.Matrix(speeds):
        zero(entry)
    print("PASS: det L0=-1/(2r^2), explicit inverse and its exact Frobenius norm")
    print("PASS: L0 A0=diag(-1,0,1) L0 and the normal derivative")


def check_reference_residual_and_dyadic_constants():
    theta, n = sp.symbols("theta n", real=True)
    r = sp.exp(-theta)
    c, s = sp.cos(theta), sp.sin(theta)
    for lam in (-1, 0, 1):
        radius2 = (1 + lam*lam)*r*r
        angle = -sp.log(radius2)/2 + sp.log(1 + lam*lam)/2
        zero(angle - theta)
        third = c - lam*(s + n)
        residual = third - sp.cos(angle) + lam*sp.sin(angle)
        zero(residual + lam*n)

    delta = sp.Rational(1, 2**21)
    epsilon = sp.Rational(1, 2**32)
    assert sp.Rational(1, 9) - delta > sp.Rational(1, 16)
    assert 8*9**2 + 3 < 256**2
    assert 2*16**2 == 512
    assert 3*512**2 < 1024**2
    assert 256*1024*delta == sp.Rational(1, 8)
    assert 512*epsilon == delta/4
    assert delta/4 + delta/8 < delta
    print("PASS: Q(theta,n,0)=(-lambda*n), all dyadic contraction inequalities")


def check_exact_solution():
    tau = sp.symbols("tau", positive=True)
    x = sp.symbols("x", real=True)
    w = tau + sp.I*x
    z = w**sp.I
    zero(-sp.diff(z, tau) + sp.diff(-sp.I*z, x))
    third = x/sp.sqrt(tau*tau + x*x)
    third_flux = tau/sp.sqrt(tau*tau + x*x)
    zero(-sp.diff(third, tau) + sp.diff(third_flux, x))

    theta = sp.atan(x/tau)
    phase = sp.log(tau*tau + x*x)/2
    real_solution = sp.Matrix([
        sp.exp(-theta)*sp.cos(phase),
        sp.exp(-theta)*sp.sin(phase),
        third,
    ])
    center_gradient = real_solution.diff(x).subs(x, 0)
    expected = sp.Matrix([-sp.cos(sp.log(tau)), -sp.sin(sp.log(tau)), 1])/tau
    for entry in center_gradient - expected:
        zero(entry)
    zero(center_gradient.dot(center_gradient) - 2/tau**2)
    print("PASS: exact conservation-law residuals and center gradient sqrt(2)/(1-t)")


if __name__ == "__main__":
    check_hypersurface_gradient_and_hessian()
    check_reference_frame()
    check_reference_residual_and_dyadic_constants()
    check_exact_solution()
    print("All exact checks passed. Analytic existence and localization use the written proofs.")
