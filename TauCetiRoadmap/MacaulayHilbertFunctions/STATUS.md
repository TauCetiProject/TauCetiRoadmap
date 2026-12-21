<!--tauceti-status:v1 {"roadmap":"MacaulayHilbertFunctions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1: the count of a^⟨d⟩ monomials outside the shadow of a lex segment; 2.2: the Clements–Lindström theorem","state":"partial"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"b4fd34249223081c288281d24b5e46c93779c4a586424b21d17a7ff2d63d2c6b","roadmap":"MacaulayHilbertFunctions","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: MacaulayHilbertFunctions

This file documents the status of the MacaulayHilbertFunctions roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the arithmetic of Macaulay expansions and of the operators, is done. Layer 2 has begun: lex segments are defined, and the shadow of a lex segment is known to be a lex segment, but the shadow count and the Clements–Lindström theorem are missing. Nothing has landed for the Hilbert-function theorems of Layer 3.

### Named results

- **Existence and uniqueness of the Macaulay expansion** — in every positive degree, a list is an admissible Macaulay expansion of `a` exactly when it is the greedy list ([`Nat.isMacaulayExpansion_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.isMacaulayExpansion_iff)).
- **Comparison of expansions** — in positive degree, `a < b` exactly when the expansion of `a` is lexicographically smaller than that of `b` ([`Nat.macaulayCoeffs_lt_macaulayCoeffs_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayCoeffs_lt_macaulayCoeffs_iff)). Monotonicity of all the operators follows from this.
- **The raise–lower Galois connection** — in positive degree, `a^+ ≤ r` exactly when `a ≤ r_⟨d⟩`, where `a^+` raises only the top entries ([`Nat.gc_macaulayRaise_macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Operators.html#Nat.gc_macaulayRaise_macaulayLower)). Together with the recursion `a^+ = a + (a − a_⟨d⟩)^+` it gives [`Nat.le_macaulayLower_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Operators.html#Nat.le_macaulayLower_add), the numerical heart of Green's theorem.
- **Shadows of lex segments** — with no exponent bounds, the upper shadow of a lex segment of degree-`d` monomials is a lex segment of degree `d + 1` ([`TauCeti.IsLexSegment.monomialUpShadow`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/LexSegment.html#TauCeti.IsLexSegment.monomialUpShadow)).

### Notable definitions and infrastructure

- **The three Macaulay operators.** [`Nat.macaulayUpper`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayUpper) (`a^⟨d⟩`), [`Nat.macaulayLower`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayLower) (`a_⟨d⟩`) and [`Nat.macaulayRaise`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Operators.html#Nat.macaulayRaise) (`a^+`) can each be evaluated on any admissible expansion. Each also has a recursion on its leading term. Together they give the numerical language of Macaulay's bound and of Green's theorem.
- **Bounded monomials and lex segments.** [`TauCeti.boxMonomials`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/LexSegment.html#TauCeti.boxMonomials) is the set of degree-`d` monomials below exponent bounds, where an infinite bound imposes nothing. [`TauCeti.IsLexSegment`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/LexSegment.html#TauCeti.IsLexSegment) picks out its lexicographic initial segments. Lex segments are nested, one exists of every size, and its size determines it. This is the setting for the Clements–Lindström theorem, and the nesting is what assembles a lex ideal in 3.1.
- **The monomial upper shadow.** [`Finset.monomialUpShadow`](https://taucetiproject.org/docs/TauCeti/Data/Finsupp/LexSegment.html#Finset.monomialUpShadow) is the set of all products `X i · u`, and it is monotone.

### Roadmap coverage

Layer 1 is done. That covers 1.1 and all six items of 1.2, including the `a^+` adjunction and recursion that the previous snapshot listed as open. Layer 2 is partial. In 2.1 the lex-segment half (no bounds) is proved, but the count of `a^⟨d⟩` monomials outside the shadow is not. The tree index shows no Clements–Lindström theorem (2.2). Layer 3 is untouched: the tree index has no `hilbertFunction`, lex ideals, O-sequences, Green's theorem or Gotzmann representation for this roadmap.

## The frontier

- **The shadow count (2.1, second half)** — show that if `a` degree-`d` monomials lie outside a lex segment, then exactly `a^⟨d⟩` lie outside its shadow. Mermin's route splits off powers of `X 0` and inducts on the number of variables. The operator recursion [`Nat.macaulayUpper_choose_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macaulay/Expansion.html#Nat.macaulayUpper_choose_add) is already in place for that induction.
- **The Clements–Lindström theorem (2.2)** — prove that below monotone exponent bounds, the lex segment has the smallest upper shadow, by compression and Bigatti's formula. The unbounded case is Macaulay's combinatorial theorem, and Layer 3 needs it.
- **Macaulay's lex-ideal theorem and bound (3.1, 3.2)** — these need the full 2.1, the unbounded case of 2.2, a `hilbertFunction` definition and Tau Ceti's standard-monomial count. The characterisation of Hilbert functions (3.3) and Gotzmann's representation (3.5) then follow quickly.
- **Green's hyperplane restriction theorem (3.4)** — its numerical input from 1.2 is now complete. It still needs the linear change of variables sending `ℓ` to `X 0`, the general-form argument through a nonvanishing minor, and the induction on `(n, d)`.
