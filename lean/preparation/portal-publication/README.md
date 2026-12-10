# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do absolutely separable and absolutely PPT states coincide for two qutrits?

## Original statement

    Do the set $\mathrm{AS}_{3,3}$ of absolutely separable states and the set $\mathrm{AP}_{3,3}$ of absolutely PPT states on $\mathbb{C}^3\otimes\mathbb{C}^3$ coincide?

## Source or original work

    Nalan Wang, Lin Chen and Zhiwei Song, “Extreme points of absolutely PPT states with exactly three distinct eigenvalues”, arXiv:2603.20717v1 (21 March 2026). Physica Scripta 101 (2026), 315210, DOI 10.1088/1402-4896/ae9148. Abstract, p. 1, first sentence. “Whether the sets of absolutely separable (AS) and absolutely two-qutrit positive-partial-transpose (AP) states are the same has been an open problem in entanglement theory for decades.” See § I, p. 2, and § II, Definition 1, p. 3.

## Definitions and assumptions

    A density matrix is a positive semidefinite complex matrix with trace $1$. A state $\sigma$ on the tensor product is separable if it admits a finite decomposition
    
    $$
    \sigma=\sum_{i=1}^k p_i\,A_i\otimes B_i,\qquad p_i\ge 0,\qquad\sum_{i=1}^k p_i=1.
    $$
    
    The weights $p_i$ are real, and the matrices $A_i$ and $B_i$ are local density matrices on $\mathbb{C}^3$.
    
    Let $\Gamma$ denote partial transposition on the second tensor factor in the standard product basis. A two-qutrit state $\rho$ is absolutely separable if $U\rho U^\dagger$ is separable for every global unitary $U\in\mathrm{U}(9)$. It is absolutely PPT if $(U\rho U^\dagger)^\Gamma$ is positive semidefinite for every such $U$.
