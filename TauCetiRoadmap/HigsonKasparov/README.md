# Roadmap: the Higson–Kasparov theorem: a-T-menable groups, the Bott–Dirac operator of a Hilbert space, and γ = 1

**Summary.** A second countable locally compact group G is *a-T-menable* when it acts continuously by affine isometries on a real Hilbert space H and the action is metrically proper: writing it as g·v = π(g)v + κ(g), with π an orthogonal representation and κ a 1-cocycle, ‖κ(g)‖ tends to infinity as g leaves every compact subset of G. Countable amenable groups and free groups are a-T-menable; for a countable discrete group a-T-menability is the Haagerup property, that the constant function 1 is a pointwise limit of normalized positive-definite functions vanishing at infinity; an infinite countable discrete group with property (T) is not a-T-menable.

For a separable real Hilbert space H the roadmap builds the C*-algebra A(H): the inductive limit, over the finite-dimensional affine subspaces V of H, of the graded tensor products A(V) = C₀(ℝ) ⊗̂ C₀(V₀ × V, End(Λ*V₀ ⊗ ℂ)), joined by Bott homomorphisms. It stands in for the functions vanishing at infinity on the tangent bundle of H, which do not exist when H is infinite-dimensional, and an affine isometric action of G on H acts on it. Its analytic companion is the Bott–Dirac operator of H, an unbounded operator on a Hilbert space of square-integrable differential forms on H whose kernel is spanned by a Gaussian. The headline theorems are these.

- *γ = 1.* Let G be a second countable locally compact group acting continuously and metrically properly by affine isometries on a separable real Hilbert space H. Then A(H) is a proper G-C*-algebra, and its dual-Dirac class b ∈ KK^G_1(ℂ, A(H)) and Dirac class d ∈ KK^G_1(A(H), ℂ) satisfy b ⊗_A(H) d = 1 in KK^G(ℂ, ℂ).
- *K-amenability.* Every second countable locally compact a-T-menable group G is K-amenable. Consequently, for every separable G-C*-algebra B the quotient map from the full crossed product B ⋊ G onto the reduced crossed product B ⋊_r G is a KK-equivalence, and the two have isomorphic K-groups.
- *The Baum–Connes conjecture with coefficients.* Let G be a second countable locally compact a-T-menable group, for instance a countable amenable group or a free group of countable rank. For every separable G-C*-algebra B the assembly maps from the topological K-theory RK^G_*(EG; B) to K_*(B ⋊ G) and to K_*(B ⋊_r G) are isomorphisms.

OperatorKTheory supplies the equivariant Kasparov groups KK^G with their product, descent and the Green–Julg theorem, and the asymptotic morphisms of separable C*-algebras; HilbertModules supplies Hilbert modules, Kasparov stabilization, regular operators and C₀(X)-algebras; OperatorAlgebraDynamics supplies full and reduced crossed products, induced algebras and Green's imprimitivity theorem; UnboundedOperators supplies self-adjoint operators and their functional calculus; FactorRigidity and AmenableGroups supply the Haagerup property and Reiter's condition for discrete groups.

Layer 1 treats affine isometric actions and a-T-menable groups, including the operators adapted to an action. Layers 2 and 3 build the Bott–Dirac operator, of a Euclidean space and then of a Hilbert space, with its functional calculus h ↦ h(B). Layer 4 develops proper G-C*-algebras: their crossed products, equivariant stabilization over them, and the equivariant Kasparov modules defined by their extensions. Layer 5 builds A(H) and proves that it is proper. Layer 6 makes asymptotic morphisms equivariant, and Layer 7 compares Kasparov classes with asymptotic morphisms, with a product formula over a proper middle algebra. Layer 8 constructs the continuous field of C*-algebras over [0, ∞) whose evaluation at 0 is the Dirac extension, and with it the Dirac class. Layer 9 proves γ = 1 and Layer 10 K-amenability. Layer 11 builds the universal proper space, topological K-theory with coefficients and the assembly maps, treats proper coefficient algebras and the Poincaré duality of the γ-element, and proves the Baum–Connes isomorphism.

## Conventions

1. **Groups.** G is a second countable, locally compact, Hausdorff topological group: `[Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G] [T2Space G] [SecondCountableTopology G]`, with a left Haar measure and its modular function Δ. "As g → ∞" means along `Filter.cocompact G`. In §§1.2–1.3, and where Layer 11 says so, Γ is a countable discrete group, `[Countable Γ] [DiscreteTopology Γ]`, for which `Filter.cocompact Γ` is the cofinite filter.
2. **Affine isometric actions.** H is a real Hilbert space, `[NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]`, separable where stated. An affine isometric action is a homomorphism `ρ : G →* (H ≃ᵃⁱ[ℝ] H)`. Its linear part π(g) is the linear isometry underlying ρ(g) (`AffineIsometryEquiv.linearIsometryEquiv`) and its cocycle is κ(g) = ρ(g)(0), so that ρ(g)v = π(g)v + κ(g) and κ(gh) = π(g)κ(h) + κ(g). The action is continuous when every orbit map g ↦ ρ(g)v is continuous. It is *metrically proper* when ‖κ(g)‖ → ∞ as g → ∞ (`IsMetricallyProper`), and G is *a-T-menable* when it has a continuous metrically proper affine isometric action on a separable real Hilbert space (`IsATMenable`).
3. **Subspaces and forms.** A finite-dimensional affine subspace V ⊆ H is a nonempty `AffineSubspace ℝ H` with finite-dimensional direction V₀; it is linear when it contains 0. For affine subspaces V' ⊆ V the complement of V' in V is the orthogonal complement W of V'₀ in V₀; every v ∈ V is uniquely v' + w with v' ∈ V' the orthogonal projection of v and w ∈ W. Λ*(V₀) ⊗ ℂ is the complexified exterior algebra with the inner product for which the wedge products of an orthonormal basis are orthonormal, graded by the parity of the degree. V carries the Lebesgue measure of its Euclidean structure.
4. **The scaling parameter.** α > 0 is a real parameter, fixed in Layers 2 and 3 and varying in Layer 8. For a linear subspace W of dimension m the Gaussian is ξ_W(w) = (πα)^(−m/4) exp(−‖w‖²/2α).
5. **C*-algebras and gradings.** C*-algebras are complex. A G-C*-algebra is a C*-algebra with a point-norm continuous action by *-automorphisms, `TauCeti.CStarAction G A`. Gradings, the spatial graded tensor product ⊗̂ with its Koszul signs, and the Clifford algebras Cl_n are those of OperatorKTheory §5.1. S = C₀(ℝ) is graded by even and odd functions, with the generators u(x) = e^(−x²) and v(x) = x e^(−x²). Σ = C₀(0, 1) is trivially graded and identified with C₀(0, ∞) by the increasing map t ↦ t/(1 − t); ΣA = Σ ⊗ A and Σ^k A = Σ(Σ^(k−1) A). The transposition ΣS → SΣ exchanges the tensor factors.
6. **Kasparov theory.** KK^G(A, B) is the equivariant Kasparov group of OperatorKTheory §7.1 and KK^G_1(A, B) = KK^G(A, B ⊗̂ Cl₁) as in OperatorKTheory §5.4; products are those of OperatorKTheory §§6.2 and 7.1, with the parity reduction pinned in OperatorKTheory §5.1. K^*_G(A) = KK^G_*(ℂ, A). The algebras of Layers 5 and 8 are built with their gradings; as arguments of Kasparov groups in Layers 7 to 11 the algebras A(H), Ã(H), S and SΣ are regarded as trivially graded, the same C*-algebras with the trivial grading. The projection and unitary pictures of §7.1 represent KK^G_1(A, B) and KK^G(A, B) for trivially graded A and B.
7. **Orientation of the Dirac class.** The Dirac class is first constructed in KK^G_1(A(H), SΣ); it is carried to KK^G_1(A(H), ℂ) by the product with the KK-equivalence ω ∈ KK(SΣ, ℂ), for the trivial action of G, fixed in §9.3 by the case H = 0. Every other comparison map of §§7.1–7.4 is fixed by the formulas given there.

## Layer 1: affine isometric actions and a-T-menable groups

### 1.1 Affine isometric actions, cocycles and metric properness

Decompose an affine isometric action ρ into its linear part π and cocycle κ as in Conventions, and prove the following.

- The pair (π, κ) determines ρ; π is a homomorphism into the orthogonal group of H and κ satisfies κ(gh) = π(g)κ(h) + κ(g); conversely an orthogonal representation with such a cocycle defines an affine isometric action.
- ρ is continuous exactly when π is strongly continuous and κ is continuous, and then (g, v) ↦ ρ(g)v is jointly continuous.
- For a continuous ρ the following are equivalent: ‖κ(g)‖ → ∞ as g → ∞; ‖ρ(g)v‖ → ∞ for some v ∈ H; ‖ρ(g)v‖ → ∞ for every v ∈ H; for every bounded B ⊆ H the set {g : ρ(g)B ∩ B ≠ ∅} is relatively compact (Higson–Kasparov, p. 24 and Definition 4.8, p. 41).
- The function ψ(g) = ‖κ(g)‖² is continuous and conditionally negative definite: Σ_(i,j) c_i c_j ψ(g_i⁻¹ g_j) ≤ 0 for real c_i with Σ c_i = 0.
- The closed affine span of the orbit of 0 is invariant and, when G is second countable, separable, and the restricted action is metrically proper when ρ is; adding a summand with any orthogonal representation and zero cocycle preserves metric properness. So a-T-menability is witnessed on a separable infinite-dimensional Hilbert space.
- Closed subgroups and finite products of a-T-menable groups are a-T-menable, by restriction (the cocompact filter of a closed subgroup maps into that of G) and by orthogonal sums; compact groups are a-T-menable, the cocompact filter of a compact group being ⊥.
- The linear homotopy ρ_s(g)v = π(g)v + sκ(g), s ∈ [0, 1], is a continuous family of affine isometric actions joining ρ at s = 1 to its linear part at s = 0 (Higson–Kasparov, proof of Theorem 6.10, p. 57).
- For a discrete group the relatively compact sets of the fourth form are the finite ones, so metric properness of ρ is metric properness of the isometric action on the metric space H in the sense of CoarseGeometryOfGroupsDictionary §2.2 (`IsMetricallyProperAction G H`); `IsMetricallyProper` extends that notion to affine isometric actions of locally compact groups.

*Needs:* CoarseGeometryOfGroupsDictionary §2.2; Mathlib `AffineIsometryEquiv`, `AffineIsometryEquiv.linearIsometryEquiv`, `Filter.cocompact`, `InnerProductSpace`.

**Checks.**
- ℤ acting on ℝ by n·x = x + n has κ(n) = n and is metrically proper; ℤ acting on ℝ² by powers of an irrational rotation about the origin has κ = 0 and is not.
- A linear action of a noncompact group is never metrically proper, since κ = 0 is bounded: the linear homotopy leaves the metrically proper actions at s = 0.

### 1.2 The Haagerup property of countable discrete groups

Prove that a countable discrete group Γ is a-T-menable exactly when it has the Haagerup property `TauCeti.HasHaagerupProperty` (`isATMenable_iff_hasHaagerupProperty`; Higson–Kasparov, p. 24).

- From an action to the property: for t > 0, φ_t(γ) = exp(−t‖κ(γ)‖²) is positive definite by Schoenberg's theorem (FactorRigidity §4.1) applied to the conditionally negative definite ψ of §1.1, vanishes at infinity by metric properness, takes the value 1 at the identity, and tends to 1 pointwise as t → 0.
- From the property to an action: take positive-definite φ_n vanishing at infinity with φ_n(e) = 1 and |φ_n − 1| < 2^(−n) on the n-th set of an exhaustion of Γ by finite sets. Then ψ = Σ_n (1 − Re φ_n) converges pointwise, is conditionally negative definite with ψ(e) = 0 and ψ(γ⁻¹) = ψ(γ), and is proper: 1 − Re φ_n ≥ 1/2 off a finite set, so ψ ≥ N/2 off a finite set for every N. On the finitely supported real functions of sum zero the form ⟨f, f'⟩ = −½ Σ_(x,y) f(x) f'(y) ψ(x⁻¹y) is positive semidefinite; its completion is a separable real Hilbert space on which Γ acts by left translation, and κ(γ) = δ_γ − δ_e is a cocycle with ‖κ(γ)‖² = ψ(γ). The action is metrically proper.
- Consequences: finite groups, free groups of countable rank (`TauCeti.hasHaagerupProperty_freeGroup`) and countable groups amenable for the discrete topology (`TauCeti.hasHaagerupProperty_of_amenable`) are a-T-menable, and an infinite group with property (T) is not (`TauCeti.not_hasHaagerupProperty_of_relativePropertyT_top`).

*Needs:* §1.1; FactorRigidity §4.1.

**Checks.**
- For Γ = ℤ the construction from ψ(n) = n² returns the translation action of §1.1: ‖δ_n − δ_0‖² = −½(ψ(0) − ψ(n) − ψ(−n) + ψ(0)) = n².
- ψ = 0 is conditionally negative definite and gives the zero action, which is not metrically proper: the properness of ψ, not its conditional negativity, gives metric properness.

### 1.3 An explicit action of a countable amenable group

Construct, for a countable discrete group Γ that is amenable for the discrete topology (`TauCeti.Amenable`), an explicit metrically proper affine isometric action on ℓ²(ℕ × Γ, ℝ) (Higson–Kasparov, Corollary 9.2 and its proof, p. 72, which cites Bekka, Cherix and Valette). That such a group is a-T-menable also follows from §1.2 and `TauCeti.hasHaagerupProperty_of_amenable`; the construction here gives the action itself from Reiter functions, with no positive-definite functions. Choose an exhaustion F₁ ⊆ F₂ ⊆ … of Γ by finite sets and, by Reiter's condition (AmenableGroups §5.2, `TauCeti.amenable_iff_exists_sum_tsum_abs_sub_lt`), finitely supported probability functions p_n with Σ_(γ ∈ F_n) ‖L_γ p_n − p_n‖₁ < 4^(−n). Put ξ_n = √p_n ∈ ℓ²(Γ, ℝ); then ‖λ(γ)ξ_n − ξ_n‖₂² ≤ ‖L_γ p_n − p_n‖₁, from |√a − √b|² ≤ |a − b|. On ℓ²(ℕ × Γ, ℝ), with the left regular representation in the second variable, κ(γ) = (n(λ(γ)ξ_n − ξ_n))_n converges, because γ ∈ F_n for large n and Σ n² 4^(−n) < ∞, and it is a cocycle. If γ lies outside the finite set S_n = (supp p_n)(supp p_n)⁻¹, then λ(γ)ξ_n ⊥ ξ_n and ‖λ(γ)ξ_n − ξ_n‖² = 2; so ‖κ(γ)‖² ≥ 2N² off S₁ ∪ … ∪ S_N, and the action is metrically proper.

*Needs:* §1.1; AmenableGroups §5.2.

**Checks.**
- For Γ = ℤ the uniform probabilities on {0, …, k_n − 1} with k_n large are Reiter functions, S_n = {−k_n + 1, …, k_n − 1}, and each coordinate of κ is bounded while κ is not.
- The free group on two generators is a-T-menable by §1.2 and not amenable, so the class of §1.3 is strictly smaller.

### 1.4 Operators adapted to an affine action

Let G act continuously by affine isometries on a separable real Hilbert space H. Prove that there is a positive self-adjoint operator h on H with compact resolvent such that κ(g) ∈ dom h and π(g)h − hπ(g) is bounded on dom h for every g ∈ G; then dom h is invariant under the action (Higson–Kasparov, Lemma 5.7, p. 49). Such an h is *adapted* to the action. Route: take finite-dimensional subspaces V₁ ⊆ V₂ ⊆ … with dense union and compact sets K₁ ⊆ K₂ ⊆ … exhausting G; pass to a subsequence with orthogonal projections P_j such that ‖(1 − P_j)κ(g)‖ ≤ 2^(−j) and ‖(1 − P_(j+1))π(g)P_j‖ ≤ 2^(−j) for g ∈ K_j, possible because κ(K_j) is compact and π(K_j) applied to the unit ball of the range of P_j is compact; and put h = Σ_(j ≥ 0) (1 − P_j) with P₀ = 0. With Q_j = P_j − P_(j−1), h acts by j on the range of Q_j, and hπ(g) − π(g)h = Σ_(k > j) (k − j)(Q_k π(g) Q_j − Q_j π(g) Q_k) is bounded by the two estimates, treating k = j + 1 and k > j + 1 separately.

*Needs:* §1.1; UnboundedOperators UO-A01–UO-A03.

**Checks.**
- On a finite-dimensional H the identity is adapted to every action; on an infinite-dimensional H neither 0 nor the identity is, their resolvents not being compact.

### Examples

- ℤⁿ acting on ℝⁿ by translations is metrically proper; for a finite group F of automorphisms of ℤⁿ preserving the standard inner product, such as the signed permutations, ℤⁿ ⋊ F acts on ℝⁿ by affine isometries, metrically properly.
- Free groups of countable rank and countable amenable groups are a-T-menable, by §1.2 and §1.3.

### Dependencies

Mathlib affine isometries and inner product spaces; CoarseGeometryOfGroupsDictionary §2.2; FactorRigidity §4.1; AmenableGroups §5.2; UnboundedOperators UO-A01–UO-A03.

## Layer 2: exterior algebras and the Bott–Dirac operator of a Euclidean space

### 2.1 Exterior algebras, Clifford operators and the algebra L(V)

For a finite-dimensional real inner product space W, construct the Hilbert space Λ*(W) ⊗ ℂ of Conventions 3 and, for w ∈ W, the exterior multiplication ext(w), its adjoint int(w), and the Clifford operators c(w) = ext(w) + int(w) and c̄(w) = ext(w) − int(w) (Higson–Kasparov, Definition 2.4, p. 28). Prove the following.

- c(w) is odd and self-adjoint, c̄(w) is odd and skew-adjoint, and c(w)c(w') + c(w')c(w) = 2⟨w, w'⟩, c̄(w)c̄(w') + c̄(w')c̄(w) = −2⟨w, w'⟩ and c(w)c̄(w') + c̄(w')c(w) = 0.
- The graded algebra L(W) = End(Λ*(W) ⊗ ℂ) is generated by the c(w) and c̄(w) and is isomorphic as a graded algebra to the complex Clifford algebra of W ⊕ W; Cliff(W) ⊆ L(W) is the subalgebra generated by the c(w) (Higson–Kasparov, Definitions 4.1–4.2, p. 38).
- For an orthogonal decomposition W = W₁ ⊕ W₂, ω₁ ⊗ ω₂ ↦ ω₁ ∧ ω₂ is a unitary Λ*(W₁) ⊗̂ Λ*(W₂) ≅ Λ*(W) of graded Hilbert spaces carrying c(w₁ + w₂) to c(w₁) ⊗̂ 1 + 1 ⊗̂ c(w₂), and likewise c̄, so that L(W) ≅ L(W₁) ⊗̂ L(W₂).
- A linear isometry u : W → W' induces a unitary Λ(u) with Λ(u)c(w)Λ(u)⁻¹ = c(uw) and Λ(u)c̄(w)Λ(u)⁻¹ = c̄(uw).

*Needs:* Mathlib `ExteriorAlgebra`, `CliffordAlgebra`; OperatorKTheory §5.1.

**Checks.**
- For W = ℝ with unit vector e, in the basis (1, e), c(e) = [[0, 1], [1, 0]] and c̄(e) = [[0, −1], [1, 0]]; c(e)² = 1, c̄(e)² = −1 and c(e)c̄(e) = diag(1, −1) = −c̄(e)c(e).
- For dim W = m, L(W) has dimension 4^m and Cliff(W) dimension 2^m: the operators c(w) alone do not generate L(W) when m ≥ 1.

### 2.2 Square-integrable forms on Euclidean affine spaces

For a finite-dimensional affine subspace V ⊆ H define the graded Hilbert space H(V) = L²(V, Λ*(V₀) ⊗ ℂ) and its dense graded subspace s(V) of Schwartz forms (Higson–Kasparov, Definitions 2.1 and 2.5, pp. 27–28). For affine subspaces V' ⊆ V with complement W, define the isometry H(V') → H(V) sending f to the form v' + w ↦ f(v') ξ_W(w), through Λ*(V₀) ≅ Λ*(V'₀) ⊗̂ Λ*(W) (Higson–Kasparov, Definition 2.1(iii), p. 27). Prove the following.

- ξ_W is a unit vector of degree zero; the isometries carry s(V') into s(V), are transitive for V'' ⊆ V' ⊆ V, and identify H(V) with H(W) ⊗̂ H(V').
- An affine isometry u from V onto uV induces the unitary f ↦ Λ(u₀) ∘ f ∘ u⁻¹ from H(V) to H(uV), compatibly with the isometries of inclusions, since u carries complements to complements and Gaussians to Gaussians.

*Needs:* §2.1; Mathlib `MeasureTheory.Lp`, `SchwartzMap`, `AffineSubspace`, `EuclideanGeometry.orthogonalProjection`.

**Checks.**
- ∫ (πα)^(−m/2) exp(−‖w‖²/α) dw = 1 over ℝ^m, so ξ_W is a unit vector; with any other power of πα the embeddings would not be isometric for m ≥ 1.
- For V' a point p the isometry sends the scalar c ∈ H({p}) = ℂ to c ξ_(V₀)(· − p).

### 2.3 The Bott–Dirac operator of a Euclidean space

For a finite-dimensional linear subspace W with orthonormal basis w₁, …, w_m and dual coordinates x₁, …, x_m, define the Bott–Dirac operator B_W = Σ_i (α c̄(w_i) ∂/∂x_i + c(w_i) x_i) on s(W) (Higson–Kasparov, Definition 2.6, p. 28). Prove the following.

- B_W does not depend on the basis, is odd and symmetric on s(W), and B_W² = Σ_i (−α² ∂²/∂x_i² + x_i²) + 2αN − αm, where N multiplies a form of degree k by k.
- The Hermite functions p_n(x) e^(−x²/2α), p_n of degree n, form an orthonormal basis of L²(ℝ) of eigenfunctions of −α² d²/dx² + x² with eigenvalues (2n + 1)α (Higson–Kasparov, p. 29). Hence s(W) contains orthonormal bases of eigenvectors of B_W² in both degrees, the eigenvalues are 0, 2α, 4α, … with finite multiplicities, and 0 occurs only in degree zero, with eigenvector ξ_W.
- B_W is essentially self-adjoint on s(W), has compact resolvent and has graded index one.
- For an orthogonal decomposition W = W₁ ⊕ … ⊕ W_j, B_W = B_(W₁) + … + B_(W_j) on s(W), the summands anticommute, and B_W² = Σ B_(W_i)².
- For W₁ ⊆ W the isometry s(W₁) → s(W) of §2.2 intertwines B_(W₁) with B_W (Higson–Kasparov, Lemma 2.7, p. 30), because the Bott–Dirac operator of the complement annihilates its Gaussian.

*Needs:* §2.2; UnboundedOperators UO-A01–UO-A03, UO-E01 and UO-F01; Mathlib `Polynomial.hermite`.

**Checks.**
- For W = ℝ, in the degree decomposition H(ℝ) = L²(ℝ) ⊕ L²(ℝ)e, B = [[0, x − α d/dx], [x + α d/dx, 0]]. Its even kernel is spanned by e^(−x²/2α), and its odd kernel is zero because the solutions of (x − α d/dx)g = 0 are the multiples of e^(x²/2α); the index is 1, not −1.
- B² is −α² d²/dx² + x² − α on even forms and −α² d²/dx² + x² + α on odd forms: the term 2αN − αm is what makes 0 an eigenvalue in degree zero only.

### Examples

- For W = ℝ², B_W² = −α²Δ + ‖x‖² + 2αN − 2α has kernel spanned by ξ_W, and its smallest nonzero eigenvalue 2α has multiplicity four: the even eigenvectors x₁ξ_W and x₂ξ_W and the odd eigenvectors dx₁ ξ_W and dx₂ ξ_W.

### Dependencies

Mathlib exterior and Clifford algebras, L² spaces, Schwartz maps and Hermite polynomials; OperatorKTheory §5.1; UnboundedOperators UO-A01–UO-A03, UO-E01 and UO-F01.

## Layer 3: the Bott–Dirac operator of a Hilbert space

### 3.1 Square-integrable forms on a Hilbert space

For a separable real Hilbert space H define H(H) = H_α(H), the Hilbert-space inductive limit of the H(V) over the directed set of finite-dimensional affine subspaces of H with the isometries of §2.2, and the unit vector ξ_H represented by every ξ_W, W linear (Higson–Kasparov, Definition 2.2, p. 28). Prove the following.

- For a dense linear subspace H' ⊆ H the limit over the subspaces of H' maps unitarily onto H(H); for an increasing sequence V₁ ⊆ V₂ ⊆ … of finite-dimensional affine subspaces with dense union, lim H(V_n) → H(H) is unitary (Higson–Kasparov, Lemma 2.3, p. 28).
- For a finite-dimensional affine V ⊆ H with V^⊥ the orthogonal complement of V₀ in H, H(H) ≅ H(V^⊥) ⊗̂ H(V) (Higson–Kasparov, p. 46).
- Affine isometries of H act on H(H) by the unitaries of §2.2; for a continuous affine isometric action of G this is a strongly continuous unitary representation, which fixes ξ_H when the action is linear.

*Needs:* §2.2; Mathlib `MeasureTheory.Lp`.

**Checks.**
- For H = 0, H(H) = ℂ and ξ_H = 1.
- Translation by a ∈ H moves ξ_H to a unit vector with inner product exp(−‖a‖²/4α) with ξ_H: translations do not fix ξ_H.

### 3.2 The Bott–Dirac operator B

Let s(H) be the algebraic inductive limit of the s(W) over the finite-dimensional linear subspaces W, and define B on s(H) by Bf = B_W f for f ∈ s(W) (Higson–Kasparov, Definition 2.8, p. 30). Prove the following.

- B is well defined by §2.3 and symmetric; s(H) contains an orthonormal basis of H(H) of eigenvectors of B; the kernel of B is spanned by ξ_H, and the smallest nonzero eigenvalue of B² is 2α.
- B is essentially self-adjoint on s(H), and on lim s(V_j) for linear V₁ ⊆ V₂ ⊆ … with dense union, where B = Σ_j B_(W_j) with W_j = V_j ⊖ V_(j−1), and, for an orthonormal basis (w_i), B = Σ_i (α c̄(w_i) ∂/∂x_i + c(w_i) x_i), the sums being finite on each vector.
- B commutes with the unitaries of linear isometries of H.

*Needs:* §§2.3 and 3.1; UnboundedOperators UO-A01–UO-A03 and UO-E01.

**Checks.**
- For infinite-dimensional H the eigenvalue 2α has infinite multiplicity, one eigenvector for each vector of an orthonormal basis, so the resolvent of B is not compact.

### 3.3 The functional calculus h ↦ h(B)

For a self-adjoint operator h on H with an orthogonal decomposition H = W₁ ⊕ W₂ ⊕ … into eigenspaces with eigenvalues λ_j, define h(B) = λ₁B_(W₁) + λ₂B_(W₂) + … on lim s(W₁ ⊕ … ⊕ W_j) (Higson–Kasparov, Definition 3.1, p. 32). For a general self-adjoint h with domain H_h, define h(B) on s(H_h), the inductive limit of the s(W) over finite-dimensional W ⊆ H_h, by h(B_W) = Σ_i (α c̄(hw_i) ∂/∂x_i + c(hw_i) x_i) with values in s(H) (Higson–Kasparov, Definitions 3.4–3.5, p. 34). Prove the following.

- h(B) is well defined and symmetric, agrees with the first definition when h is diagonalizable (Higson–Kasparov, Lemma 3.6, p. 34), and 1(B) = B.
- For diagonalizable h, h(B) is essentially self-adjoint, and it has compact resolvent when h has compact resolvent and 0 is not an eigenvalue of h (Higson–Kasparov, Lemma 3.2, p. 32, where the second hypothesis is implicit: every operator to which the lemma is applied satisfies h² ≥ 1). The eigenvalues of h(B)² are the finite sums Σ_j λ_j² · 2αk_j, k_j ∈ ℕ; there are only finitely many of them, counted with multiplicity, below each finite bound, which is compact resolvent of h(B), exactly when the eigenspaces are finite-dimensional, |λ_j| → ∞ and no λ_j is 0.
- If h has compact resolvent and h² ≥ 1, the self-adjoint domain of h(B) lies in that of B and ‖h(B)ξ‖ ≥ ‖Bξ‖ on it (Higson–Kasparov, Lemma 3.3, p. 33).
- For bounded h, ‖h(B)ξ‖ ≤ ‖h‖‖Bξ‖ on s(H) (Higson–Kasparov, Lemma 3.7, p. 35). The map h ↦ h(B) is linear on s(H_h), so if h₁ − h₂ is bounded then h₁(B) − h₂(B) = (h₁ − h₂)(B) there and ‖h₁(B)ξ − h₂(B)ξ‖ ≤ ‖h₁ − h₂‖‖Bξ‖ for ξ ∈ s(H_h) (Higson–Kasparov, Lemma 3.8, p. 35, which assumes also h₁², h₂² ≥ 1, a hypothesis that this inequality does not use).

*Needs:* §3.2; UnboundedOperators UO-A01–UO-A03 and UO-E01.

**Checks.**
- For h = λ·1, h(B) = λB. For h the orthogonal projection onto an infinite-dimensional closed subspace W₁ with infinite-dimensional complement, h(B) is the Bott–Dirac operator of W₁ acting on the first factor of H(H) ≅ H(W₁) ⊗̂ H(W₁^⊥), and its kernel ξ_(W₁) ⊗ H(W₁^⊥) is infinite-dimensional.
- Finite multiplicity of each eigenvalue does not give compact resolvent: for α = 1/2 and h e_j = √(1 + τ^j) e_j on ℓ²(ℕ, ℝ) with τ ∈ (0, 1) transcendental, distinct occupation vectors have distinct energies Σ_j k_j(1 + τ^j), so every eigenvalue of h(B)² has finite multiplicity, while the eigenvalues 1 + τ^j accumulate at 1.
- Injectivity of h is needed for compact resolvent: for H = ℝ, h = 0 has compact resolvent, while h(B) = 0 on the infinite-dimensional H(ℝ); for h = diag(0, 1, 2, …) on ℓ²(ℕ, ℝ) the kernel of h(B) contains H(ℝe₀) ⊗ ξ, ξ the Gaussian of the other coordinates.

### 3.4 Small-parameter estimates and asymptotic equivariance

Let h₁, h₂ be positive self-adjoint operators with compact resolvent differing by a bounded operator, put h_(i,α) = 1 + αh_i and B_(i,α) = h_(i,α)(B) on H_α(H). Prove that ‖f(B_(1,α)) − f(B_(2,α))‖ → 0 as α → 0 for every f ∈ C₀(ℝ), and that sup_(s > 0) ‖f(s⁻¹B_(1,α)) − f(s⁻¹B_(2,α))‖ → 0 as α → 0 (Higson–Kasparov, Lemmas 3.9–3.10, pp. 35–36). If G acts by linear isometries and h is positive with π(g)hπ(g)⁻¹ − h bounded for every g, prove that ‖f(B_α) − g(f(B_α))‖ → 0 as α → 0 for all g ∈ G and f ∈ C₀(ℝ), where B_α = h_α(B) (Higson–Kasparov, Proposition 3.11, p. 37).

*Needs:* §3.3; UnboundedOperators UO-A01–UO-A03.

**Checks.**
- If h commutes with every π(g), then f(B_α) is invariant for every α; the asymptotic statement is needed only when the commutators are nonzero.

### Examples

- For H = ℓ²(ℕ, ℝ) and h the diagonal operator with entries 1, 2, 3, …, h(B) = Σ_n n B_(ℝe_n) has compact resolvent while B does not.

### Dependencies

Layer 2; UnboundedOperators UO-A01–UO-A03 and UO-E01; Mathlib L² spaces.

## Layer 4: proper G-C*-algebras

### 4.1 Proper G-spaces, cutoff functions and proper algebras

A proper G-space is a second countable locally compact Hausdorff space X with a continuous action of G for which (g, x) ↦ (gx, x) is a proper map (Mathlib `ProperSMul`). A cutoff function is a continuous c : X → [0, ∞) whose support meets the saturation GK of every compact K ⊆ X in a compact set and with ∫_G c(g⁻¹x) dg = 1 for every x (Kasparov–Skandalis, p. 175; Guentner–Higson–Trout, Definition 9.1). A G-C*-algebra A is proper over X when it is a G-C₀(X)-algebra, an equivariant nondegenerate *-homomorphism C₀(X) → ZM(A) being given (HilbertModules §5.1), for a proper G-space X (Higson–Kasparov, p. 41; Kasparov–Skandalis, Definition 5.6, p. 181; Guentner–Higson–Trout, Definition 8.2). Prove the following.

- Every proper G-space has a cutoff function, and any two are joined by the segment between them. For a discrete group Γ, with counting measure, the cutoff functions of a proper Γ-space are the continuous functions satisfying `TauCeti.MulAction.IsCutoff`, the two finiteness conditions being equivalent for proper actions, and `TauCeti.MulAction.isCutoff_div_finsum` applied to a continuous β constructs them, the quotient being continuous because the sum of translates is locally finite; the predicate itself does not ask for continuity. The notion here extends this one to locally compact groups.
- C₀(X) is proper over X; if A is proper over X, so is the ideal C₀(U)A for every invariant open U ⊆ X, and so is the spatial tensor product A ⊗ B with the diagonal action for every G-C*-algebra B.
- If G = Γ is discrete, every point of a proper Γ-space X has an invariant open neighbourhood Γ-homeomorphic to Γ ×_F U for its finite stabilizer F and an F-invariant open U, and such a neighbourhood admits an equivariant map to Γ/F.

*Needs:* HilbertModules §5.1; Mathlib `ProperSMul`, `ZeroAtInftyContinuousMap`.

**Checks.**
- G acting on itself by left translation is proper; substituting h = g⁻¹x, its cutoff functions are the nonnegative continuous compactly supported c with ∫_G c(h) Δ(h)⁻¹ dh = 1, integral one for the right Haar measure, which for a non-unimodular group such as the ax + b group is not integral one for the left Haar measure. G acting trivially on a point is proper exactly when G is compact.
- Continuity is part of the definition: for ℤ/2 acting on ℝ by x ↦ −x, the function equal to 1 on (0, ∞), 1/2 at 0 and 0 on (−∞, 0) satisfies `TauCeti.MulAction.IsCutoff`, but it is not a cutoff function in the sense of §4.1.

### 4.2 Crossed products of proper algebras

Let A be proper over X with cutoff function c. Prove that for every nondegenerate covariant representation (φ, U) of (A, G) on a Hilbert space K the map W : K → L²(G, K), (Wξ)(g) = φ̃((g·c)^(1/2))ξ, where φ̃ extends φ to multipliers and (g·c)(x) = c(g⁻¹x), is an isometry intertwining U with λ ⊗ U and φ with φ ⊗ 1. Since (φ ⊗ 1, λ ⊗ U) is unitarily equivalent to the regular representation induced from φ by (Tf)(g) = U_g* f(g), every covariant representation is contained in a regular one. Hence the quotient map A ⋊ G → A ⋊_r G of OperatorAlgebraDynamics D2 is an isomorphism, and U is weakly contained in the left regular representation of G (Guentner–Higson–Trout, Proposition 15.2 and its proof; Kasparov–Skandalis, p. 184).

*Needs:* §4.1; OperatorAlgebraDynamics D1 and D2.

**Checks.**
- For a compact group acting trivially on A = ℂ, the constant 1/μ(G), μ the Haar measure, is a cutoff function and W embeds K into L²(G, K) as the functions constant in g; the trivial representation is then contained in λ ⊗ U, as it must be for compact G.
- For G = ℤ acting trivially on a point the algebra ℂ is not proper, and indeed C*(ℤ) = C(𝕋) → C*_r(ℤ) is an isomorphism while the trivial representation is weakly contained in λ without being contained in it: §4.2 gives containment, which needs properness.

### 4.3 Equivariant stabilization over proper algebras

Let A be proper over X and E a countably generated G-Hilbert A-module. Prove that E ⊕ (⊕_(n ∈ ℕ) L²(G, A)) ≅ ⊕_(n ∈ ℕ) L²(G, A) as G-Hilbert A-modules (Kasparov–Skandalis, Proposition 5.5, p. 180; Higson–Kasparov, p. 65). Route: e ↦ (g ↦ (g·c)^(1/2) e) embeds E equivariantly and isometrically as a direct summand of L²(G, E); the infinite sum trick gives E ⊕ (⊕ L²(G, E)) ≅ ⊕ L²(G, E); Kasparov stabilization without group action (HilbertModules §4.2) gives L²(G, E) ⊕ (⊕ L²(G, A)) ≅ ⊕ L²(G, A). Consequently every class of K^*_G(A) is represented on the module A ⊗ H_G, H_G = ⊕_(n ∈ ℕ) L²(G).

*Needs:* §4.1; HilbertModules §§4.1–4.2; OperatorKTheory §7.1.

**Checks.**
- For trivial G the statement is Kasparov's stabilization theorem E ⊕ H_A ≅ H_A.

### 4.4 Equivariant Kasparov modules from extensions of proper algebras

Let A be a separable G-C*-algebra proper over X, E₀ a countably generated G-Hilbert module over a C*-algebra D with the trivial action, and 0 → K(E₀) → F → A → 0 an equivariant extension whose Busby map ψ₀ : A → L(E₀)/K(E₀) has a completely positive lifting, not necessarily equivariant. Prove that there are a countably generated G-Hilbert D-module E₁, a covariant representation φ₁ : A → L(E₁) and a self-adjoint P ∈ L(E₁) such that φ₁(a)(P² − P), φ₁(a)(g(P) − P) and φ₁(a)P − Pφ₁(a) are compact for all a ∈ A and g ∈ G, g ↦ φ₁(a)(g(P) − P) is norm continuous, and a ↦ Pφ₁(a) modulo K(E₁) is homotopic to ψ₀ through a G-Hilbert module over D[0, 1] (Higson–Kasparov, Theorem 8.1, p. 67). The triple defines a class in KK^G_1(A, D) by the projection picture of §7.1. Route (Higson–Kasparov, pp. 67–70): average the lifting with a cutoff function to an equivariant completely positive lifting on the compactly supported elements of A; extend it to the crossed product of A by G with the discrete topology; correct it by quasicentral approximate units, inductively, to a unital completely positive map whose translates are norm continuous in g; dilate it by Kasparov's Stinespring theorem (OperatorKTheory §4.3) to a module containing E₀; take E₁ the submodule on which the group action is defined, and P the compression of the projection onto E₀, using stabilization of the crossed product; the homotopy comes from the module of paths in the unitized crossed product ending in the crossed product.

*Needs:* §§4.1 and 4.3; OperatorKTheory §§4.3, 6.1 and 7.1; CStarAlgebras §7.2.

**Checks.**
- For trivial G and X a point the theorem is the passage from a semisplit extension of A by K(E₀) to its class in KK₁(A, D), as in OperatorKTheory §6.4; properness is what replaces the averaging that a nontrivial group needs.

### Examples

- C₀(G), C₀(G/K) for compact K ⊆ G, and their tensor products with arbitrary G-C*-algebras are proper; for G discrete the algebras induced from finite subgroups (OperatorAlgebraDynamics D3) are proper over G/F.

### Dependencies

HilbertModules §5.1 and HilbertModules §§4.1–4.2; OperatorAlgebraDynamics D1 and D2; OperatorKTheory §§4.3, 6.1 and 7.1; CStarAlgebras §7.2; Mathlib proper actions.

## Layer 5: the C*-algebra of a Hilbert space

### 5.1 The Bott homomorphism of a Euclidean space

Prove that S is generated as a C*-algebra by u and v (Stone–Weierstrass), so that a graded *-homomorphism out of S is determined by its values on u and v. For an odd self-adjoint regular multiplier T of a graded C*-algebra D (HilbertModules §§6.2 and 6.4, for D as a module over itself), f ↦ f(T) is the graded *-homomorphism S → D with u ↦ e^(−T²) and v ↦ T e^(−T²). For odd self-adjoint regular multipliers T₁ of D₁ and T₂ of D₂, prove that (T₁ ⊗̂ 1 + 1 ⊗̂ T₂)² = T₁² ⊗̂ 1 + 1 ⊗̂ T₂², so that f ↦ f(T₁ ⊗̂ 1 + 1 ⊗̂ T₂) sends u to e^(−T₁²) ⊗̂ e^(−T₂²) and v to T₁e^(−T₁²) ⊗̂ e^(−T₂²) + e^(−T₁²) ⊗̂ T₂e^(−T₂²).

For a finite-dimensional linear W put C(W) = C₀(W × W, L(W)), graded by L(W), and C̃(W) = C₀(W, Cliff(W)). The Bott operator of C(W) is C_W(w₁, w₂) = i c̄(w₁) + c(w₂), an odd self-adjoint unbounded multiplier with C_W² = ‖w₁‖² + ‖w₂‖², so that e^(−C_W²) and C_W e^(−C_W²) lie in C(W); the Bott operator of C̃(W) is w ↦ c(w) (Higson–Kasparov, Definition 4.4, p. 39). The Bott homomorphism ι_W : S → S ⊗̂ C(W) is f ↦ f(X ⊗̂ 1 + 1 ⊗̂ C_W), X multiplication by x on S, and ι̃_W : S → S ⊗̂ C̃(W) is defined in the same way.

*Needs:* §2.1; OperatorKTheory §5.1; HilbertModules §§6.2 and 6.4; Mathlib `ZeroAtInftyContinuousMap`.

**Checks.**
- The Koszul sign is needed: in the ungraded tensor product (X ⊗ 1 + 1 ⊗ C_W)² has the cross term 2X ⊗ C_W, and u ↦ u ⊗ e^(−C_W²) would not come from a functional calculus.
- For W = 0, ι_W is the identity of S.

### 5.2 The algebras A(V) and Ã(V) and their inductive limits

For a finite-dimensional affine V put C(V) = C₀(V₀ × V, L(V)), C̃(V) = C₀(V, Cliff(V)), A(V) = S ⊗̂ C(V) and Ã(V) = S ⊗̂ C̃(V) (Higson–Kasparov, Definitions 4.2–4.3, p. 38). For affine V' ⊆ V with complement W, the decompositions V₀ × V ≅ (W × W) × (V'₀ × V') and L(V) ≅ L(W) ⊗̂ L(V') give C(V) ≅ C(W) ⊗̂ C(V') and A(V) ≅ (S ⊗̂ C(W)) ⊗̂ C(V'); define ι_(V,V') = ι_W ⊗̂ id : A(V') → A(V), and ι̃_(V,V') likewise (Higson–Kasparov, p. 40). Prove the following.

- The maps ι_(V,V') are injective and transitive for V'' ⊆ V' ⊆ V (Higson–Kasparov, Lemma 4.5, p. 40); the C*-inductive limits A(H) = lim A(V) and Ã(H) = lim Ã(V) over the finite-dimensional affine subspaces exist (Higson–Kasparov, Definition 4.6, p. 40; CStarAlgebras §5.4).
- For a dense linear subspace H' the limit over the subspaces of H' is all of A(H), and A(H) is the limit along any increasing sequence of finite-dimensional affine subspaces with dense union; the same holds for Ã(H).
- The Bott operator i c̄(v) of the first variable defines embeddings Ã(V) → A(V), compatible with the ι, whence Ã(H) ⊆ A(H) (Higson–Kasparov, Lemma 4.7, p. 41).
- For finite-dimensional affine V, A(H) ≅ A(V^⊥) ⊗̂ C(V) (Higson–Kasparov, p. 46).
- A(V) and Ã(V) are nuclear: the grading of L(V) is inner, so A(V) ≅ S ⊗ C(V) as ungraded C*-algebras, a type I algebra, and Ã(V) is a graded tensor product of a commutative algebra with C₀(V, Cliff(V)). Hence A(H) and Ã(H) are nuclear as inductive limits of nuclear algebras (Higson–Kasparov, p. 70; CStarAlgebras §6.5).

*Needs:* §5.1; CStarAlgebras §§5.4 and 6.5; OperatorKTheory §5.1.

**Checks.**
- A(0) = S, and for H = ℝ, A(H) = A(ℝ) = S ⊗̂ C₀(ℝ², M₂(ℂ)), the largest affine subspace being ℝ itself.

### 5.3 The action of affine isometries and properness

An affine isometry u of H maps A(V) to A(uV) through Λ(u₀) and composition with u₀⁻¹ × u⁻¹, compatibly with the ι; a continuous affine isometric action of G thus makes A(H) and Ã(H) G-C*-algebras (Higson–Kasparov, p. 41). Prove the following (Higson–Kasparov, Proposition 4.9 and its proof, pp. 41–42).

- For nonzero V the subalgebra S^ev ⊗ C₀(V₀ × V) ≅ C₀([0, ∞) × V₀ × V), S^ev the even functions, is central in A(V): it is the even part of the centre. The ι carry these subalgebras into each other, f(X ⊗̂ 1 + 1 ⊗̂ C_W) being for even f a function of x² + ‖w₁‖² + ‖w₂‖², and their limit Z(H) is a central subalgebra of A(H) with Z(H) · A(H) dense in A(H) (Higson–Kasparov, pp. 41–42, where this subalgebra is called the centre).
- The spectrum of Z(H) is Z = [0, ∞) × H × H with the weakest topology for which the projection to H × H is weakly continuous and (t, v₁, v₂) ↦ t² + ‖v₁‖² + ‖v₂‖² is continuous; Z is locally compact and second countable, and G acts on it by the linear part on the first factor H and by the given action on the second.
- If the action on H is metrically proper, the action on Z is proper, so A(H) and Ã(H) are proper G-C*-algebras in the sense of §4.1.

*Needs:* §§4.1 and 5.2; HilbertModules §5.1.

**Checks.**
- For ℤ acting on ℝ by translations, Z = [0, ∞) × ℝ × ℝ with ℤ translating the last factor, a proper action; for the trivial action the action on Z is trivial and not proper, matching §1.1.
- The centre of A(V) is larger than S^ev ⊗ C₀(V₀ × V): for the grading operator ε of Λ*(V₀) ⊗ ℂ and g ∈ C₀(V₀ × V), the odd element v ⊗̂ gε commutes with every f ⊗̂ m, since the Koszul sign of moving v past m cancels the sign of moving ε past m. Because the grading of L(V) is inner (§5.2), the whole centre is S ⊗ C₀(V₀ × V) ≅ C₀(ℝ × V₀ × V); properness needs only the central copy of C₀(Z).
- In infinite dimensions the weak topology alone does not suffice: no point of H has a weakly compact weak neighbourhood, whereas the sublevel sets of t² + ‖v₁‖² + ‖v₂‖² are open with weakly compact closures.

### Examples

- For G acting on H = ℝⁿ by a proper affine action (a crystallographic group), A(ℝⁿ) is G-equivariantly C₀(ℝ) ⊗̂ C₀(ℝⁿ × ℝⁿ, End(Λ*ℝⁿ ⊗ ℂ)), a graded form of the functions on the tangent bundle of ℝⁿ.

### Dependencies

Layer 2 and Layer 4; OperatorKTheory §5.1; HilbertModules §5.1 and HilbertModules §§6.2 and 6.4; CStarAlgebras §§5.4 and 6.5.

## Layer 6: equivariant asymptotic morphisms

### 6.1 Equivariant asymptotic morphisms

For separable G-C*-algebras A and B, an equivariant asymptotic morphism A ⇝ B is a family φ_t : A → B, t ≥ 1, with t ↦ φ_t(a) bounded and norm continuous, (g, a) ↦ g(φ_t(a)) continuous uniformly in t, and φ_t(a₁a₂) − φ_t(a₁)φ_t(a₂), φ_t(a₁ + a₂) − φ_t(a₁) − φ_t(a₂), φ_t(λa) − λφ_t(a), φ_t(a*) − φ_t(a)* and φ_t(g(a)) − g(φ_t(a)) tending to 0 as t → ∞ (Higson–Kasparov, Definition 6.1, p. 51; Guentner–Higson–Trout, Definition 1.10). Equivalence and homotopy are those of OperatorKTheory §9.1 with equivariance added, homotopies being equivariant asymptotic morphisms into B[0, 1] = C([0, 1], B). Prove the following.

- Equivariant *-homomorphisms are constant equivariant asymptotic morphisms; a family of *-homomorphisms with φ_t(g(a)) − g(φ_t(a)) → 0 pointwise, continuous in t, is an equivariant asymptotic morphism, the uniform continuity following from second countability by a Baire category argument (Higson–Kasparov, p. 51).
- Equivariant asymptotic morphisms A ⇝ B correspond, up to equivalence, to equivariant *-homomorphisms from A into the G-continuous part of C_b([1, ∞), B)/C₀([1, ∞), B) (Guentner–Higson–Trout, Proposition 1.11).

*Needs:* OperatorKTheory §9.1.

**Checks.**
- For G trivial the definition is that of OperatorKTheory §9.1. For ℤ/2 acting on ℂ² by exchanging the coordinates, φ_t(a, b) = (a + a/t, b) is an equivariant asymptotic morphism although no φ_t is equivariant: the equivariance defect is (b/t, −a/t).

### 6.2 Composition of equivariant asymptotic morphisms

For separable G-C*-algebras prove the equivariant form of OperatorKTheory §9.3: equivariant asymptotic morphisms φ : A ⇝ B and ψ : B ⇝ C, with uniformly continuous representatives, compose to the equivariant asymptotic morphism t ↦ ψ_(r(t)) ∘ φ_t for every sufficiently fast increasing r(t) → ∞; the homotopy class is independent of the representatives and of r, and composition is associative (Guentner–Higson–Trout, Proposition 2.12 and Definition 2.13). The uniformity in g of the asymptotic equivariance is the extra estimate, obtained from compact exhaustions of G.

*Needs:* §6.1; OperatorKTheory §§9.2 and 9.3.

**Checks.**
- If φ is an equivariant *-homomorphism, t ↦ ψ_(r(t)) ∘ φ is an equivariant asymptotic morphism for every increasing r(t) → ∞, and all these are homotopic to t ↦ ψ_t ∘ φ by reparametrization.

### 6.3 Continuous quasicentral approximate units and central invariants

For a separable G-C*-algebra E and an invariant ideal J, a continuous quasicentral approximate unit is a norm-continuous family (u_t)_(t ≥ 1) of positive contractions of J with u_t x → x for x ∈ J, [u_t, x] → 0 for x ∈ E and g(u_t) − u_t → 0 uniformly on compact subsets of G (Higson–Kasparov, Definition 6.2, p. 52). Prove the following.

- Such families exist (Guentner–Higson–Trout, Lemma 5.3, in its equivariant form).
- For an extension 0 → J → E → A → 0 of separable G-C*-algebras and any set-theoretic section s : A → E, there is an equivariant asymptotic morphism ΣA ⇝ J, the central asymptotic morphism, with φ_t(f ⊗ a) − f(u_t)s(a) → 0 for f ∈ Σ and a ∈ A; its homotopy class does not depend on s or on (u_t) (Higson–Kasparov, Lemma 6.3, p. 52; Guentner–Higson–Trout, Proposition 5.5).
- A commuting diagram of extensions gives a diagram of central asymptotic morphisms commuting up to homotopy (Guentner–Higson–Trout, Proposition 5.8), and the central asymptotic morphism of the cone extension 0 → Σ ⊗ A → C₀[0, 1) ⊗ A → A → 0 is homotopic to the identity of ΣA (Higson–Kasparov, p. 53).

*Needs:* §§6.1–6.2; OperatorKTheory §6.1; CStarAlgebras §1.4.

**Checks.**
- For the split extension 0 → J → J ⊕ A → A → 0 with s(a) = (0, a), f(u_t) lies in J ⊕ 0 for f ∈ Σ, so f(u_t)s(a) = 0 and the central asymptotic morphism of a split extension is zero.

### 6.4 The groups {A, B}_G

For separable G-C*-algebras A and B, let {A, B}_G be the set of homotopy classes of equivariant asymptotic morphisms A ⇝ K(E), E a separable G-Hilbert B-module, homotopies being equivariant asymptotic morphisms into K(Ẽ) for G-Hilbert modules Ẽ over B[0, 1] restricting to the two ends, with the sum of Hilbert modules as addition (Higson–Kasparov, Definition 6.4, p. 53). Prove the following.

- {A, B}_G is a commutative semigroup, and a group when A = Σ^k A' with k ≥ 1, the inverse reversing the orientation x ↦ 1 − x of one factor Σ.
- An equivariant asymptotic morphism A₁ ⇝ A₂ induces {A₂, B}_G → {A₁, B}_G by composition (§6.2).
- The central asymptotic morphism of an extension with ideal K(E), E a separable G-Hilbert B-module, defines its central invariant in {ΣA, B}_G (Higson–Kasparov, p. 53).
- The central invariant of a direct sum of extensions in the sense of Kasparov is the sum of their central invariants (Higson–Kasparov, p. 58).

*Needs:* §§6.2–6.3; HilbertModules Layer 2.

### Examples

- The cone extension of A has as central invariant the identity class of ΣA; the Toeplitz extension 0 → K → T → C(𝕋) → 0 with the trivial action gives a central invariant in {ΣC(𝕋), ℂ}_G.

### Dependencies

OperatorKTheory §§6.1, 9.1, 9.2 and 9.3; CStarAlgebras §1.4; HilbertModules Layer 2.

## Layer 7: Kasparov classes and asymptotic morphisms

### 7.1 Projection and unitary pictures for trivially graded algebras

For trivially graded separable G-C*-algebras A and B, an odd cycle is (E, φ, P) with E a countably generated G-Hilbert B-module, φ : A → L(E) an equivariant *-homomorphism and P ∈ L(E) such that φ(a)(P* − P), φ(a)(P² − P), φ(a)(g(P) − P) and φ(a)P − Pφ(a) are compact and g ↦ φ(a)(g(P) − P) is norm continuous; an even cycle is (E, φ, F) with φ(a)(F*F − 1), φ(a)(FF* − 1), φ(a)(g(F) − F) and φ(a)F − Fφ(a) compact and g ↦ φ(a)(g(F) − F) continuous (Higson–Kasparov, Definition 7.2, p. 61). Prove that the class of (E ⊗̂ Cl₁, φ ⊗̂ 1, (2P − 1) ⊗̂ e₁), with Cl₁ a right module over itself and e₁ acting by left multiplication, and the class of (E ⊕ E^op, φ ⊕ φ, [[0, F*], [F, 0]]), identify the homotopy classes of odd and of even cycles with KK^G_1(A, B) and KK^G(A, B) respectively, naturally in A and B. Pin the periodicity identification KK^G(ℂ, B ⊗ C₀(0, ∞)) ≅ KK^G_1(ℂ, B) and KK^G_1(ℂ, B ⊗ C₀(0, ∞)) ≅ KK^G(ℂ, B) by the products with the classes of OperatorKTheory §5.4.

*Needs:* OperatorKTheory §§5.2, 5.4 and 7.1.

**Checks.**
- For A = B = ℂ and G trivial, (ℓ²(ℕ), id, the projection onto the span of the even basis vectors) is an odd cycle, of class 0 in KK₁(ℂ, ℂ) = 0, and (ℓ²(ℕ), id, S), S the unilateral shift, is an even cycle whose class in KK(ℂ, ℂ) ≅ ℤ is the Fredholm index −1 of S.

### 7.2 From Kasparov classes to asymptotic morphisms

Define η : KK^G_1(A, B) → {ΣA, B}_G by sending an odd cycle (E, φ, P) to φ_t(f ⊗ a) = f(u_t)φ(a)P, with (u_t) an approximate unit of K(E) quasicentral for φ(A), the action of G and P; and η : KK^G(A, B) → {Σ²A, B}_G by φ_t(f₁ ⊗ f₂ ⊗ a) = f₁(u_t) f₂(F) φ(a), with Σ identified with the functions on the circle vanishing at 1 for f₂ and f₂(F) any lift of the element of the Calkin algebra (Higson–Kasparov, Definition 7.2, p. 61). Prove that both are well-defined homomorphisms, natural in both variables, and that for A = ΣA₁ the first agrees with the second on KK^G(A₁, B) after the periodicity of §7.1, up to a sign which the proof computes and records (Higson–Kasparov, Lemma 7.3, p. 62).

*Needs:* §§6.3, 6.4 and 7.1.

**Checks.**
- The degenerate odd cycle (A, id, 1) goes to f ⊗ a ↦ f(u_t)a, which is null-homotopic through f ⊗ a ↦ f(su_t)a, s ∈ [0, 1], since f(0) = 0: η sends 0 to 0, as it must.

### 7.3 From asymptotic morphisms to Kasparov classes

Define ρ : {Σ, B}_G → KK^G(ℂ, B ⊗ C₀(0, ∞)) ≅ KK^G_1(ℂ, B): extend φ : Σ ⇝ K(E) to t ≤ 1 by φ_t = tφ₁ and unitally to the unitization C(𝕋) of Σ, and let V be the element (φ_t(z))_t of L(E ⊗ C₀(0, ∞)), z(e^(2πis)) = e^(2πis) the positive generator; then VV* − 1, V*V − 1 and g(V) − V are compact and V defines the class. Define ρ : {Σ², B}_G → KK^G_1(ℂ, B ⊗ C₀(0, ∞)) ≅ KK^G(ℂ, B) in the same way with the Bott projection p(z) of OperatorKTheory Conventions in M₂ of the unitization of Σ² (Higson–Kasparov, Definition 7.4, p. 62). Prove that both are homomorphisms, that for A = ℂ the composites ρ ∘ η are the periodicity isomorphisms of §7.1 (Higson–Kasparov, Lemma 7.5, p. 63), and that ρ on {Σ, B}_G agrees with ρ on {Σ², ΣB}_G after suspension, up to the sign the proof computes (Higson–Kasparov, Lemma 7.6, p. 64).

*Needs:* §§6.4 and 7.1; OperatorKTheory §§3.1 and 5.4.

### 7.4 Products over a proper algebra

Let A be a separable proper G-C*-algebra, E₁ a G-Hilbert B-module and ψ : ΣA ⇝ K(E₁) an equivariant asymptotic morphism. By §4.3 the group {Σ, A}_G is represented by asymptotic morphisms Σ ⇝ A ⊗ K(H_G), which compose with ψ ⊗ 1 (§6.2), and ψ_* : K^1_G(A) → KK^G_1(ℂ, B ⊗ C₀(0, ∞)) is the composite of η, suspension, composition with ψ and ρ (Higson–Kasparov, Definition 7.7, p. 64). Prove that for x ∈ K^1_G(A) and y ∈ KK^G_1(A, B) with ψ = η(y), ψ_*(x) equals x ⊗_A y ∈ KK^G(ℂ, B) after the periodicity of §7.1, up to the sign the proof computes (Higson–Kasparov, Theorem 7.8, p. 65).

*Needs:* §§4.3, 6.2, 7.2 and 7.3; OperatorKTheory §7.1.

### Examples

- For G trivial every separable C*-algebra is proper over a point, and §7.4 expresses each product K¹(A) × KK₁(A, B) → KK(ℂ, B) through the composition of asymptotic morphisms.

### Dependencies

Layer 4 and Layer 6; OperatorKTheory §§3.1, 5.2, 5.4 and 7.1.

## Layer 8: the Dirac element of a Hilbert space

### 8.1 Translation crossed products of a Euclidean space

For a finite-dimensional affine V and α ≥ 0, let C*_α(V₀, C₀(V)) be the crossed product for the action v₀ · v = αv₀ + v of the vector group V₀ on V. Prove that these algebras are the fibres of a continuous field over [0, ∞) whose continuous sections are generated by the sections defined by Schwartz functions on V₀ × V; that the fibre at α = 0 is C₀(V₀ × V), by the Fourier isomorphism C*(V₀) ≅ C₀(V₀) for the pairing (v₁, v₂) ↦ exp(i⟨v₁, v₂⟩), and the fibre at α > 0 is K(L²(V)) through the representation on L²(V) (Higson–Kasparov, Proposition 5.2, p. 43, and Example 5.3, p. 44). Tensoring with L(V), and then with S, gives continuous fields C_α(V), equal to C(V) at α = 0 and K(H(V)) for α > 0, and A_α(V) = S ⊗̂ C_α(V), equal to A(V) at 0 and S ⊗̂ K(H(V)) for α > 0.

*Needs:* §§2.2 and 5.2; OperatorAlgebraDynamics D3 and D4.LCAWeyl; HilbertModules §5.1.

**Checks.**
- At α = 0 the group acts trivially and the crossed product is C₀(V) ⊗ C*(V₀) ≅ C₀(V × V₀), commutative; for α > 0 it is the compact operators, which are not commutative when dim V > 0: the field is not locally trivial at 0.

### 8.2 The continuous field of an adapted operator

Fix a positive self-adjoint operator h on H with compact resolvent. For a finite-dimensional affine V ⊆ dom h let h_V be the compression of h to V^⊥ and h_αV = 1 + αh_V. Prove that f ↦ f(X ⊗̂ 1 + 1 ⊗̂ C_W) at α = 0, with C_W the Bott operator of §5.1, and f ↦ f(X ⊗̂ 1 + 1 ⊗̂ B_W) at α > 0, with B_W the Bott–Dirac operator of §2.3, is a continuous section of the field A_α(W) for finite-dimensional linear W (Higson–Kasparov, Lemma 5.4, p. 45), the continuity at 0 following from Mehler's formula for the harmonic oscillator. Define the embeddings A_α(V) → A_α(H) = S ⊗̂ K(H_α(H)), α > 0, by f ⊗̂ T ↦ f(X ⊗̂ 1 + 1 ⊗̂ h_αV(B)) ⊗̂ T, with h_αV(B) the functional calculus of §3.3 for the Bott–Dirac operator of V^⊥, and at α = 0 by the inclusion A(V) → A(H) of §5.2; call the image of a continuous section of A_α(V) a basic section (Higson–Kasparov, pp. 46–47). Prove that, modulo sections tending to 0 as α → 0, sums and products of basic sections are basic (Higson–Kasparov, Proposition 5.5, p. 47, through §3.4), so that the uniform limits on compact subsets of [0, ∞) of basic sections are the continuous sections of a continuous field with fibre A(H) at 0 and S ⊗̂ K(H_α(H)) for α > 0 (Higson–Kasparov, Definition 5.6, p. 48).

*Needs:* §§3.4, 5.1, 5.2 and 8.1; HilbertModules §5.1.

**Checks.**
- If h_V ≥ N and f is supported in the open interval of radius √(2α)·(1 + αN) about 0, the embedding sends f ⊗̂ T to f ⊗̂ P_αV ⊗̂ T, with P_αV the projection onto the Gaussian of H_α(V^⊥) (compare Higson–Kasparov, p. 47): by §§2.3 and 3.3 the nonzero eigenvalues μ of h_αV(B)² are at least 2α(1 + αN)², and (X ⊗̂ 1 + 1 ⊗̂ h_αV(B))² is x² + μ on the eigenspace of μ, where f vanishes. Support in [−αN, αN] does not suffice in this normalization: for α = 0.01 and N = 1000, f may be nonzero at 5 > √(0.02)·11 ≈ 1.56, and then f(X ⊗̂ 1 + 1 ⊗̂ h_αV(B)) has a nonzero component on the first excited states.

### 8.3 Equivariance and independence of the adapted operator

Let G act continuously by affine isometries on H. Prove that for h adapted to the action (§1.4) the field of §8.2 is G-continuous, g carrying basic sections to basic sections modulo null sections because π(g)hπ(g)⁻¹ is a bounded perturbation of h (Higson–Kasparov, Proposition 5.8, p. 49), and that G acts continuously on the algebra of continuous sections vanishing at infinity. Prove that two adapted operators h₀, h₁ give fields joined by a G-continuous field over [0, ∞) × [0, 1] (Higson–Kasparov, Proposition 5.9, p. 50).

*Needs:* §§1.4, 3.4 and 8.2.

### 8.4 The Dirac extension and the Dirac element

Let F_h(H) be the G-C*-algebra of continuous sections of the field of §8.2 vanishing at infinity, and E the Hilbert C₀(0, ∞)-module of sections of the field (H_α(H))_α vanishing at 0 and at infinity. Evaluation at α = 0 gives an equivariant extension

    0 → K(S ⊗̂ E) → F_h(H) → A(H) → 0

with completely positive splitting, A(H) being nuclear (§5.2; CStarAlgebras §7.2) (Higson–Kasparov, pp. 55–56 and p. 70). Define the Dirac asymptotic morphism δ ∈ {ΣA(H), SΣ}_G as the central invariant of this extension, and δ̃ as its restriction to Ã(H) (Higson–Kasparov, Definition 6.7, p. 56). Assume the action metrically proper; define the Dirac class d' ∈ KK^G_1(A(H), SΣ) by §4.4 applied to the extension, d = d' ⊗_SΣ ω ∈ KK^G_1(A(H), ℂ) with ω of §9.3, and d̃ the restriction to Ã(H) (Higson–Kasparov, Definition 8.2, p. 71). Prove that δ, d' and d do not depend on the adapted operator (§8.3), and that η(d') = δ and η(d̃') = δ̃ (Higson–Kasparov, Lemma 8.4, p. 71).

*Needs:* §§4.4, 5.2, 5.3, 6.4, 7.2 and 8.3; CStarAlgebras §7.2.

### Examples

- For H = 0 the field is constant with fibre S, F_h(0) = C₀([0, ∞), S), and the Dirac extension is the cone extension 0 → S ⊗ C₀(0, ∞) → S ⊗ C₀[0, ∞) → S → 0, whose central invariant is the transposition ΣS → SΣ.

### Dependencies

Layer 1, Layer 3, Layer 4, Layer 5 and Layer 6; OperatorAlgebraDynamics D3 and D4.LCAWeyl; HilbertModules §5.1; CStarAlgebras §7.2.

## Layer 9: γ = 1 for a-T-menable groups

### 9.1 The dual-Dirac element

Let ι : S = Ã(0) → Ã(H) be the homomorphism of the inclusion of 0 into H (§5.2). The dual-Dirac asymptotic morphism β : S ⇝ Ã(H) is β_t(f) = ι(f_t), f_t(x) = f(t⁻¹x); it is an asymptotically equivariant family of *-homomorphisms, hence an equivariant asymptotic morphism (§6.1), with class in {S, Ã(H)}_G, and its image under Ã(H) ⊆ A(H) gives β ∈ {S, A(H)}_G (Higson–Kasparov, Definition 6.6, p. 55). Prove that ι(f) = f(𝔹) for a unique odd self-adjoint regular multiplier 𝔹 of Ã(H), the unbounded Bott multiplier, that 𝔹(1 + 𝔹²)^(−1/2) defines a class b̃ ∈ KK^G_1(ℂ, Ã(H)) and its image b ∈ KK^G_1(ℂ, A(H)), the dual-Dirac classes (Higson–Kasparov, Definition 8.3, p. 71), and that η(b) = β and η(b̃) = β̃ (Higson–Kasparov, Lemma 8.4 and its proof, pp. 71–72).

*Needs:* §§5.1, 5.2, 5.3, 6.1, 7.1 and 7.2; HilbertModules §§6.2 and 6.4.

**Checks.**
- For H = 0, 𝔹 = X and b̃ is the class of x(1 + x²)^(−1/2) in KK₁(ℂ, S) ≅ K₁(S) ≅ ℤ, a generator.

### 9.2 The composition of the Dirac and dual-Dirac morphisms

Prove that the composite δ · Σβ : ΣS ⇝ ΣA(H) ⇝ K(S ⊗̂ E) is the class of the transposition ΣS → SΣ in {ΣS, SΣ}_G, and likewise for Ã(H) (Higson–Kasparov, Theorem 6.10, p. 57). Route (pp. 57–58): the linear homotopy of §1.1 gives continuous fields of G-algebras over [0, 1] joining the given action to its linear part, so it suffices to treat a linear action; then ι : S → A(H) is equivariant and δ · Σβ is the central invariant of the pull-back of the Dirac extension along ι; this pull-back is the sum, in the sense of §6.4, of the cone extension of S, whose central invariant is the transposition, and of its compression by the projection onto the orthogonal complement of ker B, whose central invariant vanishes by a homotopy through the sections f(X ⊗̂ 1 + 1 ⊗̂ s⁻¹h_α(B)), s ∈ (0, 1], equivariant by §3.4.

*Needs:* §§1.1, 3.4, 6.2, 6.4, 8.4 and 9.1.

### 9.3 b ⊗ d = 1

Let ω ∈ KK(SΣ, ℂ) be the KK-equivalence, for the trivial action, such that b₀ ⊗_S d'₀ ⊗_SΣ ω = 1 in KK(ℂ, ℂ), where b₀ ∈ KK₁(ℂ, S) and d'₀ ∈ KK₁(S, SΣ) are the classes of §9.1 and §8.4 for H = 0 and the trivial group; it exists and is unique because KK(SΣ, ℂ) ≅ ℤ and b₀ ⊗_S d'₀ generates KK(ℂ, SΣ) ≅ ℤ (OperatorKTheory §5.4). Prove the theorem: if G acts continuously and metrically properly by affine isometries on a separable real Hilbert space H, then b ⊗_A(H) d = 1 and b̃ ⊗_Ã(H) d̃ = 1 in KK^G(ℂ, ℂ) (Higson–Kasparov, Theorem 8.5, p. 72). Route: A(H) is proper (§5.3), so §7.4 computes b ⊗ d' through η(b) = β and η(d') = δ (§§8.4, 9.1) as ρ of δ · Σβ, which is the transposition by §9.2; the transposition goes to the class with value 1 under ρ by §7.3, which at H = 0 is the defining property of ω, and the signs of §§7.2–7.4 cancel in the same way for every H.

Consequently the unit of KK^G(ℂ, ℂ) factors through the proper G-C*-algebra A(H): γ = b ⊗_A(H) d with A(H) proper is the γ-element of G, and γ = 1 (Higson–Kasparov, p. 73).

*Needs:* §§5.3, 7.3, 7.4, 8.4, 9.1 and 9.2; OperatorKTheory §§5.4 and 6.2.

**Checks.**
- For a compact G and H = 0, which is metrically proper, the theorem is the normalization of ω, G acting trivially on S.
- Properness is needed for d: for ℤ acting trivially on ℝ, A(ℝ) is not a proper ℤ-algebra (§5.3) and §4.4 does not apply.

### Examples

- For ℤⁿ acting on ℝⁿ by translations, A(ℝⁿ) is a finite-dimensional form of the construction, and b ⊗ d = 1 is the equivariant Bott periodicity of the tangent bundle of ℝⁿ.

### Dependencies

Layer 1, Layer 3, Layer 5, Layer 6, Layer 7 and Layer 8; OperatorKTheory §§5.4 and 6.2; HilbertModules §§6.2 and 6.4.

## Layer 10: K-amenability

### 10.1 K-amenable groups

A second countable locally compact group G is K-amenable when the unit 1 ∈ KK^G(ℂ, ℂ) is represented by a cycle (K, F) on a graded G-Hilbert space K whose unitary representation is weakly contained in the left regular representation (Cuntz for discrete groups, Julg–Valette in general; Higson–Kasparov, p. 26). Prove that for K-amenable G and every separable G-C*-algebra B the quotient map λ_B : B ⋊ G → B ⋊_r G is a KK-equivalence. Route: for such a cycle x, the full descent (OperatorKTheory §7.2) of its exterior tensor product σ_B(x) ∈ KK^G(B, B) (OperatorKTheory §7.8) is a cycle for B ⋊ G whose left action factors through B ⋊_r G, because a covariant representation tensored with a representation weakly contained in the regular one is weakly contained in a regular representation (OperatorAlgebraDynamics D2); this gives x_r ∈ KK(B ⋊_r G, B ⋊ G) with [λ_B] ⊗ x_r = j_G(σ_B(1)) = 1, and x_r ⊗ [λ_B] = 1 by the reduced descent of σ_B(1) and its full-to-reduced comparison law (OperatorKTheory §7.3). This is the general form of the factorization that OperatorKTheory §7.3 proves for the free-group cycle. Amenable groups are K-amenable, with the cycle (ℂ, 0) whose trivial representation is weakly contained in λ (OperatorAlgebraDynamics D2).

*Needs:* OperatorKTheory §§7.1, 7.2, 7.3 and 7.8; OperatorAlgebraDynamics D2.

**Checks.**
- For compact G every representation is contained in a multiple of λ, so every compact group is K-amenable, and λ_B is an isomorphism already.

### 10.2 a-T-menable groups are K-amenable

Prove that every second countable locally compact a-T-menable group is K-amenable (Higson–Kasparov, Theorems 1.2 and 9.4, pp. 26 and 73). Route: §9.3 gives 1 = b ⊗_A(H) d with A(H) proper over Z (§5.3). Represent d by a cycle on a G-Hilbert space E_d on which A(H) acts nondegenerately, cutting down by the essential subspace and discarding a degenerate summand; b is represented on the module A(H) itself, so the product is represented on A(H) ⊗_A(H) E_d ≅ E_d, whose G-representation carries the nondegenerate covariant representation of C₀(Z) through the centre of A(H) and is therefore weakly contained in the regular representation (§4.2); the Clifford reduction of OperatorKTheory §5.1 takes two copies of it.

With §10.1, λ_B is then a KK-equivalence for every separable G-C*-algebra B, so it induces isomorphisms K_i(B ⋊ G) ≅ K_i(B ⋊_r G) for i = 0, 1 (OperatorKTheory §§5.4 and 6.3; Higson–Kasparov, p. 26). This consequence is statable at the pins, as `bijective_unitizationK_map_fromFull`. For an action α of G on B (`TauCeti.CStarAction`), a left Haar measure μ and a faithful representation ρ of B on a Hilbert space in the universe of B (the universe `TauCeti.CStarAction.RegularCrossedProduct.fromFull` requires; nothing is lost, since a separable C*-algebra has a faithful representation on a separable Hilbert space in any universe), B ⋊ G is `TauCeti.CStarAction.FullCrossedProduct α μ`; B ⋊_r G is the regular crossed product `TauCeti.CStarAction.regularAlgebra α ρ μ`, the norm closure of the regular representation induced from ρ; and λ_B is `TauCeti.CStarAction.RegularCrossedProduct.fromFull α μ ρ`. K₀ and K₁ of OperatorKTheory §§1.3 and 2.2 are `TauCeti.UnitizationKZero` and `TauCeti.UnitizationKOne`, the latter built from invertibles over the unitization, which the polar deformation of OperatorKTheory §2.1 compares with unitaries.

*Needs:* §§4.2, 5.3, 9.3 and 10.1; OperatorKTheory §§1.3, 2.1, 2.2, 5.1, 5.4 and 6.3.

**Checks.**
- Free groups of countable rank at least two are K-amenable and not amenable (§1.2), so their full and reduced group C*-algebras have the same K-theory although they are not isomorphic.
- Faithfulness of ρ cannot be dropped: for ρ = 0 the regular crossed product is 0, while for G = ℤ acting trivially on B = ℂ the full crossed product is C*(ℤ) ≅ C(𝕋), with K₀ = ℤ.

### Examples

- Countable amenable groups, free groups, and closed subgroups of a-T-menable groups are K-amenable.

### Dependencies

Layer 4, Layer 5 and Layer 9; OperatorKTheory §§1.3, 2.1, 2.2, 5.1, 5.4, 6.3, 7.1, 7.2, 7.3 and 7.8; OperatorAlgebraDynamics D2.

## Layer 11: the Baum–Connes assembly map

### 11.1 The universal proper space

For a second countable locally compact group G and a proper G-space X, let M(X) be the space of finite positive measures on X of total mass in (1/2, 1], with the topology of duality with the compactly supported continuous functions. Prove that M(X) is locally compact, that G acts on it properly, and that every proper G-space maps equivariantly to M(X), uniquely up to equivariant homotopy by convexity (Kasparov–Skandalis, Lemma 4.1, p. 175); so M(G) is a universal proper G-space EG. A universal proper G-space restricted to a closed subgroup H is a universal proper H-space (Chabert–Echterhoff, Lemma 2.4). For a countable discrete group Γ with a proper left-invariant metric, given by a proper length function, prove that the subspaces M_k of probability measures whose support has diameter at most k are closed, Γ-compact, locally finite simplicial complexes with simplicial action (Rips complexes), that every Γ-compact proper Γ-space maps equivariantly into some M_k, and that two such maps are equivariantly homotopic in some M_N (Kasparov–Skandalis, pp. 175–177).

*Needs:* §4.1; Mathlib `ProperSMul`.

**Checks.**
- For compact G the point is a universal proper G-space, and M(G) contracts equivariantly to the normalized Haar measure.
- For Γ = ℤ with the word length, M₁ is the real line with vertices at the integers and edges between neighbours, so EΓ = ℝ.

### 11.2 Topological K-theory and the assembly maps

For a G-compact proper G-space Y with cutoff function c, complete C_c(Y) for the C₀(Y) ⋊ G-valued inner product ⟨h₁, h₂⟩(g) = Δ(g)^(−1/2) h̄₁ · g(h₂) to the Hilbert module E_Y, whose compact operators are C₀(Y/G) = C(Y/G); E_Y is finitely generated projective and defines λ_Y ∈ K₀(C₀(Y) ⋊ G), with λ_(Y₁) = f*(λ_(Y₂)) for equivariant maps f (Kasparov–Skandalis, p. 178). For discrete G = Γ, λ_Y is the class of the projection p_Y = Σ_γ c^(1/2) γ(c^(1/2)) u_γ. Define RK^G_*(Z; B) = lim KK^G_*(C₀(Y), B) over the closed invariant G-compact Y ⊆ Z, the assembly map μ^B : RK^G_*(EG; B) → K_*(B ⋊ G) on each term by x ↦ λ_Y ⊗ j_G(x), and μ^B_r = (λ_B)_* ∘ μ^B, λ_B the quotient map onto B ⋊_r G (Kasparov–Skandalis, Definition 5.1, p. 179). Prove the following.

- μ^B is well defined and does not depend on the universal proper G-space chosen; for countable discrete Γ, RK^Γ_*(EΓ; B) = lim_k KK^Γ_*(C₀(M_k), B).
- For a ∈ KK^G_i(B, B') and x ∈ RK^G_*(EG; B), μ^B(x) ⊗ j_G(a) = μ^(B')(x ⊗_B a). Hence, if a has a left inverse a' ∈ KK^G_(−i)(B', B), a ⊗_(B') a' = 1_B, then μ^B is a retract of μ^(B'): it is injective, surjective or bijective when μ^(B') is (Kasparov–Skandalis, Proposition 5.3, p. 179).

*Needs:* §§4.1 and 11.1; OperatorKTheory §§6.2, 7.1 and 7.2; OperatorAlgebraDynamics D1 and D2.

**Checks.**
- For finite Γ and Y the point, c = 1/|Γ|, p_Y = (1/|Γ|) Σ_γ u_γ is the projection of the trivial representation, and μ^B is the Green–Julg map of OperatorKTheory §7.2.

### 11.3 Representable Kasparov groups and the descent isomorphism

For a σ-compact locally compact G-space Z and G-C₀(Z)-algebras A and B, define ℛKK^G(Z; A, B) as KK^G(A, B) with the additional condition (fa)ξb = aξ(fb) on cycles, for f ∈ C₀(Z), a ∈ A, b ∈ B and ξ in the module, and RKK^G(Z; A₁, B₁) = ℛKK^G(Z; C₀(Z) ⊗ A₁, C₀(Z) ⊗ B₁) (Kasparov, Definition 2.19, p. 161). Prove that these groups are contravariant in Z (Kasparov, Proposition 2.20, p. 162), that the cup-cap product of OperatorKTheory §§7.1 and 7.8 (Kasparov, Theorem 2.14, p. 159) extends to them with the same properties (Kasparov, Proposition 2.21, p. 162), that p : Z → point induces p* : KK^G(A₁, B₁) → RKK^G(Z; A₁, B₁), and the descent isomorphism: for a proper G-space Y and a G-C₀(Y)-algebra B, x ↦ Λ_Y ⊗ j_G(x), with Λ_Y the class of E_Y in ℛKK(Y/G; C₀(Y/G), C₀(Y) ⋊ G), is an isomorphism ℛKK^G_i(Y; C₀(Y), B) ≅ ℛKK_i(Y/G; C₀(Y/G), B ⋊ G), for the given C₀(Y)-structure of B and the C₀(Y/G)-structures of the crossed products, and the right side is K_i(B ⋊ G) when Y/G is compact (Kasparov–Skandalis, Theorem 5.4, p. 180, through the equivariant stabilization of §4.3).

*Needs:* §§4.1, 4.3 and 11.2; OperatorKTheory §§7.1, 7.2 and 7.8.

**Checks.**
- The descent isomorphism uses ℛKK, not the constant-coefficient groups: for trivial G, Y two points and B = C(Y) = ℂ², ℛKK(Y; C(Y), B) = ℤ² = K₀(ℂ²), while RKK(Y; C(Y), B) = ℛKK(Y; ℂ⁴, ℂ⁴) = ℤ⁸.
- For Z a point, RKK^G(Z; A, B) = KK^G(A, B); for trivial G and A₁ = B₁ = ℂ, RKK(Z; ℂ, ℂ) is the representable K-theory of Z, which for compact Z is K⁰(Z).

### 11.4 Induction from finite subgroups

For a finite subgroup F of a countable discrete group Γ and an F-C*-algebra D, the induced algebra Ind_F^Γ D (OperatorAlgebraDynamics D3) is proper over Γ/F, and every Γ-C*-algebra proper over Γ/F is induced from its fibre pD, p the indicator of the identity coset (Guentner–Higson–Trout, Definition 12.2 and Lemma 12.3). Prove that induction RK^F_*(EF; D) = KK^F_*(ℂ, D) → RK^Γ_*(EΓ; Ind_F^Γ D) is an isomorphism, through the adjunction KK^Γ(C₀(Y), Ind_F^Γ D) ≅ KK^F(C₀(Y), D) and the fact that EΓ is a universal proper F-space (§11.1; Guentner–Higson–Trout, Proposition 12.9; Chabert–Echterhoff, Theorem 2.2), and that it carries μ^D for F, the Green–Julg isomorphism of OperatorKTheory §7.2, to μ^(Ind D) for Γ, through the Morita equivalence (Ind_F^Γ D) ⋊ Γ ∼ D ⋊ F of Green's imprimitivity theorem (OperatorAlgebraDynamics D3; Guentner–Higson–Trout, Lemma 13.2; Chabert–Echterhoff, Proposition 2.3). Hence μ^(Ind_F^Γ D) is an isomorphism.

*Needs:* §§4.1, 11.1 and 11.2; OperatorKTheory §7.2; OperatorAlgebraDynamics D3; HilbertModules §3.5.

### 11.5 Assembly for proper coefficient algebras

Let D be a separable G-C*-algebra proper over X. Prove that μ^D and μ^D_r are split surjective, with the right inverse defined through the descent isomorphism of §11.3 on the ideals C₀(U)D, U open invariant with U/G relatively compact (Kasparov–Skandalis, Proposition 5.11, p. 184), and μ^D_r = μ^D because D ⋊ G = D ⋊_r G (§4.2). Prove that for a countable discrete group Γ they are isomorphisms (Guentner–Higson–Trout, Theorem 13.1, in E-theory; Kasparov–Skandalis, Proposition 5.11). Route in the discrete case: X is a union of invariant open sets Γ ×_F U (§4.1), over which the ideals C₀(U)D are induced (§11.4). For invariant open U, U' the extensions of the ideals C₀(U)D give six-term sequences on both sides compatible with μ: on the topological side by the half-exactness of KK^Γ(C₀(Y), ·) for Γ-compact proper Y (Kasparov–Skandalis, Proposition 5.7, p. 181) and its compatibility with boundary maps (Kasparov–Skandalis, Remark 5.10, p. 184), on the analytic side by exactness of full crossed products and the six-term sequence (OperatorAlgebraDynamics D1; OperatorKTheory §3.2). Both sides commute with increasing unions of invariant open sets, the analytic side by continuity of K-theory (OperatorKTheory §2.3), the topological side through the Rips complexes of §11.1 by induction on cells Γ/F × Δⁿ; induction on the number of open sets and the five lemma conclude.

*Needs:* §§4.1, 4.2, 11.1, 11.3 and 11.4; OperatorKTheory §§2.3, 3.2 and 7.2; OperatorAlgebraDynamics D1.

### 11.6 The γ-element and Poincaré duality for the universal proper space

Let Z be a universal proper G-space, A a separable G-C*-algebra proper over a proper G-space, η ∈ KK^G(ℂ, A) and D ∈ KK^G(A, ℂ), with γ = η ⊗_A D and p*(γ) = 1 in RKK^G(Z; ℂ, ℂ). Prove that γ and E = D ⊗_ℂ η ∈ KK^G(A, A) are idempotents and that γ is determined by these properties (Tu, Proposition 5.20 and Remark 5.21, p. 169); that, with E' = j_G(σ_F(E)) for the exterior tensor product σ_F of OperatorKTheory §7.8, the map x ↦ μ^(A ⊗ F)(x ⊗_F σ_F(η)), from K^top_*(G; F) = RK^G_*(EG; F) to K_*((A ⊗ F) ⋊ G), is an isomorphism onto the part K_*((A ⊗ F) ⋊ G)E', with inverse on that part built from D and the descent isomorphism of §11.3, for every separable G-C*-algebra F (Tu, Theorem 5.19, p. 168, the second Poincaré duality, proved through Tu, Lemma 5.11 and Proposition 5.12, pp. 163–164); and that μ^F and μ^F_r are injective, because μ^F(x) ⊗ j_G(σ_F(η)) = μ^(A ⊗ F)(x ⊗_F σ_F(η)) by §11.2 (Tu, Proposition 5.23, p. 169).

*Needs:* §§4.1, 11.2 and 11.3; OperatorKTheory §§7.1, 7.2 and 7.8.

**Checks.**
- If A is itself ℂ with a proper action, that is if G is compact, then γ = 1, E = 1 and the identification is the Green–Julg isomorphism.

### 11.7 The Baum–Connes isomorphism for a-T-menable groups

Prove the theorem: for a second countable locally compact a-T-menable group G and every separable G-C*-algebra B, μ^B : RK^G_*(EG; B) → K_*(B ⋊ G) and μ^B_r : RK^G_*(EG; B) → K_*(B ⋊_r G) are isomorphisms (Higson–Kasparov, Theorem 1.1, p. 25, and Theorem 9.1, p. 72). Route: with H the Hilbert space of a metrically proper action, A(H) is proper (§5.3) and b ⊗_A(H) d = 1 (§9.3), so the hypotheses of §11.6 hold for the proper algebra A(H) ⊗̂ Cl₁, through which the odd classes b and d become even ones (OperatorKTheory §5.4), with γ = 1 and p*(γ) = 1 automatic (Tu, Remark 5.21, p. 169); then j_G(σ_B(γ)) is the identity of K_*(B ⋊ G), η gives a right inverse of μ^B as well as a left one, and μ^B is bijective; μ^B_r = (λ_B)_* ∘ μ^B is bijective because (λ_B)_* is (§10.2) (Tu, Proposition 5.23, p. 169; Higson–Kasparov, Theorem 7.1, p. 60). In particular the conclusion holds for countable amenable groups (§1.3), free groups of countable rank (§1.2), and closed subgroups of a-T-menable groups (§1.1).

For a countable discrete group the isomorphism also follows from §11.5 and the retraction of §11.2: b ⊗ 1_B ∈ KK^Γ_1(B, A(H) ⊗ B) has the left inverse d ⊗ 1_B (OperatorKTheory §7.8), and μ^(A(H) ⊗ B) is bijective.

*Needs:* §§1.1, 1.2, 1.3, 5.3, 9.3, 10.2 and 11.6; OperatorKTheory §§5.4 and 7.8.

**Checks.**
- For compact G both maps are the Green–Julg isomorphism.
- For Γ = ℤ and B = ℂ, EΓ = ℝ and μ is an isomorphism K^ℤ_*(ℝ) ≅ K_*(𝕋) → K_*(C*(ℤ)) = K_*(C(𝕋)), both groups being ℤ in each degree.

### Examples

- Free groups, ℤⁿ, and countable amenable groups such as the lamplighter group (ℤ/2) ≀ ℤ satisfy the Baum–Connes conjecture with coefficients.

### Dependencies

Layer 1, Layer 4, Layer 5, Layer 9 and Layer 10; OperatorKTheory §§2.3, 3.2, 6.2, 7.1, 7.2 and 7.8; OperatorAlgebraDynamics D1, D2 and D3; HilbertModules §3.5; Mathlib proper actions.


## Scope and ownership

This roadmap owns: a-T-menability of second countable locally compact groups, defined by metrically proper affine isometric actions, with its comparison to the Haagerup property of countable discrete groups, the a-T-menability of countable amenable groups, and operators adapted to an affine action (Layer 1); the Bott–Dirac operator of a Euclidean space and of a Hilbert space with its functional calculus (Layers 2 and 3); proper G-C*-algebras, their crossed products, equivariant stabilization over them and the Kasparov modules of their extensions (Layer 4); the C*-algebra A(H) of a Hilbert space (Layer 5); equivariant asymptotic morphisms, their composition, central invariants and the groups {A, B}_G (Layer 6); the comparison maps η and ρ and the product formula over a proper algebra (Layer 7); the continuous field of an adapted operator, the Dirac extension and the Dirac class (Layer 8); the dual-Dirac class and γ = 1 (Layer 9); K-amenability (Layer 10); and the universal proper space, topological K-theory with coefficients, representable Kasparov groups with the descent isomorphism, the assembly maps for proper coefficients, the Poincaré duality of a γ-element and the Baum–Connes isomorphism for a-T-menable groups (Layer 11). The metric properness of §1.1 extends that of CoarseGeometryOfGroupsDictionary §2.2 from discrete groups, and the cutoff functions of §4.1 extend `TauCeti.MulAction.IsCutoff` from discrete groups.

It consumes and does not rebuild:

- OperatorKTheory: K-theory of C*-algebras, Bott periodicity, the six-term sequence, graded Kasparov theory, the Kasparov product, equivariant Kasparov theory, descent to full and to reduced crossed products, the Green–Julg theorem, the exterior tensor product of equivariant classes, and asymptotic morphisms of separable C*-algebras with their composition (OperatorKTheory §§1.3, 2.1–2.3, 3.1, 3.2, 4.3, 5.1, 5.2, 5.4, 6.1–6.3, 7.1, 7.2, 7.3, 7.8 and 9.1–9.3). Layer 6 adds the group action to OperatorKTheory's asymptotic morphisms; the equivariant E-theory groups E_G built from them are not treated.
- HilbertModules: Hilbert modules and adjointable and compact operators, imprimitivity bimodules, countable generation and Kasparov stabilization, C₀(X)-algebras and continuous fields, regular operators and their functional calculus.
- OperatorAlgebraDynamics: full and reduced crossed products and regular representations (D1, D2), induced algebras and Green's imprimitivity theorem (D3), and the translation crossed products of D4.LCAWeyl.
- CStarAlgebras: approximate units, inductive limits, nuclearity and the Choi–Effros lifting theorem.
- UnboundedOperators: self-adjoint operators, their Borel calculus, cores and tensor operators.
- FactorRigidity: positive-definite and conditionally negative definite functions, Schoenberg's theorem and the Haagerup property of discrete groups; AmenableGroups: amenability and Reiter's condition.

The following results of the Higson–Kasparov article are not treated here: the E-theoretic Dirac–dual-Dirac theorem and the E-theoretic assembly map (Theorems 6.5 and 6.8, Corollary 6.9), the reverse product d ⊗_ℂ b = 1 (Theorems 6.11 and 8.6), the description of the Bott–Dirac operator as a de Rham operator (Lemma 2.9), and the computation γ = 1 for SU(n, 1) (Theorem 9.3). The a-T-menability of non-discrete amenable groups is not treated either. Classifying spaces of discrete groups for families of subgroups as G-CW-complexes, and assembly maps in L-theory, belong to AssemblyMapsAndNovikovConjecture; the universal proper space of §11.1 is the locally compact model used for Kasparov theory.

## Exact supplier contracts

### From Mathlib

- `AffineIsometryEquiv` (notation `P ≃ᵃⁱ[𝕜] P₂`) and `AffineIsometryEquiv.linearIsometryEquiv` (`Mathlib/Analysis/Normed/Affine/Isometry.lean`): affine isometries of a real Hilbert space and their linear parts.
- `Filter.cocompact`, `TopologicalSpace.SeparableSpace`, `ProperSMul` (`Mathlib/Topology/Algebra/ProperAction/Basic.lean`) and `ZeroAtInftyContinuousMap` (`Mathlib/Topology/ContinuousMap/ZeroAtInfty.lean`).
- `InnerProductSpace`, `AffineSubspace` and `EuclideanGeometry.orthogonalProjection` (`Mathlib/Geometry/Euclidean/Projection.lean`).
- `ExteriorAlgebra` (`Mathlib/LinearAlgebra/ExteriorAlgebra/Basic.lean`) and `CliffordAlgebra` (`Mathlib/LinearAlgebra/CliffordAlgebra/Basic.lean`), with no Hilbert-space structure on the exterior algebra, which §2.1 constructs.
- `MeasureTheory.Lp`, `SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean`) and `Polynomial.hermite` (`Mathlib/RingTheory/Polynomial/Hermite/Basic.lean`); the completeness of the Hermite functions in L²(ℝ) is a target of §2.3.

### From Tau Ceti

- `TauCeti.HasHaagerupProperty` (`TauCeti/GroupTheory/HaagerupProperty/Basic.lean`): positive-definite functions vanishing along the cofinite filter approximating 1 on finite sets; `TauCeti.hasHaagerupProperty_freeGroup` (`TauCeti/GroupTheory/HaagerupProperty/FreeGroup.lean`, countable rank); `TauCeti.not_hasHaagerupProperty_of_relativePropertyT_top` (`TauCeti/GroupTheory/HaagerupProperty/PropertyT.lean`).
- `TauCeti.Amenable` (`TauCeti/GroupTheory/Amenable/Basic.lean`) and `TauCeti.amenable_iff_exists_sum_tsum_abs_sub_lt` (`TauCeti/GroupTheory/Amenable/DiscreteFoelner.lean`), Reiter's condition for discrete groups.
- `TauCeti.CStarAction` (`TauCeti/Analysis/CStarAlgebra/Action/Basic.lean`): point-norm continuous actions on C*-algebras.
- `TauCeti.CStarAction.FullCrossedProduct` (`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Full.lean`): the full crossed product for a left Haar measure. `TauCeti.CStarAction.regularAlgebra` and `TauCeti.CStarAction.RegularCrossedProduct.fromFull` (`TauCeti/Analysis/CStarAlgebra/Action/CrossedProduct/Regular.lean`): the regular crossed product induced from a representation ρ of the coefficient algebra, which is the reduced crossed product when ρ is faithful, and the quotient map onto it from the full crossed product; independence of ρ is not asserted there.
- `TauCeti.UnitizationKZero` and `TauCeti.UnitizationKZero.map` (`TauCeti/LinearAlgebra/Matrix/ProjectionMonoid/Unitization/Basic.lean`), `TauCeti.UnitizationKOne` and `TauCeti.UnitizationKOne.map` (`TauCeti/Analysis/Matrix/GeneralLinearGroup/Unitization/Basic.lean`): K₀ and K₁ of nonunital C*-algebras through the unitization, and the maps induced by *-homomorphisms.
- `TauCeti.hasHaagerupProperty_of_amenable` (`TauCeti/GroupTheory/HaagerupProperty/Amenable.lean`): amenable discrete groups have the Haagerup property.
- `TauCeti.MulAction.IsCutoff` and `TauCeti.MulAction.isCutoff_div_finsum` (`TauCeti/Topology/Algebra/GroupAction/Cutoff.lean`): cutoff functions for actions of discrete groups, ∑ᶠ g, c (g • x) = 1 with finitely many translates of each compact set meeting the support, with no continuity condition, and their construction.

### From TauCetiRoadmap.OperatorKTheory

§1.3 (K₀ of a nonunital algebra), §2.1 (K₁ of a unital algebra and the polar deformation), §2.2 (nonunital K₁), §2.3 (continuity of K-theory), §3.1 (Bott periodicity and the Bott projection), §3.2 (the six-term sequence), §4.3 (Kasparov's Stinespring theorem for Hilbert modules), §5.1 (gradings, graded tensor products, Clifford algebras and the parity reduction), §5.2 (Kasparov cycles and KK), §5.4 (degrees and periodicity), §6.1 (quasicentral approximate units and the technical theorem), §6.2 (the Kasparov product), §6.3 (KK-equivalences induce isomorphisms), §7.1 (equivariant Kasparov theory and its product), §7.2 (descent and the Green–Julg theorem), §7.3 (reduced descent with its identity, product, homotopy and full-to-reduced comparison laws), §7.8 (the exterior tensor product σ_B : KK_G(A, D) → KK_G(A ⊗ B, D ⊗ B) and its compatibility with products), §§9.1–9.3 (asymptotic morphisms, uniform representatives and composition). Assumed as stated there, with its conventions.

### From TauCetiRoadmap.HilbertModules

Layer 2 (adjointable and compact operators), §3.5 (imprimitivity bimodules), §§4.1–4.2 (countable generation and Kasparov stabilization), §5.1 (C₀(X)-algebras and continuous fields), §§6.2 and 6.4 (regular operators and their functional calculus).

### From TauCetiRoadmap.OperatorAlgebraDynamics

D1 (covariant representations and full crossed products, exactness for invariant ideals), D2 (regular representations, reduced crossed products, weak containment and amenability), D3 (induced algebras, Green's imprimitivity theorem, C₀(G) ⋊ G ≅ K(L²G)), D4.LCAWeyl (translation covariance and the Weyl dictionary).

### From TauCetiRoadmap.CStarAlgebras

§1.4 (approximate units), §5.4 (inductive limits), §6.5 (permanence of nuclearity), §7.2 (completely positive liftings and the Choi–Effros theorem).

### From TauCetiRoadmap.OperatorTheory

UnboundedOperators UO-A01–UO-A03 (spectral integrals, adjoints, sums and products), UO-E01 (cores), UO-F01 (tensor operators).

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

§2.2 (`IsMetricallyProperAction`: metrically proper actions of a group on a pseudometric space).

### From TauCetiRoadmap.FactorRigidity

§4.1 (positive-definite and conditionally negative definite functions, Schoenberg's theorem, the Haagerup property and `TauCeti.HasHaagerupProperty`).

### From TauCetiRoadmap.AmenableGroups

§5.2 (Reiter's condition for amenable discrete groups).

## Provenance

A Lean 4 formalization of the dual-Dirac and Dirac construction and of the retraction of the unit through a proper algebra, in a Kasparov category of its own, is in the repository FireflySentinel/bost-conjecture (Apache 2.0) at commit e307ddc0bfa0274174429fe1b5e99170f1af3673, directory `lean/Bost/Amenable`: the Bott–Dirac and Hermite analysis (`HigsonKasparov*.lean`, `Hermite*.lean`, `Gaussian.lean`), adapted operators and continuous fields, cutoff functions and slices of proper actions (`ProperCutoff.lean`, `ProperSlice*.lean`), the completely positive lifting of §4.4 (`CompletelyPositiveLifting.lean`), Reiter functions and invariant means (`Reiter.lean`, `Mean.lean`, `Haagerup.lean`), and in `Asymptotic/` the asymptotic morphisms, the maps of Layer 7 (`Eta*.lean`, `Rho*.lean`, `Lemma75*.lean`) and the final statement `exists_isIso_dual_product_amenable` in `Asymptotic/AssemblyAmenable.lean`. It is a source, not the specification: its carriers differ from those of OperatorKTheory, and every target above is stated for the carriers of Tau Ceti and its suppliers.

## References

- N. Higson and G. Kasparov, *E-theory and KK-theory for groups which act properly and isometrically on Hilbert space*, Invent. Math. 144 (2001), 23–74, doi:10.1007/s002220000118. Cited as Higson–Kasparov, by statement number and page.
- G. Kasparov and G. Skandalis, *Groups acting properly on "bolic" spaces and the Novikov conjecture*, Ann. of Math. (2) 158 (2003), 165–206. Cited as Kasparov–Skandalis.
- E. Guentner, N. Higson and J. Trout, *Equivariant E-theory for C*-algebras*, Mem. Amer. Math. Soc. 148 (2000), no. 703. Cited as Guentner–Higson–Trout, by statement number.
- J. Chabert and S. Echterhoff, *Permanence properties of the Baum–Connes conjecture*, Doc. Math. 6 (2001), 127–183. Cited as Chabert–Echterhoff.
- M. E. B. Bekka, P.-A. Cherix and A. Valette, *Proper affine isometric actions of amenable groups*, in *Novikov conjectures, index theorems and rigidity*, London Math. Soc. Lecture Note Ser., Cambridge University Press, 1995, 1–4.
- G. G. Kasparov, *Equivariant KK-theory and the Novikov conjecture*, Invent. Math. 91 (1988), 147–201. Cited as Kasparov.
- J.-L. Tu, *La conjecture de Novikov pour les feuilletages hyperboliques*, K-Theory 16 (1999), 129–184. Cited as Tu.
- J. Cuntz, *K-theoretic amenability for discrete groups*, J. Reine Angew. Math. 344 (1983), 180–195.
- P. Julg and A. Valette, *K-theoretic amenability for SL₂(ℚ_p), and the action on the associated tree*, J. Funct. Anal. 58 (1984), 194–215.
