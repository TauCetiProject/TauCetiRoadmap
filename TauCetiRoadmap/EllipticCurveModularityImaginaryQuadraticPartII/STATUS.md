<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91","ts":"2026-12-23T19:49:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Theorem 2.1, the auxiliary curve A_t modular over K when ζ₅ ∉ K, then Theorems 2.2–2.5","state":"untouched"},{"id":"Layer 3","remaining":"§3.3 protection on G_{F_v}; §3.4 reduction to the tame quotient, equivalences (i)–(iii), R ≅ O⟦x₁,x₂,x₃⟧; §3.5 tangent line","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"e721a7d9a7e081cfcdb9d8a4f40724172f3103a0dab3932ce8037a1c42a4382c","roadmap":"EllipticCurveModularityImaginaryQuadraticPartII","to_sha":"4cd3b42a25e85719b5cd4cc31e3d3e82a40dfc91"}-->
# Status: EllipticCurveModularityImaginaryQuadraticPartII

This file documents the status of the EllipticCurveModularityImaginaryQuadraticPartII roadmap up until `4cd3b42` (2026-12-23T19:49:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Layer 3 is partial: §§3.1–3.2 are proved, and the deformation problem of §3.4 exists in the language of the tame presentation. §3.3 is only partly there and §3.5 has not begun. Layers 2 and 4–8 are untouched, so neither main theorem has begun.

### Named results

- **Cyclotomic extensions of CM fields are CM** — if `K` is CM and `L/K` is cyclotomic, then `L` is CM. With its companion for totally complex subfields, this is Theorem 1.1 ([`NumberField.IsCMField.of_isCyclotomicExtension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/Extension.html#NumberField.IsCMField.of_isCyclotomicExtension)).
- **Descent of the residual hypotheses** — decomposed genericity and absolute irreducibility both pass down a finite extension. This is Theorem 1.2, stated for Galois groups of finite extensions rather than for a continuous `r̄` on `G_K` ([`MonoidHom.IsDecomposedGenericPrime.of_comp_restrictScalarsHom`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Genericity/Restriction.html#MonoidHom.IsDecomposedGenericPrime.of_comp_restrictScalarsHom), [`Representation.IsAbsolutelyIrreducible.of_comp_fixingSubgroup_restrictScalars_adjoin`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/Irreducibility/Restriction.html#Representation.IsAbsolutelyIrreducible.of_comp_fixingSubgroup_restrictScalars_adjoin)).
- **No invariants in the trace-zero adjoint of `SL₂`** — `H⁰(SL(2, A), ad⁰) = 0` whenever `2` is a non-zero-divisor of `A`. This covers `𝔽₅` and is §3.1, with the centre acting trivially ([`TauCeti.subsingleton_H0_adZeroRepresentation_toGL`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/OfGL/SpecialLinear.html#TauCeti.subsingleton_H0_adZeroRepresentation_toGL)).
- **The exceptional class of `SL₂(𝔽₅)` is seen by a unipotent subgroup** — restriction to any subgroup of order five is a bijection on `H¹` of `ad⁰`, over any commutative `𝔽₅`-algebra. This is §3.2, the input that Layer 4.1 needs ([`TauCeti.SLTwoZModFive.map_subtype_bijective_of_natCard_eq_five`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupCohomology/SpecialLinearGroup/Five.html#TauCeti.SLTwoZModFive.map_subtype_bijective_of_natCard_eq_five)).
- **Three free coordinates for unipotently ramified lifts** — for a residual representation of the tame Iwasawa group in normal form, the lifts with `(ρ(τ) − 1)² = 0` and determinant `χ` correspond to triples in the maximal ideal, naturally in `A`. They satisfy `q (tr ρ(σ))² = (1 + q)² χ(σ)`. This is the computational core of §3.4 ([`TauCeti.Deformation.unipotentInertiaEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/UnipotentInertia.html#TauCeti.Deformation.unipotentInertiaEquiv)).

### Notable definitions and infrastructure

- **The unipotent-inertia deformation problem** — the lifts satisfying it form a deformation problem on the Iwasawa group `⟨σ, τ | στσ⁻¹ = τ^q⟩`, and that problem is unobstructed along surjections. Layers 4–5 impose it at protected places ([`TauCeti.Deformation.unipotentInertiaProblem`](https://taucetiproject.org/docs/TauCeti/NumberTheory/GaloisRepresentation/UnipotentInertia.html#TauCeti.Deformation.unipotentInertiaProblem)).
- **Power series as a corepresenting object** — `Λ⟦X_i⟧` in finitely many variables is a complete local `Λ`-algebra that corepresents families of elements of `𝔪_A`. With the three coordinates above, this is what identifies the framed ring with `O⟦x₁, x₂, x₃⟧` ([`TauCeti.Deformation.mvPowerSeriesCorepresentableBy`](https://taucetiproject.org/docs/TauCeti/RingTheory/Deformation/PowerSeries.html#TauCeti.Deformation.mvPowerSeriesCorepresentableBy)).

### Roadmap coverage

Layer 1 is done.

Layer 3 is partial:

- §§3.1 and 3.2 are done.
- §3.3: only the Frobenius normal form is there, given `ρ̄(τ) = U`. There is no definition of a protected `ρ̄` on `G_{F_v}`. Nothing shows that its inertia factors through the tame quotient with `ρ̄(τ) = U` in some basis, and nothing proves stability under restriction, twist and duality.
- §3.4: the problem, its coordinates, unobstructedness and the trace relation are there. Not found:
  - the reduction from `G_{F_v}`;
  - the equivalence with characteristic polynomial `(X − 1)²` and with minimal ramification;
  - the explicit identification with `O⟦x₁, x₂, x₃⟧`.
- §3.5: nothing found.

Layers 2 and 4–8 are untouched. A search of the tree index found nothing for any of these:

- Theorem 2.1 or the CM-field switch;
- exceptional classes ramifying at protected places, or Taylor–Wiles primes;
- protected patching or the lifting theorem at five;
- the `I₃` degeneration or protected auxiliary curves;
- the headline.

A general lemma that inertia acts unipotently on the Tate module of a Tate curve exists, a supplier for §7.3 rather than §7.3 itself.

## The frontier

- **Finish §3.4** — compose the three-coordinate bijection with the corepresentability of `Λ⟦X_i⟧` to state `R^{□,ψ,uni} ≅ O⟦x₁, x₂, x₃⟧`. Prove that the condition is equivalent to characteristic polynomial `(X − 1)²` on inertia and to minimal ramification (LocalGaloisDeformationRings §2.3). Transport the result from the Iwasawa group to `G_{F_v}`.
- **§3.3, protected residual data on `G_{F_v}`** — define protection and show that residual inertia factors through the coefficient-`p` tame quotient with `ρ̄(τ) = U`. It needs LocalGaloisDeformationRings §2.6.
- **§3.5, the tangent line and its dual** — prove `L_v = H¹_ur(F_v, ad⁰ρ̄)`, compute its annihilator under local Tate duality, and prove self-annihilation when `μ_p ⊂ F_v`. It needs §3.4's tangent dimension and the trace form of ArithmeticGaloisRepresentations §7.2.
- **§4.1, exceptional classes ramify at protected places** — both finite-group inputs (§§3.1–3.2) are now in place. It still needs §3.3 for the protected place and §3.5 for the dual condition.
- **Theorem 2.1, the auxiliary curve made modular over `K`** — independent of Layer 3. It needs the parent roadmap's §§4.2, 5.3, 7.4 and 0.3 and PotentialAutomorphyInfrastructure §2.3.
