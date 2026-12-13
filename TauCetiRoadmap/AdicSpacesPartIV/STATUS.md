<!--tauceti-status:v1 {"roadmap":"AdicSpacesPartIV","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8","ts":"2026-12-12T18:19:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R4","remaining":"the étale and pro-étale sites, nu, rigid comparison and geometric points; only algebraic charts and the punctured-disc check exist","state":"partial"},{"id":"Layer R5","state":"untouched"},{"id":"Layer F1","remaining":"completions and flatness for rational localisation and tensor products, MW-type lifting, F1.2 excellence/approximation, then dagger spaces and cohomology (F1.6 onward)","state":"partial"}],"readme_sha":"13292696fb971fec35c308870a4090cf3447eeb4de529a1d0056f9a19089b787","roadmap":"AdicSpacesPartIV","to_sha":"70fb755e0776a053b84cda67f170d87bb5b361d8"}-->
# Status: AdicSpacesPartIV

This file documents the status of the AdicSpacesPartIV roadmap up until `70fb755` (2026-12-12T18:19:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The commutative algebra of dagger geometry is largely in place. `W_n` has its Weierstrass and ring theory. Dagger algebras have their completion comparison, residue norms, automatic continuity, tensor products and now rational localisation, and weak completions have their full presentation theory and universal property. The Monsky–Washnitzer lifting theorems, dagger spaces and their cohomology have not started. Layer R4 has only chart-level pieces, and Layer R5 is untouched.

### Named results

- **Overconvergent Weierstrass division and preparation**: a series in `W_{n+1}` that is distinguished at unit radius divides any series with a unique polynomial remainder ([`existsUnique_mul_add_eq_of_isDistinguished`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Weierstrass.html#TauCeti.Dagger.washnitzerAlgebra.existsUnique_mul_add_eq_of_isDistinguished)), and it is uniquely a unit times a Weierstrass polynomial ([`existsUnique_isUnit_isMonicOfDegree_mul_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Preparation.html#TauCeti.Dagger.washnitzerAlgebra.existsUnique_isUnit_isMonicOfDegree_mul_eq)).
- **The ring theory of `W_n`**: `W_n` is a noetherian, factorial, Jacobson, regular ring of Krull dimension `n` ([`ringKrullDim_eq_natCard`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/KrullDimension.html#TauCeti.Dagger.washnitzerAlgebra.ringKrullDim_eq_natCard)), and the Tate algebra is faithfully flat over it ([`faithfullyFlat_toTate`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/FaithfullyFlat.html#TauCeti.Dagger.washnitzerAlgebra.faithfullyFlat_toTate)).
- **Automatic continuity**: every `K`-algebra homomorphism between dagger algebras is continuous for their residue norms ([`continuous_of_isDaggerAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/Continuity.html#AlgHom.continuous_of_isDaggerAlgebra)).
- **The universal property of rational localisation**: when `g, f₁, …, fₘ` generate the unit ideal, a map `φ : A → C` of dagger algebras factors uniquely through `A⟨f/g⟩†` exactly when `|φ(fᵢ)| ≤ |φ(g)|` at every classical point of `C` ([`existsUnique_algHom_iff_forall_pointNorm_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/RationalLocalization.html#TauCeti.Dagger.RationalLocalization.existsUnique_algHom_iff_forall_pointNorm_le)).
- **The universal property of the weak completion**: `S†` is weakly complete finitely generated, and every map from `S` into such an algebra extends uniquely to `S†` ([`existsUnique_lift`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/WeakCompletion/UniversalProperty.html#TauCeti.Dagger.weakCompletion.existsUnique_lift)).

### Notable definitions and infrastructure

- The [dagger tensor product](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/TensorProduct.html#TauCeti.Dagger.DaggerTensorProduct) is the pushout in dagger algebras. It supplies the relative polydisc algebras `A⟨X⟩†`, from which the [rational localisation](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/RationalLocalization.html#TauCeti.Dagger.RationalLocalization) is cut out.
- [Algebras of Monsky–Washnitzer type](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/MWType.html#TauCeti.Dagger.IsMWType) are the regular dagger algebras whose special fibre is smooth. They come with their special fibre and the examples `K` and `W_n`, and they are shown to be reduced.
- The [universally finite differentials](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Omega/Basic.html#TauCeti.Dagger.Omega) have their universal property for derivations into noetherian modules. Their [exterior derivative](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/Omega/DeRham.html#TauCeti.Dagger.Omega.extDeriv) squares to zero, which gives the de Rham complex of a single dagger algebra.

### Roadmap coverage

Layer F1 is partial.

- **F1.1** is complete. It now includes strict closedness of ideals and the Cauchy estimate for Hasse derivatives.
- **F1.2** is complete except for four items: excellence, Bosch's approximation, "`A` is a domain iff `Â` is" (only the [descent of integral closedness](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/DaggerAlgebra/FaithfullyFlat.html#TauCeti.Dagger.isIntegrallyClosed_of_completion) exists), and detection of finiteness on completions.
- **F1.3** has fringe presentations, the fringe topology and module descent, but not the fringe plus ring.
- **F1.4** has the dagger tensor product and the rational localisation with its universal property. It lacks both completions (`Â₁ ⊗̂ Â₂` and `Â⟨f/g⟩`), the full identification `Max(A⟨f/g⟩†) = R(f/g)`, independence of `(f, g)`, flatness, and transitivity and base change.
- **F1.5** has the integral Monsky–Washnitzer algebra and the weak completion. The weak completion has its [presentation](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/WeakCompletion/Presentation.html#TauCeti.Dagger.weakCompletion.presentationAlgEquiv), noetherianity, `π`-power quotients, Jacobson radical, [faithful flatness of `Ŝ`](https://taucetiproject.org/docs/TauCeti/RingTheory/Dagger/WeakCompletion/FaithfullyFlat.html#TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion) and universal property. Its generic fibre is a dagger algebra with a Tate-quotient completion, and the definition of MW-type is in place. Still missing are `S† = (A†)^int` for reduced special fibres, the theorems `IsMWType.of_smooth` and projectivity of `Ω¹`, and all the lifting theorems.
- **F1.9** has `Ω¹` and the exterior derivative, but nothing on smooth dagger spaces.
- **F1.6–F1.8 and F1.10–F1.16** are untouched.

Layer R4 is partial in a minimal sense: it has algebraic normal-crossings charts (R4.7) and the non-compactness of the punctured disc, but none of the site theory. Layer R5 is untouched.

## The frontier

- **The rest of rational localisation (F1.4)**: identify the completion with the affinoid rational localisation `Â⟨f/g⟩`, prove that every point of `R(f/g)` is a classical point of `A⟨f/g⟩†`, and prove independence of `(f, g)` and flatness. These lead directly into affinoid subdomains and Tate acyclicity (F1.6).
- **Completion of the dagger tensor product (F1.4)**: identify it with `Â₁ ⊗̂_{B̂} Â₂`, using the completed tensor product of AdicSpacesPartII R0.3. Flatness for MW-type factors follows that step.
- **MW-type from smooth models (F1.5)**: prove `IsMWType.of_smooth`, `S† = (A†)^int` for flat `S` with reduced special fibre, and projectivity of `Ω¹`. Van der Put's lifting (mixed characteristic) and the lift existence and uniqueness theorems come next. The existence half also needs Elkik's theorem, and with it AdicEtaleGeometry A1.0.4.
- **The rest of F1.2**: excellence of `W_n` in characteristic zero, Bosch's approximation, and "`A` is a domain iff `Â` is".
- **The étale site (R4.1)**: none of R4's site theory has started, and later F1 sections list R4 as a prerequisite.
