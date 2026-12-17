# Roadmap: fusion categories over arbitrary fields

**Summary.** This roadmap removes the algebraically closed and split-simple hypotheses from the
finite semisimple part of Tau Ceti's tensor-category theory. Over a general perfect field, the
endomorphism algebra of a simple object is a finite-dimensional division algebra, and the
coefficient of the tensor unit in `X ⊗ Xᵛ` is its dimension over the ground field. Consequently
the Grothendieck ring is a weak based ring: the diagonal coefficient need not be one. Scalar
extension can split a simple object and can create new simple classes.

The concrete endpoint is the example singled out in [EGNO] §4.16. If a finite semisimple rigid
tensor category over a characteristic-zero field has two simple classes `1, X` and
`[X]² = n[1]`, then `n = 4ᵐ`. Every `4ᵐ` occurs over a suitable characteristic-zero field,
whereas over a number field or over `ℝ` only `n = 1` and `n = 4` occur. The classification is
expressed through the two-torsion Brauer class of the central division algebra `End(X)` and the
two possible associators after passage to an algebraic closure.

Layers 0–1 build weak based rings and the nonsplit Grothendieck-ring interface. Layer 2 constructs
scalar extension and records exactly how simple objects split. Layer 3 constructs and classifies
the rank-two examples. Layer 4 proves the arithmetic restrictions and supplies explicit real,
quaternionic, and generic examples. The roadmap does not replace the split F-matrix theory of
PresentationsOfMonoidalCategories; it supplies the nonsplit input that roadmap deliberately
excludes.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope and authorized
publication. The draft was **aided by Muse Spark and Codex**, using the sources listed below.
The mathematical source for the classification is Etingof–Gelaki [EG]; [EGNO] §4.16 is the
book-level target.

## Conventions and scope

- `k` is a perfect field unless a stronger hypothesis is stated. A finite semisimple `k`-linear
  category is abelian, has finite-dimensional Hom spaces and finitely many simple classes, and
  every object is a finite direct sum of simples.
- A simple object `S` is **split** when the scalar map `k → End(S)` is an isomorphism. A category
  is split when all its simple objects are split. No algebraic closedness is built into this
  definition.
- A multifusion category is finite semisimple, rigid and monoidal with bilinear tensor product;
  its unit may be nonsimple. A fusion category additionally has simple unit. In the rank-two
  part the unit is split, so `End(1) = k`.
- Scalar extension from `k` to `K` means extension on Hom spaces followed by additive and
  idempotent completion. It is not merely tensoring the existing Hom spaces: a simple object may
  decompose after extension.
- The **weight** of a simple `S` is `dimₖ End(S)`. The weak based-ring identity uses this full
  dimension, not the degree `√dimₖ End(S)` of a central division algebra.
- The rank-two ring `R_n` has basis `1, x`, involution `xᵛ = x`, and multiplication `x² = n·1`.
  A categorification is marked by an identification of these basis classes with `1` and `X`.
  Unmarked equivalence is obtained only after forgetting that identification.
- Characteristic two is excluded from the `±` associator classification. Positive-characteristic
  analogues and the general `R_{p,r}`, `S_k`, `T_k`, and `S_{a,b}` families of [EG] are outside
  this roadmap; they require a separate roadmap rather than an unverified final layer here.

## Layer 0: positive bases and weak based rings

### 0.1 Positive integral bases

On an existing ring `A`, define a positive integral basis to be a `ℤ`-basis whose multiplication
structure constants and unit coordinates are nonnegative. Define its structure coefficients and
the unit-support functional `τ`. Prove invariance under basis-preserving ring equivalence and the
coordinate formulas needed below. The basis index may be infinite here.

Port the mathematically relevant interface of CatLib's `PositiveBasis`; do not import CatLib as a
dependency. The Tau Ceti definition must use Mathlib's `Basis` and `Finsupp` APIs and must not bundle
a second ring structure on `A`.

*Needs:* Mathlib `Basis`, `Finsupp`, ordered integers, and `AddEquiv`/`RingEquiv`. Source: [EGNO]
Definitions 3.1.1 and 3.1.3.

### 0.2 Based duality and weak weights

Define a basis permutation `i ↦ iᵛ` induced by a ring anti-isomorphism `A ≃+* Aᵐᵒᵖ`. A weak
based ring has positive integer weights `d_i` and satisfies
`τ(b_i b_j) = d_i` when `i = jᵛ`, and zero otherwise. Define ordinary based rings as the
weight-one specialization and give the canonical conversion to weak based rings.

Prove that the weights are preserved by weak-based-ring equivalences, that `d_i = d_{iᵛ}`, and
that tensor products multiply weights. Keep finiteness and unitality as separate predicates:
multifusion means a finite basis, while fusion also asks that the unit be a basis vector.

*Needs:* 0.1. Source: [EGNO] §3.1 and §3.8; [EG] §4.1.

[BasedRingsAndFusionGradings](../BasedRingsAndFusionGradings/README.md) §0.3 owns the weaker
`DualPositiveRingData` interface used for transitivity in a finite tensor category: it does not
require an involution or the exact diagonal weights. This section owns the literal weak-based-ring
structure and proves the comparison which forgets it to `DualPositiveRingData`; it does not
duplicate that roadmap's Perron, grading, or central-series theory.

### Checks

- The group ring basis has every weight equal to one.
- The basis `1, x` with `x² = 4` and `xᵛ = x` has weights `1, 4`; treating it as an ordinary
  based ring must fail.
- Tensoring weak based rings of weights `d_i` and `e_j` gives weight `d_i e_j`, not their sum.

## Layer 1: nonsplit finite semisimple categories

### 1.1 Split simples and their division endomorphisms

Define split objects and split finite semisimple categories through bijectivity of the scalar map
to the endomorphism algebra. For every simple object `S`, prove Schur's lemma in the form that every
nonzero endomorphism is invertible. Package `End(S)` as a finite-dimensional division `k`-algebra.
For a split simple, identify it with `k` as a `k`-algebra.

Prove invariance under linear equivalence and duality. For a rigid category, identify
`End(Sᵛ) ≃ End(S)ᵐᵒᵖ`, including the scalar action; this gives equality of the two weights.

*Needs:* PivotalSpherical §§3.1–3.4 for scalar endomorphisms and simple decomposition, except that
splitness is no longer assumed globally; Mathlib `DivisionRing`, `Module.Finite`, and categorical
duality. Source: [EGNO] §1.8 and §4.16.

### 1.2 Multiplicity of the tensor unit

For a simple object `S` in a finite semisimple rigid category with split simple unit, construct the
linear equivalence
`(1 ⟶ S ⊗ Sᵛ) ≃ₗ End(S)` induced by rigidity. Prove that the multiplicity of `1` in
`S ⊗ T` is zero unless `T ≅ Sᵛ`, and in the latter case is `dimₖ End(S)`.

The statement is about the multiplicity in a semisimple decomposition, not merely the dimension
of one Hom space. Prove its independence of representatives of simple classes.

*Needs:* 1.1; PivotalSpherical's finite semisimple and simple-class APIs; rigid Hom equivalences.
Source: [EG] Proposition in §4.1; [EGNO] §4.16.

### 1.3 The weak Grothendieck ring

Equip the split Grothendieck group of a finite semisimple rigid category with the positive basis of
simple classes, duality involution, and weights `S ↦ dimₖ End(S)`. Prove all weak based-ring
axioms using 1.2. Show that it is an ordinary based ring when the category is split, and conversely
that weight one for every simple forces splitness.

Prove functoriality for linear tensor equivalences. An arbitrary tensor functor need not map simple
objects to simple objects and therefore does not induce a basis-preserving map.

*Needs:* Layer 0, 1.1–1.2; PivotalSpherical's `SplitK0` multiplication and fusion-coefficient
interfaces, generalized so that they do not presuppose split simples.

### Checks

- Finite-dimensional real representations of `C₃` contain the two-dimensional rotation simple,
  whose endomorphism algebra is `ℂ`; its weight is two and it splits into two characters over `ℂ`.
- A quaternionic real simple has endomorphism algebra `ℍ` and weight four, not two.
- Over an algebraically closed field every finite-dimensional division algebra is the field, so
  Layer 1 specializes to the existing split theory.

## Layer 2: scalar extension and splitting

### 2.1 Scalar extension of finite linear categories

For a field extension `k → K`, construct scalar extension of a finite semisimple `k`-linear
category by extending Hom spaces and then taking its additive Karoubi envelope. Give the universal
property for `k`-linear functors to idempotent-complete `K`-linear categories, and prove comparison
with scalar extension of a finite-dimensional algebra module model.

Construct the monoidal and rigid structures under scalar extension, and prove compatibility with
duals, tensor equivalences, towers of fields, and finite Deligne products. The tower comparison is
a coherent equivalence, not definitional equality.

*Needs:* FiniteTensorAndExactModuleCategories §§0.1–0.4 for finite algebra models and Deligne
products; Mathlib scalar extension and idempotent completion. Source: [EG] §3.1; [EGNO] §4.16.

### 2.2 Splitting a simple object

For a perfect base field and a finite separable splitting extension of `End(S)`, decompose the
scalar extension of a simple `S` into simple summands. Relate the orbit size, common multiplicity,
and endomorphism division algebra to the Wedderburn decomposition of
`K ⊗[k] End(S)`. Prove that all simple endomorphism algebras become scalar after extension to an
algebraic closure.

State separately the absolutely semisimple variant over a nonperfect field, requiring separability
of all simple endomorphism algebras. Do not assert that arbitrary scalar extension preserves
semisimplicity without this hypothesis.

*Needs:* 2.1; RepresentationTheory/SemisimpleAlgebras §§4.1–4.3 and §6.2; finite Galois
theory. Source: [EG] §3.1; [EGNO] §4.16.

### 2.3 Grothendieck data under scalar extension

Construct the decomposition map on Grothendieck groups and prove that it intertwines products and
duality. For a simple `S`, express its image as a common multiplicity times the sum over one Galois
orbit of absolutely simple objects. Recover the weak weight from that multiplicity and orbit data.

This map is generally not a based-ring homomorphism: one source basis vector may split into several
target basis vectors. Record the exact criterion under which it is basis preserving.

*Needs:* 1.3, 2.1–2.2.

## Layer 3: the rank-two weak fusion rings

### 3.1 The ring `R_n` and its categorical consequences

Construct `R_n` as a weak fusion ring with basis `1, x`, `xᵛ = x`, and `x² = n·1`. For any
marked categorification with nontrivial simple `X`, prove `End(X)` is a central division algebra
`Q`, `Q ≃ₖ Qᵐᵒᵖ`, and `dimₖ Q = n`. After scalar extension to an algebraic closure,
prove `X` becomes `ℓ` copies of one invertible object of order two and `n = ℓ²`.

Do not infer centrality merely from Schur's lemma; derive it from the tensor constraints and the
single nontrivial simple class, or retain centrality as an explicit hypothesis until that proof is
available.

*Needs:* Layers 1–2; RepresentationTheory/SemisimpleAlgebras §§4.1–4.4. Source: [EG] Theorem
4.3(i), proof.

### 3.2 Construction from a two-torsion division algebra

Given a finite-dimensional central division `k`-algebra `Q` with Brauer class of order dividing two,
construct the two marked tensor categories `D_Q^+` and `D_Q^-`. Their simple classes are `1, X`,
`End(X) ≃ₖ Q`, and `[X]² = (dimₖ Q)[1]`; after algebraic closure they become the two
associator classes of `Vec_{C₂}`.

Prove rigidity, the pentagon, independence of the chosen splitting data, and equivalence
classification. The signs coincide in characteristic two, which is why that characteristic is
excluded here. For `Q = k`, recover the two pointed categories over `C₂`.

*Needs:* 3.1; RepresentationTheory/SemisimpleAlgebras §6.1–6.2; PivotalSpherical's `Vec^ω_G`
construction and its equivalence classification. Source: [EG] Theorem 4.3(i)–(ii).

### 3.3 Classification

Prove that every marked categorification of `R_n` is equivalent to exactly one `D_Q^±`, up to
algebra equivalence of `Q` and the stated associator class. Prove the corresponding unmarked
classification and identify its automorphisms. Keep the equivalence relation explicit: equality of
Brauer classes is upgraded to equivalence of their division representatives using
RepresentationTheory/SemisimpleAlgebras §6.1.

*Needs:* 3.1–3.2. Source: [EG] Theorem 4.3(i)–(ii).

## Layer 4: arithmetic restrictions and examples

### 4.1 Prime support of index and period

For a finite-dimensional central division algebra `Q`, define the period as the order of `[Q]` in
the Brauer group and identify the index with `deg(Q)`. Prove that period and index have the same
prime divisors. Deduce that a two-torsion class has `deg(Q) = 2ᵐ`, hence
`dimₖ Q = 4ᵐ`.

This is supplied by the new
[RepresentationTheory/SemisimpleAlgebras](../RepresentationTheory/SemisimpleAlgebras/README.md)
§6.5 target added with this roadmap; it is not present in the pinned Tau Ceti library and must not
be cited as already implemented.

*Needs:* RepresentationTheory/SemisimpleAlgebras §§6.1–6.3 and primary decomposition for
central simple algebras. Source: Brauer's theorem as used in [EG] Theorem 4.3(iii).

### 4.2 Existence of every fourth power

For algebraically independent variables `a_i,b_i`, construct the tensor product of the generic
quaternion algebras `(a_i,b_i)` over `ℂ(a₁,…,aₘ,b₁,…,bₘ)` and prove it is a division algebra
of dimension `4ᵐ` whose Brauer class has order two. Apply 3.2 to obtain a categorification of
`R_{4ᵐ}`. Include the cases `m = 0` and `m = 1` explicitly.

*Needs:* 3.2; generic quaternion division algebras and tensor-product independence in the Brauer
group. Source: [EG] Theorem 4.3(vi).

### 4.3 Number fields and the real field

For a number field, use Albert–Brauer–Hasse–Noether to prove that a division representative of a
two-torsion Brauer class has degree at most two. Over `ℝ`, use the existing computation
`Br(ℝ) ≅ ℤ/2ℤ`, with representatives `ℝ` and `ℍ`. Deduce in both cases that `R_n` is
categorifiable exactly for `n = 1` or `n = 4`.

The number-field theorem is a genuine arithmetic input and is not replaced by the weaker fact that
the class has order two.

*Needs:* 3.2–3.3; RepresentationTheory/SemisimpleAlgebras §6.4 for `ℝ`;
[BorelRegulators](../BorelRegulators/README.md) §3.1 for period equals index over number fields,
which consumes ClassFieldTheory's Albert–Brauer–Hasse–Noether sequence. Source: [EG] Theorem
4.3(v).

### Checks

- `Q = ℝ` gives `n = 1`; `Q = ℍ` gives `n = 4` and the nontrivial real example.
- A degree-four division algebra of exponent two gives `n = 16` over a suitable function field,
  showing that the number-field conclusion is not valid over arbitrary fields.
- A central simple matrix algebra is not used as `End(X)`: Schur's lemma requires the division
  representative of its Brauer class.
- The order of `[Q]` being two does not by itself say `dimₖ Q = 4`; Layer 4.1 permits every `4ᵐ`.

## Downstream consumers and boundaries

- PivotalSpherical can use Layer 1 to state norms and dimensions without global splitness.
- PresentationsOfMonoidalCategories remains the split F- and R-matrix theory. A future nonsplit
  presentation theory would require bimodules over the division algebras `End(S)` and is not
  silently included here.
- TensorMoritaAndCentres and FusionExtensionsAndBrauerPicard may consume Layer 2 when changing
  base fields, but this roadmap does not classify arbitrary forms of tensor categories by
  nonabelian cohomology.
- The higher-rank weak fusion rings `R_{p,r}`, `S_k`, `T_k`, and `S_{a,b}` from [EG] are a natural
  continuation after this roadmap. They are not completion criteria for the present project.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Mathematical
  Surveys and Monographs 205 (2015), especially §§4.1 and 4.16.
- [EG] P. Etingof and S. Gelaki, *Descent and forms of tensor categories*, International
  Mathematics Research Notices 2012, no. 9, 2063–2088; arXiv:1102.0657, especially §§3–4.
- [CatLib] C. Shen, *CatLib*, `FusionRing/PositiveBasis.lean`, used as an implementation reference
  for the positive and weak based-ring interfaces, not as a dependency.
