<!--tauceti-status:v1 {"roadmap":"HigherLocalClassFieldTheoryFoundations","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20","ts":"2026-12-29T21:58:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the chain K_i API; standard fields K((X)) and K{{t}}; local parameters; classification; finite extensions; purely unramified extensions","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"}],"readme_sha":"6782ab062ae70ec44ee88d171ca1c26d38b8ddbd380787bf6c98ca392cbd9c8a","roadmap":"HigherLocalClassFieldTheoryFoundations","to_sha":"e2c8ac2987a2e87e2003d6742532d36824f7ad20"}-->
# Status: HigherLocalClassFieldTheoryFoundations

This file documents the status of the HigherLocalClassFieldTheoryFoundations roadmap up until `e2c8ac2` (2026-12-29T21:58:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The definition of higher local fields (§0.1) is in place, with the headline uniqueness of the residue field's valuative relation and the identification of dimension one with the nonarchimedean local fields. The rest of Layer 0 has not begun, and neither have Layer 1 (the degree map) or Layer 2 (Bloch–Kato's graded quotients).

### Named results

- **Uniqueness of the residue valuative relation** — the residue field of an `(n + 1)`-dimensional local field has exactly one valuative relation making it `n`-dimensional, so the chain `F = K_n, …, K_0` is determined by `F` ([`IsHigherLocalField.existsUnique_residue_valuativeRel`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField.existsUnique_residue_valuativeRel)).
- **One valuative relation per field** — a field is a higher local field for at most one valuative relation, whatever the dimensions, and ring isomorphisms between higher local fields respect the valuations ([`IsHigherLocalField.valuativeRel_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField.valuativeRel_eq), [`IsHigherLocalField.map_vle_map_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField.map_vle_map_iff)).
- **Invariance of the dimension** — isomorphic higher local fields have the same dimension ([`IsHigherLocalField.eq_of_ringEquiv`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField.eq_of_ringEquiv)).
- **Dimension one is the classical case** — one-dimensional local fields are the nonarchimedean local fields, a complete discretely valued field having finite residue field exactly when it is locally compact ([`isHigherLocalField_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.isHigherLocalField_one_iff)).

### Notable definitions and infrastructure

- **Higher local fields** — [`IsHigherLocalField`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField) is the recursive predicate on a field with a valuative relation that every later section of this roadmap, and both consuming class field theories, are stated against; it comes with [transport along valuation-preserving isomorphisms](https://taucetiproject.org/docs/TauCeti/NumberTheory/HigherLocalField/Basic.html#TauCeti.IsHigherLocalField.of_ringEquiv).
- **Valuative relations under isomorphism** — a finite field has [only the trivial valuative relation](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuativeRel/Finite.html#ValuativeRel.eq_trivialRel_of_finite), an isomorphism from a henselian rank-one valued field onto a discretely valued one [respects the valuations](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuativeRel/Henselian.html#RingEquiv.map_vle_map_iff_of_henselianRing), and valuation-preserving isomorphisms induce [isomorphisms of residue fields](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuativeRel/RingEquiv.html#RingEquiv.residueFieldEquivOfVleIff). These are what make the chain of residue fields well defined.

### Roadmap coverage

Layer 0 is partial: §0.1 has the definition, the uniqueness theorem, the dimension-one comparison and transport of structure, but not the API for the chain `K_i` itself (the last field `K_0` with `q = |K_0|`, and the index `m`); §§0.2–0.6 (`LaurentField` and `K{{t}}`, local parameters and the rank-`n` valuation, Zhukov's classification, finite extensions with `[L : F] = f ∏ e_i`, and `Gal(F^pur/F) ≅ Ẑ`) have nothing in the tree index. Layers 1 and 2 are untouched: searches for the degree map along the chain, the filtration `U^m k_q(K)`, the symbol maps `ρ_m` and the nonvanishing of `k_{n+1}(F)` found nothing.

## The frontier

- **The chain of residue fields** — package `K_i` with its now-unique valuative relations, the finite last field `K_0` and the index `m`; the Suggested signatures and the degree map of Layer 1 both need this data, which the predicate does not carry.
- **Standard fields (§0.2)** — `LaurentField K` as a topology-free synonym of `K⸨X⸩` with `isHigherLocalField_laurentField`, then `K{{t}}` with its residue field `𝓀[K]((t̄))`; this supplies the examples `𝔽_q((t₁))((t₂))` and `ℚ_p{{t}}`.
- **Finite extensions (§0.5)** — `exists_valuativeRel_isHigherLocalField_of_finiteDimensional`, by prolonging the valuation through the chain, and the degree formula `[L : F] = f ∏ e_i`.
- **Local parameters and the rank-`n` valuation (§0.3)** — existence of parameters, the valuation `Fˣ → ℤⁿ`, the Teichmüller set and the decomposition of `Fˣ`; prerequisite for the classification and for `v_F{t_1, …, t_n} = 1`.
- **Nonvanishing of `k_{n+1}(F)` (§2.2)** — the independent Layer 2 headline, already stated in Suggested; its route needs the Hochschild–Serre spectral sequence, the norm residue isomorphism and `Gal(F_ur/F) ≅ G_k` from the supplier roadmaps, as well as the depth-zero case of §2.1.
