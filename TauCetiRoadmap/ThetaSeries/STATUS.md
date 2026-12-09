<!--tauceti-status:v1 {"roadmap":"ThetaSeries","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the §2.9 checks: √2ℤ² and A₂ ⊕ A₂ against Milgram's formula","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"},{"id":"Layer 8","state":"done"}],"readme_sha":"7c82863c129f563b606675d621d910b636bc89f14efca610687c9f42e45c3b9c","roadmap":"ThetaSeries","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: ThetaSeries

This file documents the status of the ThetaSeries roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer's milestones are now proved. The theta series of an even lattice of level N is a modular form on Γ₀(N) with quadratic nebentypus χ_L. Its coset series are modular forms on Γ(N). The classical identities for E₈, the Leech lattice, the rank-16 pair, A₂ and D₄ hold. The last open item, the discriminant form of an orthogonal sum (§2.9), has been closed. Only its numerical checks are not established here.

### Named results

- **The Hecke–Schoeneberg theorem**: for an even lattice of rank 2k and level N, Θ_L ∣[k] A = χ_L(d) Θ_L for every A in Γ₀(N) ([`ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.IsEven.thetaSeries_slash_of_mem_Gamma0)). There is also a version with the explicit Kronecker symbol (D_L/d) ([`ZLattice.IsEven.thetaSeries_slash_eq_kroneckerSym_smul_of_mem_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.IsEven.thetaSeries_slash_eq_kroneckerSym_smul_of_mem_Gamma0)).
- **The level-one theorem**: the theta series of an even unimodular lattice of rank 2k is a modular form of weight k for SL(2, ℤ) ([`ZLattice.thetaForm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/LevelOne.html#ZLattice.thetaForm)), and the rank is divisible by 8 ([`ZLattice.IsEven.eight_dvd_finrank`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/LevelOne.html#ZLattice.IsEven.eight_dvd_finrank)).
- **The closed form of a lattice Gauss sum**: for odd positive a coprime to a multiple c of the level, G_L(a, c) = c^k (det L)^{1/2} e(n/8) (D_L/a) ([`ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GaussSum.html#ZLattice.IsEven.gaussSum_eq_sqrt_card_mul_jacobiSym)). This evaluation is what converts the coset splitting into Hecke–Schoeneberg.
- **The theta series of the Leech lattice**: it equals E₄³ − 720Δ ([`TauCeti.IntegralLattice.thetaSeries_realModel_leechLattice_eq_E₄_cube_sub_mul_discriminant`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Leech.html#TauCeti.IntegralLattice.thetaSeries_realModel_leechLattice_eq_E₄_cube_sub_mul_discriminant)), so the kissing number 196560 is derived rather than assumed.
- **The theta series of A₂**: Θ_{A₂} = 1 + 6 ∑ (∑_{d∣m} χ₋₃(d)) q^m, a weight-one Eisenstein series with character, identified using the Sturm bound on Γ₁(3) ([`TauCeti.IntegralLattice.thetaSeries_realModel_typeARootLattice_two_eq_tsum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/A2.html#TauCeti.IntegralLattice.thetaSeries_realModel_typeARootLattice_two_eq_tsum)). Its nebentypus is computed to be [the primitive character (−3/·)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/A2.html#TauCeti.IntegralLattice.nebentypus_realModel_typeARootLattice_two_intCast).

### Notable definitions and infrastructure

- **The bundled general-level theta form** ([`ZLattice.thetaFormOfLevel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormOfLevel)) is a modular form on Γ₁(N) in the character space of χ_L. Its q-coefficients are representation numbers. A nonzero form determines its character, so χ_L is [the only character this form can carry](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormOfLevel_mem_modFormCharSpace_iff).
- **The nebentypus χ_L** ([`ZLattice.IsEven.nebentypus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.html#ZLattice.IsEven.nebentypus)) is the primitive Kronecker character of the signed discriminant, induced to the level. Its values, parity and conductor are computed, and it is [trivial exactly when D_L is a square](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.html#ZLattice.IsEven.nebentypus_eq_one_iff_isSquare).
- **The Γ₀ theta form** ([`ZLattice.thetaFormGamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.html#ZLattice.thetaFormGamma0)) is the theta series as a modular form on Γ₀(N) when χ_L is trivial. It restricts to the general-level form on Γ₁(N) and to the level-one form for unimodular lattices. D₄ is [its first instance, on Γ₀(2)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/D4.html#TauCeti.IntegralLattice.thetaFormRealModelCheckerboardLatticeFour).

### Roadmap coverage

All eight layers are done:

- Poisson summation.
- The lattice invariants, now including §2.9. On the discriminant group of an orthogonal sum, [the pairing character](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/DiscriminantCharacter.html#ZLattice.IsIntegral.discriminantPairingChar_orthSum) of integral lattices and [the quadratic phase](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/DiscriminantCharacter.html#ZLattice.IsEven.discriminantQuadraticChar_orthSum) of even lattices both factor as products over the summands.
- Theta series and their q-expansions.
- Both transformation laws.
- The level-one theorem.
- The Gauss sums, from reciprocity to the nebentypus.
- Hecke–Schoeneberg, with the coset forms and the Fricke identities.
- The classical identifications.

Degenerate inputs are also covered. A subgroup that is not discrete [has theta series 0](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Basic.html#ZLattice.thetaSeries_eq_zero_of_not_discreteTopology), and the zero lattice's level, dual and theta series are computed. Two §2.9 checks are not established by the material here: √2ℤ² and A₂ ⊕ A₂ against Milgram's formula.

## The frontier

- **The §2.9 checks.** For √2ℤ², the Milgram sum 2i should be the product (1 + i)². For A₂ ⊕ A₂, the sum −3 should be (i√3)². Both should now follow from the product formulas for the pairing character and e(q) together with Milgram's formula. Linking the result to the rational model's discriminant-module isometry is also not established here.
- **One lattice character, not two.** The bundled form, the diamond-operator eigenvalues and D₄ now go through [`ZLattice.IsEven.nebentypus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.html#ZLattice.IsEven.nebentypus). The material here does not show whether the parallel `ZLattice.IsEven.thetaCharacter` has been retired or proved equal. If it still exists, it should be retired.
- **Out of scope, deliberately.** The roadmap excludes odd rank, where half-integral weight needs the metaplectic group, and Milgram's formula at indefinite signature.
