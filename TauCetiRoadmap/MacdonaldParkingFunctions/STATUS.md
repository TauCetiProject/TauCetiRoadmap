<!--tauceti-status:v1 {"roadmap":"MacdonaldParkingFunctions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 super-alphabet adapter with HHL sign-reversing cancellation (CM Props 3.4–3.5); CM §2.4 (area,dinv)→(bounce,area') bijection and touch transport","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"63d82a0523b66248be1e94955289553d3514791d0e7bab350fdb67cda8bd3f33","roadmap":"MacdonaldParkingFunctions","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: MacdonaldParkingFunctions

This file documents the status of the MacdonaldParkingFunctions roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of Layer 1 is done. The parking polynomial and the compositional sums D_α are symmetric and stable, and both live in the stable ring. The Carlsson–Mellit characteristic functions are proved symmetric, and the roadmap's n = 2 and n = 3 finite checks hold. Layer 1 still lacks its super-alphabet adapter and the bounce bijection. Layers 2 and 3 (the operators, the modified Macdonald basis and the shuffle theorem) have not begun.

### Named results

- **Symmetry of the parking polynomial**: the sum of t^area q^dinv X^w over Dyck paths and their parking words is a symmetric polynomial in every finite alphabet ([`parkingPolynomial_isSymmetric`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.parkingPolynomial_isSymmetric)). Together with stability, this gives the [parking symmetric function](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/StableParking.html#TauCeti.MacdonaldParkingFunctions.parkingSymmetricFunction) in the stable ring.
- **Symmetry of attack characteristic functions with weighted corners**: for an interval-closed attack set and any corner weights, the characteristic function is symmetric ([`attackCharacteristic_isSymmetric`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/AttackCharacteristic.html#TauCeti.MacdonaldParkingFunctions.attackCharacteristic_isSymmetric)). This is CM §3's route to symmetry without LLT theory; the zero-corner case is the parking sum on one path.
- **The two-letter recurrence**: deleting a maximal attack changes the two-letter word sum by (q−1)q^k xy times the sum on the remaining positions. The exponent k counts the intermediate positions, the correction the roadmap requires to CM p. 11 ([`twoLetterSum_eq_erase_add`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/AttackCharacteristic.html#TauCeti.MacdonaldParkingFunctions.twoLetterSum_eq_erase_add)).
- **Compositional decomposition**: summed over all compositions α of n, the symmetric functions D_α give the parking symmetric function ([`sum_compositionalParkingSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/CompositionalParking.html#TauCeti.MacdonaldParkingFunctions.sum_compositionalParkingSymmetricFunction)). This is the combinatorial side of summing CM Theorem 7.5 to the ordinary shuffle identity.
- **Fundamental quasisymmetric expansion**: the parking polynomial expands in fundamental quasisymmetric functions over Dyck paths and parking permutations, indexed by diagonal inverse descents. Diagonal standardization supplies the comparison ([`parkingPolynomial_eq_sum_fundamentalQuasisymmetric`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/Standardization.html#TauCeti.MacdonaldParkingFunctions.parkingPolynomial_eq_sum_fundamentalQuasisymmetric)).

### Notable definitions and infrastructure

- **The attack characteristic function** sums over words, weighting each by q to its attack inversions and by the weights of its corners ([`attackCharacteristic`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/AttackCharacteristic.html#TauCeti.MacdonaldParkingFunctions.attackCharacteristic)). Layer 2.1a's normalized partial characteristic functions and the corner rule of Corollary 4.6 will be built on it.
- **The compositional parking symmetric function D_α** sums over the paths with touch composition α ([`compositionalParkingSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/CompositionalParking.html#TauCeti.MacdonaldParkingFunctions.compositionalParkingSymmetricFunction)). It is the right-hand side of the Layer 3 identity, and an increasing-label form is also available.
- **Area sequences and Dyck words**: the area sequences [correspond to Mathlib's Dyck words](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/DyckWord/AreaSequence.html#TauCeti.DyckArea.equivDyckWord). The parking polynomial's own predicate is [identified](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Macdonald/ParkingPolynomial.html#TauCeti.MacdonaldParkingFunctions.dyckAreaEquiv) with this type, so touch compositions and parking sums now share one carrier.

### Roadmap coverage

Layer 1 is partial but close. All of §1.1 is in place: the Dyck-word adapter, area and coarea, touch compositions, the attack and dinv statistics, stability, homogeneity, symmetry and the stable comparison. Both conventions are covered, including the n = 2 check (in the monomial basis) and the n = 3 values of D_(1,2) and D_(2,1). In §1.2 several results are proved:

- the characteristic functions, with their two-letter recurrence and weighted-corner symmetry;
- the corner-flip identity (3.6), stability and the zero-corner parking identification;
- the standardization/inverse-descent comparison (3.2).

Two parts of §1.2 are still missing. The first is the super-alphabet adapter with the HHL sign-reversing cancellation (Propositions 3.4–3.5). The second is the §2.4 bijection to (bounce, area′). Layers 2 and 3 are untouched. A search of the tree found no Dyck path operators, no modified basis Htilde, no nabla, and no integral form J. The supplier's [stable Macdonald P](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/Basis.html#TauCeti.Macdonald.stableMacdonaldP) does exist.

## The frontier

- **Super-alphabet extension.** The characteristic functions still have to be extended to positive/negative alphabets by HHLRU super-standardization. The roadmap also requires the specific HHL Lemma 5.1 sign-reversing involution, whose fixed points are the nonattacking words. These are the inputs to CM Propositions 3.4–3.5.
- **The (area, dinv) → (bounce, area′) bijection.** CM §2.4's map, its lift to words and the transported touch statistic of Propositions 2.2–2.4 are all missing, including the size-inductive inverse. The operator proof needs this transport before its endpoint.
- **Creation and Dyck-path operators.** None of B_r, C_r, T_i, d_+ or d_- on V_k = Λ[y₁,…,y_k] exists yet, nor the Dyck path algebra relations. This is the entry point to Layer 2, and §2.1a's step transport depends on it.
- **The modified Macdonald basis.** Htilde_μ = t^n(μ) J_μ[X/(1−t⁻¹); q, t⁻¹] still has to be defined, and its transpose symmetry proved. It needs the integral form J from DAHAQuantumInvariants §1.2, which a search did not find, and the plethystic alphabet maps of the Conventions. Nabla and Layer 3 rest on it.
- **q,t-symmetry of the total sum** (`parkingPolynomial_qt_symm`). The roadmap obtains this from the Layer 3 theorem and the transpose identity, not from a bijection, so it waits on both.
