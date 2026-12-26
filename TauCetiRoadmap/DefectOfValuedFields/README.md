# Roadmap: the defect of valued fields

**Summary.** A finite extension `L/K` of nonarchimedean local fields has degree `e·f`. For a field
with an arbitrary Krull valuation this fails in two ways: the valuation can have several
prolongations to `L`, and even a single prolongation can lose a factor that neither the value
group nor the residue field sees. This roadmap develops the invariant that measures the second
failure, the defect, for valued fields of any height and any value group, the trivial valuation
included, and the classes of fields in which the defect vanishes or can be controlled. Throughout,
a valued field is a field `K` with a valuation subring `V`, its residue field has characteristic
exponent `p` (`p = 1` in residue characteristic zero), henselizations and tame closures are those
of LocalFieldsRamificationPartII, and completions are Mathlib's.

The headline theorems are the following. Ostrowski's defect formula: if `W₁, …, W_g` are the
prolongations of `V` to a finite extension `L`, each defect `dᵢ` is a power of `p` and
`[L : K] = Σ dᵢeᵢfᵢ`. A valued field is defectless exactly when its henselization is, and a
henselian defectless field is algebraically maximal; in characteristic `p > 0` a field is
henselian and defectless exactly when it has no proper immediate separable-algebraic extension
and all its finite purely inseparable extensions are defectless. A henselian field is tame
exactly when it is algebraically maximal with `p`-divisible value group and perfect residue
field. In characteristic `p`, an Artin–Schreier defect extension has independent defect exactly
when its distance is the lower edge of a proper convex subgroup, and over a deeply ramified
field a Galois defect extension of prime degree always has independent defect. If `K` is
defectless, every valued function field over `K` without transcendence defect is defectless
(the generalized stability theorem), and under separability and torsion-freeness hypotheses it
is inertially generated; an immediate function field of transcendence degree one over a tame
field lies in the henselization of a rational function field `K(x)`. Finally, the integral
closure of `V` in `L` is a finite `V`-module exactly when `K` is defectless in `L` and the
initial index of each prolongation equals its ramification index, and a prolongation is
essentially of finite type over `V` exactly when it has no defect and these two indices agree.

The roadmap builds on LocalFieldsRamificationPartII, which supplies prolongations, the
henselization of a valued field, the tensor decomposition `L ⊗_K Kʰ ≅ ∏ L_wʰ`, the ramification
tower and Temkin's tame fields; on AxKochenErshov, which supplies pseudo-Cauchy sequences and
algebraically maximal fields; and on Mathlib's valuation subrings, ramification indices and Kähler
differentials; Mathlib's ramification index at a valuation ring is shown below to be the initial
index, not the ramification index. Its defectless fields, stability theorem, inertial generation
and henselian rationality are the valuation-theoretic input of local uniformization in positive
and mixed characteristic, and its classification of Galois defect extensions of prime degree is
that of the theory of deeply ramified fields.

## How to read the build

Layer 0 defines the invariants `e`, `f` and the initial index `ε` of a prolongation and valuation
bases. Layer 1 defines the defect and proves the fundamental inequality, Ostrowski's lemma and
the behaviour of the defect in towers, under coarsening, under immediate base change and under
tame lifting. Layer 2 studies defectless fields. Layer 3 introduces distances, the cut-valued
measure of how well an element is approximated from `K`, and characterizes immediate
extensions and algebraic maximality with them. Layer 4 treats completions of valued fields of
arbitrary height. Layer 5 classifies defect extensions of prime degree into dependent and
independent defect and proves Kuhlmann's characterization of henselian defectless fields of
positive characteristic. Layer 6 relates tame fields to the defect. Layer 7 introduces
independent defect fields and deeply ramified fields. Layer 8 proves the generalized stability
theorem and inertial generation for valued function fields without transcendence defect, Layer 9
henselian rationality of immediate function fields, and Layer 10 the criteria for finiteness of
integral closures and essential finite generation of valuation rings. Each *Needs:* line lists
what its statement and the proof route named there use; a different route may need less.

## Conventions

- **Valued fields and extensions.** As in LocalFieldsRamificationPartII (Conventions): a valued
  field is a field `K` with a Mathlib `ValuationSubring K`, written `V`; `Γ_K` is the group of
  units of Mathlib's `ValuationSubring.ValueGroup`; `κ_K` is `IsLocalRing.ResidueField V`; an
  extension of valued fields `(L, W)/(K, V)` has `W.comap (algebraMap K L) = V`, and `W` is a
  *prolongation* of `V`. The prolongations of `V` to a finite extension are counted as valuation
  subrings of `L` (LocalFieldsRamificationPartII §1.4), not up to conjugacy.
- **Invariants computed from `W`.** The invariants of a prolongation depend on `W` alone:
  `restrictValuation K W` is the valuation that `W.valuation` induces on `K`, whose valuation
  subring is `W.comap (algebraMap K L)` and which `W.valuation` extends (Mathlib's
  `Valuation.HasExtension`, which supplies the maps of valuation rings and residue fields), and
  `baseValueGroup K W` is the image of `Γ_K` in `Γ_L`, the values of the nonzero elements of `K`
  in the units of `W.ValueGroup`.
- **Additive notation.** In the prose, values are written additively with the order reversed,
  as LocalFieldsRamificationPartII does for rational ranks: `v(x) ≥ 0` exactly when `x ∈ V`,
  `v(0) = ∞`. `Γ̃_K = ℚ ⊗ Γ_K` is the divisible hull, which is the value group of the algebraic
  closure (AxKochenErshov Layer 1). No additive carrier is introduced: Lean statements use the
  multiplicative value groups, where every inequality between values is reversed. Witness: on
  `ℚ_p`, `v(p) = 1 > 0 = v(1)` additively, while `valuation p < 1 = valuation 1`; "the elements
  of `Γ_K` below a convex subgroup `H`" in the prose are those above `H` in Lean.
- **Residue characteristic exponent.** `p = ringExpChar κ_K`, so `p = 1` in residue
  characteristic zero; "a power of `p`" then means `1`.
- **Closures, henselization, tower.** `Kᵃ` is `AlgebraicClosure K` with one prolongation of `V`
  fixed; `Kʰ ⊆ Kᵘ ⊆ Kᵗ ⊆ Kˢ ⊆ Kᵃ` are the henselization, the maximal unramified and the maximal
  tame extension and the separable closure for that prolongation (LocalFieldsRamificationPartII
  §§1.3, 2.2). For an algebraic `L ⊆ Kᵃ`, `Lʰ = L·Kʰ` and `Lᵗ = L·Kᵗ` (§2.8 there). The
  literature's absolute inertia field is `Kᵘ` and its absolute ramification field is `Kᵗ`.
  The statements of `Suggested.lean` reach these fields through Galois theory: for a valuation
  subring `U` of an algebraically closed field `Ω` algebraic over `K`, `henselization K U` is the
  decomposition field of `U`, the elements of the separable closure of `K` in `Ω` fixed by every
  `K`-automorphism of `Ω` stabilizing `U`, and `inertiaField K U` the fixed field there of the
  inertia subgroup of `U`; these are `Kʰ` and `Kᵘ` for the prolongation `U ∩ Kˢ` (K10b §1; Knaf–Kuhlmann
  (KK05) §3). Witness: for the trivial valuation `U = Ω`, every automorphism stabilizes `U`, so
  `henselization K U = K`; only the identity acts trivially on the residue field `Ω`, so the
  inertia subgroup is trivial and `inertiaField K U` is the whole separable closure, as `Kʰ = K`
  and `Kᵘ = Kˢ` require for a trivially valued field. The intersection with the separable closure
  matters: for the trivially valued `𝔽_p(t)` the fixed field in `Ω` of all automorphisms is the
  perfect hull of `𝔽_p(t)`, which contains `t^{1/p}`, while `Kʰ = 𝔽_p(t)`.
- **Unibranched.** An algebraic extension is *unibranched* when `V` has exactly one prolongation
  to it (`IsUnibranched V L`); this is a henselian extension in the sense of
  LocalFieldsRamificationPartII §2.5.
- **Immediate.** An extension of valued fields is *immediate* (`IsImmediate K W`) when the induced
  maps on value groups and on residue fields are bijective, that is, `e = f = 1` (§0.1).
- **Tame.** `IsTameField V` and `IsSeparablyTameField V` are LocalFieldsRamificationPartII §2.7's
  predicates, with no henselian hypothesis. The literature's "tame field" is a henselian field
  satisfying `IsTameField V`; Layer 6 proves the dictionary.
- **Completion.** `K̂` is the completion of `K` for the valuation topology of `V`
  (`UniformSpace.Completion` with `Valued.extensionValuation`), with its valuation subring.
- **Defect convention.** The defect `d(W/V)` is the power of `p` itself, not its exponent.
  Witness: for `s ∈ 𝔽_p((t))` transcendental over `𝔽_p(t)` and the `t`-adic valuation,
  `𝔽_p(t, s)/𝔽_p(t, sᵖ)` has `e = f = 1`, degree `p` and `d = p`, not `d = 1`.
- **Cuts.** A cut of an ordered abelian group is a pair (initial segment, complementary final
  segment), compared by initial segments, added by adding initial segments (the left sum). An
  element `α` is identified with the cut `α⁺` whose initial segment is `{β ≤ α}`; for a subset
  `M`, `M⁺` has the least initial segment containing `M` and `M⁻` the largest one disjoint from
  `M`. Distances are cuts of `Γ̃_K`. Witness: in `ℚ`, `0⁻ < 0 = 0⁺`, and the left sum of `0⁻` and
  `0⁺` is `0⁻`.
- **Function fields.** A valued function field over `(K, V)` is a finitely generated extension of
  valued fields; in Layer 8 finite extensions are included, in Layer 9 the transcendence degree is
  at least one.
- **Separable and regular extensions.** A field extension `F/K`, algebraic or not, is *separable*
  when every finitely generated subextension has a separating transcendence basis, Mathlib's
  `Algebra.IsTranscendentalSeparable`; by Mac Lane's criterion this is the literature's definition,
  linear disjointness of `F` from `K^{1/q}` over `K` for `q = char K > 0`, and in characteristic `0`
  every extension is separable. For algebraic `F/K` it is `Algebra.IsSeparable`
  (`Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`); for finitely generated `F/K`
  it is the existence of a separating transcendence basis, `Algebra.IsSeparablyGenerated`. Beyond
  finitely generated extensions the two differ: for the perfect hull `K` of `𝔽_p(t)` (`t`-adic),
  `K̂/K` is separable because `K` is perfect, but `K̂` is perfect, so for every transcendence basis
  `T` (nonempty, as `K̂ ⊇ 𝔽_p((t))`) and `x ∈ T` the element `x^{1/p} ∈ K̂` is inseparable over
  `K(T)`, and `K̂/K` has no separating transcendence basis. `F/K` is *regular* when it is separable
  and `K` is relatively algebraically closed in `F` (Mathlib `IsIntegrallyClosedIn K F`).

## Layer 0: invariants of an extension of valued fields

The numerical invariants of a prolongation and the valuation bases that detect equality in the
fundamental inequality. Nothing here uses henselizations.

### 0.1 Ramification index and residue degree of a prolongation

For an extension `(L, W)/(K, V)`, the restriction `V ⊆ W` induces an injective order-preserving
homomorphism `Γ_K → Γ_L` and a field embedding `κ_K → κ_L`. Define the *ramification index*
`e(W/V) = ramificationIndex K W` as the index of the image `baseValueGroup K W` of `Γ_K` in `Γ_L`
(zero when infinite) and the *residue degree* `f(W/V) = residueDegree K W` as `[κ_L : κ_K]` (zero
when infinite) (Kuhlmann 2010, Illinois J. Math. (K10a), (1.2); Cutkosky–Novacoski (CN) §1).

- Both are multiplicative in towers `(M, U)/(L, W)/(K, V)` when finite.
- If `L/K` is finite, both are finite and `e(W/V)·f(W/V) ≤ [L : K]` (AxKochenErshov Layer 1).
- If `L/K` is algebraic, `Γ_L/Γ_K` is a torsion group and `κ_L/κ_K` is algebraic.
- For finite extensions of nonarchimedean local fields, `e(W/V)` is Tau Ceti's
  `TauCeti.ramificationIndex` and `f(W/V)` its inertia degree; for a finite separable extension of
  the fraction field of a discrete valuation ring with integral closure `B` and the maximal ideal
  `𝔪` of `B` with `B_𝔪 = W`, `e(W/V)` is Mathlib's `Ideal.ramificationIdx` of `𝔪` over `V` and
  `f(W/V)` is `Ideal.inertiaDeg`; for places of a function field, `e(W/V)` is
  `TauCeti.Place.ramificationIdx`.

*Needs:* Mathlib `ValuationSubring.ValueGroup`, `Valuation.HasExtension`,
`Valuation.HasExtension.mapValueGroup₀`, `Subgroup.index`, `Module.finrank`,
`Ideal.ramificationIdx`, `Ideal.inertiaDeg`; Tau Ceti `TauCeti.ramificationIndex`,
`TauCeti.Place.ramificationIdx`; AxKochenErshov Layer 1.

**Checks.**
- `ℚ_p(√p)/ℚ_p` has `e = 2`, `f = 1`; the unramified quadratic extension of `ℚ_p` has `e = 1`,
  `f = 2`. A definition of `e` through the residue field would swap them.
- For the trivial valuation on `K` and any finite `L`, `e = 1` and `f = [L : K]`, inseparable `L`
  included, since the residue field of the trivial valuation of `L` is `L`.

### 0.2 The initial index

For an inclusion `Γ ⊆ Γ'` of ordered abelian groups with `Γ'/Γ` finite, define the *initial
index* `ε(Γ'|Γ)` as the number of `γ ∈ Γ'` with `0 ≤ γ < α` for every positive `α ∈ Γ`; for a
finite extension of valued fields put `ε(W/V) = ε(Γ_L|Γ_K)`, written `initialIndex K W` (CN §1;
Datta (D23) §1; Endler, *Valuation theory* (Endler72), §18). In Lean the condition reads
`γ ≤ 1` and `α < γ` for every value `α < 1` of `K`. Prove:

- `1 ≤ ε(W/V) ≤ e(W/V)` (CN Proposition 3.3(i)): the `γ` counted by `ε` lie in distinct classes of
  `Γ_L/Γ_K`, so `ε = e` exactly when every class has a representative `γ` with `0 ≤ γ` below every
  positive element of `Γ_K`.
- `ε = e` exactly when the nonnegative part of `Γ_K` has finite index in that of `Γ_L`: there are
  `γ₁, …, γ_n ≥ 0` in `Γ_L` with `(Γ_L)_{≥0} = ⋃ᵢ (γᵢ + (Γ_K)_{≥0})` (CN Proposition 3.3(ii)).
- If `Γ_K` has no least positive element, `ε = 1`: for `0 < γ ∈ Γ_L` some `nγ` lies in `Γ_K`
  with `n ≤ e`, and an `α ∈ Γ_K` with `0 < nα ≤ nγ` exists by halving, so `α ≤ γ`.
- If `Γ_K` is discrete of rank one, `ε = e`.
- **Agreement with Mathlib.** Let `D` be the integral closure of `V` in a finite extension `L`
  and `𝔪` a maximal ideal of `D` with `D_𝔪 = W` (LocalFieldsRamificationPartII §1.1). Then
  Mathlib's `Ideal.ramificationIdx` of `𝔪` over `V`, the length of `W/𝔪_V W`, equals `ε(W/V)`, and
  `Ideal.inertiaDeg` equals `f(W/V)`. Route: the ideals of `W` containing `𝔪_V W` correspond to
  the final segments of the nonnegative part of `Γ_L` containing every element `≥` some positive
  element of `Γ_K`, and these form a chain of length `ε`.
- **Agreement with PadicallyClosedFields.** If `V` is a `p`-valuation (PadicallyClosedFields
  §0.1) and `Δ_K ⊆ Γ_K`, `Δ_L ⊆ Γ_L` are the convex subgroups generated by `v(p)`, then
  `ε(W/V) = [Δ_L : Δ_K]`, the initial index of PadicallyClosedFields §0.3.

*Needs:* §0.1; LocalFieldsRamificationPartII §1.1; PadicallyClosedFields §§0.1, 0.3; Mathlib
`Ideal.ramificationIdx`, `Ideal.inertiaDeg`, `Module.length`.

**Checks.**
- `Γ_K = ℤ`, `Γ_L = ½ℤ`: `ε = #{0, ½} = 2 = e`.
- `Γ_K = ℤ ×ₗ ℤ` (lexicographic), `Γ_L = ½ℤ ×ₗ ℤ`: the least positive element of `Γ_K` is `(0, 1)`
  and only `(0, 0)` lies below it, so `ε = 1 < e = 2`. This is `K = ℚ_p((t))` with the composite of
  the `t`-adic and `p`-adic valuations and `L = K(√t)`. Mathlib's `Ideal.ramificationIdx` there is
  `1`, not `2`: a statement identifying it with `e` fails.
- `Γ_K = ℤ[1/2]`, `Γ_L = ℤ[1/2] + ⅓ℤ`: `Γ_K` has no least positive element and `ε = 1 < e = 3`.

### 0.3 Valuation independence and valuation bases

For a finite extension `(L, W)/(K, V)`, a `K`-basis `b₁, …, b_n` of `L` is a *valuation basis*
when `v(Σ cᵢbᵢ) = minᵢ v(cᵢbᵢ)` for all `cᵢ ∈ K`; in Lean, `W.valuation (Σ cᵢbᵢ)` is the maximum
of the `W.valuation (cᵢbᵢ)` (K10a §1; Blaszczok–Cubides Kovacsics–Kuhlmann (BCK) Definition 1.1).
A *standard* valuation basis consists of the products `xᵢyⱼ`, where the values of the `xᵢ` are
representatives of `Γ_L/Γ_K` and the `yⱼ` are units of `W` whose residues form a basis of
`κ_L/κ_K`. Prove that the following are equivalent: `[L : K] = e(W/V)·f(W/V)`; `L` has a standard
valuation basis; `L` has a valuation basis (BCK Proposition 3.1). Route: elements with values in
distinct cosets, and units with residues independent over `κ_K`, are valuation independent; a
valuation basis has at most `e·f` elements by sorting it by value cosets and residues.

- The predicate is invariant under reindexing and under multiplying the basis vectors by
  nonzero elements of `K`.
- A valuation basis of `L/K` remains one of `F.L/F` for every immediate extension `F/K` in a
  common valued extension (used in §1.6).
- On a field of height one with an ultrametric absolute value, the predicate is the
  valuation-basis predicate of PadicDifferentialEquationsAndRigidCohomology §RD.0.47 for the
  normed `K`-space `L`.

*Needs:* §0.1; Mathlib `Module.Basis`; PadicDifferentialEquationsAndRigidCohomology §RD.0.47 (the
comparison only).

**Checks.**
- For `ℚ_p(√p)/ℚ_p`, `1, √p` is a valuation basis (values `0` and `½` in distinct cosets), while
  the basis `1, 1 + √p` is not: for `c₁ = −c₂ = 1`, `v(1 − (1 + √p)) = ½ > 0 = min(v(1), v(1 + √p))`.
  A test of the size of the basis alone would accept both.
- For `𝔽_p(t, s)/𝔽_p(t, sᵖ)` with `s` as in the Conventions, no valuation basis exists, since
  `e·f = 1 < p = [L : K]`.

### Examples

`ℚ_p((t))` with the composite valuation and `L = K(√t)`: `e = 2`, `f = 1`, `ε = 1` (§0.2).
`ℚ_p(√p)/ℚ_p`: `e = ε = 2`, `f = 1`, valuation basis `1, √p` (§§0.1–0.3).

### Dependencies

Mathlib valuation subrings, value groups, `Ideal.ramificationIdx`, `Ideal.inertiaDeg`,
`Module.Basis`, `Module.length`; Tau Ceti `TauCeti.ramificationIndex`,
`TauCeti.Place.ramificationIdx`; AxKochenErshov Layer 1; LocalFieldsRamificationPartII §1.1;
PadicallyClosedFields §§0.1, 0.3 and PadicDifferentialEquationsAndRigidCohomology §RD.0.47 for
comparisons only.

## Layer 1: the fundamental inequality and the defect

### 1.1 The fundamental inequality and the defect

Let `L/K` be finite and `W₁, …, W_g` the distinct prolongations of `V` to `L`. Prove the
*fundamental inequality* `Σᵢ e(Wᵢ/V)·f(Wᵢ/V) ≤ [L : K]`, and more precisely
`[L : K] = Σᵢ [L_{Wᵢ}ʰ : Kʰ]` with `e(Wᵢ/V)·f(Wᵢ/V) ≤ [L_{Wᵢ}ʰ : Kʰ]` (K10a (1.2); Kuhlmann–Naseem
(KN) (9), (10); Endler72 (17.5)). For `L ⊆ Kᵃ` the degree formula is
`finrank_eq_finsum_relfinrank_henselization`: if, for each prolongation `W` of `V` to `L`, `U_W` is a
valuation subring of `Kᵃ` restricting to `W`, then `[L : K] = Σ_W [L·Kʰ : Kʰ]` with
`Kʰ = henselization K U_W`; the term of `W` is `[L_Wʰ : Kʰ]` and does not depend on the choice of
`U_W`, two choices being conjugate over `L` (RigidAnalyticGeometry §8.2, step (iii)). Route: the
tensor decomposition of LocalFieldsRamificationPartII §1.4 gives the degree formula, with
`L_Wʰ = L·Kʰ` (§2.8 there); each `L_{Wᵢ}ʰ/Kʰ` is an extension of henselian fields with the
value groups and residue fields of `Wᵢ` and `V` (§1.3 there: henselization is immediate), so
AxKochenErshov Layer 1 bounds `e·f` by its degree.

For an algebraic extension `(L, W)/(K, V)` inside `Kᵃ` with `[Lʰ : Kʰ]` finite (an *h-finite*
extension), define the *defect* `d(W/V) = [Lʰ : Kʰ]/(e(W/V)·f(W/V))`, with `Lʰ = L·Kʰ` for the
restriction of the fixed prolongation (KN §2.3; Temkin (T13) Remark 2.1.1; D23 Definition 4.8).
If `W` is the only prolongation of `V` to a finite `L`, then `d(W/V) = [L : K]/(e·f)` (Kuhlmann,
*The defect* (K11), (2.1)). The extension is *defectless* when `d = 1`, a *defect extension*
otherwise; `K` is *defectless in* a finite `L` (`IsDefectlessIn V L`) when equality holds in the
fundamental inequality, `Σᵢ e(Wᵢ/V)·f(Wᵢ/V) = [L : K]`.

- `d(W/V) ≥ 1`, and `d(W/V) = d(Wʰ/Vʰ)` for the extension of henselizations.
- `K` is defectless in a finite `L` exactly when `d(Wᵢ/V) = 1` for every prolongation.
- If `L/K` is normal the prolongations are conjugate over `K` (RigidAnalyticGeometry §8.2, step
  (iii)) and have the same defect; in general they need not (KN §2.2, after Lemma 2.11).

*Needs:* §0.1; LocalFieldsRamificationPartII §§1.1, 1.3, 1.4, 2.8; AxKochenErshov Layer 1;
RigidAnalyticGeometry §8.2 (conjugacy of prolongations).

**Checks.**
- `ℚ(√2)/ℚ` at `7`: two prolongations with `e = f = 1`, `Σ eᵢfᵢ = 2 = [L : K]`, and each defect is
  `1`; summing `e·f` over prolongations counted up to conjugacy would give `1 < 2` and a spurious
  defect.
- `𝔽_p(t, s)/𝔽_p(t, sᵖ)` (Conventions): unibranched, purely inseparable, `e = f = 1`, `d = p`
  (K11 Example 3.1; KN Example 2.13).
- Trivial valuation: every finite extension is defectless (`g = 1`, `e = 1`, `f = [L : K]`).

### 1.2 Multiplicativity and defectless towers

Prove that for finite extensions `M/L/K` and a prolongation fixed on `M`,
`d(M/K) = d(M/L)·d(L/K)`, so that `M/K` is defectless exactly when `M/L` and `L/K` are (K10a
(2.1), Lemma 2.1; KN §2.3 with Lemma 2.7 for the general case); and that if `L/K` and `L′/L`
are algebraic, `V` has a unique prolongation to `L′`, and both steps are defectless (every finite
subextension defectless), then `L′/K` is defectless (K10a Lemma 2.3). Route: the tower law for
`[Mʰ : Kʰ]`, `e` and `f`; for infinite towers, descend a finite subextension to a finite
subextension of `L` as in the proof of K10a Lemma 2.3.

*Needs:* §1.1.

**Checks.**
- A defectless extension can become a defect extension after lifting: with `s` as in the
  Conventions and `v(s) > 1 = v(t)`, `𝔽_p(t, sᵖ)/𝔽_p(tᵖ, sᵖ)` and `𝔽_p(t + s, sᵖ)/𝔽_p(tᵖ, sᵖ)` are
  defectless (index `p` of `pℤ` in `ℤ`), while their compositum `𝔽_p(t, s)` over `𝔽_p(t + s, sᵖ)`
  is a defect extension (KN Example 2.14; K11 Example 3.4). Multiplicativity is a statement about
  towers, not composita.

### 1.3 The tame closure and invariance under tame lifting

Prove that, for the fixed prolongation, `Γ_{Kᵗ}` is the `p`-prime divisible hull of `Γ_K` (the
elements of `Γ̃_K` some multiple of which by an integer prime to `p` lies in `Γ_K`) and `κ_{Kᵗ}`
is the separable closure of `κ_K` (K10a (2.2)); that `Kᵗ` contains the `p`-th roots of unity
(Kuhlmann–Rzepka (KR23) Corollary 2.15); and that `Kᵃ = Kᵗ` if `p = 1` (KR23 Lemma 2.14). Route:
LocalFieldsRamificationPartII §2.2 describes `Kᵘ` (value group `Γ_K`, separably closed residue
field) and `Gal(Kᵗ/Kᵘ)` through `Γ_K ⊗ ℤ_(p′)/Γ_K` (ClassicalAdicEtaleCohomology §5.3); `Kˢ/Kᵗ` is
pro-`p`, so `ζ_p`, of degree dividing `p − 1`, lies in `Kᵗ`.

Then prove *invariance under tame lifting*: for `K` henselian, `N` a subextension of `Kᵗ/K` and
`L/K` finite, `d(L/K) = d(L·N/N)`; consequently `K` is defectless (separably, inseparably
defectless) exactly when `N` is (K10a Proposition 2.8; K11 Lemma 4.17; KR23 Proposition 2.6).
Route: reduce to `N = Kᵗ`, since `Nᵗ = Kᵗ`; with `L₀ = L ∩ Kᵗ`, `L/L₀` is purely wild and linearly
disjoint from `Kᵗ` (LocalFieldsRamificationPartII §§2.6, 2.8), `L₀/K` is tame hence defectless
(§2.4 there), and passing to `Lᵗ = L·Kᵗ` multiplies `e` by its prime-to-`p` part and `f` by its
separable part only, which `L/L₀` does not have.

*Needs:* §§1.1–1.2; LocalFieldsRamificationPartII §§2.2, 2.4, 2.6, 2.8; ClassicalAdicEtaleCohomology
§5.3.

**Checks.**
- For `K = ℚ_p` (`p` odd), `ℚ_p(ζ_p) ⊆ Kᵗ` (tame, `e = p − 1`), while `ℚ_p(ζ_{p²}) ⊄ Kᵗ`.
- For the trivial valuation of `𝔽_p(t)`, `Kᵗ = Kˢ` and `t^{1/p} ∉ Kᵗ`; the value group stays `0`.

### 1.4 Ostrowski's lemma and the defect formula

Prove **Ostrowski's lemma**: for every h-finite extension, `d(W/V)` is a positive integer and a
power of `p`. In the form of `exists_relfinrank_henselization_sup_eq`: for a valuation subring `U`
of `Kᵃ` and `L ⊆ Kᵃ` with `[L·Kʰ : Kʰ]` finite, `[L·Kʰ : Kʰ] = pⁿ·e(W/V)·f(W/V)` for some `n ≥ 0`,
where `W = U ∩ L`, `V = U ∩ K` and `Kʰ = henselization K U`. In particular `d = 1` if `p = 1`, and
a unibranched extension of prime degree `q` is a defect extension exactly when it is immediate,
since `q = d·e·f` with `d`, `e`, `f` positive integers. Hence for finite `L/K`,
`[L : K] = Σᵢ d(Wᵢ/V)·e(Wᵢ/V)·f(Wᵢ/V)`, by the degree formula of §1.1,
`finrank_eq_finsum_relfinrank_henselization`, with the lemma applied at each `U_W`
(Ostrowski35, the lemma of Ostrowski; K11 (2.1) and the proof after Lemma 4.17; KN §2.2, (10);
Kuhlmann's book draft (Kbook) Lemma 11.17, Corollary 11.18; ZariskiSamuelII Chapter VI, Corollary
to Theorem 25). Further, every finite extension of `Kᵗ` is a tower of normal extensions of degree
`p`, and for finite `L/K` there is a finite subextension `N` of `Kᵗ/Kʰ` such that `L·N/N` is
already such a tower (K10a Lemma 2.9; KR23 Lemma 2.14); over `Kᵗ` a separable step is an
Artin–Schreier extension if `char K = p` and a Kummer extension of degree `p` if `char K = 0`.
Route: by §1.1 assume `K` henselian; by §1.3 replace `K` by `Kᵗ`; `Gal(Kˢ/Kᵗ)` is pro-`p`
(LocalFieldsRamificationPartII §2.2), so an open subgroup is the end of a chain of open subgroups
each normal of index `p` in the next (Mathlib's finite `p`-group theory at a finite level), and
purely inseparable steps have degree `p`; for a degree-`p` step `M/N` with `Kᵗ ⊆ N`, `e` and `f`
are powers of `p`, since `Γ_N` is `p′`-divisible and `κ_N` separably closed (§1.3), so `e·f ≤ p`
forces `e·f ∈ {1, p}` and `d = p/(e·f) ∈ {1, p}`; multiply with §1.2.

*Needs:* §§1.1–1.3; LocalFieldsRamificationPartII §2.2; Mathlib `IsPGroup`,
`Sylow`, `IsGalois`, Kummer theory (`isCyclic_tfae`), `IntermediateField.relfinrank`; Tau Ceti
`TauCeti.ArtinSchreier.isGalois`.

**Checks.**
- `p = 1`: every defect is `1`, so `[L : K] = Σ eᵢfᵢ` for every finite extension in residue
  characteristic zero.
- The degree formula refines the fundamental inequality: for `𝔽_p(t, s)/𝔽_p(t, sᵖ)`,
  `p = 1·1·1·p`.
- A defect is not a divisor of an arbitrary integer: degree-`3` unibranched extensions with
  `p = 2` are defectless, since `d` is a power of `2` dividing `3`.
- The lemma is about `[L·Kʰ : Kʰ]`, not `[L : K]`: for `ℚ(√2)/ℚ` at `7` and any `U`,
  `√2 ∈ Kʰ`, so `[L·Kʰ : Kʰ] = 1 = 7⁰·1·1`, whereas `[L : K] = 2` is not of the form `7ⁿ·1·1`.

### 1.5 Coarsening

Let `K` be henselian, `L/K` finite, `V′ ⊇ V` a coarsening (LocalFieldsRamificationPartII §5.1) and
`W′ ⊇ W` the coarsening of `W` lying over `V′`. Prove that a composite valuation is henselian
exactly when the coarse valuation and the induced valuation of its residue field are (KN Lemma
2.2), so `(K, V′)` is henselian, and that
`d(W/V) = d(W′/V′)·d(W̄/V̄)`, where `V̄` and `W̄` are the valuation rings induced on the residue
fields of `V′` and `W′`; in particular a defectless extension stays defectless under coarsening
(K10a Lemma 2.4; KN Lemma 2.10, the last line of whose proof has `d(L|K, v)` where `d(L|K, w)` is
meant). Route: the exact sequence of value groups of §5.1 there gives
`e(W/V) = e(W′/V′)·e(W̄/V̄)` and `f(W/V) = f(W̄/V̄)`; distinct prolongations of `V′` would give
distinct prolongations of `V` by composing with a prolongation of `V̄`.

*Needs:* §§1.1, 1.4; LocalFieldsRamificationPartII §§5.1–5.2.

**Checks.**
- `ℚ_p((t))` with the composite valuation and `L = K(√t)`: `d = 1 = 1·1` (`e′ = 2`, `ē = 1`).
- Composing with the trivial valuation of the residue field (`V̄` trivial, `V′ = V`) gives
  `d = d·1`.

### 1.6 Immediate base change

Let `F/K` be immediate and `L/K` finite with `[L : K] = e·f` for a prolongation `W`, inside a
common valued extension. Prove that `V` has only the prolongation `W` to `L`, that `F` and `L` are
linearly disjoint over `K`, that the prolongation of the valuation of `F` to `F·L` is unique, that
`F·L/F` is defectless of degree `[L : K]`, and that `F·L/L` is immediate (KN Lemma 2.11; K10a
Lemma 2.5, which assumes the uniqueness that the hypothesis forces; KR23 Lemma 2.4). Route: the
chain `[F·L : F] ≥ e(F·L/F)·f(F·L/F) ≥ e·f = [L : K] ≥ [F·L : F]`.

*Needs:* §§0.3, 1.1.

**Checks.**
- The hypothesis cannot be weakened to "defectless with several prolongations": for `ℚ(√2)/ℚ`
  at `7` and `F = ℚ_7`, `F·L = F` has degree `1 < 2`.

### Examples

`𝔽_p(t, s)/𝔽_p(t, sᵖ)`: the basic defect extension (§1.1). The tower
`𝔽_p(tᵖ, sᵖ) ⊆ 𝔽_p(t, sᵖ), 𝔽_p(t + s, sᵖ) ⊆ 𝔽_p(t, s)`: defect created by lifting (§1.2).
`ℚ_p(ζ_p) ⊆ Kᵗ` for `K = ℚ_p` (§1.3).

### Dependencies

Layer 0; LocalFieldsRamificationPartII §§1.1, 1.3, 1.4, 2.2, 2.4, 2.6, 2.8, 5.1–5.2;
ClassicalAdicEtaleCohomology §5.3; AxKochenErshov Layer 1; RigidAnalyticGeometry §8.2; Mathlib
`p`-group theory and Kummer theory; Tau Ceti `TauCeti.ArtinSchreier`.

## Layer 2: defectless fields

### 2.1 Defectless, separably defectless and inseparably defectless fields

Define `(K, V)` to be a *defectless field* (`IsDefectlessField V`) when `K` is defectless in every
finite extension, a *separably defectless field* (`IsSeparablyDefectlessField V`) when this holds
for every finite separable extension, and an *inseparably defectless field*
(`IsInseparablyDefectlessField V`) when it holds for every finite purely inseparable extension;
no henselian hypothesis is part of these definitions (K10a §1; Kuhlmann 2010, Trans. AMS (K10b)
§1.1). The finite extensions are the finite subextensions of `Kᵃ`, and the statements use
`Σᵢ e(Wᵢ/V)·f(Wᵢ/V) = [L : K]` over the prolongations (`IsDefectlessIn`), which is equivalent by
§1.1.

- The three predicates are invariant under isomorphism of valued fields.
- Defectless implies separably and inseparably defectless; a perfect separably defectless field
  is defectless (Kbook §11.2).
- `K` is defectless exactly when it is defectless in every finite normal extension, and separably
  defectless exactly when it is defectless in every finite Galois extension (Kbook Corollary 11.8).
- On an analytic field (complete, nontrivially valued, height one), defectless is the
  stability of AdicCoefficientsAndComparisonsPartII §5.2a ("stable field" in Gruson (G68) §II.2
  and T13 §2.1).

*Needs:* §§1.1–1.4; AdicCoefficientsAndComparisonsPartII §5.2a (comparison only).

**Checks.**
- `𝔽_p(t, sᵖ)` with the `t`-adic valuation (Conventions) is not inseparably defectless.
- `ℚ` with the `7`-adic valuation is defectless in `ℚ(√2)` although neither prolongation is
  the only one; a definition through unibranched extensions only would not apply.

### 2.2 The henselization criterion and finite extensions

Prove the **henselization criterion** `isDefectlessField_iff_henselization`: `K` is defectless
exactly when `Kʰ`, with the restriction of a prolongation `U` of `V` to `Kᵃ`, is; likewise for
separably and for inseparably defectless; hence `K` is defectless exactly when `d(L/Kʰ) = 1` for every finite `L/Kʰ` (K10a
Theorem 1.1; K10b Theorem 2.14 and Corollary 2.15; Knaf–Kuhlmann (KK05) Lemma 3.2; KN Lemma 2.5;
Kbook Theorem 11.12; Endler72 Theorem 18.2 for the separable case). Route, complete here: a finite
`E′/Kʰ` is `E·Kʰ` for the finite `E = K(α₁, …, α_m) ⊆ Kᵃ` generated by generators `αᵢ` of `E′`;
then `d(E′/Kʰ) = d(E/K)` for the restricted prolongation (§1.1), which is `1` if `K` is defectless
in `E`. Conversely, a prolongation `w` of `V` to a finite `E` is the fixed one composed with a
`K`-embedding `σ: E → Kᵃ`, and `d_w(E/K) = d(σE·Kʰ/Kʰ)`. For the separable form, `αᵢ` separable
over `Kʰ` is separable over `K` since `Kʰ/K` is separable; for the inseparable form, a purely
inseparable `E′/Kʰ` lies in `E·Kʰ` for a finite purely inseparable `E/K`, because `Kʰ = K·(Kʰ)ᵖ`
for the separable algebraic `Kʰ/K`, and subextensions of defectless extensions are defectless
(§1.2).

Then prove the behaviour under finite extensions: if `K` is defectless and `L/K` is finite, `L`
is a defectless field at every prolongation; conversely, if `K` is defectless in some finite `L`
and `L` is a defectless field at every prolongation, `K` is a defectless field; the same holds
for separably defectless with `L/K` separable and for inseparably defectless with `L/K` purely
inseparable (K10a Corollary 2.2; Kbook Lemma 11.9).

*Needs:* §§1.1–1.2, §2.1; LocalFieldsRamificationPartII §§1.3, 1.4, 2.8; §2.3 (used by the Checks
only).

**Checks.**
- `ℚ` with the `p`-adic valuation is defectless because `Kʰ` (the algebraic `p`-adic numbers) is,
  every finite extension of `Kʰ` having `d = 1` (§2.3).
- The criterion is about all finite extensions of `Kʰ`: `Kʰ` defectless in one extension `L·Kʰ`
  says nothing about the other prolongations of `V` to a non-normal `L`.

### 2.3 Classes of defectless fields

Prove:

- **Residue characteristic zero and trivial valuations.** Every valued field with `p = 1` and
  every trivially valued field is defectless (K10b §1.1 and Corollary 2.12; Kbook Theorem 11.23).
  Route: §1.4, respectively `e = 1`, `f = [L : K]`.
- **Discrete valuation rings.** If `V` is a discrete valuation ring, `K` is separably defectless,
  and defectless when `char K = 0` (K11 Theorem 3.3; Kbook Theorem 11.33). Route: for finite
  separable `L`, the integral closure `B` of `V` is a finite `V`-module and a Dedekind domain
  (Mathlib `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`), torsion-free hence
  flat over the Bézout ring `V` (`Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`), so Mathlib's
  `Ideal.sum_ramification_inertia_eq_finrank` gives `Σ εᵢfᵢ = [L : K]`, and `εᵢ = eᵢ` for discrete
  `V` (§0.2). AbhyankarLemma §0.1 records the same degree formula for its ramification indices.
- **Maximal fields.** Every maximal valued field (AxKochenErshov §2.3) is henselian and
  defectless, and every finite extension of it is maximal; in particular Hahn fields are
  (Warner89 Theorem 31.21, as used in K10a proof of Theorem 3.5; Kbook Lemma 11.26, Theorem 11.27,
  Corollary 11.29). Route: over a maximal field every finite-dimensional valued subspace of a
  valued extension admits best approximations (a pseudo-Cauchy sequence in a line `Kb` is one in
  `K` scaled, AxKochenErshov §2.3), which builds a valuation basis by induction, so §0.3 applies;
  henselian by AxKochenErshov §2.3.
- **Composition.** Let `V` be the composite of `V₁ ⊆ K` with a valuation ring `V̄` of the residue
  field `κ₁` of `V₁` (LocalFieldsRamificationPartII §5.1). If `(K, V₁)` and `(κ₁, V̄)` are defectless
  fields, so is `(K, V)` (K10b Lemma 2.17); if `(K, V₁)` and `(κ₁, V̄)` are henselian, `(K, V)` is
  defectless exactly when both are (Rzepka–Szewczyk (RS) Lemma 2.10). Route: count prolongations
  of `V₁` and then of `V̄`, with `e(W/V) = e(W₁/V₁)·e(W̄/V̄)` (§1.5).
- **Finitely ramified fields.** Every finitely ramified field (AxKochenErshov Conventions) is a
  defectless field (Kbook Theorem 11.34). Route: the coarsening `V[1/p]` has residue characteristic
  `0`, and the valuation it induces on its residue field has value group the convex subgroup
  generated by `v(p)`, which has a least positive element and no nontrivial proper convex subgroup
  because only finitely many values lie in `(0, v(p)]`, so it is a discrete valuation ring of
  characteristic `0`; the first two bullets and composition apply. For a henselian `p`-valued field
  this is the degree formula `[L : K] = e·f` of PadicallyClosedFields §0.3.
- **Tame lifting.** For henselian `K` the following are equivalent: `K` is defectless; some (every)
  subextension `N` of `Kᵗ/K` is; `Kᵗ` is; every finite purely wild extension of `K` is defectless;
  and the same with separably defectless and separable purely wild extensions (Kuhlmann 2016 (K16)
  Theorem 2.22). Route: §1.3, and LocalFieldsRamificationPartII §3.5 (`Kᵃ = Kᵗ·P` for a maximal
  purely wild `P`).

*Needs:* §§0.2–0.3, 1.1–1.5, 2.1; AxKochenErshov Conventions (finitely ramified fields) and
§2.3; LocalFieldsRamificationPartII §§3.5, 5.1; PadicallyClosedFields §0.3 (comparison only); Mathlib
`IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`,
`Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`, `Ideal.sum_ramification_inertia_eq_finrank`.

**Checks.**
- `ℚ_p`, `𝔽_p((t))` and every Hahn field are defectless (maximal fields).
- `𝔽_p(t, sᵖ)` with the restriction of the `t`-adic valuation of `𝔽_p((t))` (Conventions) has
  value group `ℤ`, so it is separably defectless, but it is not inseparably defectless (§1.1): in
  characteristic `p` the discrete case gives only the separable statement.
- The trivially valued `𝔽_p(t)` is defectless though imperfect; a class defined by "perfect and
  separably defectless" would exclude it.

### 2.4 Algebraically maximal and separable-algebraically maximal fields

Define `(K, V)` to be *separable-algebraically maximal* (`IsSeparableAlgebraicallyMaximal V`)
when it has no proper immediate separable-algebraic extension (K10a §1); *algebraically maximal*
is AxKochenErshov §2.3's notion, no proper immediate algebraic extension, written
`IsAlgebraicallyMaximal V` for the statements here. Since a proper immediate algebraic extension
contains a proper finite immediate one, both predicates quantify over finite subextensions of `Kᵃ`.
Prove:

- A separable-algebraically maximal field is henselian, since `Kʰ/K` is immediate and separable
  algebraic (K10a §1; Kbook Lemma 11.30). An algebraically maximal field is separable-algebraically
  maximal.
- A henselian defectless field is algebraically maximal (`IsDefectlessField.isAlgebraicallyMaximal`;
  KK05 Corollary 3.3; Kbook Corollary 11.31); `K` is henselian and defectless exactly when every finite defectless extension of `K` is
  algebraically maximal (K10a Corollary 2.10). Route for the converse: §1.4 reduces a finite
  extension over a finite tame `N` to a tower of degree-`p` steps, and a step that is not
  immediate is defectless by `d·e·f = p`; §1.3 descends.
- Every immediate extension of an inseparably defectless field is separable, and every immediate
  extension of a henselian defectless field is regular (K10a Corollary 2.6; KN Corollary 2.12).
  Route: §1.6 with `L` purely inseparable, respectively finite.

*Needs:* §§1.1–1.6, 2.1–2.3; AxKochenErshov §2.3; LocalFieldsRamificationPartII §1.3; Mathlib
`Algebra.IsTranscendentalSeparable`, `IsIntegrallyClosedIn` (separable and regular, Conventions).

**Checks.**
- There are algebraically maximal fields that are not inseparably defectless, hence not
  defectless (K11 Theorem 3.26, after Delon81): algebraically maximal does not imply defectless.
- The perfect hull of `𝔽_p(t)ʰ` (`t`-adic) is henselian and not algebraically maximal: a root of
  `Xᵖ − X − 1/t` generates an immediate extension (K16 after Lemma 3.1); so "henselian" does not
  imply "separable-algebraically maximal" in positive residue characteristic.

### 2.5 Inseparable defect and finite `p`-degree

Let `char K = p > 1`. Prove: `K` is inseparably defectless exactly when `K^{1/p}/K` is defectless,
exactly when `K/Kᵖ` is defectless (K10a Lemma 3.1); if `[K : Kᵖ]` is finite, this is equivalent to
`[K : Kᵖ] = [Γ_K : pΓ_K]·[κ_K : κ_Kᵖ]`, to every immediate extension of `K` being separable, and to
the existence of a separable maximal immediate extension (K10a Theorem 3.5, after Delon81); and for
a finite extension `L/K`, `K` is inseparably defectless of finite `p`-degree exactly when `L` is
(K10a Lemma 3.7). Route: Frobenius is a valuation-preserving isomorphism `K^{1/p} → K` carrying
`K^{1/p²}/K^{1/p}` to `K^{1/p}/K`; §1.2 for the tower; maximal immediate extensions exist
(AxKochenErshov §2.3), and to pass from a separable one back to the equality of `p`-degrees, it is a
maximal field, hence defectless (§2.3), with the value group and residue field of `K`.

*Needs:* §§1.2, 2.1–2.4; AxKochenErshov §2.3; Mathlib `PerfectClosure`, `IsPurelyInseparable`,
`Algebra.IsTranscendentalSeparable`.

**Checks.**
- `𝔽_p(t)` (`t`-adic): `[K : Kᵖ] = p = [ℤ : pℤ]·[𝔽_p : 𝔽_p]`, so it is inseparably defectless.
- `𝔽_p(t, s)` with `s` as in the Conventions: `[K : Kᵖ] = p² > p = [Γ : pΓ]·[κ : κᵖ]`, so it is not
  inseparably defectless, matching `𝔽_p(t, s)/𝔽_p(t, s)ᵖ`'s defect.

### 2.6 Comparisons with defectless hypotheses in other roadmaps

- On analytic fields, a field is stable in the sense of AdicCoefficientsAndComparisonsPartII §5.2a
  exactly when it is a defectless field here (§2.1, unique prolongation).
- For a discrete valuation, the hypothesis "defectless" of EtaleCohomologyFoundations §F.0.A1 and
  the hypothesis of K2SymbolsBrauer §10.27 (the integral closure of the valuation ring in `E` is
  finite, equivalently `Σ e_w f_w = [E : F]`) are "defectless in `E`" here, and §2.3 proves them for
  all separable `E`.

*Needs:* §§2.1, 2.3; AdicCoefficientsAndComparisonsPartII §5.2a; EtaleCohomologyFoundations
§F.0.A1; K2SymbolsBrauer §10.27 (comparisons only).

**Checks.**
- `𝔽₂((t))` is stable and defectless: `𝔽₂((t^{1/2}))` has `(e, f, n) = (2, 1, 2)`
  (AdicCoefficientsAndComparisonsPartII §5.2a, Checks).

### 2.7 Valuation p-bases

Let `(K, V)` be a valued field of characteristic `p > 1`, with value group `Γ` and residue field `κ`,
and give `Kᵖ` the restricted valuation. A finite family `x_1, …, x_m` of `K` has
*valuation-independent p-monomials* when its `pᵐ` p-monomials `xᵉ = ∏ x_i^(e_i)`, `0 ≤ e_i < p`, are
valuation independent over `Kᵖ` (§0.3): `v(Σ_e c_eᵖ·xᵉ) = min_e v(c_eᵖ·xᵉ)` for all `c_e ∈ K`. When `[K : Kᵖ] = pⁿ` is finite, a p-basis
`x_1, …, x_n` of `K` (DerivedDeRhamCohomology §0.23) with valuation-independent p-monomials is a
*valuation p-basis*: its p-monomials form a valuation basis of `K` over `Kᵖ` (§0.3). On a field of
height one this is the valuation p-basis of PadicDifferentialEquationsAndRigidCohomology §RD.0.48 for
a finite set. Write `gr_v K` and `sym` for the graded ring and the principal symbols of
LocalFieldsRamificationPartII §5.7, in which the symbols of `x_1, …, x_m` are *p-independent* when
`Σ_e C_eᵖ·sym(x)ᵉ = 0`, with `C_e ∈ gr_v K`, only for every `C_e = 0`. Prove:

- (a) For nonzero `x_1, …, x_m`, the p-monomials are valuation independent exactly when the symbols of
  the `x_i` are p-independent in `gr_v K`, and then the `x_i` are p-independent in `K`. For units this
  says that their residues are p-independent in the residue field `κ`.
- (b) If the values of `t_1, …, t_ρ` form a basis of `Γ/pΓ` over `𝔽_p` and `u_1, …, u_τ` are units
  whose residues form a p-basis of `κ`, then the family `(t, u)` is p-independent with
  valuation-independent p-monomials: the p-basis form of the standard valuation basis of §0.3. So,
  when `[K : Kᵖ] = pⁿ`, the largest `m` in (a) is `log_p((Γ : pΓ)·[κ : κᵖ]) ≤ n`.
- (c) If `[K : Kᵖ] = pⁿ` is finite, `K` has a valuation p-basis exactly when
  `[K : Kᵖ] = (Γ : pΓ)·[κ : κᵖ]`, that is, by §2.5, exactly when `K` is inseparably defectless. Then
  every family as in (b) is a valuation p-basis, and a valuation p-basis can be chosen with all
  entries in any subring `A` with fraction field `K`.
- (d) Let `V = W ∘ V̄` be a composite, with `W` a coarsening for which the `W`-values of
  `t_1, …, t_ρ` are linearly independent over `𝔽_p` in `Γ_W/pΓ_W`. If `u_1, …, u_τ` are units of
  `W` whose residues have valuation-independent p-monomials for `V̄` on `κ_W`, then `(t, u)` has
  valuation-independent p-monomials for `V`.

Route: (a) Split each `C_e` into homogeneous components; `C ↦ Cᵖ` is additive in characteristic `p`,
and for fixed `e` the components of `C_eᵖ·sym(x)ᵉ` lie in distinct degrees, `Γ` being torsion-free. So a
relation among the symbols splits into relations, one for each degree `δ`, with homogeneous `C_e` and
all terms of degree `δ`; lifting each `C_e` to `c_e ∈ K` with `sym(c_e) = C_e`, such a relation says that
`v(Σ_e c_eᵖ·xᵉ) > δ = min_e v(c_eᵖ·xᵉ)`. For units, each homogeneous piece of `gr_v K` is a line over
`κ` (LocalFieldsRamificationPartII §5.7(a)), so a relation of degree `δ` is a nonzero element of that
line times a relation in `κ`. (b) The terms `c^p·tᵃ·uᵇ` with distinct `a` have values in distinct
cosets of `pΓ`, and for fixed `a` the residues of the `uᵇ` are linearly independent over `κᵖ`; there are
`p^(ρ+τ) = (Γ : pΓ)·[κ : κᵖ]` monomials. Conversely, among `pᵐ` valuation-independent p-monomials, those
whose values lie in one coset of `pΓ` become, after division by one of them and by suitable `p`-th powers,
units with residues linearly independent over `κᵖ`; so each of the `(Γ : pΓ)` cosets holds at most
`[κ : κᵖ]` of them, and `pᵐ ≤ (Γ : pΓ)·[κ : κᵖ]`.
(c) A valuation p-basis gives `pⁿ ≤ (Γ : pΓ)·[κ : κᵖ] ≤ pⁿ` by (b), and conversely a family as in (b)
has `n` members when equality holds, so it is a p-basis.
Multiplying an entry by a nonzero `p`-th power preserves valuation independence of the p-monomials,
the factor passing into the coefficients, so an entry `a/b` with `a, b ∈ A` may be replaced by
`a·b^(p−1)`. (d) Terms with distinct `t`-exponents have `W`-values in distinct cosets of `pΓ_W`, and a
term of larger `W`-value has larger `V`-value, `Γ_V̄` being convex in `Γ_V`. Among the terms of least
`W`-value, with one `t`-exponent `a`, divide by `dᵖ·tᵃ` with `v_W(d)` their common `W`-value of the
coefficients; the remaining combination of the `uᵇ` has `W`-unit coefficients, and its `V`-value is the
`V̄`-value of its residue, which is the least `V̄`-value of the residues of its terms.

*Needs:* §§0.3 and 2.5; LocalFieldsRamificationPartII §§5.1 and 5.7; DerivedDeRhamCohomology §0.23;
Tau Ceti `TauCeti.IsPBasis`; PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (the comparison
only).

**Checks.**
- `𝔽_p(t)` with the `t`-adic valuation: `[K : Kᵖ] = p = [ℤ : pℤ]·1`, and `t` is a valuation p-basis
  (the values `p·v(c_e) + e`, `0 ≤ e < p`, of the terms are distinct modulo `p`, so they never
  cancel), while `1 + t` is a p-basis that is not: `(1 + t) − 1 = t` has value `1 > 0`.
- `𝔽_p(t, s)` with `s` as in the Conventions: `[K : Kᵖ] = p² > p = [Γ : pΓ]·[κ : κᵖ]`, so it has no
  valuation p-basis, as it is not inseparably defectless (§2.5).
- For `𝔽_p(s, t)` with the lexicographic valuation with values `(1, 0)` at `s` and `(0, 1)` at `t`,
  `(s, t)` is a valuation p-basis by (b): `Γ/pΓ = (ℤ/p)²` with basis the two values, and `κ = 𝔽_p` is
  perfect.

### Examples

`ℚ` with the `p`-adic valuation, `ℚ_p`, `𝔽_p((t))`, Hahn fields: defectless (§§2.2–2.3).
`𝔽_p(t, s)`: separably defectless, not inseparably defectless (§§2.3, 2.5). An algebraically
maximal field that is not defectless (§2.4).

### Dependencies

Layers 0–1; AxKochenErshov Conventions and §2.3; LocalFieldsRamificationPartII §§1.3, 1.4, 2.8, 3.5,
5.1; Mathlib integral closure and ramification theory of Dedekind domains, flatness over Bézout rings,
`PerfectClosure`, `Algebra.IsTranscendentalSeparable`, `IsIntegrallyClosedIn`;
AdicCoefficientsAndComparisonsPartII §5.2a, EtaleCohomologyFoundations §F.0.A1,
K2SymbolsBrauer §10.27 and PadicallyClosedFields §0.3 for comparisons only.
§2.7 also uses LocalFieldsRamificationPartII §5.7, DerivedDeRhamCohomology §0.23 and Tau Ceti
`TauCeti.IsPBasis`, with PadicDifferentialEquationsAndRigidCohomology §RD.0.48 for a comparison only.

## Layer 3: distances and immediate extensions

### 3.1 Cuts of ordered abelian groups

Define cuts of an ordered abelian group `G` (Conventions), the cuts `M⁺` and `M⁻` of a subset
`M`, the left sum of cuts, the multiples `nΛ` and idempotent cuts (`Λ + Λ = Λ`), and the
embedding `Λ ↦ Λ↑G′` of the cuts of `G` into those of an extension `G′ ⊇ G`, which preserves
order and addition (K10a §2.3, Lemma 2.13). Prove that for `n > 1` a cut `Λ` is idempotent exactly
when `nΛ = Λ`, and that if `G` is divisible this holds exactly when `Λ = H⁺` or `Λ = H⁻` for a
convex subgroup `H` of `G` (K10a Lemma 2.14). In Lean a cut is represented by its initial segment.

*Needs:* Mathlib `LowerSet`, `AddSubgroup`; Tau Ceti `TauCeti.ConvexSubgroup`.

**Checks.**
- The left sum is not the right sum: in `ℚ`, `0⁻ + 0⁺ = 0⁻` on the left and `0⁺` on the right.
- Divisibility is needed for the description by convex subgroups: in `G = ℤ ×ₗ ℚ` the cut `H⁻`
  for `H = {0} × ℚ` has initial segment `{(m, q) : m ≤ −1}`, and `H⁻ + H⁻` has initial segment
  `{m ≤ −2}`, so `H⁻` is not idempotent in `G` (K10a Example 2.15).

### 3.2 Distances and the relation `∼_K`

For `z` in a valued extension `(L, W)` of `(K, V)` put `v(z − K) = {v(z − c) : c ∈ K}`,
`Λ(z, K) = v(z − K) ∩ Γ_K`, which is an initial segment of `Γ_K` (K10a Lemma 2.16), the
*distance* `dist(z, K) = Λ(z, K)⁺` as a cut of `Γ̃_K`, and `z ∼_K y` when `v(z − y) > dist(z, K)`,
equivalently `v(z − y) > Λ(z, K)` (K10a §2.3). Prove:

- If `z ∼_K y`, then `v(y − c) = v(z − c)` for every `c ∈ K` with `v(z − c) ∈ Γ_K` (K10a Lemma
  2.17(1), first assertion).
- If moreover `v(z − K) ⊆ Γ_K`, in particular if `z ∉ K` and `K(z)/K` is immediate (KR23 Lemma
  2.2(2)), then `z ∼_K y` gives `v(y − K) = v(z − K)`, `dist(y, K) = dist(z, K)` and `y ∼_K z`.
  Without this hypothesis the equality of distances and the symmetry printed in K10a Lemma
  2.17(1) and KR23 Lemma 2.2(1) fail (Check below).
- If `Λ(z, K)` has no largest element, then `z ∼_K y`, the equalities `v(z − c) = v(y − c)` for
  all `c` with `v(z − c) ∈ Γ_K`, and `v(z − y) ≥ dist(z, K)` are equivalent (K10a Lemma 2.17(2)).
- For `c ∈ K`, `dist(z + c, K) = dist(z, K)`; for `c ∈ Kˣ`, `dist(cz, K) = v(c) + dist(z, K)`; and
  `z ∼_K y` implies `z + c ∼_K y + c` and, for `c ≠ 0`, `cz ∼_K cy` (K10a Lemma 2.25, whose second
  formula has a misprint `dist(cz, K)` on the right; KR23 Lemma 2.3).
- If `K ⊆ L′ ⊆ L`, then `dist(z, L′) ≥ dist(z, K)`, and if the inequality is strict, `z ∼_K y` for
  some `y ∈ L′` (K10a Lemma 2.18).

*Needs:* §3.1; AxKochenErshov Layer 1 (the value group of `Kᵃ` is `Γ̃_K`).

**Checks.**
- The restriction in the second bullet is needed. Over `ℚ` with the `p`-adic valuation let
  `z = √p` and `y = 0`. Then `v(z − c) = min(½, v(c))`, so `Λ(z, ℚ) = {n ≤ 0}` and
  `dist(z, ℚ) = 0`; `v(z − y) = ½ > 0`, so `z ∼_ℚ y`. But `Λ(y, ℚ) = ℤ`, so `dist(y, ℚ) ≠ dist(z, ℚ)`,
  and `y ∼_ℚ z` fails because `v(y − z) = ½` is not above `ℤ`.
- `c = 0` must be excluded in the scaling rule: `dist(0, K)` is the cut with all of `Γ̃_K` below
  it, and `v(0) + dist(z, K)` is not defined.

### 3.3 Immediate extensions through distances

Prove:

- If `L/K` is immediate and `z ∈ L ∖ K`, then `v(z − K) ⊆ Γ_K`, it has no largest element, and
  `v(z) < dist(z, K)` (K10a Theorem 2.19, after Kaplansky; KR23 Theorem 2.7, Lemma 2.2(2)).
- Let `K(z)/K` be unibranched of prime degree. If `v(z − K)` has no largest element, then `K(z)/K`
  is immediate, hence a defect extension; and if `K(y)/K` is immediate and `y ∼_K z` in a common
  valued extension of `K(y)` and `K(z)`, then `K(z)/K` is immediate (K10a Lemma 2.21, both parts
  under its standing hypothesis of degree `p` and a unique prolongation; KR23 Lemma 2.8).
  Route: a non-immediate unibranched extension of prime degree has a valuation basis containing
  `1` (§0.3, §1.4), and then `v(z − K)` has a maximum; for the second assertion `y ∉ K` (otherwise
  `y ∼_K z` forces `z = y`), so §3.2, with `y` and `z` exchanged, gives `v(z − K) = v(y − K)`, which
  has no largest element by the first bullet, and the first assertion applies.
- If `K` is henselian and `L/K` is finite and defectless, then `v(a − K)` has a largest element for
  every `a ∈ L` (KR23 Lemma 2.9); if `K` is algebraically maximal and `z` is algebraic over `K`, then
  `v(z − K)` has a largest element (K10a Corollary 2.20).
- If `K(z)/K` is immediate, `z ∼_K y`, and either `K` is henselian or `y` is purely inseparable over
  `K`, then `f(z) ∼_K f(y)` for every `f ∈ K[X]` of degree less than `p` (K10a Lemmas 2.22, 2.24,
  with Lemma 2.23, which is K11b Theorem 1.2 of §3.5).

*Needs:* §§0.3, 1.1–1.4, 2.4, 3.2, 3.5 (for the last bullet); AxKochenErshov §§2.1–2.3
(pseudo-Cauchy sequences, Kaplansky's theorems, algebraically maximal fields).

**Checks.**
- `ℚ` with the `7`-adic valuation and `z` a `7`-adic square root of `2` in `ℚʰ`: `ℚʰ/ℚ` is immediate
  and `v(z − ℚ) = ℤ` has no largest element, while `ℚ(√2)/ℚ` is not unibranched, so the second
  bullet does not apply and `ℚ(√2)/ℚ` is not a defect extension.
- The converse of the first bullet fails without unibranchedness and prime degree: `v(z − K)`
  without maximum does not make `K(z)/K` immediate in general (K10a, after Corollary 2.20).

### 3.4 Algebraic maximality by extremal polynomials

For `f ∈ K[X]`, say that `(K, V)` is *extremal* for `f` when `{v(f(a)) : a ∈ K}` has a largest
element in `Γ_K ∪ {∞}`, and *integrally extremal* when `{v(f(a)) : a ∈ V}` has one. Prove: `K` is
algebraically maximal exactly when it is extremal (equivalently integrally extremal) for every
`f ∈ K[X]`, and separable-algebraically maximal exactly when this holds for every separable
`f ∈ K[X]` (K10a Theorems 1.4, 1.6, 1.8, proved in §6 there). Route: a field that is extremal (or
integrally extremal) for every separable polynomial is henselian (K10a Proposition 6.4: a failure of
Hensel's lemma descends to a subfield of finite rank and one of its rank-one constituents, where
Newton approximation gives a separable polynomial without maximal value), so it suffices to treat
henselian `K` (K10a Proposition 6.3). Over a henselian `K` a proper immediate algebraic extension
`K(a)` is unibranched and yields a pseudo-Cauchy sequence of algebraic type without limit in `K`,
along which the values of the minimal polynomial of `a` increase without maximum (K10a Lemma 2.11,
whose "without maximum" needs the unique prolongation, and Corollary 2.12); conversely a polynomial without maximum yields
such a sequence (K10a Lemma 6.1, Proposition 6.3), and Kaplansky's theorem for algebraic type gives
the extension.

*Needs:* §§1.5, 2.4, 3.3; AxKochenErshov §§2.1–2.3; LocalFieldsRamificationPartII §§5.1, 5.3
(coarsening and finite height, for the descent to a rank-one constituent).

**Checks.**
- `ℚ` with the `7`-adic valuation and `f = X² − 2`: `v(f(a))` takes arbitrarily large values on
  approximations of `√2 ∈ ℤ₇` and never `∞`, so there is no maximum, and `ℚ` is not algebraically
  maximal, consistent with `ℚʰ ≠ ℚ`.
- For the trivial valuation every such set lies in `{0, ∞}` and has a maximum; trivially valued
  fields are algebraically maximal (an immediate extension of a trivially valued field has the
  same residue field, which is the field itself).

### 3.5 Approximation in the henselization and invariance of distances

Prove: every `a ∈ Kʰ ∖ K` is weakly distinguished over `K`, that is, there are a nontrivial
convex subgroup `Δ` of `Γ_K` and `α ∈ Γ_K` with `α + Δ ⊆ v(a − K)` and cofinal in it (K11b Theorem
1.1); and if `z ∈ Kᵃ ∖ K` satisfies `v(z − a) > v(a − K)` for some `a ∈ Kʰ`, then
`[Kʰ(z) : Kʰ] < [K(z) : K]`, in particular `K(z)/K` is not purely inseparable (K11b Theorem 1.2;
K10a Lemma 2.23). In height one these say that `K` is dense in `Kʰ` (LocalFieldsRamificationPartII
§4.1).

Then prove invariance: if `K(a)/K` is unibranched, then `[Kʰ(a) : Kʰ] = [K(a) : K]`, the defects of
`K(a)/K` and `Kʰ(a)/Kʰ` agree, and `dist(a, Kʰ) = dist(a, K)` (KR23 Lemma 2.5); if `K(a)/K` is
moreover immediate, then for every subextension `N` of `Kᵗ/K`, `N(a)/N` is immediate with
`[N(a) : N] = [K(a) : K]`, the same defect and `dist(a, N) = dist(a, K)` (KR23 Proposition 2.13).
Route: unibranched means linearly disjoint from `Kʰ` (LocalFieldsRamificationPartII §2.5); a
strict increase of the distance would give, by §3.2, some `b ∈ Kʰ` with `a ∼_K b`, against K11b
Theorem 1.2; for `N`, §1.6 over the finite defectless subextensions of `Kᵗ/Kʰ` and §1.3.

*Needs:* §§1.3, 1.6, 3.2; LocalFieldsRamificationPartII §§1.3, 2.5, 4.1; Tau Ceti
`TauCeti.ConvexSubgroup`.

**Checks.**
- Height one: the only nontrivial convex subgroup is `Γ_K`, so `v(a − K)` is cofinal in `Γ_K` and
  `a` lies in `K̂`; for `K = ℚ` and `a = √2 ∈ ℚʰ` at `7`, `v(a − ℚ) = ℤ`.
- The second statement has content only from height two on: in height one `v(a − K)` is cofinal
  in `Γ_K` for `a ∈ Kʰ ∖ K` (previous Check) and contains `∞` for `a ∈ K`, so
  `v(z − a) > v(a − K)` forces `z = a`. Let `K = ℚ(t)` with the composite of the `t`-adic valuation
  and the `7`-adic valuation of `ℚ`, so `Γ_K = ℤ ×ₗ ℤ`, and `a = √2 ∈ Kʰ` (the root of residue `3`
  of `X² − 2`). For `c ∈ K` with `ord_t(c) < 0`, `v(a − c) = v(c)`; otherwise the `t`-residue of `c`
  lies in `ℚ`, so `ord_t(a − c) = 0`. Hence `v(a − K) = {(m, n) : m < 0} ∪ ({0} × ℤ)`, in which the
  nontrivial convex subgroup `Δ = {0} × ℤ` (the coset `α + Δ` with `α = 0`) is cofinal, and
  `Δ ≠ Γ_K`. For `z = √2 + t`,
  `v(z − a) = (1, 0)` lies above `v(a − K)`, and indeed `[Kʰ(z) : Kʰ] = 1 < 2 = [K(z) : K]`, with
  `K(z)/K` separable.

### Examples

`z = √p` over `ℚ`: the distance and `∼` relation without the immediacy hypothesis (§3.2). `X² − 2`
over `ℚ` at `7`: a polynomial without extremal value (§3.4).

### Dependencies

Layers 0–2; AxKochenErshov Layer 1 and §§2.1–2.3; LocalFieldsRamificationPartII §§1.3, 2.5, 4.1,
5.1, 5.3; Mathlib `LowerSet`; Tau Ceti `TauCeti.ConvexSubgroup`.

## Layer 4: completions of valued fields of arbitrary height

### 4.1 Completion, henselianity and Krasner's lemma

Prove, for a valued field `(K, V)` of any height:

- `K̂/K` is immediate, and `K` is dense in `K̂`.
- For a finite extension `L/K` and a prolongation `W` of `V` to `L`, `Γ_K` is cofinal in `Γ_L`, the
  compositum `L·K̂` formed in the completion of `(L, W)` is that completion, and its valuation is the
  only prolongation of the valuation of `K̂` to `L·K̂` whose restriction to `L` is `W` (KN Lemma 2.3,
  whose uniqueness without the condition on `L` can fail in height two: Checks). When `K̂` is henselian
  (in height one, or for henselian `K` by the fourth bullet) it is the only prolongation. Route: any
  such prolongation makes `L·K̂` complete, as a finite extension of the complete `K̂` (last bullet),
  with `L` dense by cofinality, hence a completion of `(L, W)`; the isomorphism between two
  completions is the identity on `L` and, by continuity, on `K̂`.
- **Krasner's lemma over a henselian field.** If `K` is henselian, `α ∈ Kᵃ` is separable over `K`
  and `β ∈ Kᵃ` satisfies `v(β − α) > v(α − α′)` for every conjugate `α′ ≠ α` of `α` over `K`, then
  `α ∈ K(β)`. Route: every `σ ∈ Gal(Kᵃ/K(β))` preserves the unique prolongation, so
  `v(α − σα) ≥ v(β − α)`, which forces `σα = α`. In height one this is
  LocalFieldsRamificationPartII §4.1's `isKrasner_of_henselianLocalRing`.
- If `K` is henselian, then `K̂` is henselian and `K` is separable-algebraically closed in `K̂`
  (KN Lemma 2.4; Warner89 Theorem 32.19). Route: for a monic `f ∈ V̂[X]` with a simple residue root,
  approximate `f` by `g ∈ V[X]`; the roots `b_g ∈ V` of `g` with that residue converge to a root of
  `f` by continuity of roots (LocalFieldsRamificationPartII §4.1, stated for every valued field);
  separable-algebraic closedness is Krasner's lemma with an approximation from `K`.
- If `K̂` is henselian, `f ∈ K̂[X]` is separable and `g ∈ K[X]` has coefficients close enough to
  those of `f`, then `f` and `g` have the same splitting field over `K̂` (Warner89 Theorem 32.20, as
  used in K10a proof of Theorem 5.2). Route: continuity of roots and Krasner's lemma over `K̂`.
- **Finite-dimensional spaces over a complete field.** Let `(K, V)` be complete with `V ≠ K` (any
  height), and `E` a finite-dimensional `K`-vector space with a Hausdorff topology for which
  addition and scalar multiplication `K × E → E` are continuous. Then every `K`-linear isomorphism
  `Kⁿ → E` is a homeomorphism, and `E` is complete for its additive uniformity. Consequently a
  finite extension `L` of a complete `(K, V)` is complete for every prolongation `W` of `V`: `Γ_K`
  is cofinal in `Γ_L`, as `[Γ_L : Γ_K]` is finite (§1.1), so `K` carries the topology induced from
  `L`; for trivial `V` the prolongation is trivial and `L` discrete (used without proof in KN, proof
  of Lemma 2.3, and K11 Example 3.15). Route: for `n = 1` and `e ≠ 0`, take a neighbourhood `N` of
  `0` missing `e`; continuity of scalar multiplication at `(0, 0)` gives `γ ∈ Γ_K` and a
  neighbourhood `N′` of `0` with `cN′ ⊆ N` whenever `v(c) > γ`; the union `B` of these `cN′` over
  `c ≠ 0` is a neighbourhood of `0` inside `N` with `VB ⊆ B`, so `λe ∈ dB` (`d ≠ 0`) forces
  `v(λ) > v(d)`, and `λ ↦ λe` is a homeomorphism onto `Ke` (this step uses `V ≠ K`, not
  completeness); for `n > 1` a hyperplane is complete by induction, hence closed, the quotient by it
  is Hausdorff of dimension one, and the coordinates are continuous. In height one this is Mathlib's
  `FiniteDimensional.complete` for the norm of a rank-one valuation
  (`Valued.toNontriviallyNormedField`).

*Needs:* §1.1; LocalFieldsRamificationPartII §§1.3, 4.1; Mathlib `UniformSpace.Completion`,
`Valued.extensionValuation`, `Valued.completable`, `HenselianLocalRing`;
`FiniteDimensional.complete` with `Valued.toNontriviallyNormedField` (height one, comparison only).

**Checks.**
- In height two completeness does not give Hensel's lemma. `ℚ((t))` with the composite of the
  `t`-adic valuation and the `p`-adic valuation of `ℚ` (`p` odd) is complete, its topology being the
  `t`-adic one, but for an integer `a ≡ 1 mod p` that is not a rational square, `X² − a` has the
  simple residue root `1` and no root in `ℚ((t))`, whose square roots of constants are constants. So
  the hypothesis "`K` henselian" in the fourth bullet is not supplied by completeness; in height one,
  `ℚ_p`, the completion of the non-henselian `ℚ`, is henselian.
- The uniqueness in the second bullet is relative to `W`. With `K = ℚ((t))` and `a` as in the
  previous Check, let `L = K(√a) = ℚ(√a)((t))`, so that `K̂ = K` and `L·K̂ = L`. Since `p` splits in
  `ℚ(√a)` into `𝔭₁ ≠ 𝔭₂`, the rings `{f ∈ ℚ(√a)[[t]] : f(0) ∈ O_{𝔭ᵢ}}`, with `O_{𝔭ᵢ}` the local ring
  of `ℚ(√a)` at `𝔭ᵢ`, are two prolongations of the valuation of `K̂` to `L·K̂`; each is the only one
  restricting to itself on `L`, but "the prolongation from `K̂` to `L·K̂` is unique" fails.
- Krasner's lemma needs the henselian hypothesis: LocalFieldsRamificationPartII §4.1, Checks
  (`ℚ` at `7`, `x = √2`, `y = 3`).
- The last bullet holds in height two without Hensel's lemma: in the second Check, `L = ℚ(√a)((t))`
  with either prolongation carries the `t`-adic topology and is `K²` for the basis `1, √a`, hence
  complete. Its vector-space form needs `V ≠ K`: `ℚ` with the `7`-adic topology is a Hausdorff
  topological vector space of dimension one over the trivially valued (discrete, complete) `ℚ`, and
  it is not complete.

### Examples

`ℚ ⊆ ℚʰ ⊆ ℚ_p`: `ℚ_p` is the completion of both, and `ℚʰ` is separable-algebraically closed in it
(§4.1).

### Dependencies

Layer 1; LocalFieldsRamificationPartII §§1.3, 4.1; Mathlib completions of valued fields and, for
comparison, `FiniteDimensional.complete`.

## Layer 5: defect extensions of prime degree

Here `p > 1`.

### 5.1 Roots of `Xᵖ − X − a`

Let `a ∈ K` and `ϑ` a root of `Xᵖ − X − a` with `[K(ϑ) : K] = p`. Prove:

- If `v(a) ≤ 0` then `v(ϑ) = v(a)/p`, and if `v(ϑ) > 0` then `v(ϑ) = v(a)`; if `v(a) > 0`, exactly one
  root of `Xᵖ − X − a` has positive value, equal to `v(a)`, and the other `p − 1` have value `0`
  (K10a Lemma 2.27, corrected: for `v(a) > 0` every root has value `≥ 0` and reduces to a root of
  `Xᵖ − X`, of which `0` is a simple root; the arXiv v1 wording "if `v(a) ≥ 0` then `v(ϑ) = v(a)`"
  fails for the roots of nonzero residue).
- If `v(a) > 0`, or `v(a) = 0` and `Xᵖ − X − ā` has a root in `κ_K`, then `ϑ ∈ Kʰ`, `V` has exactly `p`
  prolongations to `K(ϑ)` and `K` is defectless in `K(ϑ)`; if `v(a) = 0` and `Xᵖ − X − ā` has no root
  in `κ_K`, the residue extension is separable of degree `p` and `K(ϑ)/K` is defectless; hence a
  defect extension has `v(a) < 0` (K10a Lemma 2.28). Route for the count, valid in characteristic
  `0` where `K(ϑ)/K` need not be normal: `Xᵖ − X − a` splits into `p` distinct linear factors over
  `Kʰ` by Hensel's lemma, so `K(ϑ) ⊗_K Kʰ ≅ (Kʰ)ᵖ` and LocalFieldsRamificationPartII §1.4 gives `p`
  prolongations, each with `L_wʰ = Kʰ`.
- Let `char K = p`, so `K(ϑ)/K` is an Artin–Schreier extension (Tau Ceti
  `TauCeti.ArtinSchreier.isGalois`, `TauCeti.ArtinSchreier.finrank_eq`). Its Artin–Schreier
  generators are the `iϑ + c` with `1 ≤ i < p` and `c ∈ K` (K10a Lemma 2.26). If it is a defect
  extension, then `v(ϑ − c) < 0` for every `c ∈ K`, so `dist(ϑ, K) ≤ 0⁻` (K10a Corollary 2.30);
  conversely, if `dist(ϑ, K) ≤ 0⁻` and `v(ϑ − K)` has no largest element, then `K(ϑ)/K` is unibranched
  and immediate, a defect extension (K10a Lemma 2.31). Route for unibranchedness, from K11b
  Theorems 1.1 and 1.2 (§3.5): since `K(ϑ)/K` is normal of degree `p` it suffices that `ϑ ∉ Kʰ`;
  otherwise §3.5 gives a coset `α + Δ` cofinal in `v(ϑ − K)` and below `0`, so `α < Δ`. Replace `ϑ`
  by `ϑ − c` and `a` by `a − cᵖ + c` for some `c ∈ K` with `v(ϑ − c) ∈ α + Δ`, and take `d ∈ K` with
  `v(d) = −α` and `η` with `ηᵖ = dᵖa`, purely inseparable over `K`. Then `(dϑ − η)ᵖ = d^{p−1}·dϑ`
  gives `p·v(dϑ − η) = (p − 1)(−α) + v(dϑ)` with `v(dϑ) ∈ Δ`, so `v(dϑ − η)` lies above `Δ`, hence
  above `v(dϑ − K)`, against K11b Theorem 1.2.
- All Artin–Schreier generators of an Artin–Schreier defect extension have the same distance, the
  *distance* of the extension (K10a Lemma 4.1; KR23 Corollary 3.6).

*Needs:* §§1.1, 1.4, 3.2–3.3, 3.5; LocalFieldsRamificationPartII §§1.3–1.4; Tau Ceti
`TauCeti.ArtinSchreier.isGalois`, `TauCeti.ArtinSchreier.finrank_eq`,
`TauCeti.ArtinSchreier.aut_apply_eq_add_translationHom`.

**Checks.**
- `K = 𝔽_p((t))`, `a = t`: the roots are `ϑ₀` with `v(ϑ₀) = 1` and `ϑ₀ + i` of value `0`; the
  uncorrected rule would give value `1` to all of them.
- `K = 𝔽_p((t))`, `a = t⁻¹`: `v(ϑ) = −1/p ∉ ℤ`, so `e = p` and the extension is defectless; the
  extension is purely wild (LocalFieldsRamificationPartII §2.6, Checks).
- `ℚ` with the `3`-adic valuation and `a = 3`: `X³ − X − 3` has no rational root, so it is
  irreducible, and its discriminant `4 − 243 = −239` is not a square, so `ℚ(ϑ)/ℚ` is not Galois; its
  residue roots `0, 1, 2` are distinct, so `V` has `3` prolongations to `ℚ(ϑ)`, which an argument
  through automorphisms of `ℚ(ϑ)/ℚ` cannot produce. (For `p = 2` and `a = 2` the polynomial
  `(X − 2)(X + 1)` is reducible.)

### 5.2 Dependent and independent Artin–Schreier defect extensions

Let `char K = p` and `K(ϑ)/K` an Artin–Schreier defect extension with distance `δ`. Call it
*dependent* (`IsDependentArtinSchreier p U ϑ`, for a prolongation `U` of `V` to `Kᵃ`) when there is
an immediate purely inseparable extension `K(η)/K` of degree `p` with `η ∼_K ϑ`, and *independent*
otherwise (K10a §4.1). Both extensions being immediate, `η ∼_K ϑ` says that `v(ϑ − η) > v(ϑ − c)`
for every `c ∈ K` (§3.2). Prove that it is independent exactly when `δ = pδ` (K10a Proposition
4.2), exactly when `v(ϑ − K) + v(ϑ − K) = v(ϑ − K)` (K11 Theorem 6.1), exactly when `δ = H⁻` for
a proper convex subgroup `H` of `Γ_K` (KR23 Proposition 3.7(3)), exactly when `v(ϑ − K)` is the set
of elements of `Γ_K` below a proper convex subgroup `H` such that `Γ_K/H` has no least positive
element (`not_isDependentArtinSchreier_iff`); in height one, exactly when `v(ϑ − K)` is the set of
negative elements of `Γ_K` (K11 §6), where `H = 0` and the clause holds automatically: `v(ϑ − K)`
has no largest element (§3.3), while a `Γ_K` with a least positive element `γ` has the largest
negative element `−γ`. The forms `δ = H⁻` and the set form agree because `v(ϑ − K) = Λ(ϑ, K)` is
an initial segment of `Γ_K` and `Γ̃_K/Γ_K` is torsion (KR23 Lemma 2.1): if `x ∈ Γ̃_K` lies below
the convex hull of `H`, some `nx` lies in `Γ_K` below `H`, and since `Γ_K/H` has no least positive
element there is `α ∈ Γ_K` below `H` with `nα > nx` (halving in `Γ_K/H`, as in §0.2), so
`x < α ∈ v(ϑ − K)`; conversely, if `γ + H` were the least positive element of `Γ_K/H`, then
`−γ/2 ∈ Γ̃_K` would lie below the convex hull of `H` and above every element of `v(ϑ − K)`, so
`δ ≠ H⁻`. Route: for
`ηᵖ = a + c`, `v(ϑᵖ − ηᵖ) = v(ϑ − (ηᵖ − a)) ∈ Λ(ϑ, K)`, which compares `pv(ϑ − η)` with `δ`; then §3.1
in `Γ̃_K`.

*Needs:* §§3.1–3.3, 5.1.

**Checks.**
- If `K` has no proper immediate purely inseparable extension, every Artin–Schreier defect
  extension is independent (K10a Corollary 4.3); the converse fails for a separably closed,
  nontrivially valued, imperfect `K`, which has no Artin–Schreier extension at all while
  `Kᵃ/K` is immediate and purely inseparable (K10a after Corollary 4.3).
- K10a Examples 4.17–4.20 exhibit both types, including distances `H⁻` with `H ≠ 0`.
- The clause on `Γ_K/H` cannot be dropped from the set form. Let `k = 𝔽_p(t, sᵖ)` with the
  `t`-adic valuation `v̄` (Conventions), `K = k((π))` with the composite `v` of the `π`-adic
  valuation `w` and `v̄`, so `Γ_K = ℤ ×ₗ ℤ`, and `ϑᵖ − ϑ = sᵖ/πᵖ`. Then `ϑ′ = πϑ` is a root of
  `Xᵖ − π^{p−1}X − sᵖ`, whose `w`-residue is `s`; so the `w`-residue extension is `k(s)/k`, purely
  inseparable of degree `p` and immediate for `v̄`, and as `K` is `w`-henselian, `K(ϑ)/K` is
  unibranched and immediate, an Artin–Schreier defect extension. For `c ∈ K`,
  `w(ϑ − c) ≤ −1`, and `v(ϑ − c) = (−1, v̄(s − d))` when `πc` has `w`-residue `d ∈ k`; as `s` lies in
  the completion of `k` and not in `k`, `v(ϑ − K) = {(m, n) : m ≤ −1}`, the elements below the
  proper convex subgroup `H = {0} × ℤ`. Yet the extension is dependent: `η = s/π` generates an
  immediate purely inseparable extension of degree `p`, and `(ϑ′ − s)ᵖ = π^{p−1}ϑ′` gives
  `w(ϑ − η) = −1/p > −1`. Here `Γ_K/H ≅ ℤ` has the least positive element `(1, 0) + H`,
  `(−1/2, 0) ∈ Γ̃_K` lies below `H` and above `v(ϑ − K)`, so `δ ≠ H⁻`, and `v(ϑ − K) + v(ϑ − K)`
  is `{m ≤ −2}`, not `v(ϑ − K)`: a set form without the clause would call this extension
  independent.

### 5.3 From purely inseparable to Artin–Schreier defect

Let `char K = p`. Prove: if `K(η)/K` is immediate, purely inseparable of degree `p` and `η ∉ K̂`, with
`ε = dist(η, K)`, then for `b ∈ Kˣ` the condition `(p − 1)v(b) + v(η) > pε` holds exactly when a root
`ϑ` of `Xᵖ − X − (η/b)ᵖ` satisfies `ϑ ∼_K η/b`; then `v(ϑ) = v(η) − v(b)`,
`dist(ϑ, K) = dist(η, K) − v(b)` and `K(ϑ)/K` is a dependent Artin–Schreier defect extension (K10a
Proposition 4.4, Theorem 4.6). Consequently `K` admits no dependent Artin–Schreier defect extension
exactly when every immediate purely inseparable extension of `K` lies in `K̂` (K10a Corollary 4.7;
KR23 Proposition 1.14(2)); for the converse, an `η ∈ K̂ ∖ K` has `dist(η, K)` above all of `Γ̃_K`, so
`η ∼_K ϑ` would force `ϑ = η` (K10a, opening of §4.2). If `L/K` is an independent Artin–Schreier
defect extension and `ζ ∈ L ∖ K`, then no purely inseparable `η` satisfies `ζ ∼_K η`, and
`dist(ζ, K) = dist(ζ, K^{1/p^∞})` (K10a Proposition 4.5).

*Needs:* §§3.2–3.3, 4.1, 5.1–5.2.

**Checks.**
- For `η ∈ K̂ ∖ K` no `b` works: `pε` lies above `Γ̃_K`.

### 5.4 Persistence and Kuhlmann's characterization of henselian defectless fields

Let `char K = p`. Prove:

- If `K` has no Artin–Schreier extension, or no dependent, or no independent Artin–Schreier defect
  extension, the same holds for `K̂` (K10a Lemma 4.8); a nontrivially valued `K` without
  Artin–Schreier extensions is dense in its perfect hull and `K̂` is perfect, and a nontrivially
  valued separably closed field is dense in its algebraic closure (K10a Theorem 1.11). Route for
  the last two assertions (K10a, proof of Theorem 1.11): a nontrivially valued `K` without
  Artin–Schreier extensions has `p`-divisible value group and perfect residue field (else
  `Xᵖ − X − a` has no root in `K` for an `a` of value `γ < 0` with `γ ∉ pΓ_K`, or for `a = c/tᵖ` with
  `v(t) > 0` and `c` a unit whose residue is not a `p`-th power), so every purely inseparable
  extension of `K`, and of `K̂`, is immediate; §5.3 puts those of `K` inside `K̂`, and, as `K̂` has no
  Artin–Schreier extension by the first assertion, those of `K̂` inside `K̂`, which is therefore
  perfect. A separably closed field has no Artin–Schreier extension, and its perfect hull is its
  algebraic closure.
- If `K(ϑ)/K` is an independent Artin–Schreier defect extension of distance `0⁻`, every
  algebraically maximal immediate extension of `K` contains an Artin–Schreier generator `ϑ′` of an
  independent defect extension of distance `0⁻` with `ϑ′ ∼_K ϑ` (K10a Lemma 4.10).
- If for every coarsening `w` of `V` (including `V`) the field `K₀` admits a maximal immediate
  extension in which it is relatively separable-algebraically closed, and `K/K₀` is finite and
  defectless, then `K` admits a maximal immediate extension in which it is relatively
  separable-algebraically closed, for every coarsening (Kuhlmann 2019 (K19c) Lemma 3.1, the
  corrected K10a Lemma 4.13; the proof of the original "relatively algebraically closed" form used
  a claim on relative algebraic closure in composita that fails for inseparable algebraic
  extensions, K19c Example 2.2). Hence if `K₀` is separable-algebraically maximal and `K/K₀` is finite and
  defectless, `K` has no independent Artin–Schreier defect extension (K10a Proposition 4.14,
  Proposition 4.13 of the journal numbering).
- Every finite extension of an inseparably defectless field is inseparably defectless (K10a
  Lemmas 4.15, 4.16).
- **Theorem.** `K` is henselian and defectless exactly when it is separable-algebraically maximal
  and inseparably defectless (`henselianLocalRing_and_isDefectlessField_iff`; K10a Theorem 1.2;
  KR23 Theorem 1.12). Route: reduce a finite normal
  extension to a purely inseparable step and a separable step; over a finite tame `N` (§1.4) the
  separable step is a tower of Artin–Schreier extensions of fields that are inseparably defectless
  (previous bullet), so have no dependent defect (§5.2) and, by the third bullet, no independent
  defect; §1.3 descends.

*Needs:* §§1.2–1.6, 2.1–2.5, 3.2–3.4, 4.1, 5.1–5.3; AxKochenErshov §2.3 (maximal immediate
extensions); LocalFieldsRamificationPartII §5.1; §§3.5, 8.2 and LocalFieldsRamificationPartII §2.8
(used by the Checks only).

**Checks.**
- The theorem needs both hypotheses: an algebraically maximal field that is not inseparably
  defectless (K11 Theorem 3.26) is not defectless, and `𝔽_p(t)` with the `t`-adic valuation is
  inseparably defectless but not henselian.
- The finiteness hypotheses of the third and fourth bullets cannot be dropped. Let `k` be
  algebraically closed of characteristic `p`, with the `t`-adic valuation on `k(t)`, which is
  defectless (§8.2), so `k(t)ʰ` is defectless (§2.2) and separable-algebraically maximal (§2.4). The
  perfect hull of `k(t)ʰ` is an infinite extension of `k(t)ʰ` whose finite subextensions
  `k(t)ʰ(t^{1/pⁿ})` are defectless (`e = pⁿ`), and a root of `Xᵖ − X − 1/t` generates an independent
  Artin–Schreier defect extension of it: K10a Example 4.17 gives this over the perfect hull of `k(t)`
  (which it uses for Lemma 4.15), and §3.5 carries it to the henselization, which is the perfect hull
  of `k(t)ʰ` (LocalFieldsRamificationPartII §2.8). K10a Example 4.20 gives an infinite algebraic
  extension of `k(t)` that is not inseparably defectless.

### 5.5 Completions and the completion defect

Prove: if `char K = p`, `K` is separably defectless and `K̂/K` is separable, then `K` is defectless
(K10a Theorem 5.1); a henselian `K` is separably defectless exactly when `K̂` is defectless (KN Lemma
2.9; K10a Theorem 5.2 in characteristic `p`). For a finite extension `L/K` and a prolongation define
the *completion defect* `d_c(L/K)` as the defect of the extension of the completions of the
henselizations; prove `d_c(L/K) = d(L̂/K̂)`, `d_c = d` for separable `L/K`, and
`d/d_c = [L : K]_insep/[L̂ : K̂]_insep` (KN Propositions 1.1, 1.2; the first equation stated here for
finite `L/K` only, since for an infinite h-finite extension `L̂/K̂` need not even be algebraic); `K` is
separably defectless exactly when `d_c = 1` for all finite extensions and prolongations, and `d = d_c`
for all of them exactly when `K̂/K` is separable (KN Theorems 1.3, 1.4).

*Needs:* §§1.1–1.4, 2.1–2.3, 4.1, 5.3; Mathlib `Algebra.IsTranscendentalSeparable` (for `K̂/K`).

**Checks.**
- Every complete field and every field of characteristic `0` has `d = d_c` (KN Theorem 1.4).
- `𝔽_p(t, sᵖ)` (`s ∈ 𝔽_p((t))` transcendental): `d(𝔽_p(t, s)/𝔽_p(t, sᵖ)) = p` while both completions
  are `𝔽_p((t))`, so `d_c = 1` and `d/d_c = p = [L : K]_insep/1`.

### 5.6 Galois defect extensions of prime degree in all characteristics

Let `E = L/K` be a Galois defect extension of degree `p` with group `G` (so `p > 1`, `L/K` unibranched
and immediate). For `σ ∈ G ∖ {1}` put `Σ_σ = {v((σg − g)/g) : g ∈ Lˣ, σg ≠ g}`. Prove that for every
generator `a` of `L/K`, `Σ_σ = −v(a − K) + v(σa − a)`, a final segment of the positive part of `Γ_K`
independent of `σ`, written `Σ_E` (KR23 Theorems 3.4, 3.5, stated here with `σg ≠ g`, without which
`∞` belongs to the set); `Σ_E = −v(ϑ − K)` for an Artin–Schreier generator, and
`Σ_E = v(p)/(p − 1) − v(η − K)` for a Kummer generator of value `0` when `char K = 0` and `ζ_p ∈ K`
(KR23 Theorem 3.5). Define the *distance* `dist E = (−Σ_E)⁺ ≤ 0⁻` (KR23 Proposition 3.7(1)), and say
`E` has *independent defect* (`HasIndependentDefect K W σ`, for the prolongation `W` and any
`σ ≠ 1`) when `Σ_E = {α ∈ Γ_K : α > H}` for a proper convex subgroup `H` of `Γ_K` such that
`Γ_K/H` has no least positive element, *dependent defect* otherwise (KR23 §1). Prove:
`E` has independent defect exactly when `dist E = H⁻` for a proper convex subgroup `H`; in height one,
exactly when `Σ_E` is the set of all positive elements (KR23 Proposition 3.7(2)); for Artin–Schreier
extensions this is §5.2 (KR23 Proposition 3.9); and for every subextension `N` of `Kᵗ/K`,
`L·N/N` is a Galois defect extension of degree `p` with `dist(L·N/N) = dist E` and the same type
(KR23 Proposition 3.8, whose proof uses only that `a` is a generator, so that `ζ_p ∈ K` is not needed:
§3.5 gives `dist(a, N) = dist(a, K)` and `Σ` is computed from any generator).

*Needs:* §§3.1–3.3, 3.5, 5.1–5.2; AxKochenErshov §3.5 (for the Checks); Mathlib Kummer theory.

**Checks.**
- `Σ_σ` without `σg ≠ g` contains `∞` (take `g ∈ Kˣ`), so it is not a subset of `Γ_K`.
- Let `k` be algebraically closed of characteristic `p`, `K` the perfect hull of `k(t)` with the
  `t`-adic valuation and `ϑᵖ − ϑ = 1/t`. This is an Artin–Schreier defect extension (AxKochenErshov
  §3.5, Checks). With `cₙ = Σ_{i=1}^{n} t^{−1/pⁱ}`, `(ϑ − cₙ)ᵖ − (ϑ − cₙ) = t^{−1/pⁿ}`, so
  `v(ϑ − cₙ) = −1/p^{n+1}` and `dist(ϑ, K) = 0⁻ = {0}⁻`: the defect is independent, as it must be
  for the perfect `K`, which has no purely inseparable extension.

**Checks for §3.3.**
- The hypothesis on `K(z)/K` is needed in the second assertion of the second bullet as well. Let
  `K` be the perfect hull of `k(t)` (`k` algebraically closed of characteristic `p`, `t`-adic), so
  `Γ_K = ℤ[1/p]`, let `y = ϑ` with `ϑᵖ − ϑ = 1/t` (`K(y)/K` is immediate by AxKochenErshov §3.5,
  Checks, and `dist(y, K) = 0⁻` is computed in §5.6, Checks), and for a prime `ℓ ≠ p` let
  `z = ϑ + t^{1/ℓ}`. Then `v(y − z) = 1/ℓ > 0⁻`, so `y ∼_K z`; but the `pℓ` conjugates
  `ϑ + i + ζʲt^{1/ℓ}` (`ζ` a primitive `ℓ`-th root of unity) are distinct, so `K(z) = K(ϑ, t^{1/ℓ})`
  has degree `pℓ` and contains an element of value `1/ℓ ∉ Γ_K`: `K(z)/K` is not immediate. With
  `z = ϑ + c` for `c ∈ V` instead, again `y ∼_K z`, and the hypothesis holds: `K(z) = K(ϑ)` is
  unibranched of degree `p` and immediate.

**Checks for §5.2.**
- The orientation of the convex-subgroup form: for the perfect hull of `k(t)` and
  `ϑᵖ − ϑ = 1/t` (§5.6, Checks), `v(ϑ − K)` is the set of negative elements of `ℤ[1/p]`, the
  elements below `H = 0`; the set of elements above `H`, the positive ones, contains no value
  `v(ϑ − c)`, since `v(ϑ − c) < 0` for every `c ∈ K` (§5.1).

### 5.7 The differential criterion

Let `E = (L, W)/(K, V)` be a Galois defect extension of degree `p`, with `ζ_p ∈ K` if `char K = 0`, and
let `I_E` be the ideal of `W` generated by the elements with value in `Σ_E`. Prove that
`Ω_{W/V} ≅ I_E/I_Eᵖ` as `W`-modules, and that the following are equivalent: `E` has independent
defect; `I_E = 𝔪_{W_H}` for a proper convex subgroup `H` with `Γ_K/H` without least positive element;
`I_Eᵖ = I_E`; `Ω_{W/V} = 0` (Cutkosky–Kuhlmann–Rzepka (CKR) Theorems 1.2, 1.4). Route: `W` is the
increasing union of monogenic `V`-subalgebras `V[b_γ]` with `b_γ = (a − c_γ)/d_γ`, related for `γ ≤ δ`
by `b_γ = (a_γ/a_δ)·b_δ + c_{γ,δ}` with `a_γ, a_γ/a_δ, c_{γ,δ} ∈ V`; this gives a presentation
`Ω_{W/V} ≅ U/U·D`, where `U` is the ideal of `W` generated by the `a_γ` and `D` the ideal generated by
the derivatives `h_γ′(b_γ)` of the minimal polynomials `h_γ` of the `b_γ` over `K` (CKR Theorem 1.1 and
§4); then `U = I_E` and `D = U^{p−1}` (CKR §§4.3–4.4).

*Needs:* §§5.1, 5.6; Mathlib `KaehlerDifferential`.

**Checks.**
- If `Ω_{W/V}` is killed by `𝔪_W` then it is `0` (CKR Theorem 1.4, last assertion): a criterion "`Ω`
  is a `κ_L`-vector space" cannot separate the two types.
- In height one, independent defect means `I_E = 𝔪_W`, which satisfies `𝔪_Wᵖ = 𝔪_W` because `Γ_K` has
  no least positive element.

### Examples

The perfect hull of `k(t)` with `ϑᵖ − ϑ = 1/t`: independent defect, distance `0⁻` (§§5.2, 5.6).
K10a Examples 4.17–4.20: both types and distances `H⁻` with `H ≠ 0` (§5.2).

### Dependencies

Layers 1–4; AxKochenErshov §§2.3, 3.5; LocalFieldsRamificationPartII §§1.3–1.4, 5.1; Tau Ceti
`TauCeti.ArtinSchreier`; Mathlib Kummer theory, `KaehlerDifferential` and
`Algebra.IsTranscendentalSeparable`. A Check of §5.4 uses §8.2 and LocalFieldsRamificationPartII
§2.8.

## Layer 6: tame fields and the defect

### 6.1 The dictionary with LocalFieldsRamificationPartII

In the defect literature a finite extension of a henselian field is *tame* when `p ∤ e`, the
residue extension is separable and the extension is defectless; an algebraic extension is tame
when its finite subextensions are; it is *purely wild* when `Γ_L/Γ_K` is a `p`-group and `κ_L/κ_K`
is purely inseparable (the definition of K10a §2.1; K16 §2.3 defines a purely wild extension as one
linearly disjoint from every tame extension and proves the two notions equal for `p > 1` in K16
Lemma 2.19, and for `p = 1` both admit only `L = K`); a *tame field* (*separably tame field*) is a
henselian field whose algebraic (separable-algebraic) closure is a tame extension (K10a §2.1; K16
§2.3, Lemma 2.17; KR23 §1; Kuhlmann 2019 (K19) §1.1). The tame field is written
`IsTameValuedField V`: `V` is henselian and every finite subextension `E` of `Kᵃ` has, at its
prolongation `W`, `p ∤ e(W/V)`, separable residue extension and `[E : K] = e(W/V)·f(W/V)` (K16 §1,
conditions (TE1)–(TE3)). Prove, for the fixed prolongation:

- over a henselian `K` these tame and purely wild extensions are those of
  LocalFieldsRamificationPartII §§2.4 and 2.6, and the literature's absolute ramification field is
  `Kᵗ`;
- for henselian `V`, `K` is a tame (separably tame) field exactly when `IsTameField V`
  (`IsSeparablyTameField V`), exactly when `Kᵃ = Kᵗ` (`Kˢ = Kᵗ`);
- for arbitrary `V`, `IsTameField V` holds exactly when `Kʰ` is a tame field, and
  `IsSeparablyTameField V` exactly when `Kʰ` is a separably tame field.

Route: LocalFieldsRamificationPartII §2.4 (the degree formula and its converse for finite tame
extensions of henselian fields), §2.6 (pure wildness over henselian fields), §2.7 (`Kᵃ = Kᵗ` and
`Kˢ = Kᵗ`), and `(Kʰ)ᵗ = Kᵗ` (§2.8 there).

*Needs:* §1.1; LocalFieldsRamificationPartII §§2.4, 2.6, 2.7, 2.8.

**Checks.**
- The trivially valued `𝔽_p(t)` is henselian and separably tame but not tame (LocalFieldsRamificationPartII
  §2.7, Checks): the literature's tame fields are perfect.
- `ℚ` with the `p`-adic valuation satisfies `IsTameField` exactly when `ℚʰ` is a tame field; it is
  not, since `ℚʰ(p^{1/p})` is a wild extension.

### 6.2 Maximal purely wild extensions

Let `K` be henselian with `p > 1` and `P ⊆ Kᵃ` a maximal purely wild extension, `P_s ⊆ Kˢ` a maximal
separable purely wild extension. Prove that `Γ_P = Γ_{P_s}` is the `p`-divisible hull of `Γ_K`, that
`κ_P` is the perfect hull of `κ_K`, and that `κ_{P_s} = κ_P` if `V` is nontrivial (K16 Theorem 2.18,
after Pank). Route: `Kᵃ = P·Kᵗ` and `Kˢ = P_s·Kᵗ` (LocalFieldsRamificationPartII §3.5); `Kᵃ/P` is tame,
so `Γ̃_K/Γ_P` is prime-to-`p` torsion while `Γ_P/Γ_K` is `p`-primary, which makes `Γ_P` `p`-divisible;
`κ_{Kᵃ}/κ_P` is separable and `κ_{Kᵃ}` algebraically closed, so `κ_P` is perfect; the separable case
for nontrivial `V` uses `p`-th roots of residues realized by separable purely wild extensions.

*Needs:* §1.3, §6.1; LocalFieldsRamificationPartII §§2.4, 2.6, 3.2, 3.5.

**Checks.**
- For the trivially valued `𝔽_p(t)`, `P_s = K` (a separable extension with purely inseparable
  residue extension is trivial when residue field and field coincide) while `κ_P = 𝔽_p(t)^{perf}`: the
  nontriviality hypothesis of the separable statement is needed.
- For `ℚ_p`, `Γ_P = ℤ[1/p]` and `κ_P = 𝔽_p`.

### 6.3 Kuhlmann's characterization of tame fields

Prove: a tame field is henselian, defectless and perfect, and every algebraic extension of a tame
field is a tame and defectless field (K16 Lemma 3.1; RS Proposition 2.5). For henselian `K` the
following are equivalent (`isTameValuedField_iff` for the first and the last): `K` is a tame
field; `Kᵗ` is algebraically closed; every purely wild extension of `K` is trivial; `K` is algebraically maximal and closed under purely wild extensions by
`p`-th roots; `K` is algebraically maximal, `Γ_K` is `p`-divisible and `κ_K` is perfect (K16 Theorem
3.2). In equal characteristic, `K` is a tame field exactly when it is algebraically maximal and
perfect, and for perfect fields of equal characteristic "algebraically maximal" and "henselian and
defectless" are equivalent (K16 Corollary 3.4). For nontrivially valued henselian `K` of
characteristic `p`, `K` is a separably tame field exactly when `Kᵗ = Kˢ`, exactly when every
separable purely wild extension is trivial, exactly when `K` is separable-algebraically maximal and
closed under purely wild Artin–Schreier extensions, exactly when `K` is separable-algebraically
maximal, `Γ_K` is `p`-divisible and `κ_K` is perfect (K16 Theorem 3.10, whose first equivalence is
K16 Lemma 2.17(a), stated for henselian fields). The last equivalence holds for every nontrivially
valued `K`, henselian or not and of any characteristic (Knaf–Kuhlmann 2009 (KK09) Proposition
2.14), since a separable-algebraically maximal field is henselian (§2.4). Route for the last condition:
by §6.2 a maximal purely wild `P` then has `Γ_P = Γ_K` and `κ_P = κ_K`, so `P/K` is immediate and
trivial, and `Kᵃ = P·Kᵗ = Kᵗ`; conversely a tame field is defectless (§2.3, tame lifting) and
henselian defectless fields are algebraically maximal (§2.4).

*Needs:* §§1.4, 2.3–2.4, 5.1, 6.1–6.2; LocalFieldsRamificationPartII §§2.7, 3.5.

**Checks.**
- `ℂ_p` (algebraically closed) is a tame field; `ℚ_p` is algebraically maximal (complete, discrete)
  but `Γ = ℤ` is not `p`-divisible, so it is not tame.
- The perfect hull of `𝔽_p(t)ʰ` (`t`-adic) is perfect with `p`-divisible value group and perfect
  residue field but not algebraically maximal (§2.4, Checks), so it is not tame: algebraic
  maximality cannot be dropped.
- The nontriviality hypothesis of the separable characterization is needed: the trivially valued
  `𝔽_p(t)` is separably tame (LocalFieldsRamificationPartII §2.7, Checks) and
  separable-algebraically maximal, but its residue field `𝔽_p(t)` is not perfect.
- The henselian hypothesis of the characterization by `Kᵗ = Kˢ` is needed. Fix prolongations `v` of
  the `t`-adic and `w` of the `(t − 1)`-adic valuation of `𝔽_p(t)` to `𝔽_p(t)ˢ`, with decomposition
  groups `D_v` and `D_w`, and let `K` be the fixed field of `D_w` (the henselization for `w`), valued
  by `v`. The fixed field of `D_v ∩ D_w` is henselian for the restrictions of `v` and `w`, which are
  independent, hence separably closed (F. K. Schmidt's theorem); it is the henselization of `(K, v)`,
  so that `Kʰ = Kˢ` and `Kᵗ = Kˢ`, and `IsSeparablyTameField` holds for `v` (§6.1). But `K` is not
  henselian for `v` (it would then be separably closed, while its residue field for `w` is `𝔽_p`),
  so it is not a separably tame field; `Kˢ/K` is immediate, so `K` is not separable-algebraically
  maximal either, as KK09 Proposition 2.14 requires.

### 6.4 Relative algebraic closure in tame fields

Prove: if `(L, W)` is a tame field, `K ⊆ L` is relatively algebraically closed and `κ_L/κ_K` is
algebraic, then `K` with the restricted valuation is a tame field, `Γ_L/Γ_K` is torsion-free and
`κ_K = κ_L` (K16 Lemma 3.7). If `(L, W)` is a separably tame field, `K ⊆ L` is relatively
separable-algebraically closed and `κ_L/κ_K` is algebraic, then `K` with the restricted valuation `V`
is a separably tame field, `Γ_K` is pure in `Γ_L` and `κ_L/κ_K` is purely inseparable; if moreover
`V` is nontrivial, then `κ_K = κ_L` (KK09 Proposition 2.16, which states the equality without this
hypothesis, although its proof takes the perfectness of `κ_K` from KK09 Proposition 2.14, where it is
assumed). Route for the residue fields: `κ_K` is separable-algebraically closed in `κ_L` by Hensel's
lemma in the henselian `L`, so the algebraic extension `κ_L/κ_K` is purely inseparable; for
nontrivial `V`, `κ_K` is perfect by §6.3, so `κ_L = κ_K`.

- **Linear disjointness.** Let `F/K` be a field extension in which `K` is relatively
  separable-algebraically closed, and `b` separable algebraic over `K` in a common extension field.
  Then `F` and `K(b)` are linearly disjoint over `K`; consequently `F` is linearly disjoint over `K`
  from every separable-algebraic extension of `K` (K19c Lemma 2.1(1), (2)). Route: the coefficients of
  the minimal polynomial of `b` over `F` are symmetric functions of conjugates of `b` over `K`, hence
  separable algebraic over `K` and so in `K`. The separability of `b` is needed: `K = 𝔽_p(t)` is
  relatively separable-algebraically closed in `F = 𝔽_p(t^{1/p})`, and `b = t^{1/p}` has
  `[F(b) : F] = 1 < p = [K(b) : K]`.
- **Fields of definition of finite height.** Let `(K, V)` be a tame (respectively separably tame)
  field and `F/K` a valued function field with transcendence basis `T`. There are a subfield
  `K₀ ⊆ K` of finite height that is a tame (respectively separably tame) field, with `κ_{K₀} = κ_K`
  and `Γ_K/Γ_{K₀}` torsion-free, and a function field `F₀ ⊆ F` over `K₀` with transcendence basis
  `T`, `F = K·F₀` and `[F₀ : K₀(T)] = [F : K(T)]` (K16 Corollary 3.8). In the separably tame case,
  if `F/K` is separable then `F₀/K₀` can be taken separable, and if `Γ_K` is cofinal in `Γ_F` then
  `Γ_{K₀}` can be taken cofinal in `Γ_{F₀}` (K16 Corollary 3.16). Route: choose `K₁ ⊆ K` finitely
  generated over the prime field such that generators `a₁, …, a_n` of `F/K(T)` satisfy
  `[K₁(T)(a₁, …, a_n) : K₁(T)] = [F : K(T)]`, containing an element of nonzero value when `V` is
  nontrivial; adjoin elements `y_j ∈ V` whose residues form a transcendence basis of `κ_K` over
  `κ_{K₁}`, let `K₀` be the relative algebraic closure of `K₁(y_j : j)` in `K` and
  `F₀ = K₀(T)(a₁, …, a_n)`. The Abhyankar inequality for finitely many `y_j`
  (LocalFieldsRamificationPartII §5.3) makes `Γ_{K₀}/Γ_{K₁}` torsion, so `K₀` has the finite height
  of `K₁` (§5.3 there); `κ_K/κ_{K₀}` is algebraic, and the first paragraph of this section (its
  separable form for separably tame `K`; `K₀ = K` when `V` is trivial) gives the rest. The
  additional choices of the separable case enlarge `K₁` (K16, proof of Corollary 3.16).

*Needs:* §§6.1, 6.3; the linear disjointness bullet above; for `K` relatively algebraically closed in
`F` and every algebraic `b`, Tau Ceti
`TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn`
(`[F(b) : F] = [K(b) : K]`) and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`; for the
last bullet, LocalFieldsRamificationPartII §5.3 (the Abhyankar inequality and finite height).

**Checks.**
- `L = ℂ_p`, `K = ℚ_p`: `ℚ_p` is not relatively algebraically closed in `ℂ_p`, and is not tame; the
  hypothesis matters.
- The nontriviality hypothesis of the equality `κ_K = κ_L` in the separable form is needed. For the
  trivially valued `K = 𝔽_p(t) ⊆ L = 𝔽_p(t^{1/p})`, `L` is a separably tame field (§6.1, Checks),
  `L/K` is purely inseparable, so `K` is relatively separable-algebraically closed in `L`, and
  `κ_L/κ_K = L/K` is algebraic; `K` is separably tame and `Γ_K = 0` is pure, but
  `κ_K = 𝔽_p(t) ≠ 𝔽_p(t^{1/p}) = κ_L`, a purely inseparable extension of degree `p`. A nontrivial
  valuation on `L` alone does not suffice: `𝔽_p(t)`, trivially valued, inside the Hahn field
  `𝔽_p(t)^{perf}((x^ℚ))` (maximal and perfect, hence a tame field by §6.3) is relatively
  separable-algebraically closed, since every finite extension of `𝔽_p(t)` inside it is trivially
  valued and embeds over `𝔽_p(t)` into the residue field `𝔽_p(t)^{perf}`, while `κ_L/κ_K` is purely
  inseparable of infinite degree.
- The lifts `y_j` are needed in the last bullet. Let `k` be algebraically closed of infinite
  transcendence degree over `𝔽_p` and `K = k((x^ℚ))` the Hahn field (maximal, value group `ℚ`,
  residue field `k`, hence a tame field by §6.3). With `(y_j)` a transcendence basis of `k` over
  `𝔽_p`, the relative algebraic closure of `𝔽_p(x, y_j : j)` in `K` contains `k` and every
  `x^{1/n}`, so it has value group `ℚ`, residue field `k` and height one. A subfield of finite
  transcendence degree over `𝔽_p` has a residue field of finite transcendence degree over `𝔽_p`,
  over which `k` is transcendental, so the first paragraph does not apply to it.

### 6.5 Roughly tame fields

For a henselian `(K, V)` define the *core field*: `(K, V)` itself if `char K = p > 1`; the residue
field of the coarsening `V[1/p]` (AxKochenErshov §5.6; PadicallyClosedFields §0.2 for the name) with
the induced valuation if `char K = 0` and `p > 1`; `κ_K` with the trivial valuation if `p = 1`. Let
`(Γ_K)_{vp}` be the smallest convex subgroup of `Γ_K` containing `v(p)` in mixed characteristic and
`Γ_K` otherwise. `K` is *roughly tame* when it is henselian and its core field is a tame field (RS §4;
KR23 Remark 1.11). Prove:

- A henselian `K` is a defectless field exactly when its core field is; every algebraic extension of
  `K` is a defectless field exactly when the same holds for the core field (RS Proposition 4.2).
- A henselian `K` is roughly tame exactly when `(Γ_K)_{vp}` is `p`-divisible, `κ_K` is perfect and `K`
  is defectless (RS Proposition 4.5); every tame field is roughly tame, and the two notions agree in
  equal characteristic and whenever `(Γ_K)_{vp} = Γ_K`, in particular in height one (RS Lemma 4.3,
  Corollary 4.6).
- **Theorem.** A nontrivially valued henselian `K` is roughly tame exactly when every algebraic
  extension of `K` is a defectless field (RS Theorem 4.14); a nontrivially valued `K` has all its
  algebraic extensions defectless at every prolongation exactly when `Kʰ` is roughly tame (RS
  Theorem 1.2); in particular a nontrivially valued henselian field of equal characteristic, or of
  mixed characteristic and height one, is tame exactly when every algebraic extension of it is a
  defectless field (RS Theorem 1.1).

The nontriviality hypothesis is the one of RS Theorem 1.1, on which the proofs of RS Theorems 1.2
and 4.14 rest. Route for the equal-characteristic direction "not tame ⇒ some algebraic extension is
not defectless": if `Γ_K` is not `p`-divisible or `κ_K` not perfect, the perfect hull `L` of `Kᵗ` has
divisible value group and algebraically closed residue field (§1.3) but is not separably closed, so
every nontrivial finite extension of `L` is a defect extension.

*Needs:* §§1.3–1.5, 2.3, 5.1, 6.1–6.3; AxKochenErshov §5.6; PadicallyClosedFields §0.2;
LocalFieldsRamificationPartII §5.1.

**Checks.**
- The hypothesis "nontrivially valued" is necessary: a trivially valued imperfect field of
  characteristic `p` has only defectless algebraic extensions (§2.3) but is not roughly tame, its
  core field being itself with imperfect residue field (RS Proposition 4.5).
- RS Example 4.1: the henselization `F` of `K(x)` for the `x`-adic valuation over a tame field `K` of
  mixed characteristic, with the composite valuation of value group `ℤ ×ₗ Γ_K`, is roughly tame,
  not tame (its value group is not `p`-divisible), and all its algebraic extensions are defectless.

### 6.6 Separably tame hulls

A *separably tame hull* of `(K, V)` is an extension `(K′, V′)` which is a separably tame field, with
`K′/K` separable algebraic, `Γ_{K′}/Γ_K` a `p`-group and `κ_{K′}/κ_K` purely inseparable (KK09 §1,
§2.3). Prove that every valued field has one: for `p = 1` the henselization (KK09 Lemma 2.8,
Corollary 2.15); for trivial `V` the field `K` itself (LocalFieldsRamificationPartII §2.7, Checks);
for `p > 1` and nontrivial `V`, any maximal immediate separable-algebraic extension of a maximal
separable purely wild extension of `Kʰ` (§6.2; KK09 Corollary 2.15). Prove that for nontrivial `V`,
`Γ_{K′}` is the `p`-divisible hull of `Γ_K` and `κ_{K′}` is the perfect hull of `κ_K` (KK09
Proposition 2.14 with §6.2). Uniqueness up to isomorphism is not claimed.

*Needs:* §§2.4, 6.1–6.3; LocalFieldsRamificationPartII §§1.3, 2.7, 3.5.

**Checks.**
- For the trivially valued `𝔽_p(t)` the hull is `𝔽_p(t)` itself, with imperfect residue field: the
  description of `κ_{K′}` needs nontrivial `V`.
- For `ℚ` with the `p`-adic valuation a hull has value group `ℤ[1/p]` and residue field `𝔽_p`.

### Examples

`ℂ_p` tame, `ℚ_p` not (§6.3); RS Example 4.1, roughly tame but not tame (§6.5); separably tame hulls
of `ℚ` at `p` and of trivially valued fields (§6.6).

### Dependencies

Layers 1–2 and 5 (§5.1); LocalFieldsRamificationPartII §§1.3, 2.4, 2.6–2.8, 3.2, 3.5, 5.1, 5.3;
AxKochenErshov §5.6; PadicallyClosedFields §0.2; Tau Ceti
`TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn`,
`TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`.

## Layer 7: independent defect fields and deeply ramified fields

Here `p > 1`.

### 7.1 Independent defect fields

Put `K′ = K(ζ_p)` if `char K = 0` and `K′ = K` if `char K = p`. `(K, V)` is an *independent defect
field* when, for one prolongation of `V` to `K′` (equivalently every one, the prolongations being
conjugate), every Galois defect extension of `K′` of degree `p` has independent defect (KR23 §1).
Prove: in characteristic `p`, `K` is an independent defect field exactly when every immediate purely
inseparable extension of `K` lies in `K̂` (KR23 Proposition 1.14(2); §5.3); if a subextension `N` of
`Kᵗ/K` is an independent defect field, so is `K`, in particular if `Kᵗ` is (KR23 Propositions 1.14(1),
3.8).

*Needs:* §§3.5, 5.3, 5.6; RigidAnalyticGeometry §8.2 (conjugacy of prolongations).

**Checks.**
- A perfect field of characteristic `p` is an independent defect field (it has no purely inseparable
  extension); the perfect hull of `k(t)` of §5.6 is one, with a defect extension of independent
  defect.
- The criterion concerns the completion, not the defect: `𝔽_p(t, s)/𝔽_p(t, sᵖ)` (Conventions) is an
  immediate purely inseparable extension, but `s ∈ 𝔽_p((t))`, the completion of `𝔽_p(t, sᵖ)`, so it is
  no witness against independence. A field with an immediate purely inseparable extension outside
  its completion (K11 Example 3.14) is not an independent defect field (K11 Example 3.17 turns that
  extension into a dependent Artin–Schreier defect extension, §5.3).

### 7.2 First homology of the cotangent complex of valuation rings

For an extension of valued fields `(E, W)/(K, V)`, write `H₁(W/V)` for Mathlib's
`Algebra.H1Cotangent V W`, the first homology of the cotangent complex. Prove that if `E/K` is
separable algebraic then `H₁(W/V) = 0` (Gabber–Ramero (GR03) Theorem 6.3.28(ii)); consequently, for
`V ⊆ W ⊆ U` with `U/W` separable algebraic, the base change map `U ⊗_W Ω_{W/V} → Ω_{U/V}` is injective
(Mathlib's Jacobi–Zariski sequence, `Algebra.H1Cotangent.exact_δ_mapBaseChange`). Route (GR03, proof
of Theorem 6.3.28): for any algebraic extension, `H₁(W/V)` is torsion-free and higher homology
vanishes (GR03 Theorem 6.3.28(i)), by reduction to finite extensions of fields of finite
transcendence degree over the prime field, which have finite height (LocalFieldsRamificationPartII
§5.3), induction on the height through composite valuations (§5.1 there), and the height-one case.
The induction passes through inseparable extensions even when `E/K` is separable (the residue
extension of the coarse valuation of a separable extension can be `𝔽_p(s^{1/p})/𝔽_p(s)`), so the
height-one case is needed for both kinds of step: a finite separable extension, where the integral
closure is almost finitely generated projective and the higher homology vanishes (GR03 Proposition
6.3.6, Theorem 6.3.20), and a purely inseparable extension of degree `p`, treated over `Kᵗ` (GR03
Proposition 6.3.11). A discrete height-one constituent uses the classical setup `m = V` (GR03
6.1.15; PerfectoidSpaces §P0.1), where the integral closure in a finite separable extension is
finite and free (Mathlib `IsIntegralClosure.finite` over the principal ideal domain `V`); a
nondiscrete one uses the setup `(V, 𝔪_V)` of PerfectoidSpaces §P0.3. Then
`H₁(W/V) ⊗ K = H₁(E/K) = 0` for separable `E/K`.

*Needs:* LocalFieldsRamificationPartII §§1.1, 5.1–5.3; PerfectoidSpaces §§P0.1, P0.3, P0.10–P0.12,
P0.19–P0.20 (almost mathematics over a valuation ring and the cotangent complex); DerivedModuleAlgebra
§0.4 (the cotangent complex, through PerfectoidSpaces §P0.19); Mathlib `Algebra.H1Cotangent`,
`Algebra.H1Cotangent.exact_δ_mapBaseChange`, `KaehlerDifferential`, `IsIntegralClosure.finite`.

**Checks.**
- Trivial valuations: `V = K`, `W = E` separable algebraic, `H₁(E/K) = 0` (étale colimit).
- Separability is needed: for `E = 𝔽_p(t^{1/p})` over `K = 𝔽_p(t)` with trivial valuations,
  `H₁(E/K)` is the kernel of `(Xᵖ − t)/(Xᵖ − t)² → E·dX`, `f ↦ f′ dX = 0`, which is nonzero.

### 7.3 Deeply ramified fields

Define `(K, V)` to be *deeply ramified* (`IsDeeplyRamified V`) when `Ω_{Vˢ/V} = 0` for the
valuation ring `Vˢ` of `Kˢ` of a prolongation of `V`; this does not depend on the prolongation
(GR03 Definition 6.6.1). Prove: a
separable algebraic extension of a deeply ramified field is deeply ramified (`Ω_{Vˢ/W}` is a
quotient of `Ω_{Vˢ/V}`); if `K` is deeply ramified then `Ω_{W/V} = 0` for every finite separable
extension `(L, W)` (§7.2 and faithful flatness of `Vˢ` over `W`); and **over a deeply ramified
field, a Galois defect extension of prime degree always has independent defect** (`hasIndependentDefect_of_isDeeplyRamified`:
for `L ⊆ Kᵃ` Galois of prime degree over `K`, unibranched and immediate, and every `σ ≠ 1`; CKR
Theorem 1.3, derived there from KR23 Theorem 1.10(1)). Route: for `E = L/K` Galois of degree `p` with defect, `K′ = K(ζ_p) ⊆ Kᵗ`
(§1.3) is deeply ramified, `E′ = L·K′/K′` is a Galois defect extension of degree `p` with
`dist E′ = dist E` and the same type (§5.6), `Ω_{W′/V′} = 0` for it, and §5.7 gives independent
defect of `E′`, hence of `E`. These are the only statements about deeply ramified fields in this
roadmap.

*Needs:* §§1.3, 5.6–5.7, 7.2; Mathlib `KaehlerDifferential`, `Module.FaithfullyFlat`.

**Checks.**
- A trivially valued field is deeply ramified (`Ω_{Kˢ/K} = 0`), whatever its characteristic; a
  definition by surjectivity of Frobenius on `V̂/pV̂` would wrongly exclude imperfect trivially valued
  fields of characteristic `p`, which is why KR23 Theorem 1.2 assumes a nontrivial valuation.
- The condition `k° = p·k° + (k°)ᵖ` used under the name "deeply ramified" in
  AdicCoefficientsAndComparisonsPartII §5.2a holds for `ℤ_p` (`a ≡ aᵖ mod p`), whereas `ℚ_p` is not
  deeply ramified here: its value group is discrete (GR03 Proposition 6.6.2 in height one). The two
  conditions are different and are not compared.

### Examples

The perfect hull of `k(t)`: an independent defect field and deeply ramified (§§7.1, 7.3). `ℚ_p`: not
deeply ramified (§7.3).

### Dependencies

Layers 1, 3 and 5; LocalFieldsRamificationPartII §§1.1, 5.1–5.3; PerfectoidSpaces §§P0.1, P0.3,
P0.10–P0.12, P0.19–P0.20; DerivedModuleAlgebra §0.4; RigidAnalyticGeometry §8.2; Mathlib
`Algebra.H1Cotangent`, `KaehlerDifferential`.

## Layer 8: valued function fields without transcendence defect

### 8.1 Transcendence defect and standard valuation transcendence bases

An extension `(F, W)/(K, V)` of finite transcendence degree is *without transcendence defect*
(`IsWithoutTranscendenceDefect K W`) when `trdeg(F/K) = rr(Γ_F/Γ_K) + trdeg(κ_F/κ_K)`, the
equality case of the Abhyankar inequality of LocalFieldsRamificationPartII §5.3 (`rr` the rational
rank, the rank over `ℤ` of `Γ_F/Γ_K`, which is `dim_ℚ (ℚ ⊗ Γ_F/Γ_K)`). A *standard valuation transcendence
basis* is a transcendence basis `T = {x₁, …, x_ρ, y₁, …, y_τ}` whose `v(xᵢ)` are rationally independent
modulo `Γ_K` and whose `yⱼ` have value `0` and residues algebraically independent over `κ_K` (K10b §1.2,
§2.1). Prove (K10b Lemma 2.5, Corollary 2.6, Lemma 2.8; KN §1):

- For such `xᵢ, yⱼ` the value of a polynomial over `K` in them is the least value of its monomials, so
  `Γ_{K(T)} = Γ_K ⊕ ⊕ᵢ ℤ·v(xᵢ)` and `κ_{K(T)} = κ_K(ȳ₁, …, ȳ_τ)` (K10b Lemma 2.5; algebraic independence
  is LocalFieldsRamificationPartII §5.3's `algebraicIndependent_of_valuation_independent`).
- If `F/K` is a valued function field without transcendence defect, every family of `rr(Γ_F/Γ_K)`
  such `xᵢ` and `trdeg(κ_F/κ_K)` such `yⱼ` is a standard valuation transcendence basis, and
  `Γ_F/Γ_K` and `κ_F/κ_K` are finitely generated (K10b Corollary 2.6).
- If `V = V′ ∘ V̄` is a composite, `F/K` without transcendence defect implies the same for the coarse
  and for the residual extension (K10b Lemma 2.8).

*Needs:* §1.1; LocalFieldsRamificationPartII §§5.1, 5.3; Mathlib `Algebra.trdeg`,
`AlgebraicIndependent`.

**Checks.**
- `𝔽_p(t, s)/𝔽_p` with `s` as in the Conventions: transcendence degree `2`, rational rank `1`, residue
  transcendence degree `0`: not without transcendence defect.
- The Gauss valuation of ClassicalAdicEtaleCohomology §5.3 on `K(x)`: `T = {x}` with `v(x) = 0`, `x̄`
  transcendental, `τ = 1`.

### 8.2 The generalized stability theorem

Prove: if `(F, W)/(K, V)` is a valued function field without transcendence defect and `K` is a
defectless field, then `F` is a defectless field (`isDefectlessField_of_isWithoutTranscendenceDefect`);
the same holds for inseparably defectless
(`isInseparablyDefectlessField_of_isWithoutTranscendenceDefect`); and for separably defectless if
`Γ_K` is cofinal in `Γ_F` (`isSeparablyDefectlessField_of_isWithoutTranscendenceDefect`) (K10b
Theorem 1.1; KK05 Theorem 3.1). Further, for
a finite extension `E/F` and a prolongation fixed on an algebraic closure of `F`, there is a finite
`L₀/K` such that `L·F` is defectless in `L·E` for every algebraic `L ⊇ L₀`, and `L₀/K` can be chosen
purely wild when `K` is henselian (K10b Corollary 1.2). Route (K10b §§3–5): the inseparable case
(K10b Proposition 3.1); by §2.2 pass to henselizations, by §§1.5 and 8.1 reduce through composite
valuations to height one and transcendence degree one over an algebraically closed base (K10b Lemmas
5.1–5.5); there show that every Galois extension of degree `p` of the henselized function field is
defectless, by normal forms of Artin–Schreier and Kummer generators in the value-transcendental and
the residue-transcendental case (K10b §4, Propositions 4.5, 4.6, 4.12, 4.13), with §5.1.

Instances: a rational function field `K(x₁, …, x_n)` with a valuation for which the `xᵢ` form a
standard valuation transcendence basis, in particular the Gauss valuation of
ClassicalAdicEtaleCohomology §5.3, is defectless if `K` is; every valued function field of
transcendence degree one over a trivially valued field is defectless (K11 §3, after Remark 3.2).

*Needs:* §§1.1–1.6, 2.1–2.5, 3.2–3.3, 5.1, 8.1; LocalFieldsRamificationPartII §§1.3, 2.3, 5.1;
ClassicalAdicEtaleCohomology §5.3.

**Checks.**
- The hypothesis "without transcendence defect" cannot be dropped: `𝔽_p(t, sᵖ)` (Conventions) is a
  valued function field over the defectless trivially valued `𝔽_p` with transcendence degree `2`,
  rational rank `1` and residue transcendence degree `0`, and it is not defectless (§1.1).

### 8.3 The defect of a subhenselian function field

Call `F/K` *subhenselian* when `Fʰ` is the henselization of a valued function field over `K`. Prove
that for a subhenselian function field without transcendence defect, with all prolongations inside
one algebraically closed valued extension, the defect `d(F/K)`, the supremum of `d(F/K(T))` over
transcendence bases `T`, is finite and equals `d(F/K(T))` for every standard valuation
transcendence basis `T`; and that there is a finite `K′/K` such that for every algebraic `L ⊇ K′` and
every standard `T`, `L·F/L(T)` is defectless, and for every such `L` with `L/K` h-finite (in
particular finite) `d(F/K) = d(L/K)/d(L·F/F)`, the largest value of `d(N/K)/d(N·F/F)` over finite
`N/K` (KN Theorem 1.5, proved in KN §2.5; the formula is derived there for h-finite `L`, as in KN
Lemma 2.22(2), and both defects are then defined, `(L·F)ʰ = Lʰ·Fʰ` being finite over `Fʰ`). Route:
KN Lemma 2.16, whose input KN Lemma 2.15 (every element of `Lʰ` lies in `K(d₁, …, d_n)ʰ` for finitely
many `dᵢ ∈ L`) follows from the description of the henselization of a
directed union as the directed union of the henselizations (Tau Ceti
`TauCeti.Henselization.directLimitEquiv`, as in LocalFieldsRamificationPartII §2.5); then §8.2.

*Needs:* §§1.1–1.2, 8.1–8.2; LocalFieldsRamificationPartII §§1.3, 2.5; Tau Ceti
`TauCeti.Henselization.directLimitEquiv`.

**Checks.**
- For `F = K(T)` with `T` standard, `d(F/K) = d(K(T)/K(T)) = 1`, and `L·F/L(T)` is defectless already
  with `K′ = K`, since `L·F = L(T)`. For finite `L/K`, `d(L·F/F) = d(L(T)/K(T)) = d(L/K)` (KN Lemma
  2.21), so the quotient is `1`, while a product `d(L/K)·d(L·F/F)` in place of the quotient would be
  `d(L/K)² > 1` for every finite defect extension `L/K`.
- The formula needs `L/K` h-finite: for `K = ℚ_p` and `L = Kᵃ ⊇ K′`, `[Lʰ : Kʰ]` is infinite and
  `d(L/K)` is not defined, so only the defectlessness of `L·F/L(T)` is asserted; with the junk value
  `0` for the degree of an infinite extension, the formula would give `d(F/K) = 0`, although
  `d(F/K) ≥ 1`.

### 8.4 Inertial generation

Prove: if `K` is a defectless field and `(F, W)/(K, V)` a valued function field without transcendence
defect with `κ_F/κ_K` separable and `Γ_F/Γ_K` torsion-free, with `ρ = rr(Γ_F/Γ_K)` and
`τ = trdeg(κ_F/κ_K)`, there is a standard valuation transcendence basis
`T = {x₁, …, x_ρ, y₁, …, y_τ}` with `Γ_F = Γ_K ⊕ ℤv(x₁) ⊕ … ⊕ ℤv(x_ρ)` and `ȳ₁, …, ȳ_τ` a separating
transcendence basis of `κ_F/κ_K`, and for every such `T` and every prolongation to an algebraic
closure of `F`, `Fʰ/K(T)ʰ` is unramified, that is, `F ⊆ K(T)ᵘ` (K10b Theorem 1.3; KK05 Theorem 3.4,
"inertially generated"). In `exists_isEliminatingBasis_and_forall_mem_inertiaField` such a `T` is
`IsEliminatingBasis K W x y`, with the `yⱼ` taken in the valuation ring of `W`, and `K(T)ᵘ` is
`inertiaField K(T) U` for the prolongation `U` of `W` to `Fᵃ`. For an arbitrary valued function field `F/K` without transcendence defect
and a prolongation fixed on an algebraic closure of `F`, there are a finite `L₀/K` and a standard
valuation transcendence basis `T` of `L₀·F/L₀` such that `(L·F)ʰ/L(T)ʰ` is unramified for every
algebraic `L ⊇ L₀` (K10b Corollary 1.4). Route: choose `T` by §8.1; `Fʰ/K(T)ʰ` is defectless (§8.2)
with trivial value-group index and separable residue extension of degree `[Fʰ : K(T)ʰ]`, hence
unramified (LocalFieldsRamificationPartII §2.3).

*Needs:* §§2.2, 8.1–8.3; LocalFieldsRamificationPartII §§2.1, 2.3; Mathlib
`Algebra.IsTranscendentalSeparable`, `Algebra.IsSeparablyGenerated`.

**Checks.**
- The torsion-free hypothesis is needed: for `K = ℚ(t)` with the `t`-adic valuation (defectless,
  residue characteristic `0`) and `F = K(t^{1/2})`, `ρ = τ = 0`, `T = ∅`, and `Fʰ/Kʰ` has `e = 2`, so
  it is not unramified; here `Γ_F/Γ_K = ℤ/2`.
- The separability hypothesis is needed: over the trivially valued `K = 𝔽_p(t)`, let
  `F = K(t^{1/p}, y)` with the valuation trivial on `K(t^{1/p})` and Gauss in `y`. Then
  `κ_F = K(t^{1/p}, ȳ)` is inseparable over `κ_K = K`; for every transcendence basis `{y′}` of `F/K`,
  `t^{1/p} ∉ K(y′)` because `K` is algebraically closed in `K(y′)`, so `F/K(y′)` is inseparable and
  `F ⊄ K(y′)ᵘ`.

### 8.5 Valuation p-bases of function fields

Let `k` be a field, `F ⊇ k` a field of finite transcendence degree over `k`, and `W` a valuation
subring of `F` containing `k`, so that the valuation is trivial on `k`, its value group is `Γ_F` and
its residue field `κ_F ⊇ k`. Prove:

- (a) `F/k` is without transcendence defect (§8.1) exactly when `trdeg_k gr_v F = trdeg_k F`, for the
  graded ring `gr_v F` of LocalFieldsRamificationPartII §5.7.
- (b) If `F/k` is a function field (finitely generated) and `k` is perfect of characteristic `p`, then
  `F/k` is without transcendence defect exactly when `F` has a valuation p-basis (§2.7), exactly when
  `F` is inseparably defectless. A valuation p-basis then has `trdeg(F/k)` members, is a separating
  transcendence basis of `F/k`, and can be chosen with all entries in any finitely generated
  `k`-subalgebra with fraction field `F`.

Route: (a) By LocalFieldsRamificationPartII §5.7(c), `trdeg_k gr_v F = rr(Γ_F) + trdeg_k κ_F`, and over
the trivially valued `k` the condition of §8.1 is `trdeg(F/k) = rr(Γ_F) + trdeg_k κ_F`. (b) If `F/k` is
without transcendence defect, §8.1 makes `Γ_F` finitely generated, hence `ℤ^ρ`, and `κ_F` finitely
generated over `k` of transcendence degree `τ`, with `ρ + τ = trdeg(F/k)`. Over the perfect `k`,
`[κ_F : κ_Fᵖ] = p^τ` and `[F : Fᵖ] = p^(ρ+τ)` (DerivedDeRhamCohomology §0.27(f)), while `(Γ_F : pΓ_F) = p^ρ`;
so `F` is inseparably defectless by §2.5. Conversely, `(Γ_F : pΓ_F) ≤ p^(rr(Γ_F))` for a torsion-free
group of finite rational rank, and `[κ_F : κ_Fᵖ] ≤ p^(trdeg_k κ_F)` (DerivedDeRhamCohomology §0.27(f)), so
inseparable defectlessness gives `p^(trdeg(F/k)) = [F : Fᵖ] ≤ p^(rr(Γ_F) + trdeg_k κ_F)`, and the
Abhyankar inequality (LocalFieldsRamificationPartII §5.3) forces equality. The equivalence with a
valuation p-basis is §2.7(c), which also places its entries in the given subalgebra; a p-basis of `F`
has `trdeg(F/k)` members and is a separating transcendence basis by DerivedDeRhamCohomology §0.27(f).

*Needs:* §§2.5, 2.7 and 8.1; LocalFieldsRamificationPartII §§5.3 and 5.7; DerivedDeRhamCohomology
§0.27.

**Checks.**
- `𝔽_p(t, s)/𝔽_p` with `s` as in the Conventions has transcendence defect and no valuation p-basis:
  `rr = 1`, residue transcendence degree `0`, transcendence degree `2`.
- `𝔽_p(t)` with the `t`-adic valuation over `𝔽_p`: no transcendence defect, valuation p-basis `t`, a
  separating transcendence basis; the Gauss valuation of `𝔽_p(x)` over `𝔽_p`, with residue field
  `𝔽_p(x̄)`, has the valuation p-basis `x`, a unit.
- Perfectness of `k` is needed in (b): over `k = 𝔽_p(u)`, with the `t`-adic valuation of `F = k(t)`,
  trivial on `k`, `F/k` has no transcendence defect, but a valuation p-basis has two members,
  `u` and `t`, while `trdeg(F/k) = 1`.

### Examples

The Gauss valuation: stability for rational function fields (§8.2). `𝔽_p(t, sᵖ)` over `𝔽_p`: a
function field with transcendence defect that is not defectless (§8.2).

### Dependencies

Layers 1–3 and 5; LocalFieldsRamificationPartII §§1.3, 2.1, 2.3, 2.5, 5.1, 5.3;
ClassicalAdicEtaleCohomology §5.3; Mathlib `Algebra.IsTranscendentalSeparable`,
`Algebra.IsSeparablyGenerated`; Tau Ceti `TauCeti.Henselization.directLimitEquiv`.
§8.5 also uses LocalFieldsRamificationPartII §5.7 and DerivedDeRhamCohomology §0.27.

## Layer 9: henselian rationality of immediate function fields

In this layer a function field `F/K` has transcendence degree at least one. A valued function field
`(F, W)/(K, V)` is *henselian rational* when it has a transcendence basis `T` with `F ⊆ K(T)ʰ`, that is
`Fʰ = K(T)ʰ`, henselizations taken for a prolongation fixed on an algebraic closure of `F` (K19 §1.1;
KK09 "henselian generated"). With `Ω = Fᵃ` and `U` that prolongation, `F ⊆ K(T)ʰ` says that `F`
lies in `henselization K(T) U` (Conventions); the prolongations of `W` to `Fᵃ` are conjugate over
`F`, so the condition does not depend on `U`.

### 9.1 Residue characteristic zero, finitely ramified fields and the completion

Prove: if `K` has residue characteristic zero, or is finitely ramified (AxKochenErshov Conventions),
every immediate function field `F/K` is henselian rational, and `F ⊆ K(T)ʰ` for every transcendence
basis `T` (K19 Theorem 2.2). Route: `Fʰ/K(T)ʰ` is finite and immediate (K19 Lemma 2.1), and `K(T)ʰ` is
defectless — by §1.4 for residue characteristic zero, and for finitely ramified fields because
`K(T)` is again finitely ramified and finitely ramified fields are defectless (§2.3). If `K` is
henselian and `F/K` is a separable subextension of `K̂/K`, then `F ⊆ K(T)ʰ` for every separating transcendence basis `T` (K19 Theorem 2.3), by §4.1
applied to the henselian `K(T)ʰ ⊆ K̂`.

*Needs:* §§1.4, 2.2–2.3, 4.1; AxKochenErshov Conventions (finitely ramified fields);
LocalFieldsRamificationPartII §§1.3, 2.8; Mathlib `Algebra.IsSeparablyGenerated`.

**Checks.**
- `F = K(x)` itself is henselian rational with `T = {x}`; for residue characteristic `0` any
  `x ∈ F` transcendental over `K` works for an immediate `F` of transcendence degree one, while an
  `x ∈ F ∖ K` algebraic over `K` (possible when `K` is not henselian) is no transcendence basis.
- The completion statement is about separating transcendence bases: for `K = 𝔽_p(t)ʰ` (`t`-adic),
  `s₁ ∈ 𝔽_p((t)) = K̂` transcendental over `K` and `F = K(s₁)`, the basis `{s₁ᵖ}` is not separating, and
  `F ⊄ K(s₁ᵖ)ʰ`, since `K(s₁ᵖ)ʰ/K(s₁ᵖ)` is separable while `s₁` is purely inseparable over `K(s₁ᵖ)`;
  the separating basis `{s₁}` works.

### 9.2 The height-one case

Prove: if `K` has height one and `K(x)/K` is immediate then `K[x]` is dense in `K(x)ʰ` (K19 Lemma
4.1, which is Lemma 10.1 of Kuhlmann–Vlahu (KV14)). In every height (as K19 states its Lemmas 4.6
and 4.7, without a height hypothesis): if `K` is separable-algebraically maximal and `K(x)/K` is
immediate and transcendental, every pseudo-Cauchy sequence in `K` with limit `x` and no limit in `K`
is of transcendental type (K19 Lemma 4.6; AxKochenErshov §2.1); if `K(z)/K` is immediate,
`v(z) = 0`, the pseudo-Cauchy sequences converging to `z` are of transcendental type, and
`f = Σ aᵢXⁱ ∈ K[X]` has an index `i₀ ≥ 1`, `p ∤ i₀`, with `a_{i₀}` the unique coefficient of least value
among `a₁, …, a_n`, then `K(z)ʰ = K(f(z))ʰ` (K19 Lemma 4.7, a consequence of KV14 Theorem 9.1 and
Corollary 7.7). Then prove: for `K` of height one, separably tame of characteristic `p` (respectively
algebraically closed of characteristic `0` with `p > 1`), `K(x)/K` immediate transcendental and
`E/K(x)ʰ` Galois of degree `p`, `E = K(ϑ)ʰ` for some `ϑ ∈ E` (K19 Propositions 4.8, 4.9); every
immediate separable function field of transcendence degree one over a separable-algebraically closed
`K` of height one is henselian rational, the generator being moved from `Fʰ` into `F` when it is not
in `K̂` (K19 Proposition 5.2, using KV14 Theorem 11.1); and the same over a separably tame `K` of
height one (K19 Proposition 5.3), through the descent below.

**Descent.** If `K` is separable-algebraically maximal of height one, `F/K` is a separable immediate
function field of transcendence degree one admitting no valuation-preserving embedding over `K` into
`K̂`, and `F·L/L` is henselian rational for some tame extension `L/K`, then `F/K` is henselian rational
(K19 Theorem 1.4, which is KV14 Theorem 14.5 with algebraic maximality weakened to separable-algebraic
maximality, as K19 §5.2 explains).

*Needs:* §§3.2–3.4, 4.1, 5.1, 5.6, 6.1, 6.3; AxKochenErshov §§2.1–2.3; LocalFieldsRamificationPartII
§§1.3, 2.4, 4.1; Mathlib Kummer theory, `Algebra.IsTranscendentalSeparable`; Tau Ceti
`TauCeti.ArtinSchreier`.

**Checks.**
- The hypothesis "no embedding into `K̂`" separates the descent from §9.1: for `F ⊆ K̂` separable,
  henselian rationality already holds over `K` itself (K19 Theorem 2.3).
- `ℂ_p` is algebraically closed of characteristic `0` and height one with `p > 1`, the setting of the
  Kummer case.

### 9.3 Henselian rationality over tame and separably tame fields

Prove (K19 Theorems 1.2, 1.3, Proposition 1.5; KK09 Theorem 3.8 for the first assertion):

- Let `K` be a separably tame field and `F/K` an immediate function field with `F/K` separable. If
  `trdeg(F/K) = 1` there is `x ∈ F` with `F ⊆ K(x)ʰ`. In general, for every immediate separable
  extension `N` of `F` that is a separably tame field, some finite immediate separable extension `F₁` of
  `F` inside `N` is henselian rational over `K`; such `N` exist.
- Let `K` be a tame field and `F/K` an immediate function field. If `trdeg(F/K) = 1` there is
  `x ∈ F` with `F ⊆ K(x)ʰ` (`exists_forall_mem_henselization_of_isTameValuedField`); in general, for every immediate extension `N` of `F` that is a tame field,
  some finite immediate extension `F₁` of `F` inside `N` is henselian rational over `K`; such `N` exist.
  In characteristic `0` the two statements coincide, and the separably tame one implies the tame one
  (K19 §5.6).
- If `F/K` is a valued function field of transcendence degree one with `Γ_F/Γ_K` a torsion group and
  `κ_F/κ_K` algebraic, there is a finite `L/K` such that `F·L/L` is henselian rational (K19 Theorem
  1.6).

Route (K19 §5): height one by §9.2; finite height by decomposing the place into a composite of three
places, the middle one of height one, with §8.1, the henselianity of composites (§1.5) and the
passage of separable defectlessness along a tame extension (§2.3, tame lifting); arbitrary height
by descent to a separably tame field of definition `K₀` of finite height (§6.4, last bullet, with
`F₀/K₀` separable and `Γ_{K₀}` cofinal in `Γ_{F₀}`): if `F₀/K₀` is immediate the finite-height case
gives `F₀ ⊆ K₀(x)ʰ`, and otherwise `κ_{F₀} = κ_{K₀}` and `Γ_{F₀}/Γ_{K₀}` is torsion-free, so
`Γ_{F₀} = Γ_{K₀} ⊕ ℤv(x)` for a separating `x ∈ F₀` (§8.1; K19 Lemma 5.4), and `F₀ʰ/K₀(x)ʰ` is a
finite immediate separable extension of a henselian separably defectless field (§§8.2, 2.2), hence
trivial; then `Fʰ = K(x)ʰ` (K19 Proposition 5.7); transcendence degree greater than one by induction
inside `N`; existence of `N` from §6.6 and maximal immediate extensions (AxKochenErshov §2.3). For
the third bullet (K19 §6), pass to `Kᵃ`, a tame field over which `F·Kᵃ` is an immediate function
field: inside an algebraic closure `Fᵃ` of `F`, the value group of `F·Kᵃ` lies between `Γ̃_K` and
`Γ̃_F`, which agree since `Γ_F/Γ_K` is torsion, and its residue field lies between the residue
fields of `Kᵃ` and `Fᵃ`, both algebraic closures of `κ_K` since `κ_F/κ_K` is algebraic
(AxKochenErshov Layer 1). The second bullet gives `x` with `F·Kᵃ ⊆ Kᵃ(x)ʰ`. Since
`Kᵃ(x)ʰ = Kᵃ·K(x)ʰ` is the directed union of the `L(x)ʰ = L·K(x)ʰ` over finite `L/K`
(LocalFieldsRamificationPartII §2.8 over `K(x)`), some finite `L` has `x ∈ F·L` and the finitely
many generators of `F` in `L(x)ʰ`, so `F·L ⊆ L(x)ʰ` (K19 Proposition 5.8).

*Needs:* §§1.5, 2.2–2.3, 6.1–6.6, 8.1–8.2, 9.1–9.2; AxKochenErshov Layer 1 and §2.3;
LocalFieldsRamificationPartII §§2.8, 5.1, 5.3; Mathlib `Algebra.IsTranscendentalSeparable`; Tau Ceti
`TauCeti.Henselization.directLimitEquiv` (for the descent).

**Checks.**
- In residue characteristic `0` every henselian field is tame and every `x ∈ F ∖ K` works (§9.1),
  consistent with the first bullet.
- Whether "tame" can be replaced by "henselian and perfect" is Kuhlmann's open problem (HR) (K11
  §5.2, after Theorem 5.10); it is not a target here.

### Examples

For `p ≥ 5`, `K = 𝔽_p(t)ʰ` (`t`-adic), `s ∈ t𝔽_p[[t]]` transcendental over `𝔽_p(t)` and
`u ∈ 1 + t𝔽_p[[t]]` with `u² = s³ + 1`: `F = K(s, u)` is the function field of the elliptic curve
`y² = x³ + 1` over `K`, hence not rational over `K`, but it is a separable subextension of
`K̂ = 𝔽_p((t))`, so `F ⊆ K(s)ʰ` (§9.1); directly, `u` is the root of residue `1` of `X² − (s³ + 1)`, whose residue roots `±1` are
simple. Immediate function fields over `ℂ_p`: henselian rational of transcendence degree one (§9.3).

### Dependencies

Layers 1–8; AxKochenErshov Conventions, Layer 1 and §§2.1–2.3; LocalFieldsRamificationPartII §§1.3,
2.4, 2.8, 4.1, 5.1, 5.3; Mathlib `Algebra.IsTranscendentalSeparable`,
`Algebra.IsSeparablyGenerated`; Tau Ceti `TauCeti.Henselization.directLimitEquiv`.

## Layer 10: the defect and integral closures of valuation rings

### 10.1 Finiteness of the integral closure

Let `L/K` be finite with prolongations `W₁, …, W_g` and `D` the integral closure of `V` in `L`
(LocalFieldsRamificationPartII §1.1). Prove that `D` is a finite `V`-module, and then a free one,
exactly when `K` is defectless in `L` and `ε(Wᵢ/V) = e(Wᵢ/V)` for every `i`
(`module_finite_integralClosure_iff`; CN Theorem 2.1, which is Endler72 Theorem 18.6; BourbakiAC6
Chapter VI §8 no. 5, Theorem 2). Route for "finite ⇒": `D` is
torsion-free, hence flat over the Bézout ring `V` (`Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`)
and free (`Module.free_of_flat_of_isLocalRing`); Mathlib's `Ideal.sum_ramification_inertia_eq_finrank`
gives `Σ εᵢfᵢ = [L : K]`, and `εᵢ ≤ eᵢ` (§0.2) with the fundamental inequality (§1.1) forces
`εᵢ = eᵢ` and `Σ eᵢfᵢ = [L : K]`. For "⇐": a standard valuation basis of each `L_{Wᵢ}ʰ/Kʰ` (§0.3) with
values in `[0, Γ_K^{>0})`, which exists because `εᵢ = eᵢ`, is moved into `D` by approximation in the
semilocal Prüfer domain `D` and gives a `V`-basis (Endler72 Theorem 18.6). That a finitely
generated `V`-algebra `D` is a finite module is Mathlib's `Algebra.IsIntegral.finite`.

*Needs:* §§0.2–0.3, 1.1; LocalFieldsRamificationPartII §§1.1, 1.4; Mathlib
`Ideal.sum_ramification_inertia_eq_finrank`, `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`,
`Module.free_of_flat_of_isLocalRing`, `Algebra.IsIntegral.finite`, `integralClosure`.

**Checks.**
- `ℚ_p((t))` with the composite valuation and `L = K(√t)`: `K` is henselian and defectless in `L`
  (`e = 2`, `f = 1`), but `ε = 1 < 2` (§0.2), so `D` is not a finite module; Mathlib's sum is then
  `1·1 = 1 < 2`, consistent with the failure of finiteness.
- The valuation ring of `𝔽_p(t, sᵖ)` (Conventions) is a discrete valuation ring whose integral closure
  in `𝔽_p(t, s)` is not finite, because of the defect `p`.

### 10.2 Essential finite generation of valuation rings

For a finite extension `(L, W)/(K, V)` prove that the following are equivalent: `W` is a localization
of a finitely generated `V`-algebra; `W` is a localization of a finitely presented `V`-algebra;
`d(W/V) = 1` and `ε(W/V) = e(W/V)`; the henselization of `W` is a localization of a finitely generated
algebra over the henselization of `V`; the henselization of `W` is a finite module over the
henselization of `V` (D23 Theorem 1.2; the necessity of the third condition is CN Theorem 4.1, after
Knaf). The equivalence of the first and third conditions is `essFiniteType_iff`, for `L ⊆ Kᵃ` and
the restrictions `W` and `V` of a valuation subring `U` of `Kᵃ`, with `d(W/V) = 1` written
`[L·Kʰ : Kʰ] = e(W/V)·f(W/V)`. Route: (i) ⇒ (iii) by CN Theorem 4.1, comparing the henselization of `V` with that of the local
ring `D_𝔪` (LocalFieldsRamificationPartII §§1.3–1.4); (iii) ⇔ (v) by §10.1 applied over the henselian
`Vʰ`; (v) ⇒ (i) by descending module-finiteness along the henselization (D23 §3), with finite
presentation from LocalFieldsRamificationPartII §1.5.

*Needs:* §§1.1, 10.1; LocalFieldsRamificationPartII §§1.3–1.5; Tau Ceti
`TauCeti.Henselization.algebra`; Mathlib `Algebra.EssFiniteType`.

**Checks.**
- For `ℚ(√2)/ℚ` at `7`, each `Wᵢ = ℤ[√2]_{𝔪ᵢ}` is a localization of the finite `ℤ_(7)`-algebra `ℤ[√2]_(7)`,
  and indeed `d = 1`, `ε = e = 1`.
- For `ℚ_p((t))` with the composite valuation and `L = K(√t)`, `d = 1` but `ε < e`, so `W` is not
  essentially of finite type over `V`.

### 10.3 Discrete valuation rings, divisible value groups and étale extensions

Prove:

- If `V` is a discrete valuation ring, `ε = e` for every finite extension, so `D` is finite exactly
  when `K` is defectless in `L`, and `V` satisfies `TauCeti.Ring.IsJapanese` exactly when `(K, V)` is a
  defectless field. In characteristic `0` every discrete valuation ring is Japanese (§2.3).
- If `Γ_K` is divisible, then `e = ε = 1` for every finite extension, so `D` is finite exactly when
  `K` is defectless in `L`; by §8.2 this holds for every finite extension of `K(x₁, …, x_n)` with the
  Gauss valuation over an algebraically closed valued field `K` (ClassicalAdicEtaleCohomology §5.3).
- If `e(W/V) = 1`, `d(W/V) = 1` and `κ_L/κ_K` is separable, then `W` is essentially étale over `V`, the
  criterion of LocalFieldsRamificationPartII §2.1 (CN §1). Route: `Lʰ` is the maximal unramified
  subextension of itself, its degree being `f`, so `Lʰ/Kʰ` is unramified (§2.3 there).

*Needs:* §§0.2, 2.3, 8.2, 10.1; LocalFieldsRamificationPartII §§2.1, 2.3; ClassicalAdicEtaleCohomology
§5.3; Tau Ceti `TauCeti.Ring.IsJapanese`.

**Checks.**
- The defectless hypothesis of K2SymbolsBrauer §10.27 (finite integral closure, equivalently
  `Σ e_w f_w = [E : F]` for a discrete valuation) is the first bullet with `ε = e`.
- For `ℚ_p(√p)/ℚ_p`, `e = 2`, so `W` is not essentially étale although `d = 1`.

### Examples

`ℚ_p((t))` with `L = K(√t)`: defectless, `ε < e`, integral closure not finite (§§10.1–10.2). The
valuation ring of `𝔽_p(t, sᵖ)`: a non-Japanese discrete valuation ring (§§10.1, 10.3).

### Dependencies

Layers 0–2 and 8 (§8.2); LocalFieldsRamificationPartII §§1.1, 1.3–1.5, 2.1, 2.3;
ClassicalAdicEtaleCohomology §5.3; Mathlib ramification theory of finite flat extensions, flatness over
Bézout rings, `Algebra.IsIntegral.finite`; Tau Ceti `TauCeti.Ring.IsJapanese`,
`TauCeti.Henselization.algebra`.

## Downstream consumers

- Roadmaps on local uniformization in positive and mixed characteristic consume the Conventions
  and §6.1 (the dictionary),
  §§2.1–2.3 (defectless fields, the henselization criterion, residue characteristic zero and trivial
  valuations), §6.6 (separably tame hulls), §8.1 (transcendence defect and standard valuation
  transcendence bases), §8.2 (the generalized stability theorem), §8.4 (inertial generation) and the
  first assertion of §9.3.
- Roadmaps on deeply ramified, semitame and roughly deeply ramified fields consume Layer 5, §7.1,
  §7.2 and the definition and theorem of §7.3; the valuative characterization of deeply ramified
  fields lies outside this roadmap and is stated by no roadmap (Scope and ownership, below).
- Roadmaps on the model theory of valued fields of positive residue characteristic (tame fields,
  algebraically maximal Kaplansky fields) consume Layers 2–3, 5 and 6.
- Roadmaps on models over valuation rings consume Layer 10.
- Other roadmaps that use defectless hypotheses (AdicCoefficientsAndComparisonsPartII §5.2a,
  EtaleCohomologyFoundations §F.0.A1, K2SymbolsBrauer §10.27) precede this one and do not import it;
  §§2.6 and 10.3 compare their hypotheses with the notions here.
- ResolutionInPositiveCharacteristicPartII consumes §0.3 and §2.7: ResolutionInPositiveCharacteristicPartII
  §3.2 uses valuation bases and the definition of valuation p-bases, and
  ResolutionInPositiveCharacteristicPartII §3.3 uses §2.7(a).

## Scope and ownership

**Owned here.** The ramification index, residue degree and initial index of a prolongation and the
Krull-valued valuation bases (Layer 0); the defect, Ostrowski's lemma and its behaviour in towers,
under tame lifting, coarsening and immediate base change, and the value group and residue field of the
tame closure (Layer 1); defectless, separably and inseparably defectless fields,
separable-algebraically maximal fields and their henselianity (Layer 2); cuts, distances and the
relation `∼_K`, with immediate extensions, extremality criteria and approximation in the
henselization (Layer 3); completions of valued fields of arbitrary height, completeness of
finite-dimensional spaces over them, Krasner's lemma over a henselian field of arbitrary height
(Layer 4); Artin–Schreier and Galois defect extensions of prime
degree, their classification, Kuhlmann's characterization of henselian defectless fields, the
completion defect and the differential criterion (Layer 5); the dictionary between the defect
literature's tame fields and LocalFieldsRamificationPartII's, the value groups and residue fields of
maximal purely wild extensions, Kuhlmann's characterizations, roughly tame fields and separably tame
hulls (Layer 6); independent defect fields, the vanishing of the first homology of the cotangent
complex for separable algebraic extensions of valuation rings, the definition of deeply ramified
fields and the theorem of §7.3 (Layer 7); transcendence defect, standard valuation transcendence bases,
the generalized stability theorem, the defect of subhenselian function fields and inertial generation
(Layer 8); henselian rationality (Layer 9); and the integral-closure and essential-finite-generation
criteria (Layer 10).

No other roadmap defines the invariants of Layer 0, the defect, defectless fields, distances,
transcendence defect or standard valuation transcendence bases.
Several of them extend notions that other roadmaps state in a special setting, and are compared
with them above rather than requested from them: the initial index of `p`-valued fields and the
degree formula of henselian ones (PadicallyClosedFields §0.3, compared in §§0.2 and 2.3), the
valuation bases of normed spaces (PadicDifferentialEquationsAndRigidCohomology §RD.0.47, compared in
§0.3), the stability of analytic
fields (AdicCoefficientsAndComparisonsPartII §5.2a, compared in §2.6), the Abhyankar inequality
(LocalFieldsRamificationPartII §5.3, whose equality case is §8.1), Krasner's lemma in height one
(LocalFieldsRamificationPartII §4.1, generalized in §4.1). None of those roadmaps needs the general
form in its own direction, and every user of the general forms is this roadmap or downstream of it.

**Left to other roadmaps and the libraries.**
- Prolongations and normalization, the henselization of a valued field, the tensor decomposition, the
  ramification tower, the unramified, tame, henselian and purely wild extensions, `IsTameField` and
  `IsSeparablyTameField`, the Kuhlmann–Pank–Roquette splitting, Krasner's lemma in height one and
  continuity of roots, composite valuations and the Abhyankar inequality: LocalFieldsRamificationPartII
  §§1.1–1.5, 2.1–2.8, 3.5, 4.1, 5.1–5.3. The statements here name the henselization and the absolute
  inertia field through their Galois-theoretic descriptions `henselization K U` and
  `inertiaField K U` (Conventions), not through a second construction.
- Pseudo-Cauchy sequences, Kaplansky's theorems, maximal and algebraically maximal fields, Hahn fields
  and the coarsening by the convex subgroup generated by `v(p)`: AxKochenErshov §§2.1–2.3, 5.6.
- Conjugacy of prolongations to an algebraic closure: RigidAnalyticGeometry §8.2, step (iii). Weak
  stability, of a field and of the Gauss fraction field of a Tate algebra: RigidAnalyticGeometry §0.2,
  a different notion.
- Artin–Schreier field theory: Tau Ceti `TauCeti.ArtinSchreier`; Artin–Schreier–Witt theory:
  FunctionFieldArithmetic §3.1; Kummer theory and Kähler differentials: Mathlib. Linear disjointness
  from a relatively algebraically closed subfield, including the inseparable elements that the
  separable form of §6.4 does not cover: Tau Ceti
  `TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn`
  and `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`.
- Almost mathematics over a valuation ring and the cotangent complex: PerfectoidSpaces §§P0.1, P0.3,
  P0.10–P0.12, P0.19–P0.20 and DerivedModuleAlgebra §0.4.
- The uniformization of one-dimensional analytic fields and its "deeply ramified" condition on `k°`,
  a different condition: AdicCoefficientsAndComparisonsPartII §§5.2a–5.2b. Epp's elimination of wild
  ramification for complete traits: EtaleDualityAndPerverseSheavesPartII §1.3. Gabber's weak and
  prime-to-`ℓ` local uniformization by alteration coverings: EtaleDualityAndPerverseSheavesPartII
  §§2.2–2.3, a different statement from the local uniformization of a place below.
- Outside this roadmap: local uniformization of places (a model on which the centre of a given
  place is regular); the valuative characterization and the permanence theory of deeply ramified,
  semitame and roughly deeply ramified fields; the valuation theory of additive polynomials; the
  model theory of tame and extremal fields; uniqueness of maximal immediate extensions in positive
  residue characteristic (AxKochenErshov §3.4 has it in residue characteristic zero) and Kaplansky's
  hypothesis A; key polynomials; higher ramification groups of general valuation rings; the vector
  space defect; genus inequalities for constant reductions; and finiteness of normalizations of
  finitely generated algebras over valuation rings. No open problem is a target.

## Exact supplier contracts

### From Mathlib

- `ValuationSubring`, `ValuationSubring.ValueGroup`, `ValuationSubring.valuation`,
  `IsLocalRing.ResidueField`, `HenselianLocalRing`, `Valuation.HasExtension`,
  `Valuation.HasExtension.mapValueGroup₀` (`Mathlib/RingTheory/Valuation/`): carriers and the map of
  value groups of an extension; `ringExpChar` for `p`. `Valuation.HasExtension` gives, for a
  valuation extending another, the algebra structures on the valuation rings and on the residue
  fields that `residueDegree` and the residue conditions of `Suggested.lean` use; the class only
  asks that the restriction be equivalent to the given valuation.
- `Valuation.comap`, `MonoidWithZeroHom.valueGroup` (`Mathlib/Algebra/GroupWithZero/Range.lean`, the
  subgroup of units generated by the nonzero values), `Subgroup.index` (zero for infinite index),
  `Nat.card`, `finsum`: the invariants `e`, `f`, `ε` and the sum over prolongations.
- `ValuationSubring.decompositionSubgroup`, `ValuationSubring.inertiaSubgroup`
  (`Mathlib/RingTheory/Valuation/RamificationGroup.lean`: the stabilizer of a valuation subring and
  the kernel of its action on the residue field), `IntermediateField.fixedField`,
  `IntermediateField.relfinrank` (`relfinrank A B` is `[B : A ⊓ B]`), `IntermediateField.adjoin`,
  `IntermediateField.FG`: the henselization, the absolute inertia field and function fields.
- `Ideal.ramificationIdx` (the length of `S_q/pS_q`, `Mathlib/RingTheory/RamificationInertia/Ramification.lean`),
  `Ideal.inertiaDeg`, `Ideal.sum_ramification_inertia_eq_finrank` (finite flat extensions of a domain,
  `Mathlib/RingTheory/RamificationInertia/Basic.lean`); the deprecated `Ideal.sum_ramification_inertia`
  is not used.
- `integralClosure`, `IsIntegralClosure.finite`, `IsIntegralClosure.isDedekindDomain`,
  `Algebra.IsIntegral.finite`, `Module.Flat.flat_iff_torsion_eq_bot_of_isBezout`,
  `Module.free_of_flat_of_isLocalRing`, `Module.FaithfullyFlat`, `Algebra.EssFiniteType`.
- `KaehlerDifferential`, `Algebra.H1Cotangent`, `Algebra.H1Cotangent.exact_δ_mapBaseChange`
  (`Mathlib/RingTheory/Kaehler/JacobiZariski.lean`).
- `UniformSpace.Completion`, `Valued.extensionValuation`, `Valued.completable`;
  `FiniteDimensional.complete` (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean`: a Hausdorff
  finite-dimensional space over a complete nontrivially normed field is complete), with
  `Valued.toNontriviallyNormedField` (`Mathlib/Topology/Algebra/Valued/NormedValued.lean`, the norm
  of a rank-one valuation): the height-one case of the last bullet of §4.1.
- Field theory: `AlgebraicClosure`, `separableClosure`, `PerfectClosure`, `IsPurelyInseparable`,
  `IsGalois`, `isCyclic_tfae` (Kummer theory), `Algebra.trdeg`, `AlgebraicIndependent`,
  `IsTranscendenceBasis`, `PerfectField`, `Module.rank` (over `ℤ`, the rational rank),
  `Module.Basis`, `Module.length`, `LowerSet`, `IsPGroup`, `Sylow`.
- Separable and regular extensions (Conventions): `Algebra.IsTranscendentalSeparable`,
  `Algebra.IsSeparablyGenerated`, `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`
  (`Mathlib/FieldTheory/TranscendentalSeparable.lean`), `Algebra.IsSeparable`, `IsIntegrallyClosedIn`.

### From Tau Ceti

- `TauCeti.ArtinSchreier.isGalois`, `TauCeti.ArtinSchreier.finrank_eq`,
  `TauCeti.ArtinSchreier.aut_apply_eq_add_translationHom` (`TauCeti/FieldTheory/ArtinSchreier/Basic.lean`):
  Artin–Schreier extensions in characteristic `p`.
- `TauCeti.Henselization.algebra`, `TauCeti.Henselization.directLimitEquiv`: the henselization of a
  local ring and its compatibility with directed unions.
- `TauCeti.ConvexSubgroup` (`TauCeti/Algebra/Order/Group/ConvexSubgroup.lean`: the order-convex
  subgroups of a partially ordered group), used for cuts in §3.1 and for the subgroup `H` of §§5.2
  and 5.6 in `not_isDependentArtinSchreier_iff` and `HasIndependentDefect`;
  `Valuation.coarsenByUnits` (`TauCeti/RingTheory/Valuation/Coarsen.lean`).
- `TauCeti.ramificationIndex` (`TauCeti/NumberTheory/LocalField/RamificationIndex.lean`),
  `TauCeti.Place.ramificationIdx` (`TauCeti/FieldTheory/FunctionField/Place/Extension/Basic.lean`):
  compared with `e` in §0.1.
- `TauCeti.Ring.IsJapanese` (`TauCeti/RingTheory/Japanese.lean`): finiteness of integral closures in
  all finite extensions of the fraction field, used in §10.3.
- `TauCeti.IntermediateField.finrank_adjoin_simple_eq_finrank_adjoin_simple_of_isIntegrallyClosedIn`,
  `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn`
  (`TauCeti/FieldTheory/Minpoly/IsIntegrallyClosedIn.lean`): for a field relatively algebraically
  closed in `F` (`IsIntegrallyClosedIn`), adjoining an algebraic element to `F` has the same degree as
  adjoining it to the field, and separable algebraic extensions are linearly disjoint from `F`; used
  in §6.4.
- `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`: a family in a field of prime
  characteristic `p` whose p-monomials form a basis over the subfield of `p`-th powers): the p-bases of
  §2.7 and of the Lean statement of §2.7(c).

### From TauCetiRoadmap.LocalFieldsRamificationPartII

Conventions; §1.1 (normalization and prolongations); §§1.2–1.3 (the henselization `Kʰ` with its
universal property and immediacy); §1.4 (`L ⊗_K Kʰ ≅ ∏ L_wʰ`); §1.5 (finite presentation); §2.1 (the
étale criterion); §2.2 (the tower `Kʰ ⊆ Kᵘ ⊆ Kᵗ ⊆ Kˢ`, `Gal(Kˢ/Kᵗ)` pro-`p`); §§2.3–2.6 (the extension
classes, the degree formula for finite tame extensions of henselian fields); §2.7 (`IsTameField`,
`IsSeparablyTameField`); §2.8 (`Lʰ = L·Kʰ`, `Lᵗ = L·Kᵗ`); §3.2 and §3.5 (maximal purely wild extensions
and the splitting `Kᵃ = P·Kᵗ`); §4.1 (density in height one, Krasner's lemma in height one, continuity
of roots over any valued field); §§5.1–5.3 (composite valuations, coarsening chains, the Abhyankar
inequality and `algebraicIndependent_of_valuation_independent`, finite height).
§5.7 (graded rings of valuations: principal symbols, the nonzero homogeneous pieces of `gr_v K` as lines
over the residue field, and `trdeg_k gr_v K = rr(Γ_v) + trdeg_k κ_v` over a trivially valued `k`) is used
in §§2.7 and 8.5.

### From TauCetiRoadmap.AxKochenErshov

Conventions (finitely ramified fields: mixed characteristic `(0, p)` and finitely many values in
`(0, v(p)]`); Layer 1 (`[κ_L : κ_K]·[Γ_L : Γ_K] ≤ [L : K]` for a finite extension; the value group
of `Kᵃ`); §2.1 (pseudo-Cauchy sequences); §2.2 (Kaplansky's theorems); §2.3 (maximal and
algebraically maximal fields, existence of maximal immediate extensions, algebraically maximal
fields are henselian, Hahn fields); §3.5, Checks (an immediate Artin–Schreier extension of the
perfect hull of `k(t)`); §5.6 (the coarsening by the convex subgroup generated by `v(p)`).

### From TauCetiRoadmap.RigidAnalyticGeometry

§8.2, step (iii): the automorphisms of an algebraic closure act transitively on the prolongations.

### From TauCetiRoadmap.ClassicalAdicEtaleCohomology

§5.3: the tame quotient of a henselian field with separably closed residue field, used for `Γ_{Kᵗ}` in
§1.3, and the Gauss valuation, used in §§8.1–8.2 and 10.3.

### From TauCetiRoadmap.PadicallyClosedFields

§0.1 (`p`-valuations), §0.2 (the name core field), §0.3 (the initial index of `p`-valued fields,
compared in §0.2, and the degree formula `[L : K] = e·f` over a henselian one, compared in §2.3).

### From TauCetiRoadmap.PerfectoidSpaces

§P0.1 (basic setups, among them the classical setup `m = V`, used for discrete valuation rings),
§§P0.3, P0.10–P0.12 (the basic setup of a valuation ring whose maximal ideal is not finitely
generated, almost finite generation and projectivity, traces) and §§P0.19–P0.20 (the cotangent
complex and its almost version), used in §7.2.

### From TauCetiRoadmap.DerivedModuleAlgebra

§0.4: the cotangent complex of a ring map, through PerfectoidSpaces §P0.19, used in §7.2.

### From TauCetiRoadmap.DerivedDeRhamCohomology

§0.23 (p-bases of a field of characteristic `p`: families whose p-monomials form a basis over the
`p`-th powers), used in §2.7; §0.27(f) (p-degrees of fields: `p-rank(K) ≤ p-rank(k) + trdeg(K/k)`, with
equality when `K/k` is finitely generated, and over a perfect `k` the finite p-bases of a finitely
generated `K` are its separating transcendence bases), used in §8.5.

### Comparisons only

PadicDifferentialEquationsAndRigidCohomology §RD.0.47 (§0.3); AdicCoefficientsAndComparisonsPartII
§5.2a (§§2.1, 2.6, 7.3); EtaleCohomologyFoundations §F.0.A1 and K2SymbolsBrauer §10.27 (§§2.6, 10.3);
AbhyankarLemma §0.1 (§2.3). These roadmaps supply nothing a target here needs.
PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is compared in §2.7 in the same way.

## References

- [K10a] F.-V. Kuhlmann, A classification of Artin–Schreier defect extensions and a characterization
  of defectless fields, Illinois J. Math. 54 (2010), 397–448; arXiv:1003.5639v1, whose numbering is
  used; from Proposition 4.4 on, the journal numbering of §4 is one lower. Lemma 2.27 is used in the
  corrected form stated in §5.1.
- [K19c] F.-V. Kuhlmann, Correction and notes to the paper "A classification of Artin–Schreier defect
  extensions and characterizations of defectless fields", Illinois J. Math. 63 (2019), 463–468;
  arXiv:1812.01836.
- [K10b] F.-V. Kuhlmann, Elimination of ramification I: the generalized stability theorem, Trans. Amer.
  Math. Soc. 362 (2010), 5697–5727; arXiv:1003.5678.
- [K11] F.-V. Kuhlmann, The defect, in: Commutative Algebra — Noetherian and non-Noetherian
  perspectives, Springer 2011, 277–318; arXiv:1004.2135.
- [K11b] F.-V. Kuhlmann, Approximation of elements in henselizations, Manuscripta Math. 136 (2011),
  461–474; arXiv:1003.5674.
- [K16] F.-V. Kuhlmann, The algebra and model theory of tame valued fields, J. reine angew. Math. 719
  (2016), 1–43; arXiv:1304.0194.
- [K19] F.-V. Kuhlmann, Elimination of ramification II: henselian rationality, Israel J. Math. 234
  (2019), 927–958; arXiv:1701.05508.
- [KV14] F.-V. Kuhlmann, I. Vlahu, The relative approximation degree in valued function fields, Math.
  Z. 276 (2014), 203–235 (cited by its locators through K19).
- [KR23] F.-V. Kuhlmann, A. Rzepka, The valuation theory of deeply ramified fields and its connection
  with defect extensions, Trans. Amer. Math. Soc. 376 (2023), 2693–2738; arXiv:1811.04396.
- [CKR] S. D. Cutkosky, F.-V. Kuhlmann, A. Rzepka, On the computation of Kähler differentials and
  characterizations of Galois extensions with independent defect, Math. Nachr. 298 (2025); arXiv:2305.10022.
- [KK05] H. Knaf, F.-V. Kuhlmann, Abhyankar places admit local uniformization in any characteristic,
  Ann. Sci. École Norm. Sup. (4) 38 (2005), 833–846; arXiv:math/0304159.
- [KK09] H. Knaf, F.-V. Kuhlmann, Every place admits local uniformization in a finite extension of the
  function field, Adv. Math. 221 (2009), 428–453; arXiv:math/0702856.
- [KN] F.-V. Kuhlmann, A. Naseem, Defects of algebraic function fields, completion defects and defect
  quotients, EMS Series of Congress Reports (2014), 320–349; arXiv:1304.0198.
- [BCK] A. Blaszczok, P. Cubides Kovacsics, F.-V. Kuhlmann, On valuation independence and defectless
  extensions of valued fields, J. Algebra 555 (2020), 69–95; arXiv:1803.09821.
- [RS] A. Rzepka, P. Szewczyk, Defect extensions and a characterization of tame fields, J. Algebra 630
  (2023), 68–91; arXiv:2209.03308.
- [CN] S. D. Cutkosky, J. Novacoski, Essentially finite generation of valuation rings in terms of
  classical invariants, Math. Nachr. 294 (2021), 15–37; arXiv:1907.01859.
- [D23] R. Datta, Essential finite generation of extensions of valuation rings, Math. Nachr. 296 (2023),
  1041–1055; arXiv:2101.08337.
- [GR03] O. Gabber, L. Ramero, Almost ring theory, Lecture Notes in Math. 1800, Springer 2003;
  arXiv:math/0201175. Cited in the numbering of the arXiv version (math/0201175v3, the sixth
  release), which differs from the printed volume in places: the valuative characterization of
  deeply ramified fields is Theorem 6.6.11(iv) there and Theorem 6.6.12(vi) in the book.
- [G68] L. Gruson, Fibrés vectoriels sur un polydisque ultramétrique, Ann. Sci. École Norm. Sup. (4) 1
  (1968), 45–89.
- [T13] M. Temkin, Inseparable local uniformization, J. Algebra 373 (2013), 65–119; arXiv:0804.1554.
- [Kbook] F.-V. Kuhlmann, Valuation theory, book in preparation, Chapter 11 (version of 14 July 2011).
- [Endler72] O. Endler, Valuation theory, Springer 1972.
- [Ostrowski35] A. Ostrowski, Untersuchungen zur arithmetischen Theorie der Körper, Math. Z. 39 (1935),
  269–404.
- [ZariskiSamuelII] O. Zariski, P. Samuel, Commutative algebra II, Van Nostrand 1960.
- [BourbakiAC6] N. Bourbaki, Algèbre commutative, chapitres 5 à 7, Hermann 1964.
- [Warner89] S. Warner, Topological fields, North-Holland 1989.
- [Delon81] F. Delon, Quelques propriétés des corps valués en théorie des modèles, thèse, Paris VII,
  1981.
