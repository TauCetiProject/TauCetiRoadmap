<!--tauceti-status:v1 {"roadmap":"VectorValuedModularFunctions","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the holomorphic specialization (§1.1), central compatibility on the value span, invariant Hermitian transport, weighted norms and Knopp–Mason growth","state":"untouched"},{"id":"Layer 2","remaining":"the semisimple shifted cusp expansion (§2.1) and the finite augmented principal key with its integer-lift transport (§2.2)","state":"untouched"},{"id":"Layer 3","remaining":"bounded unitary weight-zero constancy, augmented principal-part uniqueness, and nonnegative-coefficient rigidity (§3.3)","state":"untouched"},{"id":"Layer 4","remaining":"the §4.2 shift-to-scalar rule ℓ = t(n + r_j) feeding eigencomponent coefficients into the proved scalar-Sturm comparison","state":"partial"}],"readme_sha":"902adfc363ceb261daeb8ecee8c78c84695bd6a81ff0f9ce881aa590138bbc76","roadmap":"VectorValuedModularFunctions","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: VectorValuedModularFunctions

This file documents the status of the VectorValuedModularFunctions roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 4's scalar-Sturm comparison for vector-valued forms with an independently known congruence kernel is proved in the form the README asks for. The only part of that layer still missing is the conversion from shifted eigencomponent coordinates. Layers 1–3 have not begun. The tree index has no vector-valued specialization, central-compatibility, Hermitian-transport, shifted-expansion, principal-part or nonnegative-coefficient result.

### Named results

- **Sturm comparison for vector-valued forms with a congruence kernel** — let ρ be trivial on Γ(N) ≤ Γ, and let F and G be ρ-covariant in integral weight k, with holomorphic components of exponential growth at every cusp and with (F − G)Δᵐ bounded at every cusp. Then agreement of the q_N-Laurent coefficients for −mN ≤ ℓ ≤ B − mN forces F = G. Here B is the Sturm bound in weight k + 12m, and it is zero when that weight is negative ([`TauCeti.VectorValuedModularForm.eq_of_sturm_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/SturmBound.html#TauCeti.VectorValuedModularForm.eq_of_sturm_bound)). This is the README's `compare_via_scalar_sturm`.
- **A Sturm test for weak forms on Γ(N)** — a scalar weak form whose product with Δᵐ is bounded at every cusp vanishes once its q_N-Laurent coefficients vanish on the same finite window. Coefficients below −mN vanish automatically ([`TauCeti.IsWeakForm.eq_zero_of_sturm_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/SturmBound.html#TauCeti.IsWeakForm.eq_zero_of_sturm_bound)).

### Notable definitions and infrastructure

- **Kernel components are scalar weak forms.** If ρ is trivial on Γ′ ≤ Γ, every component of a ρ-covariant form with exponential cusp growth is a weak form of weight k on Γ′ ([`TauCeti.VectorValuedModularForm.isWeakForm_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/SturmBound.html#TauCeti.VectorValuedModularForm.isWeakForm_apply)). This is §4.1's bridge from the vector equation to the scalar pole-clearing machinery.
- **The order of Δᵐ at width N.** Δᵐ has order mN in q_N with leading coefficient 1 ([`TauCeti.ModularForm.orderTop_laurentQExpansion_discriminant_pow`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/QExpansion.html#TauCeti.ModularForm.orderTop_laurentQExpansion_discriminant_pow)). The README singles this out as more than the width-one coefficient fact, and it is what fixes the lower end of the comparison window.

### Roadmap coverage

Layer 4 is partial. §4.1 (pole clearing through the congruence kernel) and the §4.2 finite test in scalar q_N coordinates are done. What remains of §4.2 is the shift-to-scalar coordinate rule ℓ = t(n + r_j), which reads a form's eigencomponent coefficients at the original width as scalar coefficients. Layers 1 (local specialization, central compatibility, Hermitian forms, weighted norms, Knopp–Mason coefficient growth), 2 (semisimple shifted expansions and the augmented key) and 3 (unitary weight-zero constancy, principal-part uniqueness, nonnegative-coefficient rigidity) are untouched. The Sturm theorem works directly with componentwise slash equations and does not pass through a Layer 1 carrier.

## The frontier

- **Shift-to-scalar adapter for §4.2** — convert eigencomponent coefficients a_j(n) at strict width w into scalar q_N-coefficients via ℓ = t(n + r_j), with zeros off the residue class t·r_j mod t, so the Sturm comparison can be fed from shifted expansions. This needs §2.1's semisimple cusp expansion.
- **Nonnegative-coefficient rigidity (§3.3)** — show that complete nonnegative entire expansions with vanishing constant terms force F = 0, and that at weight zero F is an invariant constant (Knopp–Mason 2003, Lemma 4.2). The README makes this branch independent of unitarity and of the Sturm branch. It needs only §1.1 and supplied full expansions, so it is the most self-contained open target.
- **Holomorphic specialization and central compatibility (§§1.1–1.2)** — this is the entry point of Layers 1–3. It needs the integral-weight specialization of the QSeriesPartitionsAndMockModularForms §8.1 carrier, which does not appear in the tree index. It also needs the statement that the value span U is ρ-stable with ρ(−I)|_U = (−1)^k.
- **Invariant Hermitian forms (§§1.3–1.4)** — the finite-group unitarian trick [`ContRepresentation.exists_isUnitary_congr_of_finite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Compact/Finite.html#ContRepresentation.exists_isUnitary_congr_of_finite) is available. What remains is the finite-image model and pullback along Γ → ρ(Γ), transport of stable subspaces and complements, and the certified weighted-norm constants.
- **Unitary weight-zero constancy and principal-part uniqueness (§§3.1–3.2)** — these wait on §1.3, §2.1 and the FuchsianOrbifolds cusp compactification. The maximum-modulus and Cauchy–Schwarz adapters are owned here.
