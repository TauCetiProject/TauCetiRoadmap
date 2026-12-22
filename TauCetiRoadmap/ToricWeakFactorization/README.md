# Roadmap: weak factorization of regular fans and regular cone complexes

**Summary.** Two regular fans with the same support, in one lattice N, are related by a finite
chain of regular star subdivisions along cones of dimension at least two and their inverses. This
roadmap proves that theorem with the projectivity that geometric applications need, and its form
for regular cone complexes, functorial and equivariant. Fans are finite fans of strongly convex
rational polyhedral cones in `N ⊗ ℝ`; a regular star subdivision of a regular fan along a cone σ
adds the ray through the sum of the primitive generators of σ. Projectivity is relative: a
subdivision is projective over a fan when it is the subdivision of a rational piecewise linear
function convex on every cone of that fan, convex meaning a maximum of linear functions.

The headline theorems are these.

- *Relative factorization.* If Δ₀ is a regular fan and Δ₁ a regular fan that is a projective
  subdivision of Δ₀, there is a chain of regular fans from Δ₁ to Δ₀, each a projective subdivision
  of Δ₀, consecutive ones differing by one regular star subdivision or its inverse.
- *Weak factorization.* Two regular fans Δ, Δ′ with the same support are joined by such a chain,
  and it can be chosen so that its fans up to some index are projective subdivisions of Δ and the
  remaining ones projective subdivisions of Δ′; when Δ and Δ′ are complete and absolutely projective
  (the fans of projective toric varieties), every fan of the chain is absolutely projective.
- *Chains and cobordisms.* Two regular fans are joined by a chain exactly when they are the lower
  and upper boundaries of a simplicial, collapsible, π-nonsingular cobordism of fans in `N × ℤ`, π
  being the projection to N; the chain is read off such a cobordism by collapsing its circuits one
  at a time. Every simplicial cobordism becomes π-nonsingular after finitely many star
  subdivisions at lattice points that keep its π-nonsingular independent cones.
- *Cone complexes.* If D is a generalized cone complex with regular cones and f a piecewise linear
  integral function convex on each cone whose subdivision D_f is regular, then D_f → D factors into
  simultaneous regular star subdivisions and their inverses, all projective over D; the
  factorization can be chosen compatibly with every surjective face map, hence equivariantly under
  any finite group preserving f.

The roadmap builds on ConeComplexesAndSubdivisions, which supplies cone complexes and generalized
cone complexes with their subdivisions, star subdivisions at lattice points and the theory of
projective subdivisions; on Tau Ceti's fans and its star subdivisions of regular fans; on
ScatteringDiagrams for the common refinement of two fans; and on WeilConjectures for a regular
absolutely projective subdivision of a complete fan. Its geometric consumers, weak factorization of
birational maps and toroidal embeddings, translate its chains into blowings up and down.

## How to read the build

Layer 0 sets up chains of regular fans and the bookkeeping of relative projectivity. Layer 1
proves completion of fans, the De Concini–Procesi domination (regular star subdivisions along
two-dimensional cones make every cone of a regular fan lie in a cone of any given fan whose support
contains its support) and the toric Moishezon theorem (a complete regular fan becomes the fan of a
projective toric variety after such steps), through which Layer 3 obtains collapsible cobordisms
from projectivity. Layer 2 introduces cobordisms of fans in one dimension higher, their circuits
and the circuit operations; Layer 3 collapsibility and the passage between collapsible
π-nonsingular cobordisms and chains; Layer 4 π-desingularization. Layer 5 treats cobordisms
projective over a base fan and their level fans, which carry the projectivity of the intermediate
fans. Layer 6 proves the factorization theorems for regular fans, and Layer 7 their forms for
regular generalized cone complexes.

## Conventions

- **Lattices, cones and fans.** A lattice is a finite free ℤ-module N with an additive map
  `i : N →+ V` into a real vector space satisfying `TauCeti.Toric.IsIntegralLattice`; n is its rank.
  Cones are Mathlib's `PointedCone ℝ V`, toric when `TauCeti.Toric.IsToricCone` holds (lattice
  rational and salient), regular when `TauCeti.Toric.IsRegularCone` holds (primitive generators
  extending to a basis of N). Fans are `TauCeti.Toric.Fan` (finite, possibly empty; a nonempty fan
  contains the zero cone), with `TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.IsComplete`,
  `TauCeti.Toric.Fan.IsSubdivision` (same support, every cone in a cone) and
  `TauCeti.Toric.Fan.IsRegular`. The dimension of a cone is the dimension of its real span. The
  sources work in `N ⊗ ℚ`; the carriers here are real and every cone is lattice rational, which
  changes no statement.
- **Regular star subdivisions.** For a regular fan Φ and a nonzero cone σ of Φ, Φ*σ denotes
  `TauCeti.Toric.Fan.starSubdivisionAlong`: the cones not containing σ are kept, and every cone
  containing σ is replaced by its star subdivision at the barycentre `b(σ)`, the sum of the
  primitive generators of the rays of σ. Along a ray it is Φ itself (ConeComplexesAndSubdivisions
  §3.3), so only cones of dimension at least two give steps. Star subdivisions at arbitrary
  lattice points, of fans that need not be regular, are those of ConeComplexesAndSubdivisions §3.3
  for the complex of a fan (§1.4); the inverse of a star subdivision is a star assembling.
- **Convexity and projectivity.** Convex means `ConvexOn` on every cone of the fan or complex
  concerned, so on each such cone a piecewise linear convex function is the maximum of its linear
  pieces there. A fan Φ′
  is a *projective subdivision* of a fan Φ when `TauCeti.Toric.Fan.IsSubdivision Φ′ Φ` holds and Φ′,
  as a subdivision of the complex of Φ, is projective over it (ConeComplexesAndSubdivisions §§1.4,
  2.1, 4.2): there is a rational function on the support, linear on every cone of Φ′, convex on
  every cone of Φ, and additive on two points of a cone of Φ only when they lie in a common cone
  of Φ′. Projectivity is always relative. A complete fan Φ is *absolutely projective* (the fan of a
  projective toric variety) when some rational function linear on its cones is convex on all of V
  and additive on two points only when they lie in a common cone of Φ. In `Suggested.lean` these
  are `IsProjectiveSubdivision` and `IsAbsolutelyProjective`, the latter including completeness;
  a function is rational when its linear pieces take rational values on the lattice. The sign is
  that of ConeComplexesAndSubdivisions, Conventions, which records the sources using the opposite one;
  Abramovich–Matsuki–Rashid, Proposition 4.4, uses this one. Witness, recomputed in 5.2 and 5.3: on
  the quadrant `ℝ²_{≥0}` with `ℤ²`, the star subdivision at `(1,1)` is the subdivision of
  `ψ(a,b) = −min(a,b)`.
- **One dimension higher.** `N⁺ = N × ℤ` with the lattice map `liftLattice i`, the map
  `i.prodMap (Int.castAddHom ℝ)` into `V⁺ = V × ℝ`, an integral lattice by
  `TauCeti.Toric.IsIntegralLattice.prod`; fans of `N⁺` are Tau Ceti fans for `liftLattice i`;
  `v₀ = (0, 1)`; `π : V⁺ → V` is the first projection and the height `t(x, s) = s` the second. Any
  lattice with a primitive vector `v₀` is isomorphic to this one by the choice of a complement of
  `ℤv₀`, and every statement below except the value of a height is invariant under that choice. A
  vertical line is a line `x + ℝv₀`. For a ray ρ of `N⁺` with `π(ρ) ≠ 0`, `v_ρ` is the primitive
  generator of the ray `π(ρ)` of N and `u_ρ` the point of ρ with `π(u_ρ) = v_ρ`; `u_ρ` need not be a
  lattice point, and the rays of a cone of `N⁺` need not map onto a basis of the lattice of their
  image (Abramovich–Matsuki–Rashid, Definition 2.2, the remark in (2.2.2)).
- **Orientation of circuits.** For a simplicial π-strictly convex cone η of `N⁺` (2.1; none of its
  rays is vertical) with `v₀` in its span and rays `ρ_1, …, ρ_m`, the relation of η is the unique
  family of rationals `r_j` with `Σ_j r_j u_{ρ_j} = v₀`; then `Σ_j r_j v_{ρ_j} = 0`. A ray is
  positive, negative or null with the sign of `r_j` (Włodarczyk 2009, Definition 3.4.1, with an
  integral multiple of this relation).
  The lower boundary of η consists of the faces that omit at least one positive ray, so that moving
  down from such a face leaves η. Witness: for `η = ⟨(e₁,0), (e₂,0), ((1,1),1)⟩` over the quadrant,
  `((1,1),1) − (e₁,0) − (e₂,0) = v₀`, the ray `((1,1),1)` is positive, the lower boundary projects
  to the quadrant and the upper one to its star subdivision at `(1,1)`.
- **Base at the bottom.** In the cobordism of a projective subdivision (5.2) the base fan is the
  lower boundary. Abramovich–Karu–Matsuki–Włodarczyk, proof of Theorem 2.7.1, put the base at the
  upper boundary; their statements are read through `t ↦ −t`.
- **Names.** Library declarations are written in code font. The constructions and theorems of
  this roadmap are named in prose, except the definitions and headline theorems of
  `Suggested.lean`, which are named in code font where the layers define or state them. A
  cobordism, written Σ here, is written `Θ` in `Suggested.lean`, where `Σ` is reserved notation.

## Layer 0: Chains of regular fans and projective subdivisions

### 0.1 Elementary steps and chains

Let Φ, Φ′ be regular fans for one lattice. They are related by an *elementary step* when
`Φ′ = Φ*σ` for a cone σ of Φ of dimension at least two, or `Φ = Φ′*σ` for such a cone σ of Φ′ (a
smooth star subdivision and a smooth star assembling, Abramovich–Matsuki–Rashid, Definition 2.1).
In `Suggested.lean`, `IsRegularStarSubdivision Φ′ Φ σ` says that Φ is regular, σ is a cone of Φ
and `Φ′ = Φ*σ`, and `IsElementaryStep` is the step relation, the dimension being that of the real
span. They are *joined by a chain* when they are related by the reflexive transitive closure of this
relation (Mathlib `Relation.ReflTransGen`); a chain is a finite sequence `F_0, …, F_l` with
consecutive terms related by elementary steps, and l is its length. *Needs:* Tau Ceti
`TauCeti.Toric.Fan.starSubdivisionAlong`, `TauCeti.Toric.Fan.IsRegular`; Mathlib
`Relation.ReflTransGen`.

API, proved here:

- The step relation is symmetric, so being joined by a chain is an equivalence relation on regular
  fans.
- An elementary step preserves the support and regularity, and `Φ*σ` is a subdivision of Φ for σ
  nonzero (Tau Ceti `TauCeti.Toric.Fan.support_starSubdivisionAlong`,
  `TauCeti.Toric.Fan.isRegular_starSubdivisionAlong`,
  `TauCeti.Toric.Fan.starSubdivisionAlong_isSubdivision`); so all fans of a chain have the same
  support and are regular.
- `Φ*σ` is the star subdivision of the complex of Φ at the lattice point `b(σ)`, and along a ray it
  is Φ (ConeComplexesAndSubdivisions §3.3, comparison with the library). The empty fan is joined
  only to itself.

**Checks.**

- On the quadrant fan, the star subdivision along the quadrant adds the ray through `(1,1)` and is
  an elementary step. The fan with the rays `e₁`, `(1,2)`, `e₂` subdivides the quadrant but is not
  regular (`⟨e₁, (1,2)⟩` has multiplicity 2), so no elementary step starts or ends at it and a chain
  joins it only to itself: a definition of steps by arbitrary star subdivisions would accept it.
- Along the ray `ℝ_{≥0}e₁` of the quadrant fan the star subdivision is the quadrant fan itself;
  the dimension bound keeps such identity steps out of the count of lengths.

### 0.2 Projective subdivisions of fans

A projective subdivision of a fan is as in Conventions. Prove the bookkeeping the factorization
theorems use, by transporting ConeComplexesAndSubdivisions §4.3 through the passage between fans
and subdivisions of the complex of a fan (§2.1, last statement):

- a fan is a projective subdivision of itself; a projective subdivision of a projective
  subdivision of Φ is a projective subdivision of Φ (composition);
- the star subdivision of a fan at a nonzero lattice point of its support (§3.3) is a projective
  subdivision of it; in
  particular every fan of a chain obtained from Φ by regular star subdivisions alone is a projective
  subdivision of Φ;
- if Φ′ is a projective subdivision of an absolutely projective complete fan Φ, then Φ′ is
  absolutely projective (§4.3, transfer of absolute projectivity).

*Needs:* 0.1; ConeComplexesAndSubdivisions §§1.4, 2.1, 3.3, 4.2, 4.3; Tau Ceti
`TauCeti.Toric.Fan.IsSubdivision.refl`, `TauCeti.Toric.Fan.IsSubdivision.trans`.

**Checks.**

- The function `ψ(a,b) = −min(a,b)` witnesses that the star subdivision of the quadrant at `(1,1)`
  is a projective subdivision; the zero function does not, since `0 = ψ(e₁ + e₂)` would equal
  `ψ(e₁) + ψ(e₂)` with `e₁`, `e₂` in no common cone. A definition without the additivity clause
  makes every subdivision projective.

### 0.3 Cancellation

Prove: let D be a generalized cone complex, D′ a subdivision of D and D″ a subdivision of D′
(ConeComplexesAndSubdivisions §6.2), read as a subdivision of D through the composition of
subdivisions (stated in §2.1 for cone complexes, whose subdivisions these are, and presupposed for
generalized cone complexes by the composite statements of §6.2). If D″ is projective
over D, then D″ is projective over D′. Cone complexes are the case of §6.1, last statement, and
fans the case of the complex of a fan (§1.4): for fans `Z ⊑ Ψ ⊑ Φ` with Z a projective subdivision
of Φ, Z is a projective subdivision of Ψ. The argument is this roadmap's own; the proof of
Abramovich–Temkin, Lemma 3.4.2, uses the statement without comment. Route: the function ψ that
witnesses projectivity over D is compatible with the arrows of D, linear on the cones of D″ and
convex on every cone of D′, each lying in a cone of D. If `ψ(x + y) = ψ(x) + ψ(y)` for x, y in a cone
C of D′, then x and y lie in a common cone E of D″, by the additivity clause in the cone of D that
contains C. The cone E lies in a cone C′ of D′, and `C ∩ C′` is a face of C′, so `E ∩ C = E ∩ (C ∩ C′)`
is a face of E: it is a cone of D″ inside C containing x and y. *Needs:*
ConeComplexesAndSubdivisions §§1.4, 2.1, 4.1, 4.2, 6.1, 6.2.

### 0.4 Common regular projective refinements

Prove: two fans Δ, Δ′ with the same support have a common subdivision Z that is regular and a
projective subdivision of both. The argument is this roadmap's own, assembled from the cited
suppliers. Route: the common refinement W of Δ and Δ′, whose cones are the intersections `σ ∩ σ′`
(ScatteringDiagrams §1.1, its common refinement *commonRefinement* with the conversions *toFan* and
*ofFan*; for equal supports it is a common subdivision); the relative Chow lemma gives `W₁ ⊑ W`
projective over Δ, and then `W₂ ⊑ W₁` projective over Δ′ (ConeComplexesAndSubdivisions §4.4); W₂
is projective over W₁ by 0.3 (both `W₂ ⊑ W₁ ⊑ Δ′`), hence over Δ by composition (0.2); a regular
fan Z that is a projective subdivision of W₂ (ConeComplexesAndSubdivisions §8.3) is then a
projective subdivision of Δ and of Δ′ (0.2). ConeComplexesAndSubdivisions §2.2 refines two
subdivisions of one complex, which Δ and Δ′ need not be, so it is not used here. *Needs:* 0.2,
0.3; ScatteringDiagrams §1.1; ConeComplexesAndSubdivisions §§4.4, 8.3.

**Checks.**

- For the quadrant subdivided at `(1,1)` and the quadrant subdivided at `(1,2)`, W has the rays `e₁`,
  `(1,1)`, `(1,2)`, `e₂` and is already regular (determinants `1`, `1`, `1`); it is a projective
  subdivision of both, so `Z = W`.

### Examples

Chains on the quadrant fan; projective subdivisions of the fan of the projective plane by star
subdivisions; the common refinement of two subdivisions of a cone.

### Dependencies

Tau Ceti's fans, subdivisions and star subdivisions of regular fans; ConeComplexesAndSubdivisions
Layers 1–4 and 8; ScatteringDiagrams §1.1.

## Layer 1: Completion and domination

### 1.1 Completion of fans

Prove that every fan is a subfan of a complete fan for the same lattice, simplicial when the
given fan is simplicial (Rohrer, Theorem (5.3) and Corollary (5.4), for rational fans; first
obtained through Sumihiro's equivariant completion, the form used in the proof of
Abramovich–Matsuki–Rashid, Theorem 2.3). *Needs:* Tau Ceti `TauCeti.Toric.Fan`,
`TauCeti.Toric.Fan.subfan`, `TauCeti.Toric.Fan.IsComplete`.

**Checks.**

- The fan of faces of the quadrant is a subfan of the complete fan of `ℙ¹ × ℙ¹` (rays `±e₁`, `±e₂`).
  The fan whose maximal cones are the quadrant and `⟨−e₁, −e₂⟩` is completed by adding the cones
  `⟨e₂, −e₁⟩` and `⟨−e₂, e₁⟩`; a completion has to add cones, never remove them, since the given
  fan stays a subfan.

### 1.2 Separating a hyperplane by subdivisions of two-dimensional cones

Let Φ be a regular fan, complete or not, and ℓ a primitive linear form on N. A cone *straddles*
`ker ℓ` when ℓ takes both strict signs on it; a two-dimensional cone of Φ spanned by rays with
`ℓ(u) > 0 > ℓ(v)` is *cut*. Prove that a finite chain of regular star subdivisions along
two-dimensional cones, starting from Φ, ends in a fan no cone of which straddles `ker ℓ`. Route: a
simplicial cone straddles `ker ℓ` exactly when it has a cut two-dimensional face. Let m be the
largest `|ℓ|` at a primitive generator of a ray lying in a cut cone and R the set of such rays where
it is attained; take a in R with `ℓ(a) = m` (else replace ℓ by −ℓ) and a cut cone `⟨a, b⟩`,
`ℓ(b) = −q`, `1 ≤ q ≤ m`. In `Φ*⟨a, b⟩` the new ray `a + b` has `ℓ(a + b) = m − q ∈ [0, m)`; the new
two-dimensional cones are `⟨a, a + b⟩` (not cut), `⟨b, a + b⟩` (cut only if `q < m`) and
`⟨c, a + b⟩` for the rays c with `⟨a, b, c⟩` a cone (cut only if `ℓ(c) < 0`, when `⟨a, c⟩` was
already cut). So an old ray lies in a cut cone afterwards only if it did before, the new ray has
`|ℓ| < m`, and the number of cut cones through a drops by one. Repeat the step with the same a,
along a cut cone through a, until no cut cone contains a. Meanwhile the number of cut cones through
the other rays of R may increase, but R gains no ray; so after finitely many steps a has left R
and R has lost an element. Hence the pair `(m, |R|)` decreases lexicographically each time a ray of
R is cleared (m is recomputed when R becomes empty, and can only drop), and the process stops with
no cut cone. Choosing a fresh ray of R at each step does not give this measure: for the orthant
fan of `ℤ³` and `ℓ = (2, −1, −2)`, the step along `⟨e₁, e₂⟩` adds `(1,1,0)` with `ℓ = 1` and raises
the number of cut cones through `e₃` from one to two. This route is the roadmap's own: Bonavero
states the result it serves (1.3) without proof. *Needs:* 0.1; Tau Ceti
`TauCeti.Toric.Fan.starSubdivisionAlong`, `TauCeti.Toric.IsRegularCone`; Mathlib
`PointedCone.IsSimplicial`.

**Checks.**

- For the fan of `ℙ²` (rays `e₁`, `e₂`, `(−1,−1)`) and `ℓ = e₂*`, the only cut cone is
  `⟨e₂, (−1,−1)⟩`; its star subdivision adds `(−1,0)`, with `ℓ = 0`, and nothing is cut afterwards:
  one step.
- For `ℓ = e₂*` and the fan of faces of the regular cone `⟨(1,2), (0,−1)⟩` (determinant −1), the cone
  is cut with values 2 and −1, so `m = 2`. Its step adds `(1,1)` (`ℓ = 1`) and leaves the cut cone
  `⟨(0,−1), (1,1)⟩`, so m drops to 1; that step adds `(1,0)` (`ℓ = 0`) and nothing is cut: two steps,
  and the new rays have `|ℓ| < m` each time, as the route requires. In a larger fan containing this
  cone, m is at least 2.

### 1.3 Domination

Prove (the De Concini–Procesi lemma in its fan form, Bonavero, Théorème 3.4, stated there for
complete regular fans without proof; De Concini–Procesi, the lemma eliminating the indeterminacy of
an equivariant birational map of smooth complete toric varieties by blowing up orbit closures of
codimension two): if Φ is a regular fan and Ψ a fan whose support contains that of Φ, a finite chain
of regular star subdivisions along two-dimensional cones, starting from Φ, ends in a fan each of
whose cones lies in a cone of Ψ. In particular, for complete regular fans Φ and Φ′ such a chain from
Φ ends in a fan each of whose cones lies in a cone of Φ′. In `Suggested.lean` this is
`exists_regularStarSubdivisions_forall_le`, the chain being a sequence of fans each the regular star
subdivision of the previous one along a cone with two-dimensional real span. Route: complete Ψ to Ψ̄
(1.1). A cone C that straddles none of the hyperplanes `H_1, …, H_k` spanned by the facets of the
n-dimensional cones of Ψ̄ lies in a cone of Ψ̄: take y in the relative interior of C off every `H_j`
not containing the span L of C, and σ′ an n-dimensional cone containing y; if some z of the relative
interior of C were outside σ′, the last point of `[y, z]` in σ′ would lie on a facet F with `ℓ_F`
negative just beyond it, so `ℓ_F` is not constant on `[y, z]`, `L ⊄ H_F`, `ℓ_F(y) > 0`, and C
straddles `H_F`. Apply 1.2 to `ℓ_1, …, ℓ_k` in turn; star subdivisions replace cones by cones inside
them, so a hyperplane once separated stays separated. A cone C of the last fan lies in a cone σ̄ of
Ψ̄ and in `|Ψ|`; the trace of `|Ψ|` on σ̄ is a union of faces of σ̄ that are cones of Ψ, the
smallest face of σ̄ containing a relative-interior point of C is one of them, and it contains C.
Regularity of Ψ̄ and completeness of Φ are not used. *Needs:* 0.1, 1.1, 1.2.

**Checks.**

- Φ the fan of `ℙ²`, Φ′ the fan of `ℙ¹ × ℙ¹`: the steps along `⟨e₂, (−1,−1)⟩` (new ray `(−1,0)`) and
  then along `⟨(−1,−1), e₁⟩` (new ray `(0,−1)`) give the maximal cones `⟨e₁,e₂⟩`, `⟨e₂,−e₁⟩`,
  `⟨−e₁,(−1,−1)⟩`, `⟨(−1,−1),−e₂⟩`, `⟨−e₂,e₁⟩`, each in a quadrant. One step never suffices: every
  single step leaves one of `⟨e₂,(−1,−1)⟩`, `⟨(−1,−1),e₁⟩` meeting the interiors of two quadrants.
- In rank one the complete regular fans are `{ℝ_{≤0}, {0}, ℝ_{≥0}}` only and the chain has length
  zero; in rank zero the fan `{0}` dominates itself.

### 1.4 The toric Moishezon theorem

Prove: every complete regular fan Φ becomes absolutely projective after a finite chain of regular
star subdivisions along two-dimensional cones (Bonavero, Théorème 3.5); and every fan Σ of `N⁺`
becomes, after finitely many star subdivisions at lattice points, a subfan of an absolutely
projective complete fan (Abramovich–Matsuki–Rashid, Theorem 4.5). The first statement is
`exists_regularStarSubdivisions_isAbsolutelyProjective` in `Suggested.lean`. Route for the first:
let Φ′ be a regular subdivision of Φ that is absolutely projective in the function form of
Conventions (WeilConjectures §6.3) and apply 1.3 to Φ and Φ′; the last fan Φ_k refines Φ′, is a
projective subdivision of Φ (0.2), hence of Φ′ (0.3), hence absolutely projective (0.2). For the
second: complete Σ (1.1), make it regular by star subdivisions keeping its regular cones
(ConeComplexesAndSubdivisions §8.3, the steps being star
subdivisions at lattice points by §8.2), apply the first statement, and restrict: the cones of the
star subdivision of a fan at a nonzero point x that lie in the support of a subfan form the star
subdivision of the subfan at x when x lies in that support, and the subfan itself otherwise (a
relative-interior point of such a cone lies in a cone G of the subfan, and the smallest face of
the ambient cone containing the cone is a face of G). *Needs:* 0.2, 0.3, 1.1, 1.3; WeilConjectures
§6.3; ConeComplexesAndSubdivisions §§3.3, 8.2, 8.3.

**Checks.**

- An absolutely projective complete regular fan, such as the fan of `ℙ²`, needs the chain of length
  zero. The complete regular non-projective fan of WeilConjectures §6.4 is a projective subdivision
  of itself (relative projectivity is reflexive) but not absolutely projective, so the theorem has
  content there, and relative projectivity over Φ alone does not give its conclusion.

### Examples

The fans of `ℙ²` and `ℙ¹ × ℙ¹`; completions of a single cone; complete regular fans that are not
absolutely projective (WeilConjectures §6.4).

### Dependencies

Layer 0; Tau Ceti's fans and regular star subdivisions; WeilConjectures §6.3;
ConeComplexesAndSubdivisions §§3.3, 8.2, 8.3.

## Layer 2: Cobordisms of fans

### 2.1 Cones in one dimension higher

In `N⁺` (Conventions), define: a cone τ is *π-strictly convex* when x, y in τ with `π(x) = −π(y)`
force `x = y = 0` (Abramovich–Matsuki–Rashid, (2.2.1); this excludes the vertical rays, which
Włodarczyk 2009, Definition 3.1.1, admits); *π-independent* when π is injective on its span
(equivalently `v₀` is not in its span), *π-dependent* otherwise; a *circuit* when it is dependent
and all its proper faces are independent (Abramovich–Matsuki–Rashid, Definition 3.1; Włodarczyk
2009, Definition 3.1.2). An independent cone γ is *π-nonsingular* when `π(γ)` is a regular cone of N
(so γ is simplicial), and the *π-multiplicity* of an independent simplicial cone is the
multiplicity of `π(γ)` in its own lattice (ConeComplexesAndSubdivisions §3.1); a cone or a fan is
π-nonsingular when all its independent faces are (Abramovich–Matsuki–Rashid, Definitions 3.1 and
5.2; Włodarczyk 2009, Definition 3.6.1). In `Suggested.lean` these are `IsPiStrictlyConvex`,
`IsPiIndependent`, `IsCircuit` and, for a fan of `N⁺` (a Tau Ceti fan for `liftLattice i`),
`IsPiNonsingular`; the projection of a cone is its image under `LinearMap.fst`. *Needs:* Tau Ceti
`TauCeti.Toric.IsIntegralLattice.prod`, `TauCeti.Toric.IsToricCone`, `TauCeti.Toric.IsRegularCone`;
ConeComplexesAndSubdivisions §3.1; Mathlib `PointedCone`, `PointedCone.map`, `LinearMap.fst`.

API, proved here:

- A π-strictly convex cone contains neither `v₀` nor `−v₀`, and its image `π(τ)` is a toric cone of N.
- π maps an independent cone isomorphically onto `π(τ)`, and faces to faces; an independent
  simplicial cone is π-nonsingular exactly when its π-multiplicity is 1.
- A simplicial dependent cone contains exactly one circuit (Włodarczyk 2009, Lemma 3.1.3).

**Checks.**

- The vertical ray `ℝ_{≥0}v₀` is not π-strictly convex (take `x = y = v₀`); the cone
  `⟨(1,0), (1,1)⟩` of `ℤ²` (rank one N) is a π-strictly convex circuit, and `⟨(1,0), (−1,1)⟩` is
  π-dependent but not π-strictly convex (`(1,0)` and `(−1,1)` project to opposite points).

### 2.2 Boundaries and cobordisms

For a fan Σ of π-strictly convex cones of `N⁺`, the *lower boundary* `∂₋Σ` is the set of cones τ of Σ
such that for every p in τ and every sufficiently small `ε > 0`, `p − εv₀` is not in `|Σ|`; the
*upper boundary* `∂₊Σ` likewise with `p + εv₀` (Abramovich–Matsuki–Rashid, Definition 2.2, which tests
every point; Włodarczyk 2009, Definition 3.3.1, tests one relative-interior point). Let Δ₋, Δ₊ be fans
of N. Σ is a *cobordism between Δ₋ and Δ₊* when its cones are π-strictly convex, π maps the cones of
`∂₋Σ` bijectively onto those of Δ₋, each by a linear isomorphism, and likewise `∂₊Σ` onto Δ₊, and
`|Σ|` consists of the points `(x, s)` with x in `|Δ₋|` lying between a point of `|∂₋Σ|` and a point of
`|∂₊Σ|` over x (Abramovich–Matsuki–Rashid, Definition 2.2, conditions (2.2.1)–(2.2.3)); the definition
forces `|Δ₋| = |Δ₊|`. In `Suggested.lean` the boundaries are `lowerBoundary` and `upperBoundary`,
defined for any set of cones with `supportOf` its union (so that they apply to closed stars as
well as to fans), and the cobordism condition is `IsCobordism`, with Δ₋ the second argument.
*Needs:* 2.1; Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.subfan`.

API, proved here:

- `∂₋Σ` and `∂₊Σ` are subfans of independent cones; for a cobordism, π is injective on their
  supports, so the lowest and the highest point of `|Σ|` over a point of `|Δ₋|` are unique.
- For p in the relative interior of a cone γ, whether `p − εv₀` lies in `|Σ|` for small ε depends
  only on γ, namely on whether some cone ζ containing γ has `−v₀` in `ζ + span(γ)`; so the lowest
  points of `|Σ|` form a union of relative interiors of cones.
- The empty fan is a cobordism between empty fans; the image of a cobordism Σ between Δ₋ and Δ₊
  under `t ↦ −t` is a cobordism between Δ₊ and Δ₋, the images of `∂₊Σ` and `∂₋Σ` being its lower and
  upper boundaries; a cobordism with no dependent cone has `∂₋Σ = ∂₊Σ = Σ`.
- A π-independent cone of a cobordism that is a face of no dependent cone lies in both boundaries:
  for a maximal such τ and p in its relative interior, `p ∓ εv₀` in a cone γ would force `γ ⊇ τ`,
  hence `γ = τ`, hence `v₀` in the span of τ. So the relative interior of τ consists of lowest and
  of highest points of `|Σ|`, which by the support condition lie in `|∂₋Σ|` and in `|∂₊Σ|`; hence τ
  is a face of a cone of each boundary, and both boundaries are closed under faces.

**Checks.**

- Over the quadrant, the single cone `⟨(e₁,0), (e₂,0), ((1,1),1)⟩` with its faces is a cobordism
  between the quadrant fan (lower) and its star subdivision at `(1,1)` (upper).
- Two stacked rays `⟨(1,0)⟩` and `⟨(1,2)⟩` of `ℤ²` with the zero cone form a fan whose lower
  boundary has two rays over `ℝ_{≥0}`: π is not a bijection of cones onto a fan, and the vertical
  line over 1 meets `|Σ|` in two points, so this is not a cobordism.

### 2.3 Circuit structure of a simplicial dependent cone

Let η be a simplicial dependent cone with rays `ρ_1, …, ρ_m` and relation `Σ r_j u_{ρ_j} = v₀`
(Conventions). Prove (Włodarczyk 2009, Definition 3.4.1, Lemma 3.4.2, Corollary 3.4.4 and the third
item of Lemma 3.4.5; Abramovich–Matsuki–Rashid, Theorem 3.2, (3.2.2)):

- both signs occur among the `r_j`, by π-strict convexity; the circuit of η is spanned by the rays
  with `r_j ≠ 0`; write `η₊` and `η₋` for the faces spanned by the positive and by the negative rays;
- the cones of `∂₋η` (for the fan of faces of η) are the faces omitting a positive ray, those of `∂₊η`
  the faces omitting a negative ray; `η₋` is in `∂₋η` and `η₊` in `∂₊η`;
- `π(∂₋η)` and `π(∂₊η)` are fans subdividing `π(η)`, and the fan of faces of η is a cobordism between
  them.

*Needs:* 2.1, 2.2.

**Checks.**

- For `η = ⟨(e₁,0), (e₂,0), ((1,2),1)⟩` over the quadrant of `ℤ²`: `((1,2),1) − (e₁,0) − 2(e₂,0) = v₀`,
  so `r = (−1, −2, 1)`, `∂₋η` projects to the quadrant and `∂₊η` to the cones `⟨e₂, (1,2)⟩` and
  `⟨e₁, (1,2)⟩`, the second of multiplicity 2.

### 2.4 Circuit operations

Let δ be a circuit with relation `Σ r_j u_{ρ_j} = v₀`, and
`w_δ = Σ_{r_j > 0} r_j v_{ρ_j} = Σ_{r_j < 0} (−r_j) v_{ρ_j}`. Prove (Włodarczyk 2009, Lemma 3.6.2 and
Corollary 3.6.3): the ray through
`w_δ` is `π(δ₊) ∩ π(δ₋)`, and the star subdivisions of `π(∂₋δ)` and of `π(∂₊δ)` at `w_δ` coincide and
are the coarsest common subdivision of the two. If δ is π-nonsingular, prove (Abramovich–Matsuki–Rashid,
Theorem 3.2; Włodarczyk 2009, Lemma 3.6.2, last sentence; Włodarczyk 2003, Lemmas 10.4.5 and
10.4.6): all `|r_j|` are equal; `π(δ₊)` and `π(δ₋)` are regular and `w_δ / |r_j|` is the barycentre of
both; and for every simplicial π-nonsingular cobordism Σ containing δ, with `St(δ)` the closed star
of δ (ConeComplexesAndSubdivisions §1.1, for the complex of Σ), the regular fans `π(∂₋St(δ))` and
`π(∂₊St(δ))` satisfy

    π(∂₋St(δ)) * π(δ₋) = π(∂₊St(δ)) * π(δ₊)

(regular star subdivisions, `TauCeti.Toric.Fan.starSubdivisionAlong`). So the passage from the lower
to the upper boundary of the closed star is at most two elementary steps (0.1): none when δ has one ray of
each sign, one star subdivision when δ has one positive ray, one assembling when it has one negative
ray. Route: π-nonsingularity makes the `v_{ρ_j}` with one index omitted a basis of the lattice of
`π(δ)`, so each coefficient divides the others (Abramovich–Matsuki–Rashid, proof of (3.2.1)); the
closed star is the join of δ with its link, and the identity for δ propagates to every cone
containing it. *Needs:* 0.1, 2.1–2.3; ConeComplexesAndSubdivisions §§1.1, 3.3; Tau Ceti
`TauCeti.Toric.Fan.starSubdivisionAlong`, `TauCeti.Toric.Fan.starSubdivisionAlongRay`.

**Checks.**

- The circuit of 2.3 is not π-nonsingular: `r = (−1, −2, 1)` has unequal absolute values, `w_δ = (1,2)`,
  and the upper boundary has a cone of multiplicity 2; the general operation applies, the regular one
  does not.
- In `ℤ³` with `v₁ = (1,0,0)`, `v₂ = (0,1,0)`, `v₃ = (0,0,1)`, `v₄ = (1,1,−1)`, the cone
  `δ = ⟨(v₁,0), (v₂,0), (v₃,1), (v₄,1)⟩` has `(v₃,1) + (v₄,1) − (v₁,0) − (v₂,0) = 2v₀`, so
  `r = (−½, −½, ½, ½)`; the projected facets have determinants `1, −1, −1, 1`, so δ is π-nonsingular,
  although its four rays span a sublattice of index two of `ℤ⁴`. `π(∂₋δ)` has the maximal cones
  `⟨v₁,v₂,v₃⟩`, `⟨v₁,v₂,v₄⟩`, `π(∂₊δ)` has `⟨v₁,v₃,v₄⟩`, `⟨v₂,v₃,v₄⟩`, and the passage is the step along
  `⟨v₁, v₂⟩` followed by the assembling along `⟨v₃, v₄⟩`, both at `v₁ + v₂ = v₃ + v₄ = (1,1,0)`.
- The circuit `⟨(1,0), (1,1)⟩` of `ℤ²` has one ray of each sign; both boundaries project to `ℝ_{≥0}`
  and the operation is the identity.

### 2.5 Composition

Prove: if Σ₁ is a cobordism between Δ₀ and Δ₁, Σ₂ one between Δ₁ and Δ₂, `Σ₁ ∪ Σ₂` is a fan and
`Σ₁ ∩ Σ₂ = ∂₊Σ₁ = ∂₋Σ₂`, then `Σ₁ ∪ Σ₂` is a cobordism between Δ₀ and Δ₂, simplicial when both are,
whose circuits are those of Σ₁ and of Σ₂ (Abramovich–Matsuki–Rashid, Proposition-Definition 4.6,
in the case of a full common boundary, where its condition (4.6.3) holds, as the remark after its
proof says). *Needs:* 2.2.

### Examples

The cone over a regular cone with one extra ray above it (a single subdivision or assembling); the
ℤ³ circuit realising the flop of two regular cones; cobordisms over the fan of `ℙ²`.

### Dependencies

0.1 (the elementary steps that 2.4 reads off a circuit); ConeComplexesAndSubdivisions §§1.1, 3.1,
3.3; Tau Ceti's fans, product lattices and regular star subdivisions.

## Layer 3: Collapsibility

### 3.1 The circuit graph

For a simplicial cobordism Σ define the *circuit graph*: its vertices are the circuits, with an edge
`δ → δ′` when some point p lies in `∂₊St(δ) ∩ ∂₋St(δ′)` with `p − εv₀` in `|St(δ)|` and `p + εv₀` in
`|St(δ′)|` for small `ε > 0`; Σ is *collapsible* when the graph has no directed cycle
(Abramovich–Matsuki–Rashid, Definition 4.2). Here `St(δ)` is the closed star of δ, the cones of Σ
lying in a cone of Σ that contains δ (ConeComplexesAndSubdivisions §1.1, for the complex of Σ),
and its boundaries are those of 2.2 for this set of cones. In `Suggested.lean` these are
`closedStar`, the edge relation `CircuitEdge` (which includes that both ends are circuits of Σ)
and `IsCollapsible`, the absence of a directed cycle being irreflexivity of the transitive
closure (Mathlib `Relation.TransGen`). *Needs:* 2.2, 2.3; ConeComplexesAndSubdivisions §1.1.

API, proved here:

- Every dependent cone of the closed star of δ contains δ, and every cone of Σ lies in `∂₋Σ` or in the
  closed star of a circuit; a cobordism without circuits is collapsible and its two boundary fans
  coincide.

**Checks.**

- Over the fan of `ℙ²` (rays `v₁ = (1,0)`, `v₂ = (0,1)`, `v₃ = (−1,−1)`), the six cones
  `⟨(v₁,0),(v₁,1),(v₂,0)⟩`, `⟨(v₂,0),(v₂,1),(v₃,0)⟩`, `⟨(v₃,0),(v₃,1),(v₁,0)⟩`,
  `⟨(v₁,1),(v₂,0),(v₂,1)⟩`, `⟨(v₂,1),(v₃,0),(v₃,1)⟩`, `⟨(v₃,1),(v₁,0),(v₁,1)⟩` form a simplicial
  π-nonsingular cobordism from the fan to itself (over `⟨v₁,v₂⟩` they are `{0 ≤ t ≤ a}` and
  `{a ≤ t ≤ a + b}` in coordinates `x = a v₁ + b v₂`) whose circuits `⟨(vᵢ,0),(vᵢ,1)⟩` form the directed
  triangle `1 → 2 → 3 → 1` (crossing `t = a` from below to above passes from the star of the first
  circuit to that of the second): π-nonsingular does not imply collapsible (Matsuki, correction, item 3).

### 3.2 Collapsing a source circuit

Let Σ be a simplicial cobordism between Δ₋ and Δ₊ and δ a circuit with no incoming edge. Prove: the
union Σ° of the closed stars of the other circuits and of `∂₊Σ` is a subfan and a simplicial
cobordism between a fan Δ₋° and Δ₊, its circuits are those of Σ other than δ with the edges of Σ
among them, and Δ₋° is Δ₋ with `π(∂₋St(δ))` replaced by `π(∂₊St(δ))`. Moreover `St(δ) ∪ ∂₋Σ` is a
simplicial cobordism between Δ₋ and Δ₋° whose only circuit is δ, its intersection with Σ° is its
upper boundary, which is `∂₋Σ°`, and Σ is their composite (2.5). If Σ is π-nonsingular, Δ₋ and
Δ₋° are regular, `π(δ₋)` is a cone of Δ₋ and `π(δ₊)` one of Δ₋°, every cone of Δ₋ containing `π(δ₋)` is a
cone of `π(∂₋St(δ))`, and `Δ₋ * π(δ₋) = Δ₋° * π(δ₊)`. (Abramovich–Matsuki–Rashid, proof of
Proposition 6.1, which removes the circuits in an order compatible with the circuit graph.) Route:
on every vertical line the pieces of `|Σ|` in the closed star of δ form one segment, at the bottom of
`|Σ|` over that line because δ has no incoming edge; every cone of Σ outside `St(δ) ∪ ∂₋Σ` lies in
Σ° (3.1), so over each point `|St(δ) ∪ ∂₋Σ|` is the bottom part of `|Σ|`, `|Σ°|` the rest, and the two
meet in the lowest points of `|Σ°|`; the cones of `∂₋St(δ)` through `δ₋` cover a
neighbourhood of the relative interior of `δ₋` in `|∂₋Σ|`, since the vertical line through a point of
the relative interior of `δ₋` enters the relative interior of δ; then 2.4. *Needs:* 2.2–2.5, 3.1.

**Checks.**

- For the one-circuit cobordism of 2.2, `Σ° = ∂₊Σ`, and `Δ₋°` is the star subdivision of the quadrant
  at `(1,1)`; here `δ₊` is a ray and the identity of 2.4 reads `Δ₋ * (quadrant) = Δ₋°`.
- Over the two quadrants `Q₁ = ⟨e₁,e₂⟩`, `Q₂ = ⟨e₂,−e₁⟩`, the cones
  `δ₁ = ⟨(e₁,0), (e₂,0), ((1,1),1)⟩` and `δ₂ = ⟨(e₂,0), (−e₁,0), ((−1,1),1)⟩` with their faces form a
  cobordism between the fan of the two quadrants and the fan obtained from it by the star
  subdivisions at `(1,1)` and at `(−1,1)`; its circuits are `δ₁`, `δ₂`, with no edge. For `δ = δ₁`,
  `Σ° = St(δ₂) ∪ ∂₊Σ` and `∂₋Σ°` consists of the two upper cones over `Q₁` and `Q₂ × {0}`. The
  closed star `St(δ₁)` meets Σ° only in its upper boundary, which lies over `Q₁`, so it does not
  compose with Σ° by 2.5; `St(δ₁) ∪ ∂₋Σ` adds `Q₂ × {0}`, and its upper boundary is `∂₋Σ°`.

### 3.3 Star subdivisions and composition preserve collapsibility

Prove: a simplicial cobordism obtained from a collapsible one by a star subdivision at a lattice point
is collapsible (Abramovich–Matsuki–Rashid, Lemma 4.8); the composite of two simplicial collapsible
cobordisms (2.5) is collapsible (Abramovich–Matsuki–Rashid, Proposition-Definition 4.6). Route for
the composite: its circuits, with their closed stars, are those of the two pieces, and an edge
between circuits of different pieces goes from the lower piece to the upper one, since over each
point the lower piece fills the part of the segment below the common boundary. Route for the star
subdivision Σ*v at a lattice point v, first when Σ has a single circuit δ: every dependent cone of Σ
contains δ (2.1), and two of them that meet over a point x have over x the fibre of their common
face (points over x differ by a multiple of `v₀`, a combination of the rays of δ), so the vertical
segment of `|Σ|` over x lies in one cone of Σ. A function k witnessing that Σ*v is a projective
subdivision of Σ (0.2) is convex on that cone, with the additivity clause; its slope along `v₀` is
the same on all cones containing a given circuit of Σ*v, and at the point p of an edge `δ₁ → δ₂` of
Σ*v the points `p ∓ εv₀` lie in no common cone of Σ*v, so the slope at `δ₂` exceeds that at `δ₁`, and
Σ*v has no directed cycle. In general, number the circuits `δ_1, …, δ_m` so that every edge raises
the index, and let `Σ_{≥j}` be the cobordism left by collapsing `δ_1, …, δ_{j−1}` (3.2, with
`Σ_{≥1} = Σ` and `Σ_{≥m+1} = ∂₊Σ`); by 3.2, Σ is the composite of the one-circuit cobordisms
`St(δ_j) ∪ ∂₋Σ_{≥j}` and of `∂₊Σ`. A cone of Σ whose relative interior meets the support of one of
these subfans belongs to it, so the cones of Σ*v in that support form its star subdivision at v (the
subfan itself when v lies outside), a cobordism with the same support; hence Σ*v is the composite of
these subdivided pieces, collapsible by the two cases above. The proof of Abramovich–Matsuki–Rashid,
Lemma 4.8, composes the closed stars of the circuits themselves, which need not meet along full
boundaries (3.2, second check). *Needs:* 0.2, 2.1, 2.2, 2.5, 3.1, 3.2; ConeComplexesAndSubdivisions
§3.3.

### 3.4 The cobordism of a sequence of moves

Prove: if a simplicial fan Δ̃ is obtained from a simplicial fan Δ by finitely many star subdivisions
at lattice points and star assemblings, through simplicial fans, and s is a fan of `N⁺` that π maps
isomorphically, cone by cone, onto Δ, there is a simplicial collapsible cobordism between Δ and
Δ̃ with lower boundary s, and one between Δ̃ and Δ with upper boundary s; when the moves are
elementary steps between regular fans, these cobordisms are π-nonsingular (Abramovich–Matsuki–Rashid,
Proposition 4.7, and the proof of Proposition 6.1). Route: one move at a time, then composition
(2.5). A star subdivision at the primitive vector `v_ρ` of a ray ρ is the coning of the lifted closed
star of the cone containing ρ in its relative interior from a point `(v_ρ, y_ρ)` high above. The
assembling of the star subdivision at ρ, with ρ in the relative interior of `τ = ⟨ρ_1, …, ρ_k⟩`, is
made of k such conings, at the rays `ρ_1, …, ρ_k` in increasing heights (each leaves the projected
upper boundary unchanged), followed by the closing cones: the cones spanned by the top lifts of
`ρ_1, …, ρ_k`, of ρ and of the rays of a cone of the link of τ in Δ̃, and the cones spanned by the
top lifts of `ρ_1, …, ρ_k` and of the rays of such a link cone, with their faces. The closing cones
over a link cone are needed whenever τ lies in a larger cone of Δ̃; the proof of
Abramovich–Matsuki–Rashid, Proposition 4.7, writes only the two closing cones over τ itself.
*Needs:* 2.2, 2.4, 2.5, 3.1, 3.3.

**Checks.**

- For the single step from the quadrant fan to its star subdivision at `(1,1)` with s the quadrant
  at height 0, the cobordism is the cone `⟨(e₁,0), (e₂,0), ((1,1),y)⟩` for any rational `y > 0` (an
  irrational y gives a cone that is not lattice rational), with its faces; it is π-nonsingular and
  has one circuit.

### 3.5 Projective cobordisms are collapsible

Prove: a simplicial cobordism Σ contained in an absolutely projective complete fan of `N⁺` is
collapsible; more precisely, if h is a function convex on `V⁺`, linear on the cones of that fan and
strictly convex for it, and `c(δ)` is the value at `v₀` of the linear function of h on the span of the
circuit δ, then `c(δ) < c(δ′)` along every edge `δ → δ′` (Abramovich–Matsuki–Rashid, Proposition 4.4
and its proof). *Needs:* 2.2, 3.1.

### 3.6 Existence of collapsible cobordisms

Prove: two simplicial fans with the same support S are the lower and upper boundaries of a
simplicial collapsible cobordism, empty when the fans are empty (Abramovich–Matsuki–Rashid, Theorems
2.3 and 4.3). Route: complete the two fans to simplicial complete fans Δ̄ and Δ̄′ (1.1), place Δ̄ at
height −1 and Δ̄′ at height +1, join common rays by vertical segments, complete (1.1), cut out the
region between the two levels and make it simplicial by barycentric star subdivisions of the
non-simplicial cones in decreasing order (Theorem 2.3). The cones of the completion lying in the
region cover it: a cone with a point p strictly between the levels and a point q outside the region
meets a level at a point r of the open segment from p to q, r lies in a cone γ of that level, and
the intersection of the cone with γ, a face of the cone, contains r, hence p, which would then lie
on the level. So the cut is a simplicial cobordism between Δ̄ and Δ̄′; its cones need not project
into S, nor into cones of Δ̄ (the check below). For each hyperplane H spanned by a facet of an
n-dimensional cone of Δ̄, with ℓ an integral linear form with kernel H, take a two-dimensional cone
`⟨a, b⟩` with `ℓ(π(a)) > 0 > ℓ(π(b))` and star subdivide at its nonzero lattice point
`ℓ(π(a)) b − ℓ(π(b)) a` (ConeComplexesAndSubdivisions §3.3; the new cones lie in old ones, so they
are π-strictly convex). The form `ℓ ∘ π` vanishes on the new ray, so the step removes `⟨a, b⟩` and
creates no such cone; a simplicial cone straddles `π⁻¹(H)` exactly when it has such a
two-dimensional face, so after finitely many steps none does, and later steps, replacing cones by
cones inside them, keep this. Then the projection of every cone straddles none of these hyperplanes,
so it lies in a cone of Δ̄ (the straddling argument in the route of 1.3), and a cone whose relative
interior meets `π⁻¹(S)` projects into a face of that cone lying in S. Hence the cones projecting
into S form a subfan whose support is the part of the cobordism over S: a simplicial cobordism
between fans obtained from the two given ones by star subdivisions at lattice points (the
restrictions to S, as in the route of 1.4). Make it part of an absolutely projective fan by star
subdivisions (1.4), which by 3.5 gives a collapsible cobordism between fans obtained from the two
given ones by star subdivisions; close the gaps at both ends with the collapsible cobordisms of 3.4
and compose (2.5, 3.3). When S is all of V the hyperplane steps are not needed. The proof of
Abramovich–Matsuki–Rashid, Theorem 2.3, cuts the region over S without completing the two fans
first, which covers the region only when S is all of V. *Needs:* 1.1, 1.3, 1.4, 2.2, 2.5, 3.3, 3.4,
3.5; ConeComplexesAndSubdivisions §3.3.

**Checks.**

- Both fans the faces of the orthant of `ℤ³`. Placed at heights −1 and +1 without being completed
  first, as in the proof of Abramovich–Matsuki–Rashid, Theorem 2.3, they leave room for the cone
  `ω = ⟨(1,1,1,0), (1,1,−1,0)⟩`, which meets the two levels and the vertical cones only in 0, so some
  completion contains it. Its point `(1,1,0,0)` lies in the region (between `(1,1,0,−2)` and
  `(1,1,0,2)`), but every cone of that completion containing it contains ω, hence `(1,1,−1,0)`, which
  is outside: that cut is not a cobordism. Completed first to the eight orthants, the fans give
  levels over all of `ℝ³` that ω still meets only in 0; in a completion containing ω, it lies in the
  region and in the cut, and its projection straddles `x₃ = 0`. The step for `ℓ = x₃` at
  `(1,1,1,0) + (1,1,−1,0) = (2,2,0,0)` replaces it by `⟨(1,1,1,0), (1,1,0,0)⟩`, over the orthant, and
  `⟨(1,1,0,0), (1,1,−1,0)⟩`, over `x₃ ≤ 0`, which the restriction to S drops.

### 3.7 Chains and cobordisms

Prove: two regular fans Δ, Δ′ are joined by a chain (0.1) if and only if there is a simplicial,
collapsible, π-nonsingular cobordism between them (Abramovich–Matsuki–Rashid, Proposition 6.1, with
Proposition 4.7 and Theorem 3.2; stated there for toric varieties, whose proof is this statement on
fans). Either side forces `|Δ| = |Δ′|` (0.1, 2.2). When the supports are equal both sides hold, the
left by 6.2 (i) below, whose route does not use this item, and the right by 3.6 with 4.5; the
content of the equivalence lies in its two constructions. From such a cobordism a chain is read off
by numbering the circuits compatibly with the circuit graph and collapsing them in that order
(3.2), each collapse being at most two elementary steps, so a cobordism with m circuits gives a
chain of length at most 2m; a cobordism without circuits gives the chain of length zero.
Conversely the cobordism of 3.4 built from a chain is simplicial, collapsible and π-nonsingular.
In `Suggested.lean` this is `reflTransGen_isElementaryStep_iff_exists_cobordism`, with Δ as the
lower boundary. *Needs:* 0.1, 2.4, 3.1, 3.2, 3.4.

**Checks.**

- The ℤ³ circuit of 2.4, alone, gives the chain of length two from `{⟨v₁,v₂,v₃⟩, ⟨v₁,v₂,v₄⟩}` to
  `{⟨v₁,v₃,v₄⟩, ⟨v₂,v₃,v₄⟩}`. The non-collapsible cobordism of 3.1 is between a fan and itself, joined
  by the chain of length zero: collapsibility is a property of the cobordism, not of its boundaries.

### Examples

Cobordisms with one circuit; the composite of the cobordisms of the steps of a chain; the
non-collapsible cobordism over the fan of `ℙ²`.

### Dependencies

Layers 0, 1 and 2; ConeComplexesAndSubdivisions §3.3.

## Layer 4: π-desingularization

Throughout, Σ is a simplicial cobordism and the cones are those of `N⁺`.

### 4.1 Normal relations and invariants of dependent cones

For a dependent cone δ with rays `ρ_1, …, ρ_m` and `w_j = v_{ρ_j}`, define its normal relation
`Σ r_j w_j = 0`: the positive multiple of the relation of δ (Conventions) with `|r_j|` equal to the
absolute determinant of the `w_k`, `k ≠ j`, in the lattice of `π(δ)` for every j with `r_j ≠ 0`
(Włodarczyk 2009, Lemma 4.1.1 and Definition 4.1.2). Call an independent cone an *n-cone* when its
π-multiplicity is n, and a dependent cone an n-cone when its largest independent face multiplicity is
n (Włodarczyk 2009, Definition 4.2.1). For a dependent n-cone with `n > 1`, with k positive and l
negative rays, define its type by the largest positive coefficient and the largest absolute value of
a negative one, and by the numbers k and l: (1) both equal n and `k, l ≥ 2`; (2) both equal n, one of
k, l is 1 and the other at least 2; (3) only one of them equals n, and there are at least two rays of
that sign; (4) both equal n and `k = l = 1`; (5) only one of them equals n, and there is a single ray
of that sign. Its sign is + when the largest positive coefficient exceeds the largest absolute
negative one, or the two are equal and `l ≥ 2`, and − otherwise; the invariant `(n, −type)` is
ordered lexicographically (Włodarczyk 2009, §4.2, the list after Definition 4.2.1,
whose second cases of types (2) and (5) are read as `k ≥ 2, l = 1` with sign −; compare the
π-multiplicity profile of Abramovich–Matsuki–Rashid, Definition 5.2). *Needs:* 2.1, 2.3;
ConeComplexesAndSubdivisions §3.1.

API, proved here:

- The coefficients of the normal relation of a k-dimensional circuit are, up to a common sign, the
  signed maximal minors of the `w_j` (Włodarczyk 2009, Lemma 4.1.1); a cobordism is π-nonsingular
  exactly when all its cones, dependent and independent, are 1-cones.

**Checks.**

- For the circuit of 2.3 (`r = (−1,−2,1)` for `w = (e₁, e₂, (1,2))`), the minors are
  `det(e₂,(1,2)) = −1`, `det(e₁,(1,2)) = 2`, `det(e₁,e₂) = 1`, matching `|r_j|`; it is a 2-cone. Its
  one positive ray has coefficient 1 and its two negative rays 2 and 1, so it is of type (3) with
  sign −, although a single ray carries 2.
- The cone `⟨(e₁,1), (e₂,0), (e₃,0), ((2,1,−2),0)⟩` of `ℤ³ × ℤ` has
  `2(e₁,1) + (e₂,0) − 2(e₃,0) − ((2,1,−2),0) = 2v₀` and absolute minors 2, 1, 2, 1, so its normal
  relation has the coefficients `2, 1` on the positive and `−2, −1` on the negative rays: a dependent
  2-cone of type (1) with sign +. One ray of each sign carries 2, as in a cone of type (4), so counting
  the rays that carry n does not separate the two types.

### 4.2 Star subdivisions at the mid-points of the centres

For a dependent cone σ and an integral vector w of `π(σ)`, `Mid(w, σ)` is the sum of the lowest and the
highest point of σ over w; `Ctr₊(σ)` and `Ctr₋(σ)` are the sums of the `w_j` over the positive and over
the negative rays. Prove (Włodarczyk 2009, Lemmas 4.3.1 and 4.3.2, Corollaries 4.3.3 and 4.3.4): for a
maximal dependent cone δ, `Mid(Ctr₊(δ), δ)` lies in the relative interior of its circuit, its star
subdivision changes only the closed star of the circuit, the normal relations of the new dependent
cones are those computed from the old one, and for a dependent n-cone of the largest n the star
subdivision at `Mid(Ctr_{sgn}(δ), δ)` lowers the number of dependent cones of the largest invariant or
the invariant itself for types (1) and (3), and keeps that number for types (2) and (5). *Needs:* 4.1;
ConeComplexesAndSubdivisions §3.3.

### 4.3 Codefinite faces

An independent face of a dependent cone is *codefinite* when it does not contain both a positive and
a negative ray. Prove: for an independent cone τ of Σ, after finitely many star subdivisions at the
points `Mid(Ctr_{sgn}(σ), σ)` of the dependent cones σ containing τ in which τ has rays of both signs,
τ is still a cone and is codefinite in every dependent cone containing it, and the number of cones
of the largest invariant has not increased (Włodarczyk 2009, Definition 4.4.1 and Corollary 4.4.2).
The centres lie in the relative interiors of circuits, which τ does not contain. *Needs:* 4.1, 4.2.

### 4.4 Star subdivisions at box points of independent faces

For an independent cone τ and a nonzero box point w of `π(τ)` (ConeComplexesAndSubdivisions §3.1),
let `v = (π|τ)⁻¹(w)`. Prove (Włodarczyk 2009, Lemmas 4.5.1–4.5.3): if τ is a codefinite face of
every dependent cone containing it, the star subdivision at v gives the normal relations of the new
dependent cones explicitly, creates dependent n-cones only of smaller invariant (a larger type
number, 4.1) or of type (3) or (5) as listed there, and for a dependent n-cone δ of type (2), (4) or
(5) with `n > 1` the face `δ_{−sgn(δ)}` is a maximal independent n-cone with a nonzero box point
whose star subdivision leaves only n-cones of smaller invariant (a type (4) cone gives one of type
(5), and a type (5) cone none); and for a nonzero box point w of `π(τ)` lying in the relative
interior of `π(τ₀)`, τ₀ a face of τ, the cones replacing an independent cone that contains τ₀ have
smaller π-multiplicity (Włodarczyk 2009, §4.6, Step 6b). *Needs:* 4.1, 4.3;
ConeComplexesAndSubdivisions §§3.1–3.3.

### 4.5 π-desingularization

Prove: for every simplicial cobordism Σ there is a simplicial cobordism Σ′ obtained from Σ by finitely
many star subdivisions at nonzero lattice points that is π-nonsingular, such that every π-independent
π-nonsingular cone of Σ is a cone of Σ′ and Σ′ is collapsible when Σ is (Abramovich–Matsuki–Rashid,
Theorem 5.1; Włodarczyk 2009, Lemma 3.7.1, with the centres `(π|τ)⁻¹` of nonzero box points of
independent cones τ and the points `Mid(Ctr_±(σ), σ)` of dependent cones σ; Włodarczyk 2003, Lemma 10.4.3;
Bonavero, Théorème 3.2; attributed to Morelli). Σ′ is a cobordism between the projections of its
boundaries, which subdivide those of Σ; in particular, if the boundary fans of Σ are regular, Σ′ is
a cobordism between the same two fans, with the same boundary cones. In `Suggested.lean` this is
`exists_piNonsingular_starSubdivisions`; a step of the chain is a fan whose cones are `starCones` of
the previous one at a nonzero lattice point of `N⁺` (the star subdivision of
ConeComplexesAndSubdivisions §3.3, read in one fan). Route (Włodarczyk 2009,
§4.6): with n the largest π-multiplicity, eliminate the dependent n-cones of types (1) to (5) in turn
(4.2 for types (1) and (3), the two-step procedure of 4.3 and 4.4 for types (2), (4) and (5)), then the
independent n-cones that are faces of no dependent cone (Step 6), and induct on n and the number of
cones of the largest invariant. Every centre lies in the relative interior of a dependent cone or of a
π-singular independent cone, and a star subdivision changes only the cones containing that cone, none
of which is a π-nonsingular independent cone; collapsibility is kept by 3.3. An independent cone that
is a face of no dependent cone lies in both boundaries (2.2), so when the boundaries are regular it is
already π-nonsingular and Step 6 is empty; the profile of Abramovich–Matsuki–Rashid, §5, does not
treat such cones, and the route is that of Włodarczyk 2009, §4, and Włodarczyk 2003,
§10.4. *Needs:* 2.2, 3.3, 4.1–4.4; ConeComplexesAndSubdivisions §3.3.

**Checks.**

- The one-circuit cobordism of 2.3 over the quadrant becomes π-nonsingular after one star subdivision
  at the lattice point `(2,2,1)`, on the ray through `(1,1,½)`, the lift of the box point
  `(1,1) = ½e₁ + ½(1,2)` to its face `⟨(e₁,0), ((1,2),1)⟩`: the new cones `⟨(e₁,0), (e₂,0), (2,2,1)⟩` and
  `⟨(2,2,1), (e₂,0), ((1,2),1)⟩` have independent faces projecting to cones of determinant ±1. The
  regular lower boundary is kept, and the upper boundary becomes the regular fan with rays `e₁`,
  `(1,1)`, `(1,2)`, `e₂`: the π-singular boundary cone `⟨e₁, (1,2)⟩` is subdivided, as the theorem
  allows. A version that kept every boundary cone would be false here, since `⟨e₁, (1,2)⟩` has
  multiplicity 2.

### Examples

Cobordisms whose boundaries are regular but whose middle is not; the circuits of Layer 2 and their
subdivisions.

### Dependencies

Layers 2 and 3; ConeComplexesAndSubdivisions §§3.1–3.3.

## Layer 5: Cobordisms projective over a base and their level fans

Throughout, Δ₀ is a fan of N, and a cobordism Σ is *over* Δ₀ when `π(|Σ|) = |Δ₀|` and every cone of Σ
maps into a cone of Δ₀.

### 5.1 Projectivity over a base fan

Define: a fan Σ̄ of `N⁺` (its cones need not be π-strictly convex) is *projective over* Δ₀ when
`|Σ̄| = π⁻¹(|Δ₀|)`, every cone of Σ̄ maps into a cone of Δ₀, and there is a function h on `|Σ̄|`, linear
with rational coefficients on every cone of Σ̄, `ConvexOn` on `π⁻¹(σ)` for every cone σ of Δ₀, and such
that for p, q in one `π⁻¹(σ)`, `h(p + q) = h(p) + h(q)` only if p and q lie in a common cone of Σ̄. The
*compactification* of a cobordism Σ over Δ₀ is Σ together with the cones `τ + ℝ_{≥0}v₀` for τ in
`∂₊Σ`, the cones `τ + ℝ_{≥0}(−v₀)` for τ in `∂₋Σ`, and their faces; Σ is *relatively projective over*
Δ₀ when its compactification is projective over Δ₀. These are the fan forms of the compactified
relatively projective cobordisms of Abramovich–Karu–Matsuki–Włodarczyk, Theorem 2.3.1, and
Włodarczyk 2009, Proposition 1.3.2, and of the quasi-projective polyhedral cobordism of
Abramovich–Karu–Matsuki–Włodarczyk, proof of Theorem 2.7.1; ConeComplexesAndSubdivisions §4.2 treats
only subdivisions. *Needs:* 2.2; ConeComplexesAndSubdivisions §§4.1, 4.2; Mathlib `ConvexOn`.

API, proved here:

- The compactification of a cobordism over Δ₀ is a fan with support `π⁻¹(|Δ₀|)`, simplicial when Σ
  is: `τ + ℝ_{≥0}v₀` is salient since τ is independent, τ is the face where a form vanishing on τ
  with value 1 at `v₀` is zero, and two such cones meet in `(τ ∩ τ′) + ℝ_{≥0}v₀` because highest
  points over a point are unique.
- *Openness.* If h witnesses projectivity of Σ̄ over Δ₀ and k is rational and linear on every cone of
  Σ̄, then `h + εk` witnesses it for every sufficiently small rational `ε > 0`.
- *Composition.* If h witnesses projectivity of Σ̄ over Δ₀ and Σ̄′ is a subdivision of Σ̄ projective
  over (the complex of) Σ̄ through k (ConeComplexesAndSubdivisions §4.2), then Σ̄′ is projective over
  Δ₀ through `h + εk` for every sufficiently small rational `ε > 0`.

Route for the last two: inside each `π⁻¹(σ)`, a function linear on the cones of a fan covering it is
convex exactly when it bends upward across every wall, and the additivity clause holds exactly when
the bending is positive at every wall; these are finitely many strict inequalities, and in the
composition the walls of Σ̄′ inside cones of Σ̄ bend through k alone (the argument of
ConeComplexesAndSubdivisions §4.3, composition, run inside `π⁻¹(σ)`).

**Checks.**

- For the cobordism `Δ₀ × {0}` (the case `Δ₁ = Δ₀` of 5.2) the compactification has the cones `σ × {0}`,
  `σ × ℝ_{≥0}`, `σ × ℝ_{≤0}`, and `h(x, s) = |s|` witnesses relative projectivity over every fan Δ₀. A
  function convex on all of `V⁺` with the same properties would restrict on `V × {0}` to a function
  strictly convex for Δ₀, so a definition asking convexity on all of `π⁻¹(|Δ₀|)` fails over the complete
  non-projective fan of WeilConjectures §6.4.

### 5.2 The cobordism of a projective subdivision

Prove: if Δ₀ is a simplicial fan and Δ₁ a simplicial fan that is a projective subdivision of Δ₀, there
is a simplicial cobordism over Δ₀ between Δ₀ (the lower boundary) and Δ₁, relatively projective over
Δ₀, without circuits when `Δ₁ = Δ₀` (the fan form of Abramovich–Karu–Matsuki–Włodarczyk, Theorem
2.3.1, and of Włodarczyk 2009, Proposition 1.3.2, printed for varieties). Route: take an integral
witness ψ (ConeComplexesAndSubdivisions §4.2) and subtract the function linear on the cones of Δ₀
equal to ψ at their primitive ray generators; this keeps the subdivision and makes `ψ ≤ 0`, a
positively homogeneous convex function being subadditive. The cones
`R_σ = {(x, s) : x ∈ σ, 0 ≤ s ≤ −ψ(x)}`, σ in Δ₀, are convex polyhedral and π-strictly convex, with
bottom face `σ × {0}` and top faces the graph of −ψ over the cones of Δ₁ inside σ, and
`R_σ ∩ R_σ′ = R_{σ ∩ σ′}`; with their faces they form a cobordism over Δ₀. On `π⁻¹(σ)` the function
`h(x, s) = max(0, −s) + max(0, s + ψ(x))` is convex and equals `−s` below the bottom, 0 on `R_σ`, and
`s + ψ_C(x)` above the graph over a maximal cone C of Δ₁, distinct linear functions on distinct maximal
cones. Star subdivisions at the primitive generators of all rays (ConeComplexesAndSubdivisions §8.1)
make the cobordism simplicial, keep its simplicial boundary cones, do not touch the cones through `±v₀`
(their faces in Σ are boundary cones), and keep relative projectivity by the composition of 5.1.
*Needs:* 2.2, 5.1; ConeComplexesAndSubdivisions §§4.2, 4.3, 8.1.

**Checks.**

- Δ₀ the quadrant fan, Δ₁ its star subdivision at `(1,1)`, `ψ = −min(a,b)` (already zero at `e₁`, `e₂`):
  `R = {0 ≤ s ≤ min(a,b)} = ⟨(1,0,0), (0,1,0), (1,1,1)⟩`, a simplicial circuit with relation
  `(1,1,1) − (1,0,0) − (0,1,0) = v₀`; h is `−s`, `0` and `s − a`, `s − b` on the four maximal cones of the
  compactification over the quadrant, with `h(v₀) = 1` and `h(−v₀) = 1`.

### 5.3 Critical values and level fans

Let Σ be a simplicial cobordism over Δ₀ between Δ₋ and Δ₊, relatively projective over Δ₀ through h.
For a circuit δ, the *critical value* `c(δ)` is the value at `v₀` of the linear function equal to h on
δ (`v₀` is in the span of δ). For a real λ write `h_λ = h − λ·t`. Prove:

- (a) `−h(−v₀) < c(δ) < h(v₀)` for every circuit δ, and `c(δ) < c(δ′)` along every edge `δ → δ′` of the
  circuit graph; so Σ is collapsible (Abramovich–Matsuki–Rashid, the proof of Proposition 4.4, run
  inside `π⁻¹(σ)`; Abramovich–Karu–Matsuki–Włodarczyk, Proposition 2.4.4; Włodarczyk 2009,
  Lemma 1.6.1).
- (b) For rational λ with `−h(−v₀) < λ < h(v₀)` and `λ ≠ c(δ)` for every circuit δ, each vertical line
  over a point of `|Δ₀|` contains exactly one point where `h_λ` is least. These points form the support
  of the lower boundary of the subfan `Σ_{>λ}`, the union of the closed stars of the circuits with
  `c(δ) > λ` and of `∂₊Σ`, a cobordism between a fan `F_λ` and Δ₊. The *level fan* `F_λ` is a projective
  subdivision of Δ₀, through `g_λ(x) = min_s h_λ(x, s)`, and it is regular when Σ is π-nonsingular.
- (c) `F_λ = Δ₋` when λ is below every critical value, and `F_λ = Δ₊` when λ is above every critical
  value.
- (d) Adding to h a small rational multiple of a function linear on the cones of the compactification,
  with generic rational values at its primitive ray generators, keeps relative projectivity (5.1,
  openness) and makes the critical values pairwise distinct; then, between two consecutive critical
  values, `F_λ` changes by the collapse of exactly one circuit (3.2).

These are the fan forms of Abramovich–Karu–Matsuki–Włodarczyk, Definition 2.4.2, Propositions 2.4.3
and 2.5.2 and Lemma 2.5.1, and of Włodarczyk 2009, Lemmas 1.7.2, 1.9.2, 1.10.1, 1.10.2 and Proposition
1.10.3, printed for quotients of varieties by `𝔾_m`; for the normal fan of a polytope with h its convex
support function, the level fans are the normal fans of the slices of the polytope (Hu, Lemma 4.1 and
Proposition 4.3, with normal cones taken by maxima). Route: on a vertical line, `h_λ` is convex and
piecewise linear, with slope `−h(−v₀) − λ < 0` at the bottom, `h(v₀) − λ > 0` at the top, and slope
`c(δ) − λ` along a piece in the relative interior of a dependent cone with circuit δ; so the least point
is unique when λ is no critical value. The strict inequalities of (a) come from the additivity clause
applied to `p ∓ εv₀` at the lowest and highest points of `|Σ|` on the line through the relative interior
of δ, which lie in no common cone of the compactification. Whether a point of the relative interior of
a cone is least depends only on the cone (2.2), so the least points fill cones, and a cone containing a
vertical segment would carry two least points; the slopes increase along the line, so the least point
is the bottom of the part of the line in `|Σ_{>λ}|`. The function `g_λ` is a partial minimum of a function
convex on `π⁻¹(σ)`, hence convex on σ, and equals `h_λ` on the least points, which gives linearity on the
cones of `F_λ`; if `g_λ(x + y) = g_λ(x) + g_λ(y)`, the least points p, q over x and y satisfy
`h(p + q) = h(p) + h(q)`, so lie in a common cone of the compactification, and the cone with `p + q` in
its relative interior is a cone of least points containing both. For (d), adding `εk` changes `c(δ)` by
`ε` times the value at `v₀` of the linear function of k on δ, a linear form in the values of k at the
rays of δ in which every ray of δ occurs; distinct circuits have distinct sets of rays. *Needs:*
2.2–2.4, 3.1, 3.2, 5.1; ConeComplexesAndSubdivisions §4.2.

**Checks.**

- For the cobordism of 5.2 over the quadrant: `c(δ) = 0` (h vanishes on the circuit), inside
  `(−h(−v₀), h(v₀)) = (−1, 1)`. For `λ = −½`, `h_λ` on the line over `(1,1)` is `−s/2` for `s ≤ 0` and `s/2`
  on `[0, 1]`: the least point is the bottom and `F_{−½}` is the quadrant fan. For `λ = ½` it is `−3s/2`,
  `−s/2` and `s/2 − 1` on the three pieces, least at `s = 1`, and `g_{½} = −min(a,b)/2 = ψ/2`, whose
  subdivision is Δ₁.
- Over the two quadrants `Q₁ = ⟨e₁,e₂⟩`, `Q₂ = ⟨e₂,−e₁⟩`, both subdivided (at `(1,1)` and `(−1,1)`),
  the construction of 5.2 gives two circuits δ₁, δ₂ with critical value 0, so no level separates
  them. Adding `εk`, k linear on the cones of the compactification with value 1 at `((1,1),1)` and 0
  at the other primitive generators, gives `h + εk` equal to `−s`, `εs`, `s − (1 − ε)a`,
  `s − (1 − ε)b` on the four maximal cones over `Q₁`, convex for rational `0 < ε < 1`, with
  `c(δ₁) = ε` and `c(δ₂) = 0`; for rational `0 < λ < ε` the level fan keeps `Q₁` and subdivides
  `Q₂`, a regular projective subdivision of the base between the two.

### 5.4 π-desingularization over a base

Prove: if Σ is a simplicial cobordism over Δ₀ between regular fans, relatively projective over Δ₀,
the π-desingularization Σ′ of 4.5 is a simplicial π-nonsingular cobordism over Δ₀ between the same
fans, relatively projective over Δ₀, and collapsible (Abramovich–Karu–Matsuki–Włodarczyk, proof of
Theorem 2.7.1, and Włodarczyk 2009, proof of Theorem 4.7.1, for varieties). Route: the boundary cones are
π-independent and π-nonsingular, so 4.5 keeps them; a star subdivision at a point of the relative
interior of a cone γ changes exactly the cones containing γ, so no centre lies in a boundary cone, and
none lies in a cone through `±v₀` of the compactification, whose faces in Σ are boundary cones; the
same star subdivisions of the compactification give the compactification of Σ′, projective over the
old one (ConeComplexesAndSubdivisions §4.3), so relatively projective over Δ₀ by 5.1; collapsibility by
5.3 (a). *Needs:* 4.5, 5.1, 5.3; ConeComplexesAndSubdivisions §4.3.

### Examples

The cobordism of the star subdivision of a cone at its barycentre; the graph cobordism of two star
subdivisions of the quadrant in sequence; level fans of normal fans of polytopes.

### Dependencies

Layers 2–4; ConeComplexesAndSubdivisions §§4.1–4.3, 8.1.

## Layer 6: Factorization of regular fans

### 6.1 Relative factorization

Prove: let Δ₀ be a regular fan and Δ₁ a regular fan that is a projective subdivision of Δ₀. Then
there are regular fans `Δ₁ = F_0, F_1, …, F_l = Δ₀`, each a projective subdivision of Δ₀, consecutive
ones related by an elementary step (Abramovich–Temkin, Lemma 3.4.2, for regular generalized cone
complexes, of which the complex of a regular fan is a case; Abramovich–Karu–Matsuki–Włodarczyk,
Theorem 2.7.1, toroidal form with projectivity; Matsuki, correction, item 2). If Δ₀ is empty, so is
Δ₁, and `l = 0`. Route: the cobordism of 5.2 between Δ₀ and Δ₁, relatively projective over Δ₀; its
π-desingularization over Δ₀ (5.4); a witness with pairwise distinct critical values (5.3 (d)), the
circuits `δ_1, …, δ_m` numbered by increasing critical value; rational levels
`λ_0 < c(δ_1) < λ_1 < ⋯ < c(δ_m) < λ_m`; the level fans `F_{λ_j}`, regular projective subdivisions of Δ₀
with `F_{λ_0} = Δ₀` and `F_{λ_m} = Δ₁` (5.3 (b), (c)); between consecutive levels the collapse of `δ_j`
(3.2), `F_{λ_{j−1}} * π(δ_{j,−}) = F_{λ_j} * π(δ_{j,+})`, at most two elementary steps whose middle fan is a
regular star subdivision of `F_{λ_{j−1}}`, hence a projective subdivision of Δ₀ (0.2). Reversing gives the
chain from Δ₁. The printed proofs reach the projectivity of the intermediate fans through quotients of
varieties (Abramovich–Karu–Matsuki–Włodarczyk, proof of Theorem 2.7.1, with Propositions 2.4.3 and
2.5.2; Włodarczyk 2009, proof of Theorem 4.7.1) or by appeal to Morelli's lemma (Abramovich–Temkin,
proof of Lemma 3.4.2, citing Włodarczyk 2003, Lemma 10.4.3, which states no projectivity); the route
above is their fan form. In `Suggested.lean` this is `exists_chain_of_isProjectiveSubdivision`.
*Needs:* 0.1, 0.2, 3.2, 5.2–5.4.

**Checks.**

- Over the quadrant fan Δ₀, let Δ₁ be the star subdivision at `(1,1)` followed by the star subdivision
  of `⟨(1,1), e₂⟩` at `(1,2)`; its cones `⟨e₁,(1,1)⟩`, `⟨(1,1),(1,2)⟩`, `⟨(1,2),e₂⟩` have determinant 1, and
  it is projective over Δ₀ (ConeComplexesAndSubdivisions §4.3, second check). The chain from Δ₁ to Δ₀
  has length at least two, since one step along a two-dimensional cone adds exactly one ray and Δ₁ has
  two more rays than Δ₀; the two assemblings give length two.
- `Δ₁ = Δ₀`: the cobordism has no circuits, and the chain has length zero.

### 6.2 Weak factorization of regular fans

Prove: let Δ, Δ′ be regular fans with the same support. (i) Δ and Δ′ are joined by a chain; for empty
support both are empty and the chain has length zero. (ii) The chain `Δ = F_0, …, F_l = Δ′` can be chosen
with an index `i₀` such that `F_i` is a projective subdivision of Δ for `i ≤ i₀` and of Δ′ for `i ≥ i₀`.
(iii) If Δ and Δ′ are complete and absolutely projective, every `F_i` of (ii) is absolutely projective.
(For (i): the fan form of Abramovich–Matsuki–Rashid, Theorem 6.2, whose proof works with nonsingular
fans with the same support; Bonavero, Théorème 3.1, and Włodarczyk 2009, Theorem 4.7.1, for complete
fans; attributed to Włodarczyk 1997 and Morelli. For (ii): Abramovich–Karu–Matsuki–Włodarczyk, Theorem
2.7.1, and Matsuki, correction, item 2, in toroidal form.) Route: a regular fan Z that is a projective
subdivision of both (0.4); 6.1 for Z over Δ and for Z over Δ′; join the two chains at Z, with `i₀` its
position. (iii) by the transfer of absolute projectivity (0.2). The route needs neither Layer 1 nor 3.6.
In `Suggested.lean` (i)–(iii) are `exists_chain_of_support_eq`, the index `i₀` being written k.
*Needs:* 0.1, 0.2, 0.4, 6.1.

**Checks.**

- For the quadrant subdivided at `(1,1)` and the quadrant subdivided at `(1,1)` and then `(1,2)`, Z can be
  the second fan itself, `i₀ = l`, and the chain is the one step along `⟨(1,1), e₂⟩`.
- For the fans of `ℙ²` and `ℙ¹ × ℙ¹` (both absolutely projective), Z can be the fan with rays `e₁`, `e₂`,
  `−e₁`, `(−1,−1)`, `−e₂` of 1.3, two steps from `ℙ²` and one from `ℙ¹ × ℙ¹`, so `i₀ = 2` and every fan of the
  chain is absolutely projective. No chain is shorter than three: a step changes the number of rays by
  one, so the length is odd, and none of the three star subdivisions of the fan of `ℙ²` along its
  two-dimensional cones has the rays `±e₁`, `±e₂`.

### Examples

Weak factorizations among the regular complete fans of rank two; the factorization of a regular
projective subdivision of a regular cone; the chains joining the two small resolutions of the cone over
a quadric surface, realised by the ℤ³ circuit of 2.4.

### Dependencies

Layers 0, 3 and 5; ScatteringDiagrams §1.1 through 0.4.

## Layer 7: Regular cone complexes and generalized cone complexes

Generalized cone complexes, their functions, subdivisions, projective subdivisions, barycentric
subdivisions and face maps are those of ConeComplexesAndSubdivisions §§6.1–6.3; a generalized cone
complex is *regular* when each of its cones is (§0.2). A face map is *surjective* when it is surjective
on supports.

### 7.1 Simultaneous regular star subdivisions and pullbacks

For a regular generalized cone complex D and a family S of cones of D of dimension at least two such
that no cone of D has two distinct faces that are images of cones of S, define the *simultaneous star
subdivision* of D along S: in every cone, the star subdivision at the barycentres of all faces that
are images of cones of S (Abramovich–Temkin, §3.2 (6) and §3.3). Define the *pullback* of a subdivision
of D along a face map `φ : D′ → D` (in each cone of D′, the fan transported by the face morphism to the
face of its image cone). *Needs:* ConeComplexesAndSubdivisions §§0.2, 2.1, 3.3, 4.3, 6.1–6.3.

API, proved here:

- The simultaneous star subdivision is well defined (the stars of the faces involved are disjoint, so
  the order does not matter), regular, and projective over D; on the complex of a regular fan with S
  one cone it is `TauCeti.Toric.Fan.starSubdivisionAlong`, and with S several cones lying in no common
  cone it is the composite of the elementary steps along them in any order.
- The barycentric subdivision `B(D)` is reached from D by simultaneous star subdivisions, for d from
  the largest dimension of a cone of D down to 2, of the complex given by the steps for larger
  dimensions along its cells that are the d-dimensional cones of D (ConeComplexesAndSubdivisions
  §6.3; at the rays the step changes nothing). Each step satisfies the hypothesis on S: a cone of
  that complex is spanned by a face γ of a cone of D, of dimension at most d, and barycentres of
  cones of D of larger dimension containing γ, so γ is its only face that can be a d-dimensional
  cone of D.
- The pullback of a subdivision is a subdivision; the pullback of `D_f` along φ is `D′_{f ∘ φ}`, so
  pullback preserves projectivity and regularity; the pullback of `B(D)` is `B(D′)`.
- If φ is a surjective face map and S′ a subdivision of D whose subdivided complex is a cone complex,
  the pullback of the star subdivision of S′ at the barycentre of a regular cell τ is the simultaneous
  star subdivision of the pullback of S′ along the cells over τ, which no cell has two of: in a cone
  complex a cell occurs at most once as a face of another (ConeComplexesAndSubdivisions §1.1).

**Checks.**

- In the orthant `ℝ³_{≥0}`, star subdividing at `e₁ + e₂` and then at `e₂ + e₃` gives the maximal cones
  `⟨e₁, e₁+e₂, e₃⟩`, `⟨e₁+e₂, e₂, e₂+e₃⟩`, `⟨e₁+e₂, e₃, e₂+e₃⟩`, and the other order gives
  `⟨e₁, e₃, e₂+e₃⟩`, `⟨e₁+e₂, e₂, e₂+e₃⟩`, `⟨e₁, e₁+e₂, e₂+e₃⟩`: two faces of one cone cannot be
  subdivided simultaneously, which is why S is required to have no two faces in one cone.

### 7.2 Factorization of regular generalized cone complexes

Prove: let D be a regular generalized cone complex and f a piecewise linear function on D, integral
and convex on each cone, whose subdivision `D_f` is regular. Then `D_f` and D are joined by a finite
chain of regular subdivisions of D, each projective over D, consecutive ones related by a simultaneous
regular star subdivision (7.1) or its inverse (Abramovich–Temkin, Lemma 3.4.2). Route, componentwise:
`B(B(D))` and `B(B(D_f))` are isomorphic to regular fans and are reached from D and `D_f` by
simultaneous regular star subdivisions (ConeComplexesAndSubdivisions §§5.1, 5.2, 6.3), projective
over D. Write `D² = B(B(D))`, `D_f² = B(B(D_f))`. The function f is convex on the cones of D², so `(D²)_f` is
the common refinement of D² and `D_f`, projective over D²; a regular Z projective over `(D²)_f`
(ConeComplexesAndSubdivisions §8.2) is projective over D² and over D by composition
(ConeComplexesAndSubdivisions §6.2, the composition statement of §4.3 for generalized cone
complexes), and over `D_f` by 0.3 (`Z ⊑ D_f ⊑ D`), through a function g; g is convex on the cones of
`D_f²`, and a regular W projective over `(D_f²)_g` is projective over `D_f²` and over D by composition
(§6.2), and over Z by 0.3 (`W ⊑ Z ⊑ D`). Then `D_f → D_f²` (barycentric steps), `D_f² ↔ W` (6.1 in the
fan `D_f²`), `W ↔ Z` (6.1 in the fan Z, a subdivision of the fan D²), `Z ↔ D²` (6.1), `D² ← D`
(barycentric steps), every intermediate complex being projective over D by composition
(ConeComplexesAndSubdivisions §6.2). Abramovich–Temkin's proof instead reaches a projective
subdivision of `B(B(D))` from `B(B(D_f))` by star subdivisions, a domination statement this route does
not need. *Needs:* 0.3, 6.1, 7.1; ConeComplexesAndSubdivisions §§4.3, 5.1, 5.2, 6.2, 6.3, 8.2.

**Checks.**

- For D the quadrant with the swap of coordinates (one cone, automorphism group of order 2) and
  `f = −min(a,b)`, `D_f` is the swap-symmetric star subdivision at `(1,1)`, and the single simultaneous
  step along the quadrant is a chain. With `f = |2a − b| + |a − 2b|` (rays `(1,2)`, `(2,1)`), `D_f` has
  the cone `⟨(1,2), (2,1)⟩` of determinant 3, not regular, so the hypothesis excludes it.

### 7.3 Regular cone complexes with a common subdivision

A *common subdivision* of two cone complexes Δ and Δ′ is a cone complex Z with morphisms `Z → Δ`
and `Z → Δ′` (ConeComplexesAndSubdivisions §1.3), each bijective on supports and mapping the lattice
of every cell of Z isomorphically onto the lattice of its image cone, that is, onto the points of the
lattice of the cell of the target containing the image that lie in the span of the image
(`TauCeti.Toric.coneSublattice`): by the characterization of ConeComplexesAndSubdivisions §2.1,
first item, each morphism is, up to
isomorphism over its target, the subdivided complex of exactly one subdivision. The two morphisms
identify `|Δ|` with `|Δ′|`, and a subdivision of Δ refining Z is, through this identification, a
subdivision of Δ′ refining Z.

Prove: if two regular cone complexes Δ and Δ′ have a common subdivision Z, they are joined by a
finite chain of regular cone complexes, consecutive ones related by a simultaneous regular star
subdivision or its inverse, with an index `i₀` such that the complexes up to `i₀` are projective
subdivisions of Δ, those from `i₀` on projective subdivisions of Δ′, and the complex at `i₀` refines
Z (the combinatorial form of Abramovich–Karu–Matsuki–Włodarczyk, Theorems 1.6.1 and 2.7.1). Route:
read Z as a subdivision of Δ; `Z₁ ⊑ Z` projective over Δ and `Z₂ ⊑ Z₁` projective over Δ′, Z₁ being a
subdivision of Δ′ through the identification above (ConeComplexesAndSubdivisions §4.4); `Z₂` is
projective over `Z₁` by 0.3 and over Δ by composition (§4.3); a regular `Z₃` projective over `Z₂`
(§8.2) is then projective over Δ and over Δ′ (§4.3); apply 7.2 to Δ and to Δ′ with integral
witnesses of `Z₃` (§4.2) and join the two chains at `Z₃`. *Needs:* 0.3, 7.2;
ConeComplexesAndSubdivisions §§1.3, 2.1, 4.2–4.4, 8.2; Tau Ceti `TauCeti.Toric.coneSublattice`.

### 7.4 Functoriality and equivariance

Prove:

- (a) In the category whose objects are pairs `(D, f)` as in 7.2 and whose arrows `(D′, f ∘ φ) → (D, f)` are
  the surjective face maps φ, every connected component has a final object (Abramovich–Temkin, Lemma
  3.3.1): the generalized cone complex with the cones of D and all face maps compatible with f.
- (b) The factorization of 7.2 can be chosen for every `(D, f)` so that for every surjective face map
  `φ : D′ → D` the factorization of `(D′, f ∘ φ)` is the pullback (7.1) of that of `(D, f)`
  (Abramovich–Temkin, Lemma 3.5.1): choose one for a final object of each component and pull it back.
- (c) If a finite group H acts on a regular generalized cone complex D by automorphisms preserving f,
  the factorization of (b) is H-equivariant: each of its subdivisions is H-stable. Apply (b) to the
  automorphisms `h ∈ H`, which are surjective face maps with `f ∘ h = f`. This is the combinatorial
  content of Abramovich–Karu–Matsuki–Włodarczyk, §5.6.

*Needs:* 7.1, 7.2; ConeComplexesAndSubdivisions §§6.1, 6.2.

**Checks.**

- For the quadrant with the swap and `f = −min(a,b)`, the final object of its component is itself, and
  the quadrant without the swap maps to it by a surjective face map; the pulled-back factorization of
  the quadrant is the star subdivision at `(1,1)`, which is swap-stable as (c) requires.
- The pullback in (b) is along face maps only. The map of the quadrant to itself given by
  `(a,b) ↦ (2a, b)` is a morphism of cones but not a face morphism (its image `2ℤ × ℤ` is not the lattice
  of the quadrant), and along it the star subdivision at `(1,1)` pulls back to the subdivision by the ray
  through `(1,2)`, which is not regular.

### Examples

Cone complexes of toroidal embeddings without self-intersection; generalized cone complexes with
self-gluings and monodromy; quotients of regular cones by finite groups.

### Dependencies

Layer 6; ConeComplexesAndSubdivisions Layers 2, 4, 5, 6 and 8.

## Downstream consumers

- Weak factorization of birational maps of varieties in characteristic zero, under the proposed
  roadmap name WeakFactorizationOfBirationalMaps (no roadmap states it), translates 6.1, 6.2 and
  the cobordisms of Layer 2 into blowings up and down, and 7.2–7.4 into the functorial and
  equivariant factorization of toroidal morphisms. Besides this roadmap it needs the dictionary
  between a regular star subdivision of a fan and the blowing up of the toric variety along the
  closure of the corresponding orbit, which no roadmap states in general, over the toric schemes of
  finite fans of WeilConjectures §6.2.
- Toroidal embeddings, under the proposed roadmap name ToroidalEmbeddings (no roadmap states
  them), use 7.2 and 7.4 (b) for toroidal modifications; they need the dictionary between
  subdivisions of the cone complex of a toroidal embedding and its toroidal modifications, which
  ConeComplexesAndSubdivisions leaves to them.
- Through the first: TopologicalMirrorSymmetryForHitchinSystems asks MotivesAndAlgebraicCycles (its
  gap equivariant-grothendieck) for an equivariant Bittner presentation, which rests on equivariant
  weak factorization of varieties, whose combinatorial content is 7.4 (c).

## Scope and ownership

This roadmap owns: chains of regular fans and the cancellation and common-refinement bookkeeping of
projective subdivisions (Layer 0); completion of fans, the domination of a regular fan by regular
star subdivisions along two-dimensional cones, and the toric Moishezon theorem (Layer 1); cobordisms
of fans, their boundaries, circuits, circuit operations and composition (Layer 2); the circuit
graph, collapsibility, the collapse of a source circuit, the cobordism of a sequence of moves,
existence of collapsible cobordisms and the equivalence between chains and collapsible
π-nonsingular cobordisms (Layer 3); π-desingularization (Layer 4); cobordisms projective over a base
fan and their level fans (Layer 5); the factorization theorems for regular fans (Layer 6);
simultaneous regular star subdivisions, their pullbacks along face maps, and the factorization of
regular generalized cone complexes with its functoriality and equivariance (Layer 7).

Owned elsewhere and cited:

- Tau Ceti has fans, subdivisions, regular fans and the star subdivision of a regular fan along a cone,
  with its regularity and support; 0.1 builds on them.
- ConeComplexesAndSubdivisions owns cone complexes and generalized cone complexes, their subdivisions,
  morphisms and face maps, multiplicities and box points, star subdivisions at lattice points with the
  comparison to Tau Ceti's, convex conewise linear functions and projective subdivisions with their
  permanence (composition, star subdivisions, transfer of absolute projectivity), the relative Chow
  lemma, barycentric subdivisions and their realisation as fans, and regular projective subdivisions;
  the layers above cite its §§0.2–8.3 and do not restate them. Cancellation (0.3) is not among its
  permanence statements and is proved here. Four definitions of `Suggested.lean` read its notions
  in a single fan: `IsProjectiveSubdivision` is its projective subdivision (§4.2) for the complex of a fan,
  `IsAbsolutelyProjective` its absolute projectivity (§4.3), `closedStar` its closed star (§1.1)
  and `starCones` its star subdivision at a point (§3.3).
- ScatteringDiagrams §1.1 owns the common refinement of two fans in one space and the passage between
  conical complexes and Tau Ceti fans (0.4).
- WeilConjectures §6.3 owns a regular absolutely projective subdivision of every complete fan (1.4,
  which consumes it in the function form of Conventions), and §6.4 a complete regular fan that is
  not absolutely projective.
- Geometric statements are not made here: the identification of a regular star subdivision with
  the blowing up of an orbit closure, birational cobordisms with a `𝔾_m`-action and their quotients,
  torification, and toroidal embeddings belong to weak factorization of birational maps and to
  toroidal embeddings (Downstream consumers above), which no roadmap states. Toric schemes of finite
  fans over a ring are stated by WeilConjectures §6.2 and ShimuraCompactifications §0.16, and Tau
  Ceti has `TauCeti.Toric.Fan.algebraicRealization` over ℂ.
- Stellar subdivisions of abstract simplicial complexes and the collapsibility of simplicial complexes
  are other objects, unrelated to the collapsibility of cobordisms here.
- Not treated: strong factorization (a common regular subdivision reached from each fan by regular star
  subdivisions alone) is open in rank at least three (Da Silva–Karu, Conjecture 1.1 and the paragraph
  after it; Abramovich–Karu–Matsuki–Włodarczyk, §§0.5 and 6.1), and the algorithm of
  Abramovich–Matsuki–Rashid, §7, is withdrawn (Matsuki, correction, item 1); common stellar subdivisions
  at arbitrary points (Adiprasito–Pak, Theorem 1.1 and Corollary 1.2; the regular case is their Question
  7.1) are not a target; toric flips, the toric minimal model program, secondary and fibre fans, and
  factorization along a valuation are not treated.

## Exact supplier contracts

### From Mathlib

- `PointedCone`, `PointedCone.IsFaceOf` (extreme subcones), `PointedCone.IsSimplicial` (hull of a
  linearly independent finite set), `PointedCone.map` (image under a linear map),
  `PointedCone.hull`: cones in V and in `V⁺`, their projections and the rays through points.
- `LinearMap.fst`: the projection π; `AddMonoidHom.prodMap` and `Int.castAddHom`: the lattice
  `liftLattice i`; `Submodule.span` and `Module.finrank`: the dimension of a cone.
- `ConvexOn`, `Module.Dual`: convexity on a cone, on `π⁻¹(σ)` or on V, and rational linear pieces.
- `Relation.ReflTransGen`: the relation "joined by a chain"; `Relation.TransGen`: directed paths
  in the circuit graph.
- `Set.BijOn`: the bijection between a boundary of a cobordism and a fan of N; Mathlib's
  neighbourhood filter `nhdsWithin` on ℝ: "for all sufficiently small `ε > 0`".

### From Tau Ceti

- `TauCeti.Toric.IsIntegralLattice`, `TauCeti.Toric.IsIntegralLattice.prod` (the product of two
  integral lattices for the componentwise map): lattices and the lattice `N⁺ = N × ℤ`
  (`TauCeti/Geometry/Toric/Algebraic/Lattice.lean`).
- `TauCeti.Toric.IsToricCone`, `TauCeti.Toric.IsRegularCone`, `TauCeti.Toric.primitiveGenerator`,
  `TauCeti.Toric.coneSublattice`: toric and regular cones, primitive generators, the lattice of a cone.
- `TauCeti.Toric.Fan`, `TauCeti.Toric.Fan.support`, `TauCeti.Toric.Fan.IsComplete`,
  `TauCeti.Toric.Fan.subfan`, `TauCeti.Toric.Fan.IsSubdivision` with
  `TauCeti.Toric.Fan.IsSubdivision.refl` and `TauCeti.Toric.Fan.IsSubdivision.trans`,
  `TauCeti.Toric.Fan.IsRegular`: finite fans (possibly empty), subfans, subdivisions (same support,
  every cone in a cone) and regular fans.
- `TauCeti.Toric.Fan.starSubdivisionAlong` (for a regular fan Φ, a proof of regularity and a cone σ of
  Φ; defined for every cone, its subdivision statements assuming `σ ≠ ⊥`), with
  `TauCeti.Toric.Fan.isRegular_starSubdivisionAlong`,
  `TauCeti.Toric.Fan.starSubdivisionAlong_isSubdivision`,
  `TauCeti.Toric.Fan.support_starSubdivisionAlong` and `TauCeti.Toric.Fan.starSubdivisionAlongRay`
  (the ray through the sum of the primitive generators of σ)
  (`TauCeti/Geometry/Toric/Algebraic/Fan/StarSubdivision.lean`).
- `TauCeti.Toric.Fan.algebraicRealization`: named in Scope only.

Tau Ceti has no projective fans, no cone complexes and no cobordisms of fans.

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

- §0.2: barycentres, simplicial and regular cones in their own lattices.
- §1.1, §1.3, §1.4: cone complexes, star and closed star of a cell; morphisms of cone complexes;
  the complex of a Tau Ceti fan.
- §2.1: subdivisions of cone complexes, composition and refinement, and the correspondence between
  subdivisions of the complex of a fan Ψ and fans subdividing Ψ.
- §3.1, §3.3: multiplicity and box points of simplicial cones in their own lattices; star subdivisions at
  lattice points, simplicial when the complex is, the fan itself at a point on a ray, and equal to
  `TauCeti.Toric.Fan.starSubdivisionAlong` at the barycentre of a cone of a regular fan.
- §4.1–§4.2: conewise linear and convex functions, the additive form of strict convexity, projective
  subdivisions, witnessed by integral functions.
- §4.3: the identity is projective; composition of projective subdivisions with `ψ + εψ′`; star
  subdivisions at lattice points are projective; transfer of absolute projectivity.
- §4.4: the relative Chow lemma.
- §5.1–§5.2, §6.1–§6.3: barycentric subdivisions, regular ones by regular star subdivisions, their
  realisation as regular fans for one zero cell; generalized cone complexes, face maps, their functions,
  subdivisions, projective subdivisions with the composition statement of §4.3, and barycentric
  subdivisions, the latter cone complexes; cone complexes as the generalized cone complexes with a
  reduced diagram having at most one arrow between two cones.
- §8.1–§8.3: simplicial subdivisions by star subdivisions at the ray generators, keeping simplicial
  cells; regular projective subdivisions by star subdivisions keeping regular cells, for complexes and for
  fans.

### From TauCetiRoadmap.ScatteringDiagrams

- §1.1: the common refinement *commonRefinement* of two finite polyhedral complexes (for equal
  supports the common subdivision), and the conversions *toFan*, *ofFan* between conical complexes
  with salient cells and Tau Ceti fans, under which `TauCeti.Toric.Fan.IsSubdivision` is
  subdivision.

### From TauCetiRoadmap.WeilConjectures

- §6.3: for every complete fan Φ, a regular subdivision Φ′ of Φ that is absolutely projective. §6.3
  states it as a target of the proof route of its rational cycle comparison without fixing the form
  of projectivity; this roadmap assumes it in the function form of Conventions: a rational function,
  linear on the cones of Φ′, convex on all of V, and additive on two points only when they lie in a
  common cone of Φ′. 1.4 consumes this form; it does not pass from a projective toric variety to
  such a function, a geometric statement that this roadmap does not make (Scope and ownership
  above).
- §6.4: a complete regular fan that is not absolutely projective (Checks of 1.4 and 5.1).

## References

- D. Abramovich, K. Karu, K. Matsuki, J. Włodarczyk, *Torification and factorization of birational
  maps*, J. Amer. Math. Soc. 15 (2002), 531–572; numbering of arXiv:math/9904135v4.
- D. Abramovich, K. Matsuki, S. Rashid, *A note on the factorization theorem of toric birational maps
  after Morelli and its toroidal extension*, Tohoku Math. J. 51 (1999), 489–537;
  numbering of arXiv:math/9803126v2.
- D. Abramovich, M. Temkin, *Functorial factorization of birational maps for qe schemes in
  characteristic 0*, Algebra Number Theory 13 (2019), 379–424;
  numbering of arXiv:1606.08414v1.
- K. Adiprasito, I. Pak, *All triangulations have a common stellar subdivision*, preprint 2024,
  arXiv:2404.05930v2.
- L. Bonavero, *Factorisation faible des applications birationnelles [d'après Abramovich, Karu,
  Matsuki, Włodarczyk et Morelli]*, Séminaire Bourbaki, exposé 880, Astérisque 282 (2002), 1–37;
  numbering of arXiv:math/0011043v1.
- S. Da Silva, K. Karu, *On Oda's strong factorization conjecture*, Tohoku Math. J. 63 (2011),
  163–182; numbering of arXiv:0911.4693v1.
- C. De Concini, C. Procesi, *Complete symmetric varieties II. Intersection theory*, Adv. Stud. Pure
  Math. 6 (1985), 481–513.
- Y. Hu, *Combinatorics and quotients of toric varieties*, Discrete Comput. Geom. 28 (2002), 151–174;
  numbering of arXiv:math/0004171v1.
- K. Matsuki, *Correction: A note on the factorization theorem of toric birational maps after Morelli
  and its toroidal extension*, Tohoku Math. J. 52 (2000), 629–631;
  items of arXiv:math/0006038v1.
- R. Morelli, *The birational geometry of toric varieties*, J. Algebraic Geom. 5 (1996), 751–782.
- F. Rohrer, *Completions of fans*, J. Geom. 100 (2011), 147–169; numbering of arXiv:1107.2483v2.
- H. Sumihiro, *Equivariant completion*, J. Math. Kyoto Univ. 14 (1974), 1–28.
- J. Włodarczyk, *Decomposition of birational toric maps in blow-ups and blow-downs*, Trans. Amer.
  Math. Soc. 349 (1997), 373–411.
- J. Włodarczyk, *Toroidal varieties and the weak factorization theorem*, Invent. Math. 154 (2003),
  223–331; numbering of arXiv:math/9904076v5.
- J. Włodarczyk, *Simple constructive weak factorization*, in Algebraic geometry, Seattle 2005, Proc.
  Sympos. Pure Math. 80, Part 2, Amer. Math. Soc. (2009), 957–1004; numbering of arXiv:math/0601649v1.
