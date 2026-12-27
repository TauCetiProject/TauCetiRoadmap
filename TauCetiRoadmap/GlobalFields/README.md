# Roadmap: global fields, their adeles and ideles

**Summary.** A global field is a field `K` with a nonempty set of places, each with a chosen
absolute value raised to a positive power, such that every nonzero `x` in `K` has absolute value
`1` at all but finitely many of them and the product of all of them is `1`, and such that at
least one of the places is archimedean or is discrete with finite residue field. This is the
definition of Artin and Whaples. The roadmap makes it the definition of the class of fields over
which adelic arithmetic is done, proves that it describes exactly the number fields and the
function fields in one variable over a finite field, and develops the adele ring and the idele
group once for all of them.

The characterization theorem has two directions. A number field with its real, complex and
finite places, and a finite extension of `𝔽_q(t)` with the places of its function field, satisfy
the axioms. Conversely a field satisfying the axioms is a finite extension of `ℚ` or of `𝔽_p(t)`.
In a global field the set of places in the axioms is forced: it consists of all places of the
field, and the chosen powers are the normalized absolute values, up to one common exponent. The
normalized absolute value at a place is the factor by which multiplication scales Haar measure on
the completion: `|x|` at a real place, `|z|²` at a complex place, and `q_v^(−ord_v x)` at a
nonarchimedean place with residue field of `q_v` elements. A finite extension of a global field
is global, whether or not it is separable, and so is a subfield over which a global field is
finite.

For a global field `K` the completion `K_v` at every place is a locally compact field, and the
adele ring `𝔸_K` is the restricted product of the `K_v` with respect to the valuation rings `O_v`
of the nonarchimedean places. It is a locally compact topological ring, and its group of units
with the units topology is the idele group. The roadmap proves the product formula for ideles:
the idele norm, the product of the normalized absolute values of the components, is `1` on `K^×`.
It proves that `K` is discrete in `𝔸_K` with compact quotient, that `K^×` is discrete in the
ideles and the group of idele classes of norm one is compact, that `K + K_v` is dense in `𝔸_K`
for every place `v` (strong approximation), that the rings of `S`-integers have finite class
group, and that the group of `S`-units is finitely generated of rank `|S| − 1`. In a number field
the idele norm is onto the positive reals and the idele class group is the product of its compact
norm-one subgroup and `ℝ_(>0)`; in a function field with field of constants `𝔽_q` the idele norm
has image `q^ℤ` and the idele class group is the product of its compact norm-one subgroup and
`ℤ`.

The last layer fixes measures. Every nontrivial character `ψ` of `𝔸_K` that is trivial on `K`
identifies `𝔸_K` with its own Pontryagin dual by `a ↦ ψ(a ·)`, and under this identification the
annihilator of `K` is `K`. The Haar measure on `𝔸_K` that is its own dual does not depend on `ψ`,
and for it `𝔸_K/K` has volume `1`. The idele norm is the factor by which multiplication by an
idele scales Haar measure on `𝔸_K`. The multiplicative Haar measure on the ideles is normalized
so that `O_v^×` has mass `1` at every nonarchimedean place, and the roadmap computes the factor
between this measure and the one derived from the self-dual additive measure: the square root of
the absolute discriminant in a number field and `q^(g−1)` in a function field of genus `g`.

The roadmap sits under every adelic roadmap of Tau Ceti. The completed roadmap
[GlobalNumberFields](../../Completed/GlobalNumberFields/README.md) built the adeles and ideles of
a number field on Mathlib's `NumberField.AdeleRing`; its theorems are the number-field case of
the ones here, identified through comparison isomorphisms.
[AlgebraicCurves](../AlgebraicCurves/README.md) supplies the places, degrees, completions, genus
and Riemann–Roch theorem of a function field, and
[ArithmeticGaloisDuality](../ArithmeticGaloisDuality/README.md) and
[AutomorphicLFunctionsAndLocalFactors](../AutomorphicLFunctionsAndLocalFactors/README.md) its
function-field ideles and adeles, which are compared with the ones here.
[AnalyticNumberTheoryPartII](../AnalyticNumberTheoryPartII/README.md) and
[AdelicAlgebraicGroups](../AdelicAlgebraicGroups/README.md) own restricted products of Haar
measures and the measures on the adeles of a number field, and
[LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md) the duality theory used
in the last layer.

Layer 0 is about one field with absolute values: places, weak approximation, the normalized
absolute value at a locally compact place, and places in a finite extension. Layer 1 is the
axioms, the characterization theorem and extensions. Layer 2 is completions, the adele ring, the
idele group and base change. Layer 3 is the arithmetic of `K` inside its adeles. Layer 4 is
duality and measures.

## How to read the build

The layers are built in order. Each unit states what is to be proved, a route, what it needs,
and Checks. Every statement says how it is proved: *uniformly*, from the axioms or from earlier
uniform statements with one argument for all global fields; or *by cases*, by transport of the
number-field statement and the function-field statement along the comparison isomorphisms of
§§1.5, 2.1, 2.3 and 2.4. Proofs by cases are confined to four places: that number fields and
function fields satisfy the axioms (§1.3), that all places of a global field are locally compact
with the product formula for the normalized absolute values (§1.5), the splitting of completions
in finite extensions (§1.6), and the compactness of `𝔸_K/K` for the two rational fields `ℚ` and
`𝔽_p(t)` (§3.2). Two supporting facts are also proved by cases: that the ring `O_S` of
`S`-integers is a Dedekind domain (§1.5, used by §3.5), and that the integral closure of `O_S`
in a finite extension is a finite module (§2.5). Three further statements have conclusions that
differ in the two cases and are
computed in each: the image of the idele norm (§3.1), the value of `D_K` (§4.2) and the volume
of the idele classes of norm one (§4.3). Every other statement of Layers 3 and 4 is uniform.

The uniqueness of the family of places in the axioms is §3.6 and not in Layer 1, because its
proof uses the `S`-unit theorem of §3.5; nothing between §1.2 and §3.6 uses it. The hardest
targets are §1.4, §1.6, §2.5 and §4.1.

## Conventions

### Generality and encoding

- **Absolute values.** An absolute value is Mathlib's `AbsoluteValue K ℝ`, which satisfies the
  triangle inequality. A *valuation* in the sense of Artin and Whaples is a positive power of an
  absolute value; it is encoded as an absolute value together with a positive real exponent, and
  never as a function that fails the triangle inequality. The square of the usual absolute value
  on `ℂ` is not an absolute value.
- **Places.** A place of a field `K` is an equivalence class of nontrivial absolute values, for
  Mathlib's `AbsoluteValue.IsEquiv`. The type `Field.Place K` is defined for every field. No
  choice of base field or of ring of integers enters. Mathlib's and Tau Ceti's existing place
  types are compared with it and are not replaced: `NumberField.InfinitePlace K`,
  `IsDedekindDomain.HeightOneSpectrum (𝓞 K)`, `TauCeti.GlobalNumberFields.Place K` and
  `TauCeti.Place k F`.
- **Global fields.** `IsGlobalField K` is a class with values in `Prop` on a field `K`. It
  carries no data: the places, completions, normalized absolute values, adeles and ideles are
  functions of the field alone. The reasons for this encoding are in §1.2.
- **Function fields.** A function field over `k` is Tau Ceti's `TauCeti.IsFunctionField k F`,
  which asks for a transcendental element over which `F` is finite and involves no chosen
  embedding of `k(t)`; Mathlib's `FunctionField k F`, which is relative to an instance
  `Algebra (RatFunc k) F`, is related to it by `TauCeti.isFunctionField_iff_functionField`. No
  separability is assumed. The field of constants of a global field of positive characteristic is
  the algebraic closure of the prime field in it; it is finite, and `q` denotes its cardinality.
- **Normalized absolute values.** At a locally compact place `v` the normalized absolute value
  `‖·‖_v` takes values in `ℝ≥0` and is a monoid homomorphism with zero, `K →*₀ ℝ≥0`. It is a
  positive power of the absolute values in the place, and is itself an absolute value except at a
  complex place. `q_v` is the cardinality of the residue field at a nonarchimedean place.
- **Completions.** `K_v` is the completion of `K` for the uniform structure of the place `v`,
  which does not depend on the representative. `O_v` is its valuation ring when `v` is
  nonarchimedean, and `B_v`, `Field.Place.integerSubring v`, denotes `O_v` at a nonarchimedean
  place and all of `K_v` at an archimedean place.
- **Adeles and ideles.** `𝔸_K` is Mathlib's `RestrictedProduct` of the `K_v` with respect to the
  `B_v`, over all places and the cofinite filter. The idele group is `(𝔸_K)ˣ` with Mathlib's
  units topology, which is not the subspace topology of `𝔸_K`. The idele class group is
  `C_K = (𝔸_K)ˣ / K^×`, and `C_K¹` is its subgroup of norm one.
- **Finite sets of places.** `S` denotes a finite set of places containing all archimedean
  places. `O_S`, `sIntegers S`, is the ring of elements of `K` that lie in `B_v` at every place
  `v` outside `S`, that is, are integral at every nonarchimedean place outside `S`. It is used only
  for nonempty `S`.
- **Characters.** Characters are continuous homomorphisms to Mathlib's `Circle`. Additive groups
  enter Mathlib's `PontryaginDual` through `Multiplicative`, as in LocallyCompactAbelianGroups.
- **Measures.** Haar measures are regular Borel measures. `μ_v` is the *standard* additive Haar
  measure on `K_v`: mass `1` on `O_v` at a nonarchimedean place, Lebesgue measure at a real place
  and twice Lebesgue measure at a complex place. `μ_K` is their restricted product on `𝔸_K`, the
  *integral* measure. The multiplicative measure `μ_v^×` gives `O_v^×` mass `1` at every
  nonarchimedean place and is `dμ_v(x)/‖x‖_v` at an archimedean place, that is `dx/|x|` on `ℝ^×`
  and `2 dx dy/(x² + y²)` on `ℂ^×`. `μ_K^×` is their restricted product on the ideles. These are
  the conventions of AdelicAlgebraicGroups §0.4 for number fields. No other normalization of
  multiplicative measure is introduced; §4.3 gives the factor to the one derived from self-dual
  additive measures.
- **Counting measure on a discrete norm group.** In positive characteristic the image of the
  idele norm is the discrete group `q^ℤ`, and it carries counting measure. The measure on the
  norm-one ideles is then the restriction of `μ_K^×` to an open subgroup. In characteristic zero
  the image is `ℝ_(>0)` with the measure `dt/t`.

### Notation

- `K` is a field; from §1.5 on it is a global field. `L/K` is a finite extension.
- `v`, `w` are places; `w | v` means that `w` is a place of `L` whose restriction to `K` is `v`.
- `‖x‖_v` is the normalized absolute value, `|a|` the norm of an idele `a`.
- `r₁`, `r₂` are the numbers of real and complex places of a number field, `d_K` its
  discriminant, `h`, `R`, `w_K` its class number, regulator and number of roots of unity.
- For a function field, `g` is the genus, `deg v = [κ(v) : 𝔽_q]` the degree of a place, so that
  `q_v = q^(deg v)`, and `h` the number of divisor classes of degree zero.
- A backticked name of this roadmap's own is a declaration of `Suggested.lean`. The README writes
  the names beginning with `Place` with the prefix `Field.`, as they would be named in Tau Ceti;
  `Suggested.lean` omits it.

## Layer 0: places and absolute values on a field

Throughout this layer `K` is an arbitrary field.

### 0.1 Places

Define `Field.Place K` as the quotient of the nontrivial absolute values `AbsoluteValue K ℝ` by
`AbsoluteValue.IsEquiv`, for Mathlib's setoid of that relation restricted to them
(`placeSetoid`). Supply:

- `Field.Place.mk`, the class of a nontrivial absolute value, a chosen representative
  `Field.Place.rep v`, and the induction principle;
  `mk v = mk w ↔ v.IsEquiv w`; `mk (v ^ c) = mk v` for `0 < c` whenever `v ^ c` is an absolute
  value, which it is for `c ≤ 1`.
- `Field.Place.IsArchimedean`: a representative, equivalently every representative, fails
  Mathlib's `IsNonarchimedean`. A field with an archimedean place has characteristic zero, and a
  place is archimedean exactly when its representatives are unbounded on the image of `ℕ`.
- For a nonarchimedean place, the valuation ring `{x | v x ≤ 1}` as a `ValuationSubring K`, its
  maximal ideal `{x | v x < 1}` and its residue field; these do not depend on the representative.
  The place is *discrete* when the value group `v(K^×)` of a representative is a discrete
  subgroup of `ℝ_(>0)`, equivalently the valuation ring is a discrete valuation ring. For a
  discrete place, `ord_v : K^× → ℤ`, normalized so that a generator of the maximal ideal has
  order `1`.
- The uniform structure of `v` on `K`, defined by any representative, with its topology, for
  which `K` is a topological field. Two places are equal exactly when their topologies are equal.
- Restriction: for a field homomorphism `σ : K → L` and a place `w` of `L` whose
  representatives are nontrivial on `σ(K)`, the place `w ∘ σ` of `K`. For an algebraic extension
  every place of `L` restricts to a place of `K`, because an absolute value trivial on `K` is
  trivial on every algebraic extension. Write `w | v` when `v` is the restriction of `w`.
- The comparison maps into `Field.Place K` from the existing place types:
  `NumberField.InfinitePlace K → Field.Place K`, `w ↦ mk w`, which is injective with image the
  archimedean places; `IsDedekindDomain.HeightOneSpectrum A → Field.Place K` for a Dedekind
  domain `A` with fraction field `K`, by the absolute value `c^(−ord_𝔭)` for any `c > 1`, which
  is injective with image the nonarchimedean places whose valuation ring contains `A`; and
  `TauCeti.Place k F → Field.Place F`, likewise, injective with image the discrete nonarchimedean
  places trivial on `k`.
- Ostrowski's theorems in this language: `Field.Place ℚ` is the disjoint union of the real place
  and the `p`-adic places, one for each prime; `Field.Place (RatFunc k)`, restricted to places
  trivial on `k`, is the disjoint union of the place at infinity and the places of the monic
  irreducible polynomials, and for finite `k` every place of `RatFunc k` is trivial on `k`.

Equality of the uniform structures of equivalent absolute values is Mathlib's
`AbsoluteValue.IsEquiv.isEmbedding_equivWithAbs`, with `AbsoluteValue.isEquiv_iff_isHomeomorph`
for the converse; the description of equivalence as `w = v ^ c` is
`AbsoluteValue.isEquiv_iff_exists_rpow_eq`. The two Ostrowski statements are Mathlib's
`Rat.AbsoluteValue.equiv_real_or_padic` and `RatFunc.valuation_isEquiv_infty_or_adic`, the second
transported from valuations to absolute values. A nontrivial absolute value on a field that is
algebraic over a finite field does not exist, since every nonzero element is a root of unity;
this gives the last clause.

(Cassels, "Global fields", in Cassels–Fröhlich, §§1–4; Artin, *Algebraic Numbers and Algebraic
Functions*, Chapter 1.)

**Checks.**

- On `ℚ`, `|·|^(1/2)` is an absolute value and defines the same place as `|·|`. The function
  `|·|²` is not an absolute value: `|1 + 1|² = 4 > 2`. A place therefore does not contain every
  positive power of its members, and a definition of place as the set of all positive powers of
  one absolute value is wrong.
- The `2`-adic and `3`-adic absolute values on `ℚ` are not equivalent: `|2|_2 = 1/2 < 1` and
  `|2|_3 = 1`.
- A finite field has no places: `x^(q−1) = 1` forces `v x = 1` for every nonzero `x`, so every
  absolute value is trivial, and the trivial absolute value is not a member of any place.
- `Field.Place ℚ` is countably infinite. `Field.Place ℂ(t)` is uncountable: `ord_a` for
  `a ∈ ℂ` gives uncountably many discrete places trivial on `ℂ`, with residue field `ℂ`.
- For `K = ℚ(i)` the map from `NumberField.InfinitePlace K` hits one place, which is archimedean
  and is the restriction of the usual absolute value of `ℂ`; the two complex embeddings give the
  same place.

*Needs:* Mathlib `AbsoluteValue`, `AbsoluteValue.IsNontrivial`, `AbsoluteValue.IsEquiv`,
`AbsoluteValue.isEquiv_iff_exists_rpow_eq`, `AbsoluteValue.IsEquiv.isEmbedding_equivWithAbs`,
`AbsoluteValue.isEquiv_iff_isHomeomorph`, `WithAbs`, `IsNonarchimedean`, `ValuationSubring`,
`Rat.AbsoluteValue.equiv_real_or_padic`, `RatFunc.valuation_isEquiv_infty_or_adic`,
`NumberField.InfinitePlace`, `IsDedekindDomain.HeightOneSpectrum`; Tau Ceti `TauCeti.Place`,
`TauCeti.Place.infty`, `TauCeti.Place.ofPrime`.

### 0.2 Completions and weak approximation

For a place `v` define `Field.Place.Completion v`, written `K_v`: the completion of `K` for the
uniform structure of `v`. It is a complete Hausdorff topological field with a dense embedding
of `K`, and for each representative `a` of `v` it is isomorphic, as a topological field under
`K`, to Mathlib's `AbsoluteValue.Completion a`; each representative extends to an absolute value
of `K_v` defining its topology. For a nonarchimedean place the closure `O_v` of the valuation
ring is the valuation ring of `K_v`, it is open and closed, and the residue fields of `K` and
`K_v` at `v` agree. For `w | v` under `σ : K → L`, `σ` extends to a continuous homomorphism
`K_v → L_w`.

Weak approximation: for finitely many distinct places `v₁, …, v_n` of `K`, the diagonal map
`K → K_(v₁) × ⋯ × K_(v_n)` has dense range (`Field.Place.denseRange_pi`). Two forms are
supplied with it: for distinct places and `ε > 0` there is `x` in `K` with representatives
satisfying `a₁(x − 1) < ε` and `a_j(x) < ε` for `j ≥ 2`; and for discrete places `v_j` and
integers `n_j` there is `x` in `K^×` with `ord_(v_j) x = n_j` for all `j`.

This is the approximation theorem of Artin and Whaples. Mathlib proves it for a finite family of
pairwise inequivalent nontrivial absolute values, with values in the product of the `WithAbs`
copies of the field, as `AbsoluteValue.denseRange_algebraMap_pi`; the statement here is its
transport to places and its extension to the completions, in which the `WithAbs` copies are
dense. The mixed form for a number field is GlobalNumberFields Layer 1
(`TauCeti.GlobalNumberFields.weakApproximation_denseRange`) and the form with prescribed orders
for a function field is AlgebraicCurves §0.5 (`TauCeti.Place.exists_forall_mem_ord_sub_eq`); both
are cases of the statement here under the comparison maps of §0.1, and neither is restated.

(Artin and Whaples 1945, §1; Cassels, §6.)

**Checks.**

- `K = ℚ`, the real place and the `5`-adic place, targets `0` and `1`: `x = 1/26` has
  `|x| < 0.04` and `|x − 1|_5 = |−25/26|_5 = 1/25`. In general `x_n = 1/(1 + 5^n)` tends to `0`
  in `ℝ` and to `1` in `ℚ_5`.
- With the two equivalent absolute values `|·|` and `|·|^(1/2)` on `ℚ` in place of distinct
  places the diagonal is not dense: no `x` has `|x| < 1/2` and `|x − 1|^(1/2) < 1/2`. The
  hypothesis that the places are distinct is used.
- Weak approximation does not control the places outside the finite set. For `K = ℚ` there is no
  `x` with `|x| < 1`, `|x − 1|_5 ≤ 1/5` and `x ∈ ℤ_p` for every prime `p ≠ 5`: such an `x` is an
  integer of absolute value less than `1`, hence `0`, and `|0 − 1|_5 = 1`. Integrality outside
  the finite set is strong approximation (§3.3), which must leave out a place.
- `ℚ_v` for the `p`-adic place is `ℚ_p` and for the real place is `ℝ`; `O_v = ℤ_p`.

*Needs:* §0.1; Mathlib `AbsoluteValue.Completion`, `AbsoluteValue.denseRange_algebraMap_pi`,
`AbsoluteValue.exists_one_lt_lt_one_pi_of_not_isEquiv`, `UniformSpace.Completion`.

### 0.3 Locally compact places and the normalized absolute value

A place `v` is *locally compact* (`Field.Place.IsLocallyCompact`) when `K_v` is a locally compact
space. Prove:

- `Field.Place.isLocallyCompact_iff`: `v` is locally compact exactly when it is archimedean, or
  it is discrete with finite residue field (the predicate `SatisfiesAxiomTwo` of §1.2 on a
  representative). In the second case `K_v` is Mathlib's `IsNonarchimedeanLocalField` for the
  valuative relation of `v`, and `O_v` is compact.
- For an archimedean place, `K_v` is isomorphic as a topological field to `ℝ` or to `ℂ` (the
  place is *real* or *complex*), and exactly one of the two holds.
- For a locally compact place define the normalized absolute value
  `Field.Place.normAbs v : K →*₀ ℝ≥0` by `‖x‖_v = MeasureTheory.distribHaarChar K_v x` for
  `x ≠ 0`: the factor by which multiplication by `x` scales every Haar measure of the additive
  group of `K_v`. It is multiplicative (`Field.Place.normAbs_mul`). The same formula defines
  `‖·‖_v` on `K_v` (`Field.Place.normAbsCompletion`), continuously.
- The values: `‖x‖_v = |x|` at a real place; `‖z‖_v = |z|²` at a complex place; and
  `‖x‖_v = q_v^(−ord_v x)` at a nonarchimedean place, where `q_v` is the cardinality of the
  residue field. In particular `‖x‖_v ≤ 1` exactly on `O_v` at a nonarchimedean place.
- `Field.Place.normAbs_eq_rpow`: for every representative `a` of `v` there is `c > 0` with
  `‖x‖_v = a(x)^c` for all `x`. The function `‖·‖_v` is an absolute value except at a complex
  place, and at a complex place `‖·‖_v^(1/2)` is one. In every case
  `‖x + y‖_v ≤ 4 max(‖x‖_v, ‖y‖_v)`.

*Route.* For an archimedean place there are three steps. (i) A representative `a` restricts on
`ℚ` to `|·|^c` with `0 < c ≤ 1`, by Ostrowski's theorem. (ii) *Artin's lemma*: the function
`f = a^(1/c)` satisfies the triangle inequality, so it is an absolute value in the place of `a`
with `f(n) = n` for `n ∈ ℕ`. Indeed
`f` is multiplicative and `f(x + y) ≤ 2^(1/c) max(f x, f y)`, hence
`f(x₁ + ⋯ + x_m) ≤ (2m)^(1/c) max f(x_i)` by grouping into `2^r ≥ m` terms; expanding
`(x + y)^n` by the binomial theorem, with `f` of a binomial coefficient equal to that
coefficient, gives `f(x + y)^n ≤ (2(n + 1))^(1/c) (f x + f y)^n`, and the `n`-th root tends to
`f x + f y`. Neither Mathlib nor Tau Ceti has this lemma at the pins, and it is a target here.
(iii) The completion for `f` contains the closure of `ℚ`, which is `ℝ` with its usual absolute
value, so it is a normed field and a normed `ℝ`-algebra, and Mathlib's
`NormedAlgebra.Real.nonempty_algEquiv_or`, the Gelfand–Mazur theorem over `ℝ`, makes it `ℝ` or
`ℂ`; both are locally compact. For a nonarchimedean place, `K_v` is locally compact exactly when
the open subgroup `O_v` is compact, and Mathlib's
`Valued.integer.compactSpace_iff_completeSpace_and_isDiscreteValuationRing_and_finite_residueField`
says that this happens exactly when `O_v` is a complete discrete valuation ring with finite
residue field. The value at a nonarchimedean place is the index computation
`[O_v : x O_v] = q_v^(ord_v x)` for `x ∈ O_v`, which is AdelicAlgebraicGroups §0.1,
*local-haar-character*; that unit is stated for every field with `IsNonarchimedeanLocalField`
and is consumed here. The real and complex values are the scaling of Lebesgue measure on `ℝ` and
on `ℂ = ℝ²`.

(Weil, *Basic Number Theory*, Chapter I, §§2–4; Cassels, §7.)

**Checks.**

- `‖−3‖ = 3` at the real place of `ℚ`. At the complex place of `ℚ(i)`, `‖1 + i‖ = 2` and
  `‖2‖ = 4`; since `‖1 + 1‖ = 4 > ‖1‖ + ‖1‖`, the normalized absolute value there is not an
  absolute value.
- `‖p‖ = 1/p` at the `p`-adic place of `ℚ`. At the place of `ℚ(i)` above `3`, which has residue
  field `𝔽_9`, `‖3‖ = 1/9`; the extension of the `3`-adic absolute value of `ℚ` would give
  `1/3`.
- At the place `t² + 1` of `𝔽_3(t)`, which has residue field `𝔽_9`, `‖t² + 1‖ = 1/9`; at the
  place at infinity, `‖t‖ = 3`.
- The places `ord_a` of `ℂ(t)` are discrete with residue field `ℂ`; their completions `ℂ((t−a))`
  are not locally compact, and they have no normalized absolute value.
- A discrete place with infinite residue field and a nondiscrete nonarchimedean place both fail
  `Field.Place.IsLocallyCompact`: the place `ord_t` of `ℚ(t)`, and the place of
  `ℚ_p(p^(1/p^∞))` above `p`.

*Needs:* §§0.1, 0.2; Mathlib `MeasureTheory.distribHaarChar`, `IsNonarchimedeanLocalField`,
`NormedAlgebra.Real.nonempty_algEquiv_or`,
`Valued.integer.compactSpace_iff_completeSpace_and_isDiscreteValuationRing_and_finite_residueField`;
AdelicAlgebraicGroups §0.1 (*local-haar-character*).

### 0.4 Places above a locally compact place

Let `L/K` be a finite extension and `v` a locally compact place of `K`. Prove:

- The set of places `w | v` of `L` is finite and nonempty, and each is locally compact.
- The natural map `L ⊗_K K_v → ∏_(w | v) L_w` is a surjective homomorphism of `K_v`-algebras
  whose kernel is the nilradical, and it is a homeomorphism modulo the kernel for the topology of
  a finite-dimensional `K_v`-vector space on the source. It is an isomorphism when `L/K` is
  separable. With `n_w = [L_w : K_v]`, `Σ_(w | v) n_w ≤ [L : K]`, with
  equality exactly when `L ⊗_K K_v` is reduced.
- `‖x‖_w = ‖N_(L_w/K_v) x‖_v` for `x ∈ L_w`. For `x ∈ K`,
  `‖x‖_w = ‖x‖_v^(n_w)`.
- When `L ⊗_K K_v` is reduced, `∏_(w | v) ‖x‖_w = ‖N_(L/K) x‖_v` for `x ∈ L`, and
  `Σ_(w | v) Tr_(L_w/K_v) x = Tr_(L/K) x`.
- For a nonarchimedean `v` and `w | v`: `n_w = e_w f_w`, `q_w = q_v^(f_w)`, and
  `ord_w x = e_w ord_v x` for `x ∈ K^×`.

*Route.* `L ⊗_K K_v` is a finite-dimensional commutative `K_v`-algebra, hence a finite product
of local Artinian algebras, and its residue fields are finite extensions of the locally compact
field `K_v`. A finite extension `E` of `K_v` has exactly one topology of topological vector
space, it is locally compact, and multiplication by `x ∈ E` scales its Haar measure by
`‖det_(K_v)(x)‖_v`, because a `K_v`-linear automorphism of a finite-dimensional space scales
Haar measure by the normalized absolute value of its determinant; this gives the norm formula and
shows that `x ↦ ‖N x‖_v^(1/n)` is, up to a power, an absolute value on `E` extending `v`.
The places `w | v` correspond to the residue fields of `L ⊗_K K_v`, because the image of `L` in
each is dense and every completion `L_w` receives `L ⊗_K K_v`. The scaling of Haar measure by
the determinant at a nonarchimedean place is AdelicAlgebraicGroups §0.1,
*linear-haar-change-of-variables*, and is consumed. The archimedean case is proved here: over
`ℝ` it is Mathlib's `MeasureTheory.Measure.addHaar_image_linearMap`, and over `ℂ` it follows
from the real case because the determinant of a `ℂ`-linear map regarded as `ℝ`-linear is
`|det_ℂ|²`, the normalized absolute value of `det_ℂ`.

(Cassels, §§8–11; Weil, *Basic Number Theory*, Chapter I, §2, Corollary 3, and Chapter III,
§§1–4.)

**Checks.**

- `L = ℚ(i)` over `ℚ`. At `5`, `−1 = 2²` in `𝔽_5`, `L ⊗ ℚ_5 ≅ ℚ_5 × ℚ_5`, two places with
  `n_w = 1`, and for `x = 2 + i`: `‖x‖_w ‖x‖_(w′) = (1/5) · 1 = ‖N x‖_5 = ‖5‖_5`. At `3`,
  `L ⊗ ℚ_3` is the unramified quadratic field, one place with `n_w = 2`, `e = 1`, `f = 2`,
  and `‖3‖_w = ‖3‖_3² = 1/9`. At `2`, one place with `e = 2`, `f = 1`, `‖1 + i‖_w = ‖2‖_2 =
  1/2`. At the real place, `L ⊗ ℝ = ℂ`, one complex place, `‖x‖_w = |x|² = ‖N x‖`.
- `L = 𝔽_2(s)` with `s² = t` over `K = 𝔽_2(t)`, purely inseparable of degree `2`. For a monic
  irreducible `P(t)`, `P(s²) = P(s)²`, so there is one place above `P`, with `e = 2`, `f = 1`
  and `n_w = 2 = [L : K]`: the sum of local degrees is the degree although the extension is not
  separable. `‖P(s)‖_w = 2^(−deg P) = ‖N P(s)‖_v = ‖P(t)‖_v`.
- For a diagonal matrix `diag(p, 1)` on `ℚ_p²` the scaling factor is `1/p = ‖det‖_p`.

*Needs:* §§0.1–0.3; Mathlib `MeasureTheory.distribHaarChar`,
`MeasureTheory.Measure.addHaar_image_linearMap`, `Algebra.norm`, `Algebra.trace`,
`TensorProduct`; AdelicAlgebraicGroups §0.1 (*linear-haar-change-of-variables*).

### 0.5 Embeddings into an algebraically closed complete field

Let `L/K` be a finite extension, `v` a locally compact place of `K`, and `Ω` an algebraically
closed field, complete for an absolute value `|·|`, with a continuous homomorphism
`ι : K_v → Ω`; regard `Ω` as an extension of `K` through `ι`. Let `c > 0` be the exponent with
`‖y‖_v = |ι(y)|^c` for `y ∈ K_v`; so `c = 1` when `|ι(·)|` is `‖·‖_v`, and `c = 2` when `K_v` is
`ℂ` and `|·|` restricts to its usual absolute value. Prove:

- Every `K`-embedding `τ : L → Ω` defines the absolute value `x ↦ |τ(x)|` of `L`, whose place `w`
  lies above `v`; say that `τ` *induces* `w`.
- For a place `w | v` of `L`, every `K`-embedding `τ : L → Ω` inducing `w` extends uniquely to a
  continuous `K_v`-embedding `L_w → Ω`, and every `K_v`-embedding `L_w → Ω` restricts to a
  `K`-embedding of `L` inducing `w`.
- `‖x‖_w = |τ(x)|^(c·n_w)` for every `K`-embedding `τ` inducing `w` and every `x ∈ L`, where
  `n_w = [L_w : K_v]`.
- When `L/K` is separable, the `K`-embeddings `L → Ω` inducing `w` number exactly `n_w`.

*Route.* The restriction of `|ι(·)|` to `K` is a representative of `v`: `ι` is continuous, so
`|ι(x)| < 1` whenever `‖x‖_v < 1`, and a continuous homomorphism from the nondiscrete field `K_v`
cannot land in a field with the trivial absolute value. The exponent `c` exists by §0.3. An
embedding `τ` inducing `w` is uniformly continuous for `w`, and `Ω` is complete, so `τ` extends to
`L_w`; the extension is `K_v`-linear because `K` is dense in `K_v` (§0.2). Conversely a
`K_v`-embedding of the finite extension `L_w` of `K_v` is continuous, `L_w` carrying its unique
topology of a finite-dimensional `K_v`-vector space (§0.4), and its restriction to `L` induces `w`.
The image of `L_w` is a finite extension of the complete field `ι(K_v)`, separable or not, on which
`|·|` is the unique extension of `|·|` on `ι(K_v)`, namely `|N_(L_w/K_v)(·)|^(1/n_w)`; so
`|τ(x)|^(c·n_w) = |ι(N_(L_w/K_v) x)|^c = ‖N_(L_w/K_v) x‖_v = ‖x‖_w` by §0.4. For the count alone,
when `L/K` is separable, `L_w` is generated over `K_v` by `L`, so it is finite separable of degree
`n_w` over `K_v`, and it has `n_w` embeddings over `K_v` into the algebraically closed `Ω`; by the
second statement they correspond to the `K`-embeddings of `L` inducing `w`.

**Checks.**

- `L = ℚ(i)` over `ℚ`, `Ω = ℂ_p`. At `3`, inert, two embeddings induce the one place, with
  `n_w = 2`. At `5`, split, each of the two places is induced by one embedding, with `n_w = 1`.
  At `2`, two embeddings induce the one place, with `n_w = 2` and
  `‖1 + i‖_w = 1/2 = (2^(−1/2))²`. With `Ω = ℂ`, `ℚ_v = ℝ` at the real place and `c = 1`, the two embeddings
  `ℚ(i) → ℂ` induce the complex place, `n_w = 2`, and `‖x‖_w = |x|² = |τ(x)|²`.
- `L = K` and `w = v`: one `K`-embedding, `ι` restricted to `K`, and `n_w = 1`, so the count
  holds at its smallest value; this count is what the case tests, as the extension of the second
  statement is `ι` itself and the third statement reduces to the definition of `c`.
- `L = 𝔽_2(s)` with `s² = t` over `K = 𝔽_2(t)`, purely inseparable, at a monic irreducible `P`
  of degree `d`, with `Ω` the completion of an algebraic closure of `K_v` and `c = 1`. There is
  one place `w` above `P`, with `e = 2`, `f = 1` and `n_w = 2` (§0.4), but one `K`-embedding
  only, `s` going to the unique square root of `t`: the count needs separability. The other
  statements hold: `τ(P(s))² = P(t)`, so `|τ(P(s))|² = ‖P(t)‖_v = 2^(−d) = ‖P(s)‖_w`.

*Needs:* §§0.2–0.4.

## Layer 1: the axioms of Artin and Whaples

### 1.1 Product formula families

A *product formula family* on a field `K` is a family of absolute values `v : ι → AbsoluteValue
K ℝ` with exponents `e : ι → ℝ` such that

1. every `v i` is nontrivial, and `v i`, `v j` are not equivalent for `i ≠ j`;
2. `0 < e i` for every `i`;
3. for every `x ≠ 0` the set of `i` with `v i x ≠ 1` is finite;
4. for every `x ≠ 0`, `∏ᶠ i, v i x ^ e i = 1`.

This is the predicate `IsProductFormulaFamily v e`. Write `|x|_i = (v i x)^(e i)`.
The family is the same thing as a set of places with one Artin–Whaples valuation chosen in each.
Supply:

- invariance under reindexing along a bijection, and under replacing `(v i, e i)` by
  `((v i)^c, e i / c)` for `0 < c ≤ 1`;
- multiplying all exponents by one `c > 0` gives a product formula family;
- the empty family is a product formula family on every field; a nonempty family exists only on
  an infinite field;
- the *field of constants* of a family all of whose members are nonarchimedean:
  `{x | ∀ i, v i x ≤ 1}` is a subfield, and it is `{0} ∪ {x | ∀ i, v i x = 1}`. If some member is
  archimedean this set contains `1` and not `2`, and no field of constants is defined;
- restriction: for a subfield `K₀ ⊆ K` such that every place of `K₀` lies below only finitely
  many members, the members that are nontrivial on `K₀`, grouped by their restriction to `K₀`,
  give a product formula family on `K₀`, in which the valuation at a place `p` of `K₀` is the
  product of the `|·|_i` over the members above `p`;
- the relation with Mathlib's `Height.AdmissibleAbsValues`: a product formula family in which
  every nonarchimedean member has exponent `1` and every archimedean member has exponent a
  positive integer gives the data of that class, with the archimedean members repeated according
  to their exponents; for a number field with the family of §1.3 it is Mathlib's instance
  `NumberField.instAdmissibleAbsValues`.

**Checks.**

- `ℚ` with the usual and `p`-adic absolute values, all exponents `1`. For `x = −12/5`:
  `|x| = 12/5`, `|x|_2 = 1/4`, `|x|_3 = 1/3`, `|x|_5 = 5`, and `(12/5)(1/4)(1/3)(5) = 1`.
- `ℚ(i)` with the usual absolute value of `ℂ` with exponent `2` and the absolute values
  `N(𝔭)^(−ord_𝔭)` with exponent `1`. For `x = 3/(1 + i)`: `|x|² = 9/2`; at `(1 + i)`, of norm
  `2`, `ord = −1` gives `2`; at `(3)`, of norm `9`, `ord = 1` gives `1/9`; and
  `(9/2) · 2 · (1/9) = 1`. With exponent `1` at the complex place the product is
  `(3/√2) · 2 · (1/9) ≠ 1`, and with `3^(−ord)` at the inert prime it is `(9/2) · 2 · (1/3) = 3`.
- `𝔽_3(t)` with `3^(−deg(P) ord_P)` at the monic irreducible `P` and `3^(deg)` at infinity,
  exponents `1`. For `x = (t² + 1)/t`: at `t` the value is `3`; at `t² + 1`, irreducible because
  `−1` is not a square in `𝔽_3`, it is `1/9`; at infinity `deg x = 1` gives `3`; and
  `3 · (1/9) · 3 = 1`. With `3^(−ord_P)`, forgetting `deg P`, the product is `3 · (1/3) · 3 = 3`.
- `ℂ(t)` with `exp(−ord_a)` for `a ∈ ℂ ∪ {∞}`, exponents `1`, is a product formula family: for
  `x = (t − 1)²/t` the orders are `2` at `1`, `−1` at `0` and `−1` at `∞`, with sum `0`.
- `ℚ` with the `2`-adic place left out: no product formula family has exactly the remaining
  places as its members, whatever the exponents: at `x = 2` the only member with value `≠ 1` is
  the real one, and `2^e = 1` forces `e = 0`. The empty family, which has no members, is a
  product formula family on `ℚ` as on every field.
- Multiplying all exponents of the family on `ℚ` by `1/2` gives another product formula family;
  multiplying only the exponent at `2` by `1/2` does not, at `x = 2`.

*Needs:* §0.1; Mathlib `finprod`, `Function.HasFiniteMulSupport`, `Height.AdmissibleAbsValues`.

### 1.2 Global fields

Define the class

```text
class IsGlobalField (K : Type*) [Field K] : Prop
```

by: there is a product formula family `(v, e)` on `K`, indexed by a type in the universe of `K`,
with a member `v i` whose place is locally compact. Nothing is lost by fixing the universe: the
members of a family are pairwise inequivalent absolute values on `K`, so every family can be
indexed by a set of them. By §0.3 the last condition says that the member is archimedean,
or discrete with finite residue field; this is Axiom 2 of Artin and Whaples, and the product
formula family is their Axiom 1. The definition states the condition in the second form, on the
absolute value itself, `SatisfiesAxiomTwo (v i)`: `¬ IsNonarchimedean (v i)`, or
`IsNonarchimedean (v i)` with values below `1` bounded away from `1` (`IsDiscreteAbs`) and finitely
many residue classes (`HasFiniteResidueField`). By `Field.Place.isLocallyCompact_iff` this is
equivalent to the form with completions.

*Why a class with values in `Prop`.* The alternatives are a structure carrying a family of
places, or a class carrying one. By §3.6 the family is unique: it consists of all places of `K`,
with the normalized absolute values up to one exponent. Data that are unique but not
definitionally so produce equal and not definitionally equal instances as soon as a field is
global in two ways, for instance a number field regarded as a finite extension of a subfield.
With a `Prop`-valued class there is nothing to compare. Everything that a structure would carry
is a function of the field: `Field.Place K` is defined for every field and
`Field.Place.normAbs` for every locally compact place. This is also how Mathlib's `NumberField`
is encoded, and it makes `NumberField K → IsGlobalField K` an instance (§1.3). A function field
enters through a theorem and not an instance, because the constant field in `FunctionField k F`
and in `TauCeti.IsFunctionField k F` is not determined by `F`; the user states
`[IsGlobalField F]` or obtains it from §1.3. A product formula family as data remains available
as the predicate of §1.1, for the fields that have a product formula and are not global.

Prove, uniformly from the axioms:

- a global field is infinite;
- `K` has characteristic zero exactly when some member of the family is archimedean, and then
  exactly the members above the real place of `ℚ` are, finitely many;
- in positive characteristic the field of constants of the family (§1.1) is finite, is the
  algebraic closure of the prime field in `K`, and is not `K`.

*Route.* A member with a value `≠ 1` exists, so `K` is infinite by §0.1. If a member is
archimedean, `K` has characteristic zero. If no member is archimedean and `K` has characteristic
zero, every member is at most `1` on `ℤ`; the product formula at a prime `p` then forces every
member to be `1` at `p`, so every member is trivial on `ℚ` and `ℚ` lies in the field of
constants; but the field of constants maps injectively to the residue field of the member of
Axiom 2, which is finite. The same injection gives finiteness of the field of constants in
positive characteristic; an element of `K` algebraic over the prime field is `0` or a root of
unity, so lies in it.

**Checks.** Each of the first four satisfies all of the requirements but one; the last
satisfies all of them.

- `ℚ` with the `2`-adic place removed: all the remaining places are locally compact, and no
  product formula family has exactly these places as its members (§1.1).
- `ℂ(t)` with the family of §1.1: a product formula family all of whose members are discrete,
  with residue field `ℂ`, infinite. No member is locally compact. The field is not global: it is
  uncountable.
- `ℚ(t)` with `exp(−deg(P) ord_P)` and `exp(deg)`: a product formula family with discrete
  members whose residue fields are number fields, infinite. Its field of constants is `ℚ`.
- A finite field with the empty family: the product formula holds vacuously and there is no
  member at all.
- `ℚ` with the real absolute value and all `p`-adic ones is a product formula family in which
  every member is locally compact; `ℚ` is global. One locally compact member suffices in the
  definition, and §1.5 proves that then all are.

*Needs:* §§0.1, 0.3, 1.1.

### 1.3 Number fields and function fields are global

Prove:

- `isGlobalField_of_numberField`, an instance: a number field is a global field. The family is the
  infinite places with exponent `mult w`, which is `1` at a real and `2` at a complex place, and
  the finite places with exponent `1`.
- `isGlobalField_of_isFunctionField`: if `k` is a finite field and
  `TauCeti.IsFunctionField k F`, then `F` is a global field. The family is indexed by
  `TauCeti.Place k F`, with the absolute value `c^(−deg(P) ord_P)`, `c = |k|`, and exponent `1`.
  The same for Mathlib's `FunctionField k F`. No separability is assumed.

Both are proved from existing product formulas, and this is a proof by cases by nature. For a
number field the product formula is Mathlib's `NumberField.prod_abs_eq_one`, in the form
`TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`, and every member is locally
compact. For a function field it is `TauCeti.Divisor.degree_principal`, the statement that a
principal divisor has degree zero, which is proved for every `TauCeti.IsFunctionField` without a
separability hypothesis; the places are discrete with residue field finite over `k`
(`TauCeti.Place.finiteDimensional_residueField`), and pairwise inequivalent because a place is
determined by its valuation ring.

**Checks.**

- The computations of §1.1 for `ℚ`, `ℚ(i)` and `𝔽_3(t)` are instances.
- `𝔽_3(t)` has four places of degree one: `t`, `t − 1`, `t + 1` and infinity; and three of
  degree two: `t² + 1`, `t² + t − 1`, `t² − t − 1`.
- `F = 𝔽_2(s)` regarded as a function field over `𝔽_2` through `t = s²` is finite and not
  separable over `𝔽_2(t)`; it is global, and its places are those of `𝔽_2(s)`.

*Needs:* §§0.1, 0.3, 1.2; Mathlib `NumberField.prod_abs_eq_one`, `NumberField.InfinitePlace`,
`NumberField.FinitePlace`, `FunctionField`; Tau Ceti
`TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`, `TauCeti.IsFunctionField`,
`TauCeti.isFunctionField_iff_functionField`, `TauCeti.Place`, `TauCeti.Place.degree`,
`TauCeti.Place.finiteDimensional_residueField`, `TauCeti.Divisor.degree_principal`.

### 1.4 The characterization theorem

Prove `IsGlobalField.numberField_or_isFunctionField`: a global field `K` of characteristic zero
is a number field, and a global field of characteristic `p` is a function field over `𝔽_p`, and
over its field of constants. With §1.3:

```text
IsGlobalField K ↔ NumberField K ∨ ∃ p, p.Prime ∧ CharP K p ∧ IsFunctionField (ZMod p) K
```

The proof is uniform until the last step, where the two rational fields are treated together
through Ostrowski's theorem for each.

*Route.* Let `(v, e)` be a family as in §1.2 and `𝔮` the member of Axiom 2.

1. *The rational subfield.* In characteristic zero put `K₀ = ℚ` and `R₀ = ℤ`. In characteristic
   `p` let `k₀` be the field of constants, choose `t ∈ K` outside `k₀`, which is transcendental
   over `k₀`, and put `K₀ = k₀(t)` and `R₀ = k₀[t]`.
2. *Restriction.* For `x ∈ K₀` nonzero only finitely many members have `|x|_i ≠ 1`, and every
   place `p` of `K₀` has an `x ∈ K₀` with value `≠ 1`; so finitely many members lie above each
   place of `K₀`, and §1.1 gives a product formula family on `K₀`. By Ostrowski's theorem (§0.1)
   its valuation at `p` is `‖·‖_p^(λ_p)` for the normalized absolute value of `K₀` and some
   `λ_p ≥ 0`. Evaluating at a prime number, or at a monic irreducible polynomial, gives
   `λ_p = λ_∞` for every `p`; and `λ_∞ > 0` because some member is nontrivial on `K₀`: an
   archimedean one in characteristic zero, and in characteristic `p` one with `|t|_i > 1`, which
   exists because `t` is not a constant. Divide all exponents by `λ_∞`. The member `𝔮` is
   nontrivial on `K₀`, since otherwise `K₀` would embed in its finite residue field or `𝔮` would
   be archimedean and trivial on `ℚ`.
3. *An upper bound for a box.* For bounds `b_i > 0`, equal to `1` for all but finitely many `i`,
   let `B = ∏ b_i`. The number of `ξ ∈ K` with `|ξ|_i ≤ b_i` for all `i` is at most `M · B^κ`
   for `B ≥ 1`, with `M` and `κ` depending only on the family. If `𝔮` is discrete with residue
   field of `N` elements and `|π|_𝔮 = N^(−1/κ)` for a generator `π` of its maximal ideal: among
   more than `N^r` elements of the box two are congruent modulo `π^r` times the ball of radius
   `b_𝔮`, and their difference `η ≠ 0` has `|η|_𝔮 ≤ b_𝔮 |π|_𝔮^r`, `|η|_i ≤ b_i` at the other
   nonarchimedean members and `|η|_i ≤ 2^(e_i) b_i` at the finitely many archimedean ones; the
   product formula for `η` bounds `r`. If `𝔮` is archimedean, cover the ball of `K_𝔮 = ℝ` or `ℂ`
   by smaller balls and argue in the same way.
4. *Finiteness.* Let `ω₁, …, ω_n ∈ K` be linearly independent over `K₀`. For `A ≥ 1` the
   elements `Σ a_j ω_j` with `a_j ∈ R₀` of size at most `A` (absolute value at most `A`, or
   degree at most `log_q A`) are at least `A^n` in number and lie in a box with `B ≤ D · A`, `D`
   independent of `A`, because the `a_j` have value at most `1` at every member not above the
   infinite place of `K₀` and the members above it have exponents summing to `1` after step 2.
   Step 3 gives `A^n ≤ M (D A)^κ` for all `A`, so `n ≤ κ`.

So `K` is finite over `K₀`. In characteristic zero this is `NumberField K`. In characteristic
`p` it is `TauCeti.IsFunctionField k₀ K`, and `k₀` is finite over `𝔽_p`.

(Artin and Whaples 1945, §§2–3, Theorems 2 and 3; Artin, *Algebraic Numbers and Algebraic
Functions*, Chapter 12.)

**Checks.**

- For `K = ℚ(i)` and `𝔮` the place above `3`: after step 2 the family is the normalized one with
  all exponents `1/2`, `N = 9`, `|3|_𝔮 = 1/3 = 9^(−1/2)`, so `κ = 2 = [K : ℚ]`. With `𝔮` the
  complex place, a disc of radius `ρ` is covered by `O(δ^(−2))` discs of radius `δρ` and
  `|·|_𝔮` is the usual absolute value, again `κ = 2`.
- For `ℚ` itself `κ = 1`, and the box with `b_∞ = A`, `b_p = 1` contains the `2⌊A⌋ + 1` integers
  of absolute value at most `A`: the bound `M · B^κ` is of the right order.
- For `ℂ(t)` step 3 fails: the box with all `b_i = 1` contains `ℂ`, which is infinite. For
  `ℚ(t)` likewise. The finiteness of the residue field at `𝔮` is what bounds a box.
- In step 1 for `K = 𝔽_3(t)`, `k₀ = 𝔽_3`, and any nonconstant element serves: with `t²` in place
  of `t` the degree `[K : K₀]` is `2`.

*Needs:* §§0.1, 0.3, 1.1–1.3; Mathlib `NumberField`, `Rat.AbsoluteValue.equiv_real_or_padic`,
`RatFunc.valuation_isEquiv_infty_or_adic`, `Transcendental`; Tau Ceti `TauCeti.IsFunctionField`.

### 1.5 The places of a global field

Let `K` be a global field. Prove, by cases through §1.4:

- every place of `K` is locally compact (`IsGlobalField.locallyCompactSpace_completion`);
  `Field.Place K` is countably infinite (`IsGlobalField.countable_place` for countability), so
  that the index type of every product formula family on `K` is countable; the archimedean places
  are finite in number (`IsGlobalField.finite_isArchimedean`), and there are none in positive
  characteristic;
- an equivalence `Field.Place K ≃ TauCeti.GlobalNumberFields.Place K` for a number field,
  extending the two maps of §0.1, with `‖x‖_v` equal to
  `TauCeti.GlobalNumberFields.normalizedAbsValue`; `exists_placeEquivNumberField` states that an
  equivalence with this equality exists;
- an equivalence `Field.Place F ≃ TauCeti.Place k F` for a finite field `k` and
  `TauCeti.IsFunctionField k F`, inverse to the map of §0.1, with
  `‖x‖_v = |k|^(−deg(P) ord_P x)` for `x ≠ 0` and `q_v = |k|^(deg P)`. In particular every place
  of `F` is trivial on `k`, and the right side does not depend on `k` among the finite subfields
  over which `F` is a function field. `exists_placeEquivFunctionField` states that an
  equivalence with the first equality exists;
- for a Dedekind domain `A` with fraction field `K`, not a field, the map of §0.1 identifies
  `IsDedekindDomain.HeightOneSpectrum A` with the complement of a set `S_A` of places that
  contains all archimedean places, and `S_A` is nonempty. `A` is the ring of elements of `K`
  integral at every place outside `S_A`, and every `O_S` with `S` nonempty is such an `A`, with
  `S_A = S`;
- `IsGlobalField.finprod_normAbs_eq_one`: for `x ∈ K^×`, `‖x‖_v = 1` for all but finitely many
  places (`IsGlobalField.finite_mulSupport_normAbs`), and `∏ᶠ v, ‖x‖_v = 1`. This is the product
  formula in its normalized form; with §0.3 it exhibits a product formula family on `K` indexed
  by all places.

*Route.* A number field has no places other than those of §0.1: a place restricts to a place of
`ℚ`, which by Ostrowski's theorem is real or `p`-adic, and the places of `K` above a given one
are finite in number and are the infinite places or the primes above `p` (§0.4). For a function
field a place is trivial on the finite field `k`, restricts to a place of `k(x)`, and the places
above a place of `k(x)` are those of `TauCeti.Place k F` by §0.4 and AlgebraicCurves §6.3. The
identification of the normalized absolute values is §0.3 with the residue cardinalities
`Ideal.absNorm` and `|k|^(deg P)`. The product formula is then that of §1.3.

That `O_S` is a Dedekind domain with fraction field `K` and with height-one primes the places
outside `S` is proved by cases. For a number field, `O_S` is Mathlib's `Set.integer` of the set
of primes of `𝓞 K` in `S`, which Tau Ceti proves to be a Dedekind domain for every set of primes
of every Dedekind domain (`TauCeti/RingTheory/DedekindDomain/SInteger/Basic.lean`). For a
function field, Riemann's theorem (AlgebraicCurves §3.4) gives for each `v ∈ S` an `x_v` with a
pole at `v` and no other pole, since `ℓ(n v) > ℓ((n − 1) v)` for large `n`; the sum `x` of the
`x_v` has pole set exactly `S`, and `O_S` is the integral closure `R_x` of `k[x]` in `K`, which
is a Dedekind domain with the stated primes by AlgebraicCurves §§2.1 and 2.2.

**Checks.**

- `ℚ(√2)` has two real places and no complex place; `ℚ(i)` one complex place; `𝔽_3(t)` none.
- For `K = 𝔽_9(t)`, regarded as a function field over `𝔽_3` or over `𝔽_9`: the place `t` has
  degree `2` over `𝔽_3` and degree `1` over `𝔽_9`, and `q_v = 3² = 9¹` in both.
- `A = ℤ[1/6]`: `S_A` is the real place together with the places `2` and `3`. `A = 𝔽_3[t]`:
  `S_A` is the place at infinity. `A = 𝔽_3[t, 1/t]`: `S_A = {0, ∞}`.
- For `x = 3/(1 + i)` in `ℚ(i)` the normalized values are `9/2`, `2`, `1/9` (§1.1).

*Needs:* §§0.1–0.4, 1.3, 1.4; Mathlib `IsDedekindDomain.HeightOneSpectrum`, `Ideal.absNorm`;
`Set.integer`; Tau Ceti `TauCeti.GlobalNumberFields.Place`,
`TauCeti.GlobalNumberFields.normalizedAbsValue`, `TauCeti.Place`, `TauCeti.Place.degree`, the
instance `IsDedekindDomain (S.integer K)`, `TauCeti.exists_forall_dim_eq_degree_add_one_sub_genus`;
GlobalNumberFields Layer 0; AlgebraicCurves §§0.3, 0.4, 2.1, 2.2, 3.4 and 6.3.

### 1.6 Finite extensions

Let `L/K` be a finite extension of fields. Prove:

- `IsGlobalField.of_finiteDimensional`: if `K` is global then `L` is global. No separability is
  assumed.
- `IsGlobalField.of_finiteDimensional_top`: if `L` is global then `K` is global.
- For `K` global and every place `v` of `K`, `L ⊗_K K_v` is reduced, so that
  `L ⊗_K K_v ≅ ∏_(w | v) L_w` as topological `K_v`-algebras, `Σ_(w | v) n_w = [L : K]`,
  `∏_(w | v) ‖x‖_w = ‖N_(L/K) x‖_v` and `Σ_(w | v) Tr_(L_w/K_v) x = Tr_(L/K) x` for `x ∈ L`
  (§0.4), whether or not `L/K` is separable.
- In characteristic `p`, with `K` global: `[K : K^p] = p`; the only purely inseparable extension
  of `K` of degree `p^m` inside an algebraic closure is `K^(1/p^m)`; and for `L = K^(1/p^m)`
  the restriction of places is a bijection `Field.Place L ≃ Field.Place K`, with `e_w = p^m`,
  `f_w = 1`, `q_w = q_v`, and the `p^m`-th power map is an isomorphism of topological fields
  `L_w ≅ K_v` carrying `O_w` to `O_v`.
- Every global field of characteristic `p` is finite and separable over `𝔽_p(x)` for some `x`.

*Route.* The first two statements follow from §1.4: a finite extension of a number field is a
number field, and a finite extension of a function field over `𝔽_p` is one
(`TauCeti.IsFunctionField.finite_extension`); a subfield `K` of a number field is a number
field; and if `L` is a function field over `𝔽_p` and finite over `K`, then `K` contains an
element transcendental over `𝔽_p`, and `L` is finite over `𝔽_p(x)` for it, hence so is `K`. The
reducedness of `L ⊗_K K_v` is automatic in characteristic zero. In characteristic `p` it is
proved for `L/K` separable by §0.4 and for `L = K^(1/p)`, where `L ⊗_K K_v = K_v[X]/(X^p − u)`
for a `u ∈ K` that is not a `p`-th power in `K`, and such a `u` is not a `p`-th power in `K_v`:
`K_v ≅ κ((π))` for a uniformizer `π ∈ K`, so `[K_v : K_v^p] = p` with basis the powers of `π`,
and `K = K^p(π)` because `π` is a separating element; a general extension is a tower of these.
The equality `[K : K^p] = p` is `TauCeti.IsFunctionField.finrank_fieldRange_frobenius` and the
existence of a separating element is
`TauCeti.IsFunctionField.exists_transcendental_and_isSeparable_adjoin_of_perfectField`; the
bijection on places is `TauCeti.Place.restrict_bijective_of_isPurelyInseparable`, and the sum of
local degrees is
`TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_eq_finrank_of_isFunctionField`.
This is a proof by cases on the characteristic.

(Cassels, §§9–12 and Appendix B; Artin, Chapter 12; AlgebraicCurves §8.11.)

**Checks.**

- `𝔽_2(s)/𝔽_2(t)`, `s² = t`: the computation of §0.4, with `L = K^(1/2)` and `s ↦ s² = t`
  the isomorphism `L ≅ K`.
- `ℚ(i)/ℚ` at `5`: `Σ n_w = 1 + 1 = 2`; for `x = 2 + i`, `∏_(w | 5) ‖x‖_w = 1/5 = ‖N x‖_5`.
- `𝔽_3(t)` is finite and not separable over `𝔽_3(t³)`, and finite and separable over `𝔽_3(t)`.
- A subfield of a global field of infinite index need not be global: `𝔽_3` in `𝔽_3(t)`, and the
  field of constants in general.

*Needs:* §§0.4, 1.3–1.5; Tau Ceti `TauCeti.IsFunctionField.finite_extension`,
`TauCeti.IsFunctionField.finrank_fieldRange_frobenius`,
`TauCeti.IsFunctionField.exists_transcendental_and_isSeparable_adjoin_of_perfectField`,
`TauCeti.Place.restrict_bijective_of_isPurelyInseparable`,
`TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_eq_finrank_of_isFunctionField`;
AlgebraicCurves §§6.3 and 8.11.

## Layer 2: completions, adeles and ideles

From here on `K` is a global field.

### 2.1 The local fields of a global field

For every place `v` of `K` the completion `K_v` is a nondiscrete locally compact field (§1.5).
Prove:

- at a nonarchimedean place, `K_v` has Mathlib's `IsNonarchimedeanLocalField` for the valuative
  relation of `v`; `O_v` is a compact open subring and a complete discrete valuation ring with
  residue field of `q_v` elements; `O_v^×` is a compact open subgroup of `K_v^×`; and the ideals
  `π_v^n O_v` are a basis of neighbourhoods of `0`;
- `K_v` and `K_v^×` are second countable, and `K` is dense in `K_v`;
- the comparison isomorphisms, each an isomorphism of topological fields under `K` carrying
  valuation ring to valuation ring: `K_v ≅ 𝔭.adicCompletion K` for a number field and
  `v` the place of `𝔭 : HeightOneSpectrum (𝓞 K)`; `K_v ≅ w.Completion` for `v` the place of
  `w : NumberField.InfinitePlace K`; `K_v ≅ P.Completion` for a function field and `v` the place
  of `P : TauCeti.Place k K`; and `K_v ≅ 𝔭.adicCompletion K` for a height-one prime of any
  Dedekind domain `A` with fraction field `K` (§1.5);
- under these isomorphisms `‖·‖_v` is the norm of `𝔭.adicCompletion K`, is `|·|` or `|·|²` on
  `w.Completion` through Mathlib's `ringEquivRealOfIsReal` and `ringEquivComplexOfIsComplex`,
  and is `q^(−deg(P) ord_P)`.

Each comparison is the uniqueness of the completion of `K` for one uniform structure (§0.2), so
the proofs are uniform. That `𝔭.adicCompletion K` is a nonarchimedean local field is Tau Ceti's
`IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`; the arithmetic
of the local fields themselves, their extensions and their ramification, is owned by the local
field roadmaps and is not developed here.

**Checks.**

- `ℚ_v = ℚ_p` with `O_v = ℤ_p` and `q_v = p`; `ℚ(i)` at the place above `3` has `q_v = 9` and at
  the place above `5` given by `2 + i` has `K_v = ℚ_5`.
- For `𝔽_3(t)` at the place `t`, `K_v = 𝔽_3((t))`; at infinity `K_v = 𝔽_3((1/t))` with
  uniformizer `1/t`; at `t² + 1`, `K_v ≅ 𝔽_9((π))` with `π = t² + 1`.
- The completion of `ℚ(√2)` at each of its two real places is `ℝ`, and the two embeddings of
  `ℚ(√2)` differ; the isomorphisms are under `K`, so the two completions are not identified with
  each other.

*Needs:* §§0.2, 0.3, 1.5; Mathlib `IsNonarchimedeanLocalField`,
`IsDedekindDomain.HeightOneSpectrum.adicCompletion`, `NumberField.InfinitePlace.Completion`,
`NumberField.InfinitePlace.Completion.ringEquivRealOfIsReal`,
`NumberField.InfinitePlace.Completion.ringEquivComplexOfIsComplex`; Tau Ceti
`IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`,
`TauCeti.Place.Completion`, `TauCeti.Place.completionEmbedding`; GlobalNumberFields Layer 0;
NumberFieldArithmetic §5.1; AlgebraicCurves §5.7.

### 2.2 The adele ring

Define

```text
AdeleRing K := Πʳ v : Field.Place K, [K_v, B_v]
```

Mathlib's restricted product over all places for the cofinite filter, where `B_v = O_v` at a
nonarchimedean place and `B_v = K_v` at an archimedean place; write `𝔸_K` for `AdeleRing K`. An
element is a family `(x_v)` with `x_v ∈ O_v` for all but finitely many `v`. Prove, uniformly:

- an element of `K` lies in `O_v` for all but finitely many `v`
  (`IsGlobalField.eventually_mem_integerSubring`), so that `x ↦ (x)_v` is a ring homomorphism
  `diagonal : K →+* 𝔸_K`, the diagonal map;
- `𝔸_K` is a commutative topological ring and a `K`-algebra through the diagonal map, which is
  injective; it is Hausdorff, locally compact (`IsGlobalField.locallyCompactSpace_adeleRing`),
  second countable and σ-compact;
- for a finite set `S` of places containing the archimedean ones, `𝔸_(K,S) = ∏_(v ∈ S) K_v ×
  ∏_(v ∉ S) O_v` is an open subring with the product topology, `𝔸_K` is the union of the
  `𝔸_(K,S)`, and a subset of `𝔸_K` is open exactly when it meets every `𝔸_(K,S)` in an open set;
- the projections `𝔸_K → K_v` are continuous open ring homomorphisms, and the inclusions
  `K_v → 𝔸_K` are closed embeddings of additive groups;
- for a set `T` of places, `𝔸_K ≅ 𝔸_K^T × K_T` as topological rings, where `𝔸_K^T` and `K_T`
  are the restricted products over the places outside `T` and in `T`; `K_T` is the product
  `∏_(v ∈ T) K_v` when `T` is finite. The notation `𝔸_(K,S)` is kept for the subring above, which
  is `K_S × ∏_(v ∉ S) O_v`. With `T` the
  archimedean places, `𝔸_K ≅ K_∞ × 𝔸_K^fin`, where `K_∞ = ∏_(v archimedean) K_v`; in positive
  characteristic `K_∞` is the empty product, a one-point space, and `𝔸_K = 𝔸_K^fin`;
- `𝔸_K` has a compact open subgroup exactly when `K` has positive characteristic; in
  characteristic zero the identity component of `𝔸_K` is `K_∞ × 0`;
- a subset of `𝔸_K` is relatively compact exactly when it lies in `∏_v C_v` for compact
  `C_v ⊆ K_v` with `C_v = O_v` for all but finitely many `v`.

The topology, the ring structure and local compactness are Mathlib's for `RestrictedProduct`;
the hypotheses to check are that the `B_v` are open subrings
(`Field.Place.fact_isOpen_integerSubring`) and that all but finitely many are compact, which is
§2.1 with the finiteness of the archimedean places. The decomposition along a
set of places and the description of compact subsets are RestrictedProducts Layers 1 and 2, and
second countability is the countability of `Field.Place K` (§1.5).

(Cassels, §§13–14; Weil, *Basic Number Theory*, Chapter IV, §1.)

**Checks.**

- In `𝔸_ℚ`, the family with `1/p` at every prime `p` is not an adele; the family with `p` at
  every prime `p` and `1` at the real place is an adele all of whose components are nonzero.
- Replacing `O_v` by another compact open subring at finitely many nonarchimedean places does
  not change the restricted product or its topology: for `ℚ(i)` at the place above `3`, the
  subring `ℤ_3 + 3ℤ_3[i]` of index `3` in `O_v = ℤ_3[i]` gives the same ring `𝔸_K`. For the
  additive groups, replacing `O_v` by the subgroup `π_v O_v` at finitely many places changes
  nothing, and replacing it at all places gives a different group: the adele with every
  component `1` is excluded.
- `𝔸_(𝔽_3(t))` has the compact open subring `∏_v O_v`. `𝔸_ℚ ≅ ℝ × 𝔸_ℚ^fin` has none: its
  identity component `ℝ` is not compact.
- The topology of `𝔸_ℚ` is strictly finer than the one induced by the product `∏_v ℚ_v`: the
  set `ℝ × ∏_p ℤ_p` is open in `𝔸_ℚ` and is not a neighbourhood of `0` for the product topology.

*Needs:* §§1.5, 2.1; Mathlib `RestrictedProduct` with its topological ring and local
compactness instances; RestrictedProducts Layers 0, 1 and 2.

### 2.3 Comparison with the existing adele rings

Prove the following comparisons. The first three are isomorphisms of topological rings that are
`K`-algebra maps and commute with the projections to the completions through the isomorphisms of
§2.1:

- an isomorphism `𝔸_K ≃ NumberField.AdeleRing (𝓞 K) K` for a number field `K`, restricting to
  `K_∞ ≃ NumberField.InfiniteAdeleRing K` and `𝔸_K^fin ≃ IsDedekindDomain.FiniteAdeleRing (𝓞 K) K`;
  `exists_adeleRingEquivNumberField` states that a ring isomorphism exists that is a
  homeomorphism and is compatible with the two diagonal maps of `K`;
- for a Dedekind domain `A` with fraction field `K`, not a field, and `S_A` as in §1.5,
  `𝔸_K^(S_A) ≃ IsDedekindDomain.FiniteAdeleRing A K`, so that
  `𝔸_K ≃ K_(S_A) × IsDedekindDomain.FiniteAdeleRing A K`, with `K_(S_A)` as in §2.2, the product
  `∏_(v ∈ S_A) K_v` when `S_A` is finite;
- for a finite field `k` and `TauCeti.IsFunctionField k K`, `𝔸_K` is the restricted product of
  the `P.Completion` over `P : TauCeti.Place k K` with respect to their valuation rings, which is
  the adele ring of AutomorphicLFunctionsAndLocalFactors §AL.0.6.1;
- for a function field, the repartition ring `A_K` of AlgebraicCurves §4.1, whose entries are in
  `K`, maps injectively to `𝔸_K` with dense image; for a divisor `D` the preimage of
  `𝔸_K(D) = {x | ord_v x_v ≥ −D(v) for all v}` is `TauCeti.adeleFiltration` at `D`; and
  `A_K/(A_K(D) + K) → 𝔸_K/(𝔸_K(D) + K)` is an isomorphism of `k`-vector spaces.

The first three are instances of one statement: a bijection of index types with compatible
isomorphisms of the factors, carrying the reference subrings to each other at all but finitely
many indices, induces an isomorphism of restricted products (RestrictedProducts Layer 1). The
fourth is not an isomorphism: its map is induced factorwise by the maps `K → K_v`, which carry
the integral elements of `K` at `v` into `O_v`, and is an instance of the componentwise maps of
restricted products (RestrictedProducts §1.1). The uniform theorems
of Layers 3 and 4 are transported along these isomorphisms to the existing carriers, and the
existing theorems about those carriers are the corresponding cases; the Checks of the later
sections record each agreement. Nothing proved about `NumberField.AdeleRing` in
GlobalNumberFields is proved again for it here.

**Checks.**

- `A = ℤ[1/6]`: `𝔸_ℚ ≅ ℝ × ℚ_2 × ℚ_3 × FiniteAdeleRing ℤ[1/6] ℚ`.
- `K = 𝔽_3(t)`. With `A = 𝔽_3[t]`: `𝔸_K ≅ 𝔽_3((1/t)) × FiniteAdeleRing A K`. With
  `A = 𝔽_3[1/t]`: `𝔸_K ≅ 𝔽_3((t)) × FiniteAdeleRing A K`. The two decompositions differ; a
  function field has no distinguished set of places at infinity, and `𝔸_K` does not depend on
  one.
- For `K = 𝔽_3(t)` and `D = 0`, `𝔸_K = 𝔸_K(0) + K` (§3.2), so both quotients in the last
  statement are `0`, of dimension the genus `0`.
- The repartition with entry `1/t` at the place `t` and `0` elsewhere maps to the adele with the
  same components; the family with entry `Σ_(n ≥ 0) t^(n!)` at the place `t` is an adele not in
  the image, since that power series is not a rational function.

*Needs:* §§1.5, 2.1, 2.2; Mathlib `NumberField.AdeleRing`, `NumberField.InfiniteAdeleRing`,
`IsDedekindDomain.FiniteAdeleRing`; Tau Ceti `TauCeti.Place.Completion`,
`TauCeti.adeleFiltration`; RestrictedProducts Layer 1; GlobalNumberFields Layers 4 and 5;
AlgebraicCurves §§4.1 and 5.7; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1.

### 2.4 The idele group

Define `IdeleGroup K := (𝔸_K)ˣ` with the units topology, the topology induced by
`a ↦ (a, a⁻¹)` from `𝔸_K × 𝔸_K`, the principal ideles `principalIdele : K^× →* (𝔸_K)ˣ`, the
diagonal map on units, and the idele class group `C_K` as the quotient of the idele group by the
principal ideles. Prove, uniformly:

- an isomorphism of topological groups `(𝔸_K)ˣ ≃ₜ* Πʳ v, [K_vˣ, B_vˣ]`, where `B_vˣ = O_v^×` at
  a nonarchimedean place and `K_v^×` at an archimedean place; the underlying group isomorphism is
  Mathlib's `RestrictedProduct.unitsEquiv`, and the content is that it is a homeomorphism;
- the idele group is a Hausdorff, locally compact, second countable topological group; an idele
  is a family `(a_v)` with `a_v ∈ K_v^×` for all `v` and `a_v ∈ O_v^×` for all but finitely many;
- the inclusion `(𝔸_K)ˣ → 𝔸_K` is continuous and is not an embedding; the map `a ↦ (a, a⁻¹)` is
  a closed embedding into `𝔸_K × 𝔸_K`;
- for finite `S` containing the archimedean places, `𝕀_(K,S) = ∏_(v ∈ S) K_v^× × ∏_(v ∉ S)
  O_v^×` is an open subgroup with the product topology;
- the divisor map `(𝔸_K)ˣ → ⨁_(v nonarchimedean) ℤ`, `a ↦ (ord_v a_v)_v`, is a continuous
  surjection onto a discrete group with kernel `𝕀_(K,S)` for `S` the archimedean places; for
  `x ∈ K^×` it is the divisor of `x`;
- the comparisons induced by §2.3 on unit groups: `(𝔸_K)ˣ ≃ₜ* NumberField.IdeleGroup (𝓞 K) K`
  and `C_K ≃ₜ* NumberField.IdeleClassGroup (𝓞 K) K` for a number field, and
  `(𝔸_K)ˣ ≃ₜ* J_F` and `C_K ≃ₜ* C_F` for a function field, where `J_F` and `C_F` are the idele
  group and idele class group of ArithmeticGaloisDuality §R02.3.2, carrying the divisor map to
  the family of orders used there.

(Cassels, §16; Weil, *Basic Number Theory*, Chapter IV, §3.)

**Checks.**

- The adele of `ℚ` with `p` at every prime `p` and `1` at the real place has every component
  invertible and is not an idele: its inverse has `1/p` at `p` and is not an adele.
- Let `a^(n)` be the idele of `ℚ` with the `n`-th prime `p_n` at the place `p_n` and `1`
  elsewhere. Then `a^(n) → 1` in `𝔸_ℚ`, because every basic neighbourhood
  `∏_(p ∈ S) (1 + p^k ℤ_p) × ∏_(p ∉ S) ℤ_p × (1 − ε, 1 + ε)` contains `a^(n)` once `p_n ∉ S`; and
  the inverses do not converge to `1` in `𝔸_ℚ`, because `1/p_n ∉ ℤ_(p_n)`. So `a^(n)` does not
  converge in the idele group, and the units topology is strictly finer than the subspace
  topology.
- For `K = 𝔽_3(t)` the idele with `t² + 1` at the place `t² + 1` and `1` elsewhere has divisor
  that place, of degree `2`.

*Needs:* §§2.1–2.3; Mathlib `RestrictedProduct.unitsEquiv`, `Units.isEmbedding_embedProduct`,
`NumberField.IdeleGroup`, `NumberField.IdeleClassGroup`; GlobalNumberFields Layer 6;
ArithmeticGaloisDuality §R02.3.2.

### 2.5 Base change, trace and norm

Let `L/K` be a finite extension; `L` is global by §1.6. Prove, uniformly given §1.6:

- the extension map `𝔸_K →+* 𝔸_L`, sending `(x_v)` to the family whose component at `w | v` is
  the image of `x_v` in `L_w`; it is a closed embedding, compatible with the diagonal maps, and
  compatible with composition in a tower;
- base change, `𝔸_K ⊗_K L ≃A[𝔸_K] 𝔸_L`, an isomorphism of topological `𝔸_K`-algebras
  for the module topology on the source, carrying `K ⊗_K L = L` to the diagonal `L`. Hence a
  `K`-basis of `L` gives an isomorphism of topological groups `𝔸_L ≅ 𝔸_K^n`, `n = [L : K]`,
  carrying `L` to `K^n`;
- the trace `𝔸_L → 𝔸_K` and the norm `(𝔸_L)ˣ → (𝔸_K)ˣ`, continuous, with component at `v` the
  sum of the local traces, respectively the product of the local norms, over `w | v`; they
  restrict to `Tr_(L/K)` and `N_(L/K)` on the diagonal, and `N(a) = a^n` for an idele `a` of `K`
  regarded in `𝔸_L` by the extension map. When `L/K` is not separable, `Tr_(L/K) = 0` and every
  local trace `Tr_(L_w/K_v)` is `0`, so the trace on adeles is `0`; the composition of a
  character of `𝔸_K/K` with the trace is then trivial and is not a character with which `𝔸_L` is
  self-dual.
  Layer 4 therefore takes an arbitrary nontrivial character of `𝔸_L/L`;
- for `L = K^(1/p^m)` in characteristic `p`, the `p^m`-th power map is an isomorphism of
  topological rings `𝔸_L ≅ 𝔸_K`, and the norm on ideles is this map;
- for a number field the first two agree, under §2.3, with
  `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv` and the extension maps of GlobalNumberFields
  Layer 8, which also owns the Galois action on adeles and ideles of number fields.

*Route.* At each place, `L ⊗_K K_v ≅ ∏_(w | v) L_w` as topological `K_v`-algebras (§1.6). For a
`K`-basis `ω₁, …, ω_n` of `L`, the `O_v`-span of the `ω_j` equals `∏_(w | v) O_w` for all but
finitely many `v`: choose `S` nonempty; the integral closure `B` of `O_S` in `L` is a finite
`O_S`-module, so it and `⨁ O_S ω_j` are lattices in `L` and agree after inverting finitely many
places, and `B ⊗ O_v = ∏_(w | v) O_w`. Finiteness of `B` is proved by cases. For number fields
the extension is separable and the trace form gives it. For function fields over the finite
field `k`, take `x ∈ K` with pole set exactly `S` (§1.5), so that `O_S` is the integral closure
`R_x` of `k[x]` in `K` and `B` is the integral closure of `k[x]` in `L`; this is a finite
`k[x]`-module by AlgebraicCurves §2.1, which proves finiteness of the normalization of `k[x]`
in every finite extension of `k(x)` with no separability hypothesis, and so `B` is finite over
`O_S`. The two facts give a bijection of index types with
compatible isomorphisms of factors and reference subrings, hence the isomorphism of restricted
products.

(Cassels, §14, Lemma; Weil, *Basic Number Theory*, Chapter IV, §1, Theorem 1.)

**Checks.**

- `L = ℚ(i)`, basis `1, i`: `ℤ_p ⊕ ℤ_p i` is the product of the `O_w`, `w | p`, for every `p`,
  including `p = 2` where it is the valuation ring `ℤ_2[i]` of the ramified extension and
  `p = 5` where it is `ℤ_5 × ℤ_5`. With the basis `1, 2i` the span at `2` is `ℤ_2 ⊕ 2ℤ_2 i`,
  which is not `ℤ_2[i]`: equality holds at all but finitely many places and not at all.
- The norm of the idele of `ℚ(i)` with `1 + i` at the place above `2` and `1` elsewhere is the
  idele of `ℚ` with `2` at the place `2` and `1` elsewhere.
- For `L = 𝔽_2(s)`, `s² = t`: the idele of `L` with `s` at the place `s` and `1` elsewhere maps
  under squaring to the idele of `K` with `t` at the place `t` and `1` elsewhere.

*Needs:* §§0.4, 1.5, 1.6, 2.2–2.4; AlgebraicCurves §§2.1 and 2.2; Mathlib `IsModuleTopology`,
`TensorProduct`,
`ContinuousAlgEquiv`; Tau Ceti `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv`;
RestrictedProducts Layer 1; GlobalNumberFields Layer 8.

## Layer 3: the arithmetic of a global field in its adeles

### 3.1 The idele norm and the product formula

Define `ideleNorm : (𝔸_K)ˣ →* ℝ≥0ˣ`, `|a| = ∏_v ‖a_v‖_v`, a finite product. Prove:

- it is a continuous homomorphism (`ideleNorm_mul`, `continuous_ideleNorm`), and an open map onto
  its image;
- `ideleNorm_principalIdele`: `|x| = 1` for `x ∈ K^×`. This is the product formula of §1.5 and is
  the only input; the norm therefore descends to `C_K`. Write `𝕀_K¹` for its kernel in the
  ideles and `C_K¹` for its kernel in `C_K`;
- `ideleNorm_eq_distribHaarChar`: `|a| = MeasureTheory.distribHaarChar 𝔸_K a`. Multiplication by
  an idele `a` scales every Haar measure of the additive group `𝔸_K` by `|a|`;
- the image of the norm is a closed subgroup of `ℝ_(>0)` other than `1`. In characteristic zero
  it is `ℝ_(>0)` (`range_ideleNorm_of_charZero`), and for each archimedean place `v` the map
  `t ↦` (the idele with a positive real number of normalized absolute value `t` at `v` and `1`
  elsewhere) is a continuous section.
  In characteristic `p` it is `q^(δℤ)`, where `q` is the cardinality of the field of constants
  and `δ` is the greatest common divisor of the degrees of the places; and `δ = 1`, so the image
  is `q^ℤ` (`range_ideleNorm_of_charP`);
- `|N_(L/K) a| = |a|` for a finite extension `L/K` and an idele `a` of `L`;
- on `𝕀_K¹` the units topology coincides with the subspace topology of `𝔸_K`, and `𝕀_K¹` is
  closed in `𝔸_K`;
- agreement: under §2.4 the norm is `TauCeti.GlobalNumberFields.ideleNorm` for a number field,
  and is `a ↦ q^(−deg a)` for the degree of ArithmeticGaloisDuality §R02.3.2 for a function
  field.

*Route.* Continuity is on each open subgroup `𝕀_(K,S)`, where the norm is a finite product of
continuous functions. The identification with the Haar character is the definition of `‖·‖_v`
(§0.3) and the restricted product of Haar measures (AnalyticNumberTheoryPartII §5.3f): a box
`∏ C_v` is scaled by `∏ ‖a_v‖_v`. This statement is uniform, and for a number field it is
AdelicAlgebraicGroups §0.4, *idele-haar-character*. The equality `δ = 1` is F. K. Schmidt's
theorem, FunctionFieldArithmetic §0.2, and is the only part by cases. For the two topologies on
`𝕀_K¹`: if `|a| = 1` and `a` is close in `𝔸_K` to `b ∈ 𝕀_K¹`, then `‖a_v‖_v ≤ 1` outside a
finite set `S` that contains the places where `b` is not a unit, and the product over `S` is
close to that of `b`, which is `1`; so the product over the places outside `S` is greater than
`1/2`, which forces `‖a_v‖_v = 1` at every `v ∉ S`, the values there being powers of
`q_v ≥ 2`. Closedness of `𝕀_K¹` in `𝔸_K` is a separate argument. For an adele `a` the product
`P(a) = ∏_v ‖a_v‖_v` is defined in `[0, ∞)`, since all but finitely many factors are at most
`1`, and `𝕀_K¹` is the set where `P = 1`: an adele with `P(a) = 1` has every component nonzero
and all but finitely many of norm `1`, so it is an idele. Let `P(a) ≠ 1`. If `P(a) < 1`, choose
a finite `S` containing the archimedean places and the places with `‖a_v‖_v > 1` such that
`∏_(v ∈ S) ‖a_v‖_v < 1`; the adeles `b` close to `a` at the places of `S` and integral outside
`S` form a neighbourhood of `a` on which `P < 1`. If `P(a) = c > 1`, choose `S` containing also
the places with `‖a_v‖_v ≠ 1` and those with `q_v ≤ 2c`; for `b` in the same kind of
neighbourhood with `∏_(v ∈ S) ‖b_v‖_v` in the interval from `1` to `2c`, either `‖b_v‖_v = 1`
for all `v ∉ S` and `P(b) > 1`, or some `‖b_v‖_v ≤ 1/q_v < 1/(2c)` and `P(b) < 1`.

(Cassels, §16; Weil, *Basic Number Theory*, Chapter IV, §§3–4.)

**Checks.**

- The idele of `ℚ` with `2` at the real place and `1` elsewhere has norm `2`. The principal
  idele `2` has real component of norm `2`, `2`-adic component of norm `1/2`, and norm `1`.
- The idele of `ℚ(i)` with `1 + i` at the complex place and `1` elsewhere has norm `2`, not
  `√2`.
- For `K = 𝔽_3(t)`: the idele with `t` at the place `t` has norm `1/3`, so the image is `3^ℤ`;
  the idele with `t² + 1` at the place `t² + 1` has norm `1/9`.
- Multiplication by the principal idele `2` on `𝔸_ℚ` carries `[0, 1) × ∏_p ℤ_p` to
  `[0, 2) × 2ℤ_2 × ∏_(p ≠ 2) ℤ_p`, of the same measure `2 · (1/2)`.
- The ideles `b^(n)` of `ℚ` with `p_n` at the place `p_n`, `p_n` at the real place and `1`
  elsewhere have norm `1` and do not converge in `𝔸_ℚ`: the sequence `a^(n)` of §2.4 has no
  counterpart inside `𝕀_ℚ¹`.

*Needs:* §§0.3, 1.5, 2.4, 2.5; Mathlib `MeasureTheory.distribHaarChar`; Tau Ceti
`TauCeti.GlobalNumberFields.ideleNorm`; AnalyticNumberTheoryPartII §5.3f; AdelicAlgebraicGroups
§0.4; FunctionFieldArithmetic §0.2; ArithmeticGaloisDuality §R02.3.2.

### 3.2 Discreteness and compactness of the additive quotient

Prove:

- `discreteTopology_range_diagonal`: the image of `K` in `𝔸_K` is discrete, hence closed.
  *Uniform.* For a place `v₀`, the open set `U` of adeles with `‖x_v‖_v ≤ 1` at every
  nonarchimedean `v ≠ v₀`, and `‖x_v‖_v < 1` at every archimedean `v` and at `v₀`, contains no
  nonzero element of `K`, by the product formula;
- `𝔸_K/K` is compact; equivalently there is a compact `W ⊆ 𝔸_K` with `𝔸_K = K + W`
  (`exists_isCompact_forall_exists_sub_diagonal_mem`). *By cases for the rational fields, then
  uniform.* By §1.4 and §1.6, `K` is
  finite over `K₀ = ℚ` or `K₀ = 𝔽_p(t)`, and §2.5 gives `𝔸_K/K ≅ (𝔸_(K₀)/K₀)^n`;
- for `K₀ = ℚ`: `𝔸_ℚ = ℚ + [0, 1) × ∏_p ℤ_p`, a direct decomposition; this is GlobalNumberFields
  Layer 5 under §2.3;
- for `K₀ = k(t)` with `k` finite: `𝔸_(K₀) = K₀ ⊕ (𝔪_∞ × ∏_(v ≠ ∞) O_v)`, where `𝔪_∞` is the
  maximal ideal at infinity. Subtract from an adele the sum of its principal parts at the finite
  places, a rational function vanishing at infinity; then subtract the polynomial part of the
  component at infinity; and a polynomial lying in `𝔪_∞` is `0`;
- agreement: for a number field these are GlobalNumberFields Layer 5
  (`TauCeti.GlobalNumberFields.discreteTopology_principalSubgroup`,
  `TauCeti.GlobalNumberFields.exists_isCompact_forall_exists_sub_algebraMap_mem`), and for a
  function field the discreteness and cocompactness of the rational diagonal in
  AutomorphicLFunctionsAndLocalFactors §AL.0.6.1.

(Cassels, §14, Theorem; Weil, *Basic Number Theory*, Chapter IV, §2, Theorem 2.)

**Checks.**

- In `𝔸_ℚ`, the adele with `1/2` at the place `2` and `0` elsewhere differs by the rational
  number `−1/2` from the adele with `1/2` at the real place, `1` at `2` and `1/2` at every odd
  prime, which lies in `[0, 1) × ∏_p ℤ_p`.
- In `𝔸_(𝔽_3(t))`, the adele with `1/t` at the place `t` and `0` elsewhere differs by the
  rational function `1/t` from the adele with `0` at the place `t` and `−1/t` elsewhere, which
  is a unit at the other finite places and lies in `𝔪_∞` at infinity.
- `𝔽_3(t) ∩ (𝔪_∞ × ∏_(v ≠ ∞) O_v) = 0` and `𝔽_3(t) ∩ ∏_v O_v = 𝔽_3`: the constants are
  integral everywhere, so `∏_v O_v` does not inject into `𝔸_K/K`.
- With a place removed the statement fails: `ℚ` is dense in `𝔸_ℚ^fin` and `ℤ[1/p]` is dense in
  `ℝ × ∏_(ℓ ≠ p) ℤ_ℓ` (§3.3), so `K` is not discrete in the adeles away from a place.
- The neighbourhood `U` must be strict at some place: the set with `‖x_v‖_v ≤ 1` at every place
  contains the roots of unity, and for `ℚ` it contains `±1`.

*Needs:* §§1.4–1.6, 2.2, 2.3, 2.5, 3.1; Tau Ceti
`TauCeti.GlobalNumberFields.discreteTopology_principalSubgroup`,
`TauCeti.GlobalNumberFields.exists_isCompact_forall_exists_sub_algebraMap_mem`;
GlobalNumberFields Layer 5; AlgebraicCurves §1.1.

### 3.3 The adelic Minkowski lemma and strong approximation

Prove, uniformly from §§3.1 and 3.2:

- `exists_ne_zero_forall_normAbs_le`: there is a constant `C_K > 0` such that for every idele `a`
  with `|a| > C_K` there is `x ∈ K^×` with `‖x‖_v ≤ ‖a_v‖_v` for every place `v`;
- strong approximation: for every place `v₀`, the image of `K` in `𝔸_K^(v₀)`, the adeles away
  from `v₀`, is dense; equivalently `K + K_(v₀)` is dense in `𝔸_K`;
- the explicit form, `exists_forall_norm_sub_lt_and_mem_integerSubring`: for a place `v₀`, a
  finite set `S` of places not containing `v₀`, elements `x_v ∈ K_v` for `v ∈ S` and `ε > 0`,
  there is `x ∈ K` with `‖x − x_v‖_v < ε` for `v ∈ S` and `x ∈ O_v` for every nonarchimedean
  `v ∉ S ∪ {v₀}`;
- agreement: with all archimedean places of a number field left out this is
  `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` of GlobalNumberFields Layer 6, and
  for a function field it is AlgebraicCurves §5.3.

*Route.* Let `μ` be a Haar measure on `𝔸_K` and `T` the set of adeles with `‖x_v‖_v ≤ 1` at
nonarchimedean places and `‖x_v‖_v ≤ 1/4` at archimedean places, a compact neighbourhood of `0`
with `T − T` contained in the set where `‖x_v‖_v ≤ 1` for all `v`. If `μ(aT) = |a| μ(T)`
exceeds the measure of `𝔸_K/K` (finite by §3.2), then `aT → 𝔸_K/K` is not injective, and the
difference of two points with the same image is the required `x`. So `C_K = μ(𝔸_K/K)/μ(T)`
works. For strong approximation take `W` compact with `𝔸_K = K + W`, contained in a set
`‖x_v‖_v ≤ δ_v` with `δ_v = 1` for almost all `v`; choose by the first statement `λ ∈ K^×` with
`‖λ‖_v ≤ ε/(4 δ_v)` for `v ∈ S` and `‖λ‖_v ≤ 1/δ_v` for the other `v ≠ v₀`, which is possible
because the bound at `v₀` is free and can be taken as large as needed; then
`𝔸_K = λ𝔸_K = K + λW`.

(Cassels, §§13–15; Weil, *Basic Number Theory*, Chapter IV, §2, Corollary 2 of Theorem 3.)

**Checks.**

- `K = ℚ`: with `μ` the integral measure, `μ(T) = 1/2` for `T = [−1/4, 1/4] × ∏_p ℤ_p` and
  `μ(𝔸_ℚ/ℚ) = 1`, so `C_ℚ = 2` works. The idele with `A > 2` at the real place and `1` elsewhere
  admits `x = 1`. The best constant is smaller; §4.2 gives the value obtained with the larger
  set `‖x_v‖_v ≤ 1/2` at real places.
- `K = 𝔽_3(t)`: there are no archimedean places, `T = ∏_v O_v` is a subgroup, and
  `μ(𝔸_K/K)/μ(T) = 1/3` (§3.2). An idele with `|a| ≥ 1`, that is with divisor of degree `≤ 0`
  in the sign convention `|a| = q^(−deg a)`, has `x`; this is `L(D) ≠ 0` for `deg D ≥ 0` on the
  projective line. For `|a| = 1/3` there need be none: for `a` equal to `t` at the place `t` an
  `x` would vanish at `t` and have no poles.
- Strong approximation for `ℚ` away from the real place: `x = 5/2` has `x − 1/2 = 2 ∈ 2ℤ_2`,
  `x − 1 = 3/2 ∈ 3ℤ_3`, and `x ∈ ℤ_p` for `p ≥ 5`.
- Strong approximation for `ℚ` away from `3`: `x = 116/81` lies in `ℤ_p` for every `p ≠ 3`, is
  `≡ 0` modulo `4ℤ_2`, and `|x − √2| < 0.018`.
- For `𝔽_q(t)` away from infinity it is the Chinese remainder theorem for `𝔽_q[t]`.
- No place can be kept: `K` is discrete in `𝔸_K` (§3.2).

*Needs:* §§2.2, 3.1, 3.2; Mathlib `MeasureTheory.Measure.IsAddHaarMeasure`; GlobalNumberFields
Layer 6; AlgebraicCurves §5.3.

### 3.4 Compactness of the idele classes of norm one

Prove, uniformly from §§3.1–3.3:

- `K^×` is discrete and closed in the idele group, and `C_K` is a Hausdorff locally compact
  group;
- `C_K¹ = 𝕀_K¹/K^×` is compact
  (`exists_isCompact_forall_normOne_exists_principalIdele_mul_mem`: a compact set of ideles meets
  every class of norm one);
- `C_K/C_K¹` is isomorphic through the norm to its image: `ℝ_(>0)` in characteristic zero, the
  infinite cyclic discrete group `q^ℤ` in characteristic `p`. In characteristic zero
  `C_K ≅ C_K¹ × ℝ_(>0)` as topological groups, through the section that puts `t^(1/n)`, in the
  usual absolute value, at every archimedean place, `n = [K : ℚ]`. In characteristic `p`, `C_K¹`
  is open in `C_K` and `C_K ≅ C_K¹ × ℤ` after the choice of an idele of norm `q⁻¹`;
- in both cases: for an idele `a` with `|a| ≠ 1`, the quotient of `C_K` by the subgroup
  generated by the class of `a` is compact; and `C_K` itself is not compact;
- agreement: `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne` of GlobalNumberFields
  Layer 6, and the compactness of the degree-zero idele classes with `C_F ≅ ker(deg) × ℤ` of
  ArithmeticGaloisDuality §R02.3.2.

*Route.* Discreteness of `K^×` follows from §3.2 through the embedding `a ↦ (a, a⁻¹)`. Fix an
idele `c` with `|c| > C_K` and let `W` be the compact set of adeles with `‖x_v‖_v ≤ ‖c_v‖_v`.
For `b ∈ 𝕀_K¹`, §3.3 applied to `b⁻¹c` and to `bc` gives `x, y ∈ K^×` with `xb ∈ W` and
`y b⁻¹ ∈ W`; then `xy ∈ K^× ∩ W·W`, a finite set `{z₁, …, z_m}`, so `(xb, (xb)⁻¹)` lies in the
compact set `⋃_i W × z_i⁻¹W` of `𝔸_K × 𝔸_K`, whose intersection with the closed image of the
ideles maps onto `C_K¹`.

(Cassels, §16, Theorem; Weil, *Basic Number Theory*, Chapter IV, §4, Theorem 6.)

**Checks.**

- `K = ℚ`: every idele is uniquely `x · (t, u)` with `x ∈ ℚ^×`, `t > 0` at the real place and
  `u ∈ ∏_p ℤ_p^×`, so `C_ℚ ≅ ℝ_(>0) × ∏_p ℤ_p^×` and `C_ℚ¹ ≅ ∏_p ℤ_p^×`, compact.
- `K = 𝔽_3(t)`: `C_K¹ ≅ (∏_v O_v^×)/𝔽_3^×`, compact, and `C_K ≅ C_K¹ × ℤ` with the idele `t` at
  the place `t` as generator.
- `K = ℚ(√2)`, of class number `1`: `C_K¹` is the image of `N × ∏_v O_v^×`, where `N`, the
  norm-one part of `ℝ^× × ℝ^×`, is the four lines `(±e^u, ±e^(−u))`. It is compact because the
  units `±(1 + √2)^n` act on `N` with compact quotient: `1 + √2` has norm `−1`, since
  `(1 + √2)(1 − √2) = −1`, and carries the line with signs `(+, +)` to the line with signs
  `(+, −)`, and `(1 + √2)² = 3 + 2√2` shifts `u` on the line `(+, +)` by `2 log(1 + √2)`. The
  line `(e^u, e^(−u))` alone, with every finite component `1`, maps injectively to `C_K¹`, since
  a principal idele whose finite components are all `1` is `1`; its image is a one-parameter
  subgroup that is not closed. Compactness of `C_K¹` contains the existence of a unit of infinite
  order.
- In characteristic zero the norm-one subgroup is not open: `C_ℚ/C_ℚ¹ ≅ ℝ_(>0)` is connected.

*Needs:* §§2.4, 3.1–3.3; Tau Ceti
`TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`; GlobalNumberFields Layer 6;
ArithmeticGaloisDuality §R02.3.2.

### 3.5 Class groups and `S`-units

Let `S` be a finite nonempty set of places containing the archimedean ones, `O_S` the ring of
`S`-integers and `𝕀_(K,S)` as in §2.4. The first statement is §1.5's and is proved there by
cases; the others are proved uniformly from it and §3.4:

- `O_S` is a Dedekind domain with fraction field `K`, not a field, with `S_(O_S) = S` (§1.5);
- an isomorphism `(𝔸_K)ˣ/(K^× · 𝕀_(K,S)) ≃* ClassGroup O_S`, induced by the divisor map of
  §2.4;
- `ClassGroup O_S` is finite. It is the image of the compact group `C_K¹` in a discrete group,
  up to the finite index of `|𝕀_(K,S)|` in `|(𝔸_K)ˣ|`, which is `1` in characteristic zero.
  Consequently every Dedekind domain `A` with fraction field `K` has finite class group
  (`IsGlobalField.finite_classGroup`): if `A` is not a field, `ClassGroup A` is a quotient of
  `ClassGroup O_S` for any finite nonempty `S ⊆ S_A` containing the archimedean places;
- in characteristic `p`, the group `𝕀_K¹/(K^× · ∏_v O_v^×)` of divisor classes of degree zero is
  finite, of order `h`; and for `S = {v₀}`, `|ClassGroup O_S| = h · deg v₀`, by the surjectivity
  of the degree (§3.1);
- the group `μ(K)` of `x ∈ K^×` with `‖x‖_v = 1` for all `v` is finite and cyclic; it is the
  group of roots of unity of `K`, and in characteristic `p` it is the multiplicative group of
  the field of constants;
- `sUnits_rank`: `O_S^×` is finitely generated with torsion subgroup `μ(K)`, and `O_S^×/μ(K)` is
  free of rank `|S| − 1`. The map `x ↦ (log ‖x‖_v)_(v ∈ S)` has kernel `μ(K)` and image a
  lattice in the hyperplane `Σ_v y_v = 0` of `ℝ^S`, discrete with compact quotient;
- agreement: Mathlib's finiteness of `ClassGroup (𝓞 K)` and Dirichlet's unit theorem
  (`NumberField.Units.rank`), HeightsAndUnits §4.2 for the `S`-units of a number field,
  ArithmeticGaloisDuality §R02.3.2 and AlgebraicCurves §5.6 for a function field
  (`TauCeti.Divisor.finite_ker_degreeClass`, `TauCeti.Divisor.finite_classGroup_of_finite`).

*Route.* `𝕀_(K,S)¹/O_S^×` is an open, hence closed, subgroup of the compact group `C_K¹`, so it
is compact. The logarithm map carries `𝕀_(K,S)¹` onto the set of points `y` of the hyperplane
with `y_v ∈ (log q_v) ℤ` at the nonarchimedean `v ∈ S`. In characteristic zero this is a closed
subgroup with compact quotient in the hyperplane, because some place of `S` is archimedean; in
characteristic `p` it is the lattice `(∏_(v ∈ S) (log q_v) ℤ) ∩ {Σ y_v = 0}`, of rank
`|S| − 1`. The kernel of the logarithm map is compact; so the image of `O_S^×` is discrete with
compact quotient in the hyperplane. The kernel `μ(K)` is the intersection of the discrete `K^×`
with a compact set.

(Cassels, §§17–18; Weil, *Basic Number Theory*, Chapter IV, §4, Theorems 8 and 9.)

**Checks.**

- `K = ℚ`, `S = {∞, 2, 3}`: `O_S = ℤ[1/6]`, `O_S^× = ±2^a 3^b`, rank `2 = |S| − 1`.
- `K = 𝔽_3(t)`, `S = {∞}`: `O_S = 𝔽_3[t]`, units `𝔽_3^×`, rank `0`, class group trivial.
  `S = {0, ∞}`: `O_S = 𝔽_3[t, 1/t]`, units `𝔽_3^× · t^ℤ`, rank `1`.
- `K = 𝔽_3(t)`, `S = {v₀}` with `v₀` the place `t² + 1` of degree `2`: `O_S` is the ring of
  `f/(t² + 1)^n` with `deg f ≤ 2n`; its units are `𝔽_3^×`: a unit has order `0` at every place
  other than `v₀`, so it is `c (t² + 1)^k` with `c ∈ 𝔽_3^×`, and `ord_∞ (c (t² + 1)^k) = −2k`
  vanishes only for `k = 0`; and its class group has order `h · deg v₀ = 1 · 2`, generated by the
  class of a place of degree one. A class number that forgot `deg v₀` would be `1`.
- `K` the function field of `y² = x³ − x` over `𝔽_3`, `S` the place at infinity:
  `x³ − x` vanishes at every `x ∈ 𝔽_3`, so the curve has the three points `(x, 0)` and the point
  at infinity, `h = 4`, and `ClassGroup 𝔽_3[x, y]/(y² − x³ + x)` has order `4`; the three affine
  points have order `2`, so it is `(ℤ/2)²`.
- `K = ℚ(√−5)`, `S` the complex place: class number `2`, units `±1`, rank `0`. Adding the place
  above `2`, whose square is `(2)`: `O_S = ℤ[√−5, 1/2]` has trivial class group and unit rank
  `1`, with `2` a unit of infinite order.
- In characteristic `p` with `S` empty, `O_S` would be the field of constants and the quotient
  `(𝔸_K)ˣ/(K^× ∏_v O_v^×)` is the full divisor class group, infinite; `S` nonempty is used.

*Needs:* §§1.5, 2.4, 3.1, 3.4; Mathlib `ClassGroup`, `IsDedekindDomain`,
`NumberField.Units.rank`, `NumberField.RingOfIntegers.instFintypeClassGroup`; Tau Ceti
`TauCeti.Divisor.finite_ker_degreeClass`, `TauCeti.Divisor.finite_classGroup_of_finite`;
HeightsAndUnits §4.2; ArithmeticGaloisDuality §R02.3.2; AlgebraicCurves §5.6.

### 3.6 Uniqueness of the product formula

Prove, uniformly from §3.5, `IsProductFormulaFamily.eq_normAbs_rpow`: let `(v, e)` be a product
formula family on the global field `K` with nonempty index type `ι`. Then

- `i ↦ Field.Place.mk (v i)` is a bijection from `ι` onto `Field.Place K`;
- there is one `c > 0` such that `(v i x)^(e i) = ‖x‖_(mk (v i))^c` for all `i` and `x`.

So the set of places in the axioms of Artin and Whaples is the set of all places of the field,
and the valuations are the normalized ones up to a common exponent; every nonempty product
formula family on a global field satisfies Axiom 2; and a field has at most one structure of
global field in the sense of a family with chosen valuations, up to the exponent `c`.

*Route.* For each place `w` put `ρ_w = e_i c_i` if `w` is the place of `v i`, where
`v i = ‖·‖_w^(c_i)` (§0.3), and `ρ_w = 0` if `w` is the place of no member. Then
`Σ_w ρ_w log ‖x‖_w = 0` for all `x ∈ K^×`. Given two places `w₁ ≠ w₂`, let `S` be a finite set
containing them and the archimedean places. By §3.5 the logarithms of the `S`-units span the
hyperplane `Σ_(w ∈ S) y_w = 0`, so the linear form `(ρ_w)_(w ∈ S)`, which vanishes on them,
is a multiple of `(1, …, 1)`, and `ρ_(w₁) = ρ_(w₂)`. Hence `ρ` is constant, and it is not `0`
because `ι` is nonempty.

(Artin and Whaples 1945, §3; Artin and Whaples 1946.)

**Checks.**

- `ℚ(i)`: the family with the usual absolute value of `ℂ` and exponent `2` at the complex place
  and `N(𝔭)^(−ord_𝔭)` with exponent `1`, and the family with the usual absolute value and
  exponent `1` and `N(𝔭)^(−ord_𝔭/2)` with exponent `1`, are both product formula families; they
  have `c = 1` and `c = 1/2`.
- A family on `ℚ` that omits a place, or that changes the exponent at one place, is excluded
  (§1.1): the form `ρ` would not be constant.
- The empty family is a product formula family. For it the clause on `c` holds vacuously, and
  the first clause fails: a map from the empty index type is not onto `Field.Place K`, which is
  nonempty for a global field. Nonemptiness is used.
- On `ℂ(t)`, which is not global, the conclusion fails: the family of §1.1 misses every place
  that is not trivial on `ℂ`, and there are such places, since `ℂ(t)` embeds in `ℂ`.

*Needs:* §§0.3, 1.1, 1.5, 3.5.

## Layer 4: duality and measures

### 4.1 Characters of the adele classes and self-duality

Prove, uniformly from §§3.2 and 3.3 and the duality theory of locally compact abelian groups:

- there is a nontrivial character of `𝔸_K` that is trivial on `K` (`exists_addChar_adeleRing`);
- `adeleRing_selfDual`: for every such `ψ`, the map `α_ψ : 𝔸_K → PontryaginDual 𝔸_K`,
  `a ↦ (x ↦ ψ(ax))`, is an isomorphism of topological groups, and the annihilator of `K` is
  `α_ψ(K)`. Hence the characters of `𝔸_K/K` are the `x ↦ ψ(ξx)`, `ξ ∈ K`, each for exactly one
  `ξ`; the Pontryagin dual of the compact group `𝔸_K/K` is the discrete group `K`; and the
  nontrivial characters of `𝔸_K` trivial on `K` are the `ψ(c ·)`, `c ∈ K^×`;
- for every place `v` the restriction `ψ_v` of `ψ` to `K_v` is nontrivial, `ψ = ∏_v ψ_v` on
  `𝔸_K`, and `a ↦ ψ_v(a ·)` is an isomorphism of topological groups from `K_v` to its dual;
- the *conductor exponent* `d_v(ψ) ∈ ℤ` at a nonarchimedean place: the largest `d` with `ψ_v`
  trivial on `π_v^(−d) O_v`. The annihilator of `O_v` under `ψ_v` is `π_v^(−d_v(ψ)) O_v`;
  `d_v(ψ) = 0` for all but finitely many `v`; and `d_v(ψ(c ·)) = d_v(ψ) + ord_v c` for
  `c ∈ K^×`;
- agreement: for a number field and the standard character of
  AnalyticNumberTheoryPartII §5.3g, `d_v(ψ)` is the exponent of the local different, and the
  statements are `adeleRing_selfDual` of §5.3h. For a function field and the residue character
  of a differential `ω` in AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, `d_v(ψ) = ord_v ω`,
  so that `Σ_v d_v(ψ) deg v = 2g − 2`.

*Route.* `𝔸_K/K` is a compact Hausdorff group with more than one element, so it has a
nontrivial character, by point separation. Let `ψ` be one. If `ψ_v` were trivial for some `v`,
`ψ` would be trivial on `K + K_v`, which is dense (§3.3). So each `ψ_v` is nontrivial, and
`α_ψ` is injective: `ψ(ax) = 1` for all `x` forces `a_v = 0` for all `v`. The annihilator of
`α_ψ(𝔸_K)` in the double dual `𝔸_K` is `0`, so the image is dense. Let `Γ` be the annihilator
of `K`, the dual of `𝔸_K/K`, a discrete group. Then `α_ψ⁻¹(Γ)` is a discrete subgroup of `𝔸_K`
containing `K` and stable under multiplication by `K`; its image in the compact group `𝔸_K/K`
is finite, and a finite vector space over the infinite field `K` is `0`; so `α_ψ⁻¹(Γ) = K`. The
induced map `𝔸_K/K → (PontryaginDual 𝔸_K)/Γ` is therefore a continuous injection of a compact
group with dense image into a Hausdorff group, hence an isomorphism of topological groups. Its
dual is a map from the annihilator of `Γ`, which is `K`, to the dual `Γ` of `𝔸_K/K`, it sends
`ξ` to `α_ψ(ξ)` because `ψ(aξ)` is symmetric in `a` and `ξ`, and it is an isomorphism; so
`Γ = α_ψ(K)`. Then `PontryaginDual 𝔸_K = α_ψ(𝔸_K) + Γ = α_ψ(𝔸_K)`, and a continuous bijective
homomorphism of σ-compact locally compact groups is open. The local statement follows because
`𝔸_K = K_v × 𝔸_K^(v)` and `α_ψ` carries each factor into the annihilator of the other. For the
conductors use the duality of restricted products of AnalyticNumberTheoryPartII §5.3h:
`PontryaginDual 𝔸_K` is the restricted product of the duals of the `K_v` with respect to the
annihilators of the `O_v`, which under `α_ψ` are the `π_v^(−d_v) O_v`; this restricted product
equals `𝔸_K` only if `d_v = 0` for all but finitely many `v`.

(Weil, *Basic Number Theory*, Chapter IV, §2, Theorem 3; Tate, "Fourier analysis in number
fields and Hecke's zeta-functions", §4.1; Cassels, §14.)

**Checks.**

- `K = ℚ` with the character of AnalyticNumberTheoryPartII §5.3g: `d_p(ψ) = 0` for all `p`. For
  `ψ(2 ·)`: `d_2 = 1` and `d_p = 0` for odd `p`.
- `K = ℚ(i)` with `ψ_ℚ ∘ Tr`: the different is `(2) = (1 + i)²`, so `d_v = 2` at the place above
  `2` and `0` elsewhere.
- `K = 𝔽_3(t)` with the residue character of `dt`: `d_v = 0` at every finite place and
  `d_∞ = −2`. Conductor exponents can be negative; their weighted sum is `2g − 2 = −2`. For the
  rational function `1/t` the two residues of `dt/t`, `1` at `0` and `−1` at infinity, cancel,
  as triviality on `K` requires.
- The character `x ↦ exp(2πi x_∞)` of `𝔸_ℚ` is nontrivial and is not trivial on `ℚ`: it sends
  `1/2` to `−1`. For it `a ↦ ψ(a ·)` kills every adele with real component `0` and is not
  injective. Triviality on `K` is used.
- For `K = 𝔽_3(t)`, the characters of `𝔸_K` trivial on `K + 𝔪_∞² × ∏_(v ≠ ∞) O_v` correspond to
  the `ξ ∈ K` with `ξ dt` regular away from infinity and with a pole of order at most `2` there,
  the constants: `3` characters, and `𝔸_K/(K + 𝔪_∞² × ∏ O_v) ≅ 𝔪_∞/𝔪_∞²` by §3.2, of order `3`.

*Needs:* §§2.2, 3.2, 3.3; Mathlib `PontryaginDual`, `Circle`,
`MonoidHom.isOpenMap_of_sigmaCompact`; LocallyCompactAbelianGroups §§1.2, 1.3 and 1.5;
VonNeumannAlgebras Layer 11 (V11.DoubleDualEmbedding and the duality theorem);
AnalyticNumberTheoryPartII §§5.3g and 5.3h; AutomorphicLFunctionsAndLocalFactors §AL.0.6.1.

### 4.2 Additive measures

Let `μ_v` be the standard Haar measure on `K_v` and `μ_K` the integral measure on `𝔸_K`
(Conventions). Prove:

- `μ_K` exists and is the unique Haar measure giving `∏_v C_v`, with `C_v` Borel and `C_v = O_v`
  for all but finitely many `v`, the mass `∏_v μ_v(C_v)`; this is AnalyticNumberTheoryPartII
  §5.3f applied to the countable family of the `K_v`;
- the self-dual measure: there is exactly one Haar measure `μ_K^sd` on `𝔸_K` that is carried to
  its own dual measure by `α_ψ`, for one, equivalently for every, nontrivial character `ψ` of
  `𝔸_K` trivial on `K`. *Uniform:* replacing `ψ` by `ψ(c ·)` composes `α_ψ` with multiplication by
  `c ∈ K^×`, which preserves Haar measure by §3.1 and the product formula;
- for `μ_K^sd`, counting measure on `K` and the quotient measure, `𝔸_K/K` has volume `1`.
  *Uniform:* if the quotient has volume `V`, the dual of the quotient
  measure is `V⁻¹` times counting measure on the annihilator of `K` and the dual of counting
  measure on `K` is the measure of mass `1` on `(PontryaginDual 𝔸_K)/K^⊥`; transported by `α_ψ`
  these are compatible with `μ_K^sd` in Weil's formula, and comparing with the original triple
  gives `V² = 1`;
- define the invariant `D_K` as the square of the `μ_K`-volume of `𝔸_K/K`. Then
  `μ_K^sd = D_K^(−1/2) μ_K`;
- `D_K = |d_K|`, the absolute value of the discriminant, for a number field, and
  `D_K = q^(2g−2)` for a function field of genus `g` with field of constants `𝔽_q`. *By cases:*
  these are the volumes `|d_K|^(1/2)` of AdelicAlgebraicGroups §0.4 and `q^(g−1)` of
  AutomorphicLFunctionsAndLocalFactors §AL.0.6.1; the second is `|𝔸_K/(K + ∏ O_v)| = q^g` and
  `|K ∩ ∏ O_v| = q`;
- the local decomposition, uniform: for a nontrivial `ψ` trivial on `K`, `μ_K^sd` is the
  restricted product of the measures `μ_(ψ,v)` on `K_v` that are self-dual for `ψ_v`, and
  `μ_(ψ,v) = q_v^(−d_v(ψ)/2) μ_v` at a nonarchimedean place and `μ_(ψ,v) = ‖c_v‖_v^(1/2) μ_v` at
  an archimedean place, where `ψ_v(x) = exp(2πi Tr_(K_v/ℝ)(c_v x))`. Consequently
  `D_K = ∏_(v nonarchimedean) q_v^(d_v(ψ)) · ∏_(v archimedean) ‖c_v‖_v^(−1)` for every such `ψ`;
- the constant of §3.3 with the set `‖x_v‖_v ≤ 1/2` at real places and `|x_v| ≤ 1/2` at complex
  places in place of `T`: every idele with `|a| > (2/π)^(r₂) D_K^(1/2)` has an `x ∈ K^×` with
  `‖x‖_v ≤ ‖a_v‖_v` for all `v`; in characteristic `p` the bound is `q^(g−1)`.

*Route.* The dual measure and its compatibility with Weil's formula are
LocallyCompactAbelianGroups §§4.1, 4.2 and 4.4. At a place, `μ_v` is self-dual for the character
`exp(2πi Tr_(K_v/ℝ) x)` at an archimedean place and for any character of conductor exponent `0`
at a nonarchimedean place, where the transform of the indicator of `O_v` is itself; scaling the
character by `c` scales the self-dual measure by `‖c‖_v^(1/2)`. The product of the local
self-dual measures is self-dual for the product character by the duality of restricted
products. Self-dual measures at the completions of a number field for the standard character are
AnalyticNumberTheoryPartII §5.3g and are not restated.

(Tate, §§2.2 and 4.1; Weil, *Basic Number Theory*, Chapter VII, §2.)

**Checks.**

- `K = ℚ`: `[0, 1) × ∏_p ℤ_p` has `μ_K`-mass `1`, `D_ℚ = 1`, and `μ_ℚ` is self-dual.
- `K = ℚ(i)`: a fundamental domain is the unit square of `ℂ` times `∏_v O_v`, of `μ_K`-mass
  `2 · 1`, so `D_K = 4 = |d_K|`. For `ψ_ℚ ∘ Tr` the self-dual measure gives `O_v` at the place
  above `2` the mass `2^(−2/2) = 1/2`, and `2 · (1/2) = 1`. With Lebesgue measure in place of
  twice Lebesgue measure at the complex place the volume would be `1` and `D_K` would be `1`.
- `K = ℚ` and `ψ(2 ·)`: `q_2^(d_2) = 2` and `‖c_∞‖⁻¹ = 1/2`, product `1 = D_ℚ`.
- `K = 𝔽_3(t)`: `𝔸_K/K ≅ 𝔪_∞ × ∏_(v ≠ ∞) O_v` has `μ_K`-mass `1/3`, so `D_K = 1/9 = 3^(2·0−2)`.
  For the character of `dt`, `μ_(ψ,∞) = 3^(−(−2)/2) μ_∞ = 3 μ_∞`, and `3 · (1/3) = 1`.
- For the function field of an elliptic curve over `𝔽_q`: `q^g · q⁻¹ = 1`, `D_K = 1`, and the
  integral measure is self-dual. `D_K < 1` exactly in genus `0`; for a number field other than
  `ℚ`, `D_K > 1`.
- The Minkowski constant: `1` for `ℚ`, `(2/π) · 2 = 4/π` for `ℚ(i)`, and `1/3` for `𝔽_3(t)`,
  where the Check of §3.3 shows that it cannot be lowered.

*Needs:* §§2.2, 3.1–3.3, 4.1; Mathlib `MeasureTheory.Measure.addHaarMeasure`,
`NumberField.discr`; AnalyticNumberTheoryPartII §§5.3f, 5.3g, 5.3h and 5.3k;
LocallyCompactAbelianGroups §§4.1, 4.2 and 4.4; AdelicAlgebraicGroups §§0.1, 0.3 and 0.4;
AutomorphicLFunctionsAndLocalFactors §§AL.0.3.1 and AL.0.6.1; AlgebraicCurves §§3.4 and 4.4.

### 4.3 Multiplicative measures

Let `μ_v^×` be the multiplicative Haar measure on `K_v^×` of the Conventions and `μ_K^×` their
restricted product on the idele group. Prove:

- `μ_v^× = (1 − q_v⁻¹)⁻¹ ‖x‖_v⁻¹ μ_v` at a nonarchimedean place and `μ_v^× = ‖x‖_v⁻¹ μ_v` at an
  archimedean place, as measures on `K_v^×`; `μ_K^×` exists and is the unique Haar measure on
  the idele group giving `∏_v C_v`, with `C_v = O_v^×` for all but finitely many `v`, the mass
  `∏_v μ_v^×(C_v)`; in particular `∏_v O_v^×` times a Borel set of `K_∞^×` has the mass of that
  set;
- for a number field, `μ_K^×` is the measure of AdelicAlgebraicGroups §0.4, *Normalized Haar
  measure on the ideles*, under §2.4;
- the comparison with the measure derived from self-dual additive measures. For a nontrivial
  character `ψ` of `𝔸_K` trivial on `K` put `μ_(ψ,v)^× = (1 − q_v⁻¹)⁻¹ ‖x‖_v⁻¹ μ_(ψ,v)` at a
  nonarchimedean place and `‖x‖_v⁻¹ μ_(ψ,v)` at an archimedean place, and let `μ_ψ^×` be their
  restricted product. Then `μ_(ψ,v)^×(O_v^×) = q_v^(−d_v(ψ)/2)`, and

  ```text
  μ_K^× = D_K^(1/2) · μ_ψ^×
  ```

  for every `ψ`. For a number field `μ_K^×` is the measure of AnalyticNumberTheoryPartII §5.3j;
  for the standard character the local factor is `N(𝔇_v)^(−1/2)` and the factor is
  `|d_K|^(1/2)`. For a function field the factor is `q^(g−1)`;
- the measure on the norm-one ideles: there is exactly one Haar measure `μ_K^1` on `𝕀_K¹` for
  which `μ_K^×` corresponds, under the exact sequence of the norm, to `μ_K^1` and the measure of
  the Conventions on the image of the norm, `dt/t` on `ℝ_(>0)` or counting measure on `q^ℤ`. In
  characteristic `p` it is the restriction of `μ_K^×` to the open subgroup `𝕀_K¹`;
- with counting measure on `K^×`, the volume of `C_K¹` for the quotient of
  `μ_K^1` is `2^(r₁) (2π)^(r₂) h R / w_K` for a number field, and `h/(q − 1)` for a function
  field with `h` divisor classes of degree zero. *By cases:* the number-field value is the
  volume of the norm-one part of `K_∞^×` modulo the units, with Mathlib's
  `NumberField.Units.regulator`; the function-field value is the order of the group of §3.5
  times the mass `1/(q − 1)` of `(∏_v O_v^×)/𝔽_q^×`.

*Route.* Existence and uniqueness are AnalyticNumberTheoryPartII §5.3f for multiplicative
groups. The comparison is §4.2 place by place: `μ_(ψ,v)^× = q_v^(−d_v(ψ)/2) μ_v^×` and
`‖c_v‖_v^(1/2) μ_v^×`, whose product over all places is `D_K^(−1/2)`.

(Tate, §§2.3, 3.3 and 4.3; Weil, *Basic Number Theory*, Chapter VII.)

**Checks.**

- At the place of `ℚ(i)` above `2` the measure derived from the self-dual one gives `O_v^×` the
  mass `1/2` (AnalyticNumberTheoryPartII §5.3j), and `μ_v^×` gives `1`; the ratio is
  `N(𝔇_v)^(1/2) = 2`, and since no other place is ramified the global ratio is
  `2 = |d_K|^(1/2)`.
- `K = 𝔽_3(t)` and the character of `dt`: `μ_(ψ,∞)^×(O_∞^×) = 3`, all other local masses are
  `1`, and `μ_K^× = (1/3) μ_ψ^×` gives `O_∞^×` the mass `1`; the factor is `q^(g−1) = 1/3`.
- At a real place `μ_v^×` of `[1, e]` is `1`; at a complex place, in polar coordinates,
  `μ_v^× = 2 dr dθ/r`, so the annulus `1 ≤ |z| ≤ e` has mass `4π`; in terms of the normalized
  absolute value `t = r²` it is `(dt/t) dθ`.
- `K = ℚ`: `C_ℚ¹ ≅ ∏_p ℤ_p^×` has volume `1 = 2¹ · 1 · 1/2`.
- `K = ℚ(i)`: `C_K¹ ≅ (S¹ × ∏_v O_v^×)/μ_4`, and the measure induced on the circle is `dθ`, so
  the volume is `2π/4 = π/2 = (2π) · 1 · 1/4`.
- `K = ℚ(√2)`: the norm-one part of `ℝ^× × ℝ^×` is four copies of a line with measure `du`,
  `u = log |x₁|`; the units `±(1 + √2)^n` act with fundamental domain `0 ≤ u < log(1 + √2)` on
  two of them; volume `2 log(1 + √2) = 2² · 1 · log(1 + √2)/2`.
- `K = 𝔽_3(t)`: volume `1/2`. `K` the function field of `y² = x³ − x` over `𝔽_3`: `4/2 = 2`.

*Needs:* §§2.4, 3.1, 3.4, 3.5, 4.2; Mathlib `NumberField.Units.regulator`,
`NumberField.Units.torsion`; AnalyticNumberTheoryPartII §§5.3f, 5.3j and 5.3k;
AdelicAlgebraicGroups §0.4; LocallyCompactAbelianGroups §4.1.

## Downstream consumers

- Roadmaps on `S`-adeles and `S`-ideles of a global field start from `𝔸_(K,S)`, `K_T`, `𝔸_K^T` and
  `𝕀_(K,S)` of §§2.2 and 2.4 and from the `S`-unit theorem of §3.5.
- The explicit formula on the idele class group uses `C_K`, the norm and its image (§3.1), the
  compactness of `C_K¹` and the structure of `C_K/C_K¹` (§3.4), the measures `μ_K^×` and `μ_K^1`
  (§4.3), and the factor `D_K^(1/2)` of §4.3 wherever a source uses the measure derived from
  self-dual additive measures.
- Tate's thesis and trace formulas over a global field use the self-duality of `𝔸_K` (§4.1),
  the self-dual measure with `𝔸_K/K` of volume `1` (§4.2), and the idele norm as the Haar
  character of `𝔸_K` (§3.1).
- AdelicAlgebraicGroups states its measure theory for countable families so that it applies to
  function fields; §§2.2–2.4 supply the families.
- Class field theory for function fields uses `C_K`, the norm maps of §2.5 and the comparison of
  §2.4 with the carriers of ArithmeticGaloisDuality §R02.3.2.

## Scope and ownership

**Owned here.** Places of an arbitrary field as classes of absolute values, their completions,
weak approximation in the language of places, locally compact places and the normalized absolute
value as a Haar character, and places above a locally compact place in a finite extension
(Layer 0). Product formula families, the class `IsGlobalField`, both directions of the
characterization theorem, the identification of the places of a global field with the existing
place types, the normalized product formula, and finite extensions and subfields of finite index,
separable or not (Layer 1). The adele ring and idele group of a global field, their topology,
their comparison with every existing adelic carrier, and base change, trace and norm (Layer 2).
The idele norm as Haar character, discreteness and cocompactness of `K`, the adelic Minkowski
lemma, strong approximation for `𝔸_K`, compactness of the idele classes of norm one, finiteness
of class groups, the `S`-unit theorem, and the uniqueness of the product formula, all for a
global field (Layer 3). Self-duality of `𝔸_K` for an arbitrary character trivial on `K`,
conductor exponents, the self-dual measure and the volume `1`, the invariant `D_K`, the
multiplicative measure with `O_v^×` of mass `1` and its comparison with the measure derived from
self-dual measures, and the volume of the idele classes of norm one (Layer 4).

**Owned elsewhere.** The adeles and ideles of a number field on Mathlib's carriers, with their
discreteness, compactness, strong approximation, base change, Galois action, ray class groups and
Hecke characters, are GlobalNumberFields'; the statements of Layers 2 and 3 for a number field
are identified with them and are not proved a second time for those carriers. Generic restricted
products, their functoriality and their decomposition along a set of indices are
RestrictedProducts'. Places, degrees, divisors, the genus, the Riemann–Roch theorem, weak and
strong approximation in terms of orders, and completions for a function field over an arbitrary
constant field are AlgebraicCurves'; the idele degree, the `S`-class groups and the idele class
groups of a function field as carriers are ArithmeticGaloisDuality §R02.3.2's; the adeles of a
curve with their residue characters, self-dual measures and Poisson summation are
AutomorphicLFunctionsAndLocalFactors §AL.0.6.1's; F. K. Schmidt's theorem on divisors of degree
one is FunctionFieldArithmetic §0.2's, which transports it from the surjectivity of the idele
degree in ArithmeticGaloisDuality §R02.3.2 and also gives a route through the Weil bound.
Restricted products of Haar measures, the standard
character and self-dual measures at the completions of a number field, adelic Schwartz–Bruhat
functions, Poisson summation and quotient measures are AnalyticNumberTheoryPartII §§5.3f–5.3k's.
The Haar character of a nonarchimedean local field, the normalized measures on the adeles and
ideles of a number field and the transport of measures are AdelicAlgebraicGroups §§0.1–0.4's.
Annihilators, duals of quotients, Weil's formula and dual measures are
LocallyCompactAbelianGroups'; the duality theorem is VonNeumannAlgebras Layer 11's. The `S`-unit
theorem of a number field in its non-adelic form, and heights, are HeightsAndUnits'. Fields with
a product formula in the generality of heights over arbitrary base fields are
HeightsRationalPointsAndObstructions §0.9's `GeneralizedGlobalField`, which allows infinite
residue fields; a global field with the family of §1.5 is an example, and the two notions are
not merged. The arithmetic of local fields and their extensions is the local field roadmaps'.

Where a supplier proves the number-field case or the function-field case of a statement of
Layers 3 and 4 on its own carrier, that statement stays with the supplier. This roadmap owns the
carrier for a global field, the comparison, and the proof for a global field, which is uniform
except in the places named under *How to read the build*.

For function fields this means the following. ArithmeticGaloisDuality §R02.3.2 defines `J_F`,
`C_F` and the degree and states that the degree vanishes on `F^×`, that it is onto `ℤ`, that the
classes of degree zero are compact with `C_F ≅ ker(deg) × ℤ`, and that `Cl_S(F)` is finite for
nonempty `S` with its exact sequence of `S`-units. Of these, this roadmap proves again, for the
carrier `C_K` of a global field: the vanishing on `K^×` (§3.1), the compactness and the
splitting (§3.4), and the finiteness of the class group of `O_S` (§3.5); it adds the rank of the
`S`-units. It does not prove the surjectivity of the degree again, and consumes it through
FunctionFieldArithmetic §0.2. The reason for the second proofs is that the carrier is new and
uniform: the proofs here are one argument for number fields and function fields, from §§3.2 and
3.3, where §R02.3.2 argues from the divisor class group of a curve. The statements of §R02.3.2
are compared with these in §§2.4, 3.1, 3.4 and 3.5 and are not consumed, so no cycle arises
through FunctionFieldArithmetic §0.2.

**Not in this roadmap.** Schwartz–Bruhat functions on `𝔸_K`, the adelic Poisson summation
formula and the Riemann–Roch theorem in its adelic form. Zeta functions, `L`-functions and
Tate's thesis. Hecke characters, ray class groups and moduli of a global field, and class field
theory. Galois actions on adeles and ideles, and the cohomology of idele classes. Algebraic
groups over adeles, Tamagawa measures and strong approximation for groups. The classification of
locally compact fields. Global fields as fields of functions on schemes, and the comparison of
`𝔸_K` with adeles of curves as schemes beyond §2.3. Heights.

The boundary in one sentence: a statement about the places of a field, or about the topological
ring `𝔸_K`, the groups `(𝔸_K)ˣ` and `C_K` and their Haar measures for a global field `K`, is
here; a statement about functions on these groups, about characters of `C_K`, or about one
particular class of global fields is not.

## Exact supplier contracts

### From Mathlib

- `AbsoluteValue`, `AbsoluteValue.IsNontrivial`, `AbsoluteValue.IsEquiv`,
  `AbsoluteValue.isEquiv_iff_exists_rpow_eq`, `AbsoluteValue.IsEquiv.isEmbedding_equivWithAbs`,
  `AbsoluteValue.isEquiv_iff_isHomeomorph`, `AbsoluteValue.exists_one_lt_lt_one_pi_of_not_isEquiv`,
  `AbsoluteValue.denseRange_algebraMap_pi`, `WithAbs`, `AbsoluteValue.Completion`,
  `IsNonarchimedean`, `ValuationSubring`, `UniformSpace.Completion`.
- `Rat.AbsoluteValue.equiv_real_or_padic`, `RatFunc.valuation_isEquiv_infty_or_adic`,
  `NormedAlgebra.Real.nonempty_algEquiv_or`,
  `Valued.integer.compactSpace_iff_completeSpace_and_isDiscreteValuationRing_and_finite_residueField`,
  `IsNonarchimedeanLocalField`.
- `NumberField`, `NumberField.InfinitePlace`, `NumberField.FinitePlace`,
  `NumberField.prod_abs_eq_one`, `NumberField.InfinitePlace.Completion` with
  `ringEquivRealOfIsReal` and `ringEquivComplexOfIsComplex`, `NumberField.AdeleRing`,
  `NumberField.InfiniteAdeleRing`, `NumberField.IdeleGroup`, `NumberField.IdeleClassGroup`,
  `NumberField.Units.rank`, `NumberField.Units.torsion`, `NumberField.Units.regulator`,
  `NumberField.RingOfIntegers.instFintypeClassGroup`, `NumberField.discr`.
- `IsDedekindDomain.HeightOneSpectrum` with `adicCompletion`, `IsDedekindDomain.FiniteAdeleRing`,
  `ClassGroup`, `Ideal.absNorm`, `FunctionField`, `RatFunc`, `Transcendental`.
- `RestrictedProduct` with its topology, its topological ring and local compactness instances,
  and `RestrictedProduct.unitsEquiv`; `Units.isEmbedding_embedProduct`; `IsModuleTopology`;
  `ContinuousAlgEquiv`; `TensorProduct`; `Algebra.norm`, `Algebra.trace`.
- `MeasureTheory.distribHaarChar`, `MeasureTheory.Measure.addHaar_image_linearMap`,
  `Set.integer`, `MeasureTheory.Measure.IsAddHaarMeasure`,
  `MeasureTheory.Measure.addHaarMeasure`, `PontryaginDual`, `Circle`,
  `MonoidHom.isOpenMap_of_sigmaCompact`.
- `Height.AdmissibleAbsValues` and its instance `NumberField.instAdmissibleAbsValues`, compared
  in §1.1.

### From Tau Ceti

- `TauCeti.GlobalNumberFields.Place`, `TauCeti.GlobalNumberFields.normalizedAbsValue` and
  `TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one`
  (`TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`): the places of a number field,
  the normalized absolute values and their product formula; consumed by §§1.3 and 1.5.
- `TauCeti.GlobalNumberFields.weakApproximation_denseRange`
  (`TauCeti/NumberTheory/NumberField/Global/Approximation/Weak.lean`), compared in §0.2.
- `TauCeti.GlobalNumberFields.discreteTopology_principalSubgroup`
  (`.../Global/Adeles/Discrete.lean`) and
  `TauCeti.GlobalNumberFields.exists_isCompact_forall_exists_sub_algebraMap_mem`
  (`.../Global/Adeles/CompactQuotient.lean`): the case `K = ℚ` is consumed by §3.2 and the
  general case compared there.
- `TauCeti.GlobalNumberFields.adeleBaseChangeEquiv` (`.../Global/Adeles/BaseChange.lean`),
  compared in §2.5; `TauCeti.GlobalNumberFields.ideleNorm` (`.../Global/Ideles/Norm/Basic.lean`),
  compared in §3.1; `TauCeti.GlobalNumberFields.IdeleClassGroup.isCompact_normOne`
  (`.../Global/Ideles/Norm/Compact.lean`), compared in §3.4.
- `TauCeti.IsFunctionField`, `TauCeti.isFunctionField_iff_functionField` and
  `TauCeti.IsFunctionField.finite_extension` (`TauCeti/FieldTheory/FunctionField/Basic.lean`);
  `TauCeti.IsFunctionField.finrank_fieldRange_frobenius`
  (`TauCeti/FieldTheory/FunctionField/Frobenius.lean`);
  `TauCeti.IsFunctionField.exists_transcendental_and_isSeparable_adjoin_of_perfectField`
  (`TauCeti/FieldTheory/FunctionField/SeparablyGenerated.lean`); consumed by §§1.3, 1.4 and 1.6.
- `TauCeti.Place`, `TauCeti.Place.degree`, `TauCeti.Place.finiteDimensional_residueField`,
  `TauCeti.Place.infty`, `TauCeti.Place.ofPrime`, `TauCeti.Place.Completion`,
  `TauCeti.Place.completionEmbedding`, `TauCeti.Place.exists_forall_mem_ord_sub_eq`
  (`TauCeti/FieldTheory/FunctionField/Place/`); consumed by §§0.1, 1.3, 1.5 and 2.1 and compared
  in §0.2.
- `TauCeti.Place.restrict_bijective_of_isPurelyInseparable` and
  `TauCeti.Place.sum_ramificationIdx_mul_relativeDegree_eq_finrank_of_isFunctionField`
  (`TauCeti/FieldTheory/FunctionField/Place/Extension/`); consumed by §1.6.
- `TauCeti.Divisor.degree_principal`
  (`TauCeti/FieldTheory/FunctionField/Divisor/ProductFormula.lean`): the product formula of a
  function field, consumed by §1.3. `TauCeti.Divisor.finite_ker_degreeClass` and
  `TauCeti.Divisor.finite_classGroup_of_finite`
  (`TauCeti/FieldTheory/FunctionField/RiemannRoch/`), compared in §3.5.
- `TauCeti.adeleFiltration` (`TauCeti/FieldTheory/FunctionField/Repartition/Basic.lean`),
  compared in §2.3.
- `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion`
  (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`); consumed by §2.1.
- The instance `IsDedekindDomain (S.integer K)` for a set `S` of height-one primes of a Dedekind
  domain (`TauCeti/RingTheory/DedekindDomain/SInteger/Basic.lean`), and
  `TauCeti.exists_forall_dim_eq_degree_add_one_sub_genus`
  (`TauCeti/FieldTheory/FunctionField/RiemannRoch/Genus.lean`); consumed by §1.5.

### From GlobalNumberFields (completed)

**Layer 0: places, completions, and the product formula**: the place type of a number field and
its completions, compared in §§1.5 and 2.1. **Layer 1: weak approximation and multiplicative
congruences**: the mixed weak approximation theorem, compared in §0.2. **Layer 4: finite adeles**
and **Layer 5: full adeles and the additive quotient**: the API of `NumberField.AdeleRing`,
compared in §2.3; discreteness and compactness, of which the case of `ℚ` with its fundamental
domain is consumed by §3.2. **Layer 6: additive strong approximation and ideles**: compared in
§§2.4, 3.1, 3.3 and 3.4. **Layer 8: finite extensions of adeles and ideles**: compared in §2.5.

### From RestrictedProducts (completed)

**Layer 0: reference families and the integral subgroup**, **Layer 1: functoriality, change of
family, reindexing** and **Layer 2: packaging and the away-`S` decomposition**: the isomorphism
of restricted products induced by a bijection of indices with compatible isomorphisms of
factors, the independence of finitely many reference subgroups, the decomposition along a set
of indices and the description of compact subsets; consumed by §§2.2, 2.3 and 2.5.

### From AlgebraicCurves

**§0.3 Places, valuation rings and order functions** and **§0.4 Degrees of places and residue
fields**: `TauCeti.Place` and its degree, consumed by §§1.3 and 1.5. **§0.5 Existence,
separation and weak approximation**: compared in §0.2. **§1.1 The places of k(x)**: consumed by
§§1.5 and 3.2. **§2.1 Finite normalization**: the integral closure of `k[x]` in a finite
extension of `k(x)` is a finite module and a Dedekind domain, with no separability hypothesis;
consumed by §§1.5 and 2.5. **§2.2 Places and height-one primes**: consumed by §§1.5 and 2.5.
**§3.2 The product
formula and the class group**: consumed by §1.3. **§3.4 Riemann's theorem and the genus**:
functions with one prescribed pole, consumed by §1.5.
**§3.4** and **§4.4 Duality and the Riemann–Roch theorem**: the genus and the order `q^g` of
`𝔸_K/(K + ∏ O_v)`, consumed by the comparison `D_K = q^(2g−2)` of §4.2. **§4.1 Repartitions and
their filtration**: compared in §2.3. **§5.3 Strong approximation**: compared in §3.3.
**§5.6 Finite constant fields: the class number**: compared in §3.5. **§5.7 Local components
and completions**: consumed by §2.1. **§6.3 The fundamental identity** and **§8.11 Inseparable
extensions and genus estimates**: consumed by §§1.5 and 1.6.

### From ArithmeticGaloisDuality

**§R02.3.2 Global function fields: class-field inputs**, the unit *Function-field places, ideles
and `S`-units*: the idele group `J_F`, the idele class group `C_F`, the degree and the `S`-class
groups of a function field. Compared in §§2.4, 3.1, 3.4 and 3.5; not consumed.

### From AutomorphicLFunctionsAndLocalFactors

**§AL.0.6.1 Curve additive analysis**: the completion-valued adeles of a curve, the discreteness
and cocompactness of the rational diagonal, the volume `q^(g−1)`, the residue characters and
their conductors. The carrier is compared in §2.3 and the statements in §§3.2 and 4.1; the
volume `q^(g−1)` is consumed by the comparison of §4.2. **§AL.0.3.1 The local Schwartz–Bruhat
space `S(F)`, its `F^×`-action and tempered distributions**: the conductor of an additive
character and the self-dual measure in positive characteristic, compared in §4.2.

### From FunctionFieldArithmetic

**§0.2 Divisors of degree one**: F. K. Schmidt's theorem that a function field over a finite
field has a divisor of degree one; consumed by §§3.1 and 3.5.

### From AnalyticNumberTheoryPartII

**§5.3f Restricted products of Haar measures**: existence and uniqueness of the restricted
product of Haar measures over a countable family, additive and multiplicative; consumed by
§§3.1, 4.2 and 4.3. **§5.3g Local characters, self-dual measures and Fourier inversion** and
**§5.3h Adelic Schwartz–Bruhat functions and Poisson summation**: the standard character of a
number field, its local self-dual measures and `adeleRing_selfDual`, compared in §§4.1 and 4.2;
the duality of restricted products in §5.3h is consumed by §4.1. **§5.3j Multiplicative measures
and local zeta integrals**: the multiplicative measure of a number field and its ratio to the one
derived from the self-dual measure, compared in §4.3. **§5.3k Quotient measures and the two
quotient conventions**: consumed by §§4.2 and 4.3.

### From AdelicAlgebraicGroups

**§0.1 Borel structure and local normalization**, the units *local-haar-character*, the Haar
character of a nonarchimedean local field, consumed by §0.3, and
*linear-haar-change-of-variables*, the scaling of Haar measure by the determinant, consumed by
§0.4. **§0.3 Products, transport and changes of normalization**: consumed by §4.2. **§0.4 Adeles
and ideles**, the units
*Normalized Haar measure on the adeles*, *idele-haar-character* and *Normalized Haar measure on
the ideles*: the measures of a number field with `vol(𝒪_v) = 1` and `vol(𝒪_v^×) = 1`, and the
volume `|d_K|^(1/2)`; compared in §§3.1, 4.2 and 4.3, and the volume consumed by the comparison of
§4.2.

### From LocallyCompactAbelianGroups

**§0.1 Strict homomorphisms and strict exact sequences**: the open mapping theorem.
**§1.2 Annihilators**, **§1.3 The dual of a quotient** and **§1.5 Compact, open and discrete**:
the double annihilator, the dual of `𝔸_K/K`, and the discreteness of the dual of a compact
group; consumed by §4.1. **§4.1 Weil's formula**, **§4.2 Dual measures** and **§4.4
Compatibility of the dual measures**: consumed by §4.2.

### From VonNeumannAlgebras

Layer 11, **V11.DoubleDualEmbedding** and the duality theorem of the same block: point
separation by characters and the identification of a locally compact abelian group with its
double dual; consumed by §4.1.

### From HeightsAndUnits (completed)

**4.2 The S-unit theorem**, in Layer 4: the `S`-unit theorem of a number field, compared in
§3.5; not consumed.

### From NumberFieldArithmetic (completed)

**5.1 Completions are local fields**: the adic completions of a number field as nonarchimedean
local fields with their normalized absolute values; consumed by §2.1.

### From HeightsRationalPointsAndObstructions

**§0.9 Generalized global fields**: a different class of fields, related in *Scope and
ownership*; not consumed.

## References

- E. Artin, *Algebraic Numbers and Algebraic Functions*, Gordon and Breach, 1967; Chapters 1–3
  for valuations and Chapter 12 for the characterization of fields by the product formula.
- E. Artin and G. Whaples, "Axiomatic characterization of fields by the product formula for
  valuations", *Bull. Amer. Math. Soc.* 51 (1945), 469–492.
- E. Artin and G. Whaples, "A note on axiomatic characterization of fields", *Bull. Amer. Math.
  Soc.* 52 (1946), 245–247.
- J. W. S. Cassels, "Global fields", Chapter II of J. W. S. Cassels and A. Fröhlich (eds.),
  *Algebraic Number Theory*, Academic Press, 1967.
- J. T. Tate, "Fourier analysis in number fields and Hecke's zeta-functions", thesis, Princeton,
  1950; printed as Chapter XV of Cassels and Fröhlich, *Algebraic Number Theory*.
- A. Weil, *Basic Number Theory*, 3rd ed., Springer, 1974, Chapters I–IV and VII.
