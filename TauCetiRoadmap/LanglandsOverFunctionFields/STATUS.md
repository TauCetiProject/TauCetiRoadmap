<!--tauceti-status:v1 {"roadmap":"LanglandsOverFunctionFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Weil topology, density and normality; local Weil maps; Artin isomorphism C_F ≅ W_F^ab; finiteness and unramifiedness of complex L-homomorphisms over W_F","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Satake parameters and weak lifts for a general reductive G over a function field; only GL_n forms over finite adeles exist","state":"partial"},{"id":"Layer 4","remaining":"ℓ-adic parameters of W_F, Frobenius classes, semisimplification, matching; §4.3 exists only for general coefficients","state":"partial"}],"readme_sha":"e30ec37fed54a005e89cfda26ff1bcfc65b8286028791269e8448b8f831b79c7","roadmap":"LanglandsOverFunctionFields","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: LanglandsOverFunctionFields

This file documents the status of the LanglandsOverFunctionFields roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is done. Layer 4 has the change-of-coefficients machinery behind §4.3, in a general form that has not yet been specialised to function fields. Layer 1 has the Weil group as an abstract group with its degree, but not its topology. Layer 3 has `GL_n` versions of Satake parameters and weak lifts but not the general reductive case, and Layer 2 has not begun.

### Named results

- **Admissibility is invariant under base change.** For a target group of finite type and coefficient fields of characteristic zero, an L-homomorphism is admissible exactly when its base change is ([`isAdmissible_baseChange_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LHom/BaseChange.html#TauCeti.Langlands.LHom.isAdmissible_baseChange_iff)), as §4.3 requires.
- **Equivalence is invariant under base change along an isomorphism.** Two L-homomorphisms are conjugate under the points of the target exactly when their base changes are ([`baseChange_mem_orbit_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LHom/BaseChange.html#TauCeti.Langlands.LHom.baseChange_mem_orbit_iff)).
- **Base change does not change ramification.** Along an injective coefficient map, the cocycle of the base change is trivial at an element exactly when the original one is ([`baseChange_cocycle_apply_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LHom/BaseChange.html#TauCeti.Langlands.LHom.baseChange_cocycle_apply_eq_one_iff)). So a transported L-homomorphism is unramified at the same places.
- **Semisimplicity in the L-group is invariant under base change.** Over perfect fields and for `G` of finite type, an element of `G(k) ⋊ W` is semisimple exactly when its base change is ([`isSemisimple_baseChange_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LGroup/BaseChange.html#TauCeti.Langlands.LGroup.isSemisimple_baseChange_iff)). Together with the test for conjugacy after base change, this is the bijection on semisimple Frobenius classes that §4.3 needs.

### Notable definitions and infrastructure

- **The Weil group of a field over a finite field** ([`TauCeti.weilGroup`](https://taucetiproject.org/docs/TauCeti/FieldTheory/WeilGroup.html#TauCeti.weilGroup)) is the abstract group of §1.1. Its degree is normalized by geometric Frobenius, and its kernel is the subgroup fixing the constants ([`mem_ker_degree_iff`](https://taucetiproject.org/docs/TauCeti/FieldTheory/WeilGroup.html#TauCeti.weilGroup.mem_ker_degree_iff)). It has no Weil topology yet.
- **The base change of an L-homomorphism** ([`LHom.baseChange`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LHom/BaseChange.html#TauCeti.Langlands.LHom.baseChange)) moves `(f, a)` to a larger coefficient ring, provided the new cocycle is continuous. That holds for every locally constant cocycle, even along a discontinuous map. This is how `ι⁻¹ρ` will be formed once §1.4 shows complex cocycles over `W_F` are locally constant.
- **Transport along a discontinuous isomorphism** ([`continuousMonoidHomCongrRightOfIsOpenKer`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/OpenKerHom/Basic.html#MulEquiv.continuousMonoidHomCongrRightOfIsOpenKer)) identifies continuous homomorphisms into two isomorphic groups when all of them have open kernel. This is the form of the last item of §4.3, the bijection between `ℓ`-adic and complex characters.

### Roadmap coverage

- **Layer 1 is partial.** The abstract Weil group and its degree map are in place. Still missing are the Weil topology, density and normality in `Γ_F`, the local Weil maps of §1.2, and the Artin isomorphism of §1.3; the [idele class group of a function field](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Idele/Basic.html#TauCeti.IdeleClassGroup) that §1.3 starts from does exist. Also missing are the finiteness and almost-everywhere unramifiedness of complex L-homomorphisms over `W_F` in §1.4.
- **Layer 2 is untouched.** Nothing yet gives automorphic forms on `G(𝔸)` over a function field; the existing adelic points are over number fields.
- **Layer 3 is partial only in a weak sense.** For `GL_n` over a finite adele ring, the library has [Satake parameters at a place](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/SatakeParameter/FiniteAdeleRing.html#Representation.HasSatakeParameterAt) and [weak lifts](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/LHom/WeakLift.html#TauCeti.Langlands.LHom.IsWeakLift), with identity, composition and conjugation invariance. It is not established here that these specialise to function fields as the roadmap requires. The contragredient-normalized `c_v(π)` for a general reductive group with a reductive model, and §3.2, are absent.
- **Layer 4 is partial.** Only §4.3's machinery exists, for general coefficients. There are no `ℓ`-adic parameters of `W_F`, Frobenius classes, semisimplification, matching, composition with L-homomorphisms or excursion comparison.

## The frontier

- **The Weil topology on `W_F` (§1.1).** This is the group topology in which `Γ_F^geom` is open, together with the exact sequence, local profiniteness, density and normality. Every continuity statement in Layers 1 and 4 waits on it.
- **Local constancy of complex L-homomorphisms over `W_F` (§1.4).** What remains is to show that the cocycle is trivial on an open subgroup of `Γ_F^geom` and that ρ is unramified at almost all places. Combined with the base change results above, this would give the second item of §4.3 almost at once.
- **§4.3 for `ι : ℚ̄_ℓ ≅ ℂ`.** The general results need to be specialised to `W_F` and to an isomorphism `ℚ̄_ℓ ≅ ℂ`, including the character bijection, which needs the local constancy of `ℓ`-adic characters from §4.1.
- **Local Weil maps and the Artin isomorphism (§§1.2–1.3).** This needs the local Weil maps `ι_v` and `C_F ≅ W_F^ab`, building on the existing idele class group.
- **Automorphic forms over function fields (Layer 2).** This is blocked on adelic points of reductive groups over a function field, which the roadmap takes from FunctionFieldArithmetic.
