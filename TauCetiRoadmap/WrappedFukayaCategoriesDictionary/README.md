# Roadmap: wrapped Fukaya categories and microlocal sheaves, a dictionary

**Summary.** Research on Liouville sectors, stops, partially wrapped Fukaya categories and
microlocal sheaves states its theorems in a shared vocabulary: stop removal, sectorial descent,
the Künneth formula, generation by cocores and linking disks, the equivalence
`Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, sheaf quantization and perverse microsheaves. This roadmap is a
dictionary of that vocabulary. It states each definition in its general form, pins every sign with
a computed witness, and proves the elementary facts that make the definitions coherent. It proves
no research theorem: the holomorphic-curve constructions are cited and enter as hypotheses on the
data.

On the Floer side the standing objects are Liouville manifolds of finite type (completions of
compact Liouville domains) and Liouville sectors, with stops closed subsets of the ideal contact
boundary. On the sheaf side they are a smooth manifold `M` without boundary, a commutative ring `k`
and the enhanced derived category of unbounded complexes of sheaves of `k`-modules on `M`. Among
the facts proved:
- if `X` is a Weinstein manifold of dimension `2n` (its Liouville field `Z` gradient-like, for a
  continuous Riemannian metric, for a proper Morse function bounded below with finitely many
  critical points), then its skeleton is the union of the stable manifolds of the zeros of `Z`;
  each is an injectively immersed Euclidean space of dimension the Morse index on which the
  symplectic form vanishes, so of dimension at most `n`; and when the unstable manifolds of the
  zeros of index `n` are properly embedded, the union of the stable manifolds of the zeros of
  smaller index is closed and the skeleton is mostly Lagrangian;
- for Lagrangian subspaces `λ₁, λ₂, λ₃` of a real symplectic vector space of dimension `2n`, the
  inertia index satisfies `τ(λ₁, λ₂, λ₃) ≡ n + dim(λ₁ ∩ λ₂) + dim(λ₂ ∩ λ₃) + dim(λ₃ ∩ λ₁)` mod `2`,
  and when `λ₁` and `λ₃` are transverse it is the signature of the Leray form of the triple;
- for a sheaf whose microsupport is a smooth Lagrangian near `p`, the shift by which a test function
  defines the microstalk at `p` is an integer; at a point of the zero section near which that
  Lagrangian is the zero section, the microstalk computed with a positive definite quadratic test
  function is the stalk.

The roadmap builds on Tau Ceti's Liouville domains, completions, Morse functions and
`A∞`-categories; on FukayaTheory, whose compact Fukaya category is the case of compact branes; on
DGAInfinity, whose `A∞`-quotients define the localization and whose `A∞`-functors with two entries
carry the Künneth functor; and on EnhancedDerivedSheaves, whose enhanced derived categories carry
the sheaves and whose sheaves of ∞-categories carry the Kashiwara–Schapira stack.

Layers 1–8 below are the Floer strand: Liouville geometry at infinity (1), Weinstein structures
(2), Liouville sectors (3), stops (4), gradings and the stable Lagrangian Grassmannian (5), the
partially wrapped Fukaya category `W(X, 𝔣)` as a localization at continuation elements (6), the
Künneth functor (7), and Lefschetz fibrations with Fukaya–Seidel categories (8). Layers 9–10 are
the sheaf strand: microsupport, the inertia index and microstalks (9), then the Kashiwara–Schapira
stack `μsh`, microsheaves on polarized contact manifolds and perverse microsheaves (10). The strands
meet in mostly Legendrian stops and in polarizations; for coefficients in the derived category of
`ℤ`, Maslov data are grading/orientation data, matched with those of the Floer strand after one
choice.

## Conventions

1. **Liouville forms.** A Liouville form `λ` has `ω = dλ`, and its Liouville field `Z` is defined
   by `ι_Z ω = λ`. These are the conventions of Tau Ceti's `TauCeti.IsLiouvilleDomain`, of DGFloer
   §6.2 and of GPS20 §2.2. *Witness:* on `ℂ` with `λ = ½(x dy − y dx)`, `ω = dx ∧ dy` and
   `Z = ½(x ∂_x + y ∂_y)`, since `ι_Z(dx ∧ dy) = ½(x dy − y dx)`. ContactGeometry uses
   `ω = −dλ`; its §6.4 is the adapter between the two.
2. **Hamiltonian vector fields.** `ι_{X_H} ω = dH`, as in Tau Ceti's
   `TauCeti.SmoothTwoForm.hamiltonianVectorField` and DGFloer §6.0. GPS20 (2.1), Gui23 §1.1 and
   FukayaTheory's Conventions use `ι_{X_H} ω = −dH`; their `X_H` is this roadmap's `X_{−H}`.
   *Witness:* on `(ℝ², dx ∧ dy)`, `H = y` has `X_H = ∂_x` here and `X_H = −∂_x` in GPS20.
   Statements below that depend on this sign say so. The sector condition of §3.1 and the
   inertia index of §9.4 use `ω` only and do not depend on it.
3. **Cotangent bundles.** On `T*Q`, with base coordinates `q` and fibre coordinates `p`, this
   roadmap uses the model of GPS20 Example 2.3 and Gui23 §1.1: `λ = p dq`, `ω = dλ = dp ∧ dq`,
   `Z = p ∂_p`. Tau Ceti's `TauCeti.CotangentBundle.symplecticForm` is the opposite form
   `dq ∧ dp = −d(p dq)`, which CotangentLagrangian §1.2 and DGFloer §6.3 use with primitive
   `−p dq`. Both satisfy `TauCeti.IsLiouvilleDomain` on the unit codisc bundle with the same field
   `p ∂_p`. Fibre negation `ν(q, p) = (q, −p)` pulls `p dq` back to `−p dq` and `dp ∧ dq` back to
   `dq ∧ dp`, so it is an exact symplectomorphism between the two models. *Witness:* on `T*ℝ`,
   `ω(∂_p, ∂_q) = 1` here, while Tau Ceti's form has value `1` on `(∂_q, ∂_p)`. The contact form on
   `S*Q` is the restriction of `λ`, so positivity of isotopies (§1.4) depends on the model. *Witness:*
   on the cosphere bundle of `ℝ`, the contact form is `dx` on the component `p = +1` and `−dx` on
   `p = −1`, so the positive Reeb flow moves `(x, +1)` to the right and `(x, −1)` to the left.
   With Tau Ceti's primitive it moves them the other way.
4. **Orientation of characteristic foliations.** On a hypersurface `H` the characteristic foliation
   `C = ker(ω|_H)` is oriented so that `ω(N, C) > 0` for a vector `N` pointing to the side named in
   the statement. For the boundary of a sector, `N` points inward.
5. **`A∞` conventions.** These are DGAInfinity's and FukayaTheory's: cohomological grading, inputs
   written `(a_k, …, a_1)` with `a_i : L_(i−1) → L_i`, operations of degree `2 − k`, and
   `m₂(g, f) = g ∘ f` in the DG case. GPS20 Definition 3.35 and GPS24a §2.2 write the inputs in
   diagrammatic order, `O(L₀, L₁) ⊗ ⋯ ⊗ O(L_(k−1), L_k) → O(L₀, L_k)`, where `L₀` is the most
   wrapped. Translating reverses the order of the inputs. Morphisms in the wrapped category from
   `L` to `K` are computed by wrapping `L` positively: `HW(L, K) = colim HF(L^w, K)`.
6. **Sheaves.** `k` is a commutative ring. For a manifold `M`, `Sh(M)` is the enhanced derived
   category of unbounded complexes of sheaves of `k`-modules on `M`. Concretely, it is
   EnhancedDerivedSheaves E1.3's enhanced derived category of the ringed site of open sets of `M`
   with the constant ring sheaf `k_M`. Sheaves of `k`-modules and modules over `k_M` are identified
   by TopologicalSheafCohomology §0.1. This is GPS24b §4.1's category of sheaves of dg modules,
   whose homotopy category is the unbounded derived category. Gui23 §1.1 asks `k` to have finite
   global dimension. Gui23 §1 notes that KS90 writes the theory of microsupport for bounded
   complexes, and states it itself for unbounded ones. The definitions here need neither restriction.
   Cohomological degrees are used throughout, with `F[1]^q = F^(q+1)`.
7. **The cotangent sign in the sheaf strand.** The inertia index (§9.4) changes sign with `ω`. It
   is computed with the form `dξ ∧ dx` of item 3, with `ξ = p` and `x = q`, as in Gui23 §1.1.

## Layer 1: Liouville geometry at infinity

This layer fixes what "at infinity" means for a finite-type exact symplectic manifold: the
skeleton, the ideal contact boundary, cylindrical objects, functions linear at infinity, positive
isotopies, and the singular subsets that serve as stops.

### 1.1 Liouville manifolds and their skeleta

A **Liouville manifold** is a boundaryless exact symplectic manifold `(X, λ)` that is the
completion of a compact Liouville domain `X₀ ⊆ X`. That is, the Liouville field `Z` is complete and
every point of `X` enters `X₀` under its flow `φ_t`. This is Tau Ceti's
`TauCeti.IsLiouvilleCompletion ω λ X₀` for some `X₀`. By
`TauCeti.IsLiouvilleCompletion.existsUnique_flowOf_eq`, `X` is then the union of `X₀` and the
forward flow-out of `∂X₀`. It is the finite-type notion of GPS20 §2.2 and HS26 §2.3, and DGFloer
§6.2 owns the completion of an abstract Liouville domain. The **skeleton** (or core) is
`𝔠_X = ⋂_{t>0} φ_(−t)(X₀)`, the set of points whose forward trajectory stays in a compact set
(HS26 §2.3; Eli18 §1). Prove:
- `𝔠_X` is compact, `Z`-invariant, and does not depend on `X₀`. Two domains with completion `X`
  each lie in a forward flow image of the other.
- A point lies outside `𝔠_X` exactly when its forward trajectory leaves every compact set. Define
  `liouvilleSkeleton Z` as the set of points whose forward trajectory under the flow of `Z`
  (`TauCeti.flowOf`) stays in some compact set; for a Liouville manifold it is `𝔠_X`, by this
  bullet. It needs no domain `X₀`.
- For Liouville manifolds `X` and `Y`, `(X × Y, λ_X + λ_Y)` is a Liouville manifold. Its Liouville
  field is `Z_X + Z_Y`, and its skeleton is `𝔠_X × 𝔠_Y`.

**Checks.**
- `ℂⁿ` with `λ = ½ Σ (x_j dy_j − y_j dx_j)` has `φ_t(z) = e^(t/2) z`, `X₀` the closed unit ball and
  skeleton `{0}` (GPS20 Example 2.2). This uses Tau Ceti's
  `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`.
- For `Q` closed, `T*Q` with `p dq` has `φ_t(q, p) = (q, e^t p)`, `X₀` a codisc bundle and skeleton
  the zero section (GPS20 Example 2.3).
- `T*ℝ` is not a Liouville manifold. Its zero section is fixed by the flow and not compact, so no
  compact `X₀` is entered by every point.
- The symplectization `(ℝ × Y, e^s α)` of a nonempty closed contact manifold has `Z = ∂_s` and
  empty skeleton, but it is not a Liouville manifold. No nonempty compact `X₀ ⊂ ℝ × Y` is a
  Liouville domain for it: at a point of `X₀` where `s` is smallest, a boundary point, `Z = ∂_s`
  does not point outward, since for small `t > 0` the backward flow `φ_(−t)` would carry that point
  into `X₀` with smaller `s`; and no point enters `X₀ = ∅`. It is the outward condition that fails,
  not the entering one: every point enters `[0, 1] × Y`, `(−5, y)` at time `5.5`.

*Needs:* Tau Ceti `TauCeti.IsLiouvilleDomain`, `TauCeti.IsLiouvilleCompletion`,
`TauCeti.IsLiouvilleCompletion.existsUnique_flowOf_eq`, `TauCeti.IsLiouvilleVectorField`,
`TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall`, `TauCeti.flowOf`; DGFloer §6.2.

### 1.2 The ideal contact boundary and cylindrical objects

The Liouville flow acts freely and properly on `X ∖ 𝔠_X`. The **ideal contact boundary** is the
orbit space `∂∞X = (X ∖ 𝔠_X)/ℝ`, with the contact structure induced by `ker λ` (HS26 §2.3).

Tau Ceti already describes the end over the boundary `∂X₀` of a fixed domain, `ι : ∂X₀ → X`:
- the flow map `(t, y) ↦ φ_t(y)` is a bijection from `(0, ∞) × ∂X₀` onto `X ∖ X₀`
  (`TauCeti.IsLiouvilleCompletion.bijOn_flowOf_Ioi_prod_frontier`), and on `ℝ × X` it pulls `λ`
  back to `eᵗ λ` (`TauCeti.mpullback_globalFlow_uncurry_eq_symplectization`);
- for a smooth `f > 0` on `∂X₀`, the Liouville graph `j_f(y) = φ_(log f(y))(y)`
  (`TauCeti.liouvilleGraph`) is a closed embedding
  (`TauCeti.IsLiouvilleDomain.isClosedEmbedding_liouvilleGraph`) that pulls `λ` back to the
  contact form `f · ι*λ` (`TauCeti.mpullback_liouvilleGraph_apply`,
  `TauCeti.IsLiouvilleCompletion.isContactForm_mpullback_liouvilleGraph`);
- for `f > 1` the region bounded by that graph is a Liouville domain
  (`TauCeti.IsLiouvilleCompletion.isLiouvilleDomain_setOf_liouvilleDomainFunction_le`), and so is
  every flow image `φ_t(X₀)` (`TauCeti.IsLiouvilleDomain.preimage_flowOf`).

What is missing is the passage from `∂X₀` to the orbit space. Prove:
- Every compact hypersurface `Σ ⊂ X ∖ 𝔠_X` transverse to `Z` and meeting each orbit once is a
  section of the quotient map, and `∂X₀` is one. The contact form `λ|_Σ` gives `∂∞X` a contact
  structure that does not depend on `Σ`.
- Positive functions `f` on `∂∞X` correspond to such sections, and so to contact forms
  `f · λ|_Σ`, and to Liouville domains whose completion is `X`. With `Σ = ∂X₀`, Tau Ceti's
  Liouville graphs give the direction from functions to sections, forms and domains; what remains
  is that every such section is a Liouville graph over `∂X₀`, and that every Liouville domain
  whose completion is `X` is bounded by one.
- The flow map is a diffeomorphism from `ℝ × ∂X₀` onto `X ∖ 𝔠_X`, so `X ∖ 𝔠_X` is exactly
  symplectomorphic to the symplectization of `∂∞X`. At the pin, Tau Ceti gives neither the
  bijection at negative times nor the smoothness of the inverse. ContactGeometry §4.1 owns the
  symplectization, and §4.3 the Liouville collars of contact-type hypersurfaces.

A subset or function is **cylindrical** when it is invariant under `φ_t` for `t ≥ 0` outside a
compact set. A cylindrical closed subset `A` has boundary at infinity `∂∞A`, the image of its
cylindrical part in `∂∞X`.

**Checks.**
- `∂∞ℂⁿ` is `S^(2n−1)` with the standard contact form `½ Σ (x dy − y dx)` on the unit sphere.
- `∂∞T*Q = S*Q` for `Q` closed. A cotangent fibre `T*_q Q` is cylindrical, `λ` vanishes on it, and
  its boundary at infinity is the cosphere `S*_q Q`.
- In `ℂ` the line `{y = 1}` is not cylindrical. At `(x, 1)`, `Z = ½(x ∂_x + ∂_y)` has a nonzero
  `∂_y` component. `λ` restricts to `−½ dx` on it, which is exact but whose primitive `−x/2` is
  not locally constant at infinity.

*Needs:* §1.1; ContactGeometry §§4.1, 4.3; Tau Ceti `TauCeti.IsContactType` and the Liouville-end
results above (Exact supplier contracts, below).

### 1.3 Functions linear at infinity

Let `X` be a Liouville manifold, or a Liouville sector (§3.1), or a cylindrical closed subset of
one, and `α > 0`. A function `I` is **`α`-linear at infinity** when `Z I = α I` outside a compact
set (GPS20 Definition 2.4). Equivalently, `I ∘ φ_t = e^(αt) I` there. "Linear" means `α = 1`. In
coordinates `(r, y) ∈ ℝ_(>0) × ∂∞X` on the end, with `Z = r ∂_r`, a `1`-linear function is
`r h(y)` for a function `h` on `∂∞X`, so its slope may vary along `∂∞X`. Tau Ceti's
`TauCeti.IsLinearAtInfinity` asks for `F = a r + b` outside a compact set, with `r` from
`TauCeti.liouvilleRadialCoordinate`. It is the special case `h` constant, up to the constant `b`.
This section states the general notion and the comparison. Prove:
- If `Z I = α I`, then `[Z, X_I] = (α − 1) X_I`. Proof: `L_Z dI = α dI` and `L_Z ω = ω`. The
  identity does not depend on the sign convention for `X_I`.
- `1`-linear functions on the end correspond bijectively to contact vector fields on `∂∞X`, through
  `X_I` (GPS20 §2.3).

**Checks.**
- On `ℂⁿ` with radial `Z`, `I = |z|²` has `Z I = I`, constant slope.
- On `ℂ`, `I = y` has `Z I = ½ I`, so it is `½`-linear. Here `X_y = ∂_x` and
  `[Z, ∂_x] = −½ ∂_x = (½ − 1) ∂_x`.
- A nonzero constant `c` is linear at infinity with slope `0` in Tau Ceti's affine sense. It is not
  `α`-linear for any `α > 0`, since `Z c = 0 ≠ α c`.
- `Z I = α I` outside a compact set implies `I ∘ φ_t = e^(αt) I` there, by solving the linear
  equation along each trajectory.

*Needs:* §§1.1–1.2, and §3.1 only for the sectors named in the first sentence; DGFloer §6.0;
ContactGeometry §2.2; Tau Ceti `TauCeti.IsLinearAtInfinity`,
`TauCeti.liouvilleRadialCoordinate`, `TauCeti.SmoothTwoForm.hamiltonianVectorField`.

### 1.4 Positive isotopies at infinity

A Legendrian isotopy `Λ_t` in a co-oriented contact manifold is **positive** (non-negative,
negative, non-positive) when `α(∂_t Λ_t) > 0` (`≥ 0`, `< 0`, `≤ 0`) for one, equivalently every,
positive contact form `α`. An isotopy `L_t` of cylindrical Lagrangians is positive at infinity
when `∂∞L_t` is (GPS20 Definition 3.22; GPS24a §2.1). For a closed subset `𝔣 ⊆ ∂∞X`, the isotopy
**avoids** `𝔣` when `∂∞L_t ∩ 𝔣 = ∅` for every `t`.

**Checks.**
- Two positive contact forms differ by a positive function, so the sign does not depend on `α`.
- The forward Reeb flow of `α` is a positive isotopy of every Legendrian.
- On `∂∞ℂ = S¹` the contact form of radial `λ` is `½ dθ`. Rotating the line `iℝ` anticlockwise
  moves both points of `∂∞(iℝ)` anticlockwise, a positive isotopy; rotating it clockwise gives a
  negative one.
- On the cosphere bundle of `ℝ`, a positive isotopy of a cotangent fibre moves its end at `p > 0`
  to the right and its end at `p < 0` to the left (Conventions, item 3).

*Needs:* §1.2; ContactGeometry Layer 2, §5.3; Tau Ceti `TauCeti.IsLegendrianEmbedding`.

### 1.5 Mostly Legendrian and mostly Lagrangian subsets

Let `Y` be a contact manifold of dimension `2n − 1`. A closed subset `𝔣 ⊆ Y` is **mostly
Legendrian** when it is the union of two parts:
- a Legendrian submanifold `𝔣^crit` of `Y ∖ 𝔣^subcrit`, not necessarily closed;
- a closed set `𝔣^subcrit` contained in the image of a smooth map from a second-countable manifold
  of dimension `< n − 1`.

In a symplectic manifold of dimension `2n`, a closed subset is **mostly Lagrangian** when it is
the union of two parts: a Lagrangian submanifold of the complement of the second part, and a closed
set contained in the image of a smooth map from a second-countable manifold of dimension `< n`
(GPS24a Definition 1.7 and the sentence after it).
Prove that a mostly Legendrian `𝔣` has a largest decomposition (GPS24a Definition 1.7). Let
`𝔣^Leg` be the set of points `x ∈ 𝔣` with an open neighbourhood `U` in `Y` for which `𝔣 ∩ U` is a
Legendrian submanifold of `U`. Every point of such an `𝔣 ∩ U` lies in `𝔣^Leg`, so `𝔣^Leg` is open
in `𝔣` and is a Legendrian submanifold of `Y ∖ (𝔣 ∖ 𝔣^Leg)`. For every decomposition,
`U = Y ∖ 𝔣^subcrit` is open and `𝔣 ∩ U = 𝔣^crit`, so `𝔣^crit ⊆ 𝔣^Leg`. Hence `𝔣 ∖ 𝔣^Leg` is closed
and lies in every `𝔣^subcrit`, so it is contained in the smooth image of a manifold of dimension
`< n − 1`, and `(𝔣^Leg, 𝔣 ∖ 𝔣^Leg)` is a decomposition whose Legendrian part contains that of every
other. This smooth Legendrian locus is the canonical `𝔣^crit`. Stop removal localizes at the
linking disks (§6.6) of the points of this canonical critical part of the removed piece of the stop
(GPS24a Theorem 1.20, cited). The same argument, with Lagrangian submanifolds, gives the largest
decomposition of a mostly Lagrangian subset.
A closed subset is **stratified by isotropic submanifolds** when it is a finite disjoint union of
isotropic submanifolds, its strata, and the closure of each stratum meets the other strata only in
strata of strictly smaller dimension. Prove that such a subset is mostly Lagrangian, and likewise
mostly Legendrian in the contact case. The union of the strata of dimension `< n` (`< n − 1` in the
contact case) is closed, since a limit point of a stratum lies in it or in a stratum of smaller
dimension, and it is the image of the disjoint union of those strata, each multiplied by a Euclidean
space to reach dimension `n − 1` (`n − 2`). Each top-dimensional stratum is open in the union of the
top-dimensional strata, so that union is a Lagrangian (Legendrian) submanifold of the complement.
Without the condition on closures the statement fails (GPS24a Example 1.9; last Check below).

**Checks.**
- A closed Legendrian (Lagrangian) submanifold qualifies, with empty lower-dimensional part.
- For `n = 1`, the lower-dimensional part is empty, since a manifold of negative dimension is
  empty. So a mostly Legendrian subset of a contact `1`-manifold is a closed discrete set.
  `{0} ∪ {1/k : k ≥ 1}` is closed but not mostly Legendrian, and an arc is not either.
- In `ℂ` the union of the two axes is mostly Lagrangian: off the origin it is a Lagrangian
  submanifold, and the origin is the image of a point. A closed disc is not, since its interior is
  `2`-dimensional.
- In `T*Q` the union of the zero section and one cotangent fibre is mostly Lagrangian.
- GPS24a Example 1.9 gives the examples in higher dimension.
- The condition on closures is needed (GPS24a Example 1.9). A Legendrian `𝔣` together with a
  Legendrian in `Y ∖ 𝔣` that accumulates at every point of `𝔣` is closed and is a disjoint union of
  two Legendrian submanifolds, but it is not mostly Legendrian. Near each point of `𝔣` it is not a
  submanifold, so `𝔣` would lie in the lower-dimensional part, the smooth image of a manifold of
  dimension `< n − 1`, which cannot contain an `(n − 1)`-dimensional submanifold. The closure of the
  second stratum meets `𝔣`, a stratum of the same dimension.

*Needs:* CotangentLagrangian §2.3; Tau Ceti
`TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianEmbedding`, `TauCeti.IsLegendrianEmbedding`.

### Examples

`ℂⁿ`, cotangent bundles of closed manifolds and their products. Each has its skeleton, ideal
boundary and a function linear at infinity computed in §§1.1–1.3.

### Dependencies

Tau Ceti's Liouville domains, completions, Liouville fields, the flow-out of the boundary of a
domain and Liouville graphs; DGFloer §§6.0, 6.2; ContactGeometry Layer 2 and §§4.1, 4.3, 5.3;
CotangentLagrangian §2.3.

## Layer 2: Weinstein structures

### 2.1 Weinstein manifolds and domains

A **Weinstein manifold** is a Liouville manifold `(X, λ)` (§1.1) with a proper Morse function `φ`,
bounded below and with finitely many critical points, for which `Z` is gradient-like. Gradient-like
means that, for some `δ > 0` and a Riemannian metric, `dφ(Z) ≥ δ(|Z|² + |dφ|²)` at every point,
with `|dφ|` the dual norm (HS26 §2.3). A **Weinstein domain** is a compact Liouville domain with a
Morse function having `∂X₀` as a regular level `{φ = 0}`, for which `Z` is gradient-like (GiP17
Definition 1.8). A Weinstein manifold is **subcritical** when every critical point has index `< n`
(GPS24a §1.3). "Morse" is Tau Ceti's `TauCeti.IsMorse`, and the index is
`TauCeti.manifoldMorseIndex`.

Define `IsWeinstein σ λ Z φ`, for a manifold `X` modelled on a real normed space `E` with a two-form
`σ`, a one-form `λ`, a vector field `Z` and a function `φ`, and for the Riemannian metric on `TX`
given by a Mathlib `Bundle.RiemannianBundle` instance, as the conjunction of: `X` is the completion
of some compact Liouville domain of `(σ, λ)` (`TauCeti.IsLiouvilleCompletion`), `ι_Z σ = λ`, `φ` is
Morse (`TauCeti.IsMorse`, which includes smoothness), `φ` is a proper map, `φ` is bounded below,
the critical points of `φ` (the zeros of its differential `mvfderiv`) form a finite set, and the
inequality above holds for some `δ > 0`. The skeleton is `liouvilleSkeleton Z` (§1.1).

Mathlib's Riemannian metrics are families of inner products with no continuity condition. For a
family chosen point by point the inequality says little: wherever `dφ(Z) > 0`, the inner product for
which `Z` is the gradient of `φ` gives `|Z|² = |dφ|² = dφ(Z)`, so `δ = ½` works (fourth Check
below). The first three statements below and the closedness in the fifth hold for every metric;
the fourth uses that the zeros of `Z` are hyperbolic, which follows from the inequality for a
continuous metric, and so assumes one (Mathlib's `IsContinuousRiemannianBundle`), as does the
conclusion of the fifth that rests on the fourth. A smooth metric, HS26's, is continuous.

Prove, for a Hausdorff Weinstein manifold `X` without boundary, modelled on a finite-dimensional `E`
of dimension `2n`:
- The zeros of `Z` are the critical points of `φ`. If `Z = 0` then `dφ = 0`, and if `dφ = 0` then
  `0 ≥ δ|Z|²`.
- `φ` strictly increases along nonconstant trajectories of `Z`.
- The skeleton is the union of the stable sets of the zeros of `Z`, the sets of points whose
  forward trajectory converges to the zero (`IsWeinstein.skeleton_eq`). Route: `φ` increases along
  a trajectory staying in a compact set and converges; its `ω`-limit set is compact, connected,
  invariant and has `φ` constant, so `dφ(Z)` and hence `Z` vanish on it; a connected subset of the
  finite set of zeros is one point. A convergent trajectory stays in a compact set.
- For a continuous metric, the stable set of each zero `p` is the image of an injective immersion of
  `ℝ^k`, `k` the Morse index of `φ` at `p`, whose tangent images are isotropic; hence `k ≤ n`
  (`IsWeinstein.exists_isotropic_immersion`). Route: the inequality makes the linearization of
  `Z` at `p` hyperbolic with stable subspace of dimension `k`; the stable manifold theorem
  (HeegaardFloer §1.0a) gives the local stable disc, and its images under the backward flow
  exhaust the stable set, an injectively immersed `ℝ^k`; the time-`t` Liouville flow satisfies
  `ψ_t^* σ = e^t σ`, so `σ(v, w) = e^(−t) σ(dψ_t v, dψ_t w) → 0` for `v`, `w` tangent to it.
- If the unstable set of every zero of index `n` is the image of a proper smooth embedding of `ℝⁿ`
  (a properly embedded cocore, a generic condition), then the union of the stable sets of the zeros
  of index `< n` is closed (`IsWeinstein.isClosed_subcritical`). For a continuous metric, with the
  previous item, the skeleton is then mostly Lagrangian (§1.5; GPS24a §1.3). Route: first, every
  zero `p` has index `≤ n`, for every metric. In a chart, with `H` the Hessian of `φ` and `A` the
  linearization of `Z` at `p`, `dφ(Z) ≥ 0` makes `HA + AᵀH` positive semidefinite, so `yᵀHy` does
  not increase along `y = e^(−tA)x`. For `x` in the sum `V₊` of the generalized eigenspaces of `A`
  of positive real part it tends to `0`, so `H ≥ 0` on `V₊`; and `dim V₊ ≥ n`, since `L_Z ω = ω`
  makes `A − ½` infinitesimally symplectic. So the index of `H` is at most `2n − dim V₊ ≤ n`. Next,
  let `x` be a limit of points `x_j` of the stable set of a zero `p` of index `< n`; it lies in the
  stable set of a zero `q` (third item), since `φ ≤ φ(p)` along its forward trajectory and `φ` is
  proper. Suppose `q` has index `n`, so `q ≠ p`. The trajectories of the `x_j` pass near `q` and
  leave a small closed ball around it; their first exit points accumulate at a point `y ≠ q` whose
  backward trajectory stays in the ball and so converges to `q`. Thus `y` lies on the cocore of `q`
  and `φ(y) > φ(q)`, while `φ ≤ φ(p)` along the forward trajectory of `y`, which therefore converges
  to a zero `q′` with `φ(q′) > φ(q)`. The cocore is invariant and closed, so it contains `q′`; but
  no zero other than `q` lies on it. Hence `q` has index `< n`. For "mostly Lagrangian" an injective
  immersion is not enough: each stable set of index `n` must be embedded and closed off the
  subcritical part. For a continuous metric, if points of the stable set of `p` converge to a point
  of it but not in its own topology, their trajectories, after entering a small ball around `p`,
  leave it, since the points whose forward trajectories stay in it form the local stable disc
  (HeegaardFloer §1.0a); their exit points, where `φ < φ(p)`, accumulate at a point `y ≠ p` of the
  unstable set of `p`, where `φ(y) > φ(p)`, which is absurd. With the argument above for a limit in
  the stable set of another zero of index `n`, the union of the stable sets of index `n` is a closed
  embedded Lagrangian submanifold of the complement of the subcritical part. Without the condition a
  flow line from an index-`n` zero to another zero can make the lower-dimensional part accumulate on
  a Lagrangian core.

The two-sided inequality is HS26's. GiP17 Definition 1.8 says gradient-like without displaying an
inequality, and this roadmap reads it in HS26's sense. Eli18 (L1) asks only that `φ` be a Lyapunov
function, `dφ(Z) ≥ c|Z|²` for some `c > 0` (Eli18 prints the inequality strict, which can hold only
away from the zeros of `Z`), and this allows degenerate `φ`; that is not the notion here.

**Checks.**
- On `ℂⁿ`, `φ = |z|²` and radial `Z` give `dφ(Z) = |z|²`, `|Z|² = ¼|z|²` and `|dφ|² = 4|z|²`. So
  `δ = 4/17` works. The only critical point has index `0 < n`, so `ℂⁿ` is subcritical for every
  `n ≥ 1`. Its skeleton is `{0}`, the stable set of `0`, the image of `ℝ⁰`.
- On `T*S¹ = (ℝ/2πℤ) × ℝ` with `ω = dp ∧ dθ`, the field
  `Z = ε sin θ ∂_θ + p(1 − ε cos θ) ∂_p`, with `0 < ε < 1`, is Liouville, since
  `∂_θ(ε sin θ) + ∂_p(p(1 − ε cos θ)) = 1`. Its form is `λ = p dθ − ε d(p sin θ)`. It is
  gradient-like for `φ = ½p² − c cos θ`, `c > 0`. The zeros are `(0, 0)` of index `0` and `(π, 0)`
  of index `1 = n`. The skeleton is the zero section, and the ideal boundary is two circles.
  So the ideal boundary of a Weinstein manifold of dimension `2` need not be connected.
  The unstable manifold of `(π, 0)` is the fibre `{θ = π}`, which is invariant since `θ̇ = 0` there
  and is properly embedded; the subcritical part of the skeleton is the closed set `{(0, 0)}`.
- `φ = |z|⁴` on `ℂ` increases along every nonconstant trajectory of radial `Z`, but it is not Morse.
  For a continuous metric, comparable near `0` to the standard one, `dφ(Z) = 2|z|⁴` is not bounded
  below by `δ|Z|² = δ|z|²/4` near `0`, so it satisfies neither the inequality here nor Eli18's
  (L1).
- Continuity of the metric is what makes the inequality bite. For the same `φ = |z|⁴` and radial
  `Z`, the metric `8|z|² · g_std` off `0`, and `g_std` at `0`, is a family of inner products, not
  continuous at `0`. Off `0` it gives `|Z|² = 8|z|² · |z|²/4 = 2|z|⁴` and
  `|dφ|² = (8|z|²)⁻¹ · 16|z|⁶ = 2|z|⁴`, so `δ(|Z|² + |dφ|²) = 4δ|z|⁴ ≤ 2|z|⁴ = dφ(Z)` with
  `δ = ½`.
- `W × ℂ` is Weinstein and subcritical when `W` is Weinstein (HS26 §1).

*Needs:* §§1.1, 1.5; MorseTheory §1.2, §3.2; CerfTheory §3.1; HeegaardFloer §1.0a; Tau Ceti
`TauCeti.IsLiouvilleCompletion`, `TauCeti.flowOf`, `TauCeti.IsMorse`, `TauCeti.manifoldMorseIndex`,
`TauCeti.exists_isMorse_isProperMap_bddBelow`, `TauCeti.SmoothTwoForm.IsNondegenerate.IsIsotropicMap`;
Mathlib `Bundle.RiemannianBundle`, `IsContinuousRiemannianBundle`, `Manifold.IsImmersion`,
`Manifold.IsSmoothEmbedding`, `IsProperMap`, `mvfderiv`.

### 2.2 Weinstein handles, cores and cocores

Let `p` be a zero of the Liouville field `Z` of a Liouville cobordism of dimension `2n`. If some
function `φ` defined near `p`, Morse at `p` of index `k`, has `Z` as a gradient-like field there
(§2.1), the germ of the cobordism at `p` is called a **Weinstein `k`-handle**. The stable manifold
of `p` is then isotropic of dimension `k`, which forces `0 ≤ k ≤ n` (GPS24a §5.2). The standard
handle is `ℝ^(2k) × ℝ^(2(n−k))` with
`Z_k = Σ_(i≤k) ½(−x_i ∂_(x_i) + 3 y_i ∂_(y_i)) + Σ_j ½(x′_j ∂_(x′_j) + y′_j ∂_(y′_j))` (GPS24a §5.2,
(5.4)). The **core** is the stable manifold of `p`, an isotropic `k`-disc. The **cocore** is the
unstable manifold, a coisotropic `(2n − k)`-disc. For `k = n` both are Lagrangian, and when the
cocore is properly embedded in the completion, a generic condition (GPS24a §1.3), it is a
cylindrical exact Lagrangian disc: it is `Z`-invariant, so `λ = ι_Z ω` vanishes on it. A
**coupled `(k, ℓ)`-handle** adds a germ of `Z`-invariant Lagrangian through `p` on which the
function has a critical point of index `ℓ`, with standard model GPS24a (5.5). Smooth handles,
attaching spheres and belt spheres are owned by GeometricTopology §1.3 and CerfTheory §3.2. This
section adds the Liouville structure. Prove:
- In the standard handle, `Z_k` is Liouville for `ω_std` since `−½ + 3/2 = 1` and `½ + ½ = 1`. Its
  stable subspace is spanned by the `x_i`, and its unstable subspace by the `y_i`, `x′_j` and `y′_j`.
- Core and cocore meet only at `p`, transversely. A common point other than `p` would have
  `φ < φ(p)` and `φ > φ(p)`.

**Checks.**
- On `(ℝ², dx ∧ dy)`, `Z = 2x ∂_x − y ∂_y` has `λ = ι_Z ω = 2x dy + y dx` and `dλ = dx ∧ dy`. It is
  gradient-like for `x² − y²`, since `dφ(Z) = 4x² + 2y²`, and the zero has index `1`. The core
  (stable) is the `y`-axis and the cocore (unstable) is the `x`-axis.
- In (5.5) with `k = n`, `L_(n,n)` is the core and `L_(n,0)` the cocore, as GPS24a states after
  (5.5).
- At the index-`1` zero `(π, 0)` of §2.1's `T*S¹`, the cocore is the unstable manifold, tangent to
  `∂_p`: the fibre direction. The core is the zero section minus `(0, 0)`.

*Needs:* §2.1; GeometricTopology §1.3; CerfTheory §3.2; ContactGeometry §5.3.

### 2.3 Liouville hypersurfaces, sutured domains and open books

A **Liouville hypersurface** in a contact manifold `Y` is a compact hypersurface-with-boundary
`F₀ ⊂ Y` with a contact form `α` near it such that `(F₀, α|_(F₀))` is a Liouville domain (GPS24a
§1.1). A **Liouville pair** `(X̄, F₀)` is a Liouville manifold with a Liouville
hypersurface in `∂∞X̄`. A Weinstein hypersurface is one whose Liouville domain is Weinstein (Eli18
§2). A **sutured Liouville domain** is a Liouville domain with a Liouville hypersurface in its
boundary (GPS20 Definition 2.14). An **open book** on a closed manifold `M` is a codimension-`2`
binding `B` with trivial normal bundle and a fibration `θ : M ∖ B → S¹` that is the angular
coordinate near `B`. Let `M` have dimension `2m + 1`, `m ≥ 1`, and let `α` be a contact form on
`M`. Orient `M` by `α ∧ (dα)^m`, each page so that a positive basis of the page followed by a vector
on which `dθ` is positive is a positive basis of `M`, and `B` as the boundary of a page. Then `α` is
supported by the open book when `(dα)^m` is positive on each page and `α ∧ (dα)^(m−1)` is positive
on `B` (HS26 §2.4). Without the orientations the mirror open book, `θ` replaced by `−θ`, would be
supported too (third Check). GPS20 Definition 2.17 also fixes the form near the binding:
`α = (1 + ½r²)^(−1)(α|_B + ½r² dθ)` on `B × D²`. This roadmap records that normal form as a
choice, not as part of the notion.

**Checks.**
- For the open book of `S³ ⊂ ℂ²` with binding `{z₂ = 0}` and pages `{arg z₂ = θ}`, the closed page
  at `θ = 0` is the hemisphere `P = {(z₁, t) : |z₁|² + t² = 1, t ≥ 0}`, and `z₁` is a chart of its
  interior only. Take `α = ½ Σ (x_j dy_j − y_j dx_j)`. On the interior `α = ½(x₁ dy₁ − y₁ dx₁)`,
  `dα = dx₁ ∧ dy₁`, and the Liouville field is `½ r ∂_r` with `r = |z₁|`. So for `0 < ρ < 1` the
  disc `{|z₁| ≤ ρ} ⊂ P` is a Liouville hypersurface in `∂∞ℂ²` for `α`. The closed page is not one
  for `α`: with `z₁ = cos φ · e^(iθ₁)` and `t = sin φ`, `dα|_P = −cos φ sin φ dφ ∧ dθ₁` vanishes
  along `∂P`, where the Reeb field is tangent to `P`. It is one for the contact form `(3 − x₂)α`
  of the same contact structure: with `s = sin φ`,
  `d((3 − x₂)α)|_P = ½(3s² − 6s − 1) cos φ dφ ∧ dθ₁`, and `3s² − 6s − 1 ≤ −1` on `[0, 1]`, so the
  form is nondegenerate on `P` (at the pole it is `2 dx₁ ∧ dy₁`), and its Liouville field is
  `−3 ∂_φ` on `∂P`, pointing out of `P`.
- The cotangent codisc bundle of a Legendrian `Λ`, placed in a standard neighbourhood, is a
  Liouville hypersurface with skeleton `Λ` (GPS20 Example 2.15).
- Orientations, on the open book of the first Check with `α = ½ Σ (x_j dy_j − y_j dx_j)` (`m = 1`).
  At `(0, 1)`, `α = ½ dy₂`, `dα = dx₁ ∧ dy₁` on `T S³` and `α ∧ dα = ½ dx₁ ∧ dy₁ ∧ dy₂`; since
  `d(arg z₂) = dy₂` there, the page is oriented by `(∂_(x₁), ∂_(y₁))` and `dα` is positive on it. At
  `(1, 0)` the page is oriented by `(∂_(y₁), ∂_(x₂))`, the outward normal is `−∂_(x₂)`, so `B` is
  oriented by `∂_(y₁)`, on which `α = ½ dy₁` is positive: `α` is supported. The mirror open book
  with `θ = −arg z₂` has the same binding and pages, with both orientations reversed; `dα` is
  negative on its pages, so `α` is not supported by it.

*Needs:* §§1.1–1.2, 2.1; ContactGeometry Layer 2, §5.4.

### Examples

`ℂⁿ` (subcritical), `T*S¹` with two handles, the standard handles (5.4)–(5.5) and the trivial open
book on `S³`.

### Dependencies

Layer 1; MorseTheory §§1.2, 3.2; CerfTheory §§3.1–3.2; GeometricTopology §1.3; HeegaardFloer §1.0a;
ContactGeometry Layer 2, §§5.3–5.4.

## Layer 3: Liouville sectors

### 3.1 Liouville manifolds-with-boundary and Liouville sectors

A **Liouville manifold-with-boundary** is an exact symplectic manifold-with-boundary `(X, λ)`
whose Liouville field is tangent to `∂X` outside a compact set, and such that a neighbourhood of
infinity is the positive half of the symplectization of a compact contact manifold-with-boundary
`∂∞X` (GPS20 §2.4). The forward flow is defined for all time on that neighbourhood. Over a compact
set the field may be transverse to `∂X`, and it is then not complete: a trajectory through a point
where it is transverse leaves `X` in finite forward or backward time. Boundaries are Mathlib's
`ModelWithCorners.boundary`. It is a **Liouville sector** when there are `α > 0` and a function
`I : ∂X → ℝ` that is `α`-linear at infinity (§1.3) with `dI(C) > 0`. Here `C` is the characteristic
foliation of `∂X`, oriented by `ω(N, C) > 0` for `N` inward (Conventions, item 4). This is GPS20
Definition 2.4 in the form of the paragraph after it, with the free choice of `α` from GPS20 Lemma
2.5 and Definition 2.26. Such an `I` is an **`α`-defining function**. In GPS's Hamiltonian
convention the condition says that `X_I` points outward; in this roadmap's convention it says that
`X_(−I)` does. The **symplectic boundary** `F` is the Liouville manifold with `∂X ≅ ℝ × F`, whose
leaves are the characteristic lines: the symplectic reduction `(∂X)/C` of GPS20 Definition 2.10,
named the symplectic boundary in GPS24a §1.1 and §12.3 (after Example 12.16). The boundary is exact
when `λ|_(∂X)` is pulled back from `λ_F` up to `d` of a compactly supported function (GPS20
Definition 2.10). **Open Liouville sectors** (GPS20 Remark 2.8) are
the boundaryless spaces that Liouville sectors fill out. The data are an exact symplectic manifold
`X` and a contact manifold `∂∞X`, neither with boundary, and an identification near infinity, kept
only as a germ there and matching the Liouville forms, of the positive end of the symplectization
of `∂∞X` with an open subset of `X`. The condition is: whenever `A ⊆ X` agrees, off some compact
set, with the conical set swept out by a compact `K ⊆ ∂∞X`, some Liouville sector `X₀ ⊆ X` with
`∂∞X₀ ⊆ ∂∞X` contains `A`. Examples: `T*M` for every manifold `M` without boundary, exhausted
by the `T*M₀` for compact codimension-`0` submanifolds-with-boundary `M₀ ⊆ M`; the interior of a
Liouville sector (GPS20 Remark 2.8); and a Liouville manifold, which is itself a sector containing
every such subset.

Cited facts, not targets: the boundary normal form `X ≅ F × ℂ_(Re≥0)` near `∂X`, with
`λ = λ_F + λ^α_ℂ + df` (GPS20 Proposition 2.25, with `λ^α_ℂ` from (2.10)); and the deformation of a
sector to one with exact boundary and `Z` tangent to `∂X` (GPS20 Proposition 2.28, Lemma 2.11).
Prove:
- A Liouville manifold, with empty boundary, is a sector; the condition is vacuous.
- If `I` is an `α`-defining function and `c > 0`, then `cI` is one. If `I` and `I′` are
  `α`-defining functions, then so is `tI + (1 − t)I′` for `t ∈ [0, 1]`.

**Checks.**
- `ℂ_(Re≥0)` with `ω = dx ∧ dy` and radial `Z`: the inward normal is `∂_x`, and `C` is spanned by
  `∂_y`, since `ω(∂_x, ∂_y) = 1`. `I = y` has `dI(∂_y) = 1` and `Z I = ½ I`, so it is a
  `½`-defining function (GPS20 Example 2.27). The symplectic boundary is a point. Here
  `X_y = ∂_x` points inward and `X_(−y)` outward. In GPS20's convention `X_y = −∂_x` points
  outward, as GPS20 states after Definition 2.4.
- For `Q` compact with boundary, `T*Q` is a sector (GPS20 Example 2.7). Near `q = 0` in
  `T*[0, 1]`, with `ω = dp ∧ dq`, the inward normal is `∂_q`, and `ω(∂_q, −∂_p) = 1` orients `C` by
  `−∂_p`. The lift `p` of the inward field `∂_q` has `d p(−∂_p) = −1`, so it is not a defining
  function; the lift `−p` of the outward field is a `1`-defining function, since `Z(−p) = −p`.
  "The lift of a vector field transverse to `∂Q`" fixes `I` only up to a sign on each component of
  `∂Q`: the lift of `∂_q` is `p`, a defining function near `q = 1` but not near `q = 0`.
- `T*[0, ∞)` is not a Liouville manifold-with-boundary: its zero section is fixed by `Z` and not
  compact, as in §1.1 (GPS20 Example 2.3).
- A sector whose Liouville field is not complete. On `ℂ_(Re≥0)` take `λ = ½(x dy − y dx) + dg`, with
  `g` compactly supported and equal to `y` near `0`. Since `ι_(∂_x)(dx ∧ dy) = dy`, the field is
  `Z + ∂_x` near `0`, so at boundary points near `0` it points inward and backward trajectories
  leave `X`. Outside the support of `g` nothing changes, so `I = y` is still a `½`-defining
  function, with `dI(∂_y) = 1` and `Z I = ½ I` near infinity. Requiring a complete field would
  exclude this sector of GPS20 Definition 2.4.

*Needs:* §§1.1–1.3; DGFloer §6.0; Mathlib `ModelWithCorners.boundary`; Tau Ceti
`TauCeti.SmoothTwoForm.hamiltonianVectorField`.

### 3.2 Inclusions of Liouville sectors

An **inclusion** of Liouville sectors `ι : X ↪ X′` of the same dimension is a proper map that is a
diffeomorphism onto its image, with `ι*λ′ = λ + df` for a compactly supported `f`. An inclusion is
trivial when its image can be deformed to `X′` through included sectors (GPS20 §2.4, the paragraph
after Definition 2.4, and Example 2.7). Tau Ceti's `TauCeti.IsExactLiouvilleEmbedding` is the
compact-domain version: an injective local diffeomorphism of a Liouville domain into the interior
of another, pulling back the primitive up to an exact form near the domain. Prove:
- Inclusions compose: `λ″` pulls back to `λ + d(f + f′ ∘ ι)`, and `f′ ∘ ι` has compact support
  since `ι` is proper.
- For Liouville manifolds `X`, `X′` (sectors with empty boundary), an inclusion `ι : X ↪ X′`, a
  domain `X₀` with completion `X`, and a domain `X′₀` with completion `X′` whose interior contains
  `ι(X₀)`, `ι` satisfies `TauCeti.IsExactLiouvilleEmbedding` from `X₀` to `X′₀` with primitive `f`.
  Such an `X′₀` exists: the interiors of the forward flow images of any domain of `X′` exhaust `X′`,
  and `ι(X₀)` is compact.

**Checks.**
- The identity is an inclusion, matching `TauCeti.isExactLiouvilleEmbedding_id`.
- For compact codimension-`0` submanifolds-with-boundary `Q₀ ⊆ Q₁`, `T*Q₀ ↪ T*Q₁` is an inclusion
  with `f = 0` (GPS20 Example 2.7). Its image is closed, as properness requires.

*Needs:* §3.1; Tau Ceti `TauCeti.IsExactLiouvilleEmbedding`, `TauCeti.isExactLiouvilleEmbedding_id`,
`TauCeti.IsExactLiouvilleEmbedding.comp`.

### 3.3 Sectorial hypersurfaces and sectors with corners

Cylindrical hypersurfaces `H₁, …, H_m` in a Liouville manifold-with-boundary are **sectorial** when
their characteristic foliations `C_i` are `ω`-orthogonal over their intersections, and there are
functions `I_i` on `Z`-invariant neighbourhoods of `H_i`, `α`-linear near infinity for a common
`α`, with `dI_i(C_i) ≠ 0`, `dI_i(C_j) = 0` for `i ≠ j`, and `{I_i, I_j} = 0`. Immersed hypersurfaces
are allowed, with the indices running over local branches (GPS24a Definition 12.2). A **Liouville
sector with corners** is a Liouville manifold-with-corners whose boundary, as an immersed
hypersurface, is sectorial (GPS24a Definition 12.14). For `α = 1` its wrapped category is defined as
that of its smoothing, or as the wrapped category (§6.8 below) of its interior, an open Liouville
sector (GPS24a §12.3). Cited facts: sectorial hypersurfaces are
mutually transverse with coisotropic intersections (GPS24a Lemmas 12.1, 12.4, whose proofs use only
`dI_i(C_i) ≠ 0`, `dI_i(C_j) = 0` and the `ω`-orthogonality of the `C_i`, so that they hold for every
`α`); for `α = 1`, a sector with sectorial corners is a sector with naive corners, and smoothing
gives a sector (GPS24a Remark 12.15, GPS20 Remark 2.12). GPS24a Definition 12.2 asks for `α = 1`
("linear near infinity"). The common exponent `α` is this roadmap's extension, which the first Check
below uses, since `y_j` is `½`-linear. Prove:
- For one hypersurface `H₁ = ∂X`, the condition is that of §3.1 up to a locally constant sign: if
  `I₁` is as above, then `dI₁(C)` has constant sign on each connected component of `∂X`, with `C`
  oriented as in §3.1, and `εI₁|_(∂X)` is an `α`-defining function, where `ε = ±1` records that
  sign on each component. So `∂X` is sectorial exactly when `X` is a Liouville sector (GPS24a
  Example 12.5).

**Checks.**
- The sign is local, not global, when `∂X` is disconnected. On `T*[0, 1]` with `ω = dp ∧ dq` and
  `Z = p ∂_p` (§3.1, second Check), take `H₁ = ∂X` and `I₁ = p`, so `Z I₁ = I₁`. Near `q = 0`,
  `C = −∂_p` and `dI₁(C) = −1`. Near `q = 1` the inward normal is `−∂_q`, and
  `(dp ∧ dq)(−∂_q, ∂_p) = 1` orients `C` by `+∂_p`, so `dI₁(C) = +1`. Neither `p` nor `−p` is a
  defining function; `ε = −1` near `q = 0` and `ε = +1` near `q = 1` give `εp`, the lift of the
  outward field.
- `ℂ_(Re≥0) × ℂ_(Re≥0)` with radial forms: `C₁ = ∂_(y₁)` and `C₂ = ∂_(y₂)` are `ω`-orthogonal,
  `I_j = y_j` are `½`-linear, `dI₁(C₂) = 0`, and `{y₁, y₂} = 0`. So it is a sector with corners.
- Remark 12.3 is a scope warning: the space of tuples `(I_i)` is not known to be connected, so
  a construction must record its choice of tuple.

*Needs:* §3.1, and §6.8 only for the remark on the wrapped category of a sector with corners;
Mathlib manifolds with corners (`ModelWithCorners`).

### 3.4 Products of Liouville sectors and stabilization

For Liouville sectors `X` and `Y`, the **product sector** is built in three steps (GPS20 Lemma
2.21 and its proof; GPS24a Remark 12.13, Example 12.16):
- straighten `X` and `Y`: deform them so that `Z` is tangent to the boundary and a defining function
  satisfies `Z I = I` on all of its domain, a `Z`-invariant neighbourhood of the boundary (GPS24a
  Lemma 12.12 and Remark 12.13, which take `α = 1`; GPS20 Proposition 2.28 and Lemma 2.11 for the
  tangency);
- give `X × Y` the form `λ_X + λ_Y`, a sector with corners (§3.3);
- smooth the corners (GPS20 Remark 2.12).

For Liouville manifolds no step is needed (§1.1). The **`k`-stabilization** of `X` is `X × ℂ^k`
with the radial form on `ℂ^k`, and stabilization by `T*[0, 1]` is the product with that sector
(HS26 §1; GPS24a §8.4). Cited fact: for straightened factors the pulled-back defining functions
`I_X ∘ pr₁` and `I_Y ∘ pr₂` are `1`-linear on all of their domains and form a sectorial pair (GPS24a
Remark 12.13, Example 12.16). Tangency of `Z` alone does not give this: the proof of GPS20 Lemma
2.21, which assumes only tangency, modifies `I_X + I_Y` over a compact part of one factor times the
end of the other to make it linear at infinity. Prove that exchanging the factors gives an
isomorphic sector.

**Checks.**
- `I_X ∘ pr₁` need not be linear at infinity on `X × Y` when `Z` is tangent to the boundary but
  `I_X` is linear only at infinity, which is why straightening asks for `Z I = I` on all of the
  domain. Take `X = ℂ_(Re≥0)` with radial `Z`, tangent to `∂X` at every point, and `I = y + g` with
  `g` a small bump near `0`, so that `I` is still a defining function but `Z_X g ≠ ½ g` somewhere.
  At `(x₀, w)` with `x₀` in the support and `w` in the end of `Y = ℂ`,
  `Z(I ∘ pr₁) − ½ I ∘ pr₁ = (Z_X g − ½ g)(x₀) ≠ 0`, and such points reach infinity in `X × Y`.
- For Liouville manifolds `X`, `Y`, the skeleton of `X × Y` is `𝔠_X × 𝔠_Y`, compact (§1.1). The
  skeleton of `W × ℂ` is `𝔠_W × {0}`.

*Needs:* §§1.1–1.3, 3.1, 3.3.

### 3.5 Convex completion

Let `X` be a Liouville sector with a boundary chart `F × ℂ_(Re≥0)` in which
`λ = λ_F + λ^(½)_ℂ + df`, where `λ^(½)_ℂ` is the radial form. The **convex completion** is
`X̄ = X ∪ (F × ℂ_(Re≤0))`, glued along the chart, with the form `λ_F + λ_ℂ + df` with `f` extended
(GPS20 §2.7, (2.16)–(2.17)). For sectors with corners, complete along a product chart
`F × ℂ^k_(Re≥0)` or smooth the corners first (GPS24a §§7.1, 12.3). Cited facts, not targets: for
extensions `f` bounded in `C^∞` that keep the two properties of GPS20 Proposition 2.25 (support in
`F₀ × ℂ` for a Liouville domain `F₀ ⊆ F`, and agreement with functions `f_(±∞)` on `F` for `|I|`
large), `X̄` is a Liouville manifold and `X ↪ X̄` is an inclusion (GPS20 Lemmas 2.31–2.32); sectors
correspond to Liouville pairs (§2.3) up to contractible choice (GPS24a §1.1).

**Checks.**
- For `X = F × ℂ_(Re≥0)` with radial `λ_ℂ` and `f = 0`, `X̄ = F × ℂ`. For `F` a point, the
  half-plane completes to `ℂ` with radial `Z`.
- `ℂ_(Re≥0) × ℂ_(Re≥0)` completes to `ℂ²`.
- Non-example: gluing a cotangent end with `α = 1` instead of `½` turns `T*Bⁿ` into `T*ℝⁿ`. That is
  an open sector, not a Liouville manifold, since its zero section is not compact (GPS20 Remarks
  2.29–2.30).

*Needs:* §§2.3, 3.1–3.4; DGFloer §6.2; GeometricTopology §1.3.

### Examples

The half-plane with `I = y`, `T*Q` for compact `Q` with boundary, the corner `ℂ_(Re≥0)²` and its
completion `ℂ²`.

### Dependencies

Layers 1–2; DGFloer §§6.0, 6.2; GeometricTopology §1.3; Tau Ceti's exact Liouville embeddings;
Mathlib manifolds with boundary and corners.

## Layer 4: Stops

### 4.1 Stopped Liouville manifolds and sectors

A **stop** in a Liouville manifold `X` is a closed subset `𝔣 ⊆ ∂∞X`. In a sector it lies in
`(∂∞X)° = ∂∞X ∖ ∂(∂∞X)`. The pair `(X, 𝔣)` is a stopped Liouville manifold (sector). Its
Lagrangians are disjoint from `𝔣` at infinity, and its wrappings avoid `𝔣` (§1.4). An **inclusion
of stopped sectors** `(X, 𝔣) ↪ (X′, 𝔣′)` is an inclusion `X ↪ X′` (§3.2) with
`𝔣′ ∩ (∂∞X)° ⊆ 𝔣`. A stop is mostly Legendrian when it is so in the sense of §1.5; the research
theorems need this, and the definition of `W(X, 𝔣)` does not (GPS24a §1.1, Definition 1.7). A
Liouville hypersurface `F₀ ⊂ ∂∞X̄` (§2.3), or its skeleton, is a stop. Cited facts: the sector
`X̄ ∖ Nbd F₀`, `(X̄, F₀)` and `(X̄, 𝔠_F)` have equivalent wrapped categories (GPS24a (1.2)–(1.3),
Corollary 3.9); a stop in Sylvan's sense is a proper codimension-`0` embedding
`σ : F × ℂ_(Re≤ε) → X`, `F` a Liouville manifold, with `σ*λ_X = λ_F + λ_ℂ + df` for a compactly
supported `f` (GPS20 Definition 2.33; Syl19 Definitions 2.3, 2.5, which write the half-plane as
`Re z ≥ −ρ`), and removing `σ(F × ℂ_(Re<0))` leaves a sector (GPS20 §2.8), so it gives a Liouville
pair (§§2.3, 3.5). Prove:
- The identity `(X, 𝔣) → (X, 𝔣′)` is an inclusion exactly when `𝔣′ ⊆ 𝔣`. This is stop removal.
- Inclusions of stopped sectors compose.

**Checks.**
- `𝔣 = ∅` gives the Liouville manifold itself.
- `(ℂ, {p})` with `p ∈ S¹ = ∂∞ℂ` is the plane with one stop, and `k` points give `k` stops.
- For `M` closed and `N ⊂ M` a closed submanifold, the unit conormal of `N` is a Legendrian stop
  in `S*M` (ContactGeometry §5.6). `M` must be closed (§1.1).
- `(X, ∅) → (X, 𝔣)` with `𝔣 ≠ ∅` is not an inclusion: it would need `𝔣 ⊆ ∅`.

*Needs:* §§1.2, 1.4–1.5, 2.3, 3.1–3.2; ContactGeometry §§5.3, 5.6.

### 4.2 The relative skeleton

For a stopped Liouville manifold `(X, 𝔣)`, the **relative skeleton** `𝔠_(X,𝔣)` is the set of points
whose forward trajectory does not escape to `∂∞X ∖ 𝔣`. It is `𝔠_X ∪ (ℝ · 𝔣)`, where `ℝ · 𝔣` is
the union of the trajectories converging to points of `𝔣` (GPS24a §1.2, after (1.5); GPS20 Remark
2.16). Prove the equality of the two descriptions, and that `𝔠_(X,𝔣)` is closed and `Z`-invariant,
and compact exactly when `𝔣 = ∅`.

**Checks.**
- With `𝔣 = ∅` it is the skeleton. For `T*N`, `N` closed, it is the zero section.
- For `ℂ` with radial `λ` and `𝔣 = {e^(iθ₀)}`, it is the closed ray `{r e^(iθ₀) : r ≥ 0}`.
- `𝔣 ⊆ 𝔣′` implies `𝔠_(X,𝔣) ⊆ 𝔠_(X,𝔣′)`.

*Needs:* §§1.1–1.2, 4.1.

### 4.3 Product stops

For stopped Liouville manifolds `(X, 𝔣)` and `(Y, 𝔤)`, the **product** is `X × Y` with
`λ_X + λ_Y` and stop `∂∞(𝔠_(X,𝔣) × 𝔠_(Y,𝔤))`, the ideal boundary of the product of the relative
skeleta (GPS24a §1.2, (1.5)). Under the decomposition of `∂∞(X × Y)` into `∂∞X × 𝔠_Y`,
`∂∞X × ∂∞Y × ℝ` and `𝔠_X × ∂∞Y`, it is `(𝔣 × 𝔠_Y) ∪ (𝔣 × 𝔤 × ℝ) ∪ (𝔠_X × 𝔤)`. Products of stopped
sectors go through §3.4 (GPS24a §7.1). Prove:
- The decomposition of `∂∞(X × Y)` and the formula for the stop.
- `𝔠_((X,𝔣)×(Y,𝔤)) = 𝔠_(X,𝔣) × 𝔠_(Y,𝔤)`.

**Checks.**
- With both stops empty, the product stop is empty.
- For `𝔤 = ∅` and `Y = ℂ`, the product stop is `𝔣 × {0}`.
- For `(Y, 𝔤) = (ℂ, {±∞})`, the ends of the real axis, `𝔠_(ℂ,𝔤) = ℝ` and the product stop is
  `∂∞(𝔠_(X,𝔣) × ℝ)`, the stabilization of GPS24a (1.9).
- Exchanging the factors exchanges the stops.

*Needs:* §§1.1–1.2, 3.4, 4.1–4.2.

### Examples

The plane with `k` stops, unit conormal stops, and the stabilization by `(ℂ, {±∞})`.

### Dependencies

Layers 1–3; ContactGeometry §§5.3, 5.6.

## Layer 5: Gradings and orientations

### 5.1 Maslov coverings and graded Lagrangians

Let `(M, ω)` be a symplectic manifold, `𝓛 → M` its bundle of Lagrangian Grassmannians, and
`1 ≤ N ≤ ∞`. An **`N`-fold Maslov covering** is a `ℤ/N`-covering `𝓛^N → 𝓛` whose restriction to
each fibre is the standard one (Sei00 §2b (b)). An **`𝓛^N`-grading** of a Lagrangian `L` is a lift
of its tangent section `s_L : L → 𝓛` to `𝓛^N`; `ℤ/N` acts freely on gradings by deck
transformations, the shifts (Sei00 §2b, before Lemma 2.3). Coverings are Mathlib's
`IsCoveringMap`, and the fibrewise Maslov class is Tau Ceti's `TauCeti.TotallyRealLoop.maslovIndex`.
Prove the equivalence with Sei00's (c), a class in `H¹(𝓛; ℤ/N)` restricting to the Maslov class
mod `N` on each fibre.

Cited facts: `M` admits an `N`-fold Maslov covering iff `2c₁(M)` vanishes in `H²(M; ℤ/N)`, and the
coverings then form a torsor under `H¹(M; ℤ/N)` (Sei00 Lemma 2.2). `L` is gradable iff its Maslov
class mod `N` vanishes (Sei00 Lemma 2.3).

**Checks.**
- For `N = 2`, `2c₁` always vanishes mod `2`, so `2`-fold Maslov coverings exist on every `M`.
- On `S²` with an area form, `c₁ = 2`, so `2c₁ = 4`. A `4`-fold Maslov covering exists, and an
  `∞`-fold one does not.
- On `T*Q` the vertical distribution gives an `∞`-fold covering, for which cotangent fibres and
  the zero section are gradable (Sei00 Example 2.10).
- Shifting a grading by `k` shifts Floer degrees by `k` (§6.5); this is the shift `[k]` on objects.

*Needs:* CotangentLagrangian §2.3; CharacteristicClasses §3.2; Mathlib `IsCoveringMap`; Tau Ceti
`TauCeti.TotallyRealLoop.maslovIndex`.

### 5.2 Grading/orientation data

**Grading/orientation data** on a symplectic manifold `X` is a pair of maps: a background map
`X → K(ℤ/2, 2)`, and a map `𝓛(X) → K(ℤ, 1)` restricting on each fibre to the Maslov class. With
the canonical map `𝓛(X) → K(ℤ/2, 2)` that restricts to `w₂` on fibres, they give a
`(ℤ × ℝP^∞)`-bundle `𝓛(X)^# → 𝓛(X)`. Grading/orientation data on a Lagrangian `L` is a lift of its
tangent section to `𝓛(X)^#` (GPS24b §5.3). GPS24b Remark 5.2 rewrites it as a null-homotopy of a
map `X → B²ℤ × B³(ℤ/2)`; §10.2 compares it with `ℤ`-Maslov data, whose target does not split as
that product. FukayaTheory FK1.1 uses compact oriented Lagrangians with
relative spin structures. This section is the general form: it drops compactness, takes the
background as a map and not only a class, and allows non-orientable `L` (§5.1 and the first Check
below). GPS20 §3.2 (3.29) uses Spin-type lifts with `ℤ/2` gradings. Prove:
- The obstruction for `L` lies in `H¹(L; ℤ) ⊕ H²(L; ℤ/2)`, and the choices form a torsor under
  `H⁰(L; ℤ) ⊕ H¹(L; ℤ/2)`.
- For oriented `L` and the data induced by a class `b ∈ H²(X; ℤ/2)`, the lifts of the
  `ℤ/2`-component are relative spin structures in the sense of FukayaTheory FK1.1.

**Checks.**
- A `ℤ`-graded Lagrangian need not be orientable. For `N` even or `N = ∞`, reducing an `N`-fold
  Maslov covering of `M` mod `2` gives a `2`-fold one, whose fibre over `Λ ∈ 𝓛_x` is the set of
  orientations of the line `det Λ ⊗ ξ_x` for a real line bundle `ξ` on `M` (Sei00 Example 2.7, which
  writes `Λ ⊗ ξ_x`; for even `n` the orientations of `Λ ⊗ ξ_x` are those of `Λ` whatever `ξ`, so
  only the determinant gives the twist in every dimension). A grading of `L` therefore orients
  `det TL ⊗ ξ|_L`, with obstruction `w₁(TL) + w₁(ξ|_L)`. For the vertical polarization of `T*Q`, `ξ`
  is the determinant of the vertical distribution, which is `det T*Q` on the zero section, so there
  the obstruction is `2 w₁(TQ) = 0`. The zero section of the cotangent bundle of a Klein bottle is
  therefore `ℤ`-graded (Sei00 Example 2.10) and not orientable, and the widening over FK1.1 includes
  orientability.
- On `L = S¹` the choices form a torsor under `ℤ ⊕ ℤ/2`: gradings differ by shifts, and Pin-type
  lifts by the nontrivial double cover.

*Needs:* §5.1; FukayaTheory FK1.1, Conventions; CharacteristicClasses §3.2; AlgebraicTopology
§8.8c.

### 5.3 Polarizations and stable polarizations

A **polarization** of `X` is a section of `𝓛(X)`; a **stable polarization** is a section of
`𝓛(TX ⊕ ℂ^k)` for some `k`. Each induces grading/orientation data, and a Lagrangian tangent to the
polarization gets canonical data (GPS24b §5.3). A **stable polarization** of a co-oriented contact
manifold `V` with a positive contact form `η` is a stable polarization of the symplectic vector
bundle `(ξ, dη|_ξ)`, `ξ = ker η`: a section of the Lagrangian Grassmannian bundle of `ξ ⊕ ℂ^k` for
some `k`. Another positive form is `fη` with `f > 0`, and `d(fη)|_ξ = f dη|_ξ`; multiplication by
`√f` is a symplectic isomorphism from `(ξ, f dη|_ξ)` to `(ξ, dη|_ξ)`, so the notion does not depend
on `η`. NS20 §9.1 works with a **stable normal polarization** instead: for a contact embedding of
`V` into the standard `ℝ^(2N+1)` with `N` large, a section of the Lagrangian Grassmannian of the
symplectic normal bundle `ν_V` of `V`, the `dα`-orthogonal of `ξ` in the contact distribution of
`ℝ^(2N+1)` along `V`, for the standard contact form `α` (Gei03 §2.4.3). The two notions are
equivalent (NS20 Lemma 9.1, stated there for co-oriented `V`; cited). Co-orientation costs nothing
there: a contact embedding into the standard `ℝ^(2N+1)` pulls its contact form back to a form
defining the contact structure of `V`, so only co-orientable `V` embed. Tau Ceti's
`TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` asks for an involutive distribution, the
geometric-quantization notion, which is narrower. Prove:
- A stable polarization makes `TX ⊕ ℂ^k` the complexification of a real bundle, so `2c₁(X) = 0`.
- An involutive Lagrangian distribution satisfying `IsRealPolarization` is a polarization.

**Checks.**
- The vertical distribution of `T*M` is a polarization, and an involutive one. Cotangent fibres
  are tangent to it.
- On `ℂ` the constant line field `ℝ` is a polarization tangent to every horizontal line.
- `S²` with an area form has no stable polarization, since `2c₁ = 4 ≠ 0`.
- The space of contact elements `ℝ² × ℝP¹` of the plane, with contact structure
  `ker(cos θ dx + sin θ dy)` for `θ ∈ ℝ/πℤ`, is not co-orientable: a defining form
  `g · (cos θ dx + sin θ dy)` with `g` nowhere zero would need `g(θ + π) = −g(θ)`, which a function
  of constant sign on the line cannot satisfy. So it has no contact embedding into any `ℝ^(2N+1)`.

*Needs:* §§5.1–5.2; ContactGeometry §1.2; Tau Ceti
`TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization`.

### 5.4 The stable Lagrangian Grassmannian

Write `U = colim U(n)`, `O = colim O(n)` and `Sp = colim Sp(n)` for the stable unitary, orthogonal
and compact symplectic groups, with Mathlib's `Matrix.unitaryGroup` and `Matrix.orthogonalGroup` at
each stage and GeneralizedCohomology §4.0's `Sp(n)`. Their classifying spaces are TopologicalKTheory
T1.6a's stable Grassmannians `BO` and `BU`, the colimits of its fixed-rank classifying spaces, which
classify bundles over paracompact Hausdorff bases, and GeneralizedCohomology's `BSp` (§4.0 in each
rank, stabilized in §4.5); the map `BSp → BU` is the complex restriction of §4.0. `U(n)` acts
transitively on the Lagrangian subspaces of `(ℂⁿ, ω_std)` with stabilizer `O(n)` at `ℝⁿ`, so the
Lagrangian Grassmannian is `U(n)/O(n)` (CalibratedGeometry §5.2, which states the quotient and its
comparison with the unoriented Lagrangian locus; GPS24b §5.3; CKNS Definition 3.1). The **stable
Lagrangian Grassmannian** is `U/O = colim_n U(n)/O(n)`, along `Λ ↦ Λ ⊕ ℝ` (NS20 §10.1; CKNS §3,
before Lemma 3.4). A symplectic vector bundle `E` over a paracompact Hausdorff space `X` becomes a
complex vector bundle through a compatible complex structure. On each fibre one exists (Tau Ceti
`TauCeti.SymplecticForm.exists_compatible`) and they form a contractible space, so a global one
exists and is unique up to homotopy (NS20 §10.1); hence `E` has a classifying map `X → BU`. Its
**stable Lagrangian Grassmannian bundle** `(U/O)(E)` is the colimit of the Lagrangian Grassmannian
bundles of `E ⊕ ℂ^k`. A stable polarization (§5.3) is a section of one of these bundles, so it gives
a section of `(U/O)(E)`.

The infinite loop structure comes from connective K-theory. GeneralizedCohomology §5.4 builds `ko`
and `ku` from skeletal bipermutative categories with objects the ranks `r` and endomorphisms
`O(r)` and `U(r)`, and compares their zeroth spaces with `ℤ × BO` and `ℤ × BU`. The inclusions
`O(r) ⊂ U(r)` preserve block sums and Kronecker products, so they form a bipermutative functor.
Through the functoriality of the Γ-space machine of GeneralizedCohomology §2.8 it induces
complexification `c : ko → ku`. Define
`B(U/O) = Ω^∞ cofib(c)`, the cofibre taken in the stable category of GeneralizedCohomology §2.4.
Prove:
- `B(U/O)` is connected, since `c` is an isomorphism on `π₀`, and `Ω B(U/O) = Ω^∞ fib(c)` is the
  fibre of `ℤ × BO → ℤ × BU` over the base point, which is the fibre of `BO → BU`, the colimit of
  the fibres `U(n)/O(n)` of `BO(n) → BU(n)`. Hence `Ω B(U/O) ≃ U/O`, and `BO → BU → B(U/O)` is a
  fibre sequence of infinite loop spaces whose first map is complexification.
- `π₁(U/O) = ℤ`, detected by `det² : U(n)/O(n) → U(1)`, whose degree on a loop of Lagrangian
  subspaces is its Maslov index (§5.1), and `π₂(U/O) = ℤ/2`. So `det²` identifies `τ_(≤1)(U/O)`
  with `K(ℤ, 1)`, and `τ_(≤2)(U/O)` is an extension of `K(ℤ, 1)` by `K(ℤ/2, 2)` (CKNS §3, before
  and after Definition 3.5, and the proof of Lemma 3.9; Lemma A.1, which displays the extension).
- For a fibre sequence `P → Q → R`, a null-homotopy of a composite `X → Q → R` is the same as a lift
  of `X → Q` to `P` (CKNS §3, before Example 3.3). Hence, for `E` of complex rank `n` classified by
  `X → BU`, a null-homotopy of `X → BU → B(U/O)` is a lift of that map to `BO` over `BU`. A stable
  real form of `E`, a real bundle `B` of rank `n + k` with `B ⊗_ℝ ℂ ≅ E ⊕ ℂ^k`, that is, the
  Lagrangian subbundle `B ⊂ E ⊕ ℂ^k` of a stable polarization, is such a lift through `BO(n + k)`,
  so it determines a null-homotopy (NS20 Lemma 9.1 and its proof; GPS24b §5.3). A stable
  polarization therefore determines a null-homotopy of `X → B(U/O)`. Conversely, every
  null-homotopy comes from a stable real form when `X` has the homotopy type of a CW complex of
  finite dimension `d`, for instance a smooth manifold of dimension `d`: the inclusion
  `U(m)/O(m) → U/O` of the fibres of `BO(m) → BU(m)` and `BO → BU` is `m`-connected, as `O(m) → O`
  is `(m − 1)`-connected and `U(m) → U` is `2m`-connected, so for `m = n + k ≥ d` every lift to `BO`
  over `BU` comes, up to homotopy, from one to `BO(m)` over `BU(m)`. Over a base of infinite
  dimension the converse fails (Checks).
- `Sp` is `2`-connected: each `Sp(r)` is connected and simply connected, and the first-column
  fibrations `Sp(r − 1) → Sp(r) → S^(4r−1)`, with `4r − 1 ≥ 3`, give
  `π₂ Sp(r) = π₂ Sp(r − 1) = ⋯ = π₂ Sp(0) = 0` (GeneralizedCohomology §4.0). So `BSp` is
  `3`-connected, the based maps from `BSp` to the `3`-truncated space `B(τ_(≤2)(U/O))` form a
  contractible space, and for a stable quaternionic bundle `X → BSp` the composite
  `X → BSp → BU → B(U/O) → B(τ_(≤2)(U/O))` has a canonical null-homotopy (CKNS Lemma 3.7, which
  states it one loop down for `Sp → τ_(≤2)(U/O)`, and Definition 3.8).

**Checks.**
- In rank one, `U(1)/O(1) = U(1)/{±1}`, and `det² : z ↦ z²` identifies it with the circle. The loop
  `θ ↦ e^(iθ)ℝ`, `θ ∈ [0, π]`, of Lagrangian lines in `ℂ` has `det²` of degree `1` and generates
  `π₁`. The generator `θ ↦ e^(iθ)`, `θ ∈ [0, 2π]`, of `π₁ U(1)` projects to twice it: the
  connecting map `π₂ BU = ℤ → π₁(U/O) = ℤ` is multiplication by `2`, with cokernel `π₁ BO = ℤ/2`, as
  exactness for `U/O → BO → BU` requires.
- Stabilization matters in degree `2`: `U(1)/O(1)` is a circle, with `π₂ = 0`, while
  `π₂(U/O) = π₂ BO = ℤ/2`, because `π₃ BU = 0` and `π₂ BO → π₂ BU = ℤ` is zero. The unstable
  `U(n)/O(n)` is moreover not a group (NS20 footnote 11).
- On `S²` with an area form, `TS²` is the class `2 ∈ π₂ BU = ℤ` (`c₁ = 2`), whose image in
  `π₂ B(U/O) = π₁(U/O) = ℤ` is `4 = 2c₁ ≠ 0`; so `S²` has no stable polarization, as §5.3 says.
- The direction of the map is part of the definition. Realification `ku → ko` is multiplication by
  `2` on `π₀`, since `ℂ` is `ℝ²`, so its cofibre has `π₀ = ℤ/2` and a disconnected infinite loop
  space, while `B(U/O)` is simply connected, with `π₂ B(U/O) = ℤ`.
- A null-homotopy over a base of infinite dimension need not come from a stable real form. Take
  `X = U/O` and `E` trivial of rank `n`. The composite `X → BU → B(U/O)` is constant, its
  null-homotopies are the maps `X → Ω B(U/O) = U/O`, and the identity is the lift `U/O → BO`, the
  inclusion of the fibre. A real form of `E ⊕ ℂ^k` is a map `X → U(m)/O(m)`, `m = n + k`. If the
  identity were homotopic to such a map, the stable tautological bundle of `U/O` would be stably a
  real bundle of rank `m` and have `w_(m+1) = 0`. Restrict it along the torus
  `(U(1)/O(1))^(m+1) → U/O`, `(ℓ₁, …, ℓ_(m+1)) ↦ ℓ₁ ⊕ ⋯ ⊕ ℓ_(m+1)`: it becomes the sum of the
  Möbius bundles of the circle factors (the line `e^(iθ)ℝ` returns at `θ = π` with its orientation
  reversed), whose `w_(m+1)` is the product `a₁ ⋯ a_(m+1)` of the generators of `H¹(S¹; 𝔽₂)`,
  nonzero. On the torus itself, of dimension `m + 1`, and for `n ≤ m`, the null-homotopy given by
  this map comes from a real form of rank `m + 1` and from none of rank `m`, so the bound `m ≥ d`
  is sharp.

*Needs:* §§5.1, 5.3; CalibratedGeometry §5.2; TopologicalKTheory T1.6a; GeneralizedCohomology
§§2.4, 2.8, 4.0, 4.5, 5.4; AlgebraicTopology §8.8c; CharacteristicClasses §3.2; Mathlib
`Matrix.unitaryGroup`, `Matrix.orthogonalGroup`; Tau Ceti
`TauCeti.SymplecticForm.exists_compatible`.

### Examples

`T*Q` with its vertical polarization, and `S²`, which has `4`-fold but no `∞`-fold Maslov
coverings and no stable polarization; the circle `U(1)/O(1)` of Lagrangian lines in `ℂ`.

### Dependencies

CotangentLagrangian §2.3; FukayaTheory FK1.1; CharacteristicClasses §3.2; AlgebraicTopology §8.8c;
ContactGeometry §1.2; CalibratedGeometry §5.2; TopologicalKTheory T1.6a; GeneralizedCohomology
§§2.4, 2.8, 4.0, 4.5, 5.4; Tau Ceti's Maslov index, real polarizations and compatible complex
structures; Mathlib covering maps and unitary and orthogonal groups.

## Layer 6: The partially wrapped Fukaya category

Tau Ceti has no moduli spaces of holomorphic discs with boundary on noncompact Lagrangians, so the
targets of this layer are definitions over cited constructions. Their statements fix the objects,
the data, the direction of every map and the agreement with the compact exact case. Existence of
the operations (transversality, compactness, the maximum principle near `∂X`) is cited (GPS20
Proposition 3.19; GPS24a §2.5) and enters as a hypothesis on the data.

### 6.1 Cylindrical exact Lagrangian branes

In a stopped Liouville manifold or sector `(X, 𝔣)`, a **brane** is a properly embedded exact
Lagrangian `L ⊂ X ∖ ∂X` that is cylindrical at infinity (§1.2), whose boundary at infinity `∂∞L` is a
Legendrian disjoint from `𝔣`, together with grading/orientation data (§5.2) (GPS24a Definition 2.25,
§2.4; GPS20 §3.2). Exactness is Tau Ceti's
`TauCeti.SmoothTwoForm.IsNondegenerate.IsExactLagrangianMap`. Compact exact branes are the case
`∂∞L = ∅`. HeegaardFloer §5.1 treats proper cylindrical exact pairs with disjoint Legendrian ends,
and FukayaTheory compact branes; this section states the general notion. Prove:
- On a cylindrical brane, a primitive of `λ|_L` is locally constant outside a compact set, since
  `λ` vanishes on `Z`-invariant Lagrangians: `λ(v) = ω(Z, v) = 0` for `v` tangent to `L`.
- Every brane is isotopic through branes, by a compactly supported isotopy, to one whose primitive
  has compact support (GPS24a Lemma 7.2).

**Checks.**
- A cotangent fibre of `T*Q`, `Q` closed, is a brane in `(T*Q, ∅)`: it is conic and `p dq` vanishes
  on it. The zero section is a compact brane.
- In `(ℂ, {1, −1})` the line `iℝ` is a brane, and `ℝ` is not: its ends are the stop.
- The line `{y = 1}` in `ℂ` is exact but not cylindrical (§1.2), so it is not a brane.

*Needs:* §§1.2, 4.1, 5.2; CotangentLagrangian §2.2; HeegaardFloer §5.1; Tau Ceti
`TauCeti.SmoothTwoForm.IsNondegenerate.IsExactLagrangianMap`.

### 6.2 Floer data for stopped sectors

An **abstract Floer setup** is a set of Lagrangians, a notion of composable tuple, graded modules
`CF(L, K)` for composable pairs, and Floer data on which `A∞`-operations are counted (GPS24a
Definition 2.9). For a stopped sector `(X, 𝔣)` (GPS24a Definition 2.25):
- the Lagrangians are the branes of §6.1, and a tuple is composable when it is mutually transverse
  with empty triple intersections;
- `CF(L, K)` is free on `L ∩ K`, generated by the orientation lines of the grading/orientation data;
- the data are strip-like ends on the universal curves `S_(k,1)` and families of almost complex
  structures, cylindrical at infinity, that make the projection of a `Z`-invariant neighbourhood of
  `∂X` to `ℂ_(Re≥0)` holomorphic, compatible with gluing.

The dissipative variant replaces cylindricity by the conditions of GPS24a Definitions 2.34, 2.36,
2.38 and 2.41, with bounded geometry in the sense of GPS20 Definition 2.42, with Lemmas 2.43–2.44.
Almost complex structures are those of HeegaardFloer §4.1, and perturbation data those of
HamiltonianFloerOperations §2.2.

**Checks.**
- For `X` without boundary and `𝔣 = ∅` the holomorphic-projection condition is empty, and the data
  are the cylindrical data of HeegaardFloer §5.1.
- For two transverse compact exact branes the counted strips are those of HeegaardFloer §5.2, and
  for compact branes the data are FukayaTheory FK2.1's.

*Needs:* §§3.1, 6.1; HeegaardFloer §§4.1, 5.1–5.2; HamiltonianFloerOperations §2.2; FukayaTheory
FK2.1, FK2.1a.

### 6.3 Continuation elements

For a positive isotopy `L_t`, `t ∈ [0, 1]`, of branes avoiding `𝔣`, the **continuation element**
`c(L_t) ∈ HF⁰(L₁, L₀)` is defined as follows (GPS20 Definition 3.25; GPS24a Lemma-Definition 2.28):
- for a short isotopy, it is the unit of `HF(L₀, L₀) := HF(L₀⁺, L₀)`, for a small positive
  pushoff `L₀⁺`, transported by the deformation isomorphism `HF(L₀⁺, L₀) ≅ HF(L₁, L₀)`;
- in general, subdivide the isotopy into short ones and compose.

Multiplication by `c(L_t)` gives the continuation maps `HF(L₀, K) → HF(L₁, K)` and
`HF(K, L₁) → HF(K, L₀)`. Cited facts, not targets: units exist (GPS20 Proposition 3.23), and
continuation elements are well defined and compatible with concatenation (GPS20 Lemma 3.26; GPS24a
Lemma-Definition 2.28 (i)–(ii)). That continuation maps become invertible in `W` is the definition
of `W` as a localization (§6.5), not a property of `c`.

**Checks.**
- For the constant isotopy, `c` is the unit of `HF(L, L)`.
- For `a ∈ HF(L₀, K)`, `m₂(a, c(L_t)) = a ∘ c(L_t)` lies in `HF(L₁, K)` (Conventions, item 5), the
  direction of the continuation map. In GPS's diagrammatic order this product is written
  `μ²(c, a)`.
- The continuation element of a concatenation `L_t` then `L′_t` is `c(L_t) ∘ c(L′_t)`, in
  `HF(L′₁, L₀)`.

*Needs:* §§1.4, 6.1–6.2; HeegaardFloer §5.2; FukayaTheory Layer 9, Conventions.

### 6.4 Wrapping categories and wrapped Floer cohomology

The **wrapping category** `(L ⇝ −)⁺` of a brane `L` in `(X, 𝔣)` has objects the isotopies of
branes `L ⇝ L^w` avoiding `𝔣`, and morphisms the homotopy classes of positive isotopies
`L^w ⇝ L^(w′)` compatible with them (GPS20 §3.4; GPS24a §2.1). It is filtered (GPS20 Lemma 3.27,
cited). **Wrapped Floer cohomology** is `HW(L, K) = colim_(L^w) HF(L^w, K)` over the wrapping
category, with the continuation maps of §6.3 as transition maps (GPS24a Definition 2.11 (iii) and
the formula after Lemma-Definition 2.28). Rival model, cited: for Liouville domains AS10 §3 builds a
chain-level telescope `CW*(L; H)`, whose cohomology `HW` is the direct limit, over the slopes, of
Floer cohomology of Hamiltonians linear at infinity (AS10 Lemma 3.12, (3.39), Remark 3.13).

**Checks.**
- For compact `L` every isotopy is positive at infinity vacuously, and the continuation maps are
  the invariance isomorphisms, so `HW(L, K) = HF(L, K)`.
- If `𝔣 ⊆ 𝔣′`, every wrapping avoiding `𝔣′` avoids `𝔣`, which gives a map of colimits
  `HW_(𝔣′)(L, K) → HW_𝔣(L, K)`, in the direction of the stop-removal inclusion of §4.1.

*Needs:* §§1.3–1.4, 6.3.

### 6.5 The partially wrapped Fukaya category

`W(X, 𝔣)` is defined in three steps (GPS20 §3.5, Definitions 3.34–3.36; GPS24a Definitions 2.15,
2.20, 2.31):
- choose for each brane a cofinal sequence of positive wrappings, and form the directed
  `A∞`-category `O` of generic wrapped copies, with `O(L, K) = CF(L, K)` when `L` is more wrapped,
  the ground ring when `L = K`, and `0` otherwise;
- count Floer discs for the data of §6.2 to get its operations;
- localize at the continuation elements `C`: `W(X, 𝔣) := O[C⁻¹]`, the quotient of `O` by the cones
  of `C`, which are twisted complexes over `O` (DGAInfinity §5.2; GPS20 Definitions 3.10, 3.17).

It is a `ℤ`-linear, cohomologically unital `A∞`-category, `ℤ`-graded with §5.2's data and
`ℤ/2`-graded with `ℤ/2` data, carried by Tau Ceti's `TauCeti.AInfinityCategory` (DGAInfinity
§2.3). `𝔣 = ∅` gives the wrapped Fukaya category `W(X)`. The quotient is DGAInfinity §7.3's
`A∞`-quotient. That `W` is independent of the choices up to quasi-equivalence is cited (GPS20
Proposition 3.39).

**Checks.**
- Morphism cohomology is `HW` of §6.4 (GPS20 Lemma 3.37; GPS24a Lemma 2.16; both cited).
- With only compact branes, `W` is the exact compact Fukaya category of FukayaTheory.
- In `O`, `Hom(L, K) = 0` unless `L` is at least as wrapped as `K`. The localization makes `L^w`
  and `L` isomorphic, so `W(L, K)` computes `HW(L, K)` and not `HW(K, L)`.

*Needs:* §§6.1–6.4; DGAInfinity §§2.3, 5.2, 7.3; FukayaTheory Layer 9; Tau Ceti
`TauCeti.AInfinityCategory`.

### 6.6 Linking disks

Let `p ∈ 𝔣` be a point near which `𝔣` is a Legendrian `Λ`. In a contact Darboux chart in which `Λ`
is flat, the **Legendrian linking sphere** `S_p` is the small Legendrian `(n−1)`-sphere linking `Λ`
once (GPS24a §5.3, Figure 8). The **linking disk** `D_p` is the cylindrical exact Lagrangian disc in
the symplectization that fills `S_p` (GPS24a Figure 9). Equivalently (GPS24a §5.3, after Figure 9),
`D_p` is the Lagrangian copy of `ℝⁿ`, properly embedded in the symplectization, that a cancelling
pair of handles produces near `p`. Fix `0 ≤ ℓ < n` and introduce on `(Y, Λ)` near `p` coupled
handles of indices `(ℓ, ℓ)` and `(ℓ + 1, ℓ + 1)` (§2.2) that cancel each other. At the zero of
either handle, take a germ of `Z`-invariant Lagrangian through the zero, transverse to `Λ`, to which
the handle's Morse function restricts with a nondegenerate local minimum there (GPS24a §§5.2–5.3);
its flow-out under `Z` is `D_p`. Neither `ℓ` nor the choice of handle matters. `D_p` is a brane of
`(X, 𝔣)`. Cited
facts, not targets: independence of choices up to isotopy (GPS24a §5.3); the wrapping exact
triangle (GPS24a Theorem 1.10); stop removal as localization at linking disks (GPS24a Theorem 1.20);
generation by cocores and linking disks (GPS24a Theorem 1.13).

**Checks.**
- For `X = ℂ` with one stop `p ∈ S¹` (`n = 1`), `S_p` is the pair of points `p e^(±iε)` and `D_p` is
  an arc with one end on each side of `p`.
- In `(ℂ, {1, −1})`, sliding the ends of the linking disk at `1` from `e^(±iε)` to `±i` inside
  `S¹ ∖ {±1}` isotopes it, through branes avoiding the stop, to `iℝ`.
- `∂∞D_p = S_p` lies in a small neighbourhood of `p` minus `Λ`, so it is disjoint from `𝔣`.

*Needs:* §§2.2, 4.1, 6.1, 6.5; ContactGeometry §§3.2, 5.3.

### 6.7 Pushforward functors

For an inclusion of stopped sectors `(X, 𝔣) ↪ (X′, 𝔣′)` (§4.1) whose image either misses `∂X′` or
is all of `X′`, with the projections of §6.2 near the boundary then agreeing, so that Floer data on
`X` extend to `X′` (GPS20 Convention 3.1; GPS24a §2.4), the **pushforward**
`W(X, 𝔣) → W(X′, 𝔣′)` sends a brane to its image (GPS20 §3.6; GPS24a §1.1, §2.4). It is first
defined on the directed categories, with cofinal sequences and Floer data on `X′` extending those
on `X`, as a strict `A∞`-functor (`TauCeti.AInfinityFunctor`), and then descends through the
localizations, since continuation elements go to continuation elements. Prove that branes and
wrappings allowed in `(X, 𝔣)` stay allowed in `(X′, 𝔣′)`: a wrapping avoiding `𝔣` has ends in
`(∂∞X)° ∖ 𝔣`, which misses `𝔣′` by the inclusion condition.

**Checks.**
- The identity inclusion gives a functor quasi-isomorphic to the identity.
- For stop removal `(X, 𝔣′) → (X, 𝔣)` with `𝔣 ⊆ 𝔣′`, the functor is the identity on objects and
  the map of colimits of §6.4 on morphisms.

*Needs:* §§3.2, 4.1, 6.5; DGAInfinity §§2.3, 7.3; Tau Ceti `TauCeti.AInfinityFunctor`.

### 6.8 Wrapped categories of open Liouville sectors

Let `(X, ∂∞X)` be an open Liouville sector (§3.1) with grading/orientation data (§5.2), and
`𝔣 ⊆ ∂∞X` a closed subset. A **decorated poset** over `(X, 𝔣)` is a poset `P` with, for each
`p ∈ P`, a Liouville sector `X_p ⊆ X` with `∂∞X_p ⊆ ∂∞X` and a projection `π_p` of a
`Z`-invariant neighbourhood of `∂X_p` to `ℂ_(Re≥0)` as in §6.2, increasing in `p`, such that for
`p ≤ p′` either `X_p` misses `∂X_(p′)` or `X_p = X_(p′)` and `π_p = π_(p′)` (GPS20 §3.8 with its
Convention 3.1), and a brane `L_p` of `(X_p, 𝔣 ∩ (∂∞X_p)°)` (§6.1, with the data of `X` restricted
to `X_p`), such that the branes of each chain `p₀ > ⋯ > p_k` are mutually transverse, together with
Floer data for `X_(p₀)` (§6.2), making `π_(p₀)` holomorphic, for each chain, compatible with gluing
and cutting out the moduli spaces of discs transversely. Its directed category `O_P` has objects
`P`, `O_P(p, p′) = CF(L_p, L_(p′))` for `p > p′`, the ground ring for `p = p′` and `0` otherwise,
with operations counted as in §6.5. Let `C_P` be the continuation
elements in `HF⁰(L_(p′), L_p)`, `p < p′`, of positive isotopies `L_p ⇝ L_(p′)` inside `X_(p′)` that
avoid `𝔣` (§6.3), and `W_P = O_P[C_P⁻¹]` the localization, formed as in §6.5. The decorated posets
that are cofinite (each `P_(≤p)` is finite) and without duplicates (the decorated posets `P_(≤p)`
are pairwise non-isomorphic), with downward closed inclusions as morphisms, have a final object
`P_X` (GPS20 Lemma 3.42). The **wrapped category of the stopped open sector** is
`W(X, 𝔣) := W_(P_X)` (GPS20 §3.8; GPS24a §2.4 and Remark 2.33; GPS24b §5.2). For `X = T*M` and a
closed `Λ ⊆ S*M` this is the category `W(T*M, Λ)` of GPS24b §5.2, whose sectors `X_p` are the
`T*M_p` for compact codimension-`0` submanifolds-with-boundary `M_p ⊆ M`. Cited facts, not
targets: for a Liouville sector `X`, each `X_p ⊆ X` subject to the same condition, the same
construction is quasi-equivalent to `W(X, 𝔣)` of §6.5 (GPS20 Proposition 3.43; GPS24a §2.4); an
inclusion of stopped open sectors induces a functor, and these functors compose strictly (GPS20
§3.8, after Lemma 3.42; GPS24b §5.2). Prove that every brane `L` of `(X₀, 𝔣 ∩ (∂∞X₀)°)`, for a
Liouville sector `X₀ ⊆ X` with `∂∞X₀ ⊆ ∂∞X`, is an object of `W(X, 𝔣)`: the one-element decorated
poset on `(X₀, L)`, with the projection near `∂X₀` given by the boundary normal form of §3.1, is
cofinite and without duplicates, so it maps to `P_X`, and the image of its element is a `p` with
`(X_p, L_p) = (X₀, L)`.

**Checks.**
- `T*ℝ` is an open Liouville sector, exhausted by the sectors `T*[−k, k]` (§3.1, second Check): a
  subset that is, outside a compact set, the cone over a compact subset of `S*ℝ` lies in `T*[−k, k]`
  for large `k`. So `W(T*ℝ)` is defined, and the cotangent fibre `T*_q ℝ`, a brane of `T*[−k, k]`
  for `|q| < k`, is an object of it. The zero section is not: it consists of zeros of `Z` and is
  not compact, while outside a compact set a Liouville sector is the positive half of a
  symplectization, where `Z` has no zeros, so the zero section lies in no sector `X_p ⊆ T*ℝ`.
- For a Liouville manifold `X`, an open Liouville sector exhausted by `X` itself (§3.1), and in
  particular for `T*M` with `M` closed, the construction is a model of `W(X, 𝔣)` of §6.5 (GPS20
  Proposition 3.43, cited).
- For a Liouville sector with corners and `α = 1` (§3.3), in particular a Liouville sector, the
  wrapped category of its interior, an open Liouville sector, is quasi-equivalent to that of its
  smoothing (GPS24a §12.3, cited).

*Needs:* §§3.1, 5.2, 6.1–6.3, 6.5; DGAInfinity §§2.3, 7.3.

### Examples

Cotangent fibres and the zero section of `T*Q`; the plane with two stops, its brane `iℝ` and its
linking disks; `T*ℝ` as an open sector with its cotangent fibres.

### Dependencies

Layers 1 and 3–5; HeegaardFloer §§4.1, 5.1–5.2; HamiltonianFloerOperations §2.2; FukayaTheory
FK1.1, FK2.1, FK2.1a, Layer 9; DGAInfinity §§2.3, 5.2, 7.3; CotangentLagrangian §2.2;
ContactGeometry §§3.2, 5.3; Tau Ceti's `A∞`-categories and functors.

## Layer 7: Products of wrapped categories

### 7.1 Cylindrization of products and the Künneth functor

For branes `L ⊆ X` and `K ⊆ Y`, the product `L × K` need not be cylindrical for `λ_X + λ_Y`. Let the
primitives `f_L` of `λ_X|_L` and `f_K` of `λ_Y|_K` have compact support, which every brane achieves
after a compactly supported isotopy through branes (§6.1; GPS24a Lemma 7.2). The **cylindrization**
`L ×̃ K` is the image of `L × K` under an exact symplectic isotopy of `(X × Y, λ_X + λ_Y)` supported
near infinity, in an arbitrarily small neighbourhood of the subset `(∂∞L × 𝔠_Y) ⊔ (𝔠_X × ∂∞K)` of
`∂∞(X × Y)`. It is cylindrical, equal to `L × K` over any given compact set, and well defined up to
contractible choice (GPS24a §7.2, (7.7)–(7.9), and §8.3). Route: extend `f_L`, `f_K` to functions
supported in Liouville domains `X₀ ⊆ X`, `Y₀ ⊆ Y` with completions `X`, `Y`, and take cut-offs
`φ_L`, `φ_K` equal to `1` near `∂∞L`, `∂∞K` and `0` over `X₀`, `Y₀`. The form
`λ_X + λ_Y − d(f_L φ_K + φ_L f_K)` restricts to `d` of a compactly supported function on `L × K`,
and stays convex outside `X₀ × Y₀` once the cut-offs are pushed far out by the Liouville flow; the
exact symplectomorphism that is the identity over `X₀ × Y₀` and carries its Liouville field to
`Z_X + Z_Y` maps `L × K` to `L ×̃ K`. The isotopy is not compactly supported in general (fifth
Check). If `λ_X|_L ≡ 0` and `λ_Y|_K ≡ 0`, that is, if both branes are conic (`Z_X` is tangent to
`L` and `Z_Y` to `K` everywhere), then `L × K` is already cylindrical and no perturbation is
needed (GPS24a §1.2, after Theorem 1.5; §7.2). The **Künneth functor** is the `A∞`-functor with two
entries `W(X, 𝔣), W(Y, 𝔤) → W((X, 𝔣) × (Y, 𝔤))` sending `(L, K)` to `L ×̃ K`. Functors with two
entries are DGAInfinity §2.5 (Exact supplier contracts, below): components `F^(k,l)`,
`k + l ≥ 1`, of degree `1 − k − l`, on pairs of composable chains; for one-object categories, that
is `A∞`-algebras, they are the morphisms with two arguments of Lyu15 §0.25. The Künneth functor
is built from product Floer data and the Künneth **trimodule**, a functor with two entries with
values in modules (GPS24a §8.2, (8.12)), shown to be representable (GPS24a §§8.1–8.3). GPS24a
footnote 1 explains that its `W(X) ⊗ W(Y) → W(X × Y)` denotes such a functor, and no tensor
product of `A∞`-categories is formed. Fixing `K` gives a one-entry functor, such as the
stabilizations `L ↦ L ×̃ T*_q[0, 1]`, for a sector `X` and an interior point `q`, of GPS24a (1.8),
and `L ↦ L ×̃ iℝ` into `(X, 𝔣) × (ℂ, {±∞})`, for a stopped Liouville manifold, of GPS24a (1.9).
Cited fact, not a target: full faithfulness (GPS24a Theorem 1.5).

**Checks.**
- For `Y` a point, the functor is the identity of `W(X, 𝔣)`.
- Swapping the factors intertwines the functors for `(X, Y)` and `(Y, X)`.
- The cotangent fibres of `T*[0, 1]` at interior points `q₁` and `q₂` are conic, and their product
  is the cotangent fibre of the sector with corners `T*([0, 1]²)` at `(q₁, q₂)`, with no
  perturbation.
- `L × K` for two conic branes is conic, since `Z_X + Z_Y` is tangent to it. A cylindrical but
  non-conic factor makes `L × K` non-cylindrical over (compact part of `L`) × (end of `K`), as in
  §3.4.
- Compact support of the primitives does not make `L × K` cylindrical. In `T*S¹ × T*S¹` let `L` be
  the graph `{p = −sin q}` of `d(cos q)`, a compact exact brane with primitive `cos q`, and `K` the
  cotangent fibre over `q = 0`, on which `λ` vanishes. At `((π/2, −1), (0, s))` the tangent space
  of `L × K` is spanned by `∂_(q₁)` and `∂_(p₂)`, while `Z_X + Z_Y = −∂_(p₁) + s ∂_(p₂)`, for every
  `s`; these points leave every compact set. For `s > 0`, rescaled by the Liouville flow to
  `p₂ = 1`, they are `((π/2, −1/s), (0, 1))`, so their classes in `∂∞(X × Y)` tend to a point of
  `𝔠_X × ∂∞K`, where the cylindrizing isotopy is supported.

*Needs:* §§3.4, 4.3, 6.1, 6.5; DGAInfinity §§2.3–2.5.

### Examples

The Künneth functor for cotangent fibres of `T*[0, 1]`, and stabilization by `(ℂ, {±∞})`.

### Dependencies

Layer 6; §§3.4, 4.3; DGAInfinity §§2.3–2.5.

## Layer 8: Lefschetz fibrations

### 8.1 Lefschetz fibrations, vanishing cycles and thimbles

*Exact model* (Sei01 §(2a)–(2b)). An **exact Morse fibration** over an oriented surface `S`,
possibly with boundary and not necessarily compact, is a proper map `π : E → S` with closed forms
`Ω = dΘ`, nondegenerate on fibres and trivial near the horizontal boundary, with finitely many
critical points, at most one in each fibre and none on `∂E`, near which `Ω` is Kähler for an
integrable complex structure `J₀` and `π` is holomorphic with nondegenerate second derivative.
Compactness of `S` is an assumption of particular constructions, such as Seidel's relative
invariants over a compact surface with boundary (Sei01 §(3a)), and not of the notion: the gluing of
those invariants produces an exact Morse fibration over a surface with marked boundary points
removed. Parallel transport along a vanishing path gives the **vanishing cycle**, a framed exact
Lagrangian sphere in a fibre; the **thimble** is the disc it sweeps out.

*Handle model* (GPS24a footnote 5; GiP17 Definitions 1.9, 6.3). Given a Liouville manifold `F`,
Weinstein in GiP17, and exact Lagrangian spheres `V₁, …, V_m ⊆ F`, the total space is obtained from
`F × D²`, or `F × ℂ_(Re≥0)`, by attaching critical Weinstein handles (§2.2) along Legendrian lifts
of the `V_j` placed at successive angles. The cocores of the handles are the thimbles. Cited fact:
for a Stein Lefschetz fibration `π : V → D²` (GiP17 Definition 1.4: a holomorphic map on a compact
complex manifold with corners, with finitely many nondegenerate critical points in the interior and
distinct critical values, and a `J`-convex function having the horizontal boundary as a regular
level set), the Weinstein domain of the smoothed total space is deformation equivalent to the handle
model on the Weinstein domain of a regular fibre `π⁻¹(p)`, with the vanishing cycles of a system of
disjoint paths from the critical values to `p` (GiP17 Proposition 6.2 and the paragraph after it).
GiP17 compares only Stein Lefschetz fibrations with the handle model; the exact Morse fibrations
above, holomorphic only near their critical points, are not among them. Prove that in the handle
model, for a point at infinity of the base away from the attaching angles, the fibre skeleton
`𝔠_F × {pt}` is a stop disjoint from the attaching Legendrians.

**Checks.**
- `π(z) = z²` on `ℂ` has fibre `{±√w}` and, over the path from `1` to `0`, vanishing cycle
  `{±1}`, a `0`-sphere, with thimble `[−1, 1]`.
- `π = Σ z_j²` on `ℂⁿ` has one critical point; its regular fibre `{Σ z_j² = 1}` is `T*S^(n−1)`,
  and its vanishing cycle is the real sphere `{x ∈ ℝⁿ : Σ x_j² = 1}`.
- The projection `F × D² → D²` has no critical points; in the handle model it is `m = 0`.

*Needs:* §§2.1–2.3, 4.1; DGFloer §6.2; ContactGeometry §5.3; CotangentLagrangian §2.2.

### 8.2 Fukaya–Seidel categories

For a Lefschetz fibration with total space `X̄`, fibre `F` and fibre skeleton `𝔠_F`, the
**Fukaya–Seidel category** is `W(X̄, 𝔣)` for the stop `𝔣` the fibre skeleton over one point at
infinity of the base (GPS24a footnote 4, Example 1.23, §8.6). Rival models:
- *thimble-like* (GPS24a Definition 8.19): for a proper codimension-`0` Liouville embedding
  `σ : F × ℂ_(Re≥0) ↪ E`, Lagrangians that agree outside a compact set with finitely many
  `L_θ × e^(iθ)ℝ_(≥0)`, wrapped by moving their angles in the positive direction. They give
  `FS(E, σ)`, and `FS(E, σ) ↪ W(E, 𝔣)` is fully faithful (GPS24a Proposition 8.20, cited);
- *directed* (Sei01 §(5b) for directed `A∞`-categories, §(6a) for the directed category of a
  configuration of vanishing cycles, there over the field `ℤ/2`): for a distinguished basis of
  vanishing cycles `(V₁, …, V_m)`, the directed `A∞`-category with `Hom(T_i, T_k) = CF(V_i, V_k)`
  for `i < k`, the ground ring for `i = k`, and `0` for `i > k`.

Cited fact: the thimbles generate (GPS24a Corollaries 1.17, 1.27).

**Checks.**
- For `π(z) = z²` on `ℂ` there is one thimble, with endomorphisms the ground ring in degree `0`.
- For `π(z) = z³ − 3z`, the critical values are `f(1) = −2` and `f(−1) = 2`. Over `0` the fibre is
  `{0, ±√3}`. Along the real paths to `−2` and `2` the vanishing cycles are `{0, √3}` and
  `{−√3, 0}`, which share one point. So one of the two `Hom` groups between the thimbles has rank
  one and the other vanishes: the directed `A₂` quiver.
- In the directed model `Hom(T_i, T_j) = 0` for `i > j`, the defining condition of Sei01 §(5b).

*Needs:* §§4.1, 6.5, 8.1; DGAInfinity §2.3; FukayaTheory Layer 9.

### Examples

`z²`, `Σ z_j²` and `z³ − 3z`, with their thimbles and directed categories.

### Dependencies

Layers 2, 4 and 6; DGFloer §6.2; DGAInfinity §2.3; FukayaTheory Layer 9; ContactGeometry §5.3;
CotangentLagrangian §2.2.

## Layer 9: Microsupport and microstalks

Throughout, `M` is a smooth manifold of dimension `n` without boundary, `k` a commutative ring and
`Sh(M)` the category of Conventions, item 6. Gui23 §1.1 explains why manifolds with boundary are
avoided: a sheaf on one is studied through its direct image to an open manifold.

### 9.1 Stalks and sections with supports

For a continuous map `f : N → M`, inverse image `f⁻¹` and direct image `Rf_*` on `Sh` are
EnhancedDerivedSheaves E1.4's *enhancedPullback* and *enhancedPushforward* for constant
coefficients, where inverse image is exact. The stalk is `F_x = x⁻¹F` for the inclusion of a point.
For a closed set `Z = M ∖ U`, with `j : U ↪ M`, put `RΓ_Z F = fib(F → Rj_* j⁻¹F)`, the fibre in the
stable category `Sh(M)` (E1.3, *enhancedDerived.isStable*). Gui23 §1.1 defines `RΓ_Z F = Rj_* j^! F`
for locally closed `Z`, with the excision triangle stated after (1.1.5); for closed `Z` and `Z′ = M`
the triangle gives the form above. Sheaves of `k`-modules are modules over
the constant ring sheaf through TopologicalSheafCohomology §0.1 (Tau Ceti
`TopCat.sheafModuleCatEquivLocallyConstant`, `TopCat.locallyConstantRingCatSheaf`).

Tau Ceti has sections with supports for a single sheaf `F` of `R`-modules on a topological space,
with `R` in the universe of the space. For an open `W` and a closed `S` it provides:
- the supported sections `Γ_S(W, F)` (`CategoryTheory.Sheaf.supportedSubmodule`) and their sheaf
  (`CategoryTheory.Sheaf.supportedSubmoduleSheaf`);
- `H_Sⁿ(W, F) = Extⁿ(Q_S(W), F)`, where `Q_S(W)` is the cokernel of `R_(W∖S) → R_W`
  (`CategoryTheory.Sheaf.supportedModuleH`);
- the identification of these groups with the right derived functors of `Γ_S(W, −)`
  (`CategoryTheory.Sheaf.rightDerivedSupportedSubmoduleSectionsIso`).

Hyperfunctions §0.1 builds supported cohomology on them for bounded-below complexes of sheaves of
complex vector spaces. Both are narrower than `RΓ_Z` on unbounded complexes, which microsupport
needs (§9.2). Prove:
- `RΓ_Z` is exact, `RΓ_M F = F`, `RΓ_∅ F = 0`, and `j⁻¹ RΓ_Z F = 0`.
- If `supp F ⊆ Z` then `RΓ_Z F = F`.
- `F = 0` exactly when every stalk vanishes. The cohomology sheaves of `F` have the stalks of `F`
  as stalks, since inverse image is exact.
- Agreement with Tau Ceti for a sheaf `F` of `k`-modules placed in degree `0`, an open `W` and a
  closed `Z`: `Hⁿ RΓ(W, RΓ_Z F) ≅ H_Zⁿ(W, F)`, naturally in `F`. In degree `0` both sides are
  `Γ_Z(W, F)`, and `H⁰(RΓ_Z F)` is Tau Ceti's sheaf of supported sections.
  - Route: both sides are right derived functors of `Γ_Z(W, −)` on sheaves. The right side is by
    Tau Ceti's derived identification above.
  - For the left side, `RΓ(W, RΓ_Z F)` is `fib(RΓ(W, F) → RΓ(W ∖ Z, F))` (E1.4). It takes short
    exact sequences of sheaves to fibre sequences.
  - On an injective sheaf `I`, which is flasque, `RΓ(W, RΓ_Z I)` is the kernel `Γ_Z(W, I)` of the
    surjection `I(W) → I(W ∖ Z)`, concentrated in degree `0`.

**Checks.**
- On `ℝ`, `(RΓ_({0}) k_ℝ)_0 = fib(k → k²) = k[−1]`, since the stalk of `Rj_* k` at `0` is the
  cohomology of a punctured interval, `k²` in degree `0`.
- On `ℝ`, `(RΓ_({x ≤ 0}) k_ℝ)_0 = fib(k → k) = 0`, while `(RΓ_({x ≤ 0}) k_((0,∞)))_0 =
  fib(0 → k) = k[−1]`, where `k_((0,∞))` is extension by zero from the open half-line.
- Agreement on `W = ℝ`, `Z = {0}`, `F = k_ℝ`. Here `H⁰(ℝ; k) = k → H⁰(ℝ ∖ 0; k) = k²` is the
  diagonal, and both spaces have no `H¹`. So `H_Z⁰ = 0`, `H_Z¹ = k²/k = k`, and `H_Zⁿ = 0` for
  `n ≥ 2`. In degree `0` this says `Γ_Z(ℝ, k_ℝ) = 0`: no nonzero locally constant function vanishes
  off `0`. The groups match the first Check: `RΓ_({0}) k_ℝ` is supported at `0`, so its sections
  over `ℝ` are its stalk `k[−1]`.

*Needs:* EnhancedDerivedSheaves E1.3, E1.4; TopologicalSheafCohomology §0.1; Hyperfunctions §0.1;
Tau Ceti `TopCat.sheafModuleCatEquivLocallyConstant`, `TopCat.locallyConstantRingCatSheaf`,
`CategoryTheory.Sheaf.supportedSubmodule`, `CategoryTheory.Sheaf.supportedSubmoduleSheaf`,
`CategoryTheory.Sheaf.supportedModuleH`,
`CategoryTheory.Sheaf.rightDerivedSupportedSubmoduleSectionsIso`.

### 9.2 Microsupport

The **microsupport** `SS(F) ⊆ T*M` of `F ∈ Sh(M)` is the closure of the set of `(x, ξ)` for which
some real `C¹` function `φ` with `dφ(x) = ξ` has `(RΓ_({φ ≥ φ(x)}) F)_x ≠ 0` (Gui23 Definition
1.2.1; KS90 Definition 5.1.2, uncertified). `ṠS(F)` is its part off the zero section, and its image
in `S*M` is the microsupport at infinity. GPS24b §4.3 states the definition with smooth test
functions and unbounded complexes, its footnote 8 recording that the bounded theory extends; Gui23
§1 states the unbounded case. Prove the properties Gui23 lists after Definition 1.2.1:
- `SS(F)` is closed and invariant under positive dilations;
- `SS(F) ∩ 0_M = π(SS(F)) = supp F`;
- for a triangle `F₁ → F₂ → F₃`, `SS(F_i) ⊆ SS(F_j) ∪ SS(F_k)` for `j ≠ k`.

**Checks.**
- `SS(k_M)` is the zero section (Gui23 Example 1.2.3 (i)).
- On `ℝ`, `SS(k_([0,∞))) = {(x, 0) : x ≥ 0} ∪ {(0, ξ) : ξ ≥ 0}`. With `φ = x`, the stalk is
  `(k_([0,∞)))_0 = k`; with `φ = −x` it is `fib(k → k) = 0`. This agrees with Gui23 Example 1.2.3
  (iii), where the closed set has inward conormals.
- On `ℝ`, `SS(k_((0,∞))) = {(x, 0) : x ≥ 0} ∪ {(0, ξ) : ξ ≤ 0}`, by §9.1's second Check with
  `φ = −x`: the open set has outward conormals, as GPS24b §4.3 states.
- `SS(F[1]) = SS(F)` and `SS(F ⊕ G) = SS(F) ∪ SS(G)`.

*Needs:* §9.1.

### 9.3 Sheaf categories with prescribed microsupport

For a closed conic `Λ ⊆ T*M`, `Sh_Λ(M) ⊆ Sh(M)` is the full subcategory on the `F` with
`SS(F) ⊆ Λ`. For `Λ ⊆ S*M` it is `Sh` of `0_M ∪ ℝ_(>0) · Λ`, the sheaves with microsupport at
infinity in `Λ` (Gui23 Notation 1.2.2; GPS24b §4.3; NS20 §6). Prove that `Sh_Λ(M)` is closed
under shifts, cones and retracts. Cited fact: it is closed under small limits and colimits (NS20
Remark 6.1).

**Checks.**
- `Sh_(T*M)(M) = Sh(M)`, and `Λ ⊆ Λ′` gives a full inclusion.
- For the empty subset of `T*M`, `Sh_∅(M) = 0`, since `supp F = π(SS(F))` and stalks detect zero
  (§9.1). For the empty subset of `S*M` the second convention gives `Sh_(0_M)(M)`, the next Check,
  which contains `k_M`; the two conventions differ exactly at `Λ = ∅`.
- `Sh_(0_M)(M)` consists of the objects whose cohomology sheaves are local systems (Gui23 Example
  1.2.3 (i)). The constant sheaf `k_M` is one; `k_([0,∞))` on `ℝ` is not, its microsupport
  containing `(0, 1)` (§9.2).

*Needs:* §9.2.

### 9.4 The inertia index of three Lagrangians

Let `(E, σ)` be a real symplectic vector space, Tau Ceti's `TauCeti.SymplecticForm` (alternating
and nondegenerate). For subspaces `λ₁, λ₂, λ₃`, define `inertiaForm σ λ₁ λ₂ λ₃`, the quadratic form
`q(x₁, x₂, x₃) = σ(x₁, x₂) + σ(x₂, x₃) + σ(x₃, x₁)` on `λ₁ × λ₂ × λ₃`, the diagonal of the bilinear
form `((x₁, x₂, x₃), (y₁, y₂, y₃)) ↦ σ(x₁, y₂) + σ(x₂, y₃) + σ(x₃, y₁)`. For Lagrangian `λ_i`, the
**inertia index** `τ(λ₁, λ₂, λ₃) = inertiaIndex σ λ₁ λ₂ λ₃` is its signature `sigPos q − sigNeg q`
(Gui23 (1.4.3); KS90 §A.3, uncertified). Signatures are Mathlib's `sigPos` and `sigNeg`, which at
the pin are declared outside the `QuadraticForm` namespace; Lagrangian subspaces are Tau Ceti's
`TauCeti.SymplecticForm.IsLagrangian`, `σ.orthogonal λ = λ`. Cited fact: the cocycle identity
`τ(λ₁, λ₂, λ₃) − τ(λ₂, λ₃, λ₄) + τ(λ₃, λ₄, λ₁) − τ(λ₄, λ₁, λ₂) = 0` (KS90 Theorem A.3.2,
uncertified; restated in Gui23 §10.6, in the proof of Lemma 10.6.1). Prove:
- `τ` is invariant under linear symplectic isomorphisms, additive under direct sums, and changes
  sign with `σ`.
- `τ` is alternating: exchanging two entries and relabelling the summands turns `q` into `−q`, and a
  cyclic permutation of the entries leaves `q` unchanged.
- `τ` vanishes when two entries agree. For `λ₁ = λ₃ = λ`, `q = σ(x₁ − x₃, x₂)`, a pairing between
  `λ` and `λ₂` plus a radical, of signature `0`; the other cases follow by alternation.
- For finite-dimensional `E` and Lagrangian `λ₁, λ₂, λ₃` with `λ₁` and `λ₃` transverse
  (complementary), `τ(λ₁, λ₂, λ₃)` is the signature of Tau Ceti's Leray form
  `LinearMap.BilinForm.lerayForm` of the triple (`inertiaIndex_eq_signature_lerayForm`). The Leray
  form is a quadratic form on the image of `λ₂` in `R^σ/R`, for the isotropic subspace
  `R = (λ₁ ∩ λ₂) + (λ₂ ∩ λ₃) + (λ₃ ∩ λ₁)`; when `λ₁` and `λ₃` are transverse, its value at the class
  of `y ∈ λ₂ ∩ R^σ` is `½σ(y, Ty)` with `Ty = −(projection of y to λ₁ along λ₃)`
  (`LinearMap.BilinForm.lerayForm_mk_eq_lerayGraphForm`). Route: writing `x₂ = a + c` with `a ∈ λ₁`
  and `c ∈ λ₃`, the substitution `x₁ ↦ x₁ − a`, `x₃ ↦ x₃ − c` turns `q` into
  `σ(x₃, x₁) + σ(a, c)`, a hyperbolic pairing of `λ₃` with `λ₁`, of signature `0`, plus
  `y ↦ σ(a, c) = 2 · ½σ(y, Ty)` on `λ₂`, whose radical `R ∩ λ₂` the reduction removes.
- For `dim E = 2n`, `τ(λ₁, λ₂, λ₃) ≡ n + dim(λ₁ ∩ λ₂) + dim(λ₂ ∩ λ₃) + dim(λ₃ ∩ λ₁)` mod `2`
  (`inertiaIndex_modEq`; KS90 §A.3, uncertified). The radical of `q` is the set of
  `(x₁, x₂, x₃)` with `x₂ − x₃ ∈ λ₁`,
  `x₃ − x₁ ∈ λ₂` and `x₁ − x₂ ∈ λ₃`, and `(a, b, c) ↦ (b + c, a + c, a + b)` maps
  `(λ₂ ∩ λ₃) ⊕ (λ₃ ∩ λ₁) ⊕ (λ₁ ∩ λ₂)` isomorphically onto it, with inverse
  `x ↦ ½(x₂ + x₃ − x₁, x₃ + x₁ − x₂, x₁ + x₂ − x₃)`. A signature is congruent mod `2` to the rank,
  which is `3n` minus the dimension of the radical by `QuadraticForm.sigPos_add_sigNeg_add_radical`.

**Checks** (with `σ = dξ ∧ dx` on `T*ℝ`, Conventions item 7; `λ₀ = ℝ∂_ξ` the fibre and `λ_h = ℝ∂_x`).
- For `φ = −x²/2`, the graph of `dφ` has tangent `ℝ(∂_x − ∂_ξ)`. With `x₁ = a∂_ξ`, `x₂ = b∂_x`,
  `x₃ = c(∂_x − ∂_ξ)`, `q = ab + bc − ca`, whose matrix has eigenvalues `½, ½, −1`. So
  `τ(λ₀, λ_h, λ_φ) = +1`. For `φ = +x²/2`, `q = ab − bc − ca`, with eigenvalues `1, −½, −½`, so
  `τ = −1`. In both cases `τ ≡ 1 = n` mod `2`, as the parity formula predicts for pairwise
  transverse lines.
- Leray comparison, with `σ(e₀, e₁) = 1`: for `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`, `q = ab − bc − ca` gives
  `τ = −1`, and the Leray form on `ℝe₁` is `c e₁ ↦ −c²/2`, of signature `−1`. For
  `(ℝe₀, ℝ(e₀ + e₁), ℝe₁)`, `τ = +1` by alternation, and the Leray form is `c(e₀ + e₁) ↦ c²/2`.
- With `−σ` in place of `σ` every value above changes sign.
- The cyclic order of the three terms is part of the definition. With `σ(x₁, x₃)` in place of
  `σ(x₃, x₁)`, the form of the first Check becomes `ab + bc + ca`, with eigenvalues `1, −½, −½`
  and signature `−1` instead of `+1`.

*Needs:* Mathlib `sigPos`, `sigNeg`, `QuadraticForm.sigPos_add_sigNeg_add_radical`,
`LinearMap.BilinMap.toQuadraticMap`; Tau Ceti `TauCeti.SymplecticForm`,
`TauCeti.SymplecticForm.IsLagrangian`, `TauCeti.SymplecticForm.orthogonal`,
`LinearMap.BilinForm.lerayForm`,
`LinearMap.BilinForm.lerayForm_mk_eq_lerayGraphForm`.

### 9.5 Microstalks

Let `Λ ⊆ T*M` be closed and conic, `p = (x, ξ) ∈ Λ` a point near which `Λ` is a smooth Lagrangian
submanifold, and `F ∈ Sh(M)` with `SS(F) ⊆ Λ` near `p`. A **test function** is a smooth `φ` with
`dφ(x) = ξ` whose graph `Λ_φ` is transverse to `Λ` at `p`. Put `λ₀(p) = T_p(T*_x M)`,
`d_p = dim(λ₀(p) ∩ T_pΛ)` and `τ_φ = τ(λ₀(p), T_pΛ, T_pΛ_φ)` (Gui23 (1.4.1)–(1.4.2)). The
**microstalk** computed with `φ` is

`μ_p(F) = (RΓ_({φ ≥ φ(x)}) F)_x [½(τ_φ + n − d_p)]`.

Cited fact, not a target: up to isomorphism `μ_p(F)` does not depend on the test function (KS90
Proposition 7.5.3, uncertified; Gui23 Proposition 1.4.1 for `Λ` a closed conic Lagrangian
submanifold of `T*M ∖ 0_M`, and the opening of Gui23 §10.5 for `Λ` a Lagrangian submanifold near `p`
only; GPS24b §4.4). Prove:
- The shift is an integer: `Λ_φ` is transverse to `λ₀(p)` and to `T_pΛ`, so the parity formula
  of §9.4 (`inertiaIndex_modEq`, applied in `T_p(T*M)` of dimension `2n`) gives
  `τ_φ ≡ n + d_p + 0 + 0` mod `2`.
- The normalization is compatible with the cited fact: for test functions `φ₀`, `φ₁` with
  `(RΓ_(φ₁) F)_x ≃ (RΓ_(φ₀) F)_x [½(τ_(φ₀) − τ_(φ₁))]`, the isomorphism of Gui23 Proposition 1.4.1,
  the microstalks computed with `φ₀` and with `φ₁` are isomorphic, since the shifts of the
  definition differ by `½(τ_(φ₁) − τ_(φ₀))`.
- At a point of the zero section where `Λ = 0_M` nearby, the microstalk computed with
  `φ = Σ x_i²/2`, in a chart centred at `x`, is `F_x`: `{φ ≥ φ(x)}` is a neighbourhood of `x`, so
  the stalk is `F_x`; `τ_φ = −n` by additivity and the `+x²/2` Check of §9.4; and `d_p = 0`.
- If `F` is pure at `p` with `(RΓ_(φ) F)_x ≃ L[d]`, Gui23 (1.4.4) defines its shift
  `s = d + ½n + ½τ_φ`, and `μ_p(F) ≃ L[s − ½ d_p]`.

GPS24b §4.4, (4.9), fixes the shift only "using the index"; Gui23 Definition 1.4.2 fixes no
microstalk. The normalization here is the one for which zero-section microstalks are stalks and
the constant sheaf of a closed submanifold has microstalk `k` in degree `0` at every conormal point.

**Checks.**
- `F = k_([0,∞))` at `p = (0, ξ)`, `ξ > 0`: near `p`, `Λ` is the fibre, so `d_p = 1` and
  `τ_φ = τ(λ₀, λ₀, ·) = 0` for `φ = ξx`. The shift is `0`, and `μ_p(F) = k` in degree `0`.
- `F = k_ℝ` at `p = (0, 0)`: `φ = −x²/2` gives `RΓ = k[−1]`, `τ = +1` and shift `1`; `φ = +x²/2`
  gives `RΓ = k`, `τ = −1` and shift `0`. Both give `μ_p = k`, the stalk.
- `F = k_N` for `N` of codimension `c ≥ 1`, at a conormal point, with Gui23 Example 1.4.5's
  `φ₀ = x_n + Σ_(i<n) x_i²`: `RΓ = k`. Splitting into coordinate planes, the `n − c` tangent
  directions contribute `−1` each and the normal directions `0`, so `τ = c − n`; `d_p = c`; the
  shift is `0` and `μ_p = k`. For `n = 2`, `c = 1` this is `τ(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x + 2∂_ξ)) +
  τ(ℝ∂_ξ, ℝ∂_ξ, ℝ∂_x) = −1 + 0`.
- `μ_p(F[1]) = μ_p(F)[1]`, and `μ_p(F) = 0` when `p ∉ SS(F)`.
- Dropping `d_p` breaks integrality. The shift `½(τ_φ + n)`, as in the shift of a pure sheaf of
  Gui23 (1.4.4), also gives stalks on the zero section, but for `k_([0,∞))` at `(0, 1)` it is
  `½(0 + 1) = ½`. So "stalks on the zero section" alone does not pin the normalization.
- Cited: `Sh_X(M) ⊆ Sh_(X∪Λ)(M)` is the kernel of the microstalks at the Lagrangian points of `Λ`,
  for `Λ` stratified by isotropic submanifolds in the sense of §1.5 (GPS24b Proposition 4.10);
  microstalks commute with colimits (GPS24b Lemma 4.9).

*Needs:* §§1.5, 9.1–9.4; CotangentLagrangian §1.2.

### Examples

Constant sheaves of closed half-lines, of open half-lines and of submanifolds, with their
microsupports and microstalks.

### Dependencies

§1.5; EnhancedDerivedSheaves E1.3–E1.4; TopologicalSheafCohomology §0.1; Hyperfunctions §0.1;
CotangentLagrangian §1.2; Mathlib signatures; Tau Ceti's Lagrangian subspaces and Leray form, and
its sections and cohomology with supports.

## Layer 10: Microsheaves

### 10.1 The Kashiwara–Schapira stack

For an open `Ω ⊆ T*M`, put `μsh^pre(Ω) = Sh(M)/Sh_(T*M ∖ Ω)(M)`, the Verdier quotient by the
objects microsupported off `Ω`, with restrictions induced by the inclusions of kernels (NS20 §6).
The quotient is the stable quotient of GeneralizedCohomology §2.11, the localization at the maps
whose cofibres lie in the subcategory, applied to `Sh(M)` as a small stable category of the next
universe. Since `Sh_(T*M∖Ω)(M)` is closed under limits and colimits, the quotient functor preserves
both (NS20 Remark 6.1, cited). The **Kashiwara–Schapira stack** `μsh` is the
sheafification of `μsh^pre` as a presheaf valued in `Cat∞` (Tau Ceti `SSet.catInfty`). That
sheafification on a small site is EnhancedDerivedSheaves E2.10 (Exact supplier contracts, below).
For `Λ ⊆ T*M`, `μsh_Λ ⊆ μsh` is the subsheaf of full subcategories on the objects microsupported in
`Λ`, and `m_Λ : Sh_Λ(M) → μsh_Λ(T*M)` is the canonical functor (NS20 §6; CKNS Definitions 4.4–4.5).
Prove:
- `μsh^pre` is a presheaf: for `Ω″ ⊆ Ω′ ⊆ Ω`, `Sh_(T*M∖Ω) ⊆ Sh_(T*M∖Ω′) ⊆ Sh_(T*M∖Ω″)`, and the
  induced functors compose coherently.
- `μsh` is pulled back from the conic topology on `T*M`, and off the zero section from a sheaf on
  `S*M`.

The 1-categorical stack of Gui23 Definition 10.1.1 is the homotopy-category shadow; Gui23 Remark
10.1.3 notes that it is only a stack of additive categories. It is not the definition here.

**Checks.**
- `μsh^pre(∅) = Sh(M)/Sh(M) = 0`, and the value of a `Cat∞`-valued sheaf on `∅` is terminal. The
  zero stable category is terminal in `Cat∞`, so the two agree.
- For `M` a point, `T*M` is a point, `Sh_∅ = 0` for the empty subset of `T*M` (§9.3), and
  `μsh(pt) = Sh(pt)`, the derived category of `k`.
- If `SS(F) ∩ Ω = ∅`, the image of `F` in `μsh^pre(Ω)` is zero.
- For `Ω` a small conic neighbourhood of `p`, the stalk `Sh(M)/{F : p ∉ SS(F)}` has
  `H⁰ Hom(F, G) = H⁰ μhom(F, G)_p` (Gui23 Theorem 1.3.8; KS90 Theorem 6.1.2, uncertified; cited).
- Stalks in `Pr^L` do not detect equivalences, the reason NS20 Remark 6.1 gives for sheafifying in
  `Cat∞` rather than in `Pr^L`. For the sheaf `U ↦ Sh(U)` on `M`, the `Pr^L` stalk at `x` consists
  of skyscrapers at `x`. The morphism to `U ↦ Sh(U^δ)`, where `U^δ` is `U` with the discrete
  topology, induced by pullback along `M^δ → M`, is therefore an isomorphism on `Pr^L` stalks. On
  global sections it is the
  functor `Sh(M) → ∏_(x∈M) Sh(pt)` taking all stalks, which is not an equivalence for `M = ℝ`
  (NS20 Remark 6.1).

*Needs:* §§9.2–9.3; EnhancedDerivedSheaves E0.5 and Layer E2, with E2.10 (`Cat∞`-valued sheaves and
their sheafification); GeneralizedCohomology §2.11; Tau Ceti `SSet.catInfty`.

### 10.2 Microsheaves on contact manifolds and Maslov data

Throughout, the coefficient category `C` is a stable compactly generated symmetric monoidal
∞-category (NS20 §10, opening). Let `V` be a co-oriented contact manifold with a stable
polarization `σ` of its contact distribution (§5.3). Embed `V` in the standard contact `ℝ^(2N+1)`,
an open contact subset of a cosphere bundle, with `N` large, and let `σ_ν` be a Lagrangian
subbundle of the symplectic normal bundle `ν_V` (§5.3) corresponding to `σ` under NS20 Lemma 9.1.
Identify a neighbourhood of `V` contactomorphically with a neighbourhood of the zero section of
`ν_V`, and thicken `V` to the preimage `V^σ` of the total space of `σ_ν`. Then
`μsh_(V;σ) = μsh_(V^σ)|_V`, and `μsh_(Λ,σ) ⊆ μsh_(V;σ)` is the subsheaf on objects microsupported
in `Λ` (NS20 §9.1, Definitions 9.2 and 9.4). Cited facts, not targets, on which this construction
rests:
- for `N` large, contact embeddings of `V` into `ℝ^(2N+1)` exist and form a space as highly
  connected as desired (NS20 §9.1, from Gromov's h-principle for contact embeddings);
- a neighbourhood of a contact submanifold is determined, up to a contactomorphism that is the
  identity on the submanifold, by its contact structure and its conformal symplectic normal bundle
  (Gei03 Theorem 2.32, stated there for compact submanifolds; NS20 §9.1 uses the identification for
  every `V`).

The **Picard space** `Pic(C)` is the core of the full subcategory of `⊗`-invertible objects of `C`,
a grouplike `E∞`-space under `⊗`. NS20 §10 (opening) takes the `C`-linear automorphisms of `C`
instead, which is the same space: a `C`-linear colimit-preserving endofunctor of `C` is
`X ↦ A ⊗ X`, with `A` its value on the unit. `Pic(C)` is essentially small. Since `C` is
presentable, it is `κ₀`-accessible for some regular cardinal `κ₀`: equivalent to `Ind_(κ₀)` of a
small ∞-category (HTT Definition 5.4.2.1, printed p. 423). So its unit `1` is the colimit of a
small `κ₀`-filtered diagram of `κ₀`-compact objects (HTT Corollary 5.3.5.4 and Proposition 5.3.5.5,
printed p. 404). Those objects are `κ`-compact for every regular `κ ≥ κ₀`, since `κ`-filtered
colimits are `κ₀`-filtered, so `1` is `κ`-compact once the diagram is also `κ`-small (HTT
Corollary 5.3.4.15, printed p. 401). Every invertible `L` is then `κ`-compact,
because `Map(L, −) ≃ Map(1, L⁻¹ ⊗ −)` and `L⁻¹ ⊗ −` is an equivalence. The `κ`-compact objects of
an accessible ∞-category form an essentially small full subcategory (HTT Remark 5.4.2.11, printed
p. 426; EnhancedDerivedSheaves E0.8). Its spectrum `pic(C)` is built in three steps. Pass
from the symmetric monoidal structure, a coCartesian fibration over `N(Fin_*)`, to the functor it
straightens to. Take cores and rectify to a strict functor on finite based sets, which is a very
special Γ-space (GeneralizedCohomology §2.11). Then apply the Γ-space machine
(GeneralizedCohomology §2.8). `BⁿPic(C)` is the `n`-th space of `pic(C)`. Then `π₀ Pic(C)` is the
group of invertible objects up to isomorphism, `π₁ Pic(C)` the units of the ring `π₀ End(1)`, and
`π_k Pic(C) = π_(k−1) End(1)` for `k ≥ 2`. Local systems of `C`-linear categories that are locally
`C` are torsors under `Pic(C)`, classified by maps to `BPic(C)`. Local systems of `C`-linear
2-categories that are locally `BC` are classified by maps to `B²Pic(C)` (NS20 §10.1 (23) and §10.4,
cited).

The **Maslov map** `μ_C : U/O → BPic(C)` classifies a `Pic(C)`-torsor over the stable Lagrangian
Grassmannian of §5.4. The torsor is formed by the local isomorphisms between the constant local
system with stalk `C` and the local system of microsheaves along the fibres (NS20 §10.1 (23)–(24),
which writes `M`). Cited facts, not targets:
- `μ_C` is a map of infinite loop spaces. It is the loop map of an `E∞` map
  `Bμ_C : B(U/O) → B²Pic(C)`, which is constructed on `BU` as a map of commutative monoids and
  descended to `B(U/O)` through the null-homotopy of its restriction to `BO` (NS20 Proposition 10.7,
  Corollary 10.9, Theorem 10.10 and Proposition 10.11, which writes `L`; CKNS Theorem 4.22).
- For a symmetric monoidal functor `C → D`, `μ_D` is `μ_C` followed by `Pic(C) → Pic(D)` (CKNS
  §4.5, before Theorem 4.26).

A **`C`-Maslov datum** on `V` is a null-homotopy of the composite
`V → BU → B(U/O) → B²Pic(C)` (NS20 Definition 10.16; CKNS Definition 4.23). The first map
classifies the contact distribution as a complex bundle (§5.4), the second is the projection of
§5.4 and the third is `Bμ_C`. The microsheaf category `μsh_(V,η)` of a datum `η` is NS20
Definition 10.18 and CKNS Definition 4.24, which rest on NS20 Theorem 10.17 and CKNS Theorem 4.22
(cited). Cited facts:
- The construction is independent of the embedding, and depends on `σ` only through its homotopy
  class (NS20 §9.1, after Remark 9.3).
- For contractible `V`, two `C`-Maslov data that induce the same `C`-grading give equivalent
  microsheaf categories, and the equivalence is canonical up to non-canonical natural
  transformation (CKNS Corollary 4.25). A `C`-grading is a null-homotopy of the composite to
  `B²π₀Pic(C)` (CKNS Definition 4.23).

Prove that a stable polarization determines a Maslov datum: compose its null-homotopy of
`V → BU → B(U/O)` (§5.4) with `Bμ_C`.

**Checks.**
- For `V = S*M` with the polarization by cosphere fibres, `μsh_(S*M, fibres)` agrees with §10.1's
  `μsh` (NS20 Remark 9.5, cited).
- Take `C` to be the derived category of `ℤ`. Then `Pic(C)` has `π₀ = ℤ`, generated by `ℤ[1]`,
  and `π₁ = ℤ/2 = {±1}`.
  - `Pic(C)` is `ℤ × B(ℤ/2)` as a space but not as an infinite loop space. The symmetry of
    `ℤ[1] ⊗ ℤ[1]` is `−1`, so the k-invariant, `Sq²` after reduction mod `2`, is nonzero (CKNS
    Remark 3.6 and Lemma A.1).
  - One delooping still splits as a space, since `H³(K(ℤ, 1); ℤ/2) = 0`. Two do not:
    `B²Pic(C)` has `π₂ = ℤ`, `π₃ = ℤ/2` and k-invariant `ι² mod 2 ≠ 0` in
    `H⁴(K(ℤ, 2); ℤ/2) = ℤ/2`. So `B²Pic(C)` is not `B²ℤ × B³(ℤ/2)`.
  - By CKNS Theorem 4.26, `Bμ_ℤ` identifies `τ_(≤3) B(U/O)` with `B²Pic(C)`. So a `ℤ`-Maslov
    datum is grading/orientation data in the sense of CKNS Definition 3.5: a grading together with
    a null-homotopy of the induced map to `B³(ℤ/2)`. A grading is a null-homotopy of the
    composite to `B²ℤ`. One exists if and only if `2c₁ = 0`, because `π₂ BU → π₂ B(U/O)` is
    multiplication by `2` (§5.4).
  - Given a grading, the null-homotopies to `B³(ℤ/2)` exist, because `Sq² : B(ℤ/2) → B³(ℤ/2)` is
    null as a map of spaces. They form a torsor under `H²(V; ℤ/2)`, as the background maps of
    §5.2 do. A choice of null-homotopy of `Sq²` identifies the two (CKNS Proposition A.3 and the
    paragraph after it). This is where the two strands meet.
- A polarization of the contact distribution gives a stable normal polarization (NS20 Lemma 9.1).

*Needs:* §§5.2–5.4, 10.1; ContactGeometry Layers 4–5; GeneralizedCohomology §§2.8, 2.11;
EnhancedDerivedSheaves E0.8.

### 10.3 Complex contact manifolds and complex microstalks

An **exact complex symplectic manifold** is a complex manifold `W` with a holomorphic `1`-form `λ`
for which `dλ` is holomorphic symplectic; its real structure is `Re λ` (CKNS Definition 2.1). A
**complex contact manifold** is a complex manifold `V` of complex dimension `2n − 1` with a
maximally non-integrable holomorphic hyperplane field `H` (CKNS Definition 2.3, which writes the
dimension as `2n + 1`; this roadmap follows the indexing of CKNS Definition 6.12). Its complex
symplectization is `Ṽ = (TV/H)^∨ ∖ 0`, a `ℂ^×`-bundle over `V` with the restriction of the canonical
holomorphic `1`-form (CKNS §2, after Definition 2.3). The **canonical grading/orientation datum** of
a stable quaternionic bundle `S → BSp` over a space `S` is the canonical null-homotopy of
`S → BSp → BU → B(U/O) → B(τ_(≤2)(U/O))` given by the `2`-connectedness of `Sp` (§5.4; CKNS Lemma
3.7 and Definition 3.8). Since `B(τ_(≤2)(U/O)) = τ_(≤3) B(U/O) ≃ B²Pic(ℤ)` (§10.2), it is a
`ℤ`-Maslov datum, and `μsh_W` is the microsheaf category for the canonical Maslov datum (CKNS
Theorem 1.1 and Corollary 1.2, cited). The **complex microstalk** at a point `p` near which the
support `L` is a conic complex Lagrangian is a functor `ω_p^(−1) : (μsh_L)_p → C` from the stalk at
`p` to the coefficient category that is an equivalence, well defined up to non-canonical invertible
natural transformation (CKNS Corollary 1.3).

**Checks.**
- `P*X` for a complex manifold `X` is a complex contact manifold whose symplectization is the
  complement of the zero section in the holomorphic cotangent bundle. For `X = ℂ`, `P*ℂ ≅ ℂ` has
  complex dimension `1 = 2n − 1` with `n = 1 = dim_ℂ X`.
- The real structure: CKNS Example 2.2 identifies `Ω_X` with `T*X` by
  `(x, y) ↦ (Re x, Im x, Re y, −Im y)`. For `n = 1`, `Re(y dx) = y₁ dx₁ − y₂ dx₂`, which is
  `p₁ dq₁ + p₂ dq₂` for `(q, p) = (x₁, x₂, y₁, −y₂)`. So the factor is `1`, with a conjugation in
  the second fibre coordinate.
- Normalization: at a point where the support is the conormal of a complex submanifold `N` of
  complex codimension `c`, `ω_p^(−1)(F) ≅ μ_p(F)[c] = μ_p(F)[½ d_p]` for every `F` in the stalk.
  CKNS Corollary 5.11 (cited) gives `ω_p^(−1)(A_N) ≅ A[c]` for every `A ∈ C`; since `ω_p^(−1)` is
  an equivalence, every object of the stalk is isomorphic to some `A_N`; and §9.5 gives
  `μ_p(A_N) = A`, real codimension `2c` making `d_p = 2c`. The shift agrees with perversity:
  `k_N[dim_ℂ N]` is perverse, CKNS Proposition 6.9 (cited) makes the conditions of Definitions 6.7
  and 6.8 agree, so `ω_p^(−1)(k_N[dim_ℂ N])[−dim_ℂ X]` lies in the heart, while §9.5 gives
  `μ_p(k_N[dim_ℂ N]) = k[dim_ℂ N]`.

*Needs:* §§5.4, 9.5, 10.2; Mathlib complex manifolds (`ModelWithCorners` over `ℂ`);
ContactGeometry §1.2.

### 10.4 Perverse microsheaves

Let `V` be a complex contact manifold of complex dimension `2n − 1`, `R` a commutative ring and
`C = Mod_R` with its standard t-structure. In `μsh_(Ṽ, ℂ-c)`, the objects whose support is a
complex analytic Lagrangian (CKNS Definition 1.4), put:
- `(μsh_(Ṽ,ℂ-c))^(≤0)`: the objects with `ω_p^(−1)F[−n] ∈ C^(≤0)` at every smooth point `p` of the
  support;
- `(μsh_(Ṽ,ℂ-c))^(≥0)`: the same with `C^(≥0)`.

**Perverse microsheaves** `Perv_V` are the objects in both, pushed forward to `V` (CKNS Definition
6.12). The general version uses a `(C, {C^(≤0), C^(≥0)})`-orientation datum (CKNS Definitions
6.15–6.16). CKNS footnote 6 explains the shift `[−n]` as matching perverse sheaves; CKNS Definition
1.4 states unshifted conditions on an exact complex symplectic manifold, a different normalization
that this roadmap does not use. Cited facts, not targets: the pair is a t-structure and `Perv_V` is
a sheaf of abelian categories (CKNS Theorems 6.13, 6.17); locally, `Perv` is the category of
perverse sheaves (CKNS Theorem 6.11 with Proposition 6.9). EtaleDualityAndPerverseSheaves §3.5
covers only the algebraic perverse t-structure and is not needed. Prove that restriction to an
open subset of `V` preserves perverse microsheaves, since the conditions are pointwise.

**Checks.**
- The skyscraper `k₀` on `ℂ` (`n = 1`): its microsupport near `p ∈ T*₀ℂ ∖ 0` is the fibre, `d_p = 2`
  and `μ_p(k₀) = k` (§9.5), so `ω_p^(−1)(k₀) = k[1]` and `ω_p^(−1)(k₀)[−1] = k` lies in the heart.
  So `k₀` gives a nonzero perverse microsheaf at the point of `P*ℂ` over `0`.
- `k₀[1]` is not perverse: `ω_p^(−1)(k₀[1])[−1] = k[1]` is not in `C^(≥0)`.
- `k_ℂ[1]` has microsupport the zero section, so it is zero in `μsh` of `T*ℂ ∖ 0`.
- For a line `N ⊂ ℂ²` (`n = 2`), `μ_p(k_N[1]) = k[1]`, so `ω_p^(−1)(k_N[1])[−2] = k`, in the heart,
  matching the perversity of `k_N[1]`.

*Needs:* §§9.5, 10.1–10.3; EtaleDualityAndPerverseSheaves §2.1.

### Examples

`k₀` and `k_ℂ[1]` on `ℂ`, a line in `ℂ²`, and the cosphere bundle with its fibre polarization.

### Dependencies

Layer 9, §§5.2–5.4; EnhancedDerivedSheaves E0.5, E0.8 and Layer E2, with E2.10 (`Cat∞`-valued
sheaves and their sheafification); GeneralizedCohomology §§2.8, 2.11; ContactGeometry §1.2 and
Layers 4–5; EtaleDualityAndPerverseSheaves §2.1.

## Downstream consumers

The research theorems that this vocabulary serves belong to research roadmaps that would consume
it; no roadmap of the repository states them:
- a roadmap on the microlocal Morse theory of wrapped Fukaya categories (GPS24b Theorem 1.1, the
  equivalence `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c` for a real-analytic `M` and a subanalytic closed
  isotropic `Λ ⊆ S*M`) would consume Layers 1–6 and 9–10, with §6.8 for `W(T*M, Λ)` when `M` is not
  compact, DGAInfinity §5.5 for `Perf` and EnhancedDerivedSheaves E0.8 for compact objects; its
  hypothesis that `Λ` be subanalytic lies outside this roadmap (Scope and ownership, below);
- a roadmap on sectorial descent (GPS24a Theorems 1.5, 1.10, 1.13, 1.20 and 1.35) would consume
  Layers 1–8;
- a roadmap on deformation quantization and perverse sheaves would consume §§10.1–10.4: GS26 §1 and
  §8.3 use the microsheaves of the complex symplectization and the perverse microsheaves of a
  complex contact manifold, as a sheaf of abelian categories, in the sense of this roadmap;
- a roadmap on the contact Hofer norm would consume §§1.1–1.2, 2.1, 2.3, 3.4 and 4.3, for Weinstein
  manifolds, open books and stabilizations `W × ℂ` (HS26 §§1, 2.3–2.4);
- a roadmap on sheaf quantization of Weinstein manifolds (NS20 Theorem 1.3) would consume
  §§10.1–10.2.

No roadmap of the repository consumes these sections.

## Scope and ownership

This roadmap owns the definitions of Layers 1–10 above at the generality stated there, with their
elementary theory. Tau Ceti already has Liouville domains, their completions, Liouville fields,
functions affine in the radial coordinate at infinity, exact Liouville embeddings, Lagrangian and
Legendrian embeddings, real polarizations, Morse functions and `A∞`-categories; this roadmap cites
them and states only the wider notions it needs (§§1.3, 3.2, 5.3), each with its comparison to the
library notion. Tau Ceti also describes the cylindrical end over the boundary of a fixed domain:
the flow-out bijection, the symplectization identity `Ψ*λ = eᵗ λ`, and the Liouville graphs of
functions on that boundary with the domains they bound. §1.2 cites these rather than restating
them, and keeps as targets only the passage to the orbit space `∂∞X`: sections, the converse
correspondence, and the diffeomorphism with the whole symplectization.

Stated by other roadmaps and cited above:
- DGFloer §6.2 owns the completion of an abstract Liouville domain, §6.0 Hamiltonian vector fields
  and §6.3 the cotangent bundle with Tau Ceti's sign.
- ContactGeometry owns the symplectization (§4.1), Liouville collars (§4.3), contact vector fields
  and Reeb flows (Layer 2), the Darboux theorem (§3.2), Legendrian submanifolds and their
  neighbourhoods (§§5.3–5.4), unit conormals (§5.6) and the interface between `ω = −dλ` and
  `ω = dλ` (§6.4).
- CotangentLagrangian owns the canonical forms (§1.2), exact Lagrangians (§2.2) and tangent-image
  predicates (§2.3).
- GeometricTopology §1.3 and CerfTheory §§3.1–3.2 own smooth handles, attaching and belt spheres and
  gradient-like fields; MorseTheory §§1.2 and 3.2 owns Morse functions and proper exhaustions;
  §2.2 here adds only the Liouville structure of a handle.
- HeegaardFloer §§4.1 and 5.1–5.2 owns almost complex structures, the cylindrical Liouville setting
  and the strip complex of a pair of exact Lagrangians; HamiltonianFloerOperations §2.2 owns
  perturbation data.
- FukayaTheory owns compact branes with relative spin structures (FK1.1), the domains and data of
  the compact Fukaya category (FK2.1, FK2.1a) and its continuation and derived categories (Layer
  9). §6.5 reduces to it for compact branes.
- DGAInfinity owns `A∞`-categories, functors, modules, twisted complexes and `A∞`-quotients
  (§§2.3–2.4, 5.2, 7.3).
- EnhancedDerivedSheaves owns `Cat∞` (E0.5), the enhanced derived category of a ringed site (E1.3)
  and its pullback and pushforward (E1.4); TopologicalSheafCohomology §0.1 owns the constant-ring
  adapter; GeneralizedCohomology §2.11 owns stable quotients.
- Hyperfunctions §0.1 owns supported cohomology for bounded-below complexes of sheaves of complex
  vector spaces, built on Tau Ceti's sections and `Ext` groups with supports of a single sheaf of
  modules, and Layer 3a owns conic sheaves, the Fourier–Sato transform and microfunctions. §9.1
  states sections with supports for unbounded complexes over any commutative ring, because
  microsupport needs them there, and agrees with Tau Ceti's groups on a single sheaf and with
  Hyperfunctions §0.1 on its complexes. Nothing here uses the Fourier–Sato transform.
- CharacteristicClasses §3.2 owns Chern and Stiefel–Whitney classes, and AlgebraicTopology §8.8c
  Eilenberg–MacLane models. TopologicalKTheory T1.6a owns the stable Grassmannians `BO` and `BU`,
  and CalibratedGeometry §5.2 the Lagrangian Grassmannian `U(n)/O(n)` of `ℂⁿ`.
  GeneralizedCohomology owns the stable category (§2.4), the Γ-space machine (§2.8), cores,
  straightening and symmetric monoidal ∞-categories (§2.11), `Sp(n)`, `BSp` and its stable form
  (§§4.0, 4.5) and connective `ko` and `ku` (§5.4); the complexification `c : ko → ku` is built in
  §5.4 above.
- EtaleDualityAndPerverseSheaves §2.1 owns hearts of t-structures. Its Layer 3 compares algebraic
  perverse categories and is not used.

`Cat∞`-valued sheaves on a small site and their sheafification belong to EnhancedDerivedSheaves,
beside its sheaves of spaces (E2.7): its section E2.10, at the end of Layer E2, states them (Exact
supplier contracts, below), and §10.1 cites it.

`A∞`-functors with two entries belong to DGAInfinity, beside its bimodules (§2.4): its §2.5, at the
end of Layer 2, states them (Exact supplier contracts, below), and §7.1 cites it.

The stable Lagrangian Grassmannian `U/O` and its delooping `B(U/O)` (§5.4) are stated here. So are
the Picard space `Pic(C)` of a stable symmetric monoidal ∞-category, its deloopings and the Maslov
map (§10.2). Maslov data are built from them. No roadmap states `B(U/O)` as the infinite loop space
of the cofibre of complexification `ko → ku`, nor `Pic(C)`, its deloopings or the Maslov map. The
Lagrangian Grassmannian `U(n)/O(n)` of each finite rank, whose colimit is `U/O`, is
CalibratedGeometry §5.2's.

Not owners of anything here: SymplecticFieldTheory has no sectors or stops; FourManifolds has
topological, `4`-dimensional Lefschetz fibrations; SpringerResolutionAndCharacteristicCycles has
characteristic cycles of D-modules, not microsupport; SchemeAndStackFoundations §1.18 stackifies
groupoid-valued prestacks only.

Subanalytic geometry is outside this roadmap. GPS24b Theorem 1.1 asks for a real-analytic `M` and a
subanalytic `Λ`, and no roadmap states subanalytic subsets of a real-analytic manifold:
RealAnalyticGeometry treats semianalytic sets and leaves subanalytic ones out of its scope, and
LogicAndDefinabilityInNumberTheory §6.3 states only the globally subanalytic subsets of `ℝⁿ`, as
the `ℝ_an`-definable sets. The roadmap that states that theorem would own them.

Cited remarks, never targets: the existence of the Floer operations (GPS20 Proposition 3.19;
GPS24a §2.5); independence of `W(X, 𝔣)` from its choices (GPS20 Proposition 3.39), and agreement of
the open-sector construction with it for sectors (GPS20 Proposition 3.43; GPS24a §12.3); the Künneth
embedding (GPS24a Theorem 1.5); the wrapping exact triangle (GPS24a Theorem 1.10); generation by
cocores and linking disks (GPS24a Theorem 1.13, Corollaries 1.17 and 1.27); stop removal as a
localization (GPS24a Theorem 1.20); sectorial descent (GPS24a Theorem 1.35); the independence of the
microstalk from the test function (KS90 Proposition 7.5.3; Gui23 Proposition 1.4.1); the comparison
of the two strands (GPS24b Theorem 1.1); sheaf quantization (NS20 Theorems 1.1 and 1.3); and the
perverse t-structure and its local identification (CKNS Theorems 6.11, 6.13 and 6.17). Each belongs
to one of the research roadmaps named under Downstream consumers, above.

## Exact supplier contracts

### From Mathlib

- `ModelWithCorners` (`Mathlib/Geometry/Manifold/IsManifold/Basic.lean`) and
  `ModelWithCorners.boundary` (`Mathlib/Geometry/Manifold/IsManifold/InteriorBoundary.lean`):
  manifolds with boundary and corners and their boundary points (§§3.1, 3.3); complex manifolds
  are those modelled over `ℂ` (§10.3).
- `IsCoveringMap` (`Mathlib/Topology/Covering/Basic.lean`): Maslov coverings (§5.1).
- `Matrix.unitaryGroup` and `Matrix.orthogonalGroup` (`Mathlib/LinearAlgebra/UnitaryGroup.lean`):
  the groups `U(n)` and `O(n)` whose colimits are `U` and `O` (§5.4).
- `sigPos`, `sigNeg` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`): the largest dimension
  of a subspace on which a quadratic form is positive (negative) definite. At the pin they are
  declared outside the `QuadraticForm` namespace. `QuadraticForm.sigPos_add_sigNeg_add_radical`:
  over an ordered field, in finite dimension, the two indices and the dimension of the radical add
  up to the dimension (§9.4). `LinearMap.BilinMap.toQuadraticMap`
  (`Mathlib/LinearAlgebra/QuadraticForm/Basic.lean`): the diagonal `x ↦ B(x, x)` of a bilinear form,
  which defines `inertiaForm` (§9.4).
- `Bundle.RiemannianBundle` and `IsContinuousRiemannianBundle`
  (`Mathlib/Topology/VectorBundle/Riemannian.lean`): a family of inner products on the tangent
  spaces, with no continuity condition, and the condition that it varies continuously (§2.1).
- `Manifold.IsImmersion` (`Mathlib/Geometry/Manifold/Immersion.lean`), `Manifold.IsSmoothEmbedding`
  (`Mathlib/Geometry/Manifold/SmoothEmbedding.lean`), `IsProperMap`
  (`Mathlib/Topology/Maps/Proper/Basic.lean`) and `mvfderiv`
  (`Mathlib/Geometry/Manifold/MFDeriv/NormedSpace.lean`), the differential of a real function on a
  manifold (§2.1).

### From Tau Ceti

- `TauCeti.IsLiouvilleDomain` (`TauCeti/Geometry/Symplectic/Liouville/Domain.lean`): a compact
  domain with `ω = dλ` nondegenerate and an outward Liouville field along the boundary.
- `TauCeti.IsLiouvilleCompletion`, `TauCeti.IsLiouvilleCompletion.existsUnique_flowOf_eq`
  (`Liouville/Completion.lean`): a complete Liouville field every trajectory of which enters the
  domain, and the cylindrical-end decomposition (§1.1).
- `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` (`Liouville/Ball.lean`): for a
  symplectic form on a real vector space and a positive radius, the space is the completion of the
  closed ball, so `ℂⁿ` is the completion of its closed unit ball (§1.1).
- `TauCeti.IsLiouvilleCompletion.bijOn_flowOf_Ioi_prod_frontier` (`Liouville/Completion.lean`) and
  `TauCeti.mpullback_globalFlow_uncurry_eq_symplectization` (`Liouville/Symplectization.lean`):
  the flow map is a bijection from `(0, ∞) × ∂X₀` onto `X ∖ X₀`, and pulls `λ` back to `eᵗ λ`;
  `TauCeti.IsLiouvilleDomain.preimage_flowOf` (`Liouville/Completion.lean`): for a complete
  Liouville field, flow images of a Liouville domain are Liouville domains (§1.2).
- `TauCeti.liouvilleGraph`, `TauCeti.mpullback_liouvilleGraph_apply`,
  `TauCeti.IsLiouvilleDomain.isClosedEmbedding_liouvilleGraph` and
  `TauCeti.IsLiouvilleCompletion.isContactForm_mpullback_liouvilleGraph`
  (`Liouville/Graph/Basic.lean`), and
  `TauCeti.IsLiouvilleCompletion.isLiouvilleDomain_setOf_liouvilleDomainFunction_le`
  (`Liouville/Graph/Domain.lean`): the Liouville graph `y ↦ φ_(log f(y))(y)` of a positive
  function on `∂X₀`, a closed embedding with `j_f*λ = f · ι*λ` a contact form, bounding a
  Liouville domain when `f > 1` (§1.2).
- `TauCeti.IsLiouvilleVectorField` (`Liouville/VectorField/Basic.lean`) and
  `TauCeti.IsContactType` (`Liouville/ContactType.lean`) (§§1.1–1.2).
- `TauCeti.IsLinearAtInfinity`, `TauCeti.liouvilleRadialCoordinate`
  (`Liouville/LinearAtInfinity.lean`): affine in the radial coordinate outside a compact set, the
  constant-slope case of §1.3.
- `TauCeti.IsExactLiouvilleEmbedding`, `TauCeti.isExactLiouvilleEmbedding_id`,
  `TauCeti.IsExactLiouvilleEmbedding.comp` (`Liouville/Embedding.lean`): the compact-domain case
  of §3.2.
- `TauCeti.SmoothTwoForm.hamiltonianVectorField` (`Hamiltonian/Manifold.lean`), with
  `ι_{X_H} ω = dH` (Conventions, item 2; §§1.3, 3.1).
- `TauCeti.CotangentBundle.symplecticForm` (`Cotangent/Bundle/Liouville.lean`), the form `−dλ` of
  the Liouville form, `dq ∧ dp` in charts (Conventions, item 3).
- `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianEmbedding`
  (`Lagrangian/Embedding/Basic.lean`), `TauCeti.SmoothTwoForm.IsNondegenerate.IsExactLagrangianMap`
  (`Lagrangian/Exact.lean`) and `TauCeti.IsLegendrianEmbedding`
  (`TauCeti/Geometry/Contact/Isotropic.lean`) (§§1.4–1.5, 6.1).
- `TauCeti.SmoothTwoForm.IsNondegenerate.IsRealPolarization` (`Polarization/Basic.lean`): an
  involutive Lagrangian distribution (§5.3).
- `TauCeti.TotallyRealLoop.maslovIndex` (`TauCeti/LinearAlgebra/TotallyReal/Maslov/Index.lean`)
  (§5.1).
- `TauCeti.SymplecticForm` (`AlmostComplex.lean`), `TauCeti.SymplecticForm.orthogonal` and
  `TauCeti.SymplecticForm.IsLagrangian` (`Lagrangian/Basic.lean`), `LinearMap.BilinForm.lerayForm`
  and `LinearMap.BilinForm.lerayForm_mk_eq_lerayGraphForm`
  (`TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Leray/Reduction.lean`): the Leray form of any
  triple of Lagrangians, on the image of the middle one in the symplectic normal space of the Leray
  radical, and its value in the transverse case (§9.4).
- `TauCeti.flowOf` (`TauCeti/Geometry/Manifold/Flow/Basic.lean`): the maximal flow of a vector
  field, the global flow when the field is complete (§§1.1, 2.1).
- `TauCeti.SmoothTwoForm.IsNondegenerate.IsIsotropicMap` (`Lagrangian/Manifold.lean`): a map whose
  tangent images are isotropic (§2.1).
- `TauCeti.IsMorse` (`TauCeti/Geometry/Manifold/Morse/Basic.lean`), `TauCeti.manifoldMorseIndex`
  (`Morse/Index.lean`) and `TauCeti.exists_isMorse_isProperMap_bddBelow`
  (`Morse/Generic/Strong.lean`, for σ-compact manifolds) (§2.1).
- `TauCeti.AInfinityCategory` (`TauCeti/CategoryTheory/AInfinity/Basic.lean`) and
  `TauCeti.AInfinityFunctor` (`AInfinity/Functor/Basic.lean`) (§§6.5, 6.7).
- `SSet.catInfty` (`TauCeti/AlgebraicTopology/Quasicategory/CatInfty.lean`) (§10.1).
- `TopCat.locallyConstantRingCatSheaf`, `TopCat.sheafModuleCatEquivLocallyConstant`
  (`TauCeti/Topology/Sheaves/LocallyConstant/Basic.lean`) (§9.1).
- `CategoryTheory.Sheaf.supportedSubmodule` and `CategoryTheory.Sheaf.supportedModuleH`
  (`SupportedCohomology/Module.lean`), `CategoryTheory.Sheaf.supportedSubmoduleSheaf`
  (`SupportedCohomology/Sections.lean`) and
  `CategoryTheory.Sheaf.rightDerivedSupportedSubmoduleSectionsIso`
  (`SupportedCohomology/Derived.lean`): for a sheaf `F` of `R`-modules on `X : TopCat.{u}` with
  `R : Type u`, the sections `Γ_S(W, F)` over an open `W` supported in a closed `S`, their sheaf,
  `Extⁿ(Q_S(W), F)` with `Q_S(W)` the cokernel of `R_(W∖S) → R_W`, and its identification with
  the right derived functors of `Γ_S(W, −)` (§9.1).
- `TauCeti.SymplecticForm.exists_compatible` (`TauCeti/Geometry/Symplectic/ExistsCompatible.lean`):
  a symplectic form on a finite-dimensional real vector space has a compatible complex structure
  (§5.4).

Files under `Liouville/`, `Hamiltonian/`, `Cotangent/`, `Lagrangian/`, `Polarization/` and
`AlmostComplex.lean` are in `TauCeti/Geometry/Symplectic/`; files under `SupportedCohomology/` are
in `TauCeti/Topology/Sheaves/`.

### From TauCetiRoadmap.DGFloer

§6.0 (Hamiltonian vector fields with `ι_{X_H} ω = dH`), §6.2 (Liouville domains and their
completion) and §6.3 (cotangent bundles). Used in Conventions and §§1.1, 1.3, 3.1, 3.5, 8.1.

### From TauCetiRoadmap.ContactGeometry

§1.2 (coorientations), Layer 2 with §2.2 (contact vector fields and their flows), §3.2 (Darboux),
Layer 4 with §§4.1 and 4.3 (symplectization, Liouville collars), Layer 5 with §§5.3, 5.4 and 5.6
(Legendrians, their neighbourhoods, unit conormals), and §6.4 (the `ω = −dλ` interface). Used in
Conventions and §§1.2–1.4, 2.2–2.3, 4.1, 5.3, 6.6, 8.1, 10.2–10.3.

### From TauCetiRoadmap.CotangentLagrangian

§1.2 (the Liouville and canonical forms), §2.2 (exact Lagrangians) and §2.3 (tangent-image
predicates). Used in Conventions and §§1.5, 5.1, 6.1, 8.1, 9.5.

### From TauCetiRoadmap.HeegaardFloer

§1.0a (stable manifolds of hyperbolic zeros), §4.1 (almost complex structures), §5.1 (the
cylindrical Liouville setting) and §5.2 (the strip complex and invariance). Used in §§2.1, 6.1–6.3.

### From TauCetiRoadmap.FukayaTheory

Conventions (the order of `A∞` inputs and the Hamiltonian sign), FK1.1 (compact branes with
relative spin structures), FK2.1 and FK2.1a (domains and Floer data) and Layer 9 (continuation and
derived Fukaya categories). Used in §§5.2, 6.2–6.3, 6.5, 8.2.

### From TauCetiRoadmap.HamiltonianFloerOperations

§2.2 (perturbation data and almost complex structures). Used in §6.2.

### From TauCetiRoadmap.DGAInfinity

§2.3 (`A∞`-categories and functors), §2.4 (modules and bimodules), §2.5 (`A∞`-functors with two
entries), §5.2 (twisted complexes, in which the cones of §6.5 live) and §7.3 (`A∞`-quotients). Used
in §§6.5, 6.7, 7.1, 8.2. Downstream consumers, above, also names §5.5 (perfect modules and compact
objects) for the `Perf` of GPS24b Theorem 1.1.

Assumed of §2.5, the section at the end of DGAInfinity Layer 2: for `A∞`-categories `A`, `B`, `C`,
an `A∞`-functor with two entries `F : A, B → C` is a map `Ob A × Ob B → Ob C` with multilinear
components `F^(k,l)`, `k + l ≥ 1`, on pairs of composable chains of `A` and `B`, of degree
`1 − k − l`, whose equations say that the induced map `Tᶜ(sA) ⊠ Tᶜ(sB) → Tᶜ(sC)` of coaugmented
bar coalgebras is a coalgebra map intertwining `b ⊗ 1 + 1 ⊗ b` with `b` (for one-object
categories, that is `A∞`-algebras, Lyu15 §0.25 and (0.10)); fixing an object of either entry
gives an `A∞`-functor of the other (§2.3), and on cohomology the two composites agree up to the
Koszul sign. §7.1 builds the Künneth functor as such a functor.

### From TauCetiRoadmap.MorseTheory

§1.2 (critical Hessians) and §3.2 (exhaustions). Used in §2.1.

### From TauCetiRoadmap.CerfTheory

§3.1 (gradient-like vector fields) and §3.2 (attaching and belt spheres). Used in §§2.1–2.2.

### From TauCetiRoadmap.GeometricTopology

§1.3 (gluing and handle attachment). Used in §§2.2, 3.5.

### From TauCetiRoadmap.CharacteristicClasses

§3.2 (Stiefel–Whitney and Chern classes). Used in §§5.1–5.2, 5.4.

### From TauCetiRoadmap.CalibratedGeometry

§5.2 (the unoriented quotient `U(n)/O(n)` and its identification with the Lagrangian subspaces of
`ℂⁿ` for the standard symplectic form). Used in §5.4.

### From TauCetiRoadmap.TopologicalKTheory

T1.6a (the stable Grassmannians `BO` and `BU` as colimits over the rank, with the classification
of bundles over paracompact Hausdorff bases). Used in §5.4.

### From TauCetiRoadmap.AlgebraicTopology

§8.8c (Eilenberg–MacLane models). Used in §§5.2, 5.4.

### From TauCetiRoadmap.EnhancedDerivedSheaves

E0.5 (`Cat∞`), E0.8 (`κ`-compact objects, accessible and presentable ∞-categories), E1.3 (the
enhanced derived category of a ringed site, stable), E1.4 (pullback and pushforward) and E2.10
(sheaves of ∞-categories and their sheafification). Used in Conventions and §§9.1, 10.1–10.2: §10.2
uses E0.8 for the essential smallness of `Pic(C)`. Downstream consumers, above, also names E0.8,
with `κ = ω`, for the compact objects of GPS24b Theorem 1.1.

Assumed of E2.10, the section at the end of EnhancedDerivedSheaves Layer E2: `Cat∞` is presentable,
by HTT Proposition A.3.7.6 (printed p. 911) applied to the marked categorical model of
GeneralizedCohomology §2.11, and so is `Fun(Cᵒᵖ, Cat∞)` for a small C (HTT Proposition 5.5.3.6,
printed p. 467); on a small site, `Cat∞`-valued sheaves (the value on an object is the limit of the
values over each covering sieve) form a full subcategory of `Cat∞`-valued presheaves whose inclusion
has a left adjoint, sheafification; on the open sets of a topological space the stalk at a point is
left adjoint to the skyscraper functor, skyscrapers are sheaves, and the unit of sheafification
induces equivalences on stalks. §10.1 sheafifies `μsh^pre` on the open sets of `T*M` with it, and
§10.3 takes stalks of `μsh`. No target here uses a criterion by which stalks detect equivalences of
`Cat∞`-valued sheaves.

### From TauCetiRoadmap.TopologicalSheafCohomology

§0.1 (sheaves of `k`-modules as modules over the constant ring sheaf). Used in Conventions and
§9.1.

### From TauCetiRoadmap.GeneralizedCohomology

§2.4 (the stable category of spectra, with cofibre sequences), §2.8 (Γ-spaces and the Ω-spectrum of
a very special Γ-space), §2.11 (cores, straightening, symmetric monoidal ∞-categories as
coCartesian fibrations over `N(Fin_*)`, rectification of diagrams, and the stable quotient `C/D` of
a small stable category by a full stable subcategory, with its universal property), §4.0 (`Sp(n)`,
connected and simply connected, its first-column fibration and `BSp(n)`), §4.5 (stable `BSp`) and
§5.4 (connective `ko` and `ku` from the skeletal bipermutative categories with endomorphisms `O(r)`
and `U(r)`, with zeroth spaces compared with `ℤ × BO` and `ℤ × BU`). Used in §§5.4, 10.1–10.2.

### From TauCetiRoadmap.Hyperfunctions

§0.1 (supported cohomology for bounded-below complexes, built on Tau Ceti's supported sections and
`Ext` groups), for the comparison in §9.1.

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

§2.1 (the heart of a t-structure is abelian). Used in §10.4.

## References

- [GPS20] S. Ganatra, J. Pardon, V. Shende, *Covariantly functorial wrapped Floer theory on
  Liouville sectors*, Publ. Math. IHÉS 131 (2020); arXiv:1706.03152.
- [GPS24a] S. Ganatra, J. Pardon, V. Shende, *Sectorial descent for wrapped Fukaya categories*,
  J. Amer. Math. Soc. 37 (2024); arXiv:1809.03427.
- [GPS24b] S. Ganatra, J. Pardon, V. Shende, *Microlocal Morse theory of wrapped Fukaya
  categories*, Ann. of Math. 199 (2024); arXiv:1809.08807.
- [Gui23] S. Guillermou, *Sheaves and symplectic geometry of cotangent bundles*,
  arXiv:1905.07341.
- [NS20] D. Nadler, V. Shende, *Sheaf quantization in Weinstein symplectic manifolds*,
  arXiv:2007.10154.
- [CKNS] L. Côté, C. Kuo, D. Nadler, V. Shende, *Perverse microsheaves*, Compositio Math. 162
  (2026); arXiv:2209.12998.
- [GS26] S. Gunningham, P. Safronov, *Deformation quantization and perverse sheaves*,
  Duke Math. J. 175 (2026); arXiv:2312.07595.
- [HS26] J. Hedicke, E. Shelukhin, *Non-orderability and the contact Hofer norm*,
  Duke Math. J. 175 (2026); arXiv:2411.19887.
- [Eli18] Y. Eliashberg, *Weinstein manifolds revisited*, Proc. Sympos. Pure Math. 99 (2018);
  arXiv:1707.03442.
- [GiP17] E. Giroux, J. Pardon, *Existence of Lefschetz fibrations on Stein and Weinstein
  domains*, Geom. Topol. 21 (2017); arXiv:1411.6176.
- [Sei00] P. Seidel, *Graded Lagrangian submanifolds*, Bull. Soc. Math. France 128 (2000);
  arXiv:math/9903049.
- [Sei01] P. Seidel, *Vanishing cycles and mutation*, European Congress of Mathematics (Barcelona,
  2000), Vol. II, Progr. Math. 202 (2001); arXiv:math/0007115.
- [Syl19] Z. Sylvan, *On partially wrapped Fukaya categories*, J. Topol. 12 (2019);
  arXiv:1604.02540.
- [AS10] M. Abouzaid, P. Seidel, *An open string analogue of Viterbo functoriality*, Geom. Topol.
  14 (2010); arXiv:0712.3177.
- [Lyu15] V. Lyubashenko, *A∞-morphisms with several entries*, Theory Appl. Categ. 30 (2015);
  arXiv:1205.6072.
- [KS90] M. Kashiwara, P. Schapira, *Sheaves on manifolds*, Grundlehren Math. Wiss. 292, Springer
  (1990).
- [HTT] J. Lurie, *Higher Topos Theory*, Ann. of Math. Stud. 170, Princeton University Press
  (2009); author PDF of 9 April 2017, <https://www.math.ias.edu/~lurie/papers/HTT.pdf>.
- [Gei03] H. Geiges, *Contact geometry*, in Handbook of Differential Geometry, vol. 2,
  North-Holland (2006), 315–382; cited in the numbering of arXiv:math/0307242v2.
