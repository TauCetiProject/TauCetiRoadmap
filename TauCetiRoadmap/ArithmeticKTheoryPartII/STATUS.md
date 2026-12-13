<!--tauceti-status:v1 {"roadmap":"ArithmeticKTheoryPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"§2.1 Hermitian coefficient-line groupoids, §2.2 CM realization functor, §2.3 exists_split_prime_with_signs","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"§5.1 groupoid CM reciprocity formula, §5.3 relative bar comparison, §5.4 universal relative extension","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"7d481cbb15f17c44c6994769992c17091e5092309e983f57775389fb17062137","roadmap":"ArithmeticKTheoryPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ArithmeticKTheoryPartII

This file documents the status of the ArithmeticKTheoryPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §2.4's CM-line headline is proved, and so is the split extension category of §5.2. Layers 2 and 5 are otherwise open. Every other layer needs objects the library lacks, including the symplectic K-theory spectrum, cyclotomic Bott classes, the Picard-to-K map and homology stability for Sp₂g(ℤ), and none of these layers has begun.

### Named results

- **Skew CM lines of every type with a prescribed ideal-class product** — in a cyclotomic field of odd prime-power level, every CM type and every nonzero fractional ideal L admit two skew CM lines of that type whose ideal classes multiply to [L][conj L]⁻¹. This is the §2.4 headline ([`exists_isSkewCMLine_pair_mul_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.html#IsCyclotomicExtension.Rat.exists_isSkewCMLine_pair_mul_eq)).
- **Hermitian lines changing one CM type into another** — in a CM field with a purely imaginary integer of prime norm, any two CM types differ by tensoring with a Hermitian line. The sign change happens at the ramified prime rather than at a split one ([`exists_spanSingleton_mul_mul_conjugateFractionalIdeal_eq_one_and_re_pos_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SignPrescription.html#TauCeti.NumberField.IsCMField.exists_spanSingleton_mul_mul_conjugateFractionalIdeal_eq_one_and_re_pos_iff)).
- **Skew CM lines on cyclotomic integers** — in a CM cyclotomic field of level p^(k+1), with η² = ζ^(p^k), the ring of integers with scalar (η − η⁻¹)/p^(k+1) is a skew CM line, so the inverse different has a purely imaginary generator ([`IsPrimitiveRoot.isSkewCMLine_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Cyclotomic/SkewCMLine.html#IsPrimitiveRoot.isSkewCMLine_one)).
- **Tensoring a skew CM line with a Hermitian line** — multiplying the ideal by X and the scalar by a conjugation-fixed t with (t)·X·conj X = 1 gives another skew CM line. Its type is preserved when t is totally positive ([`IsSkewCMLine.mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SkewCMLine.html#TauCeti.NumberField.IsCMField.IsSkewCMLine.mul)).
- **Morphisms of sectioned extensions are cocycle maps** — a morphism of extensions with chosen sections is the same thing as a kernel map that carries one cocycle to the other. This is the form in which §5.4 will read the universal extension off relative H₁ ([`SectionedExtension.homEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension.html#TauCeti.SectionedExtension.homEquiv)).

### Notable definitions and infrastructure

- **Skew CM lines** ([`IsSkewCMLine`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/SkewCMLine.html#TauCeti.NumberField.IsCMField.IsSkewCMLine)) encode a perfect rank-one skew-Hermitian lattice as a fractional ideal B and a purely imaginary scalar δ with (δ)·B·conj B equal to the inverse different. Their Bott classes are what Layer 3 must show span the symplectic K-group.
- **Conjugation of fractional ideals** ([`conjugateFractionalIdeal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/CMField/FractionalIdeal.html#TauCeti.NumberField.IsCMField.conjugateFractionalIdeal)) is semilinear transport along complex conjugation and makes "B·conj B" expressible.
- **The split extension category** C_k(G, H; M) ([`SectionedExtension`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/TrivialKernelExtension.html#TauCeti.SectionedExtension)) consists of extensions with trivial action on the kernel and an H-equivariant section. It comes with the cocycle, the splitting V ≅ M × T with twisted action, and the identity extension, which is terminal, and initial when H = G.

### Roadmap coverage

**Layer 2 is partial.** §2.4 is done, headline included. §2.1, the module-level groupoid of Hermitian coefficient lines in which the README states that headline, is absent. So is §2.2, the trace-polarization realization functor. §2.3, split primes with prescribed signs, is also absent, and §2.4 no longer depends on it. **Layer 5 is partial.** §5.2 is done. The CM reciprocity formula (§5.1), the relative bar comparison (§5.3) and the universal relative extension (§5.4) are absent. **Layers 0, 1, 3, 4, 6, 7 and 8 are untouched.** Searches of the library find no symplectic K-theory, no cyclotomic Bott or Picard-to-K classes, no homology stability for the symplectic block inclusion (the inclusion itself exists), no fixed-prime criterion for p-Hilbert fields and no Bernoulli divisibility for ppav families.

## The frontier

- **Relative bar comparison and universal relative extension (§§5.3–5.4)**: still needed are the left-coefficient presentation of relative H₁(G, H; M) with its chain isomorphism to the inverse-action convention, and then the equivalence of the sectioned category with modules under H₁. These depend on the relative-homology interface of ArithmeticGaloisDuality R02.2. §5.2's cocycle description is ready.
- **Hermitian coefficient-line groupoids (§2.1)**: still needed are the groupoids P⁺ and P⁻ of invertible modules with perfect pairings, the identification of automorphisms with norm-one units, and a comparison with the fractional-ideal skew lines. With these, the §2.4 theorem can be stated for P⁻ objects, as the README phrases it.
- **Split primes with prescribed signs (§2.3)**: the target is `exists_split_prime_with_signs`. It is no longer needed for §2.4 but is still one of the roadmap's stated facts. It needs the narrow Hilbert class field with its Artin isomorphism and Chebotarev.
- **Trace polarization and CM realization (§2.2)**: still needed is the functor from P⁻ to principally polarized CM abelian varieties. It needs §2.1 and the CM supplier's classification.
- **Symplectic K-theory itself**: Layers 1, 3, 4 and 6 all need a symplectic K-theory spectrum, which the README says the library lacks.
