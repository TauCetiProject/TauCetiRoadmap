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
theory by spectral sequences, and defines the filtration invariants of knots on which the
concordance invariants of Lobb, Lewark, Wu and Lewark–Lobb are built.

The headline theorems are these.

- *Universal invariance.* For every colored oriented tangle diagram the complex over `Λ_N` is, up
  to homotopy equivalence specified move by move, an invariant of the colored tangle, with integral
  coefficients; for every ring map `φ : Λ_N → R` the specialized complex is its base change. Over a
  graded `R` with `φ` homogeneous the link homology is bigraded, `e_i` having quantum degree `−2i`
  and the dot `x` quantum degree `−2`; for `1`-labelled links at `e = 0` its graded Euler
  characteristic is the unreduced `sl(N)` polynomial.
- *The split deformation theorem.* If `P = ∏_λ (x − λ)^{N_λ}` splits over `R` with distinct roots
  whose pairwise differences are units, and, if some root is repeated, each
  `∏_{μ≠λ} (x − μ)^{N_μ}` is a square in `R[x]/((x − λ)^{N_λ})` (as over `ℂ`, §5.2), the homology
  of a colored link `L(a₁, …, a_k)` is isomorphic,
  after a shift of cochain degree on each summand, to the direct sum over all decompositions `a_i = Σ_λ b_{i,λ}`
  with `0 ≤ b_{i,λ} ≤ N_λ` of the homology of the tensor product over the roots `λ` of the
  undeformed `gl(N_λ)` complexes of the sublinks `L(b_{1,λ}, …, b_{k,λ})` of the components with
  `b_{i,λ} > 0` (the unit `R` when there are none); over a field this is the tensor
  product of their homologies (Rose–Wedrich). If all roots are simple and all
  labels are `1`, the homology is free of rank `Nᵏ`, with a basis indexed by the colorings of the
  `k` components by roots; the coloring `c` lies in cochain degree
  `Σ_{i<j, c(i) ≠ c(j)} 2·lk(K_i, K_j)` (Gornik's theorem, Lee's theorem at `N = 2`).
- *Spectral sequences.* For constants `P` over a field the quantum grading becomes a filtration
  whose spectral sequence starts at Khovanov–Rozansky homology and converges to the associated
  graded of the deformed homology (Lee, Gornik, Wu), which the split deformation theorem
  computes when `P` satisfies the hypotheses of that theorem.
- *Filtration invariants of knots.* For a knot `K` and a polynomial `P ∈ ℂ[x]` of degree `N ≥ 2`
  with simple roots, the deformed homology is `N`-dimensional in cochain degree `0`, and its
  filtration degrees `j_1(K) ≤ ⋯ ≤ j_N(K)` are knot invariants with
  `j_r(m(K)) = −j_{N+1−r}(K)`. Reduced homology at a root, the colored theories and the
  potential `xᴺ − xᴺ⁻¹` give further filtration invariants of knots (Lewark–Lobb, Wu).

The roadmap builds on [Foams](../Foams/README.md), which supplies the Robert–Wagner evaluation over
`Λ_N`, the circle algebras with their Frobenius structure and coefficient changes, the gl(N) foam
monoidal 2-category and its disk categories; on [LinkDiagrams](../LinkDiagrams/README.md) for
diagram carriers, the planar move relation and the affine chart, and on
[KhovanovHomology](../KhovanovHomology/README.md) for formal complexes and smooth-link invariance; on
[SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) for spectral
sequences of filtered complexes; and on Mathlib and Tau Ceti for additive envelopes, idempotent
completions, total complexes and contractions. Downstream, the GlNLinkHomologyFunctoriality
roadmap makes the theory of this roadmap functorial, without sign ambiguity, under colored link
cobordisms, and from its cobordism maps proves the slice-genus bounds of the filtration invariants
defined here, Lobb's concordance homomorphisms `s_N` (a further proof of the Milnor conjecture),
the comparison of `s_2` with Rasmussen's invariant, and the slice-torus properties of the reduced,
colored and `ℷ_N` invariants. The EquivariantKhovanovHomology roadmap develops the case `N = 2`
on Khovanov's Bar-Natan complexes from the rank-two specializations of Layers 1 and 5–7 here, and
defines Rasmussen's invariant over every field.

Layer 1 is the algebra of coefficients (the universal ring, its specializations, changes of
variable and the circle algebras with their split decompositions) and the complexes over the foam
disk categories in which the theory lives. Layer 2 builds the colored tangle complexes and their
homology, Layer 3 proves invariance, and Layer 4 treats symmetries, connected sums and reduced
homology. Layer 5 is the Karoubi-envelope analysis of split specializations: the split deformation
theorem and the generalized Lee theorem. Layer 6 is filtrations and spectral sequences, and Layer 7
the filtration invariants of knots.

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
   concentrated in degree `0`. It is *over `ℂ`* when `φ` is the composite of a ring map
   `Λ_N → ℂ` and a ring map `ℂ → R`. Its polynomial is `P_φ = φ(P_N) ∈ R[x]`, monic of degree `N`.
5. **Roots.** `P` is *split* with root multiset `Σ` if `P = ∏_{λ∈Σ} (x − λ)` in `R[x]`; it is
   *split with unit gaps* if moreover `λ − μ` is a unit of `R` for distinct elements `λ ≠ μ` of
   `Σ`, and then `N_λ` denotes the multiplicity of `λ`. It is *split separable* if it is split with
   unit gaps and every multiplicity is `1` (`IsSplitSeparable`). Over `ℂ`, "simple roots" means split separable, and
   `P = ∂w` for the potential `w` of the matrix factorization literature.
6. **Complexes and crossings.** Complexes are cochain complexes, shape `ComplexShape.up ℤ`, with
   differential of cochain degree `+1`. On a tensor product or a planar insertion with ordered
   inputs, `d(a ⊗ b) = da ⊗ b + (−1)^|a| a ⊗ db`, the sign of Mathlib's total complex
   `HomologicalComplex₂.total` and of KhovanovHomology §3.6; Ehrig–Tubbenhauer–Wedrich
   (Convention 3.1) use `(−1)^|b| da ⊗ b + a ⊗ db`, and the two are identified by
   `a ⊗ b ↦ (−1)^(|a||b|) a ⊗ b`. The reordering isomorphism `A ⊗ B ≅ B ⊗ A` is `(−1)^(ab)` times
   the swap on `Aᵃ ⊗ Bᵇ`; the swap of foam objects is unsigned. The
   positive crossing is that of DiagrammaticCoherence §1.4, with
   `TauCeti.OrientedPDCode.crossingSign` equal to `1`; at a positive crossing of two `1`-labelled
   strands the oriented smoothing sits in cochain degree `0`.
7. **Knots in `S³`.** Knots are Tau Ceti's
   `SmoothCircleEmbedding (𝓡 3) (Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)`, compared with
   diagrams through the affine chart of LinkDiagrams §3.3 and the generic presentations of
   LinkDiagrams §2.6. Linking numbers of disjoint sets of components are half the signed count
   of the crossings between them.
8. **Normalization of filtration invariants.** The matrix factorization literature computes the
   homology of the mirror (Rose–Wedrich, Theorem 2), and Lewark–Lobb define their reduced
   invariant as `1/(2(N − 1))` times a filtration degree (*New quantum obstructions to sliceness*,
   Definition 2.6); every invariant below is stated in this roadmap's
   convention, and its relation to the cited normalization is recorded where it is defined.
9. **Names.** A backticked name without a library prefix is declared in `Suggested.lean`, in the
   namespace `TauCetiRoadmap.EquivariantGlNLinkHomology`; every other target of this roadmap is
   described in prose.

## Layer 1: coefficients, circle algebras and complexes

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

The `U(1)ᴺ`-equivariant ring is free of rank `N!` over `Λ_N` (KLRAlgebras §0.2, through the
identification of Conventions 2); after inverting the Vandermonde product its polynomial is split
separable.
Krasner's ring is the coordinate ring of the traceless polynomials, which every polynomial over a
`ℚ`-algebra reaches by the change of variable of §1.2 (Krasner, *Equivariant sl(n)-link homology*,
Theorem 2, whose unknot invariant is `ℚ[a₀, …, a_{N−2}][x]/(xᴺ + a_{N−2}xᴺ⁻² + ⋯ + a₀)`).

*Needs:* Foams Conventions (the equivariant ring), §0.7; KLRAlgebras §0.2; Mathlib
`MvPolynomial.eval₂Hom`, `MvPolynomial.esymmAlgEquiv`, `MvPolynomial.symmetricSubalgebra`,
`Polynomial.Monic`.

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
`P(x)` with that of `c⁻ᴺP(cx)` after the scalar twist of the trace by `c^{N−1}`. Over `ℂ`,
polynomials whose root multisets differ by an affine map `λ ↦ aλ + b` with `a ≠ 0` give isomorphic
homology (Wu, *Generic deformations of the colored sl(N)-homology for links*, Proposition 1.4);
this is the composite of the two operations above.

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
`IsCoprime.pow`, `Lagrange.nodal`.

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

### 1.5 Complexes over the foam disk categories

Every construction of this section uses only Foams' disk categories, planar insertion and the
coefficient ring, and is stated for every `N ≥ 1`, over `Λ_N` and over every coefficient system.

- *Additive envelopes.* For each boundary profile `b` let `Can(b)⁰` be the degree-zero category of
  formal shifts of webs (Foams §4.1 and Layer 3) and `Mat(b)` its finite additive envelope,
  Mathlib's `CategoryTheory.Mat_`. Extend planar insertion of Foams §7.2 multilinearly to
  `Mat(b)`, with shifts adding, and prove the canopolis laws (identity, substitution, boundary
  transport, relabelling of inputs by the unsigned swap) for the extension, using Tau Ceti's
  monoidal structure on `CategoryTheory.Mat_`. For a coefficient system `(R, φ)` construct the
  scalar-change functors `Mat(b)_{Λ_N} → Mat(b)_R`, compatible with insertion and composition.
  Form the idempotent completion `CategoryTheory.Idempotents.Karoubi` of `Mat(b)_R` with the
  extended insertion, used in Layer 5.
- *Complexes and their insertion.* Work with bounded cochain complexes in `Mat(b)` (Mathlib
  `CochainComplex`) and their homotopy category `HomotopyCategory`. For a planar operation `𝒟`
  with inputs `b₁, …, b_k` and output `b`, define the insertion `𝒟_*(C₁, …, C_k)` of complexes as
  the iterated total complex (`HomologicalComplex₂.total`) of the termwise insertions, with the
  Koszul sign of Conventions 6, as KhovanovHomology §3.6 does for Bar-Natan's formal complexes.
  Prove that insertion is additive in each input, carries mapping cones in one input (the others
  fixed) to mapping cones, up to the canonical isomorphism of total complexes, carries chain maps,
  homotopies and homotopy equivalences in one input to chain maps, homotopies and homotopy
  equivalences, and satisfies the identity, substitution and boundary-transport laws up to the
  canonical reindexing isomorphisms of total complexes, with relabelling of inputs acting by the
  reordering signs of Conventions 6. Prove that it commutes with scalar change and with the
  Karoubi completion.
- *Gaussian elimination.* Prove Gaussian elimination in any additive category: if a complex
  contains a summand `b₁ → b₂` of its differential which is an isomorphism, the complex is
  homotopy equivalent to the complex with `b₁` and `b₂` removed and the remaining differential
  corrected by the standard formula, with explicit maps and homotopy, packaged as a Tau Ceti
  contraction `TauCeti.Contraction` of the complex onto the eliminated one (Bar-Natan, *Fast
  Khovanov homology computations*, Lemma 4.2). Prove its naturality under additive functors and
  under planar insertion. Tau Ceti has the contraction carrier with its homotopy equivalence
  `TauCeti.Contraction.homotopyEquiv` and the special three- and four-term cancellations
  `TauCeti.Contraction.ThreeTermCancellationData.toContraction` and
  `TauCeti.Contraction.FourTermCancellationData.toContraction`, but not the general lemma; state it
  beside them.
- *Homology functors.* For the empty profile, compose with Foams' state-module functor
  `W ↦ ⊕_k Hom(∅{k}, W)` (with `End(id_∅) ≅ Λ_N`, Foams §4.1) to obtain an additive functor from
  `Mat(∅)` to finitely generated free graded `Λ_N`-modules, and from bounded complexes in `Mat(∅)`
  up to homotopy to bounded complexes of such modules up to homotopy. For a coefficient system
  `(R, φ)` prove that it commutes with scalar change, using `ModuleCat.extendScalars` and the
  freeness of Foams §2.8. When `φ` is graded, the homology of a closed complex `C` is the bigraded
  module whose `(i, j)` part is the cohomology in degree `i` of the quantum-degree-`j` part; for an
  arbitrary `φ` it is the cohomology in degree `i`.

*Needs:* §1.1; Foams §§2.1, 2.8, 2.10, 4.1, 7.1–7.3 and Layer 3; KhovanovHomology §3.6 (the
pattern of totalized insertion); Mathlib `CategoryTheory.Mat_`,
`CategoryTheory.Idempotents.Karoubi`, `CategoryTheory.Preadditive`, `CochainComplex`,
`HomologicalComplex₂.total`, `HomotopyEquiv`, `HomotopyCategory`, `ModuleCat`,
`ModuleCat.extendScalars`, `HomologicalComplex.homology`; Tau Ceti
`CategoryTheory.Mat_.instMonoidalCategory`,
`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `TauCeti.Contraction`,
`TauCeti.Contraction.homotopyEquiv`.

**Checks.**
- The complex `ℤ →(1) ℤ → 0` eliminates to the zero complex; `ℤ →(2) ℤ` does not eliminate, since
  `2` is not invertible, and indeed its homology `ℤ/2` is nonzero.
- Inserting two complexes concentrated in cochain degree `1` side by side and relabelling the two
  inputs multiplies the inserted object by `(−1)^(1·1) = −1`; with both in degree `0` the
  relabelling is the identity.

### Dependencies

Mathlib: multivariate and symmetric polynomials, monic polynomials, the Chinese remainder theorem,
nodal polynomials, additive envelopes, idempotent completions, cochain complexes, total
complexes, homotopy categories and extension of scalars. Foams Conventions, §§0.7–0.8, 2.1, 2.8,
2.10–2.11, 4.1, 7.1–7.3 and Layer 3. KhovanovHomology §3.6. KLRAlgebras §0.2. Tau Ceti: monoidal
structures on additive and idempotent completions, contractions.

## Layer 2: colored tangle complexes and their homology

### 2.1 Colored tangle diagrams

A *colored tangle diagram* of rank `N` is an open model of LinkDiagrams §1.6 together with an
orientation and a label in `{1, …, N}` on each component, compatible at crossings, and a numbering
of its crossings. Its boundary profile is the word of signed labels read from the marked boundary
point. Prove that every colored tangle diagram is `𝒟(X₁, …, X_k)` for a planar operation `𝒟` of
Foams §7.2 and the one-crossing diagrams `Xᵢ`, the inputs ordered by the crossing numbering,
uniquely up to planar equivalence, and that gluing of diagrams corresponds to substitution of
operations. Define the crossing sign by Conventions 6, and prove that on closed diagrams with all
labels `1` it agrees with `TauCeti.OrientedPDCode.crossingSign` under the disc/band model of
LinkDiagrams §1.6, and that every planar oriented PD-code (`TauCeti.PDCode.IsPlanar`) with a
label function on `TauCeti.OrientedPDCode.Component` (a *colored PD-code*) gives a closed colored
tangle diagram, unique up to planar equivalence.

*Needs:* LinkDiagrams §§1.6, 1.8; Foams §7.2; DiagrammaticCoherence §1.4 (the positive
crossing); Tau Ceti `TauCeti.OrientedPDCode`, `TauCeti.OrientedPDCode.Component`,
`TauCeti.PDCode.IsPlanar`, `TauCeti.OrientedPDCode.crossingSign`.

### 2.2 Crossing complexes

For labels `(a, b)` (`a` on the overstrand) and each sign, define the crossing complex of
Ehrig–Tubbenhauer–Wedrich, Definition 3.3: for `0 ≤ k ≤ min(a, b)` the ladder web with rungs
labelled `a − b + k` and `k` when `a ≥ b`, and its mirror image with rungs `b − a + k` and `k` when
`a < b`, a `0`-labelled rung erased, in cochain degree `k` for a positive crossing and `−k` for a
negative one, with the differentials of their Figure 6 and the shifts of their Definition 3.3, translated by
the dictionary between their `q`-powers and Foams' shifts which the `(1, 1)` case fixes; terms with
a label above `N` vanish by Foams §2.3. Prove that every differential is a degree-zero morphism of
Foams' foam 2-category over `Λ_N` (Foams §4.1) and that `d² = 0`.

In their `q`-powers, in which a foam `q^l V → q^k W` is a morphism of degree zero exactly when its
degree is `k − l` (their Definition 2.13, with the foam degrees of their Definition 2.12, zip and
unzip of degree `ab`), the generators are these. The positive `(1, 1)` crossing complex is
`q^(N−1)·(oriented smoothing)` in cochain degree `0`, then the zip foam (Foams §6.1) as
differential, then `q^N·(merge–split web)` in cochain degree `1`. The negative one is
`q^(−N)·(merge–split web)` in cochain degree `−1`, the unzip foam, `q^(1−N)·(oriented smoothing)`
in cochain degree `0`. For general labels the term `k` of the positive `(a, b)` complex is
`q^(k + x)` times its ladder web, `x = min(a, b)(N − min(a, b))`, and the negative complex inverts
both degrees. Their display (3-2) prints `q^(k − x)`; with the foam degrees of their Definitions
2.12–2.13 that sign is not invariant under the first Reidemeister move (a positive `1`-labelled
curl would give the strand times `q^(2−2N)`, Check of §3.1), and `+x` is the sign for which their
Remark 3.8 holds. This is the normalization of Layers 2–7, in which first Reidemeister curls are
equivalent to the strand with no shift (their Remark 3.8, §3.1). It is not invariant under fork
slides; §3.3 gives the fork-compatible normalization and the conversion between the two.

*Needs:* §2.1; Foams §§2.3, 4.1, 6.1, 6.2.

**Checks.**
- `(1, 1)` at `N = 1`: the merge–split web has a `2`-labelled edge and vanishes, so the crossing
  complex is the oriented smoothing alone, and gl(1) homology does not see crossings.
- `(2, 2)` at `N = 3`: the terms `k = 0, 1` survive and `k = 2` (rungs labelled `2` and `2`, and
  an upright segment labelled `2 + k = 4`) vanishes; at `N = 2` only `k = 0` survives.

### 2.3 Tangle complexes and colored link homology

Work with the bounded complexes over Foams' rank-`N` disk categories of §1.5, with their planar
insertion, Gaussian elimination and homology functors. For a
colored tangle diagram `D = 𝒟(X₁, …, X_k)` define `⟦D⟧ = 𝒟_*(⟦X₁⟧, …, ⟦X_k⟧)`; prove that it is
independent of the presentation up to the canonical reindexing isomorphisms, that renumbering
crossings acts by the relabelling isomorphisms, and that gluing diagrams is insertion of complexes. For a coefficient system `(R, φ)` define
`⟦D⟧_φ` by scalar change, and for a closed diagram the *colored gl(N) homology*
`KhR_N(D; φ) = H(⟦D⟧_φ)`, bigraded when `φ` is graded and singly graded otherwise. The
equivariant theory is `φ = id_{Λ_N}`: `KhR_N(D; Λ_N)` is a finitely generated bigraded
`Λ_N`-module, the equivariant colored Khovanov–Rozansky homology of Ehrig–Tubbenhauer–Wedrich,
Definition 3.7. Prove that for every closed diagram the complex `⟦D⟧_{Λ_N}` is a bounded complex of
finite free graded `Λ_N`-modules (Foams §2.10 and §1.5), and that
specialization commutes with the homology functor at the chain level.

*Needs:* §§1.5, 2.1–2.2; Foams §§2.10, 7.1–7.3.

**Checks.**
- The crossingless `a`-labelled unknot has `KhR_N = A_(a,P){−a(N − a)}` in cochain degree `0`; for
  `a = 1` and `P = xᴺ` its quantum degrees are `N − 1, N − 3, …, 1 − N`, the quantum integer
  `[N] = (qᴺ − q⁻ᴺ)/(q − q⁻¹)`.

### 2.4 The Euler characteristic

For a `1`-labelled closed diagram and `P = xᴺ`, compute the graded Euler characteristic of
`KhR_N(D; ℤ)` from the cube of resolutions, the MOY evaluation of webs being the graded rank of
their state modules (Robert–Wagner, Theorem 3.30 and Corollary 4.3; Foams §2.10). For the closure
`TauCeti.BraidWord.closure` of a braid word `β`, read with `σᵢ` a positive crossing, prove that it
is the image of `TauCeti.KnotTheory.homflySpecialization K N (TauCeti.MarkovBraid.homfly K β)`
under `q ↦ q⁻¹`, for every field `K`: the unreduced `sl(N)` polynomial, with skein relation
`q⁻ᴺP(L₊) − qᴺP(L₋) = (q⁻¹ − q)P(L₀)` and unknot value `[N]`. For a general colored diagram the
graded Euler characteristic is the MOY colored `sl(N)` invariant, by the same argument, the graded
ranks of the state spaces of colored webs being their MOY evaluations (Robert–Wagner, Theorem 3.30).
Over `ℂ` the homology agrees, up to shifts, with Wu's colored Khovanov–Rozansky homology of the
mirror (Conventions 8; Queffelec–Rose, *The sl_n foam 2-category*, Theorem 4.12, in the numbering
of arXiv:1405.5920, through the dual complex; Rose–Wedrich, Theorem 2), a comparison this roadmap
does not use.

*Needs:* §2.3; Foams §2.10; Tau Ceti `TauCeti.BraidWord.closure`,
`TauCeti.KnotTheory.homflySpecialization`, `TauCeti.MarkovBraid.homfly`,
`TauCeti.MarkovBraid.homfly_skein`.

**Checks.**
- The positive Hopf link `σ₁²` at `N = 2`: the skein relation with `L₋` the two-component unlink
  (`[2]²`) and `L₀` the unknot (`[2]`) gives `1 + q² + q⁴ + q⁶`, the Euler characteristic of
  Khovanov homology of the positive Hopf link, supported in bidegrees `(0, 0)`, `(0, 2)`, `(2, 4)`,
  `(2, 6)`. With `q` in place of `q⁻¹` the result would be `1 + q⁻² + q⁻⁴ + q⁻⁶`, the negative Hopf
  link.

### Examples

- The `a`-labelled unknots of §2.3; the positive Hopf link of §2.4.

### Dependencies

Layer 1. Foams §§2.3, 2.10, 4.1, 6.1–6.2, 7.1–7.3. LinkDiagrams §§1.6, 1.8.
DiagrammaticCoherence §1.4. Tau Ceti: oriented PD-codes and their components, braid closures, the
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
roadmap.

*Needs:* §§1.5, 2.2–2.3; Foams §§2.6–2.8.

**Checks.**
- The positive `1`-labelled curl: the oriented smoothing is the strand with a `1`-labelled circle,
  which deloops into `N` strands `q^(N−1−2i)`, `0 ≤ i ≤ N − 1`, and the merge–split web closes to a
  strand with a digon, which deloops into `N − 1` strands `q^(N−2−2l)`, `0 ≤ l ≤ N − 2`. With the
  shifts `q^(N−1)` and `q^N` of §2.2, cochain degree `0` holds the strands `q^(2N−2−2i)` and cochain
  degree `1` the strands `q^(2N−2−2l)`; Gaussian elimination cancels the `N − 1` equal pairs and
  leaves the strand `q^0` in cochain degree `0`, as Ehrig–Tubbenhauer–Wedrich's Remark 3.8
  requires. Decategorified, `q^(N−1)[N] − q^N[N − 1] = 1`; the printed shifts `q^(1−N)`, `q^(2−N)`
  would give `q^(1−N)[N] − q^(2−N)[N − 1] = q^(2−2N)`.

### 3.2 Invariance of link complexes and of colored homology

Deduce that colored tangle diagrams related by planar isotopy and Reidemeister moves have
homotopy equivalent complexes over `Λ_N` and after every scalar change, by the composite of the
local equivalences along the move word. For colored PD-codes `D`, `D'` with
`TauCeti.OrientedPDCode.ReidemeisterEquiv D D'` and the same labels, deduce
`KhR_N(D; φ) ≅ KhR_N(D'; φ)` for every coefficient system, bigraded when `φ` is graded, and filtered
when `φ` is constant (Layer 6), through the planar move relation and dictionary of LinkDiagrams
§§1.9, 2.9. Define the colored complex of a smooth colored link in `ℝ³` and of a knot in `S³`
through the generic presentations of LinkDiagrams §2.6 and the affine chart of LinkDiagrams §3.3,
with comparison equivalences between choices, as KhovanovHomology §4.6 does for Khovanov's complex
of a smooth link in `ℝ³`.

*Needs:* §3.1; KhovanovHomology §4.6; LinkDiagrams §§1.9, 2.6, 2.9, 3.3; Tau Ceti
`TauCeti.OrientedPDCode.ReidemeisterEquiv`; Mathlib `HomotopyEquiv`.

### 3.3 Fork slides and the fork-compatible normalization

Here every crossing and vertex is *upward*: all strands oriented upward. An upward *fork slide*
moves a `c`-labelled strand, over or under, across a merge `(a, b) → a + b` (or a split); on the
*thick side* it crosses the `(a + b)`-labelled edge once, on the *thin side* it crosses the `a`- and
`b`-labelled edges, all crossings of the same sign.

- *Fork slides in the normalization of §2.2.* Prove that the complexes of the two sides are
  homotopy equivalent over `Λ_N` after a shift of bidegree: cochain degree
  `±(min(c, a) + min(c, b) − min(c, a + b))`, the sign that of the crossings, and a quantum shift
  `ε(c; a, b)` (Queffelec–Rose, proof of Theorem 4.8; Ehrig–Tubbenhauer–Wedrich, Remark 3.8). The
  cochain shift is the difference of the degrees of §5.2: a coloring `C` of the passing strand and
  disjoint colorings `A`, `B` of the merging strands give `min(c, a + b) − |C ∩ (A ⊔ B)|` on the thick
  side and `min(c, a) − |C ∩ A| + min(c, b) − |C ∩ B|` on the thin side, and
  `|C ∩ (A ⊔ B)| = |C ∩ A| + |C ∩ B|`.
- *The cochain displacement is forced up to one integer.* If the positive `(a, b)` complex is
  displaced so that its term `k` lies in cochain degree `k + s(a, b)`, the second Reidemeister move
  forces the negative one to `−k − s(a, b)`, and upward fork slides of either strand preserve cochain
  degree exactly when `s(a, b) + min(a, b)` is additive in each label. Hence
  `s(a, b) = δ·ab − min(a, b)` with `δ = s(1, 1) + 1`.
- *The fork-compatible normalization* is `δ = 0`, with quantum shifts making the generators
  independent of `N`: the term `k` of the positive `(a, b)` complex lies in cochain degree
  `k − min(a, b)` with `q^(k − min(a, b))`, and the term `k` of the negative one in cochain degree
  `min(a, b) − k` with `q^(min(a, b) − k)` (the `q`-powers of §2.2). So the positive crossing complex
  is that of §2.2 shifted by cochain degree `−min(a, b)` and multiplied by
  `q^(−min(a, b)(N − min(a, b) + 1))`, since
  `(k − min(a, b)) − (k + x) = −min(a, b)(N − min(a, b) + 1)`, the negative one inversely (by
  `q^(min(a, b)(N − min(a, b) + 1))`). The positive `(1, 1)` generator is
  `q^(−1)·(oriented smoothing)` in cochain degree `−1`, the zip foam, `q^0·(merge–split web)` in
  cochain degree `0`; the negative one is `q^0·(merge–split web)` in cochain degree `0`, the unzip
  foam, `q^1·(oriented smoothing)` in cochain degree `1`. Prove that upward fork slides preserve both
  gradings in this normalization, that is, `ε(c; a, b) = r(c, a + b) − r(c, a) − r(c, b)` with
  `r(a, b) = −min(a, b)(N − min(a, b) + 1)`, the exponent of the conversion factor; the second
  Check below is the case `c = a = b = 1`, and since fork slides determine `r` from `r(1, 1)` by this recursion, the general case is a computation
  of `ε` from Queffelec–Rose's fork slide equivalences. Prove that the second and third Reidemeister
  moves preserve both gradings too (they preserve the multiset of signed labelled crossings). The
  quantum shifts remain free up to `q^(κ·ab)` at positive crossings and `q^(−κ·ab)` at negative
  ones, which preserves fork slides.
- *First Reidemeister moves.* Deduce that in the fork-compatible normalization a positive curl on
  an `a`-labelled strand is equivalent to the strand shifted by cochain degree `−a` and multiplied
  by `q^(r(a, a)) = q^(−a(N − a + 1))`, and a negative curl to the strand shifted by `+a` and
  multiplied by `q^(a(N − a + 1))`; for `a = 1` the positive curl has bidegree `(−1, −N)` in the
  `q`-powers of §2.2. Directly: the fork-compatible positive `(1, 1)` generator closes into strands
  `q^(−1)·q^(N−1−2i) = q^(N−2−2i)` in cochain degree `−1` and `q^(N−2−2l)` in cochain degree `0`,
  and Gaussian elimination leaves `q^(−N)` in cochain degree `−1`. These are Queffelec–Rose's values:
  in the proof of their Theorem 4.8 the change of framing is `q^(−a(n−a+1))` with the shift `[a]`
  (`C[k]^• = C^(•+k)`, cochain degree `−a`, the positive curl) and `q^(a(n−a+1))` with `[−a]`, for
  their rescaled complexes, whose `(1, 1)` generator (4.5) is the fork-compatible one above.
- *Comparison with the Soergel bimodule literature.* Under the dictionary sending `R` to the
  oriented smoothing and `B_i` to the merge–split web, the Rouquier complex
  `F(σ_i⁻¹) = (R⟨1⟩ → B_i)` of Liu–Mazel-Gee–Reutter–Stroppel–Wedrich, Definition 2.2.3, with `B_i`
  in degree `0`, has the cochain degrees `−1, 0` of the fork-compatible positive `(1, 1)` complex,
  and `F(σ_i) = (B_i → R⟨−1⟩)` the degrees `0, 1` of the negative one; their cabled crossings
  (Definition 2.2.7), composites of `mn` such generators, lie in cochain degrees `[−mn, 0]`,
  respectively `[0, mn]`, those of the fork-compatible complexes of an `m`-strand and an `n`-strand
  cable. So `δ = 0` is their choice. Their further shift `⟨∓mn⟩` is biadditive, an instance of the
  freedom `κ`. Queffelec–Rose's rescaled Rickard complexes (their (4.1)–(4.2), shift
  `[min(a, b)]`, `C[k]^• = C^(•+k)`) have the same cochain degrees.
- *Conversion.* For a diagram `D` with numbered crossings, the fork-compatible complex is
  `𝒟_*` of the fork-compatible crossing complexes (§2.3), isomorphic to `⟦D⟧` shifted by cochain
  degree `Σ ∓min(a, b)` and by the quantum shift `Σ ∓min(a, b)(N − min(a, b) + 1)` over its
  crossings (upper signs at positive crossings), through the shift isomorphisms of the total
  complex (Mathlib `HomologicalComplex₂.total`) taken in the crossing order. Chain maps between the
  complexes of §2.2 transport along these isomorphisms for a fixed numbering. Renumbering crossings
  acts by the Koszul signs of Conventions 6 on the degrees of each normalization, and these differ:
  on the summand of a positive `(a, b)` crossing whose two colorings are nested (§5.2) the cochain
  degree is `0` in §2.2 and `−min(a, b)` here.

*Needs:* §§2.2–2.3, 3.1; Mathlib `HomologicalComplex₂.total`, `CategoryTheory.shiftFunctor`.

**Checks.**
- *A fork slide that the second Reidemeister move does not see.* Slide a positive upward
  `1`-labelled strand across a merge `(1, 1) → 2`, the merging strands colored by distinct simple
  roots `λ`, `μ` and the passing strand by `λ` (§5.2). In the normalization of §2.2 the thick side
  has cochain degree `min(1, 2) − |{λ} ∩ {λ, μ}| = 0` (Ehrig–Tubbenhauer–Wedrich, Lemma 3.13) and the
  thin side `0 + 1 = 1`, with the same merge on both sides; so §2.2 is not fork-slide invariant.
  In the fork-compatible normalization both sides have cochain degree `−1`.
- *The quantum shift of the smallest fork slide.* For `c = a = b = 1` in the normalization of §2.2,
  let `W` be the web that merges the two merging strands, splits the result and merges one of the
  two with the passing strand. On the thick side `W` is the merge followed by the term `k = 0` of the
  `(1, 2)` crossing, in cochain degree `0` with `q^(N−1)` (`x = N − 1`). On the thin side it is the
  oriented smoothing at the first crossing and the merge–split web at the second, followed by the
  merge, in cochain degree `1` with `q^((N−1) + N)`. Gaussian elimination removes the term with
  two smoothings against one half of the digon in the term with the first merge–split web, and the
  term with two merge–split webs decomposes, by a square switch and a Serre relation of ladder
  webs, into the thick side's term `k = 1` (preceded by the merge) and a merge, which cancels the
  other half of that digon. So `W` survives once on each side, the thin side is the thick side
  shifted by `(1, N)`, and `r(1, 2) − 2r(1, 1) = −N + 2N = N`.
- On the summands of the positive Hopf link coloring both components by the same root, each
  crossing factor lies in cochain degree `−1` in the fork-compatible normalization, so renumbering
  the two crossings acts there by `(−1)^((−1)(−1)) = −1`, while in §2.2 it acts by `+1`.

### Dependencies

Layers 1–2. KhovanovHomology §4.6. LinkDiagrams §§1.9, 2.6, 2.9, 3.3. Foams §§2.6–2.8. Tau Ceti:
Reidemeister equivalence of codes. Mathlib: homotopy equivalences, shift functors and total
complexes.

## Layer 4: symmetries, connected sums and reduced homology

### 4.1 Disjoint union, reversal and mirror

Prove: the complex of the disjoint union of diagrams is the tensor product of their complexes over
the coefficient ring, with the Koszul signs of Conventions 6; for coefficient systems over `ℂ`
(Conventions 4), reversing every orientation leaves `KhR_N(D; φ)` unchanged (Wu, *Generic deformations*, Corollary
1.5, in the matrix factorization model); and the complex of the mirror
is the graded dual, with the duality of Foams §5.1, so that over a field
`KhR_N^{i,j}(m(L); φ) ≅ KhR_N^{−i,−j}(L; φ)` for graded `φ`.

*Needs:* §§2.3, 3.2; Foams §5.1; Tau Ceti `TauCeti.OrientedPDCode.mirror`,
`TauCeti.OrientedPDCode.reverse`.

### 4.2 Marked points, connected sums and reduced homology

Prove that for a marked point on a `1`-labelled component the complex is a complex of
`A_(1,P)`-modules, that the action of `x` at a mark is a chain map whose homotopy class depends
only on the component, and that the complex of a connected sum along `1`-labelled components is
the tensor product over `A_(1,P)` with the shift `{N − 1}`. Define *reduced* homology at a marked
`1`-labelled component and a root `α` of a split `P` as the homology of
`(⟦D⟧_φ ⊗_{A_(1,P)} R){N − 1}`, `x` acting on `R` by `α`, the shift putting the reduced unknot in
quantum degree `0`, and prove that it is an invariant of links with a marked component.
Lewark–Lobb (*New quantum obstructions to sliceness*, Definition 2.3) use instead the subcomplex
`f·⟦D⟧_φ`, `f = P/(x − α)`, with a quantum shift; prove that multiplication by `f` maps
`⟦D⟧_φ ⊗_{A_(1,P)} R` isomorphically onto it, the terms of `⟦D⟧_φ` being free `A_(1,P)`-modules,
and that for constant `φ` over a field it is a filtered isomorphism lowering the quantum degree by
`2(N − 1)`: on associated graded complexes it is multiplication by `x^{N−1}` from `gr⟦D⟧/x` to
`gr⟦D⟧`, injective since `gr⟦D⟧` is free over `k[x]/(xᴺ)`.

*Needs:* §§2.3, 3.2, 4.1.

**Checks.**
- Reduced homology of the unknot at a simple root `α` is `R` in bidegree `(0, 0)`. Connected sum
  with the unknot: `A_(1,P) ⊗_{A_(1,P)} A_(1,P){N − 1}` has rank `N`, as the unknot requires.

### Dependencies

Layers 2–3. Foams §5.1.

## Layer 5: split specializations

Throughout this layer `(R, φ)` is a coefficient system whose polynomial `P` splits with unit gaps
(Conventions 5), with roots `λ` of multiplicities `N_λ`.

### 5.1 Idempotent colorings of webs

In the idempotent completion `CategoryTheory.Idempotents.Karoubi` of the additive envelope of
Foams' disk categories over `R` (§1.5), decorate each
`a`-labelled facet by the idempotents of §1.3. An *idempotent coloring* of a web assigns to each
`a`-labelled edge an `a`-element sub-multiset of `Σ`, so that at every vertex the multiset sum of
the colorings of the two thin edges is the coloring of the thick edge. Prove that the
identity of every web is the sum of the idempotents of its colorings, that non-admissible colorings
give zero (Rose–Wedrich, Proposition 20, non-admissible colorings by multisubsets; Ehrig–Tubbenhauer–Wedrich,
Lemma 3.10), and that the colored webs and their shifts form a full subcategory. For split
separable `P` the endomorphism algebra of each colored web is `R`.

*Needs:* §§1.3, 1.5; Mathlib `CategoryTheory.Idempotents.Karoubi`,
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
the deformed foam category with the rank-`N_λ` foam category, shifted in cochain degree by the sum
over the crossings, of labels `(a, b)` with strands carrying `a_λ` and `b_λ` copies of each root
`λ`, of `±(min(a, b) − Σ_λ min(a_λ, b_λ))`, the sign that of the crossing (for `a ≥ b` the first
ladder term with a nonzero summand of these colorings has rung `k = Σ_λ max(0, b_λ − a_λ)`,
Rose–Wedrich, Remark 63); for split separable `P` this is the degree above.

Rose–Wedrich work over `ℂ`, with the foam 2-category given by Queffelec–Rose's generators and
relations. Those relations hold in Foams' evaluated foam category (Robert–Wagner, Proposition 4.2;
Ehrig–Tubbenhauer–Wedrich, Proposition 2.20), so the isomorphisms of their Theorem 65, which are
foams, and their Lemma 67, which needs only the Chinese remainder idempotents that exist with unit
gaps (§1.3), pass to Foams' disk categories over every coefficient system with unit gaps. Their
Proposition 68 does not pass: it compares two categories presented by relations, relation by
relation, and no source proves that Foams' evaluated category, at rank `N` or at rank `N_λ`, is
presented by Queffelec–Rose's relations. Robert–Wagner prove only that the graded functors agree on
ladders (Proposition 4.2) and sketch over `ℂ` the decomposition of the state spaces of webs at a
repeated root (Proposition 4.7); Foams defines the relations as the kernel of evaluation (Foams
§6.5). This roadmap replaces Proposition 68 by the following two targets, which are its own; no
source states them.

- *The `λ`-localization of the evaluation.* Partition `{1, …, N}` into blocks `G_μ` of sizes
  `N_μ`, with `G_λ = {1, …, N_λ}`, and let `A` be `ℤ[X₁, …, X_N]` with `X_i − X_j` inverted for `i`,
  `j` in different blocks. Every coefficient system split with unit gaps factors through
  `Λ_N → A → R`, `X_i ↦ μ` for `i ∈ G_μ`. Over `A`, `P_N = ∏_μ P_μ` with pairwise comaximal
  `P_μ = ∏_{i∈G_μ} (x − X_i)`, and the `λ`-idempotent of an `a`-labelled facet is
  `∏_{k=1}^{a} 1_λ(y_k)` in its alphabet `y`, `1_λ` the Chinese remainder idempotent of
  `A[x]/(P_N)`; on a pigment set it takes the value `1` if the set lies in `G_λ` and `0` otherwise.
  Prove, from Robert–Wagner's Definition 2.12 as Foams §§1.1–1.2 formalize it, that a closed
  decorated foam `F` with the `λ`-idempotent on every facet has
  `ev_N(F) = Σ_c ev_{N_λ}(F, c) · ∏_{i∈G_λ} g_λ(X_i)^{−χ(F_i(c))/2}` with
  `g_λ(x) = ∏_{j∉G_λ} (x − X_j)`, the sum over the colorings `c` of `F` by subsets of `G_λ`,
  `ev_{N_λ}(F, c)` the colored evaluation of rank `N_λ` in the pigments `G_λ` and `F_i(c)` the
  monochrome surface of the pigment `i`. The proof is an inspection of the definition: only the
  colorings by subsets of `G_λ` survive the idempotents; for `i ∈ G_λ` and `j ∉ G_λ` the bichrome
  surface `F_ij(c)` is `F_i(c)` and there are no circles of type `(i, j)`; and the sign and Foams'
  normalization factor involve only the monochrome surfaces of the pigments used and the circles of
  type `(i, j)` with `i`, `j` both in `G_λ`. The weight is a
  unit of `A` that depends on `c`, so the right side is not the rank-`N_λ` evaluation of `F` with
  decorations shifted by `λ` alone. For instance, if `N_λ = 1` the undecorated `1`-labelled sphere
  with the `λ`-idempotent evaluates, over `R`, to `∏_{μ≠λ} (λ − μ)^{−N_μ}` times its rank-one
  value; for simple roots this is Ehrig–Tubbenhauer–Wedrich, Lemma 2.31.
- *The identification of the tensorands.* Write `A_λ = R[x]/((x − λ)^{N_λ})`; the image of
  `g_λ(x)` in `A_λ` is `∏_{μ≠λ} (x − μ)^{N_μ}`, a unit, also written `g_λ`. Assume the *square-root
  hypothesis*: each `g_λ` is a square in `A_λ`, and fix `h_λ ∈ A_λ` with `h_λ² = g_λ`. It holds for
  coefficient systems over `ℂ`, and whenever `2` is a unit of `R` and `c_λ = ∏_{μ≠λ} (λ − μ)^{N_μ}`
  is a square in `R`: then `g_λ = c_λ(1 + (x − λ)u)` in `A_λ`, and the binomial series of
  `(1 + (x − λ)u)^{1/2}`, whose coefficients lie in `ℤ[1/2]`, terminates because `x − λ` is
  nilpotent in `A_λ`. Under this hypothesis, prove that Foams' disk categories of rank `N_λ` over
  `R` with polynomial `(x − λ)^{N_λ}` are isomorphic, compatibly with planar composition, to the
  `λ`-colored part of Foams' disk categories over `(R, φ)`, by an isomorphism that is the identity
  on webs and sends a generating foam of Foams §6 to the same foam with the `λ`-idempotent on every
  facet, multiplied by a unit decoration, built from `h_λ^{±1}` on its facets, chosen to absorb the
  weight above. The hypothesis cannot be dropped. For `1`-labelled webs the morphisms from the
  empty web to the `λ`-colored circle, from that circle to the empty web, and between the two
  matchings of four points are free of rank one over `A_λ` on the cup, the cap and the saddle, so
  such an isomorphism multiplies them by `β`, `γ`, `α ∈ A_λ`; a birth followed by a saddle and a
  saddle followed by a death are identities of an arc, so `αβ = αγ = 1`, and comparing decorated
  spheres by the first target gives `βγ = g_λ`, so `g_λ = α^{−2}`. For `R = ℚ`, `P = x²(x − 2)`
  and `λ = 0` the gaps are units and `g_λ = x − 2` is not a square in `ℚ[x]/(x²)`, since
  `(a + bx)² = a² + 2abx` would need `a² = −2`.

  The route proposed here, which is this roadmap's own. Composition in the disk categories glues
  monochrome surfaces along the arcs and circles of the boundary webs, so for a foam `F` from `W`
  to `W'` the exponent `χ(F_i(c)) − (χ(W_i(c)) + χ(W'_i(c)))/2`, with `W_i(c)` the part of the web
  of the pigment `i`, is additive under vertical and planar composition and equals `χ(F_i(c))` for
  closed foams. On a `1`-labelled cup or cap it is `1`, and on a saddle between `1`-labelled arcs `−1`, so the
  share of the weight carried by a generating foam is a half-integer power of `g_λ`, absorbed by
  the decoration `h_λ` on a cup or a cap and `h_λ^{−1}` on a saddle; that such decorations exist for
  the generating foams with seams and singular vertices is part of this target. The resulting
  functor of prefoams preserves closed evaluations. It is onto the `λ`-colored part of each state
  space modulo the kernel of evaluation: the state spaces are free, with perfect pairings and
  explicit dual bases, also after specialization (Foams §§2.8, 2.10), so the images of a basis of a
  rank-`N_λ` state space and of its dual basis pair to the identity matrix and span a free direct
  summand of the `λ`-colored part; that part is a direct summand of a free module, the base change
  of its counterpart over `A`, and its rank, computed over the fraction field of `A`, where `P_N` is
  split separable, is the number of colorings of the web by subsets of `G_λ` (§5.1), which is the
  rank of the rank-`N_λ` state space. The complement is projective of rank `0`, hence zero. A
  rank-`N_λ` foam that pairs to zero with every test foam therefore has an image that pairs to zero
  with every test foam carrying the `λ`-idempotent, which span, so the functor descends to the
  evaluated categories; it is faithful because it preserves the pairings and full by the spanning.
  The change of variable `x ↦ x + λ` of §1.2 then identifies the source with the undeformed theory
  `(R, x^{N_λ})`, as Robert–Wagner's Lemma 4.4 does over `ℂ` for a single root.

With these targets the tensor product decomposition is stated over every coefficient system split
with unit gaps that satisfies the square-root hypothesis. Without it this roadmap claims nothing:
whether the decomposition holds by a comparison of complexes rather than of categories is a further
question. For split separable `P` every `N_λ` is `1`, each colored web has endomorphism algebra `R`
(§5.1), and no identification of foam categories is needed.

*Needs:* §§1.2, 1.5, 3.1, 5.1; Foams §§1.1–1.2, 2.8, 2.10, 6.5.

**Checks.**
- A `1`-labelled positive crossing with both strands colored `λ` gives the colored oriented
  smoothing in degree `0`; with colors `λ ≠ μ` it gives the merge–split web, its rung colored
  `{λ, μ}`, in degree `1`. At `N = 1` only equal colors exist.

### 5.3 The split deformation theorem and the generalized Lee theorem

Prove the *split deformation theorem*: for a colored link `L(a₁, …, a_k)`, `KhR_N(L; φ)` is
isomorphic, after raising the cochain degree of the summand of `(b_{i,λ})` by the sum over the
crossings, each between components `K_i` and `K_j`, of `±(min(a_i, a_j) − Σ_λ min(b_{i,λ}, b_{j,λ}))`
with the sign of the crossing (§5.2), to the direct sum over all `(b_{i,λ})` with
`Σ_λ b_{i,λ} = a_i` and `0 ≤ b_{i,λ} ≤ N_λ` of the homology of `⨂_λ ⟦L_λ⟧`, the tensor product
over `R` of the complexes of the undeformed rank-`N_λ` theories (`P = x^{N_λ}`) over `R`. Here
`L_λ = L(b_{1,λ}, …, b_{k,λ})` is the sublink, with its diagram, of the components `K_i` with
`b_{i,λ} > 0`, carrying the labels `b_{i,λ}`; if every `b_{i,λ}` vanishes, `⟦L_λ⟧` is the tensor
unit `R` in bidegree `(0, 0)`. The cochain shift is computed on the original colored diagram of
`L`, crossings between components that some factor deletes included. When `R` is a field, the Künneth theorem
identifies each summand with `⨂_λ KhR_{N_λ}(L_λ; R)` (Rose–Wedrich, Theorem 1 and the examples
after it; Lewark–Lobb, *New quantum obstructions*, Theorem 3.11, for knots). The sources work over
`ℂ`; the statement here is over every coefficient system that splits with unit gaps and, if some
root is repeated, satisfies the square-root hypothesis of §5.2, and for a repeated root it rests on
the targets of §5.2 that are this roadmap's own.

Deduce the *generalized Lee theorem* for split separable `P`: `KhR_N(L; φ)` is free over `R` with a
basis `[v_c]` indexed by the colorings `c` assigning to each component `K_i` an `a_i`-element subset
of `Σ`, of rank `∏_i binom(N, a_i)`; `[v_c]` lies in cochain degree the sum over crossings of
`±(min(a, b) − |c(over) ∩ c(under)|)`, which for `1`-labelled links is
`Σ_{i<j, c(i) ≠ c(j)} 2·lk(K_i, K_j)`. This is Gornik's theorem for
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
- The positive Hopf link with its components assigned distinct simple roots `λ ≠ μ`: each of
  `L_λ`, `L_μ` is a crossingless `1`-labelled unknot in the rank-one theory, whose complex is `R`
  in bidegree `(0, 0)` (its circle algebra `R[x]/(x)`, shift `{−1·(1 − 1)}`), and every other
  factor is the tensor unit. The summand is `R` in cochain degree `2`: each of the two positive
  crossings of the original diagram contributes `min(1, 1) − 0 = 1`, although neither factor sees a
  crossing.
- A knot colored `2` at `N = 4`, simple roots: `binom(4, 2) = 6` generators in degree `0`.
- `Σ = {λ₁, λ₁, λ₂, λ₂, λ₂}` at `N = 5` over `ℂ`, a `2`-labelled knot `K²`: the summands are
  `KhR_2(K²) ⊗ KhR_3(K⁰)`, `KhR_2(K¹) ⊗ KhR_3(K¹)` and `KhR_2(K⁰) ⊗ KhR_3(K²)`, where `K⁰` is the
  empty sublink and `KhR_3(K⁰) = KhR_2(K⁰) = ℂ` in bidegree `(0, 0)`; the first has rank one and the
  last is `KhR_3(K²)`, of rank `binom(3, 2) = 3` for the unknot (Rose–Wedrich, the second example
  after Theorem 1).

### 5.4 Generators under Reidemeister moves

For split separable `P` and `1`-labelled links, prove that the Reidemeister equivalences send `[v_c]`
to a unit multiple of `[v_{c'}]` for the corresponding coloring (§5.2). Prove the Frobenius
identities of the colored circles that govern the generators under saddles, births and deaths: on
`R[x]/(P)`, `Δ(e_λ) = ∏_{μ≠λ}(λ − μ)·e_λ ⊗ e_λ`, `e_λe_μ = 0` for `λ ≠ μ`, and
`ε(e_λ) = ∏_{μ≠λ}(λ − μ)⁻¹` (§1.3).

*Needs:* §§1.3, 3.1, 5.2–5.3.

**Checks.**
- `mΔ(e_λ) = ∏_{μ≠λ}(λ − μ)·e_λ`: `Δ(e_λ) = c_λ e_λ ⊗ e_λ` with `c_λ` the inverse of `ε(e_λ)`,
  since `(ε ⊗ id)Δ = id`. At `N = 2` this is `(α − β)`.

### Dependencies

Layers 1–4. Mathlib: Karoubi envelopes and additive
envelopes. Tau Ceti: crossing signs and components of codes.

## Layer 6: filtrations and spectral sequences

### 6.1 The quantum filtration

For a constant coefficient system `(k, φ)`, `⟦D⟧_φ` is the base change of the graded complex over
`k ⊗ Λ_N` along the evaluation `e_i ↦ φ(e_i)`. Prove that the quantum degrees define a decreasing
filtration by subcomplexes, finite in each cochain degree, whose associated graded complex is the
undeformed complex `⟦D⟧` over `k` at `P = xᴺ`; that the differential raises quantum degree only by
multiples of `2`, and only by multiples of `2N` when `P = xᴺ − c`; and that the Reidemeister
equivalences, the changes of variable with `a ∈ k`, the reduced theories and the action of `x` at
a mark are filtered, the Reidemeister equivalences being filtered homotopy
equivalences (Wu, *On the quantum filtration of the Khovanov–Rozansky cohomology*, Theorem 1.1, in
the matrix factorization model).

*Needs:* §§2.3, 3.2, 4.1–4.2.

### 6.2 The Lee–Gornik spectral sequence

Apply SpectralSequencesAndConvergence §5.1 to the filtration of §6.1 (Gornik, Theorem 1): the first page is
`KhR_N(D; k)` at `P = xᴺ`, the spectral sequence converges strongly to the associated graded of
`KhR_N(D; φ)` (SpectralSequencesAndConvergence §§3.4, 5.3), degenerates at a finite page, and every
page `E_k`, `k ≥ 1`, with its two gradings, is a link invariant (Wu, *On the quantum filtration*,
Theorem 1.2, with `E_1` the undeformed homology; Lewark,
*Rasmussen's spectral sequences and the sl_N-concordance invariants*, Propositions 2.3 and 2.4). For split separable `P` over a field, deduce from §5.3 that
`dim KhR_N^i(L; k) ≥` the number of colorings `c` whose generator `[v_c]` lies in cochain degree
`i`; in particular the
Khovanov–Rozansky homology of a `1`-labelled knot has dimension at least `N` in cochain degree `0`.
For every `P` the abutment is the associated graded of the deformed homology (Wu, *On the quantum
filtration*, Theorem 1.2, for every polynomial), whose underlying vector space §5.3 computes when
`P` splits and, if some root is repeated, satisfies the square-root hypothesis of §5.2.
At `N = 2` and `P = x² − 1` this is Lee's spectral sequence (Rasmussen, *Khovanov homology and the
slice genus*, Theorem 2.1 in §2.3).

*Needs:* §§5.3, 6.1; SpectralSequencesAndConvergence §§3.4, 5.1, 5.3; Tau Ceti
`CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.

**Checks.**
- For `P = xᴺ − 1` the differential `d_r` vanishes unless `2N ∣ r`, since the differential of
  `⟦D⟧_φ` changes the quantum degree by a nonnegative multiple of `2N` (§6.1). At `N = 2` this is
  Lee's `4 ∣ r`.

### 6.3 Reduced theories and generic deformations

For a knot `K`, `P` split separable over `ℂ` and a root `α`, prove that the reduced deformed
homology is one-dimensional and that there is a spectral sequence from reduced Khovanov–Rozansky
homology to its associated graded (Lewark–Lobb, *New quantum obstructions*, Theorem 2.4). Call
two polynomials of degree `N` over `ℂ` equivalent over `L` when the filtered complexes of `L`
they give are filtered homotopy equivalent, equivalently when their spectral sequences agree from
the first page on (their Definition 3.1 and Proposition 3.9), and equivalent when they are
equivalent over every link. Prove that for fixed `L` and `N` there are finitely many classes over
`L`, one of them Zariski-generic (their Theorem 3.7); that there are at least `N − 1` classes of
separable polynomials, already distinguished over the trefoil by the first page at which their
spectral sequences change; and that the Gornik polynomials `(x − γ)ᴺ − βᴺ` with `β ≠ 0` form one
class, which for `N > 2` is not generic (their Theorem 3.10 and Definition 3.5). At `N = 2` every
separable quadratic gives the same filtered homology (their Theorem 1.2).

*Needs:* §§4.2, 5.3, 6.1–6.2.

### Dependencies

Layers 2–5. SpectralSequencesAndConvergence §§3.4, 5.1, 5.3. Tau Ceti: filtered spectral sequences.

## Layer 7: filtration invariants of knots

Throughout this layer coefficients are `ℂ`, `N ≥ 2`, and knots carry the label `1`. The
concordance properties of the invariants defined here (slice-genus bounds, Lobb's homomorphisms
`s_N`, the comparison with Rasmussen's invariant, slice-torus invariants) need the cobordism maps
of the downstream GlNLinkHomologyFunctoriality roadmap and are proved there; the axioms of a
slice-torus invariant, their consequences and the Milnor conjecture they imply are
GeometricTopology §6.6's.

### 7.1 The filtration degrees of a knot

For `P` with simple roots and a knot `K`, write the filtration degrees of the `N`-dimensional
`KhR_N^0(K; P)` (§§5.3, 6.1) as `j_1(K) ≤ ⋯ ≤ j_N(K)` (Lewark–Lobb, *New quantum obstructions*,
the integers of Theorem 1.1, in the mirror convention there). Prove that they are knot invariants,
from the filtered homotopy equivalences of §§3.2, 6.1, and that
`j_r(m(K)) = −j_{N+1−r}(K)`, since the complex of the mirror is the dual complex (§4.1; their
Proposition 2.13, whose right-hand side is printed with index `n − i`).

*Needs:* §§3.2, 4.1, 5.3, 6.1.

**Checks.**
- The unknot: `j_r = 2r − N − 1`, that is `1 − N, 3 − N, …, N − 1`, the quantum degrees of
  `A_(1,N){−(N − 1)}`, and the mirror formula holds since the list is symmetric about `0`.

### 7.2 Reduced, colored and sloped filtration degrees

- *Reduced degrees.* For `P` with simple roots and a root `α`, define `s̃_{P,α}(K)` as the
  filtration degree of the one-dimensional reduced homology of §6.3 divided by `N − 1`, and prove
  that it is a knot invariant (§§4.2, 6.1). Lewark–Lobb (*New quantum obstructions*, Definition
  2.6) take `1/(2(N − 1))` times the degree for the mirror (Conventions 8), so that their invariant
  is `−1/2` times this one; with this normalization the unknot has `s̃_{P,α} = 0` and the
  right-handed trefoil `2`.
- *Colored degrees.* For a `1`-labelled knot with every strand recolored `m ∈ {1, …, N − 1}` and
  `P` with simple roots, define Wu's invariant `s_P^{(m)}(K)` from the average of the highest and
  lowest quantum filtration degrees of the `m`-colored knot (Wu, *Generic deformations*,
  Definition 1.13), and prove that it is a knot invariant (§§3.2, 6.1). It is Wu's invariant
  itself, with no change of sign (Checks below).
- *Sloped filtrations.* For the potential `xᴺ − xᴺ⁻¹`, define Lewark and Lobb's piecewise linear
  `ℷ_N(K) : [0, 1] → ℝ` (gimel) from the sloped filtrations of their Definitions 2.1–2.3
  (*Upsilon-like concordance invariants from sl_n knot cohomology*), taken on the complex of `K`
  with its quantum degree negated, and prove that it is a knot invariant (their Theorem 1.3). Their
  complex of `K` carries the negatives of this roadmap's quantum degrees of `K`, not of `m(K)`: `x`
  raises their quantum degree by `2`, and non-trivial positive knots have their homology in
  negative quantum degrees (their §1.3). So `ℷ_N` is their function of `K`.

*Needs:* §§3.2, 4.2, 6.1, 6.3, 7.1.

**Checks.**
- `ℷ_N` vanishes on the unknot and is `t ↦ t` on the left-handed trefoil, Lewark–Lobb's
  normalization (their §2); their filtrations taken on the complex of `m(K)` would give `t ↦ −t`
  there, the value on the right-handed trefoil.
- At `N = 2`, `m = 1` the right-handed trefoil has `j_1 = 1`, `j_2 = 3`, so `s_P^{(1)} = 2`; Wu's
  Theorems 1.17 and 1.18, with slice genus `1` and maximal self-linking number `1`, force his
  invariant to be `2` there as well, so no sign separates the two.

### Examples

- The unknot (§7.1); the reduced homology of the unknot at a simple root (§4.2).

### Dependencies

Layers 3–6.

## Scope and ownership

**This roadmap owns** gl(N) link homology for every rank `N` and every coefficient system: the
universal ring, its specializations and changes of variable, and the split decompositions of the
circle algebras over every ring with unit gaps, and the complexes over the foam disk categories
with their totalized planar insertion, Gaussian elimination and homology functors (Layer 1);
colored tangle diagrams, colored tangle complexes and their homology over `Λ_N` and every
specialization, with their Euler characteristic (Layer 2); their invariance up to homotopy, fork
slides and the fork-compatible normalization of crossing complexes with its conversion to the
normalization of §2.2 (Layer 3); symmetries, connected sums and reduced homology (Layer 4); idempotent colorings, the splitting
of complexes, the split deformation theorem (for a repeated root, under the square-root
hypothesis of §5.2) and the generalized Lee theorem with the behaviour of
its generators under Reidemeister moves (Layer 5); the quantum filtration, the Lee–Gornik spectral
sequence, reduced theories and generic deformations (Layer 6); and the filtration degrees `j_r` of
knots with their mirror symmetry, and the reduced, colored and sloped filtration invariants
`s̃_{P,α}`, `s_P^{(m)}` and `ℷ_N` as knot invariants (Layer 7). Every rank-two statement of this roadmap is the case `N = 2`
of a statement for every rank (§1.4).

**Already in the library and used by name.** Tau Ceti's oriented PD-codes, their components,
crossing signs, mirror images, reversals and Reidemeister equivalence; braid closures and the
HOMFLY polynomial of braid closures with its `sl(N)` specializations; filtered spectral sequences; knots in `S³`; the
monoidal structures on additive and idempotent completions; contractions and their special
three- and four-term cancellations.

**Owned elsewhere.**

- [Foams](../Foams/README.md) owns the gl(N) foam evaluation over `Λ_N`, state spaces,
  reconstruction and coefficient transport, the circle algebras `A_(a,N)`, the foam 2-category, its
  duality, the compiler and the disk categories. This roadmap evaluates nothing at the foam level.
- [LinkDiagrams](../LinkDiagrams/README.md) owns diagram carriers, the local planar calculus, the
  planar move relation and its dictionary, and the affine chart.
- [KhovanovHomology](../KhovanovHomology/README.md) owns formal complexes with totalized insertion
  and smooth-link invariance.
- [SpectralSequencesAndConvergence](../SpectralSequencesAndConvergence/README.md) owns spectral
  sequences of filtered complexes and their convergence.
- Cobordism maps, sign-fixed functoriality and every concordance statement about the invariants of
  Layer 7 (slice-genus bounds, Lobb's `s_N`, the comparison `s_2 = s`, slice-torus properties and
  the equivariant summand `S_N`) need maps of link cobordisms, which this roadmap does not
  construct; they are proved downstream (see Downstream consumers).

**Outside this roadmap, with the reason.**

- *Matrix factorization constructions* (Khovanov–Rozansky, *Matrix factorizations and link
  homology*; Krasner; Wu's colored and equivariant colored theories, *A colored sl(N)-homology for
  links in S³* and *Equivariant colored sl(N)-homology for links*) and their comparison with foams
  (Rose–Wedrich, Theorem 2; Mackaay–Vaz for `sl(3)`): this roadmap builds the theories on Foams'
  foams, which give integral and equivariant complexes directly; the results of the matrix
  factorization literature that it uses are stated and proved for the foam complexes.
- *Triply graded (HOMFLYPT) homology* (Khovanov–Rozansky, *Matrix factorizations and link homology
  II*) and Lewark's reduced–unreduced spectral sequence and linear independence results built on
  it (Lewark, Theorems 1–3): triply graded homology from Soergel bimodules is the SoergelBimodules
  roadmap's (its Layer 6); the Khovanov–Rozansky matrix factorization definition and Rasmussen's
  spectral sequences from it to `sl(N)` homology are outside that roadmap as well (its Scope and
  ownership), since the StablePeriodicCurved roadmap owns only `ℤ/2`-graded matrix factorizations
  (its Layer 7) and no roadmap owns the internally graded ones of a homogeneous potential that
  Khovanov–Rozansky's complexes are built from; Lewark's results, which are proved with
  Khovanov–Rozansky's matrix factorization complexes and Rasmussen's spectral sequences, are not
  targets here.
- *Lewark–Lobb's sliceness obstructions beyond slice-torus invariants and computer calculations*
  (their §§4–6), and the topological applications of `ℷ_N` (their Propositions 1.11–1.12): they rest
  on computations with specific knots.
- *Other types.* Webster constructs, for every simple complex Lie algebra `𝔤` and every labelling of
  link components by finite-dimensional representations, a bigraded link homology whose Euler
  characteristic is the Reshetikhin–Turaev invariant (Webster, *Knot invariants and higher
  representation theory*, Theorem A.1), from the categorified quantum group `𝒰(𝔤)` and his tensor
  product algebras, which the KLRAlgebras roadmap lists as subjects of their own roadmaps; the
  TensorProductAlgebrasAndKnotHomology roadmap is the place for Webster's theory, and its §9.3
  compares it with §2.3 above. In type A with fundamental labels Webster's theory, Cautis's
  (*Clasp technology to knot homology via the affine Grassmannian*) and therefore those of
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
  derives Lee's theorem from §5.3 at `N = 2`), §6.2 (the Lee–Gornik spectral sequence) and §7.1
  (the filtration degrees `j_r`).
- The GlNLinkHomologyFunctoriality roadmap consumes Conventions 2–6, §§1.1, 1.3 and 1.5 (the
  universal ring, split separable polynomials, the split decomposition of circle algebras, and the
  complexes over the foam disk categories with Gaussian elimination and homology functors, which its
  strict DG canopolis refines), §§2.1–2.3 and 3.1–3.2 (colored tangle diagrams, crossing complexes,
  tangle complexes, Reidemeister equivalences and invariance), §3.3 (the fork-compatible
  normalization of crossing complexes and its conversion to the Reidemeister-invariant one, which
  its §4.3 compares with the normalization it uses) and §§5.1–5.2 (idempotent colorings and the
  splitting of complexes), for its normalization of the Reidemeister equivalences and its
  computation of the scalars of movie moves. From its cobordism maps it proves the concordance
  properties of the invariants of Layer 7, consuming §§1.2, 1.4, 4.1–4.2, 5.3–5.4, 6.1–6.3 and
  Layer 7.
- The AnnularKhovanovHomology roadmap consumes §§2.2–2.3 and 3.1–3.2 (crossing and tangle
  complexes over `Λ_N`, colored homology, local Reidemeister equivalences and invariance) in its
  §§5.7–5.8.
- The KhovanovArcAlgebras roadmap consumes §§2.3 and 3.2 (tangle complexes over `Λ₂` and their
  invariance) in its §7.5.
- The TensorProductAlgebrasAndKnotHomology roadmap consumes Conventions and §§2.2–2.3, and in its
  §9.3 compares Webster's homology for `sl_n` with fundamental labels with `KhR_n(L; φ)` over `ℂ`
  at `P_φ = xⁿ`.
- The TwoKacMoodyAlgebras roadmap consumes §2.2 (crossing complexes over `Λ_N`), which its §5.3
  compares with the images of Rickard complexes, and §3.3 (the fork-compatible normalization and
  its conversion factor).
- The SkeinLasagnaModules roadmap consumes §1.1 (the universal ring and its specializations) and
  §6.1 (the quantum filtration) in its §§1.3–1.4.

## Exact supplier contracts

### From Mathlib

- *Algebra.* `MvPolynomial`, `MvPolynomial.eval₂Hom`, `MvPolynomial.esymmAlgEquiv`,
  `MvPolynomial.symmetricSubalgebra`, `Polynomial`, `Polynomial.Monic`, `AdjoinRoot`,
  `Ideal.quotientInfRingEquivPiQuotient`, `IsCoprime.pow`, `Lagrange.nodal`, `GradedRing`.
- *Categories and homological algebra.* `CategoryTheory.Mat_`, `CategoryTheory.Idempotents.Karoubi`,
  `CategoryTheory.Preadditive`, `CochainComplex`, `HomologicalComplex₂.total`,
  `HomologicalComplex.homology`, `HomotopyEquiv`, `HomotopyCategory`, `ModuleCat`,
  `ModuleCat.extendScalars`, `CategoryTheory.shiftFunctor`.

### From Tau Ceti

- *Diagrams.* `TauCeti.OrientedPDCode`, `TauCeti.PDCode.IsPlanar`, `TauCeti.OrientedPDCode.Component`,
  `TauCeti.OrientedPDCode.crossingSign`, `TauCeti.OrientedPDCode.ReidemeisterEquiv`,
  `TauCeti.OrientedPDCode.mirror`, `TauCeti.OrientedPDCode.reverse`, `TauCeti.BraidWord.closure`.
- *Polynomial invariants.* `TauCeti.KnotTheory.homflySpecialization`,
  `TauCeti.MarkovBraid.homfly`, `TauCeti.MarkovBraid.homfly_skein`.
- *Spectral sequences.* `CochainComplex.filtrationFunctor`, `CochainComplex.spectralSequence`.
- *Knots in `S³`.* `TauCeti.SmoothCircleEmbedding`, `TauCeti.finrank_euclideanSpace_fin_succ_fact`.
- *Envelopes and contractions.* `CategoryTheory.Mat_.instMonoidalCategory`,
  `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `TauCeti.Contraction`,
  `TauCeti.Contraction.homotopyEquiv`,
  `TauCeti.Contraction.ThreeTermCancellationData.toContraction`,
  `TauCeti.Contraction.FourTermCancellationData.toContraction`.

### From Foams

Conventions (the equivariant ring, normalization `σ = 1`, foam degree and shifts); §§0.7–0.8
(gl(N) labelling instances, Frobenius reconstruction and transport); §§1.1–1.2 (the Robert–Wagner
coloring formula and its unit normalization, for §5.2); §2.1 (state spaces); §§2.2–2.3 (zero-label erasure,
vanishing above the rank); §§2.6–2.8 (local relations, planar reduction, integral freeness); §2.10
(reconstruction, tensor products and specialization); §2.11 (the circle algebras `A_(a,N)` with
Schur bases, traces, Frobenius maps and coefficient change); Layer 3 (formal shifts); §4.1 (the
gl(N) foam monoidal 2-category); §5.1 (spatial duality); §§6.1–6.2 (elementary foams, zip and unzip, merge–split
adjunctions); §6.5 (relations as the kernel of compilation, for §5.2); §§7.1–7.3 (canopolis, planar operations and disk categories).

### From KhovanovHomology

§3.6 (formal complexes of diagrams with boundary and their totalized insertion, the pattern of
§1.5); §4.6 (smooth-link invariance).

### From LinkDiagrams

§§1.6, 1.8 (open models of tangle diagrams, the local planar calculus); §§1.9, 2.9 (the planar move
relation and its dictionary); §2.6 (generic presentations of labelled smooth links and the move
words comparing two of them); §3.3 (the affine chart).

### From SpectralSequencesAndConvergence

§3.4 (finite filtrations), §5.1 (the spectral sequence of a decreasingly filtered complex and its
functoriality), §5.3 (convergence).

### From DiagrammaticCoherence

§1.4 (the positive crossing, for Conventions 6 and §2.1).

### From KLRAlgebras

§0.2 (over every commutative ring, polynomials in `N` variables are a free module of rank `N!` over
the symmetric polynomials, for the `U(1)ᴺ`-equivariant ring of §1.1).

## References

- D. Bar-Natan, *Fast Khovanov homology computations*, J. Knot Theory Ramifications 16 (2007),
  243–255, cited in the numbering of arXiv:math/0606318v1: Lemma 4.2.
- J. Bodish, B. Elias, D. E. V. Rose, *Spin link homology*, arXiv:2407.00189.
- S. Cautis, *Clasp technology to knot homology via the affine Grassmannian*, Math. Ann. 363
  (2015), 1053–1115.
- S. Cautis, J. Kamnitzer, *Knot homology via derived categories of coherent sheaves II, sl(m)
  case*, Invent. Math. 174 (2008), 165–232.
- M. Ehrig, D. Tubbenhauer, P. Wedrich, *Functoriality of colored link homologies*, Proc. Lond.
  Math. Soc. 117 (2018), 996–1040, cited in the numbering of arXiv:1703.06691v2: Convention 3.1,
  Definitions 2.12, 2.13, 3.3, 3.7, Proposition 2.20, Lemmas 2.28, 2.31, 3.10, 3.13, 3.14, 3.15, Theorem 3.5, Remarks 3.6,
  3.8, Figure 6.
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
  (2014), 59–83, cited in the numbering of arXiv:1310.3100v3: Theorems 1, 2, 3, Propositions 2.3,
  2.4.
- L. Lewark, A. Lobb, *New quantum obstructions to sliceness*, Proc. Lond. Math. Soc. 112 (2016),
  81–114, cited in the numbering of arXiv:1501.07138v2: Theorems 1.1, 1.2, 2.4, 3.7, 3.10, 3.11,
  Definitions 2.3, 2.6, 3.1, 3.5, Propositions 2.13, 3.9.
- L. Lewark, A. Lobb, *Upsilon-like concordance invariants from sl_n knot cohomology*, Geom. Topol.
  23 (2019), 745–780, cited in the numbering of arXiv:1707.00891v2: Theorem 1.3, Propositions
  1.11, 1.12, Definitions 2.1–2.3, §§1.3, 2.
- Y. L. Liu, A. Mazel-Gee, D. Reutter, C. Stroppel, P. Wedrich, *A braided monoidal
  (∞,2)-category of Soergel bimodules*, cited in the numbering of arXiv:2401.02956v2:
  Definitions 2.2.3, 2.2.7.
- A. Lobb, *A slice genus lower bound from sl(n) Khovanov–Rozansky homology*, Adv. Math. 222
  (2009), 1220–1276, cited in the numbering of arXiv:math/0702393v2: Proposition 2.7.
- M. Mackaay, M. Stošić, P. Vaz, *sl(N)-link homology (N ≥ 4) using foams and the Kapustin–Li
  formula*, Geom. Topol. 13 (2009), 1075–1128, cited in the numbering of arXiv:0708.2228v3: §7.
- M. Mackaay, P. Vaz, *The foam and the matrix factorization sl3 link homologies are equivalent*,
  Algebr. Geom. Topol. 8 (2008), 309–342.
- M. Mackaay, B. Webster, *Categorified skew Howe duality and comparison of knot homologies*, Adv.
  Math. 330 (2018), 876–945, cited in the numbering of arXiv:1502.06011v1: Theorem A.
- V. Mazorchuk, C. Stroppel, *A combinatorial approach to functorial quantum sl(k) knot invariants*,
  Amer. J. Math. 131 (2009), 1679–1713.
- H. Queffelec, D. E. V. Rose, *The sl_n foam 2-category: a combinatorial formulation of
  Khovanov–Rozansky homology via categorical skew Howe duality*, Adv. Math. 302 (2016), 1251–1339,
  cited in the numbering of arXiv:1405.5920v1: Theorems 4.8, 4.12, Proposition 4.11, equations
  (4.1)–(4.2) (the journal
  version numbers these one lower: Ehrig–Tubbenhauer–Wedrich cite them as Theorems 4.7, 4.11 and
  Proposition 4.10).
- J. Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), 419–447, cited
  in the numbering of arXiv:math/0402131v1: Theorem 2.1 (§2.3).
- L.-H. Robert, E. Wagner, *A closed formula for the evaluation of sl_N-foams*, Quantum Topol. 11
  (2020), 411–487, cited in the numbering of arXiv:1702.04140v3: Theorem 3.30, Definitions 2.12, 4.5,
  Lemma 4.4, Propositions 4.2, 4.7, Corollary 4.3.
- D. E. V. Rose, P. Wedrich, *Deformations of colored sl(N) link homologies via foams*, Geom.
  Topol. 20 (2016), 3431–3517, cited in the numbering of arXiv:1501.02567v1: Theorems 1, 2 (§1.1)
  and the examples after Theorem 1, Theorem 13 (§3.3), Proposition 20 (§3.4), Lemmas 60, 61 (§5.1),
  Remark 63 and Theorem 65 (§5.2), Definition 66, Lemma 67 and Proposition 68 (§5.3).
- J. Sussan, *Category O and sl(k) link invariants*, arXiv:math/0701045.
- B. Webster, *Knot invariants and higher representation theory*, Mem. Amer. Math. Soc. 250 (2017),
  no. 1191, cited in the numbering of arXiv:1309.3796v3: Theorems A.1, A.2.
- H. Wu, *On the quantum filtration of the Khovanov–Rozansky cohomology*, Adv. Math. 221 (2009),
  54–139, cited in the numbering of arXiv:math/0612406v2: Theorems 1.1, 1.2.
- H. Wu, *Generic deformations of the colored sl(N)-homology for links*, Algebr. Geom. Topol. 11
  (2011), 2037–2106, cited in the numbering of arXiv:1011.2254v2: Theorems 1.2, 1.17, 1.18,
  Proposition 1.4, Definition 1.13, Corollary 1.5.
- H. Wu, *A colored sl(N)-homology for links in S³*, Dissertationes Math. 499 (2014).
- H. Wu, *Equivariant colored sl(N)-homology for links*, J. Knot Theory Ramifications 21 (2012),
  no. 2, 1250012.
