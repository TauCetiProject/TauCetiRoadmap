# Roadmap: toroidal semistable reduction

**Summary.** A family f : X → B is semistable when, near every point, it looks like the monomial
map `t_i = x_{l_{i−1}+1} ⋯ x_{l_i}` between regular schemes; it is weakly semistable when it is log
smooth and integral (hence flat) with reduced fibres over a regular base, the total space being
allowed toric singularities. This roadmap proves that such families are reached, after a base
change and a modification, and it does so through the cone complexes of toroidal schemes: a
modification is a subdivision, a finite base change is a change of lattice, and the two operations
are performed on the combinatorial side before being realised geometrically. The standing objects are toroidal
schemes (Noetherian schemes with a Zariski log regular boundary) and toroidal (log smooth)
morphisms between them, with no characteristic hypothesis unless one is stated.

The headline theorems are these.

- *Log smooth families over a discrete valuation ring.* If R is a discrete valuation ring and
  (X, U) is a toroidal scheme of finite type and log smooth over R, there is e ≥ 1 such that for
  every extension of discrete valuation rings R → R′ whose ramification index is divisible by e, a
  projective toroidal blow-up of the fine saturated base change `X ×^fs_R R′` is Zariski locally
  étale over a model `R′[T_0, …, T_n]/(T_0 ⋯ T_r − ϖ)`, isomorphically over `U ⊗_K K′`.
- *Residue characteristic zero.* If R is a discrete valuation ring of residue characteristic 0 and X
  is integral, separated, flat and of finite type over R with smooth generic fibre, then after
  `R′ = R[π^{1/e′}]` for every multiple e′ of some e ≥ 1, some X′ projective over `X ⊗_R R′` and
  isomorphic to it over the generic fibre has strictly semistable connected components. Over an
  algebraically closed field of characteristic 0 this gives the theorem of Kempf, Knudsen, Mumford and Saint-Donat: a family over a
  nonsingular curve, smooth away from a closed point o, acquires after a finite base change totally
  ramified over o and a blow-up supported over o a regular total space whose fibre over o is reduced
  with strict normal crossings support.
- *Weak semistable reduction.* If S is a reduced Noetherian quasi-excellent scheme over ℚ and
  f : X → S a maximally dominating morphism of finite type with X reduced, there are an alteration
  S′ → S with S′ regular and a modification X′ of the proper transform of X with f′ : X′ → S′ log
  smooth, integral and with reduced fibres, for a strict normal crossings boundary on S′ and a
  toroidal boundary on X′. For projective varieties over an algebraically closed field of
  characteristic 0 this is the theorem of Abramovich and Karu, and in relative dimension at most
  three X′ can be taken regular, with f′ given at every point by `t_i = x_{l_{i−1}+1} ⋯ x_{l_i}` in
  regular systems of parameters (Karu).

The roadmap builds on ToroidalEmbeddings (toroidal schemes, their Kato fans and cone complexes, the
dictionary between subdivisions and toroidal modifications, toroidal blow-ups), on
ConeComplexesAndSubdivisions (subdivisions and lattice alterations of cone complexes, the
Knudsen–Mumford–Waterman theorem), on AdicCoefficientsAndComparisonsPartII (log regular pairs,
universal resolvability, the log smooth desingularization of morphisms) and on CrystallineCohomology,
whose log structures, integral and Kummer morphisms and fine saturated fibre products are the
language throughout. Strict semistability is SchemeAndStackFoundations' predicate, with which the
chart condition here is compared.

## How to read the build

The layers below run as follows. Layer 0 gives cone criteria for integral and saturated
homomorphisms of toric monoids from a free monoid; Layer 1 defines weakly semistable maps of cone
complexes and constructs semistable subdivisions over the half-line; Layer 2 is the combinatorial
weak semistable reduction and Karu's combinatorial theorem; Layer 3 identifies fine saturated base
change with normalized base change and computes its lattice alteration; Layer 4 defines weakly
semistable morphisms, proves the dictionary with cone complexes and gives the coordinate form of a
semistable morphism, the form in which Layers 6 and 8 state their regular conclusions; Layer 5
treats semistable models over a discrete valuation ring; Layer 6 proves semistable reduction over a
base of dimension one; Layer 7 constructs the global covers that realise lattice alterations over a field of
characteristic 0; Layer 8 treats bases of any dimension.

## Conventions

- **Schemes, log structures, toroidal schemes.** Schemes are Noetherian unless a statement says
  otherwise. Log structures are the étale fine saturated log structures of CrystallineCohomology
  CR.5:log-algebra.1; log regular pairs are those of AdicCoefficientsAndComparisonsPartII §4.1. A
  toroidal scheme (X, U) and a morphism of toroidal schemes are those of ToroidalEmbeddings §2.2 (a
  log regular pair whose boundary log structure is Zariski, and a morphism carrying U′ into U); a
  toroidal morphism is a morphism of toroidal schemes that is log smooth (ToroidalEmbeddings §7.1).
  The cone complex of a toroidal scheme is Σ_X and the morphism of complexes of a morphism f is Σ_f
  (ToroidalEmbeddings §§3.4–3.5); the cells of Σ_X are the points of the Kato fan F(X), the zero cells
  its generic points. Characteristic monoids are written additively.
- **Cone complexes.** Cones with integral structure, cone complexes, morphisms, slicing functions,
  subdivisions, induced subdivisions, lattice alterations, induced lattice alterations, multiplicity,
  projective subdivisions and the lattices `N^(c) = {n : c ∣ ℓ(n)}` are those of
  ConeComplexesAndSubdivisions (§§0.1–4.4); all complexes are finite. Convex means `ConvexOn` on
  every cell, as there. For a morphism ℓ to the half-line that is not a slicing function (one with
  horizontal rays), `N^(c)` is the lattice alteration induced along ℓ by `cℤ ⊆ ℤ`
  (ConeComplexesAndSubdivisions §2.4, induced lattice alterations), given by the same formula; on a
  regular cell with basis `v_1, …, v_a` on which ℓ is positive and `h_1, …, h_b` on which it vanishes it
  is `(⊕ ℤv_i)^(c) ⊕ ⊕ ℤh_j`. For a regular complex Σ (every cell generated by a basis of its lattice) and
  positive integers `m_ρ` on its rays ρ with primitive generators `v_ρ`, the `(m_ρ)`-sublattice is the
  lattice alteration whose lattice in a cell σ is generated by the `m_ρ v_ρ` for the rays ρ of σ
  (Karu §2.1, "(M_1, …, M_m)-sublattice"); it is again regular. For a morphism `f : Σ_X → Σ_B` with Σ_B
  regular and a ray σ of Σ_X mapped onto a ray ρ, the multiplicity of σ over ρ is the integer m ≥ 1
  with `f(v_σ) = m·v_ρ`.
- **The half-line.** The complex of `Spec R`, R a discrete valuation ring with the log structure of its
  closed point, is the half-line `(ℤ, ℝ≥0)` (Kato fan `Spec ℕ`: the pair is toroidal by ToroidalEmbeddings
  §2.3, examples (a) and (c), and its Kato fan is computed by §3.2). A
  morphism `ℓ : Σ → (ℤ, ℝ≥0)` is vertical exactly when it is a slicing function
  (ConeComplexesAndSubdivisions §1.3); its rays on which ℓ vanishes are horizontal.
- **Running witness.** For `X = Spec R[x, y]/(xy − π)` with boundary its special fibre, Σ_X is the
  quadrant with lattice ℤ², and Σ_f is `ℓ(a, b) = a + b`. Along `R → R′ = R[ϖ]/(ϖ² − π)` the lattice
  becomes `N^(2) = {(a, b) : a + b even}`, in which the quadrant has multiplicity 2: the base change
  is the A₁ singularity `xy = ϖ²`; the star subdivision at `(1, 1)` (a primitive vector of `N^(2)` with
  `ℓ = 2`) gives two cones generated by bases of `N^(2)` on which `ℓ = 2`, the blow-up of the singular
  point, which is semistable over R′. This witness is recomputed in 1.1, 3.2, 5.3 and 6.1.
- **Discrete valuation rings.** R is a discrete valuation ring with uniformizer π, fraction field K
  and residue field κ; an extension of discrete valuation rings is an injective local homomorphism
  R → R′, and its ramification index is `e(R′/R) = v_{R′}(π)` (SchemeAndStackFoundations §4.20,
  its ramification index of an injective local homomorphism, which needs no completeness). Witness: `ℤ_(3) → ℤ_(3)[√3]` has
  ramification index 2 (AbhyankarLemma §0.2, Checks). "Trait" is SchemeAndStackFoundations' word for
  a complete discrete valuation ring and is not used for others.
- **Semistable pairs.** The chart condition of T. Saito, Definition 1.6, is called here a *semistable
  pair* (étale or Zariski); "strictly semistable" always means SchemeAndStackFoundations'
  `Formal.DeJong.IsStrictlySemistable`. A *weakly semistable* morphism (4.1) is integral with
  geometrically reduced fibres over a regular base; *vertical* means `U_X = f⁻¹(U_B)`, which is the
  condition of Abramovich–Karu, Definition 0.1 (1).
- **Projectivity.** Projective morphisms are those of StableReduction Layer 2 (§2.5); over an affine
  base, Tau Ceti's `AlgebraicGeometry.Scheme.IsProjectiveOver`. A projective subdivision is projective
  over the complex it subdivides (ConeComplexesAndSubdivisions §4.2).
- **Names.** Library declarations and the declarations of supplier roadmaps are written in code font;
  the constructions and theorems of this roadmap are named in prose, except the three declarations of
  `Suggested.lean`, whose Lean names stand at their targets: `HasSemistableCoordinatesAt` (4.4),
  `semistableReduction_curve` (6.4) and `semistableReduction_relDim_le_three` (8.5).

## Layer 0: Integral and saturated homomorphisms from a free monoid

Throughout this layer, `θ : ℕ^r → P` is a homomorphism into a fine saturated monoid P, `t_i = θ(e_i)`,
`σ_P = Hom(P, ℝ≥0)` and the rays of σ_P have primitive generators v in `Hom(P^gp, ℤ)`; P is
recovered as `{p ∈ P^gp : v(p) ≥ 0 for every primitive ray generator v}` (ToroidalEmbeddings §0.1).
This is the stalkwise form of a toroidal morphism over a regular base, whose characteristic monoids
are free (ToroidalEmbeddings §6.1).

### 0.1 The cone criterion for integrality

Prove that the following are equivalent (the cone conditions (ii) and (iii) are those of Abramovich–Karu,
Lemma 4.1 and Remark 4.2, for equidimensionality of toroidal morphisms; the equivalence with integrality is the
roadmap's own route):

- (i) θ is integral (CrystallineCohomology CR.5:log-algebra.2, *Integral morphisms*);
- (ii) every primitive ray generator v of σ_P is positive on at most one `t_i`;
- (iii) the dual map `σ_P → ℝ^r_{≥0}` sends every face of σ_P onto a face of `ℝ^r_{≥0}`.

If moreover P is sharp and no `t_i` is 0, θ is then injective and `ℤ[ℕ^r] → ℤ[P]` is flat (CR.5:log-algebra.2).
*Needs:* CrystallineCohomology CR.5:log-algebra.1 (*Fine monoids*, *Saturated monoids*),
CR.5:log-algebra.2 (*Integral morphisms*); ToroidalEmbeddings §0.1.

Route. (ii) ⇔ (iii): a ray is a face, and a face of `ℝ^r_{≥0}` of dimension at most one is 0 or a
coordinate ray; conversely a face of σ_P is generated by its rays, whose images span a coordinate
subcone. (ii) ⇒ (i), by Kato's criterion as stated in CR.5:log-algebra.2: given
`θ(a₁) + b₁ = θ(a₂) + b₂`, cancel the common part of a₁ and a₂, so that their supports are disjoint,
and put `b = b₁ − θ(a₂) ∈ P^gp`. For a primitive ray generator v positive on no `t_i`, `v(b) = v(b₁) ≥ 0`;
if v is positive on `t_{i₀}` only and `i₀` lies in the support of a₂, then `v(θ(a₁)) = 0` and
`v(b) = v(b₂) ≥ 0`; otherwise `v(θ(a₂)) = 0` and `v(b) = v(b₁)`. So `b ∈ P`, and `b₁ = θ(a₂) + b`,
`b₂ = θ(a₁) + b` with `a₁ + a₂ = a₂ + a₁`. (i) ⇒ (ii): if a ray u has `α = u(t₁) > 0` and `β = u(t₂) > 0`,
choose `f ∈ P` with `u(f) = 0` and `u′(f)` large for the other rays (the face `P ∩ u^⊥` lies in no other
`P ∩ u′^⊥`), so that `b₂ = β t₁ − α t₂ + f ∈ P` and `θ(βe₁) + f = θ(αe₂) + b₂`; Kato's criterion would give
`f = θ(a₃) + b` with the second coordinate of a₃ at least α, hence `u(f) ≥ αβ > 0`.

**Checks.**

- `ℕ → ℕ²`, `1 ↦ (1, 1)` (the family `xy = t`) is integral; for r = 1 condition (ii) is empty, so
  every homomorphism from ℕ is integral, the stalkwise form of flatness over a discrete valuation ring.
- The blow-up chart `(x, y) ↦ (x, xv)`, `θ(e₁) = (1, 0)`, `θ(e₂) = (1, 1)`: the ray `(1, 0)^*` is positive on
  both, so θ is not integral; indeed `xv` is a zero divisor modulo x in `k[x, v]`, and the chart is not
  flat.
- `ℕ² → ℕ⁴`, `e₁ ↦ e₁ + e₂`, `e₂ ↦ e₃ + e₄` (`t₁ = x₁x₂`, `t₂ = x₃x₄`) is integral; the log diagonal
  `ℕ² → ℕ`, `(a, b) ↦ a + b`, sends the ray `ℝ≥0` onto the diagonal of `ℝ²_{≥0}`, not a face, and is not
  integral: the one ray of ℕ is positive on both `t_1` and `t_2`, so (ii) fails; equivalently, the map is local and
  not exact (CR.5:log-algebra.2, *Exact morphisms*, Checks), and an integral local map is exact (*Integral
  morphisms*).

### 0.2 The lattice criterion for reduced fibres

Assume P is toric (sharp) and θ is integral with no `t_i` equal to 0. Prove that the following are equivalent (Abramovich–Karu,
Lemma 5.2 and its proof, for toric morphisms over an algebraically closed field):

- (i) for one field K, equivalently for every field K, every fibre of `Spec K[P] → Spec K[ℕ^r]` over a
  `K̄`-point is reduced, so that all fibres are geometrically reduced;
- (ii) every primitive ray generator v satisfies `v(t_i) ∈ {0, 1}` for every i;
- (iii) for every face τ of σ_P the dual map sends the lattice `Hom(P^gp, ℤ) ∩ span τ` onto the lattice of
  the image face.

*Needs:* 0.1; ToroidalEmbeddings §0.1.

Route. (ii) ⇔ (iii): (iii) on a ray face says `v(t_i) = 1` where it is positive; (ii) gives primitive
generators mapping to coordinate vectors, which generate the lattice of every image face. For (i):
the torus `Spec K̄[P^gp]` maps onto `G_m^r` (θ is injective) and acts compatibly, so the fibres over the
`K̄`-points of one coordinate stratum are isomorphic and it suffices to take the point `1_J` with
`y_i = 0` for i ∈ J and `y_j = 1` otherwise. Inverting the `t_j`, j ∉ J, leaves the rays positive only on
the `t_i`, i ∈ J, or on none; by (ii) the quotient of the units by the subgroup generated by the `t_j` is
torsion free (a torsion class x with `nx = Σ c_j t_j` has `c_j = n·v(x)` for a ray v positive on `t_j` alone),
so the fibre is a Laurent polynomial ring over `K̄[P″]/(t_i : i ∈ J)` for a sharp saturated P″ with the same
rays. That monomial ideal is radical exactly when `v(t_i) = 1` for the rays positive on `t_i`: if
`v(t_i) ≥ 2`, take `J = {i}` (enough, since (i) concerns every fibre); an element p with `v(p) = 1` and
`u(p) ≥ 1` on the other rays positive on `t_i` has a power in `t_i + P″` but is not in it.

**Checks.**

- `t = x²y`, `θ(1) = (2, 1)`: the ray `(1, 0)^*` has value 2, and the fibre `x²y = 0` is not reduced along
  `x = 0` (ToroidalEmbeddings §7.3, Checks).
- `t₁ = x₁x₂`, `t₂ = x₃x₄`: all values are 0 or 1 and the fibre over the origin, the union of the four
  planes `x_i = x_j = 0` (i ∈ {1, 2}, j ∈ {3, 4}), is reduced.
- Sharpness of P is needed: for the fine saturated `P = ℕ ⊕ ℤ/p` and `θ(1) = (1, 0)` condition (ii) holds, but
  `K[P] = K[x] ⊗ K[u]/(u^p − 1)` is not reduced when K has characteristic p.

### 0.3 Saturation of pushouts

Assume θ satisfies 0.1 (ii) and 0.2 (ii). Prove that for every homomorphism `ψ : ℕ^r → Q′` into a fine
saturated monoid Q′, the pushout `P ⊕_{ℕ^r} Q′` is fine and saturated; so θ is saturated in the sense of
Illusie–Temkin, Exposé X, §3.6.1, and the fine and the fine saturated fibre products along θ agree
(Illusie–Temkin, Remark 3.6.2, after Tsuji). *Needs:* 0.1, 0.2; CrystallineCohomology
CR.5:log-algebra.2 (*Integral morphisms*, *Log fiber products*).

Route. The pushout M is integral because θ is (0.1). Let `z = [(x, y)] ∈ M^gp` with `nz ∈ M`, say
`nx = p + θ(a)` and `ny = q − ψ(a)` with `p ∈ P`, `q ∈ Q′`, `a ∈ ℤ^r`. For each i let `m_i` be the least value of
`v(x)` over the primitive ray generators v positive on `t_i` (where `v(t_i) = 1`), and `m_i = ⌈a_i/n⌉` if there are none (`t_i` is then a unit). Then `x − θ(m) ∈ P`, since
`v(x − θ(m)) = v(x) − m_i ≥ 0` for v positive on `t_i` and `v(x) = v(p)/n ≥ 0` for horizontal v; and
`n(y + ψ(m)) = q + ψ(nm − a)` with `nm_i − a_i = min v(p) ≥ 0`, so `y + ψ(m) ∈ Q′` by saturation of Q′; hence
`z = [(x − θ(m), y + ψ(m))] ∈ M`.

**Checks.**

- `t = x²` along `t = s²` (θ and ψ both `1 ↦ 2`): 0.2 (ii) fails, and the pushout `⟨x, s | 2x = 2s⟩`
  is not saturated: `x − s` lies in its group and twice it lies in the pushout, but it does not. The fine saturated product adjoins `x/s`
  with `(x/s)² = 1` and splits into two lines.
- `t = xy` along `t = s²`: the pushout `⟨x, y, s | x + y = 2s⟩` is saturated, and the fibre product
  `xy = s²` is already normal (the A₁ singularity), as 3.1 predicts.

### Examples

The families `x₁ ⋯ x_r = t` and `t_i = ∏_{j ∈ J_i} x_j` with disjoint `J_i`; Kummer maps `ℕ → ℕ`, `1 ↦ e`;
blow-up charts as non-examples.

### Dependencies

CrystallineCohomology CR.5:log-algebra.1–2; ToroidalEmbeddings §0.1.

## Layer 1: Weakly semistable maps of cone complexes

### 1.1 Weakly semistable and semistable morphisms of cone complexes

Define a morphism `f : Σ_X → Σ_B` of cone complexes (ConeComplexesAndSubdivisions §1.3) to be *weakly
semistable* when Σ_B is regular and every cell a of Σ_X is mapped by `f_a` onto the cell `f(a)`, with the
lattice of a mapped onto the lattice of `f(a)`; *semistable* when moreover Σ_X is regular; *vertical* when
the cells mapped to zero cells are exactly the zero cells (Abramovich–Karu, Definition 8.1, with
condition (1) as verticality; Karu, Definition 1.4, printed p. 113; Adiprasito–Liu–Temkin,
Definition 2.2, without verticality). *Needs:* ConeComplexesAndSubdivisions §§0.1, 0.2, 1.3, 2.4.

Prove, for f with Σ_B regular:

- Every cell of Σ_X maps onto a cell exactly when every ray of Σ_X maps onto a ray of Σ_B or to a zero
  cell (Abramovich–Karu, Remark 4.2).
- When this holds, the lattice condition holds on every cell exactly when every ray mapped onto a ray
  has multiplicity 1, that is, when primitive generators go to primitive generators: the lattice of a
  cell contains the subgroup generated by its primitive generators, which maps onto the lattice of the
  regular image cell.
- In terms of the dual monoids, f is weakly semistable at a cell exactly when the homomorphism of
  monoids dual to the cell map satisfies 0.1 (ii) and 0.2 (ii).
- A vertical morphism to the half-line is a slicing function ℓ, and it is semistable exactly when every
  cell of Σ_X is regular and ℓ is 1 on every primitive ray generator: for `(Σ, N^(c))` and `ℓ/c` this is the
  conclusion of ConeComplexesAndSubdivisions §11.2.

**Checks.**

- The running witness: the quadrant with `ℓ = a + b` is semistable. With the lattice `N^(2)` and target
  `(ℝ≥0, 2ℤ)` it is weakly semistable (the primitive generators `(2, 0)`, `(0, 2)` have `ℓ = 2`) but not
  semistable (multiplicity 2): weak semistability survives this base change, semistability does not.
- `ℓ = a + 2b` on the quadrant: the ray `e₂` has multiplicity 2, so it is not weakly semistable (the fibre
  `xy² = 0` is not reduced, 0.2).
- The blow-up of the origin of `A²` over `A²`: the cone `⟨e₁, e₁ + e₂⟩` maps onto itself, not a cell of the
  quadrant complex (ToroidalEmbeddings §7.2, Checks).
- Weakly semistable but not semistable (Abramovich–Karu §8.2): `σ = ℝ⁴_{≥0}` with the lattice
  `ℤ⁴ + ℤ·½(1, 1, 1, 1)` over the quadrant with ℤ², `(a, b, c, d) ↦ (a + b, c + d)`. Each `e_i` is primitive
  and maps to `(1, 0)` or `(0, 1)`, every face maps onto a face, the lattice maps onto `ℤ² + ℤ(1, 1) = ℤ²`,
  and σ has multiplicity 2.

### 1.2 Semistable subdivisions over the half-line

Let Σ be a finite cone complex and `ℓ : Σ → (ℤ, ℝ≥0)` a morphism. Prove that there is c ≥ 1 such that for
every m ≥ 1 some subdivision Σ′ of Σ, projective over Σ, makes `ℓ : (Σ′, N^(cm)) → (ℝ≥0, cmℤ)` semistable:
every cone of Σ′ is generated by a basis of its lattice in `N^(cm)` consisting of vectors on which ℓ takes
the value cm or 0 (T. Saito, Lemmas 2.3 (2) and 2.5 (2) with the proof of 2.3 (2); Kempf–Knudsen–
Mumford–Saint-Donat, Chapter III, Theorem 4.1, p. 161, as cited by T. Saito before Lemma 2.5 and by
Abramovich–Rojas in the proof of Theorem 0.6; Karu, the paragraph after Conjecture 1.5, printed p. 113,
attributes the case of a one-dimensional base to it).
*Needs:* ConeComplexesAndSubdivisions §§2.3, 2.4, 4.3, 8.2, 9.2, 9.3, 11.1, 11.2.

Route. First a regular subdivision projective over Σ (ConeComplexesAndSubdivisions §8.2). On the regular
complex, the vertical subcomplex `Σ^v` of the cells all of whose rays have ℓ > 0 carries ℓ as a slicing
function, and the projection `p : Σ → Σ^v` killing the horizontal rays of each (regular) cell is a morphism
with `ℓ = ℓ|Σ^v ∘ p`; this is the reduction of T. Saito's proof of Lemma 2.3 (2) to a generically trivial fan,
with multiplicities allowed. On `Σ^v`: with `c₀` the least common multiple of the values of ℓ on the primitive
ray generators, `(Σ^v, N^(c₀), ℓ/c₀)` takes the value 1 on every primitive generator
(ConeComplexesAndSubdivisions §9.2), and §11.1 gives `c₁` with a projective unimodular triangulation of
every dilation by `c₁m`; with `c = c₀c₁` and `(N^(c₀))^(c₁m) = N^(cm)` (§2.4) this gives the subdivision
of `Σ^v` for every m (the case m = 1 is §11.2). The subdivision and lattice alteration induced along p
(§§2.3, 2.4) have cones `C + σ_h` over the cones C of `Σ^v`, generated by the basis of C together with the
primitive horizontal generators; projectivity passes by §4.3.

**Checks.**

- The quadrant with `ℓ = a + 2b`: `c₀ = 2`, and `N^(2) = 2ℤ × ℤ` has the basis `(2, 0)`, `(0, 1)` on which `ℓ = 2`,
  so m = 1 needs no subdivision. For m = 2, `N^(4) = {(a, b) : 4 ∣ a + 2b}` has index 4 in ℤ², the primitive
  generators `(4, 0)`, `(0, 2)` span a sublattice of index 8, and the star subdivision at `(2, 1)` (where
  `ℓ = 4`) gives two cones of determinant 4, regular in `N^(4)`: the multiples need the subdivision of the
  dilation, which §11.2 alone does not provide.
- A horizontal ray: `A²` with boundary `xy = 0` over `A¹` by `t = x`, `ℓ(a, b) = a`, is already semistable
  with `e₂` horizontal (value 0); with `t = x²`, `ℓ(a, b) = 2a`, c = 2 and the lattice is ℤ² (already `N^(2)`,
  since ℓ takes even values): `e₁ ↦ 2`, the primitive generator of `2ℤ`, and `e₂ ↦ 0`. Geometrically (2
  invertible) the normalization of `x² = s²` is two planes with coordinates `(s, y)`.

### 1.3 Dilations of semistable complexes

Let Σ be a finite complex with every cell regular and ℓ a morphism to the half-line taking the value 0 or 1
on every primitive ray generator. Prove that for every m ≥ 1 some subdivision Σ′, projective over Σ,
makes `(Σ′, N^(m)) → (ℝ≥0, mℤ)` semistable (T. Saito, Lemma 2.3 (3), from Kempf–Knudsen–Mumford–
Saint-Donat, Chapter III, Example 2.3, as cited there). *Needs:* 1.2 (the projection to the vertical
part); ConeComplexesAndSubdivisions §§2.4, 9.1, 9.3, 10.1; gap `canonical-refinement-without-intersection`.

Route. On the vertical part, on each connected component (one with a single zero cell, as
ConeComplexesAndSubdivisions §9.1 requires; Σ_X has one zero cell for each connected component of X),
Σ^v is the cone of a unimodular lattice triangulation T of its slice at height 1
(ConeComplexesAndSubdivisions §9.1); order the vertices of T totally; the canonical refinement `T_m`
(ConeComplexesAndSubdivisions §10.1) is unimodular and projective over mT. Its construction and proof use
only the vertex order and restrict to faces, so they apply to triangulations without the intersection
property, which the complexes of semistable models can lack; that statement is the gap. Then induce
along the projection as in 1.2.

**Checks.**

- The running witness with m = 2: the canonical refinement of the dilated edge adds `(1, 1)`, and the cones
  `⟨(2, 0), (1, 1)⟩`, `⟨(1, 1), (0, 2)⟩` are generated by bases of `N^(2)` (in the basis `(1, 1)`, `(1, −1)` of
  `N^(2)`, `(2, 0) = (1, 1) + (1, −1)`, and the determinant is −1).
- The intersection property fails for the complex of a semistable model whose special fibre is two
  smooth rational curves meeting in two points (the Néron I₂ configuration): two quadrants glued along both
  rays (ConeComplexesAndSubdivisions §1.1, first Check); the canonical refinement of each dilated
  quadrant is compatible on both shared rays.

### Examples

Families `xy = π^n`; the quadrant with `ℓ = a + 2b`; cones of slices; complexes with horizontal rays from
horizontal boundary components.

### Dependencies

Layer 0; ConeComplexesAndSubdivisions §§0.1–2.4, 4.3, 8.2, 9.1–9.3, 10.1, 11.1, 11.2.

## Layer 2: Combinatorial weak semistable reduction

### 2.1 Making every cell map onto a cell

Let `f_1, …, f_k : Σ_i → Σ_B` be morphisms of finite cone complexes. Prove that there is a regular subdivision
Σ′_B of Σ_B, projective over Σ_B, such that for every i the induced subdivision Σ′_i of Σ_i, projective over
Σ_i, maps every one of its cells onto a cell of Σ′_B; verticality is preserved (Abramovich–Karu,
Proposition 4.4 and its proof; Karu §5, first paragraph). *Needs:* ConeComplexesAndSubdivisions §§2.1,
2.3, 4.1–4.4, 8.2.

Route. The images `f_a(σ_a)` are rational polyhedral cones in the cells of Σ_B. In each cell choose integral
linear forms whose zero sets contain the facets and cut out the linear spans of the images lying in it; the sum over the cells of extensions of
`Σ |ℓ|` (ConeComplexesAndSubdivisions §4.4, extension lemma) is convex, and on each cone of its subdivision
(§4.2) every `|ℓ|` is linear (a sum of convex functions linear on a cone has linear summands, §4.1), so each
image is a union of cones. A regular projective refinement exists (§8.2) and remains projective over Σ_B
(§4.3). For a cell C of the induced subdivision, `C = σ_a ∩ f_a⁻¹(D)` with D a cone of Σ′_B (§2.3), and
`f_a(C) = f_a(σ_a) ∩ D` is a union of faces of D (two cones of a fan meet in a common face) and convex,
hence one face. Zero cells and their preimages are unchanged.

**Checks.**

- `(x, y) ↦ (xy, y)` from `A²` to `A²` with coordinate boundaries: the quadrant maps onto
  `⟨(1, 0), (1, 1)⟩`, not a cell; the star subdivision of the base at `(1, 1)` makes the image a cell and leaves
  the source unchanged. Before it, the dual homomorphism `t₁ ↦ (1, 1)`, `t₂ ↦ (0, 1)` violates 0.1 (ii) and
  the fibre over the origin is the x-axis, of dimension 1.

### 2.2 The lattice step

Let `f : Σ_X → Σ_B` map every cell onto a cell, with Σ_B regular. For each ray ρ of Σ_B let `m_ρ` be the least
common multiple of the multiplicities over ρ of the rays of Σ_X mapped onto ρ (1 if there are none). Prove
that f is weakly semistable from Σ_X with the induced lattice alteration to Σ_B with the `(m_ρ)`-sublattice,
and vertical if f is (Abramovich–Karu, proof of Proposition 5.1). Hence *combinatorial weak semistable
reduction*: for every morphism f of finite cone complexes there are a regular subdivision of Σ_B projective
over Σ_B, the induced subdivision of Σ_X, and a lattice alteration of the base with its induced alteration,
after which f is weakly semistable (Abramovich–Karu, Proposition 4.4 and proof of Proposition 5.1;
Abramovich–Karu, Conjecture 8.4, with "weakly semistable" in place of "semistable", as recorded by Karu,
the paragraph after Conjecture 1.5, printed p. 113). *Needs:* 1.1, 2.1; ConeComplexesAndSubdivisions §2.4.

Route. The `(m_ρ)`-sublattice is regular; a ray σ over ρ of multiplicity m has primitive generator `(m_ρ/m)v_σ`
in the induced lattice, mapping to `m_ρ v_ρ`, the primitive generator of the altered base; conclude by 1.1.

**Checks.**

- `ℓ = a + 2b` on the quadrant: `m = 2`, the induced lattice is `2ℤ × ℤ`, and `(2, 0)`, `(0, 1)` both map to 2:
  weakly semistable, indeed semistable. Geometrically the normalization of `xy² = s²` is the plane with
  coordinates y and `w = s/y`, where `x = w²` and `s = wy`.

### 2.3 Semistable reduction of complexes in relative dimension at most three

The relative dimension of f is the maximum over the cells a of `dim σ_a − dim f_a(σ_a)`. Let f be vertical of
relative dimension at most 3. Prove that there is a finite sequence of operations, each of which replaces
(a) Σ_B by a regular subdivision projective over it and Σ_X by the induced subdivision, (b) a regular Σ_B by
an `(m_ρ)`-sublattice and Σ_X by the induced lattice alteration, or (c) Σ_X by a subdivision projective
over it all of whose cells map onto cells, after which f is semistable; and hence, collecting the
subdivisions before the lattice alterations (ConeComplexesAndSubdivisions §2.4, subdivisions across a
lattice alteration; §4.3), projective subdivisions of Σ_X and Σ_B followed by a lattice alteration making
f semistable (Karu, Theorem 1.6 and Conjecture 1.5, printed pp. 113–114, proof §§2–5). The lattice alteration
is the composite of those met: a subdivision of an altered complex has the same cones as a subdivision of the
original one, so the final complexes and map are unchanged, and only the regularity of the moved subdivisions
in the original lattices, which the collected form does not claim, may be lost.
*Needs:* 1.1, 1.2, 2.1, 2.2; ConeComplexesAndSubdivisions §§1.1, 2.1, 2.3, 2.4, 3.1, 3.3, 4.3, 5.1, 8.1.

Route (Karu §§2–5). By 2.1 and star subdivisions at the rays (ConeComplexesAndSubdivisions §8.1), f is a
simplicial map of a simplicial Σ_X to a regular Σ_B. Over each ray `u_i` of Σ_B the subcomplex `f⁻¹(⟨u_i⟩)`
with the coefficient of `u_i` as slicing function is made semistable by 1.2, and the product subdivisions
are projective (Karu, Lemma 2.1) and do not increase the multiplicity (Lemma 2.2). If some cell is not
regular, every singular simplex contains a nonzero point of its fundamental parallelepiped `W(σ)` mapping to a
barycentre of Σ_B: in relative dimension at most 3 this is Karu's case analysis (§5, with `Σ_j α_{ij} ∈ ℤ`),
the cases with some `J_i = 1` reducing to a face. The modified barycentric subdivision of Proposition 4.1
(Definitions 3.1–3.2, Proposition 3.4, Corollary 3.5) maps to the barycentric subdivision of Σ_B, which is
regular (ConeComplexesAndSubdivisions §5.1), and strictly lowers the multiplicity; induct. Every step is
cellwise (a cell is a face of another in at most one way, ConeComplexesAndSubdivisions §1.1), so the
argument applies to the complexes of ConeComplexesAndSubdivisions and needs no intersection property.

**Checks.**

- Relative dimension 2: the cone of Abramovich–Karu §8.2 (1.1, Checks) has `W(σ) ∖ 0 = {w}`,
  `w = ½(e₁ + e₂ + e₃ + e₄)`, mapping to `(1, 1)`, the barycentre. After the star subdivision of the base at
  `(1, 1)` and the induced subdivision, the star subdivision at w is not yet simplicial: the facet `c = 0` of
  `{a + b ≥ c + d}` has the four rays `e₁`, `e₂`, `e₁ + e₄`, `e₂ + e₄`, and its cone over w has five rays in
  dimension 4. Following it by a triangulation without new rays, cutting each such facet along a diagonal,
  gives a semistable map (Abramovich–Karu §8.2): for instance `⟨w, e₁, e₂, e₂ + e₄⟩` and
  `⟨w, e₁, e₁ + e₄, e₂ + e₄⟩` have determinant ½, the covolume of the lattice, and their primitive generators
  map to `(1, 0)` and `(1, 1)`; all twelve cones obtained in this way are of this kind.
- Relative dimension 4 (Karu, Example 5.1): `σ = ⟨v₁₁, …, v₁₄, v₂₁, v₂₂⟩` with lattice
  `ℤ⁶ + ℤ·½(v₁₁ + ⋯ + v₂₂)` over `⟨u₁, u₂⟩`, `v_{ij} ↦ u_i`: the only nonzero point of `W(σ)` maps to `2u₁ + u₂`, not a
  barycentre, so the route stops; the general statement is Abramovich–Karu, Conjecture 8.4, which is not a
  target.

### Examples

The two-parameter family `t₁ = x₁x₂`, `t₂ = x₃x₄`; cones of multiplicity 2 over the quadrant; images of
cones cut out by linear forms.

### Dependencies

Layer 1; ConeComplexesAndSubdivisions §§1.1, 2.1–2.4, 3.1, 3.3, 4.1–4.4, 5.1, 8.1, 8.2.

## Layer 3: Base change of toroidal morphisms

### 3.1 Fine saturated base change is normalized base change

Let `f : (X, U_X) → (B, U_B)` be a toroidal morphism and `g : (B′, U_{B′}) → (B, U_B)` a morphism of toroidal
schemes. Let `X′ = X ×^fs_B B′` be the fine saturated fibre product (CrystallineCohomology
CR.5:log-algebra.2, *Log fiber products*) and `U_{X′} = U_X ×_{U_B} U_{B′}`. Prove (T. Saito, Lemma 2.8 (1);
Illusie–Temkin, Theorem 3.7, the recollection after the statement):

- `(X′, U_{X′})` is a toroidal scheme and `f′ : X′ → B′` is a toroidal morphism; no characteristic
  hypothesis is needed and g need not be log smooth.
- The morphism `X′ → X ×_B B′` is finite and an isomorphism over `U_X ×_{U_B} U_{B′}`, and X′ is the
  normalization (Mathlib `AlgebraicGeometry.Scheme.Hom.normalization`) of the closure of
  `U_X ×_{U_B} U_{B′}` in `X ×_B B′`.
- The map of Kato fans `F(X′) → F(X) ×_{F(B)} F(B′)` is a local isomorphism, and `Σ_{X′}`, `Σ_{f′}` and the
  projection to Σ_X are computed cell by cell from the saturated pushouts of characteristic monoids.

*Needs:* CrystallineCohomology CR.5:log-algebra.1 (*Log charts*), .2 (*Log fiber products*), .3 (*Base
change of logarithmic morphisms*, *Kato chart criterion*), .4 (*Log smoothness over log regular schemes*);
AdicCoefficientsAndComparisonsPartII §4.1; ToroidalEmbeddings §§2.1–2.3, 3.2–3.5, 7.1; Mathlib
`AlgebraicGeometry.Scheme.Hom.normalization`.

Route. Log smoothness is stable under fine base change, and the saturation morphism is log étale (chart
`M → M^sat`, an isomorphism on groups), so f′ is log smooth (CR.5:log-algebra.3); B′ being log regular, so
is X′ (CR.5:log-algebra.4), hence X′ is normal with dense interior (AdicCoefficientsAndComparisonsPartII
§4.1). The interior is `U_X ×_{U_B} U_{B′}`: characteristic maps of morphisms are local, so a point with
trivial characteristic monoid lies over the interiors, where all log structures are trivial and the fibre
product is the ordinary one. *Zariski charts.* A Zariski log structure has a chart `M̄_y → M(W)` on a Zariski
neighbourhood (ToroidalEmbeddings §2.1); for f, with `Q = M̄_b` and a central chart `β : M̄_x → M(V)`, the
composite `Q → M(V)` differs from `β ∘ θ̄` by a homomorphism `u : Q^gp → O(V)^×`, and `Q → M̄_x ⊕ Q^gp`,
`q ↦ (θ̄ q, q)`, with `(p, q) ↦ β(p) u(q)`, is a chart of f on V. So the fine saturated product has the chart
`(P ⊕_Q Q′)^sat` on Zariski opens and its log structure is Zariski (ToroidalEmbeddings §2.1). The
underlying scheme is a monoid-algebra base change of `X ×_B B′`, finite because saturation is finite;
being normal, finite over the closure of the dense open interior and an isomorphism over it, X′ is the
normalization of that closure. The fan statement is T. Saito, Lemma 2.8 (1), with Kato fans and cone
complexes compared by ToroidalEmbeddings §3.4.

**Checks.**

- `t = x²` (2 invertible) along `t = s²`: X′ is the normalization of `x² = s²`, two lines; `Σ_{X′}` has two rays
  over the ray of Σ_X.
- `t = xy` along `t = s²`: the ordinary product `xy = s²` is normal and is X′; along `t = s^p` in characteristic
  p (an inseparable Kummer map, not log étale) X′ is the normal surface `xy = s^p`, still log smooth over B′.

### 3.2 Kummer base change and lattice alterations

In 3.1 assume that the characteristic maps of g are Kummer (CR.5:log-algebra.2, *Kummer morphisms*), so
that Σ_g maps every cell of `Σ_{B′}` isomorphically, as a cone, onto a cell b of Σ_B with a sublattice of finite
index, and that these sublattices are the lattices `N′_b` of one lattice alteration N′ of Σ_B
(ConeComplexesAndSubdivisions §2.4). Prove:

- `Σ_{X′} → Σ_X` maps every cell isomorphically, as a cone, onto a cell σ of Σ_X, identifying its lattice with
  the induced lattice `N_σ ∩ (Σ_f)⁻¹(N′)` (Abramovich–Karu, Lemma 5.3 and Proposition 5.9 (ii); Karu,
  Definition 1.4, operation 2; T. Saito §2.2, the identification of `Δ¹_{F_e}` with `Δ¹_F`).
- *Stalkwise form.* The lattice statement holds at the level of characteristic monoids for every fine
  saturated log scheme B′ with a morphism to B whose characteristic maps are Kummer, log regular or not: for
  x ∈ X and b′ ∈ B′ over the same point b of B, θ the characteristic map of f at x, the characteristic monoid
  of `X ×^fs_B B′` at a point over x and b′ (a geometric point, for an étale log structure) is `R/R^×` with
  `R = (M̄_x ⊕_{M̄_b} M̄_{b′})^sat`; its dual cone projects isomorphically onto the cone of x, with the lattice of
  the `u ∈ Hom(M̄_x^gp, ℤ)` for which `u ∘ θ^gp` lies in `Hom(M̄_{b′}^gp, ℤ)`.
- *Local count.* For x, b′ and b as above let T be the torsion subgroup of `(M̄_x^gp ⊕ M̄_{b′}^gp)/M̄_b^gp`, and
  let z be a point of `X ×_B B′` over x and b′ in the closure of `U_X ×_{U_B} U_{B′}`. The points of X′ over z
  are those of the spectrum of a κ(z)-algebra of dimension `|T|`, a twisted group algebra of T (for T cyclic
  of order n, `κ(z)[τ]/(τ^n − c)` with c a unit); so z has at least one and at most `|T|` preimages in X′,
  exactly `|T|` when κ(z) is separably closed and `|T|` is invertible in it (Abramovich–Karu, Lemma 5.3, for
  toric varieties over an algebraically closed field; own route). The fibre of X′ over z need not be
  reduced, and the count is of points over z, not of cells of `Σ_{X′}` (Checks).

*Needs:* 3.1; ConeComplexesAndSubdivisions §2.4; CrystallineCohomology CR.5:log-algebra.2 (*Kummer
morphisms*, *Log fiber products*).

Route. For `θ : Q → P` and a Kummer `Q → Q′` the dual cone of `R = (P ⊕_Q Q′)^sat` is
`{(u, w) : u ∘ θ = w|_Q}`, which projects bijectively onto σ_P because `Hom(Q′, ℝ≥0) → Hom(Q, ℝ≥0)` is
bijective; its lattice is `{u ∈ Hom(P^gp, ℤ) : u ∘ θ^gp ∈ Hom(Q′^gp, ℤ)}`. This is a computation with monoids
and uses no log regularity of B′; at a point over x and b′ exactly the torsion of R is invertible, so the
characteristic monoid there is `R/R^×`. For the count: P, Q and Q′ are sharp and the characteristic maps
local, so the integral pushout is sharp, `R^×` is the torsion T of `R^gp`, and every element of `R ∖ T` has a
multiple in the ideal generated by `P⁺` and `Q′⁺`, which vanishes at z. Up to nilpotents only the monomials
of T survive over z, and the chart sends each relation `nτ = 0` of T to a unit of κ(z) (the units by which the
charts of 3.1 differ), which gives the twisted group algebra. Points of `X ×_B B′` outside the closure of
`U_X ×_{U_B} U_{B′}` have no preimage (3.1).

**Checks.**

- The running witness: along `R → R[ϖ]/(ϖ² − π)` the lattice of the quadrant becomes `N^(2)` (one cell, as
  `(1, 1, −2)` is primitive) and X′ is the A₁ singularity `xy = ϖ²`.
- Kempf–Knudsen–Mumford–Saint-Donat, Chapter II, Lemmas 1–2, pp. 102–103, as printed by
  Casalaina-Martin, Examples 3.2–3.4 and Remark 3.5: for `X = V(t − x₁^{a₁} ⋯ x_r^{a_r})` over `k[t]`, k
  algebraically closed of characteristic 0, and d a multiple of `ℓ = lcm(a_i)`, the normalized base change
  `X_d` along `t ↦ t^d` has `gcd(a_i)` connected components, each through one of the `|T|` points over the
  origin (T has order `gcd(a, d) = gcd(a)`), reduced fibre over 0 (2.2), is toroidal, and
  `X_d = B_d ×_{B_ℓ} X_ℓ` (`X_ℓ → B_ℓ` is weakly semistable, so 0.3 makes the fine saturated product the
  ordinary one); `X_d` need not be regular (a = (1, 1), d = 2).
- The count needs a separably closed residue field: over ℚ, `t = x³` along `t = s³` gives the normalization of
  `s³ = x³`, `Spec ℚ[x] ⊔ Spec ℚ(ζ₃)[x]`, with two points over the origin (the algebra `ℚ[τ]/(τ³ − 1)`), while T
  has order 3. Roots of unity are not enough: over `k = ℚ(ζ₃)`, `t = 2x³` (a toroidal morphism, its chart
  differing from `1 ↦ 3` by the unit 2) along `t = s³` gives the normalization `Spec k(∛2)[x]` of `s³ = 2x³`,
  with one point over the origin (the field `k[τ]/(τ³ − 2)`), while T has order 3.
- The fibre is not a κ(z)-algebra of dimension `|T|`: for `t = x²y` along `t = s²`, T = 0 (the vector
  `(2, 1, −2)` is primitive), and X′ is the plane with coordinates x and `w = s/x`, `y = w²` (7.2, Checks), whose
  fibre over the origin is the single non-reduced point `κ[w]/(w²)`.
- The count is local: for a connected finite étale double cover `X = B′ → B` of a regular B, all log structures
  trivial, T = 0 and each point of `X ×_B B′ = X ⊔ X` has one preimage, while `Σ_{X′}` has two zero cells over
  the pair of zero cells.

### 3.3 Local Kummer covers of a regular toroidal scheme

Let (B, U_B) be a regular toroidal scheme (so `B ∖ U_B` is a strict normal crossings divisor,
ToroidalEmbeddings §6.1), V ⊆ B an affine open on which the boundary components meeting V are
`V(t_1), …, V(t_r)`, and `m_1, …, m_r ≥ 1`. Let `V′ = V[s_1, …, s_r]/(s_i^{m_i} − t_i)` with the log structure of the chart
`ℕ^r → O(V′)`, `e_i ↦ s_i`. Prove: V′ → V is finite, flat and Kummer, and at a point b′ of V′ over b ∈ V the
characteristic map is `ℕ^I → ℕ^I`, `e_i ↦ m_i e_i`, for I the set of i with `t_i(b) = 0`; so the characteristic
monoids of V′ are free, in every characteristic, although V′ need not be reduced or log regular (Checks). If every `m_i` is
invertible on V, then V′ is regular, `V(s_1 ⋯ s_r)` is a strict normal crossings divisor,
`(V′, V′ ∖ V(s_1 ⋯ s_r))` is a toroidal scheme, and each cell of V′ maps isomorphically, as a cone, onto a cell of
V carrying the `(m_i)`-sublattice; distinct cells of V′ may lie over the same cell of V (Checks)
(Illusie–Temkin, proof of Theorem 3.7, the Kummer morphisms `h_i`; Abramovich–Karu, Lemma 5.6, local equations
`z^{m_i} = x_i`). *Needs:* 3.2; ToroidalEmbeddings §§2.3, 6.1; SchemeAndStackFoundations §4.17.

Route. The characteristic map is read off the chart, `t_i = s_i^{m_i}`, the `s_i` invertible at b′ being those
with `t_i(b) ≠ 0`. At a boundary point the `t_i` vanishing there are part of a regular system of parameters, and
adjoining their roots keeps one; off the boundary `V′ → V` is étale when the `m_i` are invertible. The lattice
statement is 3.2 for the toric Kummer map `A^r → A^r`, `s ↦ s^m`.

**Checks.**

- Invertibility is needed for regularity: over a perfect field of characteristic p ≥ 3, on
  `V = Spec k[x, y][1/(1 + x)]` with boundary `V(x)` and local equation `t = x(1 + x)`, `V[s]/(s^p − t)` is singular
  at the interior point `x = −1/2`, `s = a` with `a^p = −1/4`, where the equation is `(s − a)^p − (x + 1/2)²`; with
  the local equation `t = x` instead, `V[s]/(s^p − x)` is regular. With the chart log structure the singular
  cover is not log regular, yet its characteristic monoids are free (0 or ℕ).
- V′ need not be reduced: over a field k of characteristic p, on `V = Spec k[x, y][1/y]` with the disjoint regular
  boundary components `V(x)` and `V(y^p + x)` and `m = (p, p)`, the relations `s_1^p = x` and `s_2^p = y^p + x` give
  `(s_2 − y − s_1)^p = 0`, while `s_2 − y − s_1 ≠ 0`, V′ being free over V on the monomials `s_1^a s_2^b`,
  `0 ≤ a, b < p`. The reduction of V′ is `V[s_1]/(s_1^p − x)`, with `s_2 = y + s_1`.
- The cell map need not be injective: on `V = Spec k[x, y][1/y]`, 2 invertible in k, with the disjoint boundary
  components `V(x)` and `V(y² + x)` and `m = (1, 2)`, the divisor `s_1 = 0` of V′ is `x = 0`, `s_2 = ±y`: two
  cells of V′ over the ray of `V(x)`.

### Examples

Root covers `t = s^e` of a discrete valuation ring; the family `xy = t` along root covers; Kummer covers of `A^r` with
coordinate boundary.

### Dependencies

Layers 0–2; CrystallineCohomology CR.5:log-algebra.1–4; AdicCoefficientsAndComparisonsPartII §4.1;
ToroidalEmbeddings §§2.1–2.3, 3.2–3.5, 6.1, 7.1; ConeComplexesAndSubdivisions §2.4;
SchemeAndStackFoundations §4.17.

## Layer 4: Weakly semistable morphisms

### 4.1 Weakly semistable morphisms of log regular pairs

Let `f : (X, Z) → (B, W)` be a log smooth morphism of log regular pairs (AdicCoefficientsAndComparisonsPartII
§4.1; CrystallineCohomology CR.5:log-algebra.3). Call f *integral with reduced fibres* when it is integral
(CR.5:log-algebra.2) and every geometric fibre of its underlying morphism is reduced; *weakly semistable*
when moreover B is regular; *semistable* when moreover X is regular; *vertical* when `Z = f⁻¹(W)`
(Abramovich–Karu, Definition 0.1; Illusie–Temkin, Remark 3.6.6, where horizontal boundary is allowed).
For toroidal schemes these are properties of toroidal morphisms. *Needs:* 0.1–0.3, 3.1;
CrystallineCohomology CR.5:log-algebra.2, .3 (*Kato chart criterion*, *Base change of logarithmic
morphisms*); AdicCoefficientsAndComparisonsPartII §§4.1, 4.5.

Prove:

- An integral log smooth morphism is flat (CR.5:log-algebra.3, the corollary of *Kato chart criterion*);
  over a regular irreducible base with X irreducible, a weakly semistable morphism is therefore
  equidimensional.
- *Base change.* Let more generally `f : X → B` be a log smooth morphism of fine saturated log schemes, B with
  free characteristic monoids and not necessarily log regular, whose characteristic maps `M̄_{f(x)} → M̄_x` all
  satisfy 0.1 (ii) and 0.2 (ii). Then f is integral with geometrically reduced fibres, and for every morphism
  of fine saturated log schemes `B′ → B` the fine saturated base change has underlying scheme `X ×_B B′` and is
  again integral with geometrically reduced fibres. For a log smooth morphism of log regular pairs over a
  regular B the condition on the characteristic maps holds exactly when f is integral with reduced fibres
  (0.1, 0.2, through the local form of the route); in particular a weakly semistable f stays weakly semistable
  after every base change to a regular log regular pair. Route: 0.1 makes the characteristic maps, hence f,
  integral, and 0.3 makes their pushouts saturated, so the fine and the fine saturated base changes agree, and
  an integral base change keeps the underlying scheme fibre product: the pushout of log structures defining the
  ordinary log fibre product is then already integral (integral chart maps preserve integrality of pushouts) and,
  by 0.3, saturated, so neither integralization nor saturation changes the scheme (CR.5:log-algebra.2, *Integral
  morphisms*, *Log fiber products*; .3, *Base change of logarithmic morphisms*); étale locally f is smooth over
  the base change of the toric morphism of a chart `ℕ^r → P` with `P^×` torsion free
  (AdicCoefficientsAndComparisonsPartII §4.5 with G = 1, stated for log smooth morphisms of fine log schemes),
  whose fibres are reduced exactly when 0.2 (ii) holds, a smooth morphism preserving reducedness of fibres and
  reflecting it onto its open image; and the fibres of the base change are base changes of fibres along field
  extensions.
- Restriction to an open subscheme of X, and composition with a strict étale morphism to X, preserve each
  property.

**Checks.**

- The running witness is semistable over R; along `R → R[ϖ]/(ϖ² − π)` it stays weakly semistable and the base
  change is the ordinary product `xy = ϖ²`, normal as the base change statement says.
- Kempf–Knudsen–Mumford–Saint-Donat, Chapter II, Lemma 2, as in 3.2, Checks: `X_ℓ → B_ℓ` weakly semistable
  gives `X_d = B_d ×_{B_ℓ} X_ℓ`.

### 4.2 The dictionary with cone complexes

Let `f : (X, U_X) → (B, U_B)` be a toroidal morphism with B regular. Prove (Abramovich–Karu, Lemma 4.1 for
equidimensionality, Lemma 5.2 for the reduced fibres of equidimensional morphisms and the proof of Proposition 4.4,
over an algebraically closed field of characteristic 0; the form with integrality is the roadmap's own route through
0.1, compared with equidimensionality in 4.3):

- `U_X = f⁻¹(U_B)` exactly when Σ_f is vertical;
- f is integral exactly when Σ_f maps every cell onto a cell;
- if f is integral, its geometric fibres are reduced exactly when Σ_f maps the lattice of every cell onto
  the lattice of its image;
- hence f is weakly semistable (resp. semistable, vertical) exactly when Σ_f is (1.1).

*Needs:* 0.1, 0.2, 1.1, 4.1; ToroidalEmbeddings §§3.3, 3.5, 6.1, 7.1; AdicCoefficientsAndComparisonsPartII
§4.5.

Route. The characteristic monoids of B are free (ToroidalEmbeddings §6.1) and Σ_f is dual to the
characteristic maps (§3.5), so the second and third statements are 0.1 and 0.2 stalkwise; for the fibres,
étale locally f is smooth over the base change of the toric morphism of a chart with `P^×` torsion free
(AdicCoefficientsAndComparisonsPartII §4.5 with G = 1; ToroidalEmbeddings §7.1), and a smooth morphism
onto its image reflects and preserves reducedness of fibres. The first statement is the computation of the
proof of Abramovich–Karu, Proposition 4.4, last paragraph: a point of X lies over U_B and outside U_X exactly
when its cone is nonzero and is mapped to 0 (a point over the boundary has a nonzero image cone, the
characteristic maps being local). Semistability adds regularity of X, which is regularity of
Σ_X (ToroidalEmbeddings §6.1).

**Checks.**

- `(x, y) ↦ xy` over `A¹`: semistable; `(x, y) ↦ x²y`: integral, not reduced along `x = 0`, and the ray `e₁` has
  multiplicity 2.
- `t₁ = x₁x₂`, `t₂ = x₃x₄`: semistable, its complex is the map `ℝ⁴_{≥0} → ℝ²_{≥0}` of 1.1's Checks with the
  lattice ℤ⁴.

### 4.3 Comparison with saturated, flat and equidimensional morphisms

Prove:

- A log smooth morphism of log regular pairs over a regular B is weakly semistable exactly when it is
  saturated in the sense of Illusie–Temkin, Exposé X, §3.6.1 (Remark 3.6.6; Proposition 3.6.4 (ii), after
  Tsuji). Route: 0.3 gives "weakly semistable ⇒ saturated"; the converse uses that saturated morphisms are
  integral, integrality being part of Tsuji's definition, with which that of §3.6.1 agrees for fine saturated
  log schemes (Illusie–Temkin, Remark 3.6.2 (i)), and Proposition 3.6.4 (ii). *Needs:* 0.3, 4.1; gap
  `saturated-log-morphisms`.
- For a surjective toroidal morphism f of irreducible toroidal schemes of finite type over a field of
  characteristic 0 with B regular: f is integral ⇔ flat ⇔ equidimensional (Illusie–Temkin,
  Propositions 3.6.4 (i) and 3.6.5; ToroidalEmbeddings §7.2 with 4.2), and its fibres are geometrically
  reduced ⇔ the condition of ToroidalEmbeddings §7.3 (lattice points of each cell onto those of its image,
  which for a regular image cell is the lattice condition of 1.1). So vertical weakly semistable morphisms of
  varieties over an algebraically closed field of characteristic 0 are those of Abramovich–Karu,
  Definition 0.1, read through ToroidalEmbeddings §§9.1–9.3. *Needs:* 4.1, 4.2; ToroidalEmbeddings §§7.2,
  7.3, 9.1–9.3.

**Checks.**

- Regularity of B cannot be dropped: the Kummer quotient `A² → A²/μ₂` of the A₁ pair (characteristic ≠ 2) is
  equidimensional but not flat (ToroidalEmbeddings §7.2, Checks); its base is not regular.

### 4.4 The coordinate form of a semistable morphism

Let `f : X → B` be a morphism of schemes and x a point of X with `b = f(x)`. Say that f has *semistable
coordinates* at x (`HasSemistableCoordinatesAt`) when `O_{B,b}` and `O_{X,x}` are regular local rings and
there are a regular system of parameters `t_1, …, t_m` of `O_{B,b}` (so `m = dim O_{B,b}`), elements
`x_1, …, x_l` of the maximal ideal of `O_{X,x}` whose classes in the cotangent space `𝔪_x/𝔪_x²` are linearly
independent over κ(x) (part of a regular system of parameters), and `0 = l_0 < l_1 < ⋯ < l_m ≤ l` with
`f^♯(t_i) = x_{l_{i−1}+1} ⋯ x_{l_i}` for every i. This is Karu's definition of a semistable morphism (Karu,
Conjecture 1.3, printed p. 112), which is stated there in formal coordinates at the closed points of
varieties over an algebraically closed field; in the local rings of X and B it is stronger, because it
separates the branches of the fibres Zariski locally (Checks). `Suggested.lean` writes the blocks of
consecutive indices as pairwise disjoint nonempty sets of indices, the same condition after renumbering
the `x_j`. *Needs:* Mathlib `IsRegularLocalRing`, `IsLocalRing.CotangentSpace`,
`AlgebraicGeometry.Scheme.Hom.stalkMap`.

- If B is integral and b is its generic point, then `m = 0` and the condition says only that `O_{X,x}` is
  regular.
- *Fibres over a curve.* Let X be regular and b a point of B whose local ring is a discrete valuation ring. Then f
  has semistable coordinates at every point over b exactly when the fibre `f⁻¹(b)` is a reduced divisor of
  `X ×_B Spec O_{B,b}` with strict normal crossings support (SchemeAndStackFoundations §4.17); for b closed the
  fibre is closed in X and this is a condition on X along it. Route: with t a uniformizer at b,
  `f^♯(t) = x_1 ⋯ x_l` with the `x_j` part of a regular system of parameters says that near x the fibre is
  the union of the regular, pairwise transverse divisors `V(x_j)`, each with multiplicity one; these are the
  components of the fibre through x, an open subset of an irreducible space being irreducible.
  Conversely, for a reduced fibre with strict normal crossings support, `f^♯(t) = u·x_1 ⋯ x_l` with u a unit
  and `x_j` the local equations of the components through x, and u is absorbed into `x_1`.

Let k be a field of characteristic 0 and f a vertical semistable toroidal morphism of toroidal schemes of
finite type over k. Prove that f has semistable coordinates at every point x, chosen so that `t_1, …, t_s`
cut out the boundary components through b, `x_1, …, x_{l_s}` cut out the boundary components through x,
and `l_i = l_{i−1} + 1` for `i > s`; conversely such coordinates at every point make f semistable (Karu,
Conjecture 1.3, printed p. 112, in formal coordinates at closed points over an algebraically closed field;
Abramovich–Karu §0.3; Adiprasito–Liu–Temkin §4.2.1; Abramovich, ICM 2018, §5.3, for the boundary coordinates
alone). With horizontal boundary allowed the boundary of X is cut out by the `x_j` with `j ≤ l_s` and further
coordinates not occurring in the products. *Needs:* 4.2; ToroidalEmbeddings §§6.1, 7.1.

Route. X and B are regular with boundary local equations part of regular systems of parameters
(ToroidalEmbeddings §6.1). The dual homomorphism `ℕ^s → ℕ^{l_s}` satisfies 0.1 (ii) and 0.2 (ii), so
`t_i ↦ Σ_{j ∈ J_i} e_j` with disjoint nonempty `J_i`, and `f^♯(t_i) = u_i ∏_{j ∈ J_i} x_j` with units `u_i`; absorb `u_i`
into one `x_j`. In characteristic 0 f maps the stratum of x smoothly onto an open subset of the stratum of b
(ToroidalEmbeddings §7.1), so the pulled-back parameters `t_{s+1}, …, t_m` of that stratum extend the `x_j` to
part of a regular system of parameters. For the converse the chart `ℕ^s → ℕ^{l_s}` and the coordinates make
f smooth over the toric model, hence log smooth.

**Checks.**

- `t₁ = x₁x₂`, `t₂ = x₃x₄` on `A⁴ → A²` is semistable, yet the fibre over the origin has embedding dimension 4
  and dimension 2, so it is not a normal crossings divisor in a smooth threefold: semistable fibres need not
  be normal crossings varieties (Abramovich–Karu §0.4; Casalaina-Martin, (9.1), printed p. 106).
- `(x, y) ↦ x²` from `A²` to `A¹` has no semistable coordinates at the origin: every uniformizer t at 0 has
  `f^♯(t) = u·x²` with u a unit, and in the factorial ring `k[x, y]_(x, y)` a factorization of `u·x²` into
  elements of the maximal ideal is either one element of `𝔪²`, whose class in the cotangent space is 0, or two
  associates of x, whose classes are dependent. The fibre `x² = 0` is not reduced.
- The blow-up chart `(x, v) ↦ (x, xv)` of `A²` over `A²` has none at the origin: the image of the maximal ideal
  lies in `(x)`, so every block contains an element `x·w`, which lies in `𝔪²` unless w is a unit, and two
  blocks would contain two associates of x; the chart is not flat (0.1, Checks).
- Local rings, not completions: `f = y² − x²(x + 1)` from `A²` to `A¹` over a field of characteristic 0 has
  formal coordinates `f = uv` at the origin (`u, v = y ∓ x·√(1 + x)` in `k[[x, y]]`, with independent classes
  `y ∓ x`), so it is semistable there in Karu's formal sense; but f is irreducible in `k[x, y]` and hence prime
  in `k[x, y]_(x, y)`, so a block would be a single associate of f, which lies in `𝔪²`, and f has no
  semistable coordinates at the origin. Its fibre over 0 is the irreducible nodal cubic, whose boundary log
  structure is not Zariski (ToroidalEmbeddings §2.2, Checks).

### Examples

Families `x₁ ⋯ x_r = t`; products of semistable families; the base change `xy = s²` as a weakly
semistable, non-semistable family.

### Dependencies

Layers 0, 1 and 3; CrystallineCohomology CR.5:log-algebra.2–3; AdicCoefficientsAndComparisonsPartII
§§4.1, 4.5; ToroidalEmbeddings §§3.3, 3.5, 6.1, 7.1–7.3, 9.1–9.3.

## Layer 5: Semistable models over a discrete valuation ring

### 5.1 Semistable pairs

Let X be locally of finite type over R and U ⊆ X open. Call (X, U) a *Zariski semistable pair* (resp. *étale
semistable pair*) over R when every point of X has a Zariski open (resp. étale) neighbourhood V with an étale
morphism `V → Spec R[T_0, …, T_n]/(T_0 ⋯ T_r − π)`, for some uniformizer π and some `0 ≤ r ≤ m ≤ n` depending
on V, under which `U ∩ V` is the preimage of the locus where `T_0 ⋯ T_m` is invertible; when `U = X_K`, X is a
Zariski (resp. étale) semistable model (T. Saito, Definition 1.6, "strictly semi-stable" and
"semi-stable"). *Needs:* Mathlib `AlgebraicGeometry.Etale`, `AlgebraicGeometry.Flat`,
`AlgebraicGeometry.Smooth`, `IsRegularLocalRing`; Tau Ceti `TauCeti.AlgebraicGeometry.IsRegular`,
`TauCeti.specialFiberι`, `TauCeti.genericFiber`; SchemeAndStackFoundations §§4.13, 4.17; Stacks Tag 00R4.

Prove:

- *Consequences* (T. Saito, after Definition 1.6, for `U ⊆ X_K`, the regularity of X and the boundary; the rest
  is read off the chart). X is regular and flat over R, `U ⊆ X_K`, `X_K` is smooth over K,
  the special fibre `X_s = V(π)` is reduced, and `X ∖ U` is a strict normal crossings divisor
  (SchemeAndStackFoundations §4.17) in the Zariski case and a normal crossings divisor in the étale case, whose
  horizontal part meets `X_K` in a relative (strict) normal crossings divisor over K.
- *Chart lemma.* Let X be regular, flat and locally of finite type over R, x a point of `X_s`, and
  `D_0, …, D_m` regular divisors through x with local equations `T_0, …, T_m` forming part of a regular system of
  parameters, such that `π = u·T_0 ⋯ T_r` with u a unit and the stratum `D_0 ∩ ⋯ ∩ D_m` is smooth over κ at x.
  Replacing T_0 by `uT_0` and adding functions `T_{m+1}, …, T_n` restricting to étale coordinates of the
  stratum at x, the morphism `V → Spec R[T_0, …, T_n]/(T_0 ⋯ T_r − π)` from a Zariski neighbourhood V is étale at x.
  Route: the target is regular at the image point (`π − T_0 ⋯ T_r` is not in the square of the maximal ideal),
  the map is unramified on cotangent spaces and the two local rings have equal dimension, so it is flat by
  Stacks, Tag 00R4, hence étale.
- *Characterization* (T. Saito, after Definition 1.6, whose list of conditions omits the reducedness of `X_s`;
  that condition is added here, Checks). If κ is perfect, (X, U) is an étale (resp. Zariski)
  semistable pair exactly when `U ⊆ X_K`, X is regular and flat over R, `X_K` is smooth, `X_s` is reduced, and
  `X ∖ U` is a normal crossings (resp. strict normal crossings) divisor whose horizontal part is a relative
  normal crossings divisor of `X_K` over K. Route (étale locally in the étale case, where the boundary becomes
  strict): at a point x of `X_s`, `X_s ⊆ X ∖ U` is a reduced divisor, so `π = u·T_0 ⋯ T_r` with `T_0, …, T_r` the
  local equations of its components through x; the intersection of all components of `X ∖ U` through x is cut out
  by part of a regular system of parameters, so it is regular, and it lies in `X_s`, hence is smooth over κ,
  regular schemes of finite type over a perfect field being smooth (SchemeAndStackFoundations §4.13,
  *regularLocus_eq_smoothLocus*); the chart lemma applies. At a point of `X_K` the chart is the one with
  `r = 0` (`T_0 = π`, target `R[T_1, …, T_n]`, containing `A^n_K` as an open subscheme): the local equations of
  the horizontal components through x and étale coordinates of their stratum, which is smooth over K, give a
  morphism to `A^n_K` from a neighbourhood inside `X_K`, étale at x by the argument of the chart lemma over K.

**Checks.**

- `Spec R[x, y]/(xy − π)` is a Zariski semistable model; `xy − π²` is not (at the origin the embedding dimension is
  3 and the dimension 2); `x² − π` is not, although `R[x]/(x² − π)` is regular with smooth generic fibre (K of
  characteristic ≠ 2): its special fibre is not reduced, so reducedness of `X_s` cannot be dropped from the
  characterization.
- The condition `U ⊆ X_K` cannot be dropped from the characterization: `X = U = Spec R`, and `X = A¹_R` with
  `U = X ∖ V(T)`, are regular and flat with smooth generic fibre and reduced special fibre, and `X ∖ U` is empty,
  resp. the horizontal section `V(T)`, a strict normal crossings divisor whose horizontal part is a relative
  normal crossings divisor of `X_K`; neither is a semistable pair, since a chart makes `π = T_0 ⋯ T_r` invertible
  on U while here U contains points of `X_s`.
- Perfectness is needed: for κ = 𝔽_p(t) inside R and `X = Spec R[x, y]/(y(x^p − t) − π)`, X is regular and flat,
  `X_K` is an open subscheme of `A¹_K`, `X_s` is reduced with strict normal crossings support, but its
  component `x^p = t` is not smooth over κ, so X is not an étale semistable model.
- The condition implies neither integrality nor separatedness: `Spec R[x, y]/(xy − π) ⊔ Spec R` and the affine
  line over R with doubled origin are Zariski semistable models.

### 5.2 Comparison with strict semistability

Let `f : X → Spec R` be separated, flat and of finite type. Prove that X is a Zariski semistable model exactly
when `Formal.DeJong.SemistableConditions K f` holds (SchemeAndStackFoundations §4.20), the irreducible components
of `X_s` forming the transverse `Formal.SNCData` in the forward direction; hence exactly when every connected
component of X, which is then integral, is `Formal.DeJong.IsStrictlySemistable` over R. For U ⊊ X_K and X
integral, (X, U) is a Zariski semistable pair exactly when `Formal.DeJong.IsStrictSemistablePair K f H` holds
with H the strict normal crossings data of the closures of the components of `X_K ∖ U`. No completeness of R is
assumed. The chart condition is T. Saito's Definition 1.6 ("strictly semi-stable"); the comparison with
SchemeAndStackFoundations' predicates is the roadmap's own route. *Needs:* 5.1; SchemeAndStackFoundations
§§4.17, 4.20 (`Formal.DeJong.IsSVariety`, `Formal.DeJong.SemistableConditions`, `Formal.DeJong.IsStrictlySemistable`,
`Formal.DeJong.IsStrictSemistablePair`, `Formal.SNCData`); Tau Ceti `TauCeti.specialFiberι`,
`TauCeti.genericFiber`.

Route. ⇒: by 5.1 X is regular and `X_s` reduced with strict normal crossings; in a Zariski chart distinct local
branches through x lie on distinct global components (a component through x is regular, hence locally
irreducible, and two branches meet in codimension 2), so `∏ I_{D_i} = πO_X` near x, the partial intersections are
étale over coordinate strata, hence smooth over κ of the expected codimension. ⇐: flatness makes `πO_X`
invertible, so each factor `I_{D_i}` is invertible; each `D_i` being regular, X is regular along `X_s`, the local
equations of the components through x are part of a regular system of parameters (transversality), and the
strata are smooth over κ by hypothesis: the chart lemma applies. A connected regular Noetherian scheme is
integral. For a trait the forward direction recovers SchemeAndStackFoundations' *.isRegular* and the converse
its *.smooth_over_model*; neither is used here.

**Checks.**

- `Spec ℤ_(p)[x, y]/(xy − p)` over the non-complete `ℤ_(p)` is a Zariski semistable model, so
  `Formal.DeJong.SemistableConditions` holds over a discrete valuation ring that is not a trait.
- On `Spec R[x, y, z]/(xy − π)` the horizontal divisor `V(z)` gives a semistable pair; `V(x − y)` does not (three
  branches through the origin of the special fibre), matching SchemeAndStackFoundations §4.20, Checks.

### 5.3 Log and fan form

Prove (T. Saito, Lemmas 1.7 and 2.7, Definition 2.2):

- A Zariski semistable pair (X, U) is a toroidal scheme, and `f : (X, U) → (Spec R, Spec K)` is a toroidal
  morphism.
- For a toroidal scheme (X, U) of finite type and log smooth over R, the following are equivalent: (X, U) is a
  Zariski semistable pair; f is semistable (4.1); Σ_f is semistable (1.1): Σ_X is regular and every primitive ray
  generator has value 0 or 1, the rays of value 0 being the horizontal boundary components; equivalently the Kato
  fan F(X) is regular and every rank-one stalk receives ℕ by an isomorphism or by 0 (T. Saito's "saturated over
  ℕ"). The pair is a model (U = X_K) exactly when Σ_f is vertical.

*Needs:* 4.2, 5.1; ToroidalEmbeddings §§2.3, 3.4, 6.1, 7.1; CrystallineCohomology CR.5:log-algebra.3
(*Kato chart criterion*); AdicCoefficientsAndComparisonsPartII §§4.5, 4.8.

Route. A chart `ℕ → ℕ^{m+1}`, `1 ↦ (1, …, 1, 0, …, 0)`, has free cokernel, so the model is log smooth by Kato's
criterion, with Zariski charts. Conversely, by 4.2 and ToroidalEmbeddings §6.1, X is regular with strict normal
crossings boundary and `π = u·T_0 ⋯ T_r` at x; the stratum of x is smooth over κ, being smooth over the closed
orbit `Spec κ[P^×]` of a chart with `P^×` torsion free (AdicCoefficientsAndComparisonsPartII §4.5 with G = 1),
so the chart lemma of 5.1 gives a Zariski chart. At a point of `X_K` the chart is the one with `r = 0` (`T_0 = π`,
target `R[T_1, …, T_n]`): `(X_K, U)` is log smooth over K with trivial log structure, so `X_K` is smooth over K
with relative strict normal crossings boundary (AdicCoefficientsAndComparisonsPartII §4.8 (i)), and the
local equations of the boundary components through the point with étale coordinates of their stratum give a
Zariski chart to `A^n_K`, as in the characterization of 5.1. AdicCoefficientsAndComparisonsPartII §4.8 (ii) is the
étale local form of every log smooth regular pair over a regular one-dimensional base and is compared, not used.

**Checks.**

- The running witness: the quadrant, `ℓ = a + b`. For `xy = π²` the characteristic monoid at the closed point is
  the A₁ monoid (ToroidalEmbeddings §2.3, Checks), a cone of multiplicity 2; for `x² = π` the ray has value 2.

### 5.4 Strict normal crossings degenerations in residue characteristic zero are log smooth

Let κ have characteristic 0, X be regular, flat and locally of finite type over R, and D ⊆ X a strict normal
crossings support (AdicCoefficientsAndComparisonsPartII §0.8) containing `X_s`. Prove that `(X, X ∖ D)` is a
toroidal scheme and that `(X, X ∖ D) → (Spec R, Spec K)` is log smooth (own route through Kato's chart
criterion; the converse, the étale local form of a log smooth regular pair over a regular one-dimensional
base, is AdicCoefficientsAndComparisonsPartII §4.8 (ii), after Illusie–Temkin, Exposé X, Theorem 2.4 (ii) and
§2.6, Step 3). *Needs:* 5.1; ToroidalEmbeddings
§2.3; AdicCoefficientsAndComparisonsPartII §§0.8, 4.1; CrystallineCohomology CR.5:log-algebra.3 (*Kato
chart criterion*); SchemeAndStackFoundations §4.13.

Route. At x ∈ X_s with components `D_1, …, D_s` of D through x and local equations `x_i`, `π = u·∏ x_i^{a_i}` with
`a_i > 0` exactly for the vertical components. With `d = gcd(a_i)`, a d-th root of u exists étale locally (d is
invertible), and integers `c_i` with `Σ c_i a_i = d` replace `x_i` by `x_i w^{c_i}`, so that `π = ∏ x_i^{a_i}`. The
strata are regular of finite type over a field of characteristic 0, hence smooth (SchemeAndStackFoundations
§4.13), and the argument of the chart lemma makes X étale over `R[x_1, …, x_s, y]/(π − ∏ x_i^{a_i})`; the chart
`ℕ → ℕ^s`, `1 ↦ (a_i)`, has cokernel with torsion `ℤ/d`, invertible, so Kato's criterion applies. Off `X_s` the pair is
smooth with strict normal crossings over K. AdicCoefficientsAndComparisonsPartII §4.8 (ii) is the converse.

**Checks.**

- `x²y = π`: chart `1 ↦ (2, 1)`, cokernel `ℤ² / ℤ(2, 1) ≅ ℤ`, log smooth in every residue characteristic.
- Residue characteristic 0 is needed: `ℤ_p[x]/(x^p − p)` is regular with special fibre supported on a point, but the
  chart `1 ↦ p` has cokernel `ℤ/p`, not invertible at the closed point, and the pair is not log smooth.

### Examples

`xy = π`, `xyz = π`, `x²y = π`; models with horizontal divisors; the Néron I₂ configuration.

### Dependencies

Layers 1, 3 and 4; SchemeAndStackFoundations §§4.13, 4.17, 4.20; AdicCoefficientsAndComparisonsPartII
§§0.8, 4.1, 4.5, 4.8; ToroidalEmbeddings §§2.3, 3.4, 6.1, 7.1; CrystallineCohomology CR.5:log-algebra.3.

## Layer 6: Semistable reduction over a base of dimension one

### 6.1 Log smooth families over a discrete valuation ring

Let (X, U) be a toroidal scheme of finite type over R and `f : (X, U) → (Spec R, Spec K)` a toroidal morphism. Prove
(T. Saito, Theorems 1.8 and 2.9; the case U = X_K is attributed there to Yoshioka):

- There is e ≥ 1 such that for every extension of discrete valuation rings R → R′ with `e ∣ e(R′/R)`, with
  `K′ = Frac R′`, the fine saturated base change `X_{R′} = X ×^fs_R R′` has a toroidal blow-up `W → X_{R′}`
  (projective, log étale, an isomorphism over `U ×_K K′`) such that `(W, U_W)` is a Zariski semistable pair over
  R′.
- If (X, U) is a Zariski semistable pair over R, the same holds for every extension R → R′.
- For a log regular pair (X, Z) log smooth over R, with étale log structure, the same conclusions hold with
  W → X ×^fs_R R′ projective and log étale, isomorphic over the interior (T. Saito, Theorem 1.8).

No hypothesis on the residue characteristic, on separability or on finiteness of R′ over R is made; T. Saito
states the theorem for finite separable extensions of K, a special case. *Needs:* 1.2, 1.3, 3.1, 3.2, 5.3;
ToroidalEmbeddings §§3.4, 4.1, 5.2, 5.4, 8.3; ConeComplexesAndSubdivisions §§2.3, 4.3.

Route. Σ_f is a morphism `Σ_X → (ℤ, ℝ≥0)`; 1.2 gives c and, for every m, a subdivision Σ′ projective over Σ_X that
is semistable for `N^(cm)`; put e = c. For `e(R′/R) = cm` the complex of `X_{R′}` is Σ_X with the lattices `N^(cm)`,
cell by cell (3.2), with Σ_f divided by cm; the induced subdivision along `Σ_{X_{R′}} → Σ_X` is projective
(ConeComplexesAndSubdivisions §§2.3, 4.3) and its modification is a toroidal blow-up (ToroidalEmbeddings
§§4.1, 5.4) whose complex is semistable, so 5.3 applies. For a semistable pair use 1.3 instead of 1.2. For an
étale log structure first take the projective saturated log blow-up of ToroidalEmbeddings §8.3, a regular
toroidal scheme log étale over X; the fine saturated base change of that blow-up is finite over its ordinary base change, which is projective over `X ×^fs_R R′`.

**Checks.**

- The running witness: e = 1 and, for `e(R′/R) = 2`, W is the blow-up of the singular point of `xy = ϖ²`.
- `x²y = π`: `ℓ = 2a + b`, `c₀ = 2`, the quadrant is regular in `ℤ × 2ℤ` with both primitive generators at height 2;
  for `e(R′/R) = 2` the normalized base change is the plane with `x w = ϖ` (`w = ϖ/x`, `y = w²`), already
  semistable.
- `e(R′/R) = 1`, for instance the completion: the base change is the ordinary one and W can be taken to be
  `X ×_R R′` when X is semistable, a uniformizer π of R being one of R′.

### 6.2 Residue characteristic zero

Let κ have characteristic 0, and X be integral, separated, flat and of finite type over R with `X_K` smooth over K.
Prove that there is e ≥ 1 such that for every extension of discrete valuation rings R → R′ with `e ∣ e(R′/R)`, for
instance `R′ = R[s]/(s^{e′} − π)` with `e ∣ e′` (AbhyankarLemma §0.2), there is a projective morphism
`X′ → X ×_R R′`, an isomorphism over `X_{K′}`, with X′ a Zariski semistable model over R′; equivalently (5.2) every
connected component of X′ is strictly semistable over R′ (Kempf–Knudsen–Mumford–Saint-Donat, Chapter IV §3,
as used by Kollár–Nicaise–Xu, paragraph 16, over an excellent one-dimensional regular local ring over a field of
characteristic 0, where a further base change may be needed). *Needs:* 5.2, 5.4, 6.1; ResolutionOfSingularitiesCharacteristicZero
§7.7; SchemeAndStackFoundations §0.21; AbhyankarLemma §0.2.

Route. R contains ℚ, so it is excellent (SchemeAndStackFoundations §0.21, *excellent_examples*) and X is a
quasi-excellent ℚ-scheme. Total-transform monomialization (ResolutionOfSingularitiesCharacteristicZero §7.7)
gives a projective modification `X̃ → X` with X̃ regular, the preimage of `X_s` a strict normal crossings support,
an isomorphism over the regular open `X_K`. By 5.4, `(X̃, X̃_K)` is a toroidal scheme log smooth over R; 6.1 gives e
and W over each R′, and `W → X̃ ×^fs_R R′ → X̃ ×_R R′ → X ×_R R′` is projective and an isomorphism over `X_{K′}`.

**Checks.**

- `X = Spec R[y]/(y² − π)` (integral, X_K smooth): e = 2, and over `R′ = R[s]/(s² − π)` the base change
  `y² = s²` has two components; X′ is two copies of `Spec R′`, a Zariski semistable model that is not integral, which
  is why the conclusion is stated with the chart condition and not with `Formal.DeJong.IsSVariety`.

### 6.3 Global form over a regular one-dimensional base

Let `B = Spec A` with A a Dedekind domain containing ℚ, or more generally a regular one-dimensional Noetherian
scheme over ℚ, T a finite set of closed points of B contained in an affine open subscheme, and `π : X → B`
separated, flat and of finite type with X integral and π smooth over `B ∖ T`. Prove that there are a finite flat
`f : B′ → B` with B′ regular of dimension one and `f⁻¹(o)` a single point for every o ∈ T, and a projective
`p : X′ → X ×_B B′`, an isomorphism over `f⁻¹(B ∖ T)`, with X′ regular and `X′ ×_{B′} Spec O_{B′,o′}` a Zariski
semistable model for every `o′ ∈ f⁻¹(T)`, so that every fibre over `f⁻¹(T)` is reduced with strict normal
crossings support (Casalaina-Martin, Theorem 3.1, printed p. 78, and the sketch of its proof, pp. 78–80, for a
curve over an algebraically closed field of characteristic 0; the global form over a regular one-dimensional
ℚ-scheme is the roadmap's own route). *Needs:* 5.4, 6.1; ResolutionOfSingularitiesCharacteristicZero §7.7;
SchemeAndStackFoundations §0.21; AbhyankarLemma §0.2; ConeComplexesAndSubdivisions §§4.1–4.2; Mathlib
`IsDedekindDomain.exists_forall_sub_mem_ideal`, `IsIntegralClosure.isDedekindDomain`, `IsIntegralClosure.finite`.

Route. Resolve `(X, π⁻¹(T))` as in 6.2 (B is excellent, SchemeAndStackFoundations §0.21); X̃ is toroidal and
log smooth over (B, B ∖ T) by 5.4, locally over each o ∈ T. The complex of B is a set of rays, one for each o ∈ T,
sharing zero cells, and the subcomplexes of `Σ_{X̃}` over distinct rays meet only in zero cells, so the subdivisions
of 6.1 at the points of T are made independently and together form one subdivision, projective with the family of
their convex functions (a conewise linear function is a family indexed by the cells, every nonzero cell lies over one
ray, and on a zero cell every function is 0; ConeComplexesAndSubdivisions §§4.1–4.2); let e′ be a
common multiple of the integers e of 6.1 at the points of T. By the Chinese remainder theorem on an affine open
containing T (`IsDedekindDomain.exists_forall_sub_mem_ideal`) choose g in the function field of the component
of B containing `π(X)` with `v_o(g) = 1` for every o ∈ T; let B′ be the normalization of that component in the field
obtained by adjoining an e′-th root of g (`IsIntegralClosure.isDedekindDomain`, `IsIntegralClosure.finite`),
and the identity on the other components. At o the local ring of B′ is `O_o[s]/(s^{e′} − g)`, a discrete
valuation ring of ramification e′ (AbhyankarLemma §0.2). Then X′ is the toroidal blow-up of
`X̃ ×^fs_B (B′, B′ ∖ f⁻¹(T))` of 6.1, glued with `X ×_B B′` away from `f⁻¹(T)`, where it is smooth.

**Checks.**

- B′ is ramified also at the zeros and poles of g outside T; there the base change is the ordinary one of a
  smooth family, so nothing is required.

### 6.4 The theorem of Kempf, Knudsen, Mumford and Saint-Donat

Let k be an algebraically closed field of characteristic 0, B a nonsingular curve over k (an integral regular
k-scheme, separated and of finite type, of dimension one; equivalently an open subscheme of a nonsingular
projective curve), o ∈ B a closed point and `π : X → B` a surjective, separated morphism of finite type from an
integral scheme X (so that X is a variety), smooth over `B ∖ {o}`. Prove that there are a finite surjective
`f : B′ → B` with B′ integral and regular (a nonsingular curve) and `f⁻¹(o) = {o′}`, and an ideal sheaf I on
`X ×_B B′` supported in the fibre over o′, such that the blow-up `p : X′ → X ×_B B′` along I, which is projective
and an isomorphism over `B′ ∖ {o′}`, has X′ integral and regular (a nonsingular variety) and `π′⁻¹(o′)` reduced
with strict normal crossings support for `π′ : X′ → B′`; equivalently (4.4, fibres over a curve), π′ has
semistable coordinates at every point over o′ (`semistableReduction_curve`). Hence
`X′ ×_{B′} Spec O_{B′,o′}` is `Formal.DeJong.IsStrictlySemistable` over `O_{B′,o′}` (5.2)
(Kempf–Knudsen–Mumford–Saint-Donat, the theorem on p. 53, as printed by Casalaina-Martin, Theorem 3.1, printed
p. 78, and Karu, Theorem 1.1, printed p. 111). *Needs:* 3.1, 4.4, 5.1, 5.2, 5.4, 6.1, 6.3; ResolutionOfSingularitiesCharacteristicZero
§§5.1, 5.5, 5.6; LocalUniformization §3.2; ToroidalEmbeddings §§5.3, 5.4; Mathlib
`AlgebraicGeometry.Scheme.IdealSheafData`; Tau Ceti `AlgebraicGeometry.Scheme.IdealSheafData.blowup`,
`AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`,
`AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`.

Route. *Choice of B′.* Let L be the algebraic closure of k(B) in k(X), finite and separable; the generic fibre is
smooth, hence geometrically integral over L. Choose g with simple zeros at o and at a closed point o₁ over which
L is unramified, and B′ the normalization of B in `k(B)(g^{1/e′})` as in 6.3. At a place of L over o₁, g has
valuation 1, so g is no d-th power in L for d > 1 and, k containing the roots of unity, `L ⊗_{k(B)} k(B′)` is a field;
hence `X ×_B B′` is integral. Without this choice the conclusion "X′ is a variety" fails: for `X = Spec k[t, y]/(y² − t)`
over `k[t]` the cover `s^{e′} = t` splits `X ×_B B′` for e′ even and leaves a non-reduced fibre for e′ odd, while
`s² = t(t − 1)` works. *The blow-up form.* Resolution of singularities is a composite of blow-ups centred over
the singular locus, inside `π⁻¹(o)` (ResolutionOfSingularitiesCharacteristicZero §5.5, the singularity-removal
centres of §5.6 lying in the singular locus), and principalization of the ideal of the reduced fibre one of
blow-ups centred over that fibre (§5.1), so `X̃ → X` is the blow-up of an ideal sheaf with zero locus in `π⁻¹(o)`
(LocalUniformization §3.2); its base change along the flat B′ → B is the blow-up of the pulled-back ideal sheaf
(`AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat`), and `Y = X̃ ×_B B′` is integral, a blow-up
of the integral `X ×_B B′` along a nonzero ideal sheaf (LocalUniformization §3.2). Let `I_{o′}` be the pull-back to
Y of the ideal sheaf of o′. The normalization `ν : Ỹ → Y` is finite and an isomorphism away from the fibre over
o′, so the conductor contains a power of `I_{o′}`, and for N large ν is the blow-up of the coherent ideal sheaf
`I_{o′}^N·ν_*O_Ỹ ⊆ O_Y`: where `I_{o′}` is generated by a uniformizer s at o′, the n-th power of this ideal is
`s^{nN}·ν_*O_Ỹ`, its Rees algebra is the polynomial algebra `ν_*O_Ỹ[s^N T]`, and its Proj is Ỹ. The toroidal
blow-up of 6.1 is locally the blow-up of `(nJ)^sat·O` for n large, and after twisting the fractional ideal by a
power of `I_{o′}` (ToroidalEmbeddings §§5.3, 5.4) the blow-up of a coherent ideal sheaf trivial away from the fibre.
Composites of blow-ups of integral schemes along nonzero ideal sheaves are blow-ups along an ideal sheaf whose
zero locus is the union of the images of the centres, here inside the fibre over o′ (LocalUniformization §3.2),
and a blow-up is an isomorphism away from its centre
(`AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support`). X′ is regular with
reduced fibre over o′ of strict normal crossings support by 6.1 and 5.1, and integral because it is a modification
of the integral `X ×_B B′`. Strict semistability over the local ring is 5.2.

**Checks.**

- Karu prints the theorem with π flat and p proper birational; flatness is automatic for a dominant morphism
  from a variety to a regular curve.
- π the identity of B: B′ = B, I the unit ideal and X′ = B serve, and at o a uniformizer t is its own block,
  `π′^♯(t) = t`, so the semistable coordinates hold with `l = 1`.
- The cover is needed: for `X = Spec k[t, x, y]/(t − x²y)` over `k[t]` (the plane, with `t = x²y`), regular and smooth
  away from `t = 0`, the line `x = 0` lies in the fibre over 0 with multiplicity 2, the value at t of the
  valuation of that line, and its strict transform keeps this multiplicity under every blow-up supported over
  0, so no blow-up of X itself has a reduced fibre (4.4, fibres over a curve); along `s² = t` the normalization
  of `x²y = s²` is the plane with coordinates x and `w = s/x` (`y = w²`, `s = xw`), already semistable (6.1, Checks).
- A reduced singular fibre can need no cover: for `X = Spec k[t, x, y]/(xy − t²)` the blow-up of the A₁ point has
  the chart `y = x·t₁²`, `t = x·t₁`, and its fibre over 0 is reduced with strict normal crossings support (the star
  subdivision at `(1, 1)` of the quadrant in the lattice `N^(2)` with `ℓ = (a + b)/2`, the running witness). This is
  not general: a cell at height 1 whose only lattice points are its vertices and which is not unimodular, as for
  Reeve's tetrahedra in relative dimension 3, needs the dilation of 1.2 and hence a cover.

### Examples

Degenerations of curves to nodal curves (the case of surfaces); the family `y² = x³ + t` over `k[t]`; the
example `y² = t` showing the choice of the cover.

### Dependencies

Layers 1 and 3–5; ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.5, 5.6, 7.7; SchemeAndStackFoundations §0.21;
AbhyankarLemma §0.2; LocalUniformization §3.2; ToroidalEmbeddings §§3.4, 4.1, 5.2–5.4, 8.3;
ConeComplexesAndSubdivisions §§2.3, 4.1–4.3.

## Layer 7: Global covers realizing lattice alterations

Throughout this layer k is a field of characteristic 0; in 7.1 and 7.2, B is a connected regular projective
k-scheme.

### 7.1 Kawamata covers

Let `D = D_1 + ⋯ + D_n` be a strict normal crossings divisor on B and `m_1, …, m_n` positive integers. Prove that there
is a finite flat surjective `p : B′ → B` with B′ regular, projective and connected, hence integral (a connected
component of a cover with the other properties again has them, p being open and closed), `p⁻¹(D)` a strict normal
crossings support, `p^* D_i = m_i·D′_i` with `D′_i` reduced, and `p : (B′, B′ ∖ p⁻¹(D)) → (B, B ∖ D)` a morphism of toroidal schemes with
Kummer characteristic maps whose map of complexes is a cellwise isomorphism onto the `(m_i)`-sublattice
(Kawamata, Theorem 17, printed p. 262, over ℂ, where `m_i` is only said to divide the multiplicities of the components
of `p^* D_i`; the equality and the toroidal statements are Abramovich–Karu, Lemma 5.6 and Proposition 5.9 (ii), over an
algebraically closed field of characteristic 0). *Needs:* 3.2; SchemeAndStackFoundations §§4.13, 4.17;
ToroidalEmbeddings §§2.3, 3.4; StableReduction §2.5.

Route (Abramovich–Karu, Lemma 5.6). For an ample M with every `m_i M − D_i` very ample, choose general members
`H_{ij}` of `|m_i M − D_i|`, `j = 1, …, dim B`, transverse to all strata of D and of the previously chosen divisors
(SchemeAndStackFoundations §4.13, *bertini_smoothness*, applied to each stratum closure; k is infinite), so that
`D + Σ H_{ij}` is strict normal crossings and the `H_{ij}` for fixed i have no common point on D_i. Let `B_{ij}` be the
normalization of B in `k(B)(φ_{ij}^{1/m_i})`, `div φ_{ij} = D_i + H_{ij} − m_i M`, and B′ the normalization of their fibre
product. Étale locally, with roots of units adjoined, B′ is given by `z_{i1}^{m_i} = x_i` and `(z_{ij}/z_{i1})^{m_i} = y_{ij}`, so
it is regular and `p` is `x_l = z_l^{a_l}`; the divisors `p⁻¹(H_{ij})` lie in the interior, where p need not be étale, and
are not part of the boundary.

**Checks.**

- B = P¹ with D a point and m = 2: B′ is a double cover of P¹ ramified at the point of D and at the points of the
  `H_{1j}`, regular, and `p^*D = 2D′`. It is connected: `φ_{11}` has a simple zero along `H_{11}`, so it is no square
  in `k(B)`. With M a point, `H_{11}` is one point, and B′, of genus 0 by Riemann–Hurwitz with the rational point
  over D, is `P¹`.

### 7.2 Toroidal base change along a Kawamata cover

Let `f : (X, U_X) → (B, U_B)` be a toroidal morphism, B as above with `B ∖ U_B` strict normal crossings, such that Σ_f
maps every cell onto a cell. Let `m_ρ` be as in 2.2 and B′ the Kawamata cover of 7.1 with these integers. Prove that
`X′ = X ×^fs_B B′`, which is the normalization of `X ×_B B′` (f being flat, 4.1, 3.1), is a toroidal scheme with
`f′ : X′ → B′` weakly semistable, vertical if f is (Abramovich–Karu, Propositions 5.1 and 5.9). *Needs:* 2.2, 3.1,
3.2, 4.1, 4.2, 7.1.

Route. 3.2 identifies `Σ_{X′}` cellwise with the induced lattice alteration; conclude by 2.2 and 4.2. Unlike the
source, no auxiliary divisors enter the toroidal structures (Abramovich–Karu, Lemmas 5.7
and 5.8): the fine saturated base change along the Kummer morphism p is already log smooth.

**Checks.**

- Over a point of D with `f^*D = 2E + F` locally (`t = x²y`), m = 2 and the base change is locally the
  normalization of `x²y = s²`, the smooth `xw = s`.

### 7.3 Cartier covers of simplicial bases

Let (B, U_B) be a toroidal scheme with B projective over k and Σ_B simplicial. Prove that there is a finite surjective
`p : B′ → B` with B′ regular, projective and toroidal for `p⁻¹(U_B)`, p a morphism of toroidal schemes with Kummer
characteristic maps, whose map of complexes is a cellwise isomorphism onto the lattice alteration generated by the
primitive ray generators; for every toroidal f : X → B, the fine saturated base change has the induced lattice
alteration as its complex (Abramovich–Karu, Proposition 7.1, with Lemmas 7.2 and 7.3). The source takes the
unnormalized fibre product and needs f mild (Definition 0.4, Proposition 6.5); with the fine saturated base change
of 3.1 no mildness is needed. *Needs:* 3.1, 3.2, 7.1; ToroidalEmbeddings §§3.1, 3.3, 6.1;
SchemeAndStackFoundations §4.13.

Route. Each boundary component E is normal (ToroidalEmbeddings §3.1) and, Σ_B being simplicial, some `m_E E` is
Cartier (ToroidalEmbeddings §3.3, boundary Cartier divisors). As in 7.1, take an ample M with every `m_E M − m_E E` very
ample and, for each E, general members `H_{E,1}, …, H_{E,n}`, `n = dim B`, of `|m_E M − m_E E|`, transverse to every
stratum of (B, U_B) and to the previously chosen divisors (SchemeAndStackFoundations §4.13 on each stratum;
Abramovich–Karu, Lemma 7.3), so that the `H_{E,j}` for fixed E have no common point on E. On each connected component
of B (B is normal, so its connected components are disjoint and integral, and `k(B)` below is the function field of
the component), let `B_{E,j}` be the normalization of B in `k(B)(φ_{E,j}^{1/m_E})`, `div φ_{E,j} = m_E E + H_{E,j} − m_E M`, and B′ the normalization of their
fibre product (the covering construction of the proof of Abramovich–Karu, Proposition 5.9, which their proof of
Proposition 7.1 uses). Étale locally at a point b, with roots of units adjoined, B is the toric chart of its cell σ
times a smooth factor on which the `H_{E,j}` through b are coordinate hyperplanes. For each E through b some
`H_{E,j₀}` misses b, and the cover along it adjoins `e_E/m_E` to the character lattice of σ, `e_E` the linear form of
`m_E E` (Lemma 7.2); every other cover, divided by that one when E passes through b, extracts an `m_E`-th root of a
unit or of a coordinate of the smooth factor. As `e_E/m_E` is 1 on the ray of E and 0 on the other rays of σ, the new
lattice of σ is the one generated by the primitive ray generators, regular since σ is simplicial, and B′ is regular
(ToroidalEmbeddings §6.1). One cyclic cover per component, along a single H, is not enough once dim B ≥ 4: the H of
two components through a singular cell of dimension 2 then meet its stratum, and at such a point neither cover
adjoins its character `e_E/m_E` without a root of a coordinate, so the cover is singular there (Checks).

**Checks.**

- `P(1, 1, 2)` with its toric boundary: of the cones `⟨(1, 0), (0, 1)⟩`, `⟨(0, 1), (−1, −2)⟩`, `⟨(−1, −2), (1, 0)⟩` the last
  has determinant 2, and its lattice becomes `ℤ(1, 0) + ℤ(−1, −2) = ℤ × 2ℤ`, of index 2; the regular cones keep ℤ².
- `B = P(1, 1, 2) × P²` with its toric boundary, E and E′ the components `D × P²` and `D′ × P²` of the rays `(1, 0)`
  and `(−1, −2)`, both with `m = 2` and linear forms `e = (2, −1)`, `e′ = (0, −1)`, and `Y = {singular point} × P²` the
  stratum of the cone `⟨(1, 0), (−1, −2)⟩`. With one H per component, `H_E ∩ H_{E′}` meets the surface Y; at such a
  point, with coordinates h, h′, the covers `z² = χ^e·h` and `z′² = χ^{e′}·h′` give the lattice
  `{(a, b, c, d) : b ≡ c ≡ d mod 2}`, of index 4 in ℤ⁴, in which the primitive generators `(1, 0, 0, 0)`, `(−1, −2, 0, 0)`,
  `(0, 0, 2, 0)`, `(0, 0, 0, 2)` have determinant −8: multiplicity 2, singular. With the four covers per component of
  the route, one along each component misses the point, the cone gets the lattice `ℤ(1, 0) + ℤ(−1, −2)`, and the others
  extract square roots of h and h′: index 8, multiplicity 1, regular. On `P(1, 1, 2) × P¹` a single H per component
  meets the curve Y only at points the H of the other component misses, and there the two covers already give the
  regular lattice `ℤ × 2ℤ × 2ℤ`.

### Examples

Cyclic covers of projective space branched along hyperplanes; Kawamata covers of a surface with a nodal boundary
curve made strict; weighted projective planes.

### Dependencies

Layers 2–4; SchemeAndStackFoundations §§4.13, 4.17; ToroidalEmbeddings §§2.3, 3.1, 3.3, 3.4, 6.1; StableReduction
§2.5.

## Layer 8: Bases of arbitrary dimension

### 8.1 Toroidalization in classical form

Toroidalization of morphisms is AdicCoefficientsAndComparisonsPartII §6.1 (with P = ∅ it is Illusie–Temkin,
Theorem 3.9). Prove its classical forms as consequences:

- (Abramovich–Karu, Theorem 2.1; X integral, as the word modification presupposes there, §0.10.) Let k be algebraically closed of
  characteristic 0, X and B integral of finite type over k, `f : X → B` projective and surjective with geometrically
  integral generic fibre, and Z ⊊ X closed. There are
  projective modifications `m_B : B′ → B`, `m_X : X′ → X` with X′, B′ nonsingular, toroidal embeddings `U_{X′} ⊆ X′`,
  `U_{B′} ⊆ B′` without self-intersection, `f′ : X′ → B′` toroidal and `m_X⁻¹(Z)` a strict normal crossings divisor in
  `X′ ∖ U_{X′}`.
- (Abramovich–Denef–Karu, Theorem 1.1 (1)–(3).) Let k be a field of characteristic 0, f : X → B a dominant
  morphism of varieties and Z ⊊ X closed. The same holds with X′ and B′ quasi-projective, the embeddings strict
  toroidal over k, f′ toroidal and quasi-projective, and `m_B`, `m_X` projective birational.

*Needs:* AdicCoefficientsAndComparisonsPartII §§0.5, 0.8, 0.9, 6.1, 6.2; SchemeAndStackFoundations §4.12;
ToroidalEmbeddings §§2.3, 7.1, 9.1–9.3.

Route. Varieties over k are universally resolvable (AdicCoefficientsAndComparisonsPartII §6.2), so §6.1 applies
with P = ∅ after blowing up Z (the argument of §6.2), giving `Z′ ⊇ b⁻¹(Z)` with `b⁻¹(Z)` a Cartier sub-support of an
snc support, hence snc (§0.8); strict normal crossings pairs are toroidal schemes (ToroidalEmbeddings §2.3) and
log smooth morphisms of them classical toroidal morphisms (§9.3, characteristic 0). For the second form first
replace X and B by quasi-projective modifications (Chow's lemma, SchemeAndStackFoundations §4.12);
pseudo-projective and separated is quasi-projective (AdicCoefficientsAndComparisonsPartII §0.5).

**Checks.**

- f the identity of a nonsingular B with Z a strict normal crossings divisor: the identity works, with
  `W′ = Z′ = Z` (AdicCoefficientsAndComparisonsPartII §6.1, last paragraph).
- X must be integral: `X = P¹ ⊔ {x₀} → B = P¹`, the identity on P¹ and x₀ sent to a closed point, is projective and
  surjective with generic fibre `Spec k(B)`, but every modification of X keeps an isolated point over a closed
  point of B′, and no toroidal structure makes it toroidal: its interior is dense, so it contains the point, which
  would then be smooth over the curve B′.

### 8.2 Saturation by an alteration of the base

Let (S, W) be a log regular pair with S universally resolvable by projective alterations of any degree
(AdicCoefficientsAndComparisonsPartII §0.9 with P the set of all primes; universally ℚ-resolvable in the sense of Illusie–Temkin, §3.3.3), and `f : (X, Z) → (S, W)` a log smooth
morphism of finite type of log regular pairs. Prove that there is a projective alteration `h : S′ → S` with S′ regular
and `W′ = h⁻¹(W)` a strict normal crossings support, such that the fine saturated base change
`f′ : (X′, Z′) → (S′, W′)` is weakly semistable; no characteristic hypothesis is made (Illusie–Temkin, Theorem 3.7, with
"saturated", 4.3). *Needs:* 1.1, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2; AdicCoefficientsAndComparisonsPartII §§0.3, 0.9;
ToroidalEmbeddings §§5.2, 5.4, 6.1, 8.1, 8.3; StableReduction §2.5; CrystallineCohomology CR.5:log-algebra.3
(*Base change of logarithmic morphisms*), .4 (*Log smoothness over log regular schemes*).

Route. The local steps of Illusie–Temkin's proof, whose combinatorial content is described in their Remark 3.7.1
and Remark 3.10.1 (ii), are replaced by Layers 2–3.
(1) Replace (S, W) by the projective saturated log blow-up of ToroidalEmbeddings §8.3, a regular toroidal scheme
with strict normal crossings boundary, and f by its base change. (2) Cover X by finitely many strict étale toroidal
pieces `V_j → X` (ToroidalEmbeddings §8.1); weak semistability is local for this topology. (3) By 2.1 a regular
projective subdivision of Σ_S makes every cell of every `Σ_{V_j}` map onto a cell after the induced subdivision; the
corresponding toroidal blow-up `S_1 → S` is projective and regular (ToroidalEmbeddings §§5.4, 6.1), and
`V_j ×^fs_S S_1` is the modification of the induced subdivision (§5.2), so it is integral (4.2). (4) With `m_ρ` as in 2.2
over all j, cover S_1 by affine opens on which the boundary components are principal and take the local Kummer
covers V′ of 3.3, fine saturated log schemes with free characteristic monoids. Over each, the fine saturated
base change of every `V_j` is log smooth over V′ (CR.5:log-algebra.3, *Base change of logarithmic
morphisms*), and by the stalkwise form of 3.2 its characteristic maps are dual to the cell maps of the induced
lattice alteration over the `(m_ρ)`-sublattice, so they satisfy 0.1 (ii) and 0.2 (ii) (2.2 with 1.1); by the
base change statement of 4.1 it is integral with geometrically reduced fibres, even where V′ is not regular
(3.3, Checks). (5) Close the reduction of each cover in a projective space over S_1 (in positive characteristic a cover
can be non-reduced, 3.3, Checks, and a morphism from a reduced scheme to it factors through its reduction), together
with the identity over the components it misses, dominate all of them by one projective alteration, and resolve it
with the preimage of the boundary by universal resolvability (AdicCoefficientsAndComparisonsPartII §0.9), obtaining
S′. (6) Over each affine of (4), `S′ → S_1` factors through the local Kummer cover, through its reduction, by a
morphism of fine saturated log schemes (the roots `s_i` are sections of the boundary log structure of the normal
S′), so the base change to S′ is a further fine saturated base change of the base change
over V′ of (4), which satisfies the hypotheses of the base change statement of 4.1; that statement makes it
integral with geometrically reduced fibres over the regular S′, hence weakly semistable, the source being log
regular as it is log smooth over S′ (CR.5:log-algebra.4).

**Checks.**

- S a field with the trivial log structure: h is the identity, a log smooth (X, Z) over a field being integral with
  geometrically reduced fibres (its geometric fibre is log regular, hence normal).
- S a discrete valuation ring and `x²y = π`: h is `Spec R[s]/(s² − π) → Spec R`, as in 6.1.

### 8.3 Weak semistable reduction for quasi-excellent schemes

Let S be a reduced Noetherian quasi-excellent scheme over ℚ, `f : X → S` maximally dominating and of finite type
(AdicCoefficientsAndComparisonsPartII §0.2) with X reduced, and Z ⊆ X nowhere dense and closed. Prove that there are
a projective alteration `S′ → S` with S′ regular, a projective modification `X′ → (X ×_S S′)^pr` of the proper transform
(the schematic closure of the generic fibres), a pseudo-projective `f′ : X′ → S′` compatible with f
(AdicCoefficientsAndComparisonsPartII §0.5), a strict normal crossings support W′ ⊆ S′, and Z′ the union of the preimage
of Z and `f′⁻¹(W′)`, such that `(X′, X′ ∖ Z′)` is a toroidal scheme and `f′ : (X′, Z′) → (S′, W′)` is weakly semistable; when
Z = ∅ it is vertical (Illusie–Temkin, Theorem 3.10; Remark 3.10.1). *Needs:* 3.1, 4.1, 8.2;
AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, 0.5, 0.9, 6.1; ResolutionOfSingularitiesCharacteristicZero §7.7;
SchemeAndStackFoundations §0.21.

Route. Quasi-excellent ℚ-schemes are universally resolvable: an alteration of S is of finite type, hence
quasi-excellent (SchemeAndStackFoundations §0.21), and total-transform monomialization
(ResolutionOfSingularitiesCharacteristicZero §7.7) resolves it with any nowhere dense closed subset (Illusie–Temkin,
Remark 3.3.4 (i)). AdicCoefficientsAndComparisonsPartII §6.1 with P = ∅ gives a log smooth `(X_1, Z_1) → (S_1, W_1)`
between regular schemes with strict normal crossings boundaries, `Z_1 = b⁻¹(Z) ∪ f_1⁻¹(W_1)`; 8.2 applied to it gives
`S′ → S_1`, and the fine saturated base change is toroidal (3.1) with `Z′ = (preimage of Z) ∪ f′⁻¹(W′)`. It maps to
the proper transform, as a modification over the generic fibres; projectivity comes from the projective alterations
and modifications of the construction and the finiteness of 3.1.

**Checks.**

- f the identity of a regular S with Z a strict normal crossings support: S′ = S, X′ = X.
- S a curve over ℚ: this is weak semistable reduction over a curve, weaker than 6.3, which gives a regular X′.

### 8.4 The theorem of Abramovich and Karu

Let k be algebraically closed of characteristic 0 and `f : X → B` a surjective morphism of projective varieties
with geometrically integral generic fibre. Prove that there are a projective alteration `B′ → B` with B′ a nonsingular
projective variety, and a projective modification `X′ → P` of the proper transform P of X in `X ×_B B′`, X′ a projective
variety, with toroidal structures for which `f′ : X′ → B′` is vertical weakly semistable: toroidal, equidimensional, with
reduced geometric fibres (Abramovich–Karu, Theorem 0.3; published form as printed by Casalaina-Martin, Theorem 9.1,
printed p. 106). *Needs:* 4.3, 8.3; AdicCoefficientsAndComparisonsPartII §0.5; ToroidalEmbeddings §9.3.

Route. 8.3 with Z = ∅ (Illusie–Temkin, Remark 3.10.1 (i)); B′ can be taken to be a component dominating B. P is
integral because the generic fibre is geometrically integral, and X′, a modification of P that is normal, is integral;
f′ proper and pseudo-projective is projective (AdicCoefficientsAndComparisonsPartII §0.5), so X′ is projective.
The source's "modification of `X ×_B B_1`" presupposes an irreducible fibre product (its §0.10); the proper
transform is used.

**Checks.**

- Relative dimension 0: f is birational, and f′ weakly semistable of relative dimension 0 maps every cell
  isomorphically with its lattice, so its characteristic maps are isomorphisms, f′ is strict and log smooth, hence
  étale, and a proper birational étale morphism onto the integral B′ is an isomorphism.

### 8.5 Semistable reduction in relative dimension at most three

Let k be algebraically closed of characteristic 0 and `f : X → B` a surjective morphism of projective varieties over
k with geometrically integral generic fibre and `dim X − dim B ≤ 3`. Prove that there are a projective alteration
`h : B′ → B` with B′ a nonsingular projective variety (B′ integral, regular and projective over k; h surjective and
finite over a nonempty open subscheme of B) and a projective modification `X′ → P` of the proper transform P of X
in `X ×_B B′`, X′ a projective variety, with `f′ : X′ → B′` vertical semistable for toroidal structures on X′ and
B′, hence with semistable coordinates at every point of X′ (4.4) (Karu, Theorem 1.6 and Conjecture 1.3, printed
pp. 112–114; Karu writes `X′ → X ×_B B′`, which need not be integral, and formal coordinates at closed points, and
asks for proper morphisms; projectivity is the form of Abramovich–Karu, Conjecture 0.2, and is what the route gives).
In the form `semistableReduction_relDim_le_three` the modification is a morphism `g : X′ → X ×_B B′` over k, an
isomorphism over a nonempty open subscheme of `X ×_B B′`, with `f′` (g followed by the projection) surjective, and
the conclusion on f′ is that it has semistable coordinates at every point. *Needs:* 2.3, 3.1, 3.2, 4.2, 4.4, 7.1,
7.2, 8.4; ToroidalEmbeddings §§4.1, 5.2, 5.4, 6.1, 7.1; Mathlib `AlgebraicGeometry.GeometricallyIntegral`; Tau
Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`.

The two forms of the modification agree. Given g as in the second form, `g(X′)` is closed (X′ is proper over k),
irreducible and maps onto B′, so its generic point lies over the generic point of B′, in the generic fibre of
`X ×_B B′`, which is integral because the generic fibre of f is geometrically integral and whose closure is P;
so `g(X′) ⊆ P`, the nonempty open subscheme over which g is an isomorphism lies in P and is open and dense in it,
and g is proper and birational onto P. Conversely a modification of P is an isomorphism over a dense open of P,
which minus the other irreducible components of `X ×_B B′` is open in `X ×_B B′`, and `X′ → P → B′` is surjective,
P being closed in `X ×_B B′`, proper over B′ and dominant. A morphism between projective k-schemes is projective, so
projectivity of `B′ → B` and `X′ → P` is projectivity of B′ and X′ over k.

Route. Start from 8.4: `f_1 : X_1 → B_1` vertical weakly semistable with B_1 regular projective. The relative dimension
of `Σ_{f_1}` is at most `dim X − dim B` (étale locally f_1 is smooth over a toric morphism whose relative dimension bounds
that of the cone map; Karu, after Theorem 1.6). Realize the operations of 2.3: (a) by toroidal blow-ups of the base,
regular and projective (ToroidalEmbeddings §§5.4, 6.1), with the fine saturated base change of X, which is the
modification of the induced subdivision (§5.2); (b) by Kawamata covers of the regular projective base (7.1), connected,
with the fine saturated base change (7.2, 3.2), which is integral (the normalization of a fibre product flat over the
integral cover with geometrically integral generic fibre) and whose complex is locally isomorphic to the altered one,
the construction of 2.3 being cellwise; (c) by toroidal blow-ups of X (§5.4). The last f is semistable by 4.2, and has
semistable coordinates at every point by 4.4. Semistability is not stable under base change (1.1, Checks), which is why every
lattice alteration is realized exactly by a Kawamata cover and not by an arbitrary alteration.

**Checks.**

- Relative dimension 1: f′ is a family of nodal curves over a regular base, the coordinate form of 4.4 being
  `t_i = x_j x_{j′}` or `t_i = x_j`, as in de Jong's theorem: the blocks are nonempty and disjoint with total size at
  most `dim O_{X′,x} ≤ m + 1`, so at most one has two elements.
- Relative dimension 0: the dimension formula for the dominant f′ gives `dim O_{X′,x} ≤ dim O_{B′,b} = m`, so the
  blocks are singletons, `l = m`, and the `f′^♯(t_i)` form a regular system of parameters of `O_{X′,x}`; f′ is then
  unramified and, by miracle flatness, flat, hence étale, and being proper and birational onto the normal B′ it is an
  isomorphism (8.4, Checks).
- B a point: B′ is a point (finite over a point, integral, k algebraically closed), `m = 0`, and the theorem says that
  X has a projective modification X′ that is regular: resolution of singularities in dimension at most 3.

### Examples

Families of surfaces and threefolds over surfaces; the two-parameter family `t₁ = x₁x₂`, `t₂ = x₃x₄`; Karu's
relative dimension 4 example as the limit of the method.

### Dependencies

Layers 1–7; AdicCoefficientsAndComparisonsPartII §§0.2, 0.3, 0.5, 0.8, 0.9, 6.1, 6.2;
ResolutionOfSingularitiesCharacteristicZero §7.7; SchemeAndStackFoundations §§0.21, 4.12; ToroidalEmbeddings
§§4.1, 5.2, 5.4, 6.1, 7.1, 8.1, 8.3, 9.1–9.3; StableReduction §2.5; CrystallineCohomology CR.5:log-algebra.3–4.

## Downstream consumers

- Nearby cycles and degenerations of Hodge structures in residue characteristic zero: the strictly
  semistable degenerations of LefschetzPencilsAndVanishingCycles Layer LPV.7a and the one-parameter
  degenerations over a punctured disc of MixedHodgeModulesAndIrregularHodgeTheory are reached from an
  arbitrary family through 6.2–6.4.
- Weight spectral sequences of proper strictly semistable models (WeightsInEtaleCohomology) apply to the
  proper models produced by 6.1 and 6.2, which are strictly semistable by 5.2.
- Skeleta of semistable models after base change, an extension of NormalizedLinksAndModelFunctions in its own
  direction, use 3.1, 3.2, 5.3 and 6.1.
- Compactifications of moduli of higher-dimensional varieties (Kollár–Nicaise–Xu) use 5.4, 6.1 and 6.2.

## Scope and ownership

This roadmap owns: the cone criteria for integral and saturated homomorphisms from free monoids and the saturation of
their pushouts (Layer 0); weakly semistable and semistable maps of cone complexes, semistable subdivisions over the
half-line with horizontal rays and all multiples, and dilations of semistable complexes (Layer 1); combinatorial weak
semistable reduction and Karu's combinatorial theorem (Layer 2); fine saturated base change of toroidal morphisms as
normalized base change, its lattice alteration and local Kummer covers (Layer 3); weakly semistable morphisms of log
regular pairs over a regular base, their base change and their dictionary with cone complexes in every characteristic,
and the coordinate form (Layer 4); semistable pairs over a discrete valuation ring, their comparison with strict
semistability over any discrete valuation ring, their log and fan form, and the log smoothness of strict normal
crossings degenerations in residue characteristic zero (Layer 5); semistable reduction over a base of dimension one
(Layer 6); Kawamata and Cartier covers (Layer 7); the classical forms of toroidalization, saturation by an alteration,
weak semistable reduction, the theorem of Abramovich and Karu, and Karu's theorem (Layer 8).

Owned elsewhere and cited:

- ToroidalEmbeddings owns toroidal schemes, their charts, strata, Kato fans and cone complexes, the dictionary
  between subdivisions and toroidal modifications, toroidal blow-ups with their projectivity, regularity, resolution
  and the passage from log regular pairs to toroidal schemes (§§2.1–8.3), and equidimensionality and reduced fibres
  of toroidal morphisms in characteristic 0 over an arbitrary toroidal base (§§7.2–7.3), which 4.3 compares with the
  integrality and reduced-fibre criteria of 4.2 over a regular base; the classical toroidal embeddings and morphisms
  are its §§9.1–9.3.
- ConeComplexesAndSubdivisions owns cone complexes, morphisms, subdivisions, lattice alterations, convex functions,
  projective, star, barycentric and regular subdivisions, lattice polytopal complexes, canonical refinements and the
  Knudsen–Mumford–Waterman theorem for complexes, including its semistable form over the half-line (§11.2), which
  1.2 extends to horizontal rays and to all multiples. Over a base of dimension at least two, the combinatorial
  semistable reduction is stated here only in relative dimension at most three (2.3); the general statement
  (Abramovich–Karu, Conjecture 8.4; Adiprasito–Liu–Temkin, Theorem 2.7) is stated by neither roadmap.
- CrystallineCohomology CR.5:log-algebra.1–4 owns monoids, log structures, charts, strict, integral and Kummer
  morphisms, fine saturated fibre products, log smoothness, Kato's chart criterion and log regularity; saturated
  morphisms are asked of CR.5:log-algebra.2 (below).
- AdicCoefficientsAndComparisonsPartII owns log regular pairs (§4.1), strict normal crossings supports (§0.8),
  alterations, pseudo-projective morphisms and universal resolvability (§§0.2–0.9), Gabber's preparation lemma (§4.5),
  local forms of log smooth morphisms to a field or a regular one-dimensional base (§4.8) and the log smooth
  desingularization of morphisms (§6.1), whose case P = ∅ is toroidalization; 8.1 states only its classical forms. Conclusion (4) of Abramovich–Denef–Karu, Theorem 1.1 (the
  source modification an isomorphism over the toroidal interior), is a refinement of that theorem and is not stated
  here; no target here needs it.
- SchemeAndStackFoundations owns strict semistability, `Formal.DeJong.IsSVariety` and de Jong's semistable alteration
  theorem (§4.20), strict normal crossings divisors (§4.17), Bertini and regular schemes (§4.13), Chow's lemma (§4.12)
  and excellence (§0.21). 5.2 compares the chart condition with its predicates over every discrete valuation ring; for a
  trait that comparison contains its *.isRegular* and *.smooth_over_model*, which stay its own.
- ResolutionOfSingularitiesCharacteristicZero owns resolution and principalization (§§5.1, 5.5, 7.7);
  AbhyankarLemma §0.2 Kummer extensions of a discrete valuation ring; LocalUniformization §3.2 composites of blow-ups;
  StableReduction §§2.5, 4.1 projective morphisms and blow-ups.
- Outside this roadmap: nodal and stable reduction of curves (StableReduction Layers 7–8;
  TropicalAndBerkovichArithmetic §2.10; AdicCoefficientsAndComparisonsPartII Layer PA.5); semistable reduction of
  abelian varieties (NeronModelsAndSemistableAbelianVarieties §§3.1, 3.10); dual complexes and skeleta of models
  (NormalizedLinksAndModelFunctions; TropicalAndBerkovichArithmetic); weak factorization of birational maps,
  whose combinatorial form for regular fans and cone complexes is ToricWeakFactorization; nearby cycles and
  monodromy (LefschetzPencilsAndVanishingCycles).
- Not treated: semistable reduction in positive or mixed residue characteristic beyond the log smooth case 6.1;
  models over non-discrete valuation rings; polystable models; reduction compatible with base change or using stacks.
  Named only, not targets: the semistable reduction conjecture over a base of any dimension (Abramovich–Karu,
  Conjecture 0.2 and its combinatorial form Conjecture 8.4; Karu, Conjecture 1.5 beyond relative dimension three;
  surveyed in Abramovich, ICM 2018, after Theorem 5.3.2, beside the forms of 8.1 and 8.5 as Theorems 5.2.2 and
  5.3.2), and
  the preprint results of Adiprasito–Liu–Temkin (Theorems 2.7, 4.5 and 4.7) and Abramovich–Rojas (Theorem 0.6).

## Exact supplier contracts

### From Mathlib

- `AlgebraicGeometry.Scheme.Hom.normalization`: relative normalization, for 3.1.
- `AlgebraicGeometry.Etale`, `AlgebraicGeometry.Flat`, `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.IsProper`,
  `IsRegularLocalRing`, `IsDiscreteValuationRing`: the morphism and ring classes of the chart condition.
- `IsDedekindDomain.exists_forall_sub_mem_ideal` (Chinese remainder theorem), `IsIntegralClosure.isDedekindDomain` and
  `IsIntegralClosure.finite` (the integral closure in a finite separable extension is a Dedekind domain finite over the
  base), for the covers of 6.3–6.4.
- For the statements of 4.4, 6.4 and 8.5: `AlgebraicGeometry.Scheme.Hom.stalkMap`, `IsLocalRing.CotangentSpace` and
  `Ideal.toCotangent` (the classes in `𝔪/𝔪²`), `ringKrullDim`, `topologicalKrullDim`,
  `AlgebraicGeometry.Scheme.IdealSheafData` with its support, `AlgebraicGeometry.GeometricallyIntegral` and
  `AlgebraicGeometry.Scheme.Hom.fiberToSpecResidueField` (geometric integrality of the generic fibre),
  `AlgebraicGeometry.IsFinite`, `AlgebraicGeometry.Surjective`, `AlgebraicGeometry.IsSeparated`,
  `AlgebraicGeometry.LocallyOfFiniteType`, `AlgebraicGeometry.QuasiCompact`, and the restriction of a morphism over
  an open subscheme (`AlgebraicGeometry.morphismRestrict`).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.IsRegular`, `TauCeti.AlgebraicGeometry.IsModification`.
- `TauCeti.specialFiberι`, `TauCeti.genericFiber`: fibres over a discrete valuation ring, as in
  `Formal.DeJong.SemistableConditions`.
- `AlgebraicGeometry.Scheme.IdealSheafData.blowup` with `AlgebraicGeometry.Scheme.IdealSheafData.blowupToBase`,
  `AlgebraicGeometry.Scheme.IdealSheafData.isPullback_blowupMap_of_flat` (blow-ups commute with flat base change) and
  `AlgebraicGeometry.Scheme.IdealSheafData.isIso_blowupToBase_restrict_of_disjoint_support` (a blow-up is an
  isomorphism away from its centre), for 6.4.
- `AlgebraicGeometry.Scheme.IsProjectiveOver`: projectivity over an affine base, in particular over a field, for
  8.5. It is the only predicate of projectivity at the pins; the constructions are more general (the relative Proj
  of a quasi-coherent graded algebra over any scheme, `CategoryTheory.CommMon.relativeProjToBase`, proper for an
  algebra of finite type with finite degree-zero part by `CategoryTheory.CommMon.isProper_relativeProjToBase`, and the
  blow-ups above, which is how 6.4 is stated over the non-affine `X ×_B B′`); projective morphisms to a scheme that
  is not affine are StableReduction §2.5.

### From TauCetiRoadmap.ToroidalEmbeddings

- §0.1 (toric monoids and their cones), §§2.1–2.3 (Zariski log structures, toroidal schemes and morphisms, central charts, strict normal crossings pairs),
  §§3.1–3.5 (strata, Kato fans, cones of points, Σ_X, functoriality), §4.1 (modification of a subdivision), §§5.2–5.4
  (toroidal blow-ups, their base change, thresholds and projectivity), §6.1 (regularity), §7.1 (toroidal morphisms and
  their local form), §§7.2–7.3 (compared in 4.3), §§8.1, 8.3 (toroidal étale covers; resolution of log regular pairs by
  toroidal schemes), §§9.1–9.3 (classical comparisons), consumed as stated there.

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

- §§0.1–0.2, 1.1–1.3, 2.1–2.4, 3.1, 3.3, 4.1–4.4, 5.1, 8.1–8.2, 9.1–9.3, 10.1, 11.1–11.2.
- What ConeComplexesAndSubdivisions must provide (gap:canonical-refinement-without-intersection): §10.1, the
  canonical refinement `T_c` of a lattice triangulation with ordered vertices, its projectivity over cT and its
  unimodularity when T is unimodular, stated for lattice triangulations that need not have the intersection
  property of the standing hypothesis of Layer 10 (only 10.3 uses it).

### From TauCetiRoadmap.CrystallineCohomology

- CR.5:log-algebra.1 (log charts, fine and saturated monoids), .2 (strict, integral and Kummer morphisms, log fibre
  products), .3 (log smooth morphisms, Kato's chart criterion with the flatness corollary, base change), .4 (log
  regularity, log smoothness over log regular schemes).
- What CrystallineCohomology must provide (gap:saturated-log-morphisms): CR.5:log-algebra.2, saturated
  homomorphisms of fine saturated monoids and saturated morphisms of fine saturated log schemes, defined stalkwise on
  characteristic monoids (Illusie–Temkin, §3.6.1), saturated morphisms being integral (part of Tsuji's definition,
  with which §3.6.1 agrees by Remark 3.6.2 (i)), and for integral log smooth morphisms the equivalence of
  saturatedness with reduced fibres (Proposition 3.6.4 (ii), after Tsuji). Only the comparison 4.3 uses it.

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

- §0.2 (maximally dominating morphisms), §0.3 (alterations), §0.5 (pseudo-projective morphisms), §0.8 (snc
  supports), §0.9 (universal resolvability, projective sense), §4.1 (log regular pairs), §4.5 (Gabber's preparation
  lemma with G = 1, charts with `P^×` torsion free), §4.8 (local forms, compared), §§6.1–6.2 (log smooth
  desingularization of morphisms and inheritance of resolvability).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.21 (excellence, *excellent_examples*), §4.12 (Chow's lemma), §4.13 (regular schemes, *bertini_smoothness*,
  regular locus equals smooth locus over a perfect field), §4.17 (`Formal.SNCData`, `Formal.IsStrictNormalCrossings`),
  §4.20 (`Formal.DeJong.IsSVariety`, `Formal.DeJong.SemistableConditions`, `Formal.DeJong.IsStrictlySemistable`,
  `Formal.DeJong.IsStrictSemistablePair`, ramification indices of discrete valuation rings).

### From TauCetiRoadmap.ResolutionOfSingularitiesCharacteristicZero

- §5.1 (principalization by blow-ups centred over the cosupport), §§5.5–5.6 (resolution, a composite of blow-ups centred in the singular locus and isomorphic
  over the regular locus), §7.7 (quasi-excellent total-transform monomialization with strict normal crossings support).

### From TauCetiRoadmap.AbhyankarLemma

- §0.2: `A[X]/(X^n − π)` is a discrete valuation ring of ramification index n, totally ramified.

### From TauCetiRoadmap.LocalUniformization

- §3.2: blow-ups of integral schemes along nonzero ideals are modifications, and composites of such blow-ups are
  blow-ups along nonzero ideals whose zero loci are the unions of the centres' images.

### From TauCetiRoadmap.StableReduction

- §2.5 (projective morphisms and relative Proj), §4.1 (blow-ups as projective morphisms).

## References

- D. Abramovich, K. Karu, *Weak semistable reduction in characteristic 0*, Invent. Math. 139 (2000), 241–273;
  numbering of arXiv:alg-geom/9707012v1.
- D. Abramovich, J. Denef, K. Karu, *Weak toroidalization over non-closed fields*, Manuscripta Math. 142 (2013),
  257–271.
- D. Abramovich, *Resolution of singularities of complex algebraic varieties and their families*, Proc. ICM 2018,
  Vol. 2, 523–546; numbering of arXiv:1711.09976v1.
- D. Abramovich, J. M. Rojas, *Extending triangulations and semistable reduction*, preprint (1998), arXiv:math/9804058v1.
- K. Adiprasito, G. Liu, M. Temkin, *Semistable reduction in characteristic 0*, preprint (2019), arXiv:1810.03131v2.
- S. Casalaina-Martin, *A tour of stable reduction with applications*, in *A Celebration of Algebraic Geometry*, Clay
  Math. Proc. 18, Amer. Math. Soc. (2013), 65–117.
- L. Illusie, M. Temkin, *Gabber's modification theorem (log smooth case)*, Exposé X in *Travaux de Gabber sur
  l'uniformisation locale et la cohomologie étale des schémas quasi-excellents*, Astérisque 363–364 (2014), 167–212.
- K. Karu, *Semistable reduction in characteristic zero for families of surfaces and threefolds*, Discrete Comput.
  Geom. 23 (2000), 111–120.
- Y. Kawamata, *Characterization of abelian varieties*, Compositio Math. 43 (1981), 253–276.
- G. Kempf, F. Knudsen, D. Mumford, B. Saint-Donat, *Toroidal Embeddings I*, Lecture Notes in Math. 339, Springer, 1973.
- J. Kollár, J. Nicaise, C. Xu, *Semi-stable extensions over 1-dimensional bases*, Acta Math. Sin. (Engl. Ser.) 34
  (2018), 103–113; numbering of arXiv:1510.02446v1.
- T. Saito, *Log smooth extension of a family of curves and semi-stable reduction*, J. Algebraic Geom. 13 (2004),
  287–321; numbering of the preprint UTMS 2001-27.
- The Stacks project, Tag 00R4.
- T. Tsuji, *Saturated morphisms of logarithmic schemes*, Tunis. J. Math. 1 (2019), 185–220.
- H. Yoshioka, *Semistable reduction theorem for logarithmically smooth varieties*, Master's thesis, University of
  Tokyo, 1995.
