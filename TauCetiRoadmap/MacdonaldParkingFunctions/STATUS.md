<!--tauceti-status:v1 {"roadmap":"MacdonaldParkingFunctions","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"parking polynomial stability, homogeneity, symmetry and n=2 check; all of §1.2 (characteristic functions, two-letter recurrence, CM bijection)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"63d82a0523b66248be1e94955289553d3514791d0e7bab350fdb67cda8bd3f33","roadmap":"MacdonaldParkingFunctions","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: MacdonaldParkingFunctions

This file documents the status of the MacdonaldParkingFunctions roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first section of Layer 1 has started. The Dyck-path and parking-word carriers exist and the finite parking polynomial is defined, but none of its structural properties is proved yet. The characteristic functions of Layer 1.2, the operator representation of Layer 2, the modified Macdonald basis and the shuffle theorem of Layer 3 have not begun.

### Named results

- **Area sequences are Dyck words** — area sequences of size n correspond bijectively to Mathlib's Dyck words of semilength n, with North and East steps as U and D ([`TauCeti.DyckArea.equivDyckWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.equivDyckWord)). As a consequence there are [Catalan many](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.card_eq_catalan) area sequences.
- **Area plus coarea** — the area of a Dyck path and its coareas add up to n(n−1)/2, the number of cells strictly above the diagonal ([`TauCeti.DyckArea.area_add_sum_coarea`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.area_add_sum_coarea)).
- **Touch points are diagonal visits** — the boundaries of the touch composition are exactly the diagonal points (k, k) visited by the path ([`TauCeti.DyckArea.mem_touchComposition_boundaries_ofDyckWord`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.mem_touchComposition_boundaries_ofDyckWord)).
- **The size-one parking polynomial** — for n = 1 the parking polynomial is the sum of the alphabet variables, which is the first of the roadmap's finite convention checks ([`parkingPolynomial_one`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.parkingPolynomial_one)).

### Notable definitions and infrastructure

- **The finite parking polynomial** — this is the sum of t^area q^dinv X^w over Dyck area sequences and their decreasing-label parking words in m letters ([`parkingPolynomial`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.parkingPolynomial)). It is the combinatorial side of the eventual shuffle identity, and its symmetry and stability statements are stated against it.
- **Attacks and dinv** — this is the ordered primary and secondary [attack relation](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.attack) and [dinv](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.wordDinv), its count of decreasing-label attacks, following Carlsson–Mellit's conventions.
- **The touch composition** — this is the composition of n cut out by the rows of area zero ([`TauCeti.DyckArea.touchComposition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.touchComposition)). The compositional parking sums D_α will be indexed by it.

### Roadmap coverage

Layer 1 is partial. In §1.1 the area-sequence adapter to Dyck words, the coarea and area identities, the touch composition, attacks, dinv and the parking polynomial are in place. The following §1.1 work remains:

- stability under setting the last variable to zero;
- homogeneity of degree n;
- symmetry, and the comparison with the stable ring Λ;
- the n = 2 check.

None of §1.2 exists: no Dyck-attack characteristic functions, no two-letter recurrence and no Carlsson–Mellit bijection were found in the tree. Layers 2 and 3 are untouched. The tree has no creation, raising or lowering operators of this kind, no Dyck path algebra, no modified Macdonald basis and no diagonal operator nabla. The supplier-side Macdonald difference operators, Macdonald's ω_(q,t) and the (q,t)-scalar product do exist elsewhere in the tree.

## The frontier

- **Unify the two area-sequence carriers.** The parking polynomial uses a zero-based area-sequence predicate inside its own namespace. The Dyck-word bijection and the touch composition live on the separate [`TauCeti.DyckArea`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea) type. Defining D_α needs a comparison between the two.
- **Finite convention checks.** The n = 2 identity D_total = s_(2) + (q+t)s_(1,1) (`parkingPolynomial_two`) is still to be proved, as are the n = 3 compositional checks from the roadmap's "Checks" section.
- **Stability and homogeneity.** Two §1.1 facts remain: setting X_(m+1) = 0 recovers the m-letter polynomial, and the polynomial is homogeneous of degree n. Together they give the stable power series that is to be compared with Λ.
- **Symmetry of the parking polynomial** (`parkingPolynomial_isSymmetric`). The roadmap obtains this from the §1.2 characteristic functions. Their adjacent-variable symmetry comes from the corrected two-letter recurrence χ(R,k) − χ(R′,k) = (q−1)q^(b−a−1)X₁X₂χ(R′_S,k−2), proved by induction on the number of edges.
- **The modified Macdonald basis.** Htilde_μ = t^n(μ) J_μ[X/(1−t⁻¹); q, t⁻¹] and its transpose symmetry are needed before nabla, and hence before Layers 2–3. No declaration for it was found in the tree.
