<!--tauceti-status:v1 {"roadmap":"LieHighestWeightPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Int(L) = Ad(G(K)), inner invariance of modules, and conjugacy of triples from their neutral elements (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"restriction along a triple (§1.1), the converse of §1.3 (equal dimensions give an intertwiner), and §1.4 exactness, tensor and dual laws","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"ef2015bc569851cd510a2750105a4651297d7958aadca92eae3bdb6de7dbd6a2","roadmap":"LieHighestWeightPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: LieHighestWeightPartII

This file documents the status of the LieHighestWeightPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two foundations are built. The theory of zero-inclusive triples (§0.1) is in place, and so is the weight filtration with its `SL(2)`-type properties (§1.2), so Layers 0 and 1 are partial. Inner conjugacy (§§0.2–0.3), the recovery of the restricted `sl₂`-module (§1.3), restriction along a triple (§1.1) and the exactness and tensor laws (§1.4) are still open. Nothing has landed for Layers 2–5.

### Named results

- **Triples are homomorphisms out of `sl₂`.** Zero-inclusive triples in `L` are in bijection with Lie algebra homomorphisms `sl(2, K) → L`, with the zero triple giving the zero map ([`sl2TripleOrZeroEquivLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.sl2TripleOrZeroEquivLieHom)).
- **The zero-inclusive dichotomy.** Without 2-torsion, a zero-inclusive triple is either `(0, 0, 0)` or an ordinary `sl₂`-triple ([`isSl2TripleOrZero_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.isSl2TripleOrZero_iff)).
- **The lowering element is determined.** In a Noetherian torsion-free Lie algebra in characteristic zero, two zero-inclusive triples with the same `h` and `e` have the same `f`. This is the last step of the planned conjugacy proof of §0.3 ([`f_eq_of_isSl2TripleOrZero`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/EigenspaceMap.html#TauCeti.IsSl2TripleOrZero.f_eq_of_isSl2TripleOrZero)).
- **Intertwiners preserve filtration dimensions.** A linear isomorphism intertwining `h` with `h'` has equal filtration dimensions on both sides in every degree. This is the easy direction of the recovery theorem of §1.3 ([`finrank_weightFiltration_eq_of_intertwine`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/WeightFiltration.html#TauCeti.finrank_weightFiltration_eq_of_intertwine)).

### Notable definitions and infrastructure

- **Zero-inclusive triples** ([`IsSl2TripleOrZero`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.IsSl2TripleOrZero)) are the objects every statement in the roadmap quantifies over. The existing eigenspace-mapping lemmas have been carried over to them: `e` maps `M_j` onto `M_(j+2)` for `j ≥ −1` and injectively for `j ≤ −1`, and `ad e` maps `L_0` onto `L_2`.
- **The weight filtration** ([`weightFiltration`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/WeightFiltration.html#TauCeti.weightFiltration)) is Ciubotaru–Harris Definition 2.2: its `i`-th step is the sum of the eigenspaces of `h` at the integers `j ≤ i`. On a finite-dimensional module it is increasing, bounded, shifted by `±2` under `e` and `f`, and acted on by `h` as `i` on the `i`-th quotient. It respects Lie module maps, and each step grows by the multiplicity of the weight `i` ([`finrank_weightFiltration_sub_one_add_finrank_eigenspace`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/WeightFiltration.html#TauCeti.finrank_weightFiltration_sub_one_add_finrank_eigenspace)).
- **The homomorphism of a triple** ([`IsSl2TripleOrZero.toLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.IsSl2TripleOrZero.toLieHom)) is natural under Lie homomorphisms, and `Int(L)` acts on triples ([`smul_of_mem_intLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/AdjointAction/InnerAutomorphismGroup.html#TauCeti.IsSl2TripleOrZero.smul_of_mem_intLieAlgebra)). Restriction along a triple (§1.1) will need both.

### Roadmap coverage

**Layer 0** is partial. The content of §0.1 is done: the dichotomy, stability under homomorphisms and under `(−h, f, e)`, and the homomorphism that vanishes only for the zero triple. For §0.3 only the local eigenspace inputs are done. The identification of `Int(L)` with `Ad(G(K))`, inner invariance of modules, and the conjugacy theorem itself have not landed. **Layer 1** is partial. §1.2 is done except for the invariance of dimensions under `Int(L)` and any packaging as a `FilteredObject`, which is not established here. §1.3 has the jump formula and the intertwiner-to-dimensions direction but not the converse. §1.1 and §1.4 are untouched. **Layers 2, 3, 4 and 5** (classical types, exceptional types, semisimple recognition, weight patterns) are untouched.

## The frontier

- **Recovery of the restricted `sl₂`-module (§1.3).** Prove that equal filtration dimensions give a linear isomorphism intertwining `h`, `e` and `f`, and that `m_n = d_n − d_(n+2)` counts actual summands. The README's route uses decompositions already in Tau Ceti.
- **Restriction along a triple (§1.1).** Define the pullback of a module along the homomorphism of a triple. Show that module maps restrict, and that the zero triple restricts to `dim M` trivial summands.
- **Exactness, tensor products and duals (§1.4).** Prove strictness of module maps, exactness on each step, the formula `W_i(M ⊗ N) = Σ_(a+b=i) W_a M ⊗ W_b N`, and the description of `W_i(M*)` as the annihilator of `W_(−i−1)(M)`.
- **Inner invariance of modules (§0.2).** Show that twisting a finite-dimensional module by an element of `Int(L)` gives an isomorphic module, and hence that conjugate triples have equal filtration dimensions. This uses only the existing `expAd` intertwining identity. The identification of `Int(L)` with `Ad(G(K))` additionally waits on ReductiveGroups Layers 2, 5P, 6 and 7.
- **Weight half-integrality (§§5.1–5.2).** Layer 5 is independent of Layers 1–4, and its Lie-algebra statement needs no algebraic groups, so it can start in parallel. The weight-pattern recognition of §§5.3–5.5 rests on ReductiveGroupsPartIII.
