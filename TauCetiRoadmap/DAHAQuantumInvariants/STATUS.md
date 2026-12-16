<!--tauceti-status:v1 {"roadmap":"DAHAQuantumInvariants","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"spherical corner eHₙe, DAHA automorphisms τ± and their B₃ action, stabilizer fixing P_λ, evaluation JD and the integral J form","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"63fc2ec78c837fa45b2bbb038a72bd88c6648c9dcf398335f1fc48f23d03aa5d","roadmap":"DAHAQuantumInvariants","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: DAHAQuantumInvariants

This file documents the status of the DAHAQuantumInvariants roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first piece of Layer 1 has landed: the slope arithmetic, which describes how matrix completions of a primitive slope and their braid lifts are ambiguous. None of the DAHA-side constructions exist yet (the spherical corner, the slope automorphisms, the evaluation). Layers 2 and 3 have not begun.

### Named results

- **The braid lift of SL₂(ℤ)** — the modular representation of the three-strand braid group is [surjective](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.modularHom_surjective), and its [kernel](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.ker_modularHom) is the even powers of the full twist. So slope operators can be built from a B₃-action without assuming an honest SL₂(ℤ)-action, as the README requires.
- **The slope stabilizer** — two determinant-one completions of the same column differ by a [power of the corresponding shear](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.modularHom_col_eq_iff_exists_zpow). Two braid lifts differ by a power of the corresponding crossing times an even power of the full twist ([lifted form](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.modularHom_col_eq_iff)).
- **The completion-independence criterion** — in any B₃-action, the translates indexed by a column are [well defined](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.smul_eq_of_modularHom_col_eq_iff) exactly when the point is fixed by the shear lift and the kernel generator.

### Notable definitions and infrastructure

- **The three-strand half twist** — the [half twist](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Braid/HalfTwist.html#TauCeti.BraidGroup.halfTwistThree) acts as the quarter-turn [[0,1],[−1,0]]. It turns a [first-column lift into a second-column lift](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#TauCeti.BraidGroup.modularHom_mul_halfTwistThree_col_one) with no sign change, which matches the README's conversion between Cherednik's convention and that of Gorsky–Neguț and Samuelson at the matrix and braid level. Every primitive column, in [either position](https://taucetiproject.org/docs/TauCeti/KnotTheory/Burau/Reduced/Modular.html#IsCoprime.exists_modularHom_col), has a braid lift.
- **The supplied DAHA presentation** — the cyclic GL presentation of the [double affine Hecke algebra](https://taucetiproject.org/docs/TauCeti/Algebra/DoubleAffineHeckeAlgebra/Basic.html#TauCeti.DoubleAffineHeckeAlgebra) and its universal property belong to the supplier roadmap, as do Cherednik's commuting Y elements. This is the algebra on which the slope automorphisms are still to be built.

### Roadmap coverage

Layer 1 is partial. §1.1 has the stabilizer description and the abstract lift and independence argument. It does not have the following: the spherical idempotent e and the corner eHₙe; the elementary DAHA automorphisms τ± and their braid relations on the presentation; the fact that a slope stabilizer fixes P_λ; and the source-convention translations. A search of the tree index found none of these. §1.2 is untouched: no evaluation JD_(r,s), integral Macdonald form J_λ or polynomiality result was found. Layer 2 is untouched. The index holds no torus HOMFLY skein, elliptic Hall presentation, stable evaluation vector, colored RT torus formula or cabling operator for this roadmap. Layer 3 is also untouched: it has no Hilbert scheme of points in ℂ², no equivariant K-theory of it and no tableau formula.

## The frontier

- **The spherical corner** — define e = W_N(t)⁻¹Σ T_w on the supplied presentation, and prove e² = e and T_i e = e T_i = t e. Then define eHₙe. The type-A Hecke library already has [full-sum idempotents](https://taucetiproject.org/docs/TauCeti/Algebra/TypeAHeckeAlgebra/Symmetrizer/Basic.html#TauCeti.TypeAHeckeAlgebra.isIdempotentElem_smul_parabolicEigenSum_univ) that could be adapted.
- **The slope automorphisms τ±** — build them and their inverses on the cyclic presentation, and check the braid relation and the action of the kernel generator. Together with the criterion above, this would give completion independence. Whether the kernel acts trivially on the corner or only by an inner automorphism on the full algebra is still open.
- **Slope stabilizers fix symmetric colors** — the stabilizing shear lift should fix the relevant X- or Y-polynomial P_λ. This needs the stable Macdonald P basis from the supplier roadmap, which the tree index does not yet hold.
- **The integral Macdonald form** — prove that J_λ = h_λP_λ has coefficients in ℤ[q,t] by Knop's route. This also waits on the P basis.
- **The colored RT torus formula** — Lin–Zheng's closed sum for the reduced zero-framed invariant of T(r,s). It is independent of the DAHA side, but it needs the generic quantum Schur–Weyl and cabling-projection bridge that §2.3 assigns to this roadmap.
