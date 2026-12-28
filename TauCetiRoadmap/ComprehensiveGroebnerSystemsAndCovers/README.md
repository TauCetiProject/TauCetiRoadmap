# Roadmap: Comprehensive Gröbner systems and Gröbner covers

**Summary.** In a polynomial family, specializing the parameters can change the leading
monomials and even the number of polynomials in a reduced Gröbner basis. For a commutative
Noetherian coefficient ring and finitely many main variables with a fixed monomial order, build
a finite partition of the prime spectrum on which polynomial lists specialize to Gröbner bases.
Prove that a single finite subset of the input ideal can serve as a Gröbner basis after every
specialization to a field. For homogeneous ideals, prove that equality of fibre initial monomials
defines a finite locally closed partition, with a unique family of reduced Gröbner bases on each
stratum whose coefficients are regular functions. Use the homogeneous result and homogenization
of the ideal to obtain the Montes–Wibmer cover for arbitrary ideals.

The ordinary Gröbner-basis library supplies leading monomials, Buchberger's criterion and reduced
bases. Gröbner bases, affine semigroups and algebraic degenerations supplies the monic base-change
theorem. The prime-spectrum and localization libraries supply residue fields and the reduced
locally closed parameter spaces on which the bases vary.

Layer 1 builds specialization and parameter conditions. Layer 2 builds comprehensive systems and
bases by spreading out a basis and stratifying the parameter space. Layer 3 builds regular
families of reduced bases and their canonical covers. Layer 4 proves soundness of finite
certificates for polynomial parameter families over fields and shows that the systems
constructed in Layer 2 admit them.

## Conventions

- Use `MvPolynomial σ A` with finite main-variable type `σ`, and fix a Mathlib
  `MonomialOrder σ`. The coefficient ring `A` is commutative and Noetherian for the finiteness
  and cover theorems. A polynomial parameter family uses `A = MvPolynomial τ k` for a field
  `k` and a finite parameter type `τ`. In this presentation the order compares exponents in
  `σ`.
- For `p : PrimeSpectrum A`, write `κ(p)` for `p.asIdeal.ResidueField` and `Iₚ` for the
  extension of `I` along the coefficient map to `κ(p)`. Use the ideal of leading terms and
  the reduced-basis predicate of the ordinary library. Compare different fibres by the set of
  exponents of their leading monomials, an upper set under componentwise comparison. Its minimal
  elements are the leading exponents of the reduced basis. For the zero ideal this set of
  exponents is empty. For the unit ideal it contains the zero exponent and hence every exponent.
- Use total degree in the main variables for homogeneity. A locally closed subset of
  `Spec A` carries the reduced structure on the open subset of its closure. This convention
  also applies when `A` has nilpotents.

## Layer 1: Specialization and parameter conditions

### 1.1 Field-valued specializations and fibre ideals

Use the residue-field fibres of Wibmer's Introduction. His preliminaries reduce the base
modulo its nilradical. The fibre ideals here are formed over the original coefficient ring,
and their equality with the fibres after that reduction follows from the factorization below.

For a coefficient map `φ : A →+* B`, specialize polynomials by `MvPolynomial.map φ` and ideals
by `Ideal.map (MvPolynomial.map φ)`. Prove identity, composition, the formula for a spanned
ideal, and the coefficient-evaluation formula for `A = k[u]` and parameter tuples in any field
extension of `k`. Identify the polynomial quotient in the residue-field fibre with
`κ(p)[x]/Iₚ` using the existing polynomial quotient base-change equivalence.

For a map `φ : A →+* K` into a field, factor it uniquely through the residue field of
`ker φ`. Show that extending from that residue field to `K` transports the reduced basis,
its leading exponents and the normal form of each specialized polynomial. Deduce that a
family of candidate polynomial lists specializes to Gröbner bases at all primes exactly
when it does so for every field-valued specialization, keeping the same parameter conditions.

*Needs:* Mathlib `MvPolynomial.map`, `Ideal.map` and `Ideal.ResidueField`; Tau Ceti
`Ideal.tensorQuotientMvPolynomialEquiv` and the coefficient-extension and reflection lemmas for
Gröbner bases in `Groebner/Map.lean`.

### 1.2 Basic locally closed conditions

A basic condition `(a,s)`, with ideal `a ⊆ A` and `s ∈ A`, denotes `V(a) ∩ D(s)`.
Define membership at a prime and at a field-valued specialization using the kernel from §1.1.
Use the coefficient ring `(A/a)[1/s̄]` on this chart, and prove its universal property, the
identification of its prime spectrum with the condition and the induced maps to the residue
fields on the condition. State these facts with arbitrary `a` and identify the reduced chart
by replacing `a` by its radical. Prove the intersection formula `(a+b,st)`, then describe the
complement as `V(s) ∪ ⋃ D(aᵢ)` for generators `aᵢ` of `a`. Give the finite disjoint refinement
lemma for a finite collection of these conditions over a Noetherian ring, by splitting on zero
versus nonzero for the elements occurring in their presentations.

*Needs:* §1.1; Mathlib prime-spectrum zero loci, basic opens, quotient and away localization,
Noetherian ideals and constructible sets.

**Check.** The condition `(a,s)` is empty exactly when the image of `s` is nilpotent modulo
`a`. In particular `V(s²) ∩ D(s)` is empty.

## Layer 2: Comprehensive systems and bases

### 2.1 Spreading out a monic basis

Let `B` be a Noetherian domain, `L = Frac B`, and `J ⊆ B[x]`. Starting with the finite
reduced basis of the extended ideal over `L`, find a nonzero `s ∈ B` so that this basis
lifts to a reduced basis of the extended ideal over `B[1/s]`. Clear the finitely many
denominators both in the coefficients and in expressions of the basis elements in terms of
generators of `J`. Use injectivity of `B[1/s] → L` to reflect the reduced-basis condition.
For each basis element produce a numerator in `J` whose image on the chart is a power of
`s` times the monic element. Record that any further coefficient map to a nontrivial ring
preserves the monic basis and its leading exponents.

*Needs:* §1.2, GroebnerGeometry §1.12; Mathlib fraction rings and away localization;
Tau Ceti existence, finiteness and injective reflection of reduced Gröbner bases.

### 2.2 Finite disjoint systems

A system for `I` consists of finitely many basic conditions, each carrying a finite subset
of `I` whose image is a Gröbner basis of `Iₚ` at each prime of that condition. Define
coverage and disjointness and prove restriction to a subcondition, common refinement, and
invariance under replacing a defining ideal by its radical. Allow the empty list on a
zero fibre. A system on the full spectrum is comprehensive.

The induction below uses a dense open in one irreducible component at a time. Compare
Wibmer's proof of Theorem 11, which uses the generic parametric opens of all the components
at each step.

Prove existence of a disjoint comprehensive system with constant leading exponents for
the displayed polynomials on each branch. Keep a reduced monic basis over the chart as
well as the polynomial numerators in `I`. For a nonempty closed remainder `Z`, choose
one irreducible component `V(p)` and a principal open of `Z` meeting that component
and missing all other components. Obtain this open by taking an element in each other
minimal prime outside `p` and multiplying. Apply §2.1 over `A/p`, intersect with the
open where its denominator is invertible, and lift the branch numerators from the image
of `I` to `I`. The complement of the resulting chart in `Z` is strictly smaller
and closed. Use Noetherian induction on closed subsets, with the empty spectrum as the
base case. Deduce finiteness and constructibility of the leading-exponent classes.

*Needs:* §§1.1–1.2, §2.1; Mathlib irreducible components of a Noetherian spectrum
and their minimal primes.

### 2.3 A single comprehensive Gröbner basis

A comprehensive Gröbner basis is a finite subset `G ⊆ I` whose image is a Gröbner
basis of `Iₚ` at every prime. Show that taking the union of the polynomial lists
of a comprehensive system produces such a basis. On each fibre all the additional
polynomials belong to the fibre ideal, and the corresponding branch already generates
its ideal of leading terms. Show closure under adjoining finitely many members of
`I` and deduce that the comprehensive basis can also generate `I` over `A`
by adjoining a finite generating set. Prove preservation under a change of parameter
ring `A → B`, for the extended ideal and the coefficientwise image of the basis, by
using §1.1 on the composite field-valued specialization.

See Wibmer, Definition 11 and the construction of a comprehensive basis from a cover just
before Definition 12. The present construction uses the polynomial lists of a disjoint system.

*Needs:* §§1.1, 2.2; Mathlib Noetherianity of a finite polynomial ring;
Tau Ceti `MonomialOrder.IsGroebnerBasis.mono`.

**Check.** For `A = k[a,b]` and `I = (a x,b x)`, the pair `{a x,b x}` is comprehensive.
The reduced bases are `{x}` away from `V(a,b)` and empty on `V(a,b)`. A polynomial
that specializes to `x` on `Spec A ∖ V(a,b)` has `x`-coefficient `1` at the
generic point, whereas the `x`-coefficient of each `g ∈ I` belongs to `(a,b)`.

## Layer 3: Gröbner covers and their canonical strata

### 3.1 Reduced bases with regular coefficients

Use Wibmer, Definition 1 and Theorems 2–3, for parametric sets, uniqueness and restriction,
and his Definitions 3 and 10 for covers of the spectrum and of locally closed subsets.

For a nonempty locally closed `S`, take `A/a` with `a` the radical ideal of its closure,
and restrict the structure sheaf of `Spec (A/a)` to the corresponding open. Define a
parametric reduced basis on `S` as a finite family of polynomials over its ring of regular
functions, indexed by distinct, pairwise nondividing leading exponents with leading
coefficients one. Require that it restricts on every basic chart in `S` to a reduced
basis of the extended ideal on that chart. Equivalently, give the basis on a finite
basic-open cover of `S`, with compatible restrictions on intersections.

Construct restriction to locally closed subsets with their reduced structure, and
evaluation in residue fields and all their field extensions. Prove gluing and uniqueness
on a fixed stratum. For gluing, index by the common leading exponents and glue each coefficient.
A finite chart cover bounds the union of the supports for each polynomial. For the
locality assertion about ideals, use that membership in a submodule can be checked
after localizing on a principal-open cover, applied to the quotients by the extended
ideal and by the span of the basis. Check reducedness and leading exponents by the
same local test for coefficients. Show that agreement at all points implies equality
of two such families, using injectivity of evaluation into the product of residue
fields on reduced affine charts. Define a Gröbner cover as a finite cover by such
strata and bases, with the disjoint case as a property. Turn §2.2 into a disjoint
Gröbner cover and prove pointwise agreement between any two covers on a common refinement.

*Needs:* §§1.1–1.2, §2.2, GroebnerGeometry §1.12; Mathlib structure sheaf, basic-open
localization and vanishing of the nilradical in reduced rings; Tau Ceti uniqueness
of the reduced monic basis.

**Check.** For `A = k[ε]/(ε²)` and `I = (εx)`, the single fibre ideal is zero.
Over the reduced chart `k` its reduced basis is empty. The ideal over `A` is nonzero
and all its coefficients belong to `(ε)`, so it admits no reduced monic basis over `A`.

### 3.2 The homogeneous canonical cover

Let `I` be homogeneous. Prove that each class of primes with the same leading-exponent
set is locally closed and carries a parametric reduced basis. These classes and their
bases form the unique disjoint cover with one stratum per realized leading-exponent set.

This is the prime-spectrum statement of Wibmer, Theorem 12. Montes–Wibmer, Theorems 7–8
(pp. 1397–1398), state the polynomial-parameter version on points over an algebraic closure.
Here the base can be any commutative Noetherian ring, with the reduced structure used on
each stratum.

By §2.2, only finitely many leading-exponent sets occur. Choose
finitely many degrees that distinguish them, taking one exponent in the symmetric
difference for each pair of distinct sets. In each selected degree, order the finitely
many monomials decreasingly. Form the matrix with columns the monomial multiples in
that degree of a finite homogeneous generating set. Obtain this set by taking the
homogeneous components of finitely many generators. Prove that the rank of the
projection to the first `j` rows of the fibre matrix counts the leading monomials
among those `j` rows and hence determines the leading exponents in that degree.
The locus of a given rank is locally closed by the minors. Intersect these finitely
many rank loci to obtain each class.

On the reduced structure of a class, use this same matrix in the degrees of the
minimal leading exponents. For each degree, take the rows of the leading exponents
in that degree. The projection of the fibre column space onto these rows is an
isomorphism. Invert a full-rank minor on these rows to lift the reduced basis vector
for each minimal exponent, prescribing its coefficients on those rows as a coordinate
vector. All coefficients above its leading exponent and all other coefficients on
leading-exponent rows vanish. The fibre assertions imply the coefficient identities
on the reduced chart. The lifts belong to the extended ideal there by their column
representations. Divide by the monic lifts and use reducedness of the chart to show
that a remainder of any element of the extended ideal vanishes, since it vanishes
in every fibre. This proves the chart basis condition. Glue by §3.1.

*Needs:* §2.2, §3.1; Mathlib homogeneous components and homogeneous ideals, finite
matrix ranks over fields, determinants and basic opens; Tau Ceti rank tests by minors.

### 3.3 The canonical cover for an arbitrary ideal

Use the construction of Montes–Wibmer, Lemma 9, Proposition 10 and Definition 11
(pp. 1398–1399), over the prime spectrum of the Noetherian coefficient ring.

Adjoin a variable `t` and use the order that compares the original monomials first.
For equal original monomials, the larger exponent of `t` gives the larger extended monomial.
Use the total-degree homogenization of `I` as an ideal, generated by the homogenizations
of all elements of `I`.
Use Tau Ceti's ideal homogenization in finite coordinates and transport by renaming.
Prove that the extended order is a monomial order, and that setting `t = 1`
preserves the leading coefficient of a nonzero homogeneous polynomial and
projects its leading exponent to the original variables.

Apply §3.2 to the homogenized ideal over `A`. On each basic chart in a stratum,
dehomogenize the homogeneous monic Gröbner basis. Prove that the resulting polynomials
are a monic Gröbner basis of the extended original ideal. For this, lift any element
of the dehomogenized ideal to the homogeneous ideal and multiply its homogeneous
components by powers of `t` to give them one common degree before summing. The
leading-exponent comparison then gives divisibility by one of the dehomogenized
leading monomials. Minimize and reduce the resulting basis on the charts, then glue
by uniqueness. The resulting disjoint cover is the Montes–Wibmer cover, with strata
determined by the homogeneous family. Prove agreement with §3.2 for homogeneous
input. Use the fibres of the homogenized ideal formed over `A` in this construction.

*Needs:* §§3.1–3.2; Mathlib monomial orders and homogeneous components; Tau Ceti
`Ideal.homogenization`, `Ideal.map_dehomogenize_homogenization` and reduction of monic
Gröbner bases.

**Check.** Specializing the homogenization of `a x + 1` at `a = 0` gives `t`.
Homogenizing the specialized polynomial gives `1` (Montes–Wibmer, remark after Definition 11).

## Layer 4: Finite certificates for explicit systems

### 4.1 Certificates for parameter conditions

For a polynomial parameter ring over a field, present each condition by a finite list
of equations and one inequation. Identify `A[z]/(a, zs−1)` with `(A/a)[1/s̄]`.
A coefficient equality certificate expresses the difference of two representatives as a
combination of the displayed relations in the polynomial presentation. A polynomial equality
certificate consists of these identities for the finitely many coefficients in the union
of the two representatives' supports. Prove soundness and existence for both kinds of equality.

A disjointness certificate witnesses emptiness of each pairwise intersection. A coverage
certificate witnesses emptiness of each basic condition in the finite intersection of
complements expanded using §1.2. In both cases an emptiness witness is an expression of
`1` in the ideal of the corresponding presentation. Prove soundness and existence of
these witnesses using that a nonzero commutative ring has a prime ideal.

*Needs:* §1.2; Mathlib the universal property of a polynomial ring and finite ideal
spans.

### 4.2 Certificates for branch bases

For each chart, a branch certificate specifies a finite polynomial list with leading
coefficients one and tail supports reduced with respect to the declared leading monomials.
It gives expressions of the list in terms of the specialized input generators and of the
input generators in terms of the list. For each S-pair it provides a leading-term reduction
chain to zero. A step specifies an exponent with zero coefficients at all higher exponents,
and a basis leading monomial dividing it. The update subtracts the corresponding monomial
multiple times the coefficient at the selected exponent. The step is the identity if that
coefficient is zero. All chart equalities are witnessed as in §4.1, including the vanishing
of coefficients outside the declared support. For each basis element the certificate gives
a numerator expressed in terms of the original input generators and an identity on the chart
equating the numerator's image to the monic element times a recorded power of the denominator.

Prove that branch, coverage and disjointness certificates imply that the displayed
polynomial numerators form a disjoint comprehensive system and give the corresponding
field-specialization statements. Prove that the charts and bases from §2.2 admit these
certificates, using termination of monic division for S-pairs and the two-sided generation
identities.

*Needs:* §§2.1–2.2, §4.1, GroebnerGeometry §§1.11–1.12; Tau Ceti Buchberger's criterion.

## Worked examples

- For `I = (a x+y)` and lexicographic `x > y` over `ℚ`, give a certificate in the
  sense of §§4.1–4.2 for the branches `D(a), V(a)`. Both polynomial branches use `a x+y`,
  whose images are `a(x+y/a)` and `y`. The reduced bases are `{x+y/a}` and `{y}`.
  The identity `1 = za − (za−1)` certifies that `V(a) ∩ D(a)` is empty.
- For `I = (a x+1,b x+1)` over `k[a,b]`, the unit initial ideal occurs on
  `D(a−b) ∪ V(a,b)`. This set is dense, and every open containing `(a,b)` also
  contains the generalization `(a−b)`, where the fibre ideal is proper. Thus this
  leading-exponent class fails to be locally closed. In §3.3 the homogenized ideal is
  `(a x+t,a−b)`, since its quotient is `k[a,x]` with `t` mapping to `−a x` and it is
  therefore saturated by `t`. The three strata are `D(a−b)`, `V(a−b) ∩ D(a)` and
  `V(a,b)`. Their reduced bases after dehomogenization are `{1}`, `{x+1/a}` and `{1}`.
- Over `ℤ`, verify the comprehensive system for `(2x)`. Its basis is `{x}`
  in the residue fields on `D(2)` and empty on `V(2)`.

## Scope and ownership

This roadmap owns field specialization of parametric polynomial ideals, comprehensive
systems and bases, regular families of reduced bases, and certificates for explicit
systems over polynomial rings with field coefficients. [GroebnerGeometry] owns ordinary
Gröbner bases, division, normal forms and monic base change. The existence theorems
for systems, bases and covers in Layers 2–3 hold over all Noetherian coefficient rings.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial`, `MvPolynomial.map`, `MonomialOrder`, homogeneous components and
  homogeneous ideals, `Ideal.map`, `Ideal.map_span`, `Ideal.map_map` and
  Noetherianity for polynomial rings in finitely many variables.
- `PrimeSpectrum.zeroLocus`, `PrimeSpectrum.basicOpen`, constructible sets,
  irreducible components and `Ideal.ResidueField` with its coefficient map.
  Use `Ideal.algebraMap_residueField_eq_zero` to express vanishings at a prime.
  Use quotient and away-localization universal properties, and the identification
  of the structure sheaf on basic opens with away localization.
- Finite matrices over fields and determinants for the rank tests of §3.2.

### From Tau Ceti

- `Ideal.tensorQuotientMvPolynomialEquiv` for extension of a polynomial quotient.
- `MonomialOrder.IsGroebnerBasis`, its extension by redundant generators
  `IsGroebnerBasis.mono`, Buchberger's criterion
  `isGroebnerBasis_span_iff_isRemainder_sPolynomial_zero`, and the existence,
  finiteness and uniqueness API for `IsReducedGroebnerBasis`. In `Groebner/Map.lean`,
  use `isGroebnerBasis_map_iff`, `isReducedGroebnerBasis_map_iff`,
  `IsReducedGroebnerBasis.map`, `IsGroebnerBasis.standardMonomials_map` and
  `IsGroebnerBasis.normalForm_map` for injective coefficient maps.
- `Ideal.homogenization`, `Ideal.map_dehomogenize_homogenization` and
  `TauCeti.dehomogenize` in the finite-coordinate polynomial library.
- `Matrix.le_rank_iff_exists_det_submatrix_ne_zero` and
  `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` for the rank loci of §3.2.

### From GroebnerGeometry

- [GroebnerGeometry] §1.11 supplies the monic division chains and their terminal
  remainder property. §1.12 supplies preservation of monic and reduced bases
  and their standard monomials along arbitrary coefficient maps to a nontrivial ring.

## References

- Volker Weispfenning, *Comprehensive Gröbner bases*, J. Symbolic Comput. 14 (1992),
  1–29. [Paper](https://doi.org/10.1016/0747-7171(92)90023-W)
- Michael Wibmer, *Gröbner bases for families of affine or projective schemes*, J. Symbolic
  Comput. 42 (2007), 803–834. The locators above follow the preprint numbering.
  [arXiv:math/0608019v1](https://arxiv.org/abs/math/0608019v1)
- Antonio Montes and Michael Wibmer, *Gröbner bases for polynomial systems with parameters*,
  J. Symbolic Comput. 45 (2010), 1391–1425.
  [Publisher DOI](https://doi.org/10.1016/j.jsc.2010.06.017)
- Lean background for ordinary bases and remainders. [Lean Zulip discussion](https://leanprover-community.github.io/archive/stream/217875-Is-there-code-for-X%3F/topic/Gr.C3.B6bner.20bases.html)
  · [Mathlib's `MonomialOrder.div_set`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/RingTheory/MvPolynomial/Groebner.html#MonomialOrder.div_set)
  · [Guo, Shen, Liu and Zhi on the WuProver formalization](https://arxiv.org/abs/2602.12772)

[GroebnerGeometry]: ../GroebnerGeometry/README.md
