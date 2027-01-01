<!--tauceti-status:v1 {"roadmap":"BMWAlgebras","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"define BMWAlgebra S n by generators and relations with its API, and the Hecke quotient by the e_i","state":"untouched"},{"id":"Layer 2","remaining":"unoriented tangle diagrams up to regular isotopy, the Kauffman tangle algebra, and the Dubrovnik invariant","state":"untouched"},{"id":"Layer 3","remaining":"the Morton–Wassermann basis indexed by Brauer diagrams and the isomorphism with the tangle algebra","state":"untouched"},{"id":"Layer 4","remaining":"the isomorphism of BW_n(S) at λ = 1, z = 0 with the Brauer algebra, and its sign-twisted form","state":"untouched"},{"id":"Layer 5","remaining":"cellularity of BW_n(S) when z = q − q⁻¹","state":"untouched"},{"id":"Layer 6","remaining":"the action of the symplectic specialization of BW_n on V^{⊗n}","state":"untouched"},{"id":"Layer 7","remaining":"Hu's integral double-commutant theorem with Lusztig's integral form of U_q(sp₂ₘ)","state":"untouched"},{"id":"Layer 8","remaining":"the q = 1 duality between B_n(−2m) and the hyperalgebra of Sp₂ₘ","state":"untouched"}],"readme_sha":"11a48a4c2d550436c29e37a441bba4a98172f4806b6c7a216e4cbad73840e6e1","roadmap":"BMWAlgebras","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: BMWAlgebras

This file documents the status of the BMWAlgebras roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the generic ring Λ and its specializations, is done. Nothing in Layers 1–8 exists yet. Every one of them waits on the definition of the algebras BW_n(S) by generators and relations, or, for Layer 2, on the Kauffman tangle algebra.

### Named results

- **The generic ring is a domain** — Morton and Wassermann's Λ = ℤ[λ^{±1}, z, δ]/(λ⁻¹ − λ − z(δ − 1)) is an integral domain in which z is nonzero ([`GenericRing.isDomain`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Basic.html#TauCeti.BMWAlgebra.GenericRing.isDomain)).
- **The Laurent embedding** — solving the relation for δ gives an injective ring map Λ → ℤ[λ^{±1}, z^{±1}] ([`GenericRing.toLaurent_injective`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Basic.html#TauCeti.BMWAlgebra.GenericRing.toLaurent_injective)).
- **Λ is Hu's ring** — the substitution λ ↦ r⁻¹, δ ↦ x is an isomorphism onto Hu's parameter ring ([`GenericRing.equivHuRing`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Comparison.html#TauCeti.BMWAlgebra.GenericRing.equivHuRing)).
- **Enyang and Goodman's ring adjoins q** — a map out of Λ together with a unit q satisfying z = q − q⁻¹ extends uniquely to Enyang and Goodman's ring ([`GenericRing.existsUnique_comp_toEnyangGoodmanRing`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Comparison.html#TauCeti.BMWAlgebra.GenericRing.existsUnique_comp_toEnyangGoodmanRing)). This is what lets Layers 1.2 and 5 treat "S with z = q − q⁻¹" as an algebra over that ring.
- **The symplectic specialization at q = 1** — the specialization e_m, followed by q ↦ 1, is the sign-twisted Brauer specialization with δ = −2m ([`GenericRing.eval₂_id_one_comp_symplecticSpecialization`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Specialization.html#TauCeti.BMWAlgebra.GenericRing.eval₂_id_one_comp_symplecticSpecialization)). This is the parameter-level shadow of Layer 8.

### Notable definitions and infrastructure

- **The generic ring with its universal property** ([`GenericRing.lift`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Basic.html#TauCeti.BMWAlgebra.GenericRing.lift)): any unit l and elements s, d of a commutative ring with l⁻¹ − l = s(d − 1) give a map out of Λ. Every coefficient ring of the later layers arises this way.
- **The specializations** e, e⁻ and e_m ([`brauerSpecialization`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Specialization.html#TauCeti.BMWAlgebra.GenericRing.brauerSpecialization), [`symplecticSpecialization`](https://taucetiproject.org/docs/TauCeti/Algebra/BMWAlgebra/GenericRing/Specialization.html#TauCeti.BMWAlgebra.GenericRing.symplecticSpecialization)) and the sign involution relating e and e⁻. These are the bases over which Layers 4, 6, 7 and 8 work. The well-definedness of e_m rests on the balanced expansion of odd quantum integers, [2n + 1]_v = Σ_{i=−n}^{n} v^{2i} ([`laurentQuantumInteger_two_mul_add_one_eq_sum_Icc`](https://taucetiproject.org/docs/TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.html#TauCeti.laurentQuantumInteger_two_mul_add_one_eq_sum_Icc)).

### Roadmap coverage

Layer 0 is done, including its checks: e⁻ is e composed with the sign involution, e_1(δ) = −q² − q⁻², and the symplectic parameters fail the relation with λ and λ⁻¹ the other way round. Layers 1–8 are untouched. A search of the tree finds no BMW algebra, Kauffman tangle algebra, Dubrovnik invariant, Morton–Wassermann basis, or BMW action on symplectic tensor space. The external ingredients that Layer 1 names, Tau Ceti's braid group, `TypeAHeckeAlgebra` with its `lift` and `hom_ext`, and the Brauer algebra, are all present.

## The frontier

- **The presentation of BW_n(S) (1.1)** — define `BMWAlgebra S n` as a quotient of the free algebra by Enyang and Goodman's full list of relations. Build its universal property, the braid group homomorphism, base change, the tower maps, the anti-involution, the flip and the sign twist. Everything except Layer 2 is blocked on this.
- **The Hecke quotient (1.2)** — BW_n(S) modulo the e_i is the type-A Hecke algebra when z = q − q⁻¹. The Hecke-side `lift` and `hom_ext` already exist, so this should follow quickly once 1.1 lands.
- **Brauer's presentation (4.1)** — at λ = 1, z = 0, BW_n(S) is the Brauer algebra B_n(δ). This needs 1.1, and the relations between two cup-caps from SchurWeyl §9.1.
- **The Kauffman tangle algebra (Layer 2)** — independent of Layer 1. It needs DiagrammaticCoherence's unoriented tangle diagrams up to regular isotopy, and GeometricTopology's Kauffman polynomial for the Dubrovnik invariant.
- **The Morton–Wassermann basis (Layer 3)** — freeness of rank (2n − 1)!! over every Λ-algebra. This needs both Layers 1 and 2.
