# Roadmap: geometric calculus of variations, a dictionary

**Summary.** Recent work on area-minimizing hypersurfaces modulo p, stable codimension-one
varifolds, min-max minimal hypersurfaces, nonuniformly elliptic Schauder theory, free-boundary
problems and knot energies states its main theorems in a shared vocabulary, and this roadmap is a
dictionary of it. It states each definition in the generality those theorems need, with the few
computed facts that show the formal definition is the intended one, and proves no theorem of the
papers. Its subjects are Almgren's multiple-valued functions (Q-points of ℝⁿ with Almgren's metric
G, Q-valued maps, their graphs, Sobolev classes and Dirichlet energy, Dir-minimizers, the frequency
function, and the special Q-points of the theory modulo 2Q); Almgren–Pitts min-max theory on a
closed Riemannian manifold (the 𝐅-metric, nonconcentration of mass, sweepouts, the volume
spectrum, widths, almost minimizing varifolds, min-max hypersurfaces and their Allen–Cahn
approximations); integral functionals with (p, q)-growth (local minimizers, relaxation, the
Lavrentiev gap, inner variations); and O'Hara's Möbius energy of a closed curve.

Four statements show what the definitions say.

1. **Q-valued maps.** A map from a set B ⊆ ℝ^m to the Q-points of ℝⁿ that is K-Lipschitz for G
   agrees on B with a C K-Lipschitz map on ℝ^m, C depending only on m and Q, and a map that is
   Lipschitz on an open set is strongly differentiable almost everywhere there. Listing the values
   in increasing order is an isometry of the Q-points of ℝ onto the cone a₁ ≤ ⋯ ≤ a_Q of ℝ^Q, and
   a map from a bounded open set into them is in W^(1,2) exactly when its ordered sheets are, its
   Dirichlet energy being the sum of theirs (4 for [[x]] + [[−x]] on (−1, 1)).
2. **Sweepouts.** On a closed connected Riemannian (n + 1)-manifold M, the boundary map from mod-2
   integral (n + 1)-currents onto mod-2 n-boundaries, with the flat topologies, is a two-sheeted
   covering with fibres {U, U + [[M]]}. The k-width ω_k(M), the least largest mass over
   k-sweepouts without concentration of mass (maps Φ with Φ*(λ̄ᵏ) ≠ 0 for the class λ̄ of that
   cover), is nondecreasing in k, scales as cⁿ when the metric is scaled by c², and
   ω₁(S^(n+1)) ≤ |Sⁿ| for the round sphere.
3. **Relaxation.** For a Carathéodory integrand F(x, z) ≥ 0 with (p, q)-growth, the relaxed
   functional ℱ̄ is at most ℱ on W^(1,p) ∩ W^(1,q); if F is convex in z, then ℱ ≤ ℱ̄ on W^(1,p),
   so the Lavrentiev gap ℱ̄ − ℱ is nonnegative, and it vanishes for F(z) = |z|^p and p = q.
4. **Inner variations.** For E(u) = ∫ F(Du) with F of class C¹ and u Lipschitz, the first inner
   variation along a vector field ξ is −∫ T : Dξ with T = F(Du) I − Duᵀ ∂F(Du), so u is stationary
   exactly when this energy–momentum tensor is divergence free; for λ, Q > 0 the function λx_n⁺
   is stationary for the Alt–Caffarelli energy ∫(|∇u|² + Q² 1_(u>0)) exactly when λ = Q.

GeometricCurrents supplies integral currents and cycle spaces modulo p, the varifold of a
current, and the constancy theorem and small fillings modulo p behind the double cover; Varifolds
the varifold carrier, its convergence and stationarity; PDE scalar Sobolev functions and traces;
GeometricMeasureTheory arclength, graph area and perimeter; and HarmonicMapsDictionary two-valued
sections of vector bundles, which are compared here with 2-points.

## How to read the build

Layer 1 below builds Q-points, special Q-points and Q-valued maps with their regularity classes,
Lipschitz extension and differentiability, homogeneity, graphs and graph currents. Layer 2 builds
Q-valued Sobolev maps, the Dirichlet energy, Dir-minimizers and the frequency function. Layer 3
builds the 𝐅-metric, nonconcentration of mass, the boundary double cover, cohomological sweepouts
and the volume spectrum. Layer 4 builds Almgren–Pitts homotopy classes and widths, almost
minimizing varifolds, the Allen–Cahn energy varifolds and min-max minimal hypersurfaces. Layer 5
builds integral functionals with (p, q)-growth and ellipticity, local minimizers, relaxation and
the Lavrentiev gap. Layer 6 builds inner variations and stationary and stable points. Layer 7
defines the Möbius energy. Layers 1–2, 3–4, 5–6 and 7 are four independent strands: none of them
needs a section of another strand.

## Conventions

- **Letters.** Each layer fixes its dimension letters as its sources do. In Layers 1–2 maps go
  from a subset Ω of ℝ^m (m ≥ 1) to ℝⁿ (n ≥ 1) and Q ≥ 1 is the number of values. In Layers 3–4,
  M is a Riemannian manifold of dimension n + 1 and n is the dimension of the cycles. In Layers
  5–6, Ω ⊆ ℝⁿ is open and maps take values in ℝ^N, N ≥ 1. ℝ^k is Mathlib's
  `EuclideanSpace ℝ (Fin k)`; a matrix space ℝ^(a×b) carries the Hilbert–Schmidt (Frobenius)
  inner product, and |A| denotes that norm. The headline statements of `Suggested.lean` admit
  also Q = 0 and m = 0 or n = 0, where they hold trivially, A_0 being a single point and ℝ⁰ a
  single point.
- **Q-points.** [[P]] is the Dirac mass at P ∈ ℝⁿ. A Q-point Σ_(i=1)^Q [[P_i]] is the multiset
  {P_1, …, P_Q}, an element of Mathlib's `Sym (EuclideanSpace ℝ (Fin n)) Q`. Witness: [[0]] + [[1]]
  and [[1]] + [[0]] are the same element of A₂(ℝ), at G-distance 0, while their ordered
  representatives (0, 1) and (1, 0) of ℝ² are √2 apart.
- **Differentiability of Q-valued maps.** Two notions are used and named apart (1.6):
  *differentiable* allows different linear parts at coinciding values; *strongly differentiable*,
  De Lellis–Spadaro's "differentiable" (Definition 1.9 of DeLellisSpadaro2011, Almgren's "strongly
  affine approximable" by its Remark 1.10), requires equal linear parts there. Witness:
  u(x) = [[x]] + [[−x]] on ℝ is differentiable at 0, with first jet [[(0, 1)]] + [[(0, −1)]], and
  not strongly differentiable there, since a common slope L gives
  `G(u(x), 2[[Lx]])² = 2x²(1 + L²)`.
- **Measures and Sobolev spaces.** Hᵏ is Mathlib's normalised Hausdorff measure
  `MeasureTheory.Measure.euclideanHausdorffMeasure`, Lebesgue measure on k-dimensional spaces.
  W^(1,p)(Ω) of a real function is Tau Ceti's `TauCeti.W1p` for Lebesgue measure (PDE §1.1),
  W^(1,p)_0 is `TauCeti.Wkp0` (PDE §1.2), the vector-valued local class W^(1,p)_loc(Ω; ℝ^N) is
  SobolevMapsBetweenManifolds §1.2's, and traces on bounded Lipschitz domains are PDE §1.6's.
  Energies take values in [0, ∞], integrals of nonnegative functions are lower Lebesgue integrals
  (Mathlib `MeasureTheory.lintegral`), and the infimum of the empty set is ∞.
- **Ambient of min-max.** In Layers 3–4, (M, g) is a closed (compact, boundaryless), connected,
  smooth Riemannian manifold of dimension n + 1 ≥ 2, not assumed orientable. 𝐈_k(M; ℤ/2) is
  GeometricCurrents §G4f's integral currents modulo 2 on M, with mass M(T) the mass modulo 2 and
  ‖T‖ the mass measure modulo 2 (GeometricCurrents §G4e), flat metric F(S − T)
  (GeometricCurrents §§G4c and G4e), associated varifold |T| (GeometricCurrents §G6.7), and cycle
  and boundary spaces Z_k(M; G) ⊇ B_k(M; G) with their flat topologies (GeometricCurrents §G4h),
  G = ℤ or ℤ/2. [[M]] ∈ 𝐈_(n+1)(M; ℤ/2) is the class of an integer-rectifiable current carried by M
  with multiplicity one (3.3). Witness: for a nondegenerate n-simplex σ in M, 2[[σ]] has mass 0
  modulo 2, while 3[[σ]] has the mass of σ.
- **The Grassmann bundle.** G_n(M) is Varifolds §1.2's bundle of n-planes, compact because M is.
  The 𝐅-metric on varifolds (3.2) is computed for a metric d on G_n(M) inducing its topology;
  when M is isometrically embedded in ℝ^L the standard choice is
  `d((x, P), (y, P′)) = |x − y| + ‖P − P′‖`, with P, P′ the orthogonal projections of ℝ^L onto the
  planes and ‖·‖ the operator norm. Witness: for unit Dirac varifolds at a, b ∈ G_n(M),
  𝐅(δ_a, δ_b) = min(2, d(a, b)).
- **Inner variations.** Ψ_t(x) = x + tξ(x) for ξ ∈ C_c^∞, and the inner variations are taken
  along u ∘ Ψ_t, as Chan–Fernández-Real–Figalli–Serra do (their (3.2)–(3.3)). The variant along
  u ∘ Ψ_t⁻¹, used by part of the literature, is named "the inner variation along Ψ_t⁻¹". Witness:
  for E(u) = ∫ u′² on an interval, the first inner variation is `∫ u′² ξ′` along u ∘ Ψ_t and
  `−∫ u′² ξ′` along u ∘ Ψ_t⁻¹.
- **Allen–Cahn constant.** For a double-well potential W (4.3), σ_W = ∫_(−1)^1 √(2W(s)) ds is
  the energy of the one-dimensional transition layer, and the energy varifolds are normalised by
  it. Guaraco's constant (Guaraco2018 Section 3.4) is ∫_(−1)^1 √(W(s)/2) ds = σ_W/2, and his varifold,
  written with it, is the same varifold. Witness: for W(u) = (1 − u²)²/4, σ_W = 2√2/3 and
  Guaraco's constant is √2/3.

## Layer 1: Q-points and Q-valued maps

### 1.1 The space of Q-points

For Q ≥ 1 and n ≥ 1, define A_Q(ℝⁿ) as the set of sums T = Σ_(i=1)^Q [[P_i]] of Q Dirac masses
at points P_i ∈ ℝⁿ, repetitions allowed: (ℝⁿ)^Q modulo the permutations of the factors, carried
by Mathlib `Sym`. For T = Σ_i [[P_i]] and S = Σ_i [[S_i]] put
`G(T, S) = min_σ (Σ_i |P_i − S_σ(i)|²)^{1/2}`, the minimum over the permutations σ of {1, …, Q},
`|T| = G(T, Q[[0]])`, the barycentre `η(T) = Q⁻¹ Σ_i P_i`, the translates
`T ⊕ a = Σ_i [[P_i + a]]` and `T ⊖ a = T ⊕ (−a)`, the support spt T = {P_1, …, P_Q}, and, for a
map F : ℝⁿ → ℝ^k, the image F(T) = Σ_i [[F(P_i)]] (DeLellisSpadaro2011 Definitions 0.1–0.2;
DeLellisHirschMarcheseStuvard2022 Definition 2.1 and the paragraph before Section 3).

The same formulas define A_Q(H) and its metric G for every normed additive group H in place of
ℝⁿ, the norm of H replacing the Euclidean one; ℝⁿ is the case the sources use, and the barycentre,
translates and images need H to be a real vector space, the splitting below an inner product. In
this form `qPoint` is the Q-point Σ_i [[v_i]] of a Q-tuple v of points of H, as an element of
Mathlib's `Sym H Q`, and `qDist` is G, the infimum of `(Σ_i ‖v_i − w_i‖²)^{1/2}` over the Q-tuples
v and w with Q-points T and S, a minimum since every tuple representing S is a permutation of a
fixed one. For H = ℝ, `sortedValues` lists the values of a Q-point in increasing order.

- G is a metric on A_Q(ℝⁿ), complete and separable, and G(T, S) is the least Euclidean distance
  in (ℝⁿ)^Q between representatives of T and S; the quotient map (ℝⁿ)^Q → A_Q(ℝⁿ) is 1-Lipschitz.
- |T|² = Σ_i |P_i|², and, splitting off the barycentre,
  `G(T, S)² = G(T ⊖ η(T), S ⊖ η(S))² + Q |η(T) − η(S)|²` and `|T|² = |T ⊖ η(T)|² + Q |η(T)|²`
  (DeLellisHirschMarcheseStuvard2022 (2.1)–(2.2)): for each matching σ the sum
  Σ_i |P_i − S_σ(i)|² splits so, the last term not depending on σ.
- For n = 1 listing the points in increasing order, a₁ ≤ ⋯ ≤ a_Q, is an isometric embedding of
  A_Q(ℝ) onto the closed cone {a₁ ≤ ⋯ ≤ a_Q} of ℝ^Q: for all T and S in A_Q(ℝ), G(T, S) is the
  Euclidean distance in ℝ^Q of their vectors of ordered values (`qDist_eq_dist_sortedValues`;
  MinterWickramasekera2024 Section 1.4), the monotone matching being optimal.
- If F : ℝⁿ → ℝ^k is Lipschitz, T ↦ F(T) is Lipschitz from A_Q(ℝⁿ) to A_Q(ℝ^k) with the same
  constant; translations and linear isometries act by isometries, and multiplication by t ∈ ℝ
  multiplies G by |t|.

**Checks.**

- A₁(ℝⁿ) = ℝⁿ with G the Euclidean distance, and |T|² = Σ_i |P_i|² for every Q.
- For a ≤ b and c ≤ d in ℝ, `G([[a]] + [[b]], [[c]] + [[d]])² = (a − c)² + (b − d)²`: the monotone
  matching is optimal, since `(a − d)² + (b − c)² − (a − c)² − (b − d)² = 2(b − a)(d − c) ≥ 0`.
- [[0]] + [[1]] and [[1]] + [[0]] are the same point of A₂(ℝ), at G-distance 0, though their
  ordered representatives are √2 apart.
- For T = [[0]] + [[2]] and S = 2[[1]] in A₂(ℝ), G(T, S)² = 2; both barycentres are 1, and the
  centred points [[−1]] + [[1]] and 2[[0]] are also at squared distance 2, as the splitting says.
- Non-example: the Hausdorff distance of the supports is not a metric on A_Q: in A₃(ℝ), the
  points 2[[0]] + [[1]] and [[0]] + 2[[1]] have the same support {0, 1} and are at G-distance 1.

*Needs:* Mathlib `Sym`, `Sym.ofVector`, `Multiset.sort`, `Equiv.Perm`, `EuclideanSpace`, `LipschitzWith`.

### 1.2 Special Q-points

The theory of area-minimizing currents modulo p = 2Q uses the space of special Q-points
𝒜_Q(ℝⁿ), the quotient of A_Q(ℝⁿ) × {1, −1} by the relation identifying (Q[[P]], 1) with
(Q[[P]], −1) for every P ∈ ℝⁿ. On A_Q(ℝⁿ) × {1, −1} define G_s((T, α), (S, β)) = G(T, S) when
α = β, and otherwise

`G_s((T, α), (S, β))² = |T ⊖ η(T)|² + |S ⊖ η(S)|² + Q |η(T) − η(S)|²`,

which is `G(T, Q[[η(T)]])² + G(S, Q[[η(S)]])² + G(Q[[η(T)]], Q[[η(S)]])²`. Then G_s is a
pseudometric whose zero-distance relation is the identification above, and 𝒜_Q(ℝⁿ) carries the
quotient metric, whose topology is the quotient topology (DeLellisHirschMarcheseStuvard2022
Definition 2.2, (2.3)–(2.6) and Remark 2.3; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3). Write
η(T, ε) = η(T), |(T, ε)| = G_s((T, ε), Q[[0]]) = |T|, and t·(T, ε) = (t·T, ε) for t > 0, which keeps
the sign.

- For each sign ε the map T ↦ (T, ε) is an isometry of A_Q(ℝⁿ) into 𝒜_Q(ℝⁿ)
  (DeLellisHirschMarcheseStuvard2022 Remark 2.3).
- Let Å_Q(ℝⁿ) be the Q-points of barycentre 0 and Å₂ the pairs (A, B) of them with
  min(|A|, |B|) = 0, with the product metric. The map ι sending (T, 1) to
  (T ⊖ η(T), Q[[0]], η(T)) and (T, −1) to (Q[[0]], T ⊖ η(T), η(T)) is an isometry of 𝒜_Q(ℝⁿ) onto
  Å₂ × ℝⁿ, the last factor with the distance √Q|x − y| (DeLellisHirschMarcheseStuvard2022
  Definition 2.4 and Proposition 2.6).
- The barycentre is Q^(−1/2)-Lipschitz on 𝒜_Q(ℝⁿ), and the positive and negative parts
  (T, ε) ↦ T⁺, T⁻, where T^ε = T and T^(−ε) = Q[[η(T)]], are 1-Lipschitz into A_Q(ℝⁿ)
  (DeLellisHirschMarcheseStuvard2022 Corollary 2.8, pointwise).

**Checks.**

- For a > 0 and S = [[a]] + [[−a]] ∈ A₂(ℝ), the special 2-points (S, 1) and (S, −1) are at
  G_s-distance 2a (G_s² = 2a² + 2a² + 0), although their underlying 2-point is the same, while
  (2[[P]], 1) = (2[[P]], −1) for every P.
- The identification is consistent: `G_s((Q[[P]], 1), (S, −1)) = G(Q[[P]], S)`, the cross formula
  giving `0 + |S ⊖ η(S)|² + Q|P − η(S)|²`, which is G(Q[[P]], S)² by the splitting of 1.1.
- Non-example: gluing the two copies with the distance G(T, S) across signs makes every (S, 1) and
  (S, −1) coincide and gives back A_Q(ℝⁿ); the cross formula is what keeps (S, 1) and (S, −1)
  apart when S is not collapsed.

*Needs:* §1.1.

### 1.3 Q-valued maps

Let Ω ⊆ ℝ^m be Lebesgue measurable. A Q-valued map on Ω is a map f : Ω → A_Q(ℝⁿ), and a special
Q-valued map one into 𝒜_Q(ℝⁿ). It is measurable, continuous, Lipschitz or α-Hölder (0 < α ≤ 1)
when it is so for G, respectively G_s (DeLellisSpadaro2011, Introduction, paragraph on Q-valued
functions). A selection of f is a family of measurable f_i : Ω → ℝⁿ with f = Σ_i [[f_i]]; for
n = 1 the ordered selection f₁ ≤ ⋯ ≤ f_Q is canonical (MinterWickramasekera2024 Section 1.4). The
multivalued graph of f is the set `{(x, y) : x ∈ Ω, y ∈ spt f(x)} = ⋃_i graph f_i ⊆ Ω × ℝⁿ`, which
does not depend on the selection. Maps into A_Q(ℝ^(1×m)) record Q-tuples of derivatives, as the
differential of a real Q-valued map does (1.6). For Lipschitz f on an open Ω the multivalued
graph carries, with multiplicities, the integer-rectifiable m-current of locally finite mass of
1.8; finite global mass and a boundary current need more (a bounded Ω with Lipschitz boundary, as
in 1.8). Prove:

- *Measurable selection.* A measurable f on a measurable B ⊆ ℝ^m has measurable f₁, …, f_Q with
  f = Σ_i [[f_i]] almost everywhere on B (DeLellisSpadaro2011 Proposition 0.4; route: induction on
  Q, DeLellisSpadaro2011 Section 1.1.1).
- *Ordered sheets.* For n = 1 each ordered sheet is a 1-Lipschitz function of the value (1.1), so
  the f_i are measurable, continuous, Lipschitz or α-Hölder whenever f is, with Lip(f_i) ≤ Lip(f).
- *Splitting.* If f = Σ_i [[f_i]] is Lipschitz on B and |f_i(x₀) − f_j(x₀)| > 3(Q − 1) Lip(f) diam B
  for some x₀ ∈ B and i, j, then f = [[f_K]] + [[f_L]] for Lipschitz K- and L-valued maps,
  K + L = Q, with Lipschitz constants at most Lip(f) and disjoint supports at every point
  (DeLellisSpadaro2011 Proposition 1.6).
- *Decomposition.* If f is Lipschitz on a measurable M ⊆ ℝ^m, then M splits into countably many
  disjoint bounded measurable pieces M_k, on each of which f = Σ_i [[f_i^k]] for maps
  f_i^k : M_k → ℝⁿ with Lip(f_i^k) ≤ Lip(f), any two of which either agree everywhere on M_k or
  take different values at every point of M_k (DeLellisSpadaro2015 Lemma 1.1 (a)–(b); route:
  induction on Q through the splitting above).
- *Lipschitz extension.* For all m and Q there is a constant C = C(m, Q), the same for every n,
  such that every map f from a set B ⊆ ℝ^m to A_Q(ℝⁿ) that is K-Lipschitz for G on B (K ≥ 0)
  agrees on B with a C K-Lipschitz map f̄ : ℝ^m → A_Q(ℝⁿ), which, when B is nonempty, satisfies
  moreover `G(f̄(x), Q[[P]]) ≤ C M` for every x ∈ ℝ^m, every P ∈ ℝⁿ and every M with
  G(f, Q[[P]]) ≤ M on B (`exists_qLipschitz_extension`; DeLellisSpadaro2011 Theorem 1.7, whose
  (1.8) is the last bound for bounded f). The nonemptiness is needed: for B = ∅ the hypothesis
  holds with M = 0 for every P, and no map equals Q[[P]] for two different P. Route: the homotopy
  lemma on cubes, DeLellisSpadaro2011 Lemma 1.8, and induction on the skeleta of a Whitney
  decomposition of the complement of B; for Q = 1 the cone extension (1.10) in the proof of that
  lemma applies as it stands, a single sheet never splitting, with constants that do not depend
  on n, so Kirszbraun's theorem is not needed; extending the n components separately, as Mathlib
  `LipschitzOnWith.extend_real` does for each, gives only the constant √n Lip(f) and no sup
  bound, as the last Check shows.

**Checks.**

- For Lipschitz f₁, …, f_Q : Ω → ℝⁿ, Σ_i [[f_i]] is Lipschitz with constant at most
  (Σ_i Lip(f_i)²)^(1/2): `G(f(x), f(y)) ≤ (Σ_i |f_i(x) − f_i(y)|²)^{1/2}`.
- z ↦ [[√z]] + [[−√z]] on ℂ is a continuous 2-valued function with no continuous decomposition
  into two single-valued branches on any neighbourhood of 0: going once around 0 exchanges the
  branches.
- For n = 1 the ordered branches of a Lipschitz f satisfy Lip(f_i) ≤ Lip(f), by the monotone
  matching of 1.1; for f = [[x]] + [[−x]] they are −|x| and |x|, Lipschitz with constant 1 and not
  differentiable at 0, while the unordered branches x and −x are smooth.
- The constant of the Lipschitz extension does not depend on n, which extension component by
  component does not give: for Q = 1, B = {0, 1, …, n} ⊆ ℝ and f(k) = e₁ + ⋯ + e_k ∈ ℝⁿ,
  |f(k) − f(j)| = |k − j|^(1/2), so Lip(f) = 1, and each component 1_(k ≥ i) is 1-Lipschitz on B;
  the extensions g_i(x) = min_k (f_i(k) + |x − k|) have slope ±1 almost everywhere on every
  interval (k − 1, k), so |g′| = √n almost everywhere there, and g(x) = |x|(1, …, 1) for x < 0 is
  unbounded although sup_B |f| = √n.

*Needs:* §§1.1 and 1.2; Mathlib `LipschitzWith`, `HolderWith`, `Measurable`.

### 1.4 Two-valued sections and 2-points

Two-valued sections of a real vector bundle E → M with a fibre metric, the fibre distance
d([a], [b]) = min(|a − b|, |a + b|) on E/±1, their norm |[a]| = |a| and their sign cover over the
complement of the zero set are HarmonicMapsDictionary §7.1's. This section states their comparison
with 2-points. For the trivial bundle Ω × ℝⁿ over an open Ω ⊆ ℝ^m, the map
[a] ↦ [[a]] + [[−a]] from ℝⁿ/±1 to A₂(ℝⁿ) is injective with image the 2-points of barycentre 0,
and

`G([[a]] + [[−a]], [[b]] + [[−b]]) = √2 · d([a], [b])`,

the two matchings giving 2|a − b|² and 2|a + b|². So a two-valued section of the trivial bundle
is the same as a 2-valued map f with η ∘ f = 0, continuous, Lipschitz or Hölder for d exactly when
f is so for G, the constants changing by the factor √2; its norm is |f|/√2.

**Checks.**

- Under [a] ↦ [[a]] + [[−a]], G({v, −v}, {w, −w}) = √2 · d(±v, ±w), by the two matchings above.
- On S¹ = ℝ/2πℤ, θ ↦ ±(cos(θ/2), sin(θ/2)) is a continuous nowhere-zero two-valued section of the
  trivial plane bundle whose sign system is the nontrivial (Möbius) local system, so it is not ±s
  for a continuous single-valued s; its 2-valued map is θ ↦ [[e^(iθ/2)]] + [[−e^(iθ/2)]], the
  square-root map of 1.3 restricted to the unit circle.
- Every single-valued section s gives the two-valued section ±s, with trivial sign system on the
  complement of its zeros, and the 2-valued map [[s]] + [[−s]].

*Needs:* §1.1; HarmonicMapsDictionary §7.1; Mathlib `IsCoveringMap`.

### 1.5 Homogeneous Q-valued maps

Let Ω ⊆ ℝ^m be star-shaped about 0 and u : Ω → A_Q(ℝⁿ), or into 𝒜_Q(ℝⁿ). For α ≥ 0, u is
α-homogeneous if u(ty) = t^α · u(y) whenever t > 0 and y, ty ∈ Ω, where
t^α · Σ_i [[a_i]] = Σ_i [[t^α a_i]] acts on every sheet and keeps the sign of a special Q-point;
u is α-homogeneous about x if y ↦ u(x + y) is α-homogeneous on Ω − x (DeLellisSpadaro2011
Corollary 3.16 and Remark 3.17; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3, property (iv) of the
frequency function).

- On a ball B_R about 0, u is α-homogeneous exactly when, for one (equivalently every) 0 < r < R,
  u(y) = (|y|/r)^α · u(r y/|y|) for 0 < |y| < R, and moreover u(0) = Q[[0]] when α > 0 (take
  t = |y|/r; compare DeLellisSpadaro2011 Corollary 3.16, (3.41), where the map is
  Dir-minimizing and so continuous at 0). The condition at 0 is needed: Σ_i [[L_i y]] off 0, with
  the value Q[[e]], e ≠ 0, at 0, satisfies the formula for y ≠ 0 and is not 1-homogeneous.
- Homogeneity is preserved by linear maps of ℝⁿ applied sheetwise and by restriction to
  star-shaped subdomains; for α > 0 it is not preserved by translations T ↦ T ⊕ a of the target,
  a ≠ 0, by the third Check.

**Checks.**

- u(z) = Σ_(w² = z) [[w]] on the unit disc of ℂ is ½-homogeneous: the square roots of tz are √t
  times those of z. In the form of the first bullet with r = 1/4, (4|z|)^(1/2) times the square
  roots of z/(4|z|) are the square roots of z, and u(0) = 2[[0]].
- Σ_i [[L_i x]] with linear maps L_i is 1-homogeneous, and every constant Q[[a]] is 0-homogeneous.
- An α-homogeneous map with α > 0 and 0 ∈ Ω has u(0) = Q[[0]], since u(0) = t^α · u(0) for every
  t > 0; for a special map the same argument gives u(0) = (Q[[0]], ±1), which is one point.
- u is α-homogeneous exactly when it equals its rescalings ρ^(−α) · u(ρ ·) for all ρ > 0, on the
  points y with y, ρy ∈ Ω.

*Needs:* §§1.1, 1.2 and 1.3.

### 1.6 Differentiable Q-valued maps

Let Ω ⊆ ℝ^m be open and u : Ω → A_Q(ℝⁿ). Then u is *differentiable* at x if there are linear maps
L₁, …, L_Q : ℝ^m → ℝⁿ, matched with an ordering u(x) = Σ_j [[u_j(x)]] of the values, such that

`G(u(x + h), Σ_j [[u_j(x) + L_j h]]) = o(|h|)` as h → 0;

the differential is the unordered collection Σ_j [[L_j]] matched with the values, recorded as the
first jet `Ju(x) = Σ_j [[(u_j(x), L_j)]] ∈ A_Q(ℝⁿ × ℝ^{n×m})`, and different linear parts are
allowed at coinciding values. u is C¹ (C^(1,α)) if it is differentiable at every point and
x ↦ Ju(x) is continuous (locally α-Hölder) for the metric G of A_Q(ℝⁿ × ℝ^(n×m)). The maps
MinterWickramasekera2024 calls C¹ in the classical sense (Remark (2) after Definition 1.3) are
compared with this notion in 1.10, which proves that they are C¹ here. Further, u is *strongly
differentiable* at x if moreover L_i = L_j whenever
u_i(x) = u_j(x) (DeLellisSpadaro2011 Definition 1.9, where it is called differentiable, and
Remark 1.10), and u is
*approximately strongly differentiable* at x if its restriction to a measurable set of density one
at x is strongly differentiable at x (DeLellisSpadaro2011 Definition 2.6); the approximate
differential does not depend on the set. Strong differentiability reads the same for a map from
an open subset of a real normed space E to A_Q(H) for a real normed space H, which is the form
`IsQStronglyDifferentiableAt` takes: there are an ordering u(x) = Σ_j [[v_j]] of the values and
continuous linear maps L_j : E → H with L_i = L_j whenever v_i = v_j and
`G(u(x + h), Σ_j [[v_j + L_j h]]) = o(‖h‖)`. Prove:

- The first jet is determined by u: two jets satisfying the definition at x are equal (for each
  direction h the values of the L_j on h within a block of coinciding values are the blow-up limit
  of u along h, and the multiset of linear maps of a block is determined by its values on all h,
  by unique factorisation of the polynomial ∏_j (s − ⟨ζ, L_j h⟩) in s, ζ and h).
- Strongly differentiable implies differentiable with the same jet; at a point where the Q values
  are distinct the two notions coincide.
- If u = Σ_i [[u_i]] with each u_i differentiable at x, then u is differentiable at x with jet
  Σ_i [[(u_i(x), Du_i(x))]], and strongly differentiable when moreover Du_i(x) = Du_j(x) whenever
  u_i(x) = u_j(x).
- *Rademacher.* If Ω ⊆ ℝ^m is open and u : Ω → A_Q(ℝⁿ) is K-Lipschitz for G on Ω, then u is
  strongly differentiable at almost every point of Ω (`ae_isQStronglyDifferentiableAt`;
  DeLellisSpadaro2011 Theorem 1.13; route: induction on Q through the splitting of 1.3, the case
  Q = 1 being Mathlib `LipschitzOnWith.ae_differentiableWithinAt`, a derivative within the open Ω
  being a derivative). With the decomposition of 1.3, the
  differential is Σ_i [[Df_i^k]] almost everywhere on each piece M_k (DeLellisSpadaro2015
  Lemma 1.1 (c)).

**Checks.**

- For Q = 1 both notions are Fréchet differentiability (Mathlib `HasFDerivAt`).
- u(x) = [[x]] + [[−x]] on ℝ is differentiable at 0 with differential [[1]] + [[−1]] at the double
  value 2[[0]], and u is C¹, its jet [[(x, 1)]] + [[(−x, −1)]] being continuous.
- [[|x|]] + [[−|x|]] is the same Q-valued map, hence differentiable at 0, although its ordered
  sheets ±|x| are not.
- [[x]] + [[−x]] is not strongly differentiable at 0: a common slope L gives
  G(u(x), 2[[Lx]])² = 2x²(1 + L²), which is not o(x²). Its first jet is unique: slopes {a, b} with
  G(u(h), [[ah]] + [[bh]]) = o(|h|) must be {1, −1}.
- Σ_(w² = z) [[w]] is not differentiable at 0, since G(u(h), 2[[0]]) = √2 |h|^(1/2), while
  G(2[[0]], [[L₁h]] + [[L₂h]]) is O(|h|).

*Needs:* §§1.1 and 1.3; Mathlib `HasFDerivAt`, `Asymptotics.IsLittleO`, `HolderWith`,
`LipschitzOnWith.ae_differentiableWithinAt`.

### 1.7 The graph of a Q-valued map and its varifold

For u = Σ_j [[u_j]] : Ω → A_Q(ℝⁿ), Ω ⊆ ℝ^m, the graph is the set
Γ_u = {(x, u_j(x)) : x ∈ Ω, 1 ≤ j ≤ Q} ⊆ ℝ^m × ℝⁿ with the integer multiplicity
θ(x, y) = #{j : u_j(x) = y}. When Ω is open and Γ_u is countably m-rectifiable with locally finite
Hᵐ, the graph varifold is the integral varifold v(Γ_u, θ) of Varifolds §2.2 on the open set
Ω × ℝⁿ. Lipschitz maps
qualify: by the decomposition of 1.3, Γ_u is a countable union of graphs of Lipschitz maps on
measurable sets, and GeometricMeasureTheory §2.2 bounds the Hᵐ-measure of each over a compact
K ⊆ Ω by (1 + Lip(u)²)^(m/2) |K|. The order of the factors ℝ^m × ℝⁿ is a convention:
MinterWickramasekera2024 Section 1.4 writes the graph as {(u_j(x), x)} ⊆ ℝ × U, and the coordinate swap
is an isometry relating the two (MinterWickramasekera2024 Section 1.4, the varifold v(g)).

**Checks.**

- For Q = 1 and Lipschitz u the graph varifold is the multiplicity-one varifold v(Γ_u, 1), which
  for u of class C¹ is Varifolds §2.3's varifold of the submanifold Γ_u.
- For u = Q[[f]] the graph varifold is the varifold of the graph of f with multiplicity Q.
- For u = [[x]] + [[−x]] on (−1, 1) the graph varifold is two crossing segments with multiplicity
  one; the multiplicity at the crossing point is 2, on an H¹-null set, so the varifold is
  v(L₁, 1) + v(L₂, 1) for the two segments.
- Swapping the factors, as in MinterWickramasekera2024's {(u_j(x), x)}, gives the push-forward of
  the graph varifold by the coordinate swap (Varifolds §3.1, an isometry, so the Jacobian is 1).

*Needs:* §1.3; Varifolds §§2.2, 2.3 and 3.1; GeometricMeasureTheory §2.2; Mathlib
`MeasureTheory.Measure.euclideanHausdorffMeasure`; Tau Ceti `TauCeti.CountablyRectifiable`.

### 1.8 The graph current of a Lipschitz Q-valued function

Let Ω ⊆ ℝ^m be open and oriented by e₁ ∧ ⋯ ∧ e_m, and f : Ω → A_Q(ℝⁿ) Lipschitz. Choose a
countable measurable decomposition Ω = ⋃_k Ω_k on which f = Σ_i [[f_i^k]] splits into Lipschitz
branches (1.3). The graph current G_f is the m-current defined, for a compactly supported smooth
m-form ω on Ω × ℝⁿ, by

`G_f(ω) = Σ_k Σ_i ∫_{Ω_k} ⟨ω(x, f_i^k(x)), ⋀^m D(id, f_i^k)(x) (e₁ ∧ ⋯ ∧ e_m)⟩ dx`,

the differentials being those of 1.6 almost everywhere. This integral is the definition; the
notation `G_f = Σ_k Σ_i (x ↦ (x, f_i^k(x)))_♯ ([[Ω]] ⌞ Ω_k)` abbreviates it, and involves no
push-forward of a current, the pieces [[Ω]] ⌞ Ω_k being neither normal nor integral currents and
the maps f_i^k Lipschitz on Ω_k only. It is an integer-rectifiable m-current in
Ω × ℝⁿ of locally finite mass (GeometricCurrents §G2; on a Euclidean open set Tau Ceti's
`Distribution.IsIntegerRectifiable`), independent of the decomposition, with carrier the graph,
multiplicity #{i : f_i(x) = y} at (x, y) and the orientation induced from Ω (DeLellisSpadaro2015
Definitions 1.3, 1.6 and 1.10 and Proposition 1.4). Each term of the sum is an integer-rectifiable
current at the pins: the pieces Ω_k of 1.3 are bounded, f_i^k extends to a Lipschitz map on ℝ^m
(Mathlib `LipschitzOnWith.extend_real`, component by component), and the graph map of the
extension is Lipschitz on ℝ^m and antilipschitz with constant 1, so Tau Ceti
`Distribution.exists_isIntegerRectifiable_of_bilipschitz` gives a current acting on ω by the
integral over Ω_k above. Prove:

- *Area formula.* ‖G_f‖ is the image of Σ_i J f_i dx under the graph maps, where
  `J f_i = √det(I + Df_iᵀ Df_i)` is the graph Jacobian of GeometricMeasureTheory §2.2; in
  particular `M(G_f ⌞ (U × ℝⁿ)) = ∫_U Σ_i J f_i dx` for open U ⊆ Ω (DeLellisSpadaro2015 Lemma 1.9
  and Corollary 1.11, where equality holds for graphs).
- *Boundary.* ∂G_f = 0 in Ω × ℝⁿ; if Ω is bounded with Lipschitz boundary and f is Lipschitz on
  the closure, the graph current of f over the closure, a current in ℝ^m × ℝⁿ, has boundary the
  current of the graph of f on ∂Ω, oriented as the boundary (DeLellisSpadaro2015 Theorem 2.1).
- The associated varifold of G_f (GeometricCurrents §G6.1) is the graph varifold of 1.7.

**Checks.**

- For Q = 1, G_f = (id, f)_♯[[Ω]].
- For f = Q[[g]], G_f = Q G_g.
- For f = [[x]] + [[−x]] on (−1, 1), extended to [−1, 1], the graph current over [−1, 1] is the sum
  of the two diagonal segments oriented by increasing x, with boundary
  δ_((1,1)) + δ_((1,−1)) − δ_((−1,−1)) − δ_((−1,1)), the graph of f on ∂Ω with the boundary
  orientation; in the open set (−1, 1) × ℝ its boundary is 0.
- Its mass is ∫_Ω Σ_i J f_i dx by the area formula: for f = [[x]] + [[−x]] on (−1, 1), each sheet
  has J = √2 and the mass is ∫_(−1)^1 2√2 dx = 4√2, the total length of the two diagonals.
- Its associated varifold is the graph varifold of 1.7: multiplicity one on each diagonal.

*Needs:* §§1.3, 1.6 and 1.7; GeometricCurrents §G2 (integer-rectifiable currents and mass);
GeometricCurrents §G6.1 (associated varifold); GeometricMeasureTheory §2.2 (graph Jacobian); Tau
Ceti `Distribution.IsIntegerRectifiable`, `Distribution.exists_isIntegerRectifiable_of_bilipschitz`;
Mathlib `LipschitzOnWith.extend_real`.

### 1.9 Regular and singular points

A Q-valued map f on an open Ω ⊆ ℝ^m is regular at x ∈ Ω if there are a neighbourhood B ⊆ Ω of x
and analytic f_i : B → ℝⁿ with f = Σ_i [[f_i]] almost everywhere on B and, for each i and j,
either f_i(y) ≠ f_j(y) for every y ∈ B or f_i ≡ f_j; the singular set Sing(f) is the complement of
the regular points (DeLellisSpadaro2011 Definition 0.10; HirschSpolaor2026 Definition 1.1). A
special Q-valued map u is regular at x if near x it is of the form (w, 1) or (w, −1) for a
Q-valued map w regular at x (DeLellisHirschMarcheseSpolaorStuvard2026 Section 3, the paragraph after
(3.2); DeLellisHirschMarcheseStuvard2022 Definition 10.1).

- The regular points form an open set, so Sing(f) is relatively closed in Ω.
- Regularity at x depends only on the restriction of f to a neighbourhood of x and is invariant
  under translations and rotations of the domain and under linear isometries of ℝⁿ applied
  sheetwise.

**Checks.**

- A constant Q[[a]] has no singular point, and Q[[g]] with g analytic has none.
- For [[x]] + [[−x]] on ℝ the point 0 is singular: an analytic decomposition near 0 agrees almost
  everywhere with ±x, hence equals {x, −x}, whose sheets meet at 0 and are not identical; every
  other point is regular. Crossing smooth sheets are singular although the map is C¹ (1.6).
- The square-root map Σ_(w² = z) [[w]] is singular at 0: it has no continuous decomposition near 0
  (1.3), let alone an analytic one.

*Needs:* §§1.2 and 1.3; Mathlib `AnalyticOnNhd`.

### 1.10 Generalised-C¹ maps into A_Q(ℝ)

Let U ⊆ ℝ^m be open and f : U → A_Q(ℝ) with ordered selection f₁ ≤ ⋯ ≤ f_Q, and graph
{(f_j(x), x)} ⊆ ℝ × U as in 1.7. A point y of a set T ⊆ ℝ^(m+1) is a C¹ (C^(1,α)) classical
singularity of T if near y the set T is the union of N ≥ 3 embedded C¹ (C^(1,α)) submanifolds with
boundary sharing a common (m − 1)-dimensional C¹ boundary L ∋ y, pairwise meeting only along L, at
least two of them transversally along L (MinterWickramasekera2024 Definition 1.1). C_f is the set
of x ∈ U with f₁(x) = ⋯ = f_Q(x) at which (f₁(x), x) is a C¹ classical singularity of the graph.
f is generalised-C¹ on U if it is differentiable, as the ℝ^Q-valued map x ↦ (f₁(x), …, f_Q(x)), at
every point of U ∖ C_f, with derivative continuous on U ∖ C_f (MinterWickramasekera2024
Definition 1.2). Its regular set R_f is the set of y with C¹ ordered sheets on a ball about y, and
its branch set is B_f = U ∖ (R_f ∪ C_f) (MinterWickramasekera2024 Definition 1.3). f is
generalised-C^(1,α) if moreover its sheets are C^(1,α) on compact subsets of the balls of R_f,
each point of C_f is a C^(1,α) classical singularity of the graph, and Df is locally α-Hölder for G
on R_f ∪ B_f (MinterWickramasekera2024 Definition 1.4).

- R_f, C_f and B_f are pairwise disjoint, R_f is open, and B_f is relatively closed in U
  (MinterWickramasekera2024, Remark (1) after Definition 1.3).
- A generalised-C¹ map whose one-sided derivatives match crosswise at the points of C_f, which
  MinterWickramasekera2024 calls C¹ in the classical sense (Remark (2) after Definition 1.3), is C¹
  in the sense of 1.6: near a point of C_f the crosswise-glued sheets are C¹ (first Check below).

**Checks.**

- f = [[x]] + [[−x]] on ℝ (m = 1): the graph near the origin is four half-lines from the origin,
  pairwise meeting only there, two of them transversal, so 0 ∈ C_f, and f is generalised-C¹ with
  R_f = ℝ ∖ {0} and B_f = ∅. The one-sided slopes match crosswise (−1 on the right for f₁ and on
  the left for f₂), which is the condition under which f is also C¹ in the sense of 1.6.
- f = [[0]] + [[|x|]] on ℝ is generalised-C¹ (again 0 ∈ C_f) but not differentiable at 0 in the
  sense of 1.6: slopes {a, b} would have to be {0, 1} for h > 0 and {0, −1} for h < 0.
- Non-example: f = [[√|x|]] + [[−√|x|]] on ℝ is not generalised-C¹. Near the origin its graph is
  four half-curves (±t, t²) and (±t, −t²), t ≥ 0, all tangent at the origin to the same line, so no
  two are transversal and 0 ∉ C_f; but the ordered sheets ±√|x| are not differentiable at 0.

*Needs:* §§1.1, 1.3, 1.6 and 1.7.

### Examples

The square-root map Σ_(w² = z)[[w]] on the unit disc (½-homogeneous, continuous, not
differentiable at 0, singular at 0); the crossing map [[x]] + [[−x]] (C¹, not strongly
differentiable at 0, singular at 0, generalised-C¹); constant maps Q[[a]]; the special 2-points
(S, ±1) of S = [[a]] + [[−a]]; the two-valued section ±e^(iθ/2) on the circle.

### Dependencies

1.1 uses Mathlib's symmetric powers and permutations; 1.2 uses 1.1; 1.3 uses 1.1–1.2; 1.4 uses
1.1 and HarmonicMapsDictionary §7.1; 1.5 uses 1.1–1.3; 1.6 uses 1.1 and 1.3 and Mathlib's
Rademacher theorem; 1.7 uses 1.3, Varifolds §§2.2, 2.3 and 3.1 and
GeometricMeasureTheory §2.2; 1.8 uses 1.3, 1.6 and 1.7, GeometricCurrents §§G2 and G6.1 and
GeometricMeasureTheory §2.2; 1.9 uses 1.2–1.3; 1.10 uses 1.1, 1.3, 1.6 and 1.7.

## Layer 2: Q-valued Sobolev maps, Dir-minimizers and the frequency function

### 2.1 Q-valued Sobolev maps and the Dirichlet energy

Let Ω ⊆ ℝ^m be open and 1 ≤ p ≤ ∞. A measurable u : Ω → A_Q(ℝⁿ) is in W^(1,p)(Ω, A_Q) if there are
ψ₁, …, ψ_m ∈ Lᵖ(Ω) such that, for every T ∈ A_Q(ℝⁿ), x ↦ G(u(x), T) is in W^(1,p)(Ω) with
|∂_j G(u, T)| ≤ ψ_j almost everywhere (DeLellisSpadaro2011 Definition 0.5); u ∈ W^(1,p)_loc(Ω, A_Q)
if u ∈ W^(1,p)(Ω′, A_Q) for every open Ω′ ⋐ Ω. For p = 2 put |Du|² = Σ_j |∂_j u|² with |∂_j u| the
least admissible ψ_j, and define the Dirichlet energy `Dir(u, U) = ∫_U |Du|²` for open U ⊆ Ω
(DeLellisSpadaro2011 Definition 0.6 and (0.3)). For a bounded Lipschitz open U and
1 ≤ p < ∞, two maps u, v ∈ W^(1,p)(U, A_Q) *have the same trace* on ∂U when, for every T, the traces
of G(u, T) and G(v, T) (PDE §1.6) agree; g ∈ Lᵖ(∂U, A_Q) is the trace of u when G(g, T) is the
trace of G(u, T) for every T (DeLellisSpadaro2011 Definition 0.7).

The definition uses only the metric G, so it applies to A_Q(H) for every normed additive group H
(1.1). In that form `IsQSobolevBound` says that ψ = (ψ₁, …, ψ_m) is admissible for u on an open U:
each ψ_j is in Lᵖ(U), and for every T the function G(u, T) agrees almost everywhere on U with an
element of W^(1,p)(U) (PDE §1.1) whose j-th weak partial derivative is at most ψ_j in absolute
value almost everywhere. `MemQW1p` is membership in W^(1,p)(U, A_Q), and `qDirichletEnergy` is the
infimum of ∫_U Σ_j ψ_j² over the families admissible for p = 2, which is Dir(u, U) by the least
bounds below and is ∞ when u ∉ W^(1,2)(U, A_Q). The measurability of u is a consequence of the
conditions: off one null set the distances G(u, T_i) to a countable dense set of A_Q(ℝⁿ) are Borel
functions, and they determine the preimages of open sets. Prove:

- *Least bounds.* The least ψ_j exists and equals sup_i |∂_j G(u, T_i)| almost everywhere for any
  countable dense {T_i} ⊆ A_Q(ℝⁿ) (DeLellisSpadaro2011 Proposition 4.2 and (0.2)).
- *Lipschitz test functions.* u ∈ W^(1,p)(Ω, A_Q) exactly when φ ∘ u ∈ W^(1,p)(Ω) with
  |∂_j(φ ∘ u)| ≤ Lip(φ) ψ_j almost everywhere for every Lipschitz φ : A_Q(ℝⁿ) → ℝ, for some
  ψ_j ∈ Lᵖ (DeLellisSpadaro2011 Proposition 4.1, for bounded Ω). Route, when Ω has finite measure
  or p = ∞: |φ ∘ u| ≤ |φ(Q[[0]])| + Lip(φ)|u| lies in Lᵖ; a Lipschitz φ is the infimum of the
  translated distances φ(T_i) + Lip(φ) G(T_i, ·) over a countable dense {T_i} ⊆ A_Q(ℝⁿ); and an
  infimum of countably many functions of W^(1,p)(Ω) with a common derivative bound ψ_j, when it
  lies in Lᵖ, is in W^(1,p)(Ω) with that bound (finite minima through the positive part,
  min(f, g) = f − (f − g)⁺, Tau Ceti `TauCeti.W1p.posPart` for p < ∞, and for p = ∞ through a
  finite exponent on bounded open subsets; then the decreasing limit, by weak compactness of the
  derivatives, which stay bounded by ψ_j). For Ω of infinite measure and p < ∞ both classes are empty: the first by the second
  Check, the second because φ ≡ 1 is Lipschitz and 1 ∉ Lᵖ(Ω).
- *Lipschitz approximation and approximate differentiability.* For bounded Lipschitz Ω,
  1 ≤ p < ∞ and λ > 0 there is a Lipschitz u_λ with Lip(u_λ) ≤ λ agreeing with u outside a set of measure at most
  C λ^(−p) ∫ (|Du|^p + |u|^p), C depending only on m, Ω and Q (DeLellisSpadaro2011 Proposition 2.5;
  the intrinsic route is its Proposition 4.4, which gives Lip(u_λ) ≤ Cλ off a set of measure at most
  C λ^(−p) ∫ |Du|^p, and the form above after replacing λ by λ/C); with
  Rademacher (1.6), u is approximately strongly differentiable almost everywhere, and its
  approximate differential Du = Σ_i [[Du_i]] satisfies `|∂_j u|² = Σ_i |∂_j u_i|²` almost
  everywhere, so `Dir(u, U) = ∫_U Σ_i |Du_i|²` (DeLellisSpadaro2011 Corollary 2.7 and
  Proposition 2.17).
- Same traces is an equivalence relation, and u and v have the same trace on ∂U whenever v = u
  outside a compact subset of U, since then each G(v, T) − G(u, T) lies in W^(1,p)_0(U), the kernel
  of the trace (PDE §1.6).
- *Real values.* Let U ⊆ ℝ^m be bounded and open and u : U → A_Q(ℝ), with ordered values
  a₁ ≤ ⋯ ≤ a_Q. Then u ∈ W^(1,2)(U, A_Q) exactly when every a_i agrees almost everywhere with an
  element of W^(1,2)(U) (`memQW1p_two_iff_sortedValues`), and then
  `Dir(u, U) = Σ_i ∫_U |∇a_i|²` (`qDirichletEnergy_eq_sum_of_sortedValues`). Route: by the
  isometry of 1.1, G(u, T) is the Euclidean distance in ℝ^Q of (a₁, …, a_Q) from the ordered
  values of T, a 1-Lipschitz function of a vector of W^(1,2) functions, with
  |∂_j G(u, T)| ≤ (Σ_i |∂_j a_i|²)^(1/2); conversely each a_i is a 1-Lipschitz function of the
  value (1.3), so the Lipschitz test functions above apply, U having finite measure; the least
  bounds are then |∂_j u| = (Σ_i |∂_j a_i|²)^(1/2), the sheets of the approximate differential of
  the bullet above being the ∇a_i.

**Checks.**

- For Q = 1 and bounded Ω this is the classical W^(1,p)(Ω; ℝⁿ) (the coordinates are 1-Lipschitz
  functions of the value, and |u − T| is Sobolev for Sobolev u, as the supremum of the ⟨θ, u − T⟩
  over a countable dense set of unit vectors θ, by the infimum step above), and Dir is the
  Dirichlet integral ∫ |Du|², twice Tau Ceti's `TauCeti.mapDirichletEnergyOn` for C¹ maps into ℝⁿ.
- Non-example: for Ω of infinite measure and p < ∞ the class is empty: |u| and G(u, Q[[e]]) with
  |e| = 1 cannot both be in Lᵖ, since G(u, Q[[e]]) ≥ √Q/2 on the set {|u| ≤ √Q/2}, which then has
  infinite measure. The classical W^(1,p)(ℝ^m; ℝⁿ) contains 0; the comparison of the first Check
  needs finite measure.
- Lipschitz Q-valued maps are in W^(1,p)_loc for every p: G(u, T) is Lipschitz with constant
  Lip(u).
- For real values (n = 1) and bounded Ω, u ∈ W^(1,2) exactly when its ordered sheets
  a₁ ≤ ⋯ ≤ a_Q are in W^(1,2), and Dir(u) = Σ_i ∫ |∇a_i|², through the isometric embedding of 1.1;
  for u = [[x]] + [[−x]] on (−1, 1), Dir(u) = ∫ (1 + 1) = 4.
- u(z) = Σ_(w² = z) [[w]] on the unit disc of ℂ ≅ ℝ² is in W^(1,2): each sheet is holomorphic off 0
  with |D√z|² = 1/(2|z|), so |Du|² = |z|⁻¹ and Dir(u) = ∫_(B₁) |z|⁻¹ dx = 2π.

*Needs:* §§1.1, 1.3 and 1.6; PDE §§1.1, 1.2 and 1.6; Tau Ceti `TauCeti.W1p`, `TauCeti.W1p.value`,
`TauCeti.W1p.gradient`, `TauCeti.HasWeakFDerivOn`, `TauCeti.W1p.posPart`,
`TauCeti.mapDirichletEnergyOn`; Mathlib `MeasureTheory.MemLp`.

### 2.2 Special Q-valued Sobolev maps

The definition of 2.1 applies to the special Q-points with their metric G_s: a measurable
u : Ω → 𝒜_Q(ℝⁿ) is in W^(1,p)(Ω, 𝒜_Q) if there are ψ_j ∈ Lᵖ(Ω) with G_s(u, T) ∈ W^(1,p)(Ω) and
|∂_j G_s(u, T)| ≤ ψ_j for every T ∈ 𝒜_Q(ℝⁿ); |∂_j u|, |Du| and Dir are defined as there, and so is
the relation of having the same trace. For u write u⁺, u⁻ : Ω → A_Q(ℝⁿ) for its positive and
negative parts (1.2) and η ∘ u for its barycentre (DeLellisHirschMarcheseSpolaorStuvard2026 Section 3,
(3.1); DeLellisHirschMarcheseStuvard2022 Definition 2.7). Prove the agreement with the sources'
definition: for bounded Ω, u ∈ W^(1,p)(Ω, 𝒜_Q) exactly when η ∘ u ∈ W^(1,p)(Ω; ℝⁿ) and
u⁺ ⊖ η ∘ u, u⁻ ⊖ η ∘ u ∈ W^(1,p)(Ω, A_Q), and then, for p = 2,

`Dir(u, Ω) = Dir(u⁺ ⊖ η ∘ u, Ω) + Dir(u⁻ ⊖ η ∘ u, Ω) + Q Dir(η ∘ u, Ω)`

(DeLellisHirschMarcheseStuvard2022 Definition 3.1, through ι(u) = (v, w, z) with v = u⁺ ⊖ η ∘ u,
w = u⁻ ⊖ η ∘ u and z = η ∘ u, and (3.1); DeLellisHirschMarcheseSpolaorStuvard2026 Section 3, the display
after (3.1)). Route: ι is an isometry onto a subset of a product with the ℓ²-product metric (1.2);
each factor of ι is a 1-Lipschitz function of the value, so 2.1's Lipschitz test functions give
one direction. For the other, G_s(u, T) is the Euclidean norm |a| of the vector a = (a₁, a₂, a₃)
of the three factor distances, which are Sobolev with derivative bounds ψ_(j,1), ψ_(j,2), ψ_(j,3);
|a| is the supremum of ⟨θ, a⟩ over a countable dense set of unit vectors θ ∈ ℝ³, each Sobolev
with derivative bound (ψ_(j,1)² + ψ_(j,2)² + ψ_(j,3)²)^(1/2), and |a| ≤ a₁ + a₂ + a₃ lies in Lᵖ,
so |a| is Sobolev with that bound by the infimum step of 2.1's Lipschitz test functions, applied
to the −⟨θ, a⟩. The metric
derivative of a map into an ℓ²-product is the ℓ²-sum of the factors' metric derivatives.

**Checks.**

- For u = (w, 1) with w ∈ W^(1,2)(Ω, A_Q) the energy is Dir(w): u⁺ = w, u⁻ = Q[[η ∘ w]], and the
  splitting Dir(w) = Dir(w ⊖ η ∘ w) + Q Dir(η ∘ w) of DeLellisHirschMarcheseStuvard2022 (3.1).
- For u(x) = ([[x]] + [[−x]], sign(x)) on (−1, 1) with Q = 2, the map is continuous (both one-sided
  limits at 0 are the collapsed point 2[[0]]), u⁺ ⊖ η ∘ u = [[x⁺]] + [[−x⁺]] and
  u⁻ ⊖ η ∘ u = [[x⁻]] + [[−x⁻]], and Dir(u) = 2 + 2 + 0 = 4.
- Competitors may pass through the collapsed values Q[[y]] shared by the two signs: the map of the
  previous Check changes sign at 0, which a map into A_Q(ℝⁿ) × {1, −1} could not do continuously.

*Needs:* §§1.2 and 2.1.

### 2.3 Dir-minimizing Q-valued maps

A map u ∈ W^(1,2)(Ω, A_Q) is Dir-minimizing if Dir(u, Ω′) ≤ Dir(v, Ω′) for every bounded open
Ω′ ⋐ Ω with Lipschitz boundary and every v ∈ W^(1,2)(Ω′, A_Q) with the same trace as u on ∂Ω′
(2.1); u ∈ W^(1,2)_loc(Ω, A_Q) with the same property is locally Dir-minimizing. The same
definition applies to special Q-points (2.2), where competitors may pass through the collapsed
values Q[[y]] shared by the two signs (DeLellisSpadaro2011, the definition after Definition 0.7;
DeLellisHirschMarcheseStuvard2022 Definition 6.2; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3,
Theorem 3.7 for the local form). De Lellis–Spadaro state the condition on a bounded open Ω with
Lipschitz boundary itself, with competitors having the trace of u on ∂Ω: a map minimizing in that
sense on Ω is Dir-minimizing in the sense above, by the gluing below run on Ω in place of Ω″, and u
is Dir-minimizing in the sense above exactly when its restriction to each bounded open Ω′ ⋐ Ω with
Lipschitz boundary minimizes in their sense on Ω′, so their interior results (DeLellisSpadaro2011
Theorem 3.15, used in 2.4) apply on each such Ω′. Prove that equivalently Dir(u, Ω′) ≤ Dir(v, Ω′) for every such Ω′
and every v ∈ W^(1,2)(Ω′, A_Q) equal to u outside a compact subset of Ω′: such v have the trace of
u (2.1); conversely, given v with the trace of u on ∂Ω′ and Ω′ ⋐ Ω″ ⋐ Ω, the map equal to v on Ω′
and to u on Ω″ ∖ Ω′ is in W^(1,2)(Ω″, A_Q), because each G(v, T) − G(u, T) lies in W^(1,2)_0(Ω′)
(PDE §1.6) and extends by zero to W^(1,2)_0(Ω″) (PDE §1.2, `TauCeti.Wkp0.extendByZeroₗᵢ`), and it differs
from u only on the compact closure of Ω′.

**Checks.**

- For Q = 1 the Dir-minimizers are the weakly harmonic maps Ω → ℝⁿ: for harmonic u,
  Dir(u + φ) = Dir(u) + Dir(φ) for φ with zero trace, since ∫ ⟨Du, Dφ⟩ = 0 for φ ∈ W^(1,2)_0.
- Dir-minimality passes to open subsets of Ω.
- If u is Dir-minimizing then so are x ↦ u(x₀ + ρx) and x ↦ λ · u(x) for ρ, λ > 0, and the
  composition with a linear isometry of ℝⁿ applied sheetwise: each operation maps competitors to
  competitors and multiplies Dir by a positive constant (ρ^(2−m) on the rescaled domain, λ², 1).
- Constant maps Q[[a]] are Dir-minimizing, their energy being 0.

*Needs:* §§2.1 and 2.2; PDE §§1.2 and 1.6.

### 2.4 The frequency function

Let u ∈ W^(1,2)(Ω, A_Q) (or into 𝒜_Q), x ∈ Ω and 0 < r < dist(x, ∂Ω). Put

`D_x(r) = Dir(u, B_r(x))`, `H_x(r) = ∫_{∂B_r(x)} |u|² dH^{m−1}`, `I_x(r) = r D_x(r) / H_x(r)`,

where |u| = G(u, Q[[0]]) (G_s for special maps), its square on the sphere being read through the
trace of |u| on ∂B_r(x) (PDE §1.6), and I_x(r) is defined when H_x(r) > 0. The frequency of u at x
is I_x(0) = lim_(r↓0) I_x(r) when the limit exists (DeLellisSpadaro2011 Definition 3.13;
DeLellisHirschMarcheseStuvard2022 Definition 9.1; DeLellisHirschMarcheseSpolaorStuvard2026 Section 3).
For Dir-minimizing u, either u ≡ Q[[0]] on some ball about x, and I_x(r) is defined for no small
r, or H_x(r) > 0 for every 0 < r < dist(x, ∂Ω) and I_x is nondecreasing, so that the limit exists,
by Almgren's monotonicity theorem (DeLellisSpadaro2011 Theorem 3.15; for special Q-valued maps
DeLellisHirschMarcheseStuvard2022 Theorem 9.2, whose first alternative is u⁺ ≡ u⁻ ≡ Q[[0]]); that
theorem is not part of the definition. Smoothed
variants replace the indicator of the ball by a cutoff and are named separately.

**Checks.**

- The quotient I_x(r) makes sense for every W^(1,2) Q-valued map; for u(z) = Σ_(w² = z) [[w]],
  |u|² = 2|z|, D₀(r) = ∫_(B_r) |z|⁻¹ = 2πr and H₀(r) = 2r · 2πr = 4πr², so I₀(r) = 1/2 for all r.
- For Q = 1 and a homogeneous harmonic polynomial P of degree d ≥ 1, I₀(r) = d, by
  D(r) = ∫_(∂B_r) P ∂_r P (Green, since Δ(P²) = 2|∇P|²) and Euler's identity ∂_r P = dP/r.
- Scaling: for u_(x,ρ)(y) = u(x + ρy), D_(u_(x,ρ),0)(r) = ρ^(2−m) D_(u,x)(ρr) and
  H_(u_(x,ρ),0)(r) = ρ^(1−m) H_(u,x)(ρr), so I_(u_(x,ρ),0)(r) = I_(u,x)(ρr).
- For a nonzero constant map Q[[c]], H > 0 and D = 0, so the frequency is 0.
- Non-example: the zero map Q[[0]] is Dir-minimizing, with energy 0, but H_x(r) = 0 for every r,
  so I_x(r) is defined for no r and u has no frequency at any point: it is the first alternative
  of the monotonicity theorem, and a statement that every Dir-minimizer has a frequency at every
  point fails on it.

*Needs:* §§2.1, 2.2 and 2.3; PDE §1.6; Mathlib `MeasureTheory.Measure.toSphere`.

### Examples

The square-root map (Dir = 2π, frequency ½); the crossing map (Dir = 4 on (−1, 1)); homogeneous
harmonic polynomials (frequency their degree); the special map ([[x]] + [[−x]], sign x).

### Dependencies

2.1 uses 1.1, 1.3, 1.6, PDE §§1.1, 1.2 and 1.6 and Tau Ceti's Sobolev carriers; 2.2 uses 1.2 and
2.1; 2.3 uses 2.1–2.2 and PDE §§1.2 and 1.6; 2.4 uses 2.1–2.3 and
PDE §1.6.

## Layer 3: cycle spaces, the 𝐅-metric and sweepouts

### 3.1 No concentration of mass

A family (μ_x)_(x∈X) of locally finite Borel measures on a metric space (M, d) has no concentration
of mass if `lim_{r↓0} sup{μ_x(B_r(p)) : x ∈ X, p ∈ M} = 0`, the supremum being taken uniformly over
the parameter x and the centre p. A family of currents, or of currents modulo p, has no
concentration of mass when the family of their mass measures (GeometricCurrents §§G1 and G4e)
has none, and a flat-continuous map Φ : X → Z_n(M; ℤ/2) has none when (‖Φ(x)‖)_(x∈X) has none
(MarquesNeves2017 Section 3.7; Zhou2020 Definition 1.10, for maps into sets of finite perimeter through
the mass measures of their boundaries). It is the condition imposed on sweepouts (3.4).

**Checks.**

- The family of point masses {δ_p : p ∈ M} concentrates: sup_p δ_p(B_r(p)) = 1 for every r.
- A single finite Radon measure without atoms on a compact M, as a constant family, has no
  concentration of mass: otherwise there are ε > 0, r_k → 0 and p_k → p with μ(B_(r_k)(p_k)) ≥ ε,
  and then μ({p}) ≥ ε.
- The circles of radius s ∈ (0, 1] about 0 in ℝ², as mod-two 1-cycles, have no concentration of
  mass: each meets a ball of radius r in length at most 2πr.
- A subfamily of a family without concentration of mass has none.

*Needs:* GeometricCurrents §§G1 and G4e; Mathlib `Metric.ball`, `MeasureTheory.Measure`.

### 3.2 The 𝐅-metric

Let (M, g) be compact and d a metric on G_n(M) inducing its topology (Conventions). On n-varifolds
of finite mass on M (Varifolds §1.3) put

`𝐅(V, W) = sup{|∫ f dV − ∫ f dW| : |f| ≤ 1, Lip(f) ≤ 1}`,

the bounded-Lipschitz distance of MathematicalStatisticsHigherOrderAndResampling §1.2 on finite
measures on (G_n(M), d), Tau Ceti's `MeasureTheory.boundedLipschitzDist`. On integral or mod-two
currents S, T ∈ 𝐈_n(M; G), of the dimension of the varifolds above, put
`𝐅(S, T) = F(S − T) + 𝐅(|S|, |T|)`, with F the flat norm (GeometricCurrents §§G4c and G4e) and |·|
the associated varifold (GeometricCurrents §§G6.1 and G6.7). On sets Ω, Ω′ ⊆ M of finite
perimeter, `𝐅(Ω, Ω′) = vol(Ω Δ Ω′) + 𝐅(|∂*Ω|, |∂*Ω′|)`, with ∂* the reduced boundary
(GeometricMeasureTheory Layer 5 and GeometricMeasureTheory §7.3) and |∂*Ω| its multiplicity-one varifold
(Varifolds §2.2) (MarquesNeves2014 Section 4; MarquesNeves2017 Section 2.1;
MarquesNeves2016 Section 2; Zhou2020 Section 1, Notations). Prove:

- 𝐅 is a metric on varifolds of finite mass, on 𝐈_n(M; G), and on sets of finite perimeter modulo
  null sets; on varifolds of mass at most C it induces varifold convergence (Varifolds §1.4)
  (MarquesNeves2014 Section 4; route: on the compact metric space G_n(M), bounded Lipschitz functions are
  uniformly dense in the continuous ones).
- *Extrinsic form.* If M ⊆ ℝ^L is isometrically embedded and d is the metric of the Conventions,
  𝐅(V, W) equals the supremum over f on G_n(ℝ^L) = ℝ^L × G(ℝ^L, n) with |f| ≤ 1 and Lip(f) ≤ 1 of
  |∫ f d(ι_♯V) − ∫ f d(ι_♯W)|, ι the inclusion (Varifolds §§3.1 and 5.2), which is
  MarquesNeves2014 Section 4's formula: restrictions of such f are admissible on G_n(M), and an admissible
  f on G_n(M) extends with the same bounds by McShane's formula followed by truncation at ±1.
- Any two admissible metrics d, d′ on G_n(M) give 𝐅-metrics that are uniformly equivalent on each
  set of varifolds of mass at most C, both metrizing the same compact topology there.

**Checks.**

- 𝐅(V, 0) = ‖V‖(M): f ≡ 1 is admissible and no admissible f does better.
- For unit Dirac varifolds at points a, b of G_n(M), 𝐅(δ_a, δ_b) = min(2, d(a, b)), attained by
  f = max(−1, min(1, d(·, b) − min(1, d(a, b)/2))).
- 𝐅(|S|, |T|) ≥ |M(S) − M(T)|, so mass is 𝐅-continuous on cycles, and 𝐅(S, T) = 0 only for S = T,
  the flat norm being a norm.
- On varifolds 𝐅 is exactly the bounded-Lipschitz distance of
  MathematicalStatisticsHigherOrderAndResampling §1.2 for the metric fixed on G_n(M); for two
  Dirac masses on ℝ that roadmap's value min(a, 2) is the case of the second Check.

*Needs:* Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1 and 5.2; MathematicalStatisticsHigherOrderAndResampling
§1.2; GeometricCurrents §§G4c, G4e, G6.1 and G6.7; GeometricMeasureTheory Layer 5 and
GeometricMeasureTheory §7.3; Tau Ceti `MeasureTheory.boundedLipschitzDist`; Mathlib
`LipschitzOnWith.extend_real`.

### 3.3 The boundary double cover and the class λ̄

Let (M, g) be closed and connected of dimension n + 1. The mod-two fundamental class
[[M]] ∈ 𝐈_(n+1)(M; ℤ/2) is the class of an integer-rectifiable current with carrier M and
multiplicity one; by GeometricCurrents §G4f it does not depend on the measurable orientation
chosen and its mass modulo 2 is vol(M) > 0, and its boundary is 0 modulo 2, orientable or not, by
the converse clause of the constancy theorem modulo p (GeometricCurrents §G4l). Prove that the boundary map

`∂ : 𝐈_{n+1}(M; ℤ/2) → B_n(M; ℤ/2)`,

both spaces with the flat topology (GeometricCurrents §G4h), is a two-sheeted covering map
(Mathlib `IsCoveringMap`) whose fibre over ∂U is {U, U + [[M]]} and whose deck transformation is
U ↦ U + [[M]] (Zhou2020 Section 5, whose Introduction and Section 1 credit the double cover to
Marques–Neves; MarquesNeves2018 Section 5, to which Zhou2020 refers for it; Zhou2020 writes the base
as the cycle space Z_n(M; ℤ/2), which 3.4 compares with B_n(M; ℤ/2), while MarquesNeves2018 Section 2
defines its Z_n(M; ℤ/2) as the boundaries ∂U, that is B_n(M; ℤ/2) itself). Route: ∂ is continuous and onto by GeometricCurrents §G4h; two fillings of one
boundary differ by a mod-two (n + 1)-cycle, which is 0 or [[M]] by the constancy theorem modulo 2
(GeometricCurrents §G4l; for flat chains with coefficients DePauwHardt2014 Theorem 7.6, which
DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4 applies modulo p, with its argument on
nonorientable components); a boundary T − T₀ of small flat norm has a filling Q of mass at most
C F(T − T₀) by small fillings modulo 2 (GeometricCurrents §G4m; Almgren's isoperimetric lemma,
Almgren1962 Theorem 2.4, in the form MarquesNeves2017 Section 3.1 uses it); two such small
fillings differ by 0 or
[[M]], and mass excludes [[M]] once 3C F(T − T₀) < vol(M), so T ↦ U₀ + Q(T) is a continuous local
section near T₀ = ∂U₀ and the preimage of a small flat ball is the disjoint union of its image
and its translate by [[M]] (MarquesNeves2017 Lemma 3.2 for the same uniqueness argument).

Define λ̄ ∈ H¹(B_n(M; ℤ/2); ℤ/2) as the first Stiefel–Whitney class w₁ of the real line bundle
associated with this double cover (CharacteristicClasses §1.5); B_n(M; ℤ/2) is metrizable, hence
paracompact, so the line bundle is numerable and has a classifying map. A loop γ : S¹ → B_n(M; ℤ/2)
is detected by λ̄, that is ⟨γ*λ̄, [S¹]⟩ = 1, exactly when it does not lift to a loop in
𝐈_(n+1)(M; ℤ/2): γ* of the double cover is the trivial or the connected double cover of S¹ according
as γ lifts to a loop or not, and w₁ is 0 on the first and nonzero on the second
(CharacteristicClasses §1.5, its Check on the Möbius line).

**Checks.**

- On the round S^(n+1), the loop t ↦ ∂[[{x₁ < t}]], t ∈ [−1, 1], closed up at t = ±1 where the slice
  vanishes, is detected by λ̄: its lift t ↦ [[{x₁ < t}]] runs from 0 to [[S^(n+1)]] and does not close
  up, while the other lift runs from [[S^(n+1)]] to 0.
- A constant loop, and every loop in a contractible subset, lifts to a loop and is not detected.
- The deck transformation has no fixed point: U + [[M]] = U would give [[M]] = 0, while
  M([[M]]) = vol(M) > 0.
- Without connectedness the fibres grow: for M the disjoint union of two round spheres, the
  (n + 1)-cycles modulo 2 are 0, [[M₁]], [[M₂]] and [[M]], and ∂ is four-sheeted; the hypothesis that M
  is connected is what makes λ̄ the class of a double cover.

*Needs:* GeometricCurrents §§G4e, G4f, G4h, G4l and G4m; CharacteristicClasses §1.5; Mathlib
`IsCoveringMap`.

### 3.4 Cohomological sweepouts

In general, for a topological space Z with a specified class λ ∈ H¹(Z; ℤ/2) (singular cohomology
with the cup product of AlgebraicTopology §6.2, Tau Ceti `TopCat.singularCup`), a continuous map
Φ : X → Z is a k-sweepout, k ≥ 1, when Φ*(λᵏ) ≠ 0 in Hᵏ(X; ℤ/2). In hypersurface min-max, let
(M, g) be closed and connected of dimension n + 1, n ≥ 1, Z = B_n(M; ℤ/2) with the flat topology,
and λ = λ̄, the class of the boundary double cover (3.3): by connectedness each cycle in Z has
exactly two fillings, U and U + [[M]], and a loop is detected by λ̄ exactly when it does not lift
to a loop. A flat-continuous map Φ : X → Z from a finite cubical complex X, a cubical subcomplex
of some I(m, j) (PolyhedralAndCubicalComplexesDictionary §4.2), or from a finite simplicial
complex, is a k-sweepout when Φ*(λ̄ᵏ) ≠ 0 in Hᵏ(X; ℤ/2). The admissible class 𝒫_k consists of the k-sweepouts
with no concentration of mass (3.1):
`lim_{r→0} sup{‖Φ(x)‖(B_r(p)) : x ∈ X, p ∈ M} = 0` (MarquesNeves2017 Definition 4.1 and Section 4, where
the class is the generator of H¹ through Almgren's isomorphism; Zhou2020 Section 5). The domain is
not fixed: members of 𝒫_k may be defined on different complexes. Marques–Neves and Zhou write the
target as the space Z_n(M; ℤ/2) of mod-two n-cycles (GeometricCurrents §G4h; MarquesNeves2017
Section 2.1), and a map from a connected X takes values in one path component of it; B_n(M; ℤ/2)
is the path component of 0. It is path-connected, as the image under the continuous ∂ of
𝐈_(n+1)(M; ℤ/2), in which the restrictions of U to the sets {f < t}, for a Morse function f, join
U to 0; and it is open and closed in Z_n(M; ℤ/2), since a cycle within small flat distance of a
boundary is a boundary by small fillings modulo 2 in their form for cycles (GeometricCurrents
§G4m with k = n and p = 2; Almgren's isoperimetric lemma, Almgren1962 Theorem 2.4, in the form
MarquesNeves2017 Section 3.1 and MarquesNeves2018 Section 5, in the proof of Claim 5.2, apply it
to mod-two cycles).

- A map homotopic, in the flat topology, to a k-sweepout is a k-sweepout (MarquesNeves2017
  Remark 4.2 (1)), and k-sweepouts pull back along maps X′ → X that are injective on Hᵏ(·; ℤ/2).

**Checks.**

- The slices Φ(t) = ∂[[{x₁ < t}]] of the round S^(n+1), t ∈ [−1, 1], vanish at t = ±1 and so define
  a map from the circle X = [−1, 1]/{±1}, realised as the boundary of the unit square; it is a
  1-sweepout, since its lift t ↦ [[{x₁ < t}]] runs from 0 to [[S^(n+1)]] and does not close up (3.3).
- A constant map, and any map factoring through a contractible space, is not a 1-sweepout, since
  H¹ of a contractible space is 0.
- A k-sweepout is a j-sweepout for 1 ≤ j ≤ k, since λᵏ = λʲ ∪ λ^(k−j) and Φ* is a ring map.

*Needs:* §§3.1 and 3.3; GeometricCurrents §§G4e, G4h and G4m; AlgebraicTopology §6.2;
PolyhedralAndCubicalComplexesDictionary §4.2; Tau Ceti `TopCat.singularCup`.

### 3.5 The volume spectrum

For a closed connected Riemannian (n + 1)-manifold M with n ≥ 1 and k ≥ 1, the k-width is

`ω_k(M) = inf_{Φ ∈ 𝒫_k} sup_{x ∈ dmn Φ} M(Φ(x)) ∈ [0, ∞]`,

the infimum, over the k-sweepouts without concentration of mass in B_n(M; ℤ/2) for the class λ̄
of 3.3, of the largest mass of their slices (MarquesNeves2017 Definition 4.3; Zhou2020
Definition 5.1). The sequence (ω_k(M))_(k≥1) is the volume spectrum; the sweepout class and the
flat topology are part of the definition.

**Checks.**

- ω_k ≤ ω_(k+1), since every (k + 1)-sweepout is a k-sweepout (3.4).
- ω_k(M, c²g) = cⁿ ω_k(M, g) for c > 0: the currents, the flat topology and λ̄ do not change, masses
  of n-currents are multiplied by cⁿ, and the metric balls of radius r for c²g are those of radius
  r/c for g, so nonconcentration is unchanged.
- For the round S^(n+1), n ≥ 1, the slices ∂[[{x₁ < t}]], t ∈ [−1, 1], form a 1-sweepout without
  concentration of mass (each slice is a round n-sphere of radius at most 1); the slice at height t
  has mass |Sⁿ|(1 − t²)^(n/2), largest at the equator t = 0, where it is |Sⁿ|, so
  ω₁(S^(n+1)) ≤ |Sⁿ|.

*Needs:* §§3.3 and 3.4; GeometricCurrents §§G1 and G4e.

### Examples

Round spheres and their slices by parallel hyperplanes; the sweepout of a circle's worth of slices;
the scaling of widths under homotheties of the metric.

### Dependencies

3.1 uses GeometricCurrents §§G1 and G4e; 3.2 uses Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1 and 5.2,
MathematicalStatisticsHigherOrderAndResampling §1.2, GeometricCurrents §§G4c, G4e, G6.1 and G6.7,
GeometricMeasureTheory Layer 5 and GeometricMeasureTheory §7.3; 3.3 uses GeometricCurrents §§G4e,
G4f, G4h, G4l and G4m and CharacteristicClasses §1.5; 3.4
uses 3.1, 3.3, GeometricCurrents §§G4e, G4h and G4m, AlgebraicTopology §6.2 and
PolyhedralAndCubicalComplexesDictionary §4.2; 3.5 uses 3.3–3.4 and GeometricCurrents §§G1 and G4e.

## Layer 4: Almgren–Pitts widths, almost minimizing varifolds and min-max hypersurfaces

### 4.1 Almgren–Pitts homotopy classes and widths

Let (M, g) be closed of dimension n + 1, G = ℤ/2 or ℤ (integral cycles when M is orientable),
Z = Z_n(M; G) (GeometricCurrents §G4h), and X a cubical subcomplex of some I(m, j₀), with
refinements X(j) and nearest-vertex maps n(i, j) (PolyhedralAndCubicalComplexesDictionary
§§4.1–4.2). The fineness of φ : X(j)₀ → Z is the largest mass M(φ(x) − φ(y)) over adjacent
vertices x, y. Maps φ_l : X(k_l)₀ → Z, l = 1, 2, are X-homotopic with fineness δ if for some k there
is ψ : I(1, k)₀ × X(k)₀ → Z of fineness less than δ with ψ([l − 1], x) = φ_l(n(k, k_l)(x)). A
discrete sweepout, an (X, M)-homotopy sequence, is a sequence S = (φ_i) of maps φ_i : X(k_i)₀ → Z with
φ_i X-homotopic to φ_(i+1) with fineness δ_i → 0 and sup_(i,x) M(φ_i(x)) < ∞; two such sequences
are homotopic if φ¹_i is X-homotopic to φ²_i with fineness tending to 0, an equivalence relation
whose classes Π are the homotopy classes [X, Z_n(M; 𝐌; G)]^# (MarquesNeves2017 Sections 2.1–2.4 and
Definitions 2.3–2.4). In a relative class the maps and homotopies take prescribed values on a
subcomplex Y ⊆ X, for instance 0 on ∂I^k (MarquesNeves2016 Section 3, after Definition 3.1). The width of
Π is

`L(Π) = inf_{S ∈ Π} L(S)`, `L(S) = lim sup_i max_x M(φ_i(x))`,

and Π is nontrivial if L(Π) > 0; S is critical if L(S) = L(Π); K(S) is the set of varifold limits
of |φ_(i_j)(x_j)| (Varifolds §1.4) and the critical set is C(S) = K(S) ∩ {V : ‖V‖(M) = L(S)}
(MarquesNeves2017 Section 2.5 and Definition 2.6). The continuous variant uses the homotopy class Π, in
the flat topology, of a flat-continuous map Φ : X → Z_n(M; G) without concentration of mass (3.1),
among such maps, with `L(Π) = inf_{Φ ∈ Π} sup_x M(Φ(x))`, min-max sequences (Φ_j) ⊆ Π with
sup_x M(Φ_j(x)) → L(Π), image sets of varifold limits of |Φ_j(x_j)| and critical sets of those of
mass L(Π) (MarquesNeves2016 Definitions 3.1 and 3.3–3.5, which use 𝐅-continuous maps homotopic
in the flat topology, a named variant; Zhou2020 Section 1.1 for relative (X, Z)-classes). That the two
variants give the same widths is an interpolation theorem and not part of the definition.

**Checks.**

- The class of the constant sweepout 0 has width 0.
- On the round S^(n+1), the boundaries of {x_(n+2) < s}, s ∈ [−1, 1], form a sweepout, continuous in
  the 𝐅-metric (3.2), hence in the flat topology, and without concentration of mass, whose largest
  mass is |Sⁿ|, at the equator, so its class has width at most |Sⁿ|. It is not continuous in mass:
  for s ≠ s′ the two slices are disjoint, so `M(Φ(s) − Φ(s′)) = |Sⁿ|((1 − s²)^{n/2} + (1 − s′²)^{n/2})`,
  which tends to 2|Sⁿ| as s, s′ → 0, while the flat norm of the difference is at most the volume
  of the slab between the slices.
- If a continuous class Π of maps into B_n(M; ℤ/2) consists of p-sweepouts (3.4), the p-width
  ω_p(M) (3.5), an infimum over all p-sweepouts without concentration of mass, is at most L(Π),
  since Π ⊆ 𝒫_p.

*Needs:* §§3.1, 3.2, 3.4 and 3.5; GeometricCurrents §§G1, G4e, G4h, G6.1 and G6.7; Varifolds §1.4;
PolyhedralAndCubicalComplexesDictionary §§4.1 and 4.2.

### 4.2 Almost minimizing varifolds

Let U be an open subset of a closed Riemannian manifold M and V an n-varifold on M. V is almost
minimizing (mod two) in U if for every ε > 0 there are δ > 0 and T ∈ Z_n(M; ℤ/2) with
𝐅(|T|, V) < ε (3.2) such that every finite sequence T = T₀, T₁, …, T_N in Z_n(M; ℤ/2) with
spt²(T_i − T) ⊆ U, M(T_i − T_(i−1)) ≤ δ and M(T_i) ≤ M(T) + δ ends with M(T_N) ≥ M(T) − ε, where
spt² is the support modulo 2 of GeometricCurrents §G4g, which can be smaller than the support of a
representative (spt 2[[σ]] = σ while spt²(2[[σ]]) = ∅). V is
almost minimizing in annuli if every p ∈ M has r(p) > 0 such that V is almost minimizing in every
annulus B_r(p) ∖ B̄_s(p) with 0 < s < r < r(p). (MarquesNeves2017 Definitions 2.9–2.10, which take
T among cycles relative to M ∖ U and 𝐅 localised to U, and annuli of the ambient ℝ^L; MarquesNeves2016
Section 3 for coefficients G.)

- The property does not depend on the admissible metric on G_n(M): by 3.2 the two 𝐅-metrics are
  uniformly equivalent on varifolds of mass at most ‖V‖(M) + 1, where |T| lies once ε < 1.

**Checks.**

- If T ∈ Z_n(M; ℤ/2) has least mass among the cycles S with spt²(S − T) ⊆ U, then |T| is almost
  minimizing in U: take T itself, and every admissible sequence ends with M(T_N) ≥ M(T).
- Almost minimizing in U implies almost minimizing in every open U′ ⊆ U, fewer sequences being
  admissible.
- V = 0 is almost minimizing in every U, with T = 0.
- The property is preserved by isometries φ of M, which preserve mass, supports and, for the metric
  on G_n(M) transported by φ, the 𝐅-metric; by the bullet above the choice of metric does not
  matter.

*Needs:* §3.2; Varifolds §§1.3 and 2.2; GeometricCurrents §§G1, G4e, G4g, G4h and G6.7.

### 4.3 The Allen–Cahn energy and its varifolds

A double-well potential is W ∈ C³(ℝ) with W ≥ 0 and exactly three critical points: nondegenerate
minima at ±1 with W(±1) = 0 and W″(±1) > 0, and a local maximum γ ∈ (−1, 1) (Guaraco2018 Section 3.1,
assumption A). On a Riemannian manifold (M, g) of dimension n + 1 and for ε > 0, the Allen–Cahn
energy of u ∈ W^(1,2)_loc(M) (SobolevMapsBetweenManifolds §4.1) on a Borel set A is

`E_ε(u; A) = ∫_A (ε|∇u|²/2 + W(u)/ε) dvol_g ∈ [0, ∞]`;

a critical point is a C² function with −ε²Δ_g u + W′(u) = 0, and for closed M its Morse index is the
largest dimension of a subspace of W^(1,2)(M) on which `∫ (ε|∇φ|² + W″(u)φ²/ε)` is negative definite
(Guaraco2018 Section 3.1, assumptions B and C). The energy varifold of u ∈ C¹(M) is the n-varifold

`V_ε(u) = ∫_{{∇u ≠ 0}} δ_{(x, ∇u(x)^⊥)} σ_W⁻¹ √(2W(u(x))) |∇u(x)| dvol_g(x)`,

whose weight is σ_W⁻¹ √(2W(u)) |∇u| dvol_g ≤ σ_W⁻¹ (ε|∇u|²/2 + W(u)/ε) dvol_g. By the coarea
formula (GeometricCurrents §G2, weighted coarea on rectifiable sets) it is the average of the
multiplicity-one varifolds of the level sets of w = Ψ ∘ u, Ψ(t) = ∫_0^t √(W(s)/2) ds, normalised by
Guaraco's constant σ_W/2 (Guaraco2018 Section 3.4, which takes these associated varifolds from
HutchinsonTonegawa2000). An Allen–Cahn limit varifold on a closed M is a
varifold limit of V_(ε_k)(u_k) for ε_k → 0 and critical points u_k of E_(ε_k) with bounded energy,
bounded sup-norm and bounded Morse index; along a subsequence such limits exist, the masses being
bounded (Varifolds §1.4). This roadmap states these objects in a section of its own: they belong
with AllenCahnPhaseTransitions, whose §1.1 calls double-well potential every C² function W ≥ 0
vanishing exactly at ±1 with W″(±1) > 0. That class contains Guaraco's potentials above (a zero
of W ≥ 0 is a minimum, hence one of the three critical points, and the local maximum γ is not a
zero, since W would then vanish near γ and have infinitely many critical points), and its surface
tension ∫_(−1)^1 √(2W) is σ_W.

**Checks.**

- W(u) = (1 − u²)²/4 is a double-well potential: W′(u) = −u(1 − u²) vanishes at −1, 0 and 1, with
  W″(±1) = 2 > 0 and W″(0) = −1 < 0. For it σ_W = ∫_(−1)^1 (1 − s²)/√2 ds = 2√2/3 and Guaraco's
  constant is √2/3.
- The constants ±1 have energy 0 and energy varifold 0; for the potential of the first Check, whose
  local maximum is γ = 0 with W(0) = 1/4, the constant 0 on a closed M has energy vol(M)/(4ε) and
  energy varifold 0.
- Normalisation: on ℝ^(n+1), u(x) = tanh(x₁/(√2 ε)) solves the equation with
  ε u′²/2 = W(u)/ε, and `∫_ℝ σ_W⁻¹ √(2W(u)) |u′| dx₁ = σ_W⁻¹ ∫_{−1}^{1} √(2W) = 1`, so
  ‖V_ε(u)‖(ℝ × A) = Hⁿ(A) for Borel A ⊆ ℝⁿ and V_ε(u) tends to the multiplicity-one varifold of
  {x₁ = 0}; normalising by Guaraco's constant with the weight √(2W) would give multiplicity 2.

*Needs:* GeometricCurrents §G2; Varifolds §§1.3 and 1.4; SobolevMapsBetweenManifolds §4.1; Tau
Ceti `TauCeti.riemannianVolume`.

### 4.4 Min-max varifolds and min-max minimal hypersurfaces

Let (M, g) be closed and connected of dimension n + 1, and take a min-max class: the k-sweepouts
𝒫_k (3.4), or a homotopy class Π of sweepouts (4.1), with width L > 0. A min-max varifold of the
class is a stationary integral varifold V (Varifolds §§2.2 and 4.3) that is the varifold limit of
slices |Φ_j(x_j)| of a minimizing sequence (Φ_j) with M(Φ_j(x_j)) → L, that is an element of the
critical set; for discrete classes, an element of C(S) for a critical sequence S (4.1). A min-max
minimal hypersurface is the support Σ = ⋃_i Σ_i of such a V = Σ_i m_i v(Σ_i, 1), with positive
integer multiplicities m_i, when the Σ_i are disjoint connected closed minimal hypersurfaces,
smooth and embedded off a closed singular set of Hausdorff dimension at most n − 7, empty when
n + 1 ≤ 7 (regular and singular sets of Varifolds §9.1); then Σ_i m_i area(Σ_i) = ‖V‖(M) = L
(MarquesNeves2017 Definition 2.6 and Proposition 2.7 for the vocabulary; MarquesNeves2016
Theorem 3.8; Zhou2020 Section 5 for multiplicities realising ω_p). In the Allen–Cahn route the slices are
replaced by the energy varifolds of min-max critical points of the ε-energy as ε → 0, normalised by
σ_W (4.3): an Allen–Cahn min-max minimal hypersurface is the support of an Allen–Cahn limit varifold
of the above form, of critical points u_k at min-max levels of E_(ε_k).

**Checks.**

- The critical set of a minimizing sequence is nonempty: choosing x_j with M(Φ_j(x_j)) → L, the
  varifolds |Φ_j(x_j)| have bounded mass and a convergent subsequence (Varifolds §1.4), whose limit
  has mass L because M is compact.
- Area is counted with multiplicity: a min-max hypersurface for 𝒫_p satisfies
  Σ_i m_i area(Σ_i) = ω_p, so a multiplicity-two sheet contributes twice its area.
- For W(u) = (1 − u²)²/4 the Allen–Cahn normalisation is σ_W = ∫_(−1)^1 (1 − s²)/√2 ds = 2√2/3.

*Needs:* §§3.4, 3.5, 4.1 and 4.3; Varifolds §§1.4, 2.2, 4.3 and 9.1; GeometricCurrents §§G6.1 and
G6.7.

### Examples

The sweepout of the round sphere by parallel slices, whose class has width at most |Sⁿ|; the
one-dimensional transition layer tanh(x₁/(√2 ε)) and its energy varifold.

### Dependencies

4.1 uses 3.1, 3.2, 3.4, 3.5, GeometricCurrents §§G1, G4e, G4h, G6.1 and G6.7, Varifolds §1.4 and
PolyhedralAndCubicalComplexesDictionary §§4.1–4.2; 4.2 uses 3.2, Varifolds §§1.3 and 2.2 and
GeometricCurrents §§G1, G4e, G4g, G4h and G6.7; 4.3 uses GeometricCurrents §G2, Varifolds §§1.3–1.4
and SobolevMapsBetweenManifolds §4.1; 4.4 uses 3.4, 3.5, 4.1, 4.3, Varifolds §§1.4, 2.2, 4.3 and
9.1 and GeometricCurrents §§G6.1 and G6.7.

## Layer 5: integral functionals with nonstandard growth

### 5.1 Integral functionals

Let Ω ⊆ ℝⁿ be open and N ≥ 1. A Carathéodory integrand is F : Ω × ℝ^N × ℝ^(N×n) → [0, ∞), measurable
in x and continuous in (u, z). For open U ⊆ Ω and w ∈ W^(1,1)_loc(Ω; ℝ^N)
(SobolevMapsBetweenManifolds §1.2) the integral functional is

`ℱ(w, U) = ∫_U F(x, w(x), Dw(x)) dx ∈ [0, ∞]`,

a lower Lebesgue integral, x ↦ F(x, w(x), Dw(x)) being measurable; the main case is F = F(x, z),
ℱ(w, U) = ∫_U F(x, Dw) dx (DeFilippisMingione2025 (1.10)). For N = 1 and F = F(x, z), on a
real-valued w ∈ W^(1,p)(U) (PDE §1.1), whose weak gradient ∇w ∈ Lᵖ(U; ℝⁿ) stands for Dw, the
functional is `integralFunctional`, with F(x, z) read through its positive part.

- U ↦ ℱ(w, U) is the restriction to open sets of a measure on Ω, so it is monotone and countably
  additive on disjoint open sets, and ℱ(w, U) depends only on w on U.

**Checks.**

- For F(x, u, z) = ½|z|² and w of class C¹, ℱ(w, U) is Tau Ceti's `TauCeti.mapDirichletEnergyOn`
  of w on U, whose density is half the squared Frobenius norm of the derivative; for the linear map
  w(x) = (2x₁, x₂) on the unit square it is 5/2.
- For F(z) = |z|^p and w(x) = ⟨a, x⟩ with |a| = 1, ℱ(w, U) is the Lebesgue measure of U.

*Needs:* SobolevMapsBetweenManifolds §1.2; PDE §1.1; Mathlib `MeasureTheory.lintegral`; Tau Ceti
`TauCeti.mapDirichletEnergyOn`, `TauCeti.W1p.gradient`.

### 5.2 The (p, q)-growth condition

For an open Ω ⊆ ℝⁿ, N ≥ 1 and exponents 1 < p ≤ q, a Carathéodory integrand F : Ω × ℝ^(N×n) → [0, ∞)
has (p, q)-growth with constants 0 ≤ μ ≤ 1 and 0 < ν ≤ 1 ≤ L if

`ν(|z|² + μ²)^{p/2} ≤ F(x, z) ≤ L[(|z|² + μ²)^{q/2} + (|z|² + μ²)^{p/2}]`

for all x and z (DeFilippisMingione2025 (1.11)₂, with ν = 1 and N = 1). The looser form
`c|z|^p − C ≤ F(x, z) ≤ C(1 + |z|^q)` is a named variant, loose (p, q)-growth, and p = q is standard
p-growth. By the lower bound, ℱ(w, B) < ∞ on a ball B forces Dw ∈ Lᵖ(B).

**Checks.**

- F(x, z) = |z|^p + a(x)|z|^q with measurable 0 ≤ a ≤ ‖a‖_∞ (the double-phase integrand) has
  (p, q)-growth with μ = 0, ν = 1 and L = max(1, ‖a‖_∞).
- For p = q the condition reads ν(|z|² + μ²)^(p/2) ≤ F ≤ 2L(|z|² + μ²)^(p/2), standard p-growth.
- F(z) = |z|^p log(e + |z|) has (p, q)-growth for every q > p, with μ = 0 and ν = 1, but not
  standard p-growth, F(z)/|z|^p being unbounded.
- With μ = 0, (p, q)-growth implies (p, q′)-growth for q′ ≥ q with L doubled, since
  |z|^q ≤ |z|^p + |z|^(q′); the same computation with |z|² + μ² in place of |z|² gives it for every μ.

*Needs:* §5.1; PDE §1.1.

### 5.3 The (p, q)-ellipticity condition

For 1 < p ≤ q and constants 0 ≤ μ ≤ 1, 0 < ν ≤ L, an integrand F with z ↦ F(x, z) of class C² (on
ℝ^(N×n) ∖ {0} when μ = 0) satisfies the (p, q)-ellipticity condition if

`ν(|z|² + μ²)^{(p−2)/2}|ξ|² ≤ ⟨∂²_z F(x, z)ξ, ξ⟩` and
`|∂²_z F(x, z)| ≤ L[(|z|² + μ²)^{(q−2)/2} + (|z|² + μ²)^{(p−2)/2}]`

for all x, z (z ≠ 0 if μ = 0) and ξ ∈ ℝ^(N×n), |∂²_z F| being the operator norm of the Hessian as a
symmetric form on ℝ^(N×n) (DeFilippisMingione2025 (1.11)₃,₄, with ν = 1 and N = 1). The ellipticity ratio R(x, z) is the
largest eigenvalue of ∂²_z F(x, z) divided by the smallest; under the condition
`R(x, z) ≤ (L/ν)((|z|² + μ²)^{(q−p)/2} + 1)`, so it may grow like |z|^(q−p)
(DeFilippisMingione2025 (1.12)). For N > 1 the lower bound is EllipticSystemsAndElasticity §1.1's
Legendre condition for the coefficient tensor ∂²_z F(x, z), with the z-dependent constant
ν(|z|² + μ²)^((p−2)/2).

**Checks.**

- For p = q = 2 and μ = 1 it is uniform ellipticity with bounded Hessian: ν|ξ|² ≤ ⟨∂²F ξ, ξ⟩ and
  |∂²F| ≤ 2L.
- For F(z) = |z|^p with p ≥ 2 and μ = 0,
  `∂²F(z)[ξ, ξ] = p|z|^{p−2}(|ξ|² + (p − 2)⟨z/|z|, ξ⟩²)`, so the condition holds with q = p, ν = p and
  L = p(p − 1).
- Marcellini's anisotropic integrand F(z) = (1 + |z|²)^(p/2) + (1 + z₁²)^(q/2) on ℝⁿ, n ≥ 2,
  2 ≤ p ≤ q, satisfies it with μ = 1 and ν = p, and along z = te₁ the eigenvalue ratio of ∂²F grows
  like t^(q−p): the largest eigenvalue, in the direction e₁, is of order t^(q−2), and the smallest,
  in the directions orthogonal to e₁, is p(1 + t²)^((p−2)/2).
- If F satisfies it, so does F + A for every affine A(z) = ⟨b, z⟩ + c with F + A ≥ 0, A having zero
  Hessian.

*Needs:* §5.2; EllipticSystemsAndElasticity §1.1; Mathlib `fderiv`, `ContDiffOn`.

### 5.4 Local minimizers of an integral functional

Let 𝒢(·, B) be a functional with values in [0, ∞] on functions or maps on balls B ⋐ Ω, such as
ℱ(w, B) (5.1) or its Lebesgue–Serrin–Marcellini relaxation (5.5), and X₀(B) a competitor class of
compactly supported variations, such as W^(1,1)_0(B) or W^(1,p)_0(B) (PDE §1.2). A function
u ∈ W^(1,1)_loc(Ω) (or W^(1,p)_loc) is a local minimizer of 𝒢 relative to X₀ if for every ball
B ⋐ Ω, 𝒢(u, B) < ∞ and 𝒢(u, B) ≤ 𝒢(u + φ, B) for every φ ∈ X₀(B). The competitor class is part of
the definition (DeFilippisMingione2025 Definition 1, with 𝒢 = ℱ under (p, q)-growth and
X₀ = W^(1,1)_0, and Definition 3, with 𝒢 = ℱ̄ and X₀ = W^(1,p)_0).

**Checks.**

- A local minimizer relative to W^(1,1)_0 is one relative to W^(1,p)_0, the class being smaller on
  bounded balls.
- For ℱ(w, B) = ∫_B |Dw|², every harmonic u ∈ W^(1,2)_loc(Ω) is a local minimizer relative to
  W^(1,2)_0, since ℱ(u + φ, B) = ℱ(u, B) + ℱ(φ, B).
- A local minimizer on Ω is one on every open Ω′ ⊆ Ω.
- If 𝒢(·, B) is translation invariant, x ↦ u(x + a) is a local minimizer on Ω − a.

*Needs:* §§5.1 and 5.2; PDE §1.2; SobolevMapsBetweenManifolds §1.2.

### 5.5 The Lebesgue–Serrin–Marcellini relaxation

For an integral functional ℱ(w, U) = ∫_U F(x, Dw) dx with (p, q)-growth of real-valued functions
(N = 1, the case of DeFilippisMingione2025), an open U ⊆ Ω and w ∈ W^(1,p)(U), the relaxed
functional is

`ℱ̄(w, U) = inf{lim inf_j ℱ(w_j, U) : w_j ∈ W^{1,q}(U), w_j ⇀ w weakly in W^{1,p}(U)} ∈ [0, ∞]`,

with inf ∅ = ∞ (DeFilippisMingione2025 Definition 2, (1.14)). No boundary condition is imposed on
the approximating sequences; the variant with w_j ∈ W^(1,q)_loc(U) is a different functional and is
named separately, the local relaxation. A relaxed minimizer is a local minimizer of ℱ̄ relative to
W^(1,p)_0 (5.4; DeFilippisMingione2025 Definition 3). The formula uses no growth condition, and
`relaxedFunctional` is ℱ̄ for every integrand F(x, z) and all exponents 1 ≤ p ≤ ∞ and q: a
sequence of W^(1,p)(U) lies in W^(1,q)(U) when its values and weak gradients are in L^q(U), and
weak convergence in W^(1,p)(U) is convergence against every continuous linear functional on it.

**Checks.**

- ℱ̄(w, U) ≤ ℱ(w, U) for w ∈ W^(1,p)(U) ∩ W^(1,q)(U), by the constant sequence; when U has finite
  measure the intersection is W^(1,q)(U).
- For p = q and F(z) = |z|^p, ℱ̄ = ℱ on W^(1,p)(U): the constant sequence gives ≤, and weak lower
  semicontinuity of the Lᵖ norm of the gradient gives ≥ (VariationalMethods §1.2, norms).
- For nonnegative F and open U′ ⊆ U, ℱ̄(w, U′) ≤ ℱ̄(w, U), by restricting approximating sequences.
- For bounded U and F depending on z only, ℱ̄(w + c, U) = ℱ̄(w, U) for every constant c, constants
  lying in W^(1,q)(U).

*Needs:* §§5.1, 5.2 and 5.4; PDE §1.1; VariationalMethods §§1.1 and 1.2; Tau Ceti `TauCeti.W1p`,
`TauCeti.W1p.value`, `TauCeti.W1p.gradient`; Mathlib `MeasureTheory.MemLp`.

### 5.6 The Lavrentiev gap

For ℱ and its relaxation ℱ̄ (5.5), the Lavrentiev gap functional at w ∈ W^(1,p)(B) on a ball B is
ℒ(w, B) = ℱ̄(w, B) − ℱ(w, B) when ℱ(w, B) < ∞, the difference taken in the extended reals, so that ℒ
takes values in (−∞, ∞] and is not truncated at 0, and ℒ(w, B) = 0 by convention when ℱ(w, B) = ∞;
u has no Lavrentiev gap if ℒ(u, B) = 0 for every ball B ⋐ Ω (DeFilippisMingione2025, the display
after Definition 3, and (1.15)). The classical Lavrentiev phenomenon is the strict inequality
between the infima of ℱ over a larger and a smaller admissible class with the same boundary data,
for instance u₀ + W^(1,p)_0(B) and u₀ + W^(1,∞)_0(B), or u₀ + W^(1,p)_0(B) and
(u₀ + W^(1,p)_0(B)) ∩ W^(1,q)(B) (DeFilippisMingione2025 (1.13)).

- *No negative gap for convex integrands.* If F ≥ 0 is a Carathéodory integrand F(x, z) that is
  convex in z, then ℱ(w, U) ≤ ℱ̄(w, U) for every open U, every w ∈ W^(1,p)(U), 1 ≤ p ≤ ∞, and
  every q (`integralFunctional_le_relaxedFunctional`), so ℒ ≥ 0. Route: along a sequence
  w_j ⇀ w in W^(1,p)(U) the gradients converge weakly in Lᵖ(U; ℝⁿ), the gradient being a
  continuous linear map; the functional g ↦ ∫_U F(x, g) is convex on Lᵖ(U; ℝⁿ) and lower
  semicontinuous for the norm (Fatou along an almost everywhere convergent subsequence, F being
  continuous in z), so its sublevel sets are closed and convex, hence weakly closed (Mathlib
  `Convex.toWeakSpace_closure`; VariationalMethods §1.2), and ℱ(w, U) ≤ lim inf_j ℱ(w_j, U).

**Checks.**

- For p = q and F(z) = |z|^p, ℒ ≡ 0, by the second Check of 5.5.
- ℒ ≥ 0 when F is convex in z: ℱ(·, B) is then convex and strongly lower semicontinuous on
  W^(1,p)(B) (Fatou along an almost everywhere convergent subsequence of gradients), hence weakly
  lower semicontinuous by the route of VariationalMethods §1.2 (Mathlib `Convex.toWeakSpace_closure`
  on its closed convex sublevel sets), so ℱ ≤ ℱ̄.
- Without convexity ℒ can be negative, growth notwithstanding: for n = N = 1 the integrand
  F(z) = 2z⁴ − 2z² + 1 has (4, 4)-growth with μ = 1, ν = 1/5 and L = 1, since
  (2 − ν)z⁴ − (2 + 2ν)z² + 1 − ν ≥ 0 exactly when ν ≤ 1/5 and 2(z² + 1)² ≥ F(z). On B = (0, 1),
  sawtooth functions with slopes ±2^(−1/2) and period 1/j are Lipschitz, tend to 0 weakly in
  W^(1,4)(B) and have ℱ = F(2^(−1/2)) = 1/2, so ℱ̄(0, B) ≤ 1/2 < 1 = ℱ(0, B) and ℒ(0, B) < 0.
- Maniá's functional ∫_0^1 (x − u³)² (u′)⁶ dx with u(0) = 0, u(1) = 1 vanishes at u = x^(1/3) ∈ W^(1,1),
  which is not Lipschitz, and is positive at every Lipschitz competitor: at a zero u, u′ = 0 almost
  everywhere off the closed set E = {u = x^(1/3)}, which contains 0 and 1; a K-Lipschitz u has
  u(x) ≤ Kx < x^(1/3) on (0, K^(−3/2)), so E ∩ (0, 1] is closed in (0, 1], contains 1 and misses
  (0, K^(−3/2)), its least element b is at least K^(−3/2) > 0, E ∩ (0, b) = ∅, and
  u(b) = u(0) + ∫_0^b u′ = 0, contradicting u(b) = b^(1/3). For u(x) = x (K = 1), b = 1 and the
  value is ∫_0^1 (x − x³)² dx = 8/105 > 0.

*Needs:* §§5.1 and 5.5; VariationalMethods §1.2; Mathlib `Convex.toWeakSpace_closure`, `ConvexOn`.

### Examples

The double-phase integrand |z|^p + a(x)|z|^q; Marcellini's anisotropic integrand; |z|^p log(e + |z|);
Maniá's functional.

### Dependencies

5.1 uses SobolevMapsBetweenManifolds §1.2; 5.2 uses 5.1 and PDE §1.1; 5.3 uses 5.2 and
EllipticSystemsAndElasticity §1.1; 5.4 uses 5.1–5.2, PDE §1.2 and SobolevMapsBetweenManifolds §1.2;
5.5 uses 5.2, 5.4, PDE §1.1 and VariationalMethods §§1.1–1.2; 5.6 uses 5.5 and VariationalMethods
§1.2.

## Layer 6: inner variations

### 6.1 Inner variations

Let E(u; D) be an energy of functions or maps u on open sets D ⊆ Ω ⊆ ℝⁿ, with values in [0, ∞],
such as an integral functional (5.1) or the Alt–Caffarelli energy ∫_D (|∇u|² + Q² 1_(u>0)). For
ξ ∈ C_c^∞(Ω; ℝⁿ), Ψ_t(x) = x + tξ(x) is, for |t| sup|Dξ| < 1, a C^∞ diffeomorphism of ℝⁿ equal to the
identity outside spt ξ, hence mapping Ω onto Ω. The first and second inner variations of E at u
along ξ are

`δE(u)[ξ] = d/dt|_{t=0} E(u ∘ Ψ_t; D)` and `δ²E(u)[ξ] = d²/dt²|_{t=0} E(u ∘ Ψ_t; D)`,

for an open D ⋐ Ω containing spt ξ, when they exist (ChanFernandezRealFigalliSerra2026 Section 3.1,
(3.2)–(3.3); DeLellisHirschMarcheseStuvard2022 Section 7.2 for the Dirichlet energy of Q-valued maps). For
the energies named above E(u ∘ Ψ_t; D) − E(u; D) does not depend on D, nor do the variations. The
convention u ∘ Ψ_t⁻¹ changes the sign of the first variation and is a named variant (Conventions).
Unlike outer variations u + tφ, inner variations preserve constraints on the values of u such as
u ≥ 0 or |u| ≤ 1. For a real function v differentiable almost everywhere, a Lipschitz one for
instance, `altCaffarelliEnergy` is its Alt–Caffarelli energy ∫_D (|∇v|² + Q² 1_(v>0)) ∈ [0, ∞] on a
set D, with the pointwise gradient.

- For u ∈ W^(1,p)_loc(Ω; ℝ^N), u ∘ Ψ_t ∈ W^(1,p)_loc(Ω; ℝ^N) with D(u ∘ Ψ_t) = Du(Ψ_t) DΨ_t
  (SobolevMapsBetweenManifolds §2.2), and for the integral functionals of 5.1 the change of
  variables y = Ψ_t(x) gives `E(u ∘ Ψ_t; D) = ∫_D F(Ψ_t⁻¹(y), u(y), Du(y) DΨ_t(Ψ_t⁻¹ y)) |det DΨ_t⁻¹(y)| dy`
  (Mathlib `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`).

**Checks.**

- For E(u) = ∫ |∇u|² and the convention u ∘ Ψ_t⁻¹,
  `δE(u)[ξ] = ∫ (|∇u|² div ξ − 2⟨∇u, Dξ ∇u⟩) dx`; in dimension one this is −∫ u′² ξ′, and along
  u ∘ Ψ_t it is +∫ u′² ξ′.
- For u ∈ C² and E(u) = ∫ F(∇u) with F ∈ C¹, the first inner variation along ξ (convention
  u ∘ Ψ_t⁻¹) is the outer first variation along φ = −⟨ξ, ∇u⟩, since
  u ∘ Ψ_t⁻¹ = u − t⟨ξ, ∇u⟩ + r_t with r_t supported in spt ξ and o(t) in C¹, and such a
  perturbation changes E(·; D) by o(t), ∂F being bounded on the bounded set of gradients involved.
  The remainder is O(t²) in C¹ when D²u is Lipschitz, but not for every u ∈ C²: for u(x) = |x|^(5/2)
  on ℝ and ξ ≡ 1 near 0, r_t′(0) = u′(−t) = −(5/2)t^(3/2).
- If u ≥ 0, or |u| ≤ 1, then u ∘ Ψ_t has the same property for every t.
- For constant u, u ∘ Ψ_t = u and all inner variations vanish.

*Needs:* §5.1; SobolevMapsBetweenManifolds §2.2; PDE §1.1; Mathlib
`MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`, `ContDiff`, `fderiv`.

### 6.2 Stationary and stable points under inner variations

A function or map u on Ω, admissible for an energy E in that E(u; D) < ∞ for every D ⋐ Ω, is
stationary (an inner extremal, inner critical) if its first inner variation exists and vanishes
along every ξ ∈ C_c^∞(Ω; ℝⁿ), and stable if moreover its second inner variation exists and is
nonnegative along every such ξ (ChanFernandezRealFigalliSerra2026 Definition 3.1 with (3.2)–(3.3),
for the Alt–Caffarelli energy, and Definition 10.1, for the free-boundary Allen–Cahn energy of their
(1.1)). For E(u) = ∫_Ω F(Du) dx with F ∈ C¹ and u : Ω → ℝ^N Lipschitz,

`δE(u)[ξ] = −Σ_{i,j} ∫ T_{ji} ∂_i ξ_j dx`, `T = F(Du) I − Duᵀ ∂F(Du)`,

along u ∘ Ψ_t, so stationarity is equivalent to Σ_i ∂_i T_(ji) = 0 for each j in distributions: the
energy–momentum tensor T is divergence free. For free-boundary energies stationarity encodes the
free-boundary condition. Prove:

- *The first inner variation of ∫ F(Du).* Let Ω ⊆ ℝⁿ be open, F : ℝ^(N×n) → ℝ of class C¹,
  u : Ω → ℝ^N Lipschitz on Ω, and ξ ∈ C_c^∞(ℝⁿ; ℝⁿ) with support in an open D whose closure is a
  compact subset of Ω. Then t ↦ ∫_D F(D(u ∘ Ψ_t)) is differentiable at t = 0, with derivative
  `∫_D (∂F(Du)[Du Dξ] − F(Du) div ξ) = −Σ_{i,j} ∫_D T_{ji} ∂_i ξ_j`
  (`hasDerivAt_integral_comp_innerVariation`). For small |t| the map Ψ_t carries D onto D, so only
  u on D enters: Ω is open by the standing convention, as the domain on which stationarity is
  defined, but the statement does not use its openness. Route: the change of variables y = Ψ_t(x) of 6.1,
  then differentiation under the integral sign, Du being bounded on D and F of class C¹ on the
  bounded set of its values, with `d/dt|₀ DΨ_t(Ψ_t⁻¹ y) = Dξ(y)` and
  `d/dt|₀ det DΨ_t⁻¹(y) = −div ξ(y)`.
- *Half-space solutions of the Alt–Caffarelli problem.* For λ, Q > 0 and n ≥ 1, u(x) = λx_n⁺ on
  ℝⁿ is stationary for the Alt–Caffarelli energy, that is, for every ξ ∈ C_c^∞(ℝⁿ; ℝⁿ) and every
  bounded open D containing spt ξ the energy of u ∘ Ψ_t on D is differentiable at t = 0 with
  derivative 0, exactly when λ = Q (`altCaffarelli_halfSpace_stationary_iff`). Route: the
  derivative exists for every ξ and is (Q² − λ²) ∫_(x_n=0) ξ_n dH^(n−1), the negative of the value
  for the convention u ∘ Ψ_t⁻¹ computed in the second Check below; a nonnegative ξ_n with
  ∫_(x_n=0) ξ_n > 0 then forces λ² = Q².

**Checks.**

- A C² harmonic function is stationary for the Dirichlet energy: along u ∘ Ψ_t, the convention of
  this section, its first inner variation is the outer first variation along φ = ⟨ξ, ∇u⟩ (along
  −⟨ξ, ∇u⟩ for the convention u ∘ Ψ_t⁻¹ of the second Check of 6.1), which vanishes since
  φ ∈ C¹_c(Ω) and `∫⟨∇u, ∇φ⟩ = −∫ φ Δu = 0`.
- For E(u) = ∫ (|∇u|² + Q² 1_(u>0)) on ℝⁿ and u = λx_n⁺ with λ > 0, the first inner variation
  (convention u ∘ Ψ_t⁻¹) is (λ² − Q²) ∫_(x_n=0) ξ_n dH^(n−1): the Dirichlet part contributes
  ∫_(x_n>0) λ²(div ξ − 2∂_n ξ_n) = λ² ∫_(x_n=0) ξ_n and the volume part Q² ∫_(x_n>0) div ξ =
  −Q² ∫_(x_n=0) ξ_n. So u is stationary exactly when λ = Q.
- For the area integrand F(P) = √det(I + PᵀP) of maps from Ω ⊆ ℝⁿ into ℝ^N, `∂F(P) = F(P) P g⁻¹`
  with g = I + PᵀP, so `F(P) I − Pᵀ ∂F(P) = √det g · g⁻¹`, and stationarity reads
  Σ_i ∂_i(√det g · g^(ij)) = 0 for each j, the inner variation of area of HirschSpolaor2026 (1.2); for
  n = 2 these are the equations for maps of a planar domain. For N = 1 and u ∈ C²(Ω), with
  W = √(1 + |∇u|²), the tensor is T = W I − ∇u ∇uᵀ/W and Σ_i ∂_i T_(ji) = −∂_j u · div(∇u/W), so
  stationarity is the minimal-surface equation div(∇u/W) = 0 of RiemannianGeometry/MinimalSurfaces
  §2.1: it holds where ∇u ≠ 0, trivially on the interior of {∇u = 0}, and so everywhere, the left
  side being continuous and these two open sets having dense union.
- Stationarity on Ω implies stationarity on every open Ω′ ⊆ Ω.
- For F(z) = ½|z|² and maps into ℝ^N, T = ½|Du|² I − DuᵀDu is the stress–energy tensor of
  HarmonicMapsDictionary §4.3 for the Euclidean target, so stationarity here is that section's
  stationarity of weakly harmonic maps into ℝ^N.

*Needs:* §§5.1 and 6.1; RiemannianGeometry/MinimalSurfaces §2.1; GeometricMeasureTheory §2.2;
HarmonicMapsDictionary §4.3 (the stress–energy tensor, for the last Check); Mathlib `Distribution`,
`HasDerivAt`, `LinearMap.trace`, `LipschitzOnWith`.

### Examples

The Dirichlet energy and its inner variations; the Alt–Caffarelli half-plane solution λx_n⁺; the
area integrand of graphs in every codimension.

### Dependencies

6.1 uses 5.1, SobolevMapsBetweenManifolds §2.2 and Mathlib's change of variables; 6.2 uses 5.1,
6.1, RiemannianGeometry/MinimalSurfaces §2.1, GeometricMeasureTheory §2.2 and
HarmonicMapsDictionary §4.3. The last Check of 6.2
compares the energy–momentum tensor with the stress–energy tensor of HarmonicMapsDictionary §4.3;
that Check is the only use of the section.

## Layer 7: the Möbius energy

### 7.1 The Möbius energy of a closed curve

Let γ be a rectifiable simple closed curve in ℝⁿ: a continuous closed curve on [a, b] of
bounded variation, injective on [a, b), of length L > 0, with unit-speed parametrization
c : [0, L] → ℝⁿ (GeometricMeasureTheory §1.1, Mathlib `naturalParameterization`). Its arclength
measure is the image of Lebesgue measure on [0, L) under c (GeometricMeasureTheory §1.2), and for
x = c(s), y = c(t) the shorter arclength distance is d_γ(x, y) = min(|s − t|, L − |s − t|). The
Möbius energy is the extended-real integral

`E(γ) = ∫∫_{γ×γ} (|x − y|^{−2} − d_γ(x, y)^{−2}) ds_x ds_y ∈ [0, ∞]`,

a lower Lebesgue integral; the diagonal has product measure zero and is given the value 0. No
chord-arc or C¹ hypothesis is imposed (Bishop2025 (1.1), Theorem 1.2 and Definition 8; the energy
was introduced by O'Hara, OHara1991, as Bishop2025 Section 1 records). E depends
only on the image curve: two simple closed parametrizations of the same image give the same
arclength measure and the same d_γ (GeometricMeasureTheory §1.2, reparametrization).

**Checks.**

- The integrand is nonnegative since |x − y| ≤ d_γ(x, y), c being 1-Lipschitz along both arcs, so
  E(γ) is defined in [0, ∞] for every rectifiable Jordan curve.
- E is invariant under similarities: scaling by c multiplies the integrand by c^(−2) and
  ds_x ds_y by c².
- The round unit circle has E = 4: for fixed x the inner integral is
  2∫_0^π ((4 sin²(θ/2))^(−1) − θ^(−2)) dθ = 2[−½ cot(θ/2) + 1/θ]_0^π = 2/π, and E = 2π · 2/π = 4.
- A polygon has E = ∞: near a corner where the two edges make the angle α ∈ (0, π), in arclength
  coordinates s, t from the corner, the integrand is (s² + t² − 2st cos α)^(−1) − (s + t)^(−2),
  positive because cos α > −1 and homogeneous of degree −2, so its integral over a neighbourhood of
  0 in the quarter plane diverges logarithmically; for the right-angled corners of a square it is
  (s² + t²)^(−1) − (s + t)^(−2).

*Needs:* GeometricMeasureTheory §§1.1 and 1.2; Mathlib `naturalParameterization`, `eVariationOn`,
`MeasureTheory.lintegral`.

### Examples

The round circle (E = 4), its similar images, and the square (E = ∞).

### Dependencies

7.1 uses GeometricMeasureTheory §§1.1–1.2 and Mathlib's variation and Lebesgue integral.

## Downstream consumers

Roadmaps on the theorems of the papers below would state them in this vocabulary:

- the fine structure of area-minimizing hypersurfaces modulo p and Dir-minimizing special
  Q-valued maps (DeLellisHirschMarcheseSpolaorStuvard2026) use 1.1, 1.2, 1.5, 2.2, 2.3 and 2.4;
- stable codimension-one varifolds and area minimizers modulo p (MinterWickramasekera2024) use 1.1,
  1.6, 1.7 and 1.10, and Bellettini's extensions of the Schoen–Simon–Yau and Schoen–Simon theorems
  (Bellettini2025) use 1.3;
- singular sets of stationary 2-valued Lipschitz graphs (HirschSpolaor2026) use 1.3, 1.8 and 1.9;
- multiplicity one in min-max theory (Zhou2020) and generic regularity in dimension 8 (LiWang2025)
  use Layers 3 and 4;
- nonuniformly elliptic Schauder theory (DeFilippisMingione2025) uses Layer 5;
- stable solutions of the free-boundary Allen–Cahn and Bernoulli problems
  (ChanFernandezRealFigalliSerra2026) use Layer 6;
- ℤ/2 harmonic 1-forms (HeWentworthZhang2026) use 1.4 through HarmonicMapsDictionary §7.1;
- Weil–Petersson curves and knot energies (Bishop2025) use 7.1.

## Scope and ownership

**Owned here.** The thirty-two sections above: Q-points, special Q-points, Q-valued maps with their
selection, splitting, decomposition and extension facts, the comparison of two-valued sections with
2-points, homogeneity, the two notions of differentiability, graphs, graph varifolds and graph
currents, regular and singular points, generalised-C¹ maps (Layer 1); Q-valued and special Sobolev
maps, the Dirichlet energy, Dir-minimizers and the frequency function (Layer 2); nonconcentration
of mass, the 𝐅-metric, the boundary double cover and its class, cohomological sweepouts and the
volume spectrum (Layer 3); Almgren–Pitts homotopy classes and widths, almost minimizing varifolds,
the Allen–Cahn energy and its varifolds, and min-max minimal hypersurfaces (Layer 4); integral
functionals, (p, q)-growth and ellipticity, local and relaxed minimizers, the Lebesgue–Serrin–
Marcellini relaxation and the Lavrentiev gap (Layer 5); inner variations and stationary and stable
points (Layer 6); the Möbius energy (Layer 7). The double-well potential and the Allen–Cahn energy
varifold (4.3) are stated here in a section of their own; they belong with
AllenCahnPhaseTransitions, whose §1.1 has the wider class of double-well potentials (C², W ≥ 0
vanishing exactly at ±1 with W″(±1) > 0) and the surface tension σ_W.

**Cited, not restated.**

- Two-valued sections of a vector bundle, their fibre distance, norm and sign cover:
  HarmonicMapsDictionary §7.1; 1.4 states only their comparison with 2-points. Stationary harmonic
  maps into a Riemannian manifold: HarmonicMapsDictionary §4.3, the Dirichlet case of 6.2 recorded in
  a Check.
- Integral currents, push-forward, flat chains and the flat norm, currents, mass, mass measure and
  support modulo p, cycle spaces Z_k(M; G) and B_k(M; G) with their flat and mass topologies, and the
  varifold of a current: GeometricCurrents §§G1, G2, G4c, G4e–G4h, G6.1 and G6.7. The constancy
  theorem modulo p and small fillings modulo p on a compact manifold: GeometricCurrents §§G4l and
  G4m.
- Varifolds, their convergence and compactness, rectifiable and integral varifolds, push-forward,
  the comparison on an embedded M ⊆ ℝ^L, stationarity and regular and singular sets: Varifolds.
- The cube complexes I(m, j), their refinements and nearest-vertex maps:
  PolyhedralAndCubicalComplexesDictionary §§4.1–4.2.
- The first Stiefel–Whitney class of a real line bundle: CharacteristicClasses §1.5. Singular
  cohomology and cup products: AlgebraicTopology §6.2 and Tau Ceti.
- The bounded-Lipschitz distance: MathematicalStatisticsHigherOrderAndResampling §1.2 and Tau Ceti.
- Scalar Sobolev spaces, zero-boundary spaces and traces: PDE §§1.1, 1.2 and 1.6. Local
  vector-valued Sobolev classes and changes of variables: SobolevMapsBetweenManifolds §§1.2 and
  2.2; Sobolev functions on a manifold: SobolevMapsBetweenManifolds §4.1.
- Weak lower semicontinuity of convex energies: VariationalMethods §§1.1–1.2. The Legendre condition:
  EllipticSystemsAndElasticity §1.1. The codimension-one minimal-surface equation:
  RiemannianGeometry/MinimalSurfaces §2.1.
- Noether currents of Lagrangians on jet bundles, among them the currents of translation
  symmetries: LocalVariationalFieldTheory Layer 4, a formal theory; 6.2 here is the analytic first
  inner variation of an integral functional at a Lipschitz map.
- Rectifiable curves, arclength and the arclength integral: GeometricMeasureTheory §§1.1–1.2, which
  DifferentialGeometry's section on rectifiable curves names as their owner. Graph area in every
  codimension: GeometricMeasureTheory §2.2. Sets of finite perimeter and the reduced boundary:
  GeometricMeasureTheory Layer 5 and GeometricMeasureTheory §7.3.

**Outside this roadmap.** Almgren's bi-Lipschitz embedding of A_Q(ℝⁿ) and the existence of
Q-valued traces built on it; the existence and regularity theorems for Dir-minimizers, Almgren's
frequency monotonicity; the existence and regularity theorems of min-max theory, the interpolation
between discrete and continuous sweepouts, Almgren's isomorphism and the Weyl law; the relative
form of almost minimizing varifolds; the phase-transition spectrum of Gaspar–Guaraco
(GasparGuaraco2018, Section 1 and Theorem 6) and the convergence theory of Allen–Cahn critical
points; lower semicontinuity, existence and regularity of minimizers of integral functionals; the
theorems of Freedman, He and Wang on the Möbius energy and the existence of minimizing knots.

## Exact supplier contracts

### From Mathlib

- `Sym`, `Sym.ofVector`, `List.Vector.ofFn`, `Equiv.Perm` and `EuclideanSpace`: the carrier of
  Q-points and the Q-point of a tuple (1.1). `Multiset.sort`: the ordered values of a Q-point of ℝ
  (1.1, 2.1).
- `LipschitzWith`, `HolderWith`, `Measurable`: regularity classes (1.3).
  `LipschitzOnWith.extend_real`: extension of real-valued Lipschitz functions with the same
  constant, McShane's formula, in the extrinsic form of the 𝐅-metric (3.2) and for the pieces of
  the graph current (1.8).
- `HasFDerivAt`, `Asymptotics.IsLittleO`, `LipschitzWith.ae_differentiableAt` and
  `LipschitzOnWith.ae_differentiableWithinAt`: differentiability and Rademacher's theorem for
  Q = 1 (1.6). `AnalyticOnNhd`: analytic sheets (1.9).
- `MeasureTheory.Measure.euclideanHausdorffMeasure`, `MeasureTheory.Measure.toSphere`,
  `MeasureTheory.lintegral`, `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul`:
  Hausdorff and surface measure, lower integrals and change of variables (1.7, 2.4, 5.1, 6.1).
- `IsCoveringMap`: covering maps (1.4, 3.3). `Metric.ball`, `MeasureTheory.Measure`: balls and
  measures (3.1).
- `fderiv`, `ContDiffOn`, `ContDiff`: Hessians and diffeomorphisms (5.3, 6.1).
  `MeasureTheory.MemLp`: Lᵖ membership (2.1, 5.5). `Convex.toWeakSpace_closure` and `ConvexOn`:
  weak closedness of closed convex sets and convex integrands (5.6). `Distribution`, `HasDerivAt`,
  `LinearMap.trace`, `LipschitzOnWith`: distributions, derivatives in t, the divergence of a vector
  field and Lipschitz maps (6.2).
- `naturalParameterization`, `eVariationOn`: arclength (7.1).

### From Tau Ceti

- `TauCeti.W1p`, `TauCeti.W1p.value`, `TauCeti.W1p.gradient`, `TauCeti.HasWeakFDerivOn`,
  `TauCeti.Wkp0` and `TauCeti.Wkp0.extendByZeroₗᵢ`: scalar Sobolev spaces as value–gradient pairs, and
  zero extension (2.1, 2.3, 5.1, 5.5). `TauCeti.W1p.posPart`: the positive part of a
  function of W^(1,p), p < ∞, with weak gradient 1_(u>0)∇u (2.1).
- `TauCeti.mapDirichletEnergyOn`: the Dirichlet energy of maps from a Euclidean domain, half the
  squared Frobenius norm of the derivative (2.1, 5.1).
- `TauCeti.CountablyRectifiable`: countable rectifiability (1.7).
- `Distribution.IsIntegerRectifiable` and `Distribution.exists_isIntegerRectifiable_of_bilipschitz`:
  integer-rectifiable currents on an open subset of a finite-dimensional inner product space, and
  the current of a map Lipschitz on ℝᵏ and antilipschitz on a measurable set of finite volume,
  acting by the pullback integral over that set: each term of the graph current (1.8).
- `MeasureTheory.boundedLipschitzDist`: the bounded-Lipschitz distance of measures on a
  pseudo-emetric space (3.2).
- `TopCat.singularCup`: the cup product on singular cohomology (3.4).
- `TauCeti.riemannianVolume`: the Riemannian volume (4.3).

### From TauCetiRoadmap.GeometricCurrents

§G1 (mass and mass measure), §G2 (integer-rectifiable currents, Lipschitz push-forward, weighted
coarea), §G4c (flat norm), §G4e (flat chains, mass and mass measure modulo p, reduced
representatives), §G4f (integral currents modulo p), §G4g (support modulo p), §G4h (cycle spaces
Z_k(M; G), B_k(M; G), flat topology, continuity of ∂), §G6.1 (associated varifold), §G6.7 (varifold
of a current modulo p). Assumed: as stated there, for compact boundaryless M.

§G4l (the constancy theorem modulo p, for oriented and nonorientable connected open sets, with
its converse), used in 3.3 for U = M and p = 2; §G4m (small fillings of cycles modulo p of small
flat norm on a compact boundaryless manifold, with a linear mass bound in the flat norm, so that
B_k(M; ℤ/p) is open and closed in Z_k(M; ℤ/p)), used in 3.3 and 3.4 for k = n and p = 2.

### From TauCetiRoadmap.Varifolds

§1.2 (Grassmann bundle), §1.3 (varifolds, weight, mass), §1.4 (convergence and compactness), §2.2
(rectifiable and integral varifolds v(Γ, θ)), §2.3 (varifold of a C¹ submanifold), §3.1
(push-forward), §4.3 (stationarity), §5.2 (varifolds on M ⊆ ℝ^L), §9.1 (regular and singular sets).

### From TauCetiRoadmap.GeometricMeasureTheory

§1.1 (arclength factorization), §1.2 (arclength integral, reparametrization), §2.2 (graph area
√det(I + A*A) in every codimension), Layer 5 and §7.3 (finite perimeter and reduced boundary,
Euclidean and Riemannian).

### From TauCetiRoadmap.PDE

§1.1 (`TauCeti.W1p`, weak derivatives), §1.2 (W^(k,p)_0 and zero extension), §1.6 (traces on
bounded Lipschitz domains and ker T = W^(1,p)_0 for p < ∞).

### From TauCetiRoadmap.SobolevMapsBetweenManifolds

§1.2 (W^(1,p)_loc(Ω; F)), §2.2 (change of variables by C¹ maps with invertible derivative), §4.1
(Sobolev functions on a manifold).

### From TauCetiRoadmap.VariationalMethods

§1.1 (energies, sequential weak lower semicontinuity), §1.2 (convex energies are weakly lower
semicontinuous).

### From TauCetiRoadmap.EllipticSystemsAndElasticity

§1.1 (the Legendre and Legendre–Hadamard conditions).

### From TauCetiRoadmap.MathematicalStatisticsHigherOrderAndResampling

§1.2 (the bounded-Lipschitz distance and its values on Dirac masses).

### From TauCetiRoadmap.AlgebraicTopology

§6.2 (cup products on singular cohomology).

### From TauCetiRoadmap.CharacteristicClasses

§1.5 (w₁ of a real line bundle as the pullback of the generator of H¹(ℝP^∞; ℤ/2), and its values on
the trivial and Möbius lines over S¹).

### From TauCetiRoadmap.RiemannianGeometry/MinimalSurfaces

§2.1 (the area integrand √(1 + |Du|²) and the minimal-surface equation of codimension-one graphs).

### From TauCetiRoadmap.HarmonicMapsDictionary

§7.1 (two-valued sections of a vector bundle, fibre distance, sign cover); §4.3 (stationary harmonic
maps and the stress–energy tensor), in a Check of 6.2.

### From TauCetiRoadmap.PolyhedralAndCubicalComplexesDictionary

§4.1 (cube complexes), §4.2 (the grid complexes I(m, j), refinements X(j) and nearest-vertex maps
n(i, j)).

## References

- **DeLellisSpadaro2011.** C. De Lellis, E. N. Spadaro, *Q-valued functions revisited*, Mem. Amer.
  Math. Soc. 211 (2011), no. 991; arXiv 0803.0060.
- **DeLellisSpadaro2015.** C. De Lellis, E. Spadaro, *Multiple valued functions and integral
  currents*, Ann. Sc. Norm. Super. Pisa Cl. Sci. 14 (2015); arXiv 1306.1188.
- **DeLellisHirschMarcheseStuvard2022.** C. De Lellis, J. Hirsch, A. Marchese, S. Stuvard, *Area
  minimizing currents mod 2Q: linear regularity theory*, Comm. Pure Appl. Math. 75 (2022), 83–127;
  arXiv 1909.03305.
- **DeLellisHirschMarcheseSpolaorStuvard2026.** C. De Lellis, J. Hirsch, A. Marchese, L. Spolaor,
  S. Stuvard, *Fine structure of the singular set of area-minimizing hypersurfaces modulo p*, Acta
  Math. 237 (2026); arXiv 2201.10204.
- **MinterWickramasekera2024.** P. Minter, N. Wickramasekera, *A structure theory for stable
  codimension 1 integral varifolds with applications to area minimising hypersurfaces mod p*,
  J. Amer. Math. Soc. 37 (2024); arXiv 2111.11202.
- **HirschSpolaor2026.** J. Hirsch, L. Spolaor, *Dimension of the singular set for 2-valued
  stationary Lipschitz graphs*, Duke Math. J. 175 (2026); arXiv 2401.00279.
- **Bellettini2025.** C. Bellettini, *Extensions of Schoen–Simon–Yau and Schoen–Simon theorems via
  iteration à la De Giorgi*, Invent. Math. 240 (2025); arXiv 2310.01340.
- **HeWentworthZhang2026.** S. He, R. Wentworth, B. Zhang, *ℤ/2 harmonic 1-forms, ℝ-trees, and the
  Morgan–Shalen compactification*, Invent. Math. 245 (2026); arXiv 2409.04956.
- **MarquesNeves2014.** F. C. Marques, A. Neves, *Min-max theory and the Willmore conjecture*, Ann.
  of Math. 179 (2014); arXiv 1202.6036.
- **MarquesNeves2016.** F. C. Marques, A. Neves, *Morse index and multiplicity of min-max minimal
  hypersurfaces*, Camb. J. Math. 4 (2016); arXiv 1512.06460.
- **MarquesNeves2017.** F. C. Marques, A. Neves, *Existence of infinitely many minimal hypersurfaces
  in positive Ricci curvature*, Invent. Math. 209 (2017); arXiv 1311.6501.
- **MarquesNeves2018.** F. C. Marques, A. Neves, *Morse index of multiplicity one min-max minimal
  hypersurfaces*, arXiv 1803.04273 (2018), cited in the numbering of its second version.
- **Almgren1962.** F. J. Almgren, *The homotopy groups of the integral cycle groups*, Topology 1
  (1962), 257–299; cited as MarquesNeves2017 Section 3.1 cites it, at its Theorem 2.4.
- **DePauwHardt2014.** T. De Pauw, R. Hardt, *Some basic theorems on flat G chains*, J. Math. Anal.
  Appl. 418 (2014), 1047–1061; cited as DeLellisHirschMarcheseSpolaorStuvard2026 Section 12.4 cites
  it, at its Theorem 7.6.
- **Zhou2020.** X. Zhou, *On the multiplicity one conjecture in min-max theory*, Ann. of Math. 192
  (2020); arXiv 1901.01173.
- **LiWang2025.** Y. Li, Z. Wang, *Minimal hypersurfaces for generic metrics in dimension 8*,
  Invent. Math. 240 (2025); arXiv 2205.01047.
- **Guaraco2018.** M. A. M. Guaraco, *Min-max for phase transitions and the existence of embedded
  minimal hypersurfaces*, J. Differential Geom. 108 (2018); arXiv 1505.06698.
- **GasparGuaraco2018.** P. Gaspar, M. A. M. Guaraco, *The Allen–Cahn equation on closed manifolds*,
  Calc. Var. Partial Differential Equations 57 (2018); arXiv 1608.06575.
- **DeFilippisMingione2025.** C. De Filippis, G. Mingione, *The sharp growth rate in nonuniformly
  elliptic Schauder theory*, Duke Math. J. 174 (2025), 1775–1848; arXiv 2401.07160.
- **ChanFernandezRealFigalliSerra2026.** H. Chan, X. Fernández-Real, A. Figalli, J. Serra, *Global
  stable solutions to the free boundary Allen–Cahn and Bernoulli problems in 3D are one-dimensional*,
  J. Amer. Math. Soc. 39 (2026); arXiv 2503.21245.
- **Bishop2025.** C. J. Bishop, *Weil–Petersson curves, β-numbers, and minimal surfaces*, Ann. of
  Math. 202 (2025).
- **OHara1991.** J. O'Hara, *Energy of a knot*, Topology 30 (1991); cited as Bishop2025 cites it,
  without a locator.
- **HutchinsonTonegawa2000.** J. E. Hutchinson, Y. Tonegawa, *Convergence of phase interfaces in the
  van der Waals–Cahn–Hilliard theory*, Calc. Var. Partial Differential Equations 10 (2000); cited as
  Guaraco2018 cites it, without a locator.
