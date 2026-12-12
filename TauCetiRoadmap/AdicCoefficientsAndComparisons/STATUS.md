<!--tauceti-status:v1 {"roadmap":"AdicCoefficientsAndComparisons","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer L0","state":"untouched"},{"id":"Layer L1","state":"untouched"},{"id":"Layer L2","remaining":"fp strict common refinements and nonemptiness, fp compactifications over limits, vector-bundle extension, Hom continuity, proper-support extensions","state":"partial"},{"id":"Layer L3","state":"untouched"},{"id":"Layer L4","state":"untouched"},{"id":"Layer L5","state":"untouched"},{"id":"Layer L6","state":"untouched"}],"readme_sha":"73b20facc4315135c899473728a061adde1ace859faaab699152cc70818c1aba","roadmap":"AdicCoefficientsAndComparisons","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AdicCoefficientsAndComparisons

This file documents the status of the AdicCoefficientsAndComparisons roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer L2 has started. Its compactification geometry is well advanced: strict maps, finitely presented compactifications, strictness from density, strict equalisers and Cartier-boundary cofinality are proved. Strict cofilteredness of finitely presented compactifications is incomplete, and nothing has landed on the vector-bundle extension, Hom continuity or the proper-support extensions. The adic coefficients (L0), the v-sheaves of schemes (L1) and the comparison theorems 27.1–27.7 (L3–L6) have not begun.

### Named results

- **Cofinality of Cartier-boundary compactifications** ([`exists_strict_cartierBoundary`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/CartierBoundary.html#TauCeti.Compactification.exists_strict_cartierBoundary), [`initial_ι_cartierBoundaryProperty`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/CartierBoundary.html#TauCeti.Compactification.initial_ι_cartierBoundaryProperty)) — when the ambient scheme is locally noetherian, blowing up the boundary gives a strict refinement whose boundary is an effective Cartier divisor. Over a locally noetherian base, these compactifications therefore form an initial subcategory.
- **Strict equalisation of finitely presented compactifications** ([`FPCompactification.exists_strict_comp_eq_comp`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Equalizer.html#TauCeti.FPCompactification.exists_strict_comp_eq_comp)) — any two parallel maps are equalised by the strict inclusion of their equaliser. The equaliser is the pullback of the diagonal and is again finitely presented, with no noetherian hypothesis.
- **Strictness from a dense source** ([`strict_of_isDominant`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Strict.html#TauCeti.Compactification.strict_of_isDominant)) — a map out of a compactification whose interior is topologically dense is strict. It rests on the fact that [a dense section of a separated morphism is surjective](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Morphisms/Separated.html#AlgebraicGeometry.surjective_of_isDominant_of_comp_eq_id).
- **Finite type is not finite presentation** ([`fpCompactificationProperty_identity_quotient_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/FinitePresentation.html#TauCeti.Compactification.fpCompactificationProperty_identity_quotient_iff)) — `Spec(A/J)` is a finitely presented compactification of itself exactly when `J` is finitely generated, which is the roadmap's required non-example.

### Notable definitions and infrastructure

- **Strict morphisms of compactifications** ([`Compactification.strict`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Strict.html#TauCeti.Compactification.strict)) — the preimage of the target interior is the source interior. The predicate is closed under composition and base change, and the fold map from `X ⨿ X` shows that a morphism need not be strict.
- **Finitely presented compactifications** ([`FPCompactification`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/FinitePresentation.html#TauCeti.FPCompactification)) — the full subcategory with a base-change functor. `ℙ¹ ⊃ 𝔸¹` is a worked example that is compatible with base change.
- **Equalisers of compactifications** ([`equalizerFork`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Compactification/Equalizer.html#TauCeti.Compactification.equalizerFork)) — the compactification category has equalisers, and the finitely presented subcategory is closed under them. This is the input for the equaliser clause of cofilteredness.

### Roadmap coverage

L2 is partial. `compactification-morphism`, `fp-compactification`, `strict-from-dense` and `cartier-boundary-cofinal` are done. The Cartier-boundary result is proved over a locally noetherian ambient scheme rather than the README's noetherian affine base. `fp-strict-cofiltered` is partial: strict equalisers are done, but strict common refinements are proved only in the full compactification category and nonemptiness is not shown. Nothing has landed for `fp-compactification-limit`, `vector-bundle-extension-cofinal`, `constructible-Hom-continuity`, `scheme-support-extension` or `coefficient-and-unbounded-extension`. L0, L1 and L3–L6 are untouched: the library contains no modules on diamonds or v-stacks for them to build on.

## The frontier

- **Finitely presented strict common refinements and nonemptiness** — the remaining clauses of `fp-strict-cofiltered`. Following the README's route, they need noetherian approximation and the descent of finitely presented compactifications along limits.
- **Finitely presented compactifications over a limit** (`L2/fp-compactification-limit`) — prove that base change from a directed system to its limit is an equivalence and detects strictness at a finite stage. This is the main prerequisite for the item above.
- **Vector-bundle extension refinements** (`L2/vector-bundle-extension-cofinal`) — split by rank, take schematic closures and blow up Fitting ideals. The blowup and strict-from-dense tools used for the Cartier case are already in place.
- **Asymmetric Hom continuity and proper-support extensions** (`L2/constructible-Hom-continuity`, `L2/scheme-support-extension`) — not started. These are what L3's 27.4 comparison needs from L2.
- **The adic étale category** (`L0/derived-I-complete-etale-category`) and **the v-sheaf of a scheme** (`L1/char-p-scheme-diamond-and-comparison-functor`) — not started. They need the diamond étale cohomology and derived-completion suppliers named in the README.
