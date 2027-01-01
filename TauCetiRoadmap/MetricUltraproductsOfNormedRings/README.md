# Roadmap: metric ultraproducts of normed rings

**Summary.** The Tate conjecture for divisors on smooth projective schemes of dimension at most `2`
over finite fields, with the finiteness of Ш and the rank and leading-coefficient formula for
abelian varieties over global function fields, which DivisorClassesOnSurfacesOverFiniteFields states
given the inputs it names, is reached through planned parts of ResolutionInPositiveCharacteristic,
which are to use the metric ultrapowers built here. The statements on zeros of elliptic
L-functions, on rank and order of vanishing and on Tate–Shafarevich groups that
ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness state, again given
the inputs they name, are reached through PressureLawsAndTaggedPacketsPartIII, which uses the
reduced products of normed algebras and the compactness of norm profiles proved here and proves
interfaces of PressureLawsAndTaggedPackets. This roadmap is general mathematics in its own right:
it builds the reduced products and metric ultraproducts of seminormed groups, rings and algebras
that both routes use.

Let `(E_i)_{i∈I}` be seminormed abelian groups indexed by an arbitrary set and `F` a
proper filter on `I`. The bounded families `x = (x_i)`, taken modulo those with `‖x_i‖ → 0` along
`F`, form a normed group `∏_F E_i`, the reduced product. Along an ultrafilter `U` it is the metric
ultraproduct of Banach space theory and continuous model theory; along the cofinite filter on `ℕ`
it is `ℓ∞/c₀`. The factors may be seminormed, and rings need not be commutative, only with the
norms of their identities bounded. A filter is *countably incomplete* if some function `I → ℕ`
tends to infinity along it, as the cofinite filter on `ℕ` does.

The headline theorems are these.

- *Norm and completeness.* The quotient norm of the class of a bounded family is
  `limsup_F ‖x_i‖`, and the reduced product is complete when `E_i` is complete for `F`-most `i`.
- *Units and fields.* If the `R_i` are complete normed rings with `‖1‖ ≤ 1` for `F`-most `i`, the
  units of `∏_F R_i` are the classes of the families that are units for `F`-most `i` with inverses
  of bounded norm. Along an ultrafilter, an ultraproduct of normed division rings is a normed
  division ring, of normed fields a normed field, and of algebraically closed normed fields an
  algebraically closed field.
- *Countable incompleteness.* If `F` is countably incomplete, a countable system of conditions on
  the norms of terms that can be solved approximately, finitely many conditions at a time, within
  the norm bound `C + ε` for every `ε > 0`, has a solution of norm at most `C`. Hence, whatever the
  factors are, every sequence of closed balls of `∏_F E_i` each containing the centres of the later
  ones has a common point, and `∏_F E_i` is spherically complete and complete.
- *Valued fields.* If `U` is countably incomplete and the `K_i` are nontrivially valued
  algebraically closed fields for `U`-most `i`, then `∏_U K_i` is a spherically complete
  algebraically closed valued field in which every positive real number is a value; so every
  valued field, trivially valued or not, embeds isometrically in such a field.

LengthSpacesAndPointedLimitsDictionary supplies ultralimits of pointed pseudometric spaces, of
which the metric ultraproduct is the case `(E_i, 0)`. Mathlib supplies bounded products of normed
groups and rings; Tau Ceti their `c₀` ideals, normed quotient rings and spherically complete
spaces. CStarClassification treats the C*-algebra sequence algebras, the C*-cases along `ℕ`.
DerivedDeRhamCohomology and PadicDifferentialEquationsAndRigidCohomology supply p-bases and
valuation p-bases, which the last layer carries to ultraproducts.

## How to read the build

Layer 1 builds the reduced product, its representatives, completeness and induced maps. Layer 2
adds rings, modules, algebras, bounded maps, the properties that pass along every filter, and
units. Layer 3 specialises to ultrafilters: closed norm conditions, inner products, fields, the
algebraic ultraproduct and ultralimits. Layer 4 proves that sets of norm profiles are compact.
Layer 5 treats countably incomplete filters: diagonal choice, saturation and spherical
completeness. Layer 6 treats normed fields: algebraic closedness, value groups, spherically
complete extensions, polynomial norms and p-bases.

## Conventions

- **Index sets and filters.** `I` is a type in any universe, `F` a filter on `I`, proper
  (Mathlib `Filter.NeBot`) unless a statement says otherwise, and `U` an ultrafilter (Mathlib
  `Ultrafilter`), read as its filter. A statement holds *for `F`-most `i`* if the set of the `i`
  at which it holds belongs to `F` (Mathlib `Filter.Eventually`). For the cofinite filter on `ℕ`
  this means all but finitely many `i`.
- **Factors.** The `E_i` are seminormed abelian groups (Mathlib `SeminormedAddCommGroup`); a
  factor may have nonzero elements of norm `0`, and the reduced product is always a normed group.
  Rings are seminormed in Mathlib's sense, `‖xy‖ ≤ ‖x‖‖y‖` (`NonUnitalSeminormedRing`,
  `SeminormedRing`), neither commutative nor with `‖1‖ = 1` unless a statement says so. A unital
  statement assumes `sup_i ‖1_{R_i}‖ < ∞`.
- **Scalars.** `k` is a seminormed commutative ring with `‖1‖ ≤ 1` (Mathlib `SeminormedCommRing`),
  for instance `ℤ` with the absolute value or a normed field. A seminormed `k`-algebra is a
  seminormed ring `A` that is a `k`-algebra with `‖c·a‖ ≤ ‖c‖‖a‖` (Mathlib `Algebra k A` and
  `IsBoundedSMul k A`); over a normed field `k` this is Mathlib's `NormedAlgebra k A`.
- **Bounded families.** `ℓ∞(E)` is the group of families `x = (x_i)` with `x_i ∈ E_i` and
  `sup_i ‖x_i‖ < ∞`, bounded at every index, with the sup seminorm `‖x‖_∞`. For normed factors it
  is Mathlib's `lp E ∞` (§1.6). `[x]` is the class of `x` in the reduced product, and `x`
  *represents* `ξ` if `[x] = ξ`.
- **The norm is a limsup.** `‖[x]‖ = limsup_F ‖x_i‖`, not the `liminf` and not the sup. Witness:
  along the cofinite filter on `ℕ`, `x = (1, 0, 1, 0, …)` has `‖[x]‖ = 1`, while
  `liminf ‖x_i‖ = 0`; along an ultrafilter that contains the odd numbers `‖[x]‖ = 0`, and along one
  that contains the even numbers `‖[x]‖ = 1`.
- **Limits along an ultrafilter.** A real family that is bounded for `U`-most `i` has exactly one
  limit along `U`, written `lim_U`. Witness: `lim_U (−1)^i` is `1` or `−1` according as `U`
  contains the even or the odd numbers.
- **Countably incomplete filters.** `F` is countably incomplete if some `n : I → ℕ` tends to
  infinity along `F` (`Filter.Tendsto n F Filter.atTop`); equivalently, some sequence of members
  of `F` has empty intersection. For an ultrafilter this is the same as not being closed under
  countable intersections, `¬ CountableInterFilter U` (LengthSpacesAndPointedLimitsDictionary
  §1.7); `U` is *countably complete* if `CountableInterFilter U`. Witnesses: the cofinite filter on
  `ℕ` and Mathlib's `Filter.hyperfilter ℕ` are countably incomplete with `n = id`; no principal
  filter `𝓟 S` with `S ≠ ∅` is, because at a point of `S` the value `n(i)` would have to exceed
  every integer; every principal ultrafilter is countably complete. Every ultrafilter on a
  countable set that is not principal is countably incomplete
  (LengthSpacesAndPointedLimitsDictionary §1.7), for instance every ultrafilter on `ℕ` that is not
  principal: such an ultrafilter is finer
  than the cofinite filter (Mathlib `Ultrafilter.le_cofinite_or_eq_pure`), and an injective
  `n : I → ℕ` (`exists_injective_nat`) tends to infinity along the cofinite filter
  (`Function.Injective.tendsto_cofinite`, `Nat.cofinite_eq_atTop`).
- **Uniform families.** A family of maps `t_i : E_i → E′_i` is *uniform on bounded sets* if for
  every `R ≥ 0` its restrictions to the closed `R`-balls are bounded and equicontinuous with one
  bound and one modulus for all `i` (§1.5). Terms built from the ring, module and algebra
  operations, bounded families of parameters and bounded families of linear maps are such
  families, and so are their norms.
- **Spherical completeness.** A pseudometric space is spherically complete if it satisfies Tau
  Ceti's class `TauCeti.SphericallyCompleteSpace`: every sequence of closed balls `B̄(c_n, r_n)`
  with `r_n ≥ 0` that decreases for inclusion has a common point. The stronger *centre-nested*
  condition of §5.4 asks this of every sequence with `d(c_n, c_m) ≤ r_n` for `n ≤ m`; the two agree
  on ultrametric spaces. Witness: `ℚ` is not spherically complete, since the balls
  `B̄(q_n, 2^(−n))` about the truncations `q_n` of the binary expansion of `√2` decrease and have no
  rational common point; its ultrapower along a countably incomplete ultrafilter is (§5.5).
- **Valued fields.** A valued field is a normed field whose norm is ultrametric (Mathlib
  `IsUltrametricDist`), that is, a field with a nonarchimedean absolute value of rank at most one,
  the trivial absolute value included. Its value group is `|K^×| = {‖x‖ : x ≠ 0} ⊆ ℝ_{>0}`; it is
  nontrivially valued if `|K^×| ≠ {1}`.
- **p-bases.** For a field `K` of characteristic `p`, a family `x = (x_1, …, x_r)` is a p-basis if
  the monomials `x^e = x_1^(e_1) ⋯ x_r^(e_r)`, `0 ≤ e_j < p`, form a basis of `K` over its subfield
  `K^p` (DerivedDeRhamCohomology §0.23). `λ_e(y) ∈ K^p` denotes the coordinate of `y` at `x^e`.
- **Universes.** The index set and the factors may live in different universes, except in Layer 4,
  where the ring of scalars, the index sets of letters and operators, and the algebras live in one
  universe.
- **Formal statements.** `Suggested.lean` states the headline theorems of §§1.2, 1.4, 2.6, 3.4,
  5.3, 5.5, 6.1, 6.3 and 6.5(c) for normed factors, and that of §§4.3–4.4 for the class of all
  structures. There `ℓ∞(E)` is Mathlib's `lp E ∞`; the null families are its closed subgroup
  `nullAddSubgroup E F` and, for normed rings, its closed two-sided ideal `nullIdeal B F`; and the
  reduced product is the quotient by them, with Mathlib's quotient norm and Tau Ceti's quotient
  ring structure (`TwoSidedIdeal.Quotient.normedRing`). The factors there are normed at every
  index, as Mathlib's `lp` requires, and unital factors have identities of bounded norm, the standing
  hypothesis above. Mathlib's ring structure on `lp B ∞` (`lp.inftyRing`) asks `‖1‖ = 1` at every
  index, which normed division rings have; `inftyRingOfMemℓp B h1` is the ring structure of
  `lp B ∞` with the family of identities as identity under the bound alone (§2.1), and with it
  the units theorem of §2.6 admits zero rings and factors with `‖1‖ > 1`. Seminormed factors
  reduce to normed ones through separation quotients (§1.6), and the hypotheses of the theorems on
  division rings and fields at `U`-most indices to hypotheses at every index through restriction
  to a member of `U` (§1.3). The pinned libraries put no field structure on the quotient ring,
  its being a field being the theorem of §3.4; where Tau Ceti's p-basis predicate
  `TauCeti.IsPBasis` needs one (§6.5(c)), the statement asserts `IsField` and takes the field
  structure of Mathlib's `IsField.toField`. The compactness theorem of §4.3 for an arbitrary class
  closed under ultraproducts up to profile has no formal statement: its hypothesis quantifies over
  the ultraproducts of members of the class, and the pins lack the reduced product of a family of
  seminormed algebras over a seminormed ring of scalars, which Mathlib's `lp` does not cover, with
  the operators it induces. Its case of all structures (§4.4) mentions no reduced product: it is
  stated with the words of §4.1 as the inductive type `Word k S J` and their values `Word.eval`. The
  other sections are specified here only.
- **Sources.** HEI80 is Heinrich, DAW07 Daws, GLG22 García-Lirola–Grelier, MIH26 Mihara, HL22
  Hils–Ludwig, FHS10 Farah–Hart–Sherman and BBHU08 Ben Yaacov–Berenstein–Henson–Usvyatsov, with
  the numbering of the versions named under References. They treat Banach spaces, Banach
  algebras, valued fields or bounded metric structures along ultrafilters; the statements here are
  proved at the generality stated, and a source is cited where it has the result in its own
  setting. Where none of these printed sources states a result, its section says so. OAI26lib is
  a formal library, machine-written and not refereed; where it proves a form of a statement, the
  section names the file, relative to its folder `lean/OAI`, and the declarations, with the form
  they have.

## Layer 1: The reduced product of seminormed groups

### 1.1 Bounded families and the limsup seminorm

Let `E_i` be seminormed abelian groups. The bounded families form a subgroup `ℓ∞(E)` of the
product, seminormed by `‖x‖_∞ = sup_i ‖x_i‖`, complete when every `E_i` is complete. For a proper
filter `F` let `p_F(x) = limsup_F ‖x_i‖` on `ℓ∞(E)`. Prove that `p_F` is a group seminorm with
`0 ≤ p_F ≤ ‖·‖_∞`, and that it is `1`-Lipschitz for the sup seminorm,
`|p_F(x) − p_F(y)| ≤ ‖x − y‖_∞`. Its zero set `N_F`, the null families, consists of the families
with `‖x_i‖ → 0` along `F`; it is a subgroup, closed for `‖·‖_∞` (HEI80, Definition 2.1, p. 74, and
DAW07, §1.1, for Banach spaces along ultrafilters; MIH26, Proposition 2.7(1), p. 10, for
nonarchimedean Banach spaces). Route: subadditivity is `limsup_add_le` for bounded real families;
the Lipschitz bound follows from subadditivity and `p_F ≤ ‖·‖_∞`, and a Lipschitz function has a
closed zero set. For normed factors `ℓ∞(E)` is Mathlib's `lp E ∞`, the null families form its
subgroup `nullAddSubgroup E F`, and their closedness, the instance `isClosed_nullAddSubgroup`, is
Tau Ceti's `lp.isClosed_setOf_tendsto_norm`, which holds along every filter. The name lives in this
roadmap's namespace: Mathlib's root namespace has a declaration of the same name for another
object, the subgroup of the elements of norm `0` of one seminormed group.
OAI26lib defines the limsup seminorm along every filter on the bounded families of ultrametric
power-multiplicative algebras over a normed field, in
NumberTheory/RankCircuits/Virtual/Profiles.lean (Bundle.yard).

The API:

- `p_F(x)` depends only on the values at `F`-most `i`: if `‖x_i‖ ≤ ‖y_i‖` for `F`-most `i`, then
  `p_F(x) ≤ p_F(y)`; if `‖x_i‖ < r` for `F`-most `i`, then `p_F(x) ≤ r`; and if `p_F(x) < r`, then
  `‖x_i‖ < r` for `F`-most `i`.
- If `F ≤ G` (`F` finer), then `p_F ≤ p_G` and `N_G ⊆ N_F`.
- Along the improper filter `⊥` every family is null; this is why `F` is assumed proper.

*Needs:* Mathlib `SeminormedAddCommGroup`, `AddSubgroup`, `AddGroupSeminorm`, `Filter.limsup`,
`limsup_add_le`, `Filter.limsup_le_limsup`, `Filter.limsup_le_limsup_of_le`,
`Filter.eventually_lt_of_limsup_lt`, `lp`; Tau
Ceti `lp.isClosed_setOf_tendsto_norm`.

**Checks.**

- `(1/(i + 1))_i` is null for the cofinite filter on `ℕ` and for every ultrafilter on `ℕ` that is
  not principal, but not for the principal ultrafilter at `0`, where `p_F` of it is `1`.
- The family `(i)_i` of reals is not in `ℓ∞(E)`, and it is bounded on no member of the cofinite
  filter on `ℕ`.

### 1.2 The reduced product and its norm

Define the reduced product `∏_F E_i` as the quotient `ℓ∞(E)/N_F` with Mathlib's quotient norm,
`‖[x]‖ = inf {‖x + n‖_∞ : n ∈ N_F}` (`QuotientAddGroup.norm_mk`). Prove the norm formula
`‖[x]‖ = limsup_F ‖x_i‖`, and that `∏_F E_i` is a normed abelian group with distance
`d([x], [y]) = limsup_F ‖x_i − y_i‖` (HEI80, p. 75, the norm formula along ultrafilters; DAW07,
§1.1; MIH26, Proposition 2.7(2), p. 10). Route: `p_F(x + n) = p_F(x)` for null `n` and
`p_F ≤ ‖·‖_∞` give `≥`. For `≤`, let `ε > 0`; the set `S` of the `i` with
`‖x_i‖ < p_F(x) + ε` belongs to `F`; the family `n` equal to `−x_i` off `S` and to `0` on `S` is
null, and `‖x + n‖_∞ ≤ p_F(x) + ε`. A class of norm `0` is `0` because `N_F` is closed
(`QuotientAddGroup.norm_mk_eq_zero`). The norm formula holds along the improper filter as well,
where every family is null and Mathlib's `limsup` of a real family is `0`. For normed factors the
norm formula, along every filter, is `norm_mk_nullAddSubgroup`.

The API:

- The quotient map `ℓ∞(E) → ∏_F E_i` is a surjective additive map of norm at most `1`, with
  kernel `N_F`.
- If `‖[x]‖ < r`, then `[x]` has a representative `x′` with `‖x′_i‖ < r` at every index
  (`QuotientAddGroup.norm_lt_iff`), and `‖x_i‖ < r` for `F`-most `i`. If `‖x_i‖ ≤ r` for `F`-most
  `i`, then `‖[x]‖ ≤ r`.

*Needs:* §1.1; Mathlib `QuotientAddGroup.norm_mk`, `QuotientAddGroup.norm_lt_iff`,
`QuotientAddGroup.norm_mk_eq_zero`, `Filter.eventually_lt_of_limsup_lt`.

**Checks.**

- *The infimum matters.* Along the cofinite filter on `ℕ`, `x = (2, 1, 1, 1, …)` has
  `‖x‖_∞ = 2` and `‖[x]‖ = 1`; the representative `x + (−1, 0, 0, …) = (1, 1, 1, …)` attains it. A
  norm defined as the sup norm of a fixed representative would give `2`.
- *Seminormed factors.* For `E_i = ℝ²` with `‖(a, b)‖ = |a|`, the class of a family depends only
  on its first coordinates, and `[(a_i, b_i)] ↦ [a_i]` is an isometric isomorphism onto `∏_F ℝ`.

### 1.3 Representatives and change of filter

Prove:

- Two bounded families that agree for `F`-most `i` have the same class (for metric ultraproducts,
  GLG22, §2.1, p. 2). More generally, if `‖x_i − y_i‖ ≤ ε_i` for `F`-most `i`, then
  `‖[x] − [y]‖ ≤ limsup_F ε_i` for every real family `ε` bounded for `F`-most `i`.
- *Families bounded on a member of `F`.* If `sup_{i∈S} ‖x_i‖ < ∞` for some `S ∈ F`, then every
  bounded family that agrees with `x` on a member of `F` has the same class; write `[x]` for it.
  This class does not depend on `S` nor on the values off `S`, and it is additive in `x`. So
  `∏_F E_i` is also the quotient of the group of families bounded on a member of `F` by those whose
  norms tend to `0` along `F`: every class is such an `[x]`, and `[x] = [y]` exactly when
  `‖x_i − y_i‖ → 0` along `F`, since `‖[x] − [y]‖ = limsup_F ‖x_i − y_i‖` (§1.2).
- *Near representatives.* If `x` represents `ξ` and `‖ξ − ξ′‖ < ε`, then `ξ′` has a representative
  `x′` with `‖x_i − x′_i‖ < ε` at every index.
- *Restriction to a member.* Let `S ∈ F` and let `F_S` be the filter on `S` of the sets `S ∩ A`,
  `A ∈ F` (Mathlib `Filter.comap` of the inclusion). Restricting families to `S` induces an
  isometric isomorphism of `∏_F E_i` onto the reduced product of `(E_i)_(i∈S)` along `F_S`; its
  inverse extends a family by `0` off `S`. `F_S` is proper, an ultrafilter when `F` is one, and
  countably incomplete when `F` is. So a hypothesis on the factors for `F`-most `i` may be read as
  a hypothesis at every index of `S`, for a suitable member `S`.
- *Change of filter.* If `F ≤ G`, the identity of `ℓ∞(E)` induces a surjective additive map
  `∏_G E_i → ∏_F E_i` of norm at most `1`; these maps compose, and for `G = ⊤` it is the quotient
  map of §1.2 read modulo the families of norm `0` at every index.

OAI26lib proves a form along ultrafilters for seminormed commutative rings with `‖1‖ ≤ 1`: its
ultraproduct is the separation quotient of the families bounded on a member of `U` under
`lim_U ‖x_i‖`, in Analysis/Nonarchimedean/Ultraproduct/Basic.lean (EventuallyNormBounded,
boundedSubring, Ultraproduct, Ultraproduct.mk, Ultraproduct.norm_mk, Represents.congr).

*Needs:* §§1.1 and 1.2; Mathlib `Filter.comap`.

**Checks.**

- Along the cofinite filter on `ℕ`, the family equal to `i` for `i ≤ 10` and to `0` after has
  class `0`: it is bounded on the member `{i > 10}`, where it vanishes.
- The family `(i·[i even])_i` is bounded on no member of the cofinite filter and has no class; it
  is bounded on a member of every ultrafilter that contains the odd numbers.

### 1.4 Completeness for complete factors

Prove: if `E_i` is complete for `F`-most `i`, then `∏_F E_i` is complete (HEI80, Definition 2.1,
pp. 74–75, for Banach spaces along ultrafilters). Route: it suffices
that every sequence `ξ_n` with `‖ξ_n − ξ_(n+1)‖ < 2^(−n)` converges (Mathlib
`Metric.complete_of_convergent_controlled_sequences`). By near representatives (§1.3) choose
representatives `x^n` with `‖x^n_i − x^(n+1)_i‖ < 2^(−n)` at every index. At the indices of a
member `S` of `F` at which `E_i` is complete the sequence `(x^n_i)_n` has a limit `x_i` with
`‖x^n_i − x_i‖ ≤ 2^(1−n)`; put `x_i = 0` off `S`. Then `x` is bounded and
`‖ξ_n − [x]‖ ≤ 2^(1−n)`. For normed factors this is `completeSpace_of_eventually_completeSpace`.
BBHU08, Proposition 5.3, has the case of complete bounded metric structures along any
ultrafilter. OAI26lib proves the case of complete seminormed commutative rings with `‖1‖ ≤ 1` at
every index, along any ultrafilter, in Analysis/Nonarchimedean/Ultraproduct/Completeness.lean (the
instance CompleteSpace of Ultraproduct).

*Needs:* §§1.2 and 1.3, and §1.6 for a Check; Mathlib
`Metric.complete_of_convergent_controlled_sequences`.

**Checks.**

- Along the principal ultrafilter at `0`, the reduced product of copies of `ℚ` is `ℚ` (§1.6),
  which is not complete.
- Completeness of the factors is sufficient, not necessary: `ℓ∞(ℚ)/c₀(ℚ)` is complete, since a
  sequence with `‖ξ_n − ξ_(n+1)‖ < 2^(−n)` has representatives as in the route, and the family
  `x_i = x^i_i` represents its limit.

### 1.5 Maps induced by uniform families

Let `E_i` and `E′_i` be seminormed abelian groups. A family of maps `t_i : E_i → E′_i` is
*uniform on bounded sets* if for every `R ≥ 0` there is `M` with `‖t_i(y)‖ ≤ M` for all `i` and all
`‖y‖ ≤ R`, and for every `ε > 0` there is `δ > 0` with `‖t_i(y) − t_i(y′)‖ < ε` for all `i` and all
`‖y‖, ‖y′‖ ≤ R` with `‖y − y′‖ < δ`. It is *Lipschitz on bounded sets* if moreover for every `R`
one `L` gives `‖t_i(y) − t_i(y′)‖ ≤ L‖y − y′‖` for all `i` on the `R`-balls. Prove:

- *Finite products.* For finitely many families `E^1_i, …, E^d_i`, the map
  `[(y^1_i, …, y^d_i)] ↦ ([y^1], …, [y^d])` is an isometric isomorphism from the reduced product of
  the products `E^1_i × ⋯ × E^d_i`, with the max norm, onto the product of the reduced products
  (Mathlib `limsup_max`). Families of maps in several variables are read through it.
- *Induced maps.* A family `(t_i)` uniform on bounded sets induces a map
  `t : ∏_F E_i → ∏_F E′_i` with `t([x]) = [(t_i(x_i))_i]` (HEI80, Definition 2.2, p. 75, for
  bounded families of operators along ultrafilters), well defined, bounded on the open
  `R`-ball by the bound `M` for `R`, and uniformly continuous there: if `δ` is the family's modulus
  for `R` and `ε/2`, then `‖t(ξ) − t(ξ′)‖ ≤ ε/2 < ε` for `ξ, ξ′` in that ball with
  `‖ξ − ξ′‖ < δ`; Lipschitz with constant `L` there if the family is Lipschitz on bounded sets.
  The map depends only on the `t_i` for `F`-most `i`. Route: representatives with `‖x_i‖ < R` and
  `‖x′_i‖ < R` at every index (§1.2) have `‖x_i − x′_i‖ < δ` for `F`-most `i` (§1.1), and a
  `limsup` of numbers below `ε/2` is at most `ε/2`, not below it.
- *Coordinatewise computation.* Composites of uniform families are uniform and induce the
  composites, the identities induce the identity, and a bounded family of constant maps induces
  the constant map with the class of the constants as value. Addition, negation and the norm are
  Lipschitz on bounded sets, so terms built from them and from induced maps are computed
  coordinatewise.

*Needs:* §§1.1, 1.2 and 1.3; Mathlib `limsup_max`.

**Checks.**

- *One modulus is needed.* On `ℝ`, the maps `t_i(y) = (i + 1)y` are each Lipschitz but not with
  one constant. Along the cofinite filter on `ℕ`, `(1/(i + 1))_i` and `0` have one class while their
  images `(1)_i` and `0` do not: no map is induced.
- *One bound is needed.* The constant maps `t_i(y) = i` send bounded families to unbounded ones.
- *The modulus for `ε` is not inherited.* Let `h(y) = min(max(y, 0), 1)` on `ℝ` and
  `t_i = (1 − 1/(i + 2))h`. The family is bounded by `1` and `1`-Lipschitz, and `δ = 2` is a common
  modulus for `ε = 1` on every ball, every difference of values being below `1`. Along the cofinite
  filter on `ℕ`, `t` fixes the classes of the constant families `0` and `1`, since
  `1 − 1/(i + 2) → 1`: inputs at distance `1 < 2` in the open `2`-ball have images at distance `1`,
  not below `1`.

### 1.6 Special filters and the comparison with ℓ∞

Prove:

- *The top filter.* For `I` nonempty and `F = ⊤`, `‖[x]‖ = sup_i ‖x_i‖`
  (`Filter.limsup_top_eq_ciSup`), and `N_⊤` consists of the families with `‖x_i‖ = 0` at every
  index. When every `E_i` is a normed group, `∏_⊤ E_i` is isometrically isomorphic to Mathlib's
  `lp E ∞`, linearly over `𝕜` when the `E_i` are normed `𝕜`-spaces.
- *Principal filters.* For `∅ ≠ S ⊆ I`, restriction to `S` is an isometric isomorphism
  `∏_(𝓟 S) E_i ≅ ∏_⊤ (E_i)_(i∈S)`: the norm is the sup over `S`. In particular for
  `F = pure i₀`, `[x] ↦ x_(i₀)` is an isometric isomorphism onto the metric quotient of `E_(i₀)`
  (Mathlib `SeparationQuotient`), and onto `E_(i₀)` itself when it is a normed group (HEI80, p. 75,
  for trivial ultrafilters).
- *Finite index sets.* On a finite `I` every proper filter is `𝓟 S` for the intersection `S` of
  its members, which is a member; every ultrafilter is `pure i₀` (Mathlib
  `Ultrafilter.eq_pure_of_finite`).
- *The cofinite filter.* `N_F` is the group `c₀(E)` of families with `‖x_i‖ → 0` along the
  cofinite filter, and `∏_F E_i = ℓ∞(E)/c₀(E)`. For normed rings this is Tau Ceti's quotient of
  `lp B ∞` by its `c₀` ideal `lp.c0Ideal B`, whose quotient norm Tau Ceti computes as the
  `limsup` (`lp.norm_mk_c0Ideal`).
- *Separation quotients.* For seminormed `E_i`, let `q_i` be the map from `E_i` onto its metric
  quotient (Mathlib `SeparationQuotient`), a normed group, and a normed ring when `E_i` is a
  seminormed ring. Sending `[x]` to `[(q_i(x_i))]` is an isometric isomorphism from `∏_F E_i` onto
  the reduced product of the metric quotients, a ring isomorphism for seminormed rings, since
  `‖q_i(y)‖ = ‖y‖` and every bounded family of the quotients lifts to a bounded family with the
  same norms.

*Needs:* §§1.2 and 1.3, and §2.1 for the clauses on rings; Mathlib `Filter.limsup_top_eq_ciSup`,
`lp`, `SeparationQuotient`, `LinearIsometryEquiv`, `Ultrafilter.eq_pure_of_finite`; Tau Ceti
`lp.c0Ideal`, `lp.norm_mk_c0Ideal`.

**Checks.**

- *A principal filter is not one factor.* For `I = {0, 1}` and `F = ⊤ = 𝓟 {0, 1}`, the class of
  `(3, 4)` in `∏_F ℝ` has norm `4 = max(3, 4)`; only `pure 0` and `pure 1` give one factor, with
  norms `3` and `4`.
- *Top versus cofinite.* On `ℕ`, `(1/(n + 1))_n` has norm `1` in `∏_⊤ ℝ = ℓ∞` and norm `0` in
  `ℓ∞/c₀`.
- *Agreement with the library's `c₀`.* For normed rings along the cofinite filter on any index
  set, the null families are exactly the members of Tau Ceti's `c₀` ideal of the bounded product,
  and both norm formulas give `limsup`. A null ideal defined by `‖x_i‖ → 0` along the top filter
  would instead contain only `0`: `(1/(n + 1))_n` is in the `c₀` ideal but not in that one.
- *Seminormed factors.* For `E_i = ℝ²` with `‖(a, b)‖ = |a|` the metric quotient is `ℝ`, and the
  isomorphism with the reduced product of the metric quotients is the map `[(a_i, b_i)] ↦ [a_i]`
  of §1.2.

### Examples

`ℓ∞/c₀` of `ℝ`, of `ℚ` and of `ℝ²` with the seminorm `|a|`; the reduced products along `⊤`, along
`𝓟 {0, 1}` and along the principal ultrafilters on a three-element set; ultrapowers of `ℝ`.

### Dependencies

1.1 uses Mathlib's filters, `limsup` and group seminorms, and Tau Ceti's closedness of the null
families in `lp E ∞`. 1.2 uses 1.1 and Mathlib's quotient norms. 1.3 uses 1.1 and 1.2. 1.4 uses
1.2, 1.3, Mathlib's criterion by controlled sequences and, for a Check, 1.6. 1.5 uses 1.1, 1.2
and 1.3. 1.6 uses 1.2, 1.3, 2.1 for its clauses on rings, Mathlib's `lp` and separation
quotient, and Tau Ceti's `c₀` ideal.

## Layer 2: Rings, modules, algebras and bounded maps

### 2.1 Rings

Let `R_i` be non-unital seminormed rings. Bounded families are closed under coordinatewise
products, since `‖x_i y_i‖ ≤ ‖x‖_∞ ‖y‖_∞`, and null families form a two-sided ideal of them.
Prove that `∏_F R_i` is a non-unital normed ring (Mathlib `NonUnitalNormedRing`) with
`[x][y] = [(x_i y_i)]`; that if the `R_i` are seminormed rings with `sup_i ‖1_{R_i}‖ < ∞`, it is a
normed ring (`NormedRing`) with unit `[1]` and `‖1‖ = limsup_F ‖1_{R_i}‖`; and that it is
commutative if `R_i` is commutative for `F`-most `i` (HEI80, Proposition 3.1(i), p. 76, for
Banach algebras along ultrafilters; DAW07, §1.1). Route: `ℓ∞(R)` is a non-unital seminormed ring
and `N_F` a closed two-sided ideal of it, so the quotient is a non-unital normed ring by Tau Ceti's
`TwoSidedIdeal.Quotient.nonUnitalNormedRing`, and a normed ring by
`TwoSidedIdeal.Quotient.normedRing` in the unital case. Multiplication is Lipschitz on bounded
sets, `‖xy − x′y′‖ ≤ R(‖x − x′‖ + ‖y − y′‖)` on the `R`-balls, so §1.5 computes ring identities
coordinatewise; the formula for `‖1‖` is §1.2.

OAI26lib proves a form along ultrafilters for seminormed commutative rings with `‖1‖ ≤ 1`, with
the families bounded on a member of `U` in place of `ℓ∞(R)`, in
Analysis/Nonarchimedean/Ultraproduct/Basic.lean (boundedSubring, the instance NormedCommRing of
Ultraproduct).

For normed rings `B_i`, `ℓ∞(B)` is Mathlib's non-unital normed ring `lp B ∞` and the null families
form its two-sided ideal `nullIdeal B F`, closed by the instance `isClosed_nullIdeal` (Tau Ceti
`lp.isClosed_setOf_tendsto_norm`); the reduced product is the quotient ring
`lp B ∞ ⧸ nullIdeal B F`. When the identities have bounded norm, `sup_i ‖1_{B_i}‖ < ∞` (in
Mathlib's terms `h1 : Memℓp (1 : ∀ i, B i) ∞`), `inftyRingOfMemℓp B h1` is the ring structure of
`lp B ∞` whose identity is the family of identities, and with it the quotient is a ring with unit
`[1]` (Tau Ceti `TwoSidedIdeal.Quotient.ring`). It is Mathlib's `lp.inftyRing` when `‖1‖ = 1` at
every index, which that structure requires; the bound alone admits zero rings, where `‖1‖ = 0`,
and the rings `ℝ` with the norms `c_n|·|` of the Checks below.

The API:

- *A uniform constant suffices.* If the `R_i` are rings whose additive groups are seminormed with
  `‖xy‖ ≤ C‖x‖‖y‖` for one `C`, then `∏_F R_i` is a ring with `‖ξη‖ ≤ C‖ξ‖‖η‖`, so `C·‖·‖` is a
  submultiplicative norm on it.

*Needs:* §§1.2 and 1.5; Mathlib `NonUnitalNormedRing`, `NormedRing`, `limsup_mul_le`, `lp`,
`Memℓp`, `Memℓp.infty_mul`, `Subring`, `TwoSidedIdeal`; Tau Ceti
`TwoSidedIdeal.Quotient.nonUnitalNormedRing`, `TwoSidedIdeal.Quotient.normedRing`,
`TwoSidedIdeal.Quotient.ring`, `lp.isClosed_setOf_tendsto_norm`.

**Checks.**

- *The norm of `1` is a limsup.* Let `R_n = ℝ` with `‖x‖ = c_n|x|`, `c_n = 1` for even `n` and
  `c_n = 2` for odd `n`; each is a normed ring, since `c|xy| ≤ c²|x||y|` for `c ≥ 1`. Along the
  cofinite filter `‖1‖ = 2`; along an ultrafilter that contains the even numbers `‖1‖ = 1`.
- *A bound on `‖1‖` is needed for a unit.* Let `R_n = ℝ` with `‖x‖ = (n + 1)|x|`. Along the
  cofinite filter `[(1/(n + 1))_n]` has norm `1`, so the reduced product is not `0`, but every
  product vanishes: `‖x_n y_n‖ = ‖x_n‖‖y_n‖/(n + 1) → 0`. A nonzero ring with zero multiplication
  has no unit.

### 2.2 Modules and algebras

Prove:

- *Modules over reduced products of rings.* If `A_i` are seminormed rings with
  `sup_i ‖1_{A_i}‖ < ∞` and `M_i` are seminormed abelian groups that are `A_i`-modules with
  `‖a·m‖ ≤ ‖a‖‖m‖`, then `∏_F M_i` is a `∏_F A_i`-module with `[a]·[m] = [(a_i·m_i)]` and
  `‖α·μ‖ ≤ ‖α‖‖μ‖`.
- *A fixed ring of scalars.* If a seminormed ring `k` acts on every `E_i` with
  `‖c·x‖ ≤ ‖c‖‖x‖` (Mathlib `IsBoundedSMul`), then `∏_F E_i` is a `k`-module with the same bound;
  if `‖c·x‖ = ‖c‖‖x‖` in `E_i` for `F`-most `i` (`NormSMulClass`), the equality holds in `∏_F E_i`.
- *Algebras.* Let `k` be a seminormed commutative ring with `‖1‖ ≤ 1` (Conventions), for instance
  `ℤ` with the absolute value. Seminormed `k`-algebras `A_i` (`Algebra k A_i` with
  `IsBoundedSMul k A_i`) with `sup_i ‖1_{A_i}‖ < ∞` give a `k`-algebra `∏_F A_i` that is a normed
  ring with `‖c·ξ‖ ≤ ‖c‖‖ξ‖`, with algebra map `c ↦ [(c·1_{A_i})]`, the family `(c·1_{A_i})` being
  bounded by `‖c‖ sup_i ‖1_{A_i}‖`. If moreover `A_i` is complete for `F`-most `i`, so is
  `∏_F A_i` (§1.4): reduced products of Banach algebras are Banach algebras. Over a normed field
  `k`, where Mathlib bundles the algebra structure and the bound as `NormedAlgebra k A_i`, normed
  spaces give a normed space (`NormedSpace`) and normed algebras a normed algebra.

(HEI80, Proposition 3.1(i), p. 76; DAW07, §1.1; MIH26, Proposition 2.7(1), p. 10.) For the
algebras, the `k`-algebra structure of the quotient of `ℓ∞(A)` by the two-sided ideal `N_F` is Tau
Ceti's `TwoSidedIdeal.Quotient.algebra`, the bound passing by the clause on a fixed ring of
scalars; over a normed field its normed algebra structure is Tau Ceti's
`TwoSidedIdeal.Quotient.normedAlgebra`.

*Needs:* §§1.4, 1.5 and 2.1; Mathlib `SeminormedCommRing`, `Algebra`, `IsBoundedSMul`,
`NormSMulClass`, `NormedSpace`, `NormedAlgebra`; Tau Ceti `TwoSidedIdeal.Quotient.algebra`,
`TwoSidedIdeal.Quotient.normedAlgebra`.

**Checks.**

- In `ℓ∞/c₀` of `ℝ`, `‖2·[x]‖ = 2‖[x]‖`, and `[(1, 0, 1, 0, …)]` and `[(0, 1, 0, 1, …)]` are linearly
  independent: no combination `a[x] + b[y]` with `(a, b) ≠ 0` has norm `0`, its norm being
  `max(|a|, |b|)`.

### 2.3 Bounded additive maps and operator norms

Let `T_i : E_i → E′_i` be additive with `‖T_i x‖ ≤ C_i‖x‖` for real constants `C_i ≥ 0` with
`sup_i C_i < ∞` (bounded families of Mathlib `NormedAddGroupHom`;
`NormedAddGroupHom.opNorm_le_bound` asks for a nonnegative bound). Prove that
`T([x]) = [(T_i x_i)]` is a bounded additive map with
`‖T‖ ≤ limsup_F C_i` (HEI80, Definition 2.2, p. 75). Prove further:

- *Functoriality.* Composites induce composites and identities the identity; `T` depends only on
  the `T_i` for `F`-most `i`.
- *Properties that pass.* If for `F`-most `i` the `T_i` are `𝕜`-linear, of norm at most `1`, norm
  preserving, or multiplicative maps of rings with `T_i(1) = 1`, so is `T`.
- *Biadditive maps.* Biadditive `B_i : E_i × E′_i → E″_i` with `‖B_i(x, y)‖ ≤ C‖x‖‖y‖` for one
  `C ≥ 0` induce a biadditive `B` with `‖B(ξ, η)‖ ≤ C‖ξ‖‖η‖`, bilinear when the `B_i` are.
- *The operator norm.* Let `𝕜` be a nontrivially normed field, `E_i` and `E′_i` seminormed
  `𝕜`-spaces and `T_i` continuous linear maps with `sup_i ‖T_i‖ < ∞`. Then
  `‖T‖ = limsup_F ‖T_i‖`, and `[(T_i)] ↦ T` is a linear isometric embedding of the reduced product
  of the spaces of operators into the space of continuous linear maps
  `∏_F E_i → ∏_F E′_i` (HEI80, p. 75, and DAW07, §1.1, along ultrafilters). Route for `≥`: let
  `L = limsup_F ‖T_i‖`. If `L = 0`, `‖T‖ ≥ 0` is the claim. If `L > 0`, let `0 < ε < L/2` and `S`
  the set of `i` with `‖T_i‖ > L − ε`, which meets every member of `F`. For `i ∈ S` choose `x_i`
  with `‖T_i x_i‖ > (L − 2ε)‖x_i‖`; as `L − 2ε > 0`, this forces `‖x_i‖ ≠ 0`. Rescale `x_i` by a
  power of a scalar `c` with `‖c‖ > 1` so that `‖c‖^(−1) ≤ ‖x_i‖ ≤ 1` (Mathlib
  `rescale_to_shell_semi_normed`, for a vector of nonzero seminorm); put `x_i = 0` off `S`. Then
  `0 < ‖[x]‖ ≤ 1` (`Filter.le_limsup_of_frequently_le`), and `‖T_i x_i‖ ≥ (L − 2ε)‖x_i‖` at every
  index gives `‖T[x]‖ ≥ (L − 2ε)‖[x]‖`.

OAI26lib proves the construction and functoriality for contractive ring homomorphisms between
seminormed commutative rings with `‖1‖ ≤ 1`, along ultrafilters, in
Analysis/Nonarchimedean/Ultraproduct/Map.lean (map, map_isometry, map_id, map_comp, map_congr).

*Needs:* §§1.5 and 2.2; Mathlib `NormedAddGroupHom`, `NormedAddGroupHom.opNorm_le_bound`,
`ContinuousLinearMap`, `rescale_to_shell_semi_normed`, `limsup_mul_le`,
`Filter.le_limsup_of_frequently_le`.

**Checks.**

- *The constants are nonnegative.* For zero groups, zero maps and `C_i = −1`, the bound
  `‖T_i x‖ ≤ C_i‖x‖` reads `0 ≤ 0`, but `‖T‖ = 0` is not at most `limsup_F C_i = −1`.
- *Scalars are needed for the norm formula.* Let `E_n = ℤ` with `‖m‖ = (n + 1)|m|` and `T_n` the
  identity, of norm `1`. A bounded family has `x_n = 0` for large `n`, so along the cofinite filter
  the reduced product is `0` and `‖T‖ = 0 < 1 = limsup ‖T_n‖`.
- *One constant is needed for biadditive maps.* For `B_n(x, y) = (n + 1)xy` on `ℝ`, `(1/(n + 1))_n`
  is null while `B_n(1/(n + 1), 1) = 1`: no map is induced.

### 2.4 The diagonal and homomorphisms into reduced products

Prove:

- *The diagonal.* For a seminormed group `E`, `Δ(x) = [(x)_i]` is an isometric additive map
  `E → ∏_F E` for every proper `F` (`Filter.limsup_const`; GLG22, Fact 2.1(d), p. 3, along
  ultrafilters): a ring homomorphism for seminormed rings and `𝕜`-linear for seminormed
  `𝕜`-spaces. A bounded family `y` represents `Δ(x)` exactly when `‖y_i − x‖ → 0` along `F`.
- *Families of homomorphisms.* Ring homomorphisms `f_i : A → R_i` from a ring `A` with
  `sup_i ‖f_i(a)‖ < ∞` for every `a` induce a ring homomorphism `A → ∏_F R_i`, `a ↦ [(f_i(a))]`,
  of norm at most `1` when `A` is seminormed and every `f_i` is; `Δ` is the case `f_i = id`.
  Likewise additive maps or module maps `f_i : A → E_i` of norm at most `1` from one seminormed
  group or module `A` induce `a ↦ [(f_i(a))]`, of norm at most `1`: it is the composite of `Δ`
  with the map of §2.3 induced by the `f_i` with `C_i = 1`. In each case the induced map is norm
  preserving when `f_i` is for `F`-most `i`.
- *Seminorms from families.* If `N_i` are ring seminorms on a ring `A` (Mathlib `RingSeminorm`)
  with `sup_i N_i(a) < ∞` for every `a`, then `a ↦ limsup_F N_i(a)` is a ring seminorm, power
  multiplicative or nonarchimedean when the `N_i` are; it is the pullback of the norm of
  `∏_F (A, N_i)` along the induced homomorphism. Multiplicativity is treated in §3.4.

OAI26lib proves the first two statements for contractive ring homomorphisms between seminormed
commutative rings with `‖1‖ ≤ 1`, along ultrafilters:
Analysis/Nonarchimedean/Ultraproduct/Map.lean (ofFamily, ofFamily_isometry, diagonal,
diagonal_isometry, diagonal_represents_iff).

*Needs:* §§1.2, 2.1 and 2.3; Mathlib `Filter.limsup_const`, `RingSeminorm`, `IsPowMul`.

**Checks.**

- `Δ : ℝ → ℓ∞/c₀` is not onto: `[((−1)^n)_n]` is at distance `1 + |x| ≥ 1` from `Δ(x)`, since
  `limsup |(−1)^n − x| = max(|1 − x|, |1 + x|) = 1 + |x|`.

### 2.5 Norm properties that pass along every filter

Prove that the following pass from `F`-most `i` to `∏_F E_i` (HEI80, Proposition 3.1(ii), p. 76,
for C*-algebras, and DAW07, §1.1, along ultrafilters):

- `‖1‖ ≤ 1`, and `‖1‖ = 1` (Mathlib `NormOneClass`), for rings with `sup_i ‖1_{R_i}‖ < ∞`.
- *Identities.* If `t_i(y) = s_i(y)` for all `y` and `F`-most `i`, where `(t_i)` and `(s_i)` are
  families uniform on bounded sets in several variables (in particular terms in the ring, module
  and algebra operations with bounded parameters), then the induced maps agree (§1.5).
- The ultrametric inequality (`IsUltrametricDist`), by `limsup_max`.
- Power-multiplicativity of the norm, `‖x^n‖ = ‖x‖^n` for `n ≥ 1` (Mathlib `IsPowMul`), by
  `Monotone.map_limsup_of_continuousAt` applied to `t ↦ max(t, 0)^n`.
- *The C*-identity.* If the `R_i` are normed star rings whose involution preserves norms (Mathlib
  `NormedStarGroup`) and `‖x*x‖ = ‖x‖²` for `F`-most `i` (`CStarRing`), then `∏_F R_i` is a star
  ring with `[x]* = [(x_i*)]`, its involution preserves norms, and it satisfies the C*-identity:
  `‖[x]*[x]‖ = limsup_F ‖x_i*x_i‖ = limsup_F ‖x_i‖² = ‖[x]‖²`. For C*-algebras at every index this
  is also Tau Ceti's theorem that the quotient of a C*-algebra by a closed two-sided ideal is one
  (`TwoSidedIdeal.Quotient.nonUnitalCStarAlgebra`); the statement here asks neither completeness
  nor the identity at every index.
- `‖c·x‖ = ‖c‖‖x‖` (§2.2).

No printed source among the References states the passage of the ultrametric inequality or of
power-multiplicativity. OAI26lib proves, along ultrafilters for seminormed commutative rings with
`‖1‖ ≤ 1`, the passage of `‖1‖ ≤ 1`, of `‖1‖ = 1` and of the ultrametric inequality, in
Analysis/Nonarchimedean/Ultraproduct/Basic.lean (the instances NormOneLeOne, NormOneClass and
IsUltrametricDist of Ultraproduct); and, along every filter, that the limsup seminorm of bounded
families of ultrametric power-multiplicative algebras over a normed field is ultrametric and
power-multiplicative, in NumberTheory/RankCircuits/Virtual/Profiles.lean (Bundle.yard).

*Needs:* §§1.5, 2.1 and 2.2; Mathlib `NormOneClass`, `IsUltrametricDist`, `limsup_max`,
`IsPowMul`, `Monotone.map_limsup_of_continuousAt`, `NormedStarGroup`, `CStarRing`; Tau Ceti
`TwoSidedIdeal.Quotient.nonUnitalCStarAlgebra`.

**Checks.**

- *Multiplicativity does not pass along every filter.* In `ℓ∞/c₀` of `ℝ`, `x = [(1, 0, 1, 0, …)]`
  and `y = [(0, 1, 0, 1, …)]` have norm `1` and `xy = 0`: the reduced product of fields has zero
  divisors. Power-multiplicativity holds there: `x^n = x` and `‖x^n‖ = 1 = ‖x‖^n`.
- *The parallelogram law does not pass along every filter.* For the same `x, y`,
  `‖x + y‖² + ‖x − y‖² = 2`, while `2(‖x‖² + ‖y‖²) = 4`.

### 2.6 Units

Prove:

- (a) If `x_i` is a unit for `F`-most `i` and `‖x_i^(−1)‖` is bounded on a member of `F`, then
  `[x]` is a unit with inverse `[(x_i^(−1))]` (completed off that member, §1.3).
- (b) Suppose that for `F`-most `i`, `R_i` is a complete normed ring with `‖1_{R_i}‖ ≤ 1`. If `[x]`
  is a unit of `∏_F R_i` and `b` represents its inverse, then for `F`-most `i`, `x_i` is a unit with
  `‖x_i^(−1)‖ ≤ 2‖b_i‖`. So the units of `∏_F R_i` are exactly the classes of (a). Route:
  `‖x_i b_i − 1‖` and `‖b_i x_i − 1‖` tend to `0` along `F`, so both are below `1/2` for `F`-most
  `i`; then `x_i b_i` and `b_i x_i` are units (Mathlib `Units.oneSub`,
  `NormedRing.inverse_one_sub`) with inverses of norm at most `‖1‖ − 1 + 2 ≤ 2`
  (`tsum_geometric_le_of_norm_lt_one`), and `x_i^(−1) = b_i (x_i b_i)^(−1)`.

For normed rings whose identities have bounded norm, with the ring structure `inftyRingOfMemℓp`
of §2.1 on `lp B ∞`, `isUnit_mk_nullIdeal_iff` states (a) and (b) together: if `B_i` is complete
with `‖1_{B_i}‖ ≤ 1` for `F`-most `i`, the class of `x` in `lp B ∞ ⧸ nullIdeal B F` is a unit
exactly when, for some `C` and `F`-most `i`, `x_i` is a unit with `‖x_i^(−1)‖ ≤ C`. Zero rings may
be among the factors.

No printed source among the References states (a) or (b). OAI26lib proves (a) and (b) together
along ultrafilters, (a) for seminormed commutative rings with `‖1‖ ≤ 1` and (b) for ultrametric
commutative normed rings with `‖1‖ ≤ 1` whose geometric series are summable, complete ones among
them, in Analysis/Nonarchimedean/Ultraproduct/Map.lean (Represents.isUnit,
Represents.isUnit_iff, Represents.inverse).

*Needs:* §§1.3 and 2.1; Mathlib `Units.oneSub`, `NormedRing.inverse_one_sub`,
`tsum_geometric_le_of_norm_lt_one`.

**Checks.**

- *Completeness is needed in (b).* In `ℝ[t]` with `‖f‖ = sup_(0≤t≤1) |f(t)|`, a normed ring with
  `‖1‖ = 1` that is not complete, the constant family `x_n = 1 − t/2` is a unit of the reduced
  product along the cofinite filter, with inverse represented by `b_n = Σ_(k<n) (t/2)^k`
  (`‖b_n‖ < 2` and `‖x_n b_n − 1‖ = 2^(−n)`), but no `x_n` is a unit of `ℝ[t]`.
- *Normed factors are needed in (b).* In `ℤ × ℝ` with the ring seminorm `‖(m, s)‖ = |s|`, complete
  and with `‖1‖ = 1`, the constant family `(2, 1)` has `‖(2, 1)(1, 1) − 1‖ = ‖(1, 0)‖ = 0`, so its
  class is a unit along every filter, but `(2, 1)` is not a unit.
- *Zero rings are allowed in (b).* Take a one-point index set, the principal ultrafilter at its
  point, and the zero ring, complete with `‖1‖ = 0 ≤ 1`. Both sides of (b) hold: the reduced
  product is the zero ring, whose one element is a unit, and `0` is a unit of the factor with
  inverse `0` of norm `0`, so `C = 0` serves. A hypothesis `‖1‖ = 1` (Mathlib `NormOneClass`) would
  exclude this factor, since it forces `1 ≠ 0`. The bound `‖1‖ ≤ 1` is asked at `F`-most indices
  only: with `R_n = ℝ` normed by `|·|` for even `n` and by `2|·|` for odd `n`, (b) applies along
  every filter containing the even numbers, the constant family `1` being a unit with
  `‖x_n^(−1)‖ = 1` at the even indices.

### Examples

`ℓ∞/c₀` of `ℝ`, `ℂ`, `M_n(ℂ)` and of `ℝ[t]` with the sup norm on `[0, 1]`; the rings `ℝ` with
rescaled norms `c_n|·|`; `ℤ × ℝ` with the seminorm of the second coordinate; the C*-algebras
`ℓ∞(A)/c₀(A)`.

### Dependencies

2.1 uses 1.2, 1.5, Tau Ceti's quotient rings and Tau Ceti's closedness of the null families. 2.2
uses 1.4, 1.5, 2.1 and Tau Ceti's quotient algebras. 2.3 uses 1.5 and 2.2. 2.4 uses 1.2, 2.1 and
2.3. 2.5 uses 1.5, 2.1, 2.2 and, for C*-algebras, Tau Ceti's quotient C*-algebras. 2.6 uses 1.3
and 2.1.

## Layer 3: Ultraproducts

Throughout this layer `U` is an ultrafilter on `I`; `∏_U E_i` is the metric ultraproduct, and the
ultrapower when the family is constant.

### 3.1 Limits along an ultrafilter

Prove that a real family bounded for `U`-most `i` has exactly one limit `lim_U` along `U`, equal to
its `limsup` and `liminf` along `U` (HEI80, Proposition 1.5, p. 74; Mathlib
`IsCompact.ultrafilter_le_nhds`, `Filter.Tendsto.limsup_eq`); that `lim_U` is additive,
multiplicative and monotone on such families and commutes with continuous maps `ℝ^m → ℝ`; and that
`‖[x]‖ = lim_U ‖x_i‖` and `d([x], [y]) = lim_U ‖x_i − y_i‖` (HEI80, p. 75; DAW07, §1.1; MIH26,
Proposition 2.7(2), p. 10).

The API:

- If `‖[x]‖ > r`, then `‖x_i‖ > r` for `U`-most `i`; if `‖x_i‖ ≥ r` for `U`-most `i`, then
  `‖[x]‖ ≥ r`. In particular if `[x] ≠ 0`, then `‖x_i‖ > ‖[x]‖/2` and `x_i ≠ 0` for `U`-most `i`.
- *Exact norms pass.* If `r_i = ‖y_i‖` with `y_i ∈ E_i` for `U`-most `i` (completed by `0`
  elsewhere) and `(r_i)` is bounded on a member of `U`, then the class `[y]` (§1.3) has norm
  `lim_U r_i`; along a proper filter `F` the same family gives `‖[y]‖ = limsup_F r_i` (§1.2). So
  if every positive real number is the norm of an element of `E_i` for `U`-most `i`, the same holds
  in `∏_U E_i`, for every `U`: take `r_i = r`.

OAI26lib proves these statements along ultrafilters for seminormed commutative rings with
`‖1‖ ≤ 1`: Analysis/Nonarchimedean/Ultraproduct/Basic.lean (Represents.norm, Represents.dist,
Represents.iff_tendsto_zero, Represents.eventually_norm_lt, Represents.eventually_ne_zero;
exists_norm_eq and the instance AllRadii of Ultraproduct for exact norms).

*Needs:* §§1.2 and 1.3, and §1.6 for a Check; Mathlib `Ultrafilter`,
`IsCompact.ultrafilter_le_nhds`, `Filter.Tendsto.limsup_eq`.

**Checks.**

- *Lower bounds need an ultrafilter.* Along the cofinite filter, `[(1, 0, 1, 0, …)]` has norm `1`,
  yet its representative vanishes at infinitely many `i`.
- *Exact norms, not approximate ones.* Let `E_i = ℚ` with the absolute value. Along a principal
  ultrafilter `∏_U ℚ = ℚ` (§1.6), and `√2`, a limit of norms of rationals, is not a norm there: a
  family `r_i = ‖y_i‖` has `lim_U r_i = r_(i₀)`, a rational. Along an ultrafilter on `ℕ` that is
  not principal, rationals `y_i → √2` give `‖[y]‖ = √2`.

### 3.2 Closed norm conditions

Let `(Φ_i)` be a family of real functions `Φ_i : E_i → ℝ` uniform on bounded sets (§1.5; `E_i` may
be a finite product of factors). Prove that `Φ_U([x]) = lim_U Φ_i(x_i)` is well defined, does not
depend on the representative, and is uniformly continuous on bounded sets; equivalently, `Φ_U` is
the map induced into `∏_U ℝ` followed by `[r] ↦ lim_U r_i`, which is an isometric ring isomorphism
`∏_U ℝ ≅ ℝ`. Prove that norms of maps induced by uniform families, and continuous functions
`φ : ℝ^m → ℝ` of finitely many uniform real families, are uniform real families. Then:

- *Closed conditions pass.* If `Φ_i ≥ 0` on `E_i` for `U`-most `i`, then `Φ_U ≥ 0` on `∏_U E_i`. In
  particular every condition `φ(‖t_1(a)‖, …, ‖t_m(a)‖) ≥ 0`, with `φ` continuous and the `t_j`
  terms, passes (FHS10, Proposition 4.3, p. 9, for ultrafilters on `ℕ` and formulas of continuous
  logic, of which this is the quantifier-free case; BBHU08, Theorem 5.4, Łoś's theorem for formulas
  of continuous logic on bounded metric structures, of which this is the quantifier-free universal
  case).
- *Multiplicative norms.* `‖xy‖ = ‖x‖‖y‖` for `U`-most `i` (Mathlib `NormMulClass`) passes.
  OAI26lib proves this for seminormed commutative rings with `‖1‖ ≤ 1` in
  Analysis/Nonarchimedean/Ultraproduct/Basic.lean (the instance NormMulClass of Ultraproduct).
- *The parallelogram law* `‖x + y‖² + ‖x − y‖² = 2‖x‖² + 2‖y‖²` passes.

*Needs:* §§1.5, 2.1 and 3.1, and §2.5 for a Check; Mathlib `NormMulClass`.

**Checks.**

- *Strict conditions do not pass.* Let `U` be an ultrafilter on `ℕ` that is not principal and
  `E_i = ℚ`. The uniform family `Φ_i(y) = |y − √2|` is positive on every factor, but `Φ_U` vanishes
  at the class of rationals tending to `√2`.
- Along the cofinite filter the parallelogram law and multiplicativity fail (§2.5, Checks); along
  every ultrafilter they hold.

### 3.3 Inner product spaces

Let `𝕜` be `ℝ` or `ℂ` (Mathlib `RCLike`) and `E_i` inner product spaces over `𝕜`
(`InnerProductSpace`). Prove that `∏_U E_i` is an inner product space with
`⟨[x], [y]⟩ = lim_U ⟨x_i, y_i⟩`, and a Hilbert space when `E_i` is complete for `U`-most `i`.
Route: the parallelogram law passes (§3.2), so Mathlib's `InnerProductSpace.ofNorm` applies to the
normed `𝕜`-space of §2.2; by polarisation its inner product is the limit of the inner products.
GLG22 uses the case of the finite-dimensional spaces `ℓ_2^(n_i)` along a countably incomplete
ultrafilter (proof of Proposition 6.2, p. 12).

*Needs:* §§1.4, 2.2 and 3.2, and §§2.4 and 2.5 for Checks; Mathlib `RCLike`, `InnerProductSpace`,
`InnerProductSpace.ofNorm`.

**Checks.**

- Let `(e_n)` be an orthonormal sequence in a Hilbert space `H` and `U` an ultrafilter on `ℕ` that
  is not principal. The class `[e]` has norm `1` and `⟨[e], Δ(h)⟩ = lim_U ⟨e_n, h⟩ = 0` for every
  `h ∈ H`, by Bessel's inequality.
- Along the cofinite filter `ℓ∞/c₀` of `ℝ` is not an inner product space (§2.5, Checks).

### 3.4 Division rings, fields and characteristic

Prove (HL22, Theorem 3.6, p. 12, describes the ultraproduct of metric valued fields as a valued
field):

- If `R_i` is a normed division ring for `U`-most `i` (Mathlib `NormedDivisionRing`), `∏_U R_i` is
  a normed division ring; normed fields give a normed field (`NormedField`). For `[x] ≠ 0` the
  family `(x_i^(−1))` is bounded on a member of `U` and `[x]^(−1) = [(x_i^(−1))]` (§1.3); the
  inverse of `0` is `0`. Route: for `[x] ≠ 0`, `‖x_i^(−1)‖ < 2/‖[x]‖` for `U`-most `i` (§3.1), so
  §2.6(a) applies; the norm is multiplicative by §3.2.
- Valued fields give a valued field (§2.5); trivially normed fields, in which every nonzero element
  has norm `1`, give a trivially normed field.
- If the normed division rings `R_i` have characteristic `p > 0` for `U`-most `i` (Mathlib
  `CharP`), so has `∏_U R_i`: `p·1 = 0` in those factors, and for `0 < n < p` the element `n·1`
  has norm `1` there, its `(p − 1)`-st power being `1`.
- *Limits of multiplicative seminorms.* If `N_i` are multiplicative ring seminorms on a ring `A`
  (`MulRingSeminorm`) with `sup_i N_i(a) < ∞` for every `a`, then `a ↦ lim_U N_i(a)` is a
  multiplicative ring seminorm.

For normed division rings at every index, `nontrivial_normMulClass_isUnit_ultraproduct` states the
first clause: `lp K ∞ ⧸ nullIdeal K U` is nonzero, its norm is multiplicative, and its nonzero
elements are units. For normed fields the quotient ring is commutative, so it is then a field.

OAI26lib proves the clause on normed fields along ultrafilters, with the inverse formula, in
Analysis/Nonarchimedean/Ultraproduct/Basic.lean (isField, the instance NormedField of
Ultraproduct, Represents.inv).

*Needs:* §§1.3, 2.4, 2.5, 2.6, 3.1 and 3.2; Mathlib `NormedDivisionRing`, `NormedField`, `CharP`,
`MulRingSeminorm`.

**Checks.**

- *The inverse formula needs `[x] ≠ 0`.* Along an ultrafilter on `ℕ` that is not principal,
  `x_i = 1/(i + 1)` represents `0`, whose inverse is `0`, while `x_i^(−1) = i + 1` is bounded on no
  member of `U` and has no class. The constant family `2` has inverse class `[(1/2)]`.
- *Nontriviality does not pass.* Let `U` be an ultrafilter on the primes that is not principal and
  `K_p = ℚ_p`. A bounded family has `|x_p| ∈ {0} ∪ p^ℤ` bounded, so `|x_p|` is at most `1/p` or
  equal to `1` for `U`-most `p`: every nonzero element of `∏_U ℚ_p` has norm `1`.
- *Characteristic `0` does not pass.* Let `K_i = ℚ` with the absolute value `|x|_p^(i+1)` and `U`
  an ultrafilter on `ℕ` that is not principal. Then `‖[p]‖ = lim_U p^(−(i+1)) = 0`, so `∏_U K_i`
  has characteristic `p`.
- *Limits of absolute values need not be absolute values.* On `A = ℤ` the absolute values
  `N_i = |·|_p^(i+1)` are bounded by `1`, and `lim_U N_i` is `1` off `pℤ` and `0` on `pℤ`: a
  multiplicative seminorm that is not a norm.

### 3.5 Countably complete ultrafilters

Let `U` be countably complete (`CountableInterFilter U`), for instance principal. Prove:

- Every family is bounded for `U`-most `i`, so every family has a class (§1.3).
- The norm is attained: `‖[x]‖ = ‖x_i‖` for `U`-most `i`; so `[x] = 0` exactly when `‖x_i‖ = 0` for
  `U`-most `i`.
- Hence for normed factors, sending the germ of a family along `U` (an element of Mathlib's
  `Filter.Product` of the `E_i`) to its class is a bijection onto `∏_U E_i` that computes sums
  coordinatewise, and products for rings; for seminormed factors two families have the same class
  exactly when `‖x_i − y_i‖ = 0` for `U`-most `i`.

(MIH26, Corollary 2.8, pp. 10–11, for nonarchimedean Banach spaces; HL22, Lemma 3.7(1), p. 12, for
valued fields.) Route: if every set `{i : ‖x_i‖ > n}` were in `U`, so would be their empty
intersection; and the sets `{i : |‖x_i‖ − ‖[x]‖| < 1/k}` of `U` have their intersection in `U`
(Mathlib `countable_iInter_mem`).

*Needs:* §§1.3, 2.1 and 3.1; Mathlib `CountableInterFilter`, `countable_iInter_mem`,
`Filter.Product`.

**Checks.**

- Along the principal ultrafilter at `3` the family `(i)_i` of reals has class of norm `3`,
  attained at `i = 3`. Along an ultrafilter on `ℕ` that is not principal, `(1/(i + 1))_i` has class
  `0` but no term `0`, and `(i)_i` has no class.

### 3.6 The algebraic ultraproduct and its finite part

Let `R_i` be seminormed rings with `sup_i ‖1_{R_i}‖ < ∞`, and let `R*` be the algebraic
ultraproduct: the product ring modulo the two-sided ideal of families that vanish for `U`-most `i`
(for a constant family `R` this is Mathlib's ring `Filter.Germ U R`; Mathlib's `Filter.Product`
carries no ring structure for dependent families). Prove:

- The classes of families bounded for `U`-most `i` form a subring `R*_fin`; those with
  `‖x_i‖ → 0` along `U` form a two-sided ideal `R*_inf` of `R*_fin`; and sending the class of a
  family in `R*_fin` to its class in `∏_U R_i` (§1.3) induces a ring isomorphism
  `R*_fin/R*_inf ≅ ∏_U R_i`.
- If `R_i` is a normed division ring for `U`-most `i`, then `R*` is a division ring, for every
  nonzero `x ∈ R*` either `x` or `x^(−1)` lies in `R*_fin`, `R*_fin` is a local ring with maximal
  ideal `R*_inf`, and its residue division ring is `∏_U R_i`. For normed fields, `R*_fin` is a
  valuation subring of the field `R*` (Mathlib `ValuationSubring`) with maximal ideal `R*_inf` and
  residue field `∏_U K_i` (Mathlib `IsLocalRing.ResidueField`) (HL22, Theorem 3.6, p. 12, for
  metric valued fields, where the metric ultraproduct is the residue field of the coarsening of the
  valuation of `R*` by its finite part).
- If `U` is countably complete, `R*_fin = R*`, and `R*_inf = 0` for normed factors (§3.5; HL22,
  Lemma 3.7(1), p. 12).

*Needs:* §§1.3, 2.1, 3.1, 3.4 and 3.5; ArcTopologyAndDescent §3.6 for a Check; Mathlib
`Filter.Germ`, `RingCon`, `ValuationSubring`, `IsLocalRing.ResidueField`.

**Checks.**

- *Agreement with the hyperreals.* For `R_i = ℝ` and `U = Filter.hyperfilter ℕ`, `R*` is Mathlib's
  `Hyperreal`, `R*_fin` its finite elements (Mathlib `ArchimedeanClass.FiniteElement`), `R*_inf`
  its infinitesimals, and the residue map to `∏_U ℝ ≅ ℝ` is `ArchimedeanClass.stdPart`.
- Along an ultrafilter on `ℕ` that is not principal, the class of `(i)_i` lies in `R* ∖ R*_fin`
  and its inverse, the class of `(1/i)_i`, lies in `R*_inf`.
- *The finite part coarsens properly.* Let `R_i = ℂ_p` and `U` be an ultrafilter on `ℕ` that is not
  principal. The algebraic ultraproduct `O*` of the valuation rings `𝒪_(ℂ_p)` is a valuation ring of
  the field `R*` contained in `R*_fin`. The class of `1/p` lies in `R*_fin` but not in `O*`. The
  class `b` of `(p^i)_i` lies in `R*_inf`, and the valuation of `O*` has `v(b) > n·v(p) > 0` for
  every `n ≥ 1` (ArcTopologyAndDescent §3.6, Checks), so `O*` has rank greater than one, while every
  factor has rank one. So `R*_fin` is a proper coarsening of `O*`, and `b` maps to `0` in
  `∏_U ℂ_p`, where every norm is a real number.

### 3.7 Ultralimits of pointed spaces

Prove that sending `[x]` to the point represented by `x` of the ultralimit of the pointed
pseudometric spaces `(E_i, 0)` along `U` (LengthSpacesAndPointedLimitsDictionary §1.7) is an
isometry of `∏_U E_i` onto that ultralimit, sending `0` to the base point. Route: a family bounded
at every index is bounded for `U`-almost all `i`; both distances are `lim_U ‖x_i − y_i‖`; and a
family bounded for `U`-almost all `i` agrees for `U`-almost all `i` with one bounded at every
index, which represents the same point. Through this isometry
the metric statements of LengthSpacesAndPointedLimitsDictionary §1.7 hold for `∏_U E_i`; in
particular, for a seminormed group `E` whose bounded closed sets are compact (Mathlib
`ProperSpace`), such as a finite-dimensional normed space over `ℝ` or a locally compact
nontrivially normed field, the diagonal `Δ : E → ∏_U E` is onto for every `U`, and when `U` is
countably incomplete it is onto only for such `E` (GLG22, §2.1, p. 2, defines the ultraproduct of
pointed metric spaces, and its Fact 2.1(d)–(e), p. 3, has the diagonal and proper spaces).

*Needs:* §§1.2, 2.4 and 3.1; LengthSpacesAndPointedLimitsDictionary §1.7; Mathlib `ProperSpace`.

**Checks.**

- Along an ultrafilter `U` on `ℕ` that is not principal, `[x] ↦ lim_U x_i` is an isometric
  isomorphism of normed fields `∏_U ℚ ≅ ℝ`: it is onto because `U` contains the cofinite filter,
  so a sequence of rationals tending to `r` has limit `r` along `U`.
- For an infinite-dimensional Hilbert space `H` and the same `U`, `Δ` is not onto: the class of an
  orthonormal sequence is at distance at least `1` from `Δ(H)`, since `lim_U ‖e_i − h‖² = 1 + ‖h‖²`.

### Examples

Ultrapowers of `ℝ`, `ℚ`, `ℂ`, `ℚ_p` and of a separable Hilbert space; ultraproducts of `ℚ_p` over
the primes; the hyperreals as the algebraic ultrapower of `ℝ`; `ℚ` with the absolute values
`|·|_p^(i+1)`.

### Dependencies

3.1 uses 1.2 and 1.3, and 1.6 for a Check. 3.2 uses 1.5, 2.1 and 3.1, and 2.5 for a Check. 3.3
uses 1.4, 2.2 and 3.2, and 2.4 and 2.5 for Checks. 3.4 uses 1.3, 2.4, 2.5, 2.6, 3.1 and 3.2. 3.5
uses 1.3, 2.1 and 3.1. 3.6 uses 1.3, 2.1, 3.1, 3.4 and 3.5, and ArcTopologyAndDescent §3.6 for a
Check. 3.7 uses 1.2, 2.4, 3.1 and LengthSpacesAndPointedLimitsDictionary §1.7.

## Layer 4: Compactness of norm profiles

Throughout this layer `k` is a seminormed commutative ring with `‖1‖ ≤ 1` (Conventions), for
instance `ℤ` with the absolute value or a normed field; `k`, the index sets `S` and `J`, and the
algebras live in one universe.

### 4.1 Words, bounds and profiles

A *structure* `(A, φ, a)` consists of a seminormed `k`-algebra `A` (`SeminormedRing A`,
`Algebra k A` and `IsBoundedSMul k A`; `NormedAlgebra k A` when `k` is a normed field) with
`‖1_A‖ ≤ 1`, `k`-linear operators `φ_s : A → A`, `s ∈ S`, with
`‖φ_s(x)‖ ≤ ‖x‖` for every `x ∈ A`, and elements `a_j ∈ A`, `j ∈ J`, with `‖a_j‖ ≤ 1`. Such an
operator is continuous (Mathlib `LinearMap.mkContinuous`, over any ring of scalars), and when `k`
is a nontrivially normed field the condition says that its operator norm as a continuous linear
map is at most `1` (`ContinuousLinearMap.opNorm_le_bound`, `ContinuousLinearMap.le_opNorm`); over
other rings of scalars Mathlib's continuous linear maps carry no operator norm. The *words* are the
terms built from
letters `a_j`, the constants `0` and `1`, sums, products, multiplication by scalars `c ∈ k` and the
operators `φ_s`; `w(a)` is the value of `w` in a structure. Formally the words form the inductive
type `Word k S J`, and `w(a)` is `Word.eval φ a w`, defined by recursion on `w`. Define the bound
`b(w)` by
`b(a_j) = b(1) = 1`, `b(0) = 0`, `b(w + w′) = b(w) + b(w′)`, `b(ww′) = b(w)b(w′)`,
`b(c·w) = ‖c‖b(w)` and `b(φ_s(w)) = b(w)`. Prove that `‖w(a)‖ ≤ b(w)`, so that the *profile*
`π(A, φ, a) = (‖w(a)‖)_w` lies in `P = ∏_w [0, b(w)]`, which is compact (Mathlib
`isCompact_univ_pi`).

*Needs:* Mathlib `SeminormedCommRing`, `Algebra`, `IsBoundedSMul`, `NormedAlgebra`, `LinearMap`,
`LinearMap.mkContinuous`, `ContinuousLinearMap.opNorm_le_bound`, `ContinuousLinearMap.le_opNorm`,
`isCompact_univ_pi`.

**Checks.**

- *The scalars need not form a field.* With `k = ℤ` and the absolute value, every seminormed ring
  `A` with `‖1‖ ≤ 1` is a seminormed `k`-algebra, since `‖n·a‖ ≤ |n|‖a‖` by the triangle
  inequality. For `A = ℤ_p` and `a_1 = p`, the word `2·a_1 + 1` has value `2p + 1`, a unit of
  `ℤ_p`, of norm `1 ≤ b = 2·1 + 1 = 3`. Over no normed field is `ℤ_p` an algebra: a field with a
  ring map to `ℤ_p` would embed in it, and having characteristic `0` it would contain `ℚ`, while
  `1/p ∉ ℤ_p`. A layer over normed fields only would miss this structure.
- *The bound uses `‖1‖ ≤ 1`.* In `ℝ` with the norm `2|·|`, a seminormed `ℝ`-algebra with
  `‖1‖ = 2`, the word `1` has value of norm `2 > b(1)`.
- For the zero algebra, where `‖1‖ = 0`, the profile is `0`.
- *Continuity is not the condition.* Over `𝔽₂` with the trivial norm, `𝔽₂[t]` with
  `‖f‖ = 2^(deg f)` for `f ≠ 0` is a normed `𝔽₂`-algebra with `‖1‖ = 1` and the discrete topology,
  so the linear map `t^n ↦ t^(n²)` is continuous; its ratios `‖φ(t^n)‖/‖t^n‖ = 2^(n² − n)` are
  unbounded, and it is not an operator of a structure. The identity is one: `‖x‖ ≤ ‖x‖`.

### 4.2 Profiles of reduced products and ultraproducts

Let `(A_i, φ_i, a_i)` be structures and `F` a proper filter. Prove that
`(∏_F A_i, ((φ_(s,i))_F)_s, ([a_(j,i)])_j)` is a structure (§§2.2–2.3:
`‖1‖ = limsup_F ‖1_{A_i}‖ ≤ 1`, the induced operators are `k`-linear with `‖φ_s(ξ)‖ ≤ ‖ξ‖`, by
§2.3 with `C_i = 1`, and `‖[a_j]‖ ≤ 1`), that
words are evaluated coordinatewise, `w([a]) = [(w(a_i))]` (§1.5), so that its profile is
`(limsup_F ‖w(a_i)‖)_w`, and that along an ultrafilter the profile of the ultraproduct is the
limit along `U` in `P` of the profiles of the factors.

*Needs:* §§1.5, 2.2, 2.3, 3.1 and 4.1.

**Checks.**

- *The profile depends on the filter.* Let `A_n = ℝ` and
  `a_1 = (−1)^n`. Along the cofinite filter the profile has `‖a_1‖ = 1` and `‖a_1 + 1‖ = 2`, the
  limsup of `2, 0, 2, 0, …`; along an ultrafilter that contains the odd numbers `‖a_1 + 1‖ = 0`.

### 4.3 Compactness

Let `𝒞` be a class of structures. Say that `𝒞` is *closed under ultraproducts up to profile* if for
every index set, ultrafilter and family of members of `𝒞`, some member of `𝒞` has the profile of the
ultraproduct. Prove that then the set `π(𝒞)` of profiles of members of `𝒞` is closed in `P`, hence
compact, and that it contains the limit along every ultrafilter of the profiles of every family of
members of `𝒞`: by §4.2 that limit is the profile of their ultraproduct, which some member of `𝒞`
has. Route: let `p ∈ P` and `𝒱` an ultrafilter on `P` converging to `p` with `π(𝒞) ∈ 𝒱` (Mathlib
`isClosed_iff_ultrafilter`). Index a family of members of `𝒞` by `π(𝒞)` itself, one member with each
profile, and restrict `𝒱` to `π(𝒞)`; by §4.2 the profile of the ultraproduct is `p`.

No printed source among the References states this theorem for profiles; the compactness theorem
of continuous logic (BBHU08, Theorem 5.8) is proved by the same ultrafilter argument. OAI26lib
proves it for the class of complete ultrametric power-multiplicative commutative normed algebras
over a normed field with `‖1‖ ≤ 1` and contractive operators subject to its identities, the
elements being given by an algebra map from the functions on a finite set with the maximum norm,
through reduced products along a filter, completed: NumberTheory/RankCircuits/Virtual/Profiles.lean
(compact, through realize_filter), with the compactness property ModelCompact of
NumberTheory/RankCircuits/Spectrum/Model.lean; NumberTheory/EllipticRank/Apex/Hoist/Bool.lean
(lamp) applies it along an ultrafilter on `ℕ`.

*Needs:* §4.2; Mathlib `isClosed_iff_ultrafilter`, `IsCompact.of_isClosed_subset`.

**Checks.**

- *An open condition gives a set that is not closed.* The structures with `‖a_1‖ < 1` include
  `(ℝ, a_1 = 1 − 1/(n + 1))` for every `n`, whose ultraproduct along an ultrafilter on `ℕ` that is
  not principal has `‖a_1‖ = 1`.

### 4.4 Classes closed under ultraproducts

Prove that the following classes of structures are closed under reduced products along every
proper filter, hence under ultraproducts: all structures; those with `A` commutative; with
`‖1_A‖ = 1`; with ultrametric norm; with power-multiplicative norm; those satisfying a given set
of identities
between terms in the algebra operations and the operators; and those with `A` complete. Prove that
the following are closed under ultraproducts: those with multiplicative norm, and, for a closed
`Z ⊆ P`, those whose profile lies in `Z`. Intersections of classes closed under ultraproducts are
closed under ultraproducts, and §4.3 applies to all of them. No printed source among the References
states these closure properties for classes of structures.

For the class of all structures, `isCompact_setOf_profile` states the compactness of §4.3: the
profiles of all structures form a compact set of real functions on the words, in the product
topology. The bound `b` and the space `P` of §4.1 do not enter its statement, and its structures
live in the universe of `k`, `S` and `J` (Conventions).

*Needs:* §§1.4, 2.5, 3.2, 4.2 and 4.3.

**Checks.**

- *Multiplicative algebras are not closed under reduced products.* Let `A_n = ℝ` with `a_1 = 1`,
  `a_2 = 0` for even `n` and `a_1 = 0`, `a_2 = 1` for odd `n`. Along the cofinite filter the profile
  has `‖a_1‖ = ‖a_2‖ = 1` and `‖a_1 a_2‖ = 0`, which no multiplicative algebra has; along every
  ultrafilter `(‖a_1‖, ‖a_2‖)` is `(1, 0)` or `(0, 1)`. The same family shows that the closed set
  `Z` of profiles with `‖a_1‖·‖a_2‖ = ‖a_1 a_2‖` is not closed under `limsup`.

### Examples

Normed algebras with one contraction, such as `C([0, 1])` with a composition operator; `ℓ∞` with
the shift; matrix algebras with conjugation by a unitary.

### Dependencies

4.1 uses Mathlib's normed algebras and Tychonoff's theorem. 4.2 uses 1.5, 2.2, 2.3, 3.1 and 4.1.
4.3 uses 4.2. 4.4 uses 1.4, 2.5, 3.2, 4.2 and 4.3.

## Layer 5: Countably incomplete filters

### 5.1 A diagonal choice

Let `l` be a filter on `I`, `n : I → ℕ` a function tending to infinity along `l`, `X_i` nonempty
sets and `P_m(i) ⊆ X_i` subsets that decrease in `m` and, for each `m`, are nonempty for `l`-most
`i`. Prove that some family `x ∈ ∏ X_i` has `x_i ∈ P_m(i)` for `l`-most `i`, for every `m` (GLG22,
proof of Fact 2.1(a), p. 3, makes such a choice along a countably incomplete ultrafilter, given as
in HEI80, p. 73, by a decreasing sequence of members with empty intersection). Route: where
`P_0(i)` is nonempty let `k(i)` be the largest `k ≤ n(i)` with `P_k(i)` nonempty and choose
`x_i ∈ P_(k(i))(i)`; elsewhere choose any `x_i`. For each `m`, `n(i) ≥ m` and `P_m(i) ≠ ∅` for
`l`-most `i`, and there `x_i ∈ P_(k(i))(i) ⊆ P_m(i)`. OAI26lib proves this statement for every
filter in Analysis/Nonarchimedean/Ultraproduct/Completeness.lean (exists_diagonal).

*Needs:* Mathlib `Filter.Tendsto`, `Filter.atTop`.

**Checks.**

- *Countable incompleteness is needed.* For `l = pure i₀`, `X_(i₀) = ℕ` and `P_m(i₀) = {k ≥ m}`,
  every `P_m(i₀)` is nonempty but no point lies in all of them; no `n` tends to infinity along
  `pure i₀`.
- *Nonempty factors are needed.* If one `X_i` is empty there is no family at all.

### 5.2 Dense subgroups

Let `F` be countably incomplete and `D_i ⊆ E_i` dense subgroups with the restricted seminorms.
Prove that the map `∏_F D_i → ∏_F E_i` induced by the inclusions (§2.3) is onto, hence an
isometric isomorphism (GLG22, Fact 2.1(a), p. 3, for countably incomplete ultrafilters). Route: for
a representative `x` choose `y_i ∈ D_i` with `‖x_i − y_i‖ < 1/(n(i) + 1)`. The same holds, with
the same route, for norm preserving additive maps `j_i : D_i → E_i` with dense image; in particular
`∏_F E_i` is isometrically isomorphic to the reduced product of the completions `Ê_i` (Mathlib
`UniformSpace.Completion`, with `UniformSpace.Completion.norm_coe` and
`UniformSpace.Completion.denseRange_coe`).

*Needs:* §§1.3 and 2.3; Mathlib `UniformSpace.Completion`, `UniformSpace.Completion.norm_coe`,
`UniformSpace.Completion.denseRange_coe`.

**Checks.**

- Along the principal ultrafilter at `0`, `∏ ℚ = ℚ` is not `∏ ℝ = ℝ`. Along the cofinite filter on
  `ℕ`, `ℓ∞(ℚ)/c₀(ℚ) → ℓ∞(ℝ)/c₀(ℝ)` is onto.

### 5.3 Countable saturation for norm conditions

For a family `(Φ_i)` of real functions on `E_i^d` uniform on bounded sets, let
`Φ_F([x]) = limsup_F Φ_i(x_i)`; it is well defined, and along an ultrafilter it is `Φ_U` of §3.2.
Prove: let `F` be countably incomplete, `d ∈ ℕ`, `C ≥ 0`, and `(Φ_(m,i))_i`, `m ∈ ℕ`, families of
real functions on `E_i^d` uniform on bounded sets. Suppose that for every `k` and `ε > 0` some
`ξ ∈ (∏_F E_i)^d` has `‖ξ_j‖ ≤ C + ε` for every `j` and `Φ_(m,F)(ξ) ≤ ε` for every `m ≤ k`. Then
some `ξ` has `‖ξ_j‖ ≤ C` for every `j` and `Φ_(m,F)(ξ) ≤ 0` for every `m` (FHS10, §4.4 and
Proposition 4.11, p. 12, for ultrafilters on `ℕ` that are not principal and all formulas of
continuous logic). Route: let `ε_k = 1/(k + 1)`, choose solutions `ξ^k` for `ε_k` and
representatives with `‖x^k_(i,j)‖ < C + 2ε_k` at every index (§1.2). Let `P_k(i)` be the set of
`y ∈ E_i^d` with `‖y_j‖ < C + 2ε_k` for every `j` and `Φ_(m,i)(y) < 2ε_k` for `m ≤ k`. These sets
decrease in `k`, and `P_k(i)` contains `x^k_i` for `F`-most `i`
(`Filter.eventually_lt_of_limsup_lt`). A family `y` given by §5.1 is bounded on a member of `F`,
so it has a class `η` (§1.3), with `‖η_j‖ ≤ C + 2ε_k` and `Φ_(m,F)(η) ≤ 2ε_k` for all `k ≥ m`.

The API:

- *Ultrafilters.* For a countably incomplete ultrafilter the conclusion reads `Φ_(m,U)(ξ) ≤ 0`
  for closed conditions `Φ_(m,U) ≤ 0` (§3.2), with parameters from countably many classes, since
  the `Φ_(m,i)` may depend on representatives of parameters.
- *Countably many variables.* The same holds for sequences `ξ = (ξ_n)_(n∈ℕ)` of classes when each
  `Φ_m` depends on finitely many variables and the bound `‖ξ_n‖ ≤ C` is imposed on every variable:
  apply §5.1 to `X_i = E_i^ℕ`.

For normed factors, `exists_forall_limsup_le_zero` states the theorem with the conditions read on
representatives: `Φ_(m,F)` at the class of a bounded `d`-tuple `x` is `limsup_F Φ_(m,i)(x_i)`, the
same for every representative because the family is uniform on bounded sets.

The printed sources state saturation for bounded structures and formulas of continuous logic: FHS10
above, and BBHU08, Definition 7.5 and Proposition 7.6, for countably incomplete ultrafilters and
countable signatures, by the same choice along a decreasing sequence of sets. None among the
References states it for seminormed groups whose norms need not be bounded, or along filters.
OAI26lib proves a related form, a diagonal for bounded sequences in the ultrapower of a normed
field along `Filter.hyperfilter ℕ`, with a filter on `ℕ^ℕ` closed under countable intersections,
compatible with constants, differences, products and norms, in
Analysis/Nonarchimedean/Saturation/Diagonal.lean (the structure Saturation, constructed as
ultrapowerDiagonal), from which it derives the spherical completeness of the subfields the
diagonal preserves (DiagonalStable.sphericallyComplete).

*Needs:* §§1.2, 1.3, 1.5, 3.2 and 5.1, and §§2.4 and 3.7 for Checks; CStarClassification §5.1 for
a Check; Mathlib `Filter.eventually_lt_of_limsup_lt`.

**Checks.**

- *Countable incompleteness is needed.* Along the principal ultrafilter at `0` with `E_0 = ℚ`, the
  conditions `|x − q_m| ≤ 2^(−m)`, for the truncations `q_m` of the binary expansion of `√2`, are
  solved finitely many at a time by `q_k`, within the bound `2`, but not all at once in `ℚ`.
- *A new vector.* Let `H` be a separable infinite-dimensional Hilbert space, `(h_m)` dense in it and
  `U` an ultrafilter on `ℕ` that is not principal, countably incomplete as every such ultrafilter
  is (Conventions; `n = id` tends to infinity along it). The conditions `⟨ξ, Δ(h_m)⟩ = 0` and
  `‖ξ‖ = 1`, written through the norms of `ξ ± Δ(h_m)` and `ξ ± iΔ(h_m)`, are solvable finitely
  many at a time, so some unit vector of `∏_U H` is orthogonal to `Δ(H)`, as §3.7, Checks, shows
  directly.
- *Parameters: relative commutants.* Let `A` be a C*-algebra, `B ⊆ A` a separable C*-subalgebra
  with a dense sequence `(b_l)`, and `U` an ultrafilter on `ℕ` that is not principal. In the
  ultrapower `∏_U A` (the `A_ω` of CStarClassification §5.1) the relative commutant of `Δ(B)` is cut
  out by the countably many conditions `‖ξΔ(b_l) − Δ(b_l)ξ‖ ≤ 0`, with the parameters `Δ(b_l)`.
  Adding `1 − ‖ξ‖ ≤ 0` and taking `C = 1`: if for every `k` and `ε > 0` some `ξ` with
  `1 − ε ≤ ‖ξ‖ ≤ 1 + ε` has `‖ξΔ(b_l) − Δ(b_l)ξ‖ ≤ ε` for `l ≤ k`, then the relative commutant has
  an element of norm exactly `1`. Without the condition `1 − ‖ξ‖ ≤ 0` the conclusion says
  nothing, `ξ = 0` being a solution.

### 5.4 Conditions for spherical completeness

In a pseudometric space `X` call a sequence of closed balls `B̄(c_n, r_n)` *centre-nested* if
`d(c_n, c_m) ≤ r_n` for `n ≤ m`: each ball contains the centres of the later ones. The radii are
then nonnegative, by the case `n = m`. Call `X` *centre-nested complete* if every centre-nested
sequence has a common point, and *centre-nested complete for decreasing radii* if this holds for
the centre-nested sequences with `r_0 > r_1 > r_2 > ⋯`. Prove:

- Every centre-nested complete space is spherically complete (`TauCeti.SphericallyCompleteSpace`),
  hence complete (`TauCeti.SphericallyCompleteSpace.completeSpace`): if
  `B̄(c_m, r_m) ⊆ B̄(c_n, r_n)` for `n ≤ m`, then `c_m ∈ B̄(c_n, r_n)`, so a decreasing sequence of
  balls is centre-nested.
- Every pseudometric space that is centre-nested complete for decreasing radii is complete: if
  `d(u_n, u_m) < 2^(−N)` for all `n, m ≥ N`, the balls `B̄(u_N, 2^(−N))` are centre-nested with
  strictly decreasing radii, and a common point `y` has `d(y, u_N) ≤ 2^(−N)`, so `u_N → y` (Mathlib
  `Metric.complete_of_convergent_controlled_sequences`).
- Every proper space is centre-nested complete: the centres lie in the compact ball `B̄(c_0, r_0)`,
  the centres `c_m`, `m ≥ n`, lie in the closed set `B̄(c_n, r_n)`, and the limit of a convergent
  subsequence lies in every ball.
- Centre-nested completeness is invariant under surjective isometries, as spherical completeness is
  (`Isometry.sphericallyCompleteSpace_iff`).
- *Ultrametric spaces.* In an ultrametric space (`IsUltrametricDist`) the three conditions are
  equivalent. Spherical completeness gives centre-nested completeness because `d(c_n, c_m) ≤ r_n`
  for `n ≤ m` gives `d(c_n, c_m) ≤ max(r_n, r_m)`
  (`TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`). Conversely let a
  centre-nested sequence be given and `s_n = min_(j≤n) r_j`. The ultrametric inequality gives
  `d(c_n, c_m) ≤ s_n` for `n ≤ m`, so the balls `B̄(c_n, s_n)` form a centre-nested sequence, and a
  common point of them is one of the `B̄(c_n, r_n)`. If `s_n = s` for `n ≥ N`, then `c_N` is such a
  common point. Otherwise let `n_0 = 0 < n_1 < ⋯` be the indices at which `s` drops; the balls
  `B̄(c_(n_k), s_(n_k))` are centre-nested with strictly decreasing radii, and a common point `y` of
  them has `d(y, c_n) ≤ max(d(y, c_(n_k)), d(c_(n_k), c_n)) ≤ s_n` for `n_k ≤ n < n_(k+1)`.

No printed source among the References states the centre-nested conditions or their comparisons.
OAI26lib takes centre-nested completeness for decreasing radii as its definition of spherical
completeness and proves that it gives completeness and, in ultrametric spaces, a common point of
every nonempty family of balls with `d(c_i, c_j) ≤ max(r_i, r_j)`, in
Analysis/Nonarchimedean/SphericalCompleteness.lean (SphericallyComplete, its instance
CompleteSpace, SphericallyComplete.exists_dist_le).

*Needs:* Tau Ceti `TauCeti.SphericallyCompleteSpace`, `TauCeti.SphericallyCompleteSpace.of_properSpace`,
`TauCeti.SphericallyCompleteSpace.completeSpace`, `Isometry.sphericallyCompleteSpace_iff`,
`TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`; Mathlib
`IsUltrametricDist`, `ProperSpace`, `Metric.complete_of_convergent_controlled_sequences`.

**Checks.**

- *Centre-nested is a condition on centres.* In `ℝ`, `B̄(0, 1)` and `B̄(1, 1)` form a centre-nested
  pair, `d(0, 1) = 1 ≤ 1`, though `[0, 2] ⊄ [−1, 1]`; their common points form `[0, 1]`.
- `ℚ` is neither spherically complete nor centre-nested complete (Conventions); `ℝ` and `ℚ_p` are
  both, being proper.
- The balls `B̄(q_n, 2^(−n))` of the Conventions are centre-nested with strictly decreasing radii,
  so `ℚ` is not even centre-nested complete for decreasing radii.

### 5.5 Spherical completeness of reduced products

Prove (GLG22, Fact 2.1(b), p. 3, for completeness along countably incomplete ultrafilters):

- (a) If `F` is countably incomplete, `∏_F E_i` is centre-nested complete, hence spherically
  complete and complete, whatever the seminormed groups `E_i` are. Route: for a centre-nested
  sequence of balls `B̄(ξ_n, r_n)` with representatives `c^n`, apply §5.3 with `d = 1`,
  `C = ‖ξ_0‖ + r_0` and `Φ_(n,i)(y) = ‖y − c^n_i‖ − r_n`, for which `Φ_(n,F)(η) = ‖η − ξ_n‖ − r_n`;
  the first `k + 1` conditions are solved exactly by `ξ_k`.
- (b) For every ultrafilter `U`: if `E_i` is spherically complete for `U`-most `i`, so is `∏_U E_i`;
  and if `E_i` is centre-nested complete for `U`-most `i`, so is `∏_U E_i`. Route: if `U` is
  countably incomplete this is (a). Otherwise `U` is countably complete
  (LengthSpacesAndPointedLimitsDictionary §1.7) and norms are attained (§3.5). For balls
  `B̄(ξ_n, r_n)` decreasing in `∏_U E_i` with representatives `c^n`, the balls `B̄(c^n_i, r_n)`
  decrease in `E_i` for all `n` at `U`-most `i`: otherwise for some `n` and `U`-most `i` there is
  `y_i ∈ B̄(c^(n+1)_i, r_(n+1))` with `d(y_i, c^n_i) > r_n`, and `[y]` lies in `B̄(ξ_(n+1), r_(n+1))`
  but, the distance being attained, not in `B̄(ξ_n, r_n)`. A common point `x_i` of these balls in
  `E_i` gives a common point `[x]`. The centre-nested case is the same with the inequalities
  `d(c^n_i, c^m_i) ≤ r_n`, which hold for all `n ≤ m` at `U`-most `i` by attainment.

For normed factors, `exists_forall_dist_le_of_dist_le` states the centre-nested completeness of
(a) and `sphericallyCompleteSpace_of_countablyIncomplete` its spherical completeness.

No printed source among the References states the spherical completeness of (a) or (b). OAI26lib
proves forms along ultrafilters for seminormed commutative rings with `‖1‖ ≤ 1`, with its
spherical completeness the centre-nested completeness for decreasing radii of §5.4: (a) given
`n : I → ℕ` tending to infinity along `U`, (b) for that notion, and completeness for complete
factors (§1.4), in Analysis/Nonarchimedean/Ultraproduct/Completeness.lean
(sphericallyComplete_of_tendsto, and the instances SphericallyComplete and CompleteSpace of
Ultraproduct).

*Needs:* §§1.3, 3.1, 3.5, 5.3 and 5.4; LengthSpacesAndPointedLimitsDictionary §1.7.

**Checks.**

- `ℓ∞(ℚ)/c₀(ℚ)`, along the cofinite filter, is spherically complete and complete, although `ℚ` is
  neither; along the principal ultrafilter at `0` the reduced product of copies of `ℚ` is `ℚ`.
- Along every ultrafilter, ultraproducts of copies of `ℚ_p`, or of fields `ℚ_(p_i)` for varying
  primes, are spherically complete.

### Examples

`ℓ∞/c₀` of `ℚ` and of `ℓ²`; ultrapowers of `ℚ`, of `ℂ_p` and of a separable Hilbert space along
`Filter.hyperfilter ℕ`; principal ultrafilters as the non-examples.

### Dependencies

5.1 uses Mathlib's filters. 5.2 uses 1.3 and 2.3. 5.3 uses 1.2, 1.3, 1.5, 3.2 and 5.1, and, for
Checks, 2.4, 3.7 and CStarClassification §5.1. 5.4 uses Tau Ceti's spherically complete spaces and
Mathlib's criterion by controlled sequences. 5.5 uses 1.3, 3.1, 3.5, 5.3, 5.4 and
LengthSpacesAndPointedLimitsDictionary §1.7.

## Layer 6: Ultraproducts of normed fields

### 6.1 Algebraic closedness

Prove: for every ultrafilter `U`, if the normed field `K_i` is algebraically closed for `U`-most
`i`, then `∏_U K_i` is algebraically closed; archimedean factors are allowed. Route: let `P` be a
monic polynomial of degree `d ≥ 1` over `∏_U K_i` with coefficients represented by `a_k`. For
`U`-most `i` the monic polynomial `P_i = X^d + Σ_(k<d) a_(k,i)X^k` has a root `z_i` with
`|z_i| < 1 + max_k |a_(k,i)|` (Mathlib `Polynomial.IsRoot.norm_lt_cauchyBound`), so `z = [z_i]` is a
class (§1.3) and `P(z) = [P_i(z_i)] = 0` (§1.5); Mathlib's `IsAlgClosed.of_exists_root` concludes.

For normed fields at every index, `exists_isRoot_ultraproduct` states that every polynomial of
nonzero degree over `lp K ∞ ⧸ nullIdeal K U` has a root, the root form of algebraic closedness
(Mathlib `IsAlgClosed.exists_root`): Mathlib's class `IsAlgClosed` takes a field structure, which
the pinned libraries do not put on the quotient ring.

No printed source among the References states this theorem. OAI26lib proves it for normed fields
that are algebraically closed at every index, along every ultrafilter, by the same Cauchy bound, in
Analysis/Nonarchimedean/Ultraproduct/AlgebraicClosure.lean (exists_root_boundedSubring,
isAlgClosed).

*Needs:* §§1.3, 1.5 and 3.4, and §2.5 for a Check; Mathlib `Polynomial.IsRoot.norm_lt_cauchyBound`,
`IsAlgClosed.of_exists_root`, `IsAlgClosed.exists_root`.

**Checks.**

- `∏_U ℂ` is algebraically closed for every `U`, and so is the ultrapower of an algebraic closure of
  `𝔽_p` with the trivial norm.
- Along the cofinite filter, `ℓ∞/c₀` of `ℂ` is not even a domain (§2.5, Checks).

### 6.2 Value groups

Let `K_i` be normed fields and `K = ∏_U K_i`. Prove:

- (a) If `r ∈ |K^×|`, then for every `ε > 0`, `|K_i^×|` meets `(r − ε, r + ε)` for `U`-most `i`.
- (b) If `U` is countably incomplete, the converse holds for every real `r > 0`. Route: apply §5.1
  to the sets of nonzero `x ∈ K_i` with `|‖x‖ − r| < 1/(m + 1)`; the family it gives is bounded by
  `r + 1` for `U`-most `i`, so it has a class (§1.3) of norm `lim_U ‖x_i‖ = r` (§3.1), and that
  class is nonzero because `r > 0`.
- (c) If `U` is countably incomplete and `|K_i^×|` is dense in `ℝ_{>0}` for `U`-most `i`, then
  `|K^×| = ℝ_{>0}` (HL22, Lemma 3.7(2), pp. 12–13, for valued fields with dense value groups).
- (d) If `|K_i^×| = ρ^ℤ` for one `ρ > 0` and `U`-most `i`, then `|K^×| = ρ^ℤ`, for every `U`. Route:
  if `ρ = 1`, every nonzero element of `K_i` has norm `1` for `U`-most `i`, hence so has every
  nonzero class (§3.1). If `ρ ≠ 1`, a limit `r > 0` of `ρ^(n_i)` forces `n_i` to take finitely many
  values on a member of `U`, hence one value on a member of `U`.
- (e) For every `U`: if `x` is a family bounded on a member of `U` with `lim_U ‖x_i‖ = r > 0`, then
  `r = ‖[x]‖` lies in `|K^×|` (§3.1). In particular, if every positive real number is the norm of
  an element of `K_i` for `U`-most `i`, then `|K^×| = ℝ_{>0}`. Unlike (b), this asks for the norms
  of one family, not for values near `r` at each index, and needs no countable incompleteness.

OAI26lib proves (c) for the ultrapower of a nontrivially normed algebraically closed field along
an ultrafilter on `ℕ` finer than the cofinite filter:
Analysis/Nonarchimedean/Ultraproduct/AlgebraicClosure.lean (allRadii_of_isAlgClosed); and (e)
along ultrafilters for seminormed commutative rings with `‖1‖ ≤ 1`:
Analysis/Nonarchimedean/Ultraproduct/Basic.lean (exists_norm_eq, the instance AllRadii of
Ultraproduct).

*Needs:* §§1.3, 3.1, 3.4 and 5.1.

**Checks.**

- *Countable incompleteness is needed in (b).* Let `K` be `ℚ_p` with all the roots `p^(1/n)`
  adjoined, with value group `p^ℚ`, dense; `r = p^(√2)` is a limit of values but not a value, and
  along a principal ultrafilter the ultrapower is `K`.
- *The converse needs `r > 0`.* For `K_i = ℚ_p`, `U = Filter.hyperfilter ℕ` and `r = 0`, the
  value group `|K_i^×| = p^ℤ` meets `(−ε, ε)` at every index for every `ε > 0`, through the values
  `p^(−n)`, yet `0` is not a value: the family the route builds has `lim_U ‖x_i‖ = 0` and class `0`.
- *One `ρ` is needed in (d).* The fields `ℚ` with the absolute values `|·|_p^(1/(i+1))` have discrete
  value groups `p^(ℤ/(i+1))`, but along a countably incomplete ultrafilter on `ℕ` their ultraproduct
  has value group `ℝ_{>0}` by (b).
- The ultraproduct of the `ℚ_p` over the primes has value group `{1}` (§3.4, Checks), in agreement
  with (a).
- *The case `ρ = 1` of (d).* For trivially normed `K_i`, `1^(n_i) = 1` with `n_i = i` along an
  ultrafilter on `ℕ` that is not principal, although `n_i` is bounded on no member of `U`; the value
  group of the ultraproduct is `{1} = 1^ℤ`, as (d) says.

### 6.3 Spherically complete algebraically closed fields with value group ℝ_(>0)

Prove:

- (a) If the `K_i` are nontrivially valued algebraically closed fields for `U`-most `i` and `U` is
  countably incomplete, then `∏_U K_i` is a spherically complete, algebraically closed valued field
  with value group `ℝ_{>0}`. Route: it is a valued field (§§2.5, 3.4), algebraically closed (§6.1)
  and spherically complete (§5.5); the value group of an algebraically closed nontrivially valued
  field is divisible and not `{1}`, hence dense, so (§6.2(c); HL22, Lemma 3.7(2), pp. 12–13, for
  the value group) the value group is `ℝ_{>0}`.
- (b) Every valued field `L` has an isometric field embedding into a spherically complete,
  algebraically closed valued field with value group `ℝ_{>0}`. Route: a trivially valued `L` first
  embeds isometrically in the rational function field `L(t)` with the `t`-adic norm
  `‖f‖ = 2^(−ord_t f)`, which is trivial on `L` and has `‖t‖ = 1/2`; so let `L` be nontrivially
  valued. With `U = Filter.hyperfilter ℕ`, the ultrapower `L^U` is a complete (§5.5) nontrivially
  valued field containing `Δ(L)` isometrically (§2.4). Its algebraic closure `M` with the spectral
  norm (Mathlib `spectralNorm.normedField`) is a valued field (`isNonarchimedean_spectralNorm`)
  extending the norm of `L^U` (`spectralNorm_extends`), and `M^U` is as in (a).

For normed fields at every index, `ultraproduct_isField_sphericallyComplete` states (a) for the
quotient ring `lp K ∞ ⧸ nullIdeal K U`: it is a field (`IsField`) with multiplicative ultrametric
norm, every polynomial of nonzero degree over it has a root, it is spherically complete, and every
positive real number is a norm. `exists_isometry_sphericallyComplete_isAlgClosed` states (b).

OAI26lib proves (b) for nontrivially valued fields, through the ultrapower, along an ultrafilter
on `ℕ` finer than the cofinite filter, of an algebraic closure of the completion with the spectral
norm, in Analysis/Nonarchimedean/FieldExtensions.lean (exists_sphericallyComplete_isAlgClosed); and,
for complete nontrivially valued fields and `Filter.hyperfilter ℕ`, an algebraically closed
complete valued field containing the given one isometrically, in
Analysis/Nonarchimedean/Saturation/Ultrapower.lean (exists_metricUltrapower).

*Needs:* §§2.4, 2.5, 3.4, 5.5, 6.1 and 6.2; DefectOfValuedFields §9.2 for a Check;
LocallyAnalyticDistributions §0.3 for a Check; Mathlib `AlgebraicClosure`,
`spectralNorm.normedField`,
`isNonarchimedean_spectralNorm`, `spectralNorm_extends`, `Filter.hyperfilter`,
`Filter.hyperfilter_le_cofinite`, `Nat.cofinite_eq_atTop`.

**Checks.**

- Mathlib's `ℂ_[p]` is algebraically closed (`PadicComplex.isAlgClosed`; DefectOfValuedFields
  §9.2, Checks) with value group `p^ℚ`, and it is not spherically complete
  (LocallyAnalyticDistributions §0.3). Along a principal ultrafilter its ultrapower is `ℂ_p` itself,
  whose value group is not `ℝ_{>0}` and which is not spherically complete: (a) fails without
  countable incompleteness. Along `Filter.hyperfilter ℕ` the ultrapower has value group `ℝ_{>0}`
  and is spherically complete (§5.5).
- *Nontriviality is needed in (a).* An algebraic closure of `𝔽_p` with the trivial norm is
  algebraically closed, and its ultrapowers have value group `{1}`. It still embeds as in (b): the
  rational function field over it with the `t`-adic norm has `‖t‖ = 1/2`, and the route of (b)
  applies to that field.

### 6.4 Polynomial norms and specialisation

Say that an isometric field embedding `ι : K → L` of normed fields *specialises polynomial norms*
if for every `n`, every `ξ ∈ L^n`, finitely many `P_1, …, P_m ∈ K[X_1, …, X_n]` (Mathlib
`MvPolynomial`) and every `ε > 0`, some `a ∈ K^n` has `|‖P_j(a)‖ − ‖(ιP_j)(ξ)‖| < ε` for every `j`.
Prove:

- (a) For every `U` and every tuple `ξ` of `K^U` represented by `x`, `‖P(ξ)‖ = lim_U ‖P(x_i)‖` for
  `P ∈ K[X_1, …, X_n]` acting through `Δ` on its coefficients. Hence `Δ : K → K^U` specialises
  polynomial norms, and so does `K → L` for every subfield `L` of `K^U` that contains `Δ(K)`.
  So does every isometric field embedding `ι : K → L′` for which an isometric field isomorphism
  `θ` of `L′` onto such a subfield has `θ ∘ ι = Δ`, since `‖(ιP)(ξ)‖ = ‖(ΔP)(θ(ξ))‖`.
- (b) If `ι` specialises polynomial norms, then every closed condition
  `φ(‖P_1(a)‖, …, ‖P_m(a)‖) ≥ 0`, with `φ : ℝ^m → ℝ` continuous, that holds at every `a ∈ K^n`
  holds at every point of `L^n`.

No printed source among the References states (a) or (b). OAI26lib defines specialisation of
polynomial norms in Analysis/Nonarchimedean/PotentArc.lean (SpecializesPolynomialNorms), proves
(a) for metric ultrapowers along `Filter.hyperfilter ℕ`, as an approximation of norms by ring
maps, in Analysis/Nonarchimedean/Saturation/Ultrapower.lean (HasNormApproximation,
IsMetricUltrapower.hasNormApproximation), and (b) for bounds on p-monomials in
Analysis/Nonarchimedean/Saturation/PBasis.lean (HasNormApproximation.monomialBound).

*Needs:* §§2.4, 3.2 and 3.4, and §3.7 for a Check; Mathlib `MvPolynomial`, `MvPolynomial.eval`.

**Checks.**

- *Specialisation is approximate.* For `K = ℚ` with the usual absolute value and `U` an
  ultrafilter on `ℕ` that is not principal, `K^U ≅ ℝ` (§3.7), and `ξ = √2` has `‖ξ² − 2‖ = 0`,
  while `|a² − 2| > 0` for every `a ∈ ℚ`; the values `|q_i² − 2|` at representatives tend to `0`.

### 6.5 Finite p-bases and their distortion

Let `K` be a normed field of characteristic `p`; its norm is ultrametric, since `‖n·1‖ ≤ 1` for
every natural number `n` (Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`). For a
finite p-basis `x = (x_1, …, x_r)` (DerivedDeRhamCohomology §0.23; Tau Ceti `TauCeti.IsPBasis`,
with the coordinates `λ_e` given by `TauCeti.IsPBasis.basis`) the *distortion* is the least
`a` with `‖λ_e(y) x^e‖ ≤ a‖y‖` for all `y ∈ K` and all `e`, or `∞`; it is at least `1`, as
`y = x^e` shows. Prove:

- (a) A finite p-basis has distortion `1` exactly when it is a valuation p-basis
  (PadicDifferentialEquationsAndRigidCohomology §RD.0.48): with the ultrametric inequality,
  `‖λ_e(y)x^e‖ ≤ ‖y‖` for all `e` is `‖y‖ = max_e ‖λ_e(y)x^e‖`.
- (b) *Finite distortion.* If `K` is complete and has a finite p-basis `x`, then `x` has finite
  distortion. Route: if the norm is trivial the distortion is `1`. Otherwise `K^p`, the image of
  Frobenius, is a complete nontrivially normed subfield, since `‖y^p − z^p‖ = ‖y − z‖^p`; `K` is a
  normed `K^p`-space of finite dimension with basis `(x^e)`, so the coordinates `λ_e` are continuous
  (Mathlib `LinearMap.continuous_of_finiteDimensional`), hence bounded.
- (c) *Transfer to ultraproducts.* Let `K_i` be normed fields of characteristic `p` for `U`-most
  `i`, with p-bases `x_i = (x_(i,1), …, x_(i,r))` of one length `r`, distortion at most one real
  number `a`, and `C^(−1) ≤ ‖x_(i,j)‖ ≤ C` for `U`-most `i`. Then the classes `[x_j]` form a
  p-basis of `∏_U K_i` with distortion at most `a`; for `a = 1` they form a valuation p-basis.
  Route: for `y = [y_i]`
  write `y_i = Σ_e c_(e,i)^p x_i^e`; then `‖c_(e,i)‖^p ≤ a‖y_i‖C^(r(p−1))` is bounded, and
  `y = Σ_e [c_e]^p [x]^e` (§1.5) with `‖[c_e]^p [x]^e‖ ≤ a‖y‖`. If `Σ_e [d_e]^p [x]^e = 0`, the
  distortion bound in `K_i` and the lower bound on `‖x_i^e‖` give `‖d_(e,i)‖ → 0`, so every
  `[d_e] = 0`.
- (d) *Ultrapowers.* If `K` is complete with a finite p-basis `x` of distortion `a`, then `Δ(x)` is
  a p-basis of `K^U` with distortion at most `a`, for every `U`; valuation p-bases of `K` give
  valuation p-bases of `K^U`.

For normed fields of characteristic `p` at every index, `exists_isPBasis_ultraproduct` states (c)
for the quotient ring `lp K ∞ ⧸ nullIdeal K U`: it is a field (`IsField`) of characteristic `p`,
and with the field structure that Mathlib's `IsField.toField` puts on it, keeping its ring
structure, the classes `[x_j]` form a p-basis whose coordinate terms `λ_e(y)[x]^e` have norm at
most `a‖y‖`. The upper bounds `‖x_(i,j)‖ ≤ C` hold there because the families are bounded, and
the lower bound is one positive real number.

No printed source among the References states (a)–(d). OAI26lib proves (b) as a bound on the
coefficients of a finite p-independent family in a complete normed field, in
RingTheory/Frobenius/Completion.lean (IsPIndependent.coeff_bound,
IsPIndependent.exists_pMonomialBound), and (d) for complete normed fields of characteristic `p`
along `Filter.hyperfilter ℕ`, in Analysis/Nonarchimedean/Saturation/PBasis.lean
(IsMetricUltrapower.pBasis).

*Needs:* §§1.5, 2.4, 3.1 and 3.4, and §5.2 for a Check; DerivedDeRhamCohomology §0.23;
PadicDifferentialEquationsAndRigidCohomology §RD.0.48; Mathlib
`isUltrametricDist_iff_forall_norm_natCast_le_one`, `LinearMap.continuous_of_finiteDimensional`,
`frobenius`, `IsField.toField`; Tau Ceti `TauCeti.IsPBasis`, `TauCeti.IsPBasis.basis`,
`TauCeti.IsPBasis.finite_iff_finiteDimensional`, `TauCeti.pMonomial`.

**Checks.**

- *The lower norm bound is needed in (c).* In `𝔽_p((t))` with `|t| = 1/2`, each single element
  `x_i = t^(1+ip)` is a p-basis, since `x_i = t·(t^i)^p`, of distortion `1`: the terms of
  `Σ_e c_e^p x_i^e` have norms in the distinct cosets `2^(−e)·2^(pℤ)`. But `‖x_i‖ → 0`, so
  `[x] = 0` in every ultrapower along an ultrafilter that is not principal.
- *The upper norm bound is needed in (c).* For `x_i = t^(1−ip)` the family is unbounded and has no
  class.
- *Completeness is needed in (b).* Let `s ∈ 𝔽_p[[t]]` be transcendental over `𝔽_p(t)` (there are
  such, `𝔽_p[[t]]` being uncountable) and `K = 𝔽_p(t, s)` with the `t`-adic norm, whose p-basis is
  `(t, s)`. In `𝔽_p((t))`, `s = Σ_(e<p) μ_e^p t^e`; truncating the `μ_e` to polynomials `ν_e` gives
  `y = s − Σ_e ν_e^p t^e ∈ K` of arbitrarily small norm whose coordinate at the monomial `s` is `1`,
  so the distortion is infinite.
- *The bound `a` in (c) is finite.* Take `s` of norm `1` in the previous Check and every `K_i` equal
  to `K = 𝔽_p(t, s)` with p-basis `(t, s)`: the generator bounds hold with `C = 2`, and the
  distortion is `∞`. Along a countably incomplete ultrafilter the ultrapower of `K` is that of
  `𝔽_p((t))` (§5.2), in which `s = Σ_(e<p) μ_e^p t^e` is a relation among the p-monomials of
  `(t, s)` with coefficient `1` at `s`: they do not form a p-basis.
- *A perfect field.* For `r = 0` the empty family is a p-basis exactly when `K` is perfect, with
  the single monomial `1` and distortion `1`.

### Examples

Ultraproducts of `ℂ`, `ℂ_p`, algebraic closures of `𝔽_p((t))` and of `ℚ_p` over the primes;
ultrapowers of `𝔽_p((t))` and `𝔽_p((s))((t))` with their p-bases `(t)` and `(s, t)`; the field
`ℚ_p(p^(1/n) : n ≥ 1)`.

### Dependencies

6.1 uses 1.3, 1.5 and 3.4, and 2.5 for a Check. 6.2 uses 1.3, 3.1, 3.4 and 5.1. 6.3 uses 2.4, 2.5,
3.4, 5.5, 6.1, 6.2 and Mathlib's spectral norm, and, for a Check, DefectOfValuedFields §9.2 and
LocallyAnalyticDistributions §0.3. 6.4 uses 2.4, 3.2 and 3.4, and 3.7 for a Check. 6.5 uses 1.5,
2.4, 3.1 and 3.4, 5.2 for a Check, DerivedDeRhamCohomology §0.23 and
PadicDifferentialEquationsAndRigidCohomology §RD.0.48.

## Downstream consumers

The consumers are three planned parts of ResolutionInPositiveCharacteristic, named below as they
are planned, and PressureLawsAndTaggedPacketsPartIII; the interfaces and sections each uses or is to
use are these.

- ResolutionInPositiveCharacteristicPartIV works with metric ultrapowers of a field of
  characteristic `p`, diagonal data and an embedding into an ultrapower of an algebraic closure. It
  uses Layer 3, §§5.1, 5.3 and 5.5, and Layer 6; spherical completeness there is the centre-nested
  completeness for decreasing radii of §5.4.
- ResolutionInPositiveCharacteristicPartVI forms an ultraproduct of obstructions along
  `Filter.hyperfilter ℕ` and uses Layer 3, §2.5 and §5.5.
- ResolutionInPositiveCharacteristicPartVII works with completions inside metric ultrapowers and
  with specialisation, and uses Layer 3, §2.5, §5.5 and §§6.4–6.5.
- PressureLawsAndTaggedPacketsPartIII §1.1 proves that the norm profiles of its signal models are
  closed under limsups along filters and form a compact set, through reduced products of normed
  algebras, and uses §§1.2, 1.4, 1.5, 2.1–2.3 and 2.5 of Layers 1–2 and §§4.2–4.3 of Layer 4.

## Scope and ownership

This roadmap owns the reduced product of seminormed groups along a proper filter on any index set,
with its ring, module and algebra structures and induced maps (Layers 1–2); the metric ultraproduct
as its case along an ultrafilter, with closed norm conditions, inner products, division rings and
fields, countably complete ultrafilters and the algebraic ultraproduct (Layer 3); compactness of
norm profiles (Layer 4); countable incompleteness, saturation for norm conditions and spherical
completeness of reduced products, with the centre-nested condition (Layer 5); and ultraproducts of
normed fields, including the distortion of finite p-bases and its finiteness for complete fields
(Layer 6).

It leaves to named roadmaps, by section:

- *Ultralimits of pointed pseudometric spaces* are LengthSpacesAndPointedLimitsDictionary §1.7: the
  ultralimit, its representatives, constant families of proper spaces, limits of sets, induced
  Lipschitz maps, principal ultrafilters and the characterisation of countably incomplete
  ultrafilters. §3.7 compares the metric ultraproduct with it, and its statements are used through
  that isometry, not restated. Its completeness along countably incomplete ultrafilters is, through
  §3.7, also the case of ultrafilters of §5.5(a), which is stated for filters and for the stronger
  centre-nested property. In the same way, its near representatives and its completeness for
  complete factors are, through §3.7 and for the pointed spaces `(E_i, 0)`, the cases of
  ultrafilters of the near representatives of §1.3 and of §1.4, which are stated here along every
  proper filter.
- *First-order ultraproducts* with Łoś's theorem are Mathlib's
  (`FirstOrder.Language.Ultraproduct.sentence_realize`), and Keisler's `ℵ₁`-saturation is
  SaturationAndQuantifierElimination §0.4. Łoś's theorem and saturation for formulas of continuous
  logic with quantifiers (BBHU08, Theorem 5.4 and Proposition 7.6; FHS10, Proposition 4.11) are not
  stated here; §3.2 and §5.3 are their quantifier-free forms for norm conditions.
- *Complete ultrafilters and measurable cardinals* are MeasurableCardinalsAndUltrapowers §1.1: an
  ultrafilter that is countably complete and not principal exists only on a set of at least
  measurable cardinality. §3.5 uses only countable completeness.
- *C*-algebra sequence algebras.* The bounded product modulo `c₀` of C*-algebras is CStarAlgebras
  §5.4, and the sequence algebras `A∞` and `A_ω` with projection and unitary lifting, relative
  commutants and pure infiniteness are CStarClassification §5.1. They are the C*-cases of §2.5
  along the cofinite filter and along ultrafilters on `ℕ` that are not principal; their C*-specific
  theory is not restated here. Tracial ultrapowers are VonNeumannAlgebras Layer 12 and FactorRigidity;
  Ocneanu ultrapowers are CategoricalOperatorAlgebras.
- *Hilbert-space ultraproducts of sequences* are built inside a route of VonNeumannAlgebras §13.2,
  whose facts SchattenClassesAndSchurMultipliers §6.4 states; §3.3 is the general statement, for
  any index set and any ultrafilter.
- *Algebraic ultraproducts of valuation domains* and arc descent are ArcTopologyAndDescent §3.6.
  The discrete valuation ring of a family of discrete valuation rings `O_j` along an ultrafilter,
  the product modulo the families whose valuations tend to infinity along it, is
  RationalTwoTorsionTwoConverse §2.6, which states that it is a discrete valuation ring; it is the
  metric ultraproduct of the rings `O_j` normed by `c^(v_j)` for one `0 < c < 1` (§§1.2, 3.1).
  Ultraproducts of continuous rank lattices and of measured systems are
  ContinuousRankLatticesAndFiltrations §§11.4–11.5, and rescaled ultralimits of Hadamard spaces
  ContinuousRankLatticesAndFiltrationsPartII §6.2: they are other objects.
- *Spherical completeness* is Tau Ceti's class `TauCeti.SphericallyCompleteSpace` with the theorems
  it proves; §5.4 adds the centre-nested condition and its comparisons. Spherically complete fields
  are the hypothesis of PadicFunctionalAnalysis §1.3 (orthogonal bases of finite-dimensional
  spaces), LocallyAnalyticDistributions §0.2 (the nonarchimedean Hahn–Banach theorem) and
  EnhancedDerivedSheaves §E1.7 (finite freeness of saturated lattices, for
  `TauCeti.SphericallyCompleteSpace`).
- *Bounded products and quotient rings in Tau Ceti.* The bounded product `lp B ∞` of normed rings
  is Mathlib's (`lp`, with the ring structure `lp.inftyRing` when `‖1‖ = 1` at every index). Its
  `c₀` ideal along the cofinite filter with closedness and the `limsup` formula for the quotient
  norm (`lp.c0Ideal`, `lp.isClosed_c0Ideal`, `lp.norm_mk_c0Ideal`), the closedness of the
  null families along any filter (`lp.isClosed_setOf_tendsto_norm`), and the normed quotient rings,
  algebras and C*-algebras of a seminormed ring by a two-sided ideal
  (`TwoSidedIdeal.Quotient.nonUnitalNormedRing`, `TwoSidedIdeal.Quotient.normedRing`,
  `TwoSidedIdeal.Quotient.normedAlgebra`, `TwoSidedIdeal.Quotient.nonUnitalCStarAlgebra`) are Tau
  Ceti's; Layers 1 and 2 build on them and do not restate them. The norm formula of §1.2 is for
  every proper filter and for seminormed groups, of which Tau Ceti's formula is the case of normed
  rings along the cofinite filter.
- *Banach limits.* The functional on `ℓ∞` that vanishes on `c₀` and is `1` at the constant family
  `1`, with the quotient norm of `1` in `ℓ∞/c₀`, is BanachSpaceTheory §1.3; that norm is a case of
  §1.2.
- *Bounded products of algebraically closed Banach fields* as Banach rings, with their Berkovich
  spectra, are MotivesAndAlgebraicCyclesPartII §0.4; their residue fields at the points of the
  spectrum that are ultrafilters not principal are ultraproducts of the factors, to which §6.1
  applies.
- *p-bases* are DerivedDeRhamCohomology §0.23, realised in Tau Ceti as `TauCeti.IsPBasis`, and
  *valuation p-bases* PadicDifferentialEquationsAndRigidCohomology §RD.0.48; the distortion of a
  finite p-basis and its finiteness for complete fields are §6.5 here.
- Not part of this roadmap's subject: finite representability and the local theory of Banach
  spaces; ultraproducts of Banach lattices and the representation of ultraproducts of `C(K)` and
  `L_p` spaces (HEI80, Proposition 3.2 and Theorem 3.3, p. 76, and §6); residue fields of metric
  ultraproducts of valued fields and their elementary theory (HL22, Proposition 3.10, p. 13).

## Exact supplier contracts

### From Mathlib

- Filters and limits: `Filter.NeBot`, `Filter.Eventually`, `Filter.comap`, `Ultrafilter`,
  `Filter.hyperfilter`, `Filter.hyperfilter_le_cofinite`, `Nat.cofinite_eq_atTop`,
  `CountableInterFilter`,
  `countable_iInter_mem`, `Filter.limsup`, `limsup_add_le` and `limsup_mul_le` (real
  families with boundedness hypotheses), `limsup_max`, `Filter.limsup_const`,
  `Filter.limsup_top_eq_ciSup`, `Filter.limsup_le_limsup`, `Filter.limsup_le_limsup_of_le`,
  `Filter.eventually_lt_of_limsup_lt`, `Filter.le_limsup_of_frequently_le`,
  `Filter.Tendsto.limsup_eq`, `Ultrafilter.eq_pure_of_finite`, `Filter.Tendsto`, `Filter.atTop`,
  `Monotone.map_limsup_of_continuousAt`, `IsCompact.ultrafilter_le_nhds`,
  `isClosed_iff_ultrafilter`, `isCompact_univ_pi`, `IsCompact.of_isClosed_subset`.
- Normed groups and quotients: `SeminormedAddCommGroup`, `AddGroupSeminorm`, `AddSubgroup`,
  `QuotientAddGroup.norm_mk` (the quotient norm is the distance to the subgroup),
  `QuotientAddGroup.norm_lt_iff`, `QuotientAddGroup.norm_mk_eq_zero` (for a closed subgroup),
  `SeparationQuotient` (a normed group, and a normed ring for a seminormed ring), `lp` (which
  requires `NormedAddCommGroup` factors and, for its unital ring structure, factors with
  `‖1‖ = 1`; it serves the comparison of §1.6 and the formal statements), `Memℓp`,
  `Memℓp.infty_mul`, `Memℓp.nsmul`, `Memℓp.zsmul` and `Function.Injective.ring` (from which
  `inftyRingOfMemℓp` builds the unital ring structure of `lp B ∞` for identities of bounded norm,
  along the coercion to families), `lp.inftyRing` and `one_memℓp_infty`
  (the case `‖1‖ = 1`), `TwoSidedIdeal`,
  `LinearIsometryEquiv`, `NormedAddGroupHom`,
  `NormedAddGroupHom.opNorm_le_bound` (for a nonnegative bound), `LinearMap`,
  `LinearMap.mkContinuous` (a linear map with a bound is continuous, over any ring of scalars),
  `ContinuousLinearMap`, `ContinuousLinearMap.opNorm_le_bound` and `ContinuousLinearMap.le_opNorm`
  (the operator norm, defined over nontrivially normed fields only),
  `rescale_to_shell_semi_normed` (over a nontrivially normed field, for a vector of nonzero
  seminorm),
  `Metric.complete_of_convergent_controlled_sequences`, `UniformSpace.Completion` (a normed group
  for a seminormed group) with `UniformSpace.Completion.norm_coe` and
  `UniformSpace.Completion.denseRange_coe`, `ProperSpace`, `IsUltrametricDist`,
  `isUltrametricDist_iff_forall_norm_natCast_le_one` (normed division rings).
- Normed rings and algebras: `NonUnitalNormedRing`, `NormedRing`, `SeminormedCommRing`, `Algebra`,
  `NormOneClass`, `NormMulClass`, `IsPowMul`, `IsBoundedSMul` (the bound `‖c·x‖ ≤ ‖c‖‖x‖` over a
  seminormed ring of scalars), `NormSMulClass`, `NormedSpace`, `NormedAlgebra` (over a normed
  field), `NormedStarGroup`,
  `CStarRing`, `RingSeminorm`, `MulRingSeminorm`, `NormedDivisionRing`, `NormedField`, `CharP`,
  `Units.oneSub`, `NormedRing.inverse_one_sub`, `tsum_geometric_le_of_norm_lt_one` (bound
  `‖1‖ − 1 + (1 − ‖x‖)^(−1)`).
- Inner products: `RCLike`, `InnerProductSpace` (on seminormed groups), `InnerProductSpace.ofNorm`
  (on normed spaces satisfying the parallelogram law).
- Algebra: `Filter.Germ` (ring structure for constant families), `Filter.Product` (no ring
  structure for dependent families), `RingCon`, `ValuationSubring`, `IsLocalRing.ResidueField`,
  `Hyperreal`, `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.stdPart`, `MvPolynomial`,
  `MvPolynomial.eval`, `Polynomial.IsRoot.norm_lt_cauchyBound` (normed division rings),
  `IsAlgClosed.of_exists_root`, `IsAlgClosed.exists_root`, `IsField`, `IsField.toField` (the
  field structure of a ring that is a field, keeping its ring structure), `AlgebraicClosure`,
  `spectralNorm.normedField` (over a complete nontrivially normed ultrametric field, for an
  algebraic extension), `spectralNorm_extends`,
  `isNonarchimedean_spectralNorm`, `PadicComplex.isAlgClosed`,
  `LinearMap.continuous_of_finiteDimensional` (over a complete nontrivially normed field),
  `frobenius`.
- Model theory, for comparison only: `FirstOrder.Language.Ultraproduct.sentence_realize`.

### From Tau Ceti

- `TauCeti.SphericallyCompleteSpace` (every sequence of closed balls with nonnegative radii that
  decreases for inclusion has a common point), with the instance
  `TauCeti.SphericallyCompleteSpace.of_properSpace` (proper spaces), the theorems
  `TauCeti.SphericallyCompleteSpace.completeSpace` (spherically complete spaces are complete) and
  `Isometry.sphericallyCompleteSpace_iff` (invariance under surjective isometries), and, for
  ultrametric spaces, `TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_dist_le_max`
  (a nonempty family of closed balls with `d(c_i, c_j) ≤ max(r_i, r_j)` has a common point), all in
  `TauCeti/Topology/MetricSpace/SphericallyComplete.lean`. The same file has the criteria by chains
  (`TauCeti.sphericallyCompleteSpace_iff_nonempty_sInter_isChain_closedBall`) and by pairwise
  intersecting families (`TauCeti.SphericallyCompleteSpace.nonempty_iInter_closedBall_of_inter_nonempty`),
  which this roadmap does not restate.
- Bounded products: `lp.isClosed_setOf_tendsto_norm` (the families of `lp E ∞` whose norms tend
  to `0` along a filter form a closed set, for normed factors and every filter), in
  `TauCeti/Analysis/Normed/Lp/VanishingAtInfinity.lean`; `lp.c0Ideal` (the `c₀` ideal of `lp B ∞`
  for normed rings, along the cofinite filter), `lp.isClosed_c0Ideal` and `lp.norm_mk_c0Ideal`
  (the quotient norm is the `limsup` along the cofinite filter), in
  `TauCeti/Analysis/Normed/Lp/C0Ideal.lean`.
- Quotient rings: `TwoSidedIdeal.Quotient.mk` (the quotient map of a ring by a two-sided ideal) and
  `TwoSidedIdeal.Quotient.ring` (the quotient of a unital ring by a two-sided ideal is a ring) and
  `TwoSidedIdeal.Quotient.algebra` (over a commutative ring of scalars, an algebra), in
  `TauCeti/RingTheory/TwoSidedIdeal/Quotient.lean`; `TwoSidedIdeal.Quotient.nonUnitalNormedRing`,
  `TwoSidedIdeal.Quotient.normedRing` and `TwoSidedIdeal.Quotient.normedCommRing` (the quotient of
  a seminormed ring, possibly nonunital and noncommutative, by a closed two-sided ideal, with the
  quotient norm), and `TwoSidedIdeal.Quotient.normedAlgebra` (the quotient of a normed algebra over
  a normed field), in `TauCeti/Analysis/Normed/Ring/TwoSidedIdeal.lean`;
  `TwoSidedIdeal.Quotient.nonUnitalCStarAlgebra` (the quotient of a C*-algebra by a closed
  two-sided ideal), in `TauCeti/Analysis/CStarAlgebra/Quotient.lean`.
- p-bases: `TauCeti.IsPBasis` (the p-monomials of a family form a basis over the subfield of
  `p`-th powers), with `TauCeti.IsPBasis.basis` (the resulting basis, whose coordinates are the
  `λ_e`) and `TauCeti.IsPBasis.finite_iff_finiteDimensional` (a p-basis is finite exactly when the
  field has finite degree over its `p`-th powers), in `TauCeti/FieldTheory/Frobenius/PBasis.lean`;
  `TauCeti.pMonomial` (the p-monomial `x^e` of a family), in
  `TauCeti/FieldTheory/Frobenius/PIndependent.lean`.

### From TauCetiRoadmap.LengthSpacesAndPointedLimitsDictionary

- §1.7: the ultralimit of a family of pointed pseudometric spaces along an ultrafilter on any index
  set, principal ones included, as the metric quotient of the families bounded for almost all
  indices under `lim_U d`; its representatives (every point has a representative bounded at every
  index); constant families of proper spaces (the diagonal is onto, and along a countably
  incomplete ultrafilter onto only for proper spaces); the equivalence, for an ultrafilter, of
  `¬ CountableInterFilter U` with the existence of `n : I → ℕ` tending to infinity along `U`; and
  the fact that every ultrafilter on a countable set that is not principal is countably incomplete.

### From TauCetiRoadmap.DerivedDeRhamCohomology

- §0.23: p-bases of a field of characteristic `p` (the monomials with exponents below `p` form a
  basis over `K^p`), and the fact that a p-basis is finite exactly when `[K : K^p]` is finite.

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

- §RD.0.48: valuation p-bases of a valued field of characteristic `p`, whose monomials form a basis
  over `K^p` in which the valuation of an element is the minimum of the valuations of its
  summands.

## References

- [HEI80] S. Heinrich, *Ultraproducts in Banach space theory*, J. reine angew. Math. 313 (1980),
  72–104. Cited: p. 73 (countably incomplete ultrafilters); Proposition 1.5 and Definition 2.1
  (p. 74); the norm formula and Definition 2.2 (p. 75); Proposition 3.1 (p. 76).
- [DAW07] M. Daws, *Ultrapowers of Banach algebras and modules*, Glasg. Math. J. 50 (2008), 539–555;
  arXiv:0708.4029v1, §1.1 (pp. 2–3 of the arXiv version).
- [GLG22] L. C. García-Lirola and G. Grelier, *Lipschitz-free spaces, ultraproducts, and finite
  representability of metric spaces*, arXiv:2207.06108v2, §2.1 (p. 2), Fact 2.1 (p. 3) and the
  proof of Proposition 6.2 (p. 12).
- [MIH26] T. Mihara, *Almost free non-Archimedean Banach spaces and relation to large cardinals*,
  arXiv:2604.10526v2, Proposition 2.7 (p. 10) and Corollary 2.8 (pp. 10–11).
- [HL22] M. Hils and S. M. Ludwig, *An approximate AKE principle for metric valued fields*,
  J. Symb. Log. (2026), doi:10.1017/jsl.2026.10206; arXiv:2208.10186v2, Theorem 3.6 (p. 12),
  Lemma 3.7 (pp. 12–13) and Proposition 3.10 (p. 13), numbered as in arXiv v2.
- [FHS10] I. Farah, B. Hart and D. Sherman, *Model theory of operator algebras II: model theory*,
  arXiv:1004.0741v5, Proposition 4.3 (p. 9), §4.4 and Proposition 4.11 (p. 12).
- [BBHU08] I. Ben Yaacov, A. Berenstein, C. W. Henson and A. Usvyatsov, *Model theory for metric
  structures*, in Model Theory with Applications to Algebra and Analysis, London Math. Soc. Lecture
  Note Ser. 350, Cambridge Univ. Press (2008), 315–427, doi:10.1017/CBO9780511735219.011.
  Cited by number: Proposition 5.3, Theorem 5.4, Theorem 5.8, Definition 7.5 and Proposition 7.6.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  `openai/math`, folder `lean/OAI`, commit 25d68c0 (Apache-2.0), machine-written and not refereed.
  The sections above name, for each statement of which it proves a form, the file and the
  declarations. `Analysis/Nonarchimedean/Ultraproduct/Basic.lean` has the metric ultraproduct of
  seminormed commutative rings with `‖1‖ ≤ 1` along an ultrafilter, as the separation quotient of
  the families bounded for `U`-most indices, computation with representatives, exact norms, and
  the passage of `‖1‖ ≤ 1`, `‖1‖ = 1`, the ultrametric inequality, multiplicative norms and normed
  fields (§§1.3, 2.1, 2.5, 3.1, 3.2, 3.4, 6.2). `Analysis/Nonarchimedean/Ultraproduct/Map.lean` has
  induced contractive ring homomorphisms, the diagonal and units (§§2.3, 2.4, 2.6);
  `Ultraproduct/Completeness.lean` the diagonal choice, completeness and spherical completeness
  (§§1.4, 5.1, 5.5); `Ultraproduct/AlgebraicClosure.lean` algebraic closedness and all radii
  (§§6.1, 6.2); `Analysis/Nonarchimedean/SphericalCompleteness.lean` spherical completeness for
  decreasing radii (§5.4); `Analysis/Nonarchimedean/FieldExtensions.lean` the spherically complete
  algebraically closed extension (§6.3); `Analysis/Nonarchimedean/Saturation/Diagonal.lean`,
  `Saturation/Ultrapower.lean` and `Saturation/PBasis.lean` the diagonal of bounded sequences,
  metric ultrapowers, norm approximation and p-bases (§§5.3, 6.3, 6.4, 6.5);
  `Analysis/Nonarchimedean/PotentArc.lean` the specialisation of polynomial norms (§6.4);
  `RingTheory/Frobenius/Completion.lean` the coefficient bound of p-independent families in
  complete fields (§6.5); `NumberTheory/RankCircuits/Virtual/Profiles.lean`,
  `NumberTheory/RankCircuits/Spectrum/Model.lean` and
  `NumberTheory/EllipticRank/Apex/Hoist/Bool.lean` the limsup seminorm along a filter and the
  compactness of profiles (§§1.1, 2.5, 4.3).
