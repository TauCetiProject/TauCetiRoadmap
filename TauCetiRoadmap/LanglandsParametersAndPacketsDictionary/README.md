# Roadmap: Langlands parameters and packets, a dictionary

**Summary.** Research papers on the local and global Langlands programme state their theorems
through a common vocabulary: L-parameters valued in the L-group, their relevance to an inner form,
rigidified inner twists, component groups, L-packets, enhancements normalized by a Whittaker datum,
tempered parameters, and local and global Arthur parameters. This roadmap defines these objects for
a connected reductive group G over a local field F, archimedean or not and of any characteristic,
each at the generality the papers use, and gives every definition the basic theorems and the Checks
that pin down its meaning. A general assignment of parameters to representations and its
enhancement are data subject to stated axioms. For tame regular semisimple elliptic parameters
of unramified groups over p-adic fields, the dictionary identifies the enhancements with
DeBacker–Reeder packet members on each pure inner form. It proves that inertia and the
connected central character determine the parameter in this case.

Three general statements guide the dictionary. First, for nonarchimedean F, Frobenius-semisimple Weil–Deligne
parameters (ρ, N) with `Ad(ρ(w)) N = ‖w‖ N` and the parameters of `W_F × SL₂(ℂ)` that are
algebraic on `SL₂(ℂ)` give the same set of Ĝ-conjugacy classes; for `GLₙ` this is Tau Ceti's
Weil–Deligne parameter with its Frobenius-semisimplicity predicate. Second, if Kaletha's profinite
group u is attached to a local field F of characteristic zero, then `H¹(Γ, u) = 0` and
`H²(Γ, u)` is `ℤ̂` for F nonarchimedean and `ℤ/2` for `F = ℝ`; this makes rigid inner twists
canonical, and Kaletha's duality pairs their classes with the components of the preimage, in the
centre of the dual of `G/Z`, of the Galois invariants of the centre of Ĝ. Third, a continuous
parameter of `W_F` into the L-group is essentially tempered exactly when a twist by a continuous
cocycle with values in the centre of Ĝ makes it tempered.

Its nearest neighbours are these. ReductiveGroupsPartII provides the dual group and the L-group
over `ℤ`, and ReductiveGroups the inner twists of a connected reductive group over any field;
ClassFieldTheory and Tau Ceti provide the Weil groups of all local fields with the arithmetic
Artin map; EndoscopicTransferAndUnitaryTraceComparison provides nonabelian Galois cohomology,
Tate–Nakayama for tori and Kottwitz's map, and states the classifications of packets that this
vocabulary describes; BunGAndNewtonStrata provides the Kottwitz set `B(G)` of a nonarchimedean
local field with its basic classes. LanglandsParameterStacks, which studies moduli of parameters
with ℓ-adic coefficients, is compared with, not restated.

Layer 0 fixes the Weil group, its norm and the complex L-group with its semisimple elements.
Layer 1 identifies L-groups along inner twists and builds their three rigidifications (pure,
extended pure, rigid) with the characters of the dual centre that they define. Layer 2 builds
parabolic subgroups of the L-group and relevance. Layer 3 defines L-parameters in both forms and
the coefficient-general parameters. Layer 4 defines centralizers, the four component groups and
temperedness. Layer 5 defines Whittaker data, local Langlands assignments, L-packets and
enhancements. Layer 6 defines local Arthur parameters and Layer 7 the formal global Arthur
parameters of quasi-split classical groups. Layer 8 applies Layers 0–5 to tame inertia and
the DeBacker–Reeder packet labels. SmoothRepresentationsOfLocalGroups supplies the representations.

## How to read the build

Layers are in build order; each section ends with a *Needs:* line naming exactly what its statement
and its proof route use. Layers 0, 2, 3 and 4 hold over every local field. In Layer 1 the pure and
extended pure inner twists hold over every local field and the rigid ones over local fields of
characteristic zero, which is Kaletha's setting. Layer 5 inherits the hypotheses of the
rigidification it uses. Layer 7 is global, over number fields. Section 8.1 works in both characteristics. Sections 8.2–8.6 take finite extensions of ℚ_p. Section 8.1
includes an illustrative Lean predicate for the Frobenius relation. Other proposed names
are given in prose. The headline theorems are not statable against the pinned libraries, which
have neither the L-group nor Kaletha's group u, so `Suggested.lean` declares nothing and says in
its docstring what each headline lacks.

## Conventions

**Local fields and Weil groups.** F is a local field: `ℝ`, `ℂ`, or a nonarchimedean local field of
any characteristic, with residue field of cardinality q. `F^sep` is a separable closure,
`Γ = Γ_F = Gal(F^sep/F)`, and `W_F` the Weil group with its continuous map to `Γ_F`: Tau Ceti's
`TauCeti.ClassFieldTheory.WeilGroup` with `TauCeti.ClassFieldTheory.weilToAbsolute` for
nonarchimedean F, `TauCeti.ClassFieldTheory.WeilGroupReal` (the group `ℂˣ ∪ jℂˣ`) with its
quotient by `ℂˣ` for `ℝ`, and `TauCeti.ClassFieldTheory.WeilGroupComplex = ℂˣ` for `ℂ`. The degree
`TauCeti.ClassFieldTheory.weilDegree` gives arithmetic Frobenius lifts degree 1.

**The norm on `W_F`.** `‖w‖ = q^{deg w}` for nonarchimedean F; `‖w‖ = |N(w)|` on `W_ℝ`, where
`N : W_ℝ → ℝˣ` is the norm (`z ↦ |z|²`, `j ↦ −1`); `‖z‖ = |z|²` on `W_ℂ`. Thus
`‖Fr_arith‖ = q` and a geometric Frobenius has norm `q⁻¹`, as in Gross–Reeder and Haines.
Tau Ceti's Artin map is arithmetic (`TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`:
the degree of `Art(x)` is the normalized valuation of x), so `‖Art(x)‖ = |x|_F⁻¹`. Witness: for
`F = ℚ₃` and a uniformizer `ϖ = 3`, `‖Art(3)‖ = 3` while `|3|_F = 1/3`; the plausible wrong norm
`|Art⁻¹(w)|_F` gives `1/3` on arithmetic Frobenius and reverses every Weil–Deligne relation below.

**Characters of `W_F` and of `Fˣ`.** A continuous character χ of `Fˣ` corresponds to the character
`χ ∘ Art⁻¹` of `W_F` through Tau Ceti's `TauCeti.ClassFieldTheory.localWeilArtinEquiv`
(characteristic 0) or the norm isomorphism of `W_ℝ^ab` with `ℝˣ`. An unramified χ with
`χ(ϖ) = z` gives value `z` at arithmetic Frobenius; the geometric normalization of Haines §4 gives
`z⁻¹`. At an infinite place of a number field the arithmetic global normalization composes the
archimedean identification with `x ↦ x⁻¹`: it sends x to the class that `W_ℝ^ab ≅ ℝˣ` (or
`W_ℂ = ℂˣ`) sends to `x⁻¹`, as the last Check of §0.1 computes; §7.3 uses it.

**Dual group and L-group.** Ĝ is the pinned dual group of ReductiveGroupsPartII §RG2.5.1 over `ℤ`,
taken over `ℂ`, with the pinned Galois action `μ̂_G`; `Ĝ(ℂ)` carries Tau Ceti's point topology
(`TauCeti.PointTopology.instTopologicalSpaceWithConv`), a topological group by
`TauCeti.PointTopology.isTopologicalGroup`. The L-group is the Weil form
`ᴸG = Ĝ(ℂ) ⋊ W_F` of ReductiveGroupsPartII §RG2.5.2 (*l-group*, `WeilLGroup` there) with the product
topology, and `pr : ᴸG → W_F` its projection. For a finite Galois `K/F` through which `μ̂_G` factors,
`ᴸG_K = Ĝ ⋊ Gal(K/F)` is the finite form, an affine algebraic group over `ℂ` with identity
component Ĝ.

**Parameters.** `L_F = W_F × SL₂(ℂ)` for nonarchimedean F and `L_F = W_F` for archimedean F.
Write `d(w) = diag(‖w‖^{1/2}, ‖w‖^{−1/2}) ∈ SL₂(ℂ)` with positive square roots, and
`e = [[0,1],[0,0]]`. A parameter is identified with the 1-cocycle given by its Ĝ-coordinate
(the section equivalence of LanglandsParameterStacks §0.1). Conjugation is by `Ĝ(ℂ)` acting on the
first coordinate.

**Cocycles and twisting.** A 1-cocycle satisfies `z(στ) = z(σ) σ(z(τ))`; `b` and `g b σ(g)⁻¹` are
equivalent. An inner twist is an `F^sep`-isomorphism `ψ : G → G'` with `ψ⁻¹ ∘ σ(ψ)` inner for all
σ, and the twisted action on `G(F^sep)` by a cocycle z is `σ_z(g) = z(σ) σ(g) z(σ)⁻¹`.

**Representations.** For nonarchimedean F, `Irr(G(F))` is the set of isomorphism classes of
irreducible smooth complex representations (SmoothRepresentationsOfLocalGroups SR.0.4); for
archimedean F it is `IrrAdmissible(G)` of AutomorphicFormsOnReductiveGroups §2.4, the irreducible
Harish-Chandra modules.

**Characteristic.** Everything except §§1.6–1.8, the rigid part of §1.9, and the rigid cases of
§§4.1 and 5.3 holds in every characteristic. Rigid inner twists are Kaletha's and are defined over
local fields of characteristic zero.

## Layer 0: Weil groups, the norm and the complex L-group

The interface between the Weil groups of the library and the L-group, fixed once so that every later
sign is the same.

### 0.1 The Weil datum of a local field

Define the local Weil datum of F as the triple consisting of `W_F`, its continuous map to `Γ_F`
(for `ℝ` the quotient map `W_ℝ → W_ℝ/ℂˣ ≅ Gal(ℂ/ℝ)`, for `ℂ` the trivial map), and the norm
`‖·‖ : W_F → ℝ_{>0}` of the Conventions (Haines, §4, p. 9; Gross–Reeder, §2, p. 6).

- The norm is a continuous homomorphism; it is trivial on inertia for nonarchimedean F
  (`TauCeti.ClassFieldTheory.ker_weilDegree`) and on the unit circle of `ℂˣ`.
- For nonarchimedean F of characteristic 0, `‖Art(x)‖ = |x|_F⁻¹` for every `x ∈ Fˣ`; in every
  characteristic the same holds through `TauCeti.ClassFieldTheory.weilArtinMap`.
- On `W_ℝ` the norm restricts on `W_ℂ = ℂˣ` to the norm of `W_ℂ`.

*Needs:* Tau Ceti `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilToAbsolute`,
`TauCeti.ClassFieldTheory.weilDegree`, `TauCeti.ClassFieldTheory.ker_weilDegree`,
`TauCeti.ClassFieldTheory.weilArtinMap`, `TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`,
`TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.normHom`,
`TauCeti.ClassFieldTheory.WeilGroupReal.includeComplex`, `TauCeti.ClassFieldTheory.WeilGroupComplex`;
ClassFieldTheory Layer 9.

**Checks.**

- An arithmetic Frobenius lift has norm `q`, a geometric one `q⁻¹`; for `F = ℚ₂` these are `2` and
  `1/2`.
- On `W_ℝ`, `‖2‖ = 4` (the normalized absolute value of `ℂ` is `|z|²`), `‖j‖ = 1` although
  `N(j) = −1`, and `‖j·2‖ = 4`.
- Non-example: `w ↦ |Art⁻¹(w)|_F` for the arithmetic Artin map takes the value `q⁻¹` at arithmetic
  Frobenius, so it is the inverse of the norm used here.
- At a real place of a number field the norm of `W_ℝ` is `|·|_ℝ` composed with `N : W_ℝ → ℝˣ`,
  which induces `W_ℝ^ab ≅ ℝˣ`; its inverse is the real component of the geometric global reciprocity
  map, which sends uniformizers to geometric Frobenius elements. The arithmetic one, whose
  nonarchimedean components are the arithmetic Artin maps, sends `x ∈ ℝˣ` to
  the class on which N takes the value `x⁻¹`, so that `‖·‖` corresponds to `|·|_v⁻¹` at every place.
  Witness: the principal idele `2 ∈ ℚˣ` has trivial image under a reciprocity map on `𝔸_ℚˣ/ℚˣ`, and
  the norms of the images of its components are `2` at `p = 2`, `1` at odd p and `1/2` at the real
  place, with product 1. Pairing the arithmetic Artin maps with the class on which N takes the value
  x would give `2` at the real place and the product 4, so that pairing is the family of components
  of no reciprocity map (§7.3).

### 0.2 The Langlands group and the Weil–Deligne group

Define `L_F` as in the Conventions and the embedding `ι_F : W_F → L_F`, `w ↦ (w, d(w))` (the
identity for archimedean F). For nonarchimedean F define the Weil–Deligne group `W_F ⋉ ℂ` with
`w z w⁻¹ = ‖w‖ z` (Haines, §4, p. 9, for the Weil–Deligne group, and §5.1, p. 10, for `ι_F`).

- `ι_F` is a continuous homomorphism, because `d` is the composite of the norm with a homomorphism
  `ℝ_{>0} → SL₂(ℂ)`.
- For every algebraic homomorphism `η : SL₂(ℂ) → GL(V)`, `η(d(w))` acts on `dη(e)` by
  `Ad(η(d(w))) dη(e) = ‖w‖ dη(e)`.

*Needs:* §0.1; Tau Ceti `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`;
Mathlib `Matrix.SpecialLinearGroup`.

**Checks.**

- For `q = 3` and arithmetic Frobenius Fr, `d(Fr) = diag(√3, 1/√3)` and
  `Ad(d(Fr)) e = 3e = ‖Fr‖ e`; the opposite choice `diag(‖w‖^{−1/2}, ‖w‖^{1/2})` gives `e/3` and
  fails the relation.
- On inertia `d` is the identity.

### 0.3 The complex L-group and its finite forms

Construct `ᴸG = Ĝ(ℂ) ⋊ W_F` as a topological group, with `W_F` acting through `W_F → Γ_F` and
`μ̂_G`, and for each finite Galois `K/F` splitting the action the continuous homomorphism
`ᴸG → ᴸG_K(ℂ)` (ReductiveGroupsPartII §RG2.5.2, *l-group*; Kaletha, *Rigid inner forms*, §2, p. 9).

- The action of `W_F` on `Ĝ(ℂ)` is continuous, because it factors through the finite discrete
  group `Gal(K/F)` (ReductiveGroupsPartII §RG2.5.1, `galoisActionOnPoints_finite` there).
- `ᴸG` is a topological group, `pr` is continuous and open, and `Ĝ(ℂ)` is closed and normal.
- For `K ⊂ K'` the maps to `ᴸG_{K'}` and `ᴸG_K` are compatible and the transition map is a
  morphism of algebraic groups with finite kernel.

*Needs:* §0.1; ReductiveGroupsPartII §RG2.5.1 (*langlands-dual-group*, *galois-action-on-dual-group*),
§RG2.5.2 (*l-group*); Tau Ceti `TauCeti.PointTopology.instTopologicalSpaceWithConv`,
`TauCeti.PointTopology.isTopologicalGroup`; Mathlib `SemidirectProduct`.

**Checks.**

- For `GLₙ`, `ᴸG = GLₙ(ℂ) × W_F` as topological groups.
- For the norm-one torus `U(1)` of `ℂ/ℝ`, `Ĝ(ℂ) = ℂˣ` and `j` acts by `z ↦ z⁻¹`; the section does
  not commute with `Ĝ(ℂ)`, so `ᴸG` is not a direct product.

### 0.4 Semisimple elements of the L-group

Define an element `x ∈ ᴸG` to be semisimple if its image in `ᴸG_K(ℂ)` is semisimple, that is, equal
to its semisimple part in Tau Ceti's multiplicative Jordan decomposition
`TauCeti.HopfAlgebra.Point.jordanDecomposition` (Borel, *Automorphic L-functions*, §8;
Haines, §4, p. 9).

- The definition does not depend on K: for `K ⊂ K'` the transition map preserves semisimplicity,
  and reflects it because its kernel is finite and a unipotent element of finite order over `ℂ` is
  trivial.
- Semisimplicity is invariant under conjugation in `ᴸG`.

*Needs:* §0.3; Tau Ceti `TauCeti.HopfAlgebra.Point.jordanDecomposition`,
`TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique`; ReductiveGroups §4.1.

**Checks.**

- For split G, `(g, w)` is semisimple exactly when `g ∈ Ĝ(ℂ)` is.
- For `GL₂`, `([[1,1],[0,1]], Fr)` is not semisimple, while `(1, w)` is semisimple for every w,
  its image in `ᴸG_K` having finite order.

### Examples

For `GLₙ` the whole layer reduces to `GLₙ(ℂ) × W_F` with the norm of the Conventions; for the
unitary groups of a quadratic extension the Galois action is the transpose-inverse involution of
ReductiveGroupsPartII §RG2.5.1, check *galoisAction_unitary*.

### Dependencies

ClassFieldTheory Layer 9 and Tau Ceti's Weil groups; ReductiveGroupsPartII §§RG2.5.1–RG2.5.2; Tau
Ceti point topology and Jordan decomposition.

## Layer 1: inner twists and their rigidifications

Inner forms share the L-group but have too many automorphisms to index packets. The layer builds
the three rigidifications that papers use and the characters of the dual centre attached to them.

### 1.1 Inner twists and the identification of L-groups

Inner twists of a connected reductive group over an arbitrary field, their classification by
`H¹(F, G_ad)` and the quasi-split inner form are those of ReductiveGroups §9D.10. Prove that an
inner twist `ψ : G → G'` over a local field induces a Γ-equivariant isomorphism of based root data
`Ψ₀(ψ) : Ψ₀(G) ≅ Ψ₀(G')`, unchanged when ψ is replaced by `ψ ∘ Ad(g)` with `g ∈ G_ad(F^sep)`,
hence an identification `ᴸG = ᴸG'` over `W_F` canonical up to conjugation by `Ĝ(ℂ)`; for an
equivalence `f : (G', ψ) → (G'', ψ')` of ReductiveGroups §9D.10, `Ψ₀(ψ') = Ψ₀(f) ∘ Ψ₀(ψ)`
(Kaletha, *Rigid inner forms*, §1, p. 2).

- An inner automorphism acts trivially on the based root datum, so ψ and `ψ ∘ Ad(g)` induce the
  same isomorphism; an equivalence f has `ψ'⁻¹ ∘ f ∘ ψ = Ad(g)`, so `ψ' = f ∘ ψ ∘ Ad(g)⁻¹` and the
  isomorphism of `ψ'` is that of ψ followed by `Ψ₀(f)`, which is not the identity when `G'' = G'`
  and f is not inner.
- The identification is compatible with composition of inner twists.

*Needs:* ReductiveGroups §9D.10 (inner twists over an arbitrary field); ReductiveGroups §7.2;
ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*) and §RG2.5.2
(*l-group-change-of-pinning*).

**Checks.**

- `GL₂` and `D^×`, for D the quaternion division algebra over a p-adic field, have the same L-group
  `GL₂(ℂ) × W_F`.
- The unitary group of a quadratic extension is not an inner twist of `GLₙ`, `n ≥ 1`: the Galois
  actions on `Ψ₀` differ (for `n = 1` the norm-one torus has Galois acting by `−1` on its
  characters), so the L-groups differ.
- Equivalent inner twists can induce different isomorphisms: for `G = G' = G_m`, `ψ = id` and
  `ψ' = (x ↦ x⁻¹)` are both defined over F and equivalent through `f = ψ'`, yet they induce `+1` and
  `−1` on `X^*(G_m) = ℤ`, and `Ψ₀(f) = −1` carries one to the other. For `GL₃`, `ψ = id` and
  `ψ' = (g ↦ ᵗg⁻¹)` the induced maps on `X^*(T) = ℤ³` are `(a, b, c) ↦ (a, b, c)` and
  `(a, b, c) ↦ (−c, −b, −a)`, and the two identifications of `ᴸG'` with `GL₃(ℂ) × W_F` differ by
  the outer automorphism, which sends a parameter to its dual: a reading in which the isomorphism
  depends only on the class of ψ would identify each parameter with its dual.

### 1.2 Pure inner twists

Define a pure inner twist of G as a triple `(G', ψ, z)` with ψ an inner twist and
`z ∈ Z¹(Γ, G(F^sep))` such that `ψ⁻¹ ∘ σ(ψ) = Ad(z(σ))` for all σ; an isomorphism
`(G'₁, ψ₁, z₁) → (G'₂, ψ₂, z₂)` is a pair `(f, g)` with `g ∈ G(F^sep)`, `z₂(σ) = g z₁(σ) σ(g)⁻¹`
and `f ∘ ψ₁ = ψ₂ ∘ Ad(g)`, f an F-isomorphism (Kaletha, *Rigid inner forms*, §1, p. 2, and §5.1,
pp. 28–29; Gan–Gross–Prasad, §9, p. 30).

- Isomorphism classes of pure inner twists are in bijection with `H¹(F, G)`.
- Every automorphism of a pure inner twist is conjugation by an element of `G'(F)`
  (Kaletha, *Rigid inner forms*, Fact 5.1, p. 28).
- The forgetful map to inner twists is `H¹(F, G) → H¹(F, G_ad)`.
- Here `H¹(F, H) = H¹(Γ, H(F^sep))` is the nonabelian cohomology of
  EndoscopicTransferAndUnitaryTraceComparison §1.1, Γ acting on the discrete group `H(F^sep)`; for
  `H = G_ad` it is the set that classifies inner twists in ReductiveGroups §9D.10, which identifies
  torsor classes with these Galois cocycles.

*Needs:* §1.1; EndoscopicTransferAndUnitaryTraceComparison §1.1 (nonabelian `H¹` and twisting);
ReductiveGroups §9D.10 (inner twists over an arbitrary field).

**Checks.**

- Over a p-adic field `H¹(F, GL₂) = 1`, so `D^×` is an inner form of `GL₂` that is not a pure inner
  form; likewise `H¹(F, SL₂) = 1`, so `SL₁(D)` is not a pure inner form of `SL₂`.
- For `PGL₂` both inner forms are pure: `H¹(F, PGL₂) → H¹(F, PGL₂)` is the identity of a two-element
  set.
- For `U(1)` over `ℝ`, `H¹(ℝ, U(1)) = ℤ/2`: two pure inner twists with the same group.

### 1.3 Extended pure inner twists over a nonarchimedean field

Let F be nonarchimedean, `F^nr` its maximal unramified extension, `F̆` the completion of `F^nr`
and σ the arithmetic Frobenius. Define an extended pure inner twist of G as a triple `(G', ψ, b)`
with `b ∈ G(F^nr)` basic in the sense of BunGAndNewtonStrata §1.18 and `ψ : G_{F^nr} → G'_{F^nr}`
an isomorphism with `ψ⁻¹ ∘ σ(ψ) = Ad(b)`; isomorphisms are pairs `(f, g)` with `g ∈ G(F̆)`,
`b₂ = g b₁ σ(g)⁻¹` and `f ∘ ψ₁ = ψ₂ ∘ Ad(g)` over `F̆`, f an F-isomorphism `G'₁ → G'₂`
(Hansen–Kaletha–Weinstein, §2.1–2.2, pp. 9–10; Kaletha, *Rigid inner forms vs isocrystals*,
§3.1, p. 5, and §4, p. 12). The conjugator ranges over `G(F̆)`, as in the σ-conjugacy defining
`B(G)` in BunGAndNewtonStrata §0.6.

- ψ extends to an inner twist over `F^sep`; `G'` is isomorphic to the σ-centralizer `J_b` of
  BunGAndNewtonStrata §1.13.
- For `g ∈ G(F̆)` with `b₂ = g b₁ σ(g)⁻¹`, the `F̆`-isomorphism `ψ₂ ∘ Ad(g) ∘ ψ₁⁻¹` is fixed by σ,
  hence defined over F because `F̆^σ = F`: every such g is part of exactly one isomorphism.
- Every automorphism `(f, g)` of an extended pure inner twist has `g ∈ J_b(F)` and f equal to
  conjugation by `ψ(g) ∈ G'(F)`.
- Isomorphism classes of extended pure inner twists are in bijection with `B(G)_basic`, the inverse
  using decent representatives (BunGAndNewtonStrata §1.12) and `J_b`.
- A pure inner twist gives an extended pure one: a class of `H¹(F, G)` is inflated from
  `H¹(Gal(F^nr/F), G(F^nr))` by Steinberg's theorem, and `z ↦ z(σ)` lands in the basic classes
  with Newton point 0 (Kottwitz, *B(G) for all local and global fields*, §1.3.3, p. 3).
- If `Z(G)` is a torus, every inner twist underlies an extended pure one (BunGAndNewtonStrata
  §1.44). In characteristic p a connected centre need not be a torus (`μ_p` is connected), and
  connectedness alone does not suffice (second Check below).

*Needs:* §1.1; §1.2; BunGAndNewtonStrata §0.6, §1.11, §1.12, §1.13, §1.18, §1.44;
ReductiveGroupsPartII §RG2.1.1 (*steinberg-quasi-split*).

**Checks.**

- For `GL₂` and b the simple isocrystal of slope `1/2`, `J_b = D^×` (BunGAndNewtonStrata §1.13), so
  `D^×` underlies an extended pure inner twist of `GL₂` though not a pure one.
- For `SL₂`, `B(SL₂)_basic ≅ π₁(SL₂)_Γ = 0`, so `SL₁(D)` underlies no extended pure inner twist of
  `SL₂`: the centre `μ₂` of `SL₂` is not a torus. Over `F = 𝔽₂((t))` this centre is connected
  (its coordinate ring `F[x]/(x − 1)²` has one point) while `H¹(F, PGL₂)` still has two elements
  and `B(SL₂)_basic` one, so a hypothesis "`Z(G)` connected" would make the bullet above false.
- For `G = G_m` over `ℚ₃`, `ψ = id` and `b₁ = 1`, `b₂ = 4`: both have valuation 0, hence the same
  class in `B(G_m) = ℤ`, and Lang's theorem on `O_F̆ˣ` gives `g ∈ O_F̆ˣ` with `g σ(g)⁻¹ = 4`, so the
  two triples are isomorphic. A definition with conjugators in `G(F^nr)` would separate them: such a
  g lies in an unramified `F_n`, and `N_{F_n/F}` of `g σ(g)⁻¹ = 4` gives `4ⁿ = 1`, which is false.
- A basic b need not underlie any triple. For `GL₂` over `ℚ_p` and `b = [[1,1],[0,1]]`, Lang's
  theorem on `GL₂(O_F̆)` makes b σ-conjugate to 1, so b is basic; but ψ is defined over some
  unramified `F_n`, so `Ad(b σ(b) ⋯ σ^{n−1}(b)) = ψ⁻¹ ∘ σⁿ(ψ)` is the identity, and here that is
  `Ad(bⁿ)` with `bⁿ = [[1,n],[0,1]]` not central. Triples exist only for b with
  `b σ(b) ⋯ σ^{n−1}(b)` central for some n, as for the decent basic b of Hansen–Kaletha–Weinstein,
  §2.2, p. 9, which are the representatives the classification by `B(G)_basic` uses.

### 1.4 The Kottwitz set of an archimedean field

Let F be `ℝ` or `ℂ` and G a linear algebraic group over F. Define an algebraic 1-cocycle of `W_F`
in `G(ℂ)` as a pair `(ν, x)` of a cocharacter `ν : G_m → G_ℂ` and a 1-cocycle `x` of `W_F` in
`G(ℂ)` (through `W_F → Γ`) with `x(z) = ν(z)` for `z ∈ ℂˣ` and `Ad(x(w)) ∘ σ(ν) = ν` when w maps to
σ; define `B(F, G)` as the quotient by `G(ℂ)`, the Newton map `(ν, x) ↦ ν`, the basic subset (ν
factors through `Z(G)`), and for a basic class the inner form `J_b` (Kottwitz, *B(G) for all local
and global fields*, §§2.3–2.7, pp. 8–9, §10.2, p. 46, and Definition 10.2, p. 48).

- `H¹(F, G)` embeds in `B(F, G)` as the kernel of the Newton map; for a torus T,
  `B(F, T) ≅ X_*(T)_Γ` (Kottwitz, §1.3.3, p. 3, and (1.3), p. 2).
- For a central torus `Z ⊂ G'` with quotient G, `B(F, G') → B(F, G)` is surjective and maps basic
  classes onto basic classes (Kottwitz, Proposition 10.4, p. 50).
- For connected reductive G there is a natural map `κ_G : B(F, G)_basic → π₁(G)_Γ`
  (Kottwitz, §11.5, p. 53); for `F = ℂ`, `B(ℂ, G)_basic = X_*(C(G))` with `C(G)` the maximal central
  torus (Kottwitz, §13.4, p. 66).

*Needs:* §0.1; Tau Ceti `TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.j`;
EndoscopicTransferAndUnitaryTraceComparison §1.1 and §1.2 (Tate–Nakayama for tori);
ReductiveGroupsPartII §RG2.1.5 (`π₁(G)`); ReductiveGroups §4.3.

**Checks.**

- `B(ℝ, G_m) ≅ X_*(G_m)_Γ = ℤ`, while `H¹(ℝ, G_m) = 0`. An algebraic cocycle `(z ↦ z^m, x)` exists
  only for even m, because `x(j)·σ(x(j)) = |x(j)|²` is positive and must equal `ν(−1) = (−1)^m`;
  a definition that dropped the condition `x(z) = ν(z)` would admit every m.
- For `U(1)` of `ℂ/ℝ`, `X_*(T)_Γ = ℤ/2` and every class has Newton point 0: `B(ℝ, U(1)) = H¹(ℝ, U(1))`.
- For `GL₂` over `ℝ`, `b = (z ↦ zI, j ↦ J)` with `J = [[0,1],[−1,0]]` is a basic algebraic cocycle
  (`J·σ(J) = J² = −I = ν(−1)`), and `J_b(ℝ)` is the group `ℍˣ` of the Hamilton quaternions, while
  `H¹(ℝ, GL₂) = 1`.

### 1.5 Extended pure inner twists over an archimedean field

For F archimedean define an extended pure inner twist of G as a triple `(G', ψ, b)` with b a basic
algebraic 1-cocycle of §1.4 and ψ an inner twist with `ψ⁻¹ ∘ σ(ψ) = Ad(x(w))` whenever w maps to σ;
isomorphisms as in §1.3 with `g ∈ G(ℂ)`. This is the archimedean analogue of the definition of
Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 12, which is made over p-adic fields: the
algebraic 1-cocycles of Kottwitz, §§2.3–2.6, pp. 8–9, take the place of isocrystals.

- Isomorphism classes are in bijection with `B(F, G)_basic`; `G' ≅ J_b`.
- Every automorphism is conjugation by an element of `G'(F)`, the stabilizer `J_b(F)` of b
  (Kottwitz, §2.6, p. 9).
- Pure inner twists are the extended pure ones with Newton point 0.

*Needs:* §1.1; §1.2; §1.4.

**Checks.**

- The class of §1.4 makes `ℍˣ` an extended pure inner twist of `GL₂` over `ℝ`, the archimedean
  analogue of `D^×` in §1.3.

### 1.6 Kaletha's profinite group u and the canonical class

Let F be a local field of characteristic 0. For finite Galois `E/F` and `n ≥ 1` let
`u_{E/F,n} = Res_{E/F} μ_n / μ_n`, with the transition maps of Kaletha, (3.2), and
`u = lim u_{E/F,n}`, a profinite group with continuous Γ-action. Prove `H¹(Γ, u) = 0` and
`H²(Γ, u) ≅ ℤ̂` for F nonarchimedean, `ℤ/2` for `F = ℝ` and `0` for `F = ℂ`; let ξ be the class of
`−1`, and fix an extension `1 → u → W → Γ → 1` of class ξ, unique up to isomorphism, its automorphisms
over both ends being conjugations by `u` (Kaletha, *Rigid inner forms*, §3.1, Theorem 3.1,
pp. 10–11, and §3.2, p. 12).

- Proof route: cohomology commutes with the inverse limit of the finite modules `u_{E/F,n}`
  (Tate's theorem); local duality computes `H²(Γ, u_{E/F,n}) ≅ ℤ/(n, [E:F])`; for `H¹`, Shapiro's
  lemma identifies `H¹(Γ, Res_{E/F}μ_n)` with `Eˣ/Eˣⁿ`, and norm groups of large extensions lie in
  `n`-th powers by local existence.
- `Hom(u_{E/F,n}, Z)^Γ ≅ Hom(μ_n, Z)^{N_{E/F}}` for finite multiplicative Z split over E, where
  `Gal(E/F)` acts on `Hom(μ_n, Z)` and the superscript denotes the kernel of the norm `N_{E/F}` on
  `Hom(μ_n, Z)` (Kaletha, (3.3), p. 10).

*Needs:* ArithmeticGaloisDuality §R02.1.2 (Tate's inverse-limit theorem), §R02.1.5 (continuous
extensions classified by `H²`, automorphisms by `Z¹`), §R02.4.2 (local terms, archimedean included);
ClassFieldTheory Layers 5 and 8 (local duality, local existence); ProfiniteCohomology Layer 7
(Shapiro's lemma); ReductiveGroups §9D.1 (groups of multiplicative type); Tau Ceti
`TauCeti.NormTorus.diagonalRootsOfUnity` (the diagonal `μ_n(R)` in `μ_n(E ⊗_F R)`, the subgroup
by which one level is a quotient of abstract groups) and `TauCeti.zHat` (the profinite integers);
Mathlib `continuousCohomology`.

**Checks.**

- For F p-adic and `Z = μ₂`, `Hom(u, μ₂)^Γ = ℤ/2`: for `[E:F]` even the norm kills
  `Hom(μ_n, μ₂) = ℤ/2`.
- For `F = ℂ` the only finite Galois extension is `ℂ` itself and `u_{ℂ/ℂ,n} = μ_n/μ_n = 1`, so
  `u = 1` and `W = Γ = 1`, in agreement with `H²(Γ, u) = 0`; hence `H¹(u → W, Z → G) = H¹(Γ, G) = 1`
  for every `[Z → G]` of §1.7 below: over `ℂ` the only rigid inner twist is the trivial one. Without
  the quotient by `μ_n`, u would be `lim μ_n = ℤ̂(1)`, which is not trivial.

### 1.7 Rigid inner twists

Let F be of characteristic 0, G an affine algebraic group and `Z ⊂ G` a finite central subgroup,
both over F. Define `Z¹(u → W, Z → G)` as the continuous 1-cocycles of W in `G(F^sep)` whose
restriction to u is an algebraic homomorphism `u → Z`, `H¹(u → W, Z → G)` its quotient by
`G(F^sep)`, and for connected reductive G a rigid inner twist realized by Z as a pair `(ψ, z)` with
`ψ⁻¹ ∘ σ(ψ) = Ad(z̄(σ))`, z̄ the image of z in `Z¹(Γ, G_ad)`, with isomorphisms `(f, g)` as in §1.2
(Kaletha, *Rigid inner forms*, §3.2, p. 12, and §5.1, pp. 28–29).

- `H¹(u → W, Z → G)` is, up to canonical bijection, independent of the extension W of §1.6, and
  functorial in `[Z → G]`; for `Z ⊂ Z'` the transition map is injective.
- The inflation–restriction sequence
  `1 → H¹(Γ, G) → H¹(u → W, Z → G) → Hom(u, Z)^Γ → H²(Γ, G)` is exact, the last term taken only for
  commutative G (Kaletha, (3.5), p. 13, and Proposition 3.6, pp. 13–14).
- `H¹(u → W, Z → G)` is finite (Kaletha, Fact 3.4, p. 13); for a split torus S it is trivial
  (Proposition 3.5, p. 13).
- For `Z = Z(G_der)` the maps `H¹(u → W, Z → G) → H¹(Γ, G/Z) → H¹(Γ, G_ad)` are surjective, and
  bijective when F is p-adic and G split (Kaletha, Corollary 3.8, p. 15): every inner twist is
  rigidified.
- Isomorphism classes of rigid inner twists realized by Z are `H¹(u → W, Z → G)`; their
  automorphisms are conjugations by `G'(F)`; those realized by `Z = 1` are the pure inner twists
  (Kaletha, §5.1, pp. 28–29).

*Needs:* §1.1; §1.2; §1.6; EndoscopicTransferAndUnitaryTraceComparison §1.1, §1.9 (surjectivity from
a fundamental torus) and §1.11; ReductiveGroups §9D.10 (inner twists over an arbitrary field).

**Checks.**

- For `SL₂` over a p-adic field and `Z = μ₂`, `H¹(u → W, μ₂ → SL₂)` has two elements, mapping
  bijectively to `H¹(F, PGL₂)`: `SL₁(D)` is a rigid inner twist of `SL₂` though neither pure nor
  extended pure.
- For `Z = 1`, `H¹(u → W, 1 → G) = H¹(Γ, G)`.
- For `SL₂` over `ℝ` and `Z = μ₂`, the fibre over the nontrivial inner form `SU(2)` has two elements
  (Kaletha, Remark after Corollary 3.8, p. 15): over `ℝ` the bijectivity of the p-adic split case
  fails.

### 1.8 Duality for rigid inner twists

For `[Z → G]` with G connected reductive over F of characteristic 0, define
`H¹_sc(u → W, Z → G)` as the quotient of `H¹(u → W, Z → G)` by the relation in which `z₁` and `z₂`
are equivalent when `z₂ z₁⁻¹`, a cocycle with values in the twist `G₁` of G by the image of `z₁` in
`Z¹(Γ, G_ad)`, lies in the image of `Z¹(Γ, G_{1,sc})`, `G_{1,sc}` the simply connected cover of the
derived group of `G₁` (Kaletha, *Rigid inner forms*, §3.4, pp. 15–16). Define Kaletha's functor
`Ȳ_{+,tor}` on pairs `[Z → G]`: for a torus S split by a finite Galois `E/F`, with I the augmentation
ideal of `ℤ[Gal(E/F)]`, it is the torsion subgroup of `X_*(S/Z)/I·X_*(S)`, equivalently the kernel of
the norm on `X_*(S/Z)` modulo `I·X_*(S)` (Kaletha, Fact 4.1, p. 17); for reductive G it is the limit
over the maximal tori S of G, along the conjugation isomorphisms of Kaletha's Lemma 4.2, of the
colimit over E of the kernel of the norm on `X_*(S/Z)/X_*(S_sc)` modulo `I·(X_*(S)/X_*(S_sc))`,
`S_sc` the preimage of S in `G_sc` (Kaletha, §4.1, pp. 16–18). Prove that there is a unique
isomorphism `Ȳ_{+,tor} → H¹_sc(u → W)` extending the Tate–Nakayama isomorphism of tori and
lifting the map to `Hom(u, Z)^Γ`, and define the pairing
`H¹(u → W, Z → G) × π₀(Z(Ĝ̄)⁺) → ℚ/ℤ`, where `Ĝ̄` is the dual of `G/Z` and `Z(Ĝ̄)⁺` the preimage of
`Z(Ĝ)^Γ`, through `H¹ → H¹_sc ≅ Ȳ_{+,tor}` and the embedding `Ȳ_{+,tor} → π₀(Z(Ĝ̄)⁺)^D` into the
Pontryagin dual (Kaletha, *Rigid inner forms*, §4.1, pp. 16–18, Theorem 4.8, p. 24, Theorem 4.11,
p. 26, Proposition 5.3, p. 33, Corollary 5.4, p. 34).

- `H¹ → H¹_sc` is surjective, and bijective when F is p-adic (Kneser's theorem) or G is a torus
  (`G_sc = 1`); its fibre over the base point is the image of `H¹(F, G_sc)`.
- The map `H¹_sc(u → W, Z → G) → π₀(Z(Ĝ̄)⁺)^D` is injective; it is bijective when F is p-adic or G a
  torus, and for `F = ℝ` its image is the set of characters killing the image of the norm
  `N_{ℂ/ℝ}` on `Z(Ĝ̄)` (Kaletha, Proposition 5.3, p. 33). Hence on `H¹(u → W, Z → G)` the left
  kernel of the pairing is the image of `H¹(F, G_sc)`: trivial, and the pairing perfect, when F is
  p-adic or G a torus. This departs from the wording of Kaletha's Corollary 5.4, p. 34, which calls
  the left kernel trivial for every F: over `ℝ` that holds on `H¹_sc`, not on `H¹` (the `SU(2)` Check
  below).
- For `Z = 1` it is Kottwitz's pairing of EndoscopicTransferAndUnitaryTraceComparison §1.11.
- Proof route: the explicit cocycles of Kaletha §4.5–§4.6 use the unbalanced cup products of
  ArithmeticGaloisDuality §R02.1.5; the extension to reductive groups uses a fundamental maximal
  torus (Kaletha, Lemmas 4.9–4.10, pp. 25–26).

*Needs:* §1.7; EndoscopicTransferAndUnitaryTraceComparison §1.2, §1.9, §1.11;
ArithmeticGaloisDuality §R02.1.5 (unbalanced cochain products); ReductiveGroupsPartII §RG2.5.2
(*dual-centre-and-fundamental-group*, *dual-isogenies-and-products*).

**Checks.**

- For `SL₂` over a p-adic field with `Z = μ₂`, `Ĝ̄ = SL₂(ℂ)` and `π₀(Z(Ĝ̄)⁺) = μ₂`; the pairing
  identifies the two rigid inner twists of §1.7 with the two characters of `μ₂`.
- For a torus and `Z = 1` the isomorphism is the Tate–Nakayama isomorphism `X_*(S)_{Γ,tor} ≅ H¹(F, S)`.
- Non-example over `ℝ`: for `SU(2)` and `Z = 1`, `H¹(ℝ, SU(2))` has two elements while
  `Ĝ = PGL₂(ℂ)` has trivial centre, so both classes pair trivially and `H¹_sc` is a point: the left
  kernel on `H¹` is the image of `H¹(ℝ, SU(2))`, not trivial. For `SL₂` and `Z = μ₂` the three
  classes of §1.7 go onto the two characters of `π₀(Z(Ĝ̄)⁺) = μ₂`, the two classes over `SU(2)`
  becoming equal in `H¹_sc`.
- For `U(1)` of `ℂ/ℝ` and `Z = 1`, `Z(Ĝ̄) = ℂˣ` is connected while `Z(Ĝ̄)⁺ = Z(Ĝ)^Γ = {±1}` has two
  components, paired perfectly with `H¹(ℝ, U(1)) = ℤ/2`: reading `π₀(Z(Ĝ̄))` in place of
  `π₀(Z(Ĝ̄)⁺)` would lose the nontrivial class.

### 1.9 The characters of the dual centre attached to a rigidification

Define the central character of a rigidified inner twist: for a pure inner twist, the character of
`π₀(Z(Ĝ)^Γ)` given by Kottwitz's map of `[z]`; for an extended pure inner twist, the character
`λ_b` of `Z(Ĝ)^Γ` given by `κ([b]) ∈ π₁(G)_Γ = X^*(Z(Ĝ)^Γ)`; for a rigid inner twist realized by Z,
the character of `π₀(Z(Ĝ̄)⁺)` given by §1.8 (Kaletha, *Rigid inner forms*, §5.4, p. 41;
Hansen–Kaletha–Weinstein, §2.1, p. 9; Kaletha, *Rigid inner forms vs isocrystals*, §3.1, p. 6).

- For nonarchimedean F of any characteristic, the pure character is the restriction of κ along
  `H¹(F, G) → B(G)_basic` (§1.3) and is torsion; in characteristic 0 it agrees with Kottwitz's map
  of EndoscopicTransferAndUnitaryTraceComparison §1.11.
- `X^*(Z(Ĝ)^Γ) = π₁(G)_Γ`, because `X^*(Z(Ĝ)) = π₁(G)` Γ-equivariantly and the characters of the
  invariants of a diagonalizable group are the coinvariants of its characters.

*Needs:* §1.2; §1.3; §1.4; §1.5; §1.8; BunGAndNewtonStrata §1.11, §1.18;
EndoscopicTransferAndUnitaryTraceComparison §1.11; ReductiveGroupsPartII §RG2.5.2
(*dual-centre-and-fundamental-group*); ReductiveGroups §9D.1.

**Checks.**

- For `GL₂` and the slope-`1/2` class, `κ = 1 ∈ π₁(GL₂)_Γ = ℤ` gives the identity character of
  `Z(Ĝ)^Γ = ℂˣ`.
- For `PGL₂` over a p-adic field, `Z(Ĝ)^Γ = μ₂ ⊂ SL₂(ℂ)` and the nontrivial pure inner twist gives
  its nontrivial character.

### Examples

The running examples are `GL₂` with `D^×` (extended pure, not pure), `SL₂` with `SL₁(D)` (rigid
only), `PGL₂` (all pure) and `GL₂` over `ℝ` with `ℍˣ`.

### Dependencies

ReductiveGroups §§9D.1, 9D.10; EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2, 1.9, 1.11;
BunGAndNewtonStrata §§0.6, 1.11–1.13, 1.18, 1.44; ArithmeticGaloisDuality §§R02.1.2, R02.1.5,
R02.4.2; ClassFieldTheory Layers 5 and 8; ProfiniteCohomology Layer 7; ReductiveGroupsPartII
§§RG2.1.1, RG2.1.5, RG2.5.

## Layer 2: parabolic subgroups of the L-group and relevance

A parameter is relevant to an inner form when every parabolic of the L-group with a Levi containing
its image corresponds to a rational parabolic of the inner form.

### 2.1 Parabolic and Levi subgroups of the L-group

Define a parabolic subgroup of `ᴸG` as a closed subgroup P with `pr(P) = W_F` whose identity part
`P° = P ∩ Ĝ(ℂ)` is a parabolic subgroup of Ĝ and with `P = N_{ᴸG}(P°)`; a Levi subgroup of P is
`N_P(M°)` for a Levi subgroup `M°` of `P°` such that `N_P(M°) → W_F` is surjective. For a
Galois-stable subset J of the simple roots of the pinning, the standard parabolic is
`P_J = P̂_J ⋊ W_F` with standard Levi `ᴸM_J`, the subgroup `LLevi` of ReductiveGroupsPartII
§RG2.5.2 (Borel, *Automorphic L-functions*, §3; Kaletha, *Rigid inner forms*, proof of Lemma 5.7,
p. 45).

*Needs:* §0.3; ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*); ReductiveGroups §7.3.

### 2.2 Standard representatives of parabolics

Prove that every parabolic subgroup of `ᴸG` is `Ĝ(ℂ)`-conjugate to exactly one standard parabolic
`P_J`, J Galois-stable, and that every Levi subgroup of `P_J` is `P̂_J`-conjugate to `ᴸM_J`
(Borel, §3).

- Proof route: conjugate `P°` to a standard `P̂_J`; an element `(g, w)` of P normalizes `P̂_J`, so
  `μ̂_G(w)` fixes the type J and `(1, w)` normalizes `P̂_J`; self-normalization of parabolics of Ĝ
  (FlagVarieties §3.2) gives `P = P̂_J ⋊ W_F`; uniqueness of J is uniqueness of the type of a
  parabolic of Ĝ over `ℂ` (FlagVarieties §3.1).

*Needs:* §2.1; FlagVarieties §3.1 (the type of a parabolic over an algebraically closed field, its
conjugacy invariance and uniqueness) and §3.2 (pointwise self-normalization); ReductiveGroups §7.3
(Levi complements); ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*).

**Checks.**

- For `GL₂` the standard parabolics are `B̂ × W_F` and `ᴸG`.
- For the quasi-split unitary group in three variables (Ĝ = `GL₃`, the Galois involution exchanging
  the two simple roots) the standard parabolics are `B̂ ⋊ W_F` and `ᴸG` only: `P̂_{α₁}` is not
  normalized by `(1, γ)`, so `P̂_{α₁} ⋊ W_F` is not a subgroup.

### 2.3 Relevant parabolics

Let `ψ : G* → G'` be an inner twist with `G*` quasi-split, identifying `ᴸG' = ᴸG*` (§1.1). Define a
parabolic P of `ᴸG*` to be `G'`-relevant if its standard representative `P_J` has J equal, under
the identification of simple roots of §1.1 and the duality of ReductiveGroupsPartII §RG2.5.1, to the
type of a parabolic subgroup of `G'` defined over F. The type `t(Q)` of a parabolic subgroup Q of
`G'_{F̄}` is its type in the sense of FlagVarieties §3.1 with respect to a Borel pair `(B, T)` of
`G'_{F̄}`, read in the simple roots of the canonical based root datum `Ψ₀(G')`; it does not depend
on `(B, T)`, two Borel pairs being conjugate by an element unique up to `T(F̄)`, which acts
trivially on the based root datum (Borel, §3; Haines, §4, p. 9; Arthur, *Unipotent automorphic
representations*, §6, pp. 37–38).

- For `σ ∈ Γ`, acting on `G'_{F̄}` through its unique extension to `F̄`,
  `t(σQ) = μ_{G'}(σ)(t(Q))`, so a parabolic F-subgroup of `G'` has a Galois-stable type; if `G'`
  is quasi-split with an F-Borel subgroup B, every Galois-stable J is the type of exactly one
  parabolic F-subgroup of `G'` containing B (Borel, §3). Proof route: σ carries a Borel pair
  `(B, T)` with `B ⊂ Q` to `(σB, σT)` with `σB ⊂ σQ`, inducing `μ_{G'}(σ)` on the simple roots of
  the canonical datum (ReductiveGroups §7.2); for quasi-split `G'` take a maximal F-torus `T ⊂ B`,
  so that σ sends the standard parabolic `P_J` of `(B, T)` to `P_{μ_{G'}(σ)J}`. The torus T splits
  over `F^sep`, and with it its root subgroups, so `P_J`, generated by B and the root subgroups of
  the negative roots in the span of J, is defined over `F^sep`; when J is Galois-stable it is
  Γ-stable and descends from `F^sep` to F (ModularCurves §0.5). Galois stability over `F̄` alone
  would only descend it to the perfect closure of F in characteristic p. Alternatively, take a
  cocharacter λ of T defined over F with `⟨α, λ⟩ = 0` for `α ∈ J` and `⟨α, λ⟩ > 0` for the other
  simple roots (the sum over Γ of one such cocharacter of `T_{F^sep}`); then `P_J = P_{G'}(λ)`
  (ReductiveGroups §7.3), with no descent. A parabolic containing B is the `P_J` of its type
  (FlagVarieties §2.2).
- Relevance depends only on the `Ĝ`-conjugacy class of P and on the class of ψ: an equivalence
  `f : (G', ψ) → (G'', ψ')` maps the parabolic F-subgroups of `G'` onto those of `G''` and their
  types by `Ψ₀(f)`, and the identification of simple roots changes by the same `Ψ₀(f)` (§1.1).
- If `G'` is quasi-split, every parabolic of `ᴸG'` is relevant.

*Needs:* §1.1; §2.2; FlagVarieties §2.2 (subgroups containing B are the standard parabolics) and
§3.1 (the type of a parabolic over an algebraically closed field); ReductiveGroups §7.1 (conjugacy
of Borel pairs), §7.2 (absolute root datum with Galois action) and §7.3 (parabolic F-subgroups);
ModularCurves §0.5 (descent of closed subschemes).

**Checks.**

- For `D^×` over a p-adic field only `ᴸG` itself is relevant: the maximal split torus of `D^×` is
  its centre, so every rational cocharacter is central and `D^×` has no proper parabolic subgroup
  over F (ReductiveGroups §7.3, parabolics as `P_G(λ)`).
- For `GL₂` the Borel `B̂ × W_F` is relevant.

### 2.4 Relevant homomorphisms

For a group H with a homomorphism `H → W_F` and a homomorphism `φ : H → ᴸG*` over `W_F`, define φ
to be `G'`-relevant if every parabolic P of `ᴸG*` having a Levi subgroup that contains `φ(H)` is
`G'`-relevant (Borel, §8.2; Haines, §4, p. 9; Kaletha, *Rigid inner forms*, §5.5, p. 44).

- Relevance is invariant under `Ĝ(ℂ)`-conjugation of φ.
- If `φ(H)` lies in no proper Levi subgroup of `ᴸG*`, φ is relevant for every inner twist.

*Needs:* §2.3.

**Checks.**

- For `D^×`, a homomorphism through the diagonal torus `T̂ × W_F` of `GL₂(ℂ) × W_F` is not relevant,
  and one whose image is irreducible on `ℂ²` is relevant.

### Examples

`GL₂` versus `D^×`, and the unitary group in three variables, test every section.

### Dependencies

Layer 0; §1.1; ReductiveGroups §§7.1–7.3; FlagVarieties §§2.2, 3.1–3.2; ModularCurves §0.5;
ReductiveGroupsPartII §§RG2.5.1–RG2.5.2.

## Layer 3: Langlands parameters

### 3.1 L-parameters

Define an L-parameter of G as a homomorphism `φ : L_F → ᴸG` that is continuous, lies over `W_F`
(`pr ∘ φ` is the projection of `L_F`), sends every element of `W_F` to a semisimple element (§0.4),
and whose restriction to `SL₂(ℂ)` is algebraic, that is induced by a morphism of algebraic groups
`SL₂ → Ĝ` over `ℂ`; `Φ(ᴸG)` is the set of `Ĝ(ℂ)`-conjugacy classes of L-parameters, and for an
inner twist `G'` of the quasi-split `G*`, `ᴸG'` being identified with `ᴸG*` (§1.1), the subset
`Φ(G') ⊂ Φ(ᴸG*)` consists of the `G'`-relevant classes (§2.4); every parabolic being
`G*`-relevant (§2.3), `Φ(G*) = Φ(ᴸG*)` (Haines, §4, p. 9; Gross–Reeder, §3.2, pp. 14–15;
Borel, §8.2).

- For nonarchimedean F the `Ĝ(ℂ)`-coordinate of φ is trivial on an open subgroup of `I_F`, so it
  takes finitely many values on `I_F`, because `Ĝ(ℂ)` has no small subgroups and inertia is
  profinite.
- The restrictions of φ to `W_F` and to `SL₂(ℂ)` commute.
- In cocycle form, an L-parameter is a continuous 1-cocycle of `L_F` in `Ĝ(ℂ)` with the same
  conditions (LanglandsParameterStacks §0.1).

*Needs:* §0.2; §0.3; §0.4; §2.4; LanglandsParameterStacks §0.1; Tau Ceti
`TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`; Mathlib
`ContinuousMonoidHom`.

**Checks.**

- For `G = GL₁` and F nonarchimedean of characteristic 0, `Φ(G)` is the set of continuous
  characters of `W_F`, hence of `Fˣ` by `TauCeti.ClassFieldTheory.localWeilArtinEquiv`; for `F = ℝ`
  the continuous characters of `W_ℝ` are those of `ℝˣ` through the norm.
- Conjugate homomorphisms define the same class, and the class of a relevant φ consists of relevant
  homomorphisms.
- For split G over a p-adic field of characteristic 0, `Φ(G)` is the set of complex parameters of
  ExceptionalThetaCorrespondencesForG2 §0.7 (relevance is automatic for quasi-split G).
- Non-example: dropping semisimplicity admits the unramified `GL₂` homomorphism with
  `φ(Fr) = [[1,1],[0,1]]`, which is not an L-parameter; over `ℝ`, Tau Ceti's
  `TauCeti.ClassFieldTheory.WeilGroupReal.logNormUnipotent` is likewise excluded.

### 3.2 The Weil–Deligne form

Let F be nonarchimedean. Define a Weil–Deligne parameter of G as a pair `(ρ, N)` with
`ρ : W_F → ᴸG` a homomorphism over `W_F` whose `Ĝ(ℂ)`-coordinate is trivial on an open subgroup of
inertia, with `ρ(w)` semisimple for every w, and N a nilpotent element of `Lie Ĝ` with
`Ad(ρ(w)) N = ‖w‖ N`, up to `Ĝ(ℂ)`-conjugacy; for an inner twist `G'` of the quasi-split `G*`, call
`(ρ, N)` `G'`-relevant when every parabolic P of `ᴸG*` with a Levi subgroup `N_P(M°)` (§2.1) such
that `ρ(W_F) ⊂ N_P(M°)` and `N ∈ Lie M°` is `G'`-relevant (§2.3). Prove that `φ ↦ (ρ, N)` with
`ρ(w) = φ(w, d(w))` and `N = dφ(e)` is a bijection from `Φ(ᴸG)` onto the classes of Weil–Deligne
parameters, under which φ is `G'`-relevant exactly when `(ρ, N)` is, so that it restricts to a
bijection from `Φ(G')` onto the classes of `G'`-relevant Weil–Deligne parameters (Gross–Reeder,
§2.1, Lemma 2.1, p. 9, and Proposition 2.2, p. 10).

- Proof route: apply Gross–Reeder's Proposition 2.2 to the complex group `ᴸG_K` with identity
  component Ĝ; its geometric Frobenius `Fr` with `|Fr| = q⁻¹` is the inverse of the arithmetic one,
  and its formula `ρ(Fr) = φ(Fr) φ(diag(q^{−1/2}, q^{1/2}))` is `ρ(w) = φ(w, d(w))`. The inverse map
  uses the refined Jacobson–Morozov theorem of Gross–Reeder's Lemma 2.1.
- Relevance: if a Levi subgroup `N_P(M°)` contains `φ(L_F)`, it contains each `ρ(w)`, and
  `φ(SL₂(ℂ))`, being connected, lies in `N_P(M°) ∩ Ĝ = M°`, so `N ∈ Lie M°`. Conversely, if
  `(ρ, N)` lies in `N_P(M°)`, the bijection for the Levi subgroup of `G*` whose L-group is
  `N_P(M°)` (ReductiveGroupsPartII §RG2.5.2, *l-group-levi-subgroup*, after conjugating P to a
  standard parabolic, §2.2) gives `φ'` with image in `N_P(M°)` and the same `(ρ, N)`; injectivity
  for `G*` makes `φ'` conjugate to φ, and relevance of a parabolic is invariant under conjugation.

*Needs:* §3.1; §0.2; §2.1; §2.2; §2.3; NilpotentOrbits Layer 2 (Jacobson–Morozov and conjugacy of
`sl₂`-triples); ReductiveGroupsPartII §RG2.5.2 (*l-group-levi-subgroup*).

**Checks.**

- For `GLₙ`, the Weil–Deligne parameters are Tau Ceti's `TauCeti.LocalWeilDeligneParameter` on
  `ℂⁿ` satisfying `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`, up to isomorphism; both
  impose `r(w) N r(w)⁻¹ = q^{deg w} N`.
- The principal parameter of `GLₙ`, trivial on `W_F` and the irreducible n-dimensional
  representation on `SL₂(ℂ)`, goes to `ρ = ⊕_{j=0}^{n−1} ‖·‖^{(n−1)/2−j}` with N regular nilpotent,
  which is the twist of `TauCeti.WeilDeligneParameter.special n` by `‖·‖^{−(n−1)/2}`.
- For `q = 3` and `n = 2`, `ρ(Fr) = diag(√3, 1/√3)` and `N = E₁₂` satisfy `Ad(ρ(Fr)) N = 3N`; this
  is the conversion `r_LP` of ExceptionalThetaCorrespondencesForG2 §0.7, whose own pairs use
  `|w| = q^{−deg w}`.
- After an isomorphism `ℂ ≅ ℚ̄_ℓ`, `(ρ, N)` is a Weil–Deligne parameter of LanglandsParameterStacks
  §1.13: for a geometric Frobenius σ, `Ad(ρ(σ)) N = q⁻¹ N`.
- The unrestricted bijection starts from `Φ(ᴸG)`, not from `Φ(G')`. For `D^×` over a p-adic field
  the Weil–Deligne parameter `(1 ⊕ 1, 0)` comes from the trivial parameter, which lies in
  `Φ(ᴸG)`; its image lies in the diagonal torus `T̂ × W_F`, a Levi subgroup of the Borel subgroup
  `B̂ × W_F`, which is not `D^×`-relevant (§2.3), so it is not in `Φ(D^×)`, and `(1 ⊕ 1, 0)` is not
  `D^×`-relevant.

### 3.3 Weil parameters and Galois parameters with general coefficients

For a commutative topological ring Λ, with `Ĝ(Λ)` given Tau Ceti's point topology, define a Weil
parameter over Λ as a continuous homomorphism `W_F → Ĝ(Λ) ⋊ W_F` over `W_F`, and for a global
field K a Galois parameter over Λ as a continuous homomorphism `Γ_K → Ĝ(Λ) ⋊ Γ_K` over `Γ_K`, both
up to `Ĝ(Λ)`-conjugacy, with no semisimplicity condition (Fargues–Scholze, Definition VIII.1.1,
p. 278, for the relatively discrete variant).

- Equivalently, continuous 1-cocycles of `W_F` (resp. `Γ_K`) in `Ĝ(Λ)` (LanglandsParameterStacks
  §0.1).
- A continuous ring map `Λ → Λ'` induces a map on parameters, compatible with conjugation.

*Needs:* §0.3; ReductiveGroupsPartII §RG2.5.2 (*l-group*, Galois and Weil forms);
LanglandsParameterStacks §0.1; Tau Ceti `TauCeti.PointTopology.isTopologicalGroup`.

**Checks.**

- For `Λ = ℂ` with its usual topology, the `Ĝ(ℂ)`-coordinate of a Weil parameter takes finitely
  many values on inertia.
- For `Λ = ℚ_ℓ`, `ℓ ≠ p`, the unipotent tame `GL₂` example of LanglandsParameterStacks §0.2 is a Weil
  parameter whose `Ĝ(ℚ_ℓ)`-coordinate takes infinitely many values on inertia.
- For Λ a finite extension of `ℚ_ℓ`, a map from a profinite set to Λ is continuous exactly when it
  lies in, and is continuous for, a finitely generated `ℤ_ℓ`-submodule, so Weil parameters over Λ
  are the L-parameters of LanglandsParameterStacks §0.2.

### 3.4 The Buzzard–Gee involution for a real parameter

For a connected reductive group over ℝ and a parameter `φ` of §3.1, compose the Weil projection in the second coordinate with `W_ℝ → Γ_ℝ` to obtain `r : W_ℝ → Ĝ(ℂ) ⋊ Γ_ℝ`. Use `j² = −1` and `j z j⁻¹ = z̄` in `W_ℝ`. Write `S = Res_{ℂ/ℝ} 𝔾_m`, with `S_ℂ = 𝔾_m × 𝔾_m` in the splitting of ReductiveGroupsPartII §RG2.0a.3. Denote the nonidentity element of `Γ_ℝ` by `c`.

**The algebraic restriction.** Say the parameter is L-algebraic when there exists a complex algebraic group homomorphism `A : S_ℂ → Ĝ_ℂ` such that `r(z) = (A(z,z̄),1)` on `ℂˣ`. Prove uniqueness of `A`. Prove the density statement needed here by clearing denominators in a Laurent polynomial in two variables, substituting `(x+iy,x−iy)` and testing on the real grid with `x ≠ 0`. Use that this change of variables is invertible over ℂ. Deduce equality of algebraic maps from the split torus to any affine complex group from equality on these points.

Show that L-algebraicity is equivalent to having, after a single dual conjugation, the formula `r(z) = (λ(z) μ(z̄),1)` for two integral cocharacters of the pinned dual torus. Prove that the image of `A` is a torus by the theory of quotients of tori, place it in a maximal torus and conjugate. Conversely take the product of the two cocharacters and undo the conjugation. This is the integral-exponent form of [Buzzard–Gee, §2.3, Definition 2.3.1](https://arxiv.org/pdf/1009.0785#page=12).

For the relation with `IsLAlgebraic` on Harish-Chandra modules in AutomorphicFormsOnReductiveGroups §5.1, the first exponent represents the infinitesimal character and the Weil generator transports it to the second. The real packet comparison in GaloisParametersForLAlgebraicRepresentations §§4.1, 4.2 and 7.3 uses this agreement of the integrality tests.

**The involution.** Put `J = r(j)`, regard the values of `A` as elements of the kernel of projection to `Γ_ℝ`, and prove
`J A(x,y) J⁻¹ = A(y,x)` by the preceding density statement. Here conjugation by `J` is algebraic over ℂ, since the action of the nontrivial component on the dual group is pinned. Prove `J² = A(−1,−1)`.

Given `i² = −1`, define `α = A(i,i) J`. Prove that `α` lies above `c`, that `α² = 1`, and that replacing `i` by `−i` conjugates `α` by `A(−1,1)`. Interchanging the two coordinates fixes the diagonal. Conjugating the parameter by `g ∈ Ĝ(ℂ)` conjugates the algebraic extension and `α` by the same `g`. Deduce a well-defined dual-conjugacy class on L-algebraic parameter classes. Identify the displayed formula in a torus realization with `λ(i) μ(i) r(j)` for the conjugated parameter, as in [Buzzard–Gee, Lemma 2.3.2](https://arxiv.org/pdf/1009.0785#page=12). Prove compatibility with algebraic maps of the Galois-form L-groups over `Γ_ℝ` by applying the map to `A` and `J`.

*Needs:* §§0.1, 0.3, 3.1. ReductiveGroupsPartII §§RG2.0a.3, RG2.5.1, RG2.5.2. ReductiveGroups §§3.3, 4.2, 4.3, 7.1. Tau Ceti `TauCeti.DeligneTorus.complexSplitting_real`, `TauCeti.DeligneTorus.complexSplitting_diagonal`, `TauCeti.DeligneTorus.complexSplitting_mu`, `TauCeti.ClassFieldTheory.WeilGroupReal.j`, `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` and `TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j`.

**Checks.**

- For split `GL₁`, the trivial character and the sign character pulled back via the real Weil norm have trivial `A`. Their involutions have dual coordinates `1` and `−1`, respectively.
- For split `GL₁` and the absolute value of the real Weil norm, `A(x,y) = xy` and the dual coordinate of `J` is `1`. The involution has dual coordinate `−1`. Using the real point `i` of `S(ℝ)` instead of the diagonal complex point would evaluate `A(i,−i)` and give `1`.
- For split `GL₂` take `A(x,y) = diag(x,y)` and `J` with dual matrix `[[0,−1],[1,0]]`. Show that these give a parameter, that the dual matrix of `J` squares to `−I`, and that the dual matrix `iJ` of the involution squares to `I`. Changing the sign of `i` conjugates this matrix by `diag(−1,1)`.

### Examples

`GL₁` (characters), `GL₂` (the special and the unramified principal series parameters) and the
principal parameter of `GLₙ` run through the layer.

### Dependencies

Layers 0 and 2; LanglandsParameterStacks §0.1; NilpotentOrbits Layer 2; ReductiveGroupsPartII
§RG2.5.2. Section 3.4 also uses ReductiveGroupsPartII §§RG2.0a.3 and RG2.5.1 and
ReductiveGroups §§3.3, 4.2, 4.3 and 7.1.

## Layer 4: centralizers, component groups and temperedness

### 4.1 Centralizers and the four component groups

For an L-parameter φ define `S_φ = Cent(φ(L_F), Ĝ)`, the closed subgroup of `g ∈ Ĝ(ℂ)` with
`g φ(x) g⁻¹ = φ(x)` for all x; it contains `Z(Ĝ)^Γ`. Define:
(a) `S̄_φ = π₀(S_φ / Z(Ĝ)^Γ)` for G alone;
(b) `π₀(S_φ)` with the map from `π₀(Z(Ĝ)^Γ)`, for pure inner twists;
(c) `S♮_φ = S_φ / [S_φ ∩ Ĝ_sc]°`, the quotient by the image of the identity component of the
fixed points of `Ad ∘ φ` on the simply connected cover `Ĝ_sc` of `Ĝ_der`, with the map from
`Z(Ĝ)^Γ`, for extended pure inner twists;
(d) for a finite central `Z ⊂ G`, `S⁺_φ`, the preimage of `S_φ` in the dual `Ĝ̄` of `G/Z`, and
`π₀(S⁺_φ)` with the map from `π₀(Z(Ĝ̄)⁺)`, for rigid inner twists realized by Z
(Kaletha, *Rigid inner forms*, (1.1), p. 1, p. 2, (1.2), p. 3, and §5.4, p. 41; Kaletha, *Rigid
inner forms vs isocrystals*, §4, p. 13).

- `π₀(S_φ / Z(Ĝ)^Γ)` is the quotient of `π₀(S_φ)` by the image of `π₀(Z(Ĝ)^Γ)`, which need not
  inject.
- Each group depends on φ only up to the isomorphism induced by conjugation.
- The image of the identity component of the fixed points in `Ĝ_sc` is `(S_φ ∩ Ĝ_der)°`, so
  `S♮_φ = S_φ/(S_φ ∩ Ĝ_der)°`: on the identity component of the preimage of `S_φ ∩ Ĝ_der` in
  `Ĝ_sc`, each map `x ↦ x⁻¹·Ad(φ(w))(x)` takes values in the finite kernel of `Ĝ_sc → Ĝ_der` and is
  trivial at `x = 1`, hence trivial. This departs from the remark of Kaletha, *Rigid inner forms vs
  isocrystals*, §4, p. 13, which calls the two quotients different when `Z(G)` is not connected: the
  preimage of `S_φ ∩ Ĝ_der` and the fixed points have the same identity component, whose image is
  connected and of finite index in `S_φ ∩ Ĝ_der`.
- φ is discrete (no proper Levi of `ᴸG` contains its image) exactly when `S_φ / Z(Ĝ)^Γ` is finite
  (after Gross–Reeder, §3.2, p. 15, who assume the maximal central torus of G anisotropic and use
  the full centralizer); then `S♮_φ = S_φ`, the fixed points of `Ad ∘ φ` in `Ĝ_sc` being
  finite (Hansen–Kaletha–Weinstein, §2.3, p. 12).
- For nonarchimedean F, φ is called supercuspidal when it is discrete and trivial on `SL₂(ℂ)`. The
  name follows Gross–Reeder's Conjecture 7.1(4), p. 49 (stated for G whose maximal central torus is
  anisotropic): the discrete series representations with a given discrete parameter should all be
  supercuspidal exactly when that parameter is trivial on `SL₂(ℂ)`.

*Needs:* §3.1; §1.9; ReductiveGroups §§3.1, 3.3, 3.5 (closed subgroups, quotients, identity
component and component group); ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*,
*dual-isogenies-and-products*); §2.1.

**Checks.**

- For `SL₂` over a p-adic field with p odd and φ with Klein-four image in `SO₃(ℂ) = PGL₂(ℂ)`,
  `S̄_φ = (ℤ/2)²`; for `Z = μ₂`, `S⁺_φ` is the quaternion group of order 8 in `SL₂(ℂ)`, with four
  characters trivial on its centre `π₀(Z(Ĝ̄)⁺) = μ₂` and one two-dimensional representation
  nontrivial on it (Kaletha, *Rigid inner forms*, remark in §5.4, p. 43).
- For `GLₙ` every centralizer `S_φ` is a product of general linear groups, hence connected: the
  groups (a) and (b) are trivial and `S♮_φ`, a quotient of `S_φ`, is connected. The group (d) need
  not be: `π₀(S⁺_φ)` is a quotient of `π₀(Z(Ĝ̄)⁺)`, and for `GL₂`, `Z = μ₂` and φ irreducible,
  `G/Z ≅ PGL₂ × G_m`, `Ĝ̄ = SL₂(ℂ) × ℂˣ` maps to `GL₂(ℂ)` by `(g, t) ↦ gt` with kernel `±(1, 1)`,
  `S_φ = ℂˣ` and `S⁺_φ = μ₂ × ℂˣ`, so `π₀(S⁺_φ) = μ₂`, whose two characters label `GL₂` and `D^×`.
- For `G = PGL₃` (Ĝ = `SL₃(ℂ)`) and its principal parameter, `S_φ = Z(Ĝ) = μ₃`, so `π₀(S_φ) = μ₃`
  and `S̄_φ = 1`; for `G = SL₃` (Ĝ = `PGL₃(ℂ)`) both are trivial. For split G these are the raw
  and fixed-split groups of ExceptionalThetaCorrespondencesForG2 §0.8, and for quasi-split classical
  groups `S̄_φ` is the group `S_ϱ` of ModularityAndLanglandsExtensions §3.13.
- For `GLₙ` over a p-adic field the supercuspidal parameters are the irreducible n-dimensional
  representations of `W_F`, with trivial `SL₂(ℂ)` part. For `n ≥ 2` the principal parameter is
  discrete, its centralizer being the centre, but not supercuspidal (for `n = 1` it is the trivial
  character, which is supercuspidal); for characters χ, χ' of `W_F`, `χ ⊕ χ'` is trivial on
  `SL₂(ℂ)` but not discrete, its image lying in the diagonal torus.

### 4.2 Tempered and essentially tempered parameters

Define an L-parameter φ (or a continuous homomorphism of `W_F` into `ᴸG` over `W_F`) to be
tempered if the `Ĝ(ℂ)`-coordinate of `φ(W_F)` is relatively compact, with no condition on
`SL₂(ℂ)` (Arthur, *The endoscopic classification*, outline §1, p. 3; Borel, §10), and essentially
tempered if the image in `Ĝ_ad(ℂ)` of the `Ĝ(ℂ)`-coordinate of `φ(W_F)` is relatively compact.
Prove, by the route below, that φ is essentially tempered exactly when `a·φ` is tempered for some
continuous 1-cocycle `a : W_F → Z(Ĝ)(ℂ)`.

- Proof route: the composite with `Ĝ → Ĝ/Ĝ_der`, a torus, splits as a bounded cocycle times a
  cocycle valued in the positive real points, a decomposition preserved by the finite Galois action;
  the positive part lifts uniquely through the isogeny `Z(Ĝ)° → Ĝ/Ĝ_der`, and twisting by its
  inverse bounds the coordinates in `Ĝ_ad` and `Ĝ/Ĝ_der`, hence in Ĝ, the map
  `Ĝ → Ĝ_ad × Ĝ/Ĝ_der` being an isogeny.
- Both properties are invariant under conjugation and under twisting by bounded central cocycles.

*Needs:* §3.1; ReductiveGroupsPartII §RG2.5.2 (*dual-centre-and-fundamental-group*);
ReductiveGroups §4.3; Tau Ceti `TauCeti.ClassFieldTheory.IsBoundedParameter`.

**Checks.**

- For `GL₁`, a character is tempered exactly when it is unitary, and every character is essentially
  tempered.
- For `GL₂`, `χ‖·‖^s ⊕ χ‖·‖^{−s}` with χ unitary and real `s ≠ 0` is neither tempered nor
  essentially tempered.
- For `GLₙ`, temperedness of the restriction to `W_F` is Tau Ceti's
  `TauCeti.ClassFieldTheory.IsBoundedParameter` (archimedean and nonarchimedean), and it is the
  boundedness of ExceptionalThetaCorrespondencesForG2 §0.7.
- The principal parameter of `GLₙ` is tempered: a condition on all of `φ(L_F)` would wrongly exclude
  the parameter of the Steinberg representation.
- Continuity is needed. For `GL₁` over `ℝ` every homomorphism is essentially tempered, `Ĝ_ad` being
  trivial; but if `|φ|` is a discontinuous homomorphism `W_ℝ → W_ℝ^ab ≅ ℝˣ → ℝ_{>0}`, no continuous
  a makes `a·φ` tempered, because the bounded homomorphism `|a·φ|` to `ℝ_{>0}` is trivial and would
  force `|a| = |φ|⁻¹`.

### Examples

The `SL₂` Klein-four parameter and the principal parameters of `GLₙ` and `SL₃` are computed in every
group.

### Dependencies

Layers 1 and 3; ReductiveGroups §§3.1, 3.3, 3.5, 4.3; ReductiveGroupsPartII §RG2.5.2.

## Layer 5: Whittaker data, assignments, packets and enhancements

### 5.1 Whittaker data and generic representations

For quasi-split G over a local field define a Whittaker datum as a `G(F)`-conjugacy class of pairs
`(B, ϑ)` with B a Borel subgroup over F with unipotent radical U and `ϑ : U(F) → ℂˣ` a continuous
unitary character nontrivial on every relative simple root subgroup; a representation is
`(B, ϑ)`-generic if it has a nonzero ϑ-Whittaker functional, in the sense of
SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*) for nonarchimedean F and of
`HasWhittakerModel` of AutomorphicFormsOnReductiveGroups §2.6 on the Casselman–Wallach globalization
for archimedean F (Gan–Gross–Prasad, §9, pp. 30–31; Kaletha, *Rigid inner forms*, §5.4, p. 41).

- Genericity depends only on the Whittaker datum. For nonarchimedean F this is
  SmoothRepresentationsOfLocalGroups SR.2.3 (*whittaker-functionals*), which defines generic
  characters, Whittaker data and Whittaker functionals there; for archimedean F, and `g ∈ G(F)`,
  `λ ↦ λ ∘ π(g⁻¹)` carries the continuous ϑ-Whittaker functionals of π for `(B, ϑ)` bijectively
  to those for `(gBg⁻¹, ϑ ∘ Ad(g⁻¹))`.

*Needs:* SmoothRepresentationsOfLocalGroups SR.2.3; AutomorphicFormsOnReductiveGroups §§2.6–2.7;
ReductiveGroupsPartII §RG2.1.2 (root subgroups).

**Checks.**

- For `SL₂`, the characters `x ↦ ψ(ax)` with `a ∈ Fˣ` are generic and `diag(t, t⁻¹)` sends a to
  `t²a`, so Whittaker data are indexed by `Fˣ/Fˣ²`: four for a p-adic field with p odd, two for
  `ℝ`, one for `ℂ`; the stabilizer of a generic character in `T(F)` is the centre, as in
  Gan–Gross–Prasad's definition.
- `GLₙ` has exactly one Whittaker datum.

### 5.2 Local Langlands assignments and L-packets

Let `G*` be quasi-split and 𝒯 one of the groupoids of inner twists, pure, extended pure, or rigid
inner twists realized by Z (Layer 1). Define a local Langlands assignment for 𝒯 as a function `LL`
on pairs `(t, π)` with t an object of 𝒯 and `π ∈ Irr(G_t(F))`, with values in `Φ(G*)`, invariant
under isomorphisms `(t₁, π) ↦ (t₂, π ∘ f⁻¹)` and such that `LL(t, π)` is `G_t`-relevant. The L-packet
`Π_φ(t)` is the fibre over φ, and `Π_φ` the union over the classes of 𝒯 (Haines, §4,
Conjecture 4.0.1, p. 9; Kaletha, *Rigid inner forms*, §5.4, pp. 41–42; Gan–Gross–Prasad, §9, p. 30).
Being the fibres of `LL(t, ·)`, the packets `Π_φ(t)` partition `Irr(G_t(F))`.

For `G*` alone the definition has a variant modulo outer automorphisms. Let Θ be a finite group of
automorphisms of `G*` over F that preserve an F-pinning. Each θ ∈ Θ acts on `Ψ₀(G*)` commuting with
`μ_G`, so it gives a pinned automorphism `θ̂` of Ĝ commuting with `μ̂_G` and the automorphism
`(g, w) ↦ (θ̂(g), w)` of `ᴸG*` over `W_F` (ReductiveGroupsPartII §RG2.5.1, *dual-based-root-datum*
and *pinned-automorphisms*); Θ acts on `Irr(G*(F))` by `π ↦ π ∘ θ⁻¹` and on `Φ(G*)` by
`φ ↦ θ̂ ∘ φ`. A local Langlands assignment for `G*` modulo Θ is a function from the Θ-orbits in
`Irr(G*(F))` to the Θ-orbits in `Φ(G*)`, its packets being sets of Θ-orbits; for trivial Θ it is an
assignment for `G*` alone. For quasi-split `SO_{2n}` the classifications are stated modulo the Θ of
order 2 generated by conjugation by an element of `O_{2n}(F)` of determinant −1 preserving the
pinning; its `θ̂` is conjugation by an element of `O_{2n}(ℂ)` of determinant −1, so the Θ-orbits in
`Φ(G*)` are the `O_{2n}(ℂ)`-orbits (Arthur, outline §1, pp. 2–3).

- `Π_φ(t)` is empty when φ is not `G_t`-relevant.
- For pure, extended pure and rigid 𝒯 every automorphism of t is conjugation by `G_t(F)` (§§1.2,
  1.3, 1.5, 1.7), so `Π_φ(t)` depends only on the class of t; for bare inner twists the outer
  action of `G_t,ad(F)` can permute `Irr(G_t(F))`.

*Needs:* §3.1; §2.4; Layer 1; SmoothRepresentationsOfLocalGroups SR.0.4;
AutomorphicFormsOnReductiveGroups §2.4; ReductiveGroupsPartII §RG2.5.1 (*dual-based-root-datum*,
*pinned-automorphisms*); ReductiveGroups §7.2.

**Checks.**

- Packets need not be singletons, and an assignment need not be injective on one group: for `SL₂`
  over a p-adic field with p odd, an assignment with an enhancement of type (d) that is bijective
  at the Klein-four parameter φ of §4.1 has four members in `Π_φ(SL₂)` and one in `Π_φ(SL₁(D))`
  (§5.3), so a definition requiring `LL(t, ·)` to be injective would admit no such assignment.
- For an extended pure or rigid class containing `D^×`, the packets of `D^×` over the parameters
  through the diagonal torus are empty; without the relevance axiom an assignment could send a
  representation of `D^×` there.

### 5.3 Enhancements and Whittaker normalization

Define an enhancement of an assignment at φ as an injective map ι: (a) for G alone, from the packet
`Π_φ(G*)` of the quasi-split group to `Irr(S̄_φ)` (for an assignment modulo Θ, §5.2, from its
packet of Θ-orbits over the orbit of φ, φ being a chosen representative); and from `Π_φ` to:
(b) `Irr(π₀(S_φ))` for pure 𝒯, the image of `π₀(Z(Ĝ)^Γ)` acting on `ι(t, π)` through the
character of §1.9 of t; (c) the
irreducible algebraic representations of `S♮_φ` for extended pure 𝒯, whose restriction to
`Z(Ĝ)^Γ` is `λ_b`-isotypic; (d) `Irr(π₀(S⁺_φ))` for rigid 𝒯 realized by Z, with
central character on `π₀(Z(Ĝ̄)⁺)` given by §1.9. It is Whittaker-normalized for a Whittaker datum 𝔴
if for tempered φ the packet `Π_φ(G*, trivial rigidification)` contains exactly one 𝔴-generic member
and ι sends it to the trivial representation (Kaletha, *Rigid inner forms*, (1.1), p. 1, and
diagram (5.7), p. 41; Kaletha, *Rigid inner forms vs isocrystals*, §4, p. 13; Gan–Gross–Prasad,
§§9–10, pp. 30–33).

- An enhancement is bijective when ι is. For tempered φ the refined local Langlands conjecture asks
  for a bijective enhancement of type (b) over `ℝ` and over p-adic F (Kaletha, *Rigid inner forms*,
  diagram (1.2), p. 3; Gan–Gross–Prasad, §9, desideratum (2), p. 31), of type (d) over every local
  field of characteristic 0 (Kaletha, *Rigid inner forms*, diagram (5.7), p. 41, established for
  `F = ℝ` in §5.6, pp. 45–46), and of type (c) over p-adic F (Kaletha, *Rigid inner forms vs
  isocrystals*, §4, p. 13); of type (a) it asks for a bijection over p-adic F and for an injection,
  which need not be surjective, over `ℝ` (Kaletha, *Rigid inner forms*, (1.1), p. 1).

*Needs:* §4.1; §5.1; §5.2; §1.9.

**Checks.**

- For the `SL₂` Klein-four parameter with `Z = μ₂`, a bijective enhancement sends the four members
  on `SL₂(F)` to the four characters of the quaternion group trivial on its centre and the member on
  `SL₁(D)` to the two-dimensional representation: packet sizes 4 and 1.
- For `GLₙ` an enhancement of type (a) or (b) is the trivial labelling, and one of type (c) or (d)
  is determined by the character of §1.9 alone, because `Z(Ĝ)^Γ → S♮_φ` and
  `π₀(Z(Ĝ̄)⁺) → π₀(S⁺_φ)` are surjective. For φ irreducible of `GL₂` the member on `D^×` goes to the
  identity character of `S♮_φ = ℂˣ` (type (c), `λ_b` of the slope-`1/2` class of §1.9) and, for
  `Z = μ₂`, to the nontrivial character of `π₀(S⁺_φ) = μ₂` (type (d)): reading every `GLₙ`
  enhancement as trivial would reject both.
- For quasi-split classical groups over p-adic fields an enhancement of type (a) is a pair
  `(ϱ, χ_ϱ)` of ModularityAndLanglandsExtensions §3.13, for even special orthogonal groups of an
  assignment modulo the Θ of order 2 of §5.2, whose orbits §3.13 retains. For split
  `SO₂ ≅ GL₁`, θ acts by `χ ↦ χ⁻¹` on the characters of `Fˣ` and of `W_F`, and §3.13 gives the
  parameters as `Hom(Fˣ, ℂˣ)/(χ ∼ χ⁻¹)`; for `χ² ≠ 1` the classes of χ and `χ⁻¹` in `Φ(SO₂)` differ
  (§6.2), so an assignment with trivial Θ would have to tell apart what §3.13 identifies. For split
  G, type (a) agrees with the enhancements of ExceptionalThetaCorrespondencesForG2 §0.8.
- Non-example: type (a) cannot label inner forms. For the `SL₂` Klein-four parameter,
  `S̄_φ = (ℤ/2)²` has four characters, which a bijective enhancement of type (a) uses up on the
  members on `SL₂(F)`; the member on `SL₁(D)` receives in type (d) the two-dimensional
  representation of the quaternion group, on whose centre `π₀(Z(Ĝ̄)⁺) = μ₂` it is nontrivial.

### Examples

The `SL₂` Klein-four parameter (packets 4 and 1) and `GLₙ` (singletons) test the layer.

### Dependencies

Layers 1–4; SmoothRepresentationsOfLocalGroups SR.0.4, SR.2.3; AutomorphicFormsOnReductiveGroups
§§2.4, 2.6–2.7; ReductiveGroupsPartII §RG2.5.1; ReductiveGroups §7.2.

## Layer 6: local Arthur parameters

### 6.1 Arthur parameters and the associated L-parameter

Define `Ψ⁺(G)` as the `Ĝ(ℂ)`-classes of continuous homomorphisms `ψ : L_F × SL₂(ℂ) → ᴸG` over `W_F`
sending `W_F` to semisimple elements and algebraic on each `SL₂(ℂ)` factor, and `Ψ(G)` as those
whose `Ĝ(ℂ)`-coordinate on `W_F` is relatively compact; no relevance condition is imposed. Define
`φ_ψ(x) = ψ(x, d(w))` for `x ∈ L_F` over `w ∈ W_F` (Arthur, *Unipotent automorphic
representations*, §4, pp. 24–26, and §6, pp. 37–38; Arthur, *The endoscopic classification*,
outline §1, pp. 3–5; Mok, §2.2, (2.2.9)–(2.2.10), pp. 14–15).

- `φ_ψ` is an L-parameter and `ψ ↦ φ_ψ` respects conjugation.
- `φ ↦ (φ, trivial on the second SL₂)` identifies tempered L-parameters with the elements of `Ψ(G)`
  trivial on the second `SL₂(ℂ)`, and then `φ_ψ = φ`.

*Needs:* §3.1; §4.2; §0.2.

**Checks.**

- For `GLₙ` and ψ trivial on `L_F` and irreducible on the second `SL₂(ℂ)`,
  `φ_ψ = ⊕_{j=0}^{n−1} ‖·‖^{(n−1)/2−j}` on `W_F` with trivial `SL₂(ℂ)` part; the opposite
  `diag(‖w‖^{−1/2}, ‖w‖^{1/2})` gives a conjugate parameter, by the Weyl element of the second
  `SL₂(ℂ)`. That this is the parameter of the trivial representation is the property of the `GLₙ`
  correspondence `rec` of SmoothRepresentationsOfLocalGroups SR.5.2 and `recGL` of
  AutomorphicFormsOnReductiveGroups §2.5, whose check gives `|·|^{1/2} ⊕ |·|^{−1/2}` for the trivial
  representation of `GL₂(ℝ)`.
- A localization of a global parameter can be unbounded (§7.3), which is why `Ψ⁺(G)` is needed.

### 6.2 Component groups of Arthur parameters and the standard embedding

Define `S_ψ = Cent(ψ, Ĝ)`, `S̄_ψ = π₀(S_ψ / Z(Ĝ)^Γ)` and `s_ψ = ψ(1, −1)` with −1 in the second
`SL₂(ℂ)`; for a quasi-split symplectic or special orthogonal group with its standard embedding
`ᴸG → GL_N(ℂ)`, which factors through Ĝ when G is split and lands in `O_{2n}(ℂ)` for quasi-split
`SO_{2n}`, composition defines a map from `Ψ⁺(G)` to self-dual parameters of `GL_N`, injective on
`Ĝ(ℂ)`-classes for `Sp_{2n}` and `SO_{2n+1}` and on `O_{2n}(ℂ)`-classes for `SO_{2n}` (Arthur,
outline §1, pp. 2–4, and §4, pp. 10–12; Gan–Gross–Prasad, §8, p. 26).

For unitary groups the standard embedding is replaced by restriction to `L_E`. Let `E/F` be a
separable quadratic extension, `s ∈ W_F ∖ W_E`, and `G = U_{E/F}(N)` the quasi-split unitary group
(Ĝ = `GL_N`, s acting by the involution `g ↦ J (gᵗ)⁻¹ J⁻¹` of ReductiveGroupsPartII §RG2.5.1, check
*galoisAction_unitary*). For `ψ ∈ Ψ⁺(G)` let `ψ_E` be its restriction to the normal subgroup
`L_E × SL₂(ℂ)` of index 2, which lands in `GL_N(ℂ) × W_E`, followed by the projection to `GL_N(ℂ)`.
Call a semisimple representation ρ of `L_E × SL₂(ℂ)` on a space V conjugate self-dual of sign
`b = ±1` if V carries a nondegenerate bilinear form B with `B(ρ(x)u, ρ(sxs⁻¹)v) = B(u, v)` for all x
and `B(v, u) = b·B(u, ρ(s²)v)`, the conjugate `sxs⁻¹` being taken in `L_F × SL₂(ℂ)`; the notion does
not depend on s (Gan–Gross–Prasad, §3, pp. 10–11). Prove that `ψ ↦ ψ_E` is a bijection from `Ψ⁺(G)`
onto the isomorphism classes of N-dimensional conjugate self-dual representations of sign
`(−1)^{N−1}`, carrying `Ψ(G)` onto those bounded on `W_E` and the elements trivial on the second
`SL₂(ℂ)`, which are the L-parameters, onto those trivial on it; and, for κ = ±1 and a unitary
character `χ_κ` of `Eˣ` restricting to `ω_{E/F}^{(1−κ)/2}` on `Fˣ`, read on `W_E` by class field
theory, that `ψ ↦ ψ_E ⊗ χ_κ` is a bijection onto those of sign `(−1)^{N−1}κ`. Prove that `S_ψ` is
isomorphic to the group of automorphisms of `ψ_E` preserving a form B as above, a group which up to
isomorphism does not depend on B: writing `ψ_E = ⊕ m_i M_i ⊕ ⊕ 2n_j N_j ⊕ ⊕ p_k (P_k ⊕ (P_k^s)^∨)`
with `M_i` irreducible conjugate self-dual of sign `(−1)^{N−1}`, `N_j` irreducible conjugate
self-dual of the opposite sign and `P_k` irreducible with `P_k^s ≇ P_k^∨` (`P^s` being P composed
with conjugation by s), `S_ψ ≅ ∏ O(m_i, ℂ) × ∏ Sp(2n_j, ℂ) × ∏ GL(p_k, ℂ)`, so
`π₀(S_ψ) ≅ (ℤ/2)^r` with a basis `a_1, …, a_r` coming from the factors `O(m_i, ℂ)`, and `S̄_ψ` is its
quotient by the image `Σ_i m_i a_i` of `−1 ∈ Z(Ĝ)^Γ = {±1}` (Gan–Gross–Prasad, Theorem 8.1,
pp. 26–29, and §4, pp. 13–14; Mok, (2.1.5), p. 8, Lemma 2.2.1, p. 12, and p. 14 for Arthur
parameters).

- `s_ψ` is central in `S_ψ`; for split `SO_{2n}`, each `O_{2n}(ℂ)`-class contains one or two
  `Ĝ(ℂ)`-classes.

*Needs:* §6.1; §4.1; §0.1 (the Artin map, through which `χ_κ` is read on `W_E`); ReductiveGroups
§9B.6 (orthogonal groups); ReductiveGroupsPartII §RG2.5.1 (*galois-action-on-dual-group*, check
*galoisAction_unitary*).

**Checks.**

- For `GLₙ`, `S̄_ψ` is trivial.
- For `N = 1`, `U(1)` is the norm-one torus `E¹`, and restriction identifies `Φ(U(1))` with the
  characters of `Eˣ` trivial on `Fˣ`, the conjugate orthogonal ones (Gan–Gross–Prasad, Lemma 3.4,
  p. 12), which are the characters of `Eˣ/Fˣ ≅ E¹`; here `S_φ = O(1, ℂ) = {±1}` and `S̄_φ = 1`. The
  sign `(−1)^N` would give instead the characters restricting to `ω_{E/F}` on `Fˣ`, which are not
  characters of `Eˣ/Fˣ`.
- Over local fields of characteristic 0 and for tempered L-parameters these are the groups of
  GanGrossPrasadUnitaryGroups §3.1, which takes the same sign `(−1)^{N−1}`: its `C_φ`, the
  form-preserving centralizer of the conjugate-dual restriction, is `S_φ`, its `A_φ = π₀(C_φ)` is
  `π₀(S_φ)`, and its quotient `A_φ/⟨z_φ⟩` by `z_φ = [−Id]` is `S̄_φ`. For `φ_E = M ⊕ M` with M
  irreducible and conjugate self-dual of sign `(−1)^{N−1}`, `S_φ = O(2, ℂ)`, `−1` lies in
  `SO(2, ℂ)` and `S̄_φ` has order 2, as there; dividing `π₀(S_φ)` by `Σ_i a_i` instead of
  `Σ_i m_i a_i` would make it trivial.
- For split `SO₂ ≅ GL₁` and ψ a character χ with `χ² ≠ 1`, the classes of χ and of its composite
  `χ⁻¹` with the outer automorphism differ (Ĝ is commutative), and the `O₂(ℂ)`-class contains both;
  for `χ² = 1` the two coincide.

### Examples

The principal Arthur parameter of `GLₙ` and parameters of `SO_{2n}` test the layer.

### Dependencies

Layers 3 and 4; ReductiveGroups §9B.6; ReductiveGroupsPartII §RG2.5.1.

## Layer 7: formal global Arthur parameters of quasi-split classical groups

Let F be a number field and, for unitary groups, `E/F` a quadratic extension with conjugation c.

### 7.1 Formal global parameters of general linear groups

Define a simple formal parameter of `GL_N` as a pair `μ ⊠ ν_b` with μ a unitary cuspidal automorphic
representation of `GL_m(𝔸_F)` (resp. `GL_m(𝔸_E)`) and `ν_b` the b-dimensional irreducible
representation of `SL₂(ℂ)`, `N = mb`; `Ψ(N)` as the formal sums `⊞ ℓ_i (μ_i ⊠ ν_{b_i})` of
distinct simple parameters with multiplicities `ℓ_i ≥ 1` and `Σ ℓ_i m_i b_i = N`; `Ψ̃(N)` as those
stable under `μ ↦ μ^∨` (resp. `μ ↦ (μ^c)^∨`), constituents being permuted by an involution
`i ↦ i*` with `ℓ_i = ℓ_{i*}`; and the elliptic parameters as those with `i* = i` and `ℓ_i = 1` for
all i (Mok, §2.3, pp. 15–17; Arthur, *The endoscopic classification*, §1.4 of the monograph).
The isobaric representation of `ψ = ⊞ ℓ_i (μ_i ⊠ ν_{b_i})` is the automorphic representation
`π_ψ = ⊞_i ℓ_i ⊞_{j=0}^{b_i−1} μ_i |det|^{(b_i−1)/2−j}` of `GL_N(𝔸_F)` (resp. `GL_N(𝔸_E)`), the
isobaric sum of AutomorphicLFunctionsAndLocalFactors §AL.R.4 (Mok, §2.3, (2.3.1), p. 15, and
p. 16).

- A non-self-dual constituent occurs together with its dual, with equal multiplicity.
- A formal parameter is determined by its family of Satake classes at almost all places (of E in
  the unitary case), the class of `⊞ ℓ_i (μ_i ⊠ ν_{b_i})` at an unramified place being the Satake
  class of `π_ψ` (§AL.R.4), the direct sum over i of `ℓ_i` copies of
  `c_v(μ_i) ⊗ ν_{b_i}(diag(q_v^{1/2}, q_v^{−1/2}))`: strong multiplicity one for isobaric sums
  recovers the multiset of the twists `μ_i |det|^{(b_i−1)/2−j}`, `0 ≤ j < b_i`, and
  the twists of one unitary μ split uniquely into such strings, by removing from the largest
  exponent e the string of length `2e + 1` (Mok, §2.3, (2.3.6), p. 18).

*Needs:* AutomorphicFormsOnReductiveGroups §§3.2, 4.2 (automorphic and cuspidal representations);
AutomorphicLFunctionsAndLocalFactors §AL.R.4 (isobaric sums) and §AL.3.7.2 (strong multiplicity
one for isobaric sums).

**Checks.**

- For `N = 1`, `Ψ(1)` is the set of unitary Hecke characters; in the self-dual case `Ψ̃(1)` is the
  set of those with `χ² = 1`, the trivial character included, and in the unitary case the set of
  characters χ of `𝔸_Eˣ/Eˣ` with `χ χ^c = 1`, which need not satisfy `χ² = 1`.
- `μ ⊞ μ^∨ ⊞ 1` with μ a non-self-dual cuspidal representation of `GLₙ` lies in `Ψ̃(2n+1)` and is not
  elliptic.

### 7.2 Global Arthur parameters of a quasi-split classical group

For G one of split `SO_{2n+1}` (Ĝ = `Sp_{2n}`), `Sp_{2n}` (Ĝ = `SO_{2n+1}`), quasi-split
`SO_{2n}` attached to an idele class character η with `η² = 1`, split for `η = 1` (Ĝ = `SO_{2n}`),
or the quasi-split unitary group
`U_{E/F}(N)` (Ĝ = `GL_N`) together with a sign `κ ∈ {±1}` and the L-embedding
`ᴸU_{E/F}(N) → ᴸ(Res_{E/F} GL_N)` attached to a unitary Hecke character `χ_κ` of `𝔸_Eˣ/Eˣ` whose
restriction to `𝔸_Fˣ` is `ω_{E/F}^{(1−κ)/2}` (Mok, (2.1.6), p. 8, and (2.1.9), p. 9), define
`Ψ(G) ⊂ Ψ̃(N)` as the parameters in which every self-dual constituent `μ_i ⊠ ν_{b_i}` whose parity
differs from that of Ĝ has even multiplicity, and,
for `Sp_{2n}` and `SO_{2n}`, `∏ ω_{μ_i}^{ℓ_i b_i}` equals 1, resp. η. The parity of `μ ⊠ ν_b` is
the type of μ (symplectic or orthogonal, ModularityAndLanglandsExtensions §3.4; for unitary groups
the sign of μ stated below: conjugate orthogonal or conjugate symplectic) multiplied by
`(−1)^{b−1}`, a type being read as a sign (orthogonal and conjugate orthogonal `+1`, symplectic and
conjugate symplectic `−1`); the parity of Ĝ is symplectic for `Sp_{2n}(ℂ)`, orthogonal for
`SO_N(ℂ)`, and `(−1)^{N−1}κ` for unitary groups. The discrete parameters `Ψ₂(G)` are the elliptic ones in `Ψ(G)`
(Mok, Definitions 2.4.3 and 2.4.5, pp. 23–24, and, for `Ψ₂`, Definition 2.4.7, p. 25; Arthur,
outline §2, p. 7, and §4, p. 10; Arthur, *The endoscopic classification*, §1.4 of the monograph).

- Equivalently, the representation of Mok's group `L_ψ × SL₂(ℂ)`, built from the types instead of
  Mok's Theorem 2.4.2, preserves a nondegenerate form of the type of Ĝ (with the determinant
  condition): a self-dual representation preserves a form of a given sign exactly when its
  irreducible self-dual constituents of the opposite sign have even multiplicity
  (Gan–Gross–Prasad, §§3–4, pp. 7–14).
- For `SO_{2n}` an element of `Ψ(G)` is a formal sum of constituents on general linear groups,
  which conjugation by `O_{2n}(ℂ)` leaves unchanged: `Ψ(G)` is already the quotient by the outer
  automorphism, the global counterpart of the Θ-orbits of §5.2 for the Θ of order 2, and the
  localizations of its elements are Θ-orbits (§7.3) (Arthur, outline §1, pp. 2–3, and §2, p. 6).

The sign of a conjugate self-dual cuspidal representation. Let μ be a unitary cuspidal automorphic
representation of `GL_m(𝔸_E)`, S a finite set of places of F containing the archimedean places and
those at which `E/F` or μ ramifies, and `L^S(s, μ, As^±)` the partial Asai L-functions of
AutomorphicLFunctionsAndLocalFactors §AL.4.1.3, whose notation (the Satake parameters `α_i` at an
inert place, the Satake matrices `A_w`, `A_w̄` at a split one) is used below. Prove: (i) both `L^S(s, μ, As^±)` continue
meromorphically to ℂ and have no zero on the line `Re(s) = 1`; (ii) if `μ^c ≅ μ^∨`, exactly one of
them has a pole at `s = 1`, the pole is simple, and which of the two has it does not depend on S.
Call such a μ **conjugate orthogonal** when `L^S(s, μ, As⁺)` has the pole and **conjugate
symplectic** when `L^S(s, μ, As⁻)` has it (Flicker, *Twisted tensors and Euler products*, the
paragraph after the Theorem on p. 297, for (i) for `As⁺`; Mok, §2.5, (2.5.9) and the paragraph
before Theorem 2.5.4, pp. 35–36, for (ii), and Theorem 2.5.4(a), p. 36, for the names).

- Route for (i). The quasi-split unitary group in `2m` variables attached to `E/F` has a Siegel
  parabolic subgroup with Levi subgroup `Res_{E/F} GL_m` and abelian unipotent radical, on whose
  dual Lie algebra the L-group of the Levi acts by one of the two Asai representations (by `As⁺`
  for the L-action written down by Flicker). Langlands' method applies to the Eisenstein series
  induced from μ: its constant term along the Siegel parabolic is given by the intertwining
  operator, which continues meromorphically and, on vectors spherical outside S and in a suitable
  normalization of the induction parameter s, is `L^S(s, μ, As)/L^S(s + 1, μ, As)` times finitely
  many local operators, `As` being that Asai representation; as the Asai Euler product converges
  absolutely on `Re(s) > 2` (AutomorphicLFunctionsAndLocalFactors §AL.4.1.2, all its Frobenius
  eigenvalues having absolute value less than `q_v` by §AL.3.3.8), this continues it to ℂ strip by
  strip. The absence of zeros on `Re(s) = 1` is Shahidi's argument for the same Eisenstein series
  (Shahidi, *On certain L-functions*, Theorem 5.1 and its proof, pp. 351–352, stated there for
  split groups); the paragraph of Flicker cited above refers to that theorem for the nonvanishing
  and to Theorem 4.1 there, p. 344, for the continuation. As μ is globally
  generic (AutomorphicLFunctionsAndLocalFactors §AL.3.4.2), the Eisenstein series has a Fourier
  coefficient for a generic character of the maximal unipotent subgroup; in the convergence
  chamber it unfolds to a product of local Jacquet integrals, where at `v ∉ S` the integral of the
  spherical vector is `L_v(s + 1, μ, As)^{−1}` times the value at 1 of the spherical Whittaker
  function of `μ_v`, and at a place of S the integral continues holomorphically to all s and, at
  any given s, is nonzero for some section (at a finite place, one supported in the open Bruhat
  cell; Shahidi, Propositions 3.1 and 3.2, pp. 332–333; at an archimedean place Proposition 3.2,
  like Theorems 4.1 and 5.1, asks that the inducing representation be fine in Shahidi's sense,
  which `μ_v` is, being unitary: Shahidi, §1.3, p. 301, and the example after Theorem 4.1,
  p. 344). The two unramified computations (of the
  constant term above and of this integral) and these properties of the local integrals at the
  places of S are proved as part of this target. The
  coefficient is therefore `L^S(s + 1, μ, As)^{−1}` times finitely many local integrals, and the
  Eisenstein series is regular on the unitary axis `Re(s) = 0` (AutomorphicSpectralTheory §2.4),
  so `L^S(s, μ, As)` has no zero on `Re(s) = 1`. For the other sign apply this to `μ ⊗ (χ ∘ det)`, χ a unitary character of
  `𝔸_Eˣ/Eˣ` with `χ|_{𝔸_Fˣ} = ω_{E/F}`: at a place `v ∉ S` where χ is unramified, `χ_w(ϖ_v) = ω_{E/F}(ϖ_v) = −1`
  at an inert place negates the `α_i` and keeps the `α_i α_j`, and
  `χ_w(ϖ_v) χ_w̄(ϖ_v) = ω_{E/F}(ϖ_v) = 1` at a split place keeps `A_w ⊗ A_w̄`, so
  `L_v(s, μ ⊗ (χ ∘ det), As^±) = L_v(s, μ, As^∓)`; the finitely many other places outside S
  contribute unramified Asai factors of μ, which are holomorphic and nonzero on `Re(s) ≥ 1` by
  the same bound.
- Route for (ii). The factorization of §AL.4.1.3 holds on `Re(s) > 2`, where the three Euler
  products converge absolutely (§AL.4.1.2 with the bound of §AL.3.3.8), hence as meromorphic
  functions. When `μ^c ≅ μ^∨` its left side is `L^S(s, μ × μ^∨)`, which has a simple pole at
  `s = 1` (AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3). By (i) neither factor vanishes at `s = 1`, so their orders there are at
  most 0 and add up to −1: one is −1 and the other 0. An unramified Asai factor at `v ∉ S` is
  finite and nonzero at `s = 1`, since `|α_i| < q_w^{1/2} = q_v` at an inert place and the products
  of eigenvalues of `A_w` and `A_w̄` have absolute value less than `q_v` at a split one (§AL.3.3.8),
  so enlarging S changes neither order.

*Needs:* §7.1; ModularityAndLanglandsExtensions §3.4; AutomorphicLFunctionsAndLocalFactors
§AL.4.1.3 (Asai factors and the factorization of `L^S(s, μ × μ^c)`), §AL.4.1.2 (partial Euler
products), §AL.3.3.8 (the Jacquet–Shalika bound), §AL.3.4.2 (global Whittaker factorization) and
§§AL.3.6.1, AL.3.6.3 (the simple pole of `L^S(s, μ × μ^∨)` at `s = 1`); AutomorphicSpectralTheory
§§1.2–1.15a (Eisenstein series, constant terms, intertwining operators and their continuation),
§2.4 (meromorphic continuation of the Eisenstein series and intertwining operators, and their
regularity on the unitary axis) and §2.5 (factorization of the intertwining operators over the
places).

**Checks.**

- For split `SO_{2n+1}`, `1 ⊠ ν_{2n}` lies in `Ψ(G)` (orthogonal times symplectic is symplectic),
  and for `n ≥ 2`, `(1 ⊠ ν_{2n−1}) ⊞ 1` does not (two orthogonal constituents of multiplicity one);
  for `n = 1` the two constituents coincide and the sum is `2·(1 ⊠ ν₁)`, which lies in `Ψ(G)`.
- For `Sp_{2n}`, `μ ⊞ μ^∨ ⊞ 1` with μ non-self-dual lies in `Ψ(G)` and is not discrete.
- For `SO₃ ≅ PGL₂`, `2·(χ ⊠ ν₁)` with `χ² = 1` lies in `Ψ(G)` but not in `Ψ₂(G)`, while
  `(χ ⊠ ν₁) ⊞ (χ' ⊠ ν₁)` with distinct χ, χ' of square 1 does not lie in `Ψ(G)`.
- For the symplectic and special orthogonal groups the parameters of `Ψ₂(G)` are the discrete
  parameters of ModularityAndLanglandsExtensions §3.8; for unitary groups they are those of
  EndoscopicTransferAndUnitaryTraceComparison §11.0e. The larger set of multiplicity-free
  parameters in `Ψ̃(N)` with the determinant condition does not agree: it contains `μ ⊞ μ^∨` for
  a non-self-dual cuspidal μ of `GLₙ` and split `SO_{2n}`, which is not discrete.
- For `m = 1` a Hecke character χ of `𝔸_Eˣ/Eˣ` with `χ χ^c = 1` restricts to `𝔸_Fˣ` as 1 or as the
  quadratic character `ω_{E/F}` of `E/F`, and its partial Asai L-functions are the partial Hecke
  L-functions of `χ|_{𝔸_Fˣ}` and `χ|_{𝔸_Fˣ} ω_{E/F}`: χ is conjugate orthogonal exactly when
  `χ|_{𝔸_Fˣ} = 1`. Taking the sign from `As⁻` instead would reverse every unitary parity.

### 7.3 Localization

For a place v define the localization `ψ_v = ⊕ ℓ_i (φ_{μ_{i,v}} ⊠ ν_{b_i})`, where `φ_{μ_{i,v}}` is
the L-parameter of `μ_{i,v}` given by `rec` (SmoothRepresentationsOfLocalGroups SR.5.2) at finite
places, converted by §3.2, and at infinite places the contragredient
`recGL(μ_{i,v})^∨ = recGL(μ_{i,v}^∨)` of the parameter given by `recGL` of
AutomorphicFormsOnReductiveGroups §2.5 (Mok, §2.3, p. 18; Arthur, outline §2, p. 6). The
contragredient matches the normalizations: `rec` uses the arithmetic Artin map, while `recGL` pulls
characters back along the archimedean identification of the Conventions, which belongs to the
geometric normalization; the arithmetic one composes it with `x ↦ x⁻¹` (§0.1). Under the
geometric normalization at every place (uniformizers to geometric Frobenius, `recGL` itself at the
infinite places) the localization is the family `(ψ_v^∨)`.

- `ψ_v ∈ Ψ⁺(GL_N)` and it is self-dual (resp. conjugate self-dual), because both correspondences
  commute with contragredients.
- In the unitary case `ψ_v` is a parameter of `GL_N` over `E ⊗_F F_v`: at a place v not split in
  E, one element of `Ψ⁺(GL_N)` over `E_w` for the place w over v, conjugate self-dual; at a split
  place `v = ww̄`, a pair `(ψ_w, ψ_w̄)` of elements of `Ψ⁺(GL_N)` over `E_w = E_w̄ = F_v` with
  `ψ_w̄ ≅ ψ_w^∨`, since `μ^c ≅ μ^∨` exchanges the two components (Mok, §2.3, pp. 18–19).
- For `ψ ∈ Ψ(G)`, `ψ_v` factors through `ᴸG_v` (in the unitary case through the localization of
  the L-embedding of §7.2) once the local parameters of the self-dual
  constituents have the type of the constituent, which the classifications of
  EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.0e and §§11.0g–11.0h supply. By §6.2 the
  factorization is unique up to `Ĝ(ℂ)`-conjugacy, and up to `O_{2n}(ℂ)`-conjugacy for `SO_{2n}`, so
  ψ_v defines an element of `Ψ⁺(G_v)`, for `SO_{2n}` an orbit in `Ψ⁺(G_v)` of the Θ of order 2 of
  §5.2, acting by `ψ ↦ θ̂ ∘ ψ` as on `Φ(G_v)`.
- The localizations are the parameters of the isobaric representation `π_ψ` of §7.1. Defining
  `ψ_w` by the same formula at every place w of F (of E in the unitary case), prove that the
  parameter attached to the local component `π_{ψ,w}` as in the localization, `rec(π_{ψ,w})`
  converted by §3.2 at finite w and `recGL(π_{ψ,w})^∨` at infinite w, is `φ_{ψ_w}` (§6.1).
  The local component is the irreducible
  representation whose Langlands data is the union of those of the twists
  `μ_{i,w} |det|^{(b_i−1)/2−j}`, each taken `ℓ_i` times (AutomorphicLFunctionsAndLocalFactors
  §AL.R.4, whose quotient is specified by the local Langlands classification). Both `rec` and `recGL`
  send it to the direct sum of the parameters of these twists: at finite w by
  EndoscopicTransferAndUnitaryTraceComparison §10.26, which forms the parameter of a Langlands
  quotient block by block, and §10.30, which identifies that parameter with the classical
  correspondence in the geometric normalization, transported by inversion as in
  SmoothRepresentationsOfLocalGroups SR.5.2; at infinite w by the construction of `recGL` through
  normalized induction and Langlands quotients (AutomorphicFormsOnReductiveGroups §2.5). Twisting
  by `|det|^e` multiplies `rec(·)` and `recGL(·)^∨` by `‖·‖^{−e}` (§0.1, and the twist Check of
  AutomorphicFormsOnReductiveGroups §2.5), and the exponents
  `(b−1)/2 − j`, `0 ≤ j < b`, being symmetric about 0, `⊕_j ‖·‖^{−((b−1)/2−j)} = ν_b(d(·))`; the sum
  is `⊕ ℓ_i φ_{μ_{i,w}} ⊗ ν_{b_i}(d(·)) = φ_{ψ_w}`.

*Needs:* §7.2; §7.1; §6.1; §6.2; §5.2; §3.2; §0.1; SmoothRepresentationsOfLocalGroups SR.5.2;
AutomorphicFormsOnReductiveGroups §2.5; AutomorphicLFunctionsAndLocalFactors §AL.R.4;
EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30, §§11.0d–11.0e, §§11.0g–11.0h.

**Checks.**

- For `ψ = χ` a unitary Hecke character, `ψ_v` is the character `χ_v ∘ Art⁻¹` of `W_{F_v}` at a
  finite place, the Artin map sending a uniformizer to an arithmetic Frobenius as in the
  normalization of `rec` in SmoothRepresentationsOfLocalGroups SR.5.2, `χ_v⁻¹ ∘ N` at a real
  place and `χ_v⁻¹` on `W_ℂ = ℂˣ` at a complex place. For `χ = |·|_𝔸^{it}` with real `t ≠ 0` this
  is `‖·‖^{−it}` at every place. Taking `recGL(χ_v) = ‖·‖^{it}` at the real places would join the
  finite components of χ to the infinite components of `χ^∨`, and a continuous character of
  `𝔸_Fˣ/Fˣ` is determined by its finite components (`Fˣ·𝔸_{F,f}ˣ` is dense in `𝔸_Fˣ`).
- Nothing in the definition bounds `ψ_v`: if a cuspidal μ on `GL₂` had at v the complementary-series
  component `Ind(|·|^β, |·|^{−β})`, `0 < β < 1/2`, then `ψ_v = ‖·‖^β ⊕ ‖·‖^{−β}`, which is not
  bounded. Localizations are therefore taken in `Ψ⁺`, which needs no Ramanujan bound.
- The contragredient at the infinite places changes no `ψ_v` of a symplectic or orthogonal group,
  whose constituents are self-dual or occur with their duals, but it changes those of unitary
  groups. For E imaginary quadratic over `ℚ` and a Hecke character χ of E with `χ χ^c = 1` and
  `χ_∞(z) = (z/z̄)^k`, `k ≠ 0`, the localization at the infinite place is `(z/z̄)^{−k}` on
  `W_ℂ = ℂˣ`, while `recGL(χ_∞) = (z/z̄)^k`; the two differ, `ψ_v^∨ ≅ ψ_v^c` being in general
  not `ψ_v`.
- For `ψ = 1 ⊠ ν₂` over `ℚ`, an element of `Ψ(SO₃)`, `π_ψ = |det|^{1/2} ⊞ |det|^{−1/2}` is the
  trivial representation of `GL₂(𝔸_ℚ)`. At a prime p the trivial representation is the Langlands
  quotient of `Ind(|·|^{1/2} ⊗ |·|^{−1/2})`, and `rec` sends it to `‖·‖^{1/2} ⊕ ‖·‖^{−1/2}` with
  `N = 0`, which is `φ_{ψ_p}`; the Steinberg representation, the other constituent, has the same
  restriction to `W_{ℚ_p}` with `N ≠ 0`, that is the parameter `ν₂` on the first `SL₂(ℂ)`, which is
  not `φ_{ψ_p}`. At the infinite place `recGL` of the trivial representation is
  `|N(·)|^{1/2} ⊕ |N(·)|^{−1/2} = ‖·‖^{1/2} ⊕ ‖·‖^{−1/2}` (AutomorphicFormsOnReductiveGroups §2.5),
  its own contragredient, which is `φ_{ψ_∞}`.

### Examples

The `SO_{2n+1}` parity examples and the non-discrete `μ ⊞ μ^∨ ⊞ 1` for `Sp_{2n}` test the layer.

### Dependencies

Layer 6; AutomorphicFormsOnReductiveGroups §§2.5, 3.2, 4.2; AutomorphicLFunctionsAndLocalFactors
§§AL.R.4, AL.3.3.8, AL.3.4.2, AL.3.6.1, AL.3.6.3, AL.3.7.2, AL.4.1.2 and AL.4.1.3;
AutomorphicSpectralTheory
§§1.2–1.15a, 2.4 and 2.5; ModularityAndLanglandsExtensions §3.4;
EndoscopicTransferAndUnitaryTraceComparison §§10.26, 10.30, 11.0d–11.0e, 11.0g–11.0h;
SmoothRepresentationsOfLocalGroups SR.5.2.

## Layer 8: tame inertia and the DeBacker–Reeder L-packet labels

In §8.1 let E be a nonarchimedean local field with residue field 𝔽_q. Start with
E = 𝔽_q((t)), then consider finite extensions of ℚ_p. In §§8.2–8.6 use only the latter.
Let G be a connected reductive group over E which splits over an unramified extension. Fix its quasi-split inner form, a pinned dual group Ĝ, a dual maximal torus T̂ and its absolute Weyl group W. In §§8.2–8.6 take G quasi-split and use its pure inner forms. In this layer E denotes the local field and F denotes arithmetic Frobenius.

Write W_E, I_E and P_E for the Weil group, inertia and wild inertia. Choose a generator τ of tame inertia and an arithmetic Frobenius lift F, so FτF⁻¹ = τ^q modulo P_E. Write σ for the pinned action of F on Ĝ. Fix compatible roots of unity for the finite-torus duality and the identification of tame inertia. Use k = 𝔽̄_ℓ with ℓ ≠ p in the modular case. Use ℂ in the ordinary case and specify a field isomorphism when transporting the construction to ℚ̄_ℓ. Continuity conditions on inertia refer to finite image with open kernel.

### 8.1 Geometric labels and the Frobenius convention

**Evaluation on tame inertia.** In equal characteristic, Eteve compares the Genestier–Lafforgue
parameter of a depth-zero representation with its Lusztig label (Definition 4.1.5 and
Theorem 4.1.6). Evaluation at τ takes values in the conjugacy quotient T̂/W.
Separate this operation from classifying the inertia maps themselves.

For each coefficient field let S consist of the W-orbits of points s of T̂ of finite order
prime to p for which σ(s) is W-conjugate to s^q. Prove finiteness by taking the union over W
of the kernels of the isogenies q − wσ on T̂.

Prove that S parametrizes the Ĝ-conjugacy classes of tame inertia maps with **semisimple**
value at τ that extend to Weil cocycles. In characteristic zero finite image suffices.
Over 𝔽̄_ℓ, semisimplicity of this value is equivalent to the cyclic image having order prime
to ℓ. Indeed, diagonalize the value in a faithful representation and use that roots of unity
in 𝔽̄_ℓ have order prime to ℓ. Conversely, if the order m is prime to ℓ, the polynomial
X^m − 1 has distinct roots. Prove that the resulting semisimple class meets T̂ in one
W-orbit. For a representative s in that orbit, an extension needs an element n of Ĝ satisfying

    n σ(s) n⁻¹ = s^q .

The following Lean predicate isolates the relation in the dual group after right multiplication by n. The pinned automorphism, the finite-order condition on s and the choice of q come from the Weil data.

```lean
namespace DepthZero

def IsTameFrobenius {G : Type _} [Mul G] [Pow G Nat]
    (q : Nat) (σ : G → G) (s n : G) : Prop :=
  n * σ s = s ^ q * n

end DepthZero
```

Conversely choose a normalizer lift of a suitable Weyl element and check the relations of W_E/P_E. This gives existence, without choosing a canonical extension.

For any tame Weil cocycle with finite inertia image, prove that evaluation in the
conjugacy quotient gives the W-orbit of the semisimple part of its value at τ.
Indeed Jordan decomposition commutes with the pinned action and conjugation.
Taking semisimple parts in the Frobenius relation puts this orbit in S. Show that
in every algebraic representation the trace is unchanged on passing to the semisimple
part, by restricting to each eigenspace and using unipotence. Conclude by Chevalley
restriction and separation of semisimple classes. This defines the evaluation used
in Eteve’s equal-characteristic diagram and in Fu’s mixed-characteristic comparison.
It does not prove that a given parameter is tame.

**Check.** For split GL₂ over 𝔽̄_ℓ with ℓ ≠ p take u = [[1,1],[0,1]]. Sending τ to u
through the cyclic quotient of order ℓ gives an inertia map with open kernel.
For n = diag(q,1), compute n u n⁻¹ = [[1,q],[0,1]] = u^q. This map extends, but u is
nontrivial unipotent and cannot be conjugated into T̂. Its semisimple part is 1.
The label of that part cannot distinguish this map from the trivial inertia map.

*Needs:* §§0.1–0.4, 3.1, 3.3; ReductiveGroups §§4.1–4.3, 7.1–7.2, 7.5; ReductiveGroupsPartII §§RG2.5.1–RG2.5.2; ReductiveGroupsPartIII §§0.3, 0.5.

### 8.2 Enhancements and pure inner forms

Use characteristic zero. Let φ be a tame regular semisimple elliptic Langlands parameter in the sense of DeBacker–Reeder §4.1. Require that the full centralizer of φ(I_E) in Ĝ be a maximal torus. Conjugate it to T̂. Show that the commuting SL₂ acts trivially. Use geometric Frobenius Φ = F⁻¹ in their convention. Convert the cocycle explicitly by φ(Φ) = σ⁻¹(φ(F)⁻¹) for the group component.

Let X = X_*(T) for the reference torus T of the quasi-split group. Write ϑ for the arithmetic action on X. Recover w from the normalizer part of the geometric Frobenius value using the Weyl anti-isomorphism of DeBacker–Reeder §4.1. Set d = wϑ. Prove that the action on T̂ of the full geometric Frobenius value has pullback d on X. Write d̂ for this action. Ellipticity means that (T̂^d̂)° equals the identity component of the pinned Frobenius invariants of Z(Ĝ).

Identify the centralizer S_φ of §4.1 with the fixed subgroup T̂^d̂. Compute the pure inner component group C_φ = π₀(S_φ). Prove the isomorphism

    torsion(X/(1−d)X) ≅ Irr(C_φ).

Write X_w for the inverse image of the torsion subgroup in X. For λ ∈ X_w call the resulting character ρ_λ. Restrict it along the map from the fixed dual centre, and apply Kottwitz duality to get r(λ) ∈ H¹(E,G). Prove compatibility with the quotient by coroots and Frobenius coinvariants. For a class ω, define Irr(C_φ,ω) as the corresponding fibre. Keep the pure inner twist as part of the datum.

*Needs:* §8.1; ReductiveGroups §§4.2–4.3, 7.5; ReductiveGroupsPartII §§RG2.1.5, RG2.5.1–RG2.5.2; §§1.1–1.2, 1.9, 3.1–3.2, 4.1; EndoscopicTransferAndUnitaryTraceComparison §§1.1–1.2, 1.11.

**Check.** In PGL₂ over ℂ the class of diag(−1,1) has a torus as connected centralizer. The permutation matrix also centralizes the class. Replacing the full centralizer condition by a dimension test would admit this example.

### 8.3 The torus character and its central restriction

Construct the unramified torus with Frobenius action d on X. Identify its bounded subgroup modulo the first congruence subgroup with the corresponding finite torus. Pair the inertial point with that quotient, using the character convention of §8.1 and the finite torus duality of DeligneLusztigTheory §3.1. Identify the valuation quotient with X^d and split it by a uniformizer.

Put Ĝ_ab = Ĝ/Ĝ_der. Prove that 1 − d̂ on T̂ ∩ Ĝ_der is an isogeny by ellipticity. Deduce the isomorphism of DeBacker–Reeder (16)

    T̂/(1−d̂)T̂ ≅ Ĝ_ab/(1−σ⁻¹)Ĝ_ab .

Lift the image of the geometric Frobenius component in the right quotient to a representative t in T̂ on the left. On μ ∈ X^d take the value μ(t). Combine this character with the bounded character. Prove independence of the representative and check the change of uniformizer against the change of reciprocity splitting. Prove equivariance for torus automorphisms and regularity from the full centralizer condition. Prove the depth-zero reciprocity formula for unramified tori by descent from a splitting field. Compare the norm on units and the valuation pairing on invariant cocharacters. Under this correspondence, identify the parameter of its restriction to Z(G)° with the projection of φ to Ĝ_ab. Check the reciprocity direction on the split one-dimensional torus.

*Needs:* §8.2; ClassFieldTheory §7.1; EndoscopicTransferAndUnitaryTraceComparison §1.2; ReductiveGroupsPartII §RG2.3.2; DeligneLusztigTheory §§1.8, 3.1.

### 8.4 Detecting inertia by specialization

The proof of Fu, Lemma 5.1.1 (pp. 55–56, equations (5.3)–(5.11)), compares points of the
finite Frobenius-fixed locus in T̂/W by reduction at infinitely many primes. Fu invokes
[DL25] there for triviality on wild inertia. The criterion below instead compares character
values and derives the wild-inertia step from the trace identities on all powers.

Prove the following characteristic-zero criterion. Fix φ as in §8.2 and a second Weil cocycle ψ with finite inertia image. Write s for the inertial point of φ. Assume that values on inertia of the characters used below lie in a common number field. Use prime ideals of that field outside the denominators of these values. Assume that at infinitely many such primes the specialized characters of ψ agree on inertia with the tame map sending τ to the reduced point s. Use a faithful representation of Ĝ and a finite family of characters separating semisimple conjugacy classes. Require the agreement on all powers of representatives of the finite joint inertia image.

Show that the two inertia maps are conjugate. For wild inertia apply the trace identities to all powers of each element. A nonzero algebraic number has only finitely many prime divisors. Lift the identities and use Newton identities and finite order in characteristic zero to conclude triviality. Then compare the values of both maps at τ by separation of semisimple classes. Check independence of a simultaneous change of tame generator and roots of unity.

*Needs:* §§8.1–8.2; ReductiveGroupsPartIII §§0.3, 0.5.

**Check.** The values 1 and −1 on the generator of a cyclic group of order two coincide after reduction at 2. Agreement in one residual characteristic alone does not give the lifting criterion.

### 8.5 Uniqueness with the connected central character

Fix φ as in §8.2. Write h for the projection Ĝ → Ĝ_ab, with Ĝ_ab identified with the dual of Z(G)°. Suppose ψ is a Weil cocycle with inertia conjugate to that of φ and [hψ] = [hφ] in H¹(W_E,Ĝ_ab). Prove that ψ and φ are conjugate, as in Fu Lemma 5.2.1.

Align the two restrictions to inertia. Use surjectivity of h on T̂ to lift an abelian coboundary and make the projected Frobenius values equal without disturbing inertia. Write n = φ(F), x = ψ(F) for the group components. Then x n⁻¹ centralizes s^q. Since s has finite order prime to p, this centralizer equals T̂. Thus x n⁻¹ lies in T̂ ∩ Ĝ_der. On this torus the automorphism θ = Ad(n)σ has finite fixed group by ellipticity. Prove surjectivity of u ↦ u⁻¹θ(u) and use it to remove the discrepancy by conjugation. Verify the cocycles on both generators.

*Needs:* §§0.3, 3.1, 8.2–8.3; ReductiveGroups §§4.2–4.3, 7.5.

**Checks.** In GL₂ with θ exchanging the diagonal entries, u = diag(1,a) gives u⁻¹θ(u) = diag(a,a⁻¹). Drop ellipticity and take q > 2 and distinct split inertial eigenvalues fixed by q-power. The two Frobenius matrices 1 and diag(2,1/2) then have the same determinant and satisfy the same relation with inertia. They are not conjugate.

### 8.6 DeBacker–Reeder L-packets on pure inner forms

Fix a tame regular semisimple elliptic parameter φ as in §8.2. Use the torus character of §8.3.
SmoothRepresentationsOfLocalGroups §§SR.6a.5–SR.6a.6 construct the descended cocycle u_λ and
the compactly induced representation π_λ for each λ ∈ X_w. Use their equivalence criterion
to index the representations on each pure inner form.

For each ω let Π(φ,ω) consist of the classes [u_λ,π_λ] for r(λ) = ω under simultaneous
transport of cocycle and representation. Show that ρ_λ ↦ [u_λ,π_λ] gives a well-defined
bijection from Irr(C_φ,ω) to Π(φ,ω), as in DeBacker–Reeder Theorem 4.5.3. Indeed the kernel
of the lattice map to enhancements is (1−d)X, exactly the relation on the inducing data.
Check that the central restriction selects the same ω on both sides. Keep the pure twist
in the equivalence relation of §5.2. If an assignment as in §5.2 agrees on these members,
prove the inclusion in its fibre over φ. Equality with that entire fibre would also require
exhaustion. The bijection here concerns the constructed family.

Prove the following comparison for a member π. Let ψ be a Weil cocycle with finite inertia image
satisfying the specialization hypotheses of §8.4 and the connected-central-character
condition of §8.5. Use §8.4 to align inertia and §8.5 to identify ψ with φ up to conjugacy.
SmoothRepresentationsOfLocalGroups §SR.6a.7 supplies the reduction of the finite type for
applications of this criterion.

For Fu Theorems 1.0.6 and 1.0.7, the comparison across coefficient fields, compatibility with
the connected central character and the identification of modular inertia with the Lusztig
label require independent proofs. For Theorem 1.0.6 take the unramified group and exclude
primes dividing p times the order of the component group of Z(G). Both theorems use
Assumptions 2.4.1 and 4.3.1. Neither the nearby-cycles comparison for shtukas nor twisted
hyperbolic localization follows from these parameter calculations.

*Needs:* §§5.2, 8.1–8.5; SmoothRepresentationsOfLocalGroups §§SR.6a.5–SR.6a.7.

**Checks.** For split GL₁ recover the single character prescribed by reciprocity. For split GL₂ with d interchanging the two basis vectors, X/(1−d)X is infinite cyclic. Its torsion subgroup is zero, so the construction gives one member. Varying the unramified central data can still change the packet with inertia fixed.

## Downstream consumers

SmoothRepresentationsOfLocalGroups §SR.6a.2 uses the semisimple labels of §8.1.
Its §§SR.6a.5–SR.6a.6 use the lattice and the character of §§8.2–8.3 to construct the inducing
pairs. Only then does §8.6 use §§SR.6a.5–SR.6a.7 to index the packet and compare parameters.
The construction of the representations requires no packet bijection.

The roadmaps that state narrower forms of these objects are compared with in Checks; they do not
consume this one. Roadmaps stating the Kottwitz conjecture for local shtuka spaces
(Hansen–Kaletha–Weinstein), depth-zero L-packets of classical groups (Lust–Stevens) or Arthur
parameters of cuspidal automorphic modules (Jiang–Zhang) would build on Layers 1, 4, 5 and 7.

## Scope and ownership

This roadmap owns: the Weil datum and complex L-group interface (Layer 0); the identification of
L-groups along inner twists, pure, extended pure and rigid inner twists over local fields, the
archimedean Kottwitz set, Kaletha's group u with its canonical class, and the duality for rigid
inner twists (Layer 1); parabolic subgroups of the L-group and relevance (Layer 2); L-parameters,
their Weil–Deligne form and coefficient-general Weil and Galois parameters (Layer 3); centralizers,
the four component groups, discrete and supercuspidal parameters and temperedness (Layer 4);
Whittaker data as conjugacy classes over every local field, with genericity over archimedean
fields, assignments, also modulo pinned outer automorphisms, L-packets and enhancements (Layer 5);
local Arthur parameters, with those of unitary groups as conjugate self-dual representations
(Layer 6); and formal global Arthur parameters of quasi-split classical groups with their isobaric
representations and localizations, and the sign of a conjugate self-dual cuspidal representation
(Layer 7). Layer 8 owns the tame inertia labels, the pure-inner-form enhancement fibres,
the character of the unramified torus, and the parameter comparison for the explicitly
constructed DeBacker–Reeder family. It makes no claim of stability or a general correspondence.
SmoothRepresentationsOfLocalGroups §§SR.6a.5–SR.6a.6 own the compact induction and the
equivalence of inducing data used in §8.6.

It leaves to named roadmaps:

- the dual group, the L-group and their functoriality: ReductiveGroupsPartII §RG2.5;
- inner twists over an arbitrary field: ReductiveGroups §9D.10; inner twists in characteristic 0
  are stated by EndoscopicTransferAndUnitaryTraceComparison §1.6, a special case;
- standard parabolic subgroups and the type of a parabolic subgroup over an algebraically closed
  field: FlagVarieties §§2.2, 3.1, 3.2. FlagVarieties works over algebraically closed fields and is
  built on ReductiveGroups Layer 7, so the Galois action on types and the rational parabolics of a
  quasi-split group, which use both, are stated here in §2.3;
- nonabelian Galois cohomology, Tate–Nakayama for tori and Kottwitz's map:
  EndoscopicTransferAndUnitaryTraceComparison §§1.1, 1.2, 1.11;
- `B(G)`, basic classes and `J_b` over nonarchimedean fields: BunGAndNewtonStrata;
- moduli, stacks and semisimple parameters with ℓ-adic coefficients, and the ℓ-adic
  Weil–Deligne parameters with Grothendieck's monodromy comparison: LanglandsParameterStacks
  §§0.2, 1.13, 1.15, 2.5, compared in §§3.2–3.3; §3.2 is the complex comparison, of the `SL₂(ℂ)`
  factor with the monodromy operator;
- generic characters, Whittaker data and Whittaker functionals over nonarchimedean fields, and
  the invariance of genericity under the Whittaker datum there: SmoothRepresentationsOfLocalGroups
  SR.2.3; §5.1 uses them and extends the notion of Whittaker datum to archimedean fields;
- the existence of packets, character identities and endoscopic transfer:
  EndoscopicTransferAndUnitaryTraceComparison §§11.0d–11.4, ModularityAndLanglandsExtensions §§3.13,
  3.17, 5.3, LocalLanglandsCorrespondenceForG2;
- the `GLₙ` correspondences: SmoothRepresentationsOfLocalGroups SR.5.2 (`rec`) and
  AutomorphicFormsOnReductiveGroups §2.5 (`recGL`);
- the type of a self-dual cuspidal representation: ModularityAndLanglandsExtensions §3.4; the Asai
  factors and the factorization of `L^S(s, μ × μ^c)`: AutomorphicLFunctionsAndLocalFactors
  §AL.4.1.3; Eisenstein series and intertwining operators: AutomorphicSpectralTheory.

Narrower forms, recorded as agreement Checks: ExceptionalThetaCorrespondencesForG2 §§0.7–0.8 (split
groups, p-adic fields of characteristic 0; §§3.1, 3.2, 4.1, 4.2, 5.3);
ModularityAndLanglandsExtensions §3.8 (discrete parameters; §7.2) and §3.13 (§§4.1, 5.3);
EndoscopicTransferAndUnitaryTraceComparison §11.0e (§7.2); GanGrossPrasadUnitaryGroups §3.1
(tempered parameters of unitary groups over local fields of characteristic 0; §6.2);
AutomorphicFormsOnReductiveGroups §2.5 (`IsBoundedParameter`, §4.2); Tau Ceti's Weil–Deligne
parameters (§3.2).

Rigid inner twists over local fields of positive characteristic, which need Dillery's gerbes for
the non-smooth profinite group scheme u (Dillery, *Rigid inner forms over local function fields*,
§3 and §7.1), are outside this roadmap; over such fields the rigidifications stated here are the
pure and the extended pure ones. Discrete series parameters of specific families, Vogan packets of
specific groups, stable characters and the Arthur-packet conjectures are not in scope.

## Exact supplier contracts

### From Mathlib

`SemidirectProduct` (L-group carrier), `Matrix.SpecialLinearGroup`, `ContinuousMonoidHom`,
`TopologicalAbelianization`, `continuousCohomology` (continuous group cohomology, for §1.6);
assumed as at the pin.

### From Tau Ceti

- Weil groups: `TauCeti.ClassFieldTheory.WeilGroup`, `TauCeti.ClassFieldTheory.weilToAbsolute`,
  `TauCeti.ClassFieldTheory.weilDegree` (arithmetic Frobenius has degree 1,
  `TauCeti.ClassFieldTheory.weilDegree_eq_ofAdd_one_iff`), `TauCeti.ClassFieldTheory.ker_weilDegree`,
  `TauCeti.ClassFieldTheory.weilArtinMap`, `TauCeti.ClassFieldTheory.weilDegreeAbelianization_weilArtinMap`,
  `TauCeti.ClassFieldTheory.localWeilArtinEquiv` (characteristic 0 only),
  `TauCeti.ClassFieldTheory.WeilGroupReal`, `TauCeti.ClassFieldTheory.WeilGroupReal.j`,
  `TauCeti.ClassFieldTheory.WeilGroupReal.includeComplex`, `TauCeti.ClassFieldTheory.WeilGroupReal.normHom`,
  `TauCeti.ClassFieldTheory.WeilGroupReal.logNormUnipotent`, `TauCeti.ClassFieldTheory.WeilGroupComplex`,
  `TauCeti.ClassFieldTheory.IsBoundedParameter` (relatively compact image in `GLₙ(ℂ)`).
- For §3.4 use `TauCeti.ClassFieldTheory.WeilGroupReal.j_sq` and
  `TauCeti.ClassFieldTheory.WeilGroupReal.j_mul_includeComplex_mul_inv_j`, and the splitting formulas
  `TauCeti.DeligneTorus.complexSplitting_real`, `TauCeti.DeligneTorus.complexSplitting_diagonal` and
  `TauCeti.DeligneTorus.complexSplitting_mu`.
- Weil–Deligne parameters: `TauCeti.WeilDeligneParameter` (with `r(w) N r(w)⁻¹ = q^{deg w} N`),
  `TauCeti.LocalWeilDeligneParameter`, `TauCeti.WeilDeligneParameter.IsFrobeniusSemisimple`,
  `TauCeti.WeilDeligneParameter.special` (weights `ω^i`, `ω = q^{deg}`).
- Algebraic groups: `TauCeti.SpecialLinear.coordinateHopfAlgebra`, `TauCeti.SpecialLinear.pointsMulEquiv`,
  `TauCeti.HopfAlgebra.Point.jordanDecomposition`,
  `TauCeti.HopfAlgebra.Point.isSemisimple_isUnipotent_unique`,
  `TauCeti.PointTopology.instTopologicalSpaceWithConv`, `TauCeti.PointTopology.isTopologicalGroup`.
- For §1.6: `TauCeti.NormTorus.diagonalRootsOfUnity` (the diagonal `μ_n(R)` in `μ_n(E ⊗_F R)`)
  and `TauCeti.zHat` (the profinite integers).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.0a.3 supplies the Deligne torus, its complex splitting and the diagonal cocharacter for §3.4.

§RG2.5.1 (*dual-based-root-datum*, *langlands-dual-group*, *galois-action-on-dual-group*: Ĝ over
`ℤ` with pinned Galois action of finite image, with its unitary check *galoisAction_unitary* in
§6.2; *pinned-automorphisms*, with *dual-based-root-datum*, for the dual θ̂ of a pinned
automorphism in §5.2), §RG2.5.2 (*l-group* in its Galois, finite and Weil
forms, *l-group-change-of-pinning*, *dual-centre-and-fundamental-group*, *l-group-levi-subgroup*,
*dual-isogenies-and-products*), §RG2.1.1 (*steinberg-quasi-split*), §RG2.1.2 (root subgroups),
§RG2.1.5 (`π₁(G)`). The construction of RG2.5 uses only the Galois group of the base field and is
applied here over every local field and number field.

Layer 8 uses §§RG2.1.5, RG2.3.2 and RG2.5.1–RG2.5.2 for the Kottwitz homomorphism, torus models and duality.

### From TauCetiRoadmap.ReductiveGroups

§4.2 supplies the description of groups of multiplicative type for the image torus in §3.4.

§4.1 (Jordan decomposition), §4.3 (tori), §§3.1, 3.3, 3.5 (closed subgroups, quotients, component
groups), §7.1 (Borel subgroups over a field and over `F̄`), §7.2 (root datum), §7.3 (parabolic
subgroup schemes over a field, conjugacy over `ℂ`, Levi complements, parabolics as `P_G(λ)`), §9B.6
(orthogonal groups), §9D.1 (groups of multiplicative type), and §9D.10 (*inner twists over an
arbitrary field*): inner twists of a connected reductive group over any field via `F^sep`, their
equivalence, the bijection with `H¹(F, G_ad)`, the existence and uniqueness of the quasi-split
inner form, and composition of inner twists.

Layer 8 uses §§4.1–4.3, 7.1–7.2 and 7.5 for Jordan decomposition, tori, Weyl groups and semisimple centralizers.

### From TauCetiRoadmap.FlagVarieties

§2.2 (over an algebraically closed field, the smooth closed subgroups containing a Borel subgroup B
are the standard parabolics `P_J`, `J ⊆ S`), §3.1 (every parabolic is conjugate to exactly one
`P_J`; its type J, invariant under conjugation, with equal types giving conjugate parabolics), §3.2
(a point normalizing `P_J` lies in `P_J`). They are applied to `G'_{F̄}` in §2.3 and to Ĝ over `ℂ`
in §2.2.

### From TauCetiRoadmap.ModularCurves

§0.5 (descent of closed subschemes along an affine, flat and surjective morphism), used in §2.3 to
descend the standard parabolic of a Galois-stable type from `F^sep` to F.

### From TauCetiRoadmap.EndoscopicTransferAndUnitaryTraceComparison

§1.1 (nonabelian `H¹` of a profinite group with twisting), §1.2 (Tate–Nakayama for tori over local
fields of characteristic 0), §1.9 (abelianization, and surjectivity from a fundamental torus),
§1.11 (Kottwitz's map), §10.26 (the parameter of a Langlands quotient formed block by block) and
§10.30 (its identification with the classical correspondence), in §7.3, §§11.0d–11.0e and
§§11.0g–11.0h (classifications used in §7.3), and §11.0e (agreement Check of §7.2).

Layer 8 uses §§1.1–1.2 and 1.11 for nonabelian cohomology and Kottwitz duality in §8.2,
and §1.2 for Tate–Nakayama duality in the torus character calculation of §8.3.

### From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors

§AL.R.4 (isobaric sums of cuspidal representations with norm twists, as Langlands quotients, and
their Satake polynomials) and §AL.3.7.2 (strong multiplicity one for isobaric sums), in §§7.1
and 7.3;
§AL.4.1.3 (*Asai factors over a quadratic extension*), in §7.2: for a quadratic extension `E/F` of
number fields and a unitary cuspidal representation μ of `GL_m(𝔸_E)`, the unramified Asai factors
`L_v(s, μ, As^±)` and the factorization `L^S(s, μ × μ^c) = L^S(s, μ, As⁺) L^S(s, μ, As⁻)` of Euler
products, place by place; §AL.4.1.2 (absolute convergence of partial Euler products under a
uniform bound on the Frobenius eigenvalues), §AL.3.3.8 (the Jacquet–Shalika bound), §AL.3.4.2
(global Whittaker factorization, for the genericity of μ) and §§AL.3.6.1, AL.3.6.3 (the simple pole
of `L^S(s, μ × μ^∨)` at `s = 1`), in §7.2.

### From TauCetiRoadmap.AutomorphicSpectralTheory

§§1.2–1.15a (Eisenstein series of a connected reductive group over a number field, their constant
terms, the intertwining operators and their meromorphic continuation), §2.4 (continuation of the
Eisenstein series and intertwining operators, and their regularity on the unitary axis) and §2.5
(factorization of the global intertwining operator into local ones, with an Euler-product scalar on
vectors spherical outside S), applied in §7.2 to the Siegel parabolic subgroup of the quasi-split
unitary group in `2m` variables.

### From TauCetiRoadmap.BunGAndNewtonStrata

§0.6 (`B(G)`), §1.11 (classification by Newton point and κ, and `B(G)_basic ≅ π₁(G)_Γ`), §1.12
(decent representatives), §1.13 (`J_b`), §1.18 (basic classes, and the unique basic class with a
given κ), §1.44 (surjectivity onto `H¹(F, G_ad)` when `Z(G)` is a torus), over nonarchimedean
local fields of any characteristic.

### From TauCetiRoadmap.ArithmeticGaloisDuality

§R02.1.2 (Tate's inverse-limit theorem), §R02.1.5 (continuous extensions and `H²`, automorphisms
and `Z¹`, unbalanced cochain products), §R02.4.2 (local terms, archimedean included), in §§1.6
and 1.8.

### From TauCetiRoadmap.ClassFieldTheory

Layers 5, 8 and 9 (local duality and the Brauer invariant, local existence, the Weil group), in
§§0.1 and 1.6.

Layer 8 uses §7.1 for local reciprocity on units and the uniformizer convention in §8.3.

### From TauCetiRoadmap.ProfiniteCohomology

Layer 7 (Shapiro's lemma), in §1.6.

### From TauCetiRoadmap.SmoothRepresentationsOfLocalGroups

SR.0.4 (admissible representations), SR.2.3 (*whittaker-functionals*: generic characters,
Whittaker data and Whittaker functionals over nonarchimedean fields), SR.5.2 (*wd-raw-parameters*,
*classical-llc-normalization*: `rec`).

Layer 8 uses §§SR.6a.5–SR.6a.7 for the inducing pairs, their equivalence criterion and the reduction of the finite type.

### From TauCetiRoadmap.AutomorphicFormsOnReductiveGroups

§2.4 (`IrrAdmissible`), §2.5 (`recGL`, commuting with contragredients and character twists and
constructed through normalized induction and Langlands quotients), §§2.6–2.7
(`HasWhittakerModel`, Casselman–Wallach globalization), §§3.2, 4.2 (automorphic and cuspidal
representations).

### From TauCetiRoadmap.LanglandsParameterStacks

§0.1 (section equivalence of parameters and 1-cocycles), in §§3.1 and 3.3; §0.2 and §1.13
(comparison Checks of §§3.2–3.3).

### From TauCetiRoadmap.NilpotentOrbits

Layer 2 (Jacobson–Morozov and conjugacy of `sl₂`-triples), in §3.2.

### From TauCetiRoadmap.ModularityAndLanglandsExtensions

§3.4 (the symplectic or orthogonal type of a self-dual cuspidal representation), in §7.2; §3.8 and
§3.13 (agreement Checks of §§4.1, 5.3 and 7.2).

### From TauCetiRoadmap.ExceptionalThetaCorrespondencesForG2

§§0.7–0.8 (complex local parameters and component groups of split groups), agreement Checks of
§§3.1, 3.2, 4.1, 4.2 and 5.3.

### From TauCetiRoadmap.GanGrossPrasadUnitaryGroups

§3.1 (the centralizer of a tempered unitary parameter as a form-preserving centralizer, its
component group and the central element `[−Id]`), agreement Check of §6.2.

### From TauCetiRoadmap.DeligneLusztigTheory

Layer 8 uses §§1.8 and 3.1 for finite torus labels and the lattice convention for their duality.

### From TauCetiRoadmap.ReductiveGroupsPartIII

Layer 8 uses §§0.3 and 0.5 for Chevalley restriction and separation of semisimple classes by characters.

## References

- S. DeBacker and M. Reeder, [Depth-zero supercuspidal L-packets and their stability](https://annals.math.princeton.edu/wp-content/uploads/annals-v169-n3-p03.pdf), Annals of Mathematics 169 (2009), §§2.7–2.8 and 4.1–4.5, especially Theorem 4.5.3, pp. 832–833.
- Arnaud Eteve, [Faisceaux monodromiques, théorie de Deligne-Lusztig, et cohomologie des champs de chtoucas en profondeur 0](https://webusers.imj-prg.fr/~jean-francois.dat/enseignement/memoires/theseArnaud.pdf), doctoral thesis, Sorbonne Université (2023), Definition 4.1.5, Theorem 4.1.6 and Corollary 4.8.4.
- C. Fu, [Depth-zero local Langlands via shtukas in mixed characteristic](https://arxiv.org/abs/2610.16445v1), Theorem 1.0.7, §§2.1–2.2, 5.1–5.2 and Lemma 5.2.1, pp. 57–58.

- K. Buzzard and T. Gee, [The conjectural connections between automorphic representations and
  Galois representations](https://doi.org/10.1017/CBO9781107446335.006), in *Automorphic Forms
  and Galois Representations*, vol. 1, London Mathematical Society Lecture Note Series 414,
  Cambridge University Press (2014), 135–187. See Definition 2.3.1 and Lemma 2.3.2,
  pp. 12–13 of [arXiv:1009.0785v3](https://arxiv.org/abs/1009.0785v3).
- T. Kaletha, *Rigid inner forms of real and p-adic groups*, Ann. of Math. 184 (2016); arXiv
  1304.3292v5; the page numbers cited are those of the arXiv version.
- T. Kaletha, *Rigid inner forms vs isocrystals*, J. Eur. Math. Soc. (2018); arXiv 1502.00650v2;
  the page numbers cited are those of the arXiv version.
- R. E. Kottwitz, *B(G) for all local and global fields*, arXiv 1401.5728v1.
- T. J. Haines, *The stable Bernstein center and test functions for Shimura varieties*, arXiv
  1304.6293v3.
- B. H. Gross, M. Reeder, *Arithmetic invariants of discrete Langlands parameters*, Duke Math. J.
  154 (2010); the page numbers cited are those of the authors' preprint of 1 March 2010 on the
  first author's page.
- W. T. Gan, B. H. Gross, D. Prasad, *Symplectic local root numbers, central critical L-values, and
  restriction problems*, Astérisque 346 (2012); arXiv 0909.2999v1; the page numbers cited are those
  of the arXiv version.
- C. P. Mok, *Endoscopic classification of representations of quasi-split unitary groups*, Mem.
  AMS 235 (2015); arXiv 1206.0882v5; the page numbers cited are those of the arXiv version.
- Y. Z. Flicker, *Twisted tensors and Euler products*, Bull. Soc. Math. France 116 (1988),
  295–313.
- F. Shahidi, *On certain L-functions*, Amer. J. Math. 103 (1981), 297–355; Theorems 4.1 and 5.1,
  which Flicker cites, are stated there for split groups.
- J. Arthur, *Unipotent automorphic representations: conjectures*, Astérisque 171–172 (1989).
- J. Arthur, *The endoscopic classification of representations: orthogonal and symplectic groups*,
  AMS Colloquium Publications 61 (2013); §1.4 of the monograph is cited by locator alone, and the
  other locators are those of the author's outline of the same title.
- A. Borel, *Automorphic L-functions*, Proc. Sympos. Pure Math. 33, Part 2 (1979), cited by section.
- L. Fargues, P. Scholze, *Geometrization of the local Langlands correspondence*, arXiv 2102.13459v4.
- D. Hansen, T. Kaletha, J. Weinstein, *On the Kottwitz conjecture for local shtuka spaces*, Forum
  Math. Pi (2022); arXiv 1709.06651v4; the page numbers cited are those of the arXiv version.
- P. Dillery, *Rigid inner forms over local function fields*, Adv. Math. 430 (2023); arXiv
  2008.04472v4.
- J. Lust, S. Stevens, *On depth zero L-packets for classical groups*, Proc. London Math. Soc. 121
  (2020); arXiv 1611.08421v1.
- D. Jiang, L. Zhang, *Arthur parameters and cuspidal automorphic modules of classical groups*,
  Ann. of Math. 191 (2020); arXiv 1508.03205v4.
