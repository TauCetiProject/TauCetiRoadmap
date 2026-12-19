# Harmonic-bundle operators and the DD′ proof contract

This is a construction specification for the local-system foundation,
not a completed proof or an independently completed reading of Simpson
1992. Godfard 2507.06318v2 §3.1, `ddp` and `zigzag`, was read in its
original TeX. The calculation below spells out the operator identities
that the foundation must prove rather than importing scalar formality.

## Actual operators and conventions

Let (E,D) be a semisimple flat complex bundle on a compact Kähler
manifold without boundary. A harmonic metric H splits D=∇_H+ψ_H
into a metric connection and a self-adjoint End(E)-valued one-form.
Use its complex type decomposition to define

D′=∂_H+ψ_H^(0,1),  D″=∂̄_H+ψ_H^(1,0).

The off-diagonal terms here are wedge multiplication, not derivatives.
In harmonic-bundle notation θ=ψ_H^(1,0) and θ†=ψ_H^(0,1), so
D′=∂_H+θ† and D″=∂̄_H+θ. Their symbols on scalar functions
are ∂ and ∂̄ respectively. D′ is generally not an operator of
pure type (1,0); θ† is of type (0,1). For a unitary flat connection
ψ_H=0, the usual pure-type components are recovered.

Prove the compact-Kähler harmonic-bundle/Bochner step giving
D′²=D″²=0 and D′D″+D″D′=0, starting from D²=0 and the
harmonic metric equation. It is not a formal consequence of those
two equations on an arbitrary Riemannian base. Establish metric
independence and naturality before calling these canonical operators.

Put L=ω∧− and Λ=L*, with ω the positive Kähler form and * the
Hermitian L² formal adjoint. For degree-one operators define their
Laplacians by Δ_A=AA*+A*A. Λ has even degree −2, so its
commutators are ordinary commutators. Prove the local-system identities

[Λ,D′]=i(D″)*,  [Λ,D″]=−i(D′)*,
Δ_D=2Δ_(D′)=2Δ_(D″).

Fix scalar conventions by checking the unitary trivial line, where
these reduce to the ordinary Kähler identities. Prove the wedge/
contraction identities for θ and θ† and the integration-by-parts
identities for ∂_H and ∂̄_H separately. Multiplication and derivative
terms have different adjoint calculations; a sign must not be inferred
by simply replacing ∂ with θ.

Use native bundle-valued forms, metrics, covariant derivatives,
type projections, wedge/contraction and formal-adjoint carriers.
ComplexKahlerGeometry §§5.7,5.10,6.1 supplies the elliptic and scalar
models; these coefficient identities and the harmonic-bundle Bochner
step are new targets of the foundation.

## Green operator and explicit DD′ representative

On each form degree use the nonnegative self-adjoint Laplace-type
realization of Δ_D. Prove its principal symbol, finite-dimensional
smooth kernel, orthogonal harmonic projection P and Green operator G:

Δ_D G=G Δ_D=1−P.

Own the domain and degree comparisons and show that D and D′ commute
with the degreewise Green operators on smooth forms. The identity
Δ_D=2Δ_(D′) identifies the two harmonic kernels. Therefore a form
exact for D or D′ is orthogonal to the common kernel. This is the
necessary justification for Pα=0 in both cases.

If Dα=D′α=0 and α is exact for either differential, then
D Gα=D′ Gα=0 and

α=D D*Gα.

The Kähler identities give D*=i[Λ,D″−D′]=i[Λ,D−2D′].
Thus, using D²=0 and D Gα=D′ Gα=0,

α=2i D D′ Λ Gα.

The requested representative is β=2i Λ Gα, of degree two below α.
All signs and the factor 2 are tied to the displayed conventions;
prove this algebraic calculation after proving the geometric identities.
For degrees 0 and 1, ΛGα is zero, so the same calculation shows α=0.
Do not create negative-degree bundles to hide that case.

## Zigzag signs

The identity D D′=−D′ D implies D preserves ker D′ and induces a
differential on D′ cohomology. The DD′ lemma proves that differential
is zero and that both maps

(Ω•(E),D) ← (ker D′,D) → (H•_(D′)(E),0)

are quasi-isomorphisms. Use graded anticommutation throughout: the
source's prose “commute” is graded commutation, not D D′=D′ D.
Each correction of a representative must explicitly choose its sign
according to the order D D′ or D′ D. Hom-valued wedge composition,
tensor products, duals and holomorphic pullback must preserve these maps.

The foundation builds the differential-graded category and its finite
extension completion after this coefficient-wise result. The trivial
line is a check, not a replacement for Hom(E,F) with nonunitary
semisimple monodromy.

Prepared aided by Muse Spark and Codex. No Lean execution or proof claim.
