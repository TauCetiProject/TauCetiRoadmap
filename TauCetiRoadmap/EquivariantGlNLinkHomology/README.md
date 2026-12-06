# Roadmap: equivariant gl(N) link homology, its deformations and the sl(N) concordance invariants

**Summary.** For every rank `N ≥ 1` the gl(N) foams of the [Foams](../Foams/README.md) roadmap
assign to an oriented link diagram whose components carry labels in `{1, …, N}` a bounded complex of
webs and foams over the equivariant ring `Λ_N = ℤ[e₁, …, e_N]`, the `GL_N`-equivariant cohomology
of a point. Its homology is the equivariant colored Khovanov–Rozansky homology. Every other theory
of this kind is a base change of it: a ring map `Λ_N → R` is the same thing as a monic polynomial
`P` of degree `N` over `R`, the image of the circle polynomial
`P_N(x) = xᴺ − e₁xᴺ⁻¹ + ⋯ + (−1)ᴺe_N`, and the specialization along it is the theory whose
`1`-labelled circle carries `R[x]/(P)`. Khovanov–Rozansky's `sl(N)` homology is `P = xᴺ`, Gornik's
deformation is `P = xᴺ − 1`, Krasner's equivariant theory is the generic traceless `P`, and at
`N = 2` the theories are Khovanov's rank-two Frobenius extensions `R[X]/(X² − hX − t)`, with
`h = e₁` and `t = −e₂`. This roadmap builds the equivariant complex and its invariance, computes
its specializations when `P` splits, organizes the passage from the undeformed to the deformed
theory by spectral sequences, and constructs the concordance invariants of Lobb, Lewark, Wu and
Lewark–Lobb with their slice-genus bounds. Rasmussen's invariant is the case `N = 2`.

The headline theorems are these.

- *Universal invariance.* For every colored oriented tangle diagram the complex over `Λ_N` is, up
  to homotopy equivalence specified move by move, an invariant of the colored tangle, with integral
  coefficients; for every ring map `φ : Λ_N → R` the specialized complex is its base change. Over a
  graded `R` with `φ` homogeneous the link homology is bigraded, `e_i` having quantum degree `−2i`
  and the dot `x` quantum degree `−2`; for `1`-labelled links at `e = 0` its graded Euler
  characteristic is the unreduced `sl(N)` polynomial.
- *The split deformation theorem.* If `P = ∏_λ (x − λ)^{N_λ}` splits over `R` with distinct roots
  whose pairwise differences are units, the homology of a colored link `L(a₁, …, a_k)` is isomorphic,
  after a shift of cochain degree on each summand, to the direct sum over all decompositions `a_i = Σ_λ b_{i,λ}`
  with `0 ≤ b_{i,λ} ≤ N_λ` of the tensor products over the roots `λ` of the undeformed
  `gl(N_λ)` homologies of `L(b_{1,λ}, …, b_{k,λ})` (Rose–Wedrich). If all roots are simple and all
  labels are `1`, the homology is free of rank `Nᵏ`, with a basis indexed by the colorings of the
  `k` components by roots; the coloring `c` lies in cochain degree
  `Σ_{i<j, c(i) ≠ c(j)} 2·lk(K_i, K_j)` (Gornik's theorem, Lee's theorem at `N = 2`).
- *Spectral sequences.* For constants `P` over a field the quantum grading becomes a filtration
  whose spectral sequence starts at Khovanov–Rozansky homology and converges to the associated
  graded of the deformed homology (Lee, Gornik, Wu), which the split deformation theorem
  computes.
- *The `sl(N)` concordance invariants.* For a knot `K` and a polynomial `P ∈ ℂ[x]` of degree
  `N ≥ 2` with simple roots, the deformed homology is `N`-dimensional in cochain degree `0`, and
  its filtration degrees `j_1(K) ≤ ⋯ ≤ j_N(K)` satisfy `|j_r(K₀) − j_r(K₁)| ≤ 2(N − 1)g` whenever
  `K₀` and `K₁` cobound a connected genus-`g` surface in `S³ × [0, 1]`. For `P = xᴺ − 1` they are
  the degrees of the unknot shifted by `(N − 1)·s_N(K)`, and `s_N` is a homomorphism from the smooth
  concordance group to `(2/(N − 1))ℤ` with `|s_N(K)| ≤ 2g_s(K)`, equal to `2g_s(K)` on knots with a
  positive diagram, so in particular on positive torus knots (a further proof of the Milnor
  conjecture); `s_2` is Rasmussen's `s`. Reduced homology with a root `α` gives slice-torus
  invariants `s̃_{P,α}` for every such `P` (Lewark–Lobb), the colored theories give Wu's bounds
  `|s_P^{(m)}(K)| ≤ 2m(N − m)g_s(K)`, and the filtration of the potential `xᴺ − xᴺ⁻¹` gives Lewark and
  Lobb's piecewise linear invariant `ℷ_N(K) : [0, 1] → ℝ` (gimel).

The roadmap builds on [Foams](../Foams/README.md), which supplies the Robert–Wagner evaluation over
`Λ_N`, the circle algebras with their Frobenius structure and coefficient changes, the gl(N) foam
monoidal 2-category and its disk categories; on the GlNLinkHomologyFunctoriality roadmap, whose
complexes over the foam disk categories, Gaussian elimination and homology functors (its Layer 1)
are used here, and which makes the theory of this roadmap functorial, without sign ambiguity,
under colored link cobordisms in `ℝ³ × [0, 1]` and, for `1`-labelled links, in `S³ × [0, 1]`; on [KhovanovHomology](../KhovanovHomology/README.md) for diagram carriers, smooth links and
the movie presentation of link cobordisms; on
[SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) for spectral
sequences of filtered complexes; and on [GeometricTopology](../GeometricTopology/README.md) for
concordance, slice genus and torus knots. Downstream, the EquivariantKhovanovHomology roadmap
develops the case `N = 2` on Khovanov's Bar-Natan complexes from the rank-two specializations of
Layers 1 and 5–7 here, and defines Rasmussen's invariant over every field.

Layer 1 is the algebra of coefficients: the universal ring, its specializations, changes of
variable and the circle algebras with their split decompositions. Layer 2 builds the colored
tangle complexes and their homology, Layer 3 proves invariance. Layer 4 records the maps of link
cobordisms, which GlNLinkHomologyFunctoriality constructs. Layer 5 is the Karoubi-envelope analysis of split specializations: the
split deformation theorem and the generalized Lee theorem. Layer 6 is filtrations and spectral
sequences, and Layer 7 the concordance invariants and their applications.

## Conventions

1. **Rank and labels.** `N ≥ 1` is the rank. Tangle components carry labels in `{1, …, N}`; webs
   carry labels in `{0, …, N}`, with `0`-labelled edges erased (Foams §§0.7, 2.2) and webs or foams
   with a label above `N` zero (Foams §2.3). A *colored link* `L(a₁, …, a_k)` has components
   `K₁, …, K_k` labelled `a₁, …, a_k`. Labels `a` correspond to the fundamental representations
   `Λᵃℂᴺ`.
2. **The equivariant ring and the gradings.** `Λ_N` is Foams' equivariant ring, identified with
   `ℤ[X₁, …, X_N]^{S_N}` by `e_i ↦ e_i(X₁, …, X_N)`, with Foams' normalization `σ = 1`. Foam degree
   `d` is Foams' (`deg e_i = 2i`, a dot `x` on a `1`-labelled facet of degree `2`), and the quantum
   degree is `j = −d`. Thus **`x` has quantum degree `−2` and `e_i` has quantum degree `−2i`**, and
   `P_N(x)` is homogeneous of quantum degree `−2N`. At `N = 2` with `h = e₁`, `t = −e₂` this puts
   `x`, `h`, `t` in quantum degrees `−2`, `−2`, `−4`. Shifts are Foams' `(M{a})_d = M_{d−a}`; the quantum shift raising quantum degrees by
   `k` is `{−k}`.
3. **The circle polynomial and circle algebras.** `P_N(x) = Σ_{i=0}^{N} (−1)ⁱ e_i xᴺ⁻ⁱ` with
   `e₀ = 1`, so `P_N(x) = ∏_j (x − X_j)` in `ℤ[X₁, …, X_N][x]`. For `0 ≤ a ≤ N`, `A_(a,N)` is
   Foams' circle algebra (Foams §2.11) and the `a`-labelled circle has state module
   `A_(a,N){−a(N − a)}`. Eliminating `b₁, …, b_{N−1}` identifies `A_(1,N)` with `Λ_N[x]/(P_N(x))`,
   basis `1, x, …, xᴺ⁻¹`, trace `ε(xᴺ⁻¹) = 1` and `ε(xⁱ) = 0` for `i < N − 1`.
4. **Coefficients.** A *coefficient system* is a commutative ring `R` with a ring map
   `φ : Λ_N → R`; it is *graded* when `R` is a `ℤ`-graded commutative ring (Mathlib
   `GradedRing`, the index being the quantum degree) and `φ` is homogeneous, and *constant* when `R` is
   concentrated in degree `0`. Its polynomial is `P_φ = φ(P_N) ∈ R[x]`, monic of degree `N`.
5. **Roots.** `P` is *split* with root multiset `Σ` if `P = ∏_{λ∈Σ} (x − λ)` in `R[x]`; it is
   *split with unit gaps* if moreover `λ − μ` is a unit of `R` for distinct elements `λ ≠ μ` of
   `Σ`, and then `N_λ` denotes the multiplicity of `λ`. It is *split separable* if it is split with
   unit gaps and every multiplicity is `1` (`IsSplitSeparable`). Over `ℂ`, "simple roots" means split separable, and
   `P = ∂w` for the potential `w` of the matrix factorization literature.
6. **Complexes and crossings.** Complexes are cochain complexes, shape `ComplexShape.up ℤ`, with
   the Koszul sign and reordering conventions of GlNLinkHomologyFunctoriality, Conventions. The
   positive crossing is that of DiagrammaticCoherence §1.4, with
   `TauCeti.OrientedPDCode.crossingSign` equal to `1`; at a positive crossing of two `1`-labelled
   strands the oriented smoothing sits in cochain degree `0`.
7. **Knots in `S³`.** Knots are Tau Ceti's
   `SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)`, compared with
   diagrams through the affine chart and generic presentations of KhovanovHomology §§7.3, 4.6. Linking numbers of disjoint sets of
   components are half the signed count of the crossings between them.
8. **Normalization of concordance invariants.** A *slice-torus invariant* is a homomorphism `ν`
   from the smooth concordance group to `ℝ` with `ν(K) ≤ 2g_s(K)` for all `K` and
   `ν(T(p, q)) = (p − 1)(q − 1)` for coprime `p, q ≥ 1` (Lewark, *Rasmussen's spectral sequences and
   the sl_N-concordance invariants*, Definition in §1, normalized as there). In this normalization
   Rasmussen's `s` and `2τ` are slice-torus invariants. The matrix factorization literature computes
   the homology of the mirror (Rose–Wedrich, Theorem 2) and Lewark–Lobb normalize by `g_s` instead
   of `2g_s`; every invariant below is stated in this roadmap's convention, and its relation to the
   cited normalization is recorded where it is defined.
9. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.EquivariantGlNLinkHomology`; every other target of this roadmap is
   described in prose.

## Layer 1: coefficients and circle algebras

### 1.1 The universal ring and its specializations

Prove that ring maps `φ : Λ_N → R` correspond bijectively to monic polynomials of degree `N` in
`R[x]`, by `φ ↦ φ(P_N)`; the inverse sends `P = xᴺ + Σ_{i≥1} p_i xᴺ⁻ⁱ` to the map
`e_i ↦ (−1)ⁱ p_i` (`circlePolynomial`, `specialization`, `map_circlePolynomial_specialization`). For a graded `R`,
`φ` is homogeneous exactly when `p_i` has quantum degree `−2i`. Prove that a specialization
followed by a ring map `R → S` is the specialization of the image polynomial, so that every
construction of this roadmap over `(R, φ)` is the base change of the universal one over `Λ_N`, and
every named theory below is a row of the following table, not a separate construction.

| Theory | Ring `R` | Polynomial `P` | Graded |
| --- | --- | --- | --- |
| equivariant (universal) | `Λ_N` | `P_N` | yes |
| `U(1)ᴺ`-equivariant | `ℤ[X₁, …, X_N]` | `∏_j (x − X_j)` | yes |
| Khovanov–Rozansky `sl(N)` | `ℤ` | `xᴺ` | yes |
| Gornik | `ℤ` (split with unit gaps over `ℤ[ζ_N, 1/N]`) | `xᴺ − 1` | no |
| graded Gornik | `ℤ[β]`, `β` of quantum degree `−2` | `xᴺ − βᴺ` | yes |
| Krasner | `ℚ[a₀, …, a_{N−2}]` | `xᴺ + a_{N−2}xᴺ⁻² + ⋯ + a₀` | yes |
| Lewark–Lobb `ℷ` potential | `ℤ` | `xᴺ − xᴺ⁻¹` | no |
| rank two | `ℤ[h, t]` | `x² − hx − t` | yes |

The `U(1)ᴺ`-equivariant ring is free of rank `N!` over `Λ_N` (Mathlib's symmetric polynomials and
the fundamental theorem); after inverting the Vandermonde product its polynomial is split separable.
Krasner's ring is the coordinate ring of the traceless polynomials, which every polynomial over a
`ℚ`-algebra reaches by the change of variable of §1.2 (Krasner, *Equivariant sl(n)-link homology*,
Theorem 2, whose unknot invariant is `ℚ[a₀, …, a_{N−2}][x]/(xᴺ + a_{N−2}xᴺ⁻² + ⋯ + a₀)`).

*Needs:* Foams Conventions (the equivariant ring), §0.7; Mathlib `MvPolynomial.eval₂Hom`,
`MvPolynomial.esymmAlgEquiv`, `MvPolynomial.symmetricSubalgebra`, `Polynomial.Monic`.

**Checks.**
- `N = 2`: `P_2 = x² − e₁x + e₂`, and the map to `ℤ[h, t]` with `e₁ ↦ h`, `e₂ ↦ −t` gives
  `x² − hx − t`, the universal rank-two pair of §1.4. Sending `e₂ ↦ t` instead
  gives `x² − hx + t`, whose Lee value at `(h, t) = (0, 1)` is `x² + 1`, with no roots in `ℚ`.
- `N = 1`: `P_1 = x − e₁`, `A_(1,1) = Λ₁`, and every specialization has circle algebra `R`.

### 1.2 Changes of variable and rescaling

For `a ∈ R` the substitution `x ↦ x + a` carries `R[x]/(P(x))` to `R[x]/(P(x + a))`; prove that it
is induced by the ring automorphism of `Λ_N` (over `ℤ[a]`) with `P_N(x + a) = Σ (−1)ⁱ e_i' xᴺ⁻ⁱ`,
`e_k' = Σ_{i ≤ k} binom(N − i, k − i)(−a)^{k−i} e_i`, which is homogeneous when `a` has quantum
degree `−2`, and that it preserves the trace of Conventions 3 (the coefficient of `xᴺ⁻¹`).
Hence every construction of this roadmap is natural under changes of variable. When `N` is a unit
of `R`, `a = −p₁/N` makes `P` traceless. For a unit `c ∈ R`, `x ↦ cx` identifies the theory of
`P(x)` with that of `c⁻ᴺP(cx)` after the scalar twist of the trace by `c^{N−1}`. Over `ℂ`, polynomials whose root multisets
differ by an affine map `λ ↦ aλ + b` give isomorphic homology (Wu, *Generic deformations of the
colored sl(N)-homology for links*, Proposition 1.4); this is the composite of the two operations
above.

*Needs:* §1.1; Foams §0.8 (transport of Frobenius structures along trace-preserving isomorphisms).

**Checks.**
- At `N = 2`: `e₁' = e₁ − 2a`, `e₂' = e₂ − ae₁ + a²`; with `h = e₁`, `t = −e₂` this is
  `h' = h − 2a`, `t' = t + ha − a²`, the rank-two change of variable of §1.4.

### 1.3 Circle algebras over a coefficient system and their split decompositions

For a coefficient system `(R, φ)` and `0 ≤ a ≤ N` let `A_(a,P) = R ⊗_{Λ_N} A_(a,N)`, with Foams'
Frobenius structure, Schur basis and coefficient change (Foams §2.11); `A_(1,P) = R[x]/(P)`
(`circleAlgebra`). Prove the following.

- *Split separable case.* If `P` is split separable with roots `Σ`, the evaluation at the roots is
  an `R`-algebra isomorphism `R[x]/(P) ≅ R^Σ` (`circleAlgebraEval`, `circleAlgebraEval_bijective`), with orthogonal idempotents
  the Lagrange polynomials `e_λ = ∏_{μ≠λ} (x − μ)/(λ − μ)`, `x e_λ = λe_λ`, and trace
  `ε(e_λ) = ∏_{μ≠λ} (λ − μ)⁻¹`. More generally `A_(a,P) ≅ R^{binom(Σ, a)}`, the product indexed by
  `a`-element subsets `A ⊂ Σ`, with the symmetric Lagrange idempotents of Robert–Wagner
  (*A closed formula for the evaluation of sl_N-foams*, Definition 4.5) and of
  Ehrig–Tubbenhauer–Wedrich (*Functoriality of colored link homologies*, Lemma 2.28), each `e_A`
  acting on the decoration `f(c₁, …, c_a)` by `f(A)`.
- *Split case with unit gaps.* If `P = ∏_λ (x − λ)^{N_λ}` splits with unit gaps, then
  `A_(a,P) ≅ ∏ ⨂_λ A_(b_λ, (x − λ)^{N_λ})`, the product over the `(b_λ)` with `Σ_λ b_λ = a` and
  `0 ≤ b_λ ≤ N_λ` (Rose–Wedrich, *Deformations of colored sl(N) link homologies via foams*,
  Theorem 13 in §3.3, the decomposition of the `Σ`-deformed Grassmannian cohomology ring, stated there over `ℂ`), and each factor is isomorphic, by `x ↦ x + λ`, to the undeformed `A_(b_λ, x^{N_λ})`.
- The idempotents are compatible with Foams' coefficient change and with the multiplication and
  comultiplication of circle algebras.

The sources state these decompositions over `ℂ` (Ehrig–Tubbenhauer–Wedrich note that `ℚ` suffices
when the roots are rational, in the text following Lemma 2.28); the idempotents are interpolation
polynomials in which only differences of distinct roots are inverted, and this roadmap states the
decompositions over every commutative ring with unit gaps, by Mathlib's Chinese remainder theorem
for the pairwise comaximal ideals `((x − λ)^{N_λ})`.

*Needs:* §1.1; Foams §§0.8, 2.11; Mathlib `Ideal.quotientInfRingEquivPiQuotient`,
`IsCoprime.pow`, `Lagrange.basis`.

**Checks.**
- `N = 2`, `Σ = {α, β}`: `e_α = (x − β)/(α − β)` and `ε(e_α) = (α − β)⁻¹`, the rank-two split case of §1.4.
- `N = 3`, `P = x³ − x`, `Σ = {0, 1, −1}` over `ℤ[1/2]`: `e₀ = 1 − x²`, `e_1 = (x² + x)/2`,
  `e_{−1} = (x² − x)/2`, summing to `1`; over `ℤ` the gap `1 − (−1) = 2` is not a unit and
  `ℤ[x]/(x³ − x)` has only the idempotents `0`, `1`, `x²`, `1 − x²`.

### 1.4 The rank-two layer

At `N = 2` write `h = e₁` and `t = −e₂`, so that `Λ₂ = ℤ[h, t]` and `P_2 = x² − hx − t`. Record,
from Foams' computation at `N = 2`, `a = 1` (Foams §2.11), the universal rank-two pair
`ℤ[h, t] ⊂ A_(1,2) = ℤ[h, t][x]/(x² − hx − t)`: basis `1, x`, trace `ε(1) = 0`, `ε(x) = 1`, dual
basis `(x − h, 1)` of `(1, x)`, comultiplication `Δ(1) = 1 ⊗ x + x ⊗ 1 − h(1 ⊗ 1)` and
`Δ(x) = x ⊗ x + t(1 ⊗ 1)`, with `x`, `h`, `t` in quantum degrees `−2`, `−2`, `−4` (Conventions 2).
Deduce the rank-two cases of §§1.1–1.3 as corollaries: ring maps `ℤ[h, t] → R` are the pairs
`(h, t) ∈ R²`, and the specialized circle algebra is `R[x]/(x² − hx − t)` with the base-changed
Frobenius structure (§1.1); the changes of variable `x ↦ x + a` act by `h' = h − 2a`,
`t' = t + ha − a²`, and the rescaling `x ↦ cx` by `(h, t) ↦ (c⁻¹h, c⁻²t)` with the trace twisted
by `c` (§1.2); and if `x² − hx − t = (x − α)(x − β)` with `α − β` a unit, the idempotents are
`e_α = (x − β)/(α − β)`, `e_β = (x − α)/(β − α)`, with `ε(e_α) = (α − β)⁻¹` and
`ε(e_β) = (β − α)⁻¹` (§1.3). Nothing at `N = 2` is constructed separately from the general rank.

*Needs:* §§1.1–1.3; Foams §2.11.

**Checks.**
- `(ε ⊗ id)Δ(x) = ε(x)x + tε(1) = x` and `(ε ⊗ id)Δ(1) = ε(1)x + ε(x)·1 − hε(1) = 1`.
- The Gram matrix of the trace pairing in the basis `1, x` is `[[0, 1], [1, h]]`, of determinant
  `−1`, a unit of `ℤ[h, t]`.

### Dependencies

Mathlib: multivariate and symmetric polynomials, monic polynomials, the Chinese remainder theorem,
Lagrange interpolation. Foams Conventions, §§0.7–0.8, 2.11.

## Layer 2: colored tangle complexes and their homology

### 2.1 Colored tangle diagrams

A *colored tangle diagram* of rank `N` is a colored oriented tangle diagram in the sense of
GlNLinkHomologyFunctoriality §2.1 (an open model of KhovanovHomology §1.6 with orientations,
labels in `{1, …, N}` and a numbering of crossings). Its boundary profile, its presentation
`𝒟(X₁, …, X_k)` by a planar operation of Foams §7.2 and one-crossing diagrams, and the comparison
of closed diagrams with planar oriented PD-codes are those of GlNLinkHomologyFunctoriality §2.1. A
colored PD-code is a planar oriented PD-code with a label function on
`TauCeti.OrientedPDCode.Component`.

*Needs:* GlNLinkHomologyFunctoriality §2.1; KhovanovHomology §1.6; Foams §7.2; Tau Ceti
`TauCeti.OrientedPDCode`, `TauCeti.OrientedPDCode.Component`, `TauCeti.PDCode.IsPlanar`.

### 2.2 Crossing complexes

For labels `(a, b)` (`a` on the overstrand) and each sign, define the crossing complex of
Ehrig–Tubbenhauer–Wedrich, Definition 3.3: for `0 ≤ k ≤ min(a, b)` the ladder web with rungs
labelled `a − b + k` and `k` when `a ≥ b`, and its mirror image with rungs `b − a + k` and `k` when
`a < b`, a `0`-labelled rung erased, in cochain degree `k` for a positive crossing and `−k` for a
negative one, with the differentials of their Figure 6 and the shifts of their Definition 3.3, translated by
the dictionary between their `q`-powers and Foams' shifts which the `(1, 1)` case fixes; terms with
a label above `N` vanish by Foams §2.3. Prove that every differential is a degree-zero morphism of
Foams' foam 2-category over `Λ_N` (Foams §4.1) and that `d² = 0`. For `(1, 1)` the complex is the
oriented smoothing in degree `0` and the merge–split web with a `2`-labelled rung in degree `±1`,
with the zip or unzip foam (Foams §6.1) as differential.

*Needs:* §2.1; Foams §§2.3, 4.1, 6.1, 6.2.

**Checks.**
- `(1, 1)` at `N = 1`: the merge–split web has a `2`-labelled edge and vanishes, so the crossing
  complex is the oriented smoothing alone, and gl(1) homology does not see crossings.
- `(2, 2)` at `N = 3`: the terms `k = 0, 1` survive and `k = 2` (a rung labelled `4`) vanishes; at
  `N = 2` only `k = 0` survives.

### 2.3 Tangle complexes and colored link homology

Work in the DG canopolis of complexes over Foams' rank-`N` disk categories, GlNLinkHomologyFunctoriality
§§1.1–1.2, with its Gaussian elimination (§1.3) and homology functors (§1.4). For a
colored tangle diagram `D = 𝒟(X₁, …, X_k)` define `⟦D⟧ = 𝒟_*(⟦X₁⟧, …, ⟦X_k⟧)`; prove that it is
independent of the presentation, that renumbering crossings acts by the relabelling isomorphisms,
and that gluing diagrams is insertion of complexes. For a coefficient system `(R, φ)` define
`⟦D⟧_φ` by scalar change, and for a closed diagram the *colored gl(N) homology*
`KhR_N(D; φ) = H(⟦D⟧_φ)`, bigraded when `φ` is graded and singly graded otherwise. The
equivariant theory is `φ = id_{Λ_N}`: `KhR_N(D; Λ_N)` is a finitely generated bigraded
`Λ_N`-module, the equivariant colored Khovanov–Rozansky homology of Ehrig–Tubbenhauer–Wedrich,
Definition 3.7. Prove that for every closed diagram the complex `⟦D⟧_{Λ_N}` is a bounded complex of
finite free graded `Λ_N`-modules (Foams §2.10 and GlNLinkHomologyFunctoriality §1.4), and that
specialization commutes with the homology functor at the chain level.

*Needs:* §§2.1–2.2; GlNLinkHomologyFunctoriality §§1.1–1.4; Foams §§2.10, 7.1–7.3.

**Checks.**
- The crossingless `a`-labelled unknot has `KhR_N = A_(a,P){−a(N − a)}` in cochain degree `0`; for
  `a = 1` and `P = xᴺ` its quantum degrees are `N − 1, N − 3, …, 1 − N`, the quantum integer
  `[N] = (qᴺ − q⁻ᴺ)/(q − q⁻¹)`.

### 2.4 The Euler characteristic

For a `1`-labelled closed diagram and `P = xᴺ`, compute the graded Euler characteristic of
`KhR_N(D; ℤ)` from the cube of resolutions, the MOY evaluation of webs being the graded rank of
their state modules (Robert–Wagner, Theorem 3.30 and Corollary 4.3; Foams §2.10). For the closure
`TauCeti.BraidWord.closure` of a braid word `β`, read with `σᵢ` a positive crossing, prove that it
is the image of `TauCeti.KnotTheory.homflySpecialization K N (TauCeti.KnotTheory.MarkovBraid.homfly K β)`
under `q ↦ q⁻¹`, for every field `K`: the unreduced `sl(N)` polynomial, with skein relation
`q⁻ᴺP(L₊) − qᴺP(L₋) = (q⁻¹ − q)P(L₀)` and unknot value `[N]`. For a general colored diagram the
graded Euler characteristic is the MOY colored `sl(N)` invariant, by the same argument, the graded
ranks of the state spaces of colored webs being their MOY evaluations (Robert–Wagner, Theorem 3.30).
Over `ℂ` the homology agrees, up to shifts, with Wu's colored Khovanov–Rozansky homology
(Queffelec–Rose, *The sl_n foam 2-category*, Theorem 4.12, in the numbering of arXiv:1405.5920),
a comparison this roadmap does not use.

*Needs:* §2.3; Foams §2.10; Tau Ceti `TauCeti.BraidWord.closure`,
`TauCeti.KnotTheory.homflySpecialization`, `TauCeti.KnotTheory.MarkovBraid.homfly`,
`TauCeti.KnotTheory.MarkovBraid.homfly_skein`.

**Checks.**
- The positive Hopf link `σ₁²` at `N = 2`: the skein relation with `L₋` the two-component unlink
  (`[2]²`) and `L₀` the unknot (`[2]`) gives `1 + q² + q⁴ + q⁶`, the Euler characteristic of
  Khovanov homology of the positive Hopf link, supported in bidegrees `(0, 0)`, `(0, 2)`, `(2, 4)`,
  `(2, 6)`. With `q` in place of `q⁻¹` the result would be `1 + q⁻² + q⁻⁴ + q⁻⁶`, the negative Hopf
  link.

### Examples

- The `a`-labelled unknots of §2.3; the positive Hopf link of §2.4.

### Dependencies

Layer 1. GlNLinkHomologyFunctoriality §§1.1–1.4, 2.1. Foams §§2.3, 2.10, 4.1, 6.1–6.2, 7.1–7.3.
KhovanovHomology §1.6. Tau Ceti: oriented PD-codes and their components, braid closures, the
HOMFLY polynomial of braid closures and its `sl(N)` specializations.

## Layer 3: invariance

### 3.1 Local Reidemeister equivalences

For every oriented colored variant of the first, second and third Reidemeister moves with labels
in `{1, …, N}`, construct chain maps in both directions and
homotopies, of degree zero and with coefficients in `Λ_N` (Ehrig–Tubbenhauer–Wedrich, Theorem 3.5
and Remark 3.6, which records integrality). Moves among `1`-labelled strands are built by
delooping, digon removal and Gaussian elimination as in Mackaay–Stošić–Vaz (*sl(N)-link homology
(N ≥ 4) using foams and the Kapustin–Li formula*, §7); colored moves follow
Ehrig–Tubbenhauer–Wedrich's proof of Theorem 3.5, through the colored third moves, fork slides and
fork twists of Queffelec–Rose (proof of Theorem 4.8, and Proposition 4.11 for integral
coefficients, whose proof reduces every move to the second Reidemeister move and the fork move). Prove
compatibility with specialization. Only the homotopy classes of the equivalences enter this
roadmap; GlNLinkHomologyFunctoriality (its §§3.1, 4.4) fixes the representative of each class by
its action on simple resolutions.

*Needs:* §§2.2–2.3; Foams §§2.6–2.8; GlNLinkHomologyFunctoriality §1.3.

**Checks.**
- The positive `1`-labelled curl: the oriented smoothing is the strand with a `1`-labelled circle,
  which deloops into `N` shifted strands `{N − 1}, {N − 3}, …, {1 − N}`, and the merge–split web
  closes to a strand with a digon, which deloops into `N − 1` shifted strands; Gaussian elimination
  leaves one strand with shift `0`, as the normalization of Ehrig–Tubbenhauer–Wedrich's shifts
  (their Remark 3.8) requires.

### 3.2 Invariance of link complexes and of colored homology

Deduce that colored tangle diagrams related by planar isotopy and Reidemeister moves have
homotopy equivalent complexes over `Λ_N` and after every scalar change, by the composite of the
local equivalences along the move word. For colored PD-codes `D`, `D'` with
`TauCeti.OrientedPDCode.ReidemeisterEquiv D D'` and the same labels, deduce
`KhR_N(D; φ) ≅ KhR_N(D'; φ)` for every coefficient system, bigraded when `φ` is graded, and filtered
when `φ` is constant (Layer 6), through the planar move relation and dictionary of KhovanovHomology
§§4.2–4.3. Define the colored complex of a smooth colored link in `ℝ³` and of a knot in `S³`
through the generic presentations of KhovanovHomology §§4.6, 7.3, with comparison equivalences
between choices.

*Needs:* §3.1; KhovanovHomology §§4.2, 4.3, 4.6, 7.3; Tau Ceti
`TauCeti.OrientedPDCode.ReidemeisterEquiv`; Mathlib `HomotopyEquiv`.

### 3.3 Mirror, reversal, disjoint union and connected sum

Prove: the complex of the disjoint union of diagrams is the tensor product of their complexes over
the coefficient ring, with Koszul signs; reversing every orientation leaves `KhR_N(D; φ)`
unchanged (Wu, *Generic deformations*, Corollary 1.5); the complex of the mirror is the graded dual,
with the duality of Foams §5.1, so that over a field `KhR_N^{i,j}(m(L); φ) ≅ KhR_N^{−i,−j}(L; φ)`
for graded `φ`; and for a marked point on a `1`-labelled component the complex is a complex of
`A_(1,P)`-modules, the action of `x` at a mark is a chain map whose homotopy class depends only on
the component, and the complex of a connected sum along `1`-labelled components is the tensor
product over `A_(1,P)` with the shift `{N − 1}`. Define *reduced* homology at a marked
`1`-labelled component and a root `α` of a split `P` as the homology of `⟦D⟧_φ ⊗_{A_(1,P)} R`, `x`
acting on `R` by `α` (Lewark–Lobb, *New quantum obstructions to sliceness*, Definition 2.3), and
prove that it is an invariant of links with a marked component.

*Needs:* §§2.3, 3.2; Foams §5.1.

**Checks.**
- Reduced homology of the unknot at a simple root `α` is `R` in bidegree `(0, 0)`. Connected sum
  with the unknot: `A_(1,P) ⊗_{A_(1,P)} A_(1,P){N − 1}` has rank `N`, as the unknot requires.

### Dependencies

Layer 2. KhovanovHomology §§4.2–4.3, 4.6, 7.3. Foams §§2.6–2.8, 5.1. GlNLinkHomologyFunctoriality
§1.3. Tau Ceti: Reidemeister equivalence of codes. Mathlib: homotopy equivalences.

## Layer 4: cobordism maps

### 4.1 Maps of movies and of cobordisms

The maps of link cobordisms are those of GlNLinkHomologyFunctoriality: its movie functor (§§5.3–5.4
there) assigns to a movie of colored diagrams, with births, deaths and saddles by cup, cap and
saddle foams and Reidemeister events by the normalized equivalences of §3.1, a chain map over
`Λ_N`, natural under specialization, and its §6.2 makes this a functor on colored link cobordisms in
`ℝ³ × [0, 1]` up to boundary-fixed isotopy (Ehrig–Tubbenhauer–Wedrich, Theorem 4.5), of quantum
degree `(N − 1)χ(Σ)` on `1`-labelled cobordisms. This roadmap writes `KhR_N(Σ; φ)` for the map of
`Σ`. Layers 5–7 use only that these maps are chain maps of that degree, natural under specialization
and functorial up to units, and the behaviour of the generators of §5.4 under Morse moves.

### 4.2 Functoriality in `S³`

For `1`-labelled links GlNLinkHomologyFunctoriality (its Layer 8) extends the functor to links in
abstract 3-spheres and cobordisms in abstract `S³ × [0, 1]` through the sweep-around move
(Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link homology*,
Theorem 1.1); the concordance invariants of Layer 7 are invariants of knots in `S³` through it.

### Dependencies

Layer 3. GlNLinkHomologyFunctoriality Layers 5, 6 and 8.

## Layer 5: split specializations

Throughout this layer `(R, φ)` is a coefficient system whose polynomial `P` splits with unit gaps
(Conventions 5), with roots `λ` of multiplicities `N_λ`.

### 5.1 Idempotent colorings of webs

In the idempotent completion `CategoryTheory.Idempotents.Karoubi` of the additive envelope of
Foams' disk categories over `R` (GlNLinkHomologyFunctoriality §1.1), decorate each
`a`-labelled facet by the idempotents of §1.3. An *idempotent coloring* of a web assigns to each
`a`-labelled edge an `a`-element sub-multiset of `Σ`, so that at every vertex the colorings of the
two thin edges are disjoint as sub-multisets and add up to that of the thick edge. Prove that the
identity of every web is the sum of the idempotents of its colorings, that non-admissible colorings
give zero (Rose–Wedrich, Proposition 20, non-admissible colorings by multisubsets; Ehrig–Tubbenhauer–Wedrich,
Lemma 3.10), and that the colored webs and their shifts form a full subcategory. For split
separable `P` the endomorphism algebra of each colored web is `R`.

*Needs:* §1.3; GlNLinkHomologyFunctoriality §1.1; Mathlib `CategoryTheory.Idempotents.Karoubi`,
`CategoryTheory.Mat_`.

### 5.2 The splitting of complexes

Prove that in this Karoubi category the complex of every crossing splits as a direct sum over
colorings `(A, B)` of its strands, and for split separable `P` is isomorphic to a complex with zero
differential: the summand of `(A, B)` is a single colored web in cochain degree
`±(min(a, b) − |A ∩ B|)`, the sign that of the crossing (Ehrig–Tubbenhauer–Wedrich, Lemma 3.13;
Rose–Wedrich, Lemma 60, the decomposition of crossing complexes). Deduce that the complex of a colored tangle
diagram splits as a direct sum over the colorings of its components (Rose–Wedrich, Lemma 61, the
decomposition of tangle complexes), compatibly with planar insertion, and that the Reidemeister equivalences of
§3.1 are diagonal with invertible entries in these decompositions (Ehrig–Tubbenhauer–Wedrich,
Lemmas 3.14 and 3.15). For general split `P`, prove Rose–Wedrich's tensor product decomposition of each
summand (their Theorem 65 in §5.2, the splitting of the differential of an idempotent colored summand, and
Proposition 68 in §5.3, the isomorphism of the `λ`-colored part of the deformed foam 2-category with the rank-`N_λ` one): the summand of a coloring is isomorphic to the tensor product over the roots `λ` of
complexes in the undeformed rank-`N_λ` theory, via the identification of the `λ`-colored part of
the deformed foam category with the rank-`N_λ` foam category.

*Needs:* §§3.1, 5.1; GlNLinkHomologyFunctoriality §1.3.

**Checks.**
- A `1`-labelled positive crossing with both strands colored `λ` gives the colored oriented
  smoothing in degree `0`; with colors `λ ≠ μ` it gives the merge–split web, its rung colored
  `{λ, μ}`, in degree `1`. At `N = 1` only equal colors exist.

### 5.3 The split deformation theorem and the generalized Lee theorem

Prove the *split deformation theorem*: for a colored link `L(a₁, …, a_k)`, `KhR_N(L; φ)` is
isomorphic, after a shift of cochain degree on each summand determined by the crossings between
strands of different colorings (§5.2), to the direct sum over all `(b_{i,λ})` with
`Σ_λ b_{i,λ} = a_i` and `0 ≤ b_{i,λ} ≤ N_λ` of `⨂_λ KhR_{N_λ}(L(b_{1,λ}, …, b_{k,λ}); R)`, the
undeformed theories (Rose–Wedrich, Theorem 1 and the second example after it;
Lewark–Lobb, *New quantum obstructions*,
Theorem 3.11, for `1`-labelled links). The sources work over `ℂ`; the statement here is over every
coefficient system that splits with unit gaps, by §§1.3, 5.1–5.2.

Deduce the *generalized Lee theorem* for split separable `P`: `KhR_N(L; φ)` is free over `R` with a
basis `[v_c]` indexed by the colorings `c` assigning to each component `K_i` an `a_i`-element subset
of `Σ`, of rank `∏_i binom(N, a_i)`; `[v_c]` lies in cochain degree the sum over crossings of
`±(min(a, b) − |c(over) ∩ c(under)|)`, which for `1`-labelled links is
`Σ_{i<j, c(i) ≠ c(j)} 2·lk(K_i, K_j)` (`coloringDegree`). This is Gornik's theorem for
`P = xᴺ − 1` (Gornik, *Note on Khovanov link cohomology*, Theorem 2), Lobb's for every split
separable `P` over `ℂ` (Lobb, *A slice genus lower bound from sl(n) Khovanov–Rozansky homology*,
Proposition 2.7) and Wu's in the colored case (Wu, *Generic deformations*, Theorem 1.2). For a knot,
all `N` generators lie in cochain degree `0`.

*Needs:* §§5.1–5.2; Tau Ceti `TauCeti.OrientedPDCode.crossingSign`,
`TauCeti.OrientedPDCode.Component`.

**Checks.**
- The positive Hopf link, `N = 3`, simple roots: `9` colorings; the `3` constant ones lie in degree
  `0` and the `6` others in degree `2·lk = 2`. At `N = 2` this is `2 + 2`, Lee's theorem
  (Lee, *An endomorphism of the Khovanov invariant*).
- A knot colored `2` at `N = 4`, simple roots: `binom(4, 2) = 6` generators in degree `0`.
- `Σ = {λ₁, λ₁, λ₂, λ₂, λ₂}` at `N = 5`, a `2`-labelled knot `K²`: the summands are
  `KhR_2(K²) ⊗ KhR_3(K⁰)`, `KhR_2(K¹) ⊗ KhR_3(K¹)` and `KhR_2(K⁰) ⊗ KhR_3(K²)`, the first and last
  of rank one (Rose–Wedrich, the second example after Theorem 1).

### 5.4 Generators under Reidemeister moves and cobordisms

For split separable `P` and `1`-labelled links, prove that the Reidemeister equivalences send `[v_c]`
to a unit multiple of `[v_{c'}]` for the corresponding coloring (§5.2), and that the map of a movie
of a cobordism `Σ` each of whose components meets the source link sends `[v_c]` to a unit multiple
of `[v_{c'}]`, `c'` the coloring of the target induced by `Σ`, and kills `[v_c]` when `c` is not
constant on the components of `Σ`: a split of a circle colored `λ` gives
`∏_{μ≠λ}(λ − μ)` times the tensor of two `λ`-colored circles, a merge of circles colored `λ ≠ μ`
gives `0`, and a death of a `λ`-colored circle gives `∏_{μ≠λ}(λ − μ)⁻¹` (Lobb, *A slice genus lower
bound*, §3, the Morse moves; Lewark–Lobb, *Upsilon-like concordance invariants from sl_n knot
cohomology*, Proposition 4.9, for connected cobordisms between knots).

*Needs:* §§1.3, 4.1, 5.2–5.3.

**Checks.**
- `mΔ(e_λ) = ∏_{μ≠λ}(λ − μ)·e_λ`: on the circle `R[x]/(P)`, `Δ(e_λ) = c_λ e_λ ⊗ e_λ` with `c_λ` the
  inverse of `ε(e_λ)`, since `(ε ⊗ id)Δ = id`. At `N = 2` this is `(α − β)`.

### Dependencies

Layers 1–4. GlNLinkHomologyFunctoriality §§1.1, 1.3. Mathlib: Karoubi envelopes and additive
envelopes. Tau Ceti: crossing signs and components of codes.

## Layer 6: filtrations and spectral sequences

### 6.1 The quantum filtration

For a constant coefficient system `(k, φ)`, `⟦D⟧_φ` is the base change of the graded complex over
`k ⊗ Λ_N` along the evaluation `e_i ↦ φ(e_i)`. Prove that the quantum degrees define a decreasing
filtration by subcomplexes, finite in each cochain degree, whose associated graded complex is the
undeformed complex `⟦D⟧` over `k` at `P = xᴺ`; that the differential raises quantum degree only by
multiples of `2`, and only by multiples of `2N` when `P = xᴺ − c`; and that the Reidemeister
equivalences, the changes of variable with `a ∈ k`, the reduced theories and the movie maps (of
filtered degree `(N − 1)χ`) are filtered, the Reidemeister equivalences being filtered homotopy
equivalences (Wu, *On the quantum filtration of the Khovanov–Rozansky cohomology*, Theorem 1.1, in
the matrix factorization model).

*Needs:* §§2.3, 3.2–3.3, 4.1.

### 6.2 The Lee–Gornik spectral sequence

Apply SpectralSequencesAndConvergence §5.1 to the filtration of §6.1 (Gornik, Theorem 1): the first page is
`KhR_N(D; k)` at `P = xᴺ`, the spectral sequence converges strongly to the associated graded of
`KhR_N(D; φ)` (SpectralSequencesAndConvergence §§3.4, 5.3), degenerates at a finite page, and from
the second page on is a link invariant (Wu, *On the quantum filtration*, Theorem 1.2; Lewark,
Propositions 2.3 and 2.4). For split separable `P` over a field, deduce from §5.3 that
`dim KhR_N^i(L; k) ≥` the number of colorings `c` with `coloringDegree = i`; in particular the
Khovanov–Rozansky homology of a `1`-labelled knot has dimension at least `N` in cochain degree `0`.
For every `P` the abutment is the associated graded of the deformed homology (Wu, *On the quantum
filtration*, Theorem 1.2, for every polynomial), whose underlying vector space §5.3 computes when
`P` splits.
At `N = 2` and `P = x² − 1` this is Lee's spectral sequence (Rasmussen, *Khovanov homology and the
slice genus*, §3).

*Needs:* §§5.3, 6.1; SpectralSequencesAndConvergence §§3.4, 5.1, 5.3; Tau Ceti
`CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.

**Checks.**
- For `P = xᴺ − 1` the differential `d_r` vanishes unless `2N ∣ r`, since the differential of
  `⟦D⟧_φ` changes the quantum degree by `0` or `±2N`. At `N = 2` this is Lee's `4 ∣ r`.

### 6.3 Reduced theories and generic deformations

For a knot `K`, `P` split separable over `ℂ` and a root `α`, prove that the reduced deformed
homology is one-dimensional and that there is a spectral sequence from reduced Khovanov–Rozansky
homology to its associated graded (Lewark–Lobb, *New quantum obstructions*, Theorem 2.4). Prove
that for fixed `L` and `N` the polynomials of degree `N` over `ℂ` fall into finitely many classes
with filtered isomorphic deformed homology, one of them Zariski-generic (their Theorem 3.7), that
there are at least `N − 1` classes of separable polynomials, and that for `N > 2` the class of the
Gornik polynomials `(x − γ)ᴺ − βᴺ` is not generic (their Theorem 3.10 and Definition 3.5). At
`N = 2` every separable quadratic gives the same filtered homology (their Theorem 1.2), used in §7.3.

*Needs:* §§3.3, 5.3, 6.1–6.2.

### Dependencies

Layers 2–5. SpectralSequencesAndConvergence §§3.4, 5.1, 5.3. Tau Ceti: filtered spectral sequences.

## Layer 7: the sl(N) concordance invariants

Throughout this layer coefficients are `ℂ`, `N ≥ 2`, and knots carry the label `1`.

### 7.1 The filtration degrees of a knot

For `P` with simple roots and a knot `K`, write the filtration degrees of the `N`-dimensional
`KhR_N^0(K; P)` (§§5.3, 6.1) as `j_1(K) ≤ ⋯ ≤ j_N(K)`. Prove that they are knot invariants
(§3.2), that for connected cobordisms of genus `g` between knots
`|j_r(K₀) − j_r(K₁)| ≤ 2(N − 1)g` for `1 ≤ r ≤ N`, from the filtered movie maps of degree
`(N − 1)χ = −2(N − 1)g` and §5.4, and hence that
`|j_r(K) − (2r − N − 1)| ≤ 2(N − 1)g_s(K)` (Lewark–Lobb, *New quantum obstructions*, Theorem 1.1,
in the mirror convention there; Lobb, *A slice genus lower bound*, Theorem 1.1). Prove that
`j_r(m(K)) = −j_{N+1−r}(K)` (their Proposition 2.13, whose right-hand side is printed with index `n − i`) and that the averaged
invariant is a quasi-homomorphism (their Proposition 2.15).

*Needs:* §§3.3, 4.1, 5.3–5.4, 6.1; KhovanovHomology §§7.1, 7.5; GeometricTopology Layer 6.1; Tau
Ceti `TauCeti.KnotCobordism`, `TauCeti.cobordismDistance`, `TauCeti.sliceGenus`.

**Checks.**
- The unknot: `j_r = 2r − N − 1`, that is `1 − N, 3 − N, …, N − 1`, the quantum degrees of
  `A_(1,N){−(N − 1)}`.

### 7.2 The invariants `s_N`

For `P = xᴺ − 1`, prove that the filtered homology of every knot is that of the unknot shifted by
an even integer, written `(N − 1)·s_N(K)`: `j_r(K) = (N − 1)s_N(K) + 2r − N − 1` (Lobb, *A note on
Gornik's perturbation of Khovanov–Rozansky homology*, Theorem 1.3). Prove that `s_N` is a
homomorphism from the smooth concordance group to `(2/(N − 1))ℤ` (Lobb, Theorem 1.7, with the value group of Lewark's normalization), a slice-torus
invariant (Conventions 8): `|s_N(K)| ≤ 2g_s(K)` (Lobb, Corollary 1.4) and
`s_N(K) = n − O + 1 = 2g_s(K)` for a knot with a positive diagram of `n` crossings and `O` Seifert
circles (Lobb, Corollary 1.4; Lobb, *A slice genus lower bound*, §5.4). The normalization is
Lewark's, `s_N = s'_N/(1 − N)` with `s'_N` the shift in the matrix factorization convention
(Lewark, Proposition 2.6). Deduce, with GeometricTopology §4.11's braid presentation of `T(p, q)`,
`s_N(T(p, q)) = (p − 1)(q − 1)` and, with the upper bound from the Seifert surface of the positive
braid closure (GeometricTopology §4.3), the Milnor conjecture `g_s(T(p, q)) = (p − 1)(q − 1)/2`, a
proof for every `N ≥ 2` from any invariant with the slice-torus bounds (`IsSliceTorusBound`,
`sliceGenus_torusKnot_of_isSliceTorusBound`); the proofs through `τ`
(CombinatorialHeegaardFloer §§3.7, 3.10) is another route in the library. Deduce from Lewark's
slice-torus theory: for quasi-positive knots `s_N = 2g_s` (Lewark, Proposition 5.6), the sharper
slice-Bennequin inequality (Lewark, Theorem 5), and for alternating knots `s_N` equals Rasmussen's
invariant, determined by the signature (Lewark, Corollary 5.9).

*Needs:* §7.1; GeometricTopology §§4.3, 4.11, Layer 6.1; Tau Ceti `TauCeti.torusKnot`,
`TauCeti.BraidWord.closure`, `TauCeti.OrientedPDCode.seifertState`.

**Checks.**
- The right-handed trefoil, a positive diagram with `n = 3`, `O = 2`: `s_N = 2`, so the filtration
  degrees are those of the unknot shifted by `2(N − 1)`; at `N = 2` they are `1` and `3`, that is
  `s − 1` and `s + 1` with Rasmussen's `s = 2` (§7.3). The genus-one cobordism from the trefoil to the unknot moves
  every `j_r` by exactly `2(N − 1)`, so the bound of §7.1 is attained.

### 7.3 The rank-two case

Let `s(K)` be Rasmussen's invariant over `ℚ`: one more than the least filtration degree of a
nonzero class in the two-dimensional `H⁰` of Khovanov's cube of resolutions with Lee's Frobenius
algebra `ℚ[X]/(X² − 1)`, filtered by quantum degree (Rasmussen, *Khovanov homology and the slice
genus*, §3). Prove `s_2 = s`: the chain-level comparison of the gl(2) foam complex with Khovanov's
Bar-Natan complex (GlNLinkHomologyFunctoriality §§7.1–7.2), base changed along the Lee
specialization `e₁ ↦ 0`, `e₂ ↦ −1` (its §7.4), is an isomorphism of complexes preserving both
degrees, hence a filtered isomorphism between `⟦K⟧` at `P = x² − 1` over `ℚ` and Lee's complex.
Deduce that for every separable quadratic `P` over `ℂ` the filtration degrees of §7.1 are `s − 1`
and `s + 1` (Lewark–Lobb, *New quantum obstructions*, Theorem 1.2, which states `j₁ = 2s − 1`,
`j₂ = 2s + 1` in its normalization and attributes the result to Mackaay–Turner–Vaz), since over `ℂ`
every separable quadratic is an affine change of variable of `x² − 1` (§§1.2, 1.4, 6.3). The
sources of this layer work over `ℂ`; Rasmussen's invariant over fields of positive characteristic
is not a target here.

*Needs:* §§1.2, 1.4, 6.3, 7.2; GlNLinkHomologyFunctoriality §§7.1–7.2, 7.4.

### 7.4 Invariants of general simple-root polynomials and of colored knots

- *Reduced invariants.* For `P` with simple roots and a root `α`, define `s̃_{P,α}(K)` from the
  filtration degree of the one-dimensional reduced homology of §6.3, normalized as in Conventions 8
  (Lewark–Lobb, *New quantum obstructions*, Definition 2.6, which normalizes by `g_s`), and prove
  that it is a slice-torus invariant (their Theorem 2.8), equal to `s_N` on quasi-positive,
  quasi-negative and homogeneous knots (their Theorem 2.18), and that `s̃_{xᴺ − x, 0}` takes integer
  values (their Theorem 2.22).
- *Colored invariants.* For a `1`-labelled knot with every strand recolored `m ∈ {1, …, N − 1}`,
  `P` with simple roots, define Wu's invariant `s_P^{(m)}(K)` from the filtration degree of the
  average of the highest and lowest quantum filtration degrees of the `m`-colored knot (Wu,
  *Generic deformations*, Definition 1.13), and prove `|s_P^{(m)}(K)| ≤ 2m(N − m)g_s(K)` (Wu,
  Theorem 1.17), the symmetries
  `s_P^{(m)} = s_P^{(N−m)}`, invariance under reversal and sign change under mirror (Wu,
  Corollary 1.15), vanishing on amphicheiral knots (Wu, Corollary 1.16) and the Bennequin bound
  (Wu, Theorem 1.18).
- *The invariant `ℷ_N`.* For the potential `xᴺ − xᴺ⁻¹`, define Lewark and Lobb's piecewise linear
  `ℷ_N(K) : [0, 1] → ℝ` (gimel) from the sloped filtrations of their Definitions 2.1–2.3, and prove that it
  is a knot invariant (their Theorem 1.3), a quasi-homomorphism (their Theorem 1.4), that its
  right derivative at `0` is a slice-torus invariant (their Theorem 1.5), the slice genus bounds of
  their Theorem 1.7 and Proposition 1.8, and `ℷ_2(K)(t) = −s(K)t/2` (their Proposition 1.9, in their
  normalization).
- *The equivariant invariant.* For the `U(N)`-equivariant theory over `ℂ ⊗ Λ_N`, prove that the
  complex of a knot is the direct sum of an acyclic complex and finitely many indecomposable
  non-acyclic summands, link invariants, exactly one of Euler characteristic `1`, the summand
  `S_N(K)` (Lewark–Lobb, *Upsilon-like concordance invariants*, Proposition 5.2 and Definition
  5.3), and that a connected genus-`g` cobordism induces a nonzero map of degree `Ng` between
  these summands, an isomorphism for `g = 0`, with `S_N(K # K')` a summand of
  `S_N(K) ⊗ S_N(K')` (their Theorem 5.5, in their grading). Every invariant of this layer for
  `1`-labelled knots is determined by `S_N(K)`.

*Needs:* §§3.3, 5.3–5.4, 6.1–6.3, 7.1.

### Examples

- The unknot, the trefoils (`s_N = ±2`), the figure-eight knot (`s_N = 0`, alternating with
  signature `0`), `T(2, 5)` (`s_N = 4`), `T(3, 4)` (`s_N = 6`), and the knot `12n₃₄₀` with
  `s_2 = 0` and `s_3 = 1` (Lewark, Example 6.5), on which `s_3` is not an even integer.

### Dependencies

Layers 3–6. KhovanovHomology §§7.1, 7.5. GeometricTopology §§4.3, 4.11, Layer 6.1.
GlNLinkHomologyFunctoriality §§7.1–7.2, 7.4. Tau Ceti: knot
cobordisms, cobordism distance, slice genus, torus knots, braid closures, Seifert states.

## Scope and ownership

**This roadmap owns** gl(N) link homology for every rank `N` and every coefficient system: the
universal ring, its specializations and changes of variable, and the split decompositions of the
circle algebras over every ring with unit gaps (Layer 1); colored tangle complexes and their
homology over `Λ_N` and every specialization, with their Euler characteristic (Layer 2); their
invariance, symmetries, connected sums and reduced theories (Layer 3); idempotent colorings, the splitting of complexes, the split deformation theorem and the
generalized Lee theorem with the behaviour of its generators (Layer 5); the quantum filtration, the
Lee–Gornik spectral sequence, reduced theories and generic deformations (Layer 6); and the
filtration invariants `j_r`, Lobb's `s_N` with the slice-genus and positive-knot theorems, the
comparison `s_2 = s`, the reduced invariants `s̃_{P,α}`, Wu's colored invariants, `ℷ_N` and the
equivariant summand `S_N` (Layer 7). Every rank-two statement of this roadmap is the case `N = 2`
of a statement for every rank (§1.4).

**Already in the library and used by name.** Tau Ceti's oriented PD-codes, their components,
crossing signs, Seifert states and Reidemeister equivalence; braid closures and the HOMFLY
polynomial of braid closures with its `sl(N)` specializations; filtered spectral sequences; knots in
`S³`, torus knots, knot cobordisms, the cobordism distance and the slice genus.

**Owned elsewhere.**

- [Foams](../Foams/README.md) owns the gl(N) foam evaluation over `Λ_N`, state spaces,
  reconstruction and coefficient transport, the circle algebras `A_(a,N)`, the foam 2-category, its
  duality, the compiler and the disk categories. This roadmap evaluates nothing at the foam level.
- The GlNLinkHomologyFunctoriality roadmap owns the DG canopolis of complexes over the foam disk
  categories with Gaussian elimination and homology functors (its Layer 1), the colored tangle
  diagram carrier (its §2.1), the normalization of the Reidemeister equivalences, the movie maps,
  functoriality up to scalars and the computation of the scalars, hence sign-fixed functoriality for
  every `N` in `ℝ³` and, for `1`-labelled links, in `S³` (its Layers 4–6 and 8), and the comparison
  of the gl(2) theory with Khovanov's Bar-Natan theory (its Layer 7).
- [KhovanovHomology](../KhovanovHomology/README.md) owns diagram carriers, the planar move relation,
  smooth-link invariance, movies and the movie presentation.
- [SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) owns spectral
  sequences of filtered complexes and their convergence.
- [GeometricTopology](../GeometricTopology/README.md) owns the concordance group, the slice genus,
  Seifert's algorithm, torus knots and their braid presentations, and the signature.
- [CombinatorialHeegaardFloer](../CombinatorialHeegaardFloer/README.md) owns `τ`, its slice-genus
  bound and its proof of the Milnor conjecture.

**Outside this roadmap, with the reason.**

- *Matrix factorization constructions* (Khovanov–Rozansky, *Matrix factorizations and link
  homology*; Krasner; Wu's colored and equivariant colored theories, *A colored sl(N)-homology for
  links in S³* and *Equivariant colored sl(N)-homology for links*) and their comparison with foams
  (Rose–Wedrich, Theorem 2; Mackaay–Vaz for `sl(3)`): this roadmap builds the theories on Foams'
  foams, which give integral and equivariant complexes directly; the results of the matrix
  factorization literature that it uses are stated and proved for the foam complexes.
- *Triply graded (HOMFLYPT) homology* (Khovanov–Rozansky, *Matrix factorizations and link homology
  II*) and Lewark's reduced–unreduced spectral sequence and linear independence results built on
  it (Lewark, Theorems 1–3): they rest on Soergel bimodules, which no roadmap in the library owns.
- *Lewark–Lobb's sliceness obstructions beyond slice-torus invariants and computer calculations*
  (their §§4–6), and the topological applications of `ℷ_N` (their Propositions 1.11–1.12): they rest
  on computations with specific knots.
- *Other types.* Webster constructs, for every simple complex Lie algebra `𝔤` and every labelling of
  link components by finite-dimensional representations, a bigraded link homology whose Euler
  characteristic is the Reshetikhin–Turaev invariant (Webster, *Knot invariants and higher
  representation theory*, Theorem A.1), from the categorified quantum group `𝒰(𝔤)` and his tensor
  product algebras, which the KLRAlgebras roadmap lists as subjects of their own roadmaps; a roadmap
  for them is the place for Webster's theory. In type A with fundamental labels Webster's theory,
  Cautis's (*Clasp technology to knot homology via the affine Grassmannian*) and therefore those of
  Cautis–Kamnitzer (*Knot homology via derived categories of coherent sheaves II, sl(m) case*),
  Mazorchuk–Stroppel (*A combinatorial approach to functorial quantum sl(k) knot invariants*) and
  Sussan (*Category O and sl(k) link invariants*) agree with the foam theory of this roadmap over
  `ℂ` (Mackaay–Webster, *Categorified skew Howe duality and comparison of knot homologies*,
  Theorem A; Webster, Theorem A.2), so they add no new invariants of type A; their constructions,
  through coherent sheaves on convolution varieties and parabolic category `𝒪`, are not targets
  here. Khovanov and Rozansky's categorification of the `SO(2N)` Kauffman polynomial is proved
  invariant under the first two Reidemeister moves, with invariance under the third stated as a
  conjecture in the source (Khovanov–Rozansky, *Virtual crossings, convolutions and a
  categorification of the SO(2N) Kauffman polynomial*, Theorems 1.1–1.2 and Conjecture 1.3), and
  the involution of Bodish–Elias–Rose (*Spin link homology*) on `Λⁿ`-colored `sl(2n)` homology
  categorifies the spin-colored `so(2n + 1)` polynomial for `n ≤ 3` and, assuming technical
  conjectures, for `n ≥ 4`; neither is a target.
- The identification of `Λ_N` and `A_(a,N)` with the equivariant cohomology of a point and of
  Grassmannians is equivariant topology and is not a target; the roadmap uses Foams' algebraic
  presentation.

**Downstream consumers.**

- The EquivariantKhovanovHomology roadmap, which develops the rank-two theory on Khovanov's
  Bar-Natan complexes (the classification of rank-two Frobenius extensions and their twists, the
  complexes over a general commutative Frobenius algebra, Rasmussen's invariant over every field
  with its four-dimensional applications, and Lee's thinness theorem for alternating links),
  consumes Conventions 2, §§1.1–1.2 (specializations and changes of variable), §§5.1–5.3 (it
  derives Lee's theorem from §5.3 at `N = 2`), §6.2 (the Lee–Gornik spectral sequence) and
  §§7.1–7.3 (the filtration degrees, `s_N` and the comparison `s_2 = s`).
- The GlNLinkHomologyFunctoriality roadmap consumes §§2.2–2.3 and 3.1–3.2 (crossing complexes,
  tangle complexes, Reidemeister equivalences and invariance) and §§5.1–5.2 (idempotent colorings
  and the splitting of complexes), with Conventions 2–5 and §§1.1, 1.3, for its normalization of
  the Reidemeister equivalences and its computation of the scalars of movie moves.

## Exact supplier contracts

### From Mathlib

- *Algebra.* `MvPolynomial`, `MvPolynomial.eval₂Hom`, `MvPolynomial.esymmAlgEquiv`,
  `MvPolynomial.symmetricSubalgebra`, `Polynomial`, `Polynomial.Monic`, `AdjoinRoot`,
  `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime.pow`, `Lagrange.basis`, `GradedRing`.
- *Categories and homological algebra.* `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`,
  `CochainComplex`, `HomologicalComplex.homology`, `HomotopyEquiv`.

### From Tau Ceti

- *Diagrams.* `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`, `TauCeti.OrientedPDCode.Component`,
  `TauCeti.OrientedPDCode.componentOfOutgoing`, `TauCeti.OrientedPDCode.crossingSign`,
  `TauCeti.OrientedPDCode.seifertState`, `TauCeti.OrientedPDCode.ReidemeisterEquiv`,
  `TauCeti.BraidWord.closure`.
- *Polynomial invariants.* `TauCeti.KnotTheory.homflySpecialization`,
  `TauCeti.KnotTheory.MarkovBraid.homfly`, `TauCeti.KnotTheory.MarkovBraid.homfly_skein`.
- *Spectral sequences.* `CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.
- *Knots in `S³`.* `TauCeti.torusKnot`, `TauCeti.unknot`, `TauCeti.KnotCobordism`,
  `TauCeti.cobordismDistance`, `TauCeti.sliceGenus`, `TauCeti.finrank_euclideanSpace_fin_succ_fact`.

### From Foams

Conventions (the equivariant ring, normalization `σ = 1`, foam degree and shifts); §§0.7–0.8
(gl(N) labelling instances, Frobenius reconstruction and transport); §§2.2–2.3 (zero-label erasure,
vanishing above the rank); §§2.6–2.8 (local relations, planar reduction, integral freeness); §2.10
(reconstruction, tensor products and specialization); §2.11 (the circle algebras `A_(a,N)` with
Schur bases, traces, Frobenius maps and coefficient change); §4.1 (the gl(N) foam monoidal
2-category); §5.1 (spatial duality); §§6.1–6.2 (elementary foams, zip and unzip, merge–split
adjunctions); §§7.1–7.3 (canopolis, planar operations and disk categories).

### From GlNLinkHomologyFunctoriality

§§1.1–1.4 (shifted additive envelopes, their Karoubi completion and canopolis, the DG canopolis of
complexes, Gaussian elimination, homology functors and scalar change); §2.1 (colored oriented
tangle diagrams and their planar presentations); §§5.3–5.4, 6.2 (the movie functor and the
functor on colored link cobordisms in `ℝ³`, for §4.1); Layer 8 (functoriality in `S³`, for §4.2);
§§7.1–7.2, 7.4 (the Bar-Natan–foam equivalence,
the chain-level comparison with Khovanov homology and the Lee specialization, for §7.3); Conventions (Koszul signs,
crossings).

### From KhovanovHomology

§1.6 (open models of tangle diagrams); §§4.2–4.3, 4.6 (planar move relation and dictionary,
smooth-link invariance); §§7.1, 7.3, 7.5 (collared cobordisms, the affine chart, the movie
presentation).

### From SpectralSequencesAndConvergence

§3.4 (finite filtrations), §5.1 (the spectral sequence of a decreasingly filtered complex and its
functoriality), §5.3 (convergence).

### From GeometricTopology

Layer 6.1 (concordance group, slice genus), §4.3 (Seifert's algorithm), §4.11 (the braid
presentation of `T(p, q)`).

### From DiagrammaticCoherence

§1.4 (the positive crossing).

## References

- J. Bodish, B. Elias, D. E. V. Rose, *Spin link homology*, arXiv:2407.00189.
- S. Cautis, *Clasp technology to knot homology via the affine Grassmannian*, Math. Ann. 363
  (2015), 1053–1115.
- S. Cautis, J. Kamnitzer, *Knot homology via derived categories of coherent sheaves II, sl(m)
  case*, Invent. Math. 174 (2008), 165–232.
- M. Ehrig, D. Tubbenhauer, P. Wedrich, *Functoriality of colored link homologies*, Proc. Lond.
  Math. Soc. 117 (2018), 996–1040, cited in the numbering of arXiv:1703.06691v2: Definitions 3.3,
  3.7, Lemmas 2.28, 3.10, 3.13, 3.14, 3.15, Theorems 3.5, 4.5, Remarks 3.6, 3.8, Figure 6.
- B. Gornik, *Note on Khovanov link cohomology*, arXiv:math/0402266v2: Theorems 1 and 2.
- M. Khovanov, L. Rozansky, *Matrix factorizations and link homology*, Fund. Math. 199 (2008),
  1–91.
- M. Khovanov, L. Rozansky, *Matrix factorizations and link homology II*, Geom. Topol. 12 (2008),
  1387–1425.
- M. Khovanov, L. Rozansky, *Virtual crossings, convolutions and a categorification of the SO(2N)
  Kauffman polynomial*, J. Gökova Geom. Topol. 1 (2007), 116–214, cited in the numbering of
  arXiv:math/0701333v1: Theorems 1.1, 1.2, Conjecture 1.3.
- D. Krasner, *Equivariant sl(n)-link homology*, Algebr. Geom. Topol. 10 (2010), 1–32, cited in the
  numbering of arXiv:0804.3751v2: Theorem 2.
- E. S. Lee, *An endomorphism of the Khovanov invariant*, Adv. Math. 197 (2005), 554–586.
- L. Lewark, *Rasmussen's spectral sequences and the sl_N-concordance invariants*, Adv. Math. 260
  (2014), 59–83, cited in the numbering of arXiv:1310.3100v3: Theorems 1, 2, 3, 5, the Definition
  of slice-torus invariants in §1, Propositions 2.3, 2.4, 2.6, 5.6, Corollary 5.9, Example 6.5.
- L. Lewark, A. Lobb, *New quantum obstructions to sliceness*, Proc. Lond. Math. Soc. 112 (2016),
  81–114, cited in the numbering of arXiv:1501.07138v2: Theorems 1.1, 1.2, 2.4, 2.8, 2.18, 2.22, 3.7,
  3.10, 3.11, Definitions 2.3, 2.6, 3.5, Propositions 2.13, 2.15.
- L. Lewark, A. Lobb, *Upsilon-like concordance invariants from sl_n knot cohomology*, Geom. Topol.
  23 (2019), 745–780, cited in the numbering of arXiv:1707.00891v2: Theorems 1.3, 1.4, 1.5, 1.7,
  5.5, Propositions 1.8, 1.9, 1.11, 1.12, 4.9, 5.2, Definitions 2.1–2.3, 5.3.
- A. Lobb, *A slice genus lower bound from sl(n) Khovanov–Rozansky homology*, Adv. Math. 222
  (2009), 1220–1276, cited in the numbering of arXiv:math/0702393v2: Theorem 1.1, Proposition 2.7,
  §§3, 5.4.
- A. Lobb, *A note on Gornik's perturbation of Khovanov–Rozansky homology*, Algebr. Geom. Topol. 12
  (2012), 293–305, cited in the numbering of arXiv:1012.2802v2: Theorems 1.3, 1.7, Corollary 1.4.
- M. Mackaay, M. Stošić, P. Vaz, *sl(N)-link homology (N ≥ 4) using foams and the Kapustin–Li
  formula*, Geom. Topol. 13 (2009), 1075–1128, cited in the numbering of arXiv:0708.2228v3: §7.
- M. Mackaay, P. Turner, P. Vaz, *A remark on Rasmussen's invariant of knots*, J. Knot Theory
  Ramifications 16 (2007), 333–344. The erratum added to arXiv:math/0509692v2 withdraws the proof
  of its Theorem 4.2 (equality of Rasmussen invariants over `ℚ` and over `𝔽_p`); this roadmap uses
  only the characteristic-zero statement, through Lewark–Lobb, Theorem 1.2.
- M. Mackaay, P. Vaz, *The foam and the matrix factorization sl3 link homologies are equivalent*,
  Algebr. Geom. Topol. 8 (2008), 309–342.
- M. Mackaay, B. Webster, *Categorified skew Howe duality and comparison of knot homologies*, Adv.
  Math. 330 (2018), 876–945, cited in the numbering of arXiv:1502.06011v1: Theorem A.
- V. Mazorchuk, C. Stroppel, *A combinatorial approach to functorial quantum sl(k) knot invariants*,
  Amer. J. Math. 131 (2009), 1679–1713.
- S. Morrison, K. Walker, P. Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link
  homology*, Geom. Topol. 26 (2022), 3367–3420, cited in the numbering of arXiv:1907.12194v5:
  Theorem 1.1.
- H. Queffelec, D. E. V. Rose, *The sl_n foam 2-category: a combinatorial formulation of
  Khovanov–Rozansky homology via categorical skew Howe duality*, Adv. Math. 302 (2016), 1251–1339,
  cited in the numbering of arXiv:1405.5920v1: Theorems 4.8, 4.12, Proposition 4.11 (the journal
  version numbers these one lower: Ehrig–Tubbenhauer–Wedrich cite them as Theorems 4.7, 4.11 and
  Proposition 4.10).
- J. Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), 419–447: §3.
- L.-H. Robert, E. Wagner, *A closed formula for the evaluation of sl_N-foams*, Quantum Topol. 11
  (2020), 411–487, cited in the numbering of arXiv:1702.04140v3: Theorem 3.30, Corollary 4.3,
  Definition 4.5.
- D. E. V. Rose, P. Wedrich, *Deformations of colored sl(N) link homologies via foams*, Geom.
  Topol. 20 (2016), 3431–3517, cited in the numbering of arXiv:1501.02567v1: Theorems 1, 2 (§1.1)
  and the examples after Theorem 1, Theorem 13 (§3.3), Proposition 20 (§3.4), Lemmas 60, 61 (§5.1),
  Theorem 65 (§5.2), Proposition 68 (§5.3).
- J. Sussan, *Category O and sl(k) link invariants*, arXiv:math/0701045.
- B. Webster, *Knot invariants and higher representation theory*, Mem. Amer. Math. Soc. 250 (2017),
  no. 1191, cited in the numbering of arXiv:1309.3796v3: Theorems A.1, A.2.
- H. Wu, *On the quantum filtration of the Khovanov–Rozansky cohomology*, Adv. Math. 221 (2009),
  54–139, cited in the numbering of arXiv:math/0612406v2: Theorems 1.1, 1.2.
- H. Wu, *Generic deformations of the colored sl(N)-homology for links*, Algebr. Geom. Topol. 11
  (2011), 2037–2106, cited in the numbering of arXiv:1011.2254v2: Theorems 1.2, 1.17, 1.18,
  Proposition 1.4, Definition 1.13, Corollaries 1.5, 1.15, 1.16.
- H. Wu, *A colored sl(N)-homology for links in S³*, Dissertationes Math. 499 (2014).
- H. Wu, *Equivariant colored sl(N)-homology for links*, J. Knot Theory Ramifications 21 (2012),
  no. 2, 1250012.
