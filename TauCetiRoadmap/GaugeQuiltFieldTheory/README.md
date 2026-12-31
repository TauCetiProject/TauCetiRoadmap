# Roadmap: connected symplectic gauge field theory and quilted sewing

**Summary.** Fix a rank `r ≥ 1` and a degree `d` coprime to `r`. To a closed connected oriented surface `X` of genus `g`, carrying a rank-`r` Hermitian bundle `P` of degree `d` and a unitary connection `δ` on its determinant line, gauge theory attaches the moduli space `M(P,δ)` of unitary connections on `P` with central curvature and determinant connection exactly `δ`, modulo gauge transformations of determinant one. Holonomy identifies it with the tuples `(A₁,B₁,…,A_g,B_g)` in `SU(r)` satisfying `[A₁,B₁]⋯[A_g,B_g] = ζ·1`, `ζ = exp(2πi d/r)`, modulo simultaneous conjugation. Following Wehrheim and Woodward, this roadmap builds from them a (2+1)-dimensional field theory: a surface goes to an integral `A∞` category of generalized Lagrangian branes in `M(P,δ)`, and a connected bordism, cut into elementary pieces, to the composite of the quilted Floer functors of their Lagrangian correspondences. Throughout, `(r,d)` is fixed, bordisms and their intermediate surfaces are connected, bundles carry determinant data, coefficients are integral and gradings are `ℤ/4`.

The headline theorems are these. If `ζ` is a primitive `r`-th root of unity, the relation `[A,B] = ζ·1` has a solution in `SU(r)`, unique up to simultaneous conjugation; for every genus `g ≥ 1` the solutions of `[A₁,B₁]⋯[A_g,B_g] = ζ·1` modulo conjugation form a simply connected space; and an element of `SU(r)` commuting with every entry of a solution is central. For `r ≥ 2` and `g ≥ 2`, `M(P,δ)` is a compact, connected, simply connected symplectic manifold of dimension `(2g−2)(r²−1)` with even Chern numbers and `c₁ = 2r[Ω]`, for the form `Ω` built from the pairing `−tr(ξη)/(4π²)`; it is a point on the torus and empty on the sphere. If `Y` is an elementary bordism between surfaces of positive genus, a cylinder or a single one- or two-handle, restricting connections to the two ends embeds the moduli of `Y` as a compact, simply connected, relatively spin Lagrangian correspondence, which need not be spin: for `r = 2`, `d = 1` and the handle from genus two to genus three it is not. Finally, the quilted functors of these correspondences assemble into a functor from the bundle-decorated connected (2+1)-bordism category to a category `A∞(4)/S` of integral `ℤ/4`-graded cohomologically unital `A∞` categories with shift, whose morphisms are classes of shift-equivariant unital functors up to shifts. This is Wehrheim–Woodward's connected Floer field theory, here for every coprime degree and with coherent rather than strict shift equivariance.

In Tau Ceti, the roadmap specializes the surface gauge theory of SymplecticGeometry/HamiltonianReduction to fixed determinant and coprime degree, and takes bundles, holonomy and spin lifts from SmoothBundlesConnections and SpinGeometry. HeegaardFloer and FukayaTheory provide the Fredholm and pseudoholomorphic analysis and the ordinary Floer theory of branes, on which the quilts are built here. Tau Ceti's `ℤ`-graded `A∞` categories and DGAInfinity's functor categories carry the algebra. InstantonFloerTheory takes the rank-two odd-degree surface moduli of Layer 1, and nothing else, for its Atiyah–Floer comparison.

Below, Layer 0 defines the decorated bordism category; Layer 1 builds the surface moduli, their relation model and normalizations; Layer 2 the elementary correspondences with their spin, orientation, grading and monotonicity data; Layer 3 the connected Cerf relations; Layer 4 the quilt categories, their zero extensions, the quilted analysis and the target `A∞(4)/S`; Layer 5 assembles the field theory.

## Conventions

1. **Rank, degree and twist.** `r ≥ 1` and `d ∈ ℤ` with `gcd(r,d) = 1` are fixed; `ζ = exp(2πi d/r)` and `z_(r,d) = ζ·I_r`. For `r ≥ 1`, `ζ` is a primitive `r`-th root of unity exactly when `gcd(r,d) = 1`, and `z_(r,d)` depends only on `d mod r`. The statements on the relation model are made for every primitive `r`-th root `ζ` (Mathlib's `IsPrimitiveRoot ζ r`), which covers every coprime degree. Surfaces are closed, connected, oriented and smooth, of genus `g`.
2. **Matrices and gauge action.** `u(r)` is the Lie algebra of anti-Hermitian matrices and `su(r)` its trace-free part. The covariant derivative is `d + A`, and gauge transformations act on the left, `g·A = gAg⁻¹ − (dg)g⁻¹`, with infinitesimal generator `−d_Aξ`, as in HamiltonianReduction R5.
3. **Normalization.** On `su(r)`, `B(ξ,η) = −tr(ξη)/(4π²)`; on `u(1) = iℝ` the same formula reads `B(ξ,η) = −ξη/(4π²)`. The surface form is `Ω(a,b) = ∫_X B(a∧b)` on trace-free one-forms. The determinant convention is `c₁(det P) = [iF_δ/(2π)]`, so the fixed-determinant equation is `F_A = (F_δ/r)·I_r`. The monotonicity constant is `τ_WW = 1/(2r)` in `[Ω] = τ_WW·c₁`. Wehrheim–Woodward's form, built from the basic inner product `−Tr(ξη)` (Remark 3.2.2(b) and eq. (26)), is `ω_WW = 4π²Ω`, and the unnormalized pairing `−∫_X tr(a∧b)` equals `4π²Ω`. Rescaling a form by a positive constant keeps its Lagrangian submanifolds, its compatible almost complex structures and monotonicity, and multiplies `τ` by that constant. In FukayaTheory's monotone convention, `ω(B) = 2τc₁(B)` on spherical classes and `ω(β) = τμ(β)` on relative classes, the constant is `τ_FK = τ_WW/2 = 1/(4r)` (§2.6).
4. **Negative factors and correspondences.** `M⁻` is `M` with the form `−ω` and the almost complex structure `−J`. A Lagrangian correspondence from `M_-` to `M_+` is a Lagrangian submanifold of `M_-⁻ × M_+`, whose form is `−pr₁*ω_- + pr₂*ω_+`. Tau Ceti's `TauCeti.SmoothTwoForm.twistedProd σ τ` is `pr₁*σ − pr₂*τ` on `M × N`; with `σ = ω_-` and `τ = ω_+` it is the negative of the form used here, and has the same Lagrangian submanifolds. The geometric composite of `L_01 ⊂ M_0⁻ × M_1` and `L_12 ⊂ M_1⁻ × M_2` is the image `L_02` of the fiber product `L_01 ×_(M_1) L_12` in `M_0⁻ × M_2`. A bordism from `X_0` to `X_1` followed by one from `X_1` to `X_2` composes to a bordism from `X_0` to `X_2`; functors compose as maps, `GF = G∘F` applying `F` first.
5. **Gradings and signs.** `A∞` operations are cohomological: the differential has degree one and `|m_k| = 2 − k`, read modulo four on the `ℤ/4`-graded categories of Layer 4. Inputs are in Keller's order `(a_k,…,a₁)`, with `m₂(g,f) = g∘f`, as for `TauCeti.AInfinityCategory`. Tensor products of maps carry the Koszul sign `(f⊗g)(x⊗y) = (−1)^(|g||x|) f(x)⊗g(y)` (DGAInfinity, Standing conventions). A grading of a Lagrangian is a lift to a chosen fourfold Maslov cover.
6. **Determinant lines.** The determinant line of a Fredholm operator `D` is `det(coker D)*⊗det(ker D)`, of parity `ind D mod 2`; exchanging two entire determinant blocks costs `(−1)^(ind D₁·ind D₂)`. HeegaardFloer F0.0 orders its fibers `det(ker D)⊗det(coker D)*`; §2.5 constructs the comparison of the two orders.
7. **Bordisms.** A bordism is compact, connected, oriented and smooth, with its boundary parametrized by `X_-⁻ ⊔ X_+`. Elementary bordisms are those of Wehrheim–Woodward Definition 2.2.1(b): bordisms carrying a Morse function adapted to the two ends, with connected level sets and at most one critical point; with none it is a cylinder, and a single critical point has index one or two (Remark 2.2.4). Compression bodies and Heegaard splittings are those of Definition 2.2.6. Cerf decompositions have connected intermediate surfaces; no zero- or three-handle and no disconnected surface occurs.
8. **Labels and names.** Other roadmaps cite Layer `k` of this roadmap as GQk; §2.2 and §2.3 are GQ2a and GQ2b, and §§2.4–2.6 are GQ2c. `Suggested.lean` declares, in `TauCetiRoadmap.GaugeQuiltFieldTheory`, the definitions `relationSet` and `relationModuli` and the theorems `relationModuli_genus_one`, `relationSet_stabilizer_central` and `relationModuli_simplyConnected`. Every other target is named in prose.

## Layer 0: the decorated connected bordism category

### 0.1 Decorated surfaces and decorated bordisms

Define the decorated connected bordism category for the fixed `(r,d)`. An object is a decorated surface `(X, P, Λ, δ, θ)`: a closed connected oriented smooth surface `X`, a rank-`r` Hermitian bundle `P → X`, a Hermitian line bundle `Λ` of degree `d` (the determinant line) with a unitary connection `δ`, and the selected determinant identification `θ : det P ≅ Λ`. A morphism from `(X_-, P_-, Λ_-, δ_-, θ_-)` to `(X_+, P_+, Λ_+, δ_+, θ_+)` is an equivalence class of decorated bordisms: a compact connected oriented smooth three-manifold `Y` with an orientation-preserving parametrization `∂Y ≅ X_-⁻ ⊔ X_+` of its incoming and outgoing boundary, a rank-`r` Hermitian bundle `Q → Y`, a Hermitian line bundle `Λ_Q` with a unitary connection `δ_Q` and an identification `θ_Q : det Q ≅ Λ_Q`, together with isomorphisms over the boundary parametrization identifying the restriction of `(Q, Λ_Q, δ_Q, θ_Q)` with the exact boundary data `(P_±, Λ_±, δ_±, θ_±)`. Two decorated bordisms are equivalent when a diffeomorphism compatible with the boundary parametrizations is covered by bundle isomorphisms preserving the determinant lines, their connections and identifications, and commuting with the boundary identifications. Equal boundary degrees alone do not identify the bundles or their relative boundary identifications. Construct composition by gluing along collars, the bundles, determinant lines and connections being glued through the boundary identifications, and the identity of a decorated surface as the cylinder `[0,1] × X` with the pulled-back data. Equivalence, collars and gluing preserve all these data. Prove that composition is well defined on equivalence classes, independent of the collars, associative and unital, and construct the diffeomorphism laws (Wehrheim–Woodward, *Floer field theory for coprime rank and degree*, Definitions 2.2.1 and 2.2.6 for the elementary and Heegaard bordisms; the bundle decorations are added here).

- Composition of equivalence classes of decorated bordisms is associative, and the product cylinders `[0,1] × X` with the pulled-back data are two-sided identities.
- A determinant-preserving diffeomorphism of decorated surfaces, that is, an orientation-preserving diffeomorphism covered by a bundle isomorphism compatible with `Λ`, `δ` and `θ`, has a mapping cylinder, which is an invertible morphism; the mapping cylinder of the identity is the identity, and mapping cylinders compose as the diffeomorphisms do.
- Reversing the orientation of a decorated bordism and exchanging its ends gives a decorated bordism in the opposite direction; reversing twice gives back the original class.

*Needs:* GeometricTopology §1.1 (smooth collars) and §1.3 (gluing along the boundary); SmoothBundlesConnections Layers 1–3 (bundles, the determinant line, connections); Wehrheim–Woodward Definitions 2.2.1 and 2.2.6.

### Examples

- The two ends of a decorated bordism have the same degree: `⟨c₁(Λ_Q), [X_+]⟩ − ⟨c₁(Λ_Q), [X_-]⟩` is the pairing of `c₁(Λ_Q)` with the image of `[∂Y] = [X_+] − [X_-]` in `H₂(Y)`, which vanishes because `[∂Y]` is the boundary of the relative fundamental class of `Y`. So the category with fixed `d` is closed under composition, and a bordism between surfaces of different degrees carries no decoration.
- The identity of `(X, P, Λ, δ, θ)` is `[0,1] × X` with `pr*P`, `pr*Λ`, `pr*δ` and `pr*θ`, and the identity identifications at both ends.
- A compression body from a surface of genus `g` to one of genus `g + 1`, obtained by attaching a single one-handle, is an elementary bordism; a Heegaard splitting cuts a connected bordism into two compression bodies along a connected Heegaard surface (Wehrheim–Woodward Definition 2.2.6).

### Dependencies

GeometricTopology §§1.1 and 1.3 (collars, gluing along the boundary). SmoothBundlesConnections B1–B3 (Hermitian bundles, determinant lines, unitary connections). Mathlib's smooth manifolds with corners.

## Layer 1: fixed determinant and coprime surface moduli

### 1.1 The fixed-determinant moduli and the adapter from R5

Consume HamiltonianReduction R5 for closed-surface connections, Sobolev gauges, central curvature, the smooth and rough quotient topologies and holonomy. Use the conventions above: anti-Hermitian matrices, covariant derivative `d + A`, the left action `g·A = gAg⁻¹ − (dg)g⁻¹`, on trace-free matrices the pairing `B(ξ,η) = −tr(ξη)/(4π²)` and the reduced form induced by `Ω(a,b) = ∫_X B(a∧b)`, and the determinant convention `c₁(det P) = [iF_δ/(2π)]`, so that the fixed-determinant equation is `F_A = (F_δ/r)·I_r`. R5 is stated for a fixed but arbitrary positive definite `Ad`-invariant inner product; construct the adapter that applies it with `B`, including its moment-map sign, curvature, Chern–Weil and integral-class normalizations.

Define `M(P,δ)` as the space of central-curvature unitary connections on `P` whose induced connection on the determinant line is exactly `δ` (through `θ`), modulo determinant-one unitary gauge transformations. Keep three objects distinct: the ineffective finite center (the constant gauge transformations in `μ_r·I_r`, which act trivially), the effective quotient group, and the stabilizers of individual connections.

- The constant central gauge transformations `μ_r·I_r` act trivially on the fixed-determinant central-curvature connections; for `g ≥ 1`, where these connections exist and have central stabilizers, they form the global ineffective kernel of the determinant-one gauge group.
- At a connection whose trace-free stabilizer Lie algebra vanishes, the tangent space of `M(P,δ)` is the first cohomology `H¹_A` of the trace-free deformation complex `Ω⁰(su(P)) → Ω¹(su(P)) → Ω²(su(P))` with both maps `d_A`, and `Ω` is nondegenerate on it.

*Needs:* HamiltonianReduction R5 (the surface quotient, moment map, central-curvature level and stabilizers); SmoothBundlesConnections Layers 3–4 (connections, curvature, the gauge group).

### 1.2 The twisted relation model

Prove the comparison of `M(P,δ)` with the twisted `SU(r)` relation model

    z_(r,d) = exp(2πi d/r)·I_r,    [A_1,B_1]⋯[A_g,B_g] = z_(r,d).

Choose the punctured-surface generators so that the product of commutators represents the positively oriented loop enclosing the removed disc, and prove the sign dictionary with parallel transport for `d + A`. Include the determinant transport and the lift choices in the comparison. Do not replace it by an ordinary flat `U(r)` character variety when `d ≠ 0`, and do not assert that an action by `H¹(X;μ_r)` is free on every coarse quotient. Construct the finite-quotient and groupoid comparisons with their isotropy.

The representation model is stated on native carriers. For a complex number `ζ` define `relationSet r ζ g` as the set of tuples `(A_1,B_1,…,A_g,B_g)` in Mathlib's `Matrix.specialUnitaryGroup (Fin r) ℂ` whose ordered product of group commutators (`⁅a,b⁆ = a*b*a⁻¹*b⁻¹`, Mathlib's `commutatorElement`) is the scalar matrix `ζ·1`, and `relationModuli r ζ g` as its quotient by simultaneous conjugation: the orbit relation `MulAction.orbitRel` of `ConjAct` on the ambient tuples, pulled back to the subtype, with the quotient topology. With `ζ = exp(2πi d/r)` the hypothesis `IsPrimitiveRoot ζ r` is exactly `gcd(r,d) = 1`, so primitive `r`-th roots cover every coprime degree. Prove that `M(P,δ)` is homeomorphic to `relationModuli r ζ g` for this `ζ`, through the holonomies of a determinant connection whose curvature is concentrated near a base point (Wehrheim–Woodward Remark 3.3.7, eq. (31)).

- `relationSet r ζ g` is a closed, hence compact, subset of `(SU(r) × SU(r))^g` and is invariant under simultaneous conjugation; `relationModuli r ζ g` is compact and Hausdorff.
- For `r ≥ 1` and `g = 0`, `relationSet r ζ 0` is the one-point space when `ζ = 1` and is empty otherwise.
- The map `(A_j,B_j)_j ↦ (B_(g+1−j), A_(g+1−j))_j` inverts the ordered product of commutators, so it is a conjugation-equivariant homeomorphism from `relationSet r ζ g` onto `relationSet r ζ⁻¹ g`. It relates the two models that the sign dictionary distinguishes; reversing the orientation of `X` replaces `d` by `−d`, hence `ζ` by `ζ⁻¹`.
- For central elements `c_j, c'_j ∈ μ_r·1`, `(A_j,B_j) ↦ (c_jA_j, c'_jB_j)` preserves `relationSet r ζ g` and commutes with conjugation; this is the action of `H¹(X;μ_r)` on the model, which need not be free on `relationModuli r ζ g` (fourth Check below).
- For `r = 1` the group `SU(1)` is trivial, the only primitive first root of unity is `1`, and `relationModuli 1 1 g` is a point for every `g`.

For `r ≥ 1` and `IsPrimitiveRoot ζ r`, prove:

- `relationModuli_genus_one`: the genus-one relation `[A,B] = ζ·1` has a solution, unique up to simultaneous `SU(r)`-conjugation (Wehrheim–Woodward Theorem 3.3.3(c)). A route: `A^r` and `B^r` are scalars, the eigenvalues of `A` form one coset of `μ_r` fixed by `det A = 1`, and the irreducible representation of the finite Heisenberg group with central character `ζ` is unique; clock and shift matrices rescaled into `SU(r)` give existence.
- `relationSet_stabilizer_central`: for every genus `g` (including `g = 0`, where the relation set is empty when `r ≥ 2`), an element `u` of `SU(r)` commuting with every entry of a solution lies in the center. Route: an eigenspace `V` of `u`, of dimension `m`, is preserved by all `A_j, B_j`; the determinant of the restricted commutator product is `1 = ζ^m`, so `r ∣ m` and `V = ℂ^r`. This is the finite-group form of the parallel-subbundle exclusion of Wehrheim–Woodward, proof of Theorem 3.3.3, and gives freeness of the effective `PSU(r)` action of §2.2.
- `relationModuli_simplyConnected`: for every genus `g ≥ 1`, `relationModuli r ζ g` is simply connected (Wehrheim–Woodward Theorem 3.3.3, final clause, whose proof cites Atiyah–Bott Theorem 9.12). Genus one and rank one give a point. A route passes through the comparison with `M(P,δ)` and the Atiyah–Bott stratification.

**Checks.**

- `r = 2`, `ζ = −1`: `A = diag(i,−i)` and `B` the rotation matrix with rows `(0,1)`, `(−1,0)` lie in `SU(2)` and satisfy `ABA⁻¹B⁻¹ = −1`; the untwisted relation `[A,B] = 1` would instead admit the non-free point `(1,1)`, whose stabilizer is all of `SU(2)`.
- `g = 0`, `r = 2`, `ζ = −1`: the empty product is `1 ≠ −1`, so `relationSet 2 (−1) 0` is empty and the sphere moduli is empty; `r = 1`, `ζ = 1` gives a point for every `g`.
- Non-coprime `r = 2`, `ζ = 1`, `g = 1`: commuting pairs of diagonal matrices are fixed by the non-central torus, and the quotient is the pillowcase `(T×T)/(ℤ/2)`, a 2-sphere, not a point; this is why the primitive-root hypothesis is carried by all three statements.
- `r = 2`, `ζ = −1`, `g = 1`, the pair of the first Check: `BAB⁻¹ = −A` and `ABA⁻¹ = −B`, so every sign change `(A,B) ↦ (±A,±B)` stays in the conjugation orbit. The residual `H¹(X;ℤ/2)` action on the rank-two odd moduli of §1.6 is therefore not free.
- Existence for every `r`: the clock matrix `diag(1, ζ, …, ζ^(r−1))` and the cyclic shift satisfy `CSC⁻¹S⁻¹ = ζ·1` (or `ζ⁻¹·1` with the other cyclic direction), and dividing each by an `r`-th root of its determinant puts them in `SU(r)` without changing the commutator; for `r = 2` this recovers the pair of the first Check up to conjugation. A version requiring `A` and `B` to be the unscaled clock and shift would fail for even `r`, where their determinants are `−1`.

*Needs:* Mathlib `Matrix.specialUnitaryGroup`, `commutatorElement`, `ConjAct`, `MulAction.orbitRel`, `IsPrimitiveRoot`, `Subgroup.center`, `SimplyConnectedSpace` and the quotient topology; Tau Ceti `TauCeti.Matrix.isCompact_specialUnitaryGroup`; for the comparison and the simple connectivity, §1.1, HamiltonianReduction R5 (continuous holonomy) and SmoothBundlesConnections Layer 5 (parallel transport and the flat-holonomy correspondence); Wehrheim–Woodward Theorem 3.3.3 and Remark 3.3.7.

### 1.3 The smooth symplectic quotient in rank at least two

For `r ≥ 2`, prove that coprimality excludes proper parallel subbundles and gives trace-free stabilizer Lie algebra zero: a parallel splitting into summands of ranks `k` and `r − k` with `0 < k < r` would give the first summand the non-integral degree `kd/r` (Wehrheim–Woodward, proof of Theorem 3.3.3). Use surface duality to obtain the vanishing of the trace-free obstruction space, then construct the compact smooth symplectic quotient and its comparison with the representation model of §1.2. Include all genera: on `S²` the moduli is empty; on `T²` it is a point; for `g ≥ 2` prove compactness, connectedness, simple connectivity and dimension `(2g−2)(r²−1)` (Wehrheim–Woodward Theorem 3.3.3(a)–(c) and its final clause). The symplectic form is a smooth two-form satisfying Tau Ceti's `TauCeti.SmoothTwoForm.IsSymplectic` on the smooth quotient. Establish even Chern evaluations, `⟨c₁(M(P,δ)), H₂(M(P,δ))⟩ ⊂ 2ℤ`, and

    c₁(M(P,δ)) = 2r[Ω],    [Ω] = τ_WW·c₁,    τ_WW = 1/(2r).

Wehrheim–Woodward display their form with the basic inner product `⟨ξ,ζ⟩ = −Tr(ξζ)` and no `1/(4π²)` (Remark 3.2.2(b) and eq. (26)); so `Ω = ω_WW/(4π²)`, and `c₁ = 2r[Ω]` is the statement that holds, for the Atiyah–Bott normalization `Ω` (Theorem 3.3.3(a), whose monotonicity clause its proof takes from Proposition 3.3.2 with the dual Coxeter number `c = r` of `SU(r)`; the proof of Proposition 3.3.2 cites the Drezet–Narasimhan theorem for `c₁ = 2c[ω]`). The Checks below witness the constant.

**Checks.**

- Rank one, the normalization witness: for flat `U(1)` connections `A = iα` on a surface of genus `g`, with the same formula `B(ξ,η) = −ξη/(4π²)` on `u(1) = iℝ`, the gauge action is `α ↦ α − dθ` with `θ : X → ℝ/2πℤ`, so the flat moduli is the Jacobian `H¹(X;ℝ)/2πH¹(X;ℤ)`. On lattice generators `2πe_j`, `2πf_j` with `∫_X e_j∧f_j = 1` the form `Ω` takes the value `(1/(4π²))·(2π)²·1 = 1`, an integral class. The form `∫_X(−tr)(a∧b)` without the `1/(4π²)` takes the value `4π²` there, so it is `4π²` times an integral class and no relation `c₁ = 2r[ω]` with integral `c₁` can hold for it.
- `r = 2`: `α`, the generator of `H²(N_g;ℤ)`, is twice the symplectic class and `c₁(TN_g) = 2α` (Scaduto–Stoffregen, *The cohomology of rank two stable bundle moduli*, introduction and §4.2), so `c₁ = 4[Ω] = 2r[Ω]` and `τ_WW = 1/4`; the wrong normalization `B = −tr` would read `c₁ = (1/π²)[ω]`.
- Dimension by counting the relation model: `2g` matrices in `SU(r)` give `2g(r²−1)` parameters, the relation in `SU(r)` removes `r²−1` and the free effective `PSU(r)` action removes `r²−1`, leaving `(2g−2)(r²−1)`; for `r = 3`, `g = 2` this is `16`. With `U(r)` holonomies the relation still imposes only `r²−1` conditions, a product of commutators having determinant one, and the count gives `2g·r² − 2(r²−1) = (2g−2)(r²−1) + 2g`; the extra `2g` is the torus of determinant connections, which fixing `δ` removes, so a definition without the determinant condition has the wrong dimension.

*Needs:* §§1.1–1.2; HamiltonianReduction R5 (surface duality `H²_A ≅ (H⁰_A)*`, the Kuranishi thickening at the central-curvature level, the splitting `k = z ⊕ [k,k]`, finite residual stabilizers); CharacteristicClasses C3.2 (Chern classes); Tau Ceti `TauCeti.SmoothTwoForm.IsSymplectic`; Wehrheim–Woodward Remark 3.2.2(b), eq. (26), Proposition 3.3.2 and Theorem 3.3.3; Scaduto–Stoffregen, *The cohomology of rank two stable bundle moduli*, §4.2.

### 1.4 Rank one

For `r = 1`, prove directly that the fixed-determinant moduli is a point for every genus and every integer `d`, including zero and negative degrees. The point has no nonconstant disc classes; Maslov divisibility, rather than existence of a class of Maslov number four, is the uniform grading statement.

**Checks.**

- `r = 1`: the moduli is a point, both sides of `c₁ = 2r[Ω]` vanish, and `τ_WW = 1/2` carries no information; this is why the rank-one grading statement is Maslov divisibility and not the existence of a Maslov-four class.

*Needs:* §1.1.

### 1.5 Naturality and line tensoring

Construct naturality under determinant-preserving surface diffeomorphisms and bundle identifications: such a diffeomorphism, covered by a bundle isomorphism compatible with the determinant data, induces a symplectomorphism of the moduli by pullback, and two bundle isomorphisms covering the same diffeomorphism induce the same one (Wehrheim–Woodward Lemma 3.3.6 for the undecorated form). For a line bundle with connection `(L,a)` of degree `ℓ`, construct the tensoring comparison `P ↦ P⊗L`, `d ↦ d + rℓ`, `δ ↦ δ + r a`. Prove preservation of the trace-free connection, the deformation complex, the projective holonomy, the central relation and the symplectic form. This reduces the rank-`r ≥ 2` surface results to a positive coprime residue `1 ≤ d′ ≤ r−1`. To transport the decorated bordism data, construct the actual line-bundle extensions over `Q`, the relative determinant identifications and their compatibility with gluing (Layer 0); choices on boundary surfaces alone do not establish that comparison. Their coherence with the Cerf moves is part of §5.1.

**Checks.**

- The twist `z_(r,d) = exp(2πi d/r)·I_r` depends only on `d mod r`, and tensoring with a line of degree `ℓ` shifts `d` by `rℓ`, so the relation model is unchanged: for `r = 3`, `d = 5`, `ℓ = −1` gives `d′ = 2` with the same `ζ = exp(4πi/3)`. A rule shifting the degree by `ℓ` instead would change `ζ` (`d = 4` gives `exp(2πi/3)`) and could leave the coprime range (`d = 3`).

*Needs:* §§1.1–1.3; SmoothBundlesConnections Layers 2–3 (tensor products of bundles and of connections); Layer 0 (decorated bordisms, for the extensions over `Q`); Wehrheim–Woodward Lemma 3.3.6.

### 1.6 Rank two, odd degree

For `r = 2` and odd `d`, `M(P,δ)` is the odd `SO(3)` surface moduli. Prove the following facts about it. The connection induced on `ad P = su(P)` by a connection with determinant connection exactly `δ` is an `SO(3)` connection on `ad P`, where `w₂(ad P)` is `d mod 2`, which is nonzero, and central curvature `F_A = (F_δ/2)·I₂` is flatness of the induced connection (Daemi–Fukaya–Lipyanskiy, proof of Lemma 2.43, for the `U(2)` lift with fixed determinant connection). The determinant-one gauge group acts through its quotient by `±1`. That quotient embeds as a normal subgroup of the full `SO(3)` gauge group, with quotient group `H¹(X;ℤ/2)` (Daemi–Fukaya–Lipyanskiy, Remark 2.2, whose kernel `ℤ/2⊕ℤ/2` is one `±1` per component of their two-component surface). This quotient acts on `M(P,δ)` by tensoring with flat real lines, which on holonomies is `(A_j,B_j) ↦ (±A_j,±B_j)` (Daemi–Fukaya–Lipyanskiy, proof of Lemma 2.43, the holonomy `(−1)^(l(γ))·hol_γ`). The surface value is the determinant-one quotient `M(P,δ)`. The full `SO(3)` quotient `M(P,δ)/H¹(X;ℤ/2)` keeps isotropy and is not a surface value here.

The two normalizations compare as follows. The pairing `−tr₂(ξη) = 4π²·B(ξ,η)`, with the same anti-Hermitian matrices, fundamental trace and left gauge action, is the one InstantonFloerTheory IF0 uses. Prove that the unnormalized pairing `−∫_X tr₂(a∧b)` equals `4π²·Ω(a,b)`, so for `r = 2` its class is `4π²τ_WW·c₁ = π²·c₁` (Daemi–Fukaya–Lipyanskiy eq. (2.5) has this shape, with their trace taken through the inner product of the `SO(3)` bundle `ad P`; positivity of their metric (2.4) makes that trace a positive multiple of `tr₂`, a constant their text does not fix). Rescaling by the positive constant `4π²` preserves Lagrangian submanifolds, compatible almost complex structures and monotonicity; the constant `τ` in `[ω] = τ·c₁` is multiplied by `4π²`. On `X`, the `L²` pairing `−(1/(4π²))∫_X tr₂(a∧*b)`, normalized as the pairing of IF0 on three-manifolds, equals `Ω(a,*b)`. With the representation model and the genus-one point above, this is the surface input that InstantonFloerTheory IF9 takes for its Atiyah–Floer comparison (Downstream consumers below).

*Needs:* §§1.1–1.3 and §1.5; SmoothBundlesConnections Layer 2 (the adjoint bundle) and Layer 4 (the gauge group); CharacteristicClasses C3.2 (Stiefel–Whitney classes and the mod-two reduction of Chern classes); AlgebraicTopology §6.1 (cohomology with `ℤ/2` coefficients); Daemi–Fukaya–Lipyanskiy Remark 2.2, eq. (2.5) and Lemma 2.43.

### Examples

- `r = 2`, `d = 1`, `g = 2`: `M(P,δ)` is a compact simply connected symplectic six-manifold with `c₁ = 4[Ω]`, and the generator `α` of its second integral cohomology is `2[Ω]`.
- `r = 3`, `g = 2`: `M(P,δ)` has dimension `16` for `d ≡ 1` and for `d ≡ 2 mod 3`; tensoring with a line of degree `−1` takes `d = 4` to `d = 1`.
- On the torus, for every `r ≥ 1`, the moduli is the point of `relationModuli_genus_one`; on the sphere it is empty for `r ≥ 2` and a point for `r = 1`.
- The degree `d = 0` with `r ≥ 2` is excluded: the untwisted relation model has reducible points with positive-dimensional stabilizers (the pillowcase Check of §1.2).

### Dependencies

Layer 0 (§1.5). HamiltonianReduction R5 (surface gauge theory, moment map, central-curvature level, stabilizers, surface duality, holonomy). SmoothBundlesConnections B2–B5 (bundles, connections, gauge group, holonomy). CharacteristicClasses C3.2 (Chern and Stiefel–Whitney classes). AlgebraicTopology §6.1 (cohomology with coefficients). Mathlib's special unitary group, commutators, conjugation action, orbit relation, primitive roots and quotient topology. Tau Ceti's compactness of `SU(r)` and its smooth symplectic forms.

## Layer 2: elementary connected bordism correspondences

### 2.1 Elementary correspondences

Construct the three-dimensional boundary application by a finite-holonomy route. For a compact compression body (Wehrheim–Woodward Definition 2.2.6) and its decorated bundle `Q`, construct finite CW and fundamental-group presentations, the projective holonomy carrier with its central relators, and the determinant transport and lift groupoid selecting `Q`'s actual topological class. Define residual conjugation, stabilizers, end restriction and gluing on these carriers. Establish their comparison with smooth fixed-determinant central-curvature connections and smooth gauge transformations. Prove quotient-topological, smooth-locus and relative deformation/cohomology comparisons, not only a bijection of orbit sets.

Reuse SmoothBundlesConnections B2–B5 for smooth bundles, parallel transport, gauge covariance and flat-holonomy groupoids. Apply flat transport to the trace-free/projective part and construct its determinant/central lift adapter here. Use DifferentialGeometry for local integration and de Rham calculus and AlgebraicTopology for finite cochains and local-coefficient duality. Construct the boundary-relative de Rham/finite-cochain and restriction comparisons for this application. R5 provides the surface ends; its two-dimensional `s > 1` Sobolev estimates are not a three-dimensional boundary theorem.

For each elementary connected one- or two-handle bordism, and for cylinders, define the restriction map from the moduli `M(Q)` of the decorated bundle `Q` to `M(P_-)⁻ × M(P_+)`. State and prove the required endpoint fundamental-group surjectivity, the trace-free absolute and relative `H⁰, H¹, H²` assertions and the gauge-extension statements for the specified piece (Wehrheim–Woodward Lemma 3.4.4(a)–(b3), stated there for a compression body between surfaces of positive genus). Prove that its image is an embedded compact simply connected oriented Lagrangian correspondence, Lagrangian for the form of `M(P_-)⁻ × M(P_+)` in the sense of Tau Ceti's `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap` (Wehrheim–Woodward Theorem 3.4.3, without its absolute-spin clause). Its orientation data are the relative-spin structures of §2.3 below; absolute spin of every elementary support is not asserted. A general three-bordism is represented by its sequence of elementary correspondences; its full connection moduli need not be smooth or embedded.

**Checks.**

- The cylinder `Q = [0,1] × P` over `[0,1] × X` with the product determinant data: `π₁([0,1] × X) = π₁(X)`, so `M(Q) = M(P)` and the restriction map is the diagonal `M(P) → M(P)⁻ × M(P)`, whose image has dimension `(2g−2)(r²−1)`, half of the product; a definition of `M(Q)` by pairs of end classes alone would give the whole product, which is not Lagrangian.
- The one-handle `r = 2`, `g = 1 → 2`: `π₁(Y) = π₁(T²) * ℤ`, the new holonomy `C` ranges over `SU(2)` and the relation `[A,B] = −1` is unchanged, so `M(Q) = L_1 ≅ S³` of the first Check of §2.3, of dimension `3 = (2g−1)(r²−1)`; Lemma 3.4.4(b2) embeds `H¹(Y;ad)` into `H¹(X_+;ad)`, of dimension `6`, and the restriction to the genus-one end is the constant map to the point `M(P_-)`.
- The one-handle from the sphere, `r ≥ 2`, `g = 0 → 1`: the central relation on the torus end reads `[C,1] = 1 = z_(r,d)`, which fails for `r ≥ 2`, so `M(Q)` is empty, as is its target `M(P_-)⁻ × M(P_+) = ∅ × M(P_+)`; a definition of `M(Q)` by representations of `π₁(Y) = ℤ` without the central relation would give the nonempty `SU(r)/conj`. Lemma 3.4.4 does not apply here (both ends must have positive genus); this is the empty correspondence of the sphere branch of §2.6.

*Needs:* §0.1 (decorated bordisms); Layer 1 (the surface values and their representation model, §§1.1–1.3); SmoothBundlesConnections Layers 2–5; DifferentialGeometry Layers 5, 6 and 8; AlgebraicTopology §2.6, Layer 4 and Layer 6; HamiltonianReduction R5 (the surface ends); Tau Ceti `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`; Wehrheim–Woodward Definitions 2.2.1 and 2.2.6, Lemma 3.4.4 and Theorem 3.4.3.

### 2.2 Evaluation bundles and surface spin data

For a nonempty rank-`r ≥ 2` genus-`g` surface value `N_g = M(P,δ)`, use the irreducible twisted-relation level `R_g` and its free **effective** `PSU(r)` action. Thus `P_g = R_g → N_g` is a principal `PSU(r)` bundle, not a principal `SU(r)` bundle obtained by retaining its ineffective center. Intrinsically it is the projective framing bundle at an auxiliary surface point, with the determinant and central-lift identifications of Layer 1. Construct

    E_g = P_g ×_Ad su(r)  (rank k = r²−1),    η_g = w₂(E_g),
    B_g = 0 for g even,  B_g = E_g for g odd,    b_g = w₂(B_g) = (g mod 2)·η_g.

Use the invariant metric and a fixed orientation on `su(r)`; the connected adjoint action preserves both. Construct the principal/associated-bundle, smooth and holonomy/deformation comparisons, including the genus-one point. For rank one take `E_g = B_g = 0`; for an empty surface value use the unique empty data. On point values stabilize by trivial oriented bundles when a positive-rank spin-cover model is needed. No assumption that `η_g = 0` is made.

Construct a stable tangent spin lift `σ_g` on each nonempty `N_g` of Layer 1. The integral argument is: simple connectivity and even Chern evaluations imply that `c₁(TN_g)` is divisible by two in integral cohomology, hence `w₂(TN_g) = 0`. Prove the universal-coefficient step, including absence of a hidden two-torsion exception. Choose a compatible almost complex structure and a line `D_g` with an isomorphism `D_g² ≅ det_ℂ(TN_g)`; pull back the cover `{(U,z) : det U = z²}` of the unitary frame bundle and its map to the stable spin cover. Retain the chosen isomorphism and spin lift. Contractibility of compatible almost complex structures and the `H¹(N_g;ℤ/2) = 0` spin-lift torsor provide comparison classes, not a postulated canonical strict lift of every diffeomorphism to one chosen spin principal bundle.

For every oriented bundle `E`, construct the distinguished stable spin lift `δ(E)` of the **ordered** double `E⊕E`. It is induced by the lift of `SO(k) → SO(2k)`, `A ↦ diag(A,A)`. For a coordinate-plane rotation the lift is the product of its two Clifford half-angle rotations; a full turn contributes two minus signs, so the product closes. Prove independence of the rotation presentation and the lift's unit, pullback and ordered direct-sum laws. Pin all block-permutation signs by the corresponding ordered frame maps. This construction needs no spin lift of `E` itself. For an incoming factor `M⁻`, use `−J`: in real dimension `2m` its complex orientation differs by `(−1)^m`. Transport the stable tangent spin lift through the identity on `TM` and multiplication by `(−1)^m` on one added trivial line; retain that ordered orientation adapter in the dual and cap comparisons. The background bundle and its mod-two class are unchanged. This pins the negative-factor convention without declaring its orientation change invisible.

**Checks.**

- Rank one: `R_g` is a point for every genus, `PSU(1)` is trivial, `E_g = B_g = 0` and `η_g = b_g = 0`, and the stable tangent spin lift of the point value is the trivial lift. A definition that kept the ineffective center and called `R_g → N_g` a principal `SU(r)` bundle would, for `r ≥ 2`, not describe a principal bundle at all: the center acts trivially on `R_g`.
- `r = 2`, `g = 2`: `E_2` is the adjoint three-plane bundle of the free `SO(3)` bundle `R_2 → N_2`, with `p₁(E_2) = β` (Newstead's class `β ∈ H⁴(N_2;ℤ)`) and `η_2 = w₂(E_2) = α mod 2 ≠ 0` (Scaduto–Stoffregen, *The cohomology of rank two stable bundle moduli*, introduction), while `w₂(TN_2) = 0` because `c₁(TN_2) = 2α`; so `E_2` is not spin although `N_2` is.
- The parity switch at `g = 2, 3`: `B_2 = 0`, `b_2 = 0`, `B_3 = E_3`, `b_3 = η_3`. On the handle `L_2` of §2.3, `q*η_3 = p*η_2` and `w₂(TL_2) = p*η_2`, so `p*b_2 + q*b_3 = p*η_2` as the relative-spin identity requires; the uniform choices `B_g = E_g` for every `g` (which give `2p*η_2 = 0`) and `B_g = 0` for every `g` (which give `0`) both fail it when `η_2 ≠ 0`, since the identity section of `L_2` makes `p*` injective.
- `δ(E)` for `k = 1`: `SO(1)` is trivial, the lift is the identity of `Spin(2)`, and `δ(ℝ)` is the trivial stable spin lift of `ℝ²`.
- The full-turn count: the rotation by `θ` in the plane `(e₁,e₂)` lifts to `cos(θ/2) + sin(θ/2)e₁e₂` in `Spin(k)`, and `diag(R_θ,R_θ)` lifts to the product `(cos(θ/2) + sin(θ/2)e₁e₂)(cos(θ/2) + sin(θ/2)e_(k+1)e_(k+2))` in `Spin(2k)`, the two factors commuting; at `θ = 2π` each factor is `−1` and the product is `+1`, so the lift of the generating loop of `π₁(SO(k))` closes and `A ↦ diag(A,A)` lifts to `Spin(2k)` for `k ≥ 2`. The one-block map `A ↦ diag(A,1)` has no lift: the same loop lifts to a path ending at `−1`.
- Whitney: for oriented `E`, `w₂(E⊕E) = 2w₂(E) + w₁(E)² = 0`, consistent with the existence of `δ(E)`; `E_2 ⊕ ℝ³` with `η_2 ≠ 0` has `w₂ ≠ 0`, so no lift exists for the pairing of `E_2` with a trivial bundle of the same rank, and the doubling is essential.

*Needs:* §1.2 (`relationSet_stabilizer_central`), §1.3 (simple connectivity, even Chern evaluations); SpinGeometry Layer 4 (spin lifts, `w₂`, stabilization, direct sum, the `H¹(−;ℤ/2)` torsor); CharacteristicClasses C3.2 (Whitney sum formula, `w₂` as the mod-two reduction of `c₁` for complex bundles); SmoothBundlesConnections Layers 1–2 and 5; AlgebraicTopology §6.1 (universal coefficients and the coefficient sequence of `0 → ℤ → ℤ → ℤ/2 → 0`); Scaduto–Stoffregen, *On Newstead's Mayer–Vietoris argument*, introduction, and *The cohomology of rank two stable bundle moduli*, introduction.

### 2.3 Handle relative-spin lifts and the rank-two nonspin example

In an increasing-genus handle normal form the new holonomies are `(C,1)` (Wehrheim–Woodward Lemma 3.4.5). Construct the model and endpoint maps

    L_g = P_g ×_conj SU(r),    p : L_g → N_g,    q : L_g → N_(g+1).

Projective framings at the surviving boundary point give an isomorphism `q*P_(g+1) ≅ p*P_g`, with its determinant/central-lift adapter; consequently `q*E_(g+1) ≅ p*E_g`. Right logarithmic differentiation `v ↦ vC⁻¹` identifies the vertical tangent with `p*E_g`, equivariantly for conjugation (Wehrheim–Woodward Lemma 3.4.5, the vertical tangent as the associated bundle). Split the exact tangent sequence by an invariant horizontal connection; the space of such splittings is affine and contractible. Obtain the oriented stable isomorphisms

    TL_g ≃ p*TN_g ⊕ p*E_g,    TL_g ⊕ p*B_g ⊕ q*B_(g+1) ≃ p*(TN_g ⊕ E_g ⊕ E_g).

Transport `p*σ_g ⊕ p*δ(E_g)` through this **specified** isomorphism. This is the relative-spin lift for the ambient background bundle `pr_-*B_g ⊕ pr_+*B_(g+1)` on `N_g⁻ × N_(g+1)`; in particular

    w₂(TL_g) = p*η_g = p*b_g + q*b_(g+1).

Construct the two parity cases explicitly, including their ordered reidentifications; do not replace this lift by its obstruction equality. Use the swapped endpoint maps for the decreasing handle, with the orientation/degree and ordered-frame reversal maps. For a product cylinder use the diagonal, the tangent spin lift and `δ(B_g)` on `TN_g ⊕ B_g ⊕ B_g`; for a mapping cylinder transport them to the graph of the symplectomorphism of §1.5. Construct inverse, unit and transpose comparisons with these choices. Rank-one and genus-one point cases use the trivial lifts; empty supports have no orientation line to choose. The construction applies in every finite dimension arising from the declared ranks and genera, without a rank-parity restriction or any reduction of integer coprime degrees.

The rank-two example `r = 2`, `d = 1`, `g = 2 → 3` is not spin. Here `E_g` is the nontrivial adjoint three-plane bundle, `L_g = S(ℝ⊕E_g)` has the identity section `s`, and `s*TL_g ≅ TN_g ⊕ E_g`. Prove `w₂(TN_g) = 0` and `w₂(E_g) = α mod 2 ≠ 0`, so `L_g` is not spin. For this even genus the ambient backgrounds are `(0, E_(g+1))` and the doubled-bundle construction still gives the relative-spin lift. Distinguish the literal absolute-spin claim in Wehrheim–Woodward Theorem 3.4.3 from the relative-spin statement above; its associated-bundle holonomy model does not turn a principal `PSU(r)` bundle into a principal `SU(r)` bundle. The characteristic-class comparison uses the transgression and tangent-Chern statements of the Scaduto–Stoffregen references (*On Newstead's Mayer–Vietoris argument*, Proposition 1; *The cohomology of rank two stable bundle moduli*, introduction and §4.2), not a conjectural Betti recursion. Include the genus-one-to-two and rank-one examples separately.

**Checks.**

- `g = 1`, `r = 2`: `N_1` is a point and `R_1` a single free `PSU(2)` orbit, so `L_1 ≅ SU(2) = S³`, embedded by `q` as the classes `[A,B,C,1]` with `[A,B] = −1` in the six-dimensional `N_2`; its dimension `r²−1 = 3` is half of `dim(N_1⁻ × N_2) = 6`.
- Dimension count: `dim L_g = (2g−2)(r²−1) + (r²−1) = (2g−1)(r²−1)`, half of `dim(N_g × N_(g+1)) = (4g−2)(r²−1)`; a model that let the new holonomy `C` range over `U(r)` would have dimension `(2g−2)(r²−1) + r²` and could not be Lagrangian.
- `r = 2`, `g = 2 → 3`: `w₂(TL_2) = p*η_2 ≠ 0` while `w₂(TN_2) = 0`, so `L_2` is not spin; the relative-spin lift exists for the background `(0, E_3)`, and `p*b_2 + q*b_3 = q*η_3 = p*η_2` is `w₂(TL_2)`, as the identity requires.

*Needs:* §2.2 (`E_g`, `B_g`, `σ_g`, `δ`); §1.2 (`relationSet_stabilizer_central`, the genus-one point); §1.5 (the symplectomorphism of a determinant-preserving diffeomorphism); SpinGeometry Layer 4; CharacteristicClasses C3.2 (Whitney sum formula); Wehrheim–Woodward Lemma 3.4.5; Scaduto–Stoffregen, both references, as located above.

### 2.4 Stabilization, composition and choice transport

Use SpinGeometry G4 for spin covers, pullback, stabilization/direct sum and spin-lift groupoids, SmoothBundlesConnections B1–B2 for the bundles, and FukayaTheory FK1.1 for relative-spin skeletal presentations and orientation-line change laws. Construct their gauge-moduli adapters here. Restrict the global `B_g` and handle lifts to the required ambient three-skeleta and support two-skeleta, retaining cellular approximation/comparison homotopies. A background class, a merely named lift or an orientation of `L` is not this datum.

For a transverse embedded composition `F = L_01 ×_(M_1) L_12 ≅ L_02`, use the ordered exact sequence with last map `(v,w) ↦ dq_01(v) − dp_12(w)`. Its stable tangent identification is

    (TL_01 ⊕ B_0 ⊕ B_1) ⊕ (TL_12 ⊕ B_1 ⊕ B_2) ≃ (TL_02 ⊕ B_0 ⊕ B_2) ⊕ (TM_1 ⊕ B_1 ⊕ B_1)

on `F`, with every bundle pulled back along its projection. Define the composed lift by transporting the two factor lifts and cancelling the **chosen** spin lift `σ_(M_1) ⊕ δ(B_1)` on the last summand. Give the cancellation as an operation on stable spin bundles, together with independence of horizontal splittings and trivial stabilizations. Derive the induced orientation-line map from this exact sequence and the graded determinant-line functor; determinant blocks are reordered with their Koszul signs. Prove associativity by comparing both cancellations in the single ordered direct sum for three seams, and prove the pentagon, the diagonal unit and the reversal/double-reversal relations. This cancellation construction precedes its Cerf (§3.2) and strip-shrinking (§4.3) applications; transverse embeddedness alone is not a spin comparison.

Construct the evaluation-bundle isomorphisms under base-point/holonomy-presentation changes, determinant-preserving surface and bordism diffeomorphisms, and the line-tensoring maps of §1.5. The trace-free adjoint bundle is unchanged by a central line tensor, so these comparisons carry `η_g`, `B_g`, the tangent stabilization and the doubled spin lift. Paths used to move an evaluation point and all relative determinant identifications remain comparison data. On the simply connected surface values and elementary supports, prove the vanishing of the relevant `H¹` lift torsors and identify the resulting spin-structure classes. Construct orientation-line comparisons on the full change groupoid, prove that the residual constant spin-deck automorphism does not change a determinant orientation, and prove identity/composition and isotopy laws there. This is descent of the orientation construction, not a strict mapping-class-group action on one chosen principal spin bundle. For other admissible branes retain FukayaTheory's `H¹`/relative-background twist and sign; their different decorations are not identified.

*Needs:* §§2.2–2.3; SpinGeometry Layer 4; SmoothBundlesConnections Layers 1–2; FukayaTheory FK1.1 (relative-spin skeletal presentations, orientation-line change laws); AlgebraicTopology Layer 4 (cellular approximation); HeegaardFloer F1.4 (determinant lines).

### 2.5 Orientation lines of quilted operators

For the orientation application, stabilize each seam frame by its pulled-back background frame and use the given spin lift to select its boundary trivialization class. Cap the ordered ends by the standard real Cauchy–Riemann disc operators; give the resulting closed complex operator its complex orientation. Define the orientation of the uncapped operator through the gluing exact sequence with those ordered cap determinant lines. Prove stabilization and spin-frame homotopy invariance; retain the FukayaTheory FK1.1 boundary/background twist sign if the lift changes. Use determinant lines in the order `det(coker D)*⊗det(ker D)`, with parity `ind D mod 2`; exchanging two entire determinant blocks gives `(−1)^(ind D₁·ind D₂)` (the universal gluing and seam-composition signs of Wehrheim–Woodward, *Orientations for pseudoholomorphic quilts*, Theorem 1.0.1, are derived here in this order). HeegaardFloer F0.0 orders its fibers as `det(ker D)⊗det(coker D)*`; construct the isomorphism of determinant line bundles over a Fredholm family between the two orders, fiberwise the exchange of the two graded factors with its Koszul sign `(−1)^(dim ker D·dim coker D)`, and prove it compatible with the stabilized determinant charts of F0.0 and with the gluing exact sequence; every sign stated here in this order is read on F0.0's bundle through this isomorphism. Define all seam-collapse, cap and strip maps by this same ordered exact-sequence construction, and compare the two orders of several gluings in the single glued operator. Prove the resulting associativity, boundary-stratum and diffeomorphism diagrams under the Lagrangian-domain and Fredholm hypotheses. This constructs the signed comparison problem before quilt counts; neither the tangent class computation nor this orientation construction gives transversality, exclusion of figure-eight bubbles or analytic strip shrinking, which are targets of §4.3.

**Checks.**

- The reorder isomorphism at an invertible `D`: `ker D = coker D = 0`, the sign is `(−1)^(0·0) = +1`, and both orders are the canonical trivialization `ℝ` of the fiber.
- The reorder isomorphism at an index-zero `D` with one-dimensional kernel and cokernel, such as `diag(0,1,…,1)` on `ℝⁿ`: the sign is `(−1)^(1·1) = −1`. In the family `diag(t,1,…,1)`, `t ∈ [0,1]`, the sign is `−1` at `t = 0` and `+1` for `t > 0`, so the fiberwise sign is not locally constant and the identification of the two bundles is a constructed isomorphism checked in F0.0's stabilized charts, not a relabeling of fibers; a map that ignored the sign would change the sign of every gluing comparison through such an operator.

*Needs:* §2.4; FukayaTheory FK1.1 (the boundary/background twist sign); HeegaardFloer F0.0 (the Fredholm determinant line bundle and its stabilized charts) and F1.4 (determinant-line conventions); Wehrheim–Woodward, *Orientations for pseudoholomorphic quilts*, Theorem 1.0.1.

### 2.6 Gradings, backgrounds and monotonicity

Carry the same `(r,d)`, determinant transports and identifications, central relation and residual center through every restriction. Construct the induced 4-grading, orientations, background classes and relative-spin structures. Prove the ambient/product and relative monotonicity formulas with the negative incoming symplectic form. For the monotone convention `ω(B) = 2τc₁(B)` on spherical classes and `ω(β) = τμ(β)` on relative classes of FukayaTheory FK3.1 and FK6.1, the adapter is

    ω(β) = τ_FK·μ(β),    τ_FK = τ_WW/2 = 1/(4r).

For a simply connected Lagrangian in the chosen product ambient, lift relative disc classes through the homotopy exact sequence and prove `μ(β) = 2c₁(A)` and `ω(β) = τ_WW·c₁(A)`. Even Chern evaluations imply `μ ∈ 4ℤ`. Handle point and empty boundary values separately, including the empty correspondences for the rank-`r ≥ 2` sphere branch. Rank-one elementary correspondences are point correspondences.

**Checks.**

- `r = 2`: `τ_WW = 1/4` and `τ_FK = 1/8`; a sphere class of Chern number `2` has Maslov index `4` and `Ω`-area `τ_WW·2 = 1/2 = τ_FK·4`; the adapter `τ_FK = τ_WW` would give it area `1`.
- Rank one: every disc class in the point value is constant, `ω(β) = 0 = μ(β)`, and the relation holds with no Maslov-four class; `μ ∈ 4ℤ` is the grading statement.
- The incoming factor: on `M⁻` the form is `−ω` and the almost complex structure `−J`, so `c₁(M⁻) = −c₁(M)` and `[−ω] = τ_WW·c₁(M⁻)` with the same `τ_WW`; a sphere class of Chern number `2` in `M`, viewed in `M⁻`, has Chern number `−2`, Maslov index `−4` and area `−1/2 = τ_FK·(−4)`, so the adapter is unchanged on the incoming factor.

*Needs:* §§2.1–2.4; Layer 1 (`c₁ = 2r[Ω]`, even Chern evaluations, §1.4); FukayaTheory FK3.1 and FK6.1 (the monotone convention); HeegaardFloer F1.4 (Maslov conventions); CharacteristicClasses C3.2 (Chern classes).

### Examples

- The cylinder over a genus-two surface with `r = 2` gives the diagonal of `N_2⁻ × N_2`, with the tangent spin lift and `δ(B_2) = δ(0)` as its relative-spin data.
- The handle `g = 1 → 2` for `r = 2` gives the three-sphere `L_1 ⊂ N_2`, a Lagrangian sphere in a six-manifold. Its background is `(B_1, B_2) = (E_1, 0)`, where `E_1` is a trivial three-plane over the point `N_1`, so `b_1 = b_2 = 0` and `w₂(TL_1) = 0`; as `H¹(S³;ℤ/2) = 0`, the transported relative-spin lift is unique up to isomorphism.
- The handle `g = 2 → 3` for `r = 2` gives the non-spin `L_2 ⊂ N_2⁻ × N_3` with background `(0, E_3)`.
- Every correspondence with a genus-zero end has empty support when `r ≥ 2`, and every rank-one correspondence is the point correspondence `pt ⊂ pt⁻ × pt`.

### Dependencies

Layer 0 (decorated bordisms). Layer 1 (surface values, relation model, `c₁ = 2r[Ω]`, line tensoring). SmoothBundlesConnections B1–B5. DifferentialGeometry Layers 5, 6 and 8 (integration and Stokes, de Rham complex, de Rham theorem). AlgebraicTopology §2.6, Layers 4 and 6 (local coefficients, cellular approximation, cochains and duality). CharacteristicClasses C3.2. SpinGeometry G4. FukayaTheory FK1.1, FK3.1 and FK6.1. HeegaardFloer F0.0 and F1.4. Tau Ceti's Lagrangian maps.

## Layer 3: connected Cerf comparison

### 3.1 Connected Cerf decompositions and moves

Construct connected Cerf decompositions of decorated connected bordisms, with connected intermediate surfaces, elementary one- and two-handle pieces and cylinders (Wehrheim–Woodward Definitions 2.2.1 and 2.2.2; existence through Morse data, Lemma 2.2.5). Enumerate the allowed critical-point cancellation, cylinder insertion/removal and critical-point reordering moves (Wehrheim–Woodward Definition 2.2.9). Prove the connected Cerf theorem in the decorated setting: any two connected Cerf decompositions of a decorated connected bordism are related, up to equivalence, by a finite sequence of these moves (Wehrheim–Woodward Theorem 2.2.11 and the remarks on its proof).

The comparison of two decompositions rests on two theorems about a compact triad `(W; V₀, V₁)` of dimension `m` and the smooth functions `f : W → [0,1]` with `f⁻¹(0) = V₀`, `f⁻¹(1) = V₁` and no critical point on `∂W`, both owned by the CerfTheory roadmap and consumed here as stated there, in the case of an absolute triad (no frozen region).

- *One-parameter Cerf theory* (CerfTheory §§1.2, 2.3, 2.4 and 2.5). The excellent functions, Morse with pairwise distinct critical values, form an open dense set; the birth–death and crossing functions form a submanifold of codimension one of the functions of codimension at most one; generic paths with given excellent ends are dense and open, so any two excellent functions are joined by a generic path, at each exceptional time of which a cancelling pair of critical points of indices `k` and `k + 1` is born or dies (CerfTheory §2.2's normal form `c(t) + x₁³ + σ(t)x₁ + Q_k`) or two critical values cross with distinct speeds.
- *Connected level sets* (CerfTheory §3.5, connected-level-set form). If `W` is connected, `m ≥ 3`, and `V₀`, `V₁` are nonempty, any two excellent functions on the triad whose level sets are all connected are joined by a generic path along which every function has connected level sets (Gay–Kirby, *Indefinite Morse 2-functions; broken fibrations and generalizations*, Theorem 1.4, the case of maps to `[0,1]`). Every bordism of Layer 0 is connected and oriented with nonempty connected ends, so the theorem applies for `m = 3`; a generic path of the first theorem between two such functions need not keep the level sets connected (Wehrheim–Woodward, remarks on the proof of Theorem 2.2.11).

A route to the connected Cerf theorem (Wehrheim–Woodward, remarks on the proof of Theorem 2.2.11): every Cerf decomposition comes from a Morse datum (Remark 2.2.3); join the functions of two Morse data by a path as in the second theorem (CerfTheory §3.5); between consecutive exceptional times the decompositions are equivalent, by the flow of a vector field tangent to smoothly moving separating levels; across a crossing they differ by a critical-point switch, and across a birth or death by a critical-point cancellation or creation; with the function fixed, moving the separating levels inserts or removes cylinders.

Lift the moves to comparisons of the decorated bundles and determinant connections, preserving the boundary parametrizations and the central relation. Prove the extension principle for the decorated category: an assignment of objects to decorated surfaces and of morphisms to elementary decorated bordisms, sending the product cylinder `[0,1] × X` with the pulled-back data, the identity of §0.1, to the identity and satisfying the Cerf relations for cylindrical composites, critical-point switches and composites with a cylinder, extends uniquely to a functor on the decorated connected bordism category (Wehrheim–Woodward Theorem 2.2.13).

*Needs:* §0.1; GeometricTopology §1.3 (handle attachment) and §1.3.1 (Morse functions on compact manifolds with boundary); CerfTheory §§1.2, 2.2, 2.3, 2.4 and 2.5 (the one-parameter Cerf theorem on absolute triads, with the birth–death normal form and generic paths) and §3.5 (its connected-level-set form); Wehrheim–Woodward Definitions 2.2.1, 2.2.2 and 2.2.9, Remark 2.2.3, Lemma 2.2.5 and Theorems 2.2.11 and 2.2.13.

### 3.2 Geometric replacements and their signed comparisons

Construct the restriction/gauge-extension and absolute/relative cohomology calculations for every move of §3.1; use them to identify the correspondence fiber products and restriction images. Prove transverse smooth embedded composition in each geometric replacement and prove that the replacement correspondence is itself admissible: compact, simply connected, oriented, 4-graded and relatively spin.

For each connected Cerf replacement, pull the frame and evaluation bundles of §2.2 back to the common restriction carrier. Use its finite relative cochain/deformation complexes to identify the tangent exact sequences. A canceling cell pair is stabilized and then contracted as an acyclic pair; a critical-point interchange is the ordered block permutation. Construct these maps and their spin lifts before applying the relative-spin cancellation of §2.4, with its intermediate `TM ⊕ 2B` spin cancellation and its restriction/evaluation-bundle comparisons, to construct the lift of the replacement and its comparison with the chosen lift of the replacement support, using the simple connectivity proved above at this scope. Then prove the determinant-line comparison diagrams for cancellation/insertion, critical-point interchange, inverse moves and the relations among successive moves by associativity of these ordered exact-sequence maps. Agreement of `w₂` or uniqueness of a spin-structure class alone is not a proof of a signed Cerf relation. §4.3 transports these maps to orientations of quilted operators, cap/strip gluing and strip shrinking, preserving every grading and sign. No additional spin structure on the source surface or three-bordism is added to the original bordism carrier.

Transport the fourfold Maslov cover and phase lifts separately. Establish the signed determinant/orientation-line relations, compatibility with concatenation and coherence between successive moves on the connected Cerf change groupoid; uniqueness of a spin class is not substituted for those diagrams. The result is a decomposition-independent connected bordism assignment (Wehrheim–Woodward Theorem 2.2.13, applied as in the proof of Theorem 3.5.1). It does not introduce disconnected intermediate levels or zero-/three-handle pieces through an unstated extension of the source category.

*Needs:* §3.1; Layer 2 (§§2.1–2.6); SmoothBundlesConnections Layer 5; AlgebraicTopology Layer 4 and Layer 6; Wehrheim–Woodward Lemma 3.4.4 and the proof of Theorem 3.5.1.

### Examples

- Cylinder cancellation for a correspondence `L ⊂ M_0⁻ × M_1` composed with the diagonal of `M_1`: the fiber product `L ×_(M_1) Δ_(M_1)` is cut out transversally, its image is `L`, and the cancellation of §2.4 against `σ_(M_1) ⊕ δ(B_1)` returns the chosen lift of `L`.
- A critical-point cancellation replaces a one-handle from genus `g` to `g + 1` followed by a cancelling two-handle back to genus `g` by the cylinder over the genus-`g` surface (Wehrheim–Woodward Definition 2.2.9(a)). The Cerf relation of §3.2 for this move says that the geometric composite of the handle correspondence `L_g ⊂ N_g⁻ × N_(g+1)` with the correspondence of the two-handle is transverse, embedded and equal to the diagonal of `N_g`, with the cylinder's relative-spin lift.

### Dependencies

Layer 0 (decorated bordisms). Layer 2 (elementary correspondences and their relative-spin, orientation and grading data). GeometricTopology §1.3 and §1.3.1 (handle attachment, Morse functions on manifolds with boundary). CerfTheory §§2.5 and 3.5 (one-parameter Cerf theory on compact triads and its connected-level-set form). SmoothBundlesConnections B5. AlgebraicTopology Layers 4 and 6.

## Layer 4: integral generalized quilt categories and sewing

### 4.1 Objects, operations and coefficients

Use compact simply connected monotone symplectic intermediate manifolds with `τ_WW = 1/(2r)`, even Chern evaluations and a chosen fourfold Maslov cover. Equip each with an oriented background bundle on its ambient three-skeleton, its `w₂` class and the stable tangent spin lift obtained by the even-Chern argument of §2.2. The gauge surface values use the specific `B_g`, `b_g` of §2.2; the other intermediate targets retain arbitrary compatible background presentations of FukayaTheory FK1.1, not a fictitious gauge evaluation bundle. An admissible generalized object of `C(M)` is a finite sequence from `pt = M₀` to `M_m = M` whose factors are compact simply connected oriented relatively spin Lagrangian correspondences `L_(j−1,j) ⊂ M_(j−1)⁻ × M_j`, with relative-spin lifts on their two-skeleta for the pulled-back endpoint backgrounds, their comparison data and 4-gradings. Include the length-zero point object when `M = pt`. Pin the finite-sequence carriers, isomorphisms and a small universe/skeleton and prove invariance under those choices. Do not identify every object with an ordinary embedded endpoint Lagrangian.

Define the Hom complex between two such objects by the cyclic quilt construction. Define positive-arity higher operations by quilted polygon counts, with the cohomological convention `|m_k| = 2 − k` modulo four and differential degree one. Use integral orientation-line coefficients, with the tensor/Koszul and chord-sign dictionary of FukayaTheory FK0 and DGAInfinity. Construct the ordinary-quilt specialization to FukayaTheory's carriers and signs. Own fixed-end, fixed-index and fixed-arity quilt energy bounds and finite support of the rigid counts before using unweighted integral sums. Construct scalar extension and its compatibility with operations and functors.

Establish zero curvature on this sector. The ordinary-disc calculation of §2.6 excludes positive-area Maslov-two discs; separately prove the quilt bubble/index and energy statements needed for generalized objects and seams. Establish `m₀ = 0`, the `A∞` equations, integral determinant-line orientations and gluing signs. Categories containing other curved branes are not used in this uncurved assignment.

Choose a cohomologically unital model. Construct quilt identity cycles, their cohomological units, and coherent unit natural transformations, including their closed degree-zero representatives and composition laws. Functors preserve these units. Construct the unital `H⁰` functor categories and their composition/equivalences; units of individual Hom cohomologies alone do not provide this structure. Construct the comparison with the Wehrheim–Woodward homotopy model on these generalized objects (Wehrheim–Woodward Definitions 4.1.3 and 4.1.5; Ma'u–Wehrheim–Woodward Theorem 1.1, in the version of 23 February 2018). No strictification or homological transfer that needs field coefficients is assumed over `ℤ`.

**Checks.**

- A length-one object `(pt → M)` is an ordinary brane `L ⊂ pt⁻ × M = M` with the data of FukayaTheory FK1.1, and the Hom complex of two length-one objects is the ordinary Floer complex of the two branes in `M`, with FukayaTheory's signed strip counts (FK4.1) in its monotone setting (FK6.1): the cyclic quilt has one patch in `M` and no seam; a Hom complex that counted a seam for the trivial factor `pt` would double the patches.
- The length-zero object exists only for `M = pt`; for `M ≠ pt` every object has at least one factor, so the point-quilt category `C(pt)` has the empty sequence and the categories `C(M)`, `M ≠ pt`, do not, which is why the rank-one point values and the empty value of the zero extension of §4.2 are not confused.
- The degrees modulo four: `|m₁| = 1`, `|m₂| = 0`, `|m₃| = 3`; every term `m_(k−j+1)(…, m_j(…), …)` of the `A∞` equation in arity `k` has degree `3−k`, so in arity two (`m₁m₂`, `m₂(m₁⊗1)`, `m₂(1⊗m₁)`) every term has degree `1`; the homological convention `|m_k| = k−2` would put `m₃` in degree `1` and `m₁` in degree `3`, which the degree-one differential excludes.

*Needs:* §§2.2–2.6 (backgrounds, relative-spin lifts, orientation lines, 4-gradings and the monotonicity adapter); FukayaTheory FK0, FK1.1, FK4.1 and FK6.1; HeegaardFloer F1.4 (determinant lines); Tau Ceti `TauCeti.AInfinityCategory`, `TauCeti.AInfinityFunctor`, `TauCeti.AInfinityCategory.CohomologicalUnits` and `TauCeti.AInfinityFunctor.IsUnital`; DGAInfinity Layer 2 (`A∞` functors, transformations and the functor category) and its Koszul-sign convention; Ma'u–Wehrheim–Woodward Theorem 1.1; Wehrheim–Woodward Definitions 4.1.3 and 4.1.5.

### 4.2 Zero extensions, point values and correspondence functors

Adjoin a formal zero object to every `C(M)`, including its point value. Set all Hom complexes incident to zero to the zero complex; all operations with an incident zero entry vanish, and its identity class is zero. Extend shifts, correspondence functors, natural transformations, unit data and comparison homotopies by zero and prove their equations and compatibility. The shift fixes the chosen zero. For `M = ∅`, use the category with its single formal zero object. For `M = pt`, use the generalized point-quilt category of §4.1, with its formal zero extension; a comparison with a coefficient or perfect-complex category is not used to define this value.

An admissible correspondence `L ⊂ M_-⁻ × M_+` gives a functor `F_L : C(M_-) → C(M_+)` by concatenation on generalized objects. Define its higher components by the quilt counts. An empty correspondence gives the chosen zero-preserving functor sending every object to formal zero, with zero components. Prove the unit, absorbing composition and natural-transformation laws for these chosen zero maps; do not infer a unital zero functor to a category lacking a zero object. In particular prove the sphere-incident bordism formulas and their compatibility with identity and Cerf comparisons (the functors are those of Ma'u–Wehrheim–Woodward Theorem 1.1 on the generalized objects, extended by zero here).

**Checks.**

- `M = ∅`, the rank-`r ≥ 2` sphere value: the category has the single formal zero object with `Hom(0,0) = 0` and identity class `0`; the empty correspondence `∅ ⊂ ∅⁻ × M₊` gives the zero functor to `C(M₊)`, and every bordism with a sphere end has the zero functor.
- Absorption: for a composable pair with `L₀₁ = ∅`, the composite `F_(L₁₂)∘F_∅` sends every object to `F_(L₁₂)(0) = 0`, and `F_∅∘F_(L₀₁)` is the zero functor; a target without the formal zero would have no object for these values, which is why the zero extension precedes the correspondence functors.
- Rank one: the elementary correspondences are the point correspondence `pt ⊂ pt⁻ × pt`, whose functor is the cylinder's. By concatenation it sends the length-zero object of `C(pt)` to the length-one sequence `(pt)`, a different object, so it is not the identity functor; it represents the identity of `C(pt)` in `A∞(4)/S`. The zero functor would fail the identity law, so the point value and the empty value are not confused.

*Needs:* §4.1; Layer 3 (the Cerf comparisons); Tau Ceti `TauCeti.AInfinityFunctor` and `TauCeti.AInfinityFunctor.comp`; DGAInfinity Layer 2 (natural transformations); Ma'u–Wehrheim–Woodward Theorem 1.1.

### 4.3 Analytic construction and geometric replacement

Consume the nonlinear/elliptic, determinant-line and ordinary-strip floors of HeegaardFloer Layers 2–5 (F0–F3) and FukayaTheory's ordinary polygon contracts (FK3, FK4.2) under their stated hypotheses. Own the quilted Fredholm domains, seam conditions, compactifications, gluing and multiplihedron or equivalent coherence for these generalized objects and functors. Analyze disc, sphere, seam and figure-eight bubbling. Prove the bounds and exclusion/correction statements giving the stated uncurved equations; monotonicity alone does not prove transversality or compactness.

For mixed constant/nonconstant patches, constant means `∂_s u = 0` and may still be a time-dependent Hamiltonian chord. Define the asymptotic/chord operator `A` on its Sobolev domain with its Lagrangian endpoint conditions, and prove its self-adjointness and the invertibility required on the specified nondegenerate or kernel-complement branch. Distinguish it from the strip operator `D = ∂_s + A`. For the unweighted `L²(ds)` pairing prove the formal adjoint formula `D†_0 = −∂_s + A` and identify its Lagrangian/end domain. For an admissible real smooth weight `e^{φ(s)}` and norm `∥e^φu∥_{L²}`, first conjugate by the unitary `u ↦ e^φu`: `e^φ D e^{-φ} = ∂_s + A − φ′`. Its unweighted formal adjoint is `−∂_s + A − φ′`, whereas the Hilbert adjoint on the original same-weight spaces is `D†_φ = −∂_s + A − 2φ′`. Derive these formulas with their closed realizations and end domains; weights are scalar functions of `s` and commute with `A`. When using instead the unweighted duality between opposite-weight spaces, specify that dual domain and prove the dual-weight expression `−∂_s + A`. Do not identify these different adjoint realizations. Prove unique continuation or universal regularity separately for the nonconstant block. Establish openness, compactness, quantitative relative finite-regularity control and energy bounds before selecting finite-dimensional smooth perturbations; distinguish a residual intersection from an open dense set. Prove strip shrinking and its functor comparison for transverse smooth embedded geometric composition whose replacement satisfies all the admissibility, grading, spin and background conditions of §3.2 (Ma'u–Wehrheim–Woodward Theorem 1.2, the geometric composition theorem, with Theorems 1.3–1.5 for the families of quilts, their transversality and the master equation; Theorem 1.2 is stated for spin correspondences and only remarks that the relatively spin case shifts the background class, so the relatively spin comparison is proved here, with the composed relative-spin lift of §2.4). This comparison is a homotopy of functors `F_(L_12)∘F_(L_01) ≃ F_(L_02)`; on objects every `F_L` is concatenation (§4.2), whether or not a geometric composite exists.

**Checks.**

- Linear weight `φ(s) = λs` with `λ > 0`, on the half-line `s ≥ 0` and for sections supported in `s > 0`: `e^(λs) D e^(−λs) = ∂_s + A − λ`, its unweighted formal adjoint is `−∂_s + A − λ`, and the Hilbert adjoint of `D` on the weighted space is `−∂_s + A − 2λ`, from `⟨Du,v⟩_φ = ∫e^(2λs)⟨u, −∂_s v − 2λv + Av⟩ds`. For an eigenvector `Av = av`, the solutions of `(−∂_s + A − 2λ)w = 0` of the form `e^((a−2λ)s)v` lie in the weighted space exactly when `a < λ`, matching the solutions `e^((a−λ)s)v`, `a < λ`, of the conjugated adjoint in unweighted `L²` under the unitary `u ↦ e^(λs)u`. The expression `−∂_s + A` has the weighted solutions `e^(as)v` only for `a < −λ`, so identifying the Hilbert adjoint with `−∂_s + A` changes these solution spaces whenever `A` has an eigenvalue in `[−λ, λ)`.
- Zero weight: the three formulas coincide with `−∂_s + A` and the conjugation is the identity.
- Constant chord: for `A` a constant self-adjoint matrix and `u(s) = e^(−as)v` with `Av = av`, `Du = 0`, and `e^(λs)u` lies in `L²(ℝ₊)` iff `λ < a`; the kernel of `D` on the weighted half-line space depends on `λ` relative to the spectrum of `A`, as the weighted index formula requires.

*Needs:* §4.1; HeegaardFloer Layers 2–5 (F0–F3); FukayaTheory FK3 and FK4.2; §2.4 (the composed relative-spin lift); §2.5 (orientations); §3.2 (admissibility of the replacements); Ma'u–Wehrheim–Woodward Theorems 1.2–1.5.

### 4.4 The shift target

Construct the shift autoequivalence `S_C` on each surface category `C`. On an object of positive length it shifts the grading of the last factor by the generator of the deck group `ℤ/4` of the fourfold Maslov cover; on the length-zero object of `C(pt)`, which has no factor, it is the length-one object of the point correspondence `pt ⊂ pt⁻ × pt` with the grading of §2.6 shifted by that generator. Its Hom comparisons are `Hom(S_C L₀, L₁)[1] ≅ Hom(L₀, L₁) ≅ Hom(L₀, S_C L₁)[−1]`, where `[k]` shifts degrees by `k` (Wehrheim–Woodward Definition 4.1.5 and Remark 4.1.6(a)). Construct its inverse, these comparisons, its zero extension and coherence. Each correspondence functor is shift equivariant, with coherent natural equivalences `F S_C ≃ S_D F`. Define an ordinary target category whose objects are these small integral `ℤ/4`-graded cohomologically unital `A∞` categories with shift. Morphisms are represented by cohomologically unital integral `A∞` functors equipped with the selected coherent shift-equivariance and zero-preserving extension. Construct the functor-category adapter retaining these structures; its comparison transformations are closed degree-zero natural transformations compatible with the selected shift and zero data, with the required coherence diagrams. First identify functors by invertible classes of these transformations in the resulting `H⁰` functor category; then take the congruence

    [F] ∼ [F ∘ S_C^k],    k ∈ ℤ.

Prove this is an equivalence relation and that whiskering and composition descend. In particular transport target shifts across a shift-equivariant functor and prove that replacing `F` by `F S_C^a` and `G` by `G S_D^b` replaces `GF` by `GF S_C^(a+b)`. Include zero functors, identities and Cerf comparison transformations. Denote this ordinary target by `A∞(4)/S` (Wehrheim–Woodward Definitions 4.1.5 and 4.1.8, whose functors commute with the shifts strictly). It is not defined as an orbit or Verdier category, and no isomorphism `S_C ≃ id` is assumed. Build the `ℤ/4`-graded categories, functors, transformations and functor categories as the variants of the `ℤ`-graded carriers of Tau Ceti and DGAInfinity with the same operations and Stasheff identities and degrees in `ℤ/4`, with their comparison with those carriers.

**Checks.**

- `k = 0` gives reflexivity; `[F S_C^k] ∼ [F S_C^k S_C^(−k)] = [F]` gives symmetry; `F S_C^a S_C^b = F S_C^(a+b)` gives transitivity.
- `a = 1`, `b = −1`: replacing `F` by `F S_C` and `G` by `G S_D^(−1)` replaces `GF` by `G S_D^(−1) F S_C ≃ G F S_C^(−1) S_C = GF`, through the shift equivariance `S_D^(−1) F ≃ F S_C^(−1)`; without the equivariance data the left and right congruences are not comparable and composition does not descend.
- The shift `S_C` itself represents the identity morphism of `C` in `A∞(4)/S`, since `[S_C] = [id∘S_C] ∼ [id]`, and the zero functor's class is absorbed, `0∘S_C^k = 0`. Since the deck group of the fourfold Maslov cover is `ℤ/4`, `S_C^4` fixes every object of positive length, and on the zero category of the sphere value `S_C` is the identity functor; the congruence identifies `[S_C]` with `[id]` without asserting that `S_C` is isomorphic to the identity in `H⁰Fun(C,C)`.

*Needs:* §2.6 (gradings); §§4.1–4.2; Tau Ceti `TauCeti.AInfinityCategory`, `TauCeti.AInfinityFunctor`, `TauCeti.AInfinityFunctor.comp`, `TauCeti.AInfinityHomotopyCategory` and `TauCeti.AInfinityFunctor.mapHomotopyCategory`; DGAInfinity Layer 2 (`A∞` functor categories and their `H⁰`); Wehrheim–Woodward Definitions 4.1.5 and 4.1.8 and Remark 4.1.6(a).

### 4.5 The two functor levels

The first functor level sends an elementary correspondence to its `A∞` functor between surface categories (Ma'u–Wehrheim–Woodward Theorem 1.1). The second is the ordinary field-theory functor from the decorated connected bordism category to `A∞(4)/S`, obtained by composition and the comparisons of Layer 3 and §§4.1–4.4 through the extension principle of §3.1 (Wehrheim–Woodward Theorem 4.2.1, obtained there by composing the symplectic-valued field theory of their Theorem 3.5.1, built through Theorem 2.2.13, with the functor of their Remark 4.1.9 to `A∞(4)/S`). Prove its identity, composition, bundle-diffeomorphism and determinant-preserving naturality laws.

*Needs:* Layer 3 (§3.1 extension principle, §3.2 Cerf comparisons); §§4.1–4.4; Ma'u–Wehrheim–Woodward Theorems 1.1 and 1.2; Wehrheim–Woodward Theorems 2.2.13, 3.5.1 and 4.2.1 and Remark 4.1.9.

### Examples

- For a surface value `N_g` with `r ≥ 2` and `g ≥ 2`, a length-one object of `C(N_g)` is a brane `L ⊂ N_g` with its relative-spin and grading data, and a length-two object is a pair `(L_01, L_12)` of a brane `L_01` in an intermediate manifold `M_1` and a correspondence `L_12 ⊂ M_1⁻ × N_g`; for instance the point `N_1` followed by the handle correspondence `L_1 ⊂ N_1⁻ × N_2` is a length-two object of `C(N_2)`, distinct as a sequence from the length-one object `L_1`.
- The functor of the handle correspondence `L_1 ⊂ N_1⁻ × N_2` sends the length-zero object of the point category `C(N_1) = C(pt)` (the genus-one value is a point) to the length-one object `L_1` of `C(N_2)`.
- In `A∞(4)/S` the identity of `C(M)`, the shift `S_C` and every power of it represent the same morphism.

### Dependencies

Layer 2 (backgrounds, relative-spin lifts, orientation lines, gradings, monotonicity). Layer 3 (Cerf comparisons and the extension principle). HeegaardFloer Layers 2–5 (F0–F3). FukayaTheory FK0, FK1.1, FK3, FK4.1, FK4.2 and FK6.1. DGAInfinity Layer 2 and its standing sign conventions. Tau Ceti's `ℤ`-graded `A∞` categories, functors, units and homotopy categories.

## Layer 5: the connected field theory

### 5.1 The connected field theory

The theorem target of Layers 1–4 is a connected functor for the fixed-`(r,d)`, determinant-preserving bundle-decorated (2+1)-bordism category of Layer 0, valued in the integral uncurved `A∞(4)/S` of §4.4 (Wehrheim–Woodward Theorem 4.2.1, stated there for coprime positive `r` and `d` and for functors commuting strictly with the shifts). It sends a decorated surface to the zero-extended generalized quilt category of `M(P,δ)` and an elementary decorated bordism to the class of the functor of its correspondence. All integer coprime degrees, rank-one point values and rank-`r ≥ 2` empty-sphere values are included. Descent between coherently tensor-related determinant decorations uses the line extensions of §1.5; prove their coherence with gluing and with the Cerf moves of §3.1, so that tensoring by a line bundle with connection over the bordism intertwines the two field theories. A disconnected symmetric-monoidal extension or point-level fully extended field theory is not part of this connected theorem.

*Needs:* Layer 0; §1.5 (line extensions); Layers 1–4 in full, in particular §3.1 (the extension principle) and §4.5 (the two functor levels); Wehrheim–Woodward Theorems 3.5.1 and 4.2.1.

### Examples

- Rank one: every surface value is a point, every elementary correspondence is the point correspondence, and the field theory sends every decorated bordism to the class of the identity functor of the zero-extended point-quilt category.
- For `r ≥ 2`, every decorated bordism with a sphere end goes to the zero functor, and a bordism from the sphere to itself goes to the identity of the category with a single formal zero object.
- For `r = 2`, `d = 1` and a compression body from genus one to genus two, the field theory sends the bordism to the class of the functor of `L_1`, which takes the length-zero object of `C(pt)` to the Lagrangian three-sphere `L_1 ⊂ N_2`.

### Dependencies

Layers 0–4.

## Downstream consumers

InstantonFloerTheory IF9 consumes the rank-two odd-degree surface value `M(P,δ)` of §1.6, one factor for each component of its seam surface: the determinant-one quotient, its tangent space `H¹` of the trace-free deformation complex and the form `Ω`, the dimension `6g−6`, simple connectivity, the genus-one point and the empty sphere, `c₁ = 4[Ω]`, the line-tensoring reduction of the degree (§1.5), the `H¹(X;ℤ/2)` action and the `4π²` comparison with the unnormalized pairing. IF9 constructs its `SO(3)`/determinant adapter, its Hodge-star complex structure and all three-dimensional restriction data itself. Layers 2–5 have no consumer outside this roadmap.

## Scope and ownership

**This roadmap owns** the decorated connected bordism category (Layer 0); the fixed-determinant coprime specialization of the surface gauge theory and its exact normalizations for every coprime rank and degree, with the twisted relation model, the rank-one point values, naturality and line tensoring, and the rank-two odd-degree moduli with its `H¹(X;ℤ/2)` action and its `4π²` comparison with the unnormalized pairing (Layer 1); the three-dimensional projective/determinant lift, the boundary restriction application and the elementary correspondences with their relative-spin, orientation, grading and monotonicity data (Layer 2); the connected Cerf comparison, including the connected Cerf theorem and the extension principle for the decorated category (Layer 3); generalized quilts, their analytic and coherent applications, the zero extension and the shift target `A∞(4)/S` (Layer 4); and the connected field theory (Layer 5).

**Owned elsewhere and consumed here.**

- *The generic surface gauge construction*: HamiltonianReduction R5, which Layer 1 specializes and does not restate.
- *Smooth transport, cochains and duality*: SmoothBundlesConnections, DifferentialGeometry and AlgebraicTopology own the generic smooth-transport, de Rham, cochain and duality floors; Layer 2 owns the three-dimensional projective/determinant lift and the boundary restriction application.
- *Characteristic classes and spin lifts*: CharacteristicClasses C3.2 and SpinGeometry G4.
- *Collars, gluing and Morse functions on manifolds with boundary*: GeometricTopology Layer 1. The handle calculus there is not a target, and the connected Cerf theory of decorated bordisms is §3.1 here.
- *`A∞` carriers*: Tau Ceti has the `ℤ`-graded `A∞` categories, functors, their composition, strict and cohomological unit predicates, the `H⁰` homotopy category and unital functors on it; it has no transformations between `A∞` functors (only reduced transformations between morphisms of `A∞` algebras), no `A∞` category of functors and no `ℤ/4`-grading. DGAInfinity owns the remaining generic `A∞` algebra.
- *Symplectic carriers*: Tau Ceti has smooth symplectic two-forms, their twisted products and Lagrangian maps; the smooth structure on the moduli spaces is built here.
- *One-parameter Cerf theory*: CerfTheory, on closed manifolds and on compact triads (§2.5), with the birth–death normal form (§2.2) and the connected-level-set form (§3.5); §3.1 here derives the connected Cerf theorem from it.
- *Ordinary elliptic, pseudoholomorphic and polygon theory*: HeegaardFloer and FukayaTheory; every quilted domain, seam condition and generalized-object construction is Layer 4's.
- *Matrix groups and quotients*: Mathlib has the special unitary group, commutators, the conjugation action, orbit relations, primitive roots and the quotient topology; Tau Ceti has the compactness of `SU(r)`.

**The instanton boundary.** InstantonFloerTheory owns the admissible integral and framed three-dimensional instanton theories: their Chern–Simons critical connections, finite-energy ASD trajectories, perturbations, reducible treatment, Fredholm, compactification, gluing and orientation theory, differential, continuation, naturality and four-dimensional cobordism maps. Its admissible Atiyah–Floer comparison, IF9–IF10, owns the mixed ASD/Cauchy–Riemann bridge with its splitting, bundle and embeddedness hypotheses, the perturbed flat moduli of its three-manifolds with boundary and their restriction maps, and the coherently oriented pair-strip complex. That comparison takes from this roadmap only the rank-two odd-degree surface value of §1.6, with the normalization `−∫_X tr₂(a∧b) = 4π²·Ω`; InstantonFloerTheory constructs its `SO(3)` adapter and Hodge-star complex structure on it. The elementary correspondences, generalized-quilt categories and connected sewing theorem of Layers 2–5 are neither a prerequisite nor a conclusion of that comparison, and none of them identifies the quilt theory with instanton Floer homology. No instanton construction is a prerequisite for the connected sewing theorem.

**Not in scope.** A disconnected symmetric-monoidal extension, a point-level fully extended field theory, disconnected intermediate surfaces and zero- or three-handle pieces.

## Exact supplier contracts

### From Mathlib

`Matrix.specialUnitaryGroup (Fin r) ℂ` (a submonoid of matrices with its own group structure), the group commutator `⁅a,b⁆ = a*b*a⁻¹*b⁻¹` of `commutatorElement`, `ConjAct` with its action on tuples by simultaneous conjugation, `MulAction.orbitRel`, `IsPrimitiveRoot`, `Subgroup.center`, `SimplyConnectedSpace` and the quotient topology: the carriers of the representation model of §1.2. Mathlib's smooth manifolds with corners are the carriers of the surfaces, bordisms and moduli spaces. No smooth or symplectic structure on a quotient is taken from Mathlib.

### From Tau Ceti

- `TauCeti.AInfinityCategory` and `TauCeti.AInfinityFunctor` (uncurved nonunital `ℤ`-graded `A∞` categories on graded linear quivers over a commutative ring and their functors, with inputs in Keller's order and `m₂(g,f) = g∘f`), `TauCeti.AInfinityFunctor.comp`, `TauCeti.AInfinityCategory.StrictUnit` and `TauCeti.AInfinityCategory.StrictlyUnital`, the cohomological-unit predicates `TauCeti.AInfinityCategory.CohomologicalUnits` and `TauCeti.AInfinityCategory.CohomologicallyUnital`, the `H⁰` data `TauCeti.AInfinityCategory.homCohomologyZero`, `TauCeti.AInfinityCategory.homClass` and `TauCeti.AInfinityCategory.homCohomologyComp`, the homotopy category `TauCeti.AInfinityHomotopyCategory`, and `TauCeti.AInfinityFunctor.IsUnital` with `TauCeti.AInfinityFunctor.mapHomotopyCategory`: the carriers over `ℤ` on which the `ℤ/4`-graded cohomologically unital categories, their functors and the shift target of Layer 4 are built. The pinned library has no transformations between `A∞` functors, no `A∞` category of functors and no `ℤ/4`-grading.
- `TauCeti.SmoothTwoForm.IsSymplectic` (closed and fiberwise nondegenerate smooth two-forms), `TauCeti.SmoothTwoForm.twistedProd` (the form `pr₁*σ − pr₂*τ` on `M × N`) and `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap` (maps whose tangent images are Lagrangian): the symplectic statements of Layers 1–2 are made on these carriers, with the sign comparison of Conventions 4.
- `TauCeti.Matrix.isCompact_specialUnitaryGroup` (with the topological-group and compact-space instances on `Matrix.specialUnitaryGroup n 𝕜`): compactness of the relation model.

### From TauCetiRoadmap.SymplecticGeometry/HamiltonianReduction

R5 (gauge actions over a surface): the affine space of smooth connections on a principal bundle with compact structure group over a closed connected oriented surface with its left gauge action `g·A = gAg⁻¹ − (dg)g⁻¹` and infinitesimal generator `−d_Aξ`, the form `Ω_A(a,b) = ∫_Σ B(a∧b)` for a fixed but arbitrary positive definite `Ad`-invariant inner product `B`, the moment map `⟨μ(A),ξ⟩ = ∫_Σ B(F_A,ξ)` with `ι_ξΩ = dμ_ξ`, `H^s` connections and `H^(s+1)` gauges for `s > 1` with their smooth/rough quotient comparison and continuous holonomy, the central-curvature level with its finite-dimensional Kuranishi thickening, the splitting `k = z ⊕ [k,k]`, the global ineffective kernel, the finite residual stabilizers on the locus where the semisimple stabilizer algebra vanishes, and the surface duality `H²_A ≅ (H⁰_A)*` on the adjoint local system. Layer 1 fixes `B = −tr(ξη)/(4π²)` and the fixed-determinant level; it does not restate the quotient.

### From TauCetiRoadmap.SmoothBundlesConnections

B1–B2 (principal and associated bundles, frame bundles and the adjoint bundle), B3–B4 (principal connections, induced connections, curvature and the gauge group with its left action) and B5 (parallel transport, holonomy and the flat-holonomy groupoid/representation correspondence). Layer 2 applies B5's flat transport to the trace-free/projective part of a bundle over a three-bordism and constructs the determinant/central lift adapter itself.

### From TauCetiRoadmap.DifferentialGeometry and TauCetiRoadmap.AlgebraicTopology

DifferentialGeometry Layers 5, 6 and 8 (integration and Stokes, the de Rham complex, the de Rham theorem) for the local integration and de Rham calculus of §2.1. AlgebraicTopology §2.6 (local coefficient systems), Layer 4 (CW pairs, cellular chains and cellular approximation) and Layer 6 (cochains, cup products, universal coefficients and coefficient sequences in §6.1, and manifold duality with local coefficients) for the finite cochains and the local-coefficient duality of Layers 1–3.

### From TauCetiRoadmap.CharacteristicClasses

C3.2 (Stiefel–Whitney and Chern classes): Whitney sum formulas, naturality, and `w_(2i)(E_ℝ) = c_i(E) mod 2` for a complex bundle `E`, used for `η_g`, `b_g`, the tangent classes of §§2.2–2.3 and the even-Chern argument for `w₂(TN_g) = 0`.

### From TauCetiRoadmap.GeometricTopology

Layer 1: §1.1 (smooth collars), §1.3 (gluing along the boundary and handle attachment) and §1.3.1 (Morse functions on compact manifolds with boundary), for the decorated bordism category of Layer 0 and the Cerf decompositions of §3.1.

### From TauCetiRoadmap.CerfTheory

§1.2 (excellent functions open and dense on absolute triads), §2.2 (the family normal form at a birth–death point), §2.3 (the birth–death and crossing strata and their local defining functions), §2.4 (generic paths, the folds of their critical locus at births and deaths and the continuation of critical points between exceptional times), §2.5 (generic approximation, openness and joining) and §3.5 (the connected-level-set form, after Gay–Kirby), each for absolute triads, for the connected Cerf theorem of §3.1.

### From TauCetiRoadmap.SpinGeometry

G4 (spin lifts, obstruction and classification): the Spin covers of `SO(k)` with their frame adapters, spin lifts of the oriented frame bundles of oriented metric vector bundles, existence of a lift exactly when the spin obstruction vanishes (compared there with `w₂` on CW-type bases), stabilization, direct sum and pullback of lifts, and the free transitive `H¹(−;ℤ/2)` action on lifts once one exists. §§2.2–2.4 construct the gauge-moduli adapters on these carriers.

### From TauCetiRoadmap.HeegaardFloer

Layer 2 (F0: the nonlinear Fredholm/Sard–Smale substrate and determinant lines, with F0.0's line bundle `det(ker D)⊗det(coker D)*` over a Fredholm family and its stabilized determinant charts), Layer 3 (F1.1, F1.3 and F1.4: Sobolev bundle adapters, spectral flow, the Maslov and determinant-line conventions), Layer 4 (F2: J-holomorphic curve foundations, compactness, transversality and gluing) and Layer 5 (F3: the exact strip complex), each under its stated hypotheses. Layer 4 here owns every quilted domain, seam condition and generalized-object construction.

### From TauCetiRoadmap.FukayaTheory

FK0 (filtered curved `A∞` adapters and unit cells), FK1.1 (brane carriers: oriented supports, the background class `b`, the relative-spin lift carrier on skeleta, the orientation-line change laws and the boundary/background twist sign), FK3 (regularity, raw compactness and coherent smooth choices), FK4.1 and FK4.2 (signed counts, and the exact and weakly exact operations) and the monotone convention of FK3.1 and FK6.1, `ω(B) = 2τc₁(B)` on spherical classes and `ω(β) = τμ(β)` on relative-homotopy classes, to which the adapter `τ_FK = τ_WW/2` of §2.6 translates. The generalized quilt categories of Layer 4 specialize to FukayaTheory's carriers and signs; no quilt is taken from FukayaTheory.

### From TauCetiRoadmap.DGAInfinity

The cohomological grading and Koszul-sign conventions of its Standing conventions (degree-one differentials, `(f⊗g)(x⊗y) = (−1)^(|g||x|) f(x)⊗g(y)`), and from its Layer 2 the `A∞` transformations, the `A∞` category of functors and its `H⁰` over a commutative ring, here `ℤ`. Layer 4 constructs their `ℤ/4`-graded variants (the same operations and Stasheff identities with degrees in `ℤ/4`), their comparison with the pinned `ℤ`-graded carriers and the shift-target adapter `A∞(4)/S` on these carriers.

## References

- K. Wehrheim and C. Woodward, [*Floer field theory for coprime rank and degree*](https://arxiv.org/abs/1601.04924v2), §§2–4: connected Cerf decompositions (Definitions 2.2.1, 2.2.2, 2.2.6 and 2.2.9, Remark 2.2.3, Lemma 2.2.5, the connected Cerf Theorem 2.2.11 and the extension Theorem 2.2.13), fixed-determinant moduli (Remark 3.2.2(b) for the basic inner product, eq. (26), Proposition 3.3.2 for monotonicity, Theorem 3.3.3, Lemma 3.3.6 for bundle isomorphisms and the representation model of Remark 3.3.7, eq. (31)), elementary correspondences (Theorem 3.4.3, Lemmas 3.4.4 and 3.4.5), the symplectic-valued connected field theory (Theorem 3.5.1), and the categorical target and Floer field theory (generalized Lagrangian objects, Definition 4.1.3; categories with shift, Definition 4.1.5 and Remark 4.1.6(a); shift equivalence and `A∞(N)/S`, Definition 4.1.8 and Remark 4.1.9; the connected Floer field theory, Theorem 4.2.1). The absolute-spin clause of Theorem 3.4.3 is replaced in §§2.2–2.3 by relative-spin data, and the symplectic form of eq. (26) is rescaled by `1/(4π²)` in Layer 1. Rank-one and quotient-isotropy cases are kept explicit.
- S. Ma'u, K. Wehrheim and C. Woodward, [*A∞ functors for Lagrangian correspondences*, arXiv:1601.04919v5](https://arxiv.org/abs/1601.04919v5) (version of 23 February 2018): the functors of Theorem 1.1, the geometric composition theorem 1.2 (stated there for spin correspondences) and the quilt families of Theorems 1.3–1.5, applied with the admissibility and coefficient/unit adapters of Layer 4.
- K. Wehrheim and C. Woodward, [*Orientations for pseudoholomorphic quilts*, arXiv:1503.07803v6](https://arxiv.org/abs/1503.07803v6): Theorem 1.0.1, relative-spin seam data and determinant-line gluing/composition conventions, compared explicitly in §§2.4–2.5 and Layer 4. Their analytic hypotheses and sign conventions are inputs to a construction here, not consequences of a class equality.
- A. Daemi, K. Fukaya and M. Lipyanskiy, [*Lagrangians, SO(3)-instantons and the Atiyah–Floer conjecture*, arXiv:2109.07032v1](https://arxiv.org/abs/2109.07032v1): Remark 2.2 (the determinant-one and extended gauge groups and the `H¹(Σ;ℤ/2)` sequence), eq. (2.5) (a surface form of the unnormalized shape, its trace taken through the inner product of the `SO(3)` bundle) and Lemma 2.43 (the fixed-determinant `U(2)` and `SO(3)` configuration spaces and the holonomy action of a real line bundle), the facts of §1.6.
- C. Scaduto and M. Stoffregen, [*On Newstead's Mayer–Vietoris argument in characteristic 2*](https://arxiv.org/abs/1707.06268v1), the effective `SO(3)` relation bundle (introduction) and its degree-one fiber transgression (Proposition 1); and [*The cohomology of rank two stable bundle moduli*](https://arxiv.org/abs/1707.06207v1), the generator `α` as twice the symplectic class and the adjoint characteristic class `w₂(E) = α mod 2` (introduction) and `c₁(TN_g) = 2α` (§4.2). These give the rank-two nonspin example of §2.3; the genus recursion is not used as a theorem.
- J. Cerf, [*La stratification naturelle des espaces de fonctions différentiables réelles et le théorème de la pseudo-isotopie*](http://www.numdam.org/item/PMIHES_1970__39__5_0/), Publ. Math. IHÉS 39 (1970): Chapter I, §3.1 (the excellent functions, the birth and crossing strata of codimension one and the density of generic paths, p. 24), the source of the one-parameter Cerf theory that §3.1 consumes from CerfTheory.
- D. T. Gay and R. Kirby, [*Indefinite Morse 2-functions; broken fibrations and generalizations*, arXiv:1102.0750v5](https://arxiv.org/abs/1102.0750v5), published in Geom. Topol. 19 (2015); theorem numbers as in arXiv v5: Theorem 1.4 (generic homotopies with connected level sets between indefinite Morse functions on a cobordism), the source of the connected-level-set theorem that §3.1 consumes from CerfTheory §3.5.
- M. F. Atiyah and R. Bott, *The Yang–Mills equations over Riemann surfaces*, Theorem 9.12, as cited in the proof of Wehrheim–Woodward Theorem 3.3.3 for connectedness and simple connectivity.
