<!--tauceti-status:v1 {"roadmap":"K2SymbolsBrauerPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Kummer-cup dictionary with h, all-weight trivializations, the Brauer symbol on K2/m with root change and field naturality, residues","state":"partial"},{"id":"Layer 2","remaining":"central simplicity, monomial basis and universal property, scalar-extension API, and the class-equals-contracted-cup comparison","state":"partial"},{"id":"Layer 3","remaining":"norm-residue map on K2, full-root section, Hilbert homomorphism on K2, and the signed invariant formula with its cubic witness","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"14c1cca825424140db3f2160ee5c6b0fbdb887ae5caafed4a9fcd8fe90d7a0cc","roadmap":"K2SymbolsBrauerPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: K2SymbolsBrauerPartII

This file documents the status of the K2SymbolsBrauerPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of Layer 2's three headlines for the cyclic symbol algebra are proved: the splitting representation and the matrix-corner theorem. Central simplicity is not established here. Layer 1 has its root contraction and Layer 3 has its conic sign. The Brauer symbol on K₂, the local norm-residue map, all-place reciprocity and the Tate and Chern comparisons have not begun.

### Named results

- **The matrix-corner theorem** — if α is an m-th root of a of degree d over F and s=m/d, then c=α^d lies in F and A_ζ(a,b) is the s×s matrix algebra over A_{ζ^s}(c,b). X goes to a diagonal matrix and Y to a forward shift whose wrap entry is the smaller Y ([`symbolAlgebra_matrix_corner`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Radical.html#TauCeti.symbolAlgebra_matrix_corner)). The reduction [preserves the Brauer class](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/MatrixCorner.html#TauCeti.SymbolAlgebra.brauerClass_eq_of_pow).
- **The splitting representation** — over any field L containing F and an m-th root of a, the diagonal-and-shift operators identify L⊗A_ζ(a,b) with the m×m matrices over L, with no root of b needed. The equivalence is compatible with further extension ([`baseChangeAlgEquivMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Split.html#TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix)). In particular, when a is an m-th power the algebra [is split](https://taucetiproject.org/docs/TauCeti/Algebra/SymbolAlgebra/Split.html#TauCeti.SymbolAlgebra.brauerClass_eq_one_of_pow_eq).
- **The conic sign is the Hilbert symbol** — on units of any field with 2≠0, the solvability sign of rx²+sy²=1 equals the norm-equation Hilbert symbol ([`conicSymbol_eq_hilbertSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol_eq_hilbertSymbol)), by way of the [norm criterion](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol_eq_one_iff_exists_eq_sq_sub_mul_sq).
- **The total real criterion** — over ℝ the conic sign is −1 exactly when both coefficients are nonpositive, zero included ([`conicSymbol_real_eq_neg_one_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol_real_eq_neg_one_iff)). Over ℚ the sign [fails to be multiplicative](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol_rat_mul_ne_mul) at (3,−1), (7,−1) and (21,−1).
- **Root change for the contraction** — replacing ζ by ζ^u multiplies the contraction by u⁻¹ ([`kummerContraction_pow_eq_inv_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Contraction.html#TauCeti.ClassFieldTheory.kummerContraction_pow_eq_inv_smul)). The same holds for the Brauer class of the Kummer cup ([`kummerBrauerClass_pow_eq_nsmul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Contraction.html#TauCeti.ClassFieldTheory.kummerBrauerClass_pow_eq_nsmul)).

### Notable definitions and infrastructure

- **The root contraction** c_ζ: μ_m⊗μ_m→μ_m, sending ζ^i⊗ζ^j to ζ^{ij} ([`kummerContraction`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Contraction.html#TauCeti.ClassFieldTheory.kummerContraction)). It comes with Galois equivariance and [uniqueness from its pure-tensor values](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Brauer/Kummer/Contraction.html#TauCeti.ClassFieldTheory.eq_kummerContraction). This is the coefficient map through which the Brauer symbol β_ζ will be defined.
- **The weighted shift matrix** ([`Matrix.weightedShift`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeightedShift.html#Matrix.weightedShift)), which has ones below the diagonal and a wrap entry in the corner. It supplies the Y-operator in both the splitting and the corner representations.
- **The total conic sign** ([`conicSymbol`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HilbertSymbol/Conic.html#TauCeti.conicSymbol)), which is defined on all of F×F, zero coefficients included. It is the target of the Hilbert homomorphism dictionary in Layer 3.

### Roadmap coverage

- **Layer 1 is partial.** §1.3 is in place: the contraction, its values, equivariance and uniqueness. The root-change scalars of §1.5 hold for the contraction and the Kummer-cup Brauer class, but not yet for β_ζ on K₂. The Kummer-cup dictionary with the imported Galois symbol (§1.1), the all-weight trivializations (§1.2), β_ζ itself (§1.4), field naturality and the residue comparison (§1.6) are not established here.
- **Layer 2 is partial.** The splitting representation (§2.2) and the matrix corner (§2.3) are proved. The presented algebra predates this report. Central simplicity, the monomial basis, the universal property and the scalar-extension API are not established here. The class-equals-cup comparison (§2.4) is untouched.
- **Layer 3 is partial.** §3.3 is done, along with the field-generic conic/Hilbert equality that opens §3.4. The norm-residue map on K₂, the full-root section, the Hilbert homomorphism on K₂ and the cubic invariant formula are untouched.
- **Layers 4 and 5 are untouched.**

## The frontier

- **Central simplicity of A_ζ(a,b)** — the splitting representation is available. What remains is to pass to a finite separable extension containing a root of a and descend simplicity and centre F, proving `symbolAlgebra_isCentralSimple` on the presented algebra.
- **The Brauer symbol β_ζ** — the contraction is ready. Defining β_ζ on K₂/m needs the imported Galois symbol h and §1.1's Kummer-cup dictionary. After that, the root-change rule and field naturality must be lifted from the Kummer-cup class to β_ζ.
- **The algebra class is the contracted ordered cup (§2.4)** — this needs β_ζ and the crossed-product cocycle computation. The corner theorem's Brauer-class equality already reduces the reducible-radical case to the full-degree one.
- **Local norm-residue and Hilbert homomorphisms on K₂ (§§3.1, 3.2, 3.4–3.5)** — the remaining step is to transport KTheoryFiniteLocalFields' norm-residue map to K₂. With the conic dictionary in hand, the m=2 Hilbert homomorphism would follow, and the Q₇ cubic witness would fix the sign.
- **All-place reciprocity and the Tate comparisons (Layers 4–5)** — these are blocked on Layer 3's local factors and on β_ζ.
