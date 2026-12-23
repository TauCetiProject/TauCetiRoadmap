# Roadmap: symplectic, contact and Floer topology, a dictionary

**Summary.** Research on symplectic embeddings, Legendrian knots and three-dimensional gauge
theory states its theorems in a shared vocabulary: symplectic capacities and ellipsoid embedding
functions; the Chekanov–Eliashberg algebra of a Legendrian link, its augmentations, exact
Lagrangian fillings, Lagrangian disk surgery and merodromies; relative first Chern numbers of
surfaces with boundary on weighted links; and monopole Floer homology with the Seiberg–Witten
Floer homotopy type. This roadmap is a dictionary of that vocabulary. It states each definition in
the generality the research papers need, with checks that pin the formal definition to the
intended one. It proves no research theorem: nonsqueezing,
existence of capacity carriers, `∂² = 0` and invariance of the Floer-type invariants are cited and
enter only as hypotheses.

The standing objects are subsets of `ℂⁿ` with `ω₀ = Σ dx_j ∧ dy_j` and symplectic manifolds,
of finite volume where they are the target of an unstabilized ellipsoid embedding function or
either side of a full filling (Layers 1–3); oriented manifolds with complex vector bundles
trivialized over weighted links (Layer 4); Legendrian links in `(ℝ³, ker(dz − y dx))`
(Layers 5–6); exact symplectic manifolds with complete Liouville fields (Layer 7); and closed
oriented Riemannian three-manifolds with a Spinᶜ structure (Layers 8–10), connected from Layer 9
on. Among the facts stated with their definitions:
- for `a ∈ (0, ∞)ⁿ`, every generalized closed characteristic on the boundary of the ellipsoid
  `Ē(a)` has action `m a_j` for some `j` and some integer `m ≥ 1`, the circle in the `j`-th
  coordinate line having action `a_j`, so the Ekeland–Hofer–Zehnder capacity of `Ē(a)` is
  `min_j a_j`;
- for a closed oriented Riemannian three-manifold `Y` with a Spinᶜ structure `s` and a gauge
  transformation `u : Y → S¹`, the Chern–Simons–Dirac functional changes by
  `2π² ([u] ∪ c₁(s))[Y]`, so it is gauge invariant whenever `c₁(s)` is torsion;
- for connected `Y`, on the blown-up configuration space, no irreducible trajectory of the
  perturbed blown-up gradient flow leaves a boundary-stable reducible critical point, and none
  arrives at a boundary-unstable one.

Neighbouring roadmaps: DGFloer holds Hamiltonian dynamics, closed characteristics on smooth
hypersurfaces, the `π₁`-sensitive capacity and symplectic homology; HeegaardFloer holds
nonsqueezing and the determinant lines of Fredholm operators; WrappedFukayaCategoriesDictionary
holds finite-type Liouville manifolds, Lagrangian branes and Floer complexes in stopped sectors;
ContactGeometry holds Legendrian submanifolds of one-jet spaces; SeibergWittenTheory holds the
four-dimensional equations.

Layers 1–3 below are the capacity strand: embeddings and capacities defined by embeddings or
Hamiltonians (1), capacities from closed characteristics and equivariant minimax (2), and
ellipsoid embedding functions (3). Layer 4 is the relative first Chern number. Layers 5–7 are the
Legendrian strand: Legendrian links and their algebra (5), exact fillings, disk surgery and
merodromies (6), and Liouville manifolds with pseudoholomorphic polygons (7). Layers 8–10 are the
monopole strand: configurations and the Chern–Simons–Dirac functional (8), monopole Floer
homology (9), and the Seiberg–Witten Floer homotopy type (10).

## Conventions

1. **The standard symplectic space.** `ℂⁿ = ℝ²ⁿ` with `z_j = x_j + i y_j`, Hermitian product
   `⟨u, v⟩_ℂ = Σ ū_j v_j`, real product `⟨u, v⟩ = Re⟨u, v⟩_ℂ`, `J` the multiplication by `i`, and
   `ω₀(u, v) = Im⟨u, v⟩_ℂ = ⟨Ju, v⟩ = Σ dx_j ∧ dy_j (u, v)`, as in HeegaardFloer §4.6f.
   *Witness:* on `ℂ`, `ω₀(1, i) = 1`. The primitive is `λ₀ = ½ Σ (x_j dy_j − y_j dx_j)`.
   CHLS07 writes the standard form as `Σ dy_j ∧ dx_j`, and HKO26 as `Σ dp_i ∧ dq_i`; with
   `(q, p) = (x, y)` both are `−ω₀`. Complex conjugation `z ↦ z̄` pulls `ω₀` back to
   `−ω₀`, so a capacity of a set `A` for `−ω₀` is its capacity here of the conjugate set; the model
   domains of §1.1 are invariant under conjugation, so their values are the same in both
   conventions.
2. **Hamiltonian vector fields.** `ι_{X_H} ω = dH`, as in DGFloer §6.0 and Tau Ceti's
   `TauCeti.SmoothTwoForm.hamiltonianVectorField`. On `(ℂⁿ, ω₀)` this gives `X_H = −J∇H`.
   *Witness:* `H = π|z|²` on `ℂ` has `X_H(z) = −2πi z`, whose flow `z ↦ e^{−2πit} z` has period 1.
   AAO14 and HK19 write `γ̇ = J∇H`; their Hamiltonian is this roadmap's `−H`.
3. **Areas, not radii.** Domains in `ℂⁿ` are indexed by areas: `B²ⁿ(r) = E(πr², …, πr²)`. A
   capacity is normalized when the unit ball and the unit cylinder both have capacity `π`. CHLS07
   fixes only the value on the unit ball, as `1`, and MS12 indexes balls and ellipsoids by squared
   radii; §§1.2 and 3.1 state the conversions as checks.
4. **Volume.** The volume of a `2n`-dimensional symplectic manifold `(M, ω)`, second countable,
   is `vol(M, ω) = ∫_M |ωⁿ/n!| ∈ [0, ∞]`, the total mass of its **Liouville measure** `µ_ω`, the
   measure of the density `|ωⁿ/n!|` (DifferentialGeometry §5.5a; SmoothBundlesConnections §B2.4):
   Tau Ceti's `TauCeti.SmoothTwoForm.liouvilleMeasure ω n`, defined whether or not `M` is compact.
   It is not the integral of the top form `ωⁿ/n!` of DifferentialGeometry §5.2, which is `0` unless
   that form is compactly supported. A symplectic embedding between manifolds of the same
   dimension without boundary is an open embedding and carries `µ_ω` onto the restriction of
   `µ_{ω′}` to its image (`MeasurableEmbedding.map_liouvilleMeasure`), so it does not increase
   volume; `µ_{sω} = sⁿ µ_ω` for `s > 0` (`TauCeti.SmoothTwoForm.liouvilleMeasure_smul`); and an
   open subset with the restricted form has the restricted measure
   (`TauCeti.SmoothTwoForm.map_liouvilleMeasure_mpullback_subtypeVal`). On `ℂⁿ`, in the real
   coordinates `(x, y)`, the Liouville measure of `ω₀` is Lebesgue measure
   (`TauCeti.SymplecticForm.liouvilleMeasure_constSmooth_stdSymplecticForm`), since
   `ω₀ⁿ/n! = dx₁ ∧ dy₁ ∧ ⋯ ∧ dx_n ∧ dy_n`. *Witness:* the open ball `E(1, 1) ⊂ ℂ²`, a symplectic
   manifold in its own right, has volume `1/2`, while its top form `ω₀²/2`, not compactly
   supported in `E(1, 1)`, has top-form integral `0`.
5. **The standard contact three-space.** `ℝ³` carries `α₀ = dz − y dx` and `ξ_st = ker α₀`, with
   Reeb field `∂_z`. This is ContactGeometry §5.3's one-jet space `J¹ℝ`, with `(q, p, z) = (x, y, z)`,
   and Tau Ceti's `TauCeti.innerProductContactForm` for `V = ℝ`, the form `dz − p dq` on
   `V × V × ℝ`. Tau Ceti's `TauCeti.standardContactForm` is `dz − x dy`, a different form.
   *Witness:* on the tangent vector `∂_x` at `(0, 1, 0)`, `α₀` takes the value `−1`, while
   `dz − x dy` takes the value `0`.
   The front projection is `(x, y, z) ↦ (x, z)` and the Lagrangian projection `(x, y, z) ↦ (x, y)`.
   Along a Legendrian curve `y = dz/dx` wherever `dx ≠ 0`.
6. **Gradings of differential graded algebras.** The Chekanov–Eliashberg differential has degree
   `−1`. DGAInfinity §1.1 and Tau Ceti's `TauCeti.IsDGAlgebra` are cohomological, with degree
   `+1`; negating all degrees passes from one to the other (§5.4).
7. **Liouville forms.** `ω = dλ` and `ι_Z ω = λ`, as in WrappedFukayaCategoriesDictionary's
   Conventions and Tau Ceti's `TauCeti.IsLiouvilleDomain`. ContactGeometry uses `ω = −dλ`.
8. **Gauge theory.** Connections on a Hermitian line bundle are written `d + a` with `a` an
   imaginary-valued one-form, curvature `F = da` is imaginary-valued, and `c₁ = [(i/2π) F]`. The
   Chern–Simons–Dirac functional is normalized as in KMOS07 §4.2; §8.4 converts to the
   normalization of LM18 §3.3.
9. **Cited facts.** A check that rests on a cited theorem says so, and is not counted as a
   consequence of the definition.

## Layer 1: Symplectic embeddings and capacities

### 1.1 Model domains in ℂⁿ

For `a = (a₁, …, a_n) ∈ (0, ∞]ⁿ` the **open ellipsoid** is `E(a) = {z ∈ ℂⁿ : Σ_j π|z_j|²/a_j < 1}`,
a term with `a_j = ∞` being dropped, and the **closed ellipsoid** `Ē(a)` is defined with `≤`. The
**ball** is `B²ⁿ(r) = E(πr², …, πr²)`, the **cylinder** is
`Z²ⁿ(r) = E(πr², ∞, …, ∞) = B²(r) × ℂⁿ⁻¹`, and the **polydisc** is `P(a) = {z : π|z_j|² < a_j for all j}`; the
closed ball `B̄(r)`, the closed cylinder and the closed polydisc `P̄(a)` are defined with `≤`. The entry `a_j` is the area of
the disc in which `E(a)` meets the `j`-th coordinate line. For finite `a`, the **ellipsoid sequence**
`N_k(a)`, `k ≥ 1`, is the `k`-th term of the nondecreasing rearrangement, with repetitions, of the
multiset `{m a_j : m ≥ 1, 1 ≤ j ≤ n}`; infinite entries contribute no terms (GH18 §1, before
(1.3); ABE25, Introduction, p. 5). For finite positive `a`, the closed ellipsoid `Ē(a)` in
`ℂⁿ = EuclideanSpace ℂ ι`, for a finite index type `ι`, is `closedEllipsoid a`.

The section also states the volume formula `vol E(a) = a₁ ⋯ a_n / n!` for finite `a`, by the linear
change of variables `z_j ↦ (π/a_j)^{1/2} z_j` and the volume `πⁿ/n!` of the unit ball of `ℝ²ⁿ`.

**Checks.**
- `E(a) ⊂ E(a′)` if and only if `a_j ≤ a′_j` for every `j`; the converse direction follows by
  restricting to the coordinate lines.
- `vol E(1, x) = x/2` and `vol B⁴(r) = (πr²)²/2`.
- `N_k(1, 2)` runs `1, 2, 2, 3, 4, 4, 5, 6, 6, …`; `N_k(πr², …, πr²) = ⌈k/n⌉ πr²`; and
  `N_k(πr², ∞, …, ∞) = k πr²`, the cylinder.
- `Ē(a) ⊂ E(s a)` for every `s > 1`, and `E(a) ⊂ Ē(a)`.

*Needs:* Mathlib `EuclideanSpace`, `MeasureTheory.volume`; HeegaardFloer §4.6f.

### 1.2 Symplectic embeddings and symplectic capacities

A **symplectic embedding** `(M, ω) ↪ (M′, ω′)` between symplectic manifolds of the same dimension
is a smooth embedding `φ` with `φ*ω′ = ω`: Tau Ceti's `TauCeti.SmoothTwoForm.IsSymplecticMap`
together with Mathlib's `Manifold.IsSmoothEmbedding`. A subset `A ⊂ M` that is not open embeds
symplectically when some symplectic embedding of an open neighbourhood of `A` restricts to it. For
`A, A′ ⊂ ℂⁿ`, a **relative embedding** of `A` into `A′` is the restriction to `A` of a
symplectomorphism `ψ` of `ℂⁿ` (Tau Ceti's `TauCeti.SmoothTwoForm.IsSymplectomorphism`) with
`ψ(A) ⊂ A′`. Products carry `pr₁*ω ⊕ pr₂*ω′`.

CotangentLagrangian §2.3 defines a symplectic embedding as a smooth embedding whose tangent images
are symplectic subspaces (Tau Ceti's
`TauCeti.SmoothTwoForm.IsNondegenerate.HasSymplecticTangentImages`), the embedding of a symplectic
submanifold, beside Lagrangian embeddings. A symplectic embedding here is one in that sense, since
`φ*ω′ = ω` makes `ω′` nondegenerate on each tangent image `dφ(T_x M)`. The converse fails: between
manifolds of the same dimension each tangent image is the whole tangent space, whose
`ω′`-orthogonal is `0`, so that notion asks nothing of the forms. The capacities below use the
form-preserving notion of this section.

Fix `n ≥ 1` and a class `𝒞` of `2n`-dimensional symplectic manifolds, closed under `ω ↦ sω` for
`s > 0` and containing `B(1)` and `Z(1)`. An **(intrinsic) symplectic capacity** on `𝒞` is a map
`c : 𝒞 → [0, ∞]` with:
- monotonicity: `(M, ω) ↪ (M′, ω′)` implies `c(M, ω) ≤ c(M′, ω′)`;
- conformality: `c(M, sω) = s c(M, ω)` for `s > 0`;
- nontriviality: `0 < c(B(1))` and `c(Z(1)) < ∞`.

It is **normalized** if `c(B(1)) = c(Z(1)) = π` (HKO26 Definition 1.1, on subsets of `ℝ²ⁿ`). A
**relative capacity** is a map on subsets of
`ℂⁿ` that is monotone under relative embeddings, satisfies `c(√s A) = s c(A)`, and is nontrivial
(ABE25, Introduction, p. 2); it is normalized under the same condition `c(B(1)) = c(Z(1)) = π`.
For `k ≥ 1`, a relative capacity is **`k`-normalized** if `c(E(a)) = N_k(a)` for every finite `a`
(ABE25, Introduction, pp. 5–6). A normalized relative capacity is `1`-normalized (ABE25,
Introduction, p. 6). The converse holds for `n = 1`, where
`Z(1) = B(1) = E(π)`, and fails for every `n ≥ 2`: the last Check of §1.4, which stands there
because it is built from the cylindrical capacity, gives a `1`-normalized relative capacity with
value `2π` on `Z(1)`. Normalization on the unbounded cylinder is not determined by the
values on finite ellipsoids.

**Checks.**
- `z ↦ √s z` pulls `ω₀` back to `s ω₀` and maps `A` onto `√s A`, so on subsets of `ℂⁿ`
  conformality reads `c(√s A) = s c(A)`, and a normalized capacity has `c(B(r)) = c(Z(r)) = πr²`.
- Unitary maps, coordinate permutations among them, and translations preserve `ω₀`; they are
  relative embeddings of every subset into its image.
- An intrinsic capacity restricted to open subsets of `ℂⁿ` is a relative capacity.
- A normalized relative capacity `c` is `1`-normalized: for finite `a` with `m = min_j a_j`, the
  ball `B((m/π)^{1/2})` lies in `E(a)`, and the coordinate permutation exchanging `z₁` and the
  coordinate of the least `a_j`, a unitary map, carries `E(a)` into `Z((m/π)^{1/2})`; so
  `m ≤ c(E(a)) ≤ m`.
- CHLS07 §2.1 normalizes a capacity by `c(B(1)) = 1` alone. A capacity with `c(B(1)) = 1` that
  also has `c(Z(1)) = 1` becomes normalized here after multiplication by `π`; the ball condition
  alone does not suffice. For `n ≥ 2`, let `d` be the relative capacity of the last Check of §1.4.
  On open subsets of `ℂⁿ`, whose morphisms in CHLS07 §2.1 are restrictions of symplectomorphisms
  of `ℂⁿ`, `d/π` is a capacity normalized in CHLS07's sense, with the value `1` on `B(1)` and `2`
  on `Z(1)` (with the cited normalization of `c_Z`). Multiplying by `π` gives back `d`, whose value
  on `Z(1)` is `2π`.
- The map `A ↦ π ρ(A)²`, with `ρ(A)` the radius of the largest Euclidean ball inside `A`, is
  monotone under inclusion, conformal and equal to `π` on `B(1)` and `Z(1)`, but it is not a
  relative capacity: `S(x₁ + iy₁, z₂) = (2x₁ + i y₁/2, z₂)` is linear symplectic, and
  `ρ(S(B(1))) = 1/2`, so monotonicity along `S` would give `π ≤ π/4`.
- The tangent-image notion of CotangentLagrangian §2.3 does not see the forms in equal dimension:
  for `R > 1`, `z ↦ z/R` embeds `B²(R)` into `B²(1)` with symplectic tangent images, but pulls
  `ω₀` back to `ω₀/R²`, so it is not a symplectic embedding here. With those maps as morphisms,
  `sup{πr² : B²(r) ↪ B²(1)}` would be `∞` in place of `π`.

*Needs:* §1.1; HeegaardFloer §4.1; Tau Ceti `TauCeti.SmoothTwoForm.IsSymplecticMap`,
`TauCeti.SmoothTwoForm.IsSymplectomorphism`; Mathlib `Manifold.IsSmoothEmbedding`.

### 1.3 Gromov width

The **Gromov width** of a `2n`-dimensional symplectic manifold, or of a subset of one, is
`w(M, ω) = sup{πr² : B²ⁿ(r) ↪ (M, ω)}`, with `sup ∅ = 0`. For `A ⊂ ℂⁿ` the **relative Gromov
width** `w_rel(A)` takes the supremum over relative embeddings of balls (CHLS07 §2.2; ABE25,
Introduction, p. 2).
That `w` and `w_rel` are normalized capacities is the nonsqueezing theorem of HeegaardFloer §4.6f;
it is cited, not checked.

**Checks.**
- `B(r) ↪ (M, sω)` exactly when `B(r/√s) ↪ (M, ω)`, so `w(M, sω) = s w(M, ω)`; and `w` is
  monotone under symplectic embeddings.
- In dimension two, `w(B²(r)) = πr²`: the identity gives `≥`, and an embedding of `B²(s)` preserves
  area, so `πs² ≤ πr²`.
- `w(B(r)) ≥ πr²`, `w(Z(r)) ≥ πr²` and `w(E(a)) ≥ min_j a_j`, by inclusion.
- `w ≤ c` for every normalized capacity `c`: `B(r) ↪ M` gives `πr² = c(B(r)) ≤ c(M)`.
- CHLS07's Gromov radius of `M`, normalized by `c(B(1)) = 1`, is `w(M)/π`.
- `w_rel(A) ≤ w(A)` for open `A ⊂ ℂⁿ`.

*Needs:* §1.2; HeegaardFloer §4.6f.

### 1.4 Cylindrical capacity

The **cylindrical capacity** is `c_Z(M, ω) = inf{πr² : (M, ω) ↪ Z²ⁿ(r)}`, with `inf ∅ = ∞`, and the
relative form on subsets of `ℂⁿ` uses relative embeddings (CHLS07 §3.2; ABE25, Introduction,
p. 2). That it is a normalized capacity is again nonsqueezing, cited.

**Checks.**
- `c_Z(Z(r)) ≤ πr²` and `c_Z(B(r)) ≤ πr²`, by inclusion.
- `c_Z(P(a)) ≤ min_j a_j`: the permutation exchanging `z₁` and `z_j` is unitary and carries `P(a)`
  into `Z((a_j/π)^{1/2})`. Likewise `c_Z(E(a)) ≤ min_j a_j`.
- In dimension two `Z²(r) = B²(r)`, and `c_Z(B²(r)) = πr²` by area.
- `c ≤ c_Z` for every normalized capacity `c`: `M ↪ Z(r)` gives `c(M) ≤ c(Z(r)) = πr²`.
- In dimension two every normalized capacity of `B²(r)` is `πr²`, squeezed between `w` and `c_Z`.
- For `n ≥ 2`, `1`-normalized does not imply normalized. Let `d(A) = c_Z(A)` for bounded `A ⊂ ℂⁿ`
  and `d(A) = 2 c_Z(A)` for unbounded `A`, with the relative form of `c_Z`. A symplectomorphism `ψ`
  of `ℂⁿ` and its inverse carry bounded sets to bounded sets, so a relative embedding never takes an
  unbounded set into a bounded one, and in each of the three remaining cases `d(A) ≤ d(A′)` follows
  from `c_Z(A) ≤ c_Z(A′)`; scaling preserves boundedness, so `d` is conformal. With the cited
  normalization of `c_Z`, `d(B(1)) = π`, `d(Z(1)) = 2π < ∞`, and
  `d(E(a)) = c_Z(E(a)) = min_j a_j = N₁(a)` for finite `a` by the `1`-normalization Check of §1.2. So `d` is a `1`-normalized relative
  capacity that is not normalized.

*Needs:* §1.2; HeegaardFloer §4.6f.

### 1.5 Hofer–Zehnder capacity

Let `(M, σ)` be a symplectic manifold and `U ⊂ M` open. A smooth `F : M → ℝ` is
**Hofer–Zehnder admissible** for `U` if:
- it is Hofer–Zehnder normalized for `U` (Tau Ceti's `TauCeti.IsHZNormalized`: `F ≥ 0`, its
  support is compact and lies in the interior of `U`, and `F` vanishes on a nonempty open subset
  of `U`);
- it attains its maximum on a nonempty open set;
- every `T`-periodic integral curve of `X_F`, `0 < T ≤ 1`, is constant.

The **Hofer–Zehnder capacity** is `c_HZ(U) = sup{max F : F admissible for U}` in `[0, ∞]`; for
`U = M` it is the intrinsic `c_HZ(M)` (HZ94 Chapter 3, uncertified; CHLS07 §2.3.2). It is Tau
Ceti's `TauCeti.SmoothTwoForm.contractibleHZCapacity σ W U` with the clause "contractible in `W`"
dropped. That `c_HZ` is a normalized capacity is a cited theorem (HZ94 Chapter 3).

CHLS07 §2.3.2 uses the smaller class of *simple* Hamiltonians, whose only critical values are `0`
and `max F`; the section records the resulting supremum `c_HZ^simple(U)` as a variant and claims
only the inequality below.

**Checks.**
- On `B²(r)`, `F = f(π|z|²)` with `f` nonincreasing, equal to `m` near `0` and to `0` near `πr²`,
  and `|f′| < 1`, has `X_F = 2π f′(π|z|²)(y∂_x − x∂_y)`: every orbit is a fixed point or a circle
  of period `1/|f′| > 1`. Such `f` exist for every `m < πr²`, so `c_HZ(B²(r)) ≥ πr²`.
- `X_{sF}` for `sσ` equals `X_F` for `σ`, so `c_HZ(U, sσ) = s c_HZ(U, σ)`; and pushing an
  admissible function forward along a symplectic embedding and extending by zero gives
  monotonicity.
- Every admissible `F` satisfies `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible σ W U F` for
  every `W`, so `c_HZ(U) ≤ contractibleHZCapacity σ W U`.
- On the annulus `A = {1 < |z| < 2}` the contractible capacity is `∞`
  (`TauCeti.contractibleHZCapacity_annulus_eq_top`), while `c_HZ(A) ≤ c_HZ(B²(2))`, which is `4π`
  by the cited theorem: dropping "contractible" changes the value.
- `c_HZ^simple(U) ≤ c_HZ(U)`, since simple admissible functions are admissible.

*Needs:* §1.2; DGFloer §§6.0–6.1, 6.5; HamiltonianReduction §R1a.4; Tau Ceti
`TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible`,
`TauCeti.SmoothTwoForm.contractibleHZCapacity`, `TauCeti.contractibleHZCapacity_annulus_eq_top`,
`TauCeti.SmoothTwoForm.hamiltonianVectorField`.

### Examples

- The ball `B(r)`, the cylinder `Z(r)`, the polydisc `P(π, π)` and the ellipsoid `E(1, 2)` in `ℂ²`:
  `w ≥ πr²` and `c_Z ≤ πr²` for the first two, `c_Z(P(π, π)) ≤ π`, `c_Z(E(1, 2)) ≤ 1 ≤ w(E(1, 2))`.
- The disc `B²(r)`, where every normalized capacity equals the area.
- The annulus in `ℂ`, which separates `c_HZ` from the `π₁`-sensitive capacity.
- The linear map `S` of §1.2, which separates relative capacities from inclusion-monotone
  functions.

### Dependencies

HeegaardFloer §§4.1, 4.6f; DGFloer §§6.0–6.1, 6.5; HamiltonianReduction §R1a.4; Tau Ceti's
symplectic maps, Hofer–Zehnder normalization and `π₁`-sensitive capacity; Mathlib's Euclidean
spaces, Lebesgue measure and smooth embeddings.

## Layer 2: Capacities from closed characteristics and equivariant minimax

### 2.1 Generalized closed characteristics on convex bodies

A **convex body** `K ⊂ ℝ²ⁿ` is a compact convex set with nonempty interior, and
`N_K(x) = {v : ⟨v, y − x⟩ ≤ 0 for all y ∈ K}` is its normal cone at `x ∈ ∂K` (ConvexAnalysisAndDuality §3.7). A
**generalized closed characteristic** on `∂K` is a nonconstant absolutely continuous `T`-periodic
loop `γ : ℝ → ∂K`, `T > 0`, with `γ̇(t) ∈ J N_K(γ(t))` for almost every `t`. Its **action** is
`A(γ) = ½ ∫₀ᵀ ⟨−Jγ̇(t), γ(t)⟩ dt` (AAO14 §2.3 and Definition 2.6; AAO08 §1.3 (1.3.1); HK19 §2.2,
Definition 2.1).

AAO14 Definition 2.6 asks for piecewise smooth loops with one-sided derivatives in `J N_K` at every
time and counts `|A(γ)|`; the absolutely continuous, oriented form here contains that one.

On `ℂⁿ = EuclideanSpace ℂ ι`, `ι` a finite index type, with the real inner product
`⟨u, v⟩ = Re ⟪u, v⟫_ℂ`, the definition is `IsGeneralizedClosedCharacteristic K γ T`: absolute
continuity on `[0, T]` is Mathlib's `AbsolutelyContinuousOnInterval`, and the derivative is asked
to exist at almost every `t`, which absolute continuity already gives. The action is
`closedCharacteristicAction γ T`. Both accept any set `K`; the roadmap uses them for convex bodies.

The section states, to be proved: for finite `a_j > 0`, every generalized closed characteristic on
`∂Ē(a)` has action `m a_j` for some index `j` and some integer `m ≥ 1`
(`exists_closedCharacteristicAction_eq_mul_of_closedEllipsoid`). A route: on `∂Ē(a)` the normal
cone is the ray of `∇q`, `q(z) = Σ_j π|z_j|²/a_j`, so `γ̇ = s(t) J∇q(γ)` with `s ≥ 0` integrable;
then `z_j(t) = e^{2πiσ(t)/a_j} z_j(0)` with `σ(t) = ∫₀ᵗ s`, and `⟨∇q(z), z⟩ = 2q(z) = 2` gives
`A(γ) = σ(T)`. This is positive because `γ` is not constant, and the loop closes up exactly when
`σ(T)/a_j ∈ ℤ` for every `j` with `z_j(0) ≠ 0`.

**Checks.**
- If `∂K` is smooth, `N_K(x)` is the ray of the outer normal `ν(x)`, and generalized closed
  characteristics are the closed characteristics of DGFloer §6.4 oriented by `Jν`.
- A loop that is `C¹` on each of finitely many closed intervals covering a period, with one-sided
  derivatives in `J N_K`, has bounded derivative on each piece and is Lipschitz, hence a
  generalized closed characteristic here and one in AAO14's sense.
- If `0 ∈ int K` and `γ̇ = J n(t)` with `n(t) ∈ N_K(γ(t))`, then `⟨−Jγ̇, γ⟩ = ⟨n, γ⟩ = h_K(n)`, the
  support function, so `A(γ) = ½ ∫ h_K(n(t)) dt > 0`. The reversed loop satisfies `γ̇ ∈ −J N_K` and
  has action `−A(γ)`; the convention `γ̇ ∈ −J N_K`, which is the Hamiltonian flow of a defining
  function under Convention 2, would make every action negative.
- On `∂B(r)` the loops `t ↦ e^{2πit/T} z₀`, `|z₀| = r`, are generalized closed characteristics of
  action `πr²`.
- On `∂Ē(a)`, `z_j(t) = e^{2πit/a_j} z_j(0)` satisfies `γ̇ ∈ J N`, and if it closes up at time `T`,
  its action is `T Σ_j π|z_j|²/a_j = T`; it closes up exactly when `T/a_j ∈ ℤ` for every `j` with
  `z_j(0) ≠ 0`. So the actions are the numbers `m a_j`, and for `a` with `a_i/a_j ∉ ℚ` (`i ≠ j`) the
  closed characteristics are the iterates of the `n` coordinate circles.
- On the polydisc `P̄(π, π)`, whose boundary is not smooth, `t ↦ (e^{2πit}, z₂)` with `|z₂| < 1`
  is a generalized closed characteristic of action `π`.
- Translating `K` by `v` adds `½⟨−J ∫γ̇, v⟩ = 0` to the action; a linear symplectic map preserves
  `A(γ) = ½ ∫ ω₀(γ, γ̇)` and maps characteristics to characteristics; and `γ ↦ sγ` multiplies the
  action by `s²`.

*Needs:* §1.1; ConvexAnalysisAndDuality §3.7; DGFloer §§6.1, 6.4; Mathlib `EuclideanSpace`,
`MeasureTheory.integral`, `AbsolutelyContinuousOnInterval`.

### 2.2 Ekeland–Hofer–Zehnder capacity

The **Ekeland–Hofer–Zehnder capacity** of a convex body `K` is the least action of a generalized
closed characteristic on `∂K`: `c_EHZ(K) = min{A(γ)}`. That the minimum is attained, and that it
equals Clarke's dual minimum, is cited (AAO14 Proposition 2.7; HK19 §2.3), for the loops of
class `W^{1,2}` of HK19 Definition 2.1. The absolutely continuous loops of §2.1 have the same least
action. A `W^{1,2}` loop is absolutely continuous on a period. Conversely, after a translation
putting `0` in `int K`, which changes no action (§2.1), let `γ` be a loop of §2.1 with `γ̇ = J n(t)`,
`n(t) ∈ N_K(γ(t))`. If `K` contains the ball of radius `ρ` about `0`, then `h_K(n) ≥ ρ|n|`, so `γ`
reparametrized by `σ(t) = ∫₀ᵗ h_K(n(τ)) dτ` is Lipschitz with constant `1/ρ`, hence of class
`W^{1,2}`, still a generalized closed characteristic, and of the same action, which is the
integral of the one-form `½ ω₀(z, dz)` along the loop. On `ℂⁿ` the infimum of the actions of §2.1
is `ehzCapacity K`, which is therefore this minimum for every convex body `K`.

The section states, to be proved: for `n ≥ 1` and finite `a_j > 0`, `c_EHZ(Ē(a)) = min_j a_j`
(`ehzCapacity_closedEllipsoid`). By §2.1 every action on `∂Ē(a)` is at least `min_j a_j`, and the
coordinate circle `t ↦ (a_{j₀}/π)^{1/2} e^{2πit/a_{j₀}} e_{j₀}` of an index `j₀` with
`a_{j₀} = min_j a_j`, of period `a_{j₀}`, has action `a_{j₀}`.

The **symplectic homology capacity** of Floer, Hofer and Wysocki is defined first on a smooth
star-shaped domain `W` (a bounded open set, star-shaped about a point `p`, whose smooth boundary is
transverse to the rays from `p`), through the action-filtered symplectic homology of DGFloer
§§7.4–7.5 with coefficients in `𝔽₂`. The closure of `W` is a Liouville domain for the primitive of
`ω₀` whose Liouville field is `½(z − p)` (Tau Ceti's `TauCeti.IsLiouvilleDomain`), and the Reeb
periods of its boundary are the actions of the closed characteristics on `∂W`. For `a ∈ ℝ`, the
group `SH^{<a}_*(W)` is the direct limit, over the Hamiltonians of the direct system that defines
`SH_*(W)` in DGFloer §7.5, of the homology of the subcomplexes `FC^{<a}(H)` of DGFloer §7.4. The
continuation maps of that system can be taken along homotopies with `∂_s H_s ≥ 0`, the slopes
increasing, and these map `FC^{<a}` into `FC^{<a}` (the case `c = 0` of the action estimate of
DGFloer §7.4), so the limit is defined. For `a ≤ b` the inclusions `FC^{<a}(H) ⊂ FC^{<b}(H)`
commute with the continuation maps and induce the structure maps `SH^{<a}_*(W) → SH^{<b}_*(W)`,
which compose, and `SH_*(W)` is the direct limit of the `SH^{<a}_*(W)` as `a → ∞`. For `0 < ε`
below every action of a closed characteristic on `∂W`, `SH^{<ε}_*(W)` is the zero-energy part
`SH^{=0}_*(W) ≅ H_{*+n}(W, ∂W; 𝔽₂)` of DGFloer §7.5, whose tautological exact sequence divides the
generators between the windows `(−ε, ε)` and `(ε, ∞)`; in degree `n` it is
`H_{2n}(W, ∂W; 𝔽₂) = 𝔽₂`, spanned by the fundamental class of `(W, ∂W)`. Then `c_SH(W)` is the
infimum of the `a > ε` for which the structure map `SH^{<ε}_n(W) → SH^{<a}_n(W)` is zero, the level
at which the fundamental class dies (AK22, Introduction, (3)–(4) and the definition of `c_SH`; AK22
§11 recalls the filtered groups as the direct limit over the Hamiltonians on `ℝ²ⁿ` that are
negative on `W`). It is monotone under inclusion among such domains, and for a nonempty open
`U ⊂ ℝ²ⁿ` we put
`c_SH(U) = sup{c_SH(W) : W ⊂ U a smooth star-shaped domain}`, which extends it monotonically (AK22,
Introduction, which cites Floer–Hofer–Wysocki for the extension to all open sets as a capacity).

For every convex body `K`, the capacity of §1.5 and this one agree with `c_EHZ`:
`c_EHZ(K) = c_HZ(int K) = c_SH(int K)`. For smooth boundary this is cited: AAO08 Theorem 1.3
for `c_HZ`, and AK22, Introduction, the Corollary there, proved in §11, for `c_SH`. For
general `K` it follows by approximation. Fix `p ∈ int K` and put `K_s = p + s(K − p)`. For
`0 < s < 1 < t` there are convex bodies `K′` and `K″` with smooth boundary and `K_s ⊂ K′ ⊂ int K`,
`K ⊂ int K″ ⊂ K″ ⊂ K_t`, smooth convex bodies being dense in the Hausdorff metric (AAO08 §2). The
two capacities `c` are monotone under inclusion of open sets (§1.5 and the extension above), and
`c_EHZ` is monotone under inclusion of convex bodies with `c_EHZ(K_s) = s² c_EHZ(K)` (AAO14
Lemma 2.4 and Proposition 2.7), so
`s² c_EHZ(K) ≤ c_EHZ(K′) = c(int K′) ≤ c(int K) ≤ c(int K″) = c_EHZ(K″) ≤ t² c_EHZ(K)`. The same
sandwich shows that any extension of `c_SH` monotone under inclusion takes the value `c_EHZ(K)` on
`int K`. The agreement `c_EHZ(K) = c₁(K)` with the first Ekeland–Hofer capacity is stated in §2.5,
where `c₁` is defined, by the same sandwich.

**Checks.**
- `c_EHZ(B̄(r)) = πr²`, by the Hopf circles of §2.1, all of whose closed characteristics they are.
- `c_EHZ(Ē(a)) = min_j a_j`, by the period computation of §2.1.
- `c_EHZ(P̄(π, π)) = π`. The loop on a face in §2.1 gives `≤`. And `B⁴(1) ⊂ P(π, π) ⊂ Z(1)`, with
  `c_HZ` normalized (cited), gives `c_HZ(P(π, π)) = π`, so the agreement gives
  `c_EHZ(P̄(π, π)) = c_SH(P(π, π)) = π`. The boundary of `P̄(π, π)` has corners, so the smooth case
  of the agreement does not reach it.
- `c_EHZ(sK) = s² c_EHZ(K)`, and `c_EHZ` is invariant under translations and linear
  symplectic maps.
- Reversing every loop changes the sign of every action; the minimum of `|A|` over unoriented
  characteristics, as in AAO14 Proposition 2.7, is the same number.
- Viterbo's inequality `c(K)ⁿ ≤ n! vol(K)` holds for the Gromov width of §1.3: symplectic
  embeddings do not increase volume (Convention 4), so a ball `B(r) ↪ K` has
  `(πr²)ⁿ/n! ≤ vol(K)` (§1.1). For `c_EHZ` it
  fails for some convex `K` in every dimension `2n ≥ 4` (HKO26 Theorem 1.3, cited), so `c_EHZ` and
  the Gromov width differ on convex bodies.
- For the ball, `SH^{<ε}_n(B(r)) = H_{2n}(B(r), ∂B(r); 𝔽₂) = 𝔽₂`, while `SH_*(W) = 0` for every
  smooth star-shaped `W` (AK22 §11, cited; for the ball, a Check of DGFloer §7.5). A class that
  vanishes in the direct limit vanishes at some finite level, so `c_SH(W) < ∞`, and
  `c_SH(B(r)) = πr²` by the agreement above. The unfiltered group, zero on all these domains,
  separates none of them: a definition through the vanishing of `SH_*(W)` alone gives no number.

*Needs:* §§1.3, 1.5, 2.1; DGFloer §§7.4–7.5; Tau Ceti `TauCeti.IsLiouvilleDomain`.

### 2.3 The Fadell–Rabinowitz index

Let `X` be a paracompact Hausdorff space with a continuous action of `S¹ = ℝ/ℤ`,
`X_{hS¹} = ES¹ ×_{S¹} X` its Borel construction, `c : X_{hS¹} → BS¹` the classifying map, and `u ∈ H²(BS¹; ℚ)` the
first Chern class of the universal line bundle (CharacteristicClasses §3.0). The
**Fadell–Rabinowitz index** of `X` is `ind_FR(X) = sup{k ≥ 1 : c*(u^{k−1}) ≠ 0 in H*(X_{hS¹}; ℚ)}`
for `X ≠ ∅`, and `ind_FR(∅) = 0` (FR78, uncertified; GR24 §1.2 and §2.2). Cohomology is singular
cohomology with rational coefficients (AlgebraicTopology §2.1); the Borel construction
`ES¹ ×_{S¹} X` is that of GeneralizedCohomology §5.7 for the torus `S¹`, and its rational
cohomology is the singular cohomology of that space. GR24 §1.2 writes the index as
`max{k : c*(u^k) ≠ 0}`, which is one less on nonempty sets; with that convention the unit sphere
of `ℂᵏ` would have index `k − 1`, and the Ekeland–Hofer values of §2.5 would shift.

**Checks.**
- `ind_FR(X) ≥ 1` for `X ≠ ∅`, and `ind_FR(X) = ∞` if `X` has a fixed point, since `BS¹` is then a
  retract of `X_{hS¹}`.
- An equivariant map `X → X′` gives `ind_FR(X) ≤ ind_FR(X′)`.
- A free orbit has index `1`: its Borel construction is contractible.
- The unit sphere of `ℂᵏ` with weights `w₁, …, w_k ≠ 0` has index `k`: its Borel construction has
  the rational cohomology of `ℂP^{k−1}`, with `u` a generator.
- The circle `S¹/(ℤ/2)` has index `1` with rational coefficients, but with integral coefficients
  the same recipe gives `∞`: its Borel construction is `B(ℤ/2) = ℝP^∞`, where `u` pulls back to the
  nonzero class of `H²(ℝP^∞; ℤ) = ℤ/2` and all its powers are nonzero.

*Needs:* GeneralizedCohomology §5.7; CharacteristicClasses §3.0; AlgebraicTopology §2.1.

### 2.4 The loop space, the action functional and the group Γ

Let `E = H^{1/2}(S¹, ℝ²ⁿ)` be the Hilbert space of loops `x(t) = Σ_{k∈ℤ} e^{2πkJt} x_k`, `x_k ∈ ℝ²ⁿ`,
with `Σ |k| |x_k|² < ∞` and inner product `⟨x, y⟩ = ⟨x₀, y₀⟩ + 2π Σ_k |k| ⟨x_k, y_k⟩`. It splits as
`E = E⁻ ⊕ E⁰ ⊕ E⁺` by the sign of `k`, with projections `x ↦ x^±, x⁰`, and `S⁺` is the unit sphere
of `E⁺`. The circle acts by `(θ·x)(t) = x(t + θ)`. The **action functional** is
`A₀(x) = ½‖x⁺‖² − ½‖x⁻‖²`, and for a smooth `H : ℝ²ⁿ → ℝ` of at most quadratic growth
`A_H(x) = A₀(x) − ∫₀¹ H(x(t)) dt` (CHLS07 §2.3.1; GR24 §1.2).

For such `H`, **Ekeland–Hofer's group** `Γ_H` consists of the homeomorphisms of `E` of the form
`h(x) = e^{γ⁺(x)} x⁺ + x⁰ + e^{γ⁻(x)} x⁻ + K(x)`, where `γ^± : E → ℝ` are continuous,
`S¹`-invariant and bounded on bounded sets, `K : E → E` is continuous, `S¹`-equivariant and maps
bounded sets to relatively compact sets, and for some `ρ > 0` all of `γ⁺, γ⁻, K` vanish at every
`x` with `A_H(x) ≤ 0` or `‖x‖ ≥ ρ` (GR24 §1.2; EH90, uncertified). The **pseudo-index** of an
`S¹`-invariant `ξ ⊂ E` is `ind_H(ξ) = inf_{h ∈ Γ_H} ind_FR(ξ ∩ h(S⁺))`.

**Checks.**
- On the single mode `x(t) = e^{2πkJt} x_k`, `−Jẋ = 2πk x`, so
  `½ ∫ ⟨−Jẋ, x⟩ dt = πk|x_k|² = A₀(x)`: the functional extends the action of §2.1 from smooth loops.
- `A₀` restricts to `½‖x‖²` on `E⁺`, so `A₀ = ½` on `S⁺`.
- The circle acts by isometries preserving `E^±`, `E⁰` and `A₀`; its fixed points are the constant
  loops `E⁰`; on `S⁺` it has no fixed point, but a loop of the single mode `k ≥ 2` has stabilizer
  `ℤ/k`, which is why §2.3 uses rational coefficients.
- The identity lies in `Γ_H`. Since `ind_FR` is invariant under equivariant homeomorphisms,
  `ind_FR(h(ξ) ∩ S⁺) = ind_FR(ξ ∩ h⁻¹(S⁺))`, so the variant `inf_h ind_FR(h(ξ) ∩ S⁺)`, which moves
  `ξ` instead of `S⁺`, is the same pseudo-index once `Γ_H` is closed under inverses (EH90, cited).

*Needs:* §2.3; DGFloer §6.1; Mathlib `AddCircle`, `AddCircle.fourierCoeff`.

### 2.5 Ekeland–Hofer capacities

The class `𝓕` consists of the smooth `H : ℝ²ⁿ → [0, ∞)` that vanish on a nonempty open set and
satisfy `H(z) = a|z|²` for `|z|` large, for some `a > π` with `a ∉ πℕ` (CHLS07 §2.3.1). For
`H ∈ 𝓕` and `k ≥ 1`, `c_k(H) = inf{sup A_H(ξ) : ξ ⊂ E S¹-invariant, ind_H(ξ) ≥ k}`. For bounded
`A ⊂ ℝ²ⁿ`, `c_k(A) = inf{c_k(H) : H ∈ 𝓕 vanishes on a neighbourhood of Ā}`, and for unbounded `A`,
`c_k(A) = sup{c_k(A′) : A′ ⊂ A bounded}`. These are the **Ekeland–Hofer capacities** (EH90,
uncertified; CHLS07 §2.3.1; GR24 §1.2).

Cited facts, not consequences of the definition: each `c_k` is a relative capacity, `c₁` is
normalized and `c_k` is `k`-normalized, `c_k(Ē(a)) = N_k(a)` (EH90 Proposition 4),
`c_k(P̄(a)) = k min_j a_j` (EH90 Proposition 5), and the `c_k` agree on ellipsoids with the Gutt–Hutchings
capacities (GH18 §1, (1.3) and Example 1.8 (1.12)) and on star-shaped domains in general (GR24 §1.1).

For every convex body `K`, `c₁(K) = c_EHZ(K)`, so `c₁` joins the agreement of §2.2. For smooth
boundary this is cited (AAO08 Theorem 1.3). For general `K` it follows by the sandwich of §2.2:
`c₁` is monotone under inclusion, and `c₁(K) = c₁(int K)` since both are computed from Hamiltonians
vanishing near `K`, the closure of `int K`. For smooth boundary and `0 ∈ int K` the first
Gutt–Hutchings capacity, from positive `S¹`-equivariant symplectic homology, agrees with `c₁` on the
star-shaped domain `int K` (GR24 Theorem 1.2), hence with `c_EHZ(K)` as well.

**Checks.**
- `c_k(H) ≤ c_{k+1}(H)`, since `ind_H(ξ) ≥ k + 1` implies `ind_H(ξ) ≥ k`; hence `c_k ≤ c_{k+1}`.
- `A ⊂ A′` implies `c_k(A) ≤ c_k(A′)`: a Hamiltonian vanishing near `Ā′` vanishes near `Ā`.
- `H_s(z) = s² H(z/s)` lies in `𝓕` with the same slope `a`, and `A_{H_s}(s x) = s² A_H(x)`.
  Conjugation by `x ↦ s x` carries `Γ_H` onto `Γ_{H_s}`, but turns `ind_{H_s}(sξ)` into the
  pseudo-index of `ξ` computed with the sphere of radius `s^{−1}` of `E⁺` in place of `S⁺`. So the
  two identities reduce `c_k(sA) = s² c_k(A)` to the independence of the pseudo-index from that
  radius, which this Check does not prove; the conformality itself is among the cited facts above
  (EH90).
- With the cited values: `c_k(B(r)) = ⌈k/n⌉ πr² = ⌊(k + n − 1)/n⌋ πr²`, matching CHLS07 §2.3.1,
  so `c₁ = ⋯ = c_n = πr²` and `c_{n+1} = 2πr²`; `c_k(Z(r)) = N_k(πr², ∞, …, ∞) = kπr²`; and
  `c₁(Ē(a)) = min_j a_j = c_EHZ(Ē(a))`.
- On the polydisc, the cited value `c₁(P̄(π, π)) = 1 · min(π, π) = π` (EH90 Proposition 5) agrees
  with `c_EHZ(P̄(π, π)) = π` of §2.2, as the agreement on convex bodies requires there, where the
  boundary has corners and only the approximation step applies.

*Needs:* §§1.1–1.2, 2.2, 2.4.

### Examples

- `Ē(1, 2) ⊂ ℂ²`: closed characteristics of actions `1, 2, 2, 3, 4, 4, …`, `c_EHZ = 1`.
- The polydisc `P̄(π, π)`, whose generalized characteristics run along the faces.
- The circle with stabilizer `ℤ/2`, which separates rational from integral indices.
- The single-mode loops of `E`, whose finite stabilizers force rational coefficients.

### Dependencies

ConvexAnalysisAndDuality §3.7; DGFloer §§6.1, 6.4; GeneralizedCohomology §5.7;
CharacteristicClasses §3.0; AlgebraicTopology §2.1; Layer 1; Mathlib's Fourier coefficients on
`AddCircle` and integrals. §2.2 also needs DGFloer §§7.4–7.5 (filtered Floer complexes and
symplectic homology) and Tau Ceti's Liouville domains.

## Layer 3: Ellipsoid embedding functions

### 3.1 Ellipsoid embedding function

For a symplectic four-manifold `(X, ω)` of finite volume `vol X = ∫_X |ω²/2|` (Convention 4) and
`x ≥ 1`, the **ellipsoid embedding function** is `c_X(x) = inf{λ > 0 : E(1, x) ↪ (X, λω)}`
(CGHMP (1.1); MSi25 §1.2 (1.2.3), with closed ellipsoids). Since `z ↦ z/√λ` carries
`(E(a), ω₀/λ)` onto `(E(a/λ), ω₀)`, equivalently `c_X(x) = inf{λ : E(1/λ, x/λ) ↪ (X, ω)}`. The
**volume constraint** is `c_X(x) ≥ (x/(2 vol X))^{1/2}`.

**Checks.**
- An embedding `E(1, x) ↪ (X, λω)` gives `x/2 = vol E(1, x) ≤ λ² vol X`, the volume constraint:
  it carries the Liouville measure of `E(1, x)`, Lebesgue measure, onto the restriction of
  `µ_{λω}` to its image, and `µ_{λω} = λ² µ_ω` (Convention 4,
  `MeasurableEmbedding.map_liouvilleMeasure` and `TauCeti.SmoothTwoForm.liouvilleMeasure_smul`).
- `c_X` is nondecreasing, since `E(1, x) ⊂ E(1, x′)` for `x ≤ x′`, and `c_{(X, sω)} = c_{(X, ω)}/s`.
- `c_X(1) = 1/w(X)`, with `w` the Gromov width of §1.3: `E(1, 1)` is the ball of area `1`, and it
  embeds into `(X, λω)` whenever `1 < λ w(X)`.
- For the ball `X = E(1, 1)`: `E(1, x) ⊂ E(x, x)` and `(E(x, x), ω₀) ≅ (E(1, 1), x ω₀)` give
  `c_X(x) ≤ x`, while the volume constraint is `√x`; at `x = 1` both are `1`.
- Replacing open by closed ellipsoids in the domain or the target gives the same function, since
  `Ē(a) ⊂ E(s a)` for `s > 1`.
- MS12 (1.1) defines `c(a) = inf{µ : E(1, a) ↪ B(µ)}` with closed ellipsoids indexed by squared
  radii; in areas these are `Ē(π, πa)` and `Ē(πµ, πµ)`, so `c(a) = c_{E(1,1)}(a)`, and MS12's bound
  `c(a) ≥ √a` is the volume constraint for `vol E(1, 1) = 1/2`.

*Needs:* §§1.1–1.3; DifferentialGeometry §5.5a; SmoothBundlesConnections §B2.4; Tau Ceti
`TauCeti.SmoothTwoForm.liouvilleMeasure`, `MeasurableEmbedding.map_liouvilleMeasure`,
`TauCeti.SmoothTwoForm.liouvilleMeasure_smul`,
`TauCeti.SymplecticForm.liouvilleMeasure_constSmooth_stdSymplecticForm`; Mathlib
`MeasureTheory.volume`.

### 3.2 Full fillings

A symplectic manifold `(D, ω_D)` of finite volume **fully fills** a symplectic manifold `(M, ω)` of
the same dimension and finite volume if `sup{vol(D, s ω_D) : (D, s ω_D) ↪ (M, ω)} = vol M`, with
the volumes of Convention 4 (MSi25 Theorem A (i)). For a **full packing**, `D` is a finite disjoint
union of balls.

**Checks.**
- Every `D` of finite volume fully fills itself, by the identity with `s = 1`.
- For `D = E(1, x)` and a four-manifold `X`, `(E(1, x), ω₀/λ)` has volume `x/(2λ²)`, so `E(1, x)`
  fully fills `X` exactly when `c_X(x) = (x/(2 vol X))^{1/2}`.
- Fully filling `(M, ω)` and `(M, tω)` are equivalent for `t > 0`: both sides of the defining
  equality scale by `t^n`, since `(D, s ω_D) ↪ (M, tω)` exactly when `(D, (s/t) ω_D) ↪ (M, ω)`
  and `vol(N, tσ) = tⁿ vol(N, σ)` for every `(N, σ)` (`TauCeti.SmoothTwoForm.liouvilleMeasure_smul`).
- A ball of area `1` does not fully fill the polydisc `P(1, 1)` of volume `1`: by nonsqueezing,
  cited, embedded balls have area at most `1` and volume at most `1/2`.

*Needs:* §§1.3, 3.1; SmoothBundlesConnections §B2.4; Tau Ceti
`TauCeti.SmoothTwoForm.liouvilleMeasure`, `TauCeti.SmoothTwoForm.liouvilleMeasure_smul`.

### 3.3 Infinite staircases

The function `c_X` **has an infinite staircase** if on some bounded interval it is piecewise linear
with infinitely many corners, its pieces alternate between up-sloping and horizontal segments, and
the corners accumulate at a single point `a_acc`, the **accumulation point**; piecewise linear here
means piecewise linear on every compact subinterval that avoids `a_acc`. An **outer corner** is
a corner where an up-sloping piece is followed by a horizontal one, and an **inner corner** one
where a horizontal piece is followed by an up-sloping one. This is the shape MSi25 §1.2b describes
for the ball and calls an infinite staircase, with its accumulation point and its outer and inner
corners. CGHMP Definition 1.2 uses the same name for a wider notion, which this roadmap calls an
**infinite staircase in CGHMP's sense**: the graph of `c_X` has infinitely many non-smooth points.

**Checks.**
- An infinite staircase is one in CGHMP's sense: its infinitely many corners are non-smooth points.
- A piecewise linear function with finitely many corners on each bounded interval has no infinite
  staircase; it can still have one in CGHMP's sense, for instance a function with a corner at every
  integer. The two notions differ.
- On `[1, 2)`, the continuous `f` with `f(1) = 1`, slope `1` on `[2 − 2^{−k}, 2 − 2^{−k−1}]` for `k`
  even and slope `0` for `k` odd has an infinite staircase with `a_acc = 2`; its outer corners are
  the points `2 − 2^{−k−1}` with `k` even, and `f(x) → 1 + Σ_{k even} 2^{−k−1} = 5/3` as `x → 2`.

*Needs:* §3.1.

### 3.4 Stabilized ellipsoid embedding functions

For a symplectic four-manifold `(X, ω)`, `N ≥ 0` and `x ≥ 1`, the **stabilized ellipsoid embedding
function** is `c_{X×ℂ^N}(x) = inf{λ > 0 : E(1, x) × ℂ^N ↪ (X × ℂ^N, λω ⊕ ω₀)}` (MSi25 §1.3 (1.3.1);
CGHM18 §1). Since `(ℂ^N, λω₀) ≅ (ℂ^N, ω₀)`, equivalently it is the infimum of the `λ` with
`E(1/λ, x/λ) × ℂ^N ↪ X × ℂ^N`. For `N = 0` it is `c_X`.

**Checks.**
- `c_{X×ℂ^N}` is nondecreasing in `x`.
- `c_{X×ℂ^N}(x) ≤ c_X(x)`: an embedding `E(1, x) ↪ (X, λω)` times the identity of `ℂ^N` embeds the
  products. Likewise `c_{X×ℂ^{N+1}} ≤ c_{X×ℂ^N}`.
- For `X = E(1, 1)`, `c_{X×ℂ^N}(x) ≤ x`.
- Replacing `ω` by `µω` divides the function by `µ`.
- For `N ≥ 1` the target has infinite volume, so the argument of §3.1 gives no lower bound; lower
  bounds for the stabilized function are theorems, not part of the definition.

*Needs:* §§1.2, 3.1.

### Examples

- The ball `E(1, 1)`, with `√x ≤ c(x) ≤ x`, and MS12's function as its ellipsoid embedding function.
- The polydisc `P(1, 1)`, which a ball does not fully fill.
- The model staircase on `[1, 2)` of §3.3 and the integer-cornered function, an infinite staircase
  in CGHMP's sense only, separating the two staircase notions.

### Dependencies

Layer 1; Mathlib's Lebesgue measure. §§3.1–3.2 also need SmoothBundlesConnections §B2.4 and Tau
Ceti's Liouville measure for volumes, and §3.1 DifferentialGeometry §5.5a.

## Layer 4: Relative first Chern numbers

### 4.1 Relative Euler numbers over surfaces

Let `S` be a compact oriented surface, possibly with boundary, `E → S` an oriented real vector
bundle of rank two, and `s_∂` a nowhere-vanishing section of `E` over `∂S`. The **relative Euler
number** `e(E, s_∂) ∈ ℤ` is the signed count of zeros, with the local indices of
CharacteristicClasses §2.3, of a section of `E` that extends `s_∂` and is transverse to the zero
section; equivalently, the relative Euler class, the primary obstruction to extending `s_∂`
(CharacteristicClasses §2.2), evaluated on the fundamental class of `(S, ∂S)`. For a complex vector
bundle `E` of rank `r ≥ 1` and a trivialization `τ` of `E` over `∂S`, the **relative first Chern
number** is `c₁(E, τ) = e(det E, s_τ)`, where `det E` carries the complex orientation of
CharacteristicClasses §3.0 and `s_τ` is the section of `det E` over `∂S` that `det τ` sends to `1`
(Hut14 §3.2).

The section states, to be proved, that `e(E, s_∂)` depends only on the homotopy class of `s_∂`
through nowhere-vanishing sections, and that `c₁(E, τ)` depends only on the homotopy class of `τ`.
SurfacesInFourManifolds §2.4 states the relative Euler class of the normal bundle of a neat
codimension-two submanifold with a boundary framing; this section is the general form, for any
oriented rank-two bundle over a surface, and agrees with it on normal bundles of surfaces. For a
closed surface the number is the Euler number, and Tau Ceti's
`TauCeti.VectorBundleOrientation.evalFundamentalClass_eulerClass_eq_sum_sign` proves that it is the
sum of the local indices of the zeros of a section transverse to the zero section; this section
extends that count to surfaces with boundary. In the organisation of the library the section
belongs in CharacteristicClasses, in its layer C2 (Thom, Euler and Gysin theory), after its §2.3.

**Checks.**
- If `∂S = ∅`, `e(E, ∅) = ⟨e(E), [S]⟩`, the Euler number of CharacteristicClasses §2.3.
- On the closed disc with the trivial line `ℂ`, `s_∂ = z^d` gives `e = d`: `z^d − δ`, `δ` small, has
  `d` simple zeros of index `+1`. So `s_∂ = 1` gives `0` and `s_∂ = z` gives `1`: the boundary
  section is part of the data.
- Replacing `s_∂` on one boundary circle `C`, oriented as part of `∂S`, by `g s_∂` with `g : C → S¹`
  of degree `d` adds `d`.
- The number is additive when surfaces are glued along boundary circles on which the sections
  agree.
- For the conjugate line, `e(L̄, s̄_∂) = −e(L, s_∂)`; on the disc, `z̄` has one zero of index `−1`.

*Needs:* CharacteristicClasses §§2.2–2.3, 3.0; AlgebraicTopology §6.4.

### 4.2 Weighted links and relative classes

Let `M` be a smooth manifold. A **weighted link** `α = {(α_i, m_i)}` in `M` is a finite set of
pairwise disjoint embedded oriented circles `α_i ⊂ M` with positive integer weights `m_i`; its class
is `[α] = Σ m_i [α_i] ∈ H₁(M; ℤ)`. The orbit sets of a stable Hamiltonian structure on a
three-manifold, a contact form in particular, are those of EmbeddedContactHomologyDictionary §1.3:
weighted links whose circles are embedded Reeb orbits. For weighted links `α` and
`β = {(β_j, n_j)}`, `H₂(M, α, β)` is the set of
singular two-chains `Σ` in `M` with `∂Σ = Σ_i m_i α_i − Σ_j n_j β_j`, modulo boundaries of
three-chains (Hut14 §3.1). A **representative** of `Z ∈ H₂(M, α, β)` is a smooth map
`f : S → [−1, 1] × M`, `S` a compact oriented surface, that maps each component of `∂S` by an
orientation-preserving covering onto some `{1} × α_i` or by an orientation-reversing covering onto
some `{−1} × β_j`, the degrees of the coverings onto `{1} × α_i` adding up to `m_i` and those onto
`{−1} × β_j` to `n_j` in absolute value, and whose composite with the projection to `M` has class
`Z` (Hut14 §3.2). For a cobordism `X` whose boundary is `Y₊ ⊔ −Y₋`, with `α ⊂ Y₊` and
`β ⊂ Y₋`, `H₂(X, α, β)` is the case `M = X`. When `M` is a three-manifold, the weighted links and
the sets `H₂(M, α, β)` are those of EmbeddedContactHomologyDictionary §1.4, which identifies the
chain-level set with a subset of `H₂(M, |α| ∪ |β|; ℤ)`; this section states them in a manifold of
any dimension and agrees with that section in dimension three. In the organisation of the library
the section belongs in EmbeddedContactHomologyDictionary Layer 1 (stable Hamiltonian structures,
orbits and relative classes), beside its §1.4.

The section states, to be proved: `H₂(M, α, β)` is nonempty exactly when `[α] = [β]`, and then it
is an affine space over `H₂(M; ℤ)`; adding chains gives `H₂(M, α, β) × H₂(M, β, γ) → H₂(M, α, γ)`;
every class has a representative. In dimension three the first three are statements of
EmbeddedContactHomologyDictionary §1.4, whose route, through the exact sequence of the pair
`(M, |α| ∪ |β|)` and `H₂(|α| ∪ |β|) = 0`, works in every dimension.

**Checks.**
- The class `0 ∈ H₂(M, α, α)` is represented by the trivial cylinder, the map
  `[−1, 1] × α_i → [−1, 1] × M` repeated `m_i` times.
- For the unknot `α ⊂ S³` with weight `1`, `H₂(S³, α, ∅)` is one point, represented by a Seifert
  disc.
- For `α = S¹ × {p} ⊂ S¹ × S²` with weight `1`, `[α] ≠ 0` in `H₁ = ℤ`, so `H₂(S¹ × S², α, ∅) = ∅`.

*Needs:* AlgebraicTopology §2.1; ContactGeometry §2.1; EmbeddedContactHomologyDictionary §§1.3 and
1.4.

### 4.3 Relative first Chern numbers

Let `E → M` be a complex vector bundle of rank `r ≥ 1`, `α` and `β` weighted links in `M`, and `τ`
a trivialization of `E` over each circle of `α` and of `β`. For `Z ∈ H₂(M, α, β)` with
representative `f`, the **relative first Chern number** is `c_τ(Z) = c₁(f_M*E, f*τ)`, the number of
§4.1 for the pullback of `E` along the projection `f_M` of `f` to `M`, with the trivialization
pulled back from `τ` along `∂S` (Hut14 §3.2 and Exercise 3.2). The section states, to be proved,
that `c_τ(Z)` depends only on `Z` and on the homotopy classes of the trivializations.

The bundle is part of the data, and the instances in use are:
- a contact three-manifold `(Y, λ)`, with `E = ker λ` and a complex structure compatible with
  `dλ`, and orbit sets `α`, `β`;
- a stable Hamiltonian structure `(ω, λ)` on a three-manifold (`dω = 0`, `λ ∧ ω > 0`,
  `ker ω ⊂ ker dλ`), with `E = ker λ` and a complex structure compatible with `ω`;
- the mapping torus of an area-preserving diffeomorphism of a surface, with `E` the vertical
  tangent line;
- a cobordism `X` with an almost complex structure `J`, with `E = (TX, J)` of rank two, or the
  vertical tangent line of a fibration over a surface;
- a map `u` from a surface to a target `W`, with `E = TW` pulled back along `u`.

For a stable Hamiltonian structure `(λ, ω)` on a three-manifold, `E = ker λ` with a complex
structure compatible with `ω`, and positively transverse weighted links `α`, `β` (orbit sets in
particular), `c_τ(Z)` is the relative first Chern number of EmbeddedContactHomologyDictionary §3.1:
both count the zeros of a generic section of the pulled-back plane field that is nonvanishing on
`∂S` with winding number zero relative to `τ`, and for this line bundle that count is the number
`e(f_M*E, s_τ)` of §4.1, which depends only on the homotopy class of the boundary section. This
section is the general form, for any complex bundle over any manifold.

**Checks.**
- For `α = β = ∅`, `Z ∈ H₂(M; ℤ)` and `c_τ(Z) = ⟨c₁(E), Z⟩`.
- The class `0 ∈ H₂(M, α, α)` of the trivial cylinder, with the same `τ` at both ends, has
  `c_τ(0) = 0`: the `τ`-constant section extends without zeros over `[−1, 1] × α_i`.
- `c_τ(Z₁ + Z₂) = c_τ(Z₁) + c_τ(Z₂)` for `Z₁ ∈ H₂(M, α, β)` and `Z₂ ∈ H₂(M, β, γ)`, with the same
  trivialization over `β`.
- `c_τ(Z) − c_τ(Z′) = ⟨c₁(E), Z − Z′⟩` for `Z, Z′ ∈ H₂(M, α, β)` (Hut14 Exercise 3.2(b)).
- If the section `s_{τ′}` of §4.1 is `g_i s_τ` over `α_i` and `h_j s_τ` over `β_j`, with `g_i`, `h_j`
  circle-valued of degrees `d_i`, `e_j`, then
  `c_{τ′}(Z) = c_τ(Z) + Σ_i m_i d_i − Σ_j n_j e_j`, by the third Check of §4.1, since `∂S` covers
  `α_i` with degree `m_i` and `β_j` with degree `−n_j`.
- On `M = ℂ` with the trivial line, `α` the unit circle with weight `1`, `β = ∅` and `Z` the class
  of the unit disc: the product trivialization gives `c_τ(Z) = 0`, and the trivialization whose
  section `s_{τ′}` is `z` times the product one gives `1`. So `c_τ` is not a function of `Z` alone.
- For `E = L ⊕ ℂ^{r−1}` with `τ = τ_L ⊕ id`, `c_τ` equals the number for `L`, since
  `det(L ⊕ ℂ^{r−1}) ≅ L`.

*Needs:* §§4.1–4.2; CharacteristicClasses §3.0; EmbeddedContactHomologyDictionary §3.1.

### Examples

- The disc with boundary sections `z^d`, the basic computation of every relative number.
- The unknot in `S³` with its Seifert disc, and the circle `S¹ × {p} ⊂ S¹ × S²`, which bounds no
  relative class.
- The trivial cylinder over an orbit set, whose number vanishes.

### Dependencies

CharacteristicClasses §§2.2–2.3, 3.0; AlgebraicTopology §§2.1, 6.4; ContactGeometry §2.1;
EmbeddedContactHomologyDictionary §§1.3, 1.4 and 3.1.

## Layer 5: Legendrian links in the standard contact three-space

### 5.1 Legendrian links, projections and Reeb chords

A **Legendrian link** `Λ ⊂ (ℝ³, ξ_st)` is a compact one-dimensional submanifold without boundary,
with components `Λ₁, …, Λ_c`, tangent to `ξ_st`; it is a Legendrian submanifold of `J¹ℝ` in the
sense of ContactGeometry §5.3. Its **front** is its image `F(Λ)` under the front projection and its
**Lagrangian projection** is its image under `(x, y, z) ↦ (x, y)` (Convention 5). A **Reeb chord**
is a trajectory `{(x, y)} × [z₋, z₊]` of `∂_z` of positive length `z₊ − z₋` with both endpoints
`a^± = (x, y, z_±)` on `Λ`; Reeb chords correspond to the double points of the Lagrangian projection
(EN18 §3.1). `Λ` is **chord-generic** if its Lagrangian projection is an immersion whose only
multiple points are finitely many transverse double points, and **front-generic** if its front has
only semicubical cusps and transverse double points, with distinct `x`-coordinates (EN18 §2.1). The
**cusp points** of `Λ` are the points at which the restriction of `dx` to `Λ` vanishes; when `Λ` is
front-generic they are finitely many, one over each cusp of the front. A **strand** is a connected
component of `Λ` minus its cusp points, seen through its front projection: `dx` does not vanish on
it, so `x` is strictly monotone along it and the strand is `{(x, f′(x), f(x)) : x ∈ I}` for a
function `f` on an open interval `I`; its front image is the graph of `z = f(x)`, whose slope is the
`y`-coordinate. A strand lies in `Λ`, not in the front: over a crossing of the front lie two points
of `Λ`, with the same `x` and `z` and different `y`, and they lie on two different strands (EN18
Remark 3.4).

`Λ` is recovered from its front by `y = dz/dx`: the curve over the graph of a function `f` is
horizontal for `α₀` exactly when its `y`-coordinate is `f′`
(`TauCeti.isHorizontalMap_innerProductContactForm_graph_iff`), a horizontal curve whose front is
regular off a closed discrete set of times is determined by its front
(`TauCeti.eq_of_isHorizontalMap_innerProductContactForm_of_codiscrete`), and for front-generic `Λ`
the form `dx` vanishes on `Λ` only at the finitely many cusp points.

The section states, to be proved: the Lagrangian projection restricted to `Λ` is an immersion; the
Reeb chords with no endpoint at a cusp point
are the pairs of strands `f₊ > f₋`, both defined near a point `x₀`, at which `x₀` is a critical
point of `f₊ − f₋`, the chord lying over `(x₀, f₊′(x₀))`; and such a chord is a transverse double
point of the Lagrangian projection exactly when `x₀` is a nondegenerate critical point. Hence, if no
Reeb chord ends at a cusp point and no three points of `Λ` have the same Lagrangian projection (no
three strands with equal slopes at the same `x`), `Λ` is chord-generic exactly when these critical
points are nondegenerate. Without the second assumption nondegeneracy of every pair does not
suffice, and the definition's exclusion of multiple points of higher order is a separate condition
(Checks).

**Checks.**
- The **standard unknot** has front `z = ±(1 − x²)^{3/2}`, `|x| ≤ 1`, with two semicubical cusps
  at `x = ±1` and no crossings. Its Lagrangian projection `y = ∓3x(1 − x²)^{1/2}` is a figure
  eight with one double point, at `x = 0`, and its one Reeb chord runs from `z = −1` to `z = 1`,
  of length `2`, at the nondegenerate maximum of `f₊ − f₋ = 2(1 − x²)^{3/2}`.
- A front crossing is not a Reeb chord: there the two strands have equal `z` and different slopes.
- Pairwise nondegeneracy does not exclude triple points. Near `x = 0` take the strands `f₀ = 0`,
  `f₁ = 1 + x²` and `f₂ = 2 + 2x²`, closed up to a link away from `x = 0` by generic cusps and
  crossings. The differences `f₁ − f₀`, `f₂ − f₀`, `f₂ − f₁` have second derivatives `2, 4, 2` at
  `0`, so all three critical points are nondegenerate; but the points `(0, 0, 0)`, `(0, 0, 1)` and
  `(0, 0, 2)` of `Λ` all project to `(0, 0)`, a triple point carrying three chords, of lengths
  `1, 1, 2`. Such a link is not chord-generic.

*Needs:* ContactGeometry §5.3; Tau Ceti `TauCeti.innerProductContactForm`.

### 5.2 Rotation and Thurston–Bennequin numbers

For an oriented component `K`, the **rotation number** `rot(K)` is the degree of the unit tangent
map of the immersed oriented curve that is the Lagrangian projection of `K`; for front-generic `Λ`,
`rot(K) = ½(D − U)` in the front, with `D` and `U` the numbers of cusps traversed downwards and
upwards. For chord-generic `Λ` the **Thurston–Bennequin number** `tb(Λ)` is the writhe of the
Lagrangian projection; for front-generic `Λ` it is the writhe of the front, with the strand of
smaller slope passing in front, minus half the number of cusps (EN18 §2.2; Ng03 §2.2).

CombinatorialHeegaardFloer §3.11 states the bidegrees of its Legendrian grid invariants `λ±`
through the Thurston–Bennequin and rotation numbers of a grid diagram; this section defines the
two numbers for Legendrian links in `(ℝ³, ξ_st)` from their projections, and the grid invariants
are not used here.

**Checks.**
- The standard unknot has `tb = −1` and `rot = 0`: its front has writhe `0` and two cusps, one
  traversed downwards and one upwards; its figure-eight projection has winding number `0`.
- Reversing the orientation of `K` negates `rot(K)` and does not change `tb`.
- Adding a zigzag to a strand adds two cusps and no crossing, so it lowers `tb` by `1` and changes
  `rot` by `±1`.
- The writhe of the front alone is `0` on the standard unknot, not `−1`: the cusp correction is part
  of the definition.

*Needs:* §5.1.

### 5.3 Maslov potentials and degrees of chords

Let `Λ` be front-generic, so that each cusp point lies over a semicubical cusp of the front (§5.1):
the two strands that end there lie over the same side of the cusp, one above the other near it, and
they are different strands, since each component has at least two cusp points (where `x` is
largest and where it is smallest on it). Let `r = gcd(rot(Λ₁), …, rot(Λ_c)) ≥ 0`, with
`ℤ/0ℤ = ℤ`. A **Maslov potential** is a function `µ` from `Λ` minus its cusp points (§5.1) to
`ℤ/2r`, constant on each strand, such that at each cusp point, of the two strands that end there,
the upper one in the front has potential one larger than the lower. A **base-pointed Maslov
potential** is, for a finite set `B ⊂ Λ` of base points with at least one on each component and
none at cusp points or chord endpoints, a locally constant `m : Λ ∖ (cusp points ∪ B) → ℤ` with the
same rule at cusp points (EN18 Remark 3.4). Both are functions on `Λ`, not on the front: the two
strands through a crossing of the front carry values of their own.

When `Λ` is also chord-generic and no Reeb chord ends at a cusp point, the endpoints of each chord
`a` lie on strands `f₊ > f₋` and `x(a)` is a nondegenerate critical point of `f₊ − f₋` (§5.1); the
**degree** of `a` is `|a| = m(a⁺) − m(a⁻) + I(a) − 1`, where `I(a) = 1` if `x(a)` is a local
maximum of `f₊ − f₋` and `I(a) = 0` if it is a local minimum. A base point `t ∈ B` has degree
`|t| = m(t⁻) − m(t⁺)`, the values just before and just after `t` in the orientation of `Λ`. For a
front-generic `Λ`, the generators of Ng's resolution are the crossings and right cusps of the
front; a crossing `a` has degree `m(a₋) − m(a₊)`, with `a₋` and `a₊` the strands through `a` of
more negative and of more positive slope, and right cusps have degree `1` (EN18 Remark 3.4 and
§3.3; Ng03 §2.2).

**Checks.**
- On the standard unknot the potential is `1` on the upper strand and `0` on the lower one, up to a
  common constant, and the chord has degree `1 − 0 + 1 − 1 = 1`.
- Traversing a component once, each cusp passed upwards adds `1` and each passed downwards
  subtracts `1`, a total of `U − D = −2 rot`. So a `ℤ`-valued potential without base points exists
  exactly when every rotation number vanishes, a `ℤ/2r`-valued one always exists, and with one base
  point on a component of rotation number `ρ` the base point has degree `−2ρ` (EN18 §3.1).
- Just left of a front crossing the strand of more negative slope is on top; the chord of the
  resolution sits at a local maximum of the difference, and the degree formula gives
  `m(a₋) − m(a₊)`, matching EN18 Remark 3.4.
- Two Maslov potentials of a connected knot differ by a constant: their difference is constant on
  each strand, and the cusp rule makes it agree on the two strands meeting at a cusp point. So
  degrees of chords of one component do not depend on the choice. The same holds for two
  base-pointed potentials with the same set of base points and the same jump at every base point:
  their difference is locally constant off the cusp points and base points and extends continuously
  across both, so it is constant on each component. On a two-component link the potentials can be
  shifted independently, which shifts the degrees of mixed chords by the difference of the shifts.
- The potential lives on `Λ`, not on the front. Near a crossing at `x = 0` take the branches `z = 0`
  and `z = x`; their points over the crossing are `(0, 0, 0)` and `(0, 1, 0)` of `Λ`, on two
  strands. When the branches lie on different components of rotation number `0`, shifting one
  component's potential (previous Check) gives them the values `0` and `1`, and the crossing has
  degree `0 − 1 = −1`. Taking strands to be components of the front image minus its cusps would join
  the two branches through the crossing point into one X, force equal values there, and give every
  crossing degree `0`.
- Without equal jumps the degrees change. Put two base points on the upper strand of the standard
  unknot, one on each side of the upper endpoint of its chord, and add `2` to the potential of the
  first Check on the arc between them that contains that endpoint. The cusp rule still holds, and
  the jumps change from `0, 0` to `−2, 2`, both even as §5.4 asks; the chord's degree changes from
  `1` to `3 − 0 + 1 − 1 = 3`.
- Reducing a base-pointed potential mod `2r` and forgetting the base points gives a Maslov
  potential exactly when the jump `m(t⁻) − m(t⁺)` at every base point `t` is a multiple of `2r`
  (zero when `r = 0`). The jumps at the base points of one component sum to `−2` times its rotation
  number, a multiple of `2r`, so with exactly one base point on each component descent always
  holds. With two base points on one strand of the standard unknot (`r = 0`), adding `1` to `m` on
  the arc between them keeps the cusp rule and gives jumps `−1` and `1`: their sum is `0`, neither
  is, and the reduced function is not constant on that strand.
- The cusp rule needs a front-generic `Λ`. Alter the upper strand of the standard unknot near
  `x₀ = ±1/2`, away from `x = 0` and the cusps, so that its Lagrangian projection there is
  `t ↦ (x₀ + t³, y₀ − t)`, with the enclosed area compensated elsewhere on that strand; the
  projection keeps its one double point, so `Λ` is chord-generic with the same chord. Since
  `dx|_Λ = 3t² dt`, the points `t = 0` are two further cusp points, but the front there is the
  graph `z = z₀ + y₀(x − x₀) − ¾|x − x₀|^{4/3}`, which is `C¹` and not smooth, and no cusp: the two
  strands ending there lie over opposite sides of `x₀`, and neither is the upper one. The upper
  strand splits into three, the rule at the two cusps leaves the middle value free, and the
  potentials `(1, 1, 1, 0)` and `(1, 7, 1, 0)` would give the chord, whose upper end is on the
  middle strand, degrees `1` and `7`. This `Λ` is excluded: its front has a singular point that is
  neither a semicubical cusp nor a crossing, so it is not front-generic.

*Needs:* §§5.1–5.2.

### 5.4 The Chekanov–Eliashberg algebra

Fix a `Λ` that is chord-generic and front-generic, with no Reeb chord ending at a cusp point
(§5.3), with Reeb chords `a₁, …, a_N`, base points `t₁, …, t_m` with at least one on each
component, and a base-pointed Maslov potential whose jump at every base point is even, as it is
when each component carries exactly one base point (§5.3). Let `R_Λ = ℤ[t₁^{±1}, …, t_m^{±1}]`,
graded by §5.3, so that every `|t_i|` is even. The **Chekanov–Eliashberg algebra** `A_Λ` is the
unital free graded associative algebra over `R_Λ` on the chords, the `t_i` being central (ENS02
§§3.1–3.2; Ng03 §2.5). Let `A′_Λ = ℤ⟨a₁, …, a_N, t₁^{±1}, …, t_m^{±1}⟩` be the free algebra in
which the `t_i` do not commute with the chords; EN18 uses it for a knot with one base point (§3.1)
and for a link with one base point on each component (Remark 3.4). `A_Λ` is the quotient of `A′_Λ`
by the commutators with the `t_i`.

At each double point of the Lagrangian projection the four quadrants carry Reeb signs and
orientation signs (EN18 §3.1 and Figure 4). For chords `a, b₁, …, b_n`, `Δ(a; b₁, …, b_n)` is the
set, up to reparametrization, of immersions `u` of the closed disc minus
boundary points `x, y₁, …, y_n` (counterclockwise) into the `xy`-plane, with boundary on the
Lagrangian projection, sending `x` to `a` into a quadrant of positive Reeb sign and `y_i` to `b_i`
into a quadrant of negative Reeb sign (EN18 Definition 3.1). The boundary of `u` is a union of paths
`η₀, …, η_n`, and `w(u) = t(η₀) b₁ t(η₁) ⋯ b_n t(η_n)`, where `t(η)` is the product of the
`t_i^{±1}` for the base points crossed by `η`, with signs from the orientation of `Λ`; `ε(u)` is the
product of the orientation signs at the corners. The **differential** is `∂a = Σ_u ε(u) w(u)` on
chords, `∂t_i = 0`, extended by `∂(vw) = (∂v)w + (−1)^{|v|} v ∂w`.

That `∂` has degree `−1`, that `∂² = 0`, and that the stable tame isomorphism class is a Legendrian
isotopy invariant are cited for one base point on each component: for a knot with one base point
(EN18 Theorems 3.8 and 3.10; ENS02 §3), and for a link with one base point on each component (Ng03
§2.5; EN18 Remark 3.4). Several base points on a component reduce to that case by a change of
variables: moving a base point `t` along `Λ` past an endpoint of a chord `a` replaces `a` by
`t^{±1} a`, and base points with no chord endpoint between them are crossed by every boundary path
`η` together, so that `∂` sees them only through their product. After such moves `(A_Λ, ∂)` is the
algebra of one base point per component, over the Laurent ring in these products, with its
coefficients extended to `R_Λ`, which is free over that ring. That `∂` counts rigid
holomorphic discs in `ℝ × ℝ³` is a cited comparison (ENS02; EN18 §3.1), not the definition.

**Checks.**
- The standard unknot, with one base point, has one generator `a` with `|a| = 1` and `|t| = 0`, and
  `∂a = 1 + t^{−1}`, from the two lobes of the figure eight, one of which passes the base point
  against the orientation (EN18 Example 3.5); `∂² = 0` holds since `∂(1 + t^{−1}) = 0`.
- Setting `t_i = 1` gives an algebra over `ℤ` without base-point variables; reducing it mod `2`
  gives Chekanov's `ℤ/2` algebra (EN18 Remark 3.3; Che02). On the unknot over `ℤ`, `t = 1` gives
  `∂a = 2`.
- The commutators `[t_i, x]` span a `∂`-stable two-sided ideal: `|t_i|` is even, so
  `∂[t_i, x] = [t_i, ∂x]`. Hence `∂` descends from `A′_Λ` to `A_Λ`. An odd jump would break this:
  for `|t| = 1`, `∂(ta − at) = −t ∂a − (∂a) t`, which is `−2t ∂a` modulo the commutators.
- The graded commutators `xy − (−1)^{|x||y|} yx` span a `∂`-stable two-sided ideal, since
  `∂[x, y] = [∂x, y] + (−1)^{|x|} [x, ∂y]`, and the quotient is graded commutative over `R_Λ`. It is
  not free supercommutative in the sense of SymplecticFieldTheory §0.3, which works over `ℚ` with
  vanishing odd squares: for an odd chord `a`, `[a, a] = 2a²`, so `2a² = 0`, while `a² ≠ 0`, since
  it maps to the nonzero monomial `a²` of the commutative polynomial algebra that is the quotient
  modulo `2`. After extending scalars to `ℚ`, the quotient is
  `ℚ[t₁^{±1}, …, t_m^{±1}] ⊗_ℚ A(V)`, with `A(V)` the free supercommutative algebra of
  SymplecticFieldTheory §0.3 on the graded `ℚ`-vector space `V` spanned by the chords and the
  Laurent factor even; after negating degrees, `∂` is `ℚ[t_i^{±1}]`-linear and satisfies the
  signed Leibniz rule of SymplecticFieldTheory §0.5.
- Negating all degrees makes `(A_Λ, ∂)` a cohomological DG algebra over `ℤ` in the sense of
  DGAInfinity §1.1 (`TauCeti.IsDGAlgebra`), each `t_i^{±1}` homogeneous of degree `∓|t_i|`; the
  unknot generator then has degree `−1`. It is one over `R_Λ` exactly when every `|t_i| = 0`:
  `TauCeti.IsDGAlgebra` grades by `R`-submodules containing the unit in degree `0`, so every
  scalar has degree `0`. With one base point on a component of rotation number `1`, `|t| = −2`,
  and the invertible `t` cannot be homogeneous of degree `0` as well.

*Needs:* §§5.1–5.3; DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5; Mathlib `FreeAlgebra`,
`LaurentPolynomial`; Tau Ceti `TauCeti.IsDGAlgebra`.

### 5.5 Augmentations and the augmentation variety

For a field `k`, an **augmentation** of `(A_Λ, ∂)` is a unital ring homomorphism `ε : A_Λ → k` with
`ε(x) = 0` for every homogeneous `x` with `|x| ≠ 0` and `ε ∘ ∂ = 0`; the `ε(t_i)` are automatically
units. For an integer `ρ ≥ 0`, a **`ρ`-graded augmentation** asks `ε(x) = 0` only for homogeneous
`x` with `|x| ≢ 0` mod `ρ` (EN18 §4.1 and Remark 4.1). The **augmentation variety** `Aug(Λ; k)` is the set of augmentations. An augmentation
exists only when every `|t_i| = 0`, since `ε(t_i)` is a unit, and likewise a `ρ`-graded one only
when `ρ` divides every `|t_i|`. When every `|t_i| = 0`, `ε ↦ ((ε(a))_{|a|=0}, (ε(t_i))_i)` identifies
`Aug(Λ; k)` with the closed subvariety of `k^{N₀} × (k^×)^m` cut out by the polynomial equations
`ε(∂a) = 0` for the chords of degree `1`; it is affine. Then `R_Λ` lies in degree `0`, and after
base change along `R_Λ → k`, `t_i ↦ ε(t_i)`, an augmentation is a `TauCeti.DGAlgAugmentation` of the
regraded algebra of §5.4.

**Checks.**
- A word containing a letter of nonzero degree is killed by `ε`; since `∂a` is homogeneous of degree
  `|a| − 1`, the condition `ε(∂a) = 0` is automatic unless `|a| = 1`.
- If some component has `rot ≠ 0`, the degrees of its base points sum to `−2 rot ≠ 0` (§5.3), so
  one of them has nonzero degree and would have to be sent to `0`, which is not a unit: graded
  augmentations exist only when every rotation number vanishes.
- For the standard unknot over `𝔽₂` there is exactly one augmentation, `ε(t) = 1`, `ε(a) = 0`; over a
  field of characteristic other than `2` there is exactly one, `ε(t) = −1`; so `Aug` is one point.
- With `t = 1` over `ℚ`, `∂a = 2` is a unit and there is no augmentation at all: the base-point
  variable is what lets the unknot be augmented in characteristic zero.
- For `k = ℚ`, an augmentation kills `xy − (−1)^{|x||y|} yx` for homogeneous `x`, `y`: if
  `|x| = |y| = 0` both terms go to `ε(x)ε(y)`, and otherwise each term has a factor of nonzero
  degree. So `ε` factors through the graded-commutative quotient of §5.4 over `ℚ`, which is
  `ℚ[t₁^{±1}, …, t_m^{±1}] ⊗_ℚ A(V)`, and after the base change `t_i ↦ ε(t_i)` it is an
  augmentation `A(V) → ℚ` of the chain algebra `(A(V), ∂)`, regraded as in §5.4, in the sense of
  SymplecticFieldTheory §6.1. On the unknot, `ε(t) = −1` and `ε(a) = 0` send `[a, a] = 2a²` and
  `∂a = 1 + t^{−1}` to `0`. The grading condition is needed: the ungraded (`ρ = 1`) augmentation
  with `ε(t) = −1` and `ε(a) = 1` sends `[a, a]` to `2 ≠ 0`, so it does not factor.

*Needs:* §5.4; SymplecticFieldTheory §6.1; Tau Ceti `TauCeti.DGAlgAugmentation`; Mathlib
`MvPolynomial`.

### Examples

- The standard unknot: one chord of degree `1`, `∂a = 1 + t^{−1}`, one augmentation over every
  field.
- A stabilized unknot, with `rot = ±1`, which has no graded augmentation.
- A two-component link, whose mixed chord degrees depend on the relative shift of the potentials.

### Dependencies

ContactGeometry §5.3; DGAInfinity §1.1; SymplecticFieldTheory §§0.3, 0.5; Tau Ceti's DG algebras
and DG augmentations; Mathlib's free algebras, Laurent polynomials and multivariate polynomials.
§5.5 also needs SymplecticFieldTheory §6.1 (augmentations of chain algebras), for its comparison
Check.

## Layer 6: Exact Lagrangian fillings, disk surgery and merodromies

### 6.1 Exact Lagrangian cobordisms and fillings

Fix an exact symplectic four-manifold `(X, β)`, `ω = dβ`, which coincides with the symplectization
`(ℝ × ℝ³, e^s α₀)` where `|s|` is large. Given Legendrian links `Λ₊` and `Λ₋` in `ℝ³`, an oriented
Lagrangian surface `L ⊂ X` on which `β` is exact, `β|_L = df`, is an **exact Lagrangian
cobordism** from `Λ₊` to `Λ₋` when there is a `T > 0` with:
- `L ∩ ((T, ∞) × ℝ³) = (T, ∞) × Λ₊` and `L ∩ ((−∞, −T) × ℝ³) = (−∞, −T) × Λ₋`;
- `f` is constant on each of these two ends;
- `L` minus the two ends is compact, with boundary `Λ₊ − Λ₋`.

An **exact Lagrangian filling** of `Λ` is an exact Lagrangian cobordism from `Λ` to `∅` (EHK16
Definition 1.1). The symplectization is that of ContactGeometry §4.1, with the sign of Convention 7.

**Checks.**
- The trivial cylinder `ℝ × Λ` is a cobordism from `Λ` to `Λ`: `e^s α₀` vanishes on it, so its
  primitive is constant.
- Two cobordisms, from `Λ₂` to `Λ₁` and from `Λ₁` to `Λ₀`, concatenate along their common end to one
  from `Λ₂` to `Λ₀`, after adding constants to the primitives (EHK16 §1.2).
- A filling of `Λ` has no negative end, so its part in `{s ≤ T}`, below the cylindrical end
  `(T, ∞) × Λ`, is a compact surface with boundary `{T} × Λ`.

*Needs:* §5.1; ContactGeometry §4.1; CotangentLagrangian §2.2.

### 6.2 Compressing disks and Lagrangian disk surgery

Let `L` be an embedded Lagrangian surface in a symplectic four-manifold `(W, ω)`, exact when `W` is.
An **`L`-compressing disk** is an embedded Lagrangian disk `D ⊂ W` with `D ∩ L = ∂D`, an embedded
circle `γ` in the interior of `L`, along which `D` meets `L` cleanly: `T_pD ∩ T_pL = T_pγ` for
`p ∈ γ` (PT20 Definition 4.10; CG24 Definition 4.1). For `L` oriented, an **`L`-compressing
system** is a finite family of `L`-compressing disks `D₁, …, D_b` with oriented boundary curves
`γ_i = ∂D_i` such that, for `i ≠ j`, `γ_i` and `γ_j` meet transversely in `L` and
`D_i ∩ D_j = γ_i ∩ γ_j`, and the classes `[γ₁], …, [γ_b]` form a basis of `H₁(L; ℤ)`. Since the
interior of each disk misses `L`, the condition on `D_i ∩ D_j` says that the interiors are pairwise
disjoint; the boundary curves may cross. PT20 Definition 4.7 imposes the same disjointness, of the
interiors only, on the disks of a Lagrangian seed in a torus. In CG24 Definition 4.1 the disks lie
outside a neighbourhood of `L`, end on the Legendrian lifts of the `γ_i` to its boundary and are
disjoint there; completed by the conormal cones of the `γ_i`, which over a transverse crossing meet
only in the crossing point, they are disks of the kind above.

*Local model.* On `(ℂ², ω₀)` let `π(x, y) = xy` and `µ(x, y) = ½(|x|² − |y|²)`, and for `S ⊂ ℂ` put
`A_S = π^{−1}(S) ∩ µ^{−1}(0) = {(x, y) : xy ∈ S, |x| = |y|}`. Over an embedded curve in `ℂ ∖ {0}`,
`A_S` is a Lagrangian annulus (a cylinder over a properly embedded line), and over an embedded arc
from `0` that is a segment near `0` it is a Lagrangian disk, a **thimble**. On `µ^{−1}(0) ∖ {0}` the
primitive `λ₀` of Convention 1 restricts to the pullback by `π` of the form `½|w| d(arg w)` on
`ℂ ∖ {0}`, whose differential there is `½|w|^{−1} dA(w)`. That form is bounded near `0` but has no
continuous extension across `0`: in coordinates it is `(u dv − v du)/(2|w|)` for `w = u + iv`, which
takes the values `±½` on `∂_v` at `(±t, 0)`, `t > 0`. For `ε > 0`, the semicircles
`σ_± = {ε e^{±iθ} : 0 ≤ θ ≤ π}` give the two halves `A_{σ±}` of the torus `{|x| = |y| = √ε}`, and
the segments `δ_± = [0, ±iε]` give thimbles `A_{δ±}` bounded by its circles over `±iε`: this is the
Clifford-type configuration of PT20 §4.5, and the surgery below uses arcs that, unlike `σ₊` and
`σ₋`, agree near their ends.

A **surgery model** consists of proper smooth embeddings `ℓ₊, ℓ₋ : ℝ → ℂ ∖ {0}` with `ℓ₊(t) = ℓ₋(t)`
for `|t| ≥ T`, for some `T > 0`, and embedded arcs `δ_±` from `0`, segments near `0`, such that
`δ_±` meets `ℓ_±` only at its endpoint, transversely, and does not meet `ℓ_∓`; and the loop `C` that
runs along `ℓ₊` over `[−T, T]` and back along `ℓ₋` has winding number `±1` about `0` and is
**balanced**: `∫_ℂ wind_C(w) |w|^{−1} dA(w) = 0`. For an `L`-compressing disk `D`, **surgery data**
are a surgery model, an open set `U ⊂ ℂ²` containing `A_C ∪ A_{δ₊} ∪ A_{δ₋}` (`A_C` over the image
of `C`), and a symplectic embedding `Φ : U → W` with `Φ^{−1}(L) = U ∩ A_{ℓ₊}` and
`Φ^{−1}(D) = A_{δ₊}`. The **Lagrangian disk surgery** of `L` along `D` is
`µ_D(L) = (L ∖ Φ(U)) ∪ Φ(U ∩ A_{ℓ₋})`, with **dual disk** `D′ = Φ(A_{δ₋})`: the annulus of `L` over
`ℓ₊([−T, T])` is replaced by the annulus over `ℓ₋([−T, T])`, which has the same boundary circles and
agrees with `L` beyond them. This writes the surgery of CG24 §4.4 in the model of PT20 §4.5, where
the Chekanov-type torus is placed in a small neighbourhood of the Clifford-type torus and its disk
(PT20 Lemma 4.15) and exactness asks for equal enclosed areas (PT20 Lemmas 4.12–4.14); balance is
the local form of that condition.

*Existence of surgery data.* The section states, to be proved: surgery data exist for every
`L`-compressing disk `D` that meets the closure of `L` only in `γ`, in particular whenever `L` is
closed in `W`. The hypothesis is needed: if a point `q` of `D` off `γ` is a limit of points of `L`,
surgery data would make `Φ^{−1}(q)`, an interior point of `A_{δ₊}`, a limit of points of the closed
set `A_{ℓ₊}`, which meets `A_{δ₊}` only in its boundary circle. Take `δ₊ = [0, iε]` and
`ℓ₊(t) = t + iε`. The statement has two steps.
- *Normal form.* There are an open `O′ ⊂ ℂ²` containing `A_{δ₊}` and a symplectic embedding
  `Ψ : O′ → W` with `Ψ(A_{δ₊}) = D` and `Ψ^{−1}(L) = O′ ∩ A_{ℓ₊}`. PT20 Lemma 4.11 proves the
  analogue for a Lagrangian torus with one disk, and the route follows its proof with the circle `γ`
  in place of the torus. At `p ∈ γ`, `T_pD + T_pL` is the `ω`-orthogonal of `T_pγ`; for an inward
  normal `n_D` of `γ` in `D`, the normals `n_L` of `γ` in `L` with `ω(n_D, n_L) = 1` all point to one
  side of `γ`, and `(γ̇, n_D, n_L)` extends to a symplectic basis `(γ̇, n_D; f, n_L)` of `T_pW`. The
  same construction along `∂A_{δ₊}` gives a symplectic bundle isomorphism over a diffeomorphism
  `γ → ∂A_{δ₊}` carrying `TD` and `TL` to `TA_{δ₊}` and `TA_{ℓ₊}`, and CotangentLagrangian §4.5,
  applied to the compact circle `γ`, realizes it by a symplectomorphism of neighbourhoods. On
  `{xy ≠ 0}` the functions `(|y|²/2, arg(xy); µ, arg x)` are Darboux coordinates,
  `ω₀ = d(|y|²/2) ∧ d arg(xy) + dµ ∧ d arg x`, in which `A_S` is the product of the curve
  `{(|w|/2, arg w) : w ∈ S}` with the zero section `{µ = 0}` of `T*S¹`. Straightening the two
  curves near their crossing makes a neighbourhood of `∂A_{δ₊}` one of a circle in `T*(ℝ × S¹)`,
  with `A_{ℓ₊}` the zero section and `A_{δ₊}`, continued past its boundary, the conormal bundle of
  the circle. There the images of `L` and `D` are graphs of exact one-forms vanishing along the
  circle, over the zero section and over the conormal bundle. Fibre translations by closed one-forms
  (CotangentLagrangian §1.4) carry them onto `A_{ℓ₊}` and `A_{δ₊}`: the first fixes every fibre over
  the circle, hence the conormal bundle, and the second, a fibre translation for the conormal
  bundle taken as zero section, fixes the fibres over the circle, which contain `A_{ℓ₊}`. The map is
  then extended over `D` by a diffeomorphism onto `A_{δ₊}` agreeing with it near `γ`, a symplectic
  bundle isomorphism along `D` built from a Lagrangian complement of `TD`, its tubular realization,
  and the relative Moser argument with a primitive vanishing along `D` and near `γ`: the relative
  Poincaré lemma of CotangentLagrangian §4.1 on a tube over a slightly larger open disk, and the
  Moser argument of its §4.2, which is stated for compact submanifolds without boundary; the forms
  already agree near `γ`, so the flow is defined near the compact disk. CotangentLagrangian §4.7
  is the analogous normal form of one compact Lagrangian without boundary. The closure hypothesis
  lets `O′` be shrunk until `Ψ(O′)` meets `L` only near `γ`, where `Ψ^{−1}(L)` is `A_{ℓ₊}`.
- *A balanced model in a given neighbourhood.* Every neighbourhood of `δ₊` contains an open set `N`,
  star-shaped about `0`, containing `δ₊` and an arc of `ℓ₊` around `iε`; and for every such `N` there
  is a balanced surgery model `(ℓ₊, ℓ₋, δ₊, δ₋)` with `δ₋`, `ℓ₊([−T, T])` and `ℓ₋([−T, T])` inside
  `N`. A route:
  `ℓ₋` leaves `ℓ₊` before `iε`, runs down within distance `η` of `δ₊`, around `0` and up its other
  side, then has a lobe beside `ℓ₊` on which `C` winds the other way before it rejoins `ℓ₊`; `δ₋` is
  a segment from `0` to `ℓ₋` below `0`. The part of `∫ wind_C |w|^{−1} dA` near `δ₊` is at most a
  constant times `η(1 + log(ε/η))`, while lobes inside `N`, where `|w|` is bounded below, take every
  weight in some interval `[0, c]`, `c > 0`, continuously in a parameter; for small `η` one lobe
  balances, as in the balanced model of the Checks.

Given both, as `|x|² + |y|² = 2(µ² + |π|²)^{1/2}`, the map `(π, µ)` is proper, so `O′` contains
`π^{−1}(N₀) ∩ {|µ| < κ}` for some neighbourhood `N₀` of `δ₊` and some `κ > 0`; with `N ⊂ N₀` from the
second step, the restriction of `Ψ` to `U = π^{−1}(N) ∩ {|µ| < κ}` is surgery data. That `µ_D(L)` does
not depend on the data up to compactly supported Hamiltonian isotopy (Hamiltonian paths with common
compact support on a noncompact `W`, HamiltonianReduction §R1a.4; on a compact `W`,
HamiltonianReduction §R1a.1), and that it is smoothly isotopic to `L` relative to the boundary, are
cited (CG24 §4.4; PT20 Lemma 4.14 and Definition 4.18 for tori). CG24 Remark 4.5 records that the
construction needs `D` and `∂D` embedded.

**Checks.**
- `A_S` is Lagrangian: `µ^{−1}(0)` is the zero set of the moment map `µ` of the circle action
  `(e^{−iφ}x, e^{iφ}y)`, which preserves `π`, and the orbit direction is `ω₀`-orthogonal to the
  tangent space of that zero set. The sign follows Convention 2: the generator `X = (−ix, iy)` has
  `ι_X ω₀ = dµ`, both sides equal to `1` on the vector `(1, 0)` at `(1, 0)`; the opposite action
  `(e^{iφ}x, e^{−iφ}y)` has generator `(ix, −iy)`, with contraction `−dµ`, so its moment map is
  `−µ`. With `x = a e^{iφ₁}`, `y = a e^{iφ₂}`, `a > 0`, `λ₀ = ½ a² d(φ₁ + φ₂)`, and `|xy| = a²`,
  `arg(xy) = φ₁ + φ₂`: this is the formula `λ₀ = π*(½|w| d(arg w))` on `µ^{−1}(0) ∖ {0}`.
- `A_{σ₊} ∪ A_{σ₋} = {|x| = |y| = √ε}`, a Clifford-type torus. The circle over `εe^{iθ}` is
  `φ ↦ (√ε e^{iφ}, √ε e^{i(θ−φ)})`, of class `(1, −1)` for every `θ`, so `∂A_{δ₊}` and `∂A_{δ₋}`
  are homologous in the torus. Its `λ₀`-period on a loop over the circle `|w| = ε` is
  `½ ε · 2π = πε = ½ ∫_{|w|<ε} |w|^{−1} dA`, not `0`.
- A balanced model. Let `h, g : ℝ → [0, ∞)` be smooth, `h` even with `h(0) = ε` and `h > 0` exactly
  on `(−ε, ε)`, `g > 0` exactly on `(ε, 2ε)`, and put `ℓ₊(t) = t + i h(t)`,
  `ℓ₋(t) = t + i(s g(t) − h(t))`, `δ_± = [0, ±iε]`, `T = 2ε`. Both graphs avoid `0` and cross the
  imaginary axis only at `±iε`, horizontally. The loop `C` winds `−1` about the region
  `Ω₁ = {|Im w| < h(Re w)}`, which contains `0`, and `+1` about the region `Ω₂(s)` between the real
  axis and `ℓ₋` over `(ε, 2ε)`. The integral `∫_{Ω₂(s)} |w|^{−1} dA` increases continuously from `0`
  to `∞` with `s`, so exactly one `s > 0` balances the model. The mirror `s = 0`, `ℓ₋ = conj ∘ ℓ₊`,
  passes below `0` but is not balanced: its integral is `−∫_{Ω₁} |w|^{−1} dA < 0`.
- The seam has two sides. In the model itself (`U = ℂ²`, `Φ` the identity, `L = A_{ℓ₊}`,
  `D = A_{δ₊}`), `µ_D(L) = A_{ℓ₋}`, a cylinder without boundary equal to `L` over `Re w ≤ −ε` and
  over `Re w ≥ 2ε`: on each circle where the replacement begins, points of `µ_D(L)` lie on both
  sides. Replacing `A_{σ₊}` by `A_{σ₋}` fails this: for `ε = 1` and `L` the annulus over
  `{e^{iθ} : −α ≤ θ ≤ π + α}`, the pieces of `L` beyond `σ₊` lie over arcs that `σ₋` retraces, the
  result is `A_{σ₋}`, and its boundary lies over `±1` instead of over `e^{−iα}` and `e^{i(π+α)}`.
- In the model, `A_{δ₊}` meets `A_{ℓ₊}` exactly in the circle over `iε`, cleanly because `δ₊` is
  transverse to `ℓ₊` there and `π` restricted to `µ^{−1}(0) ∖ {0}` is a circle bundle, and it misses
  `A_{ℓ₋}`; likewise `A_{δ₋}` meets `A_{ℓ₋}` exactly in its boundary. So `D′` is a
  `µ_D(L)`-compressing disk.
- `µ_D(L)` agrees with `L` outside the compact set `Φ(A_C)` and equals `Φ(U ∩ A_{ℓ₋})` inside
  `Φ(U)`, so it is an embedded Lagrangian surface. It is closed in `W` if `L` is: closedness is
  local, `µ_D(L)` agrees with `L` on the open set `W ∖ Φ(A_C)`, and inside `Φ(U)` it is the image of
  `(U ∩ A_{ℓ₊} ∖ A_{ℓ₊((−T, T))}) ∪ A_{ℓ₋([−T, T])}`, a closed subset of `U ∩ A_{ℓ₊} = Φ^{−1}(L)`
  together with a compact set. Without that hypothesis it is not: in the model take a bounded open
  `U ⊃ A_C ∪ A_{δ₊} ∪ A_{δ₋}`, `Φ` the inclusion, and remove from `L = A_{ℓ₊}` a point `p` outside
  the closure of `U`; the data stay valid for `L ∖ {p}`, and `p` lies in the closure of the result
  but not in it. For a filling, `µ_D(L)` agrees with `L` on the cylindrical end and has the same
  Legendrian boundary.
- Balance keeps exactness. Let `ω = dβ`, `β|_L = df`, and `Φ*β − λ₀ = dq` on `U` (as when
  `U = π^{−1}(N) ∩ {|µ| < κ}` with `N` star-shaped about `0`, which `(x, y) ↦ (rx, ry)`,
  `0 ≤ r ≤ 1`, contracts). On the annulus of `L` over `ℓ₊([−T, T])`, `f ∘ Φ − q` is the pullback of
  a primitive of `½|w| d(arg w)` along `ℓ₊`; continuing it along `ℓ₋` instead changes its value on
  the far collar by `−∮_C ½|w| d(arg w) = −½ ∫_ℂ wind_C(w) |w|^{−1} dA(w)` (`C` runs forward along
  `ℓ₊`, backward along `ℓ₋`). The identity is Stokes on `ℂ ∖ {0}`, where the form is smooth, applied
  outside a disc `|w| < δ` that `C` avoids: the circle `|w| = δ` contributes
  `wind_C(0) · ½δ · 2π = wind_C(0) πδ`, the part of the right side on the omitted disc is
  `½ wind_C(0) ∫_{|w|<δ} |w|^{−1} dA = wind_C(0) πδ`, and both tend to `0` with `δ`; the form itself
  is not continuous at `0`. Balance makes this `0`, so `f`, altered only on `Φ(A_C)`, is a primitive
  of `β` on `µ_D(L)`. For the mirror `s = 0`, where `wind_C = −1` on `Ω₁`, the change
  is `½ ∫_{Ω₁} |w|^{−1} dA > 0`, and a loop of `L` meeting `∂D` once acquires that nonzero
  `β`-period in `µ_D(L)`.
- Surgery is undone exactly: `(ℓ₋, ℓ₊, δ₋, δ₊)` is again a surgery model, and since
  `Φ^{−1}(µ_D(L)) = U ∩ A_{ℓ₋}` and `Φ^{−1}(D′) = A_{δ₋}`, the same `U` and `Φ` are surgery data for
  `D′`; surgery along `D′` with them returns `(L, D)`.
- The annulus over `ℓ₊([−T, T])` is replaced by the annulus over `ℓ₋([−T, T])`, with the same
  boundary circles and the same collars beyond them, so `µ_D(L)` is diffeomorphic to `L`; that they
  are smoothly isotopic relative to the boundary is cited (CG24 §4.4).
- In positive genus the boundary curves of a compressing system cross. Pairwise disjoint disks
  would have pairwise disjoint boundary curves, all of algebraic intersection `0`; on an oriented
  surface of genus `g ≥ 1` the intersection form of `H₁(L; ℤ)` has rank `2g`, so it vanishes on no
  basis, and that variant of the definition admits no compressing system. On a once-punctured torus,
  the compact part of a genus-one filling of a Legendrian knot, two curves meeting transversely in
  one point form a basis of `H₁(L; ℤ) ≅ ℤ²` with `γ₁ · γ₂ = ±1`, and two compressing disks on them
  with disjoint interiors meet exactly in that point, as the definition allows.

*Needs:* §6.1; CotangentLagrangian §§1.4, 2.2, 4.1, 4.2 and 4.5; HamiltonianReduction §§R1a.1 and
R1a.4; AlgebraicTopology §§2.1 and 6.4.

### 6.3 Merodromies of framed rank-one local systems

Let `L` be a compact oriented surface with boundary, `T ⊂ ∂L` a finite set meeting every boundary
component, `k` a field, and `ℰ` a rank-one local system of `k`-vector spaces on `L`. A **framing**
of `ℰ` is a nonzero flat section `v_c` of `ℰ` over each component `c` of `∂L ∖ T`, an open arc. For
an oriented path `η` in `L ∖ T` from a point of an arc `c` to a point of an arc `c′`, the
**merodromy** `A_η ∈ k^×` is the ratio of the parallel transport of `v_c` along `η` to `v_{c′}`;
for a closed loop it is the holonomy (CW §4.6.1 and Definition 4.10). For an exact Lagrangian filling
of a Legendrian link `Λ` with marked points `T ⊂ Λ`, it is applied to the compact surface bounded by
`Λ`, where the local system comes from a microlocal rank-one sheaf: a sheaf on `ℝ²` with
microsupport at infinity in `Λ`, placed in the cosphere bundle of `ℝ²` through the conormal
directions of its front, whose microstalks at the smooth points of `Λ` have rank one. Sheaves with
prescribed microsupport and their microstalks are WrappedFukayaCategoriesDictionary §§9.3 and 9.5
(CW §4.5; STZ19 §§2–3; comparison only).

The section states, to be proved: `A_η` depends only on the class of `η` in `H₁(L ∖ T, ∂L ∖ T; ℤ)`,
and `η ↦ A_η` is a homomorphism `H₁(L ∖ T, ∂L ∖ T; ℤ) → k^×`.

**Checks.**
- On a closed loop the merodromy is the holonomy of `ℰ` (SmoothBundlesConnections §B5.2) and does
  not depend on the framing.
- Replacing `v_c` by `s v_c`, `s ∈ k^×`, multiplies `A_η` by `s` for each end of `η` that starts on
  `c` and by `s^{−1}` for each end that finishes on `c`.
- On the disc with two marked points, `H₁(L ∖ T, ∂L ∖ T) ≅ ℤ` is generated by an arc `η` across from
  one boundary arc to the other; with the trivial local system and framings `v₁, v₂ ∈ k^×`,
  `A_η = v₁/v₂`.
- Choosing a point `p_c` on each arc `c` gives `H₁(L ∖ T, ∂L ∖ T) ≅ H₁(L, P)`, `P = {p_c}`, and turns
  the merodromy into its pointed form, with framings at the points of `P` and relative cycles in
  `H₁(L, P)`; in the pointed form the framed points are those of `P`, not the marked points `T`.
- `H₁(L, P) → H₁(L, ∂L) ≅ Hom(H₁(L; ℤ), ℤ)` is onto, by the exact sequence of the triple
  `(L, ∂L, P)` and Lefschetz duality (AlgebraicTopology §6.4). So for curves `γ₁, …, γ_b` forming a
  basis of `H₁(L; ℤ)` there are relative cycles `η_j` with algebraic intersection `η_j · γ_i = δ_ij`.
- The algebraic intersection numbers `γ_i · γ_j` of the oriented curves of a compressing system
  (§6.2) form a skew-symmetric integer matrix, an exchange matrix in the sense of ClusterAlgebras
  §1.1 with symmetrizer `(1, …, 1)`. For the two curves meeting once on a once-punctured torus
  (§6.2) it is `±[[0, 1], [−1, 0]]`, the exchange matrix of the quiver with one arrow, of cluster
  type `A₂`; for pairwise disjoint curves it would be `0`. This makes the matrix a possible exchange
  matrix; it does not make the merodromies a seed. A merodromy is one value in `k^×` for one framed
  local system: over `𝔽₂`, where `k^× = {1}`, the trivial local system has `A_η = 1` for every `η`,
  a value on which the nonzero polynomial `X − 1` vanishes, whereas the cluster variables of a seed
  (ClusterAlgebras §1.2) are algebraically independent.
- The cluster comparison is a cited theorem for particular fillings and families of curves, about
  merodromies as functions of the framed local system. For a complete grid plabic graph `G`, its
  Legendrian link `Λ(G)` and a set `T` of marked points meeting every component, there are a
  canonical filling `L(G)` and a canonical family `S` of `ℓ` embedded curves in `L(G)`, each bounding
  a chosen compressing disk (`L(G)`-compressible curves, in CW's term), indexed by the sugar-free
  hulls of `G`, whose classes are linearly independent in `H₁(L(G); ℤ)`, such that, for every
  completion of `S` to a basis `B` of `H₁(L(G), T)`, the merodromies along the dual basis, as
  functions on the open toric chart `(ℂ^×)^{b₁(L(G), T)}` that `L(G)` defines in the moduli of
  decorated microlocal rank-one sheaves with singular support in `Λ(G)`, extend to regular
  functions and form the initial seed of a cluster `A`-structure with the intersection quiver of
  `B`: the duals of the curves of `S` are the mutable variables, the other dual cycles give the
  frozen ones (CW Theorem 1.1, printed pp. 3–4). CW's name for `S` is `L(G)`-compressing system,
  which in CW §1.2, printed p. 3, asks for a maximal linearly independent family of compressible
  curves, not for a basis. For an arbitrary filling, compressing system and field nothing of the
  kind is asserted: CG24 §1 singles out, as a condition, the pairs of a filling and a compressing
  system whose merodromies are cluster coordinates.
- The family `S` of CW need not be a compressing system in the sense of §6.2. The boundaries of the
  faces of `G` form a basis of `H₁(L(G); ℤ)`, so `b = rank H₁(L(G); ℤ)` is the number of faces
  (CW §3.5, printed p. 27), and the classes of `S` extend to a basis by adding such boundaries
  (CW Proposition 3.31, printed p. 35); but several faces may share a sugar-free hull and a face may
  have an empty one, so `ℓ < b` is possible (CW §3.7, after Definition 3.30). As the map
  `H₁(L(G); ℤ) → H₁(L(G), T; ℤ)` is injective, with cokernel the free group
  `ker(H₀(T) → H₀(L(G)))` (the exact sequence of the pair, AlgebraicTopology §2.1), `S` is
  completed in two steps, first to a basis of `H₁(L(G); ℤ)` and then to one of `H₁(L(G), T; ℤ)`
  (CW §3.9, printed p. 36). The frozen variables are then the duals of the `b − ℓ` absolute cycles
  added first and of the relative cycles added second: for connected `L(G)` and `t = |T|`,
  `rank H₁(L(G), T) = b + t − 1`, so there are `ℓ` mutable and `b − ℓ + t − 1` frozen variables.
  Requiring `S` to be a basis, as §6.2 does, would force `ℓ = b` and lose the `b − ℓ` frozen
  variables of absolute origin, which CW §1.2, printed p. 5, report for a Chekanov knot `m(5₂)`.

*Needs:* §§6.1–6.2; SmoothBundlesConnections §B5.2; AlgebraicTopology §§2.1, 2.6, 6.4;
ClusterAlgebras §§1.1–1.2.

### Examples

- The trivial cylinder over a Legendrian link, and the concatenation of cobordisms.
- The model `(ℂ², ω₀)` with `π = xy`: annuli over semicircles, thimbles over segments, and the
  Clifford-type torus they form; the balanced pair of graphs over the real axis, along which the
  surgery is made, and its unbalanced mirror.
- The disc with two marked points, whose merodromy is a ratio of framings.

### Dependencies

Layer 5; ContactGeometry §4.1; CotangentLagrangian §§1.4, 2.2, 4.1, 4.2 and 4.5;
HamiltonianReduction §§R1a.1 and R1a.4; SmoothBundlesConnections §B5.2; AlgebraicTopology §§2.1, 2.6, 6.4; ClusterAlgebras
§§1.1–1.2.

## Layer 7: Liouville manifolds and pseudoholomorphic polygons

### 7.1 Liouville manifolds

A **Liouville manifold** is an exact symplectic manifold `(X, ω = dλ)`, without boundary, whose
Liouville vector field `Z`, `ι_Z ω = λ`, is complete. It is **of finite type** if it is the
completion of a compact Liouville domain: there is a compact codimension-zero submanifold
`X₀ ⊂ X` with `Z` outward along `∂X₀` whose Liouville flow identifies `X ∖ int X₀` with
`[0, ∞) × ∂X₀`. Finite type is WrappedFukayaCategoriesDictionary §1.1 and Tau Ceti's
`TauCeti.IsLiouvilleCompletion`; outside `X₀` the manifold is the positive half of the
symplectization of the contact manifold `(∂X₀, λ|_{∂X₀})` (ContactGeometry §§4.1, 4.3; DGFloer
§6.2). GPS20 §2.2 reserves the name Liouville manifold for the finite-type case, so that `T*Q` with
`Q` noncompact is not one there (GPS20 Example 2.3); WrappedFukayaCategoriesDictionary §1.1 uses
the name in the same way, so a Liouville manifold in its sense is a Liouville manifold of finite
type here, and its Checks that `T*ℝ` and the symplectization are not Liouville manifolds say that
they are not of finite type. Such cotangent bundles are reached instead
through the Liouville sectors of WrappedFukayaCategoriesDictionary §3.1. This section states the
general notion, with finite type as a property. For a linear symplectic form `ω` on a
finite-dimensional real inner product space, with the radial primitive `λ_x(v) = ½ ω(x, v)`, which
is `λ₀` for `ω₀`, Tau Ceti's `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` shows that
the space is the completion of each of its closed balls; so `ℂⁿ` is of finite type.

**Checks.**
- `ℂⁿ` with `λ₀` has `Z = ½ Σ (x_j ∂_{x_j} + y_j ∂_{y_j})`, with flow `z ↦ e^{t/2} z`; it is of finite
  type, the completion of the closed unit ball (GPS20 Example 2.2).
- For every manifold `M`, `T*M` with `λ = p dq` has `Z = p ∂_p` and flow `(q, p) ↦ (q, e^t p)`, so it
  is a Liouville manifold. It is of finite type exactly when `M` is compact: the zero section is
  fixed by the flow, and in a finite-type manifold the points that never leave `X₀` form a compact
  set.
- `T*ℝ` is a Liouville manifold that is not of finite type, and no Liouville domain in it meets the
  zero section: `Z` vanishes there, so a domain boundary cannot cross it, and a domain containing a
  zero-section point would contain all of `ℝ`. It is the increasing union of the Liouville sectors
  `T*[−n, n]` of WrappedFukayaCategoriesDictionary §3.1.
- The symplectization `(ℝ × Y, e^s α)` of a closed contact manifold has complete `Z = ∂_s`, so it is
  a Liouville manifold; it contains no nonempty Liouville domain (WrappedFukayaCategoriesDictionary
  §1.1), so it is not exhausted by Liouville domains.
- The open unit disc in `ℂ` with `λ₀` is exact symplectic but not a Liouville manifold: its flow
  `r ↦ r e^{t/2}` leaves the disc in finite time.
- A product of Liouville manifolds, with `λ₁ + λ₂`, has `Z = Z₁ + Z₂`, complete.

*Needs:* WrappedFukayaCategoriesDictionary §§1.1, 3.1; ContactGeometry §§4.1, 4.3; DGFloer §6.2;
Tau Ceti `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`.

### 7.2 Pseudoholomorphic polygons

Let `(X, J)` be an almost complex manifold of dimension `2n`, and `L₀, …, L_k`, `k ≥ 1`, a
cyclically ordered tuple of properly embedded totally real submanifolds
(PseudoholomorphicCurveAnalysis §2.2), Lagrangian when `X` is symplectic and `J` compatible. In a
Liouville manifold or sector with a stop (WrappedFukayaCategoriesDictionary §§3.1, 4.1), the `L_i`
are cylindrical at infinity and avoid the stop there. The domain is the closed disc minus boundary
punctures `z₀, …, z_k` in counterclockwise order, with strip-like ends, the boundary arc from `z_i`
to `z_{i+1}` labelled `L_i`, indices mod `k + 1` (FukayaTheory §2.1; GPS20 §3.2, with transverse
cylindrical exact `L_i` in a Liouville sector and no Hamiltonian term). Floer data are a
domain-dependent family of almost complex structures, cylindrical at infinity in the Liouville case,
and a Hamiltonian perturbation one-form `K` (HamiltonianFloerOperations §2.2;
WrappedFukayaCategoriesDictionary §6.2), chosen consistently over the space `R_{k+1}` of conformal
structures on the domain, the interior of the associahedron, for `k ≥ 2`.

A **pseudoholomorphic `(k+1)`-gon** is a pair `(r, u)` with `r ∈ R_{k+1}` (for `k = 1`, the strip
`ℝ × [0, 1]`) and `u` a map from the domain of `r` to `X` with `u(arc_i) ⊂ L_i`, satisfying
`(du − X_K)^{0,1} = 0`, of finite energy `E(u) = ½ ∫ |du − X_K|²`, and converging at `z_i` to a
Hamiltonian chord `x_i` from `L_{i−1}` to `L_i`, an intersection point where `K` vanishes. Its moduli
spaces `M(x₀; x₁, …, x_k)` are the sets of such pairs. The polygons of FukayaTheory §2.2, with
compact boundary conditions, are the compact case.

**Checks.**
- For `k = 1` the domain is the strip, and `ℝ`-translation acts on solutions whose data do not
  depend on the domain; the strips are those of HeegaardFloer §5.2.
- In `ℂ`, three lines in general position bound a triangle `Δ`; a Riemann map from the disc onto
  `Δ` sending three boundary points to the vertices is a holomorphic `3`-gon with `E = area(Δ)`.
- `dim R_{k+1} = (k + 1) − 3 = k − 2` for `k ≥ 2`, a point for triangles.
- For exact `L_i`, `λ|_{L_i} = df_i`, `K = 0` and `J` compatible, Stokes' theorem along the
  counterclockwise boundary gives `E(u) = ∫ u*ω = Σ_j (f_{j−1} − f_j)(x_j)`.

*Needs:* §7.1; FukayaTheory §§2.1–2.2; WrappedFukayaCategoriesDictionary §§3.1, 4.1, 6.2;
HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2; HeegaardFloer §5.2.

### Examples

- `ℂⁿ`, `T*M` for compact and noncompact `M`, `T*ℝ`, symplectizations, and the open disc as a
  non-example.
- Floer strips, and the holomorphic triangle in `ℂ` bounded by three lines.

### Dependencies

WrappedFukayaCategoriesDictionary §§1.1, 3.1, 4.1, 6.2; FukayaTheory §§2.1–2.2; ContactGeometry
§§4.1, 4.3; DGFloer §6.2; HamiltonianFloerOperations §2.2; PseudoholomorphicCurveAnalysis §2.2;
HeegaardFloer §5.2; Tau Ceti's Liouville domains and completions.

## Layer 8: Seiberg–Witten configurations on three-manifolds

### 8.1 Rational homology three-spheres

A **rational homology three-sphere** is a closed oriented connected three-manifold `Y` with
`H₁(Y; ℚ) = 0`. By Poincaré duality (AlgebraicTopology §6.4) its rational homology is that of `S³`,
and `H₁(Y; ℤ)` is finite, with the linking form of AlgebraicTopology §6.5. In the organisation of
the library the section belongs in AlgebraicTopology Layer 6 (cohomology, products, and manifold
duality), beside its §§6.4–6.5.

**Checks.**
- `S³`, the lens spaces `L(p, q)`, with `H₁ = ℤ/p`, and the Poincaré homology sphere are rational
  homology spheres; `S¹ × S²` and `T³` are not.
- `H²(Y; ℤ) ≅ H₁(Y; ℤ)` is finite, so the first Chern class of every complex line bundle on `Y` is
  torsion.
- `H¹(Y; ℤ) = Hom(H₁(Y; ℤ), ℤ) = 0`, so every map `Y → S¹` lifts to `ℝ`, and every closed one-form
  is exact.

*Needs:* AlgebraicTopology §§2.1, 6.4–6.5.

### 8.2 Spinᶜ structures and Spinᶜ connections on three-manifolds

Let `(Y, g)` be a closed oriented Riemannian three-manifold. A **Spinᶜ structure** `s = (S, ρ)` is
a Hermitian vector bundle `S` of rank two with a bundle map `ρ : TY → End(S)` making `S` a
Hermitian Clifford module (SpinGeometry §§3.1–3.2), `ρ(v)² = −|v|²` and `ρ(v)* = −ρ(v)`,
normalized by `ρ(e₁)ρ(e₂)ρ(e₃) = 1` for oriented orthonormal frames. Its first Chern class is
`c₁(s) = c₁(det S)` (CharacteristicClasses §3.0). A **Spinᶜ connection** is a unitary connection
`B` on `S` compatible with `ρ` and the Levi-Civita connection (SpinGeometry §3.3); `B^t` is the
induced connection on `det S`, the exterior-power connection of SmoothBundlesConnections §B3.3, and
`D_B = Σ_i ρ(e_i) ∇^B_{e_i}` is the **Dirac operator** (SpinGeometry §6.1). The four-dimensional
notions are FourManifolds §4.1 and SeibergWittenTheory §§1.2–1.3, with the curvature normalization
of SeibergWittenTheory §1.4. For a spin structure on `Y`, the spinor bundle of SpinGeometry §5.1,
of rank two on a three-manifold (its chosen factor, taken to be the one on which
`ρ(e₁)ρ(e₂)ρ(e₃) = 1`), with its Clifford multiplication, is a Spinᶜ structure in this sense, with
trivial determinant line since `Spin(3) = SU(2)` acts on `ℂ²` with determinant `1`.

Tau Ceti states `Spinᶜ` structures in the principal-bundle form: for a real vector bundle with
fibre inner products and a rank `n ≥ 1`, a principal `Spinᶜ(n)`-bundle with an equivariant map to
the orthonormal frames (`TauCeti.SpinCStructure`), with its determinant line in every rank
(`TauCeti.SpinCStructure.determinantLine`) and its half-spinor bundles in rank four. In that form,
in every rank, a connection form on the principal bundle induces a connection on the determinant
line (`TauCeti.AssociatedBundle.covariantDerivative` on `CliffordAlgebra.spinCGroup.detLineBundle`),
which changes by `i a` when the form is translated by the central lift of a real one-form `a`
(`CliffordAlgebra.spinCGroup.covariantDerivative_add_mpullback_proj_realDetLiftForm_apply`). This
section uses the Clifford-module form, in which Spinᶜ connections and Dirac operators are
written. The Dirac operator of a connection and a Clifford multiplication,
`D σ = Σ_i ρ(e_i) ∇_{e_i} σ` for an orthonormal basis `(e_i)`, is Tau Ceti's
`CovariantDerivative.diracOperator`, and compatibility of a connection with Clifford multiplication
is `CovariantDerivative.IsCliffordCompatible`.

**Checks.**
- In the Clifford algebra of `ℝ³`, `ω = e₁e₂e₃` is central and `ω² = 1`, so on an irreducible
  complex module of rank two `ρ(ω) = ±1`. The normalization picks one of the two; `−ρ` satisfies
  `ρ(e₁)ρ(e₂)ρ(e₃) = −1` and corresponds to the reversed orientation.
- Two Spinᶜ connections differ by `b ⊗ 1_S` with `b ∈ Ω¹(Y; iℝ)`, and then `B^t` changes by `2b`,
  the trace on the rank-two bundle. In the principal-bundle form this is the change by `i a` on the
  determinant line named above, for `b = i a/2`.
- `S³` has exactly one Spinᶜ structure up to isomorphism, since `H²(S³; ℤ) = 0`.

*Needs:* SpinGeometry §§3.1–3.3, 6.1; SmoothBundlesConnections §B3.3; FourManifolds §4.1;
SeibergWittenTheory §§1.2–1.4; CharacteristicClasses §3.0; Tau Ceti
`CovariantDerivative.diracOperator`.

### 8.3 Configurations and the gauge group

A **configuration** is a pair `(B, Ψ)` of a Spinᶜ connection and a section of `S`; it is
**reducible** if `Ψ ≡ 0` and **irreducible** otherwise. The configurations form the affine space
`C(Y, s)` over `Ω¹(Y; iℝ) × Γ(S)`, completed in Sobolev norms `L²_k` for `k` large
(SeibergWittenTheory §4.1; KMOS07 §4.1 uses `L²_{k−1/2}` so that restriction from four-manifolds is
continuous). The
**gauge group** `G(Y) = Map(Y, S¹)`, completed in `L²_{k+1}`, acts by
`u·(B, Ψ) = (B − u^{−1} du, uΨ)` (SmoothBundlesConnections §B4.2; LM18 §3.1), and
`B(Y, s) = C(Y, s)/G(Y)`. On a rational homology sphere, with a reference Spinᶜ connection `B₀`
whose induced connection on `det S` is flat, `F_{B₀^t} = 0` (one exists since `c₁(s)` is torsion),
the **global Coulomb slice** is `W = ker d* × Γ(S)`, with `B = B₀ + a`; the **normalized gauge
group** `G°` consists of the `e^f`, `f : Y → iℝ`, with `∫_Y f = 0`, and each configuration has a
unique `G°`-translate in `W`, its global Coulomb projection `(a − df, e^f φ)` with `f = G d*a`, `G`
the Green's operator of `d*d` (LM18 §3.2; SeibergWittenTheory §4.3 is the four-dimensional global
Coulomb gauge). For smooth configurations the existence and uniqueness of `f` is Tau Ceti's
`TauCeti.SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero`, applied to the real
one-form `−i a`: on a closed connected oriented Riemannian manifold every smooth one-form is `dg`
plus a coclosed form, for a unique smooth function `g` of integral zero; then `f = i g`.

**Checks.**
- For connected `Y`, the stabilizer of a reducible configuration is the constant circle:
  `u^{−1} du = 0` forces `u` constant. That of an irreducible one is trivial: `uΨ = Ψ` with `Ψ ≠ 0`
  somewhere forces the constant `u` to be `1`. For `Y` with components `Y₁, …, Y_c`,
  `u^{−1} du = 0` only makes `u` locally constant, and the stabilizer of `(B, Ψ)` is the torus of
  locally constant `u` equal to `1` on every component where `Ψ ≢ 0`: on `S³ ⊔ S³`, with `Ψ` nonzero
  on the first sphere only, it is the circle of the `(1, e^{iθ})`, although `(B, Ψ)` is irreducible.
- `(B, e^{iθ}Ψ)` is gauge equivalent to `(B, Ψ)`, so reducibility is gauge invariant.
- The gauge action changes `B^t` by `−2u^{−1}du`, and `[u] ∈ H¹(Y; ℤ)`, the pullback of the
  generator of `H¹(S¹)`, labels the components of `G(Y)`.
- On a rational homology sphere every `u` is `e^f` (§8.1), and `G°` acts freely on `C(Y, s)`:
  `e^f·(B, 0) = (B, 0)` forces `df = 0`, so `f` is constant with integral `0`.
- `d*(a − dGd*a) = d*a − d*a = 0`, since `d*a` has mean zero and `d*dG` is the identity on such
  functions.
- On the cylinder `ℝ × Y`, a four-dimensional configuration in temporal gauge restricts on each
  slice `{t} × Y` to a three-dimensional one, through the identification of the positive spinor
  bundle with `S` (SeibergWittenTheory §1.2).

*Needs:* §§8.1–8.2; SmoothBundlesConnections §B4.2; SeibergWittenTheory §§1.2, 4.1, 4.3; Tau Ceti
`TauCeti.SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero`.

### 8.4 The Chern–Simons–Dirac functional

Fix a reference Spinᶜ connection `B₀`. The **Chern–Simons–Dirac functional** is
`L(B, Ψ) = −⅛ ∫_Y (B^t − B₀^t) ∧ (F_{B^t} + F_{B₀^t}) + ½ ∫_Y ⟨D_B Ψ, Ψ⟩ dvol` (KMOS07 §4.2). Its lift
to the blown-up configuration space of §8.5 is `(B, r, ψ) ↦ L(B, rψ)`, and perturbations add a
gauge-invariant function `f` (§9.1). On a rational homology sphere with `F_{B₀^t} = 0` and
`B = B₀ + a`, so that `B^t = B₀^t + 2a`, the functional is **Manolescu's form**
`CSD(a, φ) = ½(∫_Y ⟨φ, D_{B₀+a} φ⟩ dvol − ∫_Y a ∧ da)`, studied on the global Coulomb slice (LM18
§3.3).

**Checks.**
- With `β = B^t − B₀^t`, `L(B, 0) = −⅛ ∫ β ∧ (2F_{B₀^t} + dβ)`, so `L(B₀, 0) = 0`; for
  `F_{B₀^t} = 0` and `β = 2a` this is `−½ ∫ a ∧ da`, so `L(B₀ + a, φ) = CSD(a, φ)`: the conversion
  factor is `1`.
- Changing `B₀` changes `L` by a constant independent of `(B, Ψ)`: the cross terms cancel by
  Stokes' theorem on closed `Y`.
- For `u : Y → S¹`, with `h = u^{−1}du`, closed, `β` becomes `β − 2h` and the connection term
  changes by `¼ ∫ h ∧ (2F_{B₀^t} + dβ) = ½ ∫ h ∧ F_{B₀^t}`, since `∫ h ∧ dβ = −∫ d(h ∧ β) = 0`,
  and the Dirac term is invariant. Writing `h = 2πi η` and `F_{B₀^t} = −2πi ϕ` with `[η] = [u]` and
  `[ϕ] = c₁(s)` gives `L(u·x) − L(x) = 2π² ([u] ∪ c₁(s))[Y]`; so `L` is invariant under the identity
  component of the gauge group, and under all of it when `c₁(s)` is torsion.
- Varying `B` by `c ∈ Ω¹(Y; iℝ)` changes the connection term by `½ ⟨c, ∗F_{B^t}⟩_{L²}` to first
  order, so for the metric `‖Ψ‖² + ¼‖B^t − B₀^t‖²` of KMOS07 §4.2, which is `‖Ψ‖² + ‖b‖²` for
  `B = B₀ + b`, the formal gradient is `(½ ∗F_{B^t} + ρ^{−1}(ΨΨ*)₀, D_B Ψ)`. Its zeros are the
  three-dimensional Seiberg–Witten equations; for `Ψ = 0` they are the `B` with `F_{B^t} = 0`. In
  Manolescu's form this is `(∗da + ρ^{−1}(φφ*)₀, D_{B₀+a} φ)` (LM18 §3.3), as `½ ∗F_{B^t} = ∗da`.

*Needs:* §§8.1–8.3, 8.5; SpinGeometry §6.1; SeibergWittenTheory §1.4.

### 8.5 The blown-up configuration space

For connected `Y`, the **blown-up configuration space** `C^σ(Y, s)` is the set of triples
`(B, r, ψ)` with `B` a Spinᶜ connection, `r ≥ 0` and `ψ` a section of `S` of unit `L²` norm, in the
Sobolev completions of §8.3; the **blow-down** is `π(B, r, ψ) = (B, rψ)`. The gauge group acts by
`u·(B, r, ψ) = (B − u^{−1}du, r, uψ)`, and `B^σ(Y, s) = C^σ(Y, s)/G(Y)` is a Hilbert manifold with
boundary `{r = 0}` (KMOS07 §4.1, which writes the triples as quadruples with the Spinᶜ structure,
for the connected three-manifolds of KMOS07 §2.1; LM18 §4.1 for the Coulomb slice). For `Y` with
components `Y₁, …, Y_c` and `s_i` the restriction of `s` to `Y_i`, the blown-up configuration space
is the product `C^σ(Y, s) = Π_i C^σ(Y_i, s_i)`, with a radial coordinate `r_i` and a unit spinor
`ψ_i` on each component, and `G(Y) = Π_i G(Y_i)` acts factor by factor; then
`B^σ(Y, s) = Π_i B^σ(Y_i, s_i)` is a Hilbert manifold with corners, whose stratum of codimension `j`
is the set where exactly `j` of the `r_i` vanish. For `c = 1` it is the space above.
SeibergWittenTheory §10.1 is the parametrized real blowup of four-dimensional solution sets.

**Checks.**
- For connected `Y` the blow-down is a bijection from `{r > 0}` onto the irreducible configurations,
  with inverse `(B, Ψ) ↦ (B, ‖Ψ‖, Ψ/‖Ψ‖)`; its fibre over a reducible `(B, 0)` is the unit sphere of
  the sections of `S`.
- For connected `Y` the gauge action on `C^σ` is free: `u·(B, r, ψ) = (B, r, ψ)` forces `u` constant
  and `uψ = ψ` with `ψ ≠ 0`. On `C(Y, s)` the constants fix every reducible configuration. On the
  product for disconnected `Y` the action is free factor by factor.
- For connected `Y`, over a reducible `[B, 0]` the boundary fibre of `B^σ` is the unit sphere of
  sections modulo the constant circle: the projective space of the sections of `S`.
- On `Y = S³ ⊔ S³` the space of triples with one `r` and one unit `ψ` on all of `Y` is not the
  product, and its gauge action is not free: for `ψ` supported on the first sphere and
  `u = (1, e^{iθ})`, `u^{−1}du = 0` and `uψ = ψ` for every `θ`. In the product each component
  carries its own unit spinor, and this stabilizer disappears.

*Needs:* §8.3; SeibergWittenTheory §10.1.

### Examples

- `S³` with its round metric and unique Spinᶜ structure; lens spaces, with `|H₁|` Spinᶜ structures.
- The reference connection with `F_{B₀^t} = 0` on a rational homology sphere and Manolescu's form
  of the functional.
- The fibre of the blow-down over a reducible: a sphere upstairs, a projective space after the
  constant circle acts.
- `S³ ⊔ S³`, where a single radial coordinate would leave a circle of stabilizers and the product of
  the two blown-up spaces has a corner.

### Dependencies

AlgebraicTopology §§2.1, 6.4–6.5; SpinGeometry §§3.1–3.3, 6.1; FourManifolds §4.1;
SeibergWittenTheory §§1.2–1.4, 4.1, 4.3, 10.1; SmoothBundlesConnections §§B3.3 and B4.2;
CharacteristicClasses §3.0. §8.2 needs SmoothBundlesConnections §B3.3. §8.3 needs
SmoothBundlesConnections §B4.2.

## Layer 9: Monopole Floer homology

### 9.1 The blown-up gradient, perturbations and critical points

Throughout this layer `Y` is connected, as in KMOS07 §2.1: for disconnected `Y` the space
`B^σ(Y, s)` of §8.5 has corners, a reducible critical point at a corner has one normal eigenvalue
for each vanishing `r_i`, and the division into boundary-stable and boundary-unstable points below
does not apply. On `C^σ(Y, s)` the **blown-up gradient** is the vector field
`V^σ(B, r, ψ) = (½ ∗F_{B^t} + r² ρ^{−1}(ψψ*)₀, Λ(B, ψ) r, D_B ψ − Λ(B, ψ) ψ)`, with
`Λ(B, ψ) = Re⟨ψ, D_B ψ⟩_{L²}`; it pulls back the gradient of §8.4 along the blow-down on
`{r > 0}`, extends smoothly to the boundary and is tangent to it (KMOS07 §4.2). A **perturbation**
is the formal gradient `q` of a gauge-invariant function on `C(Y, s)`, taken from a chosen large
Banach space of tame perturbations, with blown-up field `q^σ` (LM18 Definitions 4.3.1 and 4.3.3;
LM18 §4.4 restates the very tame class). A zero of `V^σ + q^σ` in `B^σ(Y, s)` is **nondegenerate**
if `0` is not in the spectrum of the derivative of `V^σ + q^σ` there, taken on `B^σ(Y, s)`, that is,
transversally to the gauge orbit (KMOS07 §4.5; LM18 Definition 4.5.1). Admissible perturbations,
which also ask the moduli spaces of trajectories to be regular, are defined at the end of §9.2.

The zeros of `V^σ + q^σ` in `B^σ(Y, s)` are the **critical points**. Those with `r > 0` are
**irreducible**, the set `C^o`. A reducible one is `[B, 0, ψ]` with `[B, 0]` a reducible zero of the
perturbed gradient and `ψ` a unit eigenvector of the perturbed Dirac operator `D_{B,q}` with
eigenvalue `λ`; it is **boundary-stable** if `λ > 0`, the set `C^s`, and **boundary-unstable** if
`λ < 0`, the set `C^u` (KMOS07 §4.5, Definition 4.4). A reducible critical point `[B, 0, ψ]` is
nondegenerate exactly when `λ ≠ 0`, `λ` is a simple eigenvalue of `D_{B,q}`, and `[B, 0]` is a
nondegenerate zero of the perturbed gradient restricted to the reducible locus, transversally to the
gauge orbit; an irreducible one is nondegenerate exactly when its blow-down is a nondegenerate zero
of the perturbed gradient on `B(Y, s)`, in the same sense (LM18 Proposition 4.5.2). So, when every
critical point is nondegenerate, every reducible one is boundary-stable or boundary-unstable. In the
**Morse–Bott** version, the critical set is a union of closed, connected, finite-dimensional
submanifolds of `B^σ(Y, s)`, each consisting entirely of reducibles or of irreducibles, whose
normal Hessians are invertible, and, for a reducible one, whose blow-down is a Morse–Bott critical
submanifold of the reducible locus of `B(Y, s)` over which the blow-down restricts to a fibration
(Lin18 Chapter 2, Definitions 1.1 and 1.2). KLMM26 Definitions 3.6 and 3.8 state the condition
before blowing up, for submanifolds of the irreducible part `B*(Y, s)` and of the reducible locus
`B^red(Y, s)`.

**Checks.**
- For `b₁(Y) = 0` and `q = 0`, the reducible zeros downstairs are the `[B, 0]` with `F_{B^t} = 0`,
  one for each Spinᶜ structure: two such `B` differ by a closed, hence exact, `b = df`, and
  `u = e^{−f}` relates them. Over it the critical points are the `[B, 0, ψ]` with `ψ` a unit
  eigenvector of `D_B`, one for each eigenvalue when the spectrum is simple (KMOS07 Example
  4.2.1).
- An eigenvalue of multiplicity `m` gives the critical submanifold `ℂP^{m−1}` in the boundary
  fibre, the projective space of its eigenspace. For `m ≥ 2` none of its points is nondegenerate,
  since the derivative vanishes along the tangent directions of `ℂP^{m−1}`, as the simplicity
  condition above predicts. For `λ ≠ 0` and `[B, 0]` nondegenerate on the reducible locus its normal
  Hessian is invertible (it acts by `λ′ − λ ≠ 0` on an eigenvector of another eigenvalue `λ′` in the
  fibre, and by `λ` in the direction of `r`), and its blow-down is the nondegenerate point
  `[B, 0]`, over which it fibres; so it is a critical submanifold of the Morse–Bott version.
- Near a reducible critical point of eigenvalue `λ`, the downward flow has `ṙ = −Λ r ≈ −λ r`: for
  `λ > 0` the direction normal to the boundary is stable, which is the name.
- The blow-down identifies `C^o` with the irreducible zeros of the perturbed gradient on
  `B(Y, s)`.

*Needs:* §§8.4–8.5.

### 9.2 Moduli spaces of Seiberg–Witten trajectories

For critical points `𝔞` and `𝔟`, a **trajectory** from `𝔞` to `𝔟` is a path `γ` in `C^σ(Y, s)` with
`γ̇(t) = −(V^σ + q^σ)(γ(t))`, equivalently a solution of the perturbed blown-up Seiberg–Witten
equations on `ℝ × Y` in temporal gauge, with the four-dimensional Dirac operator of
SeibergWittenTheory §3.1 on the spinor bundles of its §1.2, whose gauge class converges to `𝔞` as `t → −∞` and to `𝔟`
as `t → +∞` in the Sobolev completions. `M_z(𝔞, 𝔟)` is the space of gauge classes of trajectories
in the relative homotopy class `z`, and `M(𝔞, 𝔟) = ⋃_z M_z(𝔞, 𝔟)`; its **reducible part**
`M^red(𝔞, 𝔟)` consists of the trajectories in the boundary `{r = 0}`. `ℝ` acts by translation, and
`M̆(𝔞, 𝔟)` is the quotient of the nonconstant trajectories. A moduli space is
**boundary-obstructed** if `𝔞` and `𝔟` are reducible, `𝔞` boundary-stable and `𝔟`
boundary-unstable (KMOS07 §4.5, Definition 4.5). The **broken trajectories** `M̆⁺(𝔞, 𝔟)` are the
finite sequences `(γ̆₁, …, γ̆_l)`, `l ≥ 1`, with `γ̆_i ∈ M̆(𝔞_{i−1}, 𝔞_i)`, `𝔞₀ = 𝔞` and
`𝔞_l = 𝔟`.

Suppose that every zero of `V^σ + q^σ` is nondegenerate (§9.1). The **linearized operator** `Q_γ` of
a trajectory `γ` is the linearization at `γ` of the trajectory equation on paths from `𝔞` to `𝔟`,
together with the linearized local Coulomb condition, the formal adjoint of the infinitesimal gauge
action on `ℝ × Y`, between the Sobolev completions (LM18 §4.5, (49)–(50)). A moduli space
`M(𝔞, 𝔟)` is **regular** if at each of its points `Q_γ` is surjective when `M(𝔞, 𝔟)` is not
boundary-obstructed, and has cokernel of dimension one when it is boundary-obstructed (LM18
Definition 4.5.7; KMOS07 Definition 4.6 states the same as a transverse intersection in
`B^σ(Y, s)`, taken in its boundary in the boundary-obstructed case). The relative grading
`gr_z(𝔞, 𝔟)` is the index of the linearized operator along a path in the class `z`
(HeegaardFloer §2.4); for regular moduli spaces `dim M_z = gr_z` when not boundary-obstructed and
`gr_z + 1` when boundary-obstructed, cited (KMOS07 §4.5; LM18 §4.6).

A perturbation of §9.1 is **admissible** if every zero of `V^σ + q^σ` in `B^σ(Y, s)` is
nondegenerate, every moduli space `M(𝔞, 𝔟)` is regular, and no reducible critical point lies over a
Spinᶜ structure with non-torsion `c₁(s)` (KMOS07 §4.5, Definition 4.6, where such perturbations are
called regular; LM18 Definition 4.5.8 asks the first two conditions). Admissible perturbations exist,
cited (KMOS07 §4.5; LM18 Theorem 4.5.9 finds perturbations meeting the first two conditions in every
large Banach space of tame perturbations).

**Checks.**
- Over a reducible `[B, 0]` with `q = 0`, a boundary trajectory solves `ψ̇ = −(D_Bψ − Λψ)` on the
  unit sphere, the downward gradient flow of the Rayleigh quotient `Λ` up to a factor `2`. For unit
  eigenvectors `φ₁, φ₂` with eigenvalues `λ₁ > λ₂`, `ψ(t) = (e^{−λ₁t}φ₁ + e^{−λ₂t}φ₂)/‖·‖` tends to
  `φ₁` as `t → −∞` and to `φ₂` as `t → +∞`: boundary trajectories run from larger to smaller
  eigenvalue.
- In the first Check take `λ₁ > 0 > λ₂`: the trajectory runs from a boundary-stable to a
  boundary-unstable point, so its moduli space is boundary-obstructed. Along it `r ≡ 0`, and `r`
  enters the other components of `V^σ` only through `r²` and the Coulomb condition not at all, so
  `Q_γ` is the direct sum of its part along the boundary and the normal operator
  `ρ ↦ ρ̇ + Λ(t)ρ`, with `Λ(t) → λ₁` as `t → −∞` and `Λ(t) → λ₂` as `t → +∞`. Its kernel is `0`,
  since `exp(−∫₀ᵗ Λ)` grows at both ends, and its cokernel is spanned by `exp(∫₀ᵗ Λ)`, which decays
  at both ends. So `Q_γ` is never surjective at such a trajectory, and asking surjectivity there too
  would make every moduli space containing one irregular. Cokernel of dimension one means that the
  part along the boundary is surjective, the transversality in the boundary of KMOS07 Definition
  4.6, and then `dim M = ind Q_γ + 1 = gr_z + 1`.
- For `λ₁ > λ₂ > 0` the same normal operator is invertible, `exp(−∫₀ᵗ Λ)` growing at `−∞` and
  `exp(∫₀ᵗ Λ)` at `+∞`; the moduli space is not boundary-obstructed, and regularity asks `Q_γ` to be
  surjective.
- No irreducible trajectory starts at a boundary-stable `𝔞`: near `𝔞`, `ṙ ≈ −λ r` with `λ > 0`, so
  going back in time `r` grows unless `r ≡ 0`. Symmetrically none ends at a boundary-unstable `𝔟`
  (KMOS07 Remark 4.5.1).
- Translation acts freely on nonconstant trajectories: a trajectory whose gauge class is fixed by
  a translation `τ ≠ 0` gives a periodic path in `B^σ(Y, s)`, and a periodic path with a limit at
  `+∞` is constant.
- For a metric of positive scalar curvature `σ_g` and `q = 0` there is no irreducible critical
  point: at one, `D_BΨ = 0` and `½ ∗F_{B^t} = −ρ^{−1}(ΨΨ*)₀`, and the Lichnerowicz formula of
  SpinGeometry §6.3 gives `0 = ‖∇_BΨ‖² + ∫ (σ_g/4)|Ψ|² + c ∫ |Ψ|⁴` with a constant `c > 0` fixed by
  the normalization, forcing `Ψ = 0`. For small perturbations the same holds by compactness, as
  KMOS07 §3.1 uses for `S³`, so every trajectory starts and ends at reducibles.

*Needs:* §9.1; HeegaardFloer §2.4; SeibergWittenTheory §§1.2 and 3.1; SpinGeometry §6.3.

### 9.3 Monopole Floer chain complexes

Fix an admissible perturbation. For a critical point `𝔞`, `o(𝔞)` is the two-element set of
orientations of the determinant line of its extended Hessian (HeegaardFloer §2.2; LM18 §4.6), and
`ℤo(𝔞) ≅ ℤ` its orientation line. `C^o`, `C^s` and `C^u` are the free modules
`⊕ ℤo(𝔞)` over the critical points of each type, or over `𝔽₂` the vector spaces with these bases.
The **matrix entries** are `∂^o_o : C^o → C^o`, `∂^o_s : C^o → C^s`, `∂^u_o : C^u → C^o` and
`∂^u_s : C^u → C^s`, counting the zero-dimensional `M̆_z(𝔞, 𝔟)`, and `∂̄^s_s`, `∂̄^s_u`, `∂̄^u_s`,
`∂̄^u_u`, counting the zero-dimensional reducible parts `M̆^red_z(𝔞, 𝔟)`; over `ℤ` each trajectory
contributes the isomorphism `ℤo(𝔞) → ℤo(𝔟)` it induces (KMOS07 §4.7).

The **monopole Floer complexes** are `Č = C^o ⊕ C^s`, `Ĉ = C^o ⊕ C^u` and `C̄ = C^s ⊕ C^u`. Over
`𝔽₂` their differentials are, with columns indexed by the source (KMOS07 Definition 4.12):
- `∂̌ = [[∂^o_o, ∂^u_o ∂̄^s_u], [∂^o_s, ∂̄^s_s + ∂^u_s ∂̄^s_u]]`;
- `∂̂ = [[∂^o_o, ∂^u_o], [∂̄^s_u ∂^o_s, ∂̄^u_u + ∂̄^s_u ∂^u_s]]`;
- `∂̄ = [[∂̄^s_s, ∂̄^u_s], [∂̄^s_u, ∂̄^u_u]]`.

Over `ℤ`, `∂̌ = [[∂^o_o, −∂^u_o ∂̄^s_u], [∂^o_s, ∂̄^s_s − ∂^u_s ∂̄^s_u]]` (LM18 §4.7 (54)), and the
integral `∂̂` and `∂̄` carry the signs of KM07 Definition 22.1.3 (uncertified). In the Morse–Bott
version the critical points are replaced by critical submanifolds and the entries by fibre
products of moduli spaces with chains in them (Lin18 Chapter 3, §2, over `𝔽₂`; KLMM26 §6.1 and
Remark 6.1 over `ℤ`).

**Checks.**
- If `C^o = 0`, then `Č = C^s` with `∂̌ = ∂̄^s_s + ∂^u_s ∂̄^s_u`, `Ĉ = C^u` with
  `∂̂ = ∂̄^u_u + ∂̄^s_u ∂^u_s`, and `C̄ = C^s ⊕ C^u`. The terms with `∂^u_s` count irreducible
  trajectories between reducibles, from a boundary-unstable to a boundary-stable critical point.
- The irreducibles enter `Č` and `Ĉ` but not `C̄`, which is built from the reducible locus alone.
- Reducing LM18's integral `∂̌` mod `2` gives KMOS07's.
- Over `𝔽₂` no orientation lines are needed and every entry is a count mod `2`.
- For a finite-dimensional manifold with boundary in place of `B^σ`, the three complexes compute
  its homology, its homology relative to the boundary and the homology of the boundary (KMOS07
  §4.7).

*Needs:* §9.2; HeegaardFloer §2.2.

### 9.4 Monopole Floer homology

`ȞM(Y, s)`, `ĤM(Y, s)` and `H̄M(Y, s)` are the homologies of `Č`, `Ĉ` and `C̄`; that the differentials
square to zero is cited (KMOS07 Lemmas 4.10–4.11 and Definition 4.12; LM18 §4.7). Over `𝔽₂` the
chain maps `i : C̄ → Č`, `j : Č → Ĉ` and `p : Ĉ → C̄` are, with columns indexed by the source,
`i = [[0, ∂^u_o], [1, ∂^u_s]]`, `j = [[1, 0], [0, ∂̄^s_u]]` and `p = [[∂^o_s, ∂^u_s], [0, 1]]`
(KMOS07 §4.7). They induce the exact triangle `⋯ → H̄M →ⁱ ȞM →ʲ ĤM →ᵖ H̄M → ⋯`, and the **reduced
group** is `HM_red(Y, s) = im(j)`. Independence of the metric and perturbation up to canonical
isomorphism is cited (KMOS07 §4.7; LM18 Theorem 4.7.1), not part of the definition.

When `c₁(s)` is torsion these groups are graded by the set of homotopy classes of oriented plane
fields inducing `s`, an affine copy of `ℤ` (KMOS07 §2.4), and the **completed groups**
`ȞM_•(Y, s)`, `ĤM_•(Y, s)` and `H̄M_•(Y, s)` are the completions of `ȞM(Y, s)`, `ĤM(Y, s)` and
`H̄M(Y, s)` for the decreasing filtration whose `n`-th term, `n ≥ 0`, is the sum of the pieces of
grading at most `j₀ − n`, for a fixed grading `j₀`; the choice of `j₀` does not change the
completion. KMOS07 §2.4 writes the groups above with a subscript
`∗` and their completions with `•`, and notes that the filtration of `ȞM` is eventually zero, so
that `ȞM_• = ȞM`.

**Checks.**
- By exactness `im(j) ≅ ȞM/ker(j) = ȞM/im(i)`, so the two descriptions of `HM_red` agree.
- `ȞM(S³)` vanishes in gradings below `[ξ₋]` and `ĤM(S³)` in gradings above `[ξ₋] − 1` (KMOS07
  Proposition 3.1, cited); `j` preserves the grading, so `j = 0` and `HM_red(S³) = 0`, the monopole
  counterpart of `HF_red(S³) = 0`.
- For a rational homology sphere, the completed `H̄M_•(Y, s)` is the module `𝔽₂[U^{−1}, U]]` of
  Laurent series in `U` finite in the negative direction, computed from reducibles alone (KMOS07
  Proposition 2.6, cited); it does not see irreducibles, as the definition of `C̄` in §9.3 predicts.
- The completion is needed for that identification: for `S³` with simple perturbed spectrum, `C̄` has
  countably many generators, so the uncompleted `H̄M(S³)`, a subquotient of a countable set, is
  countable, while `𝔽₂[U^{−1}, U]]` is uncountable and contains `Σ_{n≥0} U^n`, of infinite support.

*Needs:* §9.3.

### Examples

- `S³` with the round metric: only reducible critical points, one boundary fibre, `HM_red = 0`.
- A reducible with a two-dimensional eigenspace, giving a Morse–Bott `ℂP¹`.
- The finite-dimensional model of a manifold with boundary, whose three complexes compute
  absolute, relative and boundary homology.

### Dependencies

Layer 8; HeegaardFloer §§2.2, 2.4; SeibergWittenTheory §§1.2 and 3.1; SpinGeometry §6.3.

## Layer 10: Seiberg–Witten Floer homotopy types

### 10.1 The equivariant Conley index

Let `G` be a compact Lie group acting continuously on a locally compact Hausdorff space `M`, and `φ`
a `G`-equivariant flow on `M` (Mathlib `Flow`). Man03 §5 works on finite-dimensional manifolds, and
its existence theorem for index pairs is cited in that case, the one §10.3 uses, with `M` a
finite-dimensional representation. For `A ⊂ M`, `A⁺` and `A⁻` are the points of `A` whose forward,
respectively backward, trajectories stay in `A`, and `Inv A = A⁺ ∩ A⁻`. A compact `S ⊂ M` is an
**isolated invariant set** if `S = Inv A ⊂ int A` for a compact **isolating neighbourhood** `A`. An
**index pair** for `S` is a pair of compact sets `L ⊂ N` with `Inv(N ∖ L) = S ⊂ int(N ∖ L)`, `L` an
**exit set** for `N` (if `x ∈ N` and `φ_t(x) ∉ N` for some `t > 0`, then `φ_τ(x) ∈ L` for some
`τ ∈ [0, t)`), and `L` **positively invariant** in `N` (if `x ∈ L` and `φ_{[0,t]}(x) ⊂ N`, then
`φ_{[0,t]}(x) ⊂ L`) (Man03 §5). For `G`-invariant `S` and `A`, `G`-invariant index pairs exist, and
the **equivariant Conley index** `I_G(φ, S)` is the pointed `G`-homotopy type of `N/L` with base
point `[L]`, where `N/∅` is `N` with a disjoint fixed base point added: for the attracting linear
flow of the Checks below, with `N` a disc and `L = ∅`, the index is `S⁰`, not the contractible `N`;
existence, independence of the pair, the product formula, continuation invariance and the
attractor–repeller sequence are cited (Man03 §5, Theorem 4 and Proposition 4). Tau Ceti's exit time
`Flow.exitTime` of a flow from a set gives the exit-set condition its quantitative form. In the
organisation of the library the section belongs with the topological dynamics of continuous
flows, beside Mathlib's `Flow` and Tau Ceti's exit times, on which it is built.

**Checks.**
- `I_G(φ, ∅)` is a point.
- For a linear flow `e^{−tA}` on a `G`-representation `V = V⁺ ⊕ V⁻`, `A` invertible, self-adjoint,
  equivariant, positive on `V⁺` and negative on `V⁻`, the pair `N = D(V⁻) × D(V⁺)`,
  `L = S(V⁻) × D(V⁺)` is an index pair for `{0}`, and `N/L ≃ (V⁻)⁺`, the one-point
  compactification of the unstable subspace.
- For a nondegenerate critical point `p` of Morse index `k` of a function `f`, under the flow of
  `−∇f` the index of `{p}` is `S^k` (Man03 §5); the linear case above is `f = ½⟨Ax, x⟩`, with
  `k = dim V⁻`.
- For a `G`-invariant index pair, `(N^G, L^G)` is an index pair for `S ∩ M^G` under the restricted
  flow: a trajectory through a fixed point stays fixed, so each of the three conditions restricts.
  And `(N/L)^G = N^G/L^G`, since `N → N/L` is injective off `L` and the base point is fixed; when
  `L ≠ ∅` but `L^G = ∅`, both sides are `N^G` with a disjoint base point, as the convention for
  `N^G/∅` requires. So the fixed points of the index are the index of the fixed-point flow.

*Needs:* Mathlib `Flow`; Tau Ceti `Flow.exitTime`.

### 10.2 Equivariant graded suspension categories

Let `G` be a compact Lie group, `𝒱 = (V₁, …, V_r)` finite-dimensional orthogonal `G`-representations,
and `Q ⊂ ℚ^r` a subgroup containing `ℤ^r`. The **equivariant graded suspension category**
`𝒞_G(𝒱, Q)` has as objects the pairs written `(X, q)`, with `X` a pointed `G`-space of the
pointed `G`-homotopy type of a `G`-CW complex and `q ∈ Q`. There are no morphisms from `(X, q)` to
`(X′, q′)` unless `q − q′ ∈ ℤ^r`, and then the morphisms are the colimit, over the cofinal set of
`k ∈ ℕ^r` with `k_i ≥ max(0, q′_i − q_i)` for every `i`, of the pointed `G`-homotopy classes
`[(⊕_i k_i V_i)⁺ ∧ X, (⊕_i (k_i + q_i − q′_i) V_i)⁺ ∧ X′]_G`, along suspension. The object `(X, q)`
is the formal desuspension of `X` by `Σ_i q_i V_i`. Manolescu's category is `G = S¹`, `𝒱 = (ℝ, ℂ)`,
`Q = ℤ × ℚ`, with objects written `(X, m, n)` (Man03 §6); the `Pin(2)` and `S¹ × ℤ/p` instances
carry the corresponding homotopy types of §10.3 (Man16 §3.4, which works with `G`-spectra indexed on
a universe; KPT26 §§4.1 and 5.2). GeneralizedCohomology §2.4 is the nonequivariant stable category
and §5.1 its finite spectra. In the organisation of the library the section belongs in
GeneralizedCohomology Layer 2 (a concrete spectral model and represented theories), beside its
§2.4.

**Checks.**
- `(V_i⁺ ∧ X, q + e_i) ≅ (X, q)`, by the identity in the colimit; for `E` with trivial action,
  Man03's desuspension `Σ^{−E}X = (E⁺ ∧ X, 2 dim E, 0)` is therefore `(X, dim E, 0)`.
- For `G = S¹` and a complex representation `E` free off `0`, `Σ^{−E}X = (X, 0, dim_ℂ E)` (Man03 §6).
- `(S⁰, 0, ½)` and `(S⁰, 0, 0)` have no morphisms between them: the rational grading is not a
  suspension coordinate.
- For `G` trivial, `𝒱 = (ℝ)` and `Q = ℤ`, the full subcategory of the objects `(X, q)` with `X` of
  the homotopy type of a finite pointed CW complex is the Spanier–Whitehead category of finite
  complexes, and `(X, q) ↦ Σ^{−q} Σ^∞ X` identifies it, up to equivalence, with the finite cell
  spectra of GeneralizedCohomology §5.1 in the stable category of GeneralizedCohomology §2.4. The
  whole category is larger: `(∨_{n≥1} S¹, 0)` is an object, and its suspension spectrum has
  `H₁ = ⊕_{n≥1} ℤ`, not finitely generated, so it is not finite.

*Needs:* GeneralizedCohomology §§2.4, 5.1.

### 10.3 The Seiberg–Witten Floer homotopy type

Let `Y` be a rational homology three-sphere with Spinᶜ structure `s` and metric `g`, and `B₀` a
reference Spinᶜ connection with `F_{B₀^t} = 0`.
On the global Coulomb slice `W` of §8.3 the downward gradient flow of `CSD` is `−(l + c)`, with
`l(a, φ) = (∗da, D_{B₀}φ)` self-adjoint Fredholm and `c` compact, both equivariant for the constant
circle acting on spinors (LM18 §3.3). Let `V^µ_λ` be the span of the eigenvectors of `l` with
eigenvalues in `(λ, µ]`, and `p^µ_λ` the projection onto it. For `λ ≪ 0 ≪ µ` and `R` with every
finite-energy trajectory in the ball `B(R)`, let `u^µ_λ` be a compactly supported smooth function
on `V^µ_λ`, equal to `1` on `B(3R)` (Man03 §6, printed p. 907) and invariant under the circle,
for example `ρ(‖x‖²)` with `ρ`
smooth, compactly supported and equal to `1` on `[0, 9R²]`, the constant circle acting by
isometries of the Sobolev norm that defines the balls (LM18 §3.5). Let `φ^µ_λ` be the flow on
`V^µ_λ` of the downward field `−u^µ_λ (l + p^µ_λ c)`, whose trajectories in `B(3R)` solve
`ẋ(t) = −(l + p^µ_λ c)(x(t))` (Man03 §1, printed p. 891, and §6). Since `l`, `c` and the projection
`p^µ_λ` commute with the circle and `u^µ_λ` is invariant, the field is circle-equivariant, and so is
its flow, as §10.1 requires. It has the isolated invariant set `S^µ_λ = Inv(V^µ_λ ∩ B(2R))`, and
`I^µ_λ = I_{S¹}(φ^µ_λ, S^µ_λ)` (Man03 §§3–4, 6; LM18 §§3.4–3.5).

The correction term is
`n(Y, s, g) = ind_ℂ(D⁺) − (c₁(s_X)² − σ(X))/8 ∈ (1/8|H₁(Y; ℤ)|) ℤ`. Its inputs are a compact
oriented Riemannian four-manifold `X` with oriented boundary `Y`, whose metric is the product
`dt² + g` on a collar `[0, 1] × Y` with `∂X = {1} × Y`, so that `∂_t` is the outward normal; a
Spinᶜ structure `s_X` on `X` restricting to `s` (FourManifolds §4.1); and a unitary connection `Â`
on `det s_X` equal on the collar to the pullback of `B₀^t`. Here `c₁(s_X)²` is the rational square,
defined because `H²_c(X; ℚ) → H²(X; ℚ)` is an isomorphism when `H¹(Y; ℚ) = H²(Y; ℚ) = 0`;
`σ(X)` is the signature (the number of positive minus the number of negative eigenvalues) of the
intersection form on `H₂(X; ℚ) ≅ H²_c(X; ℚ)`, which is nondegenerate for the same reason, since
Poincaré–Lefschetz duality (AlgebraicTopology §6.4) makes the cup pairing
`H²_c(X; ℚ) × H²(X; ℚ) → ℚ` perfect (for the closed four-ball, `σ = 0`); and
`ind_ℂ(D⁺)` is the index of the chiral Dirac operator `D⁺_Â` of the Spinᶜ connection built from the
Levi-Civita connection and `Â` (SpinGeometry §§3.3, 6.1), from positive to negative spinors, on the
**spectral domain**: the positive spinors `φ̂` of class `L²₁` whose restriction to `Y`, a section of
the spinor bundle of `s`, has no component along the eigenvectors of `D_{B₀}` with eigenvalue
`≤ 0`, the kernel of `D_{B₀}` included. In the notation above this is `p^0_{−∞}(φ̂|_Y) = 0`; it is
the Atiyah–Patodi–Singer condition, which Man03 states with the outward normal and so applies with
`−D_{B₀}` as the boundary operator of the inward convention (Man03 §6, printed pp. 908 and 910; §9,
printed p. 917). That `D⁺_Â` is Fredholm on this domain, and the formula for `n` through eta
invariants of `Y`, which shows that `n` depends neither on `X` nor on `Â`, are cited (Man03 §6,
printed pp. 909–910, from the index and signature theorems for manifolds with boundary; Man03 takes
`X` simply connected, which these two theorems do not use). Write `V^0_λ ≅ ℝ^a ⊕ ℂ^b` as a
representation of the circle, with `a` the dimension of its part in the one-forms, on which the
circle acts trivially, and `b` the complex dimension of its part in the spinors. The
**Seiberg–Witten Floer homotopy type** is the object
`SWF(Y, s) = (I^µ_λ, a, b + n(Y, s, g))`
of `𝒞_{S¹}((ℝ, ℂ), ℤ × ℚ)`: the formal desuspension `Σ^{−V^0_λ} I^µ_λ = (I^µ_λ, a, b)` of §10.2,
shifted by `n(Y, s, g)` in the complex coordinate, written `Σ^{−n(Y,s,g)ℂ} Σ^{−V^0_λ} I^µ_λ` in
Man03 §6. Its independence of `λ`, `µ` and `g` is cited (Man03 Theorem 1; LM18 Theorem 3.5.1).

For a spin structure, the action of `j` on spinors extends the circle to
`Pin(2) = S¹ ∪ S¹j ⊂ S(ℍ)`, an extension of `ℤ/2` by `S¹`, with the real representations `ℝ`, the
sign representation `ℝ̃` (on which `S¹` acts trivially and `j` by `−1`) and `ℍ` (by left
multiplication) (Man16 §2.1); forms carry `ℝ̃` and spinors `ℍ`, and the same construction, with a
`Pin(2)`-invariant cutoff (Man16 §3.2), in `𝒞_{Pin(2)}((ℝ, ℝ̃, ℍ), Q)` gives the
`Pin(2)`-equivariant homotopy type (Man16 §§3.2 and 3.4), the formal desuspension
`Σ^{−V^0_λ} I^µ_λ`, in general not a space. For suitable index pairs the index `I^µ_λ` itself is a
space of type SWF: a pointed finite `Pin(2)`-CW complex whose circle-fixed points are `Pin(2)`-homotopy
equivalent to a sphere `(ℝ̃^s)⁺` and on whose complement `Pin(2)` acts freely (Man16
Definition 2.7 and Lemma 3.6).

For an integer `p ≥ 2` and a smooth action of `ℤ/p` on `Y` preserving the orientation, the metric
`g` and the isomorphism class of `s`, let `G_s` be the group of automorphisms of the Spinᶜ structure
covering an element of the action (unitary maps of the spinor bundle intertwining Clifford
multiplication with the differential of the covered diffeomorphism) that preserve `B₀`. Those
covering the identity commute with Clifford multiplication, so are maps `Y → S¹`, and preserve `B₀`
exactly when they are constant, `Y` being connected; so `G_s` is an extension
`1 → S¹ → G_s → ℤ/p → 1`. The circle is central, so a lift `g̃` of a generator has `g̃^p = c ∈ S¹`,
and `z g̃` with `z^p = c^{−1}` generates a complement: the extension splits (KPT26 §4.1). The
product action is defined by a chosen splitting `G_s ≅ S¹ × ℤ/p`: two splittings differ by a
character `χ : ℤ/p → S¹`, which twists the action of `ℤ/p` on spinors by `χ` and leaves its action
on forms unchanged. With that splitting and a cutoff invariant under `S¹ × ℤ/p`, the construction
gives the `(S¹ × ℤ/p)`-equivariant homotopy type `Σ^{−V^0_λ} I^µ_λ`, an object of the category of
§10.2 for `S¹ × ℤ/p`, with `𝒱` the irreducible real representations on which the circle acts
trivially or by its standard rotation, and with `n(Y, s, g)` kept beside it as a rational shift
(KPT26 §4.1 and Definition 5.2). It too is a formal desuspension, in general not a space. For `p`
prime, a suitable representation suspension of it is represented by a pointed finite
`(S¹ × ℤ/p)`-CW complex `Z` of type `ℤ_p`-SWF in the sense of KPT26 Definition 5.1, so that
`Z^{S¹}` is `ℤ/p`-homotopy equivalent to the sphere `V⁺` of a real representation `V` of `ℤ/p` and
the circle acts freely on `Z ∖ Z^{S¹}` (KPT26 §§5.1–5.2, after Definition 5.1).

**Checks.**
- The sign of the flow, in the one-dimensional model `V = ℝ`, `l = −1`, `c = 0`, `λ < −1 < 0 < µ`:
  then `V^0_λ = ℝ`, the downward field gives `ẋ = x`, with flow `e^t x`, so the index of `{0}` is
  `S¹`, and desuspending by `V^0_λ` gives `S⁰`. The upward field `l + p^µ_λ c` would give the
  attractor `e^{−t} x`, index `S⁰`, and after the same desuspension `S^{−1}`.
- On `V^µ_λ` with `φ = 0` the quadratic term vanishes and `l = ∗d` is invertible on `ker d*`, since
  `H¹(Y; ℝ) = 0`. So, by the last Check of §10.1, the circle-fixed part of `I^µ_λ` is the index
  of a hyperbolic linear flow, the sphere `((V^0_λ)^{S¹})⁺` on the circle-fixed part of `V^0_λ`,
  spanned by the negative eigenvectors of `∗d`; desuspending by `V^0_λ` lowers its dimension to `0`.
- Lowering `λ` to `λ′` replaces `I^µ_λ` by `(V^λ_{λ′})⁺ ∧ I^µ_λ` and `V^0_λ` by
  `V^0_λ ⊕ V^λ_{λ′}`, so the desuspended object is unchanged (Man03 §7).
- For `S³` with the round metric, `l` is invertible (positive scalar curvature, SpinGeometry §6.3),
  the only critical point is `0`, whose index is `(V^0_λ)⁺` by the linear Check of §10.1 and
  continuation, and `n = 0`, so `SWF(S³) = (S⁰, 0, 0)` with trivial action (Man03 §1); the vanishing
  of `n` rests on cited eta-invariant computations.
- The cutoff must be invariant. On `V = ℂ` with the weight-one circle action, `l = id` and `c = 0`,
  a cutoff equal to `1` on `B(3R)` with `u(a) = 1/2` and `u(ia) = 1/4` at two points `a` and `ia` of
  one circle outside `B(3R)` gives the field `F = −u l` with `F(ia) = −ia/4` but `iF(a) = −ia/2`,
  so its flow is not circle-equivariant; for `u = ρ(|x|²)`, `u(ia) = u(a)` and `F(ia) = iF(a)`.
- The spectral domain is part of the definition of `n`. On the flat unit four-ball with its spin
  structure and trivial `Â`, write `ρ̂` for Clifford multiplication. On positive spinors
  `ρ̂(e₁)ρ̂(e₂)` squares to `−1`, and `ρ̂(e₁)ρ̂(e₃)`, which preserves them and is invertible,
  anticommutes with it, so both eigenvalues `±i` occur; take `v ≠ 0` with `ρ̂(e₁)ρ̂(e₂)v = −iv`,
  that is `(ρ̂(e₁) + iρ̂(e₂))v = 0`. For `z = x₁ + ix₂`, `D⁺(z^m v) = m z^{m−1}(ρ̂(e₁) + iρ̂(e₂))v = 0`
  for every `m ≥ 0`, so on `L²₁` with no boundary condition `D⁺` has an infinite-dimensional kernel
  and no index. The flat ball has no product collar: it tests the domain, not the value of `n`.
- A formal desuspension is not a space. In the category of §10.2 with `G` trivial and `𝒱 = (ℝ)`,
  `(S⁰, 1)` corresponds to `Σ^{−1} Σ^∞ S⁰`, whose reduced integral homology is `ℤ` in degree `−1`,
  while the suspension spectrum of a pointed CW complex has none in negative degrees; so `(S⁰, 1)`
  is isomorphic to no object `(Z, 0)`, whereas its suspension `(S¹, 1) ≅ (S⁰, 0)` is one.
- The splitting of `G_s` is part of the data. For `p = 3`, on a line of spinors on which a
  generator of `ℤ/3` acts trivially under one splitting, it acts by the primitive cube root of
  unity `χ(1)` under the splitting twisted by a nontrivial character `χ`, so the `ℤ/3`-fixed part of
  that line drops from complex dimension `1` to `0`.

*Needs:* §§8.1–8.4, 10.1–10.2; AlgebraicTopology §6.4; FourManifolds §4.1; SpinGeometry §§3.3, 6.1
and 6.3.

### Examples

- `S³` with the round metric: `SWF(S³) = S⁰`.
- The linear hyperbolic flow on a representation, whose Conley index is the sphere of its unstable
  part.
- Lens spaces, whose `n(Y, s, g)` are rational, which is why the second grading is rational.

### Dependencies

Layer 8; FourManifolds §4.1; SpinGeometry §§3.3, 6.1 and 6.3; GeneralizedCohomology §§2.4,
5.1; Mathlib's flows; Tau Ceti's exit times. §10.3 also needs AlgebraicTopology §6.4, for the
signature of the four-manifold in the correction term.

## Scope and ownership

This roadmap owns the definitions of Layers 1–10 at the generality stated there, with their
elementary theory: model domains, capacities and ellipsoid embedding functions (Layers 1–3),
relative Euler and first Chern numbers (Layer 4), the Chekanov–Eliashberg algebra of Legendrian
links in the standard contact three-space and its augmentations (Layer 5), exact Lagrangian
fillings, disk surgery and merodromies (Layer 6), Liouville manifolds and pseudoholomorphic polygons
in the general form (Layer 7), the three-dimensional Seiberg–Witten configuration spaces and the
Chern–Simons–Dirac functional (Layer 8), monopole Floer complexes and groups (Layer 9), and the
equivariant Conley index, the equivariant graded suspension categories and the Seiberg–Witten
Floer homotopy types (Layer 10).

Tau Ceti already has symplectic maps and symplectomorphisms, the Liouville measure of a symplectic
manifold with its behaviour under embeddings and rescaling and its agreement with Lebesgue measure
on `ℂⁿ`, Hamiltonian vector fields with `ι_{X_H} ω = dH`, Hofer–Zehnder normalized functions
with the capacity whose admissible functions exclude only fast orbits contractible in a given set,
Liouville domains and their completions (among them the completion of a symplectic vector space by
each of its closed balls), DG algebras and their augmentations, exit times of flows, the contact
form `dz − p dq` with the recovery of a Legendrian curve from its front, the Euler number of a
closed surface as the sum of the local indices of a transverse section, `Spinᶜ` structures in the
principal-bundle form with their determinant lines and the connections induced on them, Dirac
operators of Clifford-compatible connections, and the global Coulomb gauge for smooth one-forms on
a closed connected Riemannian manifold. This roadmap cites them where it uses them (Conventions 2,
4, 5 and 7; §§1.2, 1.5, 2.2, 3.1–3.2, 4.1, 5.1, 5.4–5.5, 7.1, 8.2–8.3, 10.1), states the wider
notions it needs beside them (§§1.5, 4.1, 7.1), and compares each with the library notion.

Stated by other roadmaps and cited above:
- HeegaardFloer owns Gromov's nonsqueezing (§4.6f), almost complex structures (§4.1), determinant
  lines of Fredholm sections (§2.2), trajectory path charts (§2.4) and the strip complex of a pair
  of exact Lagrangians (§5.2).
- DGFloer owns Hamiltonian flows, periodic orbits and the action functional (§§6.0–6.1), the
  completion of a Liouville domain (§6.2), hypersurfaces (§6.4), and almost existence with the
  capacity relative to a Liouville domain (§6.5). §1.5 here states the ordinary Hofer–Zehnder
  capacity beside it. DGFloer also owns the action-filtered Floer complexes with the action
  estimate for continuation maps (§7.4) and symplectic homology with its zero-energy part (§7.5);
  §2.2 here reads the filtered groups and structure maps off them.
- ContactGeometry owns Reeb fields (§2.1), the symplectization (§4.1), Liouville collars (§4.3) and
  Legendrian submanifolds (§5.3); CotangentLagrangian owns fibre translations (§1.4), exact
  Lagrangians (§2.2), the relative Poincaré lemma and Moser theorem (§§4.1–4.2), neighbourhood
  germs with prescribed derivative (§4.5) and Weinstein neighbourhoods (§4.7); HamiltonianReduction owns Hamiltonian paths on compact manifolds (§R1a.1)
  and, with common compact support, on noncompact ones, with their compactly supported flux
  (§R1a.4).
- EmbeddedContactHomologyDictionary owns orbit sets (§1.3), weighted links and relative classes in
  three-manifolds (§1.4), and the relative first Chern number of positively transverse weighted
  links for the plane field of a stable Hamiltonian structure (§3.1). §§4.2–4.3 here state weighted
  links, relative classes and relative first Chern numbers in a manifold of any dimension and for
  any complex bundle, and agree with those sections in dimension three.
- WrappedFukayaCategoriesDictionary owns Liouville manifolds of finite type (§1.1), Liouville sectors
  (§3.1), stops (§4.1), and the notions of a Lagrangian brane and of the Lagrangian Floer cochain
  complex: cylindrical exact branes with their grading and orientation data (§6.1 with
  §§5.1–5.3, which allow non-orientable branes and background classes) and the Floer complexes of
  stopped sectors (§§6.2–6.5), with sheaves of prescribed microsupport and their microstalks
  (§§9.3, 9.5). This roadmap cites them and does not restate them. FukayaTheory owns
  the domains and Floer data of compact Fukaya categories (§§2.1–2.2), HamiltonianFloerOperations
  perturbation data (§2.2) and PseudoholomorphicCurveAnalysis totally real boundary conditions
  (§2.2). §7.1 states Liouville manifolds without the finite-type condition, and §7.2 polygons with
  noncompact boundary conditions, each saying so.
- ConvexAnalysisAndDuality owns normal cones (§3.7); GeneralizedCohomology the stable category
  (§2.4), finite spectra (§5.1) and the Borel construction for a torus (§5.7);
  CharacteristicClasses Euler classes and their local indices (§§2.2–2.3) and the first Chern class
  (§3.0); AlgebraicTopology relative chains (§2.1), local systems (§2.6), Poincaré–Lefschetz
  duality (§6.4) and linking forms (§6.5).
- DGAInfinity owns DG algebras (§1.1); SymplecticFieldTheory the free supercommutative algebra, its
  odd derivations and the augmentations of its chain algebras (§§0.3, 0.5, 6.1); ClusterAlgebras
  exchange matrices and seeds (§§1.1–1.2); SmoothBundlesConnections induced connections (§B3.3),
  the gauge group (§B4.2), holonomy (§B5.2) and the measures of smooth densities, the Liouville
  measure of a symplectic form among them (§B2.4), on DifferentialGeometry's densities (§5.5a).
- SpinGeometry owns Clifford bundles, Hermitian Clifford modules and compatible connections
  (§§3.1–3.3), spinor bundles of spin structures (§5.1), Dirac operators (§6.1) and the
  Lichnerowicz formula (§6.3); FourManifolds Spinᶜ structures on four-manifolds (§4.1);
  SeibergWittenTheory the four-dimensional spinor bundles, Spinᶜ connections and curvature
  normalization (§§1.2–1.4), the four-dimensional Dirac operator (§3.1), Sobolev completions
  (§4.1), global Coulomb gauge (§4.3) and the parametrized real blowup (§10.1).

Sections stated here that belong with another roadmap's notions, and say where. The relative Euler
number of §4.1 extends the Euler classes of CharacteristicClasses §§2.2–2.3 to surfaces with
boundary; SurfacesInFourManifolds §2.4 treats the narrower relative Euler numbers of normal bundles
of surfaces, and §4.1 here is the general form. The weighted links and relative classes of §4.2, in
a manifold of any dimension, belong in EmbeddedContactHomologyDictionary Layer 1, beside its §1.4,
which states them in three-manifolds. Rational homology three-spheres
(§8.1) belong with AlgebraicTopology's duality and linking forms. The equivariant Conley index
(§10.1) belongs with the dynamics of flows, and the equivariant graded suspension categories
(§10.2) with GeneralizedCohomology's stable category.

Cited remarks, never targets: nonsqueezing and the capacity axioms of the Hofer–Zehnder and
Ekeland–Hofer capacities (HZ94 Chapter 3; EH90); the agreement of capacities on convex bodies
with smooth boundary and the extension of `c_EHZ` to all convex bodies, from which §2.2 derives the
agreement on every convex body (AAO08 Theorem 1.3; AAO14 Lemma 2.4 and Proposition 2.7; HK19 §2.3;
AK22, Corollary of the Introduction; GR24 Theorem 1.2); the failure of Viterbo's inequality (HKO26
Theorem 1.3); full fillings and infinite staircases of specific targets (CGHMP; MSi25 Theorem A;
CGHM18 §1.1); the invariance of the Chekanov–Eliashberg algebra under Legendrian isotopy (EN18
§3.2, Theorem 3.10); the effect of disk surgery on fillings (CG24 §4.4); the cluster `A`-structure
whose initial seed is formed by the merodromies of the canonical filling of a complete grid plabic
graph (CW Theorem 1.1); the transversality,
compactness and `∂² = 0` of monopole Floer theory and its invariance (KMOS07 §§4.5–4.7; LM18
Theorem 4.7.1; KM07 Definition 22.1.3 for the signs); the existence of equivariant index pairs and
the invariance of the Seiberg–Witten Floer homotopy type (Man03 Theorems 1 and 4; LM18 Theorem 3.5.1);
the Fredholm property of the four-dimensional Dirac operator on the spectral domain and the formula
for `n(Y, s, g)` through eta invariants (Man03 §§6 and 9); the splitting of the extension `G_s` and
the finite equivariant CW representatives of type `ℤ_p`-SWF and of type SWF (KPT26 §§4.1 and 5.2;
Man16 Lemma 3.6);
and the equivalence of the two Seiberg–Witten Floer homologies (LM18 Theorem 1.2.1).

Neighbouring notions with other owners: CotangentLagrangian's symplectic embeddings (§2.3) are
smooth embeddings with symplectic tangent images, embeddings of symplectic submanifolds, which in
equal dimension ask nothing of the forms, and §1.2 compares them with its form-preserving
embeddings; SymplecticFieldTheory's orbit algebra is generated by the
Reeb orbits of a contact manifold, while the Chekanov–Eliashberg algebra of §5.4 is generated by the
Reeb chords of a Legendrian link, and §5.4 compares the two; CombinatorialHeegaardFloer's Legendrian
grid invariants (§3.11) have bidegrees given by the Thurston–Bennequin and rotation numbers of a grid
diagram, which §5.2 defines for Legendrian links; FukayaTheory's branes are compact, and
§7.2 states polygons with noncompact boundary conditions beside its compact case;
SeibergWittenTheory is the four-dimensional theory, and Layers 8–10 state the three-dimensional
notions, citing its four-dimensional ones.

## Exact supplier contracts

### From Mathlib

- `EuclideanSpace` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`): `ℂⁿ` with its Euclidean
  structure, in which the model domains live (§§1.1, 2.1).
- `MeasureTheory.volume` (`Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean`): Lebesgue measure,
  for volumes of domains in `ℂⁿ`, where it is the Liouville measure of `ω₀` (Convention 4, §§1.1,
  3.1).
- `MeasureTheory.integral` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`): the action
  integral of a loop (§2.1).
- `Manifold.IsSmoothEmbedding` (`Mathlib/Geometry/Manifold/SmoothEmbedding.lean`): smooth embeddings,
  of which symplectic embeddings are the form-preserving ones (§1.2).
- `AddCircle` (`Mathlib/Topology/Instances/AddCircle/Defs.lean`) and `AddCircle.fourierCoeff`
  (`Mathlib/Analysis/Fourier/AddCircle.lean`): loops parametrized by the circle and their Fourier
  coefficients, which define `H^{1/2}` (§2.4).
- `FreeAlgebra` (`Mathlib/Algebra/FreeAlgebra.lean`) and `LaurentPolynomial`
  (`Mathlib/Algebra/Polynomial/Laurent.lean`): the underlying algebra of the Chekanov–Eliashberg
  algebra and its coefficient ring (§5.4).
- `MvPolynomial` (`Mathlib/Algebra/MvPolynomial/Basic.lean`): the polynomial ring cutting out the
  augmentation variety (§5.5).
- `Flow` (`Mathlib/Dynamics/Flow.lean`): continuous flows, on which the Conley index is built
  (§10.1).
- `AbsolutelyContinuousOnInterval` (`Mathlib/MeasureTheory/Function/AbsolutelyContinuous.lean`):
  absolute continuity of a function on a closed interval, asked of a generalized closed
  characteristic over one period (§2.1).
- `intervalIntegral` (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`) and `HasDerivAt`
  (`Mathlib/Analysis/Calculus/Deriv/Basic.lean`): the action integral over one period and the
  derivative of a loop at almost every time (§2.1).

### From Tau Ceti

- `TauCeti.SmoothTwoForm.IsSymplecticMap` and `TauCeti.SmoothTwoForm.IsSymplectomorphism`
  (`TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean`): maps pulling one smooth two-form
  back to another, and diffeomorphisms doing so (§1.2).
- `TauCeti.SmoothTwoForm.liouvilleMeasure`, `TauCeti.SmoothTwoForm.liouvilleMeasure_smul`,
  `TauCeti.SmoothTwoForm.map_liouvilleMeasure_mpullback_subtypeVal`,
  `MeasurableEmbedding.map_liouvilleMeasure` and
  `TauCeti.SymplecticForm.liouvilleMeasure_constSmooth_stdSymplecticForm`
  (`TauCeti/Geometry/Symplectic/Manifold/LiouvilleMeasure.lean`): the Liouville measure `|σⁿ/n!|`
  of a two-form on a Lindelöf manifold, with no compactness assumed; `|r|ⁿ` times it for `r • σ`;
  the restricted measure for the restricted form on an open subset; a differentiable measurable
  embedding between manifolds of the same dimension pulling `τ` back to `σ` carries the measure of
  `σ` onto the restriction of that of `τ` to its range; and Lebesgue measure for the standard form
  on `ℂ^ι`, written in real coordinates (Convention 4, §§2.2, 3.1–3.2).
- `TauCeti.IsHZNormalized`, `TauCeti.SmoothTwoForm.IsContractibleHZAdmissible` and
  `TauCeti.SmoothTwoForm.contractibleHZCapacity`
  (`TauCeti/Geometry/Symplectic/Capacity/HoferZehnder.lean`): normalized functions, admissibility
  up to orbits contractible in a given set, and the resulting capacity (§1.5).
- `TauCeti.contractibleHZCapacity_annulus_eq_top`
  (`TauCeti/Geometry/Symplectic/Capacity/Annulus.lean`): the contractible capacity of a planar
  annulus is infinite (§1.5).
- `TauCeti.SmoothTwoForm.hamiltonianVectorField`
  (`TauCeti/Geometry/Symplectic/Hamiltonian/Manifold.lean`): the field `X_f` with `ι_{X_f} σ = df`
  where the flat map is invertible (Conventions, §1.5).
- `TauCeti.IsLiouvilleDomain` (`TauCeti/Geometry/Symplectic/Liouville/Domain.lean`) and
  `TauCeti.IsLiouvilleCompletion` (`TauCeti/Geometry/Symplectic/Liouville/Completion.lean`):
  compact Liouville domains and their completions, the finite-type case of §7.1; the closure of a
  smooth star-shaped domain is one (§2.2).
- `TauCeti.IsDGAlgebra` (`TauCeti/Algebra/Homology/DG/Algebra/Defs.lean`): a `ℤ`-graded algebra
  with a degree-raising differential satisfying the graded Leibniz rule (§5.4).
- `TauCeti.DGAlgAugmentation` (`TauCeti/Algebra/Homology/DG/Algebra/Augmentation.lean`): augmentations
  of a DG algebra (§5.5).
- `Flow.exitTime` (`TauCeti/Dynamics/Flow/ExitTime.lean`): the first time, in `ℝ≥0∞`, at which a
  forward orbit leaves a set (§10.1).
- `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`
  (`TauCeti/Geometry/Symplectic/Liouville/Ball.lean`): a finite-dimensional symplectic vector space
  with its radial primitive is the completion of each of its closed balls (§7.1).
- `TauCeti.innerProductContactForm` (`TauCeti/Geometry/Contact/Standard.lean`): the contact form
  `dz − p dq` on `V × V × ℝ`, which for `V = ℝ` is `α₀` (Convention 5, §5.1); and
  `TauCeti.eq_of_isHorizontalMap_innerProductContactForm_of_codiscrete` and
  `TauCeti.isHorizontalMap_innerProductContactForm_graph_iff`
  (`TauCeti/Geometry/Contact/Standard/Front.lean`): a horizontal curve is determined by a front that
  is regular off a closed discrete set of times, and the curve over a graph is horizontal exactly
  when its momentum is the slope (§5.1).
- `TauCeti.VectorBundleOrientation.evalFundamentalClass_eulerClass_eq_sum_sign`
  (`TauCeti/Geometry/Manifold/VectorBundle/Section/EulerNumber.lean`): on a compact boundaryless
  manifold, the Euler class evaluated on the fundamental class is the signed count of the zeros of
  a section transverse to the zero section (§4.1, the closed case).
- `TauCeti.SpinCStructure` (`TauCeti/Topology/VectorBundle/SpinStructure/Basic.lean`) and
  `TauCeti.SpinCStructure.determinantLine` (`TauCeti/Topology/VectorBundle/SpinStructure/Spinor.lean`):
  `Spinᶜ` structures as principal bundles and their determinant lines, compared with the
  Clifford-module form (§8.2).
- `TauCeti.AssociatedBundle.covariantDerivative`
  (`TauCeti/Geometry/Manifold/VectorBundle/Associated/CovariantDerivative.lean`),
  `CliffordAlgebra.spinCGroup.detLineBundle`
  (`TauCeti/Geometry/Manifold/VectorBundle/SpinC/Basic.lean`) and
  `CliffordAlgebra.spinCGroup.covariantDerivative_add_mpullback_proj_realDetLiftForm_apply`
  (`TauCeti/Geometry/Manifold/VectorBundle/SpinC/Connection.lean`): the connection a connection form
  on a principal `Spinᶜ(n)`-bundle induces on its determinant line, in every rank, and its change
  by `i a` under translation by the central lift of a real one-form `a`, compared with the change of
  `B^t` in §8.2.
- `CovariantDerivative.diracOperator`
  (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Dirac/Basic.lean`) and
  `CovariantDerivative.IsCliffordCompatible`
  (`TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/CliffordCompatible.lean`): the Dirac
  operator of a connection and a Clifford multiplication, and Clifford compatibility (§8.2).
- `TauCeti.SmoothForm.existsUnique_codifferential_sub_mextDerivₗ_eq_zero`
  (`TauCeti/Geometry/Manifold/Riemannian/CoulombGauge.lean`): on a closed connected oriented
  Riemannian manifold every smooth one-form is `dg` plus a coclosed form, for a unique `g` of
  integral zero; the global Coulomb projection of smooth configurations (§8.3).

### From TauCetiRoadmap.HeegaardFloer

§2.2 (determinant lines), §2.4 (trajectory path charts and relative gradings), §4.1 (almost complex
structures), §4.6f (nonsqueezing) and §5.2 (the strip complex). Used in §§1.1–1.4, 7.2, 9.2–9.3.

### From TauCetiRoadmap.DGFloer

§6.0 (Hamiltonian vector fields), §6.1 (periodic orbits and the action functional), §6.2
(Liouville completions), §6.4 (hypersurfaces) and §6.5 (almost existence and relative capacities).
Used in §§1.5, 2.1, 2.4, 7.1.

§7.4 (the subcomplexes `FC^{<a}(H)` spanned by orbits of action below `a`, and the action estimate
for continuation maps, which preserve them along homotopies with `∂_s H_s ≥ 0`) and §7.5
(symplectic homology of a Liouville domain as a direct limit over slopes, with local coefficients,
here the constant system `𝔽₂`, and its zero-energy part `SH^{=0}_*(W) ≅ H_{*+n}(W, ∂W)`). Used in
§2.2 for the filtered groups `SH^{<a}_*(W)` of smooth star-shaped domains, their structure maps for
`a ≤ b`, and the identification of the low-action group.

### From TauCetiRoadmap.SymplecticGeometry.HamiltonianReduction

§R1a.1 (Hamiltonian paths and isotopies on a compact manifold) and §R1a.4 (Hamiltonian paths and
isotopies with common compact support on a noncompact manifold, and their compactly supported flux).
Used in §§1.5 (§R1a.4) and 6.2 (both: compactly supported Hamiltonian isotopy of an arbitrary `W`).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

§3.7 (tangent and normal cones). Used in §2.1.

### From TauCetiRoadmap.GeneralizedCohomology

§2.4 (the stable category), §5.1 (finite spectra) and §5.7 (the Borel construction `ET ×_T X` for
a torus `T`, here `S¹`). Used in §§2.3, 10.2.

### From TauCetiRoadmap.CharacteristicClasses

§2.2 (Euler classes and the primary obstruction), §2.3 (local indices and Euler numbers) and §3.0
(the first Chern class as an Euler class). Used in §§2.3, 4.1, 4.3, 8.2.

### From TauCetiRoadmap.AlgebraicTopology

§2.1 (relative chains), §2.6 (local systems), §6.4 (Poincaré–Lefschetz duality) and §6.5 (linking
forms). Used in §§2.3, 4.1–4.2, 6.2–6.3, 8.1, 10.3.

### From TauCetiRoadmap.SymplecticGeometry.ContactGeometry

§2.1 (the Reeb field), §4.1 (the symplectization), §4.3 (Liouville collars) and §5.3 (Legendrian
submanifolds). Used in §§4.2, 5.1, 6.1, 7.1.

### From TauCetiRoadmap.EmbeddedContactHomologyDictionary

§1.3 (orbit sets), §1.4 (weighted links and relative classes in three-manifolds, with the criterion
for nonemptiness, the affine structure and concatenation) and §3.1 (the relative first Chern number
of positively transverse weighted links). Used in §§4.2–4.3, which state the same notions in every
dimension and for every complex bundle and agree with these sections in dimension three.

### From TauCetiRoadmap.SymplecticGeometry.CotangentLagrangian

§1.4 (fibre translation by a closed one-form is symplectic), §2.2 (exact Lagrangians), §4.1 (the
relative Poincaré lemma by fibre scaling), §4.2 (the relative Moser theorem) and §4.5 (neighbourhood
germs along a compact submanifold with prescribed ambient derivative). Used in §§6.1–6.2: §2.2 for
the exactness of fillings, the others in the route of §6.2 to the normal form near a compressing
disk. §6.2 also compares that normal form with §4.7 (Weinstein neighbourhoods of a compact
Lagrangian without boundary). §1.2 compares its form-preserving symplectic embeddings with §2.3
(tangent-image predicates, and symplectic embeddings as smooth embeddings with symplectic tangent
images); nothing of §2.3 is used.

### From TauCetiRoadmap.DGAInfinity

§1.1 (DG algebras, with the cohomological convention compared in Conventions). Used in §5.4.

### From TauCetiRoadmap.SymplecticFieldTheory

§0.3 (the free supercommutative algebra) and §0.5 (odd derivations). Used in §5.4. §6.1
(augmentations of a chain algebra over `ℚ`, killing the differential, and their linearized
complexes). Used in §5.5, which compares the augmentations of the Chekanov–Eliashberg algebra over
`ℚ` with them.

### From TauCetiRoadmap.CombinatorialHeegaardFloer

§3.11 (Legendrian and transverse grid invariants, with bidegrees given by the Thurston–Bennequin
and rotation numbers of a grid diagram). Cited in §5.2 as a comparison; nothing of it is used.

### From TauCetiRoadmap.SmoothBundlesConnections

§B3.3 (induced connections on associated bundles, exterior powers among them), §B4.2 (the gauge
group) and §B5.2 (holonomy and flat connections). Used in §§6.3, 8.2–8.3. §B2.4
(the measure of a smooth positive density, among them the Liouville measure of a symplectic form,
locally finite and agreeing with the oriented top-form integral where that is defined). Used in
Convention 4 and §§3.1–3.2 for volumes of symplectic manifolds.

### From TauCetiRoadmap.DifferentialGeometry

§5.5a (densities and their integrals). Used in Convention 4 and §3.1: the volume is the total mass
of the measure of the density `|ωⁿ/n!|`. Convention 4 also compares it with §5.2 (the integral of
top forms, zero unless the form is compactly supported).

### From TauCetiRoadmap.ClusterAlgebras

§1.1 (exchange matrices) and §1.2 (seeds). Used in §6.3.

### From TauCetiRoadmap.WrappedFukayaCategoriesDictionary

§1.1 (Liouville manifolds of finite type), §3.1 (Liouville sectors), §4.1 (stops) and §6.2 (Floer
data for stopped sectors). Used in §§7.1–7.2. Scope and ownership, above, also cites §6.1 with
§§5.1–5.3 (branes) and §§6.2–6.5 (Floer complexes) for the brane and Floer complex notions it does
not restate. §6.3 compares the microlocal rank-one sheaves of its comparison with §9.3 (sheaf
categories with prescribed microsupport) and §9.5 (microstalks); nothing of them is used.

### From TauCetiRoadmap.FukayaTheory

§2.1 (universal domains and gluing data) and §2.2 (the nonlinear Cauchy–Riemann section). Used in
§7.2.

### From TauCetiRoadmap.HamiltonianFloerOperations

§2.2 (perturbation data and almost complex structures). Used in §7.2.

### From TauCetiRoadmap.PseudoholomorphicCurveAnalysis

§2.2 (totally real embeddings). Used in §7.2.

### From TauCetiRoadmap.SpinGeometry

§3.1 (Clifford algebra bundles), §3.2 (Hermitian Clifford modules), §3.3 (compatible connections),
§6.1 (Dirac operators) and §6.3 (Lichnerowicz formulas). Used in §§8.2, 8.4, 9.2, 10.3. §8.2 also
compares its Spinᶜ structures with §5.1 (the complex spinor bundle of a spin structure, of rank two
on a three-manifold); nothing of §5.1 is used.

### From TauCetiRoadmap.FourManifolds

§4.1 (Spinᶜ structures). Used in §§8.2, 10.3.

### From TauCetiRoadmap.SeibergWittenTheory

§1.2 (spinor bundles), §1.3 (Spinᶜ connections), §1.4 (curvature normalization), §3.1 (the
four-dimensional Dirac operator), §4.1 (Sobolev completions), §4.3 (global Coulomb gauge) and §10.1
(the parametrized real blowup). Used in §§8.2–8.5, 9.2.

## References

- [CHLS07] K. Cieliebak, H. Hofer, J. Latschev, F. Schlenk, *Quantitative symplectic geometry*,
  in Dynamics, Ergodic Theory and Geometry, MSRI Publ. 54 (2007); arXiv:math/0506191.
- [ABE25] A. Abbondandolo, G. Benedetti, O. Edtmair, *Symplectic capacities of domains close to
  the ball and Banach–Mazur geodesics in the space of contact forms*, Duke Math. J. 174 (2025);
  arXiv:2312.07363v1, whose unnumbered Introduction and printed pages the citations follow.
- [HZ94] H. Hofer, E. Zehnder, *Symplectic Invariants and Hamiltonian Dynamics*, Birkhäuser (1994);
  doi:10.1007/978-3-0348-8540-9.
- [EH90] I. Ekeland, H. Hofer, *Symplectic topology and Hamiltonian dynamics II*, Math. Z. 203
  (1990); doi:10.1007/BF02570756.
- [FR78] E. R. Fadell, P. H. Rabinowitz, *Generalized cohomological index theories for Lie group
  actions with an application to bifurcation questions for Hamiltonian systems*, Invent. Math. 45
  (1978); doi:10.1007/BF01390270.
- [GR24] J. Gutt, V. G. B. Ramos, *The equivalence of Ekeland–Hofer and equivariant symplectic
  homology capacities*, arXiv:2412.09555.
- [GH18] J. Gutt, M. Hutchings, *Symplectic capacities from positive `S¹`-equivariant symplectic
  homology*, Algebr. Geom. Topol. 18 (2018); arXiv:1707.06514.
- [AAO08] S. Artstein-Avidan, Y. Ostrover, *A Brunn–Minkowski inequality for symplectic capacities
  of convex domains*, Int. Math. Res. Not. (2008); arXiv:0712.2631.
- [AAO14] S. Artstein-Avidan, Y. Ostrover, *Bounds for Minkowski billiard trajectories in convex
  bodies*, Int. Math. Res. Not. (2014); arXiv:1111.2353.
- [AK22] A. Abbondandolo, J. Kang, *Symplectic homology of convex domains and Clarke's duality*,
  Duke Math. J. 171 (2022); arXiv:1907.07779.
- [HK19] P. Haim-Kislev, *On the symplectic size of convex polytopes*, Geom. Funct. Anal. 29
  (2019); arXiv:1712.03494.
- [HKO26] P. Haim-Kislev, Y. Ostrover, *A counterexample to Viterbo's conjecture*,
  Ann. of Math. 203 (2026), no. 2; doi:10.4007/annals.2026.203.2.5; arXiv:2405.16513.
- [MS12] D. McDuff, F. Schlenk, *The embedding capacity of 4-dimensional symplectic ellipsoids*,
  Ann. of Math. 175 (2012); arXiv:0912.0532.
- [CGHMP] D. Cristofaro-Gardiner, T. S. Holm, A. Mandini, A. R. Pires, *On infinite staircases in
  toric symplectic four-manifolds*, J. Differential Geom. 129 (2025); arXiv:2004.13062.
- [CGHM18] D. Cristofaro-Gardiner, R. Hind, D. McDuff, *The ghost stairs stabilize to sharp
  symplectic embedding obstructions*, J. Topol. 11 (2018); arXiv:1702.03607.
- [MSi25] D. McDuff, K. Siegel, *Singular algebraic curves and infinite symplectic staircases*,
  Invent. Math. 242 (2025); arXiv:2404.14702.
- [Hut14] M. Hutchings, *Lecture notes on embedded contact homology*, in Contact and Symplectic
  Topology, Bolyai Soc. Math. Stud. 26 (2014); arXiv:1303.5789.
- [EN18] J. B. Etnyre, L. L. Ng, *Legendrian contact homology in `ℝ³`*, Surveys in Differential
  Geometry 25 (2020); arXiv:1811.10966.
- [Che02] Yu. Chekanov, *Differential algebra of Legendrian links*, Invent. Math. 150 (2002);
  doi:10.1007/s002220200212.
- [ENS02] J. B. Etnyre, L. L. Ng, J. M. Sabloff, *Invariants of Legendrian knots and coherent
  orientations*, J. Symplectic Geom. 1 (2002); arXiv:math/0101145.
- [Ng03] L. L. Ng, *Computable Legendrian invariants*, Topology 42 (2003); arXiv:math/0011265.
- [EHK16] T. Ekholm, K. Honda, T. Kálmán, *Legendrian knots and exact Lagrangian cobordisms*,
  J. Eur. Math. Soc. 18 (2016); arXiv:1212.1519.
- [PT20] J. Pascaleff, D. Tonkonog, *The wall-crossing formula and Lagrangian mutations*, Adv. Math.
  361 (2020); arXiv:1711.03209.
- [CG24] R. Casals, H. Gao, *A Lagrangian filling for every cluster seed*, Invent. Math. 237
  (2024); arXiv:2308.00043.
- [GPS20] S. Ganatra, J. Pardon, V. Shende, *Covariantly functorial wrapped Floer theory on
  Liouville sectors*, Publ. Math. IHÉS 131 (2020); arXiv:1706.03152.
- [CW] R. Casals, D. Weng, *Microlocal theory of Legendrian links and cluster algebras*,
  arXiv:2204.13244.
- [STZ19] V. Shende, D. Treumann, H. Williams, E. Zaslow, *Cluster varieties from Legendrian
  knots*, Duke Math. J. 168 (2019); arXiv:1512.08942.
- [KMOS07] P. Kronheimer, T. Mrowka, P. Ozsváth, Z. Szabó, *Monopoles and lens space surgeries*,
  Ann. of Math. 165 (2007); arXiv:math/0310164.
- [KM07] P. Kronheimer, T. Mrowka, *Monopoles and Three-Manifolds*, Cambridge University Press
  (2007); doi:10.1017/CBO9780511543111.
- [LM18] T. Lidman, C. Manolescu, *The equivalence of two Seiberg–Witten Floer homologies*,
  Astérisque 399 (2018); arXiv:1603.00582.
- [Lin18] F. Lin, *A Morse–Bott approach to monopole Floer homology and the triangulation
  conjecture*, Mem. Amer. Math. Soc. 255 (2018); arXiv:1404.4561.
- [KLMM26] H. Konno, J. Lin, A. Mukherjee, J. Muñoz-Echániz, *On 4-dimensional Dehn twists and
  Milnor fibrations*, Duke Math. J. 175 (2026); arXiv:2409.11961.
- [Man03] C. Manolescu, *Seiberg–Witten–Floer stable homotopy type of three-manifolds with
  `b₁ = 0`*, Geom. Topol. 7 (2003); arXiv:math/0104024.
- [Man16] C. Manolescu, *`Pin(2)`-equivariant Seiberg–Witten Floer homology and the Triangulation
  Conjecture*, J. Amer. Math. Soc. 29 (2016); arXiv:1303.2354.
- [KPT26] S. Kang, J. Park, M. Taniguchi, *Exotic Dehn twists and homotopy coherent group
  actions*, Invent. Math. 243 (2026), no. 1; arXiv:2409.11806.
