<!--tauceti-status:v1 {"roadmap":"RedeiReciprocityAndEightRanks","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the local comparison with Hilbert symbols (§3.2), Rédei reciprocity (§3.3), independence of the field (§3.4), linearity in b (§3.5)","state":"partial"},{"id":"Layer 4","remaining":"decompositions of the second kind, their unramified quartic fields, the symbol [d1, d2, -d1d2], the eight-rank formula","state":"untouched"},{"id":"Layer 5","remaining":"the negative Pell criterion (§5.2), which waits on §§3.3, 3.4 and 4.3","state":"partial"}],"readme_sha":"f84fab113b7901bfadea89c6297bd4cf601cfb3dea22e65eb38ef3e1523b9e11","roadmap":"RedeiReciprocityAndEightRanks","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: RedeiReciprocityAndEightRanks

This file documents the status of the RedeiReciprocityAndEightRanks roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Conic fields (Layer 1) and minimal ramification (Layer 2) are done, so minimally ramified fields exist exactly when they should. The Rédei value is defined, and its value on `[a, a, c]` is computed. Reciprocity and the rest of Layer 3 are open, as is the negative Pell criterion, and the eight-rank layer has not begun.

### Named results

- **Existence of minimally ramified fields** — for squarefree `a, b ≠ 1`, some number field is minimally ramified for `(a, b)` exactly when the conic `ax² + by² = 1` has a rational point. This is the roadmap's §2.4, proved in both directions, by twisting a primitive integral point ([`Squarefree.exists_isMinRamified_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/Existence.html#Squarefree.exists_isMinRamified_iff)).
- **The symbol `[a, a, c]` is the rational quartic symbol** — for admissible `(a, a, c)` and every field minimally ramified for `(a, a)`, the Rédei value at `c` is `(c/a)₄`. The proof reads the value as a cyclotomic Artin symbol, with no appeal to reciprocity ([`redeiValue_self`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/QuarticSymbol.html#TauCeti.redeiValue_self), [`redeiValue_eq_zero_iff_cyclotomicArtin_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/Cyclotomic.html#TauCeti.redeiValue_eq_zero_iff_cyclotomicArtin_eq_one)).
- **Dyadic twists** — when `b ≡ 1 mod 4`, the twists by `±1, ±2` behave as follows at `2`. Exactly one is unramified over `ℚ(√ab)` when `a ≡ 1 mod 4`. When `a ≢ 1 mod 4`, exactly two are unramified if `b ≡ 1 mod 8`, and none if `b ≡ 5 mod 8`, which also forces `a ≡ 3 mod 4` ([`existsUnique_isUnramifiedOverQuadAt_two_twist`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/DyadicTwist.html#TauCeti.existsUnique_isUnramifiedOverQuadAt_two_twist), [`ncard_isUnramifiedOverQuadAt_two_twist_eq_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/DyadicTwist.html#TauCeti.ncard_isUnramifiedOverQuadAt_two_twist_eq_two)).
- **Odd twists** — at an odd prime `p ∤ ab`, exactly one of a conic field and its twist by `p*` is unramified over `ℚ(√ab)` ([`isUnramifiedOverQuadAt_iff_not_twist_oddPrimeDiscriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/Ramification.html#TauCeti.IsConicFieldOf.isUnramifiedOverQuadAt_iff_not_twist_oddPrimeDiscriminant)).
- **The Galois structure of conic fields** — over any field of characteristic not two, a conic field is Galois of degree 8, or 4 when `ab` is a square. It is cyclic of degree four over `K(√ab)`, and its full group is dihedral of order eight when none of `a`, `b`, `ab` is a square ([`IsConicFieldOf.isGalois`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/ConicField/Basic.html#TauCeti.IsConicFieldOf.isGalois), [`IsConicFieldOf.nonempty_dihedralGroup_mulEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/ConicField/GaloisGroup.html#TauCeti.IsConicFieldOf.nonempty_dihedralGroup_mulEquiv)).

### Notable definitions and infrastructure

- **Conic fields** — [`IsConicFieldOf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/ConicField/Basic.html#TauCeti.IsConicFieldOf) is `K(√a, √b, √(x + y√a))` at a nonzero point of the conic. Every later field is an instance of it, and for `a` not a square it is unique up to isomorphism at a given point.
- **Minimal ramification** — [`IsMinRamifiedOf`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/MinimalRamification.html#TauCeti.IsMinRamifiedOf) packages unramifiedness over `ℚ(√ab)` at odd primes, the condition at `2`, and two-minimality.
- **The Rédei value** — [`redeiValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/Symbol.html#TauCeti.redeiValue) counts split defects at the primes dividing `c`, plus the archimedean defect. It is additive on square classes and vanishes at `1`. Together with [`IsRedeiAdmissible`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/Symbol.html#TauCeti.IsRedeiAdmissible) and [`quarticSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Redei/QuarticSymbol.html#TauCeti.quarticSymbol), it is the vocabulary Layers 3–5 are stated in.

### Roadmap coverage

Layers 1 and 2 are done: every claim of §§1.1–1.2, including the dihedral remark, and the definitions, odd twists, dyadic twists and existence of §§2.1–2.4. Layer 3 is partial. §3.1 is in place: the Rédei value, its defects and admissibility, linearity in `c` and the value at `1`. The local comparison with Hilbert symbols (§3.2), reciprocity (§3.3), independence of the field (§3.4) and linearity in the middle argument (§3.5) have no declarations. Layer 5 is partial: §5.1 is proved, and the negative Pell criterion (§5.2) is not. Layer 4 is untouched. Searching the tree index for decompositions of the second kind, `SplitsAt`, `twoPowRank` and the eight-rank finds nothing; the only `Redei` modules are those for conic fields, ramification, twists, existence and the symbols.

## The frontier

- **The local comparison (§3.2)** — compare, prime by prime, the split defects of two minimally ramified fields with products of Hilbert symbols `(β, γ)_v` in `ℚ(√a)`. The dyadic case `a ≡ 3 mod 4`, `b ≡ c ≡ 5 mod 8` needs the README's lemma that Hilbert symbols between elements of `1 + 2O` are trivial. Its inputs, Layers 1–2 and §3.1, are all in place.
- **Rédei reciprocity, independence and linearity (§§3.3–3.5)** — sum §3.2 over all places and apply Tau Ceti's Hilbert product formula. Independence and linearity then follow in a few lines from existence (§2.4) and §3.1.
- **Decompositions of the second kind (§§4.1–4.2)** — the definition depends on nothing earlier. The equivalence with an everywhere-unramified conic field over `ℚ(√D)` needs only Layer 2 and the narrow Hilbert class field, so it can proceed in parallel with Layer 3.
- **The symbol `[d₁, d₂, −d₁d₂]` and the eight-rank formula (§§4.3–4.4)** — these wait on §3.4 and §4.2.
- **The negative Pell criterion (§5.2)** — with §5.1 done, it needs only reciprocity (§3.3), independence (§3.4) and §4.3.
