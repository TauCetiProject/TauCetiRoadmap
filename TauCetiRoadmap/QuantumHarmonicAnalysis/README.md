# Roadmap: Quantum harmonic analysis

**Summary.** Translating a signal by a unitary operator translates a density
matrix by conjugation. Averaging the translates of a density matrix against a
bounded function gives a positive quantization map. Testing an observable
against the same translates gives its Berezin transform. Which quantizations
arise this way, and how much does one such measurement determine?

For a strongly continuous irreducible projective unitary action on a
second-countable unimodular locally compact group, a single square-integrable
coefficient of two nonzero vectors gives orthogonality of all coefficients
after rescaling Haar measure by the formal degree. On a second-countable
locally compact abelian phase group with normalized coefficient orthogonality,
prove Young inequalities for averaging operators against functions, and classify normal
positive unital translation-covariant maps between bounded functions and
bounded operators. With the commutator identifying the group with its dual,
obtain Fourier–Wigner Plancherel and inversion. With parity, characterize
families whose translates span a trace-norm dense subspace by absence of a
common Fourier–Wigner zero. For a single density matrix, a dense nonzero set
already suffices to distinguish states. A nowhere-zero transform gives a
compactness test for operators with norm-continuous translation orbit.

On a group where left and right Haar measures differ, a window must pass
an integrability test before it can give a resolution of the identity.
For operators this leads to two traces. The ordinary trace measures the
size of a localization operator. A weighted trace determines whether
averaging over the whole group recovers the identity. Classify the normal
positive unital covariant quantizations in this setting and compute both
traces for wavelets on the positive affine group.

DufloMoore supplies orthogonality and the window operator. VonNeumannAlgebras supplies
Fourier duality and the trace predual. SchattenClassesAndSchurMultipliers
supplies operator norms and finite-rank tests. HeisenbergImprimitivity
supplies the phase-space shifts on a group and its dual. TimeFrequencyAnalysis
identifies the Euclidean rank-one case with localization.

Layer 1 builds translations, formal degrees and normalized models. Layer 2 establishes
convolution estimates. Layer 3 identifies the Fourier transforms and proves
the algebra and module laws. Layer 4 develops mixed-state localization directly from Layer 2.
Layer 5 proves approximation, injectivity and Tauberian theorems.
Layer 6 compares right Haar orthogonality with the scalar theory.
Layer 7 characterizes admissible operators. Layer 8 proves convolution
bounds and wavelet identities. Layer 9 constructs and classifies covariant
quantizations and develops localization. Layer 10 computes affine examples.

## Conventions

Groups are second-countable locally compact Hausdorff groups with Borel
measurable spaces and fixed left Haar measures. Use a nonzero complex
Hilbert space `H`, assumed separable except in §1.4. Inner products are linear in the second argument.
Write `u ⊗ v` for the rank-one map `w ↦ ⟪v,w⟫ u`, `B(H)` for bounded operators,
`K(H)` for compact ones and `Sᵖ` for Schatten classes, `1 ≤ p < ∞`.
Use the normed trace-class carrier for `S¹`. The library's Schatten class
at infinity is `K(H)`. Write `B(H)` explicitly for the larger endpoint.
Use the bilinear pairings `tr(AT)` and `∫ fg`.

Use multiplicative notation for a general group `G` and additive notation
for an abelian group `X`. In Suggested.lean both are multiplicative to use
`IsProjectiveRep` and `PontryaginDual` directly. Write `τₓ f(y) = f(x⁻¹y)`
and `f ∗ g = ∫ f(x) τₓ g dx`. Continuous representatives determine their
classes and conversely determine each other from a.e. equality by full Haar
support. A trace or an integral in a conclusion includes the corresponding
membership or integrability assertion unless it is already a hypothesis.

## Layer 1: Translations and phase spaces

### 1.1 Projective lifts, conjugation and coefficient normalization

Bundle `U : G → StrongUnitary ℂ H` and a continuous normalized multiplier
`m : G × G → 𝕋` with `U` continuous in the strong topology. Use
`IsProjectiveRep` on the underlying linear equivalences and complex units.
Expose the cocycle identity, `U₁ = I`, `Uₓ Uᵧ = m(x,y) U_{xy}` and
`Uₓ* = conj(m(x,x⁻¹)) U_{x⁻¹}`. Provide constructors from strongly continuous
unitary representations and from the projective law with normalized data.

Define `αₓ A = Uₓ A Uₓ*` on `B(H)`. Prove that these are isometric star
algebra automorphisms forming a left action. Give evaluation, composition,
adjoint, positivity and inverse lemmas. Prove strong continuity of each orbit
by evaluating on vectors and prove `αₓ(u ⊗ v) = Uₓu ⊗ Uₓv`.
Rephasing by a continuous `c : G → 𝕋` with `c(1)=1` replaces `m(x,y)` by
`c(x)c(y)conj(c(xy))m(x,y)` and leaves `α` unchanged.
Compare Luef–Skrettingland [LS], Lemma 3.1, p. 9.

Define topological irreducibility by requiring the only closed linear
subspaces invariant under all `Uₓ` to be zero and the whole space.
For an honest representation prove agreement with
`ContRepresentation.isTopologicallyIrreducible_iff_forall_closed_invariant`.
For any Haar measure `μ` define `Moyal U μ` to mean that for all `u,v`
the function `x ↦ ⟪Uₓv,u⟫` is in `L²(μ)` with squared norm `‖u‖² ‖v‖²`.
Prove invariance under rephasing and uniqueness of this Haar scale when
it exists. The phase-space theory takes this identity as an input.

*Needs:* Tau Ceti `StrongUnitary.linearIsometryEquiv`, `StrongUnitary.continuous_iff_forall_continuous`, `IsProjectiveRep`, `IsProjectiveRep.rescale`, `ContRepresentation.IsUnitary` and `ContRepresentation.isTopologicallyIrreducible_iff_forall_closed_invariant`. Mathlib `InnerProductSpace.rankOne`, `MeasureTheory.MemLp` and uniqueness of regular Haar measure.

### 1.2 Ideal actions and trace correlations

Restrict conjugation to `S¹`, each finite `Sᵖ` and `K(H)` as linear
isometric equivalences. Prove compatibility with the inclusions, preservation
of trace on S¹ and joint norm continuity of these restricted actions. Start with
rank-one continuity in the ideal norm and extend by finite-rank density.
For `T ∈ S¹` and `A ∈ B(H)` put

    C(T,A)(x) = tr(T αₓ A) = tr((α_{x⁻¹} T) A).

Prove bilinearity, continuity, the bound `‖T‖₁ ‖A‖`, conjugation by taking
both adjoints, and the two translation laws by moving conjugation across the
trace. Give the formula with the trace-class argument second as well, related
by inversion of `x`. In particular `C(u ⊗ v,A)(x) = ⟪v,αₓ(A)u⟫`.
See [LS], Proposition 3.3, p. 10, Fulsche–Galke [FG], Lemma 4.1, p. 16,
and Halvdansson [H], §3, pp. 9–12.

*Needs:* §1.1. SchattenClassesAndSchurMultipliers §1.1. Tau Ceti `ContinuousLinearMap.trace_comp_comm`, `ContinuousLinearMap.trace_rankOne`, `ContinuousLinearMap.nuclearENorm_rankOne`, `SchattenClass.dense_setOf_rank_le`.

Checks. At the identity, `C(u ⊗ v,a ⊗ b)(1) = ⟪v,a⟫⟪b,u⟫`.
Replacing `v` by `iv` multiplies the answer by `−i`.

### 1.3 Integrating the action

For `f ∈ L¹(G)` and `T` in any of the norm-continuous ideals in §1.2
construct the Bochner integral `f ⋆ T = ∫ f(x) αₓ T dx` in that ideal.
For bounded `A` construct `f ⋆ A` by the integrals on vectors.
Prove compatibility, the matrix and trace testing formulas, bilinearity,
the product norm bound and

    (f ∗ g) ⋆ A = f ⋆ (g ⋆ A),      (τₓ f) ⋆ A = αₓ(f ⋆ A),
    (f ⋆ A)* = conj(f) ⋆ A*,        tr(f ⋆ T) = (∫ f) tr(T)    for T ∈ S¹.

Prove positivity for nonnegative weights and positive inputs. Positive
mass-one approximate identities supported in shrinking identity neighborhoods
converge on each ideal in norm and on bounded operators strongly. Show
`f ⋆ A` always has norm-continuous orbit by translation continuity in L¹.

Give the right-Haar version of [H], Definitions 3.1 and 3.3 and Propositions
3.4–3.5, pp. 9–10, by inversion. With `μᵣ = inv_* μₗ`,
`βₓ A = Uₓ* A Uₓ = α_{x⁻¹} A`. Thus `βₓ βᵧ = β_{yx}` and the right average
of `f` is the left average of `x ↦ f(x⁻¹)`. The unreflected operator
correlation in [H] is `C(T,A)(x⁻¹)`. This change of variables supplies
no unweighted L¹ estimate on correlations for a general group.

*Needs:* §§1.1–1.2. BanachAlgebras §§7.2–7.3. Mathlib Bochner integration, Haar inversion and Fubini.

### 1.4 Projective square integrability and formal degree

Let `G` be unimodular with fixed regular left Haar measure `μ`. Take a
strongly continuous projective unitary lift as in §1.1 on a nonzero complex
Hilbert space. Assume topological irreducibility. Here deduce separability
from irreducibility. The orbit of each nonzero vector is separable by
second countability and strong continuity, and its closed linear span is
invariant and hence all of `H`. Assume explicitly that for some `u₀ ≠ 0` and `v₀ ≠ 0`,
`x ↦ ⟪Uₓv₀,u₀⟫` lies in `L²(μ)`.

Prove that all coefficients belong to `L²(μ)` and there is a unique
`d_U(μ) > 0` such that for all `u,v,a,b`,

    ∫ ⟪Uₓv,u⟫ conj(⟪Uₓb,a⟫) dμ(x) = ⟪a,u⟫ ⟪v,b⟫ / d_U(μ).

Use the squared-norm identity with the nonnegative extended integral as
the degree predicate. Prove its equivalence for a genuine lift to
`ContRepresentation.HasFormalDegree`. Give separate results for existence
and uniqueness from one coefficient, and the mixed identity from a supplied
degree. Prove invariance under rephasing, and for `c > 0` prove

    d_U(c μ) = d_U(μ)/c,      Moyal U (d_U(μ) μ).

In particular this constructs the Moyal input of §1.1 on an abelian phase
group independently of parity and self-duality. Conversely, Moyal gives
degree one for the supplied Haar measure.

Use the circle extension of OperatorAlgebraDynamics D1.BorelPrefix with

    (z,x)(w,y) = (zw m(x,y), xy),      π(z,x) = z Uₓ.

Specialize the product topology, regular left Haar measure `ν × μ` and
strongly continuous genuine unitary lift of D1.BorelPrefix to our continuous
multiplier, with `ν` Haar probability on the circle. For right invariance
translate the circle coordinate at each fixed base point, then use right
invariance of `μ`. Identify the closed invariant subspaces by restricting
to `(1,x)` and using scalar invariance.
The lifted coefficient gains the factor `conj(z)`. Its squared modulus and the
paired integrand descend unchanged by Tonelli and Fubini, respectively.

Apply the ordinary one-coefficient criterion to `π` with signal `u₀` and
window `v₀`. Now `⟪π(·)v₀,w⟫` is in L² for all `w`. Use inversion
invariance on the extension to put `v₀` in the second slot for the scalar
formal-degree theorem. Descend the degree identity and polarized Schur
orthogonality. Test a nonzero diagonal pair for uniqueness. Compare
Aniello [A], (15)–(17) and Theorem 2, pp. 7–9. His multiplier is
`conj(m)` in our notation and his central coordinate is `z⁻¹`.
See Romero–van Velthoven [RV], §2.2, (2.3), p. 269 for the formal dimension
with a dense set of admissible windows, and [FG], Theorem 2.2, p. 6
for the LCA case with orthogonality constant `1/d_U(μ)`.

*Needs:* §1.1. OperatorAlgebraDynamics D1.BorelPrefix. DufloMoore Layer 1. Tau Ceti `ContRepresentation.IsUnitary.lintegral_enorm_inner_sq_comm`, `ContRepresentation.IsTopologicallyIrreducible.exists_hasFormalDegree`, `ContRepresentation.HasFormalDegree.integral_conj_inner_mul_inner` and `ContRepresentation.HasFormalDegree.smul_measure`. Mathlib product Haar integration and Bessel inequality.

Checks. For compact `G` with Haar probability every coefficient is bounded
and square integrable. For a unit window, sum the squared coefficients over
any `n` orthonormal signals and integrate to get `n/d_U ≤ 1`. Thus `H` is
finite-dimensional, and equality on a basis gives `d_U = dim H`.
On the noncompact group `ℝ`, the trivial one-dimensional representation
has no nonzero square-integrable coefficient.

### 1.5 Normalized coefficients, duality and parity

For an abelian `X` keep three hypotheses separate.

- **Moyal.** Assume `Moyal U μ` from §1.1. By polarization in both variables
  prove the mixed identity with integrand `⟪Uₓv,u⟫ conj(⟪Uₓb,a⟫)` and
  integral `⟪a,u⟫ ⟪v,b⟫`. Show irreducibility by testing orthogonal
  invariant subspaces.
- **Duality.** Put `χ(x,ξ)=m(x,ξ) conj(m(ξ,x))`. Prove that it is an
  alternating continuous bicharacter and `αₓ(Uξ)=χ(x,ξ) Uξ`.
  Require that `ξ ↦ χ(·,ξ)` be a topological isomorphism onto the dual.
- **Parity.** Supply a unitary involution `P` satisfying `P Uₓ P = U_{−x}`.
  Prove `m(−x,−y)=m(x,y)`. Write `Ǎ=P A P` and `f̌(x)=f(−x)`. Prove the
  involution, norm, adjoint, trace (on S¹) and order laws and `(αₓ A)̌=α_{−x} Ǎ`.
  Rephasing preserves Moyal and duality. The same parity works exactly for
  even rephasings.

Compare [FG], Theorem 2.2, p. 6 and Assumption 2, p. 9.
From here on take Moyal for estimates on phase space. Use duality for
the Fourier identification and parity for the reflected product.

*Needs:* §§1.1–1.2. Mathlib `PontryaginDual`, polarization and Haar uniqueness.

### 1.6 Group and Euclidean models

For any second-countable LCA group `M` realize all three hypotheses on
`X = M × M̂` with product of Haar and dual Haar, `H = L²(M)` and

    U_{(x,γ)} f(t) = γ(t) f(t−x),     P f(t) = f(−t),
    m((x,γ),(y,η)) = conj(η(x)),      χ((x,γ),(y,η)) = γ(y) conj(η(x)).

Pull back the Schrödinger family of HeisenbergImprimitivity by
`(x,γ) ↦ (−x,γ)`. Use product duality and evaluation for the topological
isomorphism. Apply Plancherel in the frequency variable to compactly supported
continuous inputs, then Tonelli in position. Extend to all of L² by density,
identifying the limit by uniform convergence of the coefficients.
Compare [FG], Examples 2.3 and 2.9, pp. 6 and 9.

In a finite-dimensional real inner product space use volume, frequency in
cycles and `e(t)=exp(2πit)`. Identify the shifts with TimeFrequencyAnalysis.
Also use its centered lift `D(x,ω)=e(−x·ω/2) U_{(x,ω)}`. Prove
`m_D(z,w)=e(σ(z,w)/2)` for `σ((x,ω),(y,η))=ω·y−x·η`.
This centering is specific to the real model.

*Needs:* §1.5. HeisenbergImprimitivity §1.1. LocallyCompactAbelianGroups §§1.7–1.8, §4.2. VonNeumannAlgebras §11.12. TimeFrequencyAnalysis §§1.1–1.3, §2.1.

Checks. For finite `M` of order `N` with counting measure, every phase point
has mass `1/N`. Include `M=ℤ/2ℤ` where parity is the identity.

## Layer 2: Convolutions and Young inequalities

### 2.1 Trace-class overlap

Assume Moyal. For `S,T ∈ S¹` prove `correlation_integral`,

    ‖C(S,T)‖₁ ≤ ‖S‖₁ ‖T‖₁,          ∫ C(S,T) = tr(S) tr(T).

For rank ones use `C(u ⊗ v,a ⊗ b) = ⟪v,Uₓa⟫ ⟪Uₓb,u⟫` at `x`, mixed
orthogonality and Cauchy–Schwarz. Extend by summable rank-one expansions
with sums of norm products arbitrarily close to the trace norms. Identify
the L¹ limit with the continuous correlation using §1.2. Prove pointwise
nonnegativity for positive inputs and equality of norms in that case.
Deduce `∫ ⟪u,αₓ T u⟫ dx = tr(T) ‖u‖²`.

With parity define the operator convolution

    (S ⋆ T)(x) = C(S,Ť)(x) = tr(S αₓ(P T P)).

Prove the same bounds and integral, commutativity by cyclicity and parity,
adjoint compatibility `conj(S ⋆ T)=S* ⋆ T*`, reflection and
`(αᵧ S) ⋆ T = S ⋆ (αᵧ T) = τᵧ(S ⋆ T)`.
See Werner [W], Lemma 3.1 and Proposition 3.2, p. 1405, and [FG],
Proposition 4.2 and Corollary 4.3, pp. 17–18.

*Needs:* §§1.2, 1.5. Tau Ceti `ContinuousLinearMap.exists_hasSum_rankOne_of_mem_traceClass`, `ContinuousLinearMap.hasSum_inner_apply_trace` and positive trace. Mathlib Tonelli.

### 2.2 The bounded endpoints

For `f ∈ L∞(X)`, `T ∈ S¹`, define `f ⋆ T` by
`⟪v,(f ⋆ T)u⟫ = ∫ f(x) ⟪v,αₓ(T)u⟫ dx`. Construct the bounded operator via
Riesz representation using §2.1. Prove uniqueness, the bound `‖f‖∞ ‖T‖₁`,
compatibility with §1.3 on the intersection, and

    tr(S(f ⋆ T)) = ∫ f(x) C(S,T)(x) dx,         S ∈ S¹.

Pass from rank ones by trace-norm continuity. Prove linearity in each input,
positivity for positive data, adjoint compatibility and
`(τᵧ f) ⋆ T = f ⋆ (αᵧ T) = αᵧ(f ⋆ T)`. Write `T ⋆ f = f ⋆ T`.
With parity extend the reflected product to one bounded and one trace-class
input by the same trace formula. Prove the translation, symmetry and adjoint
laws there. Prove the associated outputs have uniformly continuous representatives
for scalar outputs and norm-continuous orbits for operator outputs by translating
the trace-class factor. For `L¹ ⋆ L∞` and `L¹ ⋆ B(H)` translate the L¹ factor.

*Needs:* §§1.3, 1.5, 2.1. Mathlib `InnerProductSpace.toDual` and Bochner integration.

### 2.3 The full Young range

Let `1 ≤ p,q,r ≤ ∞`, `1/p + 1/q = 1 + 1/r`. In the following displays
write `E_p=Sᵖ` at finite exponents and `E_∞=B(H)`. Construct compatible
bilinear maps with norm at most one,

    Lᵖ × E_q → E_r,     E_p × E_q → Lʳ.

Use the integral pairing of §2.2 for the first on finite-rank tests and
the pointwise reflected trace for the second. Only the second requires parity.
Prove the unreflected correlation estimate too. For the trace use Schatten
inclusion and Hölder since `1/p+1/q ≥ 1`. For finite exponents verify the
ideal norm using finite-rank trace tests, first for bounded integrable masks
and finite-rank inputs where output membership follows from §1.3.
Extend by density. Identify the matrix integrals by the correlation bound
against rank ones. For infinite input exponents use §§1.3 and 2.2 directly.
For infinite output exponent and two finite inputs use the operator norm
or supremum bound, and prove compactness or vanishing at infinity by density.
For the latter use §2.1 and uniform continuity of L¹ overlaps.

Here is a joint proof of the two bounds. Take finite singular expansions
`A=Σ sᵢ uᵢ ⊗ vᵢ`, `B=Σ tⱼ aⱼ ⊗ bⱼ`. Dominate `|tr(B αₓ A)|` by
`Σ sᵢ tⱼ Kᵢⱼ(x)` where

    Kᵢⱼ(x) = |⟪bⱼ,Uₓuᵢ⟫| |⟪Uₓvᵢ,aⱼ⟫|.

Each integral is at most one by Moyal. Each row sum and column sum is at
most one by Bessel. For finite `a,b,c ≥ 1` with `1/a+1/b+1/c=2`, normalize
`‖f‖ₐ, ‖A‖_b, ‖B‖_c` to one. Bound `|f| sᵢ tⱼ` by the weighted arithmetic
mean of `|f|^a sᵢ^b`, `|f|^a tⱼ^c`, `sᵢ^b tⱼ^c` with respective weights
`1−1/c, 1−1/b, 1−1/a`. Omit zero weights. Sum and integrate against
`Kᵢⱼ dx` to obtain the trilinear bound. Use duality in either output.
Compare [LS], Proposition 4.2, p. 13 and [FG], Theorem 4.8, p. 20.
Read the last factor in [FG], (12), as `‖B‖_q` for the input `f ⋆ B`.

*Needs:* §§1.3, 2.1–2.2. SchattenClassesAndSchurMultipliers §§1.1–1.2. NoncommutativeIntegration §§1.4–1.5, 2.1. BanachSpaceTheory §5.6. Mathlib finite weighted AM–GM, Bessel inequality, Hölder and Lᵖ density.

### 2.4 Approximation and vanishing at infinity

Prove the following inclusions with the product norm bounds, using uniform
norms for `C₀` and operator norms for compact operators.

    C₀ ⋆ S¹ ⊆ K(H),      K(H) ⋆ S¹ ⊆ C₀,
    L¹ ⋆ K(H) ⊆ K(H),    L¹ ∗ C₀ ⊆ C₀.

Use compactly supported masks and finite-rank approximation. Prove also that
translations are norm continuous on `C₀` and that L¹ approximate units
converge in norm precisely on the subspaces of `L∞` and `B(H)` with norm
continuous orbits. Identify the scalar subspace with bounded uniformly
continuous representatives by uniform convergence of the smoothed functions.
See [W], Proposition 3.2, p. 1405 and [LS], §4.

*Needs:* §§1.3, 2.1–2.2. Mathlib density of compactly supported continuous functions in `C₀` and norm closedness of compact operators.

## Layer 3: Fourier–Wigner analysis

### 3.1 Fourier identities with a multiplier

For `f ∈ L¹(X)`, `T ∈ S¹`, set

    Ff(ξ) = ∫ f(x) χ(x,ξ) dx,        W(T)(ξ) = tr(T Uξ*),
    d(ξ) = m(ξ,−ξ),                  U_{−ξ} = d(ξ) Uξ*.

Prove continuity and the respective L¹ and trace-norm supremum bounds.
Prove `W(u ⊗ v)(ξ)=⟪Uξ v,u⟫`, `W(T)(0)=tr(T)` and the following laws.

    W(αₓ T)(ξ) = χ(x,ξ) W(T)(ξ),      W(f ⋆ T) = Ff W(T),
    W(T*)(ξ) = conj(d(ξ) W(T)(−ξ)),   W(Ť)(ξ) = W(T)(−ξ),
    F(C(S,T))(ξ) = d(ξ) W(S)(ξ) W(T)(−ξ),
    F(S ⋆ T)(ξ) = d(ξ) W(S)(ξ) W(T)(ξ).

Use parity only for the reflected identities and Moyal for the integrals
of correlations. Indeed
`tr((Uξ* S) αₓ(T Uξ))=χ(x,ξ) C(S,T)(x)`. Integrate by §2.1.
Under rephasing, `W(T)(ξ)` acquires the factor `conj(c(ξ))`. Check the
product formula under even rephasing. See [FG], Definition 6.12 and
Proposition 6.14, pp. 32–33.

Prove `W(T) ∈ C₀` under Moyal. For rank ones the squared modulus is a
uniformly continuous L¹ overlap. Approximate in trace norm. Compare [FG],
Proposition 6.16, p. 34.

*Needs:* §§1.3, 1.5, 2.1. Tau Ceti trace cyclicity and adjoint formula. Mathlib dominated convergence.

### 3.2 Haar scale and the two Plancherel theorems

Assume Moyal and duality. Transport scalar Plancherel along `ξ ↦ χ(·,ξ)`.
Prove the transported dual Haar measure equals the given one. For a unit
vector `u` set `T = u ⊗ u`. The nonzero function
`κ = C(T,T) = |W(T)|²` belongs to L¹ and L². By §3.1,
`Fκ=κ`, since `d(ξ) W(T)(−ξ)=conj(W(T)(ξ))`.
The scalar Plancherel norm identity therefore forces the proportionality
constant to be one. Deduce `F²=1` on L² by alternation, and give the
pointwise inversion formula on continuous L¹ functions with integrable
transform.

Extend `W` uniquely to a surjective linear isometry from `S²` onto `L²(X)`
with `⟪W(S),W(T)⟫=tr(S* T)`. Use mixed Moyal on finite ranks and trace-norm
approximation for compatibility on all of `S¹`. If `h ∈ L²` is perpendicular
to the range, each `conj(h) W(u ⊗ v)` is in L¹ with every Fourier coefficient
zero by covariance and duality. Use scalar uniqueness. The open sets
`{ξ | W(u ⊗ v)(ξ) ≠ 0}` cover `X` since `Uξ` is unitary. Take a countable
subcover to conclude `h=0` almost everywhere. Deduce trace-class injectivity.

Compare [FG], Theorems 6.7 and 6.23, pp. 31 and 37. The latter assumes
an integrable representation. The range argument here uses only the stated
hypotheses.

*Needs:* §3.1. VonNeumannAlgebras §§11.11–11.12. SchattenClassesAndSchurMultipliers §§1.1–1.2.

### 3.3 Inversion and the integrated representation

Specialize the integrated form of OperatorAlgebraDynamics D1.CentralTwists
to the scalar algebra acting by multiplication, trivial action, cocycle
`m` and modular function one. For `a,b ∈ L¹(X)` identify it with
`I(a)u = ∫ a(ξ) Uξ u dξ`, with `‖I(a)‖ ≤ ‖a‖₁`. Transport the laws

    I(a)* = I(ξ ↦ conj(d(ξ) a(−ξ))),
    I(a) I(b) = I(a ∗ₘ b),
    (a ∗ₘ b)(ξ) = ∫ a(x) b(ξ−x) m(x,ξ−x) dx    for a.e. ξ.

Use the L¹ extension of the twisted convolution and its product bound.
Under Moyal, if `T ∈ S¹` and `W(T) ∈ L¹`, prove `I(W(T))=T` by testing
against rank ones and applying mixed orthogonality. Under duality identify
`I(a)=W⁻¹(a)` for `a ∈ L¹ ∩ L²` by the same pairing. Hence all `I(a)` are
compact by L¹ approximation. Compare [FG], Propositions 6.19–6.20 and
6.26, pp. 35 and 37, and use the range proof in §3.2.

*Needs:* §§1.1, 3.1–3.2. OperatorAlgebraDynamics D1.CentralTwists. Mathlib vector integration, L¹ approximation and norm limits of compact operators.

### 3.4 The convolution algebra and its bounded module

Assume Moyal, duality and parity. Give `L¹(X) ⊕ S¹` the sum norm and product

    (f,S) ⋆ (g,T) = (f ∗ g + S ⋆ T, f ⋆ T + g ⋆ S).

Prove completeness, submultiplicativity, commutativity and associativity.
For three operators both bracketings have transform `d W(S) W(T) W(A)`.
Use §3.1 and injectivity for the other mixed products. Prove the isometric
involution `(f,S) ↦ (conj(f̌), (Š)*)` and that `(eₙ,0)` is a bounded
approximate identity for the positive scalar approximate units of §1.3.
See [FG], Proposition 4.4, p. 18, and Feichtinger–Halvdansson–Luef [FHL],
Propositions 2.1–2.2, pp. 5–6.

With the maximum norm on `L∞(X) ⊕ B(H)`, prove the same product formula
with one bounded argument gives a contractive module action. Establish
associativity in all positions of that argument. Prove weak-star continuity
in it against `L¹ ⊕ S¹` by the explicit transpose formula

    ⟨a ⋆ b, c⟩ = ⟨b, ǎ ⋆ c⟩,      a,c ∈ L¹ ⊕ S¹, b ∈ L∞ ⊕ B(H),

where the check acts componentwise. Extend the identities from bounded
integrable functions and finite ranks by weak-star density.
Compare [W], Proposition 3.2, pp. 1405–1406.

*Needs:* §§2.1–2.2, 3.1–3.2. BanachAlgebras §7.2. BanachSpaceTheory §5.6. VonNeumannAlgebras V4.Core.

### 3.5 The Euclidean Weyl correspondence

For the centered Euclidean lift identify `W(u ⊗ v)` with the
cross-ambiguity function and `F` with the symplectic transform in
TimeFrequencyAnalysis. Deduce `W(Op(a))=Fa` in L² for every L² Weyl symbol
by the rank-one formula and density. Compare [LS], Lemma 6.1 and Proposition 6.2, pp. 17–18.

*Needs:* §§1.6, 3.2. TimeFrequencyAnalysis §§2.1–2.3, §§3.2–3.3.

## Layer 4: Mixed-state localization

### 4.1 Quantization by a trace-class seed

Under Moyal, for `T ∈ S¹` bundle the maps `Q_T f = f ⋆ T` of §§1.3 and
2.2 on integrable and bounded masks. A density matrix is a positive
trace-class operator of trace one. Prove

    Q_T 1 = tr(T) I,        Q_T(τₓ f) = αₓ(Q_T f),
    (Q_T f)* = Q_{T*}(conj f),     tr(Q_T f) = tr(T) ∫ f    for f ∈ L¹.

For a density matrix prove positivity, unitality, the exact norm one on
bounded masks and `0 ≤ Q_T f ≤ I` for `0 ≤ f ≤ 1`. Identify positivity
in the spectral order on complex L∞ with a.e. nonnegativity. Use a bounded
measurable square root for the reverse implication and the a.e. formula
for `g* g` in the forward direction. Apply the commutative-domain theorem
to obtain complete positivity. For a measurable set `Ω` put
`E_T(Ω)=Q_T 𝟙_Ω`. Prove normalization, covariance, null-set invariance,
countable additivity on disjoint sets in the weak operator topology and
trace equal to volume when that volume is finite.
Compare [W], Proposition 3.3, pp. 1406–1407 and [FG], Theorem 5.7, pp. 25–26.

*Needs:* §§1.3, 2.1–2.2. Mathlib monotone and dominated convergence, `CStarAlgebra.spectralOrder` and `CStarAlgebra.spectralOrderedRing`. Tau Ceti `MeasureTheory.Lp.inftyCommCStarAlgebra` and `PositiveLinearMap.toCompletelyPositiveMapOfCommDomain`.

### 4.2 Berezin transforms and their kernels

For `T ∈ S¹` define `B_T(A)(x)=tr(A αₓ T)` on bounded operators. Give the
bounded uniformly continuous representative, covariance, adjoint and norm
bounds, positivity and unitality for a state. For a state prove complete positivity
into L∞ by the commutative-codomain theorem. Relate this to `A ⋆ Ť` when
parity is supplied. For trace-class `A` prove L¹ membership and the integral
formula. Establish both preadjoint identities

    tr(A Q_T f) = ∫ f B_T(A)

for the pairs `(A,f) ∈ S¹ × L∞` and `B(H) × L¹`. For `S,T ∈ S¹` prove

    B_T(Q_S f) = f ∗ C(S,T)

at every point for either mask class. For states the kernel is a probability
density. Exchanging the states reflects the kernel. For a density matrix
`T = Σ λⱼ uⱼ ⊗ uⱼ` prove the sums of the corresponding pure quantizations
and Berezin transforms with weights `λⱼ` converge in the respective map
norms using the trace-norm tail bound. See [FG], Lemma 5.1, p. 20,
and [H], Theorem 5.6, p. 23, in the right action convention.

*Needs:* §§2.1–2.2, 4.1. Tau Ceti positive trace and `PositiveLinearMap.toCompletelyPositiveMapOfCommCodomain`. Mathlib compact self-adjoint spectral theorem. VonNeumannAlgebras V4.Core. BanachSpaceTheory §5.6.

### 4.3 Classifying normal covariant maps

Prove that every complex-linear, normal, positive, unital, translation-covariant
map `Q : L∞(X) → B(H)` is `Q_T` for a unique density matrix. Prove the
converse and the corresponding result for maps `B(H) → L∞(X)` with `B_S`.
Normality means admitting a bounded preadjoint in the pairings of §4.2.
Two independently supplied maps may have different seeds.
See [W], Proposition 3.3, pp. 1406–1407, and [FG], Theorem 5.7(1),
pp. 25–26. Compare [H], Theorem 5.22, p. 30 for the different normalization
required by admissibility on general groups.

For `f ≥ 0` bounded and integrable, prove `tr(Q f)=∫ f` including trace-class
membership. Integrate `⟪Uₓv,Q(f) Uₓv⟫` for a unit vector `v`. The preadjoint
on `v ⊗ v` is positive of mass one, so covariance and Tonelli give the
integral of `f`. Expanding the positive square root in an orthonormal basis
and using Moyal gives the extended positive trace of `Q f`.

For nonnegative continuous compactly supported approximate units `eₙ`
of mass one, extract a weak operator limit `T` along a subsequence of
`Q(eₙ)` by diagonal selection on pairs from a countable dense set, extending
convergence by the uniform operator norm bound. Finite diagonal sums show
`T ≥ 0` and `tr T ≤ 1`. For continuous compactly supported `h`, move
`Q` through `h ∗ eₙ` by predual testing. Pass to the limit in
`Q(h ∗ eₙ)=h ⋆ Q(eₙ)` in matrix coefficients by dominated convergence.
Extend from these `h` to L∞ by normality and weak-star density. Unitality
gives `tr T=1`, and `eₙ ⋆ T → T` in trace norm proves uniqueness.
For the other direction of mapping apply the same extraction to the
positive mass-preserving preadjoint from L¹ to S¹, using L¹ density in
the last step.

*Needs:* §§1.3, 1.5, 4.1–4.2. VonNeumannAlgebras V4.Core. Tau Ceti `ContinuousLinearMapWOT.isCompact_image_ofCLM_closedBall`, `ContinuousLinearMap.IsPositive.positiveTrace_eq_tsum` and `ContinuousLinearMap.IsPositive.mem_traceClass_iff_positiveTrace_ne_top`.

### 4.4 Pure and mixed windows in Euclidean space

For analysis window `g` and synthesis window `h`, identify
`Q_{h ⊗ g} f = L_f^{g,h}` on both mask classes and
`B_{h ⊗ g}(A)(x)=⟪Uₓg,A Uₓh⟫`. Deduce the mixed-state expansion using
§4.2. For a unit `u`, compute
`C(h ⊗ g,u ⊗ u)(v) = V_g u(−v) conj(V_h u(−v))`.
Recover the single-window Berezin formula including its reflection.
See [LS], Theorem 5.1 and Proposition 5.2, pp. 16–17.

*Needs:* §§1.6, 4.1–4.2. TimeFrequencyAnalysis §§4.1, 4.3–4.4.

Checks. With `h=ig` both maps acquire a factor `i`. A convex combination
of two orthogonal unit-window projectors gives the same convex combination
of their localization operators.

## Layer 5: Wiener approximation and Tauberian consequences

### 5.1 Scalar approximation on LCA groups

For a family `F ⊆ L¹(G)` on any second-countable LCA group prove equality
of the closed span of its translates with the closed ideal it generates.
Use approximate units in one direction and continuous orbits in the other.
Prove this space is all of L¹ iff the transforms have no common zero on
the dual. Include the following two intermediate results.

1. Functions in L¹ with compactly supported Fourier transform are dense.
   Factor an L¹ function as a pointwise product of two L² functions,
   approximate their transforms in L² by compactly supported functions
   and use Cauchy–Schwarz. Prove the transform-of-product formula for two
   L² factors by Plancherel, including its continuous representative.
2. For compact `K` in an open subset `O` of the dual, construct `e ∈ L¹`
   whose transform equals one on `K` and has support in `O`.
   Choose a compact identity neighborhood `V` with `K+V−V ⊆ O`.
   Use `𝟙_{K+V} ∗ 𝟙_{−V} / |V|` and the preceding product formula.

If a closed ideal `J` misses a compact-spectrum `h`, take a maximal ideal
of the unitization containing `{a | a ∗ h ∈ J}`. It contains `J` and
`1−e` for a local unit on the spectrum of `h`. The associated complex
character restricts nontrivially to L¹ and hence is Fourier evaluation at
a common zero of `J`. Conversely every such evaluation is a nonzero
continuous annihilator. Compare [FG], Theorem 6.10, p. 32.

*Needs:* BanachAlgebras §§1.1, 3.1, 7.2, 7.5. VonNeumannAlgebras §11.12. Mathlib unitization, maximal ideals and the complex Banach algebra character correspondence.

### 5.2 Quantum Wiener theorem for families

Assume Moyal, duality and parity. For a family `R ⊆ S¹` prove equivalence
of the following conditions. All spans are complex linear spans.

1. `{αₓ T | x ∈ X, T ∈ R}` spans densely in trace norm.
2. `{f ⋆ T | f ∈ L¹, T ∈ R}` spans densely in trace norm.
3. `{S ⋆ T | S ∈ S¹, T ∈ R}` spans densely in L¹.
4. `{T ⋆ T | T ∈ R}` is a scalar Wiener family.
5. At each `ξ` there exists `T ∈ R` with `W(T)(ξ) ≠ 0`.
6. The maps `B_T` for `T ∈ R` jointly separate bounded operators.
7. The maps `Q_T` for `T ∈ R` jointly separate bounded masks up to a.e. equality.

For (5) to (4) use the nonvanishing multiplier in §3.1. Convolve the
dense scalar translates with any trace-class input, reassociate by §3.4
and use approximate units for (4) to (2). A common zero rules out (1)
by rank-one testing. Pass between (1) and (2) as in §5.1, and use the
two preadjoints and reflection to obtain the separation criteria.
For the last step the functions testing a bounded mask are
`C(S,T)(x)=C(T,S)(−x)`, so reflection preserves density.
See [W], Proposition 3.5, p. 1407 and [FG], Theorem 6.30, pp. 41–42.

Prove also that a scalar Wiener family `F` generates a trace-norm dense
span of `f ⋆ T` with `f ∈ F` and arbitrary `T ∈ S¹`, and conversely.
Compare [FG], Theorem 6.31, pp. 42–43. These proofs work without choosing
a single trace-class operator with nowhere-zero transform.

*Needs:* §§1.3, 3.1–3.2, 3.4, 4.1–4.2, 5.1. VonNeumannAlgebras V4.Core. BanachSpaceTheory §5.6. Mathlib Hahn–Banach separation.

### 5.3 Regularity and informational completeness

Assume Moyal and duality. Use parity for the trace-norm criterion via §5.2.
For `T ∈ S¹` and `1 ≤ p < ∞` call `T` p-regular if its translates span
densely in `Sᵖ`. At infinity use weak-star density in `B(H)` against
`S¹`. Prove equivalence to injectivity of `B_T` on the conjugate space
`E_q` of §2.3 by trace duality. For finite `p` also prove equivalence to
dense range of `Q_T : Lᵖ → Sᵖ` by L¹ intersection density and approximate
units. Prove the following precise tests for `Z_T = {ξ | W(T)(ξ)=0}`.

    p = 1       Z_T is empty,
    p = 2       Z_T is Haar null,
    p = ∞       Z_T has empty interior.

For `p=2` apply §3.2 to the orbit and Fourier uniqueness to the product
of two L² functions. For the last line a trace-class annihilator `A`
satisfies `W(A)(ξ) W(T)(−ξ)=0`. Use continuity. Conversely, given an
open subset of `−Z_T`, use §5.1 to localize the transform of a rank-one
witness there by an L¹ average and produce a nonzero annihilator.
Compare Kiukas–Lahti–Schultz–Werner [KLSW], Propositions 1–4, pp. 4–7
and [LS], Theorems 7.2–7.3, pp. 24–25.

For a density matrix prove that the probabilities `Ω ↦ tr(A E_T(Ω))`
distinguish all states `A` iff `Z_T` has empty interior. Recover `B_T(A)`
as the continuous probability density. For necessity take a nonzero
self-adjoint part of an annihilator. Its trace is zero by integration,
so normalize its positive and negative parts to two different states.
For a pure Euclidean state identify `Z_T` with the ambiguity zero set and
deduce all three regularities for the unit Gaussian.

*Needs:* §§2.3, 3.1–3.2, 3.5, 4.1–4.2, 4.4, 5.1–5.2. NoncommutativeIntegration §§1.5, 2.1. VonNeumannAlgebras V4.Core. TimeFrequencyAnalysis §5.1.

### 5.4 Tauberian limits and compactness

Assume Moyal, duality and parity. Take `c ∈ ℂ`, a trace-class Wiener family
`R` and a scalar Wiener family `F`. For `f ∈ L∞` prove that the following tests are equivalent, and
that either implies the same two tests with all trace-class and L¹ inputs.

    Q_T(f) − c tr(T) I ∈ K(H)              for every T ∈ R,
    f ∗ g − c ∫ g ∈ C₀                     for every g ∈ F.

For `A ∈ B(H)` give the parallel equivalence and extension

    B_T(A) − c tr(T) ∈ C₀                  for every T ∈ R,
    g ⋆ A − c (∫ g) I ∈ K(H)               for every g ∈ F.

Subtract the constant first. Extend each test to its translates and
closed span by the bounds. Transfer between the two spaces by associating
a further convolution and using §§2.4 and 5.2 with the full families.
Deduce `f−c ∈ C₀` for bounded uniformly continuous representatives and
`A−cI ∈ K(H)` for operators with norm-continuous orbit by approximate
units. Prove the converses. Compare Luef–Skrettingland [WT], Theorems 4.1,
5.1 and 5.2, statements on pp. 3–4 and 6.

For a density matrix `T` with nowhere-zero transform, conclude that
`Q_T f` is compact iff `B_T(Q_T f) ∈ C₀` for any bounded mask. The
continuity here comes from translating the trace-class seed.

*Needs:* §§2.2, 2.4, 3.4, 4.1–4.2, 5.2.

## Layer 6: Right Haar orthogonality and the window operator

The remaining layers use a general group `G` as in §1.1. No commutativity,
parity or identification with the dual is assumed. Use the right averages
of §1.3 and the notation of Halvdansson [H], with inner products reversed
to put the linear slot second.

### 6.1 Normalization and supplied data

Fix regular left Haar `μₗ` and put `μᵣ = inv_* μₗ`. Write `δ(x)` for
`Measure.modularCharacter x`, characterized by `(Rₓ)_* μₗ = δ(x) μₗ`
for `Rₓ y = yx`. Record the identities

    dμᵣ(x) = δ(x) dμₗ(x),        (Lₓ)_* μᵣ = δ(x)⁻¹ μᵣ,
    βₓ A = Uₓ* A Uₓ = α_{x⁻¹} A,       βₓ βᵧ = β_{yx}.

Use `b_w u(x) = ⟪w,Uₓu⟫`. For a projective lift prove
`b_w u(x) = m(x,x⁻¹) ⟪U_{x⁻¹}w,u⟫`. Prove that products of one
coefficient with a conjugated coefficient agree after inversion. Identify
the two L² membership tests. Reuse §1.3 for averages and write
`P(T,A)(x) = tr(T βₓ A)` for the unreflected correlation.

Define `WindowData` on a supplied lift and positive self-adjoint injective
operator `C` with dense domain. Require that for each `u ≠ 0`,
`b_w u ∈ L²(μᵣ)` iff `w ∈ dom C`, and that for all such windows `w,v`
and all signals `u,t`,

    ∫ b_w u(x) conj(b_v t(x)) dμᵣ(x) = ⟪t,u⟫ ⟪Cw,Cv⟫.

Include absolute convergence. Give also the equivalent left Haar formula
with windows in the first slot. See [H], §2.3.1, p. 5, and Theorem 4.1,
(2), p. 13. Here `C = D⁻¹` and `δ(x) = Δ_G(x⁻¹)` in the measure convention
of [H].

*Needs:* §§1.1–1.3. Mathlib `LinearPMap`, `IsSelfAdjoint`, Haar inversion. Tau Ceti `Measure.inv_eq_withDensity_modularCharacter_of_regular`, `Measure.map_left_mul_eq_modularCharacter_inv_smul` and `ContRepresentation.squareIntegrableVectors`.

Checks. On the trivial group of mass one take `w = i`, `v = u = t = 1`
in ℂ. The integral and the right side are both `−i`.

### 6.2 Uniqueness, inverse and covariance

Given `WindowData`, prove uniqueness of `C` by recovering its closed form
on the whole domain using a unit signal. Define `D` by reversing the graph
of `C` and prove `InverseGraph C D` iff `D = C.inverse`. Prove positivity, self-adjointness, `dom D = ran C` and
`ran D = dom C`, both dense. Prove equality of the translated domains
and the following identities there.

    C Uₓ = √δ(x) Uₓ C,      D Uₓ = δ(x)^(−1/2) Uₓ D,
    Uₓ D Uₓ* = √δ(x) D.

Use right translation of the left coefficient and uniqueness of the positive
operator representing the scaled form. For `D` invert the graph. With
`dμᵣ = δ dμₗ` this last factor is `1/√Δ_G(x)`. Equation (3) of [H],
p. 13, displays its reciprocal. The affine model in §10.2 illustrates
the distinction. Prove invariance under continuous
normalized rephasing. Rescaling both measures by `r > 0` multiplies `C` by
`√r` and `D` by `1/√r`.

*Needs:* §6.1. Mathlib `LinearPMap.inverse`, `LinearPMap.inverse_graph`, `LinearPMap.inverse_domain` and `LinearPMap.inverse_range`. VonNeumannAlgebras V10.ClosedOperators. Tau Ceti `Measure.map_right_mul_eq_modularCharacter_smul_of_sigmaCompactSpace`.

### 6.3 Projective construction from one coefficient

Given a topologically irreducible lift and a single pair of
nonzero vectors with `b_w u ∈ L²(μᵣ)`, construct `WindowData`. Apply
DufloMoore to the ordinary representation `(z,x) ↦ z Uₓ` on the circle
extension with product left Haar and central probability. Prove its modular
character pulls back `δ` by integrating first in the circle. Identify the
supplied conditions with the ordinary ones for
a genuine lift. Descend the maximal domain and polarized identity as in §1.4. This construction works
without the unimodularity assumption used to obtain the scalar in §1.4.

*Needs:* §§6.1–6.2. OperatorAlgebraDynamics D1.BorelPrefix. RepresentationTheory/DufloMoore Layer 1 and RepresentationTheory/DufloMoore §§2.1–2.2. Tau Ceti `ContRepresentation.IsTopologicallyIrreducible.mem_squareIntegrableVectors_of_memLp`.

### 6.4 The unimodular comparison

On a unimodular group prove that a supplied degree `d > 0` as in §1.4
gives `WindowData` with full domain and `C = d^(−1/2) I`, and conversely.
For the constructed data identify this scalar by DufloMoore §2.3 on the
extension and the degree comparison of §1.4. Deduce `D = √d I` and
`C = D = I` for Haar measure scaled by `d`. In particular the supplied
Moyal hypothesis directly yields the identity window operator.

*Needs:* §§1.4, 6.1–6.3. RepresentationTheory/DufloMoore §2.3.

Checks. Haar probability and an irreducible compact model of dimension `n`
give `C = I/√n`.

## Layer 7: Admissible operators and weighted traces

Use the supplied data of §6.1. The proofs about a given operator need no
construction of a representation from a square-integrable coefficient.

### 7.1 Trace-class extension of the form

For `A ∈ B(H)` define `HasWeight C A R` for `R ∈ S¹` by

    ⟪Cu,A Cv⟫ = ⟪u,Rv⟫                 (u,v ∈ dom C).

Prove equivalence to `A(ran C) ⊆ dom C` and `C A Cv = Rv` on `dom C` by
self-adjointness. Thus `R` is the unique bounded trace-class extension
of this composition. Call `A` admissible when such `R` exists and write
`W_C(A) = R`, `τ(A) = tr R`. Include zero in this linear space. Removing zero
gives [H], Definition 4.3, p. 15. Prove the equivalent inverse formula
`⟪v,A u⟫ = ⟪Dv,R Du⟫` on `dom D` whenever the inverse is supplied.

Prove linearity, preservation of adjoints, and equivalence of positivity
of `A` and `R` by density. Establish completeness in `‖A‖ + ‖W_C(A)‖₁` by
passing to the limit in the form. Under `C = d^(−1/2) I` recover exactly
`S¹`, with `W_C(A) = A/d`. Use the term weighted trace for the functional
`τ`. Cyclicity of the ordinary trace is applied to the bounded extensions.

*Needs:* §6.1. Mathlib `LinearPMap.mem_adjoint_domain_iff_exists`, `LinearPMap.adjoint_apply_eq`, `LinearPMap.isSelfAdjoint_def` and completeness of bounded operators. Tau Ceti `traceClassTraceCLM` and completeness of the trace-class carrier.

### 7.2 Rank one and positive compact operators

For `u,v ≠ 0` prove that `u ⊗ v` is admissible precisely when both vectors
belong to `dom C`, with

    W_C(u ⊗ v) = Cu ⊗ Cv,       τ(u ⊗ v) = ⟪Cv,Cu⟫.

For necessity use the range condition of §7.1 for the operator and its
adjoint. For positive compact `A` use an orthonormal list of eigenvectors
`g_j` for the strictly positive eigenvalues `s_j`, counted with multiplicity.
Prove that admissibility is equivalent to

    g_j ∈ dom C for each j,       Σ_j s_j ‖C g_j‖² < ∞.

Prove trace-norm convergence of `Σ_j s_j Cg_j ⊗ Cg_j` to `W_C(A)` and identify
its trace with the displayed sum. For necessity bound each summand's
quadratic form by the form of `W_C(A)` on `dom C`. Recover domain membership
by the adjoint test, then bound the traces of all finite partial sums.
For sufficiency test the series against the domain. Compare [H],
Propositions 4.7–4.8, pp. 15–16.

*Needs:* §7.1. Mathlib compact self-adjoint spectral theorem. Tau Ceti `ContinuousLinearMap.trace_rankOne`, `ContinuousLinearMap.nuclearENorm_rankOne` and positive trace monotonicity.

Checks. Eigenvectors in the kernel need no admissibility assumption.

### 7.3 Detecting admissibility by one positive overlap

For any bounded positive `A` and orthonormal basis `e_j` put `w_j = √A e_j`.
Prove with extended values that for every nonzero `u`,

    ∫ ⟪Uₓu,A Uₓu⟫ dμᵣ(x) = ‖u‖² Σ_j ‖C w_j‖²,

taking real parts and assigning infinity to a term outside `dom C`.
Use Parseval, Tonelli and the single-signal criterion of §6.1. Prove that
finiteness is equivalent to admissibility and that the sum is then `τ(A)`.
Use the partial-sum argument of §7.2 on `√A P_J √A`, where `P_J` is a finite
basis projection. The sums converge strongly to `A`. This includes positive
operators with no compactness hypothesis. Compare the expansion of
`E(B)^(1/2)` in Kiukas [K], proof of Lemma 4, p. 9. Apply the same
calculation to `√A` using only positivity and boundedness.

For each fixed nonzero positive `T ∈ S¹`, deduce that `P(T,A) ∈ L¹(μᵣ)`
iff `A` is admissible, in which case its integral is `tr(T) τ(A)`.
Expand `T` using its positive spectrum. Compare the compact case of [H],
Corollary 4.9, p. 17. Show also that `0 ≤ B ≤ A` and admissibility of `A`
imply admissibility of `B` and `τ(B) ≤ τ(A)`.

*Needs:* §§1.2, 6.1, 7.1–7.2. Mathlib positive square roots, Parseval and Tonelli. Tau Ceti `ContinuousLinearMap.IsPositive.positiveTrace_eq_tsum`.

## Layer 8: Operator convolution estimates

### 8.1 Integrable correlations

For admissible `A ∈ B(H)` with `R = W_C(A)` and arbitrary `T ∈ S¹`, prove

    ‖P(T,A)‖_{L¹(μᵣ)} ≤ ‖T‖₁ ‖R‖₁,
    ∫ P(T,A)(x) dμᵣ(x) = tr(T) tr(R).

First take `T = u ⊗ v` with `u,v ∈ dom D`. The inverse form identity
and covariance give the integrand, including its measure, as

    ⟪D Uₓv,R D Uₓu⟫ dμᵣ(x) = ⟪Uₓ Dv,R Uₓ Du⟫ dμₗ(x).

Expand `R` in singular vectors. For a term `a ⊗ b` apply left orthogonality
with windows `Dv,Du` and signals `a,b`. Cauchy–Schwarz bounds the L¹ norm
by `‖v‖ ‖u‖ ‖a‖ ‖b‖`, and the integral is `⟪v,u⟫ ⟪b,a⟫`.
This allows arbitrary singular vectors of `R`. Extend to all rank ones
by density and pointwise convergence, then to `T` by an absolutely summable
singular expansion. By §1.2
`P(A,T)(x) = P(T,A)(x⁻¹)` also makes sense with the trace-class input
second. Prove `∫ P(A,T) dμₗ = tr(T) τ(A)` and the same norm bound.
If both are admissible and trace class, `∫ P(T,A) dμₗ = tr(A) τ(T)`.
Compare [H], Theorem 4.2 and Corollaries 4.4 and 4.6, pp. 13–15.

*Needs:* §§1.2, 6.1–6.2, 7.1. Tau Ceti `ContinuousLinearMap.exists_hasSum_rankOne_of_mem_traceClass` and `ContinuousLinearMap.hasSum_inner_apply_trace`. Mathlib Cauchy–Schwarz and integration of absolutely summable series.

Checks. For `A = v ⊗ w` with both vectors in `dom C`, the rank-one test
`T = u ⊗ t` gives the polarized identity of §6.1.

### 8.2 Preservation under averaging

Prove admissibility of each `βₓ A` for admissible `A` and establish
`W_C(βₓ A) = δ(x)⁻¹ βₓ W_C(A)` by testing on `dom C`. For a measurable
complex mask `f ∈ L¹(μᵣ) ∩ L¹(μₗ)` write `Q_A(f) = ∫ f(x) βₓ A dμᵣ(x)`
as in §1.3. Prove

    W_C(Q_A(f)) = ∫ f(x) βₓ W_C(A) dμₗ(x),
    τ(Q_A(f)) = (∫ f dμₗ) τ(A),       ‖W_C(Q_A(f))‖₁ ≤ ‖f‖_{L¹(μₗ)} ‖W_C(A)‖₁.

Use trace-norm integration on the right and extend the form identity by
testing. For `A ∈ S¹` also recover the ordinary trace `tr(A) ∫ f dμᵣ`.
For nonzero positive admissible `A` and nonnegative `f ∈ L¹(μᵣ)`, prove
that left integrability is necessary for admissibility of the average.
Integrate its positive overlap against a unit vector, use `βᵧ βₓ = β_{xy}`
and change `y ↦ xy` with the right Haar scaling of §6.1. Compare [H],
Proposition 4.10, (8), p. 18.

*Needs:* §§1.2–1.3, 6.1–6.2, 7.1, 7.3. Mathlib Tonelli and Bochner integration.

### 8.3 The two Schatten estimates

Let `A ∈ S¹` be admissible and set `a = ‖A‖₁`, `b = ‖W_C(A)‖₁`. Use
`E_p = Sᵖ` for `1 ≤ p < ∞`, `E_∞ = B(H)`. For conjugate `p,q` prove

    ‖P(T,A)‖_{Lᵖ(μᵣ)} ≤ a^(1/q) b^(1/p) ‖T‖_{E_p},
    ‖Q_A(f)‖_{E_p} ≤ a^(1/p) b^(1/q) ‖f‖_{Lᵖ(μᵣ)}.

Omit factors with exponent zero. Give compatible extensions on intersections
and the adjoint identity `tr(T Q_A(f)) = ∫ f P(T,A) dμᵣ` for `T ∈ E_q`.
Use §8.1 at the integrable correlation endpoint and §1.3 at the integrable
mask endpoint. At infinity construct the weak integral by testing on rank
ones and extend the pairing in trace norm.

For a direct proof with `T = Σ s_j u_j ⊗ v_j` in singular form put
`k_j(x) = |⟪v_j,βₓ(A)u_j⟫|`. Show `Σ_j k_j(x) ≤ a` by finite-rank tests
with suitable phases, and `∫ k_j dμᵣ ≤ b` by §8.1. For `1 < p < ∞`
apply weighted Hölder to `Σ_j s_j k_j`, integrate and pass by density.
Use finite-rank dual tests for the mask estimate, first for bounded
integrable masks, then pass by density and identify all matrix coefficients.
Prove compactness for bounded masks whose positive absolute superlevel
sets have finite measure by uniform truncation. See [H], Propositions
4.11, 4.13–4.14 and Corollary 4.15, pp. 18–21.

*Needs:* §§1.2–1.3, 8.1. SchattenClassesAndSchurMultipliers §§1.1–1.2. NoncommutativeIntegration §§1.4–1.5, 2.1. BanachSpaceTheory §5.6. Mathlib Hölder, Riesz representation and Lᵖ density. Tau Ceti `ContinuousLinearMap.schattenGauge_eq_iSup_trace_comp`.

### 8.4 Vector and operator wavelet transforms

For `S ∈ B(H)` prove that admissibility of `S* S` is equivalent to
`S C` on `dom C` extending to a Hilbert–Schmidt operator `K_S`. Factor
the form of §7.1 and use `‖K_S‖₂² = τ(S* S)`. For two such windows prove
`W_C(S* T) = K_S* K_T`. Establish the polarized identities

    ∫ ⟪S Uₓu,T Uₓv⟫ dμᵣ(x) = ⟪u,v⟫ ⟪K_S,K_T⟫₂,
    ∫ ⟪S UₓF,T UₓJ⟫₂ dμᵣ(x) = ⟪F,J⟫₂ ⟪K_S,K_T⟫₂.

Here `F,J ∈ S²` and `⟪F,J⟫₂ = tr(F* J)`. Construct the two L² analysis
maps, prove strong measurability and use §8.1 on rank ones and then
`J F*`. Deduce the adjoint reconstruction formulas and isometries for
`‖K_S‖₂ = 1`. The two diagonal hypotheses ensure both transforms are
in L² even when the mixed product vanishes. See [H], Definitions 5.23
and 5.25 and Propositions 5.24 and 5.26, pp. 31–32.

*Needs:* §§7.1, 8.1. SchattenClassesAndSchurMultipliers §§1.1–1.2. Mathlib `ContinuousLinearMap.adjoint` and Hilbert-valued L². Tau Ceti `ContinuousLinearMap.nuclearENorm_adjoint_comp_self`, `ContinuousLinearMap.hasSum_inner_apply_apply_trace_adjoint_comp`, `ContinuousLinearMap.trace_comp_comm_of_mem_hilbertSchmidt` and `TauCeti.OperatorIdealFamily.comp_mem_traceClass`.

## Layer 9: Covariance and localization on a group

### 9.1 Quantization by a trace-class parameter

For every `R ∈ S¹` define `Γ_R : L∞(μᵣ) → B(H)` by the form on `dom D`,

    ⟪v,Γ_R(f)u⟫ = ∫ f(x) ⟪D Uₓv,R D Uₓu⟫ dμᵣ(x)
                 = ∫ f(x) ⟪Uₓ Dv,R Uₓ Du⟫ dμₗ(x).

Construct the unique bounded extension with `‖Γ_R(f)‖ ≤ ‖R‖₁ ‖f‖∞`
by the rank-one calculation in §8.1. Extend the L¹ matrix densities
from this domain to all rank-one tests, then to a bounded preadjoint
`S¹ → L¹(μᵣ)` by singular expansions. Prove independence of expansions
by testing against all bounded functions. Establish adjoint compatibility,
positivity for positive parameters and masks, and

    Γ_R(1) = tr(R) I,        βₓ Γ_R(f) = Γ_R(y ↦ f(y x⁻¹)).

For every bounded admissible `A`, construct `Q_A(f)` for bounded masks
by integrating `f(x) ⟪v,βₓ(A)u⟫` against right Haar. Use §8.1 to bound the
form by `‖f‖∞ ‖W_C(A)‖₁ ‖v‖ ‖u‖`. Prove `Q_A = Γ_{W_C(A)}` on these
masks and agreement with §1.3 on bounded integrable masks.
For general `R` the notation `D R D` inside quantization specifies only
a form. See [H], Lemma 4.12, p. 19, and Proposition 5.21, p. 29.

*Needs:* §§6.1–6.2, 7.1, 8.1. Mathlib `InnerProductSpace.toDual`. VonNeumannAlgebras V4.Core.

### 9.2 The correspondence theorem

Classify complex-linear positive unital maps `Q : L∞(μᵣ) → B(H)`
satisfying the covariance of §9.1 and admitting a bounded preadjoint
for the bilinear trace and integral pairings. Prove that they are exactly
`Γ_R` for unique positive trace-class parameters `R` of trace one.
Compare [H], Theorem 5.22, p. 30, and Kiukas [K], Theorems 1 and 2,
pp. 7 and 10, and the remark on p. 12. Invert the group coordinate in
[K]. Its operator `C_U` corresponds to `D` here.

For bounded `h ≥ 0` with finite left integral prove admissibility of
`Q(h)` and `τ(Q(h)) = ∫ h dμₗ`. Integrate the quadratic form of
`βₓ Q(h)` on a unit vector against `μᵣ(x)`. Covariance and the positive
mass-one preadjoint density give the left integral by Tonelli and
`∫ h(y x⁻¹) dμᵣ(x) = ∫ h dμₗ`. Apply §7.3.

Take nonnegative continuous compactly supported approximate units `e_n`
of left mass one with supports shrinking to the identity, using
`Measure.approximateIdentity` on a decreasing countable neighborhood
basis. Extract a weak
operator limit `R` of a subsequence of `W_C(Q(e_n))`. Use separability and
finite diagonal sums to see `R ≥ 0`, `tr R ≤ 1`. For `f` continuous with
compact support integrate `f(x) βₓ Q(e_n)` against right Haar. By covariance
and predual testing this gives `Q(h_n)` with

    h_n(y) = ∫ f(x) e_n(y x⁻¹) dμᵣ(x)
           = ∫ e_n(z) f(z⁻¹ y) dμₗ(z).

Prove uniform convergence to `f`. On `dom D` use §9.1 and dominated
convergence against `|f| dμₗ` to obtain `Q(f) = Γ_R(f)`. Extend by
normality and weak-star density. Evaluate at one to get `tr R = 1`.
For uniqueness test continuous compactly supported functions in the second
formula of §9.1, use continuity to evaluate at the identity and use density
of `ran D`. On an abelian phase group at degree one recover the
quantization direction of §4.3 after inversion of masks.

*Needs:* §§1.3, 7.1, 7.3, 9.1. BanachAlgebras §7.2. VonNeumannAlgebras V4.Core. Tau Ceti `Measure.approximateIdentity`, `ContinuousLinearMapWOT.isCompact_image_ofCLM_closedBall`, `ContinuousLinearMap.IsPositive.positiveTrace_eq_tsum` and `ContinuousLinearMap.IsPositive.mem_traceClass_iff_positiveTrace_ne_top`. Mathlib separability and Haar regularity.

### 9.3 Cohen distributions and mixed-state localization

For bounded `A` put `q_A(v,u)(x) = ⟪Uₓv,A Uₓu⟫`. Prove that continuous
scalar-valued families conjugate-linear in `v`, linear in `u`, bounded at
the identity by `K ‖v‖ ‖u‖` and satisfying

    q(Uᵧv,Uᵧu)(x) = q(v,u)(xy)

are exactly these families, with unique `A`. Represent the form at the
identity and translate. Characterize positivity by nonnegativity of every
diagonal. For positive `A` characterize the energy identity
`∫ q_A(u,u) dμᵣ = ‖u‖²` by admissibility and `τ(A) = 1`.
See [H], Propositions 5.4–5.5, pp. 21–22.

For positive admissible `A ∈ S¹` with `τ(A) = 1` and measurable `Ω` of
finite right measure, construct the mixed-state localization `E = Q_A(𝟙_Ω)`.
In an orthonormal list of positive-spectrum eigenvectors `w_j` of `A`
with eigenvalues `s_j`, prove

    q_A(v,u) = Σ_j s_j conj(b_{w_j} v) b_{w_j} u.

Prove uniform and L¹ convergence by the trace and weighted trace tails
respectively. Identify
`⟪u,E u⟫` with its diagonal integral over `Ω`. Establish

    0 ≤ E ≤ I,        E ∈ S¹,        tr(E) = μᵣ(Ω) tr(A).

List the positive eigenvalues of `E` in nonincreasing order with
multiplicity. Give the spectral decomposition and characterize each
successive eigenvalue by maximizing the localized energy on the orthogonal
complement of previously chosen leading eigenvectors. For `A = w ⊗ w`
with `‖Cw‖ = 1` identify the localization with compression of mask
multiplication by the isometric coefficient map `u ↦ b_w u`.
Compare [H], Theorem 5.6 and Proposition 5.7, p. 23, and Lemma 5.15, p. 25.

*Needs:* §§1.3, 6.1, 7.2–7.3, 8.1, 9.1. Mathlib compact spectral theorem and bounded form representation. Tau Ceti `ContinuousLinearMap.exists_hilbertBasis_apply_eq_ofReal_smul` and `ContinuousLinearMap.hasSum_eigenvalues_re_trace`.

### 9.4 Berezin–Lieb inequalities with both trace constants

Take a nonzero positive admissible `A ∈ S¹`, put `a = tr(A)` and `b = τ(A)`,
and let `Φ : [0,∞) → [0,∞)` be continuous convex with `Φ(0) = 0`.
For positive `T ∈ S¹` and bounded nonnegative `f ∈ L¹(μᵣ)` prove

    ∫ Φ(P(T,A)(x)) dμᵣ(x) ≤ (b/a) tr(Φ(a T)),
    tr(Φ(Q_A(f))) ≤ (a/b) ∫ Φ(b f(x)) dμᵣ(x).

For the first inequality take an eigenbasis of `T` and apply Jensen with
the diagonal entries of `βₓ A / a`. For the second use an eigenbasis of
`Q_A(f)` and probability densities `q_A(u,u)/b`. Use Tonelli, §8.1 and
a linear majorant on bounded intervals to justify both traces. Compare
[H], Theorem 5.27, p. 33.

*Needs:* §§1.3, 7.3, 8.1, 9.3. Mathlib Jensen, Tonelli and continuous functional calculus. Tau Ceti `ContinuousLinearMap.hasSum_eigenvalues_re_trace`.

Checks. For `Φ(t) = t` both inequalities are equalities, even when `a ≠ b`.

## Layer 10: The affine group and analytic wavelets

### 10.1 Positive frequencies and the affine representation

Use `TauCeti.AxB`. Write `(x,a)` for translation `x` and scale `a > 0`,
hence `AxB.mk a x ha` in the library. Transport the coordinate formulas to
this order, including the inversion of the chosen Haar measure.

    (x,a)(y,b) = (x+ay,ab),       (x,a)⁻¹ = (−x/a,1/a),
    dμₗ = dx da/a²,               dμᵣ = dx da/a,       δ(x,a) = a.

Identify the closed subspace of `L²(ℝ)` whose Fourier transform vanishes
a.e. on negative frequencies with `H₊ = L²((0,∞),dξ)` by Fourier transform
and restriction. Use zero extension and inverse Fourier transform for the
inverse. With `e(t) = exp(2πit)` prove that this unitary intertwines

    f(t) ↦ a^(−1/2) f((t−x)/a),       U_(x,a) g(ξ) = √a e(−xξ) g(aξ).

Use translation parameter `−x` in `Measure.translateLp`. Prove that
`g ↦ (ξ ↦ √ξ g(ξ))` intertwines `U` unitarily with `axbRep (−2π)`
on `L²((0,∞),dξ/ξ)`. Transfer strong continuity and topological
irreducibility from SpecialFunctionsGroupModels §2.4. Compare the multiplier
there with `AxB.affineAction` at complex parameter `−2πi`.
See [H], §§2.3.3–2.3.4, p. 6. ContinuousWaveletAndWeinsteinTransforms
treats the full-line transform and its positive-scale isometry for balanced
frequency halves. Here both input and window belong to the positive-frequency
subspace.

*Needs:* §§1.1, 6.1. SpecialFunctionsGroupModels §§0.2, 2.4. Mathlib `Lp.fourierTransformₗᵢ`. Tau Ceti `AxB.map_coords_volume`, `AxB.map_coords_inv_volume`, `AxB.coe_modularCharacter`, `AxB.affineAction`, `Lp.fourier_dilateLp` and `Lp.coeFn_fourier_translateLp`.

### 10.2 The affine Duflo–Moore operator

For `g,f ∈ H₊` set `W_g f(x,a) = ⟪U_(x,a) g,f⟫`. Identify it with the
time-domain wavelet integral of [H], §2.3.3, p. 6, on the inverse images
of `g,f`. For `u = 𝟙_[1,2]` prove the extended nonnegative integral identity

    ∫ |W_g u(x,a)|² dμₗ(x,a) = ∫₀^∞ |g(ξ)|² dξ/ξ.

For each `a` use Plancherel in `x` on `√a conj(g(aξ)) u(ξ)` extended by
zero, which belongs to L¹ and L². Then use Tonelli and substitute `r = aξ`.
Taking `g = u` gives a nonzero admissible pair. Use the one-coefficient
criterion and the closed form on this unit signal to identify

    Cg(ξ) = g(ξ)/√ξ,                  Dg(ξ) = √ξ g(ξ)

on their maximal domains in `H₊`. Prove positivity, self-adjointness and
the inverse identities on those domains. Deduce the polarized wavelet
identity with `μₗ` for `W` and `μᵣ` for `W` composed with inversion.
Check `C U_(x,a) g = √a U_(x,a) Cg` on `dom C`.
Compare [H], Theorem 4.1, p. 13.

*Needs:* §§6.2, 10.1. RepresentationTheory/DufloMoore Layer 1 and RepresentationTheory/DufloMoore §2.1. Mathlib Plancherel and Tonelli. Tau Ceti `Integrable.coeFn_fourierInv_toLp`, `Lp.maximalMultiplication`, `Lp.isSelfAdjoint_maximalMultiplication` and `Lp.re_inner_maximalMultiplication_self`.

### 10.3 Wavelet localization and the two traces

For `g ∈ dom C` and any unit `v ∈ H₊` prove

    (v ⊗ g) U_(x,a) f = W_g f(−x/a,1/a) v,
    ⟪f,β_(x,a)(g ⊗ g) f⟫ = |W_g f(−x/a,1/a)|².

For a finite sum `S = Σ_j t_j g_j ⊗ g_j` with `t_j ≥ 0` and `g_j ∈ dom C`
identify the quadratic form of the right average of `S` over `Ω` with
the sum of the weighted scalogram integrals over `Ω⁻¹` against `μₗ`.
For measurable `Ω` of finite left and right measure prove that the ordinary
trace is `μᵣ(Ω) Σ_j t_j ‖g_j‖²` and the weighted trace is
`μₗ(Ω) Σ_j t_j ‖C g_j‖²`. Compare [H], Propositions 3.5 and 4.10,
pp. 10 and 18, and Definition 5.23, p. 31.

*Needs:* §§7.1–7.2, 8.2, 8.4, 9.1, 9.3, 10.2.

### 10.4 A mixed seed and a one-sided integrability example

Take orthonormal `u = 𝟙_[1,2]`, `v = 𝟙_[2,4]/√2`. Compute
`‖Cu‖² = log 2` and `‖Cv‖² = (log 2)/2`. Thus
`S = (u ⊗ u + 2 v ⊗ v)/(2 log 2)` has weighted trace one.
For `Ω = [0,1] × [1,2]` prove that the localization has trace `3/2`
and weighted trace `1/2`.

For the mask `m(x,a) = a 𝟙_[0,1](x) 𝟙_(0,1](a)` prove the right average
of this same seed is positive trace class and fails admissibility.
Truncate to `a ≥ 1/n`. The right masses increase to one and the left
masses grow as `log n`. The right averages increase in operator order.
For any unit signal, the right integrals of their positive overlaps are
equal to `log n` by §8.1. Apply the criterion of §7.3.

*Needs:* §§1.3, 7.3, 8.1–8.2, 10.3. Mathlib integration of real powers and the logarithm.

Checks. The unit window `𝟙_(0,1]` has infinite admissibility integral.
Its rank-one projection has ordinary trace one.

## Worked examples

For the position vector `u=𝟙_{0}` on the two-element group of §1.6 with
counting measure, the four translates of `T=u ⊗ u` consist of two copies
of each coordinate projector. The sum with weights `1/2` is the identity.
`W(T)(x,γ)` equals one at `x=0` and zero at the other position. The
observable sees the diagonal. The unit vectors `(1,1)/√2` and `(1,−1)/√2`
give the same probabilities.

The multiplier matters even in this example. At `ξ=(1,γ)` with
`γ(1)=−1`, put `A=Uξ`. Then `A²=−I`, `W(A)(ξ)=2` and
`(A ⋆ A)(x)=−2 χ(x,ξ)`. Hence `F(A ⋆ A)(ξ)=−4`, testing the factor
`d(ξ)=−1` in §3.1.

For the unit Gaussian in the centered real model the transform of its
projector is `exp(−π|z|²/2)`. Thus its translates span densely in trace
norm, its quantization distinguishes bounded masks, and the Berezin
transform detects compactness on the norm-continuous orbit subspace.

## Scope and ownership

This roadmap owns operator averages, correlations, their phase-space
convolution algebra, Fourier–Wigner analysis, mixed-state quantization
and Wiener approximation for this calculus. The scalar approximation
theorem is the ideal criterion needed for transfer in Layer 5.
The second-countability assumption applies also to §5.1. More general
LCA groups in the references lie outside this specification.

[TimeFrequencyAnalysis](../TimeFrequencyAnalysis/README.md) owns classical
Euclidean coefficients, Weyl symbols and single-pair localization.
[OperatorAlgebraDynamics](../OperatorAlgebraDynamics/README.md) owns
crossed products and classification of Weyl pairs.
[HeisenbergImprimitivity](../HilbertModules/HeisenbergImprimitivity/README.md)
owns the LCA Schrödinger family in lattice and imprimitivity theory together
with OperatorAlgebraDynamics. The action comparison in §1.6 fixes the sign.

[DufloMoore](../RepresentationTheory/DufloMoore/README.md) owns admissible
windows for genuine representations, the unbounded operator, its domain
and modular covariance. Its §2.3 identifies the scalar window operator
with `d_U⁻¹ᐟ² I` in the unimodular case. Here §1.4 transports the scalar
relation to projective lifts using only the ordinary admissibility criterion
and scalar Schur theory. Layer 6 transports the ordinary unbounded
theorem to the lift. Layers 7–9 use the supplied data even when the
construction in §6.3 is unavailable. The affine model uses
[SpecialFunctionsGroupModels](../SpecialFunctionsGroupModels/README.md)
for the representation and its irreducibility.

General Schatten theory, Pontryagin duality, measure–operator convolution,
lattice multipliers and spectral asymptotics are outside this specification.
The action in §§1.1–1.3 applies to non-unimodular groups. The phase-space
estimates use the Moyal hypothesis of §1.1, as do the arguments in §1.5.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use Mathlib `MeasureTheory.Lp`, `PontryaginDual`, `InnerProductSpace.rankOne`,
the continuous linear adjoint and Bochner integration. Use
`TauCeti.StrongUnitary` with `linearIsometryEquiv` and `toCLM`, and
`TauCeti.IsProjectiveRep` for the underlying factor set and lift.
Use `ContRepresentation.IsUnitary` together with continuity of each
vector orbit when passing from honest representations.

Use the carrier of `(traceClass ℂ).operatorGauge H H`, its inclusion
`toContinuousLinearMap` and `TauCeti.traceClassTraceCLM`. Identify it
isometrically at exponent one with `TauCeti.SchattenClass`. Use
`ContinuousLinearMap.trace_comp_comm` with the trace-class hypothesis
and `ContinuousLinearMap.trace_rankOne` in the displayed inner-product
order. For the maps of §§4.1–4.2 use the L∞ algebra of
`TauCeti.MeasureTheory.Function.Lp.Linfty.Algebra` and the commutative-domain
and commutative-codomain results in
`TauCeti.Analysis.CStarAlgebra.CompletelyPositiveMap.Commutative`.
Related Mathlib designs include [Schatten norms](https://github.com/leanprover-community/mathlib4/pull/44525)
and [trace on Hilbert spaces](https://github.com/leanprover-community/mathlib4/pull/44994).

### From circle extensions and unitary representations

OperatorAlgebraDynamics D1.BorelPrefix supplies the circle extension with
product Borel structure and normalized central Haar factor. Use its topology
uniqueness for the continuous cocycle. DufloMoore Layer 1 supplies the
one-coefficient criterion for a fixed window. Use
`ContRepresentation.IsTopologicallyIrreducible.mem_squareIntegrableVectors_of_memLp`
for this step. The scalar results in `Continuous.Unitary.SquareIntegrable`
and `Continuous.Unitary.Schur.Orthogonality` apply on the extension.
In `HasFormalDegree.integral_conj_inner_mul_inner` take the window pair
`(b,v)` and the signal pair `(a,u)` and commute the scalar factors.

### From group and Fourier analysis

[BanachAlgebras](../BanachAlgebras/README.md) §§1.1, 3.1, 7.2–7.3 and 7.5
supply unitization, characters, L¹ convolution, approximate units, integrated actions,
the positive-character transform and its uniqueness.
[VonNeumannAlgebras](../VonNeumannAlgebras/README.md) §§11.11–11.12 supply
inversion, Plancherel and Pontryagin duality.
[LocallyCompactAbelianGroups](../LocallyCompactAbelianGroups/README.md)
§§1.7–1.8 and 4.2 give dual products, countability and dual measure.
Use `χ(·,ξ)` itself as the positive character at `ξ`.
OperatorAlgebraDynamics D1.CentralTwists gives the projective multiplication
and integrated law. HeisenbergImprimitivity §1.1 uses `t+x` before the
position reflection in §1.6.

### From operator ideals and duality

[SchattenClassesAndSchurMultipliers](../SchattenClassesAndSchurMultipliers/README.md)
§§1.1–1.2 supply the Schatten scale, finite-rank approximation and norming.
[NoncommutativeIntegration](../NoncommutativeIntegration/README.md)
§§1.4–1.5 and 2.1 give the Schatten specialization of Hölder and reflexive
duality. VonNeumannAlgebras V4.Core identifies `B(H)` with the dual of
trace class. [BanachSpaceTheory](../BanachSpaceTheory/README.md) §5.6 gives
L¹ duality for the σ-finite Haar spaces here. Use these preduals at infinity.

### From Euclidean time-frequency analysis

TimeFrequencyAnalysis §§1.1–1.3 and 2.1 fix the two lifts and coefficient
conventions. Use §§2.3 and 3.2–3.3 for the unitary symbol correspondence,
§§4.1 and 4.3–4.4 for the bounded and integrable mask comparisons, and
§5.1 for the normalized Gaussian and its coefficient.

### From unbounded operators, modular integration and wavelets

For §6.2 reverse the graph using `LinearPMap.inverse_graph` and apply
the adjoint test on the dense range. Use the multiplier spectral theorem
of VonNeumannAlgebras V10.ClosedOperators for positive square roots.
To recover a positive
self-adjoint operator from the form on its domain, identify its adjoint
product by the adjoint domain test and use uniqueness of the positive
square root. For §6.3 apply RepresentationTheory/DufloMoore
§§2.1–2.2 on the extension from D1.BorelPrefix. No unbounded operator
construction is needed for the degree theorem of §1.4.
Use `TauCeti.MeasureTheory.Group.ModularCharacter` for the density of
`μₗ.inv` and the right Haar left-translation factor. For §7.1 use the
adjoint of a densely defined `LinearPMap` to pass between forms and graphs.

For §10.1 use the measure identities in `TauCeti.MeasureTheory.Group.AxB`
and the half-line model of SpecialFunctionsGroupModels §2.4.
For §10.2 use `Lp.maximalMultiplication` from
`TauCeti.MeasureTheory.Function.Lp.MaximalMultiplication.Basic`
with the real positive multiplier `ξ ↦ 1/√ξ` on the positive half-line.

## References

- [A] P. Aniello, [*Square integrable projective representations and square integrable representations modulo a relatively central subgroup (I): basic results*](https://arxiv.org/pdf/quant-ph/0302200v3), §3 of the preprint. Int. J. Geom. Methods Mod. Phys. 3 (2006), 233–267.
- [RV] J. L. Romero and J. T. van Velthoven, [*The density theorem for discrete series representations restricted to lattices*](https://doi.org/10.1016/j.exmath.2021.10.001), Expositiones Mathematicae 40 (2022), 265–301.
- [W] R. F. Werner, [*Quantum harmonic analysis on phase space*](https://doi.org/10.1063/1.526310), J. Math. Phys. 25 (1984), 1404–1411.
- [LS] F. Luef and E. Skrettingland, [*Convolutions for localization operators*](https://arxiv.org/pdf/1705.03253v2), §§3–7.
- [FG] R. Fulsche and N. Galke, [*Quantum harmonic analysis on locally compact abelian groups*](https://arxiv.org/pdf/2308.02078v3), §§2, 4–6.
- [H] S. Halvdansson, [*Quantum harmonic analysis on locally compact groups*](https://arxiv.org/pdf/2210.08314v2), §§3–5.
- [FHL] H. G. Feichtinger, S. Halvdansson and F. Luef, [*Measure-operator convolutions and applications to mixed-state Gabor multipliers*](https://arxiv.org/pdf/2308.04985v2), §2.
- [KLSW] J. Kiukas, P. Lahti, J. Schultz and R. F. Werner, [*Characterization of informational completeness for covariant phase space observables*](https://arxiv.org/pdf/1204.3188v1), §§3–4.
- [WT] F. Luef and E. Skrettingland, [*A Wiener Tauberian theorem for operators and functions*](https://arxiv.org/pdf/2005.04160v2), §§4–5.
- [K] J. Kiukas, [*Covariant observables on a nonunimodular group*](https://arxiv.org/pdf/math-ph/0601003v1), Theorems 1–2 and the concluding remark, pp. 7–12.
