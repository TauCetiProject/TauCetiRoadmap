<!--tauceti-status:v1 {"roadmap":"WhiteheadTorsionAndSCobordism","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the involution on Wh, filtered colimits, and Bass–Heller–Swan with Wh(T) = 0 for torsion-free abelian T (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9d5194d6548cd5e73da43735b7a84c855557932455ad1175c7f4c41250b42ad6","roadmap":"WhiteheadTorsionAndSCobordism","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: WhiteheadTorsionAndSCobordism

This file documents the status of the WhiteheadTorsionAndSCobordism roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has its foundations. The Whitehead group is defined, and `Wh(1) = 0` and the infinitude of `Wh(ℤ/5)` are proved. The torsion-free abelian case (Bass–Heller–Swan), the involution and filtered colimits remain open. Nothing has landed for Layer 0 or for Layers 2–5, the torsion of chain complexes and CW complexes, Chapman's invariance and the s-cobordism theorem.

### Named results

- **The Whitehead group of the cyclic group of order five is infinite**: the unit `t + t⁴ − 1` of `ℤ[ℤ/5]` has a class of infinite order, Milnor's Example 6.6 ([`WhiteheadGroup.instInfiniteZModFive`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/NormDet.html#TauCeti.WhiteheadGroup.instInfiniteZModFive), [`not_isOfFinOrder_mk_zmodFiveUnit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/NormDet.html#TauCeti.WhiteheadGroup.not_isOfFinOrder_mk_zmodFiveUnit)).
- **The Whitehead group of the trivial group vanishes**: every class of `K₁(ℤ) = {±1}` is a trivial unit ([`WhiteheadGroup.instSubsingleton`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/Basic.html#TauCeti.WhiteheadGroup.instSubsingleton)).
- **Inner automorphisms act trivially on the Whitehead group**: this makes `Wh(π₁ X)` independent of the base point ([`WhiteheadGroup.map_conj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/Basic.html#TauCeti.WhiteheadGroup.map_conj)). It rests on the fact that conjugate ring maps induce the same map on `K₁` ([`AlgebraicK1.map_eq_map_of_eq_conj`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/AlgebraicK1.html#TauCeti.AlgebraicK1.map_eq_map_of_eq_conj)).

### Notable definitions and infrastructure

- **The Whitehead group** `Wh(G) = K₁(ℤ[G]) / {[±g]}` ([`TauCeti.WhiteheadGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/Basic.html#TauCeti.WhiteheadGroup)). It comes with its universal property, its functoriality in the group, and the description of the kernel of `K₁(ℤ[G]) → Wh(G)` as the trivial-unit subgroup. Every later layer takes its torsions in this group.
- **The absolute determinant at a unitary character**, a homomorphism `Wh(G) → ℝˣ` that is natural in `G` ([`WhiteheadGroup.normDet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/WhiteheadGroup/NormDet.html#TauCeti.WhiteheadGroup.normDet)). Any element where it differs from 1 has infinite order, so this gives a general way to detect nontrivial Whitehead groups beyond `ℤ/5`.

### Roadmap coverage

Layer 1 is partial. §1.2 and §1.4 are done. Most of §1.1 is done: the trivial-unit subgroup, the quotient, functoriality and the triviality of inner automorphisms. Two parts of §1.1 are still missing. The first is the involution of `Wh(π)` attached to an orientation character; a transpose map on `K₁` exists, [`AlgebraicK1.transposeOp`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Opposite.html#TauCeti.AlgebraicK1.transposeOp), but it has not been carried to `Wh`. The second is the statement that `Wh` commutes with filtered colimits. §1.3 (Bass–Heller–Swan and `Wh(T) = 0` for torsion-free abelian `T`) is not begun. I searched the index for the declarations that would realise the other layers: Hilbert cube manifolds, cell-like maps, ring-valued torsion of based complexes, Whitehead torsion of CW pairs, simple homotopy equivalence, h-cobordisms, the equivariant handle complex and the Whitney trick. Nothing turned up, so Layers 0, 2, 3, 4 and 5 are untouched. The only cell-like declarations in the index are cell-like stratifications, which are a different notion. The field-valued Reidemeister torsion that §2.3 compares against already exists.

## The frontier

- **The involution on `Wh(π)`**: what remains is to twist `ℤ[π]` by an orientation character and push the existing transpose on `K₁` down to `Wh`, checking that it preserves trivial units. Duality in §§3.2 and 5.5 needs it.
- **Filtered colimits**: `K₁` of a filtered colimit of rings is already known to be reached from a stage ([`IsColimit.exists_algebraicK1_lift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Stable/FilteredColimits.html#CategoryTheory.Limits.IsColimit.exists_algebraicK1_lift)). The index shows only this surjectivity half for `K₁`. Injectivity, and the colimit statement for `Wh` itself, are not there.
- **Torsion of a based acyclic complex over a ring** (§2.1): there is no K₁-valued torsion yet. Defining `τ(C) = [(d + δ)_odd]` and proving that it is independent of the contraction is the gateway to Layers 2 and 3.
- **`Wh(ℤⁿ) = 0`** (§1.3): this needs the Bass–Heller–Swan vanishing of `NK₁` for regular rings, together with the GeneralAlgebraicKTheory inputs the README names. Until then the s-cobordism corollary for free abelian fundamental groups has nothing to stand on.
- **Layer 0** (cell-like maps, the Hilbert cube): this depends on the HilbertCube and CellLike roadmaps and on metric ANRs, and none of it is in the index yet.
