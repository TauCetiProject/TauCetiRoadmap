<!--tauceti-status:v1 {"roadmap":"ThetaSeries","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"13d53425b060d5368935aa25efbac6e89899f2cee0a9b2d7205de9d57870d0b9","roadmap":"ThetaSeries","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ThetaSeries

This file documents the status of the ThetaSeries roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All eight layers are done. The theta series of an even lattice of level N is a modular form on Γ₀(N) with quadratic nebentypus χ_L, and its coset series are modular forms on Γ(N). The classical identities for E₈, the Leech lattice, the rank-16 pair, A₂ and D₄ hold. The last connection the README asked for, reading the discriminant form of an orthogonal sum across the comparison with rational lattices, is now in place.

### Named results

- **The Hecke–Schoeneberg theorem**: for an even lattice of rank 2k and level N, Θ_L ∣[k] A = χ_L(d) Θ_L for every A in Γ₀(N) ([`ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0)). A version with the explicit Kronecker symbol (D_L/d) is also proved ([`ZLattice.IsEven.thetaSeries_slash_eq_kroneckerSym_smul_of_mem_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.IsEven.thetaSeries_slash_eq_kroneckerSym_smul_of_mem_Gamma0)).
- **The level-one theorem**: the theta series of an even unimodular lattice of rank 2k is a modular form of weight k for SL(2, ℤ) ([`ZLattice.thetaForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/LevelOne.html#ZLattice.thetaForm)), and its rank is divisible by 8 ([`ZLattice.IsEven.eight_dvd_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/LevelOne.html#ZLattice.IsEven.eight_dvd_finrank)).
- **The closed form of a lattice Gauss sum**: for odd positive a coprime to a multiple c of the level, G_L(a, c) = c^k (det L)^{1/2} e(n/8) (D_L/a) ([`ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GaussSum.html#ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym)). This evaluation is what turns the coset splitting into Hecke–Schoeneberg.
- **The theta series of the Leech lattice**: it equals E₄³ − 720Δ ([`TauCeti.IntegralLattice.thetaSeries_realModel_leechLattice_eq_E₄_cube_sub_mul_discriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Leech.html#TauCeti.IntegralLattice.thetaSeries_realModel_leechLattice_eq_E₄_cube_sub_mul_discriminant)), so the kissing number 196560 is derived rather than assumed.
- **The discriminant form of an orthogonal sum**: for even lattices L and M, the Gauss sum of the discriminant form of L ⊕ M is the product of the two sums ([`ZLattice.IsEven.sum_discriminantQuadraticChar_orthSum`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/DiscriminantCharacter.html#ZLattice.IsEven.sum_discriminantQuadraticChar_orthSum)). Read through the rational model, this becomes [an isometry of discriminant quadratic modules](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/RationalModel/OrthSum.html#ZLattice.ratModelOrthSumDiscriminantQuadraticIsometry) onto the orthogonal product, and [the comparison of the two models intertwines the two splittings](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/RationalModel/OrthSum.html#ZLattice.discriminantGroupOrthogonalSumEquiv_ratModelOrthSumIsometry).

### Notable definitions and infrastructure

- **The bundled general-level theta form** ([`ZLattice.thetaFormOfLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormOfLevel)) is a modular form on Γ₁(N) in the character space of χ_L, with the representation numbers as q-coefficients. A nonzero form determines its character, so χ_L is [the only character it can carry](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormOfLevel_mem_modFormCharSpace_iff).
- **The nebentypus χ_L** ([`ZLattice.IsEven.nebentypus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.html#ZLattice.IsEven.nebentypus)) is the primitive Kronecker character of the signed discriminant, induced to the level. It is [trivial exactly when D_L is a square](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.html#ZLattice.IsEven.nebentypus_eq_one_iff_isSquare), and then the theta series descends to [a modular form on Γ₀(N)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormGamma0).
- **The span of the coset theta series** is stable under the modular group: in weight k, [every slash of a coset series lies in the complex span of the coset series](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/SlashSpan.html#ZLattice.IsEven.thetaCosetClass_slash_mem_span). A treatment through the Weil representation would start from this finite-dimensional invariant space, which is obtained here without one.

### Roadmap coverage

All eight layers are done:

- **Layer 1:** Poisson summation over a lattice.
- **Layer 2:** the lattice invariants. These include the discriminant form of an orthogonal sum with its Milgram checks (§2.9), now also read on the rational side through [the splitting of the rational model](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/RationalModel/OrthSum.html#ZLattice.ratModelOrthSumIsometry).
- **Layers 3 to 5:** theta series and their q-expansions, the translation and inversion laws, and the level-one theorem.
- **Layer 6:** Gauss sums, from reciprocity to the nebentypus.
- **Layer 7:** Hecke–Schoeneberg, with the coset forms on Γ(N) and the Fricke identities.
- **Layer 8:** the classical identifications for E₈, Leech, the rank-16 pair, A₂ and D₄.

Several README items (§§2.9, 6.5, 6.6, 7.3, 7.5, 8.6) have no *In Tau Ceti* line. For each of them, a search of the index found the declarations that realise it. §7.1, the reduction to c > 0 with a odd and positive, is a different case: the index has no standalone lemma for it. However, the theorems it serves are stated for every matrix of Γ₀(N) and of Γ(N), so the reduction is carried out inside those proofs.

## The frontier

- **Nothing open inside the roadmap.** The README's only remaining comparison was the rational reading of §2.9, which the previous snapshot listed as open. It is now realised: the index connects the real-model splitting to [the rational isometry of discriminant quadratic modules](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/RationalModel/OrthSum.html#ZLattice.ratModelOrthSumDiscriminantQuadraticIsometry).
- **The README's In Tau Ceti lines.** The README has no In Tau Ceti line for the realised items listed above. Adding these lines is bookkeeping, not mathematics. For §7.1 it would also mean deciding whether a standalone reduction lemma is wanted.
- **Out of scope, deliberately.** The roadmap leaves out:
  - odd rank and half-integral weight;
  - the Weil representation of SL(2, ℤ) on ℂ[L^∨/L];
  - Siegel and Jacobi theta series and the Siegel–Weil formula.

  Milgram's theorem at every signature belongs to the integral quadratic forms and lattices roadmap.
