# Roadmap: toric, logarithmic and tropical geometry, a dictionary

**Summary.** Recent work on toric degenerations, logarithmic Gromov–Witten theory and
non-archimedean geometry shares a vocabulary between toric, logarithmic and tropical geometry. This
roadmap is a dictionary of it, written for results stated in it: resolutions of toric subvarieties
by line bundles and virtual resolutions, the KSBA moduli of stable log Calabi–Yau surfaces, the
smoothing of maximally degenerate Calabi–Yau spaces, intrinsic mirror symmetry, Noether–Lefschetz
cycles on moduli of abelian varieties, δ-forms on Lubin–Tate spaces and intermediate complex
structure limits of Calabi–Yau metrics. It defines each object at the generality the papers that
use it need, states with each definition the basic facts that make it usable, and pins it with
computed Checks. It proves no theorem of those papers.

The objects come in four groups: toric stacks `[X(Σ)/G_β]` of stacky fans `(Σ, β : L → N)` over
any ring, with toric Frobenius morphisms, toric Deligne–Mumford stacks and virtual resolutions over
Cox presentations; the Gross–Siebert data of a toric degeneration (integral tropical manifolds, their
monodromy, multivalued piecewise linear functions, monodromy polytopes, positivity, simplicity, open
gluing data, maximally degenerate Calabi–Yau spaces, slab functions, local models); the objects of
logarithmic Gromov–Witten theory (log structures on stacks, Artin fans, log curves,
tropicalization, tropical maps, punctured curves and maps, contact orders, basic monoids, stable log
maps, moduli stacks of punctured maps); and superforms, supercurrents and δ-forms on tropical and
Berkovich spaces with their wedge product and integral, weight functions and the essential
skeleton.

Among the facts stated with the definitions:

- If `(Σ, β)` is a stacky fan with Σ nonempty, N a lattice and `coker β` finite, then over every
  ring R the toric stack `[X(Σ, R)/G_β]`, with `G_β = D(coker β^*)`, contains the torus `T_N` as a
  dense open substack acting on it. For `β = id` it is `X(Σ, R)`, and for the proper faces of the
  orthant of `ℤ^(n+1)` with β the quotient by `(1, …, 1)` it is `ℙⁿ_R`.
- For every fan Σ of rational cones, lineality allowed, and every ring R, the monoid ring `R[Σ]`
  embeds into the product of the monoid algebras `R[σ ∩ M]` of its maximal cones. If moreover Σ
  is nonempty, its support is convex and φ is a strictly convex integral piecewise linear function
  on Σ, the monoid algebra over a field k of the lattice points on or above the graph of φ, modulo
  the monomial `q = z^(0,1)`, is `k[Σ]`: the central fibre of the local model of a toric
  degeneration is the fan ring.
- For a superform α on an open subset of `ℝ^r`, the supercurrent of `d′α` is `d′` of the
  supercurrent of α, with the sign `(dT)(η) = (−1)^(deg T + 1) T(dη)`.
- For a smooth proper variety X over `k((t))`, `char k = 0`, and a nonzero pluricanonical form ω,
  `wt_(t^a ω) = wt_ω + a` and `wt_(ω^⊗r) = r · wt_ω`, so the Kontsevich–Soibelman skeleton
  `Sk(X, ω)` is unchanged under both.

It sits on ConeComplexesAndSubdivisions, for stacky fans and cone complexes, WeilConjectures, for
toric schemes over any ring, and ScatteringDiagrams, for integral-affine polyhedral bases and slab
algebras. CrystallineCohomology supplies log structures, TropicalAndBerkovichArithmetic
analytification and tropicalization, and NormalizedLinksAndModelFunctions models and skeleta over a
complete discrete valuation ring. Tau Ceti's stable maps are the underlying maps of log maps.

Layers 1–2 below treat the first group, Layers 3–4 the second, Layers 5–6 the third, and Layers 7
and 8 the fourth, on tropical and on Berkovich spaces. The groups are independent, except that 5.2
identifies Artin cones with toric stacks of 1.1. Every numbered section is one definition with its
own *Needs* line, so that a consumer can cite it alone.

## Conventions

- **Rings and bases.** Rings are commutative with 1. Toric schemes and toric stacks are defined over
  an arbitrary ring R. The Gross–Siebert constructions of Layer 4 are over a field k, with the
  analytic version over ℂ. The definitions of Layers 5–6 are made over arbitrary fs log schemes;
  the facts of Layer 6 cited from their sources carry the sources' hypotheses, stated with each.
  Layer 8 works over a complete non-archimedean field.
- **Lattices, fans and toric schemes.** A lattice is a finitely generated free abelian group. For a
  lattice N, `M = N^* = Hom(N, ℤ)` and `T_N = Spec R[M]`. A fan is a finite fan of strongly convex
  rational polyhedral cones (Tau Ceti `TauCeti.Toric.Fan`), except in 3.1, where cones with
  lineality are allowed. `X(Σ, R)` is the toric scheme of WeilConjectures §6.2, with its torus action
  by the character grading.
- **Diagonalizable groups.** `D(A)` is the diagonalizable group of a finitely generated abelian
  group A (GroupSchemesOverABase §1.1), and `T_L = D(L^*)`. Witness: `D(ℤ/2)` over ℤ has coordinate
  ring `ℤ[t]/(t² − 1)`; it is `μ₂`, reduced over 𝔽₃ and nonreduced over 𝔽₂.
- **Quotient stacks.** `[X/G]` is the quotient stack of SchemeAndStackFoundations §1.21, whose
  objects over T are G-torsors over T with an equivariant map to X.
- **Convexity.** A piecewise linear function on a fan Σ with convex support is convex when it is
  `ConvexOn` the whole support `|Σ|`, equivalently when it is the maximum of its linear pieces there.
  This is Gross–Siebert's "convex", `φ_v ≥ l_σ` (3.4), with the sign of ConeComplexesAndSubdivisions
  (convex functions are maxima of their linear pieces). On a complete fan it is that roadmap's
  absolute convexity (convex on all of the space, its Conventions and §4.1, Checks), not its
  convexity over the complex of the fan, `ConvexOn` each cone separately, which every function
  linear on the cones has. Witness: on the fan of ℙ¹, `max(0, x)` is strictly convex and equals
  `−h_P` for `P = [−1, 0]`, where `h_P(x) = min_(u∈P) ux` (ConeComplexesAndSubdivisions,
  Conventions); `min(0, x)` is linear on both rays but not convex, since
  `min(0, 0) = 0 > −½ = ½(min(0, 1) + min(0, −1))`.
- **Local monodromy.** The monodromy of an integral tropical manifold is normalised as in Gross–Siebert,
  *From real affine geometry to complex geometry*, (1.1)–(1.2). For an edge ω with vertices `v₊`,
  `v₋` and an interior codimension-one cell `ρ ⊇ ω` between maximal cells `σ₊`, `σ₋`, the chart
  change `v₊ → σ₊ → v₋ → σ₋ → v₊` is `T(m) = m + κ_ωρ ⟨m, ď_ρ⟩ d_ω`. Here `d_ω` points from `v₊` to
  `v₋` and `ď_ρ` is positive on `σ₊`. Witness: the focus-focus base of ScatteringDiagrams §6.3
  has `κ = 1` (3.3, Checks).
- **Log structures.** Log structures are the étale log structures of CrystallineCohomology
  CR.5:log-algebra.1, fine and saturated unless said otherwise. Characteristic monoids
  `M̄ = M/O^×` are written additively and functions multiplicatively. Witness: the standard log
  point `Spec(ℕ → k)`, `1 ↦ 0`, has `M̄ = ℕ` and `M = k^× ⊕ ℕ`.
- **Superforms.** On an open subset of `ℝ^r` with coordinates `x₁, …, x_r`, a `(p, q)`-superform is
  `Σ α_IJ d′x_I ∧ d″x_J` with smooth coefficients, as in Lagerberg §1. The integral of a compactly
  supported `(r, r)`-superform is normalised so that `d′x₁ ∧ d″x₁ ∧ ⋯ ∧ d′x_r ∧ d″x_r` is positive,
  `∫ f d′x₁ ∧ d″x₁ ∧ ⋯ ∧ d′x_r ∧ d″x_r = ∫ f dx`. This is Gubler, *Forms and currents*, 2.4, and
  Chambert-Loir–Ducros. Lagerberg's Definition 1.6 instead integrates
  `f d′x₁ ∧ ⋯ ∧ d′x_r ∧ d″x₁ ∧ ⋯ ∧ d″x_r` to `∫ f dx`, which differs by `(−1)^(r(r−1)/2)`. The two
  agree for `r = 1`. Witness: for `r = 2`, `∫ f d′x₁ ∧ d′x₂ ∧ d″x₁ ∧ d″x₂ = −∫ f dx` here and
  `+∫ f dx` in Lagerberg's normalisation. Derivatives of supercurrents are
  `(dT)(η) = (−1)^(deg T + 1) T(dη)` for `d ∈ {d′, d″}` (Mihatsch (2.29)).
- **Weights of pluricanonical forms.** The weight function of 8.3 is normalised by the relative log
  canonical bundle `ω_(𝒳/R)(𝒳_(k,red) − 𝒳_k)`, so that it is the log discrepancy. Mustaţă–Nicaise
  normalise by `ω_(𝒳/R)` with the shift `+m`, and their weight is this one plus m. Witness: for an
  m-pluricanonical form with no zeros or poles on a model with reduced special fibre `E`
  (`N_E = 1`), the weight at the divisorial point of `E` is 0 here and m in Mustaţă–Nicaise's
  normalisation.
- **Names.** Backticked Lean names are declarations of Mathlib and Tau Ceti at the pins, except the
  definitions and headline statements of `Suggested.lean` (`fanRing`, `exists_fanRing_projections`
  and `IsStrictlyConvexOnFan` in 3.1 and 3.4, `localModelAlgebra` and
  `exists_localModel_centralFibre` in 4.4). The other notions this roadmap introduces are named in
  words.

## Layer 1: Toric stacks

### 1.1 Toric stacks

Let R be a ring and `(Σ, β : L → N)` a stacky fan in the sense of ConeComplexesAndSubdivisions
§2.5: Σ is a fan in `L_ℝ` for a lattice L, and β is a homomorphism
to a finitely generated abelian group N. The stacky fan is strict when N is a lattice and
`coker β` is finite. Define its toric stack over R as follows (Geraschenko–Satriano, Definitions
2.5, 2.14 and 2.16; their Remark 1.2 notes that a stacky fan defines a toric stack over any base).

- *Strict case.* `β^* : N^* → L^*` is injective (Geraschenko–Satriano, Remark 2.3). The torus map
  `T_β = D(β^*) : T_L → T_N` is faithfully flat with kernel `G_β = D(coker β^*)`
  (GroupSchemesOverABase §1.4). `G_β` acts on `X(Σ, R)` through `T_L`, and
  `X_(Σ,β) = [X(Σ, R)/G_β]`.
- *General case.* Let `C(β)^*` be the derived dual `RHom([L → N], ℤ)` of the cone of β. Then
  `G_β = D(H⁰(C(β)^*)) × D(H¹(C(β)^*))`. It acts on `X(Σ, R)` through the homomorphism `G_β → T_L`
  dual to `L^* → H¹(C(β)^*)`, trivially through the first factor, and again
  `X_(Σ,β) = [X(Σ, R)/G_β]`. In the strict case `H⁰ = 0` and `H¹ = coker β^*`, so the two
  definitions agree.

A morphism of stacky fans `(Φ, φ) : (Σ, β) → (Σ′, β′)` gives an equivariant morphism
`X(Σ, R) → X(Σ′, R)` (WeilConjectures §6.2) along `G_β → G_(β′)`, and hence a morphism of toric
stacks. Such morphisms are the toric morphisms (Geraschenko–Satriano, Definitions 3.1–3.2). Toric
stacks need not be separated and may have stabilizers that are not finite, and smoothness of Σ is
a separate hypothesis.

- In the strict case the quotient `[T_L/G_β]` is the torus `T_N`, and the action of `T_L` on
  `X(Σ, R)` descends to an action of `T_N` on `X_(Σ,β)`. If Σ is nonempty, `T_N` is a dense open
  substack of `X_(Σ,β)`. Route: Σ then contains the zero cone (`TauCeti.Toric.Fan.bot_mem`), whose
  chart `T_L` is open in `X(Σ, R)` (for `R = ℂ` this is
  `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι`); on a chart `Spec R[σ^∨ ∩ L^*]` it is the locus
  where a monomial `χ^m` with m interior to `σ^∨` is invertible, and a monomial is a nonzerodivisor,
  so it lies in no minimal prime and `T_L` is dense in the chart.
- Identities and composites of morphisms of stacky fans give identities and composites of toric
  morphisms.
- Formation of `X_(Σ,β)` commutes with every base change `R → R′`.
- A subfan `Σ′ ⊆ Σ` gives an open substack `X_(Σ′,β) ⊆ X_(Σ,β)`.

**Checks.**

- `β = id_N`: `G_β` is trivial and `X_(Σ,id)` is the toric scheme `X(Σ, R)` (Geraschenko–Satriano,
  Example 2.6).
- `L = ℤ^(n+1)`, Σ the proper faces of the positive orthant, and `β : ℤ^(n+1) → ℤ^(n+1)/ℤ(1, …, 1)`.
  Then `X(Σ, R) = 𝔸^(n+1) ∖ 0`. The image of `β^*` is `{a : Σ a_i = 0}`, with cokernel ℤ through
  `a ↦ Σ a_i`, so `G_β` is the diagonal `𝔾_m` and the toric stack is `ℙⁿ_R`.
- `L = ℤ`, `N = 0`, Σ the ray. This gives `Θ = [𝔸¹/𝔾_m]`, and its point 0 has stabilizer `𝔾_m`,
  which is not finite.
- The non-separated line (Geraschenko–Satriano, Example 2.12). Take `L = ℤ²`,
  `Σ = {0, ℝ_(≥0)e₁, ℝ_(≥0)e₂}` and `β(a, b) = a + b`. Then `X(Σ) = 𝔸² ∖ 0` and
  `G_β = {(t, t⁻¹)} ≅ 𝔾_m`. The action is free, and the quotient is the affine line with a doubled
  origin: a scheme, but not a separated one.
- A stacky fan that is not strict: Σ the ray in `L_ℝ = ℝ` and `β : ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)`. The
  resolution `ℤ → ℤ²`, `c ↦ (0, 2c)`, of `ℤ ⊕ ℤ/2` presents `C(β)` as `ℤ² → ℤ²`,
  `(a, c) ↦ (a, a + 2c)`. Its dual `(x, y) ↦ (x + y, 2y)` is injective with cokernel ℤ/2, so
  `H⁰ = 0` and `H¹ = ℤ/2`. The image of `L^*` in `H¹` is zero. So `G_β = μ₂` acts trivially, and
  the toric stack is `𝔸¹ × Bμ₂`, with generic stabilizer `μ₂`. The torsion of N is invisible to
  Σ, and a definition that only used the image of β in `N/N_tors` would give `𝔸¹` instead.
- The empty fan on `L = N = ℤ`, `β = id`, over `R = ℤ`: `X(Σ, ℤ)` is empty (WeilConjectures §6.2),
  so `X_(Σ,β)` is empty while `T_N = Spec ℤ[t, t⁻¹]` is not, and the torus is no substack of it.
  The zero cone alone gives `X_(Σ,β) = T_N`. The dense torus needs Σ nonempty.

*Needs:* ConeComplexesAndSubdivisions §2.5; WeilConjectures §6.2; GroupSchemesOverABase §§1.1 and
1.4; SchemeAndStackFoundations §1.21; Tau Ceti `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`,
`TauCeti.Toric.Fan.bot_mem`.

### 1.2 Toric Frobenius morphisms

For a stacky fan `(Σ, β : L → N)` and an integer `ℓ ≥ 1`, multiplication by ℓ on L and on N is a
morphism of stacky fans: it commutes with β and carries every cone of Σ into itself. The toric
Frobenius `F_ℓ : X_(Σ,β) → X_(Σ,β)` is the toric morphism it induces (Hanlon–Hicks–Lazarev, §5,
opening paragraph). On a chart `Spec R[σ^∨ ∩ M]` it is `χ^m ↦ χ^(ℓm)` with the coefficients fixed,
which on toric schemes is AnalyticToricGeometryPartII §1.3's power morphism `φ_ℓ` and Tau Ceti's
`TauCeti.Toric.Fan.nsmulHom`. On `G_β` it is `g ↦ g^ℓ`, and on the torus `T_N` it is `t ↦ t^ℓ`.
It is defined over every ring, in particular in characteristic 0. Over a ring of characteristic p
with `ℓ = p` it is the relative Frobenius of the `𝔽_p`-structure on the charts, which fixes the
coefficients; it is not the absolute Frobenius.

- `F_1 = id` and `F_ℓ ∘ F_m = F_(ℓm)`, from Tau Ceti `TauCeti.Toric.Fan.nsmulHom_one` and
  `TauCeti.Toric.Fan.nsmulHom_mul` on the fan and from the same identities on `G_β`.
- `F_ℓ` commutes with base change in R and with the open immersions of subfans.

**Checks.**

- On `𝔾_m`, `F_ℓ` is `t ↦ t^ℓ`, finite and flat of degree ℓ, since `R[t, t⁻¹]` is free over
  `R[t^ℓ, t^(−ℓ)]` with basis `1, t, …, t^(ℓ−1)`. On `ℙⁿ` it is `[x₀ : ⋯ : x_n] ↦ [x₀^ℓ : ⋯ : x_n^ℓ]`,
  of degree `ℓⁿ`, the degree of `t ↦ t^ℓ` on the dense torus `𝔾_mⁿ`.
- `F_ℓ ∘ F_m = F_(ℓm)` and `F_1 = id`. The map induced by multiplication by 0 is not a toric
  Frobenius: on the ray it sends `t` to 1, so the origin goes to the point 1, and the closed
  stratum is not preserved (AnalyticToricGeometryPartII §1.3, Checks).
- On the root stack `[𝔸¹/μ_m]` (`L = N = ℤ`, Σ the ray, β multiplication by m, `G_β = μ_m`),
  `F_m` is `x ↦ x^m` on `𝔸¹` and `ζ ↦ ζ^m = 1` on `μ_m`. So it is trivial on the stabilizer `μ_m` of
  the origin.
- Over `𝔽_p` with `ℓ = p`, `F_p` on `𝔸ⁿ` is `x_i ↦ x_i^p`, the relative Frobenius of `𝔸ⁿ_(𝔽_p)`. Over
  `𝔽₄` with `a² = a + 1`, `F_2` fixes the constant a, while the absolute Frobenius sends a to
  `a + 1`.
- For `β = id`, `F_ℓ` is AnalyticToricGeometryPartII §1.3's `φ_ℓ` on `X(Σ, R)`.

*Needs:* 1.1; AnalyticToricGeometryPartII §1.3; ConeComplexesAndSubdivisions §2.5; Tau Ceti
`TauCeti.Toric.Fan.nsmulHom`, `TauCeti.Toric.Fan.nsmulHom_one`, `TauCeti.Toric.Fan.nsmulHom_mul`.

### 1.3 Fantastacks and toric Deligne–Mumford stacks

*Fantastacks* (Geraschenko–Satriano, Definition 4.1 and Remarks 4.2–4.3). Take a fan Σ on a
lattice N and a homomorphism `β : ℤⁿ → N` with finite cokernel whose values `β(e_i)` all lie in
`|Σ|`, at least one on each ray of Σ. Each cone σ of Σ determines the face `σ̂` of the orthant of
`ℝⁿ` spanned by the `e_i` with `β(e_i) ∈ σ`. These faces and their faces form a fan `Σ̂` on `ℤⁿ`,
and the fantastack of `(Σ, β)` is the toric stack `F_(Σ,β) = X_(Σ̂,β)` of 1.1. Here
`X(Σ̂, R) = 𝔸ⁿ ∖ V(J_Σ)`, where the irrelevant ideal `J_Σ` is generated by the monomials
`∏_(β(e_i) ∉ σ) x_i` for σ maximal, and `G_β = D(coker β^*)` acts with weights the images of the
`e_i^*` in `coker β^*`.

*Toric Deligne–Mumford stacks* (Borisov–Chen–Smith, §3). A stacky fan in the sense of
Borisov–Chen–Smith is a triple `(N, Σ, β)`. Here N is a finitely generated abelian group of rank
d with image `N̄` in `N_ℚ`, and Σ is a rational simplicial fan in `N_ℚ` whose rays `ρ₁, …, ρ_n` span
`N_ℚ`. The map `β : ℤⁿ → N` sends `e_i` to an element `b_i` whose image `b̄_i` generates `ρ_i`, so
it has finite cokernel. Put `Z_Σ = 𝔸ⁿ ∖ V(J_Σ)`, with `J_Σ` as above, and let `G_Σ = D(DG(β))`,
where `DG(β)` is the Gale dual of Borisov–Chen–Smith §2. It acts on `Z_Σ` through the dual map
`(ℤⁿ)^* → DG(β)`. The toric Deligne–Mumford stack is `𝒳(Σ) = [Z_Σ/G_Σ]`, and this section defines
it over every ring R. `DG(β)` is `H¹` of the derived dual of the cone of β in 1.1, and `H⁰` vanishes
because β has finite cokernel. So `𝒳(Σ)` is the toric stack of 1.1 of the non-strict stacky fan
`(Σ̂, β)` (Geraschenko–Satriano, Remarks 2.17–2.18). When N is free it is the fantastack
`F_(Σ,β)`.

- *Charts.* For a cone σ of dimension d, let `N_σ` be the subgroup generated by the `b_i` with
  `ρ_i ⊆ σ`. The open substack over σ is the quotient of `𝔸^d` by a finite diagonalizable group of
  order `[N : N_σ]`, which over ℂ is the group `N/N_σ` (Borisov–Chen–Smith, Proposition 4.3). The
  stack is glued from these quotients of affine toric varieties along the per-cone finite-index
  sublattices `N_σ`. When N is free, the subgroups `N_τ = ⟨b_i : ρ_i ⊆ τ⟩ ⊆ N ∩ span τ`, over
  all cones τ of Σ, form a lattice alteration of the complex of Σ (ConeComplexesAndSubdivisions
  §2.4): the `b_i` of a simplicial cone are linearly independent, so `N_σ ∩ span τ = N_τ` for a
  face τ of σ. In this alteration every cone is regular. A lattice alteration with a
  singular altered cone does not arise from a Borisov–Chen–Smith stacky fan; its quotient charts are
  toric stacks of 1.1, such as the canonical stacks of Geraschenko–Satriano, Definition 5.1.
- *Stabilizers.* Prove that `Z_Σ × G_Σ → Z_Σ × Z_Σ`, `(z, g) ↦ (z, z·g)`, is finite over every
  ring R. Borisov–Chen–Smith, Lemma 3.1, prove this over ℂ by an integrality argument that uses no
  property of ℂ. So the geometric stabilizers are finite diagonalizable groups, and `𝒳(Σ)` is
  Deligne–Mumford over the open subset of `Spec R` where their orders are invertible
  (SchemeAndStackFoundations §1.21's criterion: unramified stabilizers).
- *Coarse space.* Prove that for every ring R the morphism `𝒳(Σ) → X(Σ, R)`, to the simplicial
  toric scheme of Σ on the lattice `N̄` (WeilConjectures §6.2), is a coarse moduli space
  (SchemeAndStackFoundations §1.23) whose formation commutes with every base change `R → R′`.
  Route: for a cone σ of Σ, choose rays `ρ_j`, `j ∈ J`, such that the `b̄_i` with `ρ_i ⊆ σ` or
  `i ∈ J` form a basis of `N_ℚ` (the rays span `N_ℚ`). The coordinates `x_i` with `ρ_i ⊄ σ` are
  units on the open substack over σ, and `G_Σ` acts on those with `i ∉ J` through a faithfully flat
  homomorphism onto a torus, with finite diagonalizable kernel `K_σ` (GroupSchemesOverABase §1.4:
  the dual map into `DG(β)` is injective, since an element of `N^*` vanishing on a basis of `N_ℚ` is
  0). So that substack is `[(𝔸^(dim σ) × 𝔾_m^J)/K_σ]`, and WeightedBlowUps §0.3 gives its coarse
  space, the spectrum of its invariants `R[σ^∨ ∩ N^*]`, compatibly with every base change. These
  glue along the faces of Σ to `X(Σ, R)`. For σ of dimension d, `J = ∅` and `K_σ` is the group of
  the chart above. Over ℂ, `𝒳(Σ)` is Deligne–Mumford (Borisov–Chen–Smith, Proposition 3.2), cited,
  and this is their Proposition 3.7.

**Checks.**

- `ℙ(1, 2)`: `N = ℤ`, Σ the complete fan, `b₁ = 2`, `b₂ = −1`. Then `β^*(1) = (2, −1)`, and
  `(a, b) ↦ a + 2b` identifies `coker β^*` with ℤ. So `G_Σ = 𝔾_m` acts on `𝔸² ∖ 0` with weights
  `(1, 2)`. The point `[0 : 1]` has stabilizer `{t : t² = 1} = μ₂`, and `[1 : 0]` has trivial
  stabilizer.
- `N = ℤ`, Σ the ray, `b₁ = m`. Then `J_Σ = (1)`, `Z_Σ = 𝔸¹` and `G_Σ = μ_m`, so the stack is
  `[𝔸¹/μ_m]`. This is SchemeAndStackFoundations §1.21's root stack of order m of `(O, t)` along 0,
  and its coarse space is `𝔸¹ = Spec R[x^m]` (WeightedBlowUps §0.3).
- The coarse space over the zero cone of `ℙ(1, 2)` (`b₁ = 2`, `b₂ = −1`, weights `(1, 2)`). With
  `J = {2}`, `G_Σ = 𝔾_m` acts on `x₁` with weight 1, `K_0` is trivial and the chart is
  `𝔾_m = Spec R[x₂^(±1)]`. With `J = {1}`, it acts on `x₂` with weight 2, `K_0 = μ₂` acts on `x₁`
  with weight 1, and the invariants are `R[x₁^(±2)]`. Both are `Spec R[N^*] = 𝔾_m`, so `K_σ`
  depends on J and need not be a stabilizer, while the coarse space does not depend on J.
- Smooth Σ with N free and `b_i` the primitive generators of the rays. For a maximal cone σ,
  `N_σ = N ∩ span σ`, so `G_Σ` acts freely and `𝒳(Σ) = X(Σ, R)`, Cox's quotient (Cox, Theorem 2.1,
  over ℂ). Freeness of N is needed. For `N = ℤ ⊕ ℤ/3` and `b₁ = (1, 0)`, `b₂ = (−1, 0)` on the
  complete fan of ℝ, the stack is `ℙ¹ × Bμ₃`, with `μ₃` acting trivially (Borisov–Chen–Smith,
  Example 3.6).
- `N = ℤ ⊕ ℤ/2`, Σ the complete fan of ℝ, `b₁ = (2, 1)`, `b₂ = (−3, 0)`. Then `DG(β) ≅ ℤ`, and
  `G_Σ = 𝔾_m` acts on `𝔸² ∖ 0` with weights `(6, 4)` (Borisov–Chen–Smith, Example 3.5). This
  stack has generic stabilizer `μ₂ = μ_(gcd(6,4))`, so it is not the toric stack of a strict stacky
  fan.
- WeightedBlowUps §7.1's multi-weighted blow-up `Bl^(mw)_(𝔞,b) 𝔸ⁿ_A` is the fantastack
  `F_(Σ_𝔞, β)` with `β(e_ρ) = b_ρ u_ρ`. β is surjective, so `coker β^* ≅ (ker β)^* ≅ ℤ^(E(𝔞))`,
  every ray `ρ` contains `β(e_ρ)`, and `X(Σ̂) = 𝔸^(Σ_𝔞(1)) ∖ V(J_Σ)`.

*Needs:* 1.1; ConeComplexesAndSubdivisions §§2.4 and 2.5; SchemeAndStackFoundations §§1.21 and
1.23; WeightedBlowUps §0.3 (coarse spaces of quotients by finite diagonalizable groups);
WeightedBlowUps §7.1 (a Check); GroupSchemesOverABase §1.4; WeilConjectures §6.2.

### Examples

`ℙⁿ`, `Θ = [𝔸¹/𝔾_m]`, the non-separated line and `𝔸¹ × Bμ₂` as toric stacks; the toric Frobenius
of `ℙⁿ` and of the root stack `[𝔸¹/μ_m]`; the weighted projective stack `ℙ(1, 2)`, the stack with
weights `(6, 4)` and generic stabilizer `μ₂`, and the multi-weighted blow-ups of WeightedBlowUps
§7.1 as fantastacks.

### Dependencies

§1.1 needs ConeComplexesAndSubdivisions §2.5, WeilConjectures §6.2, GroupSchemesOverABase §§1.1
and 1.4 and SchemeAndStackFoundations §1.21. §1.2 needs 1.1, AnalyticToricGeometryPartII §1.3 and
ConeComplexesAndSubdivisions §2.5. §1.3 needs 1.1, ConeComplexesAndSubdivisions §§2.4 and 2.5,
SchemeAndStackFoundations §§1.21 and 1.23, WeightedBlowUps §0.3, WeightedBlowUps §7.1 (a Check),
GroupSchemesOverABase §1.4 and WeilConjectures §6.2. Within the layer: 1.1 → 1.2, 1.1 → 1.3.

## Layer 2: Cox presentations and virtual resolutions

### 2.1 Cox presentations, irrelevant ideals and sheafification

A *Cox presentation* is a stacky fan of coordinate type. Let R be a Noetherian ring, `n ≥ 0`, L″ a
lattice, and `L = ℤⁿ ⊕ L″`. Let `Σ̂` be a fan on L all of whose cones are faces of the orthant
`ℝ_(≥0)ⁿ × 0`, and `β : L → N` a homomorphism to a lattice with finite cokernel.

- The Cox ring is `S = R[x₁, …, x_n] ⊗_R R[L″^*]`, a polynomial ring in the `x_i` with Laurent
  variables for a basis of `L″^*`.
- S is graded by `A = coker β^*`: `x_i` has the class of `e_i^*`, and a character of `L″` has its
  class.
- The irrelevant ideal B is generated by the monomials `x^(σ̂) = ∏_(e_i ∉ σ) x_i`, σ maximal in `Σ̂`.
- Then `X(Σ̂, R) = Spec S ∖ V(B)`, and the toric stack of 1.1 is
  `X_(Σ̂,β) = [(Spec S ∖ V(B))/D(A)]`.

Every fantastack of 1.3 is of this form with `L″ = 0`. So is every toric variety `X(Σ, R)` with
smooth fan Σ. Split `N = N′ ⊕ N″` with the rays of Σ spanning `N′_ℚ`, and take `n = #Σ(1)` and
`β(e_ρ) = u_ρ` (the primitive generator) on `ℤ^(Σ(1))`, the identity on `L″ = N″`. Then A is
`ℤ^(Σ(1))` modulo the image of `N′^*`, the Laurent variables have degree 0, and the toric stack is
`X(Σ, R)` (1.3, Checks, applied to the factor `N′`). Over a field, A is the class group of `X(Σ)`,
which is its Picard group for smooth Σ (Cox, §1, diagram (1)). Without torus factor (`N″ = 0`)
this is Cox's homogeneous coordinate ring with `B = (x^(σ̂) : σ maximal)` (Cox, §1,
Proposition 1.1 and Theorem 2.1, over ℂ with the rays spanning `N_ℝ`). The ideal `J_Σ` of
WeightedBlowUps §7.1 and of 1.3 is the case of those fans.

For an A-graded S-module M, its sheafification `M̃` is the restriction to the open substack
`X_(Σ̂,β)` of the quasi-coherent sheaf on `[Spec S/D(A)]` that corresponds to M under the equivalence
of WeightedBlowUps §0.3 between quasi-coherent sheaves on `[Spec S/D(A)]` and A-graded S-modules.
Over a scheme `X(Σ, R)` presented as above, `M̃` is the sheaf whose sections on `D(x^(σ̂))` are the
degree-zero part of `M[x^(σ̂)⁻¹]`, which is Cox's sheafification (Cox, §3, the construction before
Proposition 3.1). M is
*B-torsion* when every element is killed by a power of B. The *B-torsion submodule* is `H⁰_B(M)`,
and the *saturation* of a graded submodule `N′ ⊆ M` is `N′ : B^∞ = {m : B^k m ⊆ N′ for some k}`.
An ideal `I ⊆ S` is *B-saturated* when `I : B^∞ = I`. A graded module M is *B-saturated* when
`H⁰_B(M) = 0`, so that S/I is B-saturated exactly when I is, since `H⁰_B(S/I) = (I : B^∞)/I`. This is
the sense of the B-saturated modules of Berkesch–Erman–Smith (Proposition 1.2 and the proof of
Theorem 2.9) and of Hanlon–Hicks–Lazarev (Corollary C).

- `M ↦ M̃` is exact, and `S(a)~` is a line bundle for every `a ∈ A`.
- For finitely generated M, `M̃ = 0` if and only if M is B-torsion. If `N′ ⊆ M` has B-torsion
  quotient, then `Ñ′ ≅ M̃`.
- For `ℙⁿ_R` (`n + 1` variables, `A = ℤ`, `B = (x₀, …, x_n)`) this is GroebnerGeometry §4.10's graded
  sheafification on `ℙⁿ`.

**Checks.**

- `ℙⁿ`: S is the standard graded `R[x₀, …, x_n]` and `B = (x₀, …, x_n)`. `(S/B^k)~ = 0` while
  `S~ = O`.
- `X = 𝔾_m` (Σ the zero cone in ℤ, `n = 0`, `L″ = N = ℤ`): `S = R[t, t⁻¹]`, `A = 0` and
  `B = S`. Only the zero module is B-torsion, and every nonzero module has nonzero sheafification.
  The polynomial ring on the empty set of rays, R, is not the Cox ring of `𝔾_m`.
- `ℙ¹ × ℙ¹`: `S = R[x₀, x₁, y₀, y₁]` with `A = ℤ²` and `B = (x₀, x₁) ∩ (y₀, y₁) = (x_i y_j)`. The
  module `S/(x₀, x₁)` is killed by B, so its sheafification is 0, matching `V(x₀, x₁) = ∅` in
  `ℙ¹ × ℙ¹`. It is not torsion for the maximal homogeneous ideal `(x₀, x₁, y₀, y₁)`, since `y₀` acts
  injectively on it: a definition with that ideal in place of B would be wrong.
- Over ℂ with the rays of Σ spanning `N_ℝ`, `S_α ≅ H⁰(X, O_X(D))` for `α = [D]` (Cox,
  Proposition 1.1). This is the comparison with MinimalModelProgramDictionary §5.1's Cox ring for
  normal varieties with finitely generated class group.

*Needs:* 1.1; 1.3; WeightedBlowUps §§0.2 and 0.3; WeightedBlowUps §7.1 (a comparison);
SchemeAndStackFoundations §1.22; GroebnerGeometry §4.10; MinimalModelProgramDictionary §5.1.

### 2.2 Virtual resolutions

Let `(S, A, B)` be a Cox presentation over a Noetherian ring R, and M a finitely generated A-graded
S-module. A *virtual resolution* of M is a complex `F₀ ← F₁ ← ⋯ ← F_n ← 0` of finitely generated
graded free S-modules, `F_i = ⊕_j S(−a_ij)`, together with an isomorphism `H₀(F)~ ≅ M̃`, such that
the complex of vector bundles `F̃` is a locally free resolution of `M̃`. Equivalently, `H_i(F)` is
B-torsion for every `i > 0`, and `H₀(F)` agrees with M up to B-torsion, in the sense that
`H₀(F)~ ≅ M̃` (Berkesch–Erman–Smith, Definition 1.1, for smooth projective toric varieties;
Hanlon–Hicks–Lazarev, §1, the paragraph before Corollary C, for toric varieties, and Corollary C,
for smooth projective toric varieties). Its length is the largest i with `F_i ≠ 0`.

- The two descriptions agree: `F̃` is exact in positive degrees exactly when every `H_i(F)`,
  `i > 0`, is B-torsion, because sheafification is exact and a finitely generated module has zero
  sheafification exactly when it is B-torsion (2.1).
- Direct sums of virtual resolutions of `M₁` and `M₂` are virtual resolutions of `M₁ ⊕ M₂`, and a
  degree shift `F(a)` is a virtual resolution of `M(a)`.

**Checks.**

- A graded free resolution of M is a virtual resolution of M.
- On `ℙⁿ`, `B = (x₀, …, x_n)` and the Koszul complex on `x₀, …, x_n` has `H₀ = S/B` and no higher
  homology, since the `x_i` form a regular sequence. Its homology is B-torsion, so it is a virtual
  resolution of `M = 0`. It is not a resolution of the module 0: a virtual resolution need not
  resolve M as a module.
- `S/B^k` is B-torsion, so the zero complex is a virtual resolution of it. The complex S in degree
  0 is not, because `S~ = O ≠ 0`. Equivalently, the kernel `B^k` of the augmentation
  `S → S/B^k` is not B-torsion: `x₀^j ∈ B^j` and `x₀^j x₀^k ≠ 0` for every j, since `x₀` is a
  nonzerodivisor on `S = R[x₀, …, x_n]` and `R ≠ 0`.
- On `𝔾_m` (`B = S`), a virtual resolution is exactly a free resolution, since only the zero module
  is B-torsion.

*Needs:* 2.1.

### Examples

The Koszul complex on `ℙⁿ` as a virtual resolution of 0; virtual resolutions on `𝔾_m` as free
resolutions; the irrelevant ideal `(x_i y_j)` of `ℙ¹ × ℙ¹`.

### Dependencies

§2.1 needs 1.1, 1.3, WeightedBlowUps §§0.2 and 0.3, WeightedBlowUps §7.1 (a comparison),
SchemeAndStackFoundations §1.22, GroebnerGeometry §4.10 (a Check) and MinimalModelProgramDictionary
§5.1 (a Check). §2.2 needs 2.1.

## Layer 3: Fan rings and integral tropical manifolds

### 3.1 The monoid ring of a fan

Let M be a lattice and Σ a fan of rational polyhedral convex cones in `M_ℝ`. The cones need not be
strictly convex: a localized fan `τ^(−1)Σ_v` of 4.1 has every cone containing the lineality space
`Λ_(τ,ℝ)`. So Σ is a conical complex in the sense of ScatteringDiagrams §1.1 (its *IsConical*
complexes, in which meeting cells share one lineality space). For a ring R, the *monoid ring of the
fan* `R[Σ]` is the free R-module on symbols `z^p`, `p ∈ |Σ| ∩ M`, with `z^p z^q = z^(p+q)` if p and
q lie in a common cone of Σ and `z^p z^q = 0` otherwise (Gross–Siebert, *From real affine geometry to
complex geometry*, the paragraph before Construction 1.17, there for a fan with convex support;
Chan–Leung–Ma, §2.3). `Spec R[Σ]` is the union of the affine toric schemes `Spec R[σ ∩ M]`, σ
maximal, glued along toric strata. Over ℂ the papers use its analytification `Spec_an ℂ[Σ]`.

The same ring has a presentation, which is the form `Suggested.lean` uses: `fanRing` is the quotient
of the polynomial ring over R in variables `z^p`, one for every `p ∈ M`, by the relations
`z^0 = 1`, `z^p = 0` for `p ∉ |Σ|`, `z^p z^q = z^(p+q)` when p and q lie in a common cone, and
`z^p z^q = 0` when they do not. For the empty fan, `z^0` is both 1 and 0, and the ring is 0, the
free module on the empty set.

- `R[Σ]` is a commutative R-algebra. Associativity holds because if p and q lie in a cone σ and
  `p + q` and r lie in a cone σ′, then `p + q` lies in the face `σ ∩ σ′` of σ, so p and q lie in it
  and `p, q, r` lie in σ′. Equivalently, `R[Σ]` is the quotient of the monoid algebra of the monoid
  `(|Σ| ∩ M) ∪ {∞}` by `z^∞`.
- The presentation `fanRing` is `R[Σ]`: the images of the `z^p`, `p ∈ |Σ| ∩ M`, form an R-basis.
  Route: the relations reduce every monomial in the variables to 0 or to a single `z^p` with
  `p ∈ |Σ|`, so these span, and the algebra map onto `R[Σ]` sending `z^p` to `z^p` shows that they
  are independent.
- For each cone σ, the R-linear map `R[Σ] → R[σ ∩ M]` that kills `z^p` for `p ∉ σ` is a ring
  homomorphism. These maps, for σ maximal, are jointly injective. This is
  `exists_fanRing_projections`, stated with `R[σ ∩ M]` inside the monoid algebra `R[M]`
  (`AddMonoidAlgebra`), for every finite family Σ of convex cones any two of which meet in a face
  of each, rational or not, and for any additive map from the lattice to the real vector space; a
  fan with lineality is the case of interest.
- A splitting `M = Λ ⊕ Q`, with Λ the lattice of the common lineality space, gives
  `R[Σ] ≅ R[Λ] ⊗_R R[Σ̄]`, with `Σ̄` the quotient fan in `Q_ℝ`. This is Chan–Leung–Ma's
  `V(τ) ≅ Spec_an ℂ[Λ_τ] × Spec_an ℂ[Σ_τ]` (§2.3).
- For a toric monoid P and the fan of faces of its cone, `R[Σ]` is ToroidalEmbeddings §1.1's
  `R[P]`, Mathlib's `AddMonoidAlgebra`.

**Checks.**

- If Σ is a single cone σ with its faces, `R[Σ] = R[σ ∩ M]`.
- The fan of the two rays of ℝ gives `R[x, y]/(xy)`, with `x = z^1` and `y = z^(−1)`: two lines
  meeting in a point.
- The fan of the four coordinate quadrants of `ℝ²` gives `R[x, y, u, v]/(xu, yv)`, with x, y, u, v
  the monomials of `(1, 0)`, `(0, 1)`, `(−1, 0)` and `(0, −1)`. Its spectrum is four planes,
  `V(x, y) ∪ V(x, v) ∪ V(u, y) ∪ V(u, v)`, glued along four lines.
- The projections are ring homomorphisms. If p, q lie in a common cone τ and `p + q ∈ σ`, then
  `p + q ∈ σ ∩ τ`, a face of τ, so `p, q ∈ σ`; hence `z^p z^q` dies under the projection to σ unless
  `p, q ∈ σ`. They are jointly injective because every `p ∈ |Σ|` lies in a maximal cone.
- The fan of `ℙ²` in `ℝ²` gives `R[x, y, w]/(xyw)`, with the monomials of `(1, 0)`, `(0, 1)` and
  `(−1, −1)`: their sum is 0 but they lie in no common cone. The fan of `ℙⁿ` gives `x₀ ⋯ x_n = 0` in
  `𝔸^(n+1)`, the union of the coordinate hyperplanes.
- For a fan Σ all of whose cones are regular (generated by part of a basis of M), sending `x_ρ` to
  `z^(u_ρ)`, `u_ρ` the primitive generator of the ray ρ, identifies the Stanley–Reisner ring
  `R[x_ρ : ρ ∈ Σ(1)]/(∏_(ρ∈S) x_ρ : S a set of rays lying in no common cone)` with `R[Σ]`: a
  lattice point of a regular cone is a unique ℕ-combination of its ray generators. The fans of `ℙ²`
  and of `ℙ¹ × ℙ¹` give the two Checks above. For the normal fan of a Delzant polytope presented by
  its facets (ConeComplexesAndSubdivisions §7.1's convention, in which the cone of a face is spanned
  by the inward normals of the facets containing it), the sets of rays in no common cone are the
  nonfaces `TauCeti.Toric.IsNonface`, and the ideal is Tau Ceti's
  `TauCeti.Toric.stanleyReisnerIdeal`. Regularity is needed: for the cone σ spanned by `(1, 0)` and
  `(1, 2)` there is no relation, and the map from `R[x₁, x₂]` misses `z^(1,1)`, since `(1, 1)` is
  not an ℕ-combination of the two generators; `R[σ ∩ ℤ²]` is `R[x₁, w, x₂]/(w² − x₁x₂)`.

*Needs:* ScatteringDiagrams §1.1; ToroidalEmbeddings §1.1; Tau Ceti `TauCeti.Toric.Fan`,
`TauCeti.Toric.stanleyReisnerIdeal` (a Check); Mathlib `AddMonoidAlgebra`.

### 3.2 Fan structures and integral tropical manifolds

An *integral polyhedral complex* P is gluing data for integral convex polyhedra, possibly unbounded,
each with at least one vertex: a line or a half-plane is not a cell. It is a functor from a category
P to the category of integral convex polyhedra with integral affine isomorphisms onto faces. Every
face of a polyhedron in its image is again in its image, and there is at most one morphism between
two objects. Its support B is the colimit of the polyhedra as topological spaces, and the objects
are the cells (Gross–Siebert, *From real affine geometry to complex geometry* (GS-F below), §1.1,
where the vertex is required). When B is Hausdorff and the cells embed in B as a locally finite
family any two of which meet in the empty set or in a single common face, P is a
*PolyhedralGluing* of ScatteringDiagrams §1.5 whose cells are integral. The condition of at most
one morphism is weaker: in the circle made of two segments (4.2, Checks) the two edges meet in both
vertices. When P has finitely many cells, all bounded, and every face of a cell is the image of
exactly one cell, P is a lattice polytopal complex of ConeComplexesAndSubdivisions §9.1, each cell
with the lattice of integral points of its affine span; the circle of two segments is that
section's example of one without the intersection property. For a cell τ, `U_τ` is the open
star, the union of the interiors of the cells containing τ, and `Λ_τ` is the lattice of integral
tangent vectors of τ.

- A *fan structure along τ* is a continuous map `S_τ : U_τ → ℝ^k` such that the cones
  `ℝ_(≥0) S_τ(σ ∩ U_τ)`, over the cells `σ ⊇ τ`, form a finite fan `Σ_τ`, the zero set of `S_τ` is
  `Int τ`, and on `Int σ`, for each such σ, `S_τ` is integral affine and its linear part maps `Λ_σ`
  onto `W ∩ ℤ^k`, W being the image of `Λ_(σ,ℝ)`. Fan structures that differ by an element of
  `GL(k, ℤ)` acting on `ℝ^k` are called equivalent. For `σ ⊇ τ`, the fan structure along σ induced
  by `S_τ` is the composite of `U_σ ⊆ U_τ`, `S_τ` and the quotient by the span of `S_τ(Int σ)`. It
  is well defined up to equivalence (GS-F, Definition 1.1 and the paragraph after it).
- An *integral tropical manifold* of dimension n is an integral polyhedral complex P whose support B
  is a topological n-manifold, with a fan structure `S_τ : U_τ → ℝ^(codim τ)` along every cell τ
  whose fan `Σ_τ` is complete, such that for `τ ⊆ σ` the fan structure along σ induced by `S_τ`
  is equivalent to `S_σ` (Chan–Leung–Ma, Definition 2.2, after GS-F, Definition 1.2). B then has no
  boundary.
- *With boundary.* GS-F, Definition 1.2, gives the general form, of which the one above is the case
  `∂B = ∅`. P is countable and has a fan structure `S_v : U_v → ℝⁿ` at each vertex v, satisfying two
  conditions. First, `|Σ_v|` is convex with nonempty interior. Second, for vertices v, w of a cell τ,
  the fan structures along τ induced by `S_v` and `S_w` are equivalent. B is then a topological
  n-manifold with boundary. Positivity, monodromy polytopes and simplicity (3.3–3.7) are stated in
  this generality.
- B carries an integral affine structure outside a closed discriminant Δ of codimension two (GS-F,
  §1.1, the discussion after Definition 1.2). For bounded cells, the canonical choice puts a point
  `a_τ` at the barycenter of each cell τ. Then Δ is the union of the simplices
  `conv{a_(τ₁), …, a_(τ_(n−1))}` over the chains `τ₁ ⊊ ⋯ ⊊ τ_(n−1)` with `dim τ_i = i`: a union of
  cells of the barycentric subdivision. The charts are the polyhedral structures of the maximal cells
  and the fan structures at the vertices; the components of `ρ ∖ Δ`, for a codimension-one cell ρ,
  correspond to the vertices of ρ. GS-F also allows a more general choice of the points `a_τ`, which
  this section allows.

The integral tangent vectors of the charts form a local system Λ on `B ∖ Δ`, whose transition maps
are the linear parts of the chart changes and along which tangent vectors are transported (GS-F,
§1.1, the discussion after Definition 1.2). On `B ∖ (Δ ∪ ∂B)` the charts make a charted space for
Tau Ceti's `TauCeti.Toric.integralAffineGroupoid` of `ℤⁿ ⊆ ℝⁿ`, and these transition maps are
`TauCeti.Toric.tangentLatticeChange`. When P is a *PolyhedralGluing* as above, `(P, Δ)` with these
charts is an *IntegralAffinePolyhedralBase* of ScatteringDiagrams §1.5, Λ and its holonomy are that
section's, and across each interior codimension-one cell the linear parts of the chart changes are
facet maps in the sense of ScatteringDiagrams §1.6.

**Checks.**

- Let `Ξ ⊆ M_ℝ` be a reflexive polytope (0 its unique interior lattice point), `B = ∂Ξ` and P its
  proper faces. The fan structure at a vertex v is the projection `M_ℝ → M_ℝ/ℝv`. Its fan, the
  projection of the cones over the faces containing v, is the normal fan of the facet of the polar
  polytope `Ξ^*` dual to v (ConeComplexesAndSubdivisions §7.1's convention: the face fan of Ξ is the
  normal fan of `Ξ^*`, and the star of a ray is the normal fan of the dual face). This is a compact
  integral tropical manifold homeomorphic to the sphere `S^(n−1)` (Gross–Siebert, *Mirror symmetry
  via logarithmic degeneration data I* (GS I below), Example 1.18, integral for reflexive Ξ, and
  Example 1.53).
- `ℝⁿ` with the decomposition into the integer translates of `[0, 1]ⁿ`, with the fan structure at
  each vertex v the translation by `−v`, whose fan is that of `(ℙ¹)ⁿ`. This is an integral tropical
  manifold on which the affine structure is the standard one, with no monodromy (3.3).
- Equivalent fan structures induce the same affine charts up to integral linear maps, so the affine
  structure depends only on the equivalence classes of the `S_τ`.
- For `∂B = ∅` the two forms agree. Given the form along every cell, the vertex fans are complete,
  hence convex. Conversely, a cell τ has a vertex v, the fan structure along τ induced by `S_v`
  serves as `S_τ`, and the quotient of the star of a cone of a complete fan is complete.
- The vertex is needed for this. The line ℝ as a single cell, with the fan structure `ℝ → ℝ⁰`
  whose fan `{0}` is complete, would be an integral tropical manifold in the first form with no
  vertex, where Layer 4 builds its charts `V(v)`. On `ℝ³` with the cells `ℝ × K`, K a cone of the
  fan of `ℙ¹ × ℙ¹`, the projection `(t, x, y) ↦ (x, y)` and its composite with the map
  equal to the identity on `x ≥ 0` and to `(x, y) ↦ (x, y − x)` on `x ≤ 0` would be fan structures
  along the line `ℝ × 0` with the fans of `ℙ¹ × ℙ¹` and of the Hirzebruch surface `F₁` (rays `e₁`,
  `e₂`, `−e₁ + e₂`, `−e₂`, only one pair of them opposite), so not equivalent; both induce the fan
  of `ℙ¹` along each of the four half-planes, and the form with boundary, having no vertex to carry
  data, would not tell them apart.
- Non-example for the form with boundary: three unit squares around the origin of `ℝ²`, the cells of
  an L-shaped region. At the origin `|Σ_v|` is the union of three quadrants, which is not convex, so
  the first condition fails, although B is a topological surface with boundary.

*Needs:* ScatteringDiagrams §§1.1, 1.5 and 1.6; ConeComplexesAndSubdivisions §§7.1 and 9.1; Tau Ceti
`TauCeti.Toric.Fan`, `TauCeti.Toric.integralAffineGroupoid`, `TauCeti.Toric.tangentLatticeChange`.

### 3.3 Local monodromy of an integral tropical manifold

Let `(B, P)` be an integral tropical manifold of dimension n. For a bounded edge ω with vertices
`v₊`, `v₋`, and a codimension-one cell `ρ ⊇ ω` not in `∂B`, contained in the maximal cells `σ₊` and
`σ₋`, the chart changes `v₊ → σ₊ → v₋ → σ₋ → v₊` define `T_ωρ ∈ SL(Λ_(v₊))`. It has the form
`T_ωρ(m) = m + κ_ωρ ⟨m, ď_ρ⟩ d_ω`. Here `d_ω ∈ Λ_ω` is primitive and points from `v₊` to `v₋`,
`ď_ρ ∈ Λ_ρ^⊥` is primitive and positive on `σ₊`, and the integer `κ_ωρ` does not depend on the
choices of `v_±` and `σ_±` (GS-F, (1.1), from GS I §1.5).

- For two vertices v, v′ of such a ρ, the analogous chart change has the form
  `m ↦ m + ⟨m, ď_ρ⟩ m^ρ_(vv′)` with `m^ρ_(vv′) ∈ Λ_ρ`, and `m^ρ_(v₊v₋) = κ_ωρ d_ω` (GS-F, (1.2)).
- Dually, for an edge ω and maximal cells σ, σ′ containing ω, the chart change through σ and σ′ is
  `m ↦ m + ⟨m, n^(σσ′)_ω⟩ d_ω` with `n^(σσ′)_ω ∈ Λ_ω^⊥` (Chan–Leung–Ma, (2.1)).
- *Additivity.* `m^ρ_(vv″) = m^ρ_(vv′) + m^ρ_(v′v″)` and `n^(σσ″)_ω = n^(σσ′)_ω + n^(σ′σ″)_ω`. The
  loop through v″ is homotopic, away from Δ, to the loop through v′ followed by the transported loop
  from v′ to v″. The transvections `m ↦ m + ⟨m, ď_ρ⟩ a` with `a ∈ Λ_ρ` commute and compose by adding
  a, because `⟨a, ď_ρ⟩ = 0`. In particular `m^ρ_(v′v) = −m^ρ_(vv′)`.
- These transformations are holonomies of the local system Λ of 3.2 along loops around Δ. When P
  is a *PolyhedralGluing* (3.2), Λ is the tangent lattice local system of ScatteringDiagrams §1.5.

**Checks.**

- If the affine structure extends over B (`Δ` can be taken empty, as for the cubes of 3.2), all
  `T_ωρ` are trivial, so every `κ_ωρ`, `m^ρ_(vv′)` and `n^(σσ′)_ω` is 0.
- The focus-focus base of ScatteringDiagrams §6.3: `B = ℝ²`, `Δ = {0}`, with the slab `u = 0`
  subdivided by the vertices `v₊ = (0, 1)` and `v₋ = (0, −1)`, and ρ the segment between them. The
  facet map is the identity below the origin and `T(u, v) = (u, v − u)` above. Following
  `v₊ → σ₊ = {u > 0} → v₋ → σ₋ = {u < 0} → v₊` transports a vector m to `T(m)`. With
  `d_ω = (0, −1)` and `ď_ρ = du` this is `m + κ⟨m, ď_ρ⟩ d_ω` with `κ_ωρ = 1`.
- `m^ρ_(v₊v₋) = κ_ωρ d_ω`, so `m^ρ_(v₊v₋)` vanishes exactly when `κ_ωρ` does.

*Needs:* 3.2; ScatteringDiagrams §§1.5 and 6.3.

### 3.4 Multivalued piecewise linear functions and polarizations

Let `(B, P)` be an integral tropical manifold. A *piecewise integral affine function* on an open
`U ⊆ B` is a continuous function that is integral affine on `U ∩ Int σ` for maximal cells σ, and that
on `U ∩ U_τ` has the form `ψ + S_τ^*(φ̄)`, for every cell τ. Here ψ is integral affine and `φ̄` is
piecewise linear on the fan `Σ_τ`. They form the sheaf `PL_P`, which contains the sheaf `Aff` of
integral affine functions. The quotient `MPL_P = PL_P/Aff` is the sheaf of *multivalued piecewise
linear functions* (GS I, Definitions 1.43–1.46; Chan–Leung–Ma, Definitions 2.5–2.6). A global
section φ is *convex* (resp. *strictly convex*) if at every vertex v it has a local representative
`φ_v` on `U_v` with the following property. For each maximal cone σ of `Σ_v`, let `l_σ` be the
affine function agreeing with `φ_v` on σ; then `φ_v ≥ l_σ` near v (resp. `φ_v > l_σ` off σ) (GS I,
Definition 1.47; Chan–Leung–Ma, Definition 2.6). A *polarization* is a strictly convex section φ, and
P is *regular* if one exists (GS I, Definition 1.48). `(B, P, φ)` is then a polarized integral
tropical manifold.

- Convex sections form a submonoid of `H⁰(B, MPL_P)` under addition, and integral affine functions
  give the zero section.
- At a vertex v the support `|Σ_v|` is convex (3.2), and φ is convex at v exactly when `φ_v` is
  `ConvexOn` `|Σ_v|`, that is, the maximum of the `l_σ` there (Conventions). On a complete `Σ_v` this
  is absolute convexity in the sense of ConeComplexesAndSubdivisions (its Conventions and §4.1,
  Checks), not its convexity over the complex of `Σ_v` (§4.1), which `min(0, x)` has on the fan of
  ℙ¹.
- *Additive form.* If `φ_v` is strictly convex, then for `m, m′ ∈ |Σ_v|`,
  `φ_v(m + m′) = φ_v(m) + φ_v(m′)` exactly when m and m′ lie in a common cone of `Σ_v`. Route: on a
  common maximal cone σ, `φ_v = l_σ` is linear. Conversely, for a maximal cone σ containing `m + m′`
  (it lies in the convex support), `φ_v(m + m′) = l_σ(m) + l_σ(m′) ≤ φ_v(m) + φ_v(m′)`, with
  equality only if `φ_v = l_σ` at m and at m′, which strict convexity allows only on σ. This is the
  route of ConeComplexesAndSubdivisions §4.1's additive form, run on the whole convex support.
  Witness: `max(0, 1) + max(0, −1) = 1 ≠ 0 = max(0, 0)`, and 1, −1 lie in no common cone.
- *On lattice points.* An integral local representative is determined by its values on the lattice
  points of `|Σ_v|`, and there strict convexity reads as `IsStrictlyConvexOnFan`, the form
  `Suggested.lean` uses: the function agrees on each cone with an additive map to ℤ, and for each
  maximal cone σ it exceeds every additive map agreeing with it on σ at the lattice points of the
  support outside σ. The additive form holds in this form for every finite family of convex cones
  any two of which meet in a face of each and whose support is convex, by the same route. When the
  cones are moreover rational polyhedral, each generated by the images of finitely many lattice
  points (as the cones of `Σ_v` are), a maximal cone σ spans the span of the support, and the
  additive map agreeing with the function on σ is unique on the lattice points whose images lie in
  that span. Route: the cones of full dimension in that span cover the support, since the others
  are closed and nowhere dense there and the support is the closure of its relative interior; a
  cone covered by finitely many of its faces is one of them, so σ is of full dimension; and such a
  lattice point m is the difference of the lattice points `m + k·m₀` and `k·m₀` of σ, for `m₀` the
  sum of the generators of σ and k large.

**Checks.**

- `B = ℝⁿ` with P the cones of a complete fan Σ, a single vertex 0 and `S₀ = id`. Multivalued
  piecewise linear functions are the piecewise linear functions on Σ modulo linear ones, and the
  strictly convex ones are the strictly convex support functions. These are the functions `−h_P` of
  the full-dimensional lattice polytopes P with normal fan Σ (ConeComplexesAndSubdivisions §7.3),
  that is, the ample torus-invariant line bundles on `X(Σ)`.
- On the fan of `ℙ¹`, `max(0, x)` is strictly convex at 0 (`l = x` on `ℝ_(≥0)`, `l = 0` on
  `ℝ_(≤0)`), while `min(0, x)` is not convex: its linear function on the cone `ℝ_(≤0)` is `l = x`,
  and `min(0, x) = 0 < x = l` at every `x > 0`.
- Globally affine functions give the zero section, and sums of convex sections are convex, since
  the defining inequalities add.
- For a reflexive polytope `Ξ` with B as in 3.2, the piecewise linear function on the face fan
  equal to 1 at every vertex of Ξ gives a strictly convex section (GS I, Example 1.53).
- The uniqueness on lattice points needs rational polyhedral cones. In `ℝ²` with the lattice `ℤ²`,
  the cone `{y > 0} ∪ {0}` and the rays of `e₁` and `−e₁` meet pairwise in the face 0, and their
  support is the closed upper half-plane; the ray of `e₁` is maximal but spans a line, and an
  additive map agreeing with a given one on it is free at `(0, 1)`. For the lattice map
  `ℤ → ℝ²`, `1 ↦ e₁`, the closed cones spanned by `e₁ + e₂` and `−e₁ + e₂`, by `e₁` and `e₁ + e₂`,
  and by `−e₁` and `−e₁ + e₂` have the same support; the first is maximal and spans the plane but
  contains only the lattice point 0, so every additive map agrees with the function on it.

*Needs:* 3.2; ConeComplexesAndSubdivisions §§4.1 and 7.3; ScatteringDiagrams §1.5; Mathlib `ConvexOn`.

### 3.5 Positive integral tropical manifolds

An integral tropical manifold `(B, P)` is *positive* if `κ_ωρ ≥ 0` for every bounded edge ω and
every codimension-one cell `ρ ⊇ ω` not contained in `∂B` (GS-F, Definition 1.4; GS I, Definition
1.54; Chan–Leung–Ma, Definition 2.8). Here `κ_ωρ ∈ ℤ` is the monodromy invariant of 3.3 around the
part of Δ in ρ near ω.

**Checks.**

- If the affine structure has no monodromy, all `κ_ωρ` vanish and `(B, P)` is positive.
- The focus-focus base of 3.3 is positive (`κ = 1`). Running the loop the other way, through `σ₋`
  first, replaces T by `T⁻¹` and exchanges the roles of `σ₊` and `σ₋`, which replaces `ď_ρ` by
  `−ď_ρ`. So κ is unchanged, and positivity does not depend on a choice of orientation.

*Needs:* 3.3.

### 3.6 Monodromy polytopes

Let `(B, P)` be an integral tropical manifold. For a codimension-one cell ρ and a vertex `v₀` of ρ,
the *monodromy polytope* is `Δ(ρ) = conv{m^ρ_(v₀v) : v a vertex of ρ} ⊆ Λ_(ρ,ℝ)`. For a cell
`τ ⊆ ρ` with `v₀ ∈ τ`, `Δ_ρ(τ)` uses only the vertices of τ. Dually, for an edge ω and a maximal cell
`σ₀ ⊇ ω`, `Ď(ω) = conv{n^(σ₀σ)_ω : σ ⊇ ω maximal} ⊆ Λ_ω^⊥`. For a cell `τ ⊇ ω` with `σ₀ ⊇ τ`,
`Ď_ω(τ)` uses only the maximal cells containing τ (GS I, Definition 1.58; GS-F, (1.3);
Chan–Leung–Ma, (2.4)–(2.5)). All of these are lattice polytopes defined up to translation,
independently of `v₀` and `σ₀`. They are of interest in the positive case, where they are the
Newton polytopes of the local monodromy (GS I, Remark 1.59 (1)).

- Changing `v₀` to `v₁` translates `Δ(ρ)` by `−m^ρ_(v₀v₁)`, by the additivity of 3.3:
  `m^ρ_(v₁v) = m^ρ_(v₀v) − m^ρ_(v₀v₁)`. The same holds for `Ď(ω)`.
- If `(B, P)` is positive (3.5), `Δ_ρ(τ)` is a face of `Δ(ρ)` and `Ď_ω(τ)` a face of `Ď(ω)` (GS I,
  Definition 1.58, with Remark 1.59 (1) for the positive case).
- If `(B, P)` is positive, the normal fan of ρ refines the normal fan of `Δ(ρ)` (GS I, Remark 1.59
  (2); Chan–Leung–Ma, §2.2).

**Checks.**

- If there is no monodromy around ρ (all `m^ρ_(vv′) = 0`, which GS-F, Remark 1.5 relates to the
  affine structure extending across ρ), `Δ(ρ)` is a point.
- Changing the base vertex from `v₀` to `v₁` translates `Δ(ρ)` by `−m^ρ_(v₀v₁)`.
- For a segment ρ with vertices `v₀`, `v₁` (so `n = 2`), `Δ(ρ)` is the segment from 0 to
  `m^ρ_(v₀v₁) = κ d_ω`. It is a point exactly when that monodromy vector vanishes, and has lattice
  length `κ` otherwise. For the focus-focus base it is a unit segment.
- Positivity is needed for the face and refinement facts. Let ρ be the lattice hexagon with vertices
  `v₀, …, v₅ = (0, 0), (1, 0), (2, 1), (2, 2), (1, 2), (0, 1)`, and B the two prisms `ρ × [0, 1]` and
  `ρ × [−1, 0]`, an integral tropical manifold with boundary of dimension 3 in the form of 3.2. The
  fan structure at `v_i` is the identity on the upper prism and the shear `m ↦ m + ⟨m, ď_ρ⟩ a_i` on
  the lower one, with `a = 0, (1, 0), (0, −1), 0, (−1, 0), (0, 1)`. Consecutive `a_i` differ by
  multiples of the edge directions, so the induced fan structures along the cells agree, and each
  `|Σ_(v_i)|` is convex because `−a_i` lies in the corner cone of ρ at `v_i`. Then
  `m^ρ_(v₀v_i) = ±a_i`, with `κ = ±(1, −1, 1, 1, −1, 1)` on the six edges, so `(B, P)` is not
  positive, and `Δ(ρ) = conv{±e₁, ±e₂}` is a diamond. The cone of the normal fan of ρ spanned by
  `(1, 0)` and `(0, 1)` contains the ray through `(1, 1)` of the normal fan of the diamond in its
  interior, so there is no refinement. For the edge τ from `(2, 1)` to `(2, 2)`, `Δ_ρ(τ)` is a
  translate of the segment from `(0, −1)` to 0, which runs from a vertex of the diamond to its centre
  and is not a face.

*Needs:* 3.3; 3.5; 3.2 (for the last Check).

### 3.7 Simple and strongly simple integral tropical manifolds

Let `(B, P)` be a positive integral tropical manifold of dimension n. For a cell τ, write `P₁(τ)` for
the edges of τ and `P_(n−1)(τ)` for the codimension-one cells containing τ. `(B, P)` is *simple* if,
for every cell τ, there are disjoint nonempty sets `Ω₁, …, Ω_p ⊆ P₁(τ)` and disjoint nonempty sets
`R₁, …, R_p ⊆ P_(n−1)(τ)` with three properties (Chan–Leung–Ma, Definition 2.9, after GS I,
Definition 1.60).

1. `κ_ωρ ≠ 0` exactly when `ω ∈ Ω_i` and `ρ ∈ R_i` for some i.
2. The monodromy polytopes `Δ_ρ(τ)`, `ρ ∈ R_i`, are independent of ρ up to translation, and so are
   the `Ď_ω(τ)`, `ω ∈ Ω_i`. Call them `Δ_i(τ)` and `Ď_i(τ)`.
3. `conv ⋃_i Δ_i(τ) × {e_i}` in `(Λ_τ ⊕ ℤ^p)_ℝ` and `conv ⋃_i Ď_i(τ) × {e_i}` in
   `(Λ_τ^⊥ ⊕ ℤ^p)_ℝ` are elementary simplices: lattice simplices whose only lattice points are their
   vertices.

When `p = 0`, conditions 2 and 3 are vacuous (GS I, Definition 1.60). `(B, P)` is *strongly simple*
if it is simple and, for every τ, both simplices of condition 3 are standard simplices
(Chan–Leung–Ma, Definition 2.10). Gross and Siebert also use strong simplicity, and Chan–Leung–Ma
take both conditions as standing hypotheses.

- *Comparison with GS I, Definition 1.60.* Gross–Siebert state condition 1 as an implication
  (`κ_ωρ = 0` unless `ω ∈ Ω_i`, `ρ ∈ R_i`), allow empty sets, and impose the condition for
  `1 ≤ dim τ ≤ n − 1`. The two definitions are equivalent. Dropping each index i with `κ_ωρ = 0` on
  `Ω_i × R_i` keeps conditions 2 and 3, since a face of an elementary simplex is elementary, and
  makes the implication an equivalence with nonempty sets (GS I, Remark 1.61 (3)). For `dim τ = 0`
  there are no edges in τ, and for `dim τ = n` no codimension-one cell contains τ, so both forces
  `p = 0`.

**Checks.**

- If B has no monodromy (all `κ_ωρ = 0`), `(B, P)` is simple with `p = 0` for every cell.
- The standard simplex `conv(0, e₁, …, e_d)` is elementary, while `2 · conv(0, e₁) = [0, 2]` is not,
  since it contains the lattice point 1.
- In dimension two, take an edge `τ = ω = ρ` with `κ_ωρ = κ ≠ 0`. Then `p = 1`,
  `Δ₁(τ) = [0, κ d_ω]` and `Ď₁(τ) = [0, κ ď_ρ]`, both of lattice length κ. So τ satisfies the
  condition when `κ = 1`, the monodromy polytopes being unit segments, and fails it when `κ = 2`.
  The focus-focus base is simple, and strongly simple.

*Needs:* 3.5; 3.6; ScatteringDiagrams §1.5.

### Examples

The fan rings of the two rays of ℝ, of the four quadrants and of the fan of `ℙⁿ`; the boundary of a
reflexive polytope and the cube decomposition of `ℝⁿ` as integral tropical manifolds; the
focus-focus base with `κ = 1`, positive and simple; a segment of monodromy 2, positive but not
simple.

### Dependencies

§3.1 needs ScatteringDiagrams §1.1 and ToroidalEmbeddings §1.1. §3.2 needs ScatteringDiagrams
§§1.1, 1.5 and 1.6 and ConeComplexesAndSubdivisions §§7.1 and 9.1. §3.3 needs 3.2 and
ScatteringDiagrams §§1.5 and 6.3. §3.4 needs 3.2, ConeComplexesAndSubdivisions §§4.1 and 7.3 and
ScatteringDiagrams §1.5. §3.5 needs 3.3; §3.6 needs 3.3 and 3.5, and 3.2 for a Check; §3.7 needs
3.5, 3.6 and ScatteringDiagrams §1.5.

## Layer 4: Maximally degenerate Calabi–Yau spaces and their smoothings

Throughout this layer k is a field, `(B, P)` is an integral tropical manifold, and for a cell τ and
a vertex `v ∈ τ`, `τ^(−1)Σ_v = {K + Λ_(τ,ℝ) : K the cone of Σ_v of a cell containing τ}` is the
localized fan. It is a fan of convex cones that need not be strictly convex.
`V(τ) = Spec k[τ^(−1)Σ_v]` (3.1) depends on v only up to unique isomorphism, through parallel
transport through the maximal cells containing τ (GS-F, Construction 1.17). For `ω ⊆ τ` there is an
open embedding `V(τ) → V(ω)`.

### 4.1 Open gluing data

For a cell τ, `PM(τ)` is the group of `k^×`-valued functions on the lattice points of `|τ^(−1)Σ_v|`
that restrict to monoid homomorphisms on each maximal cone, compatibly on overlaps. Equivalently, it
is the group of families of homomorphisms `μ_σ : Λ_σ → k^×`, over the maximal cells `σ ⊇ τ`, with
`μ_σ = μ_(σ′)` on `Λ_(σ∩σ′)`. It is the group of toric automorphisms of `V(τ)`, acting by
`z^m ↦ μ_σ(m) z^m` on the component of σ (GS-F, (1.4); Chan–Leung–Ma, §2.3). For `ω ⊆ τ`,
restriction to the maximal cells containing τ gives `PM(ω) → PM(τ)`.

*Open gluing data* are families `s = (s_ωτ)_(ω⊆τ)`, `s_ωτ ∈ PM(τ)`, with `s_ττ = 1` and
`s_ωρ = s_τρ · s_ωτ|_ρ` for `ω ⊆ τ ⊆ ρ` (GS-F, Definition 1.18; Chan–Leung–Ma, Definition 2.13).
Two are *cohomologous* if they differ by a coboundary, `s′_ωτ = t_τ (t_ω|_τ)^(−1) s_ωτ` for a family
`t_τ ∈ PM(τ)`. For `μ ∈ PM(τ)`, a codimension-one cell `ρ ⊇ τ` between maximal cells σ, σ′ and a
vertex `v ∈ τ`, put `D(μ, ρ, v) = μ_σ(m)/μ_(σ′)(m′)`. Here `m′ ∈ Λ_(σ′)` is the parallel
transport through v of an element m of `Λ_σ` whose class in `Λ_σ/Λ_ρ ≅ ℤ` is the generator on the
side of σ′ (GS-F, Definition 1.20, after GS I, Definition 3.25, a quotient of the same kind;
Chan–Leung–Ma, Definition 2.15). The
*lifting condition* imposes compatibility with the monodromy:
`D(s_vτ, ρ, v) = D(s_v′τ, ρ, v′)` whenever `m^ρ_(vv′) = 0`, for all vertices `v, v′ ∈ τ ⊆ ρ`
(Chan–Leung–Ma, Condition 2.16, from Condition (LC) of GS I, Proposition 4.25, where k is
algebraically closed and, for positive `(B, P)`, the condition is equivalent to the existence of a
normalized section of the sheaf `LS⁺_pre` of 4.3).

- Cohomology classes of open gluing data form a group under multiplication.
- `D(μ, ρ, v)` does not depend on the choice of m: changing m by `a ∈ Λ_ρ` changes `m′` by a, and
  `μ_σ(a) = μ_(σ′)(a)`. It does not change when σ and σ′ are exchanged, which replaces m and `m′` by
  `−m′` and `−m`, nor when μ is multiplied by a homomorphism `Λ_v → k^×`, under which m and `m′`
  are one element of `Λ_v` (GS-F, Definition 1.20). Moreover
  `D(μ, ρ, v) = μ(m^ρ_(vv′))^(−1) D(μ, ρ, v′)` (Chan–Leung–Ma, (2.6); GS-F, (1.6)).

**Checks.**

- The trivial family `s_ωτ = 1` is open gluing data, and it satisfies the lifting condition, since
  `D(1, ρ, v) = 1`.
- D is a quotient, not a product. Take `B = ℝ²` with the unit squares, ρ the edge from `(0, 0)` to
  `(1, 0)`, σ the square above it, σ′ the one below, `τ = ρ`, `v = (0, 0)` (no monodromy, so
  `m′ = m`), and `μ_σ(a, b) = μ_(σ′)(a, b) = 2^a` over `k = ℚ`, which agree on `Λ_ρ = ℤ(1, 0)`. For
  `m = (0, −1)` and for `m = (1, −1)` the quotient is `1/1 = 2/2 = 1`, while the product
  `μ_σ(m) μ_(σ′)(m′)` would be 1 and 4, depending on the choice of m.
- For a maximal cell τ, `τ^(−1)Σ_v` is the single vector space `Λ_(τ,ℝ)`, so `PM(τ) = Hom(Λ_τ, k^×)`,
  the torus `V(τ) = Spec k[Λ_τ]`.
- Coboundaries `s_ωτ = t_τ (t_ω|_τ)^(−1)` satisfy the cocycle condition:
  `s_τρ · s_ωτ|_ρ = t_ρ (t_τ|_ρ)^(−1) t_τ|_ρ (t_ω|_ρ)^(−1) = s_ωρ`, and `s_ττ = 1`. Being cohomologous
  is an equivalence relation, the orbit relation of the group of families `(t_τ)`.

*Needs:* 3.1; 3.2; 3.3.

### 4.2 Maximally degenerate Calabi–Yau spaces

For an integral tropical manifold `(B, P)` and open gluing data s, the twisted functor sends a cell
τ to `V(τ)` and an inclusion `ω ⊆ τ` to the composite of `s_ωτ^(−1)` and the open embedding
`V(τ) → V(ω)`. `X₀(B, P, s)` is its colimit as a scheme over k, glued along open embeddings (GS-F,
Construction 1.17; Chan–Leung–Ma, §2.3, where `₀X` is the colimit as a complex analytic space of the
`Spec_an ℂ[τ^(−1)Σ_v]`). That this colimit exists, and that it depends only on the cohomology class
of s, are cited statements (GS I, §2.2 and Proposition 2.32, as recalled in GS-F, Construction 1.17).

- For each cell τ the toric strata of the `V(ω)`, `ω ⊆ τ`, glue to a closed stratum `X_τ`. For
  bounded τ it is the projective toric variety of the polytope τ (Chan–Leung–Ma, Remark 2.14). For
  compact B the irreducible components of `X₀` are the `X_σ`, σ maximal, glued along toric strata as
  P prescribes: `X_σ ∩ X_(σ′)` is the union of the `X_τ`, τ a common face.
- The charts `V(v)`, v a vertex, cover `X₀`, so `X₀` is the gluing (Mathlib
  `AlgebraicGeometry.Scheme.GlueData`) of the `V(v)` along their pairwise intersections.

**Checks.**

- Let `Ξ = conv(e₁, …, e_n, −e₁ − ⋯ − e_n)` be the standard reflexive simplex, B its boundary and
  `s = 1`. At each of the `n + 1` vertices the fan `Σ_v` is the fan of `ℙ^(n−1)`. For `v = e₁` the
  edges go to `e_j − e₁` and `−Σe_i − e₁`, with images `e₂, …, e_n, −(e₂ + ⋯ + e_n)` in
  `ℝⁿ/ℝe₁`. So `V(v) = Spec k[x₁, …, x_n]/(x₁ ⋯ x_n)` (3.1, Checks). The `n + 1` maximal cells are
  unimodular simplices, so the components are copies of `ℙ^(n−1)`, and `X₀` is the union of the
  `n + 1` coordinate hyperplanes of `ℙⁿ`.
- Each irreducible component is the toric variety of a maximal cell, and two components meet along
  the toric strata of their common faces. For B a circle made of `l ≥ 2` unit segments (`l = 1`
  would give two morphisms from the vertex to the edge), `X₀` is a cycle of l rational curves.
- Changing s by a coboundary gives an isomorphic `X₀` (GS I, Proposition 2.32).

*Needs:* 3.1; 3.2; 4.1; Mathlib `AlgebraicGeometry.Scheme.GlueData`.

### 4.3 Slab functions

Let `(B, P)` be a compact, positive and simple integral tropical manifold with open gluing data s
satisfying the lifting condition, and `X₀ = X₀(B, P, s)`. For a codimension-one cell ρ, the normal fan
of ρ refines that of the simplex `Δ(ρ)` (3.6, 3.7), which gives a toric morphism
`κ_ρ : X_ρ → ℙ^(r_ρ)`, `r_ρ = dim Δ(ρ)`. Put `N_ρ = κ_ρ^* O(1)` and
`LS⁺_pre = ⊕_ρ ι_(ρ,*) N_ρ` over the codimension-one cells (Chan–Leung–Ma, §2.4, (2.7)–(2.8), after
GS I §§3–4). On a chart `V(v)` it is trivialised as `⊕_(ρ ∋ v) O_(V_ρ(v))`. A section is a family of
functions `(f_vρ)` on the charts `V(v)` obeying the change-of-vertex formula
`D(s_v′τ, ρ, v′)^(−1) s_v′τ^(−1)(f_v′ρ) = z^(−m^ρ_(vv′)) D(s_vτ, ρ, v)^(−1) s_vτ^(−1)(f_vρ)`
(Chan–Leung–Ma, (2.9)). It is *normalized* if `f_vρ = 1` at the zero-dimensional toric stratum of v.
Let Z be its zero locus in the singular locus of `X₀`. The *slab functions* are the `f_vρ` of a
normalized section that also satisfies the multiplicative condition around codimension-two cells
(Chan–Leung–Ma, (2.10): for τ of codimension two and the cyclically ordered `ρ₁, …, ρ_l ⊇ τ`,
`∏ ď_(ρ_i) ⊗ f_vρ_i = 0 ⊗ 1` in `Λ_v^* ⊗ Γ(V_τ(v) ∖ Z, O^×)`). The log structure on `X₀ ∖ Z`, log
smooth over the standard log point, that such a section determines together with a polarization φ
of `(B, P)` (3.4) is constructed in 4.4 from the local models of φ, for k algebraically closed
(Chan–Leung–Ma, §2.4, (2.11)–(2.13), after GS I §§3–5). That such a section exists and is unique
for k algebraically closed and compact, positive and simple `(B, P)` is a cited statement
(Chan–Leung–Ma, Theorem 2.20, over ℂ, from GS I, Theorem 5.2, over an algebraically closed field).

**Checks.**

- If B has no monodromy, every `Δ(ρ)` is a point, `r_ρ = 0`, `N_ρ` is trivial and `f_vρ = 1` is the
  normalized section. It satisfies the multiplicative condition, each factor being
  `ď_(ρ_i) ⊗ 1 = 0 ⊗ 1`, and Z is empty. The log structure it determines is that of a toric
  degeneration: in the construction of 4.4 all `h_m` may be taken equal to 1, so that there is no
  twist and the local models `Spec k[P_v] → Spec k[q]` give it directly (4.4, Checks).
- The local model `xy = t(1 + w)`, ScatteringDiagrams §4.4's slab algebra
  `S[w^(±1)][X, Y]/(XY − q)` with `q = t(1 + w)` (its §6.3 is the focus-focus case). The singular
  locus is `x = y = 0` and the slab function is `1 + w`. In that algebra w is a unit, the coordinate
  of the open orbit of the stratum `X_ρ`. On the chart `V(v)` of a vertex v of ρ, w extends to the
  coordinate of the line `V_ρ(v) = Spec k[w]`, `w = z^m` with m the primitive tangent vector of ρ
  at v pointing into ρ, and the vertex point is `w = 0`. So `1 + w` is normalized, and
  `Z = {w = −1}`.
- Multiplying all `f_vρ` by a constant c destroys normalization unless `c = 1`: the value at the
  vertex point becomes c.

*Needs:* 3.4; 3.6; 3.7; 4.1; 4.2; CrystallineCohomology §CR.5:log-algebra.1; ScatteringDiagrams
§4.4; ScatteringDiagrams §6.3 (a Check).

### 4.4 Local models of toric degenerations

Let `(B, P, φ)` be a polarized integral tropical manifold. At a vertex v, let `φ_v` be a strictly
convex local representative of φ, `C_v = {(m, h) : m ∈ |Σ_v|, h ≥ φ_v(m)} ⊆ Λ_(v,ℝ) ⊕ ℝ` the cone
over its graph, and `P_v = C_v ∩ (Λ_v ⊕ ℤ)`. The local model of the chart `V(v)` is the toric
morphism `Spec k[P_v] → Spec k[q]`, `q = z^((0,1))`. Its central fibre is
`Spec k[P_v]/(q) ≅ V(v) = Spec k[Σ_v]` (GS-F, the paragraph before Construction 1.17;
Chan–Leung–Ma, §2.4). It is the model at the points of `V(v)` off the zero locus Z of the slab
functions; at the points of Z the model is the one below.

*The log structure of the central fibre.* Now let k be algebraically closed, `(B, P)` compact,
positive and simple, s open gluing data satisfying the lifting condition (4.1), `X₀ = X₀(B, P, s)`,
`(f_vρ)` its slab functions (4.3) and Z their zero locus. For a cell `σ ∋ v`, write `K_vσ` for its
cone in `Σ_v` and `V_σ(v) = Spec k[K_vσ ∩ Λ_v]` for the closed stratum of `V(v)` it gives. The chart
`P_v → k[P_v]`, `p ↦ z^p`, gives `Spec k[P_v]` its toric log structure (ToroidalEmbeddings §1.1),
which restricts to the divisor `V(v) = {q = 0}`. For a lattice point m of `|Σ_v|`, let `V(v)_m` be
the closure of the locus where `z^m` does not vanish: the union of the components `V_σ(v)`, σ
maximal, with `m ∈ K_vσ`. Near a point of `V(v) ∖ Z`, on a Zariski open neighbourhood V in
`V(v) ∖ Z`, choose invertible functions `h_m` on `V ∩ V(v)_m` such that `h_m h_(m′) = h_(m+m′)` on
`V ∩ V(v)_(m+m′)` whenever m and `m′` lie in a common cone of `Σ_v`, and such that for every
codimension-one cell `ρ ∋ v` between maximal cells `σ₊` and `σ₋`

    f_vρ = h_(m₀)² / (h_(m₀−m₊) · h_(m₀+m₊))   on V_ρ(v) ∩ V,

where `m₊ ∈ K_vσ₊ ∩ Λ_v` maps to a generator of `Λ_v/Λ_ρ ≅ ℤ` and `m₀ ∈ K_vρ ∩ Λ_v` has
`m₀ − m₊ ∈ K_vσ₋`; the right side does not depend on these choices. The *twisted inclusion*
`V → V(v)` is given by `z^m ↦ h_m z^m`, read as 0 off `V(v)_m`, and the log structure of `X₀†` on V
is the pull-back of the toric log structure of `Spec k[P_v]` along the twisted inclusion followed by
`V(v) ⊆ Spec k[P_v]` (Chan–Leung–Ma, §2.4, (2.11)–(2.13), over ℂ; GS I, the paragraph after
Definition 4.23, for the domains `V(v)_m`). Such `h_m` exist near every point of `X₀ ∖ Z`, two
choices for the same slab functions differ, after shrinking V, by a homomorphism `Λ_v → Γ(V, O^×)`
and give isomorphic log structures, and these log structures glue to a log structure on `X₀ ∖ Z`,
log smooth over the standard log point `Spec(ℕ → k)`, `1 ↦ 0`. These are cited statements (GS I,
Theorem 3.22 and its proof, Theorem 3.27 and Definition 4.24, over an algebraically closed field;
Chan–Leung–Ma, §2.4, which cites GS I, Theorem 3.22, for (2.13)). `X₀†` is `X₀ ∖ Z` with this log
structure, the log structure that the slab functions determine (4.3).

At a point x of Z in the stratum of a cell τ of dimension l, the model is
`Spec k[P_(τ,x)] → Spec k[q]` with `P_(τ,x) = {(m, a₀, …, a_l) ∈ Q_τ ⊕ ℤ^(l+1) : a_i ≥ ψ_(x,i)(m)}`
and `q = z^((0,1,0,…,0))` (Chan–Leung–Ma, (2.16)–(2.17)). Here `ψ_(x,0)` is the local
representative of φ on the normal space `Q_τ`. Write the slab section as `(f_ρ)_ρ`, `f_ρ` a section
of `N_ρ` on `X_ρ` with zero locus `Z_ρ`, so that `Z = ⋃_ρ Z_ρ`, and let `Ω_i, R_i`, `1 ≤ i ≤ p`, be
the data of simplicity (3.7) at τ. For `ρ, ρ′ ∈ R_i` the sets `Z_ρ ∩ X_τ` and `Z_(ρ′) ∩ X_τ` agree;
call this set `Z_(τ,i)` (Chan–Leung–Ma, §2.4, the paragraph before (2.16), from the proof of GS I,
Theorem 5.2). Number the i so that x lies in `Z_(τ,1), …, Z_(τ,r)` and in no other `Z_(τ,i)`. For
`1 ≤ i ≤ r`, `ψ_(x,i)(m) = −inf{⟨m, n⟩ : n ∈ Ď_i(τ)}` is built from the dual monodromy polytopes,
and `ψ_(x,i) = 0` for `r < i ≤ l`. The k-th order thickening is the base change to
`k[q]/(q^(k+1))` with its divisorial log structure: the log structure of the chart `P_v → k[P_v]`
(resp. `P_(τ,x)`), which is the toric log structure of ToroidalEmbeddings §1.1, over
`ℕ → k[q]/(q^(k+1))`, `1 ↦ q`. Near a point of `V(v) ∖ Z`, the pull-back of the 0-th order one
along the twisted inclusion is the log structure of `X₀†` (Chan–Leung–Ma, (2.14)).

- `k[P_v]/(q) ≅ k[Σ_v]`, by the map sending `z^((m, h))` to `z^m` when `h = φ_v(m)` and to 0 when
  `h > φ_v(m)`. A monomial `z^((m, φ_v(m)))` times `z^((m′, φ_v(m′)))` is nonzero modulo q exactly
  when `φ_v(m + m′) = φ_v(m) + φ_v(m′)`. By the additive form of strict convexity (3.4) this holds
  exactly when m and m′ lie in a common cone, which is the product rule of 3.1. A monomial with
  `h > φ_v(m)` is q times the monomial of `(m, h − 1) ∈ P_v`, so the kernel is `(q)`. This is
  `exists_localModel_centralFibre`, stated for every finite family of convex cones any two of which
  meet in a face of each and whose support is convex, with an integral local representative that
  is strictly convex on the lattice points (`IsStrictlyConvexOnFan`, 3.4). There `k[P_v]` is
  `localModelAlgebra`, the subalgebra of the monoid algebra `k[Λ_v ⊕ ℤ]` generated by the monomials
  of `P_v`, and `k[Σ_v]` is `fanRing` (3.1).
- For a vertex not on `∂B`, `P_v` is a toric monoid: on the complete fan `Σ_v` the additive form
  (3.4) gives `φ_v(m) + φ_v(−m) > φ_v(0) = 0` for `m ≠ 0`, since m and −m lie in no common strongly
  convex cone, so `C_v` contains no line.

**Checks.**

- `B = ℝ` with P the unit intervals and φ with slopes 0 and 1 at the vertex 0, so `φ_v = max(0, m)`.
  Then `C_v` is spanned by `(−1, 0)` and `(1, 1)`, which form a basis of `ℤ²`, so `P_v ≅ ℕ²` is
  generated by `x = z^((−1,0))` and `y = z^((1,1))`, and `(0, 1) = (−1, 0) + (1, 1)`. The model is
  `Spec k[x, y, q]/(xy − q) → Spec k[q]`, the standard smoothing of a node, with central fibre
  `k[x, y]/(xy)`, the fan ring of the two rays of ℝ (3.1).
- Over `q ≠ 0`, the model at a vertex not on `∂B` is an algebraic torus. `(0, 1)` lies in the
  interior of `C_v` because `φ_v(0) = 0 < 1`, so inverting q inverts all of `P_v`, and the fibre over
  `q = c ≠ 0` is `Spec k[Λ_v] ≅ 𝔾_mⁿ`. So the generic fibre is smooth there.
- The 0-th order thickening at v is the chart `V(v)` of `X₀` with the restriction of the toric log
  structure of `Spec k[P_v]`. Near a point of `V(v) ∖ Z`, the log structure of `X₀†` is its
  pull-back along the twisted inclusion, and the two agree where all `h_m` can be taken equal to 1.
  At a point x of Z its analogue is `Spec k[P_(τ,x)]/(q)`, to which a neighbourhood of x in `X₀`
  maps by a map twisted in the same way (Chan–Leung–Ma, (2.18)–(2.19)).
- The twist records the slab functions. If B has no monodromy, the slab functions are all 1 (4.3,
  Checks) and `h_m = 1` for all m satisfies the conditions, so `X₀†` is `X₀` with the restrictions of
  the toric log structures of the `Spec k[P_v]`, the log structure of a toric degeneration. If
  `f_vρ = 1 + w` on `V_ρ(v) = Spec k[w]` (4.3, Checks), the conditions force
  `h_(m₀)² = (1 + w) h_(m₀−m₊) h_(m₀+m₊)` on `V_ρ(v) ∩ V`. Since `1 + w` is constant on no nonempty
  open subset of the line, near no point of `V_ρ(v) ∖ Z` can the `h_m` all be 1.

*Needs:* 3.1; 3.4; 3.7; 4.1; 4.2; 4.3; ToroidalEmbeddings §1.1; CrystallineCohomology
§CR.5:log-algebra.1; CrystallineCohomology §CR.5:log-algebra.3; CrystallineCohomology
§CR.5:log-algebra.4.

### Examples

`X₀` of the boundary of the standard reflexive simplex as the coordinate hyperplanes of `ℙⁿ`; the
cycle of rational curves over a circle; the slab function `1 + w` of the focus-focus model; the node
smoothing `xy = q` as the local model of `max(0, m)`.

### Dependencies

§4.1 needs 3.1, 3.2 and 3.3. §4.2 needs 3.1, 3.2, 4.1 and Mathlib's scheme gluing. §4.3 needs 3.4,
3.6, 3.7, 4.1, 4.2, CrystallineCohomology §CR.5:log-algebra.1, ScatteringDiagrams §4.4 and
ScatteringDiagrams §6.3 (a Check). §4.4 needs 3.1, 3.4, 3.7, 4.1, 4.2, 4.3, ToroidalEmbeddings §1.1,
CrystallineCohomology §CR.5:log-algebra.1, CrystallineCohomology §CR.5:log-algebra.3 and
CrystallineCohomology §CR.5:log-algebra.4.

## Layer 5: Logarithmic stacks, log curves and tropicalization

### 5.1 Log structures on algebraic stacks

Let `Log` be the category fibred over schemes whose objects over T are fine log structures on T and
whose arrows are the strict morphisms. A *log structure* on an algebraic stack `𝔛`
(SchemeAndStackFoundations §1.19) is a morphism of fibred categories `𝔛 → Log` over schemes. It
assigns to each scheme T and object of `𝔛(T)` a fine log structure on T, with isomorphisms
identifying it with the strict pullback along every morphism `T′ → T`, compatibly with composition
(Olsson, *Logarithmic geometry and algebraic stacks*, Definition 5.1 and Corollary 5.8, as recalled
in Gross–Siebert, *Logarithmic Gromov–Witten invariants* (GS13 below), §1.1, the paragraphs after
Definition 1.5; Abramovich–Wise, §1.5). It is fs when every value is fs. A morphism of log stacks
is a morphism of stacks with a morphism of the log structures over it. It is strict when that
morphism is an isomorphism. For a geometric point `x̄` of `𝔛`, given by a geometric point of a smooth
atlas, the characteristic monoid `M̄_(𝔛,x̄)` is the characteristic monoid of the log structure on that
atlas (CrystallineCohomology §CR.5:log-algebra.1). That `Log` is itself an algebraic stack, locally
of finite presentation, is Olsson's theorem, cited (Olsson, §5).

- Fs fibre products of log stacks are formed on atlases from those of CrystallineCohomology
  §CR.5:log-algebra.2, and strict morphisms are stable under base change.
- For a Deligne–Mumford stack the definition agrees with log structures on the small étale site.

**Checks.**

- On a scheme X, a log structure in this sense is a log structure of CrystallineCohomology
  §CR.5:log-algebra.1. It is determined by its value on the object `id_X ∈ X(X)`, since every other
  value is a strict pullback of it.
- `[𝔸¹/𝔾_m]` with the log structure descended from the divisorial log structure of `0 ∈ 𝔸¹` has
  characteristic monoid ℕ at the origin and 0 elsewhere. Morphisms from an fs log scheme X to it
  correspond to the global sections of `M̄_X` (Abramovich–Wise, Proposition 2.2.1, from Olsson,
  Proposition 5.17).
- A morphism of log stacks that is an isomorphism of underlying stacks need not be strict: the
  identity of `𝔸¹` from the divisorial log structure at 0 to the trivial log structure is a log
  morphism that is not strict.

*Needs:* CrystallineCohomology §CR.5:log-algebra.1; CrystallineCohomology §CR.5:log-algebra.2;
SchemeAndStackFoundations §§1.18 and 1.19.

### 5.2 Artin fans

For a toric monoid P, the *Artin cone* `𝒜_P = [A_P/T_P]` is the quotient of the affine toric log
scheme `A_P = Spec ℤ[P]` of ToroidalEmbeddings §1.1 by its torus `T_P = Spec ℤ[P^gp]`, with the
descended log structure (Abramovich–Wise, Definition 2.2.3). It is the toric stack of 1.1 of the
stacky fan `(σ_P, L_P → 0)`, for which `G_β = T_(L_P)` is the whole torus. An *Artin fan* over a
field k is a log algebraic stack over k with a strict, representable, étale cover by the Artin cones
`𝒜_P ⊗ k` (Abramovich–Wise, Definition 2.3.2 (1), over their field). For an fs log scheme X that is
log smooth over k with the trivial log structure, the morphism from X to `Log_k = Log × Spec k`, the
restriction of `Log` (5.1) to k-schemes, is smooth, and the *Artin fan of X* is
`𝒜_X = π₀(X/Log_k)`, the stack of relative connected components, with its morphism `X → 𝒜_X`
(Abramovich–Wise, §2.1 and Definition 2.3.2 (2)). It is representable and étale over `Log_k`. When
k is algebraically closed of characteristic zero, the setting of Abramovich–Wise (their §1.7), it
is an Artin fan over k (their Remark 2.3.4, through Lemma 2.3.1); over other fields it need not be
one (Checks).

*Relative Artin fans.* Let k be a field and `X → B` a morphism of fs log schemes over k with a
commutative square of strict morphisms `X → 𝒜_X` over `B → 𝒜_B`, where `𝒜_B` and `𝒜_X` are Artin
fans over k and `𝒜_X` is representable over `Log_k`. The *relative Artin fan* of `X → B`, for that
square, is the fibre product `𝒳 = B ×_(𝒜_B) 𝒜_X`, with its strict morphism `X → 𝒳` over B
(Abramovich–Chen–Gross–Siebert, the opening paragraph of §3, where `𝒜_B` is the Artin fan of B and
which says how such a square is obtained). For B log smooth, with the trivial log structure, over an algebraically closed field k of
characteristic zero, the setting of that paper (its §1.7), `𝒜_B` is the Artin fan of B defined
above. For a log point `B = Spec(Q → k)` with Q a toric monoid, the morphism `B → 𝒜_Q ⊗ k` given by
the identity of Q (first bullet below) is strict, since B maps to the closed point of `𝒜_Q ⊗ k`,
whose characteristic monoid is Q. Over ℤ there is no single closed point: `𝒜_ℕ = [𝔸¹_ℤ/𝔾_m]` has
one, `B𝔾_m` over `𝔽_p`, for each prime p.

- Morphisms of Artin cones `𝒜_P → 𝒜_Q` correspond to monoid homomorphisms `Q → P`. Equivalently,
  morphisms from an fs log scheme X to `𝒜_P` correspond to homomorphisms `P → Γ(X, M̄_X)`
  (Abramovich–Wise, Proposition 2.2.1 and §2.2.1).
- `X → 𝒜_X` is strict and smooth, and its fibres are connected (Abramovich–Wise, Proposition 2.1.5).

**Checks.**

- `[𝔸¹/𝔾_m] = 𝒜_ℕ` is the Artin cone of ℕ. Over k, `𝒜_ℕ ⊗ k` is the Artin fan of `(𝔸¹, 0)`, and of
  `(X, D)` for X smooth and geometrically connected and D a nonempty geometrically connected smooth
  divisor, since in each case the two log strata (D and `X ∖ D`) are geometrically connected.
  Connectedness alone does not do: over ℝ, `D = V(x² + 1)` in `X = 𝔸¹` is connected, but π₀
  commutes with base change (Abramovich–Wise, Proposition 2.1.4), so `𝒜_X ⊗ ℂ` is the Artin fan of
  `𝔸¹_ℂ` with the two points `±i`, which has two closed points, against one for `𝒜_ℕ ⊗ ℂ`.
- `(𝔸²_k, xy = 0)` has Artin fan `𝒜_(ℕ²) ⊗ k = [𝔸²_k/𝔾_(m,k)²]`, its four log strata (the origin,
  the two punctured axes and the complement of the axes) being geometrically connected. The cone
  `Hom(ℕ², ℝ_(≥0))` is the quadrant `Σ_X` of ToroidalEmbeddings §3.4 (its Checks).
- A geometrically connected smooth k-scheme with the trivial log structure maps to the open point
  of `Log_k`, and its Artin fan is `Spec k`. A disconnected one has one point for each component, so
  the Artin fan is not `Spec k`.
- Over ℝ, `X = Spec ℂ` with the trivial log structure is log smooth, and `𝒜_X = Spec ℂ`. It is
  not an Artin fan over ℝ: a strict morphism to it from `𝒜_P ⊗ ℝ` forces trivial characteristic
  monoids, so `P = P^gp` and `𝒜_P ⊗ ℝ = Spec ℝ`, which has no morphism over ℝ to `Spec ℂ`. Over ℂ
  the same construction gives `Spec ℂ`, the Artin cone of 0.
- The node over the standard log point. Let B be `Spec(ℕ → k)`, `1 ↦ 0`, and `X = Spec k[x, y]/(xy)`
  with the log structure of the chart `ℕ² → k[x, y]/(xy)`, `(a, b) ↦ x^a y^b`, over B through the
  diagonal `ℕ → ℕ²`. The square `X → 𝒜_(ℕ²) ⊗ k` over `B → 𝒜_ℕ ⊗ k`, with
  `𝒜_(ℕ²) ⊗ k → 𝒜_ℕ ⊗ k` given by the diagonal, has strict horizontal arrows, and
  `𝒳 = B ×_(𝒜_ℕ ⊗ k) (𝒜_(ℕ²) ⊗ k)` is `[V(xy)/𝔾_m]`, where `𝔾_m` is the kernel of `(s, t) ↦ st`
  acting on `𝔸²_k` with weights `(1, −1)`. It is not the Artin cone `𝒜_(ℕ²) ⊗ k` of the chart: the
  relative Artin fan remembers that the base is a point.

*Needs:* 5.1; 1.1; ToroidalEmbeddings §§1.1 and 3.4; CrystallineCohomology §CR.5:log-algebra.3.

### 5.3 Log curves

A *pre-stable marked log curve* over an fs log scheme W consists of a morphism of fs log schemes
`π : C → W`, integral, log smooth and proper, whose geometric fibres are connected reduced curves,
and sections `x₁, …, x_l` of π, subject to one condition on characteristic sheaves: over the locus
U where π is not critical, `M̄_C|_U ≅ π^(−1)M̄_W ⊕ ⊕_i x_(i,*)ℕ` (GS13, Definition 1.3, with the
ghost sheaves of its Conventions). Here `π^(−1)M̄_W` is the characteristic sheaf of `π^*M_W`. It
is *stable* when the underlying marked curve is stable.

- *Local structure* (F. Kato's theorem, as stated in GS13, Theorem 1.1 and Remark 1.2). Étale
  locally near a geometric point over `w ∈ W`, with `Q = M̄_(W,w)`, C is one of three models over
  `W = Spec A` with chart `σ : Q → A`.
  (i) `Spec A[z]` with chart Q.
  (ii) `Spec A[z]` with chart `Q ⊕ ℕ`, `(q, a) ↦ z^a σ(q)`: a marked point.
  (iii) `Spec A[z, w]/(zw − t)` with chart `Q ⊕_ℕ ℕ²`, where `ℕ → ℕ²` is the diagonal and
  `ℕ → Q`, `1 ↦ ρ_q`, with `ρ_q ≠ 0` and `t = σ(ρ_q)`: a node.
  So `M̄_C` has stalks Q, `Q ⊕ ℕ` and `Q ⊕_ℕ ℕ²` (GS13, Definition 1.5).
- The underlying morphism is flat with nodal fibres (GS13, Remark 1.4 (1)). So the underlying
  marked curve is an n-pointed prestable family in the sense of Tau Ceti
  `TauCeti.AlgebraicGeometry.PointedPrestableFamily`.
- Log curves pull back along morphisms of fs log schemes `W′ → W` by fs fibre product.

AnabelianGeometryAndNonabelianChabauty §3.2, in its subsection on admissible stable log-cover
systems, works with stable log curves of one special kind: stable pointed curves over a standard log
point, with the log structure pulled back from the boundary log structure of the moduli of stable
curves. This section states the general notion, F. Kato's, over an arbitrary fs log scheme.

**Checks.**

- A smooth proper geometrically connected curve over the trivial log point `Spec k`, marked at
  distinct k-points `x₁, …, x_l`, with the divisorial log structure of the marked points, is a
  pre-stable log curve: `U = C`, `π^(−1)M̄_W = 0` and `M̄_C = ⊕_i x_(i,*)ℕ`. Over ℝ, `ℙ¹_ℂ` viewed
  as an ℝ-scheme is smooth, proper and connected, but its geometric fibre is two disjoint projective
  lines, so it is not one. The condition is one on characteristic sheaves: for
  `C = ℙ¹` marked at 0, an isomorphism `M_C ≅ O_C^× ⊕ x_*ℕ` of the log structures themselves would
  give a global section of `M_C` with image 1 in `M̄_(C,0) = ℕ`, a regular function on `ℙ¹` with a
  simple zero at 0 and no other zero, and there is none.
- The node `xy = 0` over the standard log point `Spec(ℕ → k)`, `1 ↦ 0`, with chart
  `ℕ ⊕_ℕ ℕ² = ℕ²`, `(a, b) ↦ x^a y^b`, and `ρ_q = 1`, is a log curve: the parameter t of model
  (iii) is the image of `ρ_q`, which is 0. Its characteristic monoid at the node is `ℕ²`. The
  smoothing `xy = t` lives over `Spec(ℕ → k[t])`, `1 ↦ t`.
- A nodal curve over the trivial log point carries no structure of a log curve, since at a node the
  model (iii) needs `ρ_q ≠ 0` in `Q = 0`.

*Needs:* CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3; Tau Ceti
`TauCeti.AlgebraicGeometry.PointedPrestableFamily`.

### 5.4 The tropicalization of an fs log scheme or stack

Let X be a fine log algebraic stack (5.1). Its *tropicalization* `Σ(X)` is the generalized cone
complex given by a diagram of cones with face morphisms, as in ConeComplexesAndSubdivisions §6.1,
indexed by the *log strata* of X, the maximal connected locally closed subsets on which `M̄_X` is
locally constant. For a log stratum Z with a chosen geometric point `x_Z`, the diagram has the cone
`σ_Z = Hom(M̄_(X,x_Z), ℝ_(≥0))` with all its faces. Its arrows are the face inclusions and the maps
induced by the generization maps `M̄_(X,x̄) → M̄_(X,ȳ)`, for ȳ a generization of x̄, together with
the inverses of those arrows that are isomorphisms. The integral points `Σ(X)(ℤ)` are the images of
the integral points of the cones (Abramovich–Chen–Gross–Siebert (ACGS below), §2.2.1, (2.5), and
Appendix C, Definitions C.2 and C.7; Gross–Siebert, *Intrinsic mirror symmetry*, Basic Setup 1.3
and §2.2.4). The diagram need not be finite: ACGS, Appendix C, impose no finiteness condition on
generalized cone complexes, so as to admit infinitely many log strata. Each cone has finitely many
faces and, between two cones, finitely many face morphisms, since a face morphism is determined by
where it sends the rays. So the diagram is finite, and `Σ(X)` is a generalized cone complex of
ConeComplexesAndSubdivisions §6.1, exactly when X has finitely many log strata. A morphism of fine
log stacks induces a morphism of generalized cone complexes, a continuous map of supports that
lifts locally to a morphism of the diagrams, and `X ↦ Σ(X)` is a functor (ACGS, Propositions C.4
and C.9).

- Monodromy can produce arrows `σ → σ` in `Σ(X)`. The automorphism group of a cone permutes its rays,
  so it is finite (ACGS, §2.2.1).
- For a toroidal scheme with its Zariski log structure, `Σ(X)` is ToroidalEmbeddings §3.4's cone
  complex `Σ_X`. For a log regular pair it is ToroidalEmbeddings §8.1's generalized cone complex.

**Checks.**

- `(𝔸¹, 0)` and the standard log point both have `Σ = ℝ_(≥0)`. A scheme with the trivial log
  structure has one zero cone for each connected component. For the disjoint union of countably
  many copies of `Spec k`, this is an infinite diagram of zero cones: a generalized cone complex in
  the sense of ACGS, Appendix C, and not one of ConeComplexesAndSubdivisions §6.1.
- The plane with the divisorial log structure of a nodal cubic whose node is split, that is, whose
  two tangent directions at the node are defined over its residue field: `y² = x²(x + 1)` over a
  field of characteristic not 2, or any nodal cubic over an algebraically closed field. The node is
  a stratum with cone the quadrant, and the cubic minus the node is a stratum with cone a ray. The
  arrows from the quadrant to itself are the monodromy group of the node acting on `M̄ = ℕ²` (ACGS,
  Appendix C, (C.5) and the paragraph after (C.7)), which is trivial here, since the Galois group
  of the residue field fixes the two branches. The two arrows from the ray onto the two boundary
  rays of the quadrant make `|Σ(X)|` a cone over a circle (ToroidalEmbeddings §8.1, Checks). It is a
  generalized cone complex and not a cone complex.
- The split hypothesis is needed. For `y² = x²(x − 1)` over ℝ the tangent cone at the node is
  `x² + y² = 0`, complex conjugation exchanges the two branches, and the exchange of the two
  boundary rays is an arrow from the quadrant to itself. Then `|Σ(X)|` is the quadrant modulo that
  exchange, a cone over a segment and not over a circle.
- `(𝔸², xy = 0)` has `Σ(X)` the quadrant with its faces.

*Needs:* 5.1; ConeComplexesAndSubdivisions §6.1; ToroidalEmbeddings §§3.4 and 8.1.

### 5.5 Families of tropical maps and their types

Let Σ be a generalized cone complex, given by a diagram of cones as in ConeComplexesAndSubdivisions
§6.1 that need not be finite (5.4), in practice `Σ(X)`, and ω a rational polyhedral cone. A family
uses only the cones and arrows of the diagram. A *family of tropical maps to Σ over ω* consists of
the following data (ACGS, Definitions 2.22 and 2.24).

- A finite connected graph G with vertex genera `g : V(G) → ℕ`, edges and legs. The legs are
  infinite (marked) or finite (punctured).
- Edge lengths `ℓ_E ∈ Hom(ω ∩ N_ω, ℕ) ∖ {0}`: integral linear functions on ω, positive on its
  interior. A punctured leg L has a nonzero, concave, piecewise linear length `ℓ_L : ω → ℝ_(≥0)`
  with rational slopes.
- For each `s ∈ ω`, a map `h_s` from the metric graph `G_s` to Σ, continuous in s and integral
  affine on edges and legs. Equivalently, it is a morphism `h : Γ(G, ℓ) → Σ` of generalized cone
  complexes from the family of metric graphs over ω. On an edge E from v to v′ it has integral slope
  `u_E` and satisfies `h_s(v′) − h_s(v) = ℓ_E(s) u_E`. Legs are infinite rays or, for punctured
  legs, bounded segments of length `ℓ_L(s)`, with slopes `u_L`.

The slopes are the contact orders of the edges and legs. Call Σ *simple* when every cone of Σ maps
injectively to `|Σ|` (ACGS, §2.2.1, the paragraph after Definition 2.22). Since arrows commute with
the maps to `|Σ|`, there is then at most one arrow between two cones, so each vertex v adjacent to
an edge or leg x gives exactly one arrow `σ(v) → σ(x)`, and no cone has a nontrivial automorphism in
Σ. For simple Σ, the *type* `τ = (G, g, σ, u)` of the family records G, the genera, the minimal
cones `σ(x)` of Σ containing the images of the vertices, edges and legs, and the slopes
`u_x ∈ N_(σ(x))` (ACGS, Definition 2.24). In general a *framed type* `(G, g, σ, u, ι)` also records
an arrow `ι_xv : σ(v) → σ(x)` of Σ for each edge or leg x and adjacent vertex v (two at a
self-intersecting node), and the *type* is a framed type up to the action of the product, over the
vertices, edges and legs x, of the automorphism groups of the cones `σ(x)` in Σ, which acts on the
slopes and the arrows (ACGS, Proposition 2.59 and Definition 2.61). For simple Σ the arrows are
determined and the two notions agree. A type forgets the lengths. Restriction to a face `ω′` of ω
on which no punctured-leg length vanishes identically gives a family over `ω′` for the graph
obtained by contracting the edges whose length vanishes on `ω′`, a new vertex taking the genus of the
contracted subgraph (the sum of its genera and its first Betti number). Its cones are faces of those
of τ, and τ has a contraction morphism to its type (ACGS, (2.15), and §2.6 for framed types). Legs
are never contracted, so on a face where a punctured-leg length vanishes the restriction is not a
family; these are the faces that do not arise from generizations of punctured maps (ACGS,
Proposition 2.57 and the remark after it). A homomorphism of cones `ω′ → ω` pulls families back.
When Σ is `N_ℝ` with no cone structure, a single tropical map is a tropical curve in the sense of
GS13, Definition 1.12, with its balancing condition.

**Checks.**

- `Σ = ℝ_(≥0)`, ω a point: a single vertex at 0 with infinite legs of slopes `c_i ≥ 0` is a tropical
  map whose contact orders are the `c_i`.
- `ω = ℝ_(≥0)` and one edge with `ℓ_E(s) = s`, `h(v₁) = 0` and slope 2: then `h_s(v₂) = 2s`. On the
  face `s = 0` the edge is contracted: the restriction is a family over `{0}` with one vertex at 0,
  of genus `g(v₁) + g(v₂)`.
- A punctured leg of slope `−1` in `Σ = ℝ_(≥0)` from a vertex at height `h_s(v) = a(s)` must stop
  before leaving the cone, so its length is at most `a(s)`. An infinite leg of negative slope does
  not exist, which is why negative contact orders need punctures.
- The tropicalization Σ of the plane with a split nodal cubic (5.4, Checks) is not simple: the ray
  has two arrows to the quadrant, onto its two boundary rays, and the quadrant has no automorphism
  in Σ that exchanges them, the node being split, so that the Galois group of its residue field
  fixes the two branches. Take a vertex v mapping to the ray and an edge E from v to a vertex `v′`
  mapping to the interior of the quadrant. The two choices of `ι_Ev` give two framed types with the
  same `(G, g, σ, u)` and not related by automorphisms, so two types: the data `(G, g, σ, u)` do not
  say along which boundary ray `h(v)` enters the edge. For the non-split cubic of 5.4, Checks, the
  exchange s of the two boundary rays is an automorphism of the quadrant in Σ. Applied at E and at
  `v′`, it carries the framed type with `ι_Ev` onto one boundary ray and slope `u_E` to the one
  with `ι_Ev` onto the other and slope `s(u_E)` (ACGS, Definition 2.61 (2)). So for a slope fixed by
  s, `u_E = (1, 1)` in the coordinates given by the two branches, the two framed types are one
  type.

*Needs:* 5.4; ConeComplexesAndSubdivisions §§1.1 and 6.1; TropicalAndBerkovichArithmetic §3.1.

### Examples

`[𝔸¹/𝔾_m]` as a log stack and as the Artin cone of ℕ; the node `xy = 0` as a log curve over the
standard log point; the cone over a circle as the tropicalization of the plane with a split nodal
cubic, and the cone over a segment for a non-split one; a one-edge family of tropical maps to
`ℝ_(≥0)` over `ℝ_(≥0)`.

### Dependencies

§5.1 needs CrystallineCohomology §CR.5:log-algebra.1, CrystallineCohomology §CR.5:log-algebra.2 and
SchemeAndStackFoundations §§1.18 and 1.19. §5.2 needs 5.1, 1.1, ToroidalEmbeddings §§1.1 and 3.4 and
CrystallineCohomology §CR.5:log-algebra.3. §5.3 needs CrystallineCohomology
§§CR.5:log-algebra.1–CR.5:log-algebra.3 and Tau Ceti's pointed prestable families. §5.4 needs 5.1,
ConeComplexesAndSubdivisions §6.1 and ToroidalEmbeddings §§3.4 and 8.1. §5.5 needs 5.4,
ConeComplexesAndSubdivisions §§1.1 and 6.1 and TropicalAndBerkovichArithmetic §3.1.

## Layer 6: Punctured maps and their moduli

### 6.1 Punctured log curves

Let Y be an fs log scheme whose log structure is a sum `M_Y = M ⊕_(O^×) P`. A *puncturing* of Y
along P is a fine sub-log-structure `M_(Y°) ⊆ M ⊕_(O^×) P^gp` containing `M_Y` with the following
property. Its structure map is α on `M_Y`, and every section `(m, p)` of `M_(Y°)` not in
`M ⊕_(O^×) P` has `α(m) = 0`, the structure map being zero on these new sections (ACGS, Definition
2.1). The puncturing is *trivial* if `M_(Y°) = M_Y`. A *punctured curve* over an fs log scheme W is
a log curve `C → W` (5.3) with marked sections `p₁, …, p_n`, and a puncturing `C° → C` along the
divisorial log structure P of the marked points. Here `M_C = M_(C,0) ⊕_(O^×) P`, with `M_(C,0)` the
part from the base and the nodes (ACGS, Definition 2.11). A puncturing is fine but in general
neither log smooth nor saturated, and it allows negative contact orders at punctured points. A
marked point is a punctured point near which the puncturing is trivial.

- Punctured curves pull back along morphisms of fs log schemes `T → W` (ACGS, Definition 2.13).

**Checks.**

- The trivial puncturing `M_(C°) = M_C` recovers the marked log curve.
- Over a log point with trivial log structure (ghost monoid 0) the only puncturing is the trivial
  one. A new section `(m, p)` would need `α(m) = 0` for a unit m (ACGS, Examples 2.12 (1)).
- At a punctured point over a log point with ghost monoid Q, the ghost stalk of `M_(C°)` is a
  submonoid of `Q ⊕ ℤ` containing `Q ⊕ ℕ`.
- Over the standard log point (`Q = ℕ`), the submonoid of `ℕ ⊕ ℤ` generated by `ℕ ⊕ ℕ` and
  `(1, −1)` is the ghost stalk of a nontrivial puncturing. Its section `(1, −1)` has `α = 0` since
  the base part maps to the zero of k.

*Needs:* 5.3; CrystallineCohomology §CR.5:log-algebra.1.

### 6.2 Punctured maps

Let `X → B` be a morphism of fs log schemes or fs log algebraic stacks. A *punctured map* to `X → B`
over an fs log scheme W over B is a punctured curve `(C° → C → W, p)` together with a log morphism
`f : C° → X` over B (ACGS, Definition 2.14). Define a punctured curve at a marking as in 6.1: a fine
sub-log-structure of the groupification of its marking factor joined to the base characteristic,
which allows negative marking components only when their base part maps to zero under the structure
map. The punctured map is *pre-stable* when `M_(C°)` is generated by `M_C` and `f^♭(f^*M_X)` (ACGS,
Definitions 2.6 and 2.15, with Proposition 2.5). It is *stable* when, in addition, its underlying
marked map is stable, that is, a stable map of Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`
on the underlying pointed prestable family (ACGS, Definition 2.15). Its signed contact orders, which
6.3 defines from `f̄^♭`, and its puncture evaluation, the composite of the punctured sections with
f, are invariants of the map, not further data.
The pull-back of a punctured map along `T → W` is formed from the pulled-back punctured curve
(ACGS, Definition 2.14).

- Every punctured map factors uniquely through a pre-stable one with the same underlying map, the
  puncturing generated by `M_C` and the image of `f^*M_X` (ACGS, Proposition 2.5 and Definition 2.6,
  stated for a fine log scheme X; the construction uses only `f^♭ : f^*M_X → M_(C°)`, which a log
  morphism to a log stack also provides).
- Pre-stability and stability are preserved by pull-back.
- The "punctured maps" of SymplecticFieldTheory are pseudoholomorphic curves with punctures
  asymptotic to Reeb orbits, a different notion.

**Checks.**

- With no negative marking elements, that is with the trivial puncturing, a punctured map is an
  ordinary log map from a marked log curve.
- For a target with trivial log structure, `f^*M_X = O^×`, so the generation condition of
  pre-stability forces `M_(C°) = M_C` and removes every superfluous puncturing.
- The (−1)-curve example (ACGS, Example 2.19, on the curve of its Examples 2.12 (2)). Take a smooth
  surface X with the divisorial log structure of a smooth rational curve D with `D² = −1`, the base
  the standard log point `W = Spec(ℕ → k)`, `1 ↦ 0`, and the curve `C = ℙ¹` over W, with one
  punctured point p, whose ghost stalk at p lies in `ℕ ⊕ ℤ`, and `f : C ≅ D`. Setting
  `f̄^♭(1) = (1, −1)` gives a punctured map with contact order −1 at p: the section `(1, −1)` has
  `α = 0` because its base part maps to the zero of k (6.1, Checks). It is not a log map from the
  marked curve: a contact order of −1 needs a nontrivial puncturing (6.3). Over the trivial log
  point there is no such map, the only puncturing there being the trivial one (6.1, Checks).

*Needs:* 6.1; 5.2; Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap`,
`TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`.

### 6.3 Contact orders

Let `f : C° → X` be a punctured or log map over a log point W, and x a marked or punctured point
over a geometric point w. The characteristic monoid `M̄_(C°,x)` lies in `M̄_(W,w) ⊕ ℤ`. Composing
`f̄^♭ : M̄_(X,f(x)) → M̄_(C°,x)` with the projection to ℤ gives the *contact order*
`u_x ∈ Hom(M̄_(X,f(x)), ℤ)` (ACGS, Definition 2.18). It is ℕ-valued at marks and possibly negative at
punctures. At a node the analogous map, read on the two branches, is the slope of the edge of the
tropical map (5.5), defined up to the sign of an orientation of the edge (ACGS, §2.2.1, (2.13)). The
*global contact orders* are the images of the `u_x` in the colimit, over the generizations of
`f(x)`, of the groups `Hom(M̄^gp_(X,η), ℤ)`. They are locally constant in families (ACGS, §2.4).

- For a pre-stable punctured map, the contact order at a point is negative, that is not in
  `Hom(M̄_(X,f(x)), ℕ)`, exactly when the point is a puncture rather than a marked point (ACGS, the
  remark after Definition 2.18).
- The contact orders are the slopes of the legs and edges of the tropicalization of f (5.5).

**Checks.**

- For `𝔸¹` with the divisorial log structure at 0 and a map `z ↦ z^k` near a marked point over 0,
  `f^♭` sends the generator 1 of `M̄_(𝔸¹,0) = ℕ` to `k`, so the contact order is k.
- A mark mapping off the boundary has `M̄_(X,f(x)) = 0` and contact order 0.
- Contact order −1 is allowed at a puncture (the (−1)-curve of 6.2, over the standard log point)
  but not at an ordinary mark, where the ghost stalk is `Q ⊕ ℕ`.

*Needs:* 6.2; 5.4; 5.5; ToroidalEmbeddings §3.2.

### 6.4 Basic monoids and basic punctured maps

Let `(C°/W, p, f)` be a pre-stable punctured map over a fine saturated log point `W = Spec(Q → κ)`,
κ algebraically closed, with type τ (5.5). Here `P_η = M̄_(X,f(η)) = (σ(v_η) ∩ N)^∨` for the generic
point η of each component. When `Σ(X)` is simple, `τ = (G, g, σ, u)` and its *basic monoid* `Q_τ` is
the fs monoid whose dual cone is the cone of tropical maps of type τ,
`{((V_η)_η, (ℓ_q)_q) ∈ ∏_η P_η^∨ × ∏_q ℕ : V_η − V_(η′) = ℓ_q u_q}`, with one vertex position
`V_η` in each prescribed cone and one edge length `ℓ_q` for each node q (ACGS, Proposition 2.32,
(2.16), and Definition 2.33). In general, identifications of the `M̄_(X,f(x))` with the duals of the
cones `σ(x)` choose a framed type `(G, g, σ, u, ι)` representing τ, and `Q_τ` is dual to the cone of
tuples with `ι_qη(V_η) − ι_qη′(V_(η′)) = ℓ_q u_q` in `N_(σ(q))`. It depends on the framed type,
not on τ alone (ACGS, §2.6.4 and Proposition 2.64). The puncture conditions do not enter: the
lengths of the punctured legs are determined by the vertex positions and the contact orders through
pre-stability (ACGS, the proof of Proposition 2.32 and the remark after Definition 2.33). The map is
*basic* if the natural map `Q_τ → Q` is an isomorphism. Equivalently, its family of tropical maps
over `Q^∨_ℝ` is universal among families of its type, framed in general (ACGS, Definition 2.31 and
§2.6.4; GS13, Definition 1.20). A family is basic if it is basic at every geometric point of the
base.

- Basicness is an open condition on the base (ACGS, Proposition 2.34, and §2.6.4 for `Σ(X)` not
  simple).
- If `Σ(X)` is simple, every pre-stable punctured map is the pull-back of a basic one of the same
  type with the same underlying ordinary map, both unique up to unique isomorphism (ACGS,
  Proposition 2.35).
- These two facts are proved under the standing conventions of ACGS, §1.7: schemes over an
  algebraically closed field of characteristic 0, and B a log point `Spec(Q → k)` with Q toric or an
  fs log scheme log smooth over `Spec k`.

**Checks.**

- For a target with trivial log structure and a smooth domain, τ has no edges and every cone
  `σ(v)` is 0, so `Q_τ = 0`, and a map over the trivial log point is basic.
- For a domain with one node and a target with trivial log structure, the only datum is the edge
  length, so `Q_τ = ℕ`, and the basic maps live over the standard log point. A map with this domain
  over `Spec(ℕ² → κ)` is not basic.
- Basicness is preserved by strict base change of the base log point, since the type and Q are
  unchanged.

*Needs:* 5.4; 5.5; 6.2; 6.3.

### 6.5 Logarithmic stable maps

Let X be an fs log scheme over an fs log scheme S. A *log curve over X with base W* is a pre-stable
marked log curve `C/W` (5.3) with a morphism of log schemes `f : C → X` over S. It is a *stable log
map* when, at every geometric point w of W, the underlying map of the marked curve `C_w` is an
ordinary stable map (GS13, Definition 1.6 and the paragraph after it). Morphisms of stable log maps
are cartesian diagrams of log curves with strict base maps, compatible with f and the sections. A
stable log map is *basic* when W carries the basic (minimal) log structure of its type, that is,
when it is basic in the sense of 6.4 with no punctures (GS13, Definition 1.20; Abramovich–Chen,
§2.3, Definition 3.15 and §4, as minimality). Its contact orders at markings and nodes (6.3) record
its tangency with the log boundary. Kim's variant maps instead to expansions of the target, the log
twisted FM-type spaces, with matching contact orders on the two branches of the nodes over the
singular locus (Kim, §§4.1–4.5 and §5.2).

- A stable log map is a punctured map (6.2) with trivial puncturing. If S and X are schemes of
  finite type over a field of characteristic 0, the log structures of S and X and the morphism
  `X → S` are defined on the Zariski site, and X is quasi-projective over S, the standing hypotheses
  of GS13, §1 (its Conventions), every stable log map is the pull-back of a basic one with the same
  underlying stable map (GS13, Proposition 1.24).

**Checks.**

- For X with trivial log structure, a stable map with the canonical log structure of its marked
  curve over the basic log point of its nodes is a stable log map with all contact orders zero.
- For `X = ℙ¹` with the divisorial log structure of `{0}` and `f(z) = z^d` on `ℙ¹` marked at 0, the
  contact order at the marking is d.
- At a marking mapping to a smooth point of a boundary divisor D with local equation t, the contact
  order is the vanishing order of `f^*t` at the marking.

*Needs:* 5.3; 6.3; 6.4; Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`.

### 6.6 Moduli stacks of punctured maps

Let `X → B` be as in 6.2 and `β = (g, ū, A)` discrete data: a genus, labelled marked and punctured
points with global contact orders (6.3), and a curve class A. `M(X/B, β)` is the category fibred in
groupoids over B-schemes whose objects over W are basic stable punctured maps to X over W of type β,
W carrying its basic log structure. Its arrows are cartesian isomorphisms of punctured curves
compatible with the maps, the markings and the log structures (ACGS, Definition 3.8 and (3.3)). It
carries the universal basic log structure and the universal punctured curve. With no punctures it
is the stack of basic stable log maps. When `X → B` has a square of strict morphisms `X → 𝒜_X` over
`B → 𝒜_B` as in 5.2, replacing X by its relative Artin fan `𝒳 = B ×_(𝒜_B) 𝒜_X` (5.2) and stability
by pre-stability gives the analogous stack `𝔐(𝒳/B, β)` (ACGS, Definition 3.8). That these are
Deligne–Mumford, respectively algebraic, stacks locally of finite type over B is a cited statement
(ACGS, Theorem 3.10), proved under the hypotheses at the head of ACGS, §3: schemes over an
algebraically closed field of characteristic 0, `X → B` locally of finite type between separated,
locally Noetherian fs log schemes, X connected, and the square of 5.2.

- The forgetful morphism to the fibred category of underlying stable maps, Tau Ceti
  `TauCeti.AlgebraicGeometry.PrestableMap` with `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`
  and its pull-back functors `TauCeti.AlgebraicGeometry.PrestableMap.pullbackFunctor`, is defined.

**Checks.**

- With trivial log structures on X and B and no punctures, an object over W is a stable map over
  W, the basic log structure being that of the nodes. So `M(X/B, β)` is the fibred category of
  stable maps of genus g and class A, Tau Ceti `TauCeti.AlgebraicGeometry.PrestableMap` with
  `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`.
- Base change of an object over W along `W′ → W` is an object over `W′` (6.2, 6.4), so `M(X/B, β)`
  is fibred in groupoids.

*Needs:* 6.2; 6.3; 6.4; 5.2; SchemeAndStackFoundations §1.18; Tau Ceti
`TauCeti.AlgebraicGeometry.PrestableMap`, `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`,
`TauCeti.AlgebraicGeometry.PrestableMap.pullbackFunctor`.

### Examples

The punctured monoid generated by `ℕ²` and `(1, −1)`; the (−1)-curve with contact order −1; the
basic monoids 0 and ℕ; `z ↦ z^d` with contact order d; the stack of stable maps as the punctured
stack with trivial log structures.

### Dependencies

§6.1 needs 5.3 and CrystallineCohomology §CR.5:log-algebra.1. §6.2 needs 6.1, 5.2 and Tau Ceti's
stable maps. §6.3 needs 6.2, 5.4, 5.5 and ToroidalEmbeddings §3.2. §6.4 needs 5.4, 5.5, 6.2 and 6.3.
§6.5 needs 5.3, 6.3 and 6.4. §6.6 needs 6.2, 6.3, 6.4, 5.2 and SchemeAndStackFoundations §1.18.

## Layer 7: Superforms, supercurrents and δ-forms on tropical spaces

### 7.1 Superforms on open subsets of ℝ^r and on piecewise linear spaces

Let `U ⊆ ℝ^r` be open. A *(p, q)-superform* on U is a smooth section of
`Λ^p(ℝ^r)^* ⊗ Λ^q(ℝ^r)^*`, written `α = Σ_(|I|=p, |J|=q) α_IJ d′x_I ∧ d″x_J`. The algebra of
superforms is the tensor product of the smooth functions with the exterior algebra (Mathlib
`ExteriorAlgebra`) on the symbols `d′x_i`, `d″x_j`, graded by total degree. It has the operators
`d′α = Σ_(I,J,i) ∂_i α_IJ d′x_i ∧ d′x_I ∧ d″x_J` and `d″` likewise (Lagerberg, §1; Gubler, *Forms
and currents*, 2.1–2.2; Chambert-Loir–Ducros, §1). Superforms pull back along affine maps, compatibly
with `d′` and `d″`. Compactly supported `(r, r)`-superforms are integrated with the normalisation of
the Conventions. Under an affine isomorphism F of open subsets of `ℝ^r`,
`∫ F^*α = |det F| ∫ α` (Gubler, *Forms and currents*, 2.4 (1)). On a polyhedron σ, a superform is a
restriction of one on an open neighbourhood, of the dimension of σ in its affine span
(Gubler–Künnemann, §2.2).

On a piecewise linear space X with a sheaf of linear functions L (Mihatsch, §2.1 and Definition
2.25), a smooth `(p, q)`-form is a piecewise smooth form that is locally `x^*α` for a linear map
`x : U → ℝ^r` given by functions of L and a superform α on `ℝ^r` (Mihatsch, Definition 2.27). The
compactly supported forms carry the inductive-limit topology of Mihatsch, the paragraph after
Proposition 2.28. On an open subset of `ℝ^r` it is coefficientwise the topology of Mathlib's test
functions `TestFunction`.

- `d′ ∘ d′ = 0`, `d″ ∘ d″ = 0`, `d′d″ = −d″d′`, and `d′`, `d″` are graded derivations for the total
  degree.
- *Stokes.* `∫ d′β = 0` for compactly supported β of bidegree `(r − 1, r)`, and likewise for `d″`.
  The integrand is a sum of terms `±∂_i β_i`, and `∫ ∂_i g = 0` for compactly supported smooth g
  (Mathlib `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`).
- Smooth partitions of unity exist on paracompact piecewise linear spaces with linear functions
  (Mihatsch, Proposition 2.28).

**Checks.**

- For a function f, `d′d″f = Σ ∂_i∂_j f d′x_i ∧ d″x_j` and
  `d″d′f = Σ ∂_j∂_i f d″x_j ∧ d′x_i = −d′d″f`.
- On ℝ, `∫ φ d′x ∧ d″x = ∫ φ dx`, and for `F(x) = 2x`, `F^*(φ d′x ∧ d″x) = 4 φ(2x) d′x ∧ d″x` has
  integral `2 ∫ φ dx = |det F| ∫ φ dx`.
- Superforms are not differential forms. On ℝ, `d′x ∧ d″x ≠ 0` is a `(1, 1)`-superform, while the
  differential form `dx ∧ dx` is 0.

*Needs:* Mathlib `ExteriorAlgebra`, `TestFunction`, `ContDiff`,
`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`.

### 7.2 Weighted polyhedra, polyhedral currents and balancing

A *weight* on a polyhedron `σ ⊆ ℝ^r`, rational or not, is a Haar measure µ on the dual of its tangent
space, or equivalently a generator of the top exterior power of its tangent space up to sign
(Mihatsch, Definitions 2.7–2.8). For a rational polyhedron and an integer m, the weight m means m
times the lattice-normalised weight. A weighted polyhedron `[σ, µ]` integrates compactly supported
`(d, d)`-forms, `d = dim σ`, against µ (Mihatsch, Definition 2.9 (3)). A *weighted polyhedral set*
or *weighted piecewise linear space* `(X, µ)` is a pure-dimensional one with weights on a locally
finite decomposition, compatible on overlaps (Mihatsch, Definitions 2.10–2.11). A *polyhedral
current* is a locally finite sum `T = Σ_i α_i ∧ [σ_i, µ_i]` of superforms restricted to weighted
polyhedra (Mihatsch, Definition 2.13; Gubler–Künnemann, Definition 2.3). It has *tridegree*
`(p, q, c)` when the `α_i` have bidegree `(p, q)` and the `σ_i` codimension c. Its *polyhedral
derivatives* are `d′_P T = Σ d′α_i ∧ [σ_i, µ_i]` and `d″_P T` likewise; they need not be its
derivatives as a current (Gubler–Künnemann, Definition 2.3 and Remark 2.4 (iii)). T is *balanced*
when, for a polyhedral complex subordinate to T, at every codimension-one face τ and every linear
function φ constant on τ, `Σ_(σ ⊃ τ) ∂_(n_(σ,τ)) φ · α_σ|_τ = 0`. Here `n_(σ,τ)` are the normals
with respect to the weights, `µ_σ = µ_τ ∧ n_(σ,τ)` (Mihatsch, Definition 2.30). A *tropical space*
`(X, µ, L)` is a weighted piecewise linear space with linear functions whose fundamental current
`[X, µ]` has `d′[X, µ] = d″[X, µ] = 0` (Mihatsch, Definition 2.34).

- For rational polyhedra with integer weights, balancing of the integration current of a weighted
  polyhedral complex is the balancing of TropicalAndBerkovichArithmetic §4.4: the sum of the weighted
  primitive normal vectors at each codimension-one face lies in the span of the face.
- An affine isomorphism f carries weights to weights, `f(µ) = |det f| µ` for an automorphism, and
  integration is compatible: `∫_([f(σ), f(µ)]) η = ∫_([σ, µ]) f^*η` (Mihatsch, Definitions 2.7 and
  2.10).

**Checks.**

- The standard tropical line in `ℝ²`, with rays in the directions `−e₁`, `−e₂`, `e₁ + e₂` and
  weights 1, is balanced: `(−1, 0) + (0, −1) + (1, 1) = 0`. The two rays `−e₁`, `−e₂` alone are not,
  their sum being `(−1, −1)`.
- Using a non-primitive normal (say `2(e₁ + e₂)` for the third ray) destroys balancing, matching
  TropicalAndBerkovichArithmetic §4.4's Check.
- For `f(x) = 2x` on ℝ, the image weight of the standard weight is twice the standard weight.

*Needs:* 7.1; TropicalAndBerkovichArithmetic §4.4; ScatteringDiagrams §1.1.

### 7.3 Supercurrents

Let U be an open subset of `ℝ^r` (put `n = r`), or let X be a pure n-dimensional piecewise linear
space with linear functions. A *(p, q)-supercurrent* is a continuous linear functional on compactly
supported smooth superforms of bidegree `(n − p, n − q)`, for the inductive-limit topology on test
forms (7.1) (Lagerberg, §1; Gubler–Künnemann, Definition 3.2; Mihatsch, Definition 2.29 (1)). On U,
choosing the basis `d′x_I ∧ d″x_J`, a supercurrent is a family of distributions in the sense of
Mathlib `Distribution`, one for each pair `(I, J)`. The derivatives are defined by duality,
`(dT)(η) = (−1)^(p+q+1) T(dη)` for `d ∈ {d′, d″}`, and the wedge with a superform by
`(α ∧ T)(η) = (−1)^(deg α · deg T) T(α ∧ η)` (Mihatsch, Definition 2.29 (2)). Pushforward along a
linear map that is proper on the support is dual to pullback, `(f_*T)(η) = T(f^*η)` (Mihatsch, (2.31)).
Integration over a weighted polyhedron is the basic example.

- A polyhedral current of 7.2 is a supercurrent. Its support is the union of the supports of its
  forms on cells (Gubler–Künnemann, Remark 2.4 (i)).
- Leibniz rule: `d(α ∧ T) = dα ∧ T + (−1)^(deg α) α ∧ dT` (Mihatsch, (2.30)), and `d` commutes with
  pushforward.

**Checks.**

- A superform α of bidegree `(p, q)` defines the supercurrent `[α](η) = ∫ α ∧ η`, and
  `d′[α] = [d′α]`. By Stokes (7.1),
  `∫ α ∧ d′η = (−1)^(deg α + 1) ∫ d′α ∧ η`, so
  `(d′[α])(η) = (−1)^(deg α + 1) ∫ α ∧ d′η = ∫ d′α ∧ η`. The opposite sign convention
  `(dT)(η) = (−1)^(deg T) T(dη)` would give `d′[α] = −[d′α]`.
- Integration over a k-dimensional weighted polyhedron `[σ, µ]` in `ℝ^r` is an
  `(r − k, r − k)`-supercurrent. For `σ = ℝ^r` with weight 1 it is `[1]`.
- `d′d′ = 0`, `d″d″ = 0` and `d′d″ = −d″d′` hold for supercurrents because they hold for
  superforms.
- The half-line `[ℝ_(≥0), 1]` in ℝ has `(d′[ℝ_(≥0)])(g d″x) = −∫₀^∞ g′ dx = g(0)`: a current of
  bidegree `(1, 0)` supported at the endpoint.

*Needs:* 7.1; 7.2; Mathlib `TestFunction`, `Distribution`.

### 7.4 δ-forms on tropical spaces

On an open subset of `ℝ^r`, a *δ-form* is a polyhedral supercurrent (7.2: a locally finite sum of
superforms times integration currents of weighted polyhedra) whose derivatives `d′` and `d″`, as
supercurrents, are again polyhedral. Equivalently, it is balanced at every codimension-one cell
(Mihatsch, §1.1, the definition of `B(ℝ^r)`, with Definition 2.30 and Proposition 2.32). Over a
relatively compact open subset, finitely many terms suffice. A δ-form has a *tridegree* `(p, q, c)`
(superform bidegree, polyhedral codimension) and a bidegree `(p + c, q + c)` as a supercurrent.
δ-forms on a tropical space `(X, µ, L)` are polyhedral currents that are locally `f^⋆γ` for a linear
map `f : X → ℝ^r` and a δ-form γ on `ℝ^r`. Here `f^⋆γ` is the pullback characterised by the
projection formula `g_*((f^⋆γ)|_K) = g_*[K] ∧ p^*γ` on compact polyhedral sets K, for every
refinement `f = p ∘ g` with finite fibres (Mihatsch, Proposition 2.38 and Definition 2.41). They form
a trigraded sheaf of algebras containing the smooth superforms, with derivatives `d′`, `d″`,
polyhedral derivatives `d′_P`, `d″_P` and boundary derivatives `∂′ = d′_P − d′`, `∂″ = d″_P − d″`
(Mihatsch, Definition 2.41 (3)). Gubler–Künnemann's δ-preforms (Definition 2.9) are δ-forms on `ℝ^r`
in this sense: they are polyhedral currents whose derivatives are their polyhedral derivatives
(Gubler–Künnemann, Proposition 2.18), hence polyhedral, so they are balanced (Mihatsch,
Proposition 2.32). The papers' Euclidean case is the tropical space `ℝ^r` with its standard
weight and affine functions.

- `f^⋆` commutes with `d′`, `d″`, `d′_P` and `d″_P` (Mihatsch, Proposition 2.39).
- The δ-forms of tridegree `(p, q, 0)` on `ℝ^r` are the piecewise smooth forms (Mihatsch, Example 2.45
  (1)).

**Checks.**

- Smooth superforms are δ-forms of tridegree `(p, q, 0)`.
- The integration current of the standard tropical line in `ℝ²` (rays `−e₁`, `−e₂`, `e₁ + e₂`,
  weights 1) is balanced, hence a δ-form of tridegree `(0, 0, 1)`. The two rays `−e₁`, `−e₂` alone
  are not balanced and give no δ-form.
- `[σ] ∧ α`, for σ of codimension c and α of bidegree `(p, q)`, has bidegree `(p + c, q + c)`.
- The half-line `[ℝ_(≥0), 1]` in ℝ is not a δ-form. Its `d′` (7.3, Checks) has bidegree `(1, 0)` and
  is supported at a point, while a polyhedral current supported at a point of ℝ has bidegree at
  least `(1, 1)`.

*Needs:* 7.2; 7.3; TropicalAndBerkovichArithmetic §4.4.

### 7.5 The wedge product of δ-forms

The wedge product of δ-forms is the graded-commutative bilinear product extending the wedge product
of superforms and the stable intersection of weighted polyhedra. On `ℝ^r`, for rational polyhedra
with integer weights,
`(α ∧ [σ, µ_σ]) ∧ (β ∧ [τ, µ_τ]) = lim_(v→0) α ∧ β ∧ [σ ∩ (τ + v)]` for small generic v. The
intersection weight is the lattice index from `0 → N_σ ∩ N_τ → N_σ ⊕ N_τ → ℤ^r`, the index of
`N_σ + N_τ` in `ℤ^r` when σ and τ meet transversally (Jensen–Yu, Definition 2.4 and Proposition 2.7,
for stable intersection; Gubler–Künnemann, §2, and Mihatsch, §1.1, for δ-forms). It is compatible
with pullback along affine maps. On a tropical space it is glued from charts:
`ω₁ ∧ ω₂ = (f₁, f₂)^⋆(p₁^*γ₁ ∧ p₂^*γ₂)` for `ω_i = f_i^⋆γ_i` (Mihatsch, Definition 2.41 (4) and
Proposition 2.40). Through 8.1 it extends to δ-forms on Berkovich analytic spaces.

- The product is associative and graded commutative, satisfies the Leibniz rule for `d′` and `d″`,
  and is trigraded: tridegrees add.

**Checks.**

- With `σ = τ = ℝ^r` of weight 1 it is the wedge product of superforms.
- Lines in `ℝ²` through 0 with directions `(1, 0)` and `(1, 2)`, weights 1, meet stably in a point
  of weight `|det((1, 0), (1, 2))| = 2`, the index of `ℤ(1, 0) + ℤ(1, 2)` in `ℤ²`.
- The stable self-intersection of the standard tropical line is a single point of weight 1. For
  generic v, `L ∩ (L + v)` is one point, where two rays of primitive directions among `−e₁`, `−e₂`,
  `e₁ + e₂` cross with `|det| = 1`: the tropical Bézout count `1 · 1`.

*Needs:* 7.4.

### Examples

`d′x ∧ d″x` on ℝ; the supercurrent of the half-line and its boundary; the tropical line as a δ-form;
the stable intersections of weight 2 and of weight 1.

### Dependencies

§7.1 needs Mathlib only. §7.2 needs 7.1, TropicalAndBerkovichArithmetic §4.4 and ScatteringDiagrams
§1.1. §7.3 needs 7.1 and 7.2. §7.4 needs 7.2, 7.3 and TropicalAndBerkovichArithmetic §4.4. §7.5
needs 7.4.

## Layer 8: δ-forms on Berkovich spaces and skeleta

### 8.1 δ-forms on Berkovich analytic spaces

Let k be a complete non-archimedean field and X a good, Hausdorff k-analytic space, purely of
dimension n, with `∂X = ∅`. For an open `U ⊆ X` and toric coordinates `f : U → 𝔾_m^(r,an)`, the
tropicalization `t_f = trop ∘ f` maps to `ℝ^r` (TropicalAndBerkovichArithmetic §4.1). The
*skeleton of f* is a subset `Σ(U, f)` of U, not of `ℝ^r`: the n-dimensional locus of the closed set
of points `x ∈ U` at which the graded reductions of `f₁, …, f_r` generate a graded field of
transcendence degree n over the graded residue field of k (Mihatsch, (3.3)–(3.5) and Definition 3.8
(1), after Ducros). For a compact analytic domain `V ⊆ U`, `t_f` maps `Σ(V, f)` onto the
n-dimensional locus of the tropicalization `t_f(V)` (Mihatsch, (3.8)). With the weights given by
the tropical multiplicities and the linear functions generated by the components of `t_f`,
`Σ(U, f)` is an n-dimensional tropical space (Mihatsch, Definitions 3.4 and 3.8, Theorem 3.5 and
Corollary 3.11 (2), following Chambert-Loir–Ducros). A
*skeleton in X* is a locally closed subset `Σ ⊆ X` that is locally a closed piecewise linear subspace
of some `Σ(U, f)`. It need carry no tropical-space structure, but the pullback `t_g^⋆(γ)` of a δ-form
γ along toric coordinates g restricts to it (Mihatsch, §4.1, the paragraph before Definition 4.2, and
(4.4)). A *δ-form* on X is a family `(ω_Σ)` of polyhedral currents on all skeletons Σ in X with
two properties. First, `ω_Σ = ω_(Σ′)|_Σ` for `Σ ⊆ Σ′`. Second, every point has a neighbourhood U,
toric coordinates f on U and a δ-form γ on `ℝ^r` with `ω_Σ = t_f^⋆(γ)|_Σ` for every `Σ ⊆ U`
(Mihatsch, Definition 4.2). They form a trigraded sheaf of algebras `B_X` with `d′`, `d″` and
wedge product computed in charts (7.4, 7.5). It contains the smooth forms of Chambert-Loir–Ducros
(Gubler, *Forms and currents*, §§4–5 for analytifications of varieties and §7 for analytic
spaces), and its tridegree `(p, q, 0)` part is the sheaf of piecewise smooth forms (Mihatsch,
Proposition 4.7). For the analytification of an algebraic variety over an
algebraically closed, non-trivially valued field (TropicalAndBerkovichArithmetic §0.22),
Gubler–Künnemann construct δ-forms from tropical charts (Definitions 4.4 and 4.13). Mihatsch
mentions, without formal proof, an injective map from their sheaf of δ-forms to `B_X` under these
hypotheses, sending the δ-form of a δ-preform γ on a tropical chart f to `t_f^⋆(γ)` (Mihatsch, §1.3
and §4.2).

- Pullback along morphisms of pure-dimensional analytic spaces (Mihatsch, Theorem 4.5), compatible
  with `d′`, `d″` and the wedge product.

**Checks.**

- On `𝔾_m^an` with the coordinate t, `trop^*γ` is a δ-form for every δ-form γ on ℝ. For γ smooth
  (tridegree `(p, q, 0)`) it is a smooth form of Chambert-Loir–Ducros.
- Smooth forms are the δ-forms that are locally `t_f^⋆` of smooth superforms. A piecewise smooth
  function on ℝ, such as `max(0, x)`, pulls back to a δ-form of tridegree `(0, 0, 0)` that is not
  smooth.
- The skeleton of f lies in X, not in `ℝ^r`. For `X = 𝔸¹ ∖ {0, 1}` and `f = x(x − 1)`, `Σ(X, f)` is
  a tripod in X: its centre is the Gauss point and its three legs end at 0, 1 and ∞ (Mihatsch,
  Example 3.10). With `t_f = −log|f|`, the points `ζ_(0,r)` and `ζ_(1,r)`, `0 < r < 1`, both map to
  `−log r > 0`, and `ζ_(0,r)`, `r > 1`, maps to `−2 log r < 0`. So `t_f` maps the tripod onto ℝ,
  two to one over `(0, ∞)`: no subset of ℝ, such as the points of maximal local dimension of
  `t_f(X) = ℝ`, is the skeleton.

*Needs:* 7.4; 7.5; TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4.

### 8.2 The integral of a δ-form

Let X be a pure n-dimensional good k-analytic space without boundary (or `X ∖ ∂X`, or a closed
analytic subspace), and ω a compactly supported δ-form of bidegree `(n, n)` on X. Choose finitely
many tropical charts `φ_i : U_i → ℝ^(r_i)` covering `supp ω` and a subordinate smooth partition of
unity `(ρ_i)`. Then `∫_X ω = Σ_i ∫_(Trop_(φ_i)(U_i)) (ρ_i ω)_i`. The right-hand side is the integral
of a compactly supported top-degree δ-form T over the weighted tropical variety, which is its value
`T(1)` on the constant function 1 (Mihatsch, Definition 2.13 (3) and Definition 4.10 (2);
Gubler–Künnemann, Definition 5.8). Every polyhedral component `α_σ ∧ [σ, µ_σ]` of matching dimension
contributes `∫_([σ, µ_σ]) α_σ`: the cells of maximal dimension with their tropical multiplicities,
and also the components supported on lower-dimensional cells. Equivalently,
`∫_X ω = ∫_Σ ω|_Σ` for any skeleton Σ in X (8.1) containing `supp ω` (Mihatsch, Definition 4.10
(1)). That the integral is independent of the choices, that it agrees with the integral of
Chambert-Loir–Ducros on smooth forms, and the description over a skeleton are cited (Mihatsch,
Corollary 4.9 and §4; Gubler–Künnemann, Proposition 5.9).

- The integral is linear, and satisfies Stokes: `∫ d′α = 0` for compactly supported δ-forms of
  bidegree `(n − 1, n)` (Mihatsch, Proposition 2.42, on tropical spaces).

**Checks.**

- For `X = 𝔾_m^an` and `ω = trop^*(φ(x) d′x ∧ d″x)` with φ compactly supported on ℝ,
  `∫_X ω = ∫_ℝ φ(x) dx`. The skeleton is ℝ with multiplicity one, and Lagerberg's sign convention
  agrees with the Conventions' for `r = 1`.
- For k algebraically closed and X reduced of dimension 0, that is finitely many k-rational points,
  the integral of a `(0, 0)`-form f is `Σ_x f(x)`.
- For `f : 𝔾_m^an → 𝔾_m^an`, `t ↦ t²`, `trop ∘ f = 2 · trop`. So
  `f^*(trop^*(φ d′x ∧ d″x)) = trop^*(4 φ(2x) d′x ∧ d″x)`, whose integral is
  `∫ 4 φ(2x) dx = 2 ∫ φ(x) dx = deg f · ∫ ω`.
- A top-degree δ-form can have components on lower-dimensional cells. On the tropical line L (7.4),
  viewed as a 1-dimensional tropical space, take H the horizontal line through the vertex. Then
  `ι^⋆[H]` for the inclusion `ι : L → ℝ²` is the point current of the vertex with weight 1: for small
  generic v, `L ∩ (H + v)` is one point, on the ray `−e₂` or `e₁ + e₂`, of weight 1. It has
  bidegree `(1, 1)` and integral 1, and it vanishes on the open edges. The same holds for its
  pullback to an analytic curve with skeleton L, such as the line `1 + x⁻¹ + y⁻¹ = 0` in `𝔾_m²`.
  With TropicalAndBerkovichArithmetic §4.1's convention `⟨trop(x), u⟩ = −log|χ^u(x)|`, the line
  `1 + x + y = 0` has instead the reflected skeleton, with rays `e₁`, `e₂`, `−e₁ − e₂`, and the same
  value 1. A formula that sums only over the maximal cells would give 0.

*Needs:* 8.1; 7.2; TropicalAndBerkovichArithmetic §4.1.

### 8.3 Weight functions and Kontsevich–Soibelman skeleta

Let R be a complete discrete valuation ring with fraction field K and residue field k. Let X be a
smooth, separated and connected K-scheme, n-dimensional, and ω a rational section, not zero, of
`ω_(X/K)^⊗m` (a rational m-pluricanonical form). For a divisorial point x of `X^an`
(NormalizedLinksAndModelFunctions §3.1), fix a regular R-model 𝒳 of X
(NormalizedLinksAndModelFunctions §2.4) and a component E of its special fibre `𝒳_k`, of
multiplicity `N_E`, that define x. Define `μ_E` as the order along E of ω, viewed as a rational
section of `(ω_(𝒳/R)(𝒳_(k,red) − 𝒳_k))^⊗m`, and the *weight* `wt_ω(x) = μ_E/N_E`.
It does not depend on the model (Mustaţă–Nicaise, Proposition 4.2.4, in their normalisation). In
Mustaţă–Nicaise's normalisation (4.2.3), `μ_E^MN − m` is the multiplicity of E in the divisor of ω
as a section of `ω_(𝒳/R)^⊗m`. Since viewing a section of L as one of `L(D)` adds D, and
`𝒳_(k,red) − 𝒳_k` has multiplicity `1 − N_E` along E, `wt_ω = wt_ω^MN − m` (Conventions). With this
normalisation `wt_ω(x_E)` is the log discrepancy of Yang Li's §2.3, the analogue over R of the
discrepancies of LogCalabiYauPairs §2.2.

When k has characteristic zero or X is a curve, `wt_ω` extends to all of `X^an`. For ω regular it is
`wt_ω(x) = sup_𝒳 wt_ω(ρ_𝒳(x))` over the sncd-models 𝒳 with `x ∈ 𝒳̂_η`, with `ρ_𝒳` the retraction
onto the skeleton `Sk(𝒳)` of NormalizedLinksAndModelFunctions §5.4 (Mustaţă–Nicaise, (4.4.1),
(4.4.4) and Proposition 4.4.5). On `Sk(𝒳)` it is `wt_ω(x) = v_x(div_𝒳(ω) + m(𝒳_k)_red) − m`, which
is affine on faces. The *weight of X* is `wt_ω(X) = inf{wt_ω(x) : x divisorial}`. The
*Kontsevich–Soibelman skeleton* `Sk(X, ω)` is the closure of the ω-essential divisorial points, those
where `wt_ω(x) = wt_ω(X)`, taken in the set of birational points of `X^an` (the points over the
generic point of X, Mustaţă–Nicaise (2.1.2)) with the topology induced from `X^an`
(Mustaţă–Nicaise, (4.5.1)). For X proper and ω regular with a proper
sncd-model, it is the locus in `X^an` where `wt_ω` attains its minimum, a nonempty compact union of
open faces of `Sk(𝒳)` (Mustaţă–Nicaise, Theorem 4.5.5).

- `Sk(X, ω)` is a birational invariant of `(X, ω)` (Mustaţă–Nicaise, Proposition 4.5.2), cited.

**Checks.**

- Multiplying ω by `t^a` shifts `wt_ω` by a, because the divisor of `t^a ω` is that of ω plus
  `a 𝒳_k` and `μ_E` grows by `a N_E`. And `wt_(ω^⊗r) = r · wt_ω`, since `ω^⊗r` is
  rm-pluricanonical with r times the order. So `Sk(X, ω)` is unchanged under both, in this
  normalisation and in Mustaţă–Nicaise's.
- The two normalisations: for an m-pluricanonical form with no zeros or poles on a model with
  reduced special fibre E, `wt_ω(x_E) = 0` and `wt_ω^MN(x_E) = m`.
- `ℙ¹_K` with the one-form `d(x/y)` has weight `−∞`, so its Kontsevich–Soibelman skeleton is empty
  (Mustaţă–Nicaise, (4.5.7)).

*Needs:* NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4; TropicalAndBerkovichArithmetic
§0.22.

### 8.4 The essential skeleton

Let `X_K` be a connected smooth proper variety over `K = k((t))` with k of characteristic zero. Its
*essential skeleton* is `Sk(X) = ⋃_ω Sk(X, ω) ⊆ X_K^an`, the union over the nonzero regular
pluricanonical forms ω (Mustaţă–Nicaise, Definition 4.6.2; Nicaise–Xu, §3.3). When `ω_(X_K)` is
trivial it equals `Sk(X, Ω)` for any volume form Ω (Mustaţă–Nicaise, (4.6.4)). The essential
skeleton is a birational invariant (Mustaţă–Nicaise, Proposition 4.6.3), cited. Suppose that `X_K`
is the base change of a smooth proper family X with geometrically connected fibres over `C ∖ {s}`,
for a k-point s of a connected smooth k-curve C and a uniformizer at s identifying `k[[t]]` with the
completed local ring, and that `K_X` is semi-ample over `C ∖ {s}`. Let 𝒳 be a good minimal
dlt-model of X over C, with fibre `𝒳_s` over s: a normal proper ℚ-factorial model with
`(𝒳, 𝒳_(s,red))` dlt (MinimalModelProgramDictionary §0.4), as produced by dlt modifications
(MinimalModelProgramDictionary §3.2), and `K_𝒳 + 𝒳_(s,red)` semi-ample over C. Then `Sk(X_K)` is
the whole skeleton `Sk(𝒳)` of the model, the skeleton of its snc locus, whose complex is the dual
complex of `𝒳_(s,red)`. It is also the union of the `Sk(X_K, ω_i)` for generators `ω_i` of
`m(K_𝒳 + 𝒳_(s,red))` near s (Nicaise–Xu, Theorem 3.3.3, with (2.3.2)–(2.3.4) and (3.1.2)), cited.
When `ω_(X_K)` is trivial, it is `Sk(X, Ω)`, the locus where `wt_Ω` is minimal.

**Checks.**

- If `X_K` has trivial canonical bundle and a smooth proper model over `k[[t]]` with irreducible
  special fibre, that model is an snc model whose dual complex is one point, so `Sk(X)` is the
  divisorial point of the special fibre (Mustaţă–Nicaise, (4.6.4)).
- For `ℙ¹_K`, which has no nonzero pluricanonical forms, the union defining `Sk(X)` is empty
  (Kodaira dimension `−∞`, Mustaţă–Nicaise, (4.6.4)).
- An elliptic curve over `ℂ((t))` with multiplicative reduction of type `I_n`, `n ≥ 2`, is
  automatically split, the residue field being ℂ. Its minimal regular model has special fibre a cycle
  of n rational curves of multiplicity one and trivial relative canonical bundle. So `wt_Ω` is
  constant on the dual graph (0 for Ω a generator, 1 in Mustaţă–Nicaise's normalisation), and `Sk(X)`
  is the circle formed by that cycle (Mustaţă–Nicaise, Example 4.5.6).

*Needs:* 8.3; MinimalModelProgramDictionary §§0.4 and 3.2; NormalizedLinksAndModelFunctions §§5.1
and 5.4.

### Examples

δ-forms pulled back from ℝ to `𝔾_m^an` and their integrals; the vertex current of the tropical line;
the weight functions of the Tate curve in both normalisations and its essential skeleton, a circle.

### Dependencies

§8.1 needs 7.4, 7.5 and TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4. §8.2 needs 8.1, 7.2
and TropicalAndBerkovichArithmetic §4.1 (a Check).
§8.3 needs NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 and TropicalAndBerkovichArithmetic
§0.22. §8.4 needs 8.3, MinimalModelProgramDictionary §§0.4 and 3.2 and NormalizedLinksAndModelFunctions
§§5.1 and 5.4. 8.3–8.4 use nothing from 7.1–8.2.

## Downstream consumers

This dictionary is written for research results that state their main theorems in its vocabulary.
A roadmap that states one of them cites the sections above.

- Resolutions of toric subvarieties by line bundles and virtual resolutions of length at most
  `dim X` (Hanlon–Hicks–Lazarev) use 1.1–1.2 and 2.1–2.2.
- The KSBA moduli of stable log Calabi–Yau surfaces (Alexeev–Arguz–Bousseau) use 1.3 and 6.2.
- Smoothing of maximally degenerate Calabi–Yau spaces and Fukaya's conjecture (Chan–Leung–Ma) use
  Layers 3 and 4.
- Intrinsic mirror symmetry (Gross–Siebert) uses Layers 5 and 6.
- Noether–Lefschetz cycles on moduli of abelian varieties (Iribar López) use 6.5.
- δ-forms on Lubin–Tate spaces (Mihatsch) use Layers 7 and 8.
- Intermediate complex structure limits of Calabi–Yau metrics (Yang Li) use 8.3–8.4.

## Scope and ownership

This roadmap owns the definitions of the layers above, with their basic facts and Checks: toric
stacks of stacky fans, toric Frobenius morphisms, fantastacks and toric Deligne–Mumford stacks, Cox
presentations and virtual resolutions; fan rings, integral tropical manifolds, their monodromy,
multivalued piecewise linear functions, positivity, monodromy polytopes and simplicity, open gluing
data, maximally degenerate Calabi–Yau spaces, slab functions and local models; log structures on
algebraic stacks, Artin fans, log curves, the tropicalization of fine log stacks, tropical maps,
punctured curves and maps, contact orders, basic monoids, stable log maps and the moduli stacks of
punctured maps; superforms, weighted polyhedra and polyhedral currents, supercurrents, δ-forms on
tropical spaces and on Berkovich spaces with their wedge product and integral, weight functions,
Kontsevich–Soibelman skeleta and the essential skeleton.

Stated by other roadmaps and cited above:

- Toric schemes of fans over any ring, their base change, functoriality and torus action:
  WeilConjectures §6.2. The coefficient-linear power maps of toric schemes: AnalyticToricGeometryPartII
  §1.3. 1.2 extends them to toric stacks.
- Diagonalizable groups and their exact sequences: GroupSchemesOverABase §§1.1 and 1.4. Gradings,
  actions and quotients of affine schemes by diagonalizable groups: WeightedBlowUps §§0.2 and 0.3.
  The multi-weighted blow-ups of WeightedBlowUps §7.1 are fantastacks (1.3, Checks).
- Stacks in groupoids, algebraic and Deligne–Mumford stacks, quotient and root stacks,
  quasi-coherent sheaves and coarse moduli spaces: SchemeAndStackFoundations §§1.18–1.23.
- Cox sheaves and Cox rings of normal varieties with finitely generated class group:
  MinimalModelProgramDictionary §5.1. 2.1 states only the toric presentation a virtual resolution
  needs. Graded sheafification on `ℙⁿ`: GroebnerGeometry §4.10. Dlt pairs and dlt modifications:
  MinimalModelProgramDictionary §§0.4 and 3.2.
- Rational polyhedra and polyhedral complexes with lineality, integral-affine polyhedral bases, facet
  maps, holonomy, slab algebras and the focus-focus example: ScatteringDiagrams §§1.1, 1.5, 1.6, 4.4
  and 6.3. Layer 3 adds the fan structures, monodromy invariants and monodromy polytopes of
  Gross–Siebert, on these carriers when the cells of a complex meet pairwise in at most one common
  face (3.2).
- Log structures on schemes, charts, characteristic monoids, morphisms, log smoothness and log
  regularity: CrystallineCohomology Layer CR.5:log-algebra. Toric monoids, the toric log scheme of a
  toric monoid, Kato fans and the cone complexes of toroidal schemes and log regular pairs:
  ToroidalEmbeddings §§0.1, 1.1, 3.2, 3.4 and 8.1. Artin fans are stated here (5.2); ToroidalEmbeddings
  §8.1 is the generalized cone complex that 5.4 extends to fine log stacks.
- Cone complexes, lattice alterations, convex piecewise linear functions, generalized cone complexes,
  normal fans and lattice polytopal complexes: ConeComplexesAndSubdivisions §§1.1, 2.4, 4.1, 6.1, 7.1,
  7.3 and 9.1. Stacky fans, strict and not, and their morphisms: ConeComplexesAndSubdivisions §2.5;
  Layer 1 builds the toric stacks on them.
- Stable log curves over a standard log point pulled back from the moduli of stable curves:
  AnabelianGeometryAndNonabelianChabauty §3.2, a special case of the log curves of 5.3.
- The Stanley–Reisner ideal of the facets of a Delzant polytope: Tau Ceti
  `TauCeti.Toric.stanleyReisnerIdeal`, compared with fan rings in 3.1.
- Berkovich analytification, metric graphs, tropicalization of tori and toric varieties, and weighted
  tropical cycles with balancing: TropicalAndBerkovichArithmetic §§0.22, 3.1, 4.1 and 4.4.
- Models over a complete discrete valuation ring, divisorial points, dual complexes and skeleta of
  sncd-models with their retractions: NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4.
- Divisorial valuations and discrepancies of pairs over a field, the comparison in 8.3:
  LogCalabiYauPairs §2.2.
- Prestable and stable maps over any base, their category and pull-back: Tau Ceti
  `TauCeti.AlgebraicGeometry.PrestableMap` and `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`.
  Test functions and distributions: Mathlib `TestFunction` and `Distribution`.

Beyond the basic facts stated with its definitions, this roadmap states no theorem of its sources.
It does not treat the following.

- The reconstruction theorem of Gross–Siebert and the consistency of wall structures.
- Algebraicity, obstruction theories, virtual classes and gluing formulas for punctured maps.
- The theorems of Mustaţă–Nicaise and Nicaise–Xu on weight functions and skeleta.
- Chow rings, K-theory and derived categories of toric stacks.
- The intrinsic characterization of toric stacks of Geraschenko–Satriano.

The statements that a definition rests on are cited with their locators, not stated as targets:

- that toric Deligne–Mumford stacks over ℂ are Deligne–Mumford;
- that `X₀(B, P, s)` exists and depends only on the class of s;
- that a slab function exists and is unique, over an algebraically closed field, and that the slab
  functions determine a log structure on `X₀ ∖ Z`, log smooth over the standard log point;
- that the moduli stacks of punctured maps are algebraic;
- that the integral of a δ-form is independent of the charts;
- that the Kontsevich–Soibelman skeleton and the essential skeleton are birational invariants.

The "punctured maps" of SymplecticFieldTheory are pseudoholomorphic curves with punctures
asymptotic to Reeb orbits, which are not the punctured log maps of Layer 6.

## Exact supplier contracts

### From Mathlib

- `AddMonoidAlgebra`: the monoid algebras `R[σ ∩ M]` and `R[P]` (3.1, 4.4).
- `AlgebraicGeometry.Scheme.GlueData`: gluing `X₀(B, P, s)` from its vertex charts (4.2).
- `ExteriorAlgebra`, `ContDiff`: superforms (7.1).
- `TestFunction`, `Distribution`: test superforms and supercurrents on open subsets of `ℝ^r` (7.1,
  7.3), with their inductive-limit topology.
- `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`: integration by parts, for
  Stokes on `ℝ^r` (7.1).
- `ConvexOn`: convexity of a piecewise linear function on the convex support of a fan (Conventions,
  3.4).
- `MvPolynomial`, `Ideal.span`, `Algebra.adjoin`, `PointedCone`, `PointedCone.IsFaceOf`, `Convex`,
  `Maximal`: the presentation `fanRing`, the algebra `localModelAlgebra` and the hypotheses of the
  statements `exists_fanRing_projections` and `exists_localModel_centralFibre` (3.1, 3.4, 4.4).
  `PointedCone.IsFaceOf` is the face relation of a convex cone: two points of the cone with a
  positive combination in the face lie in the face.

### From Tau Ceti

- `TauCeti.Toric.Fan`, `TauCeti.Toric.FanHom`: fans and their morphisms, with strongly convex cones
  (1.1, 3.1, 3.2). The structure admits the empty fan.
- `TauCeti.Toric.Fan.bot_mem`: a fan with a cone contains the zero cone (1.1).
- `TauCeti.Toric.Fan.isOpenImmersion_denseTorusι`: for a nonempty fan, the chart of the zero cone is
  an open subscheme of the toric scheme over ℂ (1.1, the case `R = ℂ` of the route to density).
- `TauCeti.Toric.integralAffineGroupoid`, `TauCeti.Toric.tangentLatticeChange`: the structure
  groupoid of integral affine chart changes, and for a charted space over it the linear parts of
  the chart changes, the transition maps of its integral tangent lattice (3.2).
- `TauCeti.Toric.Fan.nsmulHom`, `TauCeti.Toric.Fan.nsmulHom_one`, `TauCeti.Toric.Fan.nsmulHom_mul`:
  the power endomorphisms of a fan and their identity and composition laws (1.2).
- `TauCeti.Toric.IsNonface`, `TauCeti.Toric.stanleyReisnerIdeal`: the nonfaces of a facet
  presentation and the ideal of their monomials, compared with the fan ring of the normal fan of a
  Delzant polytope (3.1, Checks).
- `TauCeti.AlgebraicGeometry.PointedPrestableFamily`: pointed prestable families of curves, the
  underlying curves of log curves (5.3).
- `TauCeti.AlgebraicGeometry.PrestableMap`, `TauCeti.AlgebraicGeometry.PrestableMap.IsStableMap`,
  `TauCeti.AlgebraicGeometry.PrestableMap.pullbackFunctor`: prestable maps to a target over any
  base, stability on geometric fibres, and pull-back. These are the underlying maps of punctured
  and stable log maps (6.2, 6.5, 6.6).

### From TauCetiRoadmap.ConeComplexesAndSubdivisions

- §§1.1, 2.4, 4.1, 6.1, 7.1, 7.3 and 9.1: cone complexes, lattice alterations, convex piecewise
  linear functions and strict convexity, generalized cone complexes, normal fans, the polytope of a
  strictly convex function, and lattice polytopal complexes. The generalized cone complexes of §6.1
  are finite diagrams; 5.4 and 5.5 use diagrams of the same cones and face morphisms that may be
  infinite, which are those of §6.1 when finite.
- §2.5, stacky fans (1.1–1.3): a stacky fan is a pair `(Σ, β)` of a fan Σ on a lattice L (Tau Ceti
  `TauCeti.Toric.Fan`) and a homomorphism `β : L → N` to a finitely generated abelian group, a
  non-strict stacky fan in the sense of Geraschenko–Satriano, Definition 2.15; it is strict, a
  stacky fan in the sense of their Definition 2.4, when N is a lattice and `coker β` is finite. A
  morphism `(Σ, β) → (Σ′, β′)` is a pair of homomorphisms `Φ : L → L′`, `φ : N → N′` with
  `β′ ∘ Φ = φ ∘ β` whose real extension carries every cone of Σ into a cone of `Σ′` (their
  Definition 3.2). Used here: that they form a category whose first components are fan morphisms
  (`TauCeti.Toric.FanHom`); that `coker β` is finite exactly when `β^*` is injective (their Remark
  2.3), which makes `G_β = D(coker β^*)` in the strict case of 1.1; that multiplication by `ℓ ≥ 1`
  is an endomorphism carrying every cone onto itself (1.2); and the non-strict stacky fans
  `(Σ̂, β)` of 1.3. §2.5 also states that for β injective with finite cokernel onto a lattice
  `j : N →+ W` the subgroups `β(L) ∩ j⁻¹(span τ)` form a lattice alteration of the complex of
  `β_ℝ(Σ)`; 1.3 does not use it, its alteration by the subgroups `N_τ` being proved there from the
  linear independence of the `b_i`.

### From TauCetiRoadmap.WeilConjectures

- §6.2: the toric scheme `X(Σ, R)` of a finite rational strongly convex fan over any ring, its base
  change, its universal property for gluing, functoriality in lattice maps and the torus action by
  the character grading (1.1).

### From TauCetiRoadmap.AnalyticToricGeometryPartII

- §1.3: the power morphisms `φ_q` with `φ_q^* χ^u = χ^(qu)`, coefficients fixed, `φ_1 = id` and
  `φ_q ∘ φ_r = φ_(qr)` (1.2).

### From TauCetiRoadmap.GroupSchemesOverABase

- §1.1: `D_S(M)` for finitely generated M. §1.4: the kernel of `D(φ)` is `D(M/φ.range)`, and `D(φ)` is
  faithfully flat for injective φ (1.1).

### From TauCetiRoadmap.SchemeAndStackFoundations

- §1.18: stacks in groupoids and fibred categories (5.1, 6.6). §1.19: algebraic and Deligne–Mumford
  stacks (5.1). §1.21: quotient stacks `[X/G]`, the Deligne–Mumford criterion through unramified
  stabilizers, and root stacks (1.1, 1.3). §1.22: quasi-coherent sheaves on stacks (2.1). §1.23:
  coarse moduli spaces (1.3).

### From TauCetiRoadmap.WeightedBlowUps

- §0.2: gradings and actions of diagonalizable groups on relative spectra. §0.3: quasi-coherent
  sheaves on `[Spec A/D(M)]` as graded modules, and coarse spaces of quotients by finite
  diagonalizable groups (1.3, 2.1). §7.1: the multi-weighted blow-up, compared in 1.3, Checks, and
  its ideal `J_Σ`, compared in 2.1.

### From TauCetiRoadmap.GroebnerGeometry

- §4.10: graded sheafification on `ℙⁿ` over any ring, compared in 2.1.

### From TauCetiRoadmap.MinimalModelProgramDictionary

- §5.1: Cox sheaves and Cox rings, compared in 2.1. §0.4: dlt pairs, and §3.2: dlt modifications, for
  the dlt models of 8.4.

### From TauCetiRoadmap.ScatteringDiagrams

- §1.1: rational polyhedra and finite polyhedral complexes with lineality, conical complexes (3.1,
  3.2, 7.2). §1.5: *PolyhedralGluing* and *IntegralAffinePolyhedralBase* with the tangent lattice
  local system and holonomy (3.2–3.4, 3.7), for the complexes of 3.2 whose cells embed as a locally
  finite family meeting pairwise in at most one common face. §1.6: facet maps (3.2), for the same
  complexes. §4.4: the *SlabAlgebra* with `q_b = z^(κ_b) f_b` (4.3). §6.3: the focus-focus base and
  its slab (3.3, 4.3).

### From TauCetiRoadmap.CrystallineCohomology

- §CR.5:log-algebra.1: étale log structures, associated and inverse image log structures (the
  pull-backs of 4.4), characteristic monoids, fine and saturated monoids and log charts (4.3, 4.4,
  5.1, 5.3, 6.1). §CR.5:log-algebra.2: strict morphisms and fs fibre products (5.1, 5.3).
  §CR.5:log-algebra.3: log smooth morphisms (4.4, 5.2, 5.3). §CR.5:log-algebra.4: divisorial log
  structures and log regular schemes (4.4).

### From TauCetiRoadmap.ToroidalEmbeddings

- §1.1: the toric log scheme `A_(P,R) = Spec R[P]` of a toric monoid, with its log structure (3.1,
  4.4, 5.2). §3.2: Kato fans and characteristic monoids (6.3). §3.4: the cone complex `Σ_X` of a
  toroidal scheme (5.2, 5.4). §8.1: the generalized cone complex of a log regular pair (5.4).

### From TauCetiRoadmap.TropicalAndBerkovichArithmetic

- §0.22: Berkovich analytification (8.1, 8.3). §3.1: metric graphs with loops and vertex genus (5.5).
  §4.1: torus tropicalization `trop` (8.1). §4.4: weighted tropical cycles and balancing (7.2, 7.4,
  8.1).

### From TauCetiRoadmap.NormalizedLinksAndModelFunctions

- §2.4: models over a complete discrete valuation ring and their generic fibres. §3.1: divisorial
  points. §5.1: dual complexes of strict normal crossings divisors. §5.4: sncd-models, their
  skeleta `Sk(𝒳)` and the retractions `ρ_𝒳` (8.3, 8.4).

### From TauCetiRoadmap.LogCalabiYauPairs

- §2.2: divisorial valuations and discrepancies of pairs over a field. A comparison only: 8.3
  compares its weight functions, normalised as log discrepancies, with these discrepancies, and no
  *Needs* line uses the section.

### From TauCetiRoadmap.AnabelianGeometryAndNonabelianChabauty

- §3.2, its subsection on admissible stable log-cover systems: stable pointed curves over a standard
  log point with the log structure pulled back from the boundary of the moduli of stable curves. A
  comparison only: 5.3 notes that these are a special case of its log curves, and no *Needs* line
  uses the section.

## References

The locators above follow the numbering of the arXiv versions listed here.

- D. Abramovich, Q. Chen, *Stable logarithmic maps to Deligne–Faltings pairs II*, arXiv:1102.4531v2.
- D. Abramovich, Q. Chen, M. Gross, B. Siebert, *Punctured logarithmic maps*, arXiv:2009.07720v3.
- D. Abramovich, J. Wise, *Birational invariance in logarithmic Gromov–Witten theory*,
  arXiv:1306.1222v3.
- V. Alexeev, H. Arguz, P. Bousseau, *The KSBA moduli space of stable log Calabi–Yau surfaces*,
  Forum Math. Pi 13 (2025), doi:10.1017/fmp.2025.10014; arXiv:2402.15117v3.
- C. Berkesch, D. Erman, G. G. Smith, *Virtual resolutions for a product of projective spaces*,
  doi:10.14231/AG-2020-013; arXiv:1703.07631v2.
- L. A. Borisov, L. Chen, G. G. Smith, *The orbifold Chow ring of toric Deligne–Mumford stacks*,
  doi:10.1090/S0894-0347-04-00471-0; arXiv:math/0309229v3.
- A. Chambert-Loir, A. Ducros, *Formes différentielles réelles et courants sur les espaces de
  Berkovich*, arXiv:1204.6277v2.
- K. Chan, N. C. Leung, Z. N. Ma, *Smoothing, scattering and a conjecture of Fukaya*, Forum Math. Pi
  13 (2025), doi:10.1017/fmp.2024.32; arXiv:2205.09926v4.
- D. A. Cox, *The homogeneous coordinate ring of a toric variety*, with its erratum,
  arXiv:alg-geom/9210008v3.
- A. Geraschenko, M. Satriano, *Toric stacks I: The theory of stacky fans*,
  doi:10.1090/S0002-9947-2014-06063-7; arXiv:1107.1906v4.
- M. Gross, B. Siebert, *Mirror symmetry via logarithmic degeneration data I*, arXiv:math/0309070v3.
- M. Gross, B. Siebert, *From real affine geometry to complex geometry*, arXiv:math/0703822v3.
- M. Gross, B. Siebert, *Logarithmic Gromov–Witten invariants*, arXiv:1102.4322v2.
- M. Gross, B. Siebert, *Intrinsic mirror symmetry*, J. Amer. Math. Soc. 39 (2026),
  doi:10.1090/jams/1066; arXiv:1909.07649v3.
- W. Gubler, *Forms and currents on the analytification of an algebraic variety (after Chambert-Loir
  and Ducros)*, arXiv:1303.7364v3.
- W. Gubler, K. Künnemann, *A tropical approach to non-archimedean Arakelov theory*,
  doi:10.2140/ant.2017.11.77; arXiv:1406.7637v3.
- A. Hanlon, J. Hicks, O. Lazarev, *Resolutions of toric subvarieties by line bundles and
  applications*, Forum Math. Pi 12 (2024), doi:10.1017/fmp.2024.21; arXiv:2303.03763v3.
- A. Iribar López, *Noether–Lefschetz cycles on the moduli space of abelian varieties*, Forum Math.
  Pi 14 (2026), doi:10.1017/fmp.2025.10018; arXiv:2411.09910v2.
- A. Jensen, J. Yu, *Stable intersections of tropical varieties*, doi:10.1007/s10801-015-0627-9;
  arXiv:1309.7064v3.
- B. Kim, *Logarithmic stable maps*, arXiv:0807.3611v2.
- A. Lagerberg, *Super currents and tropical geometry*, arXiv:1008.2856v1.
- Y. Li, *Intermediate complex structure limit for Calabi–Yau metrics*, Invent. Math. 240 (2025),
  doi:10.1007/s00222-024-01314-9; arXiv:2305.02258v1.
- A. Mihatsch, *δ-forms on Lubin–Tate spaces*, Duke Math. J. 173 (2024),
  doi:10.1215/00127094-2023-0069; arXiv:2112.10018v4.
- M. Mustaţă, J. Nicaise, *Weight functions on non-archimedean analytic spaces and the
  Kontsevich–Soibelman skeleton*, arXiv:1212.6328v3.
- J. Nicaise, C. Xu, *The essential skeleton of a degeneration of algebraic varieties*,
  arXiv:1307.4041v2.
- M. Olsson, *Logarithmic geometry and algebraic stacks*, doi:10.1016/j.ansens.2002.11.001, cited by
  its locators.
