# Roadmap: presentations of monoidal categories

**Summary.** A linear monoidal category whose objects are finite direct sums of simple objects
`S_a`, with `End(S_a)` the base ring, is determined up to linear monoidal equivalence by finite
data. The fusion multiplicities `N_{ab}^c` are the ranks of the modules `Hom(S_a ⊗ S_b, S_c)`. In
chosen bases of these modules, the F-matrices `F^{abc}_d` express the associator, and the pentagon
and triangle axioms become polynomial identities in their entries. A braiding is recorded in the
same way by R-matrices `R^{ab}_c`, subject to two hexagon equations, and a pivotal structure by one
unit scalar per simple object.

The roadmap constructs a category from the data, extracts the data from a category, and classifies
the result. The simple objects are indexed by a finite type `ι`, and each has endomorphism ring
exactly the base ring. Every layer works over a commutative ring `R`, nontrivial wherever
multiplicities are read off as ranks. Only the comparison with abelian, field-based definitions
needs a field.

Given F-symbols over `R`, the model category has as objects the `ι`-graded finite sets, read as
graded bases, and as morphisms the grade-wise matrices over `R`. Each simple object is a single
basis element in one grade. With the tensor product given by the multiplicities and the associator
by the F-matrices, the model is an `R`-linear monoidal category with finite direct sums.

Extraction goes the other way. Let `R` be nontrivial and `C` an `R`-linear monoidal category with
finite direct sums. Let `S_a` be objects indexed by `ι`, such that each `End(S_a)` is `R`, there are
no nonzero maps between distinct members, and every object is a finite direct sum of members. Fix an
isomorphism from the unit object to one member, and choose bases of the modules
`Hom(S_a ⊗ S_b, S_c)` given by the unitors whenever one factor is that member. Then exactly one
system of F-symbols expresses the associator in these bases. Reconstruction says that `C` is
`R`-linearly monoidally equivalent to the model of these F-symbols, by an equivalence sending each
simple object of the model to the corresponding `S_a`. Extracting from a model with its standard
bases returns the F-symbols it was built from.

Different bases and labelings give different F-symbols, and by the classification these are the only
ambiguities. A gauge transformation changes the chosen bases by invertible matrices, equal to the
identity when one factor is the unit. Over a nontrivial ring, two models are `R`-linearly monoidally
equivalent if and only if their F-symbols differ by a relabeling of the simple objects followed by a
gauge transformation. Linearity matters: the Fibonacci data over `ℚ(√5)` and its Galois conjugate,
the Yang–Lee data, are related by a semilinear monoidal equivalence but are not gauge equivalent.

R-symbols satisfying the hexagons give a braiding on the model. Conversely, a braiding on a category
`C` as above determines exactly one system of R-symbols for its extracted F-symbols. For the fusion
rules of `ℤ/2` with `F^{111}_1 = −1` and all other entries `1`, the hexagons force
`(R^{11}_0)² = −1`, so R-symbols exist over `ℤ[i]` but not over `ℤ`. Suppose the unit occurs exactly
once in the tensor product of two simple objects, in either order. Then the second is a right dual
of the first exactly when one entry of an inverse F-matrix is a unit of `R`. On a model made rigid
by these standard duals, pivotal structures correspond bijectively to families of units of `R`, one
per simple object, satisfying one explicit equation for each triple with `N_{ab}^c ≠ 0`.

The roadmap builds on the [pivotal and spherical categories roadmap](../PivotalSpherical/README.md).
The models here instantiate its finite semisimple and pivotal categories, and its split simple
families are the hypothesis of extraction. Mathlib provides monoidal, braided and rigid categories
and the category of matrices over a ring. Neither has a constructor from matrix data or a way to
extract such data. The [Ocneanu rigidity roadmap](../OcneanuRigidity/README.md) uses the F- and R-symbols, the model
and the gauge action.

Layer 0 defines the data. Layer 1 builds the model, and reduces the pentagon equation to the
pentagons with a generating object in one slot, so that F-symbols computed for a large category
can be verified from a small part of the equations. Layer 2 proves extraction and
reconstruction, and treats splitting bases and path bases. Layer 3 proves the classification,
reduces gauge equivalence for multiplicity-free data with zero-or-unit entries to support, equality
and power-membership tests, and treats unitary data.
Layer 4 treats braidings, with the same reduction for the hexagons, and proves the comparison
theorem: two braided categories with the same fusion rules are braided equivalent if their
F-matrices with a generating object in the third slot and their R-matrices on pairs of generating
objects agree. Layers 5 and 6 treat rigidity, and pivotal and spherical structures. Layer 7
expresses the twist and the S-matrix of a spherical braided model by its F- and R-symbols.

Suggested home: `TauCeti/CategoryTheory/Monoidal/FSymbols/`. Topic: `math.QA`.

## How to read the build

Each layer has numbered subsections `k.n`, one per target group, in dependency order, each with
its *Needs:* clause, followed by worked Examples and the layer's Dependencies. `Suggested.lean`
gives the data of Layer 0 real bodies, with the equations below written out index by index, and
states the generator reductions of the pentagon and hexagons (1.4, 4.4) and extraction of F- and
R-symbols (2.2, 4.2).

## Conventions

Write `u : ι` for the unit index. A **fusion basis** is a choice of bases `φ^{ab→c}_i`,
`i : Fin N_{ab}^c`, of `Hom(S_a ⊗ S_b, S_c)`. The direction is fusion (`a ⊗ b → c`), not splitting.
Normalization: `φ^{ua→a}_0 = λ_a` and `φ^{au→a}_0 = ρ_a`, through a fixed `𝟙_ C ≅ S_u`.
`ψ^{ab→c}_i : S_c ⟶ S_a ⊗ S_b` is the dual family, with `ψ_i ≫ φ_j = δ_{ij} • 𝟙`.

- **Index types.** `Left a b c d := Σ e, Fin N_{ab}^e × Fin N_{ec}^d` and
  `Right a b c d := Σ f, Fin N_{bc}^f × Fin N_{af}^d`. The left basis of `Hom((a⊗b)⊗c, d)` is
  `L_{(e,i,j)} = (φ^{ab→e}_i ▷ c) ≫ φ^{ec→d}_j`. The right basis of `Hom(a⊗(b⊗c), d)` is
  `R_{(f,k,l)} = (a ◁ φ^{bc→f}_k) ≫ φ^{af→d}_l`.
- **F.** `F^{abc}_d : Matrix (Left a b c d) (Right a b c d) R` ([EGNO] §4.9, (4.12)–(4.13), p. 77;
  [Kitaev] §E.1, eq. (177), p. 68) is defined by
  `L_x = Σ_y F^{abc}_d[x,y] • ((α_ a b c).hom ≫ R_y)`. Without the associator suppressed this reads
  `φ^{ZW→T}_j ∘ (φ^{XY→Z}_i ⊗ 1) = Σ_{Z',k,l} F[(X,Y,W,T)][(Z,i,j),(Z',k,l)] φ^{XZ'→T}_l ∘ (1 ⊗ φ^{YW→Z'}_k) ∘ α`.
  `F̄^{abc}_d` is the inverse matrix, with rows `Right` and columns `Left`.
- **Composite rule.** The symbol `M(s)` of a structure isomorphism `s` is defined by
  `source basis = M(s) · (s ≫ target basis)`. Then `M(s₁ ≫ s₂) = M(s₁) M(s₂)`, and whiskering by an
  identity acts as the identity on the untouched indices. The equations below are this rule applied
  to Mathlib's `MonoidalCategory.pentagon`, `BraidedCategory.hexagon_forward` and
  `BraidedCategory.hexagon_reverse`.
- **Pentagon** ([Kitaev] Fig. 17a, p. 69). For all objects `A B C D E` and indices
  `i₁ : N_{AB}^p`, `i₂ : N_{pC}^q`,
  `i₃ : N_{qD}^E`, `k : N_{CD}^r`, `m : N_{Br}^s`, `n : N_{As}^E`:
  `Σ_{l : N_{pr}^E} F^{pCD}_E[(q,i₂,i₃),(r,k,l)] · F^{ABr}_E[(p,i₁,l),(s,m,n)]`
  `= Σ_{t, x : N_{BC}^t, y : N_{At}^q, z : N_{tD}^s} F^{ABC}_q[(p,i₁,i₂),(t,x,y)] · F^{AtD}_E[(q,y,i₃),(s,z,n)] · F^{BCD}_s[(t,x,z),(r,k,m)]`.
  The left side is `α_{AB,C,D} ≫ α_{A,B,CD}`, and the right side is
  `(α_{A,B,C} ▷ D) ≫ α_{A,BC,D} ≫ (A ◁ α_{B,C,D})`.
- **Unit.** `N_{ua}^b = N_{au}^b = if a = b then 1 else 0`, and (triangle)
  `F^{auc}_d[(a,0,j),(c,0,l)] = if j = l then 1 else 0`. These are the only unit conditions imposed.
- **R.** `R^{ab}_c : Matrix (Fin N_{ab}^c) (Fin N_{ba}^c) R` is defined by
  `φ^{ab→c}_i = Σ_j R^{ab}_c[i,j] • ((β_ a b).hom ≫ φ^{ba→c}_j)`. This is the same direction as `F`.
- **Hexagons** ([Kitaev] §E.3, (207) and Fig. 20, pp. 80–81).
  - `hexagon_forward`: for `(e,i,j) : Left a b c d`, `n : N_{ca}^g` and `o : N_{bg}^d`,
    `Σ_{f,k,l,m} F^{abc}_d[(e,i,j),(f,k,l)] R^{af}_d[l,m] F^{bca}_d[(f,k,m),(g,n,o)] = Σ_{p,q} R^{ab}_e[i,p] F^{bac}_d[(e,p,j),(g,q,o)] R^{ac}_g[q,n]`.
  - `hexagon_reverse`: for `(f,k,l) : Right a b c d`, `n : N_{ca}^g` and `o : N_{gb}^d`,
    `Σ_{e,i,j,m} F̄^{abc}_d[(f,k,l),(e,i,j)] R^{ec}_d[j,m] F̄^{cab}_d[(e,i,m),(g,n,o)] = Σ_{p,q} R^{bc}_f[k,p] F̄^{acb}_d[(f,p,l),(g,q,o)] R^{ac}_g[q,n]`.
- **Gauge** ([Kitaev] §E.6.1, (239)–(242), pp. 90–91). A normalized gauge `g` is a family of units `g^{ab}_c` of
  `Matrix (Fin N_{ab}^c) (Fin N_{ab}^c) R` with `g^{ua}_a = g^{au}_a = 1`. It acts on bases by
  `φ'_i = Σ_{i'} g^{ab}_c[i,i'] φ_{i'}`, so that `F' = G_L · F · G_R⁻¹` and
  `R'^{ab}_c = g^{ab}_c R^{ab}_c (g^{ba}_c)⁻¹`, where
  - `G_L[(e,i,j),(e,i',j')] = g^{ab}_e[i,i'] g^{ec}_d[j,j']`;
  - `G_R[(f,k,l),(f,k',l')] = g^{bc}_f[k,k'] g^{af}_d[l,l']`;
  - both are zero off the diagonal in `e` and in `f`.
- **Duality scalars** ([Kitaev] §E.2, (186), p. 74). For `ā` with `N_{āa}^u = N_{aā}^u = 1`, put
  `s_a := F̄^{aāa}_a[(u,0,0),(u,0,0)]`, which equals `F^{āaā}_ā[(u,0,0),(u,0,0)]`. The standard
  pairing exhibiting `S_ā` as the right dual of `S_a` is `ε_a = φ^{āa→u}_0` and
  `η_a = s_a⁻¹ • ψ^{aā→u}_0`.
- **Rotation.** `Ρ^{abc} : Matrix (Fin N_{ab}^c) (Fin N_{bc̄}^ā) R` is defined by
  `Ρ^{abc}[i,m] = s_ā⁻¹ Σ_{k : N_{āc}^b} F̄^{āab}_b[(c,i,k),(u,0,0)] · F̄^{ācc̄}_ā[(u,0,0),(b,k,m)]`.
  It is the matrix of
  `φ ↦ λ⁻¹ ≫ (η_ā ▷ (b ⊗ c̄)) ≫ (ā ◁ φ ▷ c̄) ≫ (ā ◁ ε_c̄) ≫ ρ` (associators suppressed), in the
  sense `φ_i ↦ Σ_m Ρ[i,m] φ^{bc̄→ā}_m`.
- **Double dual.** `D^{ab}_c := (s_ā s_b̄ s_c)/(s_a s_b s_c̄) · Ρ^{abc} Ρ^{bc̄ā} Ρ^{c̄ab̄}`. This is the
  matrix of `φ ↦ φᘁᘁ` on `Hom(a⊗b, c)`, with `(a⊗b)ᘁ = b̄⊗ā` paired by Mathlib's `ExactPairing.tensor`.

**Checks.** These fix the duality conventions.

- `ι = ℤ/2` with `N_{ab}^c = [a + b = c]` and `F^{111}_1 = ω ∈ {1, −1}`, all other entries `1`:
  `s_1 = ω`, `Ρ^{110} = Ρ^{101} = Ρ^{011} = 1`, `D^{11}_0 = 1`. The pivotal structures are
  indexed by `t_1 ∈ Rˣ` with `t_1² = 1`; each is spherical, with both dimensions `ω t_1`. Over `ℤ`
  these are `±1`; over `ℤ/8` they are `1, 3, 5, 7`.
- `D^{aā}_u = 1` for every `a`, so the pivotal condition at `(a, ā, u)` is `t_a t_ā = 1`.
- Fibonacci (`ι = {1, τ}`, `N_{ττ}^1 = N_{ττ}^τ = 1`, in the gauge over `ℚ(√5)` with
  `F^{τττ}_τ = [[a, a], [1, −a]]`, `a = φ⁻¹`, which is its own inverse) has `s_τ = a = φ⁻¹`; its Galois conjugate, Yang–Lee, has `s_τ = −φ`. When `ā = a`, `s_a` is gauge
  invariant.
- Under the rescaling `φ^{āa→u} ↦ x_a φ^{āa→u}`, `φ^{aā→u} ↦ y_a φ^{aā→u}`, one has
  `s_a ↦ (x_a / y_a) s_a` and `D^{ab}_c ↦ (x_c y_a y_b)/(x_a x_b y_c) · D^{ab}_c`.

## Layer 0: the data

### 0.1 Fusion rules, F-symbols and R-symbols

- `TauCeti.FusionRules ι`: `unit`, `N : ι → ι → ι → ℕ`, and the unit laws.
- `TauCeti.PreFSymbols R N`: `F`, `Finv`, `F * Finv = 1`, `Finv * F = 1`, `triangle`, and the
  predicate `PreFSymbols.PentagonAt P A B C D E` stating the pentagon of the Conventions at the
  five indices `A B C D E`, for all values of the other indices.
- `TauCeti.FSymbols R N` extends `PreFSymbols R N` by `pentagon : ∀ A B C D E, PentagonAt ...`
  ([Kitaev] §E.1, eq. (177), p. 68, and Fig. 17a, p. 69, over `ℂ`; the ring version is the same
  polynomial identities). API: `FSymbols.toPreFSymbols`, and `ext`: since inverses are unique, two
  `FSymbols` (or `PreFSymbols`) with equal `F` are equal.
- `TauCeti.PreRSymbols P`: `R`, `Rinv` and the inverse laws, with the predicates
  `PreRSymbols.HexagonForwardAt X a b c` and `PreRSymbols.HexagonReverseAt X a b c` stating the
  two hexagons of the Conventions at the outer indices `a b c`, for all values of the others.
- `TauCeti.RSymbols P` extends `PreRSymbols P` by the two hexagons at every `a b c` ([Kitaev]
  §E.3, eq. (207) and Fig. 20, pp. 80–81), again with `ext` on `R`.

*Needs:* Mathlib `Matrix`.

**Checks.**

- `ι = {u}`: the only `FSymbols` over any `R` has every `F = 1`.
- `ι = ℤ/2`: the data with `F^{111}_1 = 2` over `ℚ` fails the pentagon at `(1,1,1,1)`, which forces
  `(F^{111}_1)² = 1` there.
- Over `ℤ`, `F^{111}_1 = −1` with `Finv^{111}_1 = 1` fails the inverse law.
- `ι = ℤ/2`, `F = 1` over `ℚ`: `R^{11}_0 = 2` with unit entries `1` fails `hexagon_forward` at
  `a = b = c = 1`, whose sides are `1` and `4`.
- `F^{111}_1 = −1` over `ℤ`: the same hexagon reads `(R^{11}_0)² = −1`, so there is no `RSymbols`.
- `ι = S₃`, `a = (12)`, `b = (23)`, `c = ab`: `R^{ab}_c` would be an invertible `1 × 0` matrix, so
  no `RSymbols` exist over a nontrivial ring.

### 0.2 Relabeling and base change

`FSymbols.reindex (σ : ι ≃ ι')` along `N`- and unit-preserving bijections, and base change
`FSymbols.map (f : R →+* S)` applying `f` entrywise, for both structures. The pentagon, triangle,
hexagons and inverse laws are polynomial identities in the entries, so entrywise transport along a
ring homomorphism preserves them. API: `reindex (Equiv.refl ι) = id`, `reindex (σ.trans τ) =
reindex τ ∘ reindex σ`, `map (RingHom.id R) = id`, `map (g.comp f) = map g ∘ map f`, and `reindex`
commutes with `map`. *Needs:* 0.1.

**Checks.**

- `ι = C₃` with data having `F^{121}_1 = 2` and `F^{212}_2 = 1/2` over `ℚ`: relabeling by
  inversion exchanges the two entries.
- `ℤ → 𝔽₂` sends the `ℤ/2` data `F^{111}_1 = −1` to `F^{111}_1 = 1`.
- `ℤ → ℤ[i]` sends `F^{111}_1 = −1` to `−1`, and the R-symbols `±i` exist only after this base
  change.
- On `ι = ℤ/2` the swap `0 ↔ 1` is not a relabeling: it would need `N_{11}^1 = N_{00}^0`, that is
  `0 = 1`.
- C₃ inversion applied twice returns the data: the pair `(2, 1/2)` goes to `(1/2, 2)` and back.
- No `FSymbols` over `ℤ` maps to the C₃ data with `F^{121}_1 = 2` under `ℤ → ℚ`: its `Finv` entry
  `1/2` is not an integer.

### 0.3 Consequences of invertibility

For nontrivial `R`: `N` is associative, `Σ_e N_{ab}^e N_{ec}^d = Σ_f N_{bc}^f N_{af}^d`, and
`N_{ab}^c = N_{ba}^c` when `RSymbols` exist ([Kitaev] §E.1, (177), p. 68, and §E.3, (207), p. 80,
over `ℂ`: the two isomorphisms whose ranks are compared; over a ring the rank comparison is
`Matrix.square_of_invertible`). *Needs:* 0.1; Mathlib `Matrix.square_of_invertible`.

### Examples

- Over the zero ring every `FusionRules ι` carries exactly one `FSymbols` and one `RSymbols`,
  since every matrix identity holds there. On `ι = {u, x}`, the rules `x ⊗ x = u` and
  `x ⊗ x = u + x` both carry data over `0`, and both models have all Homs zero, so they are
  equivalent although no `σ` matches their `N`. This is the negative control for the
  `[Nontrivial R]` hypotheses of Layers 1 to 3.
- `ι = ℤ/2`, `N_{ab}^c = [a + b = c]`: `F^{111}_1 = ±1` (all other entries `1`) are the two
  F-symbols over `ℤ`. The hexagons at `a = b = c = 1` reduce to `(R^{11}_0)² = F^{111}_1`, so
  `F^{111}_1 = 1` has the two R-symbols `R^{11}_0 = ±1` over `ℤ`, and `F^{111}_1 = −1` has none
  over `ℤ` and two, `R^{11}_0 = ±i`, over `ℤ[i]`.
- The triangle and the pentagon force `F^{ubc}_d = F^{abu}_d = 1` on the unit-indexed blocks
  (derived in 1.3). The triangle alone does not: on `ι = ℤ/2` over `ℚ`, `F^{u11}_u = 2` with all
  other entries `1` satisfies the inverse laws and the triangle, and the pentagon at
  `(u, u, 1, 1)` reads `f = f²`.

### Dependencies

Mathlib `Matrix` only.

## Layer 1: the constructed category

### 1.1 The model

`FSymbols.Model P` has objects `ι → FintypeCat`, a finite basis set in each grade, and morphisms the
grade-wise morphisms of `Mat R`. It is `Preadditive` and `Linear R`, has finite biproducts, and is
essentially small. `Model.simple a` has a one-point basis in grade `a` and is empty elsewhere
([Kitaev] Definition E.17, pp. 96–97, over `ℂ`; over a ring the
grade-wise matrix construction is the same). *Needs:* 0.1; Mathlib `CategoryTheory.Mat R`.

**Checks.**

- `Hom (Model.simple a ⊞ Model.simple a) (Model.simple a)` is `R²`.
- Over `R = 0`, every Hom is `0`.
- `Hom (Model.simple a) (Model.simple b) = 0` for `a ≠ b`, so `Model.simple a ≇ Model.simple b`
  over nontrivial `R`.

### 1.2 The monoidal structure

([Kitaev] §E.7.2, (259)–(261), p. 99, over `ℂ`.) Tensor product `(X ⊗ Y)_c = Σ a b, X_a × Y_b × Fin N_{ab}^c`. `(α_ X Y Z).inv` at grade `d` has
entry `F^{abc}_d[(e,i,j),(f,k,l)]` from `(x, (y,z,k), l)` to `((x,y,i), z, j)`, and zero elsewhere;
`.hom` is built from `Finv` in the same way. The model, its tensor product, associator and
unitors, as a `MonoidalCategoryStruct`, together with functoriality of `⊗` and naturality of `α`,
`λ` and `ρ`, are built for any `P : PreFSymbols R N`: none of them uses the pentagon. This is what
1.4 needs. **Main theorem:** for `P : FSymbols R N`, `MonoidalCategory (Model P)` via
`MonoidalCategory.ofTensorHom`, with `MonoidalPreadditive` and `MonoidalLinear R`. *Needs:* 1.1;
Mathlib `MonoidalCategoryStruct`, `MonoidalCategory.ofTensorHom`.

### 1.3 Standard bases, base change and the Grothendieck ring

The standard bases satisfy the composite rule, and `F^{ubc}_d = F^{abu}_d = 1` (the derived unit
triangles, [EGNO] Prop. 2.2.4, p. 24). `FSymbols.map f` induces an additive monoidal functor
`Model P ⥤ Model (P.map f)`. For nontrivial `R`, `SplitK0 (Model P)` is ring-isomorphic to
`ι →₀ ℤ` with structure constants `N`; over the zero ring it is `0`. *Needs:* 1.2, 0.2; Tau Ceti
`TauCeti.SplitK0`.

### 1.4 Generator reductions of the pentagon

The pentagons whose fourth (or first) object is a generator imply all the others. This is how a
pentagon is discharged by computation for data such as the F-symbols of a quantum group category,
where the full set of pentagon equations is too large to check. The statements and proofs are
this roadmap's own. Mathlib derives no pentagon from other pentagons: its coherence results
(`Monoidal/Free/Coherence.lean`, the `monoidal` tactic) assume a `MonoidalCategory`.

- **Associahedron lemma.** Let `C` carry a `MonoidalCategoryStruct` with functorial `⊗` and
  natural `α`: the hypotheses of `MonoidalCategory.ofTensorHom` other than `pentagon` and
  `triangle`. No unit is involved. Write `Pent W X Y Z` for the equation of
  `MonoidalCategory.pentagon` at `W X Y Z`.
  - For objects `A B C D E`, the boundary of the associahedron `K₅` has nine faces. Six are
    pentagon faces: `Pent A B C D ▷ E`, `A ◁ Pent B C D E`, `Pent (A ⊗ B) C D E`,
    `Pent A (B ⊗ C) D E`, `Pent A B (C ⊗ D) E` and `Pent A B C (D ⊗ E)`.
  - The other three faces commute by naturality of `α` and functoriality of `⊗`.
  - Any one of the six follows from the other five, because every arrow in the diagram is an
    isomorphism. For a whiskered face, the conclusion is the whiskered equation.
- **The model.** For `P : PreFSymbols R N`, with the structure of 1.2:
  - `Pent` at `simple a, simple b, simple c, simple d` is equivalent to
    `PentagonAt P a b c d e` for every total `e`.
  - `Pent X Y Z W` is equivalent to `Pent` at every quadruple of simples occurring in
    `X, Y, Z, W`: both sides are additive in each argument. Multiplicities matter only through
    being nonzero.
- **Reduction.** For `G : Set ι`, let `S(G)` be the set of simples occurring in some
  `v₁ ⊗ ⋯ ⊗ vₙ` with `n ≥ 1` and `vᵢ ∈ G`; equivalently, the least set containing `G` and
  containing every `e` with `N_{dv}^e ≠ 0`, `d ∈ S(G)`, `v ∈ G`. Lean: `FusionRules.Reach G`.
  - *Fourth slot:* if `PentagonAt P a b c v e` holds for all `a b c e` and `v ∈ G`, then
    `PentagonAt P a b c d e` holds for all `d ∈ S(G)`. The proof is induction on the least such
    `n`, through the face `Pent a b c (d ⊗ v)`. Lean: `PreFSymbols.pentagonAt_of_generators`.
  - *First slot (mirror):* if `PentagonAt P v b c d e` holds for all `b c d e` and `v ∈ G`, then
    it holds at `(a, b, c, d, e)` for all `a ∈ S(G)`, through the face `Pent (a ⊗ v) b c d`: the
    other five faces of `K₅` on `(a, v, b, c, d)` have first object `a` or `v`. Lean: the
    first-slot analogue of `PreFSymbols.pentagonAt_of_generators`, not stated in `Suggested.lean`.
  - Only the invertibility of `F` is used, not the triangle.
- **Constructors.** `FSymbols.ofGenerators G` builds an `FSymbols` from a `PreFSymbols` and the
  fourth-slot pentagons for `v ∈ G`, when `S(G) ∪ {u} = ι`. An analogous constructor does the
  same from the first-slot pentagons. `Suggested.lean` states the case `S(G) = ι` only.
  - If `u ∉ S(G)`, they also take `F^{abu}_d = 1` (respectively `F^{ubc}_d = 1`), the identity
    of the canonical identification of `Left a b u d` with `Right a b u d`, under which the
    remaining pentagons hold identically.
  - `u ∈ S(G)` whenever some `v ∈ G` has `N_{v̄v}^u ≠ 0` with `v̄ ∈ S(G)`, for instance when
    `G` contains a self-dual object.

*Needs:* 1.2; Mathlib `MonoidalCategoryStruct`, `MonoidalCategory.pentagon`.

**Checks.**

- Generators in slots 1 and 4 together do not suffice. The pentagons at `(v, b, c, w, e)` with
  `v, w ∈ G` involve only blocks `F^{xyz}_t` with `x ∈ G` or `z ∈ G`. For `FDRep ℂ A₄` with
  `G = {3}`, rescaling one block `F^{x 3 z}_3` with `x, z` one-dimensional keeps all of them and
  breaks the pentagon.
- For `FDRep ℂ A₄` with `G = {3}`, and for Yetter–Drinfeld modules over `S₃` with `G` a single
  three-dimensional simple object (either one generates), the fourth-slot and
  first-slot sets each detect every corruption of `F` that breaks the pentagon. The corruptions
  tried are a changed entry, a scaled or random block, and the gauge formula applied to the
  blocks with one first leg only.

### 1.5 F-symbols are determined by a generating third slot

The statements and proofs are this roadmap's own. Take `S(G)` as in 1.4, with `S(G) ∪ {u} = ι`, and
let `P Q : FSymbols R N` have the same fusion rules.

- **Third slot.** If `P.F a b v d = Q.F a b v d` for all `a b d` and all `v ∈ G`, then `P = Q`.
  Lean: an extensionality lemma for `FSymbols`, not stated in `Suggested.lean`.
- **First slot.** If `P.F v b c d = Q.F v b c d` for all `b c d` and all `v ∈ G`, then `P = Q`.
  Lean: the first-slot analogue of that lemma, not stated in `Suggested.lean`.

For the third slot, the matrices with third index `u` are identity matrices for `P` and for `Q` by
1.3. For the others use induction on `c ∈ S(G)`. Let `N_{wv}^c ≠ 0` with `w ∈ S(G)` and `v ∈ G`. In
the pentagon at `(A, B, w, v, E)` the matrices `F^{pwv}_E`, `F^{ABw}_q`, `F^{Atv}_E` and `F^{Bwv}_s`
have third index `w` or `v`, so they agree for `P` and `Q`. Multiplying by the inverse of the
block-diagonal matrix with blocks `F^{pwv}_E` determines `F^{ABr}_E[(p,i₁,l),(s,m,n)]` for every `r`
with `N_{wv}^r ≠ 0`, in particular for `r = c`. The first slot uses the pentagon at
`(w, v, C, D, E)` with `w ∈ S(G)` and `v ∈ G`: it expresses `F^{pCD}_E`, for `N_{wv}^p ≠ 0`, through
matrices with first index `w` or `v`.

This compares two solutions of the pentagon. It does not say that matrices given for `v ∈ G` extend
to F-symbols; 1.4 verifies a complete family. No nontriviality of `R` is needed.

*Needs:* §§1.3–1.4.

**Checks.**

- For `ι = ℤ/2` and `G = {1}`, the entry `F^{111}_1` determines the F-symbols. Over `ℚ` the value
  `F^{111}_1 = 2` extends to none.
- The hypothesis `S(G) ∪ {u} = ι` is needed. For `ι = ℤ/2 × ℤ/2` and `G = {(1,0)}`, the data `F = 1`
  and `F^{abc}_{a+b+c} = (−1)^{a₂b₂c₂}` over `ℤ` agree whenever `c ∈ G` and differ at
  `a = b = c = (0,1)`.

### Examples

- `End (Model.simple a) = R` and `Hom (Model.simple a) (Model.simple b) = 0` for `a ≠ b`.
- `Model.simple u ⊗ X ≅ X` naturally, with `λ` the identity matrix in the standard bases.
- For `ι = ℤ/2` and `F^{111}_1 = −1`, `(α_ s s s).inv` on `s = Model.simple 1` is `−1`, so
  `Model P` is the `R`-linear form of `Vec^ω_{ℤ/2}` with the nontrivial cocycle, restricted to
  objects free of finite rank in each degree.

### Dependencies

Layer 0; Mathlib `CategoryTheory.Mat R`, `MonoidalCategoryStruct`, `MonoidalCategory.ofTensorHom`,
`HasFiniteBiproducts`; Tau Ceti `TauCeti.SplitK0`.

## Layer 2: extraction and reconstruction

### 2.1 Split simple families

The hypothesis on `S : ι → C` throughout is PivotalSpherical's `IsSplitSimpleFamily R S`: each
`S a` has endomorphisms `R`, `HomOrthogonal S`, and every object is a finite biproduct of members.
Its freeness, perfect-pairing, dual-basis and completeness results apply verbatim. `Model P` with
`Model.simple` satisfies it. *Needs:* 1.1; PivotalSpherical 3.3.

### 2.2 Extraction

Take `C` monoidal with `MonoidalPreadditive` and `MonoidalLinear R`, together with
`IsSplitSimpleFamily R S`, an isomorphism `e : 𝟙_ C ≅ S u` and a fusion basis normalized through
`e`. For nontrivial `R`, put `N_{ab}^c = Module.finrank R (S a ⊗ S b ⟶ S c)`. Then the left and
right families are bases, and there is exactly one `FSymbols R N` whose `F` expresses the left
family in the right family across the associator. Lean: `existsUnique_fSymbols`. Over `ℂ`
this is [Kitaev] §E.1, (177), p. 68; over a ring it is derived, from the bases of 2.1 and the uniqueness of
coordinates. *Needs:* 2.1.

### 2.3 Reconstruction and round trip

([EGNO] §4.10, p. 78, over a field: categorifications of a based ring are the solutions modulo gauge; [Kitaev] §E.7.3, p. 100, over `ℂ`. The ring statements are this roadmap's own, by `HomOrthogonal.matrixDecomposition` and the bases of 2.1.) An `R`-linear monoidal equivalence `Model (extract C) ≌ C` sending `Model.simple a` to `S a`. For
nontrivial `R`, extracting from `Model P` with its standard basis returns `P`. *Needs:* 2.2, 1.2;
Mathlib `HomOrthogonal.matrixDecomposition`, `Monoidal.induced`.

### 2.4 Comparison with the abelian definitions

These need a field because PivotalSpherical's definitions are stated for abelian categories, and
`Model P` is not abelian over `ℤ` (`2 : simple u ⟶ simple u` is mono and epi but not an
isomorphism).

- For `[Abelian C]` and `S` injective on isomorphism classes, `IsSplitSimpleFamily k S` holds iff
  `IsFiniteSemisimpleCategory C`, `S` represents `SimpleClasses C` bijectively, and every simple has
  `finrank k End = 1`.
- `Model P` is abelian and finite semisimple, with `SimpleClasses (Model P) ≃ ι` and
  `fusionCoeff k = N`.

*Needs:* 2.1, 2.2; Tau Ceti `TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`,
`TauCeti.fusionCoeff`.

### 2.5 Splitting bases

Many sources present the data by bases of `Hom(S_c, S_a ⊗ S_b)`. The comparison below is this
roadmap's own. Take `C`, `S` and a normalized fusion basis `φ` as in 2.2, with dual splitting basis
`ψ`. Put `Lˢ_{(e,i,j)} = ψ^{ec→d}_j ≫ (ψ^{ab→e}_i ▷ c)` and
`Rˢ_{(f,k,l)} = ψ^{af→d}_l ≫ (a ◁ ψ^{bc→f}_k)`.

- **Dual composites.** `Lˢ_x ≫ L_{x'} = δ_{xx'} • 𝟙` and `Rˢ_y ≫ R_{y'} = δ_{yy'} • 𝟙`; and `Lˢ`,
  `Rˢ` are bases.
- **The splitting matrix.** There is exactly one matrix `G^{abc}_d` with
  `Lˢ_x ≫ (α_ a b c).hom = Σ_y G^{abc}_d[x,y] • Rˢ_y`, and `G^{abc}_d = (F̄^{abc}_d)ᵀ`. Equivalently
  `F^{abc}_d = ((G^{abc}_d)⁻¹)ᵀ`.
- **The contragredient.** For `P : FSymbols R N`, define `P.contragredient : FSymbols R N` with
  matrices `(F̄^{abc}_d)ᵀ` and inverses `(F^{abc}_d)ᵀ`, and prove its pentagon and triangle. It is
  an involution and commutes with `map` and `reindex`. For the extracted `P`, it is the F-symbol
  system of `Cᵒᵖ` with the fusion basis `ψ.op`.

So a table given in splitting bases defines F-symbols through the inverse transpose, and satisfies
the pentagon in the index form of the Conventions exactly when those do.

*Needs:* §§0.2, 2.2; PivotalSpherical §3.3; Mathlib `CategoryTheory.monoidalCategoryOp`,
`Matrix.transpose_mul`.

**Checks.**

- For the Fibonacci matrix `F^{τττ}_τ = [[a, a], [1, −a]]` of the Conventions, which is its own
  inverse, the contragredient matrix is `[[a, 1], [a, −a]]`. The two matrices differ, but the gauge
  `g^{ττ}_u = φ` relates them.
- For `ι = ℤ/3` over `ℤ[ζ]`, `ζ` a primitive cube root of unity, put `F^{abc}_{a+b+c} = ζ^a` if
  `b + c ≥ 3` for representatives in `{0, 1, 2}`, and `1` otherwise. The contragredient data have
  `ζ⁻¹` in place of `ζ`. They are not equivalent to the original data by any gauge and relabeling:
  `∏_j F^{a,j,a}` is gauge invariant, and it is `ζ` for `a = 1` and for `a = 2`.
- For a one-by-one block the contragredient entry is the inverse, so data with all entries `±1` do
  not distinguish the two conventions.

### 2.6 Path bases

Take `S : ι → C` with `IsSplitSimpleFamily R S`, `ι` finite and `R` nontrivial, and `R`-linear
additive functors `T₁, …, T_n : C ⥤ C`. For `T_k = − ⊗ S_{v_k}` and `C` as in 2.2 these are the
iterated products `((S_a ⊗ S_{v₁}) ⊗ ⋯) ⊗ S_{v_n}`. An **edge basis** of `T_k` is a choice of bases
`φ^k_{bc,i} : T_k S_b ⟶ S_c`. A **path** from `a` to `c` is a sequence
`a = c₀, i₁, c₁, …, i_n, c_n = c`, with `i_k` an index of the basis for `(c_{k−1}, c_k)`. Its
morphism `T_n ⋯ T₁ S_a ⟶ S_c` is the composite of the images of the edges under the later functors.
The matrix of a morphism `f : T_n ⋯ T₁ S_a ⟶ T'_m ⋯ T'₁ S_a` between two such composites is defined
by `f ≫ φ'_p = Σ_{p'} M(f)[p,p'] • φ_{p'}`, where `φ_{p'}` and `φ'_p` are the morphisms of the paths
`p'` and `p`. Thus `M(f ≫ g) = M(g) M(f)`, which is the opposite order to the composite rule of the
Conventions.

- **Basis.** The path morphisms form a basis of `Hom(T_n ⋯ T₁ S_a, S_c)`, by induction on `n` from
  the isomorphism `⨁_b (S_b ⟶ B) ⊗ (T ⟶ F.obj S_b) ≅ (T ⟶ F.obj B)` of PivotalSpherical §3.3 and its
  dual form. The number of paths is the entry of the product of the multiplicity matrices. The dual
  path basis is the family of composites of the dual edges.
- **Last edges.** For a morphism `f` between two composites applied to `S_a` and a further functor
  `T`, the matrix of `T(f)` is the matrix of `f` on the earlier edges and the identity on the last
  edge.
- **First edges.** For a natural transformation `η` between two composites of functors, and `T₁`
  applied before both, the matrix of the component `η_{T₁ S_a}` is the identity on the first edge,
  and for a first edge ending at `b` it is the matrix of `η_{S_b}`.
- **Change of edges.** If the edge bases change by invertible matrices `h^k_{bc}`, the path basis
  changes by the products of their entries along paths, with fixed vertices.
- **Two edges.** For `T₁ = − ⊗ S_v` and `T₂ = − ⊗ S_w`, a path from `a` to `d` is an element of
  `Left a v w d`. In this basis, precomposition with
  `α ≫ (S_a ◁ (φ^{vw→f}_k ≫ ψ^{vw→f}_{k'})) ≫ α⁻¹`, `α = (α_ S_a S_v S_w).hom`, has the entry
  `Σ_l F^{avw}_d[x,(f,k',l)] F̄^{avw}_d[(f,k,l),x']` in row `x` and column `x'`.
- **Comparison of towers.** Let `R` be a field. Take a second such system, with the same
  multiplicities, and put `A_m = End(T_m ⋯ T₁ S_a)` and `A'_m` for the second system. Let
  `θ_m : A_m ≃ₐ[R] A'_m`, `m ≤ n`, satisfy `θ_m(T_m(f)) = T'_m(θ_{m−1}(f))` and send the central
  idempotent of `S_c` to that of `S'_c` for each `c`. Then there are invertible matrices `h^m_{bc}`
  such that every `θ_m`, in path bases, is conjugation by the products of the `h` along paths. The
  proof is Skolem–Noether for each matrix block and the commutant of `A_{m−1}` in `A_m`. The
  matrices are unrestricted at a vertex `b` that no path of length `m − 1` reaches.
- **Comparison on generating morphisms.** Let `C` and `D` be `R`-linear monoidal categories as in
  2.2, with simple families `S` and `S'` over the same `ι` and the same unit index, and let `V`, `W`
  be objects such that `− ⊗ V` and `− ⊗ W` have the same multiplicity matrices. Let `𝒫_V` be the
  monoidal category with objects `n ∈ ℕ`, morphisms `m → n` the maps `V^{⊗m} ⟶ V^{⊗n}` between
  left-bracketed powers, and tensor product `m + n` through the associativity isomorphisms of `C`;
  define `𝒫_W` in the same way. For `f` in `𝒫_V`, read `S_a ◁ f` on the left-bracketed products
  `((S_a ⊗ V) ⊗ ⋯) ⊗ V` through the same isomorphisms. Let `𝒮` be a set of morphisms of `𝒫_V` that,
  with the identities, generates all morphisms under composition, linear combination and tensoring
  with the identity of `1` on either side, and let `s ↦ s'` assign to each `s ∈ 𝒮` a morphism of
  `𝒫_W` with the same source and target. Choose edge bases for `− ⊗ V` and for `− ⊗ W` that depend
  only on the two vertices, not on the position of the edge. If `S_a ◁ s` and `S'_a ◁ s'` have equal
  matrices for all `a` and all `s ∈ 𝒮`, then there is a unique `R`-linear strict monoidal functor
  `𝒫_V ⥤ 𝒫_W` that is the identity on objects and sends each `s` to `s'`, and it is an isomorphism
  of categories. Consequently the full subcategories on the powers of `V` and of `W` are
  `R`-linearly monoidally equivalent. For the proof, at `a = u` the matrices identify
  `Hom(V^{⊗m}, V^{⊗n})`, and likewise for `W`, with all families of matrices indexed by the paths
  from `u` to `c` of lengths `n` and `m`. By "Last edges" and "First edges", a word in `𝒮` and the
  same word in the `s'` have equal matrices for every `a`. So the identification at `a = u` is
  multiplicative, compatible with `⊗`, and sends `s` to `s'`.
- **Idempotents.** Suppose `x : End(T_n ⋯ T₁ S_a)` acts on `Hom(−, S_c)` by a scalar `t_c` for every
  `c` that a path reaches, and the differences of distinct `t_c` are units. Then for a value `t` the
  product `∏_{t' ≠ t} (t − t')⁻¹ (x − t')`, over the other values `t'`, is the sum of the central
  idempotents of the `c` with `t_c = t`. It separates `c` from `c'` only if `t_c ≠ t_{c'}`; when
  they coincide, a second central element with different scalars separates them.

*Needs:* §2.2; PivotalSpherical §3.3; Mathlib `AlgEquiv.eq_linearEquivConjAlgEquiv`,
`Matrix.GeneralLinearGroup`.

**Checks.**

- For Fibonacci data and `T_k = − ⊗ S_τ`, the numbers of paths from `u` to `u` of length
  `0, 1, 2, 3, 4` are `1, 0, 1, 1, 2`.
- Conjugate matrices are not enough in the comparison on generating morphisms. For paths of length
  two through two different middle vertices, with all multiplicities one, edge changes are diagonal,
  and `diag(1, 0)` and `½ [[1, 1], [1, 1]]` are conjugate idempotents that no edge change relates.
- For `ι = ℤ/2` and `T₁ = T₂ = − ⊗ S_1`, there is one path `0, 1, 0` and none from `0` to `1`; the
  matrix in "Two edges" is `(1)` at `f = 0`.
- For `FDRep ℂ A₄` and `T₁ = − ⊗ S_3`, there are two parallel edges from `3` to `3`. An edge basis
  change there is an arbitrary element of `GL₂(ℂ)`, so the comparison cannot be stated with scalars
  on edges.

### Examples

- The real two-dimensional rotation representation of `C₃` in `FDRep ℝ C₃` fails the scalar
  hypothesis, since its endomorphisms are `ℂ`.
- Over `ℤ`, `Model P` satisfies `IsSplitSimpleFamily ℤ Model.simple` but is not abelian.
- For `FDRep ℂ A₄` with its simples, extraction gives `N_{33}^3 = 2`.
- Over the zero ring with `ι = {u}`, `Module.finrank 0 (simple u ⊗ simple u ⟶ simple u) = 0` while
  `N_{uu}^u = 1`, which is why 2.2 and 2.3 carry `[Nontrivial R]`.

### Dependencies

Layers 0 and 1; PivotalSpherical Layer 3.3; Mathlib `HomOrthogonal.matrixDecomposition`,
`Monoidal.induced`.

## Layer 3: gauge equivalence and classification

### 3.1 The gauge group

The relabelings and normalized gauges form a group (a semidirect product) acting on
`FSymbols R N`, preserving the axioms. `Model P ≌ Model (g • P)` `R`-linearly and monoidally: the
identity on objects, with tensorator `g`. Changing the fusion basis by `g` changes the extracted
data by `g` ([Kitaev] §E.6.1, (239)–(242), pp. 90–91, over `ℂ`; over a ring the transformation
formula is the same change of basis). *Needs:* 1.2, 2.2.

**Checks.**

- The trivial gauge acts trivially.
- `∂η` acts trivially on `F` and `R` for every `η`.
- On `ℤ/2` with `F = 1` over `ℤ`, `g^{11}_0 = −1` fixes `P`.

### 3.2 Classification

([EGNO] §4.10, p. 78, over a field: categorifications of a based ring are the solutions modulo gauge; [Kitaev] §E.7.3, p. 100, over `ℂ`. The ring statements are this roadmap's own, by `HomOrthogonal.matrixDecomposition` and the bases of 2.1.) For nontrivial `R`, `Model P` and `Model Q` are related by an `R`-linear monoidal equivalence iff
`Q = g • P.reindex σ`. The equivalence sends each simple to a simple: an object of a model whose
endomorphisms are `R` is isomorphic to exactly one `Model.simple`, and this defines `σ`. Linearity
is essential: the Fibonacci and Yang–Lee data over `ℚ(√5)` are Galois conjugate, related by a
semilinear monoidal equivalence but not gauge equivalent. *Needs:* 3.1, 2.3.

### 3.3 Automorphisms and autoequivalences

([EGNO] Prop. 4.14.3, p. 84, over a field; [Kitaev] (242), p. 90, for the gauges `∂η`. The ring statement and the surjection are this roadmap's own.) `Aut (LaxMonoidalFunctor.of (𝟭 (Model P)))` is isomorphic to
`{η : ι → Rˣ | η_c = η_a η_b whenever N_{ab}^c ≠ 0}`. Let `Stab P` be the stabilizer of `P` in the
gauge group, and for `η : ι → Rˣ` with `η_u = 1` let `(∂η)^{ab}_c = η_a η_b η_c⁻¹ • 1`. Then
`(σ, g) ↦` (relabel by `σ`, tensorator `g`) is a surjective group homomorphism onto the group of
`R`-linear monoidal autoequivalences of `Model P` up to monoidal natural isomorphism. For nontrivial
`R` its kernel is `{(id, ∂η)}`: these gauges come from natural automorphisms of the identity
functor and act trivially. Other gauges fixing `P` give nontrivial autoequivalences; for
`Vec^ω_G` they are the 2-cocycles. *Needs:* 3.2.

### 3.4 Comparison with `Vec^ω_G`

([EGNO] Ex. 2.3.8, p. 28; Prop. 2.6.1, p. 33.) For a finite group `G`, a commutative ring `R` and
a normalized 3-cocycle `ω : G → G → G → Rˣ`, take `N_{gh}^l = [gh = l]` and
`F^{ghl}_{ghl} = ω(g,h,l)⁻¹`. The resulting model is `R`-linearly monoidally equivalent to the full
subcategory of free objects of PivotalSpherical's `VecTwisted R G ω`, whose associator acts on
`(δ_g ⊗ δ_h) ⊗ δ_l` by `ω(g,h,l)`; over a field that subcategory is all of `VecTwisted`.
Cohomologous cocycles are gauge equivalent. *Needs:* 3.1; PivotalSpherical 8.1.

### 3.5 Monomial equations and gauge equivalence

Let `M` be a commutative group, written multiplicatively, and `A` a `t × s` integer matrix. For
`c ∈ M^s` consider the equations `∏_l x_l^{A_{lj}} = c_j`, `1 ≤ j ≤ s`, in `x ∈ M^t`. The columns of
`A` are the exponent vectors. Let `P ∈ GL_t(ℤ)` and `Q ∈ GL_s(ℤ)` with `PAQ = D` in Smith normal
form, with positive diagonal entries `d_1 ∣ ⋯ ∣ d_r` and all other entries zero. No source is cited for
(a)–(c); the gauge in (b) and (c) is that of the Conventions ([Kitaev] §E.6.1, (239)–(242), pp. 90–91).

(a) Solutions. Put `c'_j = ∏_k c_k^{Q_{kj}}`. The substitution `x_l = ∏_i y_i^{P_{il}}` turns the
equations into `y_j^{d_j} = c'_j` for `j ≤ r` and `1 = c'_j` for `j > r`. Hence there is a solution in
`M` if and only if `c'_j` is a `d_j`-th power in `M` for every `j ≤ r` and `c'_j = 1` for every `j > r`.
A nonempty solution set is a torsor under `Hom(coker A, M) ≅ M^{t−r} × ∏_{i ≤ r} M[d_i]`, where
`M[d]` is the subgroup of elements with `d`-th power 1.

(b) Gauge equivalence. Suppose every `N_{ab}^c ≤ 1`, and let `F` and `F'` be F-symbols over a
nontrivial `R` for the same `N`, with every entry zero or a unit. They are related by a normalized
gauge if and only if they have the same zero entries and the equations `F' = G_L F G_R⁻¹` at the
nonzero entries have a solution. These are equations as in (a) with `M = Rˣ`, one variable
`g^{ab}_c` for each `N_{ab}^c = 1` with `a, b ≠ u`, and `c_j` the quotient of the entry of `F'` by that of `F`. The
same holds for data `(F, R)`, with the equations `R'^{ab}_c = g^{ab}_c R^{ab}_c (g^{ba}_c)⁻¹` added.
Equivalence of the models is the disjunction of these conditions over the finitely many
relabelings, by 3.2, and by 4.3 for braided models. By (a) this is a finite reduction to support, equality and power-membership
tests: which entries are zero, equality in `Rˣ`, and membership in the subgroups `(Rˣ)^d`. It is an algorithm when these tests are effective in `R`.

(c) Normal forms. Let `S` be a set of nonzero entries and `A_S` the matrix of the corresponding
columns. If the columns of `A_S` form a basis of a direct summand of `ℤ^t`, that is, all `d_i = 1` and
`r = |S|`, then over every `R` the data `F` have a gauge transform with all entries of `S` equal to 1. The
gauge is unique up to `Hom(coker A_S, Rˣ)`. If moreover this group acts trivially on the
remaining entries, two such data are gauge equivalent if and only if their normal forms are equal.

*Proof sketch.* A tuple `x` is a homomorphism `ℤ^t → M`, and the equations say `x ∘ A = c`. With
`y = x ∘ P⁻¹` this is `y ∘ D = c ∘ Q`. Two solutions differ by a homomorphism that vanishes on the image
of `A`. For (b), `G_L` and `G_R` are diagonal when all multiplicities are at most one.

**Checks.**

- `x² = −1` has no solution in `ℝˣ` and two in `ℂˣ`: solvability depends on the ring.
- The equations `x = 1`, `x = −1` have `A = (1 1)`, `r = 1`, `s = 2`. Here `c'_2 = −1` for
  `Q` with second column `(−1, 1)`, so there is no solution unless `1 = −1`: the conditions with `j > r` are needed.
- `x² = 1` has the solutions `M[2]`: two in `ℝˣ`, and only `x = 1` in a field of characteristic 2,
  although the solution scheme `μ₂` is not trivial there.
- For `ι = ℤ/2` the entry `F^{111}_1` has exponent vector 0. So `F^{111}_1 = 1` and `F^{111}_1 = −1` are
  gauge equivalent only if `1 = −1` in `R`.
- Let `G = C₂ × C₂` with coordinates `x, y : G → {0, 1}`, let `t(g, h) = x(g)y(h) ∈ ℤ`, and let `c ∈ Rˣ`. All values of
  `(δt)(g, h, l) = t(h, l) − t(gh, l) + t(g, hl) − t(g, h)` are even, and `ω = c^{δt/2}` is a normalized 3-cocycle. Its data as in 3.4 are
  gauge equivalent to those of `ω = 1` if and only if `c` is a square in `Rˣ`. If `c = s²`, then `ω` is the coboundary of
  `s^t`. Conversely `ω(g, g, h) ω(g, h, g)⁻¹ ω(h, g, g)` is `c` for the generators `g`, `h` with `x(g) = y(h) = 1`, `y(g) = x(h) = 0`, and
  is a square for every coboundary. So square membership in `Rˣ` reduces to a gauge-equivalence test.
- For Fibonacci the entry `F^{τττ}_τ[(1,0,0),(τ,0,0)]` is multiplied by `g^{ττ}_1 (g^{ττ}_τ)⁻²`. The exponent
  vector `(1, −2)` is primitive, so the entry can be made 1 without adjoining a square root.
  Making `F^{τττ}_τ` symmetric requires a square root of `φ⁻¹`.

*Needs:* 3.1, 3.2, 3.4, 4.3; [ClassicalArithmeticCompletion](../ClassicalArithmeticCompletion/README.md)
§§3.22, 3.24, 3.40.

### 3.6 Invariants of diagonal gauges

Suppose every `N_{ab}^c ≤ 1`, so that all matrices `G_L`, `G_R` are diagonal. No source is cited for
(a)–(c).

(a) For each block `F = F^{abc}_d`, the products `p[x,y] = F[x,y] F̄[y,x]` are gauge invariant, and
`Σ_y p[x,y] = 1` for every `x`, `Σ_x p[x,y] = 1` for every `y`. More generally, for `x_1, …, x_n` in `Left` and
`y_1, …, y_n` in `Right`, with `x_{n+1} = x_1`, the product `∏_i F[x_i,y_i] F̄[y_i,x_{i+1}]` is gauge invariant.
Under a relabeling `σ` these functions are permuted by `σ`.

(b) Over a field, let `F` and `F'` be two matrices of the same shape. There are invertible diagonal
matrices `G`, `H` with `F' = G F H⁻¹` if and only if `F` and `F'` have the same zero entries and equal
products `∏_i F[x_i,y_i] F[x_{i+1},y_i]⁻¹` for all closed walks `x_1, y_1, x_2, …, y_n, x_1` along nonzero entries.
This concerns one block with independent `G` and `H`. The blocks of a system of F-symbols share the
variables `g^{ab}_c`, and 3.5 reduces gauge equivalence of the system to support, equality and power-membership tests
under the hypotheses of 3.5 (b).

(c) Pivots. The set of nonzero entries of `F` and of `F̄` is gauge invariant. A rule that selects
entries as a function of these sets and a fixed order of the labels selects the same positions for gauge equivalent data. A set
`S` as in 3.5 (c) selected by such a rule gives a normal form that depends only on the gauge
class, when the group `Hom(coker A_S, Rˣ)` acts trivially.

*Proof sketch.* `F'[x,y] = g_x F[x,y] h_y⁻¹` and `F̄'[y,x] = h_y F̄[y,x] g_x⁻¹`; the factors cancel along a
closed product. The sums are the diagonal entries of `F F̄ = 1` and `F̄ F = 1`. For (b), choose `G` and `H` along
a spanning forest of the bipartite graph of nonzero entries; the closed walks give the remaining
equations.

**Checks.**

- For the Fibonacci block of the Conventions, `p` has first row `(a², a)`, and `a² + a = 1`.
- For a non-diagonal gauge the products change. With `F = 1` of size 2, `G_L = [[1, 1], [1, 2]]` and `G_R = 1`,
  the product `p[1,1]` changes from 1 to 2. So (a) needs multiplicities at most one.
- The matrices `[[1, 1], [1, 2]]` and `[[1, 1], [1, 3]]` over `ℚ` have the same zero entries, and the
  closed walk through all four entries has products 2 and 3: they are not related by diagonal matrices.
- "The first entry equal to 1" is not a rule as in (c): rescaling a basis vector changes it.

*Needs:* 3.1, 3.5.

### 3.7 Automorphisms of the fusion rules

An automorphism of `N` is a permutation `σ` of `ι` with `σ(u) = u` and
`N_{σa,σb}^{σc} = N_{ab}^c` for all `a, b, c`. These form a finite group `Aut(N)`. If `N` is associative, as it is when
F-symbols over a nontrivial ring exist (0.3), then `⊕_a ℤa` is a ring with product `ab = Σ_c N_{ab}^c c`, and `Aut(N)` is the group
of its automorphisms that permute the basis. No source is cited for (a) and (b); for `Vec^ω_G` see the Checks.

(a) Invariants. For `a ∈ ι` let `N_a` be the matrix `(N_{ab}^c)_{b,c}`, with rows and columns indexed by `ι`.
For `σ ∈ Aut(N)`, `N_{σa}[σb,σc] = N_a[b,c]`: `N_{σa}` is `N_a` with its rows and its columns permuted by `σ`.
Hence every function of square matrices indexed by `ι` that is unchanged when the rows and the columns are permuted
by one permutation, such as the trace, the characteristic polynomial and the sum of the entries, takes the same
value at `N_a` and at `N_{σa}`. If `ā` is the only `b` with `N_{ab}^u ≠ 0`, then `σ(ā)` is the only `b` with
`N_{σa,b}^u ≠ 0`.

(b) Realization. For `σ ∈ Aut(N)`, the model of `P` has an `R`-linear monoidal autoequivalence that
induces `σ` on simple objects if and only if `P.reindex σ` and `P` are gauge equivalent, for nontrivial `R`. The
automorphisms with this property form a subgroup, the image of the group of autoequivalences of 3.3. For a
pair `(F, R)`, the `σ` for which one gauge relates both the F-symbols and the R-symbols to their relabelings
also form a subgroup. By 4.3 these are the `σ` induced by braided
autoequivalences. When multiplicities are at most one and entries are zero or units, 3.5 reduces the condition to support,
equality and power-membership tests.

*Proof sketch.* For (a), `N_{σa}[σb,σc] = N_{σa,σb}^{σc} = N_{ab}^c`, and `σ(u) = u` gives
`N_{σa,σb}^u = N_{ab}^u`. (b) is 3.2 applied to `P` and its relabeling. The
subgroups are images of stabilizers in the group of relabelings and gauges of 3.1.

**Checks.**

- For labels `u, a, b` with `a² = b`, `ba = a`, `ab = b² = 0` and the unit laws, `(aa)a = a` and `a(aa) = 0`. The unit laws of 0.1 do
  not give a ring; (a) applies to these rules: `N_a` has trace 0 and `N_b` has trace 1, so `Aut(N)` is trivial.
- `Aut(N)` is trivial for Fibonacci, and is the symmetric group on three letters for `ℤ/2 × ℤ/2`.
- For the group rules of `ℤ/5`, `Aut(N) ≅ (ℤ/5)ˣ`. Let `R` be a field that contains a primitive fifth root of
  unity and let `ω` generate `H³(ℤ/5, Rˣ) ≅ ℤ/5`. Pullback along multiplication by 2 sends `[ω]` to `4[ω]`, so this
  automorphism is not realized on `Vec^ω`, while multiplication by `−1` is ([EGNO] §2.6, (2.31), p. 33, and
  Prop. 2.6.1 (iii) and Ex. 2.6.4, p. 34, over `ℂ`).
- For `ω = 1` every automorphism of the group is realized: the condition in (b) depends on the F-symbols
  and not only on `N`.

*Needs:* 0.3, 3.1, 3.2, 3.3, 3.4, 3.5, 4.3.

### 3.8 Unitary gauges

([EGNO] Remark 9.4.7, pp. 283–284, over `ℂ`: a Hermitian fusion category carries nondegenerate Hermitian
forms on its morphism spaces, and is unitary when they are positive definite. No source is cited for the
statements over `k` below.) Let `k` be a field with an automorphism `x ↦ x^*` of order at most 2, and
write `M^*` for the conjugate transpose of a matrix. Let `F` be F-symbols over `k`, with any multiplicities.

(a) Compatible forms. A **form family** `H` consists of invertible Hermitian matrices `H^{ab}_c` of size
`N_{ab}^c`, with `H^{ua}_a = H^{au}_a = 1`. It gives block diagonal Hermitian matrices on the two tree bases,
`H_L[(e,i,j),(e,i',j')] = H^{ab}_e[i,i'] H^{ec}_d[j,j']` and
`H_R[(f,k,l),(f,k',l')] = H^{bc}_f[k,k'] H^{af}_d[l,l']`. The family is compatible with `F` if
`H_L = F H_R F^*` for every `a, b, c, d`. A gauge `g` sends a compatible family to the family
`g^{ab}_c H^{ab}_c (g^{ab}_c)^*`, compatible with `F'`.

(b) Unitary data. `F` is unitary if `F F^* = 1` for every block, that is, if the family `H = 1` is compatible.
For a given compatible family `H`, there is a normalized gauge over `k` that takes `H` to the identity family, and hence
`F` to unitary data, if and only if every `H^{ab}_c` is isometric to the identity form, that is,
`H^{ab}_c = h h^*` with `h` invertible over `k`. So `F` is gauge equivalent over `k` to unitary data if and only if
some compatible family has this property. For a form of rank one the condition is that its entry is a norm `h h^*`; for the trivial
involution this means a square.

(c) Positivity. Let `ε : k → ℂ` be an embedding with `ε(x^*)` equal to the complex conjugate of `ε(x)`. If `ε(H^{ab}_c)` is
positive definite for every `a, b, c`, then all forms `ε(H_L)` and `ε(H_R)` are positive definite, and `H^{ab}_c = L D L^*` with
`L` lower unitriangular over `k` and `D` diagonal with entries that are fixed by the involution and positive under `ε`.
Adjoining the positive square roots of these entries inside `ℂ` gives an extension `k'` stable
under complex conjugation, over which `F` is gauge equivalent to unitary data. Conversely, if `ε(F)` is gauge
equivalent over `ℂ` to unitary data, then `ε(F)` has a compatible family that is positive definite.

(d) The model. For unitary `F`, conjugate transposition of matrices is a contravariant involution on the morphisms of
`Model F` that is the identity on objects, is semilinear for `x ↦ x^*`, is compatible with the tensor
product, and has unitary associators and unitors.

*Proof sketch.* In (a), the two matrices are Gram matrices of the bases `L` and `R` of the
Conventions, and `L = F R`. For (b), if `H = h h^*` use `g = h⁻¹`; conversely take `H = g⁻¹(g⁻¹)^*`. In (c),
a Kronecker product and an orthogonal sum of positive definite forms are positive definite, and the leading
principal minors do not vanish, which gives the factorization.

**Checks.**

- Over `ℚ(i)` with conjugation, the form `(2)` is isometric to `(1)`, since `2 = (1 + i)(1 − i)`; over `ℚ` it is
  not, although it is positive.
- Over `ℚ`, `diag(2, 2)` is isometric to the identity form, by `h = [[1, 1], [1, −1]]`, although 2 is not a square, and
  `diag(3, 3)` is not, since 3 is not a sum of two rational squares. Diagonal entries alone do not decide (b) in
  rank at least 2.
- `ℚ(√2)` with its nontrivial automorphism has no embedding as in (c): all its embeddings in `ℂ` are real.
- For Fibonacci, with the trivial involution on `ℚ(√5)` and entries `h_1`, `h_τ` of the forms on
  `Hom(τ ⊗ τ, 1)` and `Hom(τ ⊗ τ, τ)`, compatibility says `h_1 = a h_τ²`. For `a = φ⁻¹` the family `h_τ = 1`, `h_1 = a` is
  positive, and a unitary gauge exists over `ℚ(√5, √a)`. It does not exist over `ℚ(√5)`, because `a` has norm `−1` and is not
  a square. For Yang–Lee `a = −φ < 0`, so there is no positive family, and no unitary gauge over `ℂ`.
- For `ℤ/4` with `F = 1`, let `t(0) = t(1) = t(2) = 1` and `t(3) = −1`. The family
  `H^{ab}_{a+b} = t(a)t(b)t(a+b)⁻¹` is compatible, with entry 1 at `(1, 1)` and `−1` at `(1, 2)`. Positivity must be
  verified on every space `Hom(S_a ⊗ S_b, S_c)`, and not only for the products of a generator with itself.

*Needs:* 1.2, 3.1; Mathlib `Matrix.PosDef`, `Matrix.IsHermitian`, `Matrix.conjTranspose`, `StarRing`.

### Examples

- The zero-ring control of Layer 0: over `R = 0` the classification fails.
- Over `R = k × k`, an object of a model with `End = R` is still a single `Model.simple`, since
  `rank End = Σ n_a² = 1`.
- Fibonacci and Yang–Lee over `ℚ(√5)` have `s_τ = φ⁻¹` and `s_τ = −φ`. Since `s_τ` is gauge
  invariant, they are not gauge equivalent.
- For `ι = ℤ/2` with `F = 1` over `ℤ`, the gauge with `g^{11}_0 = −1` fixes `P` and is not of the
  form `∂η` (which has `(∂η)^{11}_0 = η_1² = 1`), so it gives a nontrivial autoequivalence.

### Dependencies

Layers 1 and 2; 4.3 for the braided statements of 3.5 and 3.7; PivotalSpherical Layer 8.1; ClassicalArithmeticCompletion §§3.22, 3.24, 3.40.

## Layer 4: braidings

### 4.1 Braidings from R-symbols

([Kitaev] §E.7.5, Definition E.29, p. 103, and §E.3, Fig. 20, p. 81, over `ℂ`.) **Main theorem:** `RSymbols P` gives `BraidedCategory (Model P)`, where `(β_ X Y).inv` at grade `c`
has entry `R^{ab}_c[i,j]` from `(y,x,j)` to `(x,y,i)`. *Needs:* 1.2; Mathlib `BraidedCategory`.

### 4.2 Extraction of R-symbols

A braiding on `C` as in 2.2, with its split simple family and normalized fusion basis, gives exactly
one `RSymbols` of the extracted `P`, expressing each fusion basis in the braided one; reconstruction
is braided, and `R^{au}_a = R^{ua}_a = 1` is derived. Lean: `existsUnique_rSymbols`. *Needs:* 4.1,
2.3.

**Checks.**

- Negative control: in finite `ℤ`-graded `ℚ`-vector spaces with the Koszul braiding, take
  `S_u = ℚ[1] ⊕ ℚ[2]`, `N = 1`, `F = 1` and `φ(e₁ ⊗ e₁) = e₂`. Every triple product vanishes, so
  the F-condition holds, but extraction forces `R = −1` while the hexagon requires `1`. This
  `S_u` has `End S_u = ℚ × ℚ`, so it fails the split-family hypothesis.
- For `ι = ℤ/2`, `F = 1` over `ℤ`, the symmetric braiding of `ℤ/2`-graded modules gives
  `R^{11}_0 = 1`, and the super braiding gives `−1`.
- `R^{u a}_a = 1` for every extracted `RSymbols`.

### 4.3 Gauge and classification

`Model P ≌ Model (g • P)` is braided. The classification and autoequivalence statements of Layer 3
hold for braided `R`-linear equivalences with `(P, R)` in place of `P`; the kernel is again
`{(id, ∂η)}`. *Needs:* 4.1, 3.3.

### 4.4 Generator reductions of the hexagons

The analogue of 1.4. The statements and proofs are this roadmap's own.

- **Hexagon lemmas.** Take `C` a `MonoidalCategory` with a natural isomorphism `β`, carrying
  the naturality fields of `BraidedCategory` but no hexagon. Write `HexF X A B` for
  `hexagon_forward X A B` (braiding `X` past `A ⊗ B`) and `HexR A B Z` for
  `hexagon_reverse A B Z` (braiding `A ⊗ B` past `Z`).
  - Given `HexF X A B` and `HexF X B C`, `HexF X (A ⊗ B) C ↔ HexF X A (B ⊗ C)`.
  - Given `HexR A B Z` and `HexR B C Z`, `HexR (A ⊗ B) C Z ↔ HexR A (B ⊗ C) Z`.
- **The model.** For `P : FSymbols R N` and `X : PreRSymbols P` (the R-matrices with their
  inverse laws, without the hexagons; 0.1), the isomorphism `β` of 4.1 and its naturality are built without the
  hexagons, and `HexF` and `HexR` on simples are the indexed hexagons of the Conventions.
- **Consequence for data.** Take `S(G)` as in 1.4.
  - If `hexagon_forward` holds at `(a, b, v)` for all `a b` and `v ∈ G`, then it holds at
    `(a, b, c)` for `c ∈ S(G)`, through `HexF a b (s ⊗ v)` with `s ∈ S(G)`. The same holds with
    the generator in the second slot. Lean: `PreRSymbols.hexagonForwardAt_of_generators`.
  - If `hexagon_reverse` holds at `(v, b, c)` for all `b c` and `v ∈ G`, then it holds at
    `(a, b, c)` for `a ∈ S(G)`, through `HexR (s ⊗ v) b c` with `s ∈ S(G)`. The same holds with
    the generator in the second slot. Lean: `PreRSymbols.hexagonReverseAt_of_generators`.
  - The indices `d` and `g` of the Conventions are always arbitrary.
  - If `u ∉ S(G)`, the unit instances also need `R^{au}_a = R^{ua}_a = 1`.
  - A constructor of `RSymbols`, analogous to `FSymbols.ofGenerators G`, packages this.

*Needs:* 4.1, 1.4; Mathlib `BraidedCategory`.

**Checks.**

- For `FDRep ℂ A₄` (`G = {3}`) and Yetter–Drinfeld modules over `S₃` (`G` a single
  three-dimensional simple object), each of the four reduced
  hexagon sets detects every corruption of `R` that breaks a hexagon. The corruptions tried are a
  changed entry, a scaled block and a random block.

### 4.5 The reversed braiding and splitting bases

The statements are the index forms of standard facts about the reversed braiding
([EGNO] Definition 8.1.4, (8.3), p. 195).

- **Reversal.** For `X : RSymbols P`, define `X.reverse : RSymbols P` with matrices
  `R^{rev,ab}_c = (R^{ba}_c)⁻¹` and inverses `R^{ba}_c`. Each hexagon of `X.reverse` is the inverse
  of the other hexagon of `X`. Then `X.reverse.reverse = X`, and reversal commutes with `map`,
  `reindex` and gauges. The braiding of 4.1 for `X.reverse` is Mathlib's
  `CategoryTheory.reverseBraiding` of the braiding for `X`, with `β^rev_{X,Y} = (β_{Y,X})⁻¹`.
- **Splitting bases.** With the notation of 2.5, there is exactly one matrix `B^{ab}_c` with
  `ψ^{ab→c}_i ≫ (β_ a b).hom = Σ_j B^{ab}_c[i,j] • ψ^{ba→c}_j`, and `B^{ab}_c = ((R^{ab}_c)⁻¹)ᵀ`.
  These matrices are R-symbols for `P.contragredient`; for the extracted data they are those of
  `Cᵒᵖ` with the braiding `((β_ X Y).inv).op`. This is `reverseBraiding` of Mathlib's braided
  structure on `Cᵒᵖ`, whose braiding is `(β_ Y X).op`; for Mathlib's structure the R-symbols are
  those of the contragredient of `X.reverse`, with matrices `(R^{ba}_c)ᵀ`.
- **Gauges.** `(g • P).contragredient = g' • P.contragredient`, where `g'` is the inverse transpose
  of the gauge `g`.
- **Matrices of the braiding.** In fusion bases,
  `(β_ a b).hom ≫ φ^{ba→c}_j = Σ_i (R^{ab}_c)⁻¹[j,i] • φ^{ab→c}_i`. A table that records the
  braiding in this form, or its transpose in splitting bases, determines `R` through the inverse.

*Needs:* §§2.5, 3.1, 4.2; Mathlib `CategoryTheory.reverseBraiding`.

**Checks.**

- For the semion data over `ℤ[i]` with `R^{11}_0 = i`, the reversed value is `−i` and
  `B^{11}_0 = −i`. Reading `B` as `R` therefore gives the reversed braiding, while for
  `R^{11}_0 = ±1` it changes nothing.
- The semion does not detect a missing transpose. A block with multiplicity two does: for
  `FDRep ℂ A₄` the block `R^{33}_3 = diag(1, −1)` becomes `[[1, −2], [0, −1]]` under the gauge
  `g^{33}_3 = [[1, 1], [0, 1]]`; it is its own inverse and is not symmetric.
- For `ι = ℤ/3`, `F = 1` and `R^{ab}_{a+b} = ζ^{a(a+b)}`, with `ζ` a primitive cube root of unity,
  the hexagons fail; for `R^{ab}_{a+b} = ζ^{ab}` they hold, and the reversed data are `ζ^{−ab}`.

### 4.6 Braidings are determined on generators

The statements and proofs are this roadmap's own.

- **Categories.** Let `β` and `β'` be braidings on a monoidal category `C`. For a fixed object `X`,
  the objects `Y` with `β_{X,Y} = β'_{X,Y}` contain the unit and are closed under tensor products
  and retracts, and, when `C` is monoidal preadditive, under finite biproducts. The same holds in
  the first variable. Hence if `β_{V,W} = β'_{V,W}` for all `V, W` in a set `𝒢` of objects, then
  `β_{X,Y} = β'_{X,Y}` for all retracts `X`, `Y` of tensor words in `𝒢`, the empty word included.
  For one object `V`, the hypothesis is `β_{V,V} = β'_{V,V}`.
- **R-symbols.** Let `S(G) ∪ {u} = ι` and `X Y : RSymbols P`. If `X.R v w c = Y.R v w c` for all
  `v, w ∈ G` and all `c`, then `X = Y`. Lean: an extensionality lemma for `RSymbols`, not stated
  in `Suggested.lean`. The proof solves `hexagon_forward` for `R^{af}_d`, `N_{bc}^f ≠ 0`, and
  `hexagon_reverse` for `R^{ec}_d`, `N_{ab}^e ≠ 0`, with the invertible F-matrices, and uses
  `R^{au}_a = R^{ua}_a = 1`.

*Needs:* §§1.4, 4.2; Mathlib `BraidedCategory`.

**Checks.**

- All pairs of generators are needed. For `ι = ℤ/2 × ℤ/2`, `F = 1` over `ℤ` and
  `G = {(1,0), (0,1)}`, the R-symbols `1` and `(−1)^{a₁b₂}` agree at `(v,v)` for both `v ∈ G`, and
  differ at `((1,0),(0,1))`.
- For `ι = ℤ/2` with `F^{111}_1 = −1` over `ℤ[i]`, the entry `R^{11}_0 ∈ {i, −i}` determines the
  braiding.

### 4.7 Braid-reversing equivalences

An `R`-linear monoidal equivalence `E : C ≌ D` of braided categories is **braid-reversing** if it is
braided for the braiding of `C` and the reversed braiding of `D`; equivalently, for the reversed
braiding of `C` and the braiding of `D`. The statements are this roadmap's own, deduced from 4.3
and 4.5.

- For nontrivial `R`, `X : RSymbols P` and `Y : RSymbols Q`, there is a braid-reversing `R`-linear
  equivalence `Model P ≌ Model Q` iff there are `σ` and `g` with
  `(Q, Y.reverse) = g • (P, X).reindex σ`. Up to monoidal natural isomorphism the equivalences
  correspond to such pairs `(σ, g)` modulo the gauges `∂η` of 3.3.
- The composite of two braid-reversing equivalences is braided. The composite of a braid-reversing
  and a braided equivalence, in either order, is braid-reversing. The inverse of a braid-reversing
  equivalence is braid-reversing.
- The braided and the braid-reversing autoequivalences of `Model P`, up to monoidal natural
  isomorphism, together form a group. The braided ones are a normal subgroup of index at most two.
  The identity is braid-reversing iff the braiding is symmetric.

*Needs:* §§4.3, 4.5.

**Checks.**

- The semion model over `ℤ[i]` with `R^{11}_0 = i` has no braid-reversing autoequivalence, since
  `σ = id` is the only relabeling and gauges do not change `R^{11}_0`.
- For `ι = ℤ/5`, `F = 1` and `R^{ab}_{a+b} = ζ^{ab}` with `ζ` a primitive fifth root of unity, the
  relabeling `a ↦ 2a` is braid-reversing, because `2² = −1` in `ℤ/5`; it is not braided.

### 4.8 Comparison of braided categories on generators

The statement is this roadmap's own. Let `R` and `R'` be nontrivial, and let `C` over `R` and `D`
over `R'` be braided categories as in 4.2, with split simple families `S` and `T` indexed by the
same `ι`, the same unit index, the same multiplicities `N`, and normalized fusion bases. Let
`G : Set ι` with `S(G) ∪ {u} = ι`, and let `σ : R →+* R'`. Suppose that

- `F_D{}^{abv}_d = σ(F_C{}^{abv}_d)` for all `a b d` and `v ∈ G`, and
- `R_D{}^{vw}_c = σ(R_C{}^{vw}_c)` for all `v, w ∈ G` and all `c`.

Then all F- and R-symbols of `D` are the images under `σ` of those of `C`: this is 1.5 for the
F-symbols and then 4.6 for the R-symbols. There is an `R'`-linear braided monoidal equivalence from
the model of the base-changed data of `C` to `D` that sends `simple a` to `T_a`. For `R = R'` and
`σ = id` this is an `R`-linear braided equivalence `C ≌ D` sending `S_a` to `T_a`. Lean:
`exists_braidedEquivalence_of_generators`, which takes the F- and R-symbols of `C` and `D` together
with the equations of 2.2 and 4.2 that define them. For a ring isomorphism `σ` there is an
equivalence `C ≌ D` that is linear along `σ`: it is the composite of the reconstruction for `C`,
the functor of 1.3 for `σ`, and the equivalence above. The functor of 1.3 is
braided because it applies `σ` to the entries of the braiding, and it is an equivalence with inverse
the functor for `σ⁻¹`. Conversely, an `R`-linear braided equivalence sending each `S_a` to an object
isomorphic to `T_a` carries a normalized fusion basis of `C` to one of `D` with the same F- and
R-symbols.

The two conditions concern one choice of bases in each category. The argument does not apply when
the F-matrices agree for one choice and the R-matrices for another. Neither rigidity nor a pivotal
structure is used, and twists are not compared. Both categories are given. The theorem does not
construct a category from matrices with a generator in the third slot. Changing the fusion bases of
`D` by a gauge is allowed before the comparison, so it is enough that the equations hold after some
gauge.

*Needs:* §§0.2, 1.3, 1.5, 2.3, 3.1, 4.1, 4.2, 4.6.

**Checks.**

- For `ι = ℤ/2` and `G = {1}`, the comparison uses only `F^{111}_1` and `R^{11}_0`. It distinguishes
  the four braided categories with `(F^{111}_1, R^{11}_0) ∈ {(1, 1), (1, −1), (−1, i), (−1, −i)}`
  over `ℤ[i]`; complex conjugation `σ` identifies the last two semilinearly.
- The fusion rules alone do not suffice: Fibonacci and Yang–Lee data have the same `N` and different
  `F^{τττ}_τ`.

### Examples

- For `ι = ℤ/2` and `F = 1`, the two R-symbols `R^{11}_0 = ±1` give the symmetric categories of
  `ℤ/2`-graded and of super modules over the base ring that are free of finite rank in each degree.
- For `F^{111}_1 = −1` over `ℤ[i]`, `R^{11}_0 = ±i` give the two semion braidings, which are not
  symmetric: `(R^{11}_0)² = −1`.
- `R^{au}_a = R^{ua}_a = 1` for every `RSymbols`.

### Dependencies

Layer 1; 4.2 also needs Layer 2; 4.3 needs 3.1, 3.2 and 3.3; 4.4 needs 1.4; 4.5 and 4.8 need 3.1; Mathlib `BraidedCategory`.

## Layer 5: rigidity

### 5.1 The criterion

Suppose `N_{āa}^u = N_{aā}^u = 1`. `ExactPairing (simple a) (simple ā)` exists in `Model P` iff
`s_a` is a unit, and then `(ε_a, η_a)` from the conventions is such a pairing: its zigzag scalars
are `s_a` before the rescaling of `η_a`. *Needs:* 1.2.

### 5.2 Rigidity

This statement is the roadmap's own: no source is cited for it. `RigidCategory (Model P)`, given an involution `a ↦ ā` satisfying the criterion, by
`TauCeti.ExactPairing.biproduct` applied to the standard pairings of the simples. The right dual of
each simple is chosen to be the standard pairing. *Needs:* 5.1; Tau Ceti
`TauCeti.ExactPairing.biproduct`.

### 5.3 The converse

`C` as in 2.2 is rigid iff its extracted data admits such an involution. Over a field this is the
uniqueness of duals of simples ([EGNO] Prop. 4.8.1, p. 76); the ring statement is this roadmap's
own. *Needs:* 5.2, 2.3.

### Examples

- For `ι = ℤ/2`, `ā = a` and `s_1 = (F^{111}_1)⁻¹ = F^{111}_1 = ±1`, so both F-symbols give rigid
  models over `ℤ`.
- Over the zero ring every model is rigid, and `s_a = 0` is a unit there.
- `ExactPairing (simple a) (simple ā)` with `ε' = x ε_a`, `η' = y ψ` closes iff `x y s_a = 1`.

### Dependencies

Layer 1; 5.3 also needs Layer 2; Tau Ceti `TauCeti.ExactPairing.biproduct`.

## Layer 6: pivotal and spherical structures

Take `Model P` rigid as in Layer 5, so that `(simple a)ᘁᘁ = simple a` and a pivotal isomorphism has
components `j_a = t_a • 𝟙` with `t_a ∈ Rˣ`.

### 6.1 Pivotal structures

([EGNO] Def. 4.7.7, p. 74.) `TauCeti.PivotalCategory (Model P)` structures correspond bijectively
to families `t : ι → Rˣ` with `t_a t_b • D^{ab}_c = t_c • 1` whenever `N_{ab}^c ≠ 0`. The
condition is monoidality of `j` on the basis morphisms `φ^{ab→c}_i`; `t_u = 1` and `t_a t_ā = 1`
follow from it; the action of `Aut (LaxMonoidalFunctor.of (𝟭 (Model P)))` from 3.3 is
`t ↦ η t`. *Needs:* 5.2, 3.3; Tau Ceti `TauCeti.PivotalCategory`,
`TauCeti.PivotalCategory.instTorsor`.

### 6.2 Dimensions

([EGNO] Definition 4.7.1, pp. 73–74.) `leftDim (simple a) = (t_a s_ā)⁻¹` and `rightDim (simple a) = t_a s_a⁻¹`. On a general object the
dimensions are the corresponding sums over its basis. *Needs:* 6.1; Tau Ceti `TauCeti.leftDim`,
`TauCeti.rightDim`, `TauCeti.leftDim_biproduct`.

### 6.3 Spherical structures

([EGNO] Def. 4.7.14, p. 75.) `TauCeti.SphericalCategory (Model P)` iff `t_a² = s_a / s_ā` for
every `a`, over any nontrivial `R`. Over an algebraically closed field this agrees with
`TauCeti.sphericalCategory_iff_leftDim_eq_rightDim`. *Needs:* 6.2; Tau Ceti
`TauCeti.SphericalCategory`.

### Examples

The duality-convention Checks of the Conventions section, and:

- For `FDRep ℂ A₄` and for Yetter–Drinfeld modules over `S₃` with the canonical vector-space
  pivotal structure, the extracted `t_a` satisfy the pivotal condition, and both dimensions equal
  the vector-space dimension.
- Twisting a pivotal structure by `η ∈ Aut_⊗(𝟭)` multiplies `leftDim (simple a)` by `η_a⁻¹` and
  `rightDim (simple a)` by `η_a`, so their product is unchanged.

### Dependencies

Layers 3 and 5; Tau Ceti `TauCeti.PivotalCategory`, `TauCeti.leftDim`, `TauCeti.rightDim`,
`TauCeti.SphericalCategory`.

## Layer 7: twists and the S-matrix

Take `P : FSymbols R N` and `X : RSymbols P` over a nontrivial `R`, with the involution `a ↦ ā` of
5.2, and a spherical structure as in 6.3. Write `d_a = leftDim (simple a) = rightDim (simple a)`, a
unit of `R` by 6.2, and `R̄^{ab}_c` for the inverse of `R^{ab}_c`. The twist `θ` is that of
`TauCeti.balancedOfBraidedPivotal`, so that `θ_{X⊗Y} = (θ_X ⊗ θ_Y) ≫ β_{X,Y} ≫ β_{Y,X}`; it acts on
`simple a` by a unit `θ_a`. The formulas are standard over `ℂ` ([Kitaev] (211), (213) and (216),
pp. 82–83; [EGNO] Definition 8.10.1, (8.32), p. 216, and Proposition 8.13.8, (8.48), p. 225). Over
a ring they are deductions from 4.5 and additivity of the traces.

### 7.1 The twist

- **Trace on a product.** For `f : End (simple a ⊗ simple b)`, let `M_c(f)` be its matrix on
  `Hom(simple a ⊗ simple b, simple c)`, given by `f ≫ φ^{ab→c}_i = Σ_j M_c(f)[i,j] • φ^{ab→c}_j`.
  Then the left and the right trace of `f` are both `Σ_c d_c tr M_c(f)`.
- **Double braiding.** `(β_ a b).hom ≫ (β_ b a).hom` has `M_c = R̄^{ba}_c R̄^{ab}_c`, and
  `R̄^{ba}_c R̄^{ab}_c = θ_c θ_a⁻¹ θ_b⁻¹ • 1`.
- **Partial traces of the braiding.** For `h : X ⊗ Y ⟶ X ⊗ Y`, `TauCeti.leftTrace_tensorObj`
  writes `leftTrace h` as the left trace of an endomorphism of `Y`, the left partial trace of `h`,
  and `TauCeti.rightTrace_tensorObj` writes `rightTrace h` as the right trace of an endomorphism of
  `X`, the right partial trace of `h`. Let `X` be an object of a braided pivotal category, with
  pivotal isomorphism `φ_X : X ≅ Xᘁᘁ`. The right partial trace of `β_{X,X}` is `θ_X`: unfold
  `θ_X = φ_X ≫ u_X⁻¹` and move `φ_X` across the braiding by naturality. The left partial trace of
  `β_{X,X}` is `φ_X ≫ (θ_{Xᘁ})ᘁ ≫ φ_X⁻¹`. On `simple a` they are `θ_a` and `θ_ā` times the
  identity.
- **Formula for the twist.** `θ_a d_a = Σ_c d_c tr(R̄^{aa}_c)`, the trace of `β_{a,a}`. Hence
  `θ_u = 1`, and `θ_a` is determined by the data.
- **Ribbon.** `θ_ā = θ_a`, so the model is ribbon over `R`. The traces of the two partial traces of
  `β_{a,a}` agree because the structure is spherical, and `d_a` is a unit.
- **Reversal.** Replacing `X` by `X.reverse` replaces `θ_a` by `θ_a⁻¹`.

*Needs:* §§4.1, 4.5, 6.2, 6.3; Tau Ceti `TauCeti.balancedOfBraidedPivotal`,
`TauCeti.leftTrace_tensorObj`, `TauCeti.rightTrace_tensorObj`, `TauCeti.leftTrace_comm`,
`TauCeti.rightTrace_comm`, `TauCeti.leftTrace_sum`, `TauCeti.rightTrace_sum`,
`TauCeti.leftTrace_smul`, `TauCeti.rightTrace_smul`.

**Checks.**

- `ι = ℤ/3`, `F = 1`, `R^{ab}_{a+b} = ζ^{ab}`, `d_a = 1`: `θ_a = ζ^{−a²}`, and the double braiding
  at `(1,1)` is `ζ^{−2} = θ_2 θ_1⁻²`. With `R` in place of `R̄` in the formula for the twist only,
  the last equality fails.
- Fibonacci over a ring containing `φ` and a primitive fifth root of unity `ζ` with `φ = −ζ² − ζ³`,
  and the R-symbols `R^{ττ}_u = ζ⁻²`, `R^{ττ}_τ = −ζ⁻¹`, `d_τ = φ`: the formula reads
  `θ_τ φ = ζ² − φ ζ`, which gives `θ_τ = ζ³`.

### 7.2 The S-matrix and transparency

- **Formula.** Put `S_ab = Σ_c d_c tr(R̄^{ba}_c R̄^{ab}_c)`, the trace of the double braiding of
  `simple a` and `simple b`. Then `S_ab = θ_a⁻¹ θ_b⁻¹ Σ_c N_{ab}^c θ_c d_c`, `S_ab = S_ba`,
  `S_ua = d_a` and `S_āb = S_ab̄`.
- **Comparison.** Under `End(𝟙) ≅ R`, `S_ab` is
  `TauCeti.leftTrace ((β_ (simple a) (simple b)).hom ≫ (β_ (simple b) (simple a)).hom)`, and equally
  `TauCeti.rightTrace` of the same morphism.
- **Transparency.** `simple a` has trivial double braiding with every object iff
  `R̄^{ba}_c R̄^{ab}_c = 1` for all `b` and `c`, and iff `θ_c = θ_a θ_b` for all `b` and `c` with
  `N_{ab}^c ≠ 0`. For `f : R →+* R'` injective, `a` is transparent for `X` iff it is for `X.map f`.
- **Base change.** For `f : R →+* R'` with `R'` nontrivial, give the base-changed model the
  spherical structure with scalars `f(t_a)`. Then its scalars `d_a`, `θ_a` and `S_ab` are the images
  of the original ones.
- **Gauge and relabeling.** `θ` and `S` are unchanged by gauges, and permuted by relabelings, when
  the spherical structure is transported along the equivalence of 3.1.

*Needs:* §§0.2, 3.1, 7.1; Tau Ceti `TauCeti.leftTrace`, `TauCeti.rightTrace`.

**Checks.**

- `ι = ℤ/3` as in 7.1: `S_ab = ζ^{−2ab}`. With `R` in place of `R̄` the sum is `S_ab̄`, not `S_ab`;
  examples in which every label is self-dual do not distinguish the two.
- Semion data over `ℤ[i]` with `R^{11}_0 = −i` and `d_1 = 1`: `θ_1 = i` and `S = [[1, 1], [1, −1]]`.
- `ι = ℤ/2`, `F = 1`, `R^{11}_0 = 1` and `d_1 = 1`: every entry of `S` is `1`, and both simples are
  transparent.
- Fibonacci as in 7.1: `S = [[1, φ], [φ, −1]]`.

### Dependencies

Layers 0 to 6; Tau Ceti `TauCeti.balancedOfBraidedPivotal`, `TauCeti.leftTrace`,
`TauCeti.rightTrace`, `TauCeti.leftTrace_tensorObj`, `TauCeti.rightTrace_tensorObj`,
`TauCeti.leftTrace_comm`, `TauCeti.rightTrace_comm`, `TauCeti.leftTrace_sum`,
`TauCeti.rightTrace_sum`, `TauCeti.leftTrace_smul`, `TauCeti.rightTrace_smul`.

## Downstream consumers

- The [Ocneanu rigidity roadmap](../OcneanuRigidity/README.md), Layers 5–8, consumes Layers 0–6,
  in particular the F- and R-symbols, relabeling and base change, the model and its braidings of
  4.1, the gauge action of 3.1, extraction, reconstruction and the classification of Layers 2–3,
  the rigidity criterion of 5.1 and the equality `(simple a)ᘁᘁ = simple a` of Layer 6.

## Scope and ownership

- **Semisimple with finitely many simples, split.** `ι` is a `Fintype`, and each simple has
  `End(S_a) = R`.
  - Excluded: non-semisimple tensor categories, for example representations of a `p`-group in
    characteristic `p`. "Skeletal data" for these is deliberately out of scope: Hom spaces between
    indecomposables are not encoded by multiplicities, so the data above has no analogue.
  - Excluded: infinitely many simples.
  - Excluded: non-split simples, whose endomorphism ring is a division algebra larger than the base
    field, as in fusion categories over `ℝ` with quaternionic or complex simples.
- **Base ring.** Every layer works over a commutative ring `R`, nontrivial wherever multiplicities
  are read off as ranks. Noncommutative rings are excluded, because `End(𝟙)` of a monoidal category
  is commutative and equals `R` here. The ring generality is what reducing a presentation modulo a
  prime needs. Only the comparison with
  [PivotalSpherical](../PivotalSpherical/README.md)'s abelian, field-based definitions (Layer 2)
  needs a field.
- **Modular identities are not built here.** Layer 7 gives the twist, the S-matrix and transparency
  in terms of the data. [BraidedFusionAndModularData](../BraidedFusionAndModularData/README.md) owns
  centralizers, nondegeneracy, the relations between `S` and `T`, and the Verlinde formula.
- **Fusion-category infrastructure is not built here.** [PivotalSpherical](../PivotalSpherical/README.md)
  owns finite semisimple categories, simple classes, fusion coefficients, the Grothendieck ring,
  pivotal and spherical structures, `Vec^ω_G`, and dual bases for split simple families over a
  commutative ring. It deliberately has no bundled fusion-category
  class, and neither does this roadmap. The models here instantiate its definitions (Layers 2, 3
  and 6).

## Exact supplier contracts

### From Mathlib


- **Mathlib, structures and constructors:** `MonoidalCategory.ofTensorHom`, `Monoidal.induced`,
  `Monoidal.transport`, `BraidedCategory` (`hexagon_forward`, `hexagon_reverse`),
  `BraidedCategory.ofFaithful`, `Functor.Monoidal`, `Functor.Braided`, `Equivalence.IsMonoidal`.
- **Mathlib, linear structure:** `Preadditive`, `Linear`, `Functor.Linear`, `MonoidalPreadditive`,
  `MonoidalLinear`, `HasFiniteBiproducts`.
- **Mathlib, matrices and duals:** `CategoryTheory.Mat R` (morphisms `X ⟶ Y` are `Matrix X Y R`,
  with `f ≫ g = f * g`), `HomOrthogonal`, `HomOrthogonal.matrixDecomposition`, `ExactPairing`,
  `RigidCategory`, `rigidCategoryOfEquivalence`.
- **Mathlib, rigid structure:** `ExactPairing.tensor`, the exact pairing of `X₁ ⊗ X₂` with
  `Y₂ ⊗ Y₁`.
- **Mathlib, Hermitian forms (3.8):** `StarRing`, for the involution `x ↦ x^*` of `k`;
  `Matrix.conjTranspose`, `Matrix.IsHermitian` and `Matrix.PosDef`, for the conjugate transpose, the
  Hermitian matrices `H^{ab}_c` and their positivity after an embedding into `ℂ`.
- **Mathlib, opposites and reversal:** `monoidalCategoryOp`, `reverseBraiding`.
- **Mathlib, automorphisms of matrix algebras:** `AlgEquiv.eq_linearEquivConjAlgEquiv`.

### From Tau Ceti

- From [PivotalSpherical](../PivotalSpherical/README.md), implemented:
  - semisimplicity and fusion coefficients: `TauCeti.IsFiniteSemisimpleCategory`,
    `TauCeti.SimpleClasses`, `TauCeti.fusionCoeff`, `TauCeti.SplitK0` with its ring structure;
  - pivotal structures and traces: `TauCeti.PivotalCategory`, `pivotalExactPairing`,
    `leftDim`, `rightDim`, `TauCeti.SphericalCategory`, `sphericalCategory_iff_leftDim_eq_rightDim`;
  - the torsor of pivotal structures over `Aut (LaxMonoidalFunctor.of (𝟭 C))`.
- Twists and traces, for Layer 7: `TauCeti.balancedOfBraidedPivotal`, `TauCeti.leftTrace`,
  `TauCeti.rightTrace`, `TauCeti.leftTrace_tensorObj`, `TauCeti.rightTrace_tensorObj`; cyclicity
  `TauCeti.leftTrace_comm`, `TauCeti.rightTrace_comm`, and additivity and linearity
  `TauCeti.leftTrace_sum`, `TauCeti.rightTrace_sum`, `TauCeti.leftTrace_smul`,
  `TauCeti.rightTrace_smul`.
- `TauCeti.ExactPairing.biproduct` (`TauCeti/CategoryTheory/Monoidal/Rigid/Biproduct.lean`):
  exact pairings of finite biproducts, in a monoidal preadditive category.

### From PivotalSpherical, as targets

- Layer 3.3, *Split simple families*: the hypothesis `IsSplitSimpleFamily R S`, and for it the
  freeness of the Hom modules into and out of each member, the perfect composition pairing, dual
  bases (`IsSplitSimpleFamily.exists_homDual`), and the completeness relation.
- Layer 8.1, `Vec^ω_G`: `VecTwisted R G ω` for a normalized 3-cocycle `ω` with values in `Rˣ`.

### From ClassicalArithmeticCompletion

Used by 3.5 for the monomial equations, and through 3.5 by 3.6 and 3.7.

- §3.40, *Smith normal form of a rectangular integer matrix*: every `t × s` integer matrix `A` has
  `P A Q = D` with `P ∈ GL_t(ℤ)`, `Q ∈ GL_s(ℤ)` and `D` zero except for positive diagonal entries
  `d_1 ∣ ⋯ ∣ d_r`, with no square or nonsingularity hypothesis.
- §3.22, *Uniqueness of the Smith normal form of a rectangular integer matrix*: `r` and the `d_i` do
  not depend on the decomposition.
- §3.24, *The cokernel of an integer matrix from its Smith normal form*: `ℤ^t / A ℤ^s` is isomorphic
  to `ℤ/d_1 ⊕ ⋯ ⊕ ℤ/d_r ⊕ ℤ^{t−r}`, by the isomorphism induced by `P`.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS Mathematical
  Surveys and Monographs 205 (2015).
- [Kitaev] A. Kitaev, *Anyons in an exactly solved model and beyond*, Ann. Physics 321 (2006),
  Appendix E (arXiv:cond-mat/0506438v3).
