<!--tauceti-status:v1 {"roadmap":"BreuilKisinModules","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"tensor/dual/twist compatibilities of T, finite E-height and 𝔐(T); all of 1.2–1.4 (needs semistable representations)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"A^(2), A^(2)_st, Liu's R̂ and the strict log prismatic site of 𝒪_K","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"932fd944f48119142eb84fa8e00bfcb1f8c35c9a8025278622b3619a95cf04b3","roadmap":"BreuilKisinModules","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: BreuilKisinModules

This file documents the status of the BreuilKisinModules roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 has begun. That opening is the étale realisation of F-crystals and Breuil–Kisin modules, with its rank, its exactness and an abstract Galois action. None of the headline theorems can yet be stated: there are no semistable lattices, no finite `E`-height and no `𝔐(T)`. Layers 2 to 7 have not begun.

### Named results

- **The étale realisation of an F-crystal** — `T(M) = (W(k) ⊗_A M)^{φ = 1}` is a free `ℤ_p`-module with `W(k) ⊗_{ℤ_p} T(M) ≅ W(k) ⊗_A M`. For free `M` its rank is the rank of `M` ([`finrank_etaleRealization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/Basic.html#TauCeti.Prismatic.FCrystal.OverPrism.finrank_etaleRealization), [`etaleRealizationComparison`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/Basic.html#TauCeti.Prismatic.FCrystal.OverPrism.etaleRealizationComparison)).
- **Exactness of the étale realisation** — `T` carries short exact sequences of F-crystals to short exact sequences, as 1.1 asks ([`exact_etaleRealization_map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/Basic.html#TauCeti.Prismatic.FCrystal.OverPrism.exact_etaleRealization_map)).
- **Galois equivariance of the comparison** — a monoid acting on `k` and fixing the coefficients acts on `T(M)`, and the comparison isomorphism intertwines the diagonal action with the action on `W(k) ⊗_A M` ([`etaleRealizationComparison_hom_smul_tmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/Galois.html#TauCeti.Prismatic.FCrystal.OverPrism.etaleRealizationComparison_hom_smul_tmul)).
- **Lang's theorem for `GLₙ` over a complete local ring** — over a complete local ring with a lift of a power of Frobenius, every invertible matrix has the form `X⁻¹ φ(X)`. Through it, Frobenius modules over such a ring have bases of fixed vectors ([`exists_generalLinearGroup_map_eq_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Frobenius/Lift.html#TauCeti.IsLocalRing.exists_generalLinearGroup_map_eq_mul)).

### Notable definitions and infrastructure

- **The Breuil–Kisin étale realisation** — `T(𝔐) = (W(C) ⊗_𝔖 𝔐)^{φ = 1}` along the Kisin map `u ↦ [ϖ]`, extended to `𝔖[1/E]` so that modules with poles are allowed. The étale realisation of 1.1 is exactly this functor ([`BreuilKisin.etaleRealization`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/BreuilKisin.html#TauCeti.BreuilKisin.etaleRealization), [`etaleRealizationRep`](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/FCrystal/EtaleRealization/BreuilKisin.html#TauCeti.BreuilKisin.etaleRealizationRep)).
- **The fixed-vector functor on Frobenius modules** — it is left exact, it has a universal property, and its comparison `S ⊗_A M^{F=1} → M` is an isomorphism once there is a basis of fixed vectors. It is the general mechanism behind the rank statement ([`fixedVectors`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/FrobeniusModuleCat/FixedVectors/Basic.html#TauCeti.FrobeniusModuleCat.fixedVectors)).

### Roadmap coverage

Layer 1 is partial, and only within 1.1. The realisation `T` exists, its exactness and its rank are proved, and so is faithfulness when `A → W(k)` is injective. Three parts of 1.1 are missing:
- compatibility with tensor products, duals and the twists `𝔖{n}`;
- the notion of finite `E`-height;
- the module `𝔐(T)`.

Nothing from 1.2–1.4 has landed. Layers 2–7 are untouched. A search of the tree finds none of the following:
- semistable representations or `B_st`;
- Breuil's filtered modules over `S`;
- the rings `A^{(2)}`, `A^{(2)}_st` or `R̂`;
- `(φ, Ĝ)`-modules;
- a logarithmic prismatic site of `𝒪_K`.

Supplier inputs do exist: [Kisin modules](https://taucetiproject.org/docs/TauCeti/Algebra/Category/KisinModule/Basic.html#TauCeti.KisinModule) of finite `E`-height, [the Breuil–Kisin prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/BreuilKisin/Prism.html#TauCeti.Prism.breuilKisin) and [the Breuil–Kisin prelog prism](https://taucetiproject.org/docs/TauCeti/RingTheory/Prismatic/Log/BreuilKisin.html#TauCeti.PrelogPrism.breuilKisin).

## The frontier

- **Tensor, dual and twist compatibilities (1.1)** — `T(𝔐 ⊗ 𝔐′) ≅ T(𝔐) ⊗ T(𝔐′)`, `T(𝔐^∨) ≅ T(𝔐)^∨` and `T(𝔖{n}) ≅ ℤ_p(n)` remain. The realisation and its comparison isomorphism are now in place to prove them.
- **Finite `E`-height and `𝔐(T)` (1.1)** — define these through the full faithfulness of `T`, which the README assigns to PrismaticCohomologyPartIII. Only faithfulness is in the tree; no full-faithfulness statement for this realisation was found.
- **The genuine `G_∞`-action** — the Galois action is so far by an abstract monoid with compatible actions. It still has to be instantiated at `G_∞` acting on `W(C♭)`, with continuity. A Galois action on the tilt of `𝒪_{ℂ_p}` exists ([`galoisPreTiltAction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Complex/PreTilt/Basic.html#TauCeti.PadicComplexInt.galoisPreTiltAction)), but it has not been connected to this functor.
- **Semistable lattices (1.2 onward)** — this is blocked on semistable representations, `B_st` and `D_st`, which belong to PadicPeriodRings. None of them was found in the tree.
- **The self-coproduct `A^{(2)}` (4.1)** — the first step of Layer 4 is the prismatic envelope of `W⟦x, y⟧` along `(E(x), y − x)`. Nothing for it was found.
