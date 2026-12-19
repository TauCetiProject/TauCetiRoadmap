<!--tauceti-status:v1 {"roadmap":"PCurvature","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"functoriality beyond horizontal maps (sums, tensors, duals, base change, étale pull-back) in 1.3; the p-curvature tensor of 1.2; nilpotence (1.5)","state":"partial"},{"id":"Layer 2","remaining":"the Frobenius image (2.0), Cartier descent (2.1), the direction ⇒ of 2.2, rank one over κ(x) (2.4)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"e1808bea20a052a14e6e37fe2a38cd631c3c531c249e60200f77f8d704100e35","roadmap":"PCurvature","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: PCurvature

This file documents the status of the PCurvature roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, Jacobson's theory of restricted Lie algebras and the `p`-th power of a derivation, is done. In Layer 1, the `p`-curvature, Katz's structure theorem and the matrix formula are proved. Functoriality has only its first two statements, and nilpotence has not begun. Layer 2 has the one-variable horizontal-unit criterion and nothing of Cartier descent proper. Layers 3 and 4 have not begun.

### Named results

- **Jacobson's formula** — in a ring of characteristic `p`, `(a + b)^p = a^p + b^p + Λ_p(a, b)` with `Λ_p` a universal Lie polynomial. Applied to derivations, it makes the derivations of a characteristic-`p` algebra a restricted Lie algebra ([`add_pow_eq_jacobson`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Restricted/Jacobson.html#TauCeti.LieAlgebra.add_pow_eq_jacobson), [`instRestrictedLieAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PPow.html#Derivation.instRestrictedLieAlgebra)).
- **Katz's `p`-linearity** — for every connection, `ψ(aD) = a^p ψ(D)`, deduced from Hochschild's formula and Deligne's identity for Leibniz operators ([`pCurvature_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature_smul)).
- **Katz's additivity** — for a flat connection, `ψ(D + E) = ψ(D) + ψ(E)`, because the covariant derivative carries Jacobson's polynomial of two derivations to that of their covariant derivatives. The rest of Katz's Proposition 5.2 is in place too: the values of `ψ` commute with each other and are horizontal ([`IsFlat.pCurvature_add`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.pCurvature_add), [`IsFlat.commute_pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Flat.html#TauCeti.ModuleConnection.IsFlat.commute_pCurvature)).
- **The matrix formula** — on `A^n` with `∇_D = D + Γ(D)`, the `p`-curvature is `Γ_p(D) − Γ(D^p)`, where `Γ_0 = 1` and `Γ_{k+1} = D(Γ_k) + Γ(D) Γ_k`. In rank one it reads `ψ(D) = ω(D)^p + D^{p−1}(ω(D)) − ω(D^p)` ([`pCurvature_eq_toLin'`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Matrix.html#TauCeti.ModuleConnection.pCurvature_eq_toLin'), [`pCurvature_eq_mulLeft`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Matrix.html#TauCeti.ModuleConnection.pCurvature_eq_mulLeft)).
- **Horizontal units in one variable** — over a local ring of characteristic `p` with `D^p = 0` and `D x = 1`, `D + a` has a horizontal unit exactly when `a^p + D^{p−1}(a) = 0`. This is the 2.3 criterion, proved as an operator identity on `A` ([`exists_unit_horizontal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/RankOne.html#Derivation.exists_unit_horizontal_iff)).

### Notable definitions and infrastructure

- **The `p`-curvature of a connection** — `ψ(D) = (∇_D)^p − ∇_{D^p}`, defined on Tau Ceti's Kähler-valued module connections as an `A`-linear endomorphism that kills horizontal sections. Every Layer 1 statement is phrased through it ([`pCurvature`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature)).
- **Flat connections** — a connection is flat when its covariant derivative preserves brackets, which makes it a Lie morphism from derivations to endomorphisms. Additivity and all later descent statements depend on this hypothesis ([`IsFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/Connection/Flat.html#TauCeti.ModuleConnection.IsFlat)).
- **Connection matrices** — the matrix `Γ(D)` of a connection on a free module and its iterates `Γ_k` turn `p`-curvature questions about `A^n` into matrix computations. They are what the unipotent and Airy examples of 1.4, and the coordinate proofs of nilpotence, will be computed with ([`connectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Matrix.html#TauCeti.ModuleConnection.connectionMatrix), [`iteratedConnectionMatrix`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/Matrix.html#Derivation.iteratedConnectionMatrix)).

### Roadmap coverage

- **Layer 0 is done.** The last item that earlier reports listed as open, the commutator identity `[D, mulLeft a] = mulLeft (D a)` of 0.4, is in the tree as [`Derivation.lie_mulLeft`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/FirstOrder.html#Derivation.lie_mulLeft), in the first-order differential operator files.
- **Layer 1 is partial.** 1.1 and 1.4 are done. 1.2 is done except for packaging `ψ` as the `p`-curvature tensor `M → M ⊗ F^*Ω¹`. In 1.3, a [horizontal map intertwines `ψ`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.IsHorizontal.pCurvature), and [spanning horizontal sections force `ψ = 0`](https://taucetiproject.org/docs/TauCeti/RingTheory/Derivation/PCurvature/Basic.html#TauCeti.ModuleConnection.pCurvature_eq_zero_of_span_eq_top). Direct sums, tensor products, duals, base change, localization and the étale equivalence are not done, and nilpotence (1.5) is untouched.
- **Layer 2 is partial.** 2.3 is done, and so is the direction `⇐` of 2.2, through the spanning result above. The Frobenius image (2.0), the descent theorem (2.1), the rest of 2.2 and rank one over `κ(x)` (2.4) are not.
- **Layers 3 and 4 are untouched.**

## The frontier

- **Functoriality (1.3).** What remains is direct sums, tensor products, duals and `Hom`, base change, localization and étale pull-back. Then comes the étale faithfully flat equivalence for flat connections, which uses additivity. Layer 3 and 2.4 both wait on this.
- **Nilpotence (1.5).** This follows 1.3. The matrix formula now makes the 1.4 examples (unipotent, Airy) computable, and those are the 1.5 Checks.
- **Rank one over `κ(x)` (2.4).** Building on 2.3, prove that zero `p`-curvature holds exactly when `a` has simple poles, vanishes at `∞` and has residues in `𝔽_p`. Passing down from `κ̄(x)` needs the base change of 1.3.
- **The Frobenius image, the `p`-curvature tensor and Cartier descent (2.0, 2.1).** These need the relative Frobenius and étale coordinates of SchemeAndStackFoundations and the degree-`0` Cartier isomorphism of DerivedDeRhamCohomology. Nothing named `frobeniusImage` exists yet, and the tensor form of 1.2 waits on its twist.
- **Kronecker's theorem and partial fractions (4.1, 4.2).** These are independent of Layers 0–3, and 4.1 rests on Tau Ceti's Chebotarev infinitude of Frobenius primes. Nothing has landed.
