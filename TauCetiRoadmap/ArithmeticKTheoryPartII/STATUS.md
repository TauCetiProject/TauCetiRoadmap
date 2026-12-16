<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheoryPartII","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"§2.1 Hermitian coefficient-line groupoids P⁺/P⁻ and §2.2 the trace-polarization CM realization functor","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 groupoid CM reciprocity formula, §5.3 relative bar comparison, §5.4 universal relative extension","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"23caf939ad9955bcef38b5af543584ab892dd511091f5f3811b3dab68dcbaee5","roadmap":"ArithmeticKTheoryPartII","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: ArithmeticKTheoryPartII

This file documents the status of the ArithmeticKTheoryPartII roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two arithmetic facts about cyclotomic fields that Layer 2 needs are proved: split primes with prescribed signs (§2.3), and skew CM lines of every type with a prescribed ideal-class product (§2.4). The split extension category of §5.2 is also done. Layers 2 and 5 are otherwise open. Every other layer needs objects the library lacks, among them the symplectic K-theory spectrum, cyclotomic Bott classes, the Picard-to-K map and homology stability for Sp₂g(ℤ). None of those layers has begun.

### Named results

- **Split primes with prescribed signs** — in a cyclotomic field of odd prime-power level, every sign pattern at the real embeddings of the maximal real subfield is realized by a generator of a prime away from p that splits into two distinct conjugate primes. This is FGV's Lemma 4.8. It rests on the splitting law of the narrow Hilbert class field and Chebotarev, and holds more generally for CM fields that contain a root of unity of order greater than 2 and are ramified over their real subfield ([`exists_split_prime_with_signs`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/ClassFields/SplitPrimeWithSigns.html#TauCeti.NumberField.IsCMField.exists_split_prime_with_signs)).
- **Skew CM lines of every type with a prescribed ideal-class product** — in a cyclotomic field of odd prime-power level, every CM type and every nonzero fractional ideal L admit two skew CM lines of that type whose ideal classes multiply to [L][conj L]⁻¹. This is the §2.4 headline ([`exists_isSkewCMLine_pair_mul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.html#IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq)).
- **Hermitian lines changing one CM type into another** — in a CM field with a purely imaginary integer of prime norm, any two CM types differ by tensoring with a Hermitian line. The sign change happens at the ramified prime rather than at a split one ([`exists_spanSingleton_mul_mul_conjugateFractionalIdeal_eq_one_and_re_pos_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SignPrescription.html#TauCeti.NumberField.IsCMField.exists_spanSingleton_mul_mul_conjugateFractionalIdeal_eq_one_and_re_pos_iff)).
- **Morphisms of sectioned extensions are cocycle maps** — a morphism of extensions with chosen sections is the same thing as a kernel map that carries one cocycle to the other. This is the form in which §5.4 will read the universal extension off relative H₁ ([`SectionedExtension.homEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension.html#TauCeti.SectionedExtension.homEquiv)).

### Notable definitions and infrastructure

- **Skew CM lines** ([`IsSkewCMLine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SkewCMLine.html#TauCeti.NumberField.IsCMField.IsSkewCMLine)) encode a perfect rank-one skew-Hermitian lattice as a fractional ideal B together with a purely imaginary scalar δ for which (δ)·B·conj B is the inverse different. Their Bott classes are what Layer 3 must show span the symplectic K-group.
- **Conjugation of fractional ideals** ([`conjugateFractionalIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/FractionalIdeal.html#TauCeti.NumberField.IsCMField.conjugateFractionalIdeal)) is semilinear transport along complex conjugation, which is what lets "B·conj B" be written down.
- **The split extension category** C_k(G, H; M) ([`SectionedExtension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension.html#TauCeti.SectionedExtension)) consists of extensions whose kernel has trivial action, each with an H-equivariant section. Its identity extension is terminal, and initial when H = G.

### Roadmap coverage

**Layer 2 is partial.** §2.3 and §2.4 are done, headlines included. Still absent are §2.1, the module-level groupoids P⁺ and P⁻ of Hermitian coefficient lines in which the README states the §2.4 theorem, and §2.2, the trace-polarization realization functor. **Layer 5 is partial.** §5.2 is done. The CM reciprocity formula (§5.1), the relative bar comparison (§5.3) and the universal relative extension (§5.4) are absent. **Layers 0, 1, 3, 4, 6, 7 and 8 are untouched.** Searches of the library find no symplectic K-theory, no cyclotomic Bott or Picard-to-K classes, no homology stability for the symplectic block inclusion, no p-Hilbert class field or fixed-prime criterion, and no Bernoulli divisibility for ppav families.

## The frontier

- **Relative bar comparison and universal relative extension (§§5.3–5.4)**: what remains is the left-coefficient presentation of relative H₁(G, H; M), with its chain isomorphism to the inverse-action convention, and then the equivalence of the sectioned category with modules under H₁. These depend on the relative-homology interface of ArithmeticGaloisDuality R02.2.
- **Hermitian coefficient-line groupoids (§2.1)**: what remains is the groupoids P⁺ and P⁻ of invertible modules with perfect pairings, the identification of automorphisms with norm-one units, and a comparison with the fractional-ideal skew lines. With these in place, the §2.4 theorem can be restated for P⁻ objects, as the README phrases it.
- **Trace polarization and CM realization (§2.2)**: what remains is the functor from P⁻ to principally polarized CM abelian varieties. It needs §2.1 and the CM supplier's classification.
- **The p-Hilbert class field and the fixed-prime criterion (§7.7)**: the field `pHilbertClassField` that Suggested.lean defines is not yet in the library. Neither is the criterion that an involution restricting to complex conjugation fixes exactly one prime above p.
- **Symplectic K-theory itself**: Layers 1, 3, 4 and 6 all need a symplectic K-theory spectrum, which the README says the library lacks.
