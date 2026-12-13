# Progress log: MacaulayHilbertFunctions

An append-only record of what landed on the MacaulayHilbertFunctions roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"1eaf370f978947c9719b5ab9ad5ebe9d330ae78f","prs":[56647],"roadmap":"MacaulayHilbertFunctions","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
## MacaulayHilbertFunctions: 2026-12-10 to 2026-12-10 (`1eaf370` to `dfc5136`)

The roadmap's first result is the existence and uniqueness of the Macaulay expansion ([`Nat.isMacaulayExpansion_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.isMacaulayExpansion_iff), TauCeti#56647). In every positive degree `d`, a natural number has exactly one admissible expansion `a = C(m_d, d) + C(m_{d-1}, d-1) + ⋯`, and that expansion is the one the greedy computation [`Nat.macaulayCoeffs`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayCoeffs) produces. The admissibility predicate [`Nat.IsMacaulayExpansion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.IsMacaulayExpansion) is recursive, and it is shown to be equivalent to the textbook definition as a strictly decreasing list with entry bounds and a binomial sum.

The same file defines the two Macaulay operators: the upper operator [`Nat.macaulayUpper`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayUpper), `a^⟨d⟩`, which raises both entries of every binomial, and the lower operator [`Nat.macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayLower), `a_⟨d⟩`, which lowers every top entry. Both can be evaluated on any admissible expansion, not only the greedy one, and both are computed on a single binomial term. The arithmetic of the operators (comparison, monotonicity, the Pascal identity and the top-raising operator `a^+`) has not been formalised yet, and nothing has landed on lex segments or Hilbert functions.
