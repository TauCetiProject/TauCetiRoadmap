<!--tauceti-status:v1 {"roadmap":"NonordinaryCMSpecialValues","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 type-(1,0) characters; §0.2 products, conductor formula c = n + 1, parity infinitude; existence and deletion of central values (§0.3); §§0.4–0.6","state":"partial"},{"id":"Layer 1","remaining":"local ε-factors and root numbers of Hecke characters, the Fröhlich–Queyrut theorem, the sign rule (−1)^c and forced zeros","state":"untouched"},{"id":"Layer 2","remaining":"Kato's CM theta functions, elliptic units, zeta elements and the reciprocity law of §2.6","state":"untouched"},{"id":"Layer 3","remaining":"torsion towers H(E[p^{n+1}]), the inert Frobenius −p and the Lubin–Tate comparison","state":"untouched"},{"id":"Layer 4","remaining":"Finis's theta spaces, Shintani operators and the divisibility theorem","state":"untouched"},{"id":"Layer 5","remaining":"the unit theorem of Burungale–Kobayashi–Ota; needs Layers 0–4","state":"untouched"},{"id":"Layer 6","remaining":"Rohrlich's lattice-point count, Jia's Galois average and the parity dichotomy","state":"untouched"}],"readme_sha":"720acf6cbf7336d26556fe213c51c0cbb9b227f4c107d92a10ae407295716bfb","roadmap":"NonordinaryCMSpecialValues","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: NonordinaryCMSpecialValues

This file documents the status of the NonordinaryCMSpecialValues roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is partly built. The Euler factors and the central-value predicate of §0.3 exist, as do the conductor modulus and the anticyclotomic characters and `p`-anticyclotomic family of §0.2. Layers 1–6 have not begun: the tree contains no root numbers of Hecke characters, no Kato theta functions or elliptic units, nothing of Finis's theory, and no lattice-point count. No summit result has landed.

### Named results

- **Uniqueness of the central value** — two entire functions that agree with the Euler product on `Re s > 3/2` coincide, so a central value is determined once it exists ([`HasCentralValue.unique`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.HasCentralValue.unique)). It also [does not depend on the uniformizers](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.hasCentralValue_congr).
- **Odd-order anticyclotomic characters are trivial on conjugation-stable ideals** — an anticyclotomic character [takes the values `±1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Anticyclotomic.html#TauCeti.GlobalNumberFields.HeckeCharacter.IsAnticyclotomic.idealCharacter_sq_eq_one) on conjugation-stable ideals prime to its conductor, and for odd `p` a member of the `p`-anticyclotomic family [is `1` there](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Anticyclotomic.html#TauCeti.GlobalNumberFields.HeckeCharacter.IsPAnticyclotomic.idealCharacter_eq_one_of_odd). The root-number arguments of §§1.2 and 1.4 use this to remove the contribution of the conductor and the different.
- **Convergence of the Euler product** — in the half-plane determined by the character's shift, the product of Euler factors [converges to a nonzero limit](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.hasProd_eulerFactor).

### Notable definitions and infrastructure

- **Euler factors and central values** — [`eulerFactor`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.eulerFactor) is `(1 − η(ϖ_v) N(v)^{−s})⁻¹` at unramified places and `1` at ramified ones. [`HasCentralValue`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/HeckeCharacter/CentralValue.html#TauCeti.GlobalNumberFields.HeckeCharacter.HasCentralValue) is the predicate "some entire continuation of the Euler product takes the value `z` at `1`". Together they let the roadmap say that a central value vanishes or is a unit without building analytic continuation into the definition.
- **The anticyclotomic family** — [`IsAnticyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Anticyclotomic.html#TauCeti.GlobalNumberFields.HeckeCharacter.IsAnticyclotomic) and [`IsPAnticyclotomic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Anticyclotomic.html#TauCeti.GlobalNumberFields.HeckeCharacter.IsPAnticyclotomic) are stated for CM fields, as the README asks. These are the characters `χ` that are twisted in every main theorem.
- **The conductor modulus** — [`conductorModulus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Ideal.html#TauCeti.GlobalNumberFields.HeckeCharacter.conductorModulus) is the finite conductor with no real places. An ideal is [prime to it](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/HeckeCharacter/Ideal.html#TauCeti.GlobalNumberFields.HeckeCharacter.mem_idealsPrimeTo_conductorModulus_iff) exactly when it avoids the ramified primes, and on this modulus the ideal character is multiplicative in the character. Products and twists such as `φνχ` can therefore be evaluated on ideals.

### Roadmap coverage

**Layer 0** is partial:

- **§0.3** has everything except the existence half: nothing yet shows that `φρ` has a central value, and the comparison between deleted and primitive values is missing.
- **§0.2** has the definitions, closure under inverses and the odd-order triviality. Still missing are:
  - closure under products;
  - the conductor formula `c = n + 1`;
  - triviality on the ideles of `Q`, and the identification of the family with ring class characters;
  - the infinitude of characters of each conductor parity.
- **§0.1** (equivariant type-(1,0) characters) and **§§0.4–0.6** (the integral period, the auxiliary split prime with `l ≢ 1 mod p`, and the characters `X_l`) were not found in the tree.

**Layers 1–6** are untouched. Searches of the tree for their objects found nothing that realises them. The CM-lattice theta functions elsewhere in Tau Ceti are not Finis's theta spaces `T_{r,a}`.

## The frontier

- **Finish §0.2** — closure of the family under products, the conductor formula `c = n + 1` when `p ∤ h_K`, and both conductor parities infinitely often. These rest on the ring class field tower. The tree holds Tau Ceti's ring class field together with its splitting law.
- **Equivariant type-(1,0) characters (§0.1)** — the predicate, the rational-principal law `φ((n)) = κ_K(n) n`, the norm relation `φφ̄ = N`, and stability under anticyclotomic twists. With the conductor modulus now in place, nothing in Layer 0 blocks it, and Layer 1 needs it.
- **Existence of central values (§0.3)** — show that `φρ` has a central value and that deleting finitely many Euler factors multiplies it by a nonzero constant. The tree has a meromorphically continued [Grossencharacter `L`-function](https://taucetiproject.org/docs/TauCeti/NumberTheory/LFunctions/Grossencharacter/Basic.html#TauCeti.LFunctions.Grossencharacter.lFunctionC). Nothing yet shows that it is entire for `φρ`, and nothing connects it to `HasCentralValue`.
- **Forced central zeros (Layer 1)** — the canonical root number `(2/D)`, the local Fröhlich–Queyrut theorem and the vanishing of wrong-sign central values. These need local ε-factors of quasi-characters and global root numbers of Hecke characters. The tree has neither; it has only an archimedean ε-factor on a Weil representation ring.
- **Rohrlich's lattice-point count (§6.1)** — part of the Lean acceptance test. It is an elementary statement about integer points and `p`-adic divisibility and does not wait on the analytic layers.
