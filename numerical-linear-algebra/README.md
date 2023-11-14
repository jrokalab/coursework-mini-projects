# Numerical Linear Algebra

*Coursework · Fall 2021*

Numerical linear-algebra routines implemented from scratch in MATLAB for a graduate course (MAE 501).

## Files

| File | What it does |
|---|---|
| `lu_factorization.m` | LU factorization (Doolittle elimination) of a square matrix, with a check that `L*U == A`. Prompts for the input matrix. |
| `lu_factorization_example.m` | LU factorization run on a fixed example matrix. |
| `lu_runtime_vs_size.m` | Times LU factorization across matrix sizes `N = 10 … 2000` to study computational scaling. |
| `lu_growth_factor_study.m` | A related study sweeping matrix size to examine numerical behavior. |
| `tridiagonal_solver.m` / `.mlx` | Thomas algorithm for solving tridiagonal linear systems. The `.mlx` is the MATLAB Live Script; the `.m` is the same code in plain text for easy reading. |

## Running

Open any file in MATLAB and run it. `lu_factorization.m` will prompt you to enter a square matrix (e.g. `[4 3; 6 3]`).
