<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartIV","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R4","remaining":"the étale and pro-étale sites, nu, rigid comparison, geometric points, R4.9 and R4.10; only algebraic charts and the punctured-disc check exist","state":"partial"},{"id":"Layer R5","state":"untouched"},{"id":"Layer F1","remaining":"completions and flatness for rational localisation and tensor products, IsMWType.of_smooth and the lifting theorems, F1.2 excellence, then dagger spaces (F1.6 onward)","state":"partial"}],"readme_sha":"08d2134750b507af78549fb1984078ed42c6ac5902fc7aba47a75616e7dfa691","roadmap":"AdicSpacesPartIV","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: AdicSpacesPartIV

This file documents the status of the AdicSpacesPartIV roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the commutative algebra of dagger geometry is in place: `W_n`, dagger algebras, weak completions, and now the special fibre of an algebra of MW-type. The Monsky–Washnitzer lifting theorems, dagger spaces and their cohomology have not started. Layer R4 has only chart-level pieces, and Layer R5 is untouched.

### Named results

- **Overconvergent Weierstrass division and preparation**: a series in `W_{n+1}` that is distinguished at unit radius divides any series with a unique polynomial remainder ([`existsUnique_mul_add_eq_of_isDistinguished`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Weierstrass.html#TauCeti.Dagger.washnitzerAlgebra.existsUnique_mul_add_eq_of_isDistinguished)), and it is uniquely a unit times a Weierstrass polynomial ([`existsUnique_isUnit_isMonicOfDegree_mul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Preparation.html#TauCeti.Dagger.washnitzerAlgebra.existsUnique_isUnit_isMonicOfDegree_mul_eq)).
- **The ring theory of `W_n`**: `W_n` is a noetherian, factorial, Jacobson, regular ring of Krull dimension `n` ([`ringKrullDim_eq_natCard`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/KrullDimension.html#TauCeti.Dagger.washnitzerAlgebra.ringKrullDim_eq_natCard)), and the Tate algebra is faithfully flat over it ([`faithfullyFlat_toTate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/FaithfullyFlat.html#TauCeti.Dagger.washnitzerAlgebra.faithfullyFlat_toTate)).
- **Automatic continuity**: every `K`-algebra homomorphism between dagger algebras is continuous for their residue norms ([`continuous_of_isDaggerAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/Continuity.html#AlgHom.continuous_of_isDaggerAlgebra)).
- **The universal property of rational localisation**: when `g, f₁, …, fₘ` generate the unit ideal, a map `φ : A → C` of dagger algebras factors uniquely through `A⟨f/g⟩†` exactly when `|φ(fᵢ)| ≤ |φ(g)|` at every classical point of `C` ([`existsUnique_algHom_iff_forall_pointNorm_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/RationalLocalization.html#TauCeti.Dagger.RationalLocalization.existsUnique_algHom_iff_forall_pointNorm_le)).
- **The universal property of the weak completion**: `S†` is weakly complete finitely generated, and every map from `S` into such an algebra extends uniquely to `S†` ([`existsUnique_lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/WeakCompletion/UniversalProperty.html#TauCeti.Dagger.weakCompletion.existsUnique_lift)).

### Notable definitions and infrastructure

- The [dagger tensor product](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/TensorProduct.html#TauCeti.Dagger.DaggerTensorProduct) is the pushout in dagger algebras. It supplies the relative polydisc algebras `A⟨X⟩†`, from which the [rational localisation](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/RationalLocalization.html#TauCeti.Dagger.RationalLocalization) is cut out.
- [Algebras of Monsky–Washnitzer type](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/MWType.html#TauCeti.Dagger.IsMWType) are the regular dagger algebras whose special fibre is smooth. They are reduced, and for them [`𝔪A^int` is the ideal `{|·|_sup < 1}`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/MWType.html#TauCeti.Dagger.IsMWType.map_maximalIdeal_eq), so the special fibre is Kedlaya's reduction. `K` and `W_n` are examples. The roadmap's non-examples are also proved: `W_1/(X²)` and adjoining a root of a uniformiser.
- The [universally finite differentials](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Omega/Basic.html#TauCeti.Dagger.Omega) have their universal property for derivations into noetherian modules. Their [exterior derivative](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Omega/DeRham.html#TauCeti.Dagger.Omega.extDeriv) squares to zero, which gives the de Rham complex of a single dagger algebra.

### Roadmap coverage

Layer F1 is partial.

- **F1.1** is complete.
- **F1.2** is complete except for four items: excellence, Bosch's approximation, "`A` is a domain iff `Â` is" (only the [descent of integral closedness](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/FaithfullyFlat.html#TauCeti.Dagger.isIntegrallyClosed_of_completion) exists), and detection of finiteness on completions.
- **F1.3** has fringe presentations, the fringe topology and module descent, but not the fringe plus ring.
- **F1.4** has the dagger tensor product and the rational localisation with its universal property. It lacks both completions (`Â₁ ⊗̂ Â₂` and `Â⟨f/g⟩`), the converse inclusion in `Max(A⟨f/g⟩†) = R(f/g)`, independence of `(f, g)`, flatness, and transitivity and base change.
- **F1.5** has the integral Monsky–Washnitzer algebra and the weak completion with its presentation, noetherianity, faithful flatness of `Ŝ` and universal property. The generic fibre is a dagger algebra with a Tate-quotient completion. The MW-type definition comes with reducedness, the special-fibre identification, the `W_n` example and the non-examples. Still missing are `S† = (A†)^int` for reduced special fibres, `IsMWType.of_smooth`, projectivity of `Ω¹`, MW-type for `A⟨f⁻¹⟩†`, and all of the lifting theorems, including Elkik's.
- **F1.9** has `Ω¹` and the exterior derivative, but nothing on smooth dagger spaces.
- **F1.6–F1.8 and F1.10–F1.18** are untouched.

Layer R4 is partial only in a minimal sense. It has algebraic normal-crossings charts (R4.7) and the non-compactness of the punctured disc, but none of the site theory, the adic realization equations (R4.9) or pre-adic generic fibres (R4.10). Layer R5 is untouched.

## The frontier

- **MW-type from smooth models (F1.5)**: prove `S† = (A†)^int` for flat `S` with reduced special fibre, then `IsMWType.of_smooth` and projectivity of `Ω¹`. Van der Put's morphism lifting (mixed characteristic) and lift existence and uniqueness come next. The existence half also needs Elkik's theorem, and with it AdicEtaleGeometry A1.0.4.
- **The rest of rational localisation (F1.4)**: identify the completion with `Â⟨f/g⟩`, prove that every point of `R(f/g)` is a classical point of `A⟨f/g⟩†`, and prove independence of `(f, g)` and flatness. These lead into affinoid subdomains and Tate acyclicity (F1.6).
- **Completion of the dagger tensor product (F1.4)**: identify it with `Â₁ ⊗̂_{B̂} Â₂`, using the completed tensor product of AdicSpacesPartII R0.3. Flatness for MW-type factors follows that step.
- **The rest of F1.2**: excellence of `W_n` in characteristic zero, Bosch's approximation, and "`A` is a domain iff `Â` is".
- **The étale site (R4.1)**: none of R4's site theory has started, and later F1 sections list R4 as a prerequisite.
