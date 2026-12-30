<!--tauceti-status:v1 {"roadmap":"ConcreteFusionCategories","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"converse classification of equivalences of Vec_G^ω, FPdim(Vec_G^ω)=|G|, and all of §0.2 (tensor functors along homomorphisms, fibre functor iff [ω]=1)","state":"partial"},{"id":"Layer 1","remaining":"separability and modules of A(H,ψ), the coset count of simples, §1.2 exhaustion and the corrected equivalence relation, §1.3 bimodules","state":"partial"},{"id":"Layer 2","remaining":"classification by the pre-metric group (A,q) and realization of every q; all of §2.2 (Müger centre, quotients, ribbon twist, S-matrix)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"b1f17d14035f3b8b21ceea5e150afa9217f0ee976f708c51cc80cb0c774e99f3","roadmap":"ConcreteFusionCategories","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: ConcreteFusionCategories

This file documents the status of the ConcreteFusionCategories roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three of the five layers have begun, and none is finished. Layer 0 has the twisted categories Vec_G^ω with gauge equivalences and transport along group isomorphisms. Layer 2 can now build braided pointed categories from abelian 3-cocycles, together with their quadratic forms, but it lacks the classification. Layer 1 has the subgroup algebra as an algebra object, but nothing about its modules. Tambara–Yamagami and group-theoretical categories have not begun.

### Named results

- **Transport along group isomorphisms** — an isomorphism f : G ≃ G′, together with a normalized 2-cochain trivializing the difference between ω and f*ω′, gives a monoidal equivalence Vec^{ω′}_{G′} ≃ Vec^ω_G with an explicit tensorator ([`equivalenceOfMulEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Equivalence.html#TauCeti.VecTwisted.equivalenceOfMulEquiv)).
- **Gauge equivalence detects coboundaries** — two normalized 3-cocycles admit a gauge tensorator between their twisted categories exactly when their quotient is a 3-coboundary ([`nonempty_gauge_iff_isMulCoboundary₃`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Equivalence.html#TauCeti.GradedObject.TwistingCocycle.nonempty_gauge_iff_isMulCoboundary₃)). This covers only functors that are the identity on objects.
- **Braided pointed categories** — an abelian 3-cocycle (ω, c) makes Vec^ω_G braided, with braiding c(g,h) on δ_g ⊗ δ_h ([`VecTwisted.braidedCategory`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Braided.html#TauCeti.VecTwisted.braidedCategory)). A gauge equivalence whose 2-cochain intertwines the braiding scalars is braided ([`gaugeFunctorBraided`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Braided.html#TauCeti.VecTwisted.gaugeFunctorBraided)).
- **The quadratic form is a braided invariant** — q(a) = c(a,a) is even on groups, and its polarization is the symmetric double-braiding bicharacter ([`bicharacter_apply_eq_div`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/AbelianCocycle.html#TauCeti.GradedObject.AbelianCocycle.bicharacter_apply_eq_div)). Braided gauge equivalence preserves both of them ([`quadraticForm_eq_of_gauge`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/AbelianCocycle.html#TauCeti.GradedObject.AbelianCocycle.quadraticForm_eq_of_gauge)).
- **Monoidal automorphisms of the identity are characters** — the monoidal natural automorphisms of the identity of Vec^ω_G correspond to the characters G → R^× ([`monoidalAutCharacterEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/MonoidalAut.html#TauCeti.VecTwisted.monoidalAutCharacterEquiv)). As a result, the pivotal structures are parametrized by characters.

### Notable definitions and infrastructure

- **Vec_G^ω over a commutative ring** — [`VecTwisted`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted.html#TauCeti.VecTwisted) consists of finitely supported graded modules with finite projective components, and it is rigid. It sits on top of [cocycle-twisted graded objects in any monoidal category](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/Basic.html#TauCeti.TwistedGradedObject), so change-of-cocycle, regrading and braiding arguments are proved once and then restricted.
- **Abelian 3-cocycles** — [`AbelianCocycle`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/Twisted/AbelianCocycle.html#TauCeti.GradedObject.AbelianCocycle) packages an associator cocycle with braiding scalars that satisfy both hexagons. It provides the pre-metric coordinates (A, q) on which the Layer 2 classification will be stated.
- **Twisted monoid algebras as algebra objects** — [`monMonoidAlgebra`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/MonoidAlgebra.html#TauCeti.VecTwisted.monMonoidAlgebra) gives ⊕_k δ_{f k} with e_a e_b = ψ(a,b) e_{a+b} as a monoid object of Vec^ω_G. For a subgroup H this is A(H,ψ), the starting point of Layers 1 and 4.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has the carrier, duals, gauge equivalences, monoidal isomorphisms between gauges, and transport along isomorphisms. Two parts of §0.1 are missing: the converse classification, and FPdim(Vec_G^ω) = |G|, since no statement in the tree index links `frobeniusPerronDim` to Vec_G^ω. §0.2, on tensor and fibre functors, has not begun.

**Layer 1 is partial.** Only the algebra structure of A(H,ψ) from §1.1 is in place. Its separability, its modules with projective H-action, §1.2 exhaustion and §1.3 bimodule coordinates are all missing.

**Layer 2 is partial.** §2.1 has the braided category, braided gauge equivalences, the quadratic form, the bicharacter and their gauge invariance. Still missing from §2.1 are the classification by (A,q), the realization of every q, and the kernel statement. §2.2 (Müger centre, quotients, ribbon twist, S-matrix) has nothing in the tree index.

**Layers 3 and 4 are untouched.** Searches of the tree index for Tambara–Yamagami and group-theoretical categories found nothing.

## The frontier

- **Pre-metric classification (§2.1)** — show that q determines the braided category up to braided equivalence, and construct an abelian cocycle realizing an arbitrary quadratic form. Bicharacters realize only forms of the shape q(a) = χ(a,a), with trivial associator.
- **Modules over A(H,ψ) (§1.1)** — prove the algebra is separable, and describe its left modules as graded modules with a projective H-action. Then show the module category is indecomposable, with one simple object for each right coset. The algebra object is in place.
- **Ribbon and modular data of pointed categories (§2.2)** — identify the ribbon twist of the canonical pivotal structure with q, and the S-matrix with the bicharacter. A [canonical pivotal structure](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GradedObject/VecTwisted/Pivotal.html#TauCeti.VecTwisted.canonicalPivotalCategory) exists, but the tree index has no Müger-centre or S-matrix statement for Vec^ω_G.
- **Finishing Layer 0** — what remains is the converse of the transport theorem, which needs the δ_g identified as the invertible objects, and FPdim(Vec_G^ω) = |G|. §0.2 also remains: tensor functors along homomorphisms, and the theorem that a fibre functor exists exactly when [ω] = 1.
- **The Tambara–Yamagami construction (§3.1)** — this needs only finite semisimple presentation APIs and character orthogonality, so it could start in parallel.
