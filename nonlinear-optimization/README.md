# Nonlinear Optimization Algorithms

*Coursework · Fall 2023*

Classic gradient-based optimization methods implemented from scratch in MATLAB for a graduate engineering-design-optimization course (EGR 611). The solvers are applied to two benchmark problems defined in `func_multivar.m` and `func_const.m`:

- **Unconstrained:** a two-variable spring-system minimum-energy problem (`func_multivar.m`; a commented Rosenbrock function is also included).
- **Constrained:** the classic helical compression spring weight-minimization problem with four design constraints (`func_const.m`), handled with a penalty function.

## Methods

| File | Method |
|---|---|
| `golden_funct1.m` | Golden-section line search (shared by the search-direction methods) |
| `conjugate_0.m`, `conjugate_gold.m` | Fletcher–Reeves conjugate gradient (fixed step vs. golden-section line search) |
| `Modified_Newton_0.m`, `Modified_Newton_Levenberg_gold.m` | Modified Newton and Levenberg–Marquardt methods |
| `SUMT_DFP.m` | Constrained optimization — Sequential Unconstrained Minimization Technique with a DFP quasi-Newton inner loop and an interior/exterior penalty |
| `grad_vec.m`, `grad_vecSUMT.m`, `hessian.m` | Finite-difference gradient and Hessian helpers |
| `func_multivar.m`, `func_const.m` | Objective functions (unconstrained / constrained) |
| `linear_programming_example.m` | Linear programming via MATLAB's `linprog` (from a separate assignment) |

## Running

Open MATLAB in this folder and run one of the driver scripts, e.g. `conjugate_gold`, `Modified_Newton_Levenberg_gold`, or `SUMT_DFP`. Each prints the iteration history and the converged solution.

> Note: `func_multivar.m` counts evaluations via a `global icall`. Before running a driver, initialize it once: `global icall; icall = 0;`
>
> `linear_programming_example.m` requires the Optimization Toolbox (`linprog`).
