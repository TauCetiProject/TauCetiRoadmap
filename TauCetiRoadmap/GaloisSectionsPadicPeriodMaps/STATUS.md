<!--tauceti-status:v1 {"roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"filtered discrete modules with D_dR and c_BO, induction, Aut and Aut^GSp group schemes, the orbit criterion (§2.3), the symplectic dimension bound","state":"partial"},{"id":"Layer 3","remaining":"the weight identity r_v + r_v' = n (§3.2), pure characters at self-conjugate places (§3.3), average Hodge–Tate weight n/2 (§3.4)","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"c5e3417ac546411874e6372854956d16aabd23b0ab62a8511740efa264efb233","roadmap":"GaloisSectionsPadicPeriodMaps","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: GaloisSectionsPadicPeriodMaps

This file documents the status of the GaloisSectionsPadicPeriodMaps roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Self-conjugacy of places (§3.1) is done in full, and the linear-algebra core of the local theory is in place: the (φ, N, G)-module, its morphisms, and the dimension bound on its endomorphisms. This is the first report on the roadmap and it covers only the work reviewed here, so for Layers 0, 1 and 4–9 the record says nothing either way.

### Named results

- **Infinitely many self-conjugate places**: every number field has infinitely many self-conjugate finite places (Betts–Stix, Remark 2.18). This guarantees that the finiteness theorems of Layer 9 are never vacuous. [`infinite_setOf_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.infinite_setOf_isSelfConjugate)
- **Friendly places are self-conjugate and unramified**: a place is friendly in the sense of Lawrence–Venkatesh exactly when it is self-conjugate and unramified over ℚ. This is how the roadmap's notion relates to the one the Mordell argument uses. [`isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isFriendly_iff_ramificationIdx_eq_one_and_isSelfConjugate)
- **Self-conjugacy is tested on the largest CM subfield**: when the largest CM-or-totally-real subfield is CM, a place is self-conjugate exactly when that field's complex conjugation fixes the place below it. When there is no CM subfield, every place is self-conjugate, for instance in odd degree. [`isSelfConjugate_iff_complexConj_smul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.isSelfConjugate_iff_complexConj_smul_eq)
- **The endomorphism bound for (φ, N, G)-modules**: dim_F End(D) ≤ (dim_L D)² whenever the σ-fixed elements of L are exactly F (Betts–Stix, Proposition 2.16). This is the endomorphism half of §2.4(1), and it uses the Frobenius step that the roadmap adds to the source's proof. [`finrank_endSubalgebra_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.finrank_endSubalgebra_le)
- **The semilinear centralizer bound**: the linear maps commuting with a surjective σ-semilinear map form a space of dimension at most (dim V)² over the fixed field (Lawrence–Venkatesh, Lemma 2.1). This is the descent argument behind the previous result. [`rank_semilinearCentralizer_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/SemilinearCentralizer.html#TauCeti.rank_semilinearCentralizer_le)

### Notable definitions and infrastructure

- **Conjugate and self-conjugate places**: places are tested on every CM subfield, as in Betts–Stix Definition 2.17. This is the hypothesis under which the Layer 9 finiteness theorems are stated. [`IsConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.IsConjugate), [`IsSelfConjugate`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/ComplexConjugation/ConjugatePlace.html#IsDedekindDomain.HeightOneSpectrum.IsSelfConjugate)
- **(φ, N, G)-modules with their morphism spaces**: the Frobenius is σ-semilinear and the relation is Nφ = cφN for a general scalar c, with the G-action given by a monoid. The structure has restriction along monoid homomorphisms and a unit object whose endomorphisms are F. It is the D_pst component of §2.1, and §2.2's Aut(D) will be built as the unit group of its endomorphism algebra. [`PhiNGModule`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule), [`endSubalgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/Isocrystal/PhiNGModule.html#TauCeti.PhiNGModule.endSubalgebra)

### Roadmap coverage

- **Layer 3** is partial. §3.1 is done, with every listed API fact and the ℚ(i) and cubic-field checks. The weight identity r_v + r_v′ = n (§3.2) is untouched, and so are its consequences at self-conjugate places (§§3.3–3.4).
- **Layer 2** is partial. The underlying (φ, N, G)-module, its morphisms, restriction, the unit object and the endomorphism dimension bound have landed. Still missing:
  - the filtered discrete modules, with D_dR and the comparison c_BO;
  - tensor products and induction;
  - the group schemes Aut(D) and Aut^GSp(D), and the action on flag varieties;
  - the orbit criterion (§2.3);
  - the symplectic bound d(2d+1)+1.
- **Layers 0, 1 and 4–9** are not established here. Nothing in the reviewed work touches them, and no earlier report exists to say otherwise. Layers 6–9 cannot be complete while §3.4 is missing, since the principal trichotomy uses it.

## The frontier

- **The weight identity (§3.2)**: prove r_v + r_v′ = n at conjugate places above p for a ℚₚ^×-valued character that is pure of weight n and de Rham. §3.1 now supplies conjugacy. The proof needs purity from WeightsInEtaleCohomology and idele-class-character input from class field theory, as the README lists.
- **Average Hodge–Tate weight n/2 (§§3.3–3.4)**: this follows from §3.2 through the determinant of an induced representation, and it is the input the principal trichotomy (§6.8) consumes.
- **Automorphism group schemes (§§2.2, 2.4)**: this means representing Aut(D) as the unit group of the now finite-dimensional End(D) via MordellLawrenceVenkatesh §0.5. It also means Aut^GSp(D), which keeps the similitude factor so that D = 0 gives G_m, together with its dimension bound d(2d+1)+1.
- **Filtered discrete modules (§2.1)**: this means adding D_dR, the comparison c_BO and discreteness to the existing structure, then building restriction and induction as adjoint ⊗-functors. The retwists M(Φ) of §2.2 and the orbit criterion of §2.3 depend on this.
- **Layers 0 and 1**: the section-theoretic obstruction, independent of p-adic Hodge theory per the README. Their state is not established by the material behind this report.
