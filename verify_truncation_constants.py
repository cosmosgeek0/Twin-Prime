"""Exact rational checks for Appendix A of truncated-divisor-weights.tex.

Standard-library Python only. No external programs, packages, or data.
Every asserted inequality uses Fraction arithmetic; floats are display only.
"""

from fractions import Fraction as Q
from math import factorial


def log_bounds(x, n=80):
    """Bounds for log(x), x >= 1, by the atanh series."""
    x = Q(x)
    assert x >= 1
    t = (x - 1) / (x + 1)
    lower = 2 * sum((t ** (2 * j + 1) / (2 * j + 1)
                     for j in range(n)), Q(0))
    tail = 2 * t ** (2 * n + 1) / ((2 * n + 1) * (1 - t * t))
    return lower, lower + tail


def exp_bounds(x, n=60):
    """Bounds for exp(x), 0 <= x < 1, by its Taylor series."""
    x = Q(x)
    assert 0 <= x < 1
    lower = sum((x ** j / factorial(j) for j in range(n + 1)), Q(0))
    tail = x ** (n + 1) / factorial(n + 1) / (1 - x / (n + 2))
    return lower, lower + tail


def main():
    l2, u2 = log_bounds(Q(2))
    l54, u54 = log_bounds(Q(5, 4))
    # 100 = (5/4)^2 * 2^6.
    l100, u100 = 2 * l54 + 6 * l2, 2 * u54 + 6 * u2
    h100 = sum((Q(1, j) for j in range(1, 101)), Q(0))
    # 0 < gamma - (H_n - log(n) - 1/(2n)) < 1/(12n^2).
    gamma_lower = h100 - u100 - Q(1, 200)
    gamma_upper = h100 - l100 - Q(1, 200) + Q(1, 120000)
    c_lower, c_upper = Q(1781, 500), Q(3563, 1000)
    assert 2 * exp_bounds(gamma_lower)[0] > c_lower
    assert 2 * exp_bounds(gamma_upper)[1] < c_upper

    f6_lower = (c_lower * log_bounds(c_lower)[0] + 5 - c_lower) / 6
    integral_upper = sum(
        (Q(1, 50) * c_upper * log_bounds(1 + Q(j, 50))[1]
         / (2 + Q(j, 50)) for j in range(1, 101)), Q(0))
    f6_upper = (c_upper + integral_upper + 1) / 6
    f25_upper = c_upper / Q(5, 2)
    direct_lower = (1 - Q(1, 2000)) * Q(99, 100)
    direct_lower -= Q(487, 1000) * Q(101, 100)
    direct_lower -= Q(1, 100) * Q(143, 100)
    reserve_lower = direct_lower - Q(406, 100) * log_bounds(Q(220, 199))[1]

    assert f6_lower > Q(99, 100)
    assert integral_upper < Q(1457, 1000)
    assert f6_upper < Q(101, 100)
    assert f25_upper < Q(143, 100)
    assert direct_lower == Q(96667, 200000)
    assert reserve_lower > Q(76, 1000) > Q(75, 1000)

    print("All exact rational inequalities passed.")
    for label, value in (
        ("lower bound for f(6)", f6_lower),
        ("upper bound for C times the integral", integral_upper),
        ("upper bound for F(6)", f6_upper),
        ("upper bound for F(2.5)", f25_upper),
        ("lower bound for the aggregate reservoir coefficient", reserve_lower),
    ):
        print(f"{label}: {float(value):.12f}")
    print("Displayed decimals are not used in the assertions.")


if __name__ == "__main__":
    main()
