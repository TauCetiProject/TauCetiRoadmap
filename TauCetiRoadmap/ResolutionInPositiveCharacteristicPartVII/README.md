# Roadmap: resolution in positive characteristic, part VII

**Summary.** This roadmap serves two end goals that the roadmap
DivisorClassesOnSurfacesOverFiniteFields states given named inputs: for smooth projective schemes
of dimension at most two over a finite field, line-bundle classes span the Frobenius-fixed part of
ℓ-adic `H²(1)`; for abelian varieties over global function fields, the Tate–Shafarevich group is
finite and the rank and leading-coefficient formula holds. It reaches them through the named
statement of ResolutionInPositiveCharacteristicPartIII, Abhyankar equality from the coarsening,
which it proves: that statement gives simultaneous refinement there, which with resolving centres
gives the graded affine statement of ResolutionInPositiveCharacteristicPartII, to which the base of
the family, ResolutionInPositiveCharacteristic, reduces its log resolution statement, the input
DivisorClassesOnSurfacesOverFiniteFields names for its second goal.

On the way it proves the two named statements of ResolutionInPositiveCharacteristicPartIV, in that
roadmap's setting: a prime `p`, a complete, algebraically closed, ultrametric normed field `Z` of
characteristic `p`, and inside it a *defect field*, a complete subfield topologically generated over
a perfect subfield with all radii by a p-basis `t₁, …, tₙ`, whose residue field has fewer than `n`
p-independent elements, which carries no potent arc of radius one and has a diagonal-stable metric
ultrapower in `Z`.
Built here: unramified finite Galois extensions inside `Z` (*levels*), close ring maps that fix a
set of marks and land in a level (*marked embeddings*), fields with no marked embedding but the
inclusion (*rigid* fields), averagings of finite groups of close automorphisms, Frobenius chains,
oscillations, and dense families of orthogonal monomials of every real norm.

The headline theorems:

- *Defect fields are empty.* No complete, algebraically closed, ultrametric normed field of
  characteristic `p` contains a defect field of any p-degree.
- *Potent arcs.* Let `F` be a complete ultrametric normed field of characteristic `p`, `k ⊆ F` a
  perfect subfield in which every positive real is a norm, and `x ∈ Fⁿ` a p-basis with `k(x)` dense
  in `F`. If no `n` elements of the residue field of `F` are p-independent, some ring map
  `F → F⟦T⟧` is a potent arc of radius one.
- *Potent extensions of function fields.* Let `k` be perfect of characteristic `p` and `K` an
  ultrametric normed field and `k`-algebra, essentially of finite type over `k`, with `|c| = 1` on
  `k^×` and a p-basis `x ∈ Kⁿ` of finite distortion. If the graded ring of `log|·|` has
  transcendence degree less than `n` over `k`, then `K` has a potent extension.
- *Abhyankar equality from the coarsening.* Let `k` be perfect of characteristic `p`, `A` a finitely
  generated `k`-algebra with fraction field `K` and `M ⊆ K` finite. A log valuation `v` of `K`,
  trivial on `k`, that every capped motion for `M` contracts at its cost and whose values are fixed by
  the scale `β_R` for some `R > 0`, is Abhyankar as soon as its coarsening `α_R ∘ v` is.

The routes use five frame statements of ResolutionInPositiveCharacteristicPartVI.
ResolutionInPositiveCharacteristicPartIV supplies frames, motions, p-bases with distortion, potent
arcs, diagonal data, defect fields and their Cartier data;
ResolutionInPositiveCharacteristicPartIII, log valuations, scales, formal and capped motions;
MetricUltraproductsOfNormedRings, metric ultrapowers; LocalFieldsRamificationPartII identifies levels
with unramified extensions.

## How to read the build

Layer 1 perturbs ring maps along a p-basis, defines levels and marked embeddings and shows that
finitely generated groups of close automorphisms are finite. Layer 2 passes to fixed fields of
Galois-stable groups and builds descending chains of admissible coordinate bases. Layer 3 transfers
unit-ball bounds by traces, averages a group of close automorphisms and bounds its order uniformly
in the level. Layer 4 treats Frobenius chains, residue witnesses, oscillation and the descent of
full residue rank. Layer 5 builds a shift with nontrivial reduction and rigid coordinate bases, drops
one coordinate, and proves that defect fields are empty. Layer 6 proves the potent-arc theorem,
builds dense families of orthogonal monomials and proves that function fields with small graded
transcendence degree have potent extensions. Layer 7 turns potent extensions into motions passing
finite tests and proves Abhyankar equality from the coarsening, with a rescaling of formal motions
into a finitely generated algebra. Layer 8 records what the three
proofs close in the family.

## Conventions

- **The prime and the norms.** `p` is a prime; "of characteristic `p`" is Mathlib `CharP`. Normed
  rings, unit balls `O_R = {|x| ≤ 1}`, residue rings `κ_R`, contractive maps and the distance
  `dist(f, g)` of ring maps are those of ResolutionInPositiveCharacteristicPartIV (Conventions). A
  normed field of characteristic `p` is ultrametric (Mathlib
  `isUltrametricDist_iff_forall_norm_natCast_le_one`). An element or a tuple is *integral* when its
  norm is at most `1`. A subfield *has all radii* when every real `r > 0` is the norm of one of its
  elements.
- **Subfields.** Subfields lie in one ambient normed field `Z` with the restricted norm. For a ring
  map `σ : D → Z` and a frame `g ∈ U_m(D)`, `σ(g) = U_m(σ)(g)`, and the ratio `σ(g)/g = σ(g)·g⁻¹` is
  read in `U_m(Z)` with the frame norm of ResolutionInPositiveCharacteristicPartIV §1.2. For an
  automorphism `σ` of a field `M ⊇ D`, its restriction to `D` is the ring map `x ↦ σ(x)` from `D`
  to `Z`. `κ_D` is the residue field of `D`.
- **Objects of ResolutionInPositiveCharacteristicPartIV, used unchanged.** Frames `U_m(R)` (Tau
  Ceti `TauCeti.upperUnitriangularGroup`), their norm, ratios and reduction (its Layer 1); bounded
  series `B(R)` (Tau Ceti `PowerSeries.HasGaussNorm.subring`), the constant motion `C`, motions,
  Tate series (Mathlib `PowerSeries.IsRestricted`), trivial reduction and the distance from the
  constants (its Layer 2); the distortion of a finite family, orthonormal p-bases, perturbation
  along a p-basis and the largest contractive radius (its Layer 3); frame actions and wound
  reduction (its §§5.1 and 5.2) and the norm gap (its §5.5); potent arcs, potent extensions,
  specialisation of polynomial norms, metric ultrapowers, diagonal data and diagonal-stable
  subfields (its Layer 6); defect fields `(k, F, Ω, t, μ)` of p-degree `n`, the ring `k[X]`, the
  closure `D̂`, coordinate bases `(X; D)`, full residue rank, complete and admissible coordinate
  bases (its §7.1); Cartier data of a coordinate basis (its §8.3), of which this roadmap names the
  components: the *basis change* `g ∈ U_m(D)`, the *original vectors* `y`, the *vectors*
  `Y = g·y`, the *original data* `u` (entries in `k[X]`), the *data* `w = g·u`, the *axis* (the
  orthonormal p-basis of `D̂` in the span of `Y`) and the *Plücker action*, a frame action of some
  degree `N` (its §§5.1(a) and 8.1). "Motion" always means the normed motion of
  ResolutionInPositiveCharacteristicPartIV §2.2, a contractive ring map into bounded series with
  constant term the inclusion.
- **Objects of ResolutionInPositiveCharacteristicPartIII, used unchanged.** The value field `𝕍`
  (Mathlib `Hyperreal`), log valuations, values `value_v`, triviality on `k`, the graded ring
  `gr_v` and Abhyankar valuations (its §§1.1 and 1.2); the scales `α_R`, `β_R` and the spaces `O(R)`,
  `o(R)` (its §1.4); orthogonal p-monomials and Cartier coefficients `C_e` (its §2.1); formal motions,
  shifts and contraction at a cost (its §3.1); capped motions for a finite set and their costs (its
  §4.1). A *formal motion* is a `k`-algebra map `K → K⟦T⟧` with constant term the identity whose
  coefficients preserve a subalgebra; it carries no norm conditions and is not a motion in the sense
  above.
- **The standing hypothesis (H).** `Z` is an ultrametric normed field of characteristic `p`,
  algebraically closed and complete, and `(k, F, Ω, t, μ)` is a defect field of p-degree `n` in `Z`
  (ResolutionInPositiveCharacteristicPartIV §7.1). Where a statement says "under (H)", every name
  `k`, `F`, `Ω`, `t`, `μ`, `n` refers to these data.
- **Universes.** Where a statement quantifies over all ultrametric fields or all algebras, it does
  so in the universe of the fields in play; `k` and `K` lie in one universe in 6.3, 6.4, 7.2 and
  7.3, and the field built in 6.2(i) lies in the universe of `K`. This is the form the formal
  statements need, as in ResolutionInPositiveCharacteristicPartIII, not a restriction of the
  mathematics.
- **Statuses.** Each section carries a status, in the words of
  ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartIV: *T1*,
  the route is complete along OAI26lib; *T2*, the statement is exact and its route an outline along
  OAI26lib; *source form*, the definition or statement is the one OAI26lib has, with no other home
  in the literature or the tree; "T1 given X", complete from the statements X; *given Part VI*, the
  route uses statements of ResolutionInPositiveCharacteristicPartVI, whose routes are that
  roadmap's.
- **General statements in the suppliers.** Two general statements this roadmap needs are sections
  of its suppliers, listed under *Exact supplier contracts*:
  - *intersections and the Frobenius chain of a p-independent family*, DerivedDeRhamCohomology
    §0.27, in its Layer 0;
  - *Krasner's lemma in closed-subfield form*, DefectOfValuedFields §4.3, in its Layer 4.

  Three sections that ResolutionInPositiveCharacteristicPartII adds to its suppliers are cited by
  their titles and clauses: *p-bases of rings*, at the end of DerivedDeRhamCohomology Layer 0;
  *valuation p-bases*, at the end of DefectOfValuedFields Layer 2; *graded rings of valuations*, at
  the end of LocalFieldsRamificationPartII Layer 5. The needs lines cite each of these three as the
  supplier layer it ends, with its title.
- **Reading the library.** OAI26lib is the formal library of the repository openai/math at commit
  25d68c0, folder `lean/OAI`, machine-written and unrefereed; it is read as text and nothing in it
  was built. Its files are cited by path and declaration name, with these short names: RES =
  `AlgebraicGeometry/Resolution`; AR = RES/Arcs; AP = RES/Approximation; S = RES/Simultaneous; NA =
  `Analysis/Nonarchimedean`; UR = NA/Unramified; GC = NA/GaussCylinder; FR = `RingTheory/Frobenius`;
  LV = `RingTheory/LogValuation`.
- **Formal statements.** The companion Lean file states the potent-arc theorem 6.1, with the
  predicate `IsPotentArc` of ResolutionInPositiveCharacteristicPartIV §6.1 that its statement
  needs. The headline theorems 6.4 and 7.3 are not statable at the pins: potent extensions of
  function fields need the graded ring of a valuation, and Abhyankar equality the log valuations,
  scales and capped motions of ResolutionInPositiveCharacteristicPartIII; the file's docstring says
  which carrier each lacks. The headline theorem 5.4 is statable at the pins but not stated in the
  file: its carriers, metric ultrapowers, diagonal data and defect fields, are definitions of
  ResolutionInPositiveCharacteristicPartIV (its §§6.2, 6.3 and 7.1), which that roadmap's companion
  Lean file declares with real bodies; the file cannot import another roadmap's module, and
  restating them would copy about seventy-five lines of that roadmap's definitions.
- **Two names changed.** OAI26lib's "Frobenius tower" is the *Frobenius chain* here, and its "Gauss
  cylinder" is a *Gauss monomial family* (6.2): both names already denote other objects in the
  tree.

## Layer 1: Perturbation, levels and marked embeddings

A ring map within distance less than one of an inclusion is determined by its values on a p-basis
of small distortion. Levels are the finite Galois extensions inside `Z` on which no nontrivial
automorphism acts trivially on residues; marked embeddings are close maps that fix a set of marks
and land in a level, and the groups they generate are finite.

### 1.1 Automorphisms and agreement along a p-basis

Let `E` be a normed field of characteristic `p` and `x ∈ Eⁿ` a p-basis of distortion at most `a`
(ResolutionInPositiveCharacteristicPartIV §3.1). For a ring map `f : E → A` into an ultrametric
normed commutative ring with `|f(y)| ≤ |y|`, a ring map `g` with `|g(y) − f(y)| ≤ d·|y|` for every
`y`, `a·d < 1` and `g(x_i) = f(x_i)` for every `i` is `f`; and for complete `A`, `u ≥ 0` with
`a²u < 1` and `Y ∈ Aⁿ` with `|Y_i − f(x_i)| ≤ u·|x_i|`, some ring map `g` has `g(x_i) = Y_i` and
`|g(y) − f(y)| ≤ a·u·|y|`. These are ResolutionInPositiveCharacteristicPartIV §3.5(b) and (c).
Prove (OAI26lib, FR/Perturbation.lean: IsPBasis.perturb_unique, eq_of_iterated_roots,
IsPBasis.exists_perturbation, IsPBasis.exists_isometricEquiv_of_close):

- (a) *Automorphisms.* If `E` is complete, `u ≥ 0` with `a²u < 1`, and `Y ∈ Eⁿ` has
  `|Y_i − x_i| ≤ u·|x_i|` for every `i`, some isometric field automorphism `e` of `E` has
  `e(x_i) = Y_i` for every `i` and `|e(y) − y| ≤ a·u·|y|` for every `y`.
- (b) *Agreement at p-power roots.* Let `A` be any normed commutative ring, `0 ≤ d < 1`, and
  `f, g : E → A` ring maps with `|g(y) − f(y)| ≤ d·|y|` for every `y`. Then `g(y) = f(y)` for every
  `y ∈ E` that has a `p^m`-th root in `E` for every `m ≥ 0`; in particular `f` and `g` agree on
  every perfect subfield of `E`.

Route:

1. *(a)* ResolutionInPositiveCharacteristicPartIV §3.5(c), with `A = E` and `f` the identity, gives a
   ring map `e` with `e(x_i) = Y_i` and `|e(y) − y| ≤ a·u·|y|`, and `a·u ≤ a²u < 1` since `a ≥ 1`.
   For `y ≠ 0` the ultrametric inequality and `|e(y) − y| < |y|` give `|e(y)| = |y|`, so `e` is
   isometric and injective. For `y ∈ E`, the map `z ↦ y − (e(z) − z)` is a contraction of the
   complete `E` with constant `a·u` (Mathlib `ContractingWith`); its fixed point `z` has `e(z) = y`,
   so `e` is onto.
2. *(b)* If `A = 0` there is nothing to prove. Otherwise `A` has characteristic `p`, as
   `p·1 = f(p·1) = 0`. For `z` with `z^(p^m) = y`, `g(y) − f(y) = (g(z) − f(z))^(p^m)`, so
   `|g(y) − f(y)| ≤ (d·|z|)^(p^m) = d^(p^m)·|y|`, which tends to `0` as `m` grows.

*Needs:* ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §3.5;
Mathlib `ContractingWith`, `ContractingWith.fixedPoint`.

**Checks.**

- *Roots of every order are needed in (b).* In `E = A = 𝔽_p((t))` with `|t| = 1/2`, the substitution
  `g(y)(t) = y(t + t²)` is a ring automorphism with `|g(y) − y| ≤ (1/2)·|y|`: for `y = tⁿ·v` with
  `v` a unit power series, `g(y) − y = tⁿ·((1 + t)ⁿ·v(t + t²) − v(t))` and the bracket lies in
  `t·𝔽_p⟦t⟧`. Yet `g(t) = t + t² ≠ t`, and `t` has no p-th root in `E`.
- *(a) at distortion one.* In `𝔽_p((t))` the p-basis `(t)` has distortion `1`
  (ResolutionInPositiveCharacteristicPartIV §3.1, Checks). For `Y = (t + t²)`, `u = 1/2` and
  `a²u = 1/2 < 1`, and (a) gives an isometric automorphism with `t ↦ t + t²`, the map of the
  previous Check, moving every `y` by at most `(1/2)·|y|`.
- *The bound `a²u < 1` cannot be dropped in (a).* For `Y = (0)`, `u = 1`, no automorphism sends `t`
  to `0`.

*Status:* (a) T2, in source form (the estimates in the distortion are the collection's);
(b) T1.

### 1.2 Levels

Let `D ⊆ M` be subfields of a normed field `Z`. `M` is a *level over `D`* if `M/D` is finite and
Galois and every `γ ≠ 1` in `Gal(M/D)` has `|γ(x) − x| = 1` for some `x ∈ M` with `|x| ≤ 1`. A ring
map from a field to `Z` *lands in a level over `D`* if its image lies in some level over `D`
(OAI26lib, UR/Basic.lean: IsLevel, InLevel). Prove, for `Z` ultrametric and algebraically closed and
`D` complete (OAI26lib, UR/Extension.lean, among them exists_level_split; UR/Trace.lean):

- (a) A level over `D` is complete, and `Gal(M/D)` acts on it by isometries.
- (b) `D` is a level over itself, and any two levels over `D` lie in a common level over `D`.
- (c) A ring map that lands in a level over `D` lands in a level over every complete subfield
  `M′ ⊇ D` of `Z`.
- (d) A separable polynomial `f ∈ D[X]` whose roots in `Z` are integral and pairwise at distance `1`
  splits in a level over `D`.
- (e) A level `M` over `D` contains an integral `t` with `Σ_(γ ∈ Gal(M/D)) γ(t) = 1`.
- (f) If `Z` has characteristic `p`, a finite p-basis of `D` is a p-basis of every level `M` over
  `D`, with the same distortion.
- (g) *Levels are the unramified Galois extensions.* A finite Galois extension `M` of `D` in `Z` is
  a level over `D` exactly when its inertia group `{γ : |γ(x) − x| < 1 for every integral x ∈ M}`
  is trivial, exactly when `M/D` is unramified in the sense of LocalFieldsRamificationPartII §2.3.

Route (outline):

1. *(a), (g)* `D` is complete for a valuation of rank at most one, hence henselian. If the norm of
   `D` is nontrivial, the norm of `Z` restricts on the finite extension `M` to the unique extension
   of that of `D` (Mathlib `spectralNorm_unique`, stated for a nontrivially normed base). If it is
   trivial, the norm of `M` is trivial: an element `y ≠ 0` of `M` with `|y| > 1` would make the
   leading term of its equation over `D` strictly larger than the others, whose coefficients have
   norm at most one, and the same holds for `y⁻¹`. Either way every `γ ∈ Gal(M/D)` preserves the
   norm of `M`; `M` is finite-dimensional over the complete `D`, hence complete. For integral `x`,
   `|γ(x) − x| ≤ 1`; so a level is exactly a Galois
   extension whose inertia group is trivial. By LocalFieldsRamificationPartII §2.2 the inertia
   subgroup fixes the maximal unramified subextension, and by its §2.3 that subextension is all of
   `M` exactly when `M/D` is unramified.
2. *(b), (c)* The compositum of two unramified extensions is unramified; a level `M` over `D` and a
   complete `M′ ⊇ D` give the unramified extension `M·M′` of `M′`, Galois over `M′` with group a
   subgroup of `Gal(M/D)`.
3. *(d)* The reductions of the roots are distinct, so the reduction of `f` (after scaling to a
   monic integral polynomial) is separable; the splitting field of `f` is then unramified
   (LocalFieldsRamificationPartII §2.3: over a henselian field, finite unramified extensions
   correspond to finite separable residue extensions).
4. *(e)* The residue extension `κ_M/κ_D` is separable of degree `[M : D]`, so its trace is onto; lift
   an element of residue trace `1` and correct by an element of `D` of norm less than one: the
   trace is `1 + δ` with `|δ| < 1`, and dividing by `1 + δ ∈ D` keeps the element integral.
5. *(f)* `M/D` is separable, so a p-basis of `D` stays one (clause (f) of *p-bases of rings*, the
   section ResolutionInPositiveCharacteristicPartII adds at the end of DerivedDeRhamCohomology
   Layer 0). `M` has a `D`-basis `w_j` of units whose
   residues form a `κ_D`-basis of `κ_M`, and so do the `w_j^p`, `κ_M/κ_D` being separable; a p-sum
   with coefficients in `M` is `Σ_j w_j^p·s_j` with `s_j` p-sums over `D`, whose norm is
   `max_j |s_j|`. So the distortion over `M` is that over `D`.

*Needs:* LocalFieldsRamificationPartII §2.2; LocalFieldsRamificationPartII §2.3;
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer);
ResolutionInPositiveCharacteristicPartIV §3.1; Mathlib `IsGalois`, `spectralNorm_unique`,
`Algebra.trace`.

**Checks.**

- *An unramified level.* `M = 𝔽_(p²)((t))` over `D = 𝔽_p((t))`: `Gal(M/D)` is generated by the
  Frobenius `γ` of `𝔽_(p²)`, and for `ω ∈ 𝔽_(p²) ∖ 𝔽_p`, `|γ(ω) − ω| = |ω^p − ω| = 1`, a nonzero
  constant. So `M` is a level, and LocalFieldsRamificationPartII §2.3, Checks, lists `M/D` as
  unramified.
- *A ramified extension is not a level, and integrality is needed in the definition.* Let
  `D = 𝔽_p((t))` and `M = D(u)` with `u^p − u = t⁻¹`. `Gal(M/D)` is generated by `γ : u ↦ u + 1`, and
  `|γ(u) − u| = 1`; but `|u| = |t|^(−1/p) > 1`, the extension is totally ramified with residue field
  `𝔽_p`, and every integral `x` has `|γ(x) − x| < 1`. A definition asking for any `x` with
  `|γ(x) − x| = 1` would wrongly count `M` as a level.
- *(e) for the unramified quadratic level.* Any `c ∈ 𝔽_(p²)` with `c + c^p = 1` serves as `t`; one
  exists because the trace `𝔽_(p²) → 𝔽_p` is onto.

*Status:* the definition in source form; the facts (a)–(f) T2. (g) is written here, T1
from LocalFieldsRamificationPartII §§2.2 and 2.3.

### 1.3 Close maps and marked embeddings

Let `Z` be an ultrametric normed field, `D ⊆ M` subfields and `Y ⊆ Z`. Define (OAI26lib,
AR/MarkedEmbedding.lean: MarkedEmbedding.IsClose, MarkedEmbedding, IsRigid, automorphisms,
IsGaloisStable, restrictAutomorphism, ReflectsCloseness):

- A ring map `σ : D → Z` is *close* if some `c ∈ (0, 1)` has `|σ(x) − x| ≤ c·|x|` for every `x ∈ D`.
  A close map is isometric.
- `σ` is a *marked embedding of `D` for `Y`* if it is close, fixes every element of `D ∩ Y` and
  lands in a level over `D` (1.2). `D` is *rigid for `Y`* if the inclusion is its only marked
  embedding for `Y`.
- `A_Y(M)` is the group of field automorphisms `σ` of `M` such that some `c < 1` has
  `|σ(x) − x| ≤ c·|x|` for every `x ∈ M`, and that fix every element of `M ∩ Y`.
- A subgroup `H` of the automorphism group of `M` is *Galois stable over `D`* if `γσγ⁻¹ ∈ H` for
  every `σ ∈ H` and `γ ∈ Gal(M/D)`.
- For `C ⊆ D`, `D` *reflects closeness over `C`* if every ring map `D → Z` whose restriction to `C`
  is close is close.

Prove, for `Z` of characteristic `p`:

- (i) Two close maps `D → Z` that agree on a finite p-basis of `D` of distortion `1` are equal. A
  close map fixes every element of every perfect subfield of `D`.
- (ii) Let `M ⊇ D` be complete, `τ : D → Z` close with values in `M`, and `x` a finite p-basis of
  `D` of distortion `1` that is also a p-basis of `M` of distortion `1`. Then `τ` is the restriction
  of an automorphism `σ` of `M` that is close (as a map `M → Z`).
- (iii) If `M` is a level over `D`, the restriction to `D` of every `σ ∈ A_Y(M)` is a marked
  embedding of `D` for `Y`, and it is the inclusion only for `σ = 1`.

Route:

1. *(i)* For close `σ, τ` with constants `c, c′`, `|σ(x) − τ(x)| ≤ max(c, c′)·|x|` and both are
   isometric; ResolutionInPositiveCharacteristicPartIV §3.5(b) with `a = 1` gives `σ = τ`. The second
   clause is 1.1(b) for `σ` and the inclusion.
2. *(ii)* 1.1(a) in `M` with `Y_i = τ(x_i)`, `u = c` and `a = 1` gives a close automorphism `σ` of `M`
   with `σ(x_i) = τ(x_i)`; its restriction and `τ` are close and agree on `x`, so they are equal by
   (i).
3. *(iii)* Closeness and the marks restrict, and the restriction lands in `M`. If the restriction is
   the inclusion, `σ ∈ Gal(M/D)`; were `σ ≠ 1`, some integral `x` would have `|σ(x) − x| = 1`,
   against `|σ(x) − x| ≤ c·|x| < 1`.

*Needs:* 1.1, 1.2; ResolutionInPositiveCharacteristicPartIV §3.1;
ResolutionInPositiveCharacteristicPartIV §3.5.

**Checks.**

- *The inclusion is close,* with any `c ∈ (0, 1)`, and it is a marked embedding for every `Y`, since
  `D` is a level over itself (1.2(b)).
- *Isometric is not close.* For `D = 𝔽_p((t))` with `p ≠ 2` and the substitution `σ(y)(t) = y(2t)`,
  `σ` is isometric but `|σ(t) − t| = |t|`, so no `c < 1` serves.
- *(iii) on the quadratic level.* For `M = 𝔽_(p²)((t))` over `𝔽_p((t))`, the Frobenius `γ` of
  `𝔽_(p²)` restricts to the inclusion of `D`, and it is not in `A_Y(M)`: it moves `ω` by `1`.

*Status:* definitions in source form; (i), (iii) T1; (ii) T1 given 1.1(a) (T2).

### 1.4 Finite groups of close automorphisms

Keep `Z` ultrametric of characteristic `p`. Prove (OAI26lib, AR/MarkedEmbedding.lean:
automorphisms.finite_closure, automorphisms.exists_finite_galoisStable):

- (iv) If `Y` contains a finite p-basis of `M` of finite distortion, every subgroup of `A_Y(M)`
  generated by finitely many elements is finite.
- (v) Let `M ⊇ D` be complete and finite over `D` with `Gal(M/D)` acting by isometries, `Y ⊆ D`
  containing a finite p-basis of `M`, `S ⊆ A_Y(M)` finite, and `g ∈ U_m(D)` with
  `|σ(g)/g| ≤ 1` for every `σ ∈ S`. Then some finite subgroup `H ⊆ A_Y(M)`, Galois stable over `D`,
  contains `S` and has `|σ(g)/g| ≤ 1` for every `σ ∈ H`.

Route (outline, along OAI26lib):

1. *(iv)* Every element of the group fixes the p-basis `x ⊆ Y` and lies within one constant `c < 1`
   of the identity (the ultrametric inequality along products, the factors being isometric). By
   induction on the length of words in the generators, for every `N` the group lies within `c^N` of
   finitely many approximating maps. With `a·c^N < 1`, `a` the distortion of `x`, two elements
   within `c^N` of one approximant agree on `x` and are within `c^N` of each other, so they are
   equal by ResolutionInPositiveCharacteristicPartIV §3.5(b).
2. *(v)* Let `H` be generated by the `Gal(M/D)`-conjugates `γσγ⁻¹` of the members of `S`. Conjugation
   keeps `A_Y(M)`, since `γ` fixes `Y ⊆ D` and is an isometry, and keeps the ratio bound, since `γ`
   fixes `g` and preserves the frame norm (ResolutionInPositiveCharacteristicPartIV §1.2(b)); the
   isometries with `|σ(g)/g| ≤ 1` form a group by ResolutionInPositiveCharacteristicPartIV §1.2(d).
   The p-basis has finite distortion as `M` is complete (ResolutionInPositiveCharacteristicPartIV
   §3.1(c)), and (iv) makes `H` finite.

*Needs:* 1.3; ResolutionInPositiveCharacteristicPartIV §1.2;
ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §3.5.

**Checks.**

- *Marks containing a p-basis are needed in (iv).* In `M = 𝔽_p(s)((t))`, with `𝔽_p(s)` trivially
  normed and `|t| = 1/2`, the map `σ` with `σ(s) = s(1 + t)` and `σ(t) = t`, extended to Laurent
  series by expanding coefficients in `t`, is an automorphism with `|σ(y) − y| ≤ (1/2)·|y|` fixing
  `Y = {t}`. `σ^m(s) = s(1 + t)^m`, and `(1 + t)^m ≠ 1` for `m ≥ 1`, so `σ` generates an infinite
  subgroup of `A_Y(M)`; `Y` contains no p-basis of `M`, whose p-rank is `2`.
- *(v) with `S` empty* holds with `H = {1}`.

*Status:* (iv), (v) T2.

### Examples

The unramified level `𝔽_(p²)((t))` over `𝔽_p((t))` and the ramified Artin–Schreier extension that is
not one (1.2); the close substitution `t ↦ t + t²` of `𝔽_p((t))` (1.1); the infinite group of close
automorphisms of `𝔽_p(s)((t))` fixing `t` (1.4).

### Dependencies

1.1 uses ResolutionInPositiveCharacteristicPartIV §3.1 and
ResolutionInPositiveCharacteristicPartIV §3.5. 1.2 uses LocalFieldsRamificationPartII §§2.2 and 2.3,
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer) and
ResolutionInPositiveCharacteristicPartIV §3.1. 1.3 uses 1.1, 1.2,
ResolutionInPositiveCharacteristicPartIV §3.1 and ResolutionInPositiveCharacteristicPartIV §3.5. 1.4
uses 1.3, ResolutionInPositiveCharacteristicPartIV §1.2, ResolutionInPositiveCharacteristicPartIV §3.1
and ResolutionInPositiveCharacteristicPartIV §3.5.

## Layer 2: Fixed fields and descending chains

A finite group of close automorphisms of a level, stable under the Galois group, has a fixed field
over which the original field is finite and separable, and over which closeness is reflected.
Repeated, this gives descending chains of admissible coordinate bases as long as no field in reach
is rigid. The layer ends with the facts on diagonal-stable subfields that the descent of Layer 5
uses.

### 2.1 Coordinate bases under intersections and finite subextensions

Let `Z` be ultrametric of characteristic `p` and `(k, F, Ω, t, μ)` a defect field of p-degree `n`
in `Z`. Prove (OAI26lib, AR/DefectField.lean: CoordinateBasis.iInf, FullResidueRank.of_finite_extension,
AdmissibleBasis.of_finite_extension):

- (a) If `D_0 ⊇ D_1 ⊇ ⋯` are subfields and `(X; D_i)` is a coordinate basis for every `i`, then
  `(X; ⋂_i D_i)` is a coordinate basis.
- (b) Let `Z` be complete, `C ⊆ D` and `D` finite over `C`. If `D` has full residue rank, so has `C`.
- (c) If moreover `(X; D)` is admissible, `C` is diagonal-stable and `k[X] ⊆ C`, then `(X; C)` is
  admissible.

Route:

1. *(a)* `X` is a p-basis of every `D_i`, hence of the intersection, by clause (1) of
   DerivedDeRhamCohomology §0.27; `X` is powered, and
   `k ⊆ ⋂_i D_i ⊆ Ω`.
2. *(b)* `D̂ = Ĉ·D`: the right side is finite over the complete `Ĉ`, hence complete
   (DefectOfValuedFields §4.1, finite-dimensional spaces over a complete field), and it contains `D`
   and the `t_i`. So `κ_D̂` is finite over `κ_Ĉ` (DefectOfValuedFields §1.1) and they have the same
   p-rank (clause (f) of *p-bases of rings*); `n` p-independent residues in `κ_D̂` give `n` in
   `κ_Ĉ`.
3. *(c)* `X ⊆ k[X] ⊆ C`, `X` is p-independent in `C`, and `C` has the p-rank of `D`
   (clause (f) of *p-bases of rings*), so `X` is a p-basis of `C`. `C` has full residue rank by
   (b); it is spherically complete, being diagonal-stable (ResolutionInPositiveCharacteristicPartIV
   §6.3(b)); and `κ_C` is infinite, `κ_D` being infinite and finite over it.

*Needs:* DerivedDeRhamCohomology §0.27; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the
section ResolutionInPositiveCharacteristicPartII adds at the end of that layer); DefectOfValuedFields
§1.1;
DefectOfValuedFields §4.1; ResolutionInPositiveCharacteristicPartIV §6.3;
ResolutionInPositiveCharacteristicPartIV §7.1.

**Checks.**

- *The chain is decreasing.* For `Z` complete and the coordinate bases `(t; Ω)` and `(t; F)` of a
  defect field (ResolutionInPositiveCharacteristicPartIV §7.1, Checks, and the definition of `F`), the
  intersection `F` is again one, as (a) says for the chain `Ω ⊇ F ⊇ F ⊇ ⋯`. This only shows that (a)
  agrees with the definition of `F`, whose intersection is a member of the chain.
- *The intersection need not be a member.* The p-basis step of (a) on a chain with no last member:
  take `t, u_0, u_1, …` algebraically independent over `𝔽_p` and `P_i` the perfect closure of
  `𝔽_p(u_i, u_(i+1), …)`. Each `P_i(t)` has p-basis `(t)`, its p-th powers being `P_i(t^p)`, of
  index `p`; `u_i ∈ P_i(t) ∖ P_(i+1)(t)`, as `u_i` is transcendental over `𝔽_p(t, u_(i+1), …)`, over
  which `P_(i+1)(t)` is algebraic. The intersection is `𝔽_p(t)`, again with p-basis `(t)`: an element
  of every `P_i(t)`, written `g/h` with `h` monic and coprime to `g` over `P_i`, is so written over
  `P_0`, where that form is unique, so the coefficients of `g` and `h` lie in every `P_i`; and
  `⋂_i P_i = 𝔽_p`, an element of `P_0` lying in the perfect closures of `𝔽_p(u_0, …, u_N)` and of
  `𝔽_p(u_(N+1), …)` for some `N`, which meet in `𝔽_p`.
- *Finiteness is needed in (b).* For `Z` complete, as in (b), `Ω` has full residue rank: it is
  spherically complete with all radii and p-basis `t`, so `κ_Ω` has p-rank `n`
  (ResolutionInPositiveCharacteristicPartIV §3.2(b)). `F ⊆ Ω` does not: `F̂ = F`, and `κ_F` has fewer
  than `n` p-independent elements by the clause (defect); consistently, `Ω` is not finite over `F`.

*Status:* (a)–(c) T1 given DerivedDeRhamCohomology §0.27.

### 2.2 Fixed fields of Galois-stable groups

Let `Z` be algebraically closed, `D ⊆ M` subfields with `M/D` finite and Galois, and `H` a finite
group of automorphisms of `M`, Galois stable over `D`. Prove: the field
`C = {x ∈ D : σ(x) = x for every σ ∈ H}` has `D/C` finite and separable, and every ring map
`D → Z` that is the identity on `C` is the restriction of some `σ ∈ H` (OAI26lib,
AR/FixedField.lean: IsGaloisStable.exists_fixed_field).

Route: `H` is normalised by `Gal(M/D)`, so `G = H·Gal(M/D)` is a finite group of automorphisms of
`M`; its fixed field is `C`, an element of `M` fixed by `Gal(M/D)` lying in `D`. By Artin's theorem
`M/C` is finite and Galois with group `G` (Mathlib `FixedPoints.finrank_eq_card`,
`IsGalois.fixedField_fixingSubgroup`), so `D/C` is finite and separable. A `C`-embedding
`τ : D → Z` extends to `M`, and as `M/C` is normal the extension is an element `hγ` of `G`,
`h ∈ H`, `γ ∈ Gal(M/D)`, whose restriction to `D` is that of `h`.

*Needs:* 1.3; Mathlib `FixedPoints.finrank_eq_card`, `IsGalois.fixedField_fixingSubgroup`,
`IsAlgClosed.lift`.

**Checks.**

- *`H` trivial.* Then `C = D`, and the only ring map `D → Z` fixing `D` is the inclusion, the
  restriction of `1`.
- *`H = Gal(M/D)`* is Galois stable and fixes `D` pointwise, so again `C = D`: the fixed field is
  taken in `D`, not in `M`.

*Status:* T1.

### 2.3 Reflection of closeness

Let `Z` be ultrametric, algebraically closed and of characteristic `p`, and `C ⊆ D` subfields with
`D/C` finite and separable. Suppose that every ring map `D → Z` whose restriction to `C` is
isometric is isometric, and that every ring map `D → Z` that is the identity on `C` is close. Prove:
`D` reflects closeness over `C` (OAI26lib, AR/FixedField.lean: ReflectsCloseness.of_embeddings).

Route (outline, along OAI26lib, written out):

1. Let `τ : D → Z` be close on `C` with constant `d < 1`; it is isometric on `C`, hence isometric.
   Let `e_1, …, e_r` be the `C`-embeddings of `D` into `Z`, close with one constant `c < 1` and
   isometric, and `t ∈ D` with `Tr_(D/C)(t) = Σ_j e_j(t) = 1` (Mathlib `trace_eq_sum_embeddings`).
2. For `x ∈ D` and `m ≥ 0` put `y = x^(p^m)` and `s = Tr_(D/C)(t·y) ∈ C`. Then
   `y − s = Σ_j e_j(t)·(y − e_j(y))` and `y − e_j(y) = (x − e_j(x))^(p^m)`, so
   `|y − s| ≤ ε_m·|y|` with `ε_m = |t|·c^(p^m)`, which is less than `1` for large `m`.
3. `τ(y) − y = (τ(s) − s) + (τ(y − s) − (y − s))` has norm at most `max(d, ε_m)·|y|`, as
   `|s| ≤ |y|` and `τ` is isometric. Since `τ(y) − y = (τ(x) − x)^(p^m)`,
   `|τ(x) − x| ≤ max(d, ε_m)^(p^(−m))·|x|`, a constant less than `1`.

This is the trace device of PadicDifferentialEquationsAndRigidCohomology §RD.0.51 (the
characteristic-`p` approximation of an algebraic element by traces), which is compared with it.

*Needs:* 1.3; Mathlib `trace_eq_sum_embeddings`, `Algebra.IsSeparable`.

**Checks.**

- *Close `C`-embeddings are needed.* For `D = 𝔽_(p²)((t))` over `C = 𝔽_p((t))`, the Frobenius `γ`
  of `𝔽_(p²)` is the identity on `C`, hence close on `C`, but moves `ω ∈ 𝔽_(p²) ∖ 𝔽_p` by `1`: `D`
  does not reflect closeness over `C`, and indeed `γ` is a `C`-embedding that is not close.
- *`C = D`* reflects closeness trivially.

*Status:* T2.

### 2.4 Diagonal stability of fixed fields

Let `Z` be ultrametric of characteristic `p` with a diagonal datum
(ResolutionInPositiveCharacteristicPartIV §6.3), and `D` a diagonal-stable subfield with a finite
orthonormal p-basis. Prove: the subfield of the elements of `D` fixed by countably many given close
maps `D → Z` is diagonal-stable (OAI26lib, AR/FixedField.lean, the commutation of close maps with
diagonals).

Route (outline): write an element of `D` through `j` successive p-expansions in the orthonormal
p-basis `b`; a close map `σ` with constant `c` moves the coefficient of a p-expansion by at most
`c` relative to its norm, and after `j` expansions its error is at most `c^(p^j)` times the norm
(the error bound of a p-sum, `|σ(Σ_e a_e^p b^e) − Σ_e d_e^p σ(b)^e| ≤ r^p·|Σ_e a_e^p b^e|` when every
`|σ(a_e) − d_e| ≤ r·|a_e|`). So `σ` commutes with taking a diagonal up to an error tending to `0`,
and a diagonal of a sequence of fixed elements is fixed for `Φ`-most indices. Countably many
conditions hold together because `Φ` is closed under countable intersections
(ResolutionInPositiveCharacteristicPartIV §6.3(a)).

*Needs:* 1.3; ResolutionInPositiveCharacteristicPartIV §3.1;
ResolutionInPositiveCharacteristicPartIV §6.3.

**Checks.**

- *No maps.* With no close maps the fixed field is `D`, diagonal-stable by hypothesis.

*Status:* T2.

### 2.5 Groups of marked embeddings and their fixed fields

Let `Z` be ultrametric, of characteristic `p` and algebraically closed, and `(k, F, Ω, t, μ)` a
defect field of p-degree `n` in `Z`. Prove (OAI26lib, AR/FixedField.lean:
CompleteCoordinateBasis.exists_realizing_group, AdmissibleBasis.exists_fixed_field):

- (iv) Let `(X; D)` be a complete coordinate basis, `g ∈ U_m(D)`, and `σ_1, …, σ_r` marked
  embeddings of `D` for `k[X]` with `|σ_j(g)/g| ≤ 1`. There are a level `M` over `D` and a finite
  subgroup `H ⊆ A_(k[X])(M)`, Galois stable over `D`, such that `|σ(g)/g| ≤ 1` for every `σ ∈ H`
  and every `σ_j` is the restriction of an element of `H`.
- (v) Let `Z` also be complete, `(X; D)` admissible, `M` a level over `D` and `H ⊆ A_(k[X])(M)` a
  finite subgroup, Galois stable over `D`. There is a subfield `C ⊆ D`, the fixed field of 2.2,
  such that `D/C` is finite and separable, `D` reflects closeness over `C`, `(X; C)` is admissible,
  and the ring maps `D → Z` that are the identity on `C` are exactly the restrictions of the
  elements of `H`.

Route:

1. *(iv)* 1.2(b) gives a common level `M` for the `σ_j`. `D` is spherically complete, hence
   complete, and `M` is complete (1.2(a)). `D` has an orthonormal p-basis
   (ResolutionInPositiveCharacteristicPartIV §7.1(b)), which stays one in `M` (1.2(f)). 1.3(ii)
   extends each `σ_j` to a close automorphism of `M`, which fixes `k[X] ⊆ D` and so lies in
   `A_(k[X])(M)`. 1.4(v), with `Y = k[X] ⊇ X`, a p-basis of `M` (1.2(f)), gives `H`.
2. *(v)* 2.2 gives `C`, finite and separable under `D`, whose `C`-embeddings are the restrictions
   of `H`. Those restrictions are close (1.3(iii)) and finitely many, so 2.4 makes `C`
   diagonal-stable. They fix `k[X]`, so `k[X] ⊆ C`, and 2.1(c) makes `(X; C)` admissible. A ring
   map `D → Z` isometric on the complete `C` is isometric, the norm of `D` being the unique extension
   of that of `C` (Mathlib `spectralNorm_unique`); so 2.3 applies.

*Needs:* 1.2, 1.3, 1.4, 2.1, 2.2, 2.3, 2.4; ResolutionInPositiveCharacteristicPartIV §1.2;
ResolutionInPositiveCharacteristicPartIV §7.1; Mathlib `spectralNorm_unique`.

**Checks.**

- *No embeddings.* For `r = 0`, (iv) holds with `M = D` and `H = {1}`, and (v) then gives `C = D`.

*Status:* (iv) T1 given 1.2 and 1.4(v) (T2) and 1.3(ii); (v) T2.

### 2.6 Descending chains of admissible coordinate bases

Assume (H). Prove (OAI26lib, AR/FixedField.lean: AdmissibleBasis.exists_strict_subfield,
AdmissibleBasis.exists_descending_chain):

- (a) If `(X; D)` is admissible and `D` is not rigid for `k[X]`, some `C ⊊ D` has `(X; C)`
  admissible, `D/C` finite and separable, and `D` reflecting closeness over `C`.
- (b) If `(X; D)` is admissible and no admissible `(X; C)` has `C` rigid for `k[X]`, there are
  subfields `C_0 ⊋ C_1 ⊋ ⋯` of `D` such that every `(X; C_i)` is admissible, every `D/C_i` is finite
  and separable, and `D` reflects closeness over every `C_i`.

Route:

1. *(a)* Take a marked embedding `σ ≠` inclusion. 2.5(iv) for `σ` and the empty frame (`m = 0`)
   gives `M` and `H`, and 2.5(v) gives `C`. `σ` is the restriction of an element of `H`, so it is
   the identity on `C`; it is not the identity on `D`, so `C ≠ D`.
2. *(b)* Put `C_0 = D` and, by dependent choice, `C_(i+1)` from (a) for `C_i`, which is admissible
   and, by hypothesis, not rigid. Finite separability and reflection of closeness are transitive in
   towers.

*Needs:* 1.3, 2.5; ResolutionInPositiveCharacteristicPartIV §7.1.

**Checks.**

- *A rigid field stops the chain.* If `D` is rigid for `k[X]`, (a) has no hypothesis to work with,
  and (b)'s hypothesis fails at `C = D`.

*Status:* (a) T1 given 2.5(iv) and 2.5(v) (T2); (b) T1 given (a).

### 2.7 Diagonal stability under powers, finite extensions and decreasing intersections

Let `Z` be a normed field with a diagonal datum (ResolutionInPositiveCharacteristicPartIV §6.3) and
`D` a diagonal-stable subfield. Prove (OAI26lib, NA/Saturation/Subfield.lean: pow_image,
of_finite_extension, infinite_residue_iInf; NA/Saturation/PBasis.lean:
DiagonalStable.iInf_pMonomialBound):

- (a) For `q ≥ 1`, if `C` is the set of `q`-th powers of elements of `D` and is a subfield, it is
  diagonal-stable; in particular `D^p` is diagonal-stable when `Z` has characteristic `p`.
- (b) If `Z` is ultrametric, every subfield `C ⊇ D` of `Z` finite over `D` is diagonal-stable.
- (c) If `Z` is ultrametric and `D_0 ⊇ D_1 ⊇ ⋯` are diagonal-stable with infinite residue fields,
  `⋂_i D_i` has infinite residue field.
- (d) If `Z` is ultrametric of characteristic `p`, `D_0 ⊇ D_1 ⊇ ⋯` are diagonal-stable and `b` is
  an orthonormal p-basis of `⋂_i D_i`, then for every `c > 1` the family `b` has distortion at most
  `c` in `D_i` for all large `i`.

Route (outline, along OAI26lib):

1. *(a)* For a sequence `x` of `q`-th powers `z_m^q` bounded for `U`-most indices, the `z_m` are bounded
   too; a diagonal of `(z_m)` raised to the `q`-th power is a diagonal of `x`, and its terms lie in
   `D` for `Φ`-most indices.
2. *(b)* `D` is spherically complete (ResolutionInPositiveCharacteristicPartIV §6.3(b)), so `C` has a
   `D`-basis that is orthogonal with constant `1` (Tau Ceti
   `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`). The coordinates of a
   bounded sequence in this basis are bounded, their diagonals lie in `D` for `Φ`-most indices, and
   the recombined diagonal lies in `C`.
3. *(c)* Choose in each `D_m` integral elements with pairwise distinct residues; diagonals of the
   resulting sequences lie in every `D_i` for `Φ`-most indices
   (ResolutionInPositiveCharacteristicPartIV §6.3(a)) and keep pairwise distinct residues.
4. *(d)* Were it false for some `c > 1`, p-sums in `b` over `D_i` violating the bound `c` for
   infinitely many `i` would, normalised, have a diagonal that is a p-sum in `b` over `⋂_i D_i`
   (ResolutionInPositiveCharacteristicPartIV §6.3(a), (c)) violating the bound `c` there,
   against distortion `1`.

This section belongs with Layer 6 of ResolutionInPositiveCharacteristicPartIV, which owns diagonal
data and diagonal-stable subfields; it is stated here at that generality.

*Needs:* ResolutionInPositiveCharacteristicPartIV §6.3; Tau Ceti
`TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`.

**Checks.**

- *`q = 1`* returns `C = D`.
- *The powers must form a subfield in (a).* In `ℚ_3` the squares are not closed under addition:
  `1 = 1²`, while `1 + 1 = 2` is not a square, its residue `2` being a non-square modulo `3`. In
  characteristic `p` and for `q = p`, the powers `D^p` are the image of the Frobenius ring map, a
  subfield.

*Status:* T2, outlined along OAI26lib; (a)–(d) are steps of the route of 5.3, taken by statement.

### Examples

The fixed field `C = D` of the trivial group (2.2); the Frobenius of `𝔽_(p²)((t))` over `𝔽_p((t))`,
which is not close, so that the extension does not reflect closeness (2.3).

### Dependencies

2.1 uses DerivedDeRhamCohomology §0.27, DerivedDeRhamCohomology Layer 0 (p-bases of rings, the
section ResolutionInPositiveCharacteristicPartII adds at the end of that layer),
DefectOfValuedFields §§1.1 and 4.1,
ResolutionInPositiveCharacteristicPartIV §6.3 and ResolutionInPositiveCharacteristicPartIV §7.1. 2.2
uses 1.3 and Mathlib's Galois theory. 2.3 uses 1.3 and Mathlib's traces. 2.4 uses 1.3,
ResolutionInPositiveCharacteristicPartIV §3.1 and ResolutionInPositiveCharacteristicPartIV §6.3. 2.5
uses 1.2–1.4, 2.1–2.4, ResolutionInPositiveCharacteristicPartIV §1.2 and
ResolutionInPositiveCharacteristicPartIV §7.1. 2.6 uses 1.3, 2.5 and
ResolutionInPositiveCharacteristicPartIV §7.1. 2.7 uses
ResolutionInPositiveCharacteristicPartIV §6.3 and Tau Ceti's orthogonal bases over spherically
complete fields.

## Layer 3: Unit balls, averaging and the order bound

A frame with orthonormal image controls which embeddings keep a unit ball, and traces carry that
control between a field and a finite separable extension. A finite group of close automorphisms of a
level, labelled by residues, can be averaged into one motion and one Tate-valued map; with the frame
ratio criterion of ResolutionInPositiveCharacteristicPartVI this bounds the order of the group by a
number that depends on the Cartier data only, not on the level.

### 3.1 Unit balls and traces

Let `Z` be a normed field, `C ⊆ Z` a subfield, `σ : C → Z` a ring map and `y = (y_i)_(i∈I)` a finite
family of `Z`. `σ` *preserves the unit ball of `y`* if `|Σ_i σ(v_i)·y_i| ≤ 1` for every `v ∈ C^I`
with `|Σ_i v_i·y_i| ≤ 1` (OAI26lib, AR/TraceBounds.lean: PreservesUnitBall). A family `Y ∈ Z^m` is
*orthonormal over `D`* if `|Y_i| = 1` for every `i` and `|Σ_i c_i·Y_i| = max_i |c_i|` for every
`c ∈ D^m`. Prove, with `Z` ultrametric in (ii)–(iv) (OAI26lib, AR/TraceBounds.lean:
norm_sub_center_le_one, of_frame, frame_of_conjugates, lift):

- (i) Let `σ` preserve the unit ball of `y`, `K ⊆ C` a subring fixed by `σ`, `1` and `s` elements of
  the `K`-span of `y`, and `a ∈ C` with `|s − a| ≤ 1`. Then `|s − σ(a)| ≤ 1`.
- (ii) Let `g ∈ U_m(D)` with `g·y` orthonormal over `D`. Every isometric ring map `σ : D → Z` with
  `|σ(g)/g| ≤ 1` preserves the unit ball of `y`.
- (iii) Let `M/D` be finite and Galois with `Gal(M/D)` acting by isometries, `t ∈ M` integral with
  `Σ_γ γ(t) = 1`, `g ∈ U_m(D)` with `g·y` orthonormal over `D`, and `σ : D → M` a ring map such that
  `γ ∘ σ` preserves the unit ball of `y` for every `γ ∈ Gal(M/D)`. Then `|σ(g)/g| ≤ 1`.
- (iv) Let `Z` be algebraically closed, `D/C` finite and separable of degree `d`, `σ : C → Z`
  preserving the unit ball of `y`, `y′` a finite family, `a ∈ D` and `s ∈ Z`, such that: every ring
  map `e : D → Z` that is the identity on `C` has `|s − e(a)| ≤ 1` and preserves the unit ball of
  `y′`; any two distinct ring maps `D → Z` extending `σ` differ at `a` by exactly `1`; and `K ⊆ C`
  is a subring fixed by `σ` such that every `s^j·w`, `j ≤ 2d`, `w ∈ {1} ∪ y′`, lies in the `K`-span
  of `y`. Then every ring map `τ : D → Z` extending `σ` has `|s − τ(a)| ≤ 1` and preserves the unit
  ball of `y′`.

Route:

1. *(i)* Write `1 = Σ_i λ_i·y_i` and `s = Σ_i μ_i·y_i` with `λ_i, μ_i ∈ K`. Then
   `s − a = Σ_i (μ_i − a·λ_i)·y_i` has norm at most `1`, and its image under `σ` applied to the
   coefficients is `Σ_i (μ_i − σ(a)·λ_i)·y_i = s − σ(a)`.
2. *(ii)* For `v` with `|v·y| ≤ 1`, `v·y = (v·g⁻¹)·(g·y)`, so the row `w = v·g⁻¹` is integral by
   orthonormality. Then `σ(v)·y = σ(w)·(σ(g)·g⁻¹)·(g·y)`, where `σ(w)` is integral, `σ(g)·g⁻¹` is an
   integral frame (ResolutionInPositiveCharacteristicPartIV §1.2(c)) and the entries of `g·y` have
   norm `1`.
3. *(iii)* (outline, along OAI26lib) Let `r` be a row of `σ(g)·g⁻¹` and suppose `|r_j| > 1` for some
   `j`. The pairings `Σ_l γ(r_l)·(g·y)_l` are integral for every `γ`, by the hypothesis applied to
   the rows of `g`. The traces `b_l = Σ_γ γ(t·r_l/r_j)` lie in `D`, with `b_j = 1`, and
   `|Σ_l b_l·(g·y)_l| ≤ |t/r_j| < 1`, against orthonormality.
4. *(iv)* (outline, along OAI26lib) For `j ≤ 2d` and each `w`, the sums over the `C`-embeddings `e`
   of the test expression times `(s − e(a))^j` are traces from `D` to `C`, so `σ` carries them to the
   same sums over the embeddings `τ` extending `σ`, of norm at most `1` by (i). The nodes
   `s − τ(a)`, at mutual distance `1`, are then integral by the power sums, and each term is
   recovered from these sums by Lagrange interpolation at the nodes, whose Vandermonde determinant
   is a unit (Mathlib `Lagrange.interpolate`, `Matrix.det_vandermonde`).

*Needs:* ResolutionInPositiveCharacteristicPartIV §1.2; Mathlib `trace_eq_sum_embeddings`,
`Lagrange.interpolate`, `Matrix.det_vandermonde`.

**Checks.**

- *Orthonormality is needed in (ii).* In `D = Z = 𝔽_p((t))` let `y = (1, 1 + t)`, not orthonormal,
  `g = 1`, and `σ` the substitution `t ↦ t + t²`, isometric with `|σ(g)/g| = 1`. For
  `v = (−t⁻³(1 + t), t⁻³)`, `v·y = 0`; but `σ(v)·y = σ(t⁻³)·(t − σ(t)) = −t²/(t + t²)³`, of norm
  `2 > 1`.
- *The inclusion* preserves the unit ball of every `y`, and (ii) holds for it with `σ(g)/g = 1`.

*Status:* the definition in source form; (i), (ii) T1; (iii), (iv) T2.

### 3.2 Averaging

Let `Z` be ultrametric, `D ⊆ M` subfields, `H` a group of automorphisms of `M` and `a ∈ D`. An
*averaging for `(H, a)`* consists of (OAI26lib, AR/Averaging.lean: Averaging):

- the *shift*, a motion `S` of `D` in `D` with `dist(S, C) < 1`;
- the *mean*, a map `A : D → B(D)` with Tate values and constant term the identity, and
  `A(x) = S(x)` for every `x` fixed by every element of `H`;
- the *labels* `ℓ : H → κ_M`, `ℓ(σ)` the residue of `σ(a) − a` (`0` if `σ(a) − a` is not
  integral), with `ℓ(στ) = ℓ(σ) + ℓ(τ)`, and `ℓ` injective;
- the *cover*, an additive polynomial `P` over `κ_D` with nonzero linear coefficient and degree `|H|`;

such that for all `x, y ∈ D^r` with every `z_σ = Σ_j σ(x_j)·y_j` integral (`σ ∈ H`), the series
`e = Σ_j A(x_j)·S(y_j)` is integral, and its reduction with `T` replaced by `P(T)` is a polynomial
`Q` over `κ_D` of degree less than `|H|` with `Q(ℓ(σ))` equal to the residue of `z_σ` for every
`σ ∈ H`.

Prove: assume (H); let `(X; D)` be a complete coordinate basis, `M` a level over `D`,
`H ⊆ A_(k[X])(M)` finite and Galois stable over `D`, and `a ∈ D` with `|σ(a) − a| = 1` for every
`σ ≠ 1` in `H`. Then `(H, a)` has an averaging (OAI26lib, AR/Averaging.lean: exists_averaging).

Route (outline, along OAI26lib):

1. An additive retraction of `M` onto its open unit ball commuting with `Gal(M/D)` lifts the labels
   to a finite Galois-stable additive group of integral elements at mutual distance `1`. It is the
   set of roots of an additive polynomial over `D` that splits in `M`, the polynomial of a finite
   Galois-stable subgroup (AdditivePolynomialsAndWoundUnipotentGroups §2.3, with `q = p`; Tau Ceti
   `AddSubgroup.additivePolynomial`).
2. Lagrange weights at these roots average the translates of maps `β : M → B(M)` with Tate values.
   By the contraction principle (Mathlib `ContractingWith`) exactly one `β` near the constants has an
   average that fixes an orthonormal p-basis.
3. Uniqueness makes `β` equivariant for `Gal(M/D)` and for the translations by the roots.
4. Descent along `T ↦ P(T)` gives the shift and the mean on `D`, and interpolation is Lagrange's
   formula after reduction.

*Needs:* 1.2, 1.3; ResolutionInPositiveCharacteristicPartIV §2.1;
ResolutionInPositiveCharacteristicPartIV §2.2; ResolutionInPositiveCharacteristicPartIV §7.1;
AdditivePolynomialsAndWoundUnipotentGroups §2.3; Tau Ceti `AddSubgroup.additivePolynomial`; Mathlib
`Lagrange.interpolate`, `ContractingWith`.

**Checks.**

- *The trivial group.* For `H = {1}`, the constant motion as shift and mean, `ℓ = 0` and `P = T`
  form an averaging: `e = C(Σ_j x_j y_j)`, whose reduction is the constant `Q` equal to the residue
  of `z_1`, of degree `0 < 1`.
- *Labels make `H` an elementary abelian p-group* when `Z` has characteristic `p`, as under (H) in
  the statement: `ℓ` embeds `H` in the additive group of `κ_M`, of characteristic `p`; so `|H|` is a
  power of `p`, as the degree of an additive polynomial with nonzero linear coefficient must be. A
  group of order prime to `p` other than `{1}` has no averaging.

*Status:* the definition in source form; the statement T2.

### 3.3 The order bound

Assume (H). Let `(X; D)` be a complete coordinate basis, `Π` Cartier data of `(X; D)` with basis
change `g ∈ U_s(D)` and Plücker action of degree `N`, and put `q = N(N + 1)`, `r` the p-rank of
`κ_D` (`0` if it is infinite), `J = q·s²·p^(q·r)` and `B(Π) = p^J`. Prove: if `M` is a level over
`D`, `H ⊆ A_(k[X])(M)` is finite and Galois stable over `D` with `|σ(g)/g| ≤ 1` for every
`σ ∈ H`, and `a ∈ D` has `|σ(a) − a| = 1` for every `σ ≠ 1` in `H`, then `|H| ≤ B(Π)` (OAI26lib,
AR/EmbeddingBound.lean: card_le_degreeBound; AR/Decimation.lean: jetCount, degreeBound). The bound
depends on `Π` only, not on `M` or `H`; it is the degree bound `Λ(p, U, κ_D, N)` of
ResolutionInPositiveCharacteristicPartVI §7.1 for the Plücker action `U` of `Π`, which is
`p^J(p, s, κ_D, q)` with that section's jet count `J(p, s, κ_D, q) = q·s²·(p^q)^r`.

Route (outline, along OAI26lib):

1. 3.2 gives an averaging `(S, A, ℓ, P)` for `(H, a)`.
2. The inverse of the reduced ratio of `S(g)` to `A(g)`, with `T` replaced by `P(T)`, is a polynomial
   frame of degree less than `|H|` whose values at the labels are the reduced jumps `σ(g)/g`. The
   jumps form a cocycle on `H`, so interpolation on the group of labels makes the reduced ratio a
   formal additive homomorphism, whose orbit on the data has degree at most `N`.
3. The frame ratio criterion (ResolutionInPositiveCharacteristicPartVI §10.4, clauses (b) and (c)
   with `d = N`), with the identity substitution, gives an integral additive substitution whose
   cover has degree at most `B(Π)`; the motion `S` is Tate on `X`, as `A = S` there.
4. The scalar `A(a) − S(a)` reduces, after `T ↦ P(T)`, to `T`, which forces the cover's degree to be
   at least `|H|`.

*Needs:* 1.2, 1.3, 3.2; ResolutionInPositiveCharacteristicPartIV §5.1;
ResolutionInPositiveCharacteristicPartIV §7.1; ResolutionInPositiveCharacteristicPartIV §8.3;
ResolutionInPositiveCharacteristicPartVI §7.1; ResolutionInPositiveCharacteristicPartVI §10.4.

**Checks.**

- *A value.* For `s = 1`, `N = 1` and `r = 0`: `q = 2`, `J = 2` and `B(Π) = p²`.
- *The trivial group* satisfies `|H| = 1 ≤ B(Π)`, as `B(Π) = p^J ≥ 1`.

*Status:* T2 (given Part VI).

### Examples

The family `(1, 1 + t)` of `𝔽_p((t))`, whose unit ball a close substitution does not preserve (3.1);
the averaging of the trivial group (3.2).

### Dependencies

3.1 uses ResolutionInPositiveCharacteristicPartIV §1.2 and Mathlib's traces, Lagrange interpolation
and Vandermonde determinants. 3.2 uses 1.2, 1.3, ResolutionInPositiveCharacteristicPartIV §2.1,
ResolutionInPositiveCharacteristicPartIV §2.2 and ResolutionInPositiveCharacteristicPartIV §7.1,
AdditivePolynomialsAndWoundUnipotentGroups §2.3 and Tau Ceti's additive polynomials of subgroups.
3.3 uses 1.2, 1.3, 3.2, ResolutionInPositiveCharacteristicPartIV §5.1,
ResolutionInPositiveCharacteristicPartIV §7.1 and ResolutionInPositiveCharacteristicPartIV §8.3,
ResolutionInPositiveCharacteristicPartVI §7.1 and ResolutionInPositiveCharacteristicPartVI §10.4.

## Layer 4: Frobenius chains, oscillation and full residue rank

A family one short of a p-basis cuts out a chain of subfields by Frobenius; elements whose residues
leave each stage give orthonormal p-bases of the stages. Oscillations measure how far a contractive
map into bounded series moves an element in low degrees, and they produce such residue witnesses.
Full residue rank descends from a coordinate basis to the fields over which its Cartier data are
algebraic.

### 4.1 Frobenius chains

Let `Z` be a normed field of characteristic `p` and `y` a finite family in `Z`. `y` has *codimension
one* in a subfield `D` if `y ⊆ D`, `y` is p-independent in `D`, and `D` has p-rank `|y| + 1`. A
*Frobenius chain in `y`* is a sequence of subfields `A_0 ⊇ A_1 ⊇ ⋯` such that `y` has codimension
one in every `A_j` and `A_(j+1) = A_j^p(y)` is generated by `A_j^p` and `y` (OAI26lib,
AR/FrobeniusTower.lean: CodimensionOneBasis, FrobeniusTower). Prove:

- (i) If `y` has codimension one in `D`, there is a Frobenius chain in `y` with `A_0 = D`. Along every
  Frobenius chain: `x^(p^j) ∈ A_j` for `x ∈ A_0`; `A_0` is finite over `A_j`; `y` is a p-basis of
  `B = ⋂_j A_j`; and for `a ∈ A_j ∖ A_(j+1)`, `(a, y)` is a p-basis of `A_j`.

Route: this is the case `|y| = p-rank(D) − 1` of clauses (2) and (3) of DerivedDeRhamCohomology
§0.27, with `A_j = D^(p^j)(y)`; `A_0` is finite over `A_j` because it
is finite over `A_0^(p^j) ⊆ A_j`, of finite p-rank.

*Needs:* DerivedDeRhamCohomology §0.27.

**Checks.**

- *Two variables.* In `D = 𝔽_p(s, t)` the family `y = (t)` has codimension one, and
  `A_j = 𝔽_p(s^(p^j), t)`. The intersection is `B = 𝔽_p(t)`, of which `(t)` is a p-basis: a subfield
  containing some `f ∉ 𝔽_p(t)` contains `𝔽_p(t, f)`, of transcendence degree `2` because `𝔽_p(t)` is
  algebraically closed in `D`, so it has p-rank `2`. `a = s^(p^j)` lies in `A_j ∖ A_(j+1)`, and
  `(s^(p^j), t)` is a p-basis of `A_j`.
- *Codimension one is needed for the last clause.* For `y` empty in `𝔽_p(s, t)` (codimension two),
  `A_j = D^(p^j)`, and `a = s^(p^j) ∈ A_j ∖ A_(j+1)` alone is not a p-basis of `A_j`, of p-rank `2`.

*Status:* T1 given DerivedDeRhamCohomology §0.27. "Codimension one" and
"Frobenius chain" are this roadmap's words for a p-independent family one short of a p-basis and for
its chain.

### 4.2 Residue witnesses and orthonormal p-bases

For subfields `D, E` of an ultrametric normed field `Z`, an element `z` is a *residue witness for
`(D, E)`* if `z ∈ D`, `|z| ≤ 1` and `|z − e| ≥ 1` for every `e ∈ E`; then `|z| = 1` and `z ∉ E`
(OAI26lib, AR/FrobeniusTower.lean: ResidueWitness). Prove, for a Frobenius chain `(A_j)` in `y` in an
ultrametric `Z` of characteristic `p` (OAI26lib, AR/FrobeniusTower.lean:
FrobeniusTower.orthonormalPBasis):

- (ii) Let `m ≥ 0` and `z` a residue witness for `(A_m, A_(m+1))`, and suppose that for every
  `j ≥ m` some residue witness `w` for `(A_j, A_(j+1))` has `w^p` a residue witness for
  `(A_(j+1), A_(j+2))`. Let `g` be a family of elements of norm `1`, with as many members as `y`, lying
  in every `A_j`, such that for every `r > 1` and all large `j`, `|c_e^p| ≤ r·|Σ_(e′) c_(e′)^p g^(e′)|`
  for every family `(c_e)` of `A_j` and every `e`. Then `(z, g)` is an orthonormal p-basis of `A_m`.

Route (outline, along OAI26lib):

1. *Orthogonal powers.* If `u` is a residue witness for `(D, E)` with `u^p ∈ E`, the powers
   `1, u, …, u^(p−1)` are orthogonal over `E`: their residues are linearly independent over `κ_E`.
2. *Stepping down.* Let `j ≥ m` be a stage where `g` satisfies the bound with `r`. Coefficients over
   `A_j` expand in the powers of a witness `w` over `A_(j+1)`, so a p-sum in `g` over `A_j` expands in
   the powers of `w^p` with coefficients p-sums over `A_(j+1)`, lying in `A_(j+2)`. Orthogonality for
   `u = w^p` and the bound over `A_(j+1)` give the bound over `A_j`.
3. At stage `m` adjoin `z` in the same way, and let `r` tend to `1`.

*Needs:* 4.1; ResolutionInPositiveCharacteristicPartIV §3.1.

**Checks.**

- *An empty family.* In the Hahn field `A = 𝔽_p(s)((t^ℝ))`, with `𝔽_p(s)` trivially normed, of
  p-rank `1`, the chain in `y = ∅` is `A_j = A^(p^j)`, and `w = s^(p^j)` is a residue witness for
  `(A_j, A_(j+1))` whose p-th power is one for the next pair. (ii) gives the orthonormal p-basis `(s)`
  of `A_0`, as ResolutionInPositiveCharacteristicPartIV §3.2, Checks, does.
- *A witness has norm one.* `e = 0 ∈ E` gives `|z| ≥ 1`.

*Status:* residue witnesses and (ii) in source form, T2.

### 4.3 Oscillation

Let `D` be a subfield of a normed field `Z`. An *oscillation on `D`* is a family of functions
`F_n : Z → ℝ`, `n ≥ 0`, with `0 ≤ F_n(x) ≤ |x|`, `F_m ≤ F_n` for `m ≤ n` and `F_0 = 0`, such that for
`x, y ∈ D`: `F_n(x − y) ≤ max(F_n(x), F_n(y))`, `F_n(xy) ≤ max(F_n(x)·|y|, |x|·F_n(y))` and
`F_(n+1)(x^p) = F_n(x)^p` (OAI26lib, AR/Oscillation.lean: Oscillation). Prove, for `Z` ultrametric
of characteristic `p` (OAI26lib, AR/Oscillation.lean: exists_oscillation, exists_residueWitness):

- (i) A contractive ring map `τ : D → B(D)` has an oscillation with `|τ(x)_i| ≤ F_n(x)` for
  `0 < i < p^n` and `x ∈ D`, and with `F_(n+1)(x) = |c|` for every `n` whenever `τ(x) = a + c·T`
  (`a, c ∈ D`).
- (ii) Let `(A_j)` be a Frobenius chain in `y` with every `A_j` diagonal-stable for one diagonal
  datum (ResolutionInPositiveCharacteristicPartIV §6.3), `F` an oscillation on `A_0` vanishing on the
  `y_i` with `F_n(x′) ≥ 1` for some `n` and some integral `x′ ∈ A_0`, `k ⊆ B = ⋂_j A_j` a subfield
  with all radii, and `x ∈ A_0`, `r > 0` with `F_(n+1)(x) = r` for every `n`. Then for some `m`:
  for every `j ≥ m` some residue witness `w` for `(A_j, A_(j+1))` has `w^p` a residue witness for
  `(A_(j+1), A_(j+2))`; and for some nonzero `c ∈ k` and some `a ∈ B`, `x^(p^m)/c − a` is a residue
  witness for `(A_m, A_(m+1))`.

Route:

1. *(i)* Put `F_n(x) = max_(0<i<p^n) |τ(x)_i|` for `x ∈ D` and `0` off `D`. The bounds follow from
   contractivity, the Leibniz rule for the coefficients of a product (each term of `(τ(x)τ(y))_i`,
   `0 < i < p^n`, has one index in `(0, p^n)`) and the ultrametric inequality. `τ(x^p) = τ(x)^p` has
   the coefficients `τ(x)_i^p` at the orders `p·i` and `0` elsewhere, which gives
   `F_(n+1)(x^p) = F_n(x)^p`; for `τ(x) = a + cT` the only coefficient in positive degree is `c`.
2. *(ii)* (outline, along OAI26lib) `F_n` vanishes on `A_n`, since `A_(n+1)` is generated by `A_n^p`
   and `y`. The least offset `d` with `F_(m+d)(a′) = 1` for an integral `a′` at some stage `m` yields
   the witnesses. Every `x ∈ A_m` with all `F_n(x) ≤ ρ` lies within `ρ` of `B` (best approximation in
   the spherically complete stages, ResolutionInPositiveCharacteristicPartIV §6.3(b), (c)).
   `x^(p^m)`, of oscillation `r^(p^m)`, lies within `|c| = r^(p^m)` of some `a″ ∈ B`, `c ∈ k` by all
   radii, and `a = a″/c`. An element of `A_(m+1)` within distance less than `1` of the witness would
   put `c·u + a″` in `A_(m+1)`, where `F_(m+1)` vanishes, against `F_(m+1)(x^(p^m)) = r^(p^m)`.

*Needs:* 4.1, 4.2; ResolutionInPositiveCharacteristicPartIV §2.1;
ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §6.3.

**Checks.**

- *The Taylor shift.* On `D = 𝔽_p(s)` with the trivial norm, `τ(f) = f(s + T)` is contractive, and
  `τ(s) = s + T` gives `F_(n+1)(s) = 1` for every `n`. For `s^p`, `τ(s^p) = s^p + T^p`, so
  `F_1(s^p) = 0 = F_0(s)^p` and `F_2(s^p) = 1 = F_1(s)^p`, as the Frobenius rule requires.
- *The constant motion* has `F_n = 0` for every `n`.

*Status:* the definition in source form; (i) T1; (ii) T2.

### 4.4 Full residue rank descends

Prove (OAI26lib, AR/DefectField.lean: descend_fullResidueRank; AR/RankDescent.lean:
CompleteCoordinateBasis.fullResidueRank_of_extension, not_completeCoordinateBasis_empty):

- (i) Let `Z` be ultrametric of characteristic `p` and `(k, F, Ω, t, μ)` a defect field of p-degree
  `n` in `Z`. Let `D` have full residue rank, `C ⊆ D`, `D′ ⊇ D` finite over `D` and `T ⊇ Ĉ` finite over
  `Ĉ`, such that every subfield `P` of `κ_Z` containing `κ_(D′)^p` and `κ_Ĉ` contains `κ_(D′)`, and
  every subfield `P` containing `κ_D̂^p`, `κ_(D′)` and `κ_T` contains `κ_D̂`. Then `C` has full
  residue rank.
- (ii) Assume (H). Let `(X; D)` be a complete coordinate basis, `k ⊆ C ⊆ D` with `C` spherically
  complete and `κ_C` infinite, `b` a finite p-basis of `C`, and `y` a finite orthonormal p-basis of
  `D` containing every `b_i`, with every `y_i ∈ Ĉ` and every `X_i` in the field generated by `C` and
  `y`. Then `C` has full residue rank.
- (iii) Assume (H). No complete coordinate basis has an empty family of coordinates.

Route:

1. *(i)* (written out) Residue fields of finite extensions are finite extensions
   (DefectOfValuedFields §1.1), of equal p-rank (clause (f) of *p-bases of rings*). The compositum
   `L = κ_D̂·κ_(D′)·κ_T` is finite over `κ_D̂`, so its p-rank is at least `n`. The subfield `P` of `L`
   generated by `L^p` and `κ_T` contains `κ_(D′)` by the first hypothesis and then `κ_D̂` by the
   second, so `P = L`; a p-basis of `L` can be chosen inside `κ_T` (Tau Ceti
   `TauCeti.exists_isPIndependent_subset_adjoin_eq`), and it stays p-independent in `κ_T`. So the
   p-rank of `κ_T`, which is that of `κ_Ĉ`, is at least `n`.
2. *(ii)* (outline, along OAI26lib) Cartier data `Π` of `(X; D)`
   (ResolutionInPositiveCharacteristicPartIV §8.3(i)) have original data in `k[X]`, inside
   `H = C(y)`. Their data have wound reduction (ResolutionInPositiveCharacteristicPartVI §10.3), so
   algebraic frames (ResolutionInPositiveCharacteristicPartVI §5.4(a), for the inclusion of `C` in
   `D`, the family `b` and the orthonormal p-basis `y`) give `f` with entries algebraic over
   `H ⊆ Ĉ` and `|f/g| ≤ 1`. The residues of the orthonormal vectors, hence of the axis
   (integral coordinates, ResolutionInPositiveCharacteristicPartIV §8.3(ii)), lie in the compositum of
   `κ_D` and `κ_T`, `T = Ĉ(entries of f)`. Then (i) applies with `D′ = D`, `κ_D` being p-generated by
   the residues of `y ⊆ Ĉ`.
3. *(iii)* (outline, along OAI26lib) With no coordinates, `κ_D` has p-rank `0`
   (ResolutionInPositiveCharacteristicPartIV §3.2(b)) and the original data lie in `k`. The wound
   reduction of the data persists in `Z` (ResolutionInPositiveCharacteristicPartIV §5.4(a)); the
   algebraically closed form of algebraic frames (ResolutionInPositiveCharacteristicPartVI §5.4(b),
   with the ambient `Z` and the subfield `k`) gives `f` algebraic over `k` with `|f/g| ≤ 1`. (i)
   with `C = k`, `Ĉ = F` and `D′ = D(entries of f)` makes `F` of full residue rank, against the
   clause (defect) (ResolutionInPositiveCharacteristicPartIV §7.1).

*Needs:* DefectOfValuedFields §1.1; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer); Tau Ceti
`TauCeti.exists_isPIndependent_subset_adjoin_eq`; ResolutionInPositiveCharacteristicPartIV §3.2;
ResolutionInPositiveCharacteristicPartIV §5.4; ResolutionInPositiveCharacteristicPartIV §7.1;
ResolutionInPositiveCharacteristicPartIV §8.3; ResolutionInPositiveCharacteristicPartVI §5.4;
ResolutionInPositiveCharacteristicPartVI §10.3.

**Checks.**

- *(i) with `C = D`.* `D′ = D` and `T = D̂` satisfy both hypotheses, since `κ_D ⊆ κ_D̂`, and (i)
  returns the hypothesis on `D`.
- *(iii) for `n = 0`* is empty: no defect field of p-degree `0` exists
  (ResolutionInPositiveCharacteristicPartIV §7.1, Checks).

*Status:* (i) T1; (ii), (iii) T2 (given Part VI).

### Examples

The Frobenius chain `𝔽_p(s^(p^j), t)` of `(t)` in `𝔽_p(s, t)` (4.1); the oscillation of the Taylor
shift on `𝔽_p(s)` (4.3); the witnesses `s^(p^j)` in the Hahn field `𝔽_p(s)((t^ℝ))` (4.2).

### Dependencies

4.1 uses DerivedDeRhamCohomology §0.27. 4.2 uses 4.1 and
ResolutionInPositiveCharacteristicPartIV §3.1. 4.3 uses 4.1, 4.2,
ResolutionInPositiveCharacteristicPartIV §2.1, ResolutionInPositiveCharacteristicPartIV §3.1 and
ResolutionInPositiveCharacteristicPartIV §6.3. 4.4 uses DefectOfValuedFields §1.1,
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer), Tau Ceti's p-independent
subsets, ResolutionInPositiveCharacteristicPartIV §3.2, ResolutionInPositiveCharacteristicPartIV §5.4,
ResolutionInPositiveCharacteristicPartIV §7.1 and ResolutionInPositiveCharacteristicPartIV §8.3,
ResolutionInPositiveCharacteristicPartVI §5.4 and ResolutionInPositiveCharacteristicPartVI §10.3.

## Layer 5: Rigid bases and the emptiness of defect fields

On a rigid field a shift of one coordinate cannot have trivial reduction; its oscillation then
produces residue witnesses along the Frobenius chain of the other coordinates, and the bottom of
that chain is an admissible coordinate basis with one coordinate fewer. Rigid fields exist below
every admissible coordinate basis with a suitable marked element, because the frame gap forbids
infinite descending chains. An induction on the number of coordinates then empties defect fields.

### 5.1 The nontrivial shift

Prove (OAI26lib, NA/ContractiveRadius.lean: exists_maximal_shift; AR/NontrivialShift.lean:
isTate_of_rigid, exists_shift_nontrivial_reduction):

- (i) Let `F` be a complete ultrametric normed field of characteristic `p`, `x` a finite p-basis of
  `F`, `y` a family with the same index set and some `y_i ≠ 0`, and `P ⊆ F` a subset with elements of
  every norm `r > 0`. There are `c ∈ P`, `c ≠ 0`, and a motion `τ` of `F` in `F` with
  `τ(x_i) = x_i + c·y_i·T` for every `i`, such that `dist(τ, C) < 1` and "`τ(z)` is Tate for every
  `z`" do not both hold.
- (ii) Assume (H). If `(X; D)` is a complete coordinate basis with coordinates `X_0, …, X_m` and `D`
  is rigid for `k[X]`, there are `c ∈ k`, `c ≠ 0`, and a motion `τ` of `D` in `D` with
  `τ(X_0) = X_0 + c·T` and `τ(X_j) = X_j` for `j > 0`, whose reduction is not trivial.

Route:

1. *(i)* (along OAI26lib) The ring map `σ : F → F⟦T⟧` with constant term the identity and
   `σ(x_i) = x_i + y_i·T` exists by clause (d) of *p-bases of rings*, the section
   ResolutionInPositiveCharacteristicPartII adds at the end of DerivedDeRhamCohomology Layer 0. Its
   value at `x_i` is polynomial, and it is not contractive at radii `r > |x_i|/|y_i|` for `y_i ≠ 0`
   (ResolutionInPositiveCharacteristicPartIV §3.6, Checks). ResolutionInPositiveCharacteristicPartIV
   §3.6(b), at its largest contractive radius `s` and with `c ∈ P` of norm `s`, gives the motion
   `τ(z) = σ(z)(c·T)`.
2. *(ii)* (outline, along OAI26lib) Apply (i) with `F = D`, `x = X`, `y = (1, 0, …, 0)` and `P = k`.
   Suppose `τ` had trivial reduction.
   - `τ` is constant on the perfect `k`: for `z = w^(p^j)`, `τ(z) = τ(w)^(p^j)` has no coefficients in
     degrees `1, …, p^j − 1`. So `τ` is polynomial on `k[X]`.
   - Take Cartier data of `(X; D)` (ResolutionInPositiveCharacteristicPartIV §8.3(i)); its data have
     wound reduction (ResolutionInPositiveCharacteristicPartVI §10.3). The factorisation of a
     transported frame (ResolutionInPositiveCharacteristicPartVI §8.4) factors the transported frame
     through an integral additive substitution, and the frame ratio criterion
     (ResolutionInPositiveCharacteristicPartVI §10.4(b)) gives `dist(τ, C) < 1` and a substitution after
     which every `τ(z)` is Tate.
   - *Tate descent.* Over a level splitting the substitution's cover, whose roots are integral and at
     mutual distance `1` (1.2(d)), translation by a root and constant terms give the `p^q`-th power
     of a map close to the inclusion that fixes `k[X]` and lands in a level; by rigidity it is
     `z ↦ z^(p^q)`. So the substituted series are invariant under all root translations (agreement on
     a p-spanning family), and a weighted trace over the roots makes `τ(z)` Tate.
   - With `dist(τ, C) < 1` this contradicts (i).

*Needs:* 1.2, 1.3; DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer);
ResolutionInPositiveCharacteristicPartIV §2.2; ResolutionInPositiveCharacteristicPartIV §3.6;
ResolutionInPositiveCharacteristicPartIV §7.1; ResolutionInPositiveCharacteristicPartIV §8.3;
ResolutionInPositiveCharacteristicPartVI §8.4; ResolutionInPositiveCharacteristicPartVI §10.3;
ResolutionInPositiveCharacteristicPartVI §10.4.

**Checks.**

- *A boundary shift that is neither Tate nor close.* In the Hahn field `F = 𝔽_p(s)((t^ℝ))`, with
  `𝔽_p(s)` trivially normed, `x = (s)` is a p-basis, and the Taylor shift `σ(f) = f(s + T)` on the
  coefficients is contractive exactly at the radii `r ≤ 1 = |s|/|1|`. At `|c| = 1`, `τ = σ`:
  `τ(1/s) = Σ_m (−1)^m s^(−1−m) T^m` has coefficients of norm `1`, so `τ` is not Tate, and
  `|τ_1(s)| = 1 = |s|`, so `dist(τ, C) = 1`. Both alternatives of (i) fail, as (i) allows.
- *Trivial reduction is what rigidity excludes.* By ResolutionInPositiveCharacteristicPartIV §2.2,
  `dist(τ, C) < 1` would give trivial reduction; (ii) produces a shift of `X_0` by a nonzero multiple
  `c·T`, `c ∈ k`, whose reduction moves some integral element.

*Status:* T2 (given Part VI).

### 5.2 Rigid bases

Assume (H). Let `(X; D)` be an admissible coordinate basis, `a ∈ D` and `u ∈ k[t]` with
`|u − a| ≤ 1`, and suppose that every marked embedding `σ ≠` inclusion of `D` for `k[X]` has
`|σ(a) − a| ≥ 1`. Prove: some subfield `C` has `(X; C)` admissible and `C` rigid for `k[X]`
(OAI26lib, AR/RigidBasis.lean: exists_with_trivial_compatible_embeddings, exists_rigid_basis).

Route (outline, along OAI26lib):

1. *Compatible embeddings move `a` by one.* Take Cartier data `Π` of `(X; D)` whose original vectors
   cover `u` (ResolutionInPositiveCharacteristicPartIV §8.3(i)), and let `S` be the set of marked
   embeddings `σ` with `|σ(g)/g| ≤ 1` for the basis change `g`. For `σ ∈ S`, 3.1(ii) and then 3.1(i)
   with `s = u` give `|σ(a) − a| ≤ 1`, hence `= 1` unless `σ` is the inclusion.
2. *`S` is finite.* `B(Π) + 1` members of `S` would lie in one group as in 2.5(iv), of order at most
   `B(Π)` by 3.3 (with 1.3(iii)).
3. *The fixed field.* 2.5(iv) and 2.5(v) for `S` give `C_1` with `(X; C_1)` admissible, `D/C_1`
   finite and separable, `D` reflecting closeness over `C_1`, and `S` the set of ring maps `D → Z`
   that are the identity on `C_1`.
4. *No compatible embedding over `C_1`.* Cartier data `Q` of `(X; C_1)` covering the products
   `u^j·w`, `j ≤ 2[D : C_1]`, `w = 1` or an original vector of `Π`, admit no compatible marked
   embedding but the inclusion. Such a `σ` lifts to `D`, `Z` being algebraically closed; distinct
   lifts differ at `a` by exactly `1`, closeness being reflected; 3.1(iv) transfers `|u − τ(a)| ≤ 1`
   and the unit-ball bound of `Π` to every lift `τ`; a lift lands in a level over `D`, its conjugates
   being separated at `a` (1.2(d)); and 3.1(iii) puts it in `S`, which fixes `C_1`.
5. *No infinite descent.* The data of `Q` have wound reduction
   (ResolutionInPositiveCharacteristicPartVI §10.3), and the norm gap
   (ResolutionInPositiveCharacteristicPartIV §5.5) gives `Δ > 1` such that a marked embedding of
   `C_1` with ratio at most `Δ` at `Q` is the inclusion. If no admissible `(X; C)` had `C` rigid for
   `k[X]`, 2.6(b) from `C_1` would give a strictly decreasing chain of admissible `C_i` reflecting
   closeness, over each of which distinct embeddings agreeing on `C_i` have ratio greater than `Δ`
   at `Q`. The absence of strictly decreasing chains under a frame gap
   (ResolutionInPositiveCharacteristicPartVI §4.3) forbids it. It applies with its `D` the field
   `C_1`, its `C_i` the members of the chain, its `H` the field `⋂_i C_i`, complete and containing
   `k[X]`, its `b` an orthonormal p-basis of `⋂_i C_i` (ResolutionInPositiveCharacteristicPartIV
   §3.2(b), `⋂_i C_i` being diagonal-stable by ResolutionInPositiveCharacteristicPartIV §6.3(a),
   hence spherically complete, with the p-basis `X` by 2.1(a)), whose distortion in `C_i` tends to
   `1` (2.7(d)), so that it is a p-basis of every late `C_i`, of p-rank `|X|`
   (ResolutionInPositiveCharacteristicPartIV §3.1(b)), and the original data of `Q`, in `k[X]`, as
   its `y`.

*Needs:* 1.2, 1.3, 2.1, 2.5, 2.6, 2.7, 3.1, 3.3; ResolutionInPositiveCharacteristicPartIV §3.1;
ResolutionInPositiveCharacteristicPartIV §3.2; ResolutionInPositiveCharacteristicPartIV §5.5;
ResolutionInPositiveCharacteristicPartIV §6.3; ResolutionInPositiveCharacteristicPartIV §7.1;
ResolutionInPositiveCharacteristicPartIV §8.3;
ResolutionInPositiveCharacteristicPartVI §4.3; ResolutionInPositiveCharacteristicPartVI §10.3.

**Checks.**

- *A rigid `D` is its own answer:* if `D` is rigid for `k[X]`, the hypothesis on `a` is vacuous and
  `C = D` serves.

*Status:* T2 (given Part VI).

### 5.3 Losing a coordinate

Assume (H). Prove: if `(X_0, …, X_d; D)` is an admissible coordinate basis and `D` is rigid for
`k[X]`, some subfield `B` has `(X_1, …, X_d; B)` admissible and `B` rigid for `k[X_1, …, X_d]`
(OAI26lib, AR/BasisDescent.lean: exists_admissibleBasis_tail).

Route (along OAI26lib, by steps):

1. *The chain.* `Y = (X_1, …, X_d)` has codimension one in `D`; let `(A_j)` be its Frobenius chain
   with `A_0 = D` (4.1) and `B = ⋂_j A_j`. Each `A_(j+1)` is finite over `A_j^p`, which is
   diagonal-stable (2.7(a)); so every `A_j` is diagonal-stable (2.7(b)), and so is `B`
   (ResolutionInPositiveCharacteristicPartIV §6.3(a)). They are spherically complete
   (ResolutionInPositiveCharacteristicPartIV §6.3(b)), `κ_B` is infinite (2.7(c)), `k ⊆ B` because
   `k = k^(p^j)`, which gives all radii, and `(Y; B)` is a coordinate basis (4.1).
2. *A shift and its oscillation.* 5.1(ii) gives `c` and a shift `τ` of `X_0` with nontrivial
   reduction; 4.3(i) its oscillation `F`, with `F_(n+1)(X_0) = |c|`, `F` vanishing on `Y`, and
   `F_n(x) ≥ 1` for some `n` and some integral `x` (else `τ` would have trivial reduction). 4.3(ii)
   gives `m`, `c′ ∈ k`, `a ∈ B`, the residue witness `z = X_0^(p^m)/c′ − a` for `(A_m, A_(m+1))` and
   witnesses beyond.
3. `(X_0^(p^m), Y; A_m)` is a complete coordinate basis (2.1(b), 4.1).
4. *An orthonormal p-basis.* Let `b` be an orthonormal p-basis of `B`
   (ResolutionInPositiveCharacteristicPartIV §3.2(b)). Then `(z, b)` is an orthonormal p-basis of
   `A_m` (4.2(ii)), the distortion of `b` in `A_j` tending to `1` (2.7(d)).
5. *Full residue rank.* 4.4(ii) with `C = B`, `D = A_m` and `y = (z, b)` (`z ∈ B̂`, as
   `X_0^(p^m) ∈ k[t]` and `a ∈ B`) makes `(Y; B)` admissible.
6. *Marked embeddings move `a`.* `A_m` is rigid for the ring generated by `k[Y]` and `X_0^(p^m)/c′`:
   for a marked embedding `σ` of `A_m`, `x ↦ σ(x^(p^m))^(1/p^m)` is one of `D` for `k[X]`. So a marked
   embedding `σ ≠` inclusion of `B` for `k[Y]` has `|σ(a) − a| ≥ 1`: otherwise the perturbation of
   ResolutionInPositiveCharacteristicPartIV §3.5(c) takes `(z, b)` to `(z − (σ(a) − a), σ(b))` and
   gives a close map of `A_m` extending `σ` (1.3(i)) that fixes `z + a` and `k[Y]` and lands in a
   level, hence the inclusion. 5.2 for `(Y; B)`, with `a` and `u = X_0^(p^m)/c′ ∈ k[t]`, gives the
   field of the statement, which need not be this `B`.

*Needs:* 1.2, 1.3, 2.1, 2.7, 4.1, 4.2, 4.3, 4.4, 5.1, 5.2;
ResolutionInPositiveCharacteristicPartIV §3.2; ResolutionInPositiveCharacteristicPartIV §3.5;
ResolutionInPositiveCharacteristicPartIV §6.3; ResolutionInPositiveCharacteristicPartIV §7.1.

**Checks.**

- *One coordinate.* For `d = 0`, `Y` is empty, the Frobenius chain is `A_j = D^(p^j)`, and the
  statement gives an admissible `(∅; B)`, a complete coordinate basis with no coordinates; 4.4(iii)
  says there is none, so for `d = 0` the hypothesis of 5.3 never holds under (H). This is the first
  step of the induction of 5.4, from one coordinate to none, whose base is 4.4(iii).

*Status:* T2 (given Part VI, through 4.4, 5.1 and 5.2).

### 5.4 Defect fields are empty

Prove: if `Z` is a complete, algebraically closed, ultrametric normed field of characteristic `p`,
there is no defect field of any p-degree `n` in `Z` (OAI26lib, AR/BasisDescent.lean:
DefectField.isEmpty). This is the named statement DE_p of ResolutionInPositiveCharacteristicPartIV
§9.1.

Route (along OAI26lib, written out):

1. *`(t; Ω)` is admissible.* `t` is a p-basis of `Ω` (ResolutionInPositiveCharacteristicPartIV
   §6.2(d)); `Ω̂ = Ω`, and `κ_Ω` has p-rank `n` (ResolutionInPositiveCharacteristicPartIV §3.2(b)).
   `κ_Ω` is infinite: otherwise `κ_F ⊆ κ_Ω` would be finite with `κ_Ω` finite over it, of equal p-rank
   `n`, against the clause (defect). `Ω` is diagonal-stable by definition.
2. *`Ω` is rigid for `k[t]`.* A marked embedding `σ`, close with constant `c`, fixes `k[t]`, hence
   its closure `F`. A p-basis of `F` of distortion `a < 1/c` (ResolutionInPositiveCharacteristicPartIV
   §3.3) is one of `Ω` (ResolutionInPositiveCharacteristicPartIV §6.2(c), (d)), and `σ` agrees with the
   inclusion on it; ResolutionInPositiveCharacteristicPartIV §3.5(b) gives `σ =` inclusion.
3. *Induction on the number `m` of coordinates.* No admissible `(X; D)` with `m` coordinates has `D`
   rigid for `k[X]`: for `m = 0` by 4.4(iii), and for `m + 1` because 5.3 would turn such a basis with
   `m + 1` coordinates into one with `m`. For `m = n`, `(t; Ω)` is a contradiction.

*Needs:* 1.3, 4.4, 5.3; ResolutionInPositiveCharacteristicPartIV §3.2;
ResolutionInPositiveCharacteristicPartIV §3.3; ResolutionInPositiveCharacteristicPartIV §3.5;
ResolutionInPositiveCharacteristicPartIV §6.2; ResolutionInPositiveCharacteristicPartIV §7.1;
ResolutionInPositiveCharacteristicPartIV §9.1.

**Checks.**

- *p-degree `0`.* The empty family is p-independent, so the clause (defect) fails and no defect field
  of p-degree `0` exists, as the statement says; the induction is then its base alone.
- *Completeness of `Z` is used.* In step 1, `t` is a p-basis of `Ω` through
  ResolutionInPositiveCharacteristicPartIV §6.2(d), which needs the completeness of `F`, closed in the
  complete `Z`.

*Status:* T1 given 5.3 and 4.4(iii) (both T2, given Part VI), the uniqueness of
ResolutionInPositiveCharacteristicPartIV §3.5(b), and the p-basis statements of
ResolutionInPositiveCharacteristicPartIV §§3.2, 3.3 (T2 there), 6.2, 6.3 and 7.1. It is the named
statement of ResolutionInPositiveCharacteristicPartIV §9.1, proved in the collection's Lean development
(the closed term at the declaration above).

### Examples

The Taylor shift of the Hahn field `𝔽_p(s)((t^ℝ))` at its largest contractive radius (5.1); the
coordinate basis `(t; Ω)` of a defect field, admissible and rigid (5.4).

### Dependencies

5.1 uses 1.2, 1.3, DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer),
ResolutionInPositiveCharacteristicPartIV §2.2, ResolutionInPositiveCharacteristicPartIV §3.6,
ResolutionInPositiveCharacteristicPartIV §7.1 and ResolutionInPositiveCharacteristicPartIV §8.3, and
ResolutionInPositiveCharacteristicPartVI §8.4,
ResolutionInPositiveCharacteristicPartVI §10.3 and ResolutionInPositiveCharacteristicPartVI §10.4. 5.2
uses 1.2, 1.3, 2.1, 2.5, 2.6, 2.7, 3.1, 3.3, ResolutionInPositiveCharacteristicPartIV §3.1,
ResolutionInPositiveCharacteristicPartIV §3.2, ResolutionInPositiveCharacteristicPartIV §5.5,
ResolutionInPositiveCharacteristicPartIV §6.3, ResolutionInPositiveCharacteristicPartIV §7.1 and
ResolutionInPositiveCharacteristicPartIV §8.3, ResolutionInPositiveCharacteristicPartVI §4.3 and
ResolutionInPositiveCharacteristicPartVI §10.3. 5.3
uses 1.2, 1.3, 2.1, 2.7, 4.1–4.4, 5.1, 5.2, ResolutionInPositiveCharacteristicPartIV §3.2,
ResolutionInPositiveCharacteristicPartIV §3.5, ResolutionInPositiveCharacteristicPartIV §6.3 and
ResolutionInPositiveCharacteristicPartIV §7.1. 5.4 uses 1.3, 4.4, 5.3,
ResolutionInPositiveCharacteristicPartIV §3.2, ResolutionInPositiveCharacteristicPartIV §3.3,
ResolutionInPositiveCharacteristicPartIV §3.5, ResolutionInPositiveCharacteristicPartIV §6.2,
ResolutionInPositiveCharacteristicPartIV §7.1 and ResolutionInPositiveCharacteristicPartIV §9.1.

## Layer 6: Potent arcs and potent extensions

A complete field with inseparable defect, topologically generated by a p-basis over a perfect
subfield with all radii, would be a defect field if it had no potent arc; so it has one. A normed
function field with small graded transcendence degree embeds, inside a metric ultrapower, into a
complete field generated by orthogonal monomials of every real norm, to which the potent-arc theorem
applies; the arc restricts to the function field.

### 6.1 The potent-arc theorem

Let `F` be a complete ultrametric normed field of characteristic `p`, `k ⊆ F` a perfect subfield
with all radii, and `x ∈ Fⁿ` a p-basis such that the field `k(x)` generated by `k` and `x` is dense in
`F`. Prove: if no `n` elements of `κ_F` are p-independent, some ring map `F → F⟦T⟧` is a potent arc
of radius `1` (ResolutionInPositiveCharacteristicPartIV §6.1) (OAI26lib, AR/RationalPotency.lean:
exists_potent_arc_of_residue_rank_lt). This is the named statement PA_p of
ResolutionInPositiveCharacteristicPartIV §9.2. The companion Lean file states it as
`exists_isPotentArc_of_residue_rank_lt`, with `IsPotentArc` the potent arcs of
ResolutionInPositiveCharacteristicPartIV §6.1 and `κ_F` the residue field of the closed unit ball
(Tau Ceti `Subring.unitClosedBall`); there the characteristic of `κ_F`, which is `p`, is a binder,
the pins having no instance for it.

Route (along OAI26lib, written out):

1. `F` is nontrivially normed, `k` having elements of norm `2`.
   ResolutionInPositiveCharacteristicPartIV §6.4 gives a complete, algebraically closed, ultrametric
   `Z`, of characteristic `p` as `F ≅ E ⊆ Z`, subfields `E ⊆ Ω` of `Z`, a diagonal datum on `Z` and
   an isometric isomorphism `e : F → E`, with `E ⊆ Ω` a metric ultrapower and `Ω` diagonal-stable.
2. `e(k)` is perfect with all radii, `e(x)` is a p-basis of `E`, and `E` is the closure of the field
   generated by `e(k)` and `e(x)`.
3. *Residue lift.* As `E` has finite p-rank, some integral `μ_1, …, μ_ρ` in the ring generated by
   `e(k)` and `e(x)` have residues forming a p-basis of `κ_E` (ResolutionInPositiveCharacteristicPartIV
   §3.4(b)).
4. A potent arc of `E` of radius `1` transports coefficientwise to one of `F`. So if `F` had none,
   `(e(k), E, Ω, e(x), μ)` would be a defect field of p-degree `n` in `Z`
   (ResolutionInPositiveCharacteristicPartIV §7.1), `κ_E` being isomorphic to `κ_F`, against 5.4.

The hypothesis on `κ_F` says that `F`, valued by `−log|·|`, is not inseparably defectless
(ResolutionInPositiveCharacteristicPartIV §7.2, with DefectOfValuedFields §2.5), with which it is
compared.

*Needs:* 5.4; ResolutionInPositiveCharacteristicPartIV §3.4;
ResolutionInPositiveCharacteristicPartIV §6.1; ResolutionInPositiveCharacteristicPartIV §6.4;
ResolutionInPositiveCharacteristicPartIV §7.1; ResolutionInPositiveCharacteristicPartIV §9.2.

**Checks.**

- *`n = 0`.* The empty family is p-independent, so the hypothesis fails and nothing is claimed.
- *Spherically complete fields are excluded.* A spherically complete `F` with all radii has residue
  p-rank equal to `n` (ResolutionInPositiveCharacteristicPartIV §3.2(b)), so the hypothesis fails for
  it. For instance the Hahn field `𝔽_p(s)((t^ℝ))`, with `𝔽_p(s)` trivially normed, is spherically
  complete with all radii and p-basis `(s)`, and `s̄` is p-independent in its residue field
  `𝔽_p(s)`.

*Status:* T1 given 5.4 (with the T2 statements and the statements of
ResolutionInPositiveCharacteristicPartVI it rests on), ResolutionInPositiveCharacteristicPartIV §6.4
(T2 there) and the residue lift, ResolutionInPositiveCharacteristicPartIV §3.4(b). It is the named
statement of ResolutionInPositiveCharacteristicPartIV §9.2, proved in the collection's Lean development
(the closed term at the declaration above).

### 6.2 Gauss monomial families

Let `K` be a normed field and `F` a normed field that is a normed `K`-algebra. A *Gauss monomial
family over `K` in `F`* is a map `τ : ℝ × ℕ → F` such that (OAI26lib, GC/Basic.lean: GaussCylinder):

- `τ(0) = 1`, `τ(d + d′) = τ(d)·τ(d′)` and `|τ(r, j)| = e^r`;
- the monomials are orthogonal over `K`: for an injective `d : I → ℝ × ℕ`, a finite `S ⊆ I`, `i ∈ S`
  and `a ∈ K^I`, `|a_i·τ(d_i)| ≤ |Σ_(j∈S) a_j·τ(d_j)|`;
- the subfield generated by `K` and the `τ(r, j)` is dense in `F`;
- `K → F` specialises polynomial norms (MetricUltraproductsOfNormedRings §6.4).

`z = τ(0, 1)` is its *variable*, of norm `1`, and the `τ(r, 0)` are its *scales*. Prove:

- (a) *Comparison with Gauss valuations.* If `F` is ultrametric, orthogonality says that
  `|Σ_(j∈S) a_j·τ(r_j, m_j)| = max_(j∈S) |a_j|·e^(r_j)` for distinct `(r_j, m_j)`; that is, the
  `K`-algebra map from the monoid algebra `K[ℝ × ℕ]` to `F` sending `χ^d` to `τ(d)` carries the Gauss
  valuation for the weights `(r, m) ↦ −r` (clause (b) of *graded rings of valuations*, the
  section ResolutionInPositiveCharacteristicPartII adds at the end of LocalFieldsRamificationPartII
  Layer 5, in the convention `v = −log|·|`) to
  `−log|·|`.
- (i) If `K` is ultrametric and its norm has dense image (for `0 ≤ a < b` some `w ∈ K` has
  `a < |w| < b`), there are, in the universe of `K`, a complete ultrametric normed field `F` that is a
  normed `K`-algebra and a Gauss monomial family over `K` in `F` (OAI26lib, GC/Basic.lean:
  exists_of_denselyNormedField).

Route:

1. *(a)* Orthogonality bounds every term by the sum, and the ultrametric inequality bounds the sum by
   its largest term.
2. *(i)* (outline, along OAI26lib)
   - *Simultaneous recurrence.* In the compact group of all maps `ℝ → ℝ/ℤ`, the multiples of the
     element `r ↦ r mod 1` cluster at `0` (Mathlib `mapClusterPt_one_atTop_pow` in its additive
     form); an ultrafilter `ℓ` on `ℕ` finer than the cofinite filter realises the cluster point
     (Mathlib `mapClusterPt_iff_ultrafilter`), so `n·r − round(n·r) → 0` along `ℓ` for every real
     `r`.
   - *Perturbed norms.* By density choose `a_n ∈ K` with `|a_n| = e^(1/(n+1+δ_n))`,
     `0 < δ_n < 1/(n + 1)`. The sequence `n ↦ a_n^(round(n·r) + m)` has norm tending to `e^r` along
     `ℓ`, and for `(r, m) ≠ 0` its norm is eventually different from any given real number.
   - `F` is the closure, in the metric ultrapower of `K` along `ℓ`, of the field generated by `K`
     and the classes `τ(r, m)` of these sequences. It is a complete ultrametric normed field
     (MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4 and 5.5) that specialises polynomial
     norms (MetricUltraproductsOfNormedRings §6.4(a)), and the monomials are orthogonal because
     distinct monomials, multiplied by fixed scalars, have eventually distinct norms.

*Needs:* MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5 and 6.4;
LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer); Mathlib
`mapClusterPt_one_atTop_pow`, `mapClusterPt_iff_ultrafilter`, `UnitAddCircle`, `DenselyNormedField`.

**Checks.**

- *Dense image is needed in (i).* If `|K^×| = 2^ℤ`, no Gauss monomial family over `K` exists in any
  `F`: specialisation of polynomial norms at the polynomial `X` and the point `τ(1/2, 0)` would give
  elements of `K` with norm arbitrarily close to `e^(1/2) ≈ 1.649`, which lies at distance more than
  `0.35` from `2^ℤ ∪ {0}`.
- *For ultrametric `F`, the variable is transcendental over `K` with residue transcendental over
  `κ_K`:* by orthogonality and the ultrametric inequality (6.2(a)), `|Σ_j a_j z^j| = max_j |a_j|` for
  `a ∈ K^m`, the Gauss norm of RestrictedPowerSeries §1.1 in one variable.

*Status:* the definition in source form; (i) T2; (a), a comparison, T1.

### 6.3 Perfect subfields, p-bases, residues and restriction

Let `τ` be a Gauss monomial family over `K` in `F`, with `F` of characteristic `p`, and `k` a perfect
field of characteristic `p` with a ring map to `K` (`k` in the universe of `K`). Prove (OAI26lib,
GC/PBasis.lean: exists_perfect_subfield, exists_dense_pBasis; GC/Reduction.lean:
not_isPIndependent_residue, isPotentArc_comp):

- (ii) Some perfect subfield `C ⊆ F` with all radii contains the image of `k` and the scales.
- (iii) If `F` is complete and ultrametric, `K` is essentially of finite type over `k` and `x ∈ Kⁿ`
  is a p-basis of finite distortion, then for every perfect subfield `C ⊆ F` containing the image of
  `k` and the scales, `F` has a p-basis `y ∈ F^(n+1)` with `C(y)` dense in `F`.
- (iv) If `K` and `F` are ultrametric, `|c| = 1` for the image of every `c ∈ k ∖ 0`, and the graded
  ring of the log valuation `log|·|` of `K` (ResolutionInPositiveCharacteristicPartIII §1.2) has
  transcendence degree less than `n` over `k`, then no `n + 1` elements of `κ_F` are p-independent.
- (v) If `F` is ultrametric, a potent arc `F → F⟦T⟧` of radius `r` that is constant on the scales
  restricts to a potent arc `K → F⟦T⟧` of radius `r`.

Route (outline, along OAI26lib):

1. *(ii)* `C` is the field generated by `k` and the scales: `τ(d, 0) = τ(d/p, 0)^p`, so the scales
   form a group closed under p-th roots, and the generated field is perfect, with every norm `e^d`.
2. *(iii)*
   - `x` stays p-independent in `F`, by specialisation of polynomial norms and its finite distortion,
     and `z` is not in the closure of the p-span of `x` over `F^p`, by orthogonality; so `F` has p-rank
     at least `n + 1`. A family generating a dense subfield over the perfect `C` p-spans the complete
     `F`.
   - `K` is finite and separable over `k(x)` (clause (f) of *p-bases of rings*); let `α` be a
     primitive element (Mathlib `Field.exists_primitive_element`) and `λ` a scale of small norm.
     Put `y = (α + λ·z, x)`. The closure `S` of `C(y)` is a closed subfield containing `k(x)` and an
     element within `|λ|` of `α`; by Krasner's lemma in closed-subfield form (DefectOfValuedFields
     §4.3) `α ∈ S`, so `z ∈ S`, and `S` contains `K` and every
     monomial: `S = F`. So `y` p-spans `F`, and is a p-basis.
3. *(iv)* Every residue class of `F` is a quotient of polynomials in the residue of `z` and the
   residues of the rescaled elements `a·τ(−d, 0)`, `a ∈ K` with `|a| = e^d`; that residue depends
   only on the initial form of `a` in the piece of degree `d` of `gr(K)` (clause (a) of *graded rings
   of valuations*, the section ResolutionInPositiveCharacteristicPartII adds at the end of
   LocalFieldsRamificationPartII Layer 5), and these maps of the pieces are additive and
   multiplicative. So `κ_F` is generated by the image of `gr(K)[X]`, of transcendence degree less
   than `n + 1` over `k`, and p-independent elements over a perfect field are algebraically
   independent (clause (a) of *p-bases of rings*).
4. *(v)* The arc moves `z` by less than `1`: a reduction of `a(z)/z` with a nonconstant term would
   not be a unit of the Tate algebra. If the restriction had displacement at most `c < 1` on `K`, then
   with `d` the larger of `c` and the displacement at `z`, two contractive maps out of `F` that are
   equal on the scales and at distance at most `d` on `K` and on `z` are at distance at most `d` on
   `F`, against the potency of the arc.

*Needs:* 6.2; ResolutionInPositiveCharacteristicPartIII §1.2;
ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §6.1;
MetricUltraproductsOfNormedRings §6.4; LocalFieldsRamificationPartII Layer 5 (graded rings of
valuations, the section ResolutionInPositiveCharacteristicPartII adds at the end of that layer);
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the
section ResolutionInPositiveCharacteristicPartII adds at the end of that layer);
DefectOfValuedFields §4.3; Mathlib `Field.exists_primitive_element`.

The closed-subfield form of Krasner's lemma is compared with the section that
ResolutionInPositiveCharacteristicPartVI adds to DefectOfValuedFields Layer 4 (a subfield separably
closed in a henselian field, and its closure): over a complete ultrametric field that section's last
clause also follows from the closed-subfield form and Newton's method.

**Checks.**

- *(ii) at `p = 2`.* `τ(1, 0) = τ(1/2, 0)²`, a scale of norm `e` with a square root `τ(1/2, 0)` among
  the scales, of norm `e^(1/2)`.

*Status:* T2.

### 6.4 Potent extensions of function fields

Let `k` be a perfect field of prime characteristic `p` and `K` an ultrametric normed field and
`k`-algebra of characteristic `p`, `k` and `K` in one universe, essentially of finite type over `k`
(Mathlib `Algebra.EssFiniteType`), with `|c| = 1` for every `c ∈ k ∖ 0`. Let `x ∈ Kⁿ` be a p-basis of
finite distortion, and suppose the graded ring of `log|·|` has transcendence degree less than `n`
over `k`. Prove: `K` has a potent extension (ResolutionInPositiveCharacteristicPartIV §6.1)
(OAI26lib, AP/RankOne.lean: hasPotentExtension_of_graded_trdeg_lt).

Route (along OAI26lib, written out):

1. *The norm has dense image.* For `r > 1`, ResolutionInPositiveCharacteristicPartIV §3.3, in the
   completion of `K`, where `x` stays a p-basis of finite distortion, gives `y ∈ Kⁿ` with nonzero
   entries and distortion at most `r`. `y` does not have distortion `1`: otherwise its p-monomials
   would be valuation independent, its symbols p-independent in `gr(K)` (clause (a) of
   *valuation p-bases*, the section ResolutionInPositiveCharacteristicPartII adds at the end of
   DefectOfValuedFields Layer 2), hence algebraically independent over `k` (clause (a) of *p-bases
   of rings*), and `n ≤ trdeg_k gr(K)`. A
   p-sum of norm smaller than one of its terms gives `w ∈ K` with `1 < |w| ≤ r`, and the powers of
   such elements meet every interval.
2. 6.2(i), 6.3(ii) and 6.3(iii) give `F`, `C` and `y` with `C(y)` dense; 6.3(iv) leaves no `n + 1`
   p-independent residues.
3. 6.1 gives a potent arc of `F` of radius `1`. It is constant on the perfect `C`, which contains the
   scales: for `w = u^(p^j)`, the series of `w` is that of `u` raised to the `p^j`-th power and has
   no coefficient in degrees `1, …, p^j − 1`.
4. 6.3(v) restricts it to `K`. `F`, in the universe of `K` (6.2(i)), specialises the polynomial norms
   of `K`, so it is a potent extension.

*Needs:* 6.1, 6.2, 6.3; ResolutionInPositiveCharacteristicPartIII §1.2;
ResolutionInPositiveCharacteristicPartIV §3.3; ResolutionInPositiveCharacteristicPartIV §6.1;
DefectOfValuedFields Layer 2 (valuation p-bases, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer); DerivedDeRhamCohomology
Layer 0 (p-bases of rings, the section ResolutionInPositiveCharacteristicPartII adds at the end of
that layer); Mathlib `Algebra.EssFiniteType`.

**Checks.**

- *The distortion hypothesis cannot be met by `𝔽_p(t, s)`.* `K = 𝔽_p(t, s)` with `s ∈ 𝔽_p⟦t⟧`
  transcendental and the `t`-adic norm has graded ring `𝔽_p[τ, τ⁻¹]` of transcendence degree
  `1 < 2`, but its p-basis `(t, s)` has infinite distortion
  (ResolutionInPositiveCharacteristicPartIV §3.1, Checks), and so has every p-basis of `K`: step 1,
  for a p-basis of finite distortion, would make the norm dense, and the value group `2^ℤ` is not.
  The statement says nothing of this `K`.
- *`n = 0`.* A transcendence degree less than `0` is impossible, so nothing is claimed.

*Status:* T1 given 6.1, 6.2(i), 6.3(ii)–(v) (T2), ResolutionInPositiveCharacteristicPartIV
§3.3 (T2 there) and the cited clauses of the sections ResolutionInPositiveCharacteristicPartII adds to
DefectOfValuedFields and DerivedDeRhamCohomology.

### Examples

The Hahn field `𝔽_p(s)((t^ℝ))`, to which 6.1 does not apply; the field `𝔽_p(t, s)` in its `t`-adic
norm, which has no p-basis of finite distortion (6.4).

### Dependencies

6.1 uses 5.4, ResolutionInPositiveCharacteristicPartIV §3.4,
ResolutionInPositiveCharacteristicPartIV §6.1, ResolutionInPositiveCharacteristicPartIV §6.4,
ResolutionInPositiveCharacteristicPartIV §7.1 and ResolutionInPositiveCharacteristicPartIV §9.2. 6.2
uses MetricUltraproductsOfNormedRings §§2.4, 2.5, 3.1, 3.4, 5.5 and 6.4,
LocalFieldsRamificationPartII Layer 5 (graded rings of valuations, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer) and Mathlib's recurrence in
compact groups. 6.3 uses 6.2, ResolutionInPositiveCharacteristicPartIII §1.2,
ResolutionInPositiveCharacteristicPartIV §3.1 and ResolutionInPositiveCharacteristicPartIV §6.1,
MetricUltraproductsOfNormedRings §6.4, LocalFieldsRamificationPartII Layer 5 (graded rings of
valuations, the section ResolutionInPositiveCharacteristicPartII adds at the end of that layer),
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the
section ResolutionInPositiveCharacteristicPartII adds at the end of that layer) and
DefectOfValuedFields §4.3. 6.4 uses 6.1–6.3, ResolutionInPositiveCharacteristicPartIII §1.2,
ResolutionInPositiveCharacteristicPartIV §3.3 and ResolutionInPositiveCharacteristicPartIV §6.1,
DefectOfValuedFields Layer 2 (valuation p-bases, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer) and DerivedDeRhamCohomology
Layer 0 (p-bases of rings, the section ResolutionInPositiveCharacteristicPartII adds at the end of
that layer).

## Layer 7: Motions passing finite tests and the Abhyankar step

A potent extension yields, for any finite set of tests, a ring map into power series that passes the
tests and still fails to contract. At the first scale where a log valuation stops being Abhyankar,
such maps of the residual valuation lift to formal motions of the function field; rescaled into a
finitely generated algebra they become capped motions, which is impossible for a valuation every
capped motion contracts.

### 7.1 Motions passing finite tests

Let `K` be a field, `w : K → ℝ ∪ {−∞}` a log valuation with real values
(ResolutionInPositiveCharacteristicPartIII §1.1) and `x ∈ Kⁿ`. `w` *has motions for finite tests on
`x`* if for every finite `H ⊆ K`, real `N` and function `J : ℕ → ℕ` there are a ring map
`σ : K → K⟦T⟧` with constant term the identity, `σ(f) = Σ_j σ_j(f)·T^j`, a real `c` and `d ∈ ℕ` such
that (OAI26lib, AP/Specialization.lean: HasMotionForFiniteTests):

- `σ_j(x_i) = 0` for every `i` and every `j > d`;
- *violation:* `w(y) < w(σ_j(y)) + j·c` for some `y ∈ K` and some `j`;
- *tests:* for `f ∈ H` and `j ≤ J(d)`, `w(σ_j(f)) + j·c ≤ w(f)`, and
  `w(σ_j(f)) + j·c + N ≤ w(f)` if moreover `j > d`.

Prove: if `K` is an ultrametric normed field of characteristic `p` with a potent extension
(ResolutionInPositiveCharacteristicPartIV §6.1) and `x ∈ Kⁿ` is a p-basis of finite distortion, then
`log|·|` has motions for finite tests on `x` (OAI26lib, AP/Specialization.lean:
hasMotionForFiniteTests_of_hasPotentExtension).

Route (outline, along OAI26lib):

1. Take a potent arc `a : K → Ω⟦T⟧` of radius `r` into a normed `K`-algebra `Ω` that specialises the
   polynomial norms of `K`.
2. Truncating `a` on `x` at a degree `d`, that is, taking the ring map with constant term the
   inclusion and these truncated values on `x` (clause (d) of *p-bases of rings*), changes it
   uniformly little by the distortion of `x` (ResolutionInPositiveCharacteristicPartIV §3.5(a)). So
   the tests hold with margin `e^(−N)`, and a radius `s > r` slightly larger shows a violation,
   potency giving elements whose weighted coefficients exceed their norm at `s`.
3. The universal map over `K[Y_(i,j)]` with `x_i ↦ x_i + Σ_(j<d) Y_(i,j)·T^(j+1)` evaluates at the
   coefficients of `a` to this truncation. Tests and violation are open conditions on finitely many
   polynomial norms of its coefficients, so by specialisation (MetricUltraproductsOfNormedRings
   §6.4) they hold at a point of `K^(n×d)`; `c = log s`.

*Needs:* ResolutionInPositiveCharacteristicPartIII §1.1;
ResolutionInPositiveCharacteristicPartIV §3.1; ResolutionInPositiveCharacteristicPartIV §3.5;
ResolutionInPositiveCharacteristicPartIV §6.1; MetricUltraproductsOfNormedRings §6.4;
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer).

**Checks.**

- *The violation clause carries the content.* The constant map `σ(f) = f`, with `c = 0` and `d = 0`,
  passes every test: `σ_j = 0` for `j > 0` and `w(σ_0 f) = w(f)`. It has no violation, since
  `w(σ_j(y)) = −∞` for `j > 0`.
- *The degree-zero test is automatic:* `w(σ_0(f)) + 0·c = w(f)`.

*Status:* the definition in source form; the statement T2.

### 7.2 Motions at the first non-Abhyankar scale

Let `k` be a perfect field of prime characteristic `p` and `K` a field over `k` of characteristic `p`,
`k` and `K` in one universe, essentially of finite type over `k`. Let `v : K → 𝕍` be a log valuation
trivial on `k` and `R ∈ 𝕍`, `R > 0`, with `β_R(value_v(f)) = value_v(f)` for every `f ∈ K`
(ResolutionInPositiveCharacteristicPartIII §1.4); suppose `v` is not Abhyankar and `α_R ∘ v` is
Abhyankar. Prove: there is a finite p-basis `x` of `K` with orthogonal p-monomials for `α_R ∘ v`
(ResolutionInPositiveCharacteristicPartIII §2.1) such that for every real `C` with
`v(C_e(f)^p·x^e) ≤ v(f) + C·R` for all `f` and `e`, every finite `H ⊆ K`, every real `N` and every
`J : ℕ → ℕ`, some formal motion `σ` of `K` (ResolutionInPositiveCharacteristicPartIII §3.1, with
`A = K`), some `c ∈ 𝕍` and some `d ∈ ℕ` satisfy:

- `σ_j(x_i) = 0` for every `i` and every `j > d`;
- `σ` does not contract `v` at `c`;
- for `f ∈ H` and `j ≤ J(d)`, `v(σ_j(f)) + j·c ≤ v(f)`, and `v(σ_j(f)) + j·c + N·R ≤ v(f)` if
  moreover `j > d`

(OAI26lib, AP/FiniteMotion.lean: exists_motion_of_not_isAbhyankar).

Route (outline, along OAI26lib):

1. *The coarsening.* `m = α_R ∘ v` is Abhyankar, so its value group and residue field `κ_m` are
   finitely generated (DefectOfValuedFields §8.1, through
   ResolutionInPositiveCharacteristicPartIII §1.2(a)).
2. *The residual valuation.* `v` is the composite of `m` with a real log valuation `w` of `κ_m`,
   trivial on `k`, scaled by `R`: for `x` with `m(x) = 0`, `w(x̄)` is the real coefficient of
   `value_v(x)` at `R` (ResolutionInPositiveCharacteristicPartIII §1.4; OAI26lib, LV/Refinement.lean:
   exists_residue_valuation; compare the composed valuations of LocalFieldsRamificationPartII §5.1).
3. *The p-basis.* Elements `t` whose values form a basis of the value group of `m`, and units `Y`
   lifting a p-basis of `κ_m`, form a p-basis `x = (t, Y)` of `K` orthogonal for `m` (clauses (b) and
   (d) of *valuation p-bases*). Clause (b) makes the family p-independent; it has
   `rank Γ_m + trdeg_k κ_m` members, `κ_m` having p-rank `trdeg_k κ_m`, and this number is `trdeg_k K`
   because `m` is Abhyankar (ResolutionInPositiveCharacteristicPartIII §1.2(a)), which is the p-rank
   of `K` (clause (f) of *p-bases of rings*); so the family is a p-basis.
4. *`w` is not Abhyankar*: otherwise the lifts could be chosen orthogonal for `w`, `x` would be
   orthogonal for `v` (clause (d) of *valuation p-bases*), and `v` would be Abhyankar
   (ResolutionInPositiveCharacteristicPartIII §2.3).
5. *Residual motions.* The loss bound gives the residual p-basis `Ȳ` distortion at most `e^C` for the
   norm `e^w` of `κ_m`. So 6.4 gives `κ_m` a potent extension and 7.1 residual motions passing finite
   tests.
6. *Lifting.* Each residual motion lifts coefficientwise on `Y`, fixing `t` (clause (d) of *p-bases
   of rings*), to a formal motion of `K` that contracts `m` by orthogonality (as in
   ResolutionInPositiveCharacteristicPartIII §3.3(ii)) and reduces to the residual motion. Test
   elements divided by toric monomials in `t` become units, where the estimates and the violation
   transfer.

*Needs:* 6.4, 7.1; ResolutionInPositiveCharacteristicPartIII §1.1;
ResolutionInPositiveCharacteristicPartIII §1.2; ResolutionInPositiveCharacteristicPartIII §1.4;
ResolutionInPositiveCharacteristicPartIII §2.1; ResolutionInPositiveCharacteristicPartIII §2.3;
ResolutionInPositiveCharacteristicPartIII §3.1; ResolutionInPositiveCharacteristicPartIII §3.3;
DefectOfValuedFields §8.1; LocalFieldsRamificationPartII §5.1; DefectOfValuedFields Layer 2
(valuation p-bases, the section ResolutionInPositiveCharacteristicPartII adds at the end of that
layer); DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer).

**Checks.**

- *Rank one at the scale `R`.* If every value of `v` is a real multiple of `R`, then `α_R ∘ v` is the
  trivial valuation, Abhyankar (ResolutionInPositiveCharacteristicPartIII §1.2(c)); every p-basis of
  `K` is orthogonal for it, `κ_m = K`, and the residual valuation is `w = v/R`, real-valued. The
  statement is then 6.4 and 7.1 for `K` normed by `e^w`, read in `𝕍` through multiplication by `R`.
- *A valuation in the scope of the statement.* On `K = k(s, t)` with `φ = t + a₂t² + ⋯ ∈ k⟦t⟧`
  transcendental over `k(t)`, `v(f) = −ε·ord_t f(φ, t)` has values in `ℤ·ε`, fixed by `β_ε`; `α_ε ∘ v`
  is trivial, hence Abhyankar, and `v` is not (ResolutionInPositiveCharacteristicPartIII §1.2,
  Checks).

*Status:* T2.

### 7.3 Abhyankar equality from the coarsening

Prove: for every perfect field `k` of prime characteristic `p`, the named statement `(AC)_k` of
ResolutionInPositiveCharacteristicPartIII §4.2 holds (OAI26lib, S/CappedMotion/Abhyankar.lean:
isAbhyankar_of_coarsening). That is: let `K` be a field over `k`, in the universe of `k`, and
`A ⊆ K` finitely generated over `k` with fraction field `K`; let `M ⊆ K` be finite and `v : K → 𝕍`
a log valuation trivial on `k` that every capped motion for `M`
(ResolutionInPositiveCharacteristicPartIII §4.1) contracts at its cost; let `R ∈ 𝕍`, `R > 0`, with
`β_R(value_v(f)) = value_v(f)` for every `f ∈ K`, so that no value of `v` has a part in `o(R)`; and
suppose that `α_R ∘ v` is Abhyankar. Then `v` is Abhyankar. `K` has characteristic `p`. The scales
`α_R` and `β_R` depend on a complement of `O(R)` (ResolutionInPositiveCharacteristicPartIII §1.4),
and the statement is made for every complement. For the one complement of `O(R)` that the library
fixes for each `R` (OAI26lib, RingTheory/ValueField/Scale.lean: aboveScale, atScale), these are
exactly the hypotheses of the formal statement; ResolutionInPositiveCharacteristicPartIII §4.2(a)
carries the statement from one complement to every complement.

Route (along OAI26lib, written out). Suppose `v` is not Abhyankar. `K` is essentially of finite type
over `k`, a localisation of `A`.

1. *The p-basis.* 7.2 gives `x`, orthogonal for `m = α_R ∘ v`.
2. *Loss bound.* By ResolutionInPositiveCharacteristicPartIII §4.1(ii) for `m`, each `x_i` has a
   capped motion `c_i` for `M` that shifts `x_i` by some `d_i ≠ 0` with
   `value_m(x_i) − value_m(d_i) ≤ cost_i(m) = α_R(cost_i(v))`
   (ResolutionInPositiveCharacteristicPartIII §4.1(o)). So
   `value_v(x_i) − value_v(d_i) ≤ cost_i(v) + N_i·R` for some `N_i ∈ ℕ`
   (ResolutionInPositiveCharacteristicPartIII §1.4(d)).
3. The `c_i` contract `v` at their costs, by hypothesis. With `N = max_i N_i`,
   ResolutionInPositiveCharacteristicPartIII §3.3(iii) gives the volume bound `|x|·N·R`, and
   ResolutionInPositiveCharacteristicPartIII §2.4(ii) the loss
   `v(C_e(f)^p·x^e) ≤ v(f) + C·R` with `C = |x|²·(p − 1)·N`.
4. ResolutionInPositiveCharacteristicPartIII §4.1(i) with `B = C·R` gives `H` and `J`; 7.2 with `C`,
   `H`, `N = C` and `J` gives `σ`, `c` and `d`.
5. *Rescaling into `A`.* 7.4, for `σ`, the finite p-basis `x` and `d` (`σ_j(x_i) = 0` for `j > d`),
   gives `q ≠ 0` and a formal motion `τ` of `A` with `τ_j = q^j·σ_j`, whose weights at
   `a = c − value_v(q)` equal those of `σ` at `c`.
6. `σ` does not contract `v`, so some `σ_j(y) ≠ 0` with `j > 0`, and `τ_j(y) ≠ 0`.
   ResolutionInPositiveCharacteristicPartIII §4.1(i) makes `τ` the motion of a capped motion for `M`
   with cost at `v` at least `a`. It contracts `v` at its cost, hence at `a`
   (ResolutionInPositiveCharacteristicPartIII §3.1(b)); so `σ` contracts `v` at `c`, against 7.2.

*Needs:* 7.2, 7.4; ResolutionInPositiveCharacteristicPartIII §1.4;
ResolutionInPositiveCharacteristicPartIII §2.4; ResolutionInPositiveCharacteristicPartIII §3.1;
ResolutionInPositiveCharacteristicPartIII §3.3; ResolutionInPositiveCharacteristicPartIII §4.1;
ResolutionInPositiveCharacteristicPartIII §4.2.

**Checks.**

- *The arithmetic of the loss.* For `|x| = 2`, `p = 3` and `N = 1`, the volume bound is `2R` and
  `C = 2²·2·1 = 8`: each Cartier term loses at most `8R`, `|x|·(p − 1) = 4` times the volume bound,
  as ResolutionInPositiveCharacteristicPartIII §2.4(ii) states.
- *The contraction hypothesis carries the content.* The valuation of 7.2, Checks, is not Abhyankar
  while `α_ε ∘ v` is; so for `A = k[s, t]` and every finite `M`, some capped motion for `M` does not
  contract it at its cost, which is consistent with ResolutionInPositiveCharacteristicPartIII §4.2,
  Checks.

*Status:* T1 given 7.2 (T2), ResolutionInPositiveCharacteristicPartIII §4.1(i) (T2 there),
ResolutionInPositiveCharacteristicPartIII §§1.4, 2.4(ii), 3.3(iii), 4.1(o), 4.1(ii) and the rescaling
7.4 (taken by statement from OAI26lib). It is proved in the collection's Lean development for the
complement of `O(R)` that the library fixes (the closed term at the declaration above);
ResolutionInPositiveCharacteristicPartIII §4.2(a) gives it for every complement.

### 7.4 Rescaling a formal motion into a finitely generated algebra

Let `k` be a perfect field of prime characteristic `p`, `K` a field over `k`, `x` a finite p-basis of
`K` (ResolutionInPositiveCharacteristicPartIII §2.1) and `A ⊆ K` a `k`-subalgebra, finitely generated
over `k`, with fraction field `K`. Let `σ` be a formal motion of `K`
(ResolutionInPositiveCharacteristicPartIII §3.1 with `A = K`: a `k`-algebra map `K → K⟦T⟧` with
constant term the identity), and `d ∈ ℕ` with `σ_j(x_i) = 0` for every `i` and every `j > d`. Prove:
there are `q ∈ K`, `q ≠ 0`, and a formal motion `τ` of `A` with `τ_j(f) = q^j·σ_j(f)` for every
`j ≥ 0` and every `f ∈ K` (OAI26lib, S/FormalMotion/Rescaling.lean: exists_rescaling).

This section belongs with Layer 3 of ResolutionInPositiveCharacteristicPartIII, whose §3.2 takes it
by statement in its route; it is stated here at that generality.

Route (outline, along OAI26lib):

1. *Substitution.* For `q ∈ K`, composing `σ` with the substitution `T ↦ q·T` (Mathlib
   `PowerSeries.rescale`) gives a `k`-algebra map `τ : K → K⟦T⟧` with constant term the identity and
   `τ_j = q^j·σ_j`. It remains to choose `q ≠ 0` with `τ_j(A) ⊆ A` for every `j`.
2. *The p-monomials.* By the Leibniz rule (ResolutionInPositiveCharacteristicPartIII §3.1(a)),
   `σ_j(x^e) = 0` for `j > d·|x|·(p − 1)`, so finitely many `σ_j(x^e)` (`σ_0(x^e) = x^e` among them)
   are nonzero, and some `b ∈ A ∖ 0` has `b·σ_j(x^e) ∈ A` for every `j` and `e`, `K` being the
   fraction field of `A`.
3. *A denominator.* ResolutionInPositiveCharacteristicPartIII §2.2(i) gives `a ∈ A ∖ 0` with
   `a·C_e(f) ∈ A` for `f ∈ A`. Then `a²·C_e(f) ∈ A` whenever `a²·f ∈ A`: `a^p·f = a^(p−2)·a²·f` lies
   in `A` and `C_e(a^p·f) = a·C_e(f)`.
4. *The scale.* Put `q = (b·a²)^p`. By induction on `j > 0`, `τ_j(f) ∈ b·A` for every `f` with
   `a²·f ∈ A`. Write `f = Σ_e C_e(f)^p·x^e` and `τ_j(C_e(f)^p·x^e) = Σ_(r+s=j) τ_r(C_e(f)^p)·τ_s(x^e)`,
   where `τ_s(x^e) = q^s·σ_s(x^e)` and `τ_r(c^p)` is `τ_(r/p)(c)^p` if `p` divides `r` and `0`
   otherwise. The term with `r = 0` is `(a²·C_e(f))^p·q^(j−1)·b^p·σ_j(x^e)`; for `r > 0` the
   induction hypothesis applies to `C_e(f)` at the order `r/p < j`. For `f ∈ A` this gives
   `τ_j(f) ∈ b·A ⊆ A`.

*Needs:* ResolutionInPositiveCharacteristicPartIII §2.1; ResolutionInPositiveCharacteristicPartIII §2.2;
ResolutionInPositiveCharacteristicPartIII §3.1; Mathlib `PowerSeries.rescale`, `PerfectField`,
`Algebra.FiniteType`, `IsFractionRing`.

**Checks.**

- *The cutoff hypothesis is needed.* For `K = k(t)`, `A = k[t]` and `x = (t)`, the formal motion of
  `K` with `σ(t) = t + Σ_(j≥1) t^(−j²)·T^j` has no `d`, and no `q ≠ 0` works: `q^j·σ_j(t)` has order
  `j·ord_t(q) − j²` at `t`, negative for `j > ord_t(q)`, so it is not in `k[t]`.
- *A shift that needs rescaling* (ResolutionInPositiveCharacteristicPartIII §3.2, Checks). For
  `A = k[t², t³]`, `p = 3` and `x = (t²)`, the lift `σ` with `σ(t²) = t² + T` (`d = 1`) has
  `σ_3(t³) = −t^(−3) ∉ A`. Here `b = 1` serves in step 2 and the denominator `a = t²` gives
  `q = t^12`, and `q³·σ_3(t³) = −t^33 ∈ A`.
- *`q ≠ 0` carries the content.* `q = 0` gives the constant motion, `τ_j = 0` for `j > 0`, which
  preserves every subalgebra; for `q ≠ 0`, `τ_j(f) ≠ 0` exactly when `σ_j(f) ≠ 0`, which step 6 of
  7.3 uses.

*Status:* T2, the statement taken from OAI26lib (exists_rescaling), as in the route of
ResolutionInPositiveCharacteristicPartIII §3.2.

### Examples

The constant map, which passes every finite test and violates none (7.1); the valuation
`−ε·ord_t f(φ, t)` of `k(s, t)`, rank one at the scale `ε` and not Abhyankar (7.2, 7.3); the
formal motion `t ↦ t + Σ_j t^(−j²)·T^j` of `k(t)`, which no rescaling brings into `k[t]` (7.4).

### Dependencies

7.1 uses ResolutionInPositiveCharacteristicPartIII §1.1,
ResolutionInPositiveCharacteristicPartIV §3.1, ResolutionInPositiveCharacteristicPartIV §3.5 and
ResolutionInPositiveCharacteristicPartIV §6.1, MetricUltraproductsOfNormedRings §6.4 and
DerivedDeRhamCohomology Layer 0 (p-bases of rings, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer). 7.2 uses 6.4, 7.1,
ResolutionInPositiveCharacteristicPartIII §1.1, ResolutionInPositiveCharacteristicPartIII §1.2,
ResolutionInPositiveCharacteristicPartIII §1.4, ResolutionInPositiveCharacteristicPartIII §2.1,
ResolutionInPositiveCharacteristicPartIII §2.3, ResolutionInPositiveCharacteristicPartIII §3.1 and
ResolutionInPositiveCharacteristicPartIII §3.3, DefectOfValuedFields §8.1,
LocalFieldsRamificationPartII §5.1, DefectOfValuedFields Layer 2 (valuation p-bases, the section
ResolutionInPositiveCharacteristicPartII adds at the end of that layer) and DerivedDeRhamCohomology
Layer 0 (p-bases of rings, the section ResolutionInPositiveCharacteristicPartII adds at the end of
that layer). 7.3 uses 7.2, 7.4, ResolutionInPositiveCharacteristicPartIII §1.4,
ResolutionInPositiveCharacteristicPartIII §2.4, ResolutionInPositiveCharacteristicPartIII §3.1,
ResolutionInPositiveCharacteristicPartIII §3.3, ResolutionInPositiveCharacteristicPartIII §4.1 and
ResolutionInPositiveCharacteristicPartIII §4.2. 7.4 uses ResolutionInPositiveCharacteristicPartIII §2.1,
ResolutionInPositiveCharacteristicPartIII §2.2 and ResolutionInPositiveCharacteristicPartIII §3.1, and
Mathlib's rescaling of power series.

## Layer 8: What the three proofs close

The three named statements that this roadmap proves are interfaces of the family: the emptiness of
defect fields and the potent-arc theorem were stated in ResolutionInPositiveCharacteristicPartIV,
and Abhyankar equality from the coarsening in ResolutionInPositiveCharacteristicPartIII. This layer
states them in that form and records where they enter the family above.

### 8.1 The named statements, and the chain they close

Prove: for every prime `p`, the named statements DE_p and PA_p of
ResolutionInPositiveCharacteristicPartIV §§9.1 and 9.2 hold; and for every perfect field `k` of prime
characteristic, the named statement `(AC)_k` of ResolutionInPositiveCharacteristicPartIII §4.2 holds.

Route: DE_p is 5.4, PA_p is 6.1 and `(AC)_k` is 7.3, each stated there in the words of its named
statement.

*The record.* In the collection's Lean development each step below is a closed term at the
declaration named; the record says where each proof applies the previous statement. It asserts
nothing beyond 5.4, 6.1 and 7.3; the frame statements it rests on are those of
ResolutionInPositiveCharacteristicPartVI.

- (a) DE_p is 5.4 (AR/BasisDescent.lean: DefectField.isEmpty).
- (b) PA_p is 6.1 (AR/RationalPotency.lean: exists_potent_arc_of_residue_rank_lt); its proof applies
  (a).
- (c) `(AC)_k` is 7.3 (S/CappedMotion/Abhyankar.lean: isAbhyankar_of_coarsening, for the complement
  of `O(R)` that the library fixes; ResolutionInPositiveCharacteristicPartIII §4.2(a) gives every
  complement); its proof applies 7.2 (AP/FiniteMotion.lean: exists_motion_of_not_isAbhyankar),
  whose proof applies 6.4 (AP/RankOne.lean: hasPotentExtension_of_graded_trdeg_lt), whose proof
  applies (b).
- (d) Upward, through the other parts. `(AC)_k` is applied in "contracted by every capped motion
  implies Abhyankar" of ResolutionInPositiveCharacteristicPartIII §4.3(iii)
  (S/CappedMotion/Orthogonality.lean), on which the finite orthogonality test of
  ResolutionInPositiveCharacteristicPartIII §4.4 rests (exists_finite_orthogonality_test). That test
  is applied in simultaneous refinement, ResolutionInPositiveCharacteristicPartIII §5.4
  (S/Extension.lean: exists_refinement), which is the statement SR_k of
  ResolutionInPositiveCharacteristicPartII §6.2. SR_k is applied in the finite frame cover of
  ResolutionInPositiveCharacteristicPartII §8.3 (RES/Graded/MarkedAlgebra/Orbit.lean:
  exists_finite_frame_cover), which with resolving centres, ResolutionInPositiveCharacteristicPartII
  §9.1, whose route is ResolutionInPositiveCharacteristicPartV §7.4, gives the graded affine
  theorem, ResolutionInPositiveCharacteristicPartII §9.2 (RES/Graded/AffineResolution.lean:
  affine_resolution), that is the statement GAR_k of ResolutionInPositiveCharacteristic §4.2.
  ResolutionInPositiveCharacteristic §7.2 derives from it the log resolution statement (R)_k of its
  §2.3 (RES/Supported.lean: supported_log_resolution). The terms up to the graded affine theorem lie
  in the import closure of RES/Graded/AffineResolution.lean, and that file in the import closure of
  RES/Supported.lean.

*Needs:* 5.4, 6.1, 7.3; ResolutionInPositiveCharacteristicPartIII §4.2;
ResolutionInPositiveCharacteristicPartIV §9.1; ResolutionInPositiveCharacteristicPartIV §9.2.

**Checks.**

- *Nothing upward is asserted.* The implications of (d) are stated in their own roadmaps as
  implications from named statements (given `(AC)_k`, given SR_k and RC_k, given GAR_k); this
  section adds no theorem to them.

*Status:* a record. (a)–(c) are the statements of 5.4, 6.1 and 7.3, with their statuses.

### Examples

The chain from DE_p through PA_p and 6.4 to `(AC)_k` (8.1).

### Dependencies

8.1 uses 5.4, 6.1, 7.3, ResolutionInPositiveCharacteristicPartIII §4.2,
ResolutionInPositiveCharacteristicPartIV §9.1 and ResolutionInPositiveCharacteristicPartIV §9.2.

## Downstream consumers

- **The family above.** ResolutionInPositiveCharacteristicPartIII states simultaneous refinement and
  the finite orthogonality test given `(AC)_k`; ResolutionInPositiveCharacteristicPartII derives the
  graded affine statement from simultaneous refinement and resolving centres;
  ResolutionInPositiveCharacteristic derives the log resolution statement from the graded affine
  statement; and DivisorClassesOnSurfacesOverFiniteFields names that statement as an input of its
  second end goal. Those roadmaps state implications from named statements; 8.1 records where 7.3
  meets them.
- **General statements other roadmaps may use.** The agreement of close maps at p-power roots (1.1(b)),
  levels as unramified Galois extensions (1.2(g)), finiteness of finitely generated groups of close
  automorphisms (1.4(iv)), fixed fields of Galois-stable groups (2.2), reflection of closeness by
  traces (2.3), the unit-ball transfer (3.1) and the rescaling of formal motions (7.4).

## Scope and ownership

This roadmap owns:

- the automorphism and p-power-root clauses of perturbation along a p-basis, levels and their
  comparison with unramified extensions, close maps, marked embeddings, rigidity, the groups `A_Y(M)`
  and Galois stability, and the finiteness of the groups they generate (Layer 1);
- fixed fields of Galois-stable groups, reflection of closeness, diagonal stability of fixed fields,
  descending chains of admissible coordinate bases, and the facts on diagonal-stable subfields of 2.7
  (Layer 2);
- unit-ball preservation and its transfer by traces, averagings, and the order bound (Layer 3);
- Frobenius chains, residue witnesses, oscillations and the descent of full residue rank (Layer 4);
- the nontrivial shift, rigid bases, the loss of one coordinate and the proof of DE_p (Layer 5);
- the proof of PA_p, Gauss monomial families and potent extensions of function fields (Layer 6);
- motions passing finite tests, motions at the first non-Abhyankar scale, the proof of `(AC)_k` and
  the rescaling of a formal motion into a finitely generated algebra (Layer 7);
- the record of 8.1 (Layer 8).

The two general statements of its suppliers that the routes above need, intersections and the
Frobenius chain of a p-independent family (DerivedDeRhamCohomology §0.27) and Krasner's lemma in
closed-subfield form (DefectOfValuedFields §4.3), are stated in those roadmaps, in their Layers 0
and 4, and owned there.

2.7 belongs with Layer 6 of ResolutionInPositiveCharacteristicPartIV, which owns diagonal data; it is
stated here, at that roadmap's generality, because the descent of Layer 5 is its only use. 7.4
belongs with Layer 3 of ResolutionInPositiveCharacteristicPartIII, whose §3.2 takes it by statement
in its route; it is stated here, at that roadmap's generality, for the route of 7.3.

It leaves to named owners:

- *ResolutionInPositiveCharacteristicPartIV*: frames and their norm and reduction (its Layer 1);
  bounded series and motions (its Layer 2); the distortion of finite families, residue and
  orthonormal p-bases, p-bases of small distortion, the residue lift, perturbation along a p-basis
  (its §3.5, whose uniqueness and existence clauses are the first two clauses of the perturbation that
  1.1 completes) and the largest contractive radius (its Layer 3); frame actions, wound reduction,
  its change of field and the norm gap (its Layer 5); potent arcs, potent extensions, metric
  ultrapowers, diagonal data and the ambient field (its Layer 6); defect fields, coordinate bases and
  the comparison with inseparable defect (its Layer 7); Cartier data of a coordinate basis (its
  Layer 8); and DE_p and PA_p as propositions (its §§9.1 and 9.2). The predicate `IsPotentArc` of
  the companion Lean file restates the potent arcs of its §6.1, at that generality, so that 6.1 can
  be stated at the pins; the definition is that roadmap's.
- *ResolutionInPositiveCharacteristicPartVI*: the five frame statements the routes of Layers 3–5 use
  (its §§4.3, 5.4, 8.4, 10.3 and 10.4) and the degree bound of its §7.1, with their routes.
- *ResolutionInPositiveCharacteristicPartIII*: log valuations, graded rings and Abhyankar valuations,
  the scales, Cartier coefficients, orthogonal p-bases and log volume, formal motions, shifts and
  their contraction, capped motions and their finite tests, `(AC)_k` as a proposition (its §4.2), and
  everything it derives from `(AC)_k`.
- *ResolutionInPositiveCharacteristicPartII*: the sections it adds at the ends of
  DerivedDeRhamCohomology Layer 0 (*p-bases of rings*), DefectOfValuedFields Layer 2 (*valuation
  p-bases*) and LocalFieldsRamificationPartII Layer 5 (*graded rings of valuations*), cited here by
  title and clause; and the graded affine theorem from its two named inputs.
- *ResolutionInPositiveCharacteristicPartV* and *ResolutionInPositiveCharacteristic*: resolving
  centres, and the passage from the graded affine statement to log resolution; named only in the
  record of 8.1.
- *MetricUltraproductsOfNormedRings*: metric ultrapowers along any ultrafilter, their completeness,
  and specialisation of polynomial norms (its §§2.4, 2.5, 3.1, 3.4, 5.5 and 6.4).
- *LocalFieldsRamificationPartII*: the ramification tower and unramified extensions (its §§2.2,
  2.3), composed valuations (its §5.1).
- *DefectOfValuedFields*: the fundamental inequality (its §1.1), inseparable defect (its §2.5,
  compared in 6.1), completions and Krasner's lemma over a henselian field (its §4.1), and valued
  function fields without transcendence defect (its §8.1).
- *AdditivePolynomialsAndWoundUnipotentGroups*: additive polynomials of finite Galois-stable
  subgroups (its §2.3).
- *PadicDifferentialEquationsAndRigidCohomology*: the trace approximation in characteristic `p` (its
  §RD.0.51), compared in 2.3.
- *DerivedDeRhamCohomology*: p-bases of fields (its §0.23).
- *RestrictedPowerSeries*: the Gauss norm on restricted power series (its §1.1), compared in a
  Check of 6.2.
- *Mathlib*: Galois theory and Artin's theorem, traces as sums over embeddings, primitive elements,
  Lagrange interpolation and Vandermonde determinants, the contraction principle, ultrafilters and
  recurrence in compact groups, uniqueness of the extension of a complete norm.
- *Tau Ceti*: p-bases and p-independence of fields, the closed unit ball of an ultrametric normed
  field and its locality, the unitriangular group, bounded series, spherical completeness,
  orthogonal bases over spherically complete fields, and the additive polynomial of a finite
  subgroup.

The unconditional forms of the statements of ResolutionInPositiveCharacteristicPartIII §§4.3(iii), 4.4
and 5.4, of ResolutionInPositiveCharacteristicPartII §9.2 and of the log resolution statement of
ResolutionInPositiveCharacteristic are not stated here: 8.1 records the chain and asserts nothing
beyond 5.4, 6.1 and 7.3.

## Exact supplier contracts

### From Mathlib

- *Galois theory.* `IsGalois`, `IntermediateField.fixedField`, `IsGalois.fixedField_fixingSubgroup`,
  `FixedPoints.finrank_eq_card` (Artin's theorem), `IsAlgClosed.lift`, `Algebra.IsSeparable`,
  `Field.exists_primitive_element`.
- *Traces and interpolation.* `Algebra.trace`, `trace_eq_sum_embeddings` (the trace of a finite
  separable extension as the sum over embeddings into an algebraically closed field),
  `Lagrange.interpolate`, `Matrix.det_vandermonde`.
- *Analysis.* `ContractingWith`, `ContractingWith.fixedPoint` (the contraction principle),
  `spectralNorm_unique` (uniqueness of the extension of a complete nontrivial ultrametric norm to an
  algebraic extension; 1.2 treats a trivially normed base directly),
  `DenselyNormedField`, `isUltrametricDist_iff_forall_norm_natCast_le_one`.
- *Filters and recurrence.* `Ultrafilter`, `mapClusterPt_iff_ultrafilter`,
  `mapClusterPt_one_atTop_pow` (in a compact group the powers of an element cluster at the
  identity), `UnitAddCircle`.
- *Algebras.* `Algebra.EssFiniteType`, `Algebra.FiniteType`, `IsFractionRing`, `PerfectRing`,
  `PerfectField`, `PowerSeries`, `PowerSeries.coeff`, `PowerSeries.constantCoeff`,
  `PowerSeries.rescale` (the substitution `T ↦ q·T`, in 7.4), `PowerSeries.IsRestricted`,
  `Hyperreal`, `Subfield.closure`, `IsLocalRing.ResidueField`.

### From Tau Ceti

- `TauCeti.IsPBasis`, `TauCeti.IsPIndependent`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`
  (a generating set contains a p-basis), `TauCeti.isPIndependent_option_iff` (adjoining `x` to a
  p-independent family keeps it p-independent exactly when `x` is not in the field the family
  generates over the p-th powers), in `TauCeti/FieldTheory/Frobenius/`.
- `Subring.unitClosedBall` (the closed unit ball of an ultrametric normed ring, a subring) and
  `TauCeti.isLocalRing_unitClosedBall` (over an ultrametric normed field it is a local ring), in
  `TauCeti/Analysis/Normed/Ring/Ultra.lean` and `TauCeti/Analysis/Normed/Ring/UnitBall.lean`: the
  residue field `κ_F` of 6.1 is that of this local ring.
- `TauCeti.upperUnitriangularGroup` and `PowerSeries.HasGaussNorm.subring`, as
  ResolutionInPositiveCharacteristicPartIV uses them.
- `TauCeti.SphericallyCompleteSpace` and
  `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete` (orthogonal bases of
  finite-dimensional spaces over a spherically complete field).
- `AddSubgroup.additivePolynomial` (the additive polynomial of a finite subgroup), in
  `TauCeti/Algebra/Polynomial/AdditivePolynomial.lean`.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIV

- §1.2: the frame norm, `‖g‖ ≤ 1` exactly for integral frames, and the ultrametric rules for products,
  inverses and ratios.
- §§2.1 and 2.2: bounded series and their reduction; motions, Tate values, trivial reduction and
  `dist(σ, C) < 1 ⇒` trivial reduction.
- §§3.1–3.6: the distortion of a finite family; residue and orthonormal p-bases; p-bases of small
  distortion in complete fields; the residue lift 3.4(b); perturbation 3.5(a)–(c); the largest
  contractive radius 3.6(b).
- §§5.1, 5.4 and 5.5: frame actions and their degree; wound reduction under change of field; the norm
  gap.
- §§6.1–6.4: potent arcs and potent extensions; metric ultrapowers and their p-bases; diagonal data,
  diagonal-stable subfields, 6.3(a)–(c); the algebraically closed ambient field.
- §§7.1 and 7.2: defect fields, coordinate bases, full residue rank, complete and admissible coordinate
  bases; the comparison with inseparable defect.
- §8.3: Cartier data of a complete coordinate basis, covering any finite subset of `k[t]`, with
  integral coordinates.
- §§9.1 and 9.2: the named statements DE_p and PA_p.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartVI

- §4.3: no strictly decreasing sequence of complete subfields, over each of which distinct embeddings
  carry a frame to frames of ratio norm at least one `Δ > 1`.
- §5.4(a), (b): frames algebraic over a subfield with integral ratio to a frame of wound reduction,
  also over an algebraically closed ambient field.
- §7.1: the jet count `J(p, n, k, m)` and the degree bound `Λ(p, U, k, d)` of decimation.
- §8.4: the factorisation of a transported frame.
- §10.3: the data of Cartier data of a complete coordinate basis have wound reduction.
- §10.4: the frame ratio criterion, with the bound `deg c_B ≤ Λ(p, U, κ_D, d)` of its clause (c).

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartIII

- §§1.1 and 1.2: log valuations, values, triviality on `k`; graded rings and Abhyankar valuations, with
  1.2(a) (Abhyankar is "without transcendence defect") and 1.2(c).
- §1.4: the scales `α_R`, `β_R`, with 1.4(d).
- §§2.1–2.4: Cartier coefficients and orthogonal p-monomials; denominators for a finite p-basis,
  2.2(i), used in 7.4; Abhyankar valuations are those with an orthogonal p-basis; log volume and the
  loss 2.4(ii).
- §§3.1 and 3.3: formal motions, shifts, the Leibniz rule 3.1(a) and contraction 3.1(b); contraction
  of shifts 3.3(ii) and the volume bound 3.3(iii). The rescaling that the route of §3.2 takes by
  statement is stated in 7.4.
- §§4.1 and 4.2: capped motions, their costs 4.1(o), finite tests 4.1(i), shift caps 4.1(ii); the named
  statement `(AC)_k`.

### From TauCetiRoadmap.ResolutionInPositiveCharacteristicPartV and TauCetiRoadmap.ResolutionInPositiveCharacteristic

- ResolutionInPositiveCharacteristicPartV §7.4 and ResolutionInPositiveCharacteristic §§2.3, 4.2 and
  7.2, named in the record of 8.1 only.

### From TauCetiRoadmap.MetricUltraproductsOfNormedRings

- §§2.4, 2.5, 3.1, 3.4 and 5.5: the diagonal and maps into reduced products; norm properties along
  every filter; norms as limits along an ultrafilter; ultraproducts of normed fields; completeness
  along countably incomplete filters.
- §6.4: specialisation of polynomial norms, (a) for subfields of an ultrapower containing the
  diagonal.

### From TauCetiRoadmap.LocalFieldsRamificationPartII

- §§2.2 and 2.3: the inertia subgroup and the maximal unramified extension; unramified extensions,
  and over a henselian field their correspondence with finite separable residue extensions.
- §5.1: composed valuations, compared in 7.2.
- *Graded rings of valuations*, the section ResolutionInPositiveCharacteristicPartII adds at the end
  of Layer 5, clauses (a) (the graded ring of a valuation, its homogeneous pieces, initial forms and
  principal symbols, used in 6.3(iv)) and (b) (Gauss valuations on monoid algebras, compared in
  6.2(a)).

### From TauCetiRoadmap.DefectOfValuedFields

- §1.1: residue fields of finite extensions are finite extensions (the fundamental inequality).
- §2.5: inseparable defect and finite p-degree, compared in 6.1.
- §4.1: finite extensions of complete fields are complete; Krasner's lemma over a henselian field.
- §8.1: function fields without transcendence defect have finitely generated value group and residue
  field.
- *Valuation p-bases*, the section ResolutionInPositiveCharacteristicPartII adds at the end of
  Layer 2, clauses (a) (valuation-independent p-monomials exactly when the principal symbols are
  p-independent in the graded ring), (b) (value-group generators and unit lifts of a residue p-basis
  form a p-independent family with valuation-independent p-monomials) and (d) (the same for a
  composite valuation), used in 6.4 and 7.2.
- §4.3, *Krasner's lemma in closed-subfield form*, in Layer 4: for a normed field `F` (Mathlib
  `NormedField`), a field `B` with a ring map to `F` and `x ∈ F` algebraic and separable over `B`,
  some `ε > 0` has the property that every closed subfield of `F` containing the image of `B` and a
  point within `ε` of `x` contains `x`; in particular this holds for every nontrivially normed field
  `F` (Mathlib `NontriviallyNormedField`), the case used in 6.3(iii). It is stated for every
  absolute value, the trivial and the archimedean ones included; for a valued field of greater
  height it applies through a coarsening of height one, when there is one, whose absolute value
  defines the same topology and so the same closed subfields. The section compares it with the
  Krasner lemma of §4.1 and with Mathlib's `IsKrasner` (instance `IsKrasner.of_completeSpace`),
  which ask a henselian or complete base and bound the distance by the other conjugates; the
  closed-subfield form asks nothing of the base and gives one `ε` for every closed subfield.
  OAI26lib: NA/GaussCylinder/PBasis.lean (mem_of_separable_of_close).

### From TauCetiRoadmap.DerivedDeRhamCohomology

- §0.23: p-bases of fields.
- *p-bases of rings*, the section ResolutionInPositiveCharacteristicPartII adds at the end of Layer 0,
  clauses (a) (a p-independent family is algebraically independent over every perfect subfield),
  (d) (lifting along a p-basis into power series, prescribed on the p-basis; a perfect subring goes
  to constants) and (f) (finite extensions keep the p-rank, separable algebraic extensions carry
  p-bases to p-bases, and over a perfect field a finite p-basis of a finitely generated extension is
  a separating transcendence basis), used in 1.2, 2.1, 4.4, 5.1, 6.3, 6.4, 7.1 and 7.2.
- §0.27, *intersections and the Frobenius chain of a p-independent family*, in Layer 0, for a field
  `K` of characteristic `p`: (1) a family that is a p-basis of every member of a nonempty family of
  subfields directed downwards is a p-basis of their intersection; (2) for a p-independent family
  `y` and `K_0 = K`, `K_(j+1) = K_j^p(y)`, one has `K_j = K^(p^j)(y)`, `y` is p-independent in every
  `K_j` and a p-basis of `B = ⋂_j K_j`, the largest subfield of `K` of which `y` is a p-basis (for
  `y` empty, the largest perfect subfield); (3) if `[K : K^p] = p^r` is finite, every `K_j` has the
  same degree over its p-th powers and `K` is finite over it, and for `y` with `r − 1` members and
  `a ∈ K_j ∖ K_(j+1)`, `y` with `a` is a p-basis of `K_j`. Used in 2.1(a) (clause (1)) and 4.1
  (clauses (2) and (3)); that roadmap's companion Lean file states clauses (1) and (2). OAI26lib:
  AR/DefectField.lean (CoordinateBasis.iInf); AR/FrobeniusTower.lean.

### From TauCetiRoadmap.AdditivePolynomialsAndWoundUnipotentGroups

- §2.3: a finite Galois-stable additive subgroup of a separable closure is the set of roots of an
  additive polynomial over the base, with `q = p`.

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

- §RD.0.51: the approximation of an algebraic element by traces over a perfect complete field of
  characteristic `p`, the comparison for 2.3.

### From TauCetiRoadmap.RestrictedPowerSeries

- §1.1: the norm of restricted power series over an ultrametric ring is the Gauss norm
  `‖Σ_ν a_ν X^ν‖ = sup_ν ‖a_ν‖ r^ν`; compared in a Check of 6.2 only.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  `openai/math`, folder `lean/OAI`, commit 25d68c0, Apache-2.0,
  machine-written and not refereed. The sections above name, for each statement, the file and the
  declarations; no manuscript of the collection states this material. Files cited:
  `RingTheory/Frobenius/Perturbation`; `Analysis/Nonarchimedean/{Unramified/Basic,
  Unramified/Extension, Unramified/Trace, ContractiveRadius, GaussCylinder/Basic, GaussCylinder/PBasis,
  GaussCylinder/Reduction, Saturation/Subfield, Saturation/PBasis}`;
  `AlgebraicGeometry/Resolution/Arcs/{MarkedEmbedding, FixedField, DefectField, TraceBounds, Averaging,
  EmbeddingBound, Decimation, FrobeniusTower, Oscillation, RankDescent, NontrivialShift, RigidBasis,
  BasisDescent, RationalPotency}`; `AlgebraicGeometry/Resolution/Approximation/{RankOne, Specialization,
  FiniteMotion}`; `AlgebraicGeometry/Resolution/Simultaneous/{CappedMotion/Abhyankar,
  FormalMotion/Rescaling, CappedMotion/Orthogonality, Extension}`;
  `AlgebraicGeometry/Resolution/Graded/{MarkedAlgebra/Orbit, AffineResolution}`;
  `AlgebraicGeometry/Resolution/Supported`; `RingTheory/LogValuation/Refinement`;
  `RingTheory/ValueField/Scale`.
