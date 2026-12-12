<!--tauceti-status:v1 {"roadmap":"LieHighestWeightPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Int(L) = Ad(G(K)), inner invariance of modules (§0.2), and conjugacy of triples from their neutral elements (§0.3)","state":"partial"},{"id":"Layer 1","remaining":"restriction along a triple beyond the Cartan action (§1.1), Int(L)-invariance of dimensions, and §1.4 exactness, tensor and dual laws","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"61f824c4323979aad3e8ee3f67f446b956e0969f55a695050c9e7757e610fcbd","roadmap":"LieHighestWeightPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: LieHighestWeightPartII

This file documents the status of the LieHighestWeightPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The single-module part of the theory is in place: zero-inclusive triples (§0.1), the weight filtration (§1.2), and the theorem that filtration dimensions recover the restricted `sl₂`-module (§1.3). Restriction along a triple (§1.1) has only begun. The exactness and tensor laws (§1.4) and inner conjugacy (§§0.2–0.3) are open, so Layers 0 and 1 are partial. Nothing has landed for Layers 2–5.

### Named results

- **The recovery theorem for one module.** Over an algebraically closed field of characteristic zero, two zero-inclusive triples acting on finite-dimensional modules have weight filtrations of equal dimension in every degree exactly when the restricted `sl₂`-modules are isomorphic ([`finrank_weightFiltration_eq_iff_exists_intertwiner`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Intertwiner.html#TauCeti.IsSl2TripleOrZero.finrank_weightFiltration_eq_iff_exists_intertwiner)).
- **`sl₂`-modules are classified by their `h`-eigenspaces.** Two finite-dimensional `sl₂`-modules over an algebraically closed field of characteristic zero are isomorphic exactly when the eigenspaces of `h` have the same dimension at every scalar ([`nonempty_lieModuleEquiv_iff_finrank_eigenspace_eq_slFinTwo`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/Character.html#TauCeti.nonempty_lieModuleEquiv_iff_finrank_eigenspace_eq_slFinTwo)).
- **Triples are homomorphisms out of `sl₂`.** Zero-inclusive triples in `L` correspond exactly to Lie algebra homomorphisms `sl(2, K) → L`, and the zero triple gives the zero map ([`sl2TripleOrZeroEquivLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.sl2TripleOrZeroEquivLieHom)).
- **The zero-inclusive dichotomy.** Without 2-torsion, a zero-inclusive triple is either `(0, 0, 0)` or an ordinary `sl₂`-triple ([`isSl2TripleOrZero_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.isSl2TripleOrZero_iff)).
- **The lowering element is determined.** In a Noetherian torsion-free Lie algebra in characteristic zero, two zero-inclusive triples with the same `h` and `e` have the same `f`. This is the final step of the planned conjugacy proof of §0.3 ([`f_eq_of_isSl2TripleOrZero`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/EigenspaceMap.html#TauCeti.IsSl2TripleOrZero.f_eq_of_isSl2TripleOrZero)).

### Notable definitions and infrastructure

- **Zero-inclusive triples** ([`IsSl2TripleOrZero`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.IsSl2TripleOrZero)) are what every statement in the roadmap quantifies over. The eigenspace-mapping facts needed for conjugacy also hold for the zero triple.
- **The weight filtration** ([`weightFiltration`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/WeightFiltration.html#TauCeti.weightFiltration)) follows Ciubotaru–Harris Definition 2.2. It is increasing and bounded, `e` and `f` shift it by `±2`, and Lie module maps respect it. Equal dimensions in every degree [are the same as equal eigenspace dimensions at every integer](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/WeightFiltration.html#TauCeti.finrank_weightFiltration_eq_iff_finrank_eigenspace_eq), which is how cumulative and graded data are converted into each other.
- **The homomorphism of a triple** ([`IsSl2TripleOrZero.toLieHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.IsSl2TripleOrZero.toLieHom)) is natural under Lie homomorphisms, and `Int(L)` acts on triples. Pulling a module back along this homomorphism [makes the Cartan element act by `h`](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Sl2/TripleOrZero/Basic.html#TauCeti.IsSl2TripleOrZero.toEnd_compLieHom_singleSubSingle), which is the first piece of §1.1.

### Roadmap coverage

**Layer 0** is partial. §0.1 is done, but §0.3 has only its local eigenspace inputs. The identification `Int(L) = Ad(G(K))`, inner invariance of modules, and the conjugacy theorem itself have not landed. **Layer 1** is partial. §1.2 is done except for invariance of dimensions under `Int(L)` and packaging as a `FilteredObject`, which is not established here. §1.3's main theorem is proved in both directions. It is unclear whether the explicit count `m_n = d_n − d_(n+2)` of `V(n)` summands is stated. §1.1 has only the action of the Cartan element on the restriction, and §1.4 is untouched. **Layers 2–5** (classical types, exceptional types, semisimple recognition, weight patterns) are untouched.

## The frontier

- **Restriction along a triple (§1.1).** Show that module maps restrict to `sl₂`-module maps, that restriction along the standard triple of `sl₂` is the identity, and that the zero triple restricts to `dim M` trivial summands.
- **Exactness, tensor products and duals (§1.4).** Prove that module maps are strict and that short exact sequences stay exact on each step. Also prove `W_i(M ⊗ N) = Σ_(a+b=i) W_a M ⊗ W_b N` and that `W_i(M*)` is the annihilator of `W_(−i−1)(M)`.
- **Inner invariance of modules (§0.2).** Show that twisting a finite-dimensional module by an element of `Int(L)` gives an isomorphic module, so conjugate triples have equal filtration dimensions. This needs only the existing `expAd` intertwining identity. The identification of `Int(L)` with `Ad(G(K))` also waits on ReductiveGroups Layers 2, 5P, 6 and 7.
- **Conjugacy from the neutral element (§0.3).** The eigenspace inputs and the uniqueness of `f` are done. The argument still needs §0.2, the split adjoint group from ReductiveGroups §§9A–9B, and the split Serre presentation of LieHighestWeight Layer 7.
- **Weight half-integrality (§§5.1–5.2).** Layer 5 is independent of Layers 1–4, and its Lie-algebra statement needs no algebraic groups, so work on it can start in parallel. The weight-pattern recognition of §§5.3–5.5 rests on ReductiveGroupsPartIII.
