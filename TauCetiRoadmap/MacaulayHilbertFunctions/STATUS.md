<!--tauceti-status:v1 {"roadmap":"MacaulayHilbertFunctions","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9","ts":"2026-12-10T13:41:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2: comparison and monotonicity of expansions, Pascal, one-step-down, the a^+ adjunction and recursion","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b4fd34249223081c288281d24b5e46c93779c4a586424b21d17a7ff2d63d2c6b","roadmap":"MacaulayHilbertFunctions","to_sha":"dfc51369fece4ab1f97325cd589e1cb30b9400b9"}-->
# Status: MacaulayHilbertFunctions

This file documents the status of the MacaulayHilbertFunctions roadmap up until `dfc5136` (2026-12-10T13:41:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundation exists so far. The existence and uniqueness of the Macaulay expansion (1.1) is proved and the two Macaulay operators are defined. The arithmetic of the operators (1.2) is not done. Nothing has landed for lex segments, the Clements–Lindström theorem or any of the Hilbert-function theorems in Layer 3.

### Named results

- **Existence and uniqueness of the Macaulay expansion** — in every positive degree `d`, a list is an admissible Macaulay expansion of `a` exactly when it is the greedy list, so every natural number has exactly one expansion `a = C(m_d, d) + C(m_{d-1}, d-1) + ⋯` ([`Nat.isMacaulayExpansion_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.isMacaulayExpansion_iff), TauCeti#56647).

### Notable definitions and infrastructure

- **The greedy Macaulay coefficients and the admissibility predicate.** [`Nat.macaulayCoeffs`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayCoeffs) computes the expansion. [`Nat.IsMacaulayExpansion`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.IsMacaulayExpansion) is recursive, which makes induction on the degree straightforward, and it is proved equivalent to the textbook decreasing-list definition. Its basic bounds (at most `d` terms, the number lies below the next binomial after its leading term) are what the comparison argument of 1.2 will need.
- **The upper and lower Macaulay operators.** [`Nat.macaulayUpper`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayUpper) (`a^⟨d⟩`) and [`Nat.macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayLower) (`a_⟨d⟩`) can be evaluated on any admissible expansion, and their values on a single binomial term are proved. These operators are the language of Macaulay's bound and of Green's theorem.

### Roadmap coverage

Layer 1 is partial. Item 1.1 is done. Of 1.2, only the one-binomial evaluations of the two operators are in place. Its six items are not yet proved: the lexicographic comparison of expansions, monotonicity of the operators, the Pascal identity, the one-step-down rule, the adjunction between `a^+` and `a_⟨d⟩`, and the recursion for `a^+`. Layers 2 (lex segments and Clements–Lindström) and 3 (Macaulay's lex-ideal theorem, Macaulay's bound, the characterisation of Hilbert functions, Green's theorem and Gotzmann's representation) are untouched.

## The frontier

- **Arithmetic of the operators (1.2)** — prove the lexicographic comparison of padded expansions first. Monotonicity and the adjunction `a^+ ≤ r ↔ a ≤ r_⟨d⟩` follow from it. All of this needs only 1.1, which is now available.
- **Growth of lex segments (2.1)** — the upper shadow of a lex segment is a lex segment, with exactly `a^⟨d⟩` monomials outside it. This needs only 1.1, so it can start in parallel with 1.2. It also unlocks both 2.2 and all of Layer 3.
- **The Clements–Lindström theorem (2.2)** — the lex segment minimises the upper shadow below monotone exponent bounds, by compression and Bigatti's formula. It needs 2.1.
- **Macaulay's lex-ideal theorem and bound (3.1, 3.2)** — these need 2.1, the unbounded case of 2.2, and Tau Ceti's standard-monomial count for homogeneous ideals. Once they are in place, the characterisation (3.3) and Gotzmann's representation (3.5) are short.
- **Green's hyperplane restriction theorem (3.4)** — this needs all of 1.2, including the `a^+` items, together with the change of variables sending a linear form to `X 0`, which the roadmap says must be proved here.
