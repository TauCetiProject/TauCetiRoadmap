<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheoryPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§§0.1–0.6 and the (relative, profinite) Hochschild–Serre spectral sequences of §0.7","state":"partial"},{"id":"Layer 1","remaining":"c_B, c_H and KSp(ℤ) ≃ ℤ×BSp∞(ℤ)⁺ in §1.1; all of §1.2","state":"partial"},{"id":"Layer 2","remaining":"§2.2's passage from principally polarized CM lattices to CM abelian varieties","state":"partial"},{"id":"Layer 3","remaining":"§§3.1–3.6; only the CM-type power-sum spanning of §3.2 exists","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 groupoid CM reciprocity and §5.5 CM reciprocity for arbitrary automorphisms","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§§7.2, 7.4–7.6, 7.9, 7.10, and §7.3 beyond finite layers","state":"partial"},{"id":"Layer 8","remaining":"§§8.2–8.6 and 8.8; §8.4 has only transitivity on hyperbolic sequences","state":"partial"}],"readme_sha":"23caf939ad9955bcef38b5af543584ab892dd511091f5f3811b3dab68dcbaee5","roadmap":"ArithmeticKTheoryPartII","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ArithmeticKTheoryPartII

This file documents the status of the ArithmeticKTheoryPartII roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of universal relative extensions is done, both discrete (§§5.2–5.4) and continuous (§§7.1, 7.8). So are the cyclotomic arithmetic of §§2.3, 2.4 and 7.7 and CM realization as far as polarized lattices. Symplectic K-theory is now defined, but only its π₀ is computed. The Betti and Hodge maps, Bott classes, the Galois action and CM reciprocity have not begun.

### Named results

- **The universal relative extension** — extensions of M with trivial-action kernel and an H-equivariant section are the same as modules under relative H₁(G, H; M). FGV's Lemma 7.4 ([`underEquivalence`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/UniversalRelativeExtension.html#TauCeti.SectionedExtension.underEquivalence)). When H₀(H; M) and H₁(H; M) vanish, the section comes for free ([`isEquivalence_forget_zpowers`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension/Forget.html#TauCeti.SectionedExtension.isEquivalence_forget_zpowers)).
- **The universal continuous extension** — over a compact group with finitely generated completed relative H₁, the extension M × H₁^ is initial among continuous extensions ([`universalIsInitial`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension/Continuous/Universal.html#TauCeti.ContinuousSectionedExtension.universalIsInitial)). An extension is universal exactly when all its finite-level reductions are ([`nonempty_isInitial_iff_forall_level`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension/Continuous/Reduction.html#TauCeti.ContinuousSectionedExtension.nonempty_isInitial_iff_forall_level)).
- **The fixed-prime criterion** — for a cyclotomic CM field of odd prime-power level, an involution of the p-Hilbert class field lifting complex conjugation fixes exactly one prime above p if and only if p does not divide the class number of K⁺. FGV's Remark 7.9 ([`existsUnique_conj_fixed_prime_iff_not_dvd_classNumber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/PHilbertClassField/FixedPrime.html#TauCeti.ClassFieldTheory.existsUnique_conj_fixed_prime_iff_not_dvd_classNumber)).
- **Skew CM lines with a prescribed ideal-class product** — for every CM type and nonzero fractional ideal L, two skew CM lines of that type have classes multiplying to [L][conj L]⁻¹ ([`exists_isSkewCMLine_pair_mul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.html#IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq)). §2.3's split primes with prescribed signs are also proved ([`exists_split_prime_with_signs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/SplitPrimeWithSigns.html#TauCeti.NumberField.IsCMField.exists_split_prime_with_signs)).
- **CM realization of skew-Hermitian lines** — giving a line (X, b) the complex structure of its CM type and the polarization −Tr b is an equivalence onto principally polarized CM lattices ([`isEquivalence_realization`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/HermitianLine/Realization.html#TauCeti.NumberField.IsCMField.SkewHermitianCMLine.isEquivalence_realization)).

### Notable definitions and infrastructure

- **The symplectic K-theory space** ([`kSpSpace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticModule/KTheory.html#TauCeti.kSpSpace)) is the group completion of the symmetric monoidal groupoid of symplectic modules. Over a principal ideal domain, half-rank classifies these modules and KSp₀ is ℤ.
- **Hermitian line groupoids** ([`HermitianLine`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/HermitianLine/Basic.html#TauCeti.HermitianLine)) are the P⁺ and P⁻ of §2.1. They carry the tensor action of positive lines on skew ones and are the input to the CM Bott classes of §3.1.
- **Completed relative H₁** ([`CompletedRelativeBarH1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Relative/Bar/Completed/Basic.html#TauCeti.CompletedRelativeBarH1)) is the inverse limit of finite-level relative homology. Continuous maps out of it are continuous cocycles, and it is H₁ of the completed relative bar complex, as §7.2 needs.

### Roadmap coverage

**Layers 5 and 7 are partial.** In Layer 5, §§5.2–5.4 are done, but the CM reciprocity formulas of §§5.1 and 5.5 are absent. In Layer 7, §§7.1, 7.7 and 7.8 are done and §7.3 holds at finite layers. There, relative homology over the decomposition group above p agrees with that over ⟨c⟩; the statement over Gal(ℚ(p)/ℚ) is missing, as are §§7.2, 7.4–7.6, 7.9 and 7.10.

**Layer 2 is partial**: §§2.1, 2.3 and 2.4 are done, and §2.2 is done up to principally polarized CM lattices. The step to abelian varieties is absent.

**Layer 8 is partial**: §§8.1 and 8.7 are done. For §8.4 only the transitivity of Sp₂g on hyperbolic sequences exists, and §§8.2–8.6 and 8.8 are absent.

**Layer 0 is partial**: §0.7 has relative chains, their natural long exact sequence, the discrete degree-one Hochschild–Serre edge isomorphism, and completed relative bar complexes that form a short exact sequence. The spectral sequences and §§0.1–0.6 are absent.

**Layer 1 is partial**: §1.1 has KSp, its π₀ and the classification of symplectic modules, but not c_B, c_H or the identification with ℤ×BSp∞(ℤ)⁺. §1.2 is absent.

**Layer 3 is partial** only in that the power sums of §3.2 span ℤ/q.

**Layers 4 and 6 are untouched.**

## The frontier

- **Betti and Hodge maps (§1.1)**: define c_B by forgetting the form and c_H through Sp(ℤ) → Sp(ℝ) ≃ U, and identify KSp(ℤ) with ℤ×BSp∞(ℤ)⁺. The plus-construction comparison comes from StableHomotopyKTheory §4.18.
- **Integral homology stability (§8.4)**: the transitivity step is proved. What remains is the connectivity of the poset of hyperbolic unimodular sequences and the spectral-sequence induction, which gives surjectivity for g ≥ 2i+5 and bijectivity for g ≥ 2i+6.
- **Product formula for indecomposables (§8.2)**: §8.7 now writes each Künneth Tor generator as a Bockstein of a product. What remains is the splitting Q(X×Y) ≅ Q(X) ⊕ Q(Y).
- **CM abelian varieties (§2.2)**: carry the polarized CM lattices to principally polarized CM abelian varieties through the imported polarized Hodge equivalence, compatibly with the Serre tensor.
- **Local splitting over Gal(ℚ(p)/ℚ) (§7.3)**: pass the finite-layer comparisons to continuous relative homology of the local pair. The splitting of the KSp extension waits on the Galois action of Layer 4.
