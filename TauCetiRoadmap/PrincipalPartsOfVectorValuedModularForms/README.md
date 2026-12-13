# Roadmap: principal parts of vector-valued modular forms

**Summary.** For an integral weight k, a positive-dimensional full-group
representation ρ with `ρ(-I)=(-1)^k I` and diagonal translation matrix,
construct the degree-zero-inclusive principal-part map P_λ. Prove finite
kernel and cokernel with index `−Trλ+c(ρ,k)`, existence of a chosen bijective
exponent, and the resulting free rank-d `ℂ[J]` basis and actual-column
reconstruction. Identify the cokernel with the algebraic dual of
`M^(-λ)_(2−k)(ρ*)`: realizability is exactly vanishing of its finite bilinear
constant-term pairings, and all realizations differ by `M^(λ+I)_k(ρ)`.
Layer 4 gives auxiliary bounded-space parameterization and finite equality,
including independent congruence or normal finite-index kernel specializations
with native Sturm keys; it does not assume the general index formula.

## Conventions

Let `d > 0`, `V = Fin d → ℂ`, `k : ℤ`, and let
`ρ : SL₂(ℤ) → GL(V)` be a representation with `ρ(-I)=(-1)^k I`.
Consume VectorValuedModularFunctions §§1.1–1.2's integral specialization
and central compatibility on the actual-value span. For an ambient
representation with mixed central signs, restrict to
the fixed stable subspace `U_k=ker(ρ(-I)-(-1)^k I)` containing every weight-k
value. Supply its exact inclusion, representation and translation coordinates;
no component independence is required. If U_k=0, use the zero-function/empty-key
case rather than the positive-dimensional existence theorem below. A Hermitian
form used by a unitary specialization need only be supplied on U_k.

Assume `T=ρ([[1,1],[0,1]])` is diagonal in a specified basis. Equivalent
semisimple T data are transported by an explicit change of basis. No unitarity,
finite image, congruence kernel, or irreducibility assumption is made.

Use QSeriesPartitionsAndMockModularForms §§8.1, 8.4a's holomorphic,
exponential-cusp-growth carrier specialized to the full group and integral
weight; write it `M!_k(ρ)`. Thus F is holomorphic on the upper half-plane,
`F(γτ)=(cτ+d)^k ρ(γ)F(τ)`, and has a finite Laurent principal part in its
specified exponential gauge at infinity. There is one full-group cusp class.
Do not introduce a second automorphic carrier. Integral weight avoids a second
multiplier or metaplectic convention; complex-weight extensions are outside
this roadmap's implementation scope.

An exponent λ is a diagonal complex matrix with `exp(2πi λ)=T`. It is a
**specified choice**, including integer shifts; its real parts need not lie in
`[0,1)`. Write

```
F(τ)=q^λ ∑_(n≥n₀) a_F(n) q^n,   q=exp(2πiτ),
q^λ=diag(exp(2πi λ_j τ)).
```

This is an exponential gauge on the upper half-plane, not a choice of a branch
of fractional powers on the punctured q-disc. Let
`PP = V[q⁻¹]` be vectors of polynomials in `q⁻¹`, **including degree zero**.
Set `P_λ F = ∑_(n≤0) a_F(n)q^n`. Define
`M^η_k(ρ)` by coefficients in the η-gauge vanishing for all n<0, so
`M^η_k(ρ)=ker P_(η-I)` and `ker P_λ=M^(λ+I)_k(ρ)`.

In the unitary weight-zero specialization, VectorValuedModularFunctions
§2.2's finite actual-nonpositive key agrees with P_λ after the explicit choices
λ_i=r_i for r_i=0 and λ_i=r_i-1 otherwise, with `b_i(m)=a_i(m+λ_i-r_i)`.
Its injectivity comes from the augmented uniqueness theorem. This identification
does not assert chosen-exponent bijectivity, surjectivity, a dimension equality
or realization of all keys. The general image/obstruction and reconstruction
branches below retain their independent hypotheses. A finite candidate superset
can use forward key inclusion before any survivor-existence theorem is proved.

Let `S=ρ([[0,-1],[1,0]])` and `U=S T⁻¹`.
Let α_i be the multiplicity of `(-1)^i` in `exp(πi k/2)S`, and β_j the
multiplicity of `exp(2πi j/3)` in `exp(2πi k/3)U`. These operators have orders
2 and 3 by central compatibility. Define

```
c(ρ,k)=k*d/12 - α₁/2 - (β₁+2β₂)/3.
```

Trace/index identities below are read in ℂ via the usual embeddings; they
include a proof that the displayed index is an integer. A generic exponent
may have complex entries, even though the trace constraint forces cancellation
of their imaginary parts. Do not infer real individual shifts from that fact.

## Layer 1: finite principal parts and analytic existence

### 1.1 Principal-part linear map and finite cutoffs

Implement `P_λ` as a complex-linear map on the imported actual-function space.
Prove compatibility with sums, scalar multiplication and explicit diagonal
integer gauge shifts. Its kernel is exactly `M^(λ+I)_k(ρ)`.
For any finite lower cutoff `-N`, identify principal parts supported in
`[-N,0]` with a finite complex coordinate space. A truncation supplied by a
caller must include its cutoff and all coordinate coefficients; it does not
assert that the principal part is realizable. Equality of the infinite-space
maps is equality on actual functions, not equality of finite logs.

*Route:* imported locally convergent Laurent coordinates and finite negative
support; reindex gauge coefficients. The cutoff space is finite dimensional,
while PP itself is not.

*Needs:* QSeries §§8.1, 8.4a, holomorphic specialization; finite linear maps,
Laurent coefficients and finite-dimensional coordinate spaces.

**Checks.** The constant scalar form 1 has `P_0(1)=1`; at λ=-1 its principal
part is zero. `P_λ(0)=0`. A zero coefficient at n=0 must not be dropped from the
map's convention. Explicit gauge shifts must preserve the actual function.


**Existing analytic providers and actual coefficient comparison.**
`TauCeti/NumberTheory/ModularForms/QExpansion/Growth.lean` provides
`TauCeti.UpperHalfPlane.meromorphicAt_cuspFunction_of_isBigO_exp`.
Its inputs are a positive period h, h-periodicity of `f ∘ ofComplex`,
eventual holomorphy at `atImInfty` and a global exponential Big-O in
that same filter. For the actual gauged component, use periodicity to
move points to a fundamental horizontal strip and prove the required
global bound. A strip bound alone is not this theorem's input.

`Laurent.lean` provides `hasSum_laurentQExpansion`: with the same
positive period, periodicity and cusp meromorphy, the complete signed-
integer Laurent series converges to the same actual function sufficiently
high in the upper half-plane. Its
`laurentQExpansion_eq_laurentQExpansion_iff` identifies equality of the
complete Laurent expansions with eventual equality at `atImInfty`.
Extension to all of ℍ requires the holomorphic identity-theorem adapter.
Neither assertion is finite-prefix determination or replaces the later
index, finite-dimensionality or reconstruction targets.

This section owns the actual weak-carrier gauge holomorphy and periodicity,
strip-to-global bound, coefficient linearity and integer-shift laws, and
transport of the actual function. Consume the named public declarations
with their hypotheses; the generic growth-to-meromorphy and complete
Laurent convergence providers do not themselves prove these adapters.

### 1.2 Actual full-rank columns: four explicit existence targets

Prove existence of η and actual weakly holomorphic columns Φ with
`Φ=q^η A(q)`, A holomorphic and invertible at zero. The conclusion is about
actual functions, and is established by the following targets, independently
of the index formula, chosen bijectivity, or a free-module basis.

### 1.2a Three-puncture special realization with no apparent pole

Let X=P¹(ℂ)\{0,1,∞}, choose a basepoint, universal cover, oriented based
local loops, and an identification of the fibre with ℂ^d, d>0. Let
`m : π₁(X) → GL_d(ℂ)` be a specified representation. In the intended normalized
modular-coordinate specialization require `M₀³=I` and `M₁²=I`, where
`M_c=m(loop_c)`. This is a conservative special finite-order case, not an
arbitrary-monodromy strong Riemann–Hilbert assertion. The two finite-order hypotheses
imply semisimplicity at 0 and 1 over ℂ. A later adapter may use merely finite
orders of both, but no arbitrary strong Riemann–Hilbert theorem is assumed.

Prove there exist constant A₀,A₁ and a holomorphic invertible fundamental
matrix Y on the universal cover of X such that, in the z coordinate,

`dY/dz = Y Ω(z)`,  `Ω(z)=A₀/z+A₁/(z−1)`,

with no pole outside {0,1,∞}, and exact prescribed monodromy in the retained
fibre/frame identification. This right-matrix differential equation has left
constant monodromy: continuation gives `Y^loop=M_loop Y`. Right multiplication
by an arbitrary M does not preserve this same Ω unless it commutes with Ω.
If a native convention uses a transpose or inverse representation, its adapter
must be stated and proved, not silently absorbed into the phrase monodromy.

For the explicit inverse-frame convention, start with a holomorphic invertible
source matrix U satisfying `dU/dz=B(z)U` and continuation
`U^loop=U M_loop⁻¹`, with the same chosen based loops. Set `Y=U⁻¹`.
Differentiate `UU⁻¹=I` to obtain `dY/dz=−Y B(z)`; continuation gives
`Y^loop=M_loop Y`. Thus residues change sign, while rank, invertibility and
the pole set are preserved. A specified constant left change of Y transports
the source monodromy conjugacy into the retained fibre identification without
changing this right-system matrix. This algebraic adapter still requires the
source's based-loop and chart conventions to be identified; it does not by
itself supply the special global realization.

At infinity use `u∞=1/z`. The residue of Ω(z)dz there is
`A∞=−A₀−A₁`; changing to u gives the corresponding right system. The based
loop relation and fibre conjugations must be specified. Values at infinity
are determined by those choices; do not insert T or T⁻¹ without the lift
computation. No particular eigenvalue representatives of A_c are prescribed
in this existence target: integer shifts are part of the allowed lattice
modification. Arbitrarily prescribing canonical-strip residues in a trivial
bundle would strengthen the target without justification.

*Source:* Gannon Theorem 3.1 proof, p. 9, equation (21) and apparent-pole paragraph, p. 10
modular specialization; Bolibrukh 1990, §1.1, printed pp. 4–6, in the official
English translation linked by MathNet rm4714. Its precise sufficient condition
is that at least one small-loop monodromy matrix is diagonalizable, in arbitrary
rank. Over ℂ the finite orders at 0 and 1 imply this condition, because the
minimal polynomial divides a square-free polynomial `X^m−1`. The article
first constructs a regular-singular system with the same monodromy and singular
points, and then states the diagonalizable case for the final Fuchsian reduction.
The last Fuchsian reduction invokes its [9], Arnol’d–Il’yashenko 1985;
that reduction is an explicit analytic proof dependency. Regular singularity alone does not supply
the simple-pole conclusion; the special realization remains a proof target. *Needs:* exact three-puncture chart/cover and monodromy
carriers; the specialized realization target itself, or the supplier/remaining
trivialization route below. This layer owns the specialized global-trivialization target.

### 1.2b Semisimple local Levelt frames and branches

For each c=0,1,∞ assume the realized local monodromy M_c is semisimple.
At 0 and 1 this follows from §1.2a's finite orders. At infinity it is the
independent semisimple-T assumption: no finite order, unit-modulus spectrum,
unitarity, finite image or irreducibility is required there.

Choose `u₀=z`, `u₁=z−1`, `u∞=1/z`, a punctured disk, its universal cover,
and a holomorphic logarithm Log u on that cover. Prove there are constant
P_c invertible, a diagonal complex L_c, and H_c holomorphic and holomorphically
invertible on the whole local disk, including c, such that in the continued
frame

`Y=P_c⁻¹ exp(L_c Log u_c) H_c(u_c)`,
`M_c=P_c⁻¹ exp(2πi L_c) P_c`.

The exponential is matrix-diagonal; there is no branch chosen on the entire
punctured disk. A positive local loop increments Log u by 2πi. The exponent
entries are chosen logarithms, including integer shifts; neither a fixed strip
nor arbitrary specified shifts are promised. At finite elliptic points the
entries can be chosen in (1/3)ℤ and (1/2)ℤ respectively. Resonant differences
are not excluded: the actual semisimple-monodromy Levelt frame and allowed
integer changes must justify the log-free form. A generic regular-singular
system's existence alone does not establish that form.

If infinity is not semisimple, the nilpotent/logarithmic Levelt factors and
QSeries logarithmic carrier are separate targets. They are not part of the
present diagonal-T theorem. The source's claim about choosing N_c+λ_c conjugate
to a residue is not needed by this target and is not independently asserted.

*Source:* Gannon p. 10, equation (22) and its N∞=0/T-diagonal specialization. *Needs:*
1.2a, local regular-singular solution frames, matrix logarithms/eigenspaces,
and this semisimple Levelt target. Do not cite ordinary ODE local existence as
already proving Levelt factorization or prescribed monodromy.


**Local proof source and remaining adapters.** Bolibrukh, *The Riemann–Hilbert
problem* (1990), §§2.1–2.2, printed pp. 8–13, constructs the
monodromy-stable valuation filtration and associated basis. Proposition 2.2
proves `T_i=U_i u_i^A_i u_i^E_i`, with U_i single-valued and holomorphic;
Proposition 2.3 proves that the regular-singular system is Fuchsian at the
point exactly when `det U_i(a_i)≠0`. Both local proofs are present in that
paper. The finite logarithmic-sum expansion (2.6) is an imported input from
its [1], Coddington–Levinson. The imported logarithmic-sum theorem and
the local Levelt theorem are explicit analytic proof inputs; the displayed
valuation and Fuchsian criteria do not replace them.

For semisimple local monodromy, supply the adapted-eigenbasis lemma for its
stable valuation flag, including repeated eigenvalues and resonant differences.
In this chosen basis A_i and E_i are diagonal and commute; no such commutation
is asserted for a general associated basis. The integer entries of A_i are
actual valuation shifts, not arbitrary prescribed representatives. The
Fuchsian realization of §1.2a and Proposition 2.3 make U_i and its inverse
holomorphic on a smaller whole disk. If `T_i=T C_i` is the constant basis
change from the retained column frame, inversion gives
`Y=T⁻¹=C_i u_i^(−A_i−E_i) U_i⁻¹`. Under the same source continuation the
left monodromy is the inverse of the global column monodromy. Match the
source inverse-deck/log-positive convention to the selected based loops
before identifying P_c, L_c and M_c. These linear-algebra, logarithmic-sum,
local analytic and loop adapters, together with §1.2d's retained diagonal-T
normalization, remain proof obligations. This route imposes no unit-circle,
finite-image, irreducibility, rank-three or nonresonance restriction.


**Direct log-free argument for the semisimple branch.** The generic
logarithmic-sum theorem used in (2.6) remains a separate proof input.
For the semisimple target, an alternative starts with the actual Fuchsian
system of §1.2a. On every fixed lift and bounded closed angle interval,
prove uniform moderate growth. If B(u)=R/u+B₀(u), shrink the disk so
that ‖uB(u)‖≤M. A compact arc at a fixed radius supplies a uniform
initial bound; the reversed radial ODE and Gronwall give
‖f(r,θ)‖≤C(r₀/r)^M. The ODE, arc compactness and uniform-bound
adapters are targets. Individual-ray estimates do not suffice for a
uniform sector estimate. Bolibrukh's introduction, printed p. 2, states
Fuchsian implies regular singularity; this route proves the required
uniform estimate with the displayed inputs.

For an eigenfunction δ*f=ξf of the Log-positive deck operation, choose
exp(2πiλ)=ξ with 0≤Re λ<1. Then g=exp(−λ Log u)f descends to
a single-valued holomorphic function. λ may be complex; do not assume
|ξ|=1. A finite sector cover of a closed angle interval of length 2π,
the identity |exp(−λ Log u)|=r^(−Re λ)exp(Im λ·θ), and the uniform
power bound give ‖u^K g‖≤C on a full punctured disk for some integer K.
Removability and Taylor expansion give a convergent Laurent expansion
of g with finite negative support, hence no logarithmic terms. K comes
from actual growth and is not an arbitrarily prescribed residue lift.

Use the same λ for a fixed ξ. Filter its finite-dimensional eigenspace
by ord₀(g). A finite basis bounds the filtration below and analytic
uniqueness makes its intersection zero, so there are finitely many jumps.
Lift bases of the successive quotients to an adapted eigenbasis, allowing
repeated eigenvalues and resonance. With column orders n_j, obtain
T_i=U(u)u^L, L=diag(n_j+λ_j), and U holomorphic at the centre.
Nonzero leading vectors of individual columns do not prove U(0)
invertible. The Fuchsian equation gives R U(0)=U(0)L. If its kernel
were nonzero, it would contain an L-eigenvector. The half-open real-part
strip implies equal n_j+λ_j come from the same ξ, λ and n. Leading-
coefficient injectivity of the adapted quotient contradicts such a kernel.
Thus U(0) is invertible and U⁻¹ is holomorphic on a smaller disk.
A general regular-singular system cannot skip this Fuchsian step.

The local analytic comparison can consume §1.1's public providers. Choose
Y>0 with s=exp(−2πY)<ε and use Log u=2πi(τ+iY) to map ℍ to the
local cover. The gauged eigenfunction becomes holomorphic and period one,
with u=s*q. Prove the cover/deck law, periodicity, uniform-growth to
`atImInfty` Big-O, and identification of `cuspFunction` with the same
descended g(s*q). Nonzero coordinate scaling transports cusp meromorphy
and the complete Laurent expansion from q=0 to u=0. This generic local
solution need not have full modular covariance, and a formal series is
not a substitute for the actual function.

Finally T_i=T C_i recovers the retained inverse frame. Based loops,
inverse-deck direction and §1.2d's fixed-T-basis normalization remain
separate adapters. Arbitrary rank and general complex diagonal T are
retained. The nonsemisimple/log branch remains a separate target. This
argument does not supply global RH, index, duality or classification.

### 1.2c Modular pullback, exact pole clearing, cusp factorization

Specialize to the full-group integral-weight compatible representation ρ.
Twist by the exact scalar weight-k multiplier of `Δ^(k/12)` to obtain the
weight-zero representation ρ'. Its central action is trivial. Consume the
exact scalar nonvanishing/branch and multiplier statement (Gannon Lemma 3.1,
pp. 8–9) or state that integral specialization as a local required adapter;
nonintegral powers must not be assumed native from the native Δ alone.

Use the normalized coordinate `z=J/1728`, where J is the native invariant
with expansion q⁻¹+744+…. Then z=0 is the order 3 elliptic point ξ₆ and z=1
is the order 2 elliptic point i. Local coordinates lift as
`z ~ const*(τ−ξ₆)^3` and `z−1 ~ const*(τ−i)^2`, with nonzero constants.
Choose the loop lifts consistently with ρ' (elliptic generator/inverse and
cusp T/inverse decided by the actual convention). Pull back Y by z, not by
the unnormalized J. Finite fractional exponents pull back to integral orders,
so §1.2b gives only meromorphic elliptic germs at first.

Choose m,n≥0 large enough to clear the finite orders of all matrix entries
at the two elliptic classes. Define

`Φ(τ)=Y(J(τ)/1728) Δ(τ)^(k/12) z(τ)^m (z(τ)−1)^n`.

Prove its exact weight-k/ρ transformation law, holomorphy on all ℍ including
elliptic points, and the required finite exponential cusp growth. At infinity
`u∞=1/z=1728q(1+O(q))`; factor the analytic unit using a chosen local logarithm.
The scalar factors supply their explicit cusp powers: k/12 and −m−n,
respectively, plus holomorphic units. This yields an actual weak meromorphic cusp frame Θ, with determinant
nonzero on a sufficiently small punctured cusp disk. The Levelt constant
frame P∞ can mix repeated T eigenspaces. It does not by itself yield
`q^η A(q)` with A(0) invertible in the already specified representation basis.
Section 1.2d supplies that separate normalization.

**Source corrections, not new mathematical claims:** Gannon p. 10's assignment
of orders 2/3 to z=0/1 is reversed relative to its own J/1728 normalization.
Its final displayed Φ uses Ψ(J) and J−1 although it previously uses Ψ(J/1728).
Do not reproduce that inconsistent coordinate. Equivalently use unnormalized
J and factors J^m(J−1728)^n, with the correspondingly rescaled Y equation.
The normalized version above keeps the punctures and residues at 0,1.

*Needs:* §§1.2a–1.2b; FuchsianOrbifolds §§6.2–6.4 and the native
coarse J-coordinate theorems listed in §1.2d; the upstairs elliptic-chart
adapter using FuchsianOrbifolds §§1.2, 6.1; exact Δ power/multiplier adapter;
QSeries §§8.1, 8.4a actual cusp expansion
transport. *Checks:* trivial ρ, k=0 gives Φ=I, η=0; swapping punctures' orders or
using J−1 leaves the i-pole uncleared; finite formal A(0) does not imply any
of these actual analytic properties.

### 1.2d Normalization in the retained diagonal translation basis

Starting with the actual frame Θ of §1.2c, choose a diagonal exponent r
for the specified T, and establish that `B=q^(-r)Θ` is a single-valued
meromorphic matrix at q=0, with meromorphic inverse. This uses the actual
translation law and Laurent identification, not a formal determinant test.
For each row j choose an integer m_j no greater than every Laurent valuation
in that row. Then `q^(-m)B` is holomorphic, and η=r+m is a compatible exponent.

For arbitrary finite `p∈PP`, set `h=B⁻¹ diag(q^m)p`. Each component of h has
a finite nonpositive Laurent part. The native `J=q⁻¹+744+…` has leading
coefficient one, so triangular induction on pole degree produces polynomials
a_j(J) matching every nonpositive coefficient of h_j, including its constant.
Thus `h−a(J)=O(q)`. The actual form `F=Θ a(J)` belongs to the imported weak
space: J has no poles on H, and multiplication preserves covariance and
finite cusp poles. Moreover
`q^(-η)F=p−q^(-m)B(h−a(J))`, so `P_ηF=p`.
Taking p to be the constant coordinate basis gives actual Φ with
`q^(-η)Φ=I+O(q)`, hence invertible holomorphic leading matrix.

This initial surjectivity construction consumes scalar J and actual Θ only.
It neither assumes vector `ℂ[J]` freeness nor changes the fixed ρ basis.
The coarse quotient coordinate and its simple width-one cusp pole are
already supplied by FuchsianOrbifolds §§6.2–6.4 and Tau Ceti.
In `TauCeti.ModularGroup`,
`jBiholomorph`, `jBiholomorph_ρ`, `jBiholomorph_I` and
`localMultiplicity_jSphere_ofCusp` in
`TauCeti/Analysis/Complex/Fuchsian/LevelOne/Sphere.lean` give the
biholomorphic J-coordinate, elliptic values 0 and 1728, and cusp multiplicity
one. The declarations `localMultiplicity_jQuotient_ρ` and
`localMultiplicity_jQuotient_I` in
`TauCeti/Analysis/Complex/Fuchsian/LevelOne/ModularInvariant.lean` give
multiplicity one at both elliptic orbits downstairs. Consume these results
and rescale J by 1728. Section 1.2c only needs the adapter through the
elliptic quotient charts: multiplicity one downstairs and stabilizer orders
3 and 2 (FuchsianOrbifolds §§1.2, 6.1) yield
`z ~ const*(τ−ξ₆)^3` and `z−1 ~ const*(τ−i)^2` upstairs, with nonzero
constants. The coarse-coordinate and cusp-pole theorems are not new targets
of this roadmap.

**Checks.** Trivial ρ,k=0 admits Φ=I,η=0. Repeated T eigenvalues must retain
their basis bookkeeping. Pole clearing is on all elliptic orbits before Θ
counts as a weak form. Normalized Φ need not have nonzero determinant at
every point of H. No prescribed exponent or prescribed residue lift is
promised by the initial existence theorem.

### 1.2e Unit-circle alternative for initial principal-part surjectivity

In the subcase where the diagonal T eigenvalues have absolute value one,
consume ModularCovariantDifferentialEquations §3.6's compatible-weight weak
frame G. Its columns are actual elements of M!_k(ρ) and det G is not
identically zero. Retain ρ(-I)=(-1)^k I and semisimple unit-circle T
for this compatible-weight frame. No irreducibility, finite image or
congruence kernel is required. Its high-weight existence
input is Knopp–Mason2009 Theorem 3.11; the free-module Theorem 3.13 is not used.

This weaker frame suffices for the initial surjectivity step of §1.2d.
Choose real diagonal r with exp(2πi r)=T in the retained translation basis.
The exact translation and finite-cusp Laurent laws give a single-valued
meromorphic matrix B=q^(-r)G near q=0. Its determinant is not identically
zero there, by analytic continuation from the actual upper-half-plane
frame. Therefore B⁻¹ is meromorphic near q=0; no holomorphic inverse at
every upper-half-plane point is required.

Choose integer m_j no greater than every Laurent valuation in row j of B,
ignoring identically zero entries. Each row has a nonzero entry because
det B is not identically zero. Then C=q^(-m)B is holomorphic at q=0 and
η=r+m is a compatible exponent. For any p∈PP, including degree zero, put
h=B⁻¹q^m p. Each component of h has a finite nonpositive Laurent part.
Using J=q⁻¹+744+… with leading coefficient one, triangular induction gives
polynomials a_j(J) with h−a(J)=O(q). The actual function F=G a(J) is
holomorphic on H and weakly holomorphic at the cusp, since G is and J has
no poles on H. It retains weight k and representation ρ. The identity

```
q^(-η)F = C a(J) = p − C(h−a(J)) = p+O(q)
```

proves P_ηF=p. Taking the constant coordinate vectors p=e_j yields actual
columns Φ with q^(-η)Φ=I+O(q). Prove these gauge, Laurent-inverse,
multiplication and scalar-polynomial matching identities on the actual carriers.

*Needs:* §§1.1,1.2d's scalar-J matching and actual gauge adapters;
ModularCovariantDifferentialEquations §3.6 (compatible-weight frame
supplier, consuming its derivative/Wronskian targets and the 2009
high-weight construction). The dependence on §1.2d is only its scalar
matching argument and gauge identities, not its RH-supplied Θ. This branch
does not depend on §§1.2a–1.2c, IndexBasic, vector C[J]-freeness or a fitted
formal fundamental matrix.

**Checks and boundary.** Determinant zeros on H do not introduce poles in
F=G a(J); the inverse was used only in the local cusp calculation. The
chosen η depends on the constructed frame and is not a prescribed exponent
or an effective rank-only bound. This proves an initial surjectivity target,
not injectivity, a kernel formula, bijectivity or the index formula. Repeated
T eigenvalues retain their fixed coordinates. The original non-unit-circle
translation scope and its special global RH/Levelt obligations remain in
§§1.2a–1.2d; they are not replaced by this subcase. This alternative is the
roadmap's own argument and is not attributed to Knopp–Mason as a stated
principal-part theorem.


### 1.2f General-complex-T weak meromorphic-frame route

This section owns the weak-frame existence target for general complex
semisimple T: an actual weak matrix Θ with det Θ not identically zero
and a meromorphic cusp germ in its retained diagonal-T gauge. It supplies
§1.2d's scalar-J normalization without requiring pointwise invertibility
on all of ℍ. The special strong RH, no-apparent-pole and centre-invertible
local-frame targets of §§1.2a–c remain independent targets.

**Owned weak-frame target.** On X=P¹ with D={0,1,∞}, fix the
universal cover, based loops, fibre identifications and the prescribed
left deck representation µ. Construct a meromorphic matrix B on that
cover with det B not identically zero and B(αx)=µ(α)B(x). At every
specified puncture require a common matrix logarithmic gauge whose
single-valued matrix extends meromorphically to the centre, with
meromorphic inverse. Prove the deck-multiplication, logarithm and fibre
comparisons. Prove this target by the logarithmic-bundle route below,
using ComplexComparisonPartII §§C5.6 and C1.9(ii), or by the Röhrl route.
It is a target of this section, not an unnamed external provider.

Röhrl's Theorem I and §§1–4 give a source route through a meromorphic
matrix with prescribed monodromy and points of certainty. Here
nonsingular means det B is not identically zero, not a pointwise inverse;
source Fuchsian type does not mean this roadmap's simple-pole Fuchsian
system. The source matrix is already left-monodromy data formed from
rows of a right differential system. Its inverse continues as
B⁻¹µ⁻¹; do not apply §1.2b's column-to-inverse-left comparison to B.
Use B directly and prove constant fibre conjugation, the normalized
modular pullback and the exact weight twist.

Use Röhrl's p. 472 erratum to the matrix definition of certainty: on
original p. 5, lines 20 and 25, the meromorphic vector η is replaced by
the meromorphic matrix B, and line 30's “every element of the solution
space” is replaced by “an integral matrix”. Require one common matrix
logarithmic gauge; independently chosen row gauges do not by themselves
control the matrix and its inverse. The UCSB translation by Luisa Meinke
is marked subject to correction; comparison with the original formulas
and the Behnke–Stein, Cartan, Nakano and Kodaira–Spencer inputs belongs
to this source route's proof obligations.

For a common log-gauged matrix H, both H and H⁻¹=adj(H)/det H
are meromorphic at the centre. Matrix powers on a bounded-angle lift
have at most polynomial growth times finitely many logarithmic factors.
Prove uniform sector bounds for B and B⁻¹. There is then no additional
pole or determinant-zero accumulation near a specified puncture.
The monodromy-invariant projected pole set is locally discrete on the
compact complement, so the apparent pole set is finite. Prove this
projection and compactness argument; no rank-only count or order bound
is asserted. An extra point has identity local monodromy, which neither
makes its differential matrix simple-pole nor removes it in the same
frame.

For semisimple local left monodromy, diagonalize µ_c by P_c and remove
the scalar eigenmonodromy from each row of P_c B. The common sector
bounds and §1.2b's finite-angle descent/removability argument give finite
Laurent principal parts. This route permits a singular leading matrix:
only a meromorphic inverse with finite poles is required, not centre
invertibility or the Fuchsian residue criterion. The nonsemisimple/log
branch remains a separate target. Rank zero has its empty-frame endpoint;
the positive-rank construction imposes no upper rank bound.

Pull back by z=J/1728. Elliptic orders 3 and 2 and the corresponding
upstairs ramification make the local branches single-valued; moderate
growth gives finite elliptic poles. Choose a nonzero polynomial P(z)
with sufficiently high zero orders at the finitely many apparent values
and at 0 and 1, clearing every orbit on ℍ. With the exact Δ^(k/12)
branch, prove the weight-k/ρ law, all-ℍ holomorphy and strip-uniform
finite exponential cusp growth. The Δ multiplier, µ-to-ρ identification,
fixed-loop and scalar/geometry comparisons are the targets of §1.2c;
this use does not depend on its special strong-RH realization.

In the retained diagonal-T basis, the actual translation law makes
C=q^(−r)Θ periodic of period one. Consume §1.1's Growth/Laurent
results with their hypotheses to obtain cusp meromorphy. The nonzero
determinant germ and adjugate formula give a meromorphic inverse on a
sufficiently small cusp puncture. Only then apply §1.2d's actual row
shifts and scalar-J triangular matching to construct initial-surjective
η. Integer lifts are those of the constructed frame, not arbitrary
prescribed exponents.

*Needs:* this section's weak-frame/common-log-gauge existence target;
ComplexComparisonPartII §§C5.6 and C1.9(ii) for the bundle route;
finite-pole projection and compactness; FuchsianOrbifolds §§1.2 and 6.1
for elliptic charts and orders, §§3.4–3.5 for the cusp coordinate and
extension/growth criteria, and §§6.2–6.4 for the normalized J quotient;
§1.2c's exact Δ/representation-twist comparisons; §1.1's actual gauge,
Growth/Laurent results and the meromorphic matrix inverse. Neither
construction of B nor the geometric suppliers consumes initial
surjectivity, index, chosen bijectivity or vector ℂ[J]-freeness.

#### Logarithmic-bundle route and actual holomorphic clearing

**Geometric construction of the owned weak frame.** On X=P¹_ℂ,
D={0,1,∞}, start with a finite-rank µ-associated flat bundle defined by
(x,v)∼(αx,µ(α)v). Its sections in horizontal-cover coordinates satisfy
f(αx)=µ(α)f(x). Consume ComplexComparisonPartII §C5.6's
CanonicalLogExtension for its finite-rank local system and §C1.9(ii)'s
projectiveComplexGaga to algebraize the locally free logarithmic bundle.
Preserve local freeness by the coherent comparison and faithfully flat
stalk descent. These are geometry-roadmap contracts; constructing the
actual associated bundle, section comparisons and frame is owned here.

The algebraic generic fibre is a d-dimensional ℂ(z)-vector space.
Choose a basis and spread it to rational sections, shrinking to a common
nonempty open on which its determinant is nonzero. The complement on
P¹ is finite. Local parameters give finite denominators for the sections
and their inverse matrix. After analytification and the curve section
comparison, their columns in the specified horizontal-cover coordinates
give B(αx)=µ(α)B(x) directly. Do not invert B to guess a representation,
and do not use vector ℂ[J]-freeness, surjectivity or index.

A common logarithmic frame gives B_c=exp(L_c Log u_c)R_c(u_c),
where R_c and R_c⁻¹ are single-valued meromorphic matrices at the
centre. Coordinate continuation is exp(+2πiL_c), whereas the physical
horizontal monodromy of d+L_c du_c/u_c is exp(−2πiL_c).
Prove the associated-bundle, positive-loop, deck and retained-fibre
comparisons before identifying the coordinate matrix with µ. Pointwise
inverses of the matrices µ(γ) are not automatically a representation of
the same group. Residue-strip choices do not prescribe arbitrary lifts.
This common frame supplies certainty and bounded-angle sector bounds.

The dependency order is µ-associated flat bundle → C5.6 logarithmic
extension → C1.9(ii) algebraization/generic rational basis → left-µ
meromorphic B with common certainty → this section's actual weak Θ
→ §1.2d scalar-J matching. Geometry retains its original ownership;
strong RH, centre invertibility, all ranks, general complex T and the
index/kernel/duality targets retain their full scope.

**Actual holomorphic clearing.** Let Γ act on ℍ by biholomorphisms,
k∈ℤ and ρ:Γ→GL_d(ℂ). Give an exact automorphy factor j(γ,τ)^k
that is an analytic unit on all ℍ and satisfies the cocycle law. The main
application uses Γ=SL₂(ℤ) and j(γ,τ)=cτ+d. Give a Γ-invariant
holomorphic scalar z, here J/1728, and a Γ-stable closed locally discrete
removed set A with finitely many z-values. Require z−z(a) to have finite
positive zero order m_a at every a∈A. Suppose F is holomorphic on
ℍ∖A, has the exact weight-k/ρ law there, and has a finite-pole
meromorphic germ at every removed point. For each removed value v,
require a common finite bound on the maximum component pole order at
all its removed preimages. Finitely many values alone do not give this
bound. In the main application, finite orbits and the quotient-fibre
contract prove it by the order transport below.

Choose nonzero P with zero order M_v at each value, large enough that
m_a M_v bounds the maximum component pole order of F at every a.
Transport this order along an orbit: a local biholomorphism preserves
order, j(γ,τ)^k is a unit, and the constant invertible matrix ρ(γ)
gives an inequality in both directions, using its inverse. Thus the
maximum component pole order is unchanged even when coordinates
cancel. Invariance of z preserves m_a. The quotient and ramification
contracts give all preimages of each finite z-value as the corresponding
orbit, including elliptic orders 3 and 2; one polynomial clears all orbits.

Define G=P(z)F first only on ℍ∖A. Its germ at every removed point
has nonnegative order, hence a unique holomorphic removable extension.
Local discreteness and uniqueness on overlaps produce an actual
Θ:ℍ→ℂ^d, entrywise for matrices. A normalized-zero meromorphic
representative multiplied pointwise is insufficient: assigning (1/u)(0)=0
and then multiplying by u gives 1 off 0 but 0 at 0. Use the unique analytic
extension instead. On the dense open, invariance of P(z) gives covariance;
both sides of Θ(γτ)=j(γ,τ)^kρ(γ)Θ(τ) are holomorphic on ℍ,
so uniqueness extends it to every removed point, for each fixed γ.

**Cusp, determinant and the same coefficients.** If F's retained
T-gauge is an actual meromorphic cusp germ and z=q⁻¹/1728 plus a
holomorphic germ, P(z) is meromorphic in the same q-coordinate.
The finite removed values avoid a sufficiently small cusp puncture,
where Θ equals the original product. Prove the actual coordinate,
branch and translation identities, so Θ's gauge germ is P(z) times
F's gauge germ. Its finite Laurent principal part gives strip-uniform
finite exponential growth; all-ℍ holomorphy supplies bounds on compact
finite-height strips. This proves actual weak membership without a
unit-circle restriction on the general complex exponents.

For matrices, det Θ=P(z)^d det F on the dense open. Nonzero P,
nonconstant z and det F not identically zero imply det Θ not identically
zero. The retained-T gauge has a nonzero determinant germ, by the
holomorphic identity theorem; adjugate/determinant gives its meromorphic
cusp inverse. Neither all-ℍ pointwise invertibility nor an invertible
leading matrix is required. Consume this Θ in §1.2d, rather than
reconstructing its scalar-J normalization.

For the same actual function, gauge and coordinate, complete Laurent
uniqueness gives coeffΘ(n)=Σ_l coeffP(z)(l) coeffF(n−l).
Both supports are bounded below, so each signed-integer coefficient sum
is finite. Preserve cutoffs, zero coefficients and all component relations.
Prove the actual product and complete-HasSum comparison, not only a
formal-series equality, and establish actual weak membership before
using subsequent coefficient consumers.

*Needs:* ComplexComparisonPartII §§C5.6 and C1.9(ii), with the
associated-bundle, local-free descent, horizontal-coordinate and rational-
section/analytic-germ comparisons owned here; FuchsianOrbifolds §§1.2,
6.1, 3.4–3.5 and 6.2–6.4; finite all-orbit order transport and unique
actual removable extension; exact Δ, µ-to-ρ and fixed-loop comparisons;
retained-T cusp meromorphy and actual complete Laurent transport.
Consume §1.1's Growth/Laurent declarations at their positive-period,
holomorphy and growth/meromorphy hypotheses. Geometry contracts do not
constitute completed native proofs. The strong-RH/general-complex-T/
all-rank/index/kernel/duality targets and all existing owners remain.


### Existing logarithmic supplier and remaining special global step

ComplexComparisonPartII §C5.6 specifies `CanonicalLogExtension` for every finite-rank
complex local system on X\D with smooth proper X and SNC D. It preserves a
fibre identification and chooses residue-strip representatives. Its local
monodromy convention is `exp(−2πi Res)`, not the plus sign in Y's right-system
exponent. The same section also specifies the general Deligne category-equivalence
target for regular-singular connections. These contracts provide the logarithmic connection and its horizontal local system; the special global frame remains a target of §1.2a.

Consume the resulting logarithmic connection and retained horizontal local
system on P¹\{0,1,∞}. Section 1.2a proves the remaining special theorem:

> For the special finite-order elliptic monodromy data, modify the logarithmic
> lattices at the three punctures, without changing the restricted horizontal
> local system, so the resulting bundle on P¹ is holomorphically trivial and
> its connection has logarithmic poles only at those three points. Supply a
> global frame and its exact monodromy identification; its matrix is Ω with
> constant residues A₀,A₁ and no apparent pole.

If one instead starts from a frame with an apparent singularity, its identity
local monodromy alone does not make that singularity removable in the same
frame. State and prove the meromorphic gauge/lattice modification, invertible
on X, which removes it without introducing other poles. This is precisely the
special global trivialization/apparent-pole-removal obligation, not a consequence
of ordinary RH equivalence. Canonical logarithmic bundles need not be trivial.
Changing lattices may change canonical residue representatives by integers.
For convention comparison, horizontal column solutions for ∇=d+Bdz have
monodromy exp(−2πi Res B); transpose/sign conversion from Y'=YΩ must be explicit.


## Layer 2: index, chosen exponents and reconstruction

### 2.1 Finite kernel/cokernel and index

The corresponding native headlines are `principalPart_finite_index` and
`exists_bijective_exponent`.

Prove that `ker P_λ` and `PP / range P_λ` are finite dimensional, and

```
dim ker P_λ - dim coker P_λ = -Tr λ + c(ρ,k).
```

This is Gannon Theorem 3.2(a), p. 11. Also prove existence of an exponent Λ for
which `P_Λ` is a complex-linear isomorphism (Theorem 3.2(b)). Export a structure
containing the chosen Λ and the isomorphism, rather than defining a global
“canonical exponent” without a specified choice.

*Route:* a sufficiently high real part of an exponent gives injectivity;
finite integer gauge changes bound every kernel. §1.2 yields a surjective
principal-part map at an initial exponent. Increase a suitable entry by one
at each step to remove a kernel vector while retaining surjectivity.
If its first nonzero positive coefficient occurs at degree m>1, multiplication
by J^(m−1) exposes degree one while remaining in the kernel; this uses scalar
J closure, not vector freeness. The
finite kernel dimension ensures termination. Gauge changes give the trace
change of the index. Compute c from elliptic local exponents, retaining the
central sign and multiplicity conventions above. This computation is part of
the target, not a consequence of determinant data alone. For proof ordering,
first establish finite kernel/cokernel, gauge-change indices and existence of
a bijective exponent without the explicit c formula. The conditional free
basis in §2.2 then permits the elliptic determinant/local calculation of
TrΛ=c(ρ,k); gauge-change indices finish the displayed formula. Do not use
that formula to obtain the bijective exponent needed by its own calculation.

**Independent coherent-bundle route for finite kernel/cokernel.** This
conditional route supplies only the finite-dimensional part of this
section; it does not replace its injectivity, initial-surjectivity or
chosen-exponent construction. Fix the same actual W, retained basis,
complex exponents λ and degree-zero-inclusive P_λ. This section owns
the construction of a locally free coherent bundle E=E_(k,λ+1) on
X=P¹_ℂ and the actual lattice/section/finite-jet comparisons. Its elliptic
charts must encode actual ℍ holomorphy and the weight-k/ρ law. In the
specified cusp q-coordinate, regular E-sections must have λ-gauge
degrees ≥1. Prove central compatibility, the weight line, elliptic
invariant descent, each row's chosen integer lattice modification and
the bidirectional dictionary with the same actual forms and coefficients.
CanonicalLogExtension alone does not supply this dictionary, and GAGA
does not identify a larger formal carrier with actual W.

For every N≥0, construct compatible complex-linear identifications
H⁰(X,E((N+1)∞))≃W_N, where W_N consists of the actual forms whose
λ-gauge coefficients vanish in degrees n<−N. Identify global sections
of Q_N=E((N+1)∞)/E with the same PP_N, retaining degrees −N,…,0;
N=0 still has d constant-gauge coordinates. The coherent cohomology
sequence gives 0→H⁰(E)→H⁰(E((N+1)∞))→PP_N→H¹(E).
The middle map must be exactly P_λ restricted to W_N, rather than a
comparison of dimensions. Require connecting maps δ_N compatible
with N-inclusions. Finite support defines δ:PP→H¹(E); finite-N
exactness and each actual form's complete Laurent lower cutoff give
ker δ=range P_λ. Hence ker P_λ≃H⁰(E) and
PP/range P_λ≃image δ ↪ H¹(E).

ComplexComparisonPartII §C1.6's cartanSerreFiniteness supplies finite
H⁰ and H¹ for a coherent analytic module on compact Hausdorff
second-countable X^an. If E is algebraic, §C1.9(ii)'s
projectiveComplexGaga supplies the canonical algebraic/analytic coherent
cohomology comparison on P¹. These are the named geometric providers;
this section owns the prescribed lattice and actual section/jet dictionary.
With these contracts and comparisons, the displayed injection proves
finite kernel and cokernel independently of initial surjectivity or index.

The kernel lattice is λ+1, not λ, because P_λ=0 removes all n≤0.
Independent row-wise integer lifts are not a scalar twist. Use finite-N
sequences only: E(*∞) is not asserted coherent, filtered-colimit
cohomology is not presumed, and H¹(E(*∞)) is not assumed zero.
The map δ is not automatically onto H¹(E). This route therefore does
not prove surjectivity of P_λ, its explicit index, chosen bijectivity,
a vector ℂ[J] basis or the dual-obstruction theorem. The original
targets and their proof order remain unchanged.

*Needs for this alternative:* §1.1's actual carrier/gauge, complete
Laurent and zero/order comparisons; FuchsianOrbifolds §§1.2 and 6.1
for elliptic charts/orders, §§3.4–3.5 for cusp coordinates and extension,
and §§6.2–6.4 for the normalized J quotient; the exact weight/central
conditions; ComplexComparisonPartII §C5.6's logarithmic extension,
§C1.6's coherent finiteness and §C1.9(ii)'s projective GAGA/cohomology
comparison. The lattice/section/finite-jet identifications remain targets
of this section, and the geometry contracts are not completed native
proofs. The dependency order is geometric bundle/lattice and named finite
cohomology providers → actual finite section/PP sequence → finite
kernel/cokernel. It does not use initial surjectivity, index or a free basis.


*Needs:* §§1.1–1.2; finite-dimensional linear algebra; §2.1a's explicit high-cusp-decay injectivity,
ModularCovariantDifferentialEquations §§2.2, 3.1 (actual value span and
Wronskian), and the source's elliptic local exponent calculation. The existence/local calculation obligations remain here.

**Checks.** A bijective Λ has `TrΛ=c(ρ,k)`. Correct trace only gives index zero:
nonzero kernel and cokernel of the same dimension are possible. The trivial
rank-two counterexample below must fail bijectivity despite correct trace.
For trivial scalar k=2, α₁=1 and β₂=1 give c=1/6−1/2−2/3=−1.
For the η⁻⁴ multiplier at k=0, α₁=1 and β₂=1 give c=−7/6,
agreeing with Gannon's scalar example. These fix the positive-eigenvalue
β convention and the coefficient 2β₂/3.

### 2.1a Nonunitary high-cusp-decay injectivity

Prove independently of the index formula that `P_λ` is injective whenever
`min_j Re λ_j ≥ B`, with the explicit sufficient bound
`B=max(0,(k+d−1)/12)`. This is a required adapter, not the one-sentence
vanishing assertion in Gannon's p. 12 sketch.

For nonzero actual F take its stable actual-value span of dimension
`1≤s≤d`, consuming VectorValuedModularFunctions §1.2 and the matching
ModularFormsPartII §7.3 specialization. Use independent coordinates on that
span, without assuming irreducibility or independence of all d components.
ModularCovariantDifferentialEquations §2.2 supplies the derivative-stable
actual value span and its independent coordinates; §3.1 supplies a nonzero
holomorphic W of weight `w=s(k+s−1)` and character `det(ρ|U)`. Normal Laurent
expansions and derivative estimates must be transported to those coordinates.
The full-group relations imply this determinant character's twelfth power
is trivial, even for nonunitary or infinite-image ρ.

In a kernel, all gauged coefficients of degrees ≤0 vanish. Choose
`B<C<min_j(Re λ_j+1)`; actual normal convergence gives all coordinates and
the required Serre derivatives strip-uniform decay O(q^C). Thus W^12 is an
actual cusp-holomorphic scalar form of integral weight `K=12s(k+s−1)`, with
q-order at least `12sC`, strictly greater than `K.toNat/12`.

Use native `ModularForm.sturm_bound_finiteIndex_SL2Z` in
`TauCeti/NumberTheory/ModularForms/SturmBound.lean` only after its exact adapters:
transport W^12 to `ModularForm (Γ.map (Matrix.SpecialLinearGroup.mapGL ℝ)) K`,
with Γ=⊤, index one and strict width at infinity one; identify its actual
qExpansion order with the analytic bound above. The theorem uses
`((K*Γ.index).toNat/12)<qExpansion.order` and concludes zero; it does not
accept an unchecked Fourier prefix or a scalar form in a different carrier.
The contradiction with W≠0 proves injectivity. These scalar membership,
width/order and derivative-decay adapters are implementation obligations.
No separate general valence theorem is required for this route.

*Needs:* VectorValuedModularFunctions §1.2; ModularFormsPartII §7.3 for its
narrower specialization; ModularCovariantDifferentialEquations §§2.2, 3.1;
normal Laurent expansions and derivative-decay transport from §1.1; native
`ModularForm.sturm_bound_finiteIndex_SL2Z` with the carrier, width and order
adapters stated above.

**Checks.** Δ has weight 12 and cusp order 1 and is nonzero; equality at the
bound cannot prove vanishing. The +1 from the inclusive principal part gives
the needed strict margin. The determinant-character argument is for the full
group, and is not extended without hypotheses to arbitrary subgroups.

### 2.1b Exact one-entry gauge sequence

For a fixed coordinate j set λ'=λ+e_j. Let C_j:PP→PP multiply row j
by q⁻¹ and leave all other rows unchanged. Let R_j:PP→PP multiply row j
by q and discard its positive-degree term, leaving the other rows unchanged.
These maps satisfy R_j C_j=id, R_j e_j=0 and
`p=C_j R_j p+ε_j(p)e_j`, where ε_j is the constant coefficient of row j.
Here e_j on PP denotes the constant coordinate vector; neither map changes
the actual function. The exact coefficient reindexing is

```
P_(λ+e_j) F = C_j(P_λ F) + a^λ_F,j(1) e_j,
R_j(P_(λ+e_j) F) = P_λ F.
```

Prove the following complex-linear exact sequence, with the coefficient map
restricted to the actual old kernel:

```
0 → ker P_(λ+e_j) → ker P_λ → ℂ
  → PP/range P_(λ+e_j) → PP/range P_λ → 0.
```

The kernel map is `F↦a^λ_F,j(1)`, the next map sends t to the class of
t e_j, and the final map is induced by R_j. Exactness at each quotient
uses the two reindexing identities above. In particular,
`ker P_(λ+e_j)=ker P_λ ∩ ker(a^λ_j(1))` as subspaces of actual functions.
The map R_j induces a surjection between the cokernels. This sequence is
valid before either kernel or cokernel is known finite dimensional.

If both old spaces are finite dimensional, the new spaces are finite
dimensional and the index decreases by exactly one. Conversely finiteness
of the new pair implies finiteness of the old pair. If P_λ is surjective
and some H∈ker P_λ has a^λ_H,j(1)≠0, then P_(λ+e_j) is surjective and
its kernel dimension is exactly dim ker P_λ−1. The nonzero coefficient
makes the map from the old kernel onto ℂ surjective; it is the necessary
reason for preservation of surjectivity, not merely the integer gauge shift.

*Needs:* §1.1's exact actual coefficient linearity/reindexing; PP's
degree-zero-inclusive polynomial coordinates; submodules, quotient linear
maps and finite-dimensional exact-sequence algebra. Prove the IndexBasic
sequence and quotient adapters on §1.1's principal carrier with its exact
coefficient linearity. No analytic existence, index formula or vector
polynomial basis is a prerequisite of this algebraic step.

**Checks.** For the trivial scalar representation at weight zero, P_0 is
bijective but P_1 misses the constant polynomial. Its old kernel is zero,
so the nonzero coefficient hypothesis fails. Thus increasing an arbitrary
entry need not preserve surjectivity. R_j drops precisely the old row-j
constant term after multiplication by q; treating it as invertible on PP
would erase the one-dimensional correction.

### 2.1c Finite kernels and terminating chosen-exponent construction

For any λ, choose a nonnegative integer vector b with
Re(λ_j+b_j)≥B for every j, where B is the sufficient high-decay bound of
§2.1a. On ker P_λ take the finite coefficient map

```
F ↦ (a^λ_F,j(n) : 1≤n≤b_j, 0≤j<d).
```

Its kernel is ker P_(λ+b), by exact gauge reindexing. Section 2.1a makes
that kernel zero, so the map is injective and
`dim ker P_λ≤Σ_j b_j`. Entries with b_j=0 contribute no coordinates.
This is a conditional finite-kernel proof using actual coefficients and
independent high-decay injectivity; it does not assume finite dimensionality
of the ambient weak-form space or the explicit index formula.

Start next from the surjective initial exponent η supplied by §1.2d,
or §1.2e in its unit-circle subcase. Its kernel is finite by the preceding
argument. If it is nonzero, choose an actual H≠0 in it. Exact Laurent
expansion and analytic separation give a least positive integer m at which
some component coefficient is nonzero. This is the least degree across
all components, not just one selected row. Every component vanishes below
m. Since J=q⁻¹+744+… has leading coefficient one, the actual weak form
J^(m−1)H remains in ker P_η and has a nonzero degree-one coefficient
in some row j. Scalar J closure and finite-cusp Laurent multiplication
must be proved on the same carrier; vector C[J]-freeness is not used.

Apply §2.1b to this row: η becomes η+e_j, surjectivity is preserved, and
the kernel dimension decreases by one. Induction on that finite dimension
terminates at a bijective exponent Λ. The number of one-entry shifts is
the initial kernel dimension, and Λ−η is a nonnegative integer vector.
This is existence with a stated choice procedure, not an effective numerical
algorithm, a prescribed Λ or a uniform bound over all representations.

The initial pair has finite kernel and zero cokernel. All compatible
diagonal exponents in the retained basis differ by integer vectors: prove
this from equality of their complex exponentials, rather than presuming
individual exponents real. A finite chain of the forward/backward sequences
of §2.1b therefore proves finite cokernel and the relative index formula
for every specified exponent. It does not compute c(ρ,k); its independent
elliptic/local calculation is the IndexFormula target, using independent
cusp and elliptic local index data.

*Needs:* §§1.1,2.1a–2.1b; the chosen initial-surjectivity provider;
actual scalar-J closure, exact Laurent leading terms and analytic coefficient
separation; finite-dimensional induction and integer-gauge transport.
These are additional proof targets, not completed native theorems.

*Source qualification:* Gannon2013 Theorem 3.2 and the p.12 sketch motivate
this construction. The displayed six-term sequence, global first-positive
degree and explicit finite-kernel coefficient map are the roadmap's own
expansion of that sketch. They do not turn the cited in-preparation complete
proof into an independently verified source. Both initial-existence branches
retain their exact hypotheses and separately specified supplier contracts.

### 2.1d Direct S-law cutoff in the unit-circle translation subcase

Retain the general nonunitary Wronskian/Sturm route of §2.1a. This alternate
route assumes semisimple T with unit-circle eigenvalues in the specified
basis, but neither a unitary S nor an invariant Hermitian form. Take
`T=diag(exp(2πi r_j))`, with real `0≤r_j<1`, and integral weight k.
Require the actual complete Laurent expansions and coefficient extraction
on every positive-height line in this periodic gauge. These are the
QSeries/VectorValuedModularFunctions expansion inputs, not finite fitted
series. Set the induced matrix infinity norm and positive constants

```
A_k=max(2^k,(sqrt(2))^k),    σ_k=A_k |ρ(S)⁻¹|∞,
L_S=max(0,1+ceil(log(σ_k/(1−exp(−π)))/π)).
```

The powers are integer powers of positive real numbers, including k<0;
L_S is a nonnegative integer. Since d>0 and ρ(S) is invertible, σ_k>0.
The ceiling implies the strict inequality
`σ_k exp(−πL_S)/(1−exp(−π))<1`. This cutoff is sufficient, not minimal.

**Direct vanishing statement.** If an actual F has every physical integer
coefficient a_j(ℓ)=0 for ℓ<L_S, so
`F_j(τ)=Σ_(ℓ≥L_S) a_j(ℓ)exp(2πi(ℓ+r_j)τ)`, then F=0.
There is no prior bound on F's horocycle supremum. Define
`M=max_(|x|≤1/2)|F(x+i/2)|∞`, finite by compactness and continuity.
Periodic-gauge coefficient extraction gives
`|a_j(ℓ)|≤M exp(π(ℓ+r_j))`. Prove this section's period-origin adapter
by translating the periodic integrand from [−1/2,1/2] to [0,1]; the real
gauge exp(−2πi r_j x) has modulus one. Retain the origin phase
exp(−πiℓ), also of modulus one, in the coefficient identification. Apply
CertifiedFourierApproximation §1.1 to that actual periodic function. At every height h≥1 the complete series
therefore has norm at most
`M exp(−πL_S)/(1−exp(−π))`, by exact geometric summation;
L_S≥0 and r_j≥0 give monotonicity in h and the uniform component bound.

For τ=x+i/2, |x|≤1/2, one has Im(−1/τ)≥1 and
`1/2≤|τ|≤1/sqrt(2)`. Hence `|τ^(−k)|≤A_k` for every integer k,
including negative k. The exact S law is
`F(τ)=τ^(−k)ρ(S)⁻¹F(−1/τ)`. Taking the supremum gives
`M≤σ_k exp(−πL_S)/(1−exp(−π)) M`, so M=0.
The holomorphic identity theorem on connected ℍ gives F=0. The proof uses
only exact automorphy, complete series and induced row-sum norms; it uses
no finite collocation minor, scalar determinant, Sturm theorem or index formula.

**Kernel and chosen-exponent bounds.** Write the specified η=r+g,
with g∈ℤ^d, and define natural numbers
`b_j^S=max(0,L_S−g_j−1)`, `D_S=Σ_j b_j^S`.
On ker P_η the same actual finite map of §2.1c,
`F↦(a^η_F,j(n):1≤n≤b_j^S)`, is injective: vanishing of that key,
together with the kernel's zero coefficients at n≤0, kills all physical
indices ℓ<L_S in every row. Thus `dim ker P_η≤D_S` without finite
dimensionality of the ambient weak-form space. The minus one is required
by the inclusive principal-part convention. If b_j^S=0, that row already
vanishes at every physical index below L_S without a selected coordinate.

Given the independently supplied surjectivity of P_η, §§2.1b–2.1c then
produce a bijective exponent Λ=η+u with u∈ℕ^d and
`Σ_j u_j=dim ker P_η≤D_S`; in particular 0≤u_j≤D_S.
At every intermediate η+u, the new b_j^S values are no larger than the
initial ones. A nonzero old-kernel vector is detected in this finite block,
so its first positive degree across all components is at most max_j b_j^S.
This bounds the degree used to expose a nonzero degree-one coefficient
by J multiplication. Every shift still requires the actual nonzero
coefficient condition of §2.1b; merely searching the integer box does not
prove any of its points bijective.

These are explicit conditional cutoff, kernel-dimension and shift-box
targets. They do not furnish an effective initial frame or a numerical
algorithm for constructing exact actual kernel vectors. They bound shifts
from this supplied surjective η, not arbitrary logarithm choices or the
pole orders of all weak forms. General non-unit-circle T remains covered
by §§1.2a–1.2d and 2.1a–2.1c; its scope is not replaced by this subcase.

*Needs:* §1.1 actual Laurent/gauge linearity, §§2.1b–2.1c and an initial
surjectivity provider only for the chosen-exponent conclusion;
VectorValuedModularFunctions §§1.1,2.1 and QSeries §§8.1,8.4a;
CertifiedFourierApproximation §1.1's pointwise bound for an unshifted
[0,1] period, this section's centered-period and real-gauge adapter,
complete-series geometric summation,
complex exponential modulus, induced matrix norm and holomorphic identity
theorem. This is the elementary deduction displayed here, not an additional
theorem attributed to Gannon. It has no dependence on
CertifiedModularFunctionComputation and introduces no reverse DAG edge.

**Controls.** The scalar constant 1 at weight zero fails the low-coefficient
vanishing premise. A strict contraction, rather than equality at one, is
necessary. Δ at weight 12 is detected in the finite key when η=0; it is
not removed merely because its constant coefficient vanishes. Empty keys
force zero kernels only after the exact cutoff inequality and gauge zeros
have been proved. Negative k uses max(2^k,(sqrt(2))^k), not 2^k alone.

### 2.2 Basis and free C[J]-module from chosen bijectivity

The corresponding native headline is `polynomial_fundamental_basis`.

Given the structure of §2.1, set
`X(j;n)=P_Λ⁻¹(q⁻ⁿ e_j)` for j∈Fin d and n≥0. Prove these form a complex vector
space basis, and the d elements `X(j;0)` freely generate `M!_k(ρ)` over C[J].
Here J is the classical full-group invariant with a simple pole
`J=q⁻¹+744+…` and no poles on H; fix the supplied J normalization once. The
free-module rank is d. This is Gannon Theorem 3.3(a), pp. 13–14.
The Lean headline `polynomial_fundamental_basis` states the existence form:
some d actual weak forms have polynomial closure and unique expressions.
Identifying those generators with the specified principal-part preimages
`X(j;0)` above is an additional implementation target in this subsection.

Form the actual column matrix
`Ξ=(X(0;0),…,X(d-1;0))=q^Λ(I+χq+…)`. Its determinant is not identically zero,
and every actual weakly holomorphic form has a unique expression
`F=Ξ p(J)` with `p∈V[J]`. This does not assert that Ξ is pointwise invertible
at every elliptic point; its meromorphic inverse suffices on its nonvanishing
locus. Export coefficient extraction, evaluation and equality transport.
The adjective canonical means canonical **relative to the chosen Λ and basis**.

*Route:* transport the monomial basis of PP by P inverse; induct on pole degree
using multiplication by J and injectivity of P. Normalized leading matrix I
proves the determinant is not identically zero and the C[J] generators are
independent. The source marks the proof a sketch and refers to [6]; the target
requires the full arguments, not an appeal to that label.

*Needs:* §2.1's chosen isomorphism, obtained before its explicit c calculation;
§1.1; native scalar invariant J with its
pole/holomorphy properties; polynomial modules and finite determinant algebra.

**Checks.** Trivial ρ, k=0, Λ=0 gives Ξ=I and componentwise C[J]. A basis of V
is not a basis of the infinite-dimensional form space; all n≥0 are needed for
the complex vector-space basis. Different Λ can give different Ξ and χ.

### 2.2a Fixed-exponent graded source and localization alternative

Candelori–Franc, *Vector valued modular forms and the modular orbifold of
elliptic curves*, arXiv:1506.09192v2, Theorem 5.5(i) and Remark 5.6, pp.14–15,
provides a separate published graded free-module route. Fix one actual
representation and one exponent λ for all integral weights; let
`H_λ=⊕_(w∈ℤ) M^λ_w(ρ)` use the holomorphic gauge space of §1.1.
Its graded scalar ring is `C[E4,E6]`. The source gives a homogeneous free
basis F_i, i∈Fin d, of weights k_i, for this actual graded module.
The exponent is fixed, not chosen anew by weight or by each form.

This application goes beyond Definition 3.8's single-interval normalization
of L. Use Proposition 3.2's extension V_(0,L)(ρ), with L commuting
with ρ(−I). This is a condition added here: the proposition's statement
does not impose it, but its central gluing compatibility uses it. Then use
Proposition 3.3's fixed-L weight tensoring, and the general vector-bundle
splitting of Theorem 4.7 via GAGA on P(4,6). Remark 5.6 explicitly extends
the free-module argument to every such constructed bundle. Thus different
integer lifts between coordinates are allowed; an arbitrary matrix logarithm
without compatible central gluing is not presumed to define that bundle.
Theorem 3.4's arbitrary integer t supplies the one-dimensional check of this
reading; it is not substituted for the general splitting theorem.

The source's geometric argument uses exponent-dependent compactified bundles,
the actual section dictionary, GAGA for proper algebraic stacks, and splitting
of vector bundles on P(4,6). These are the geometric proof inputs of this
branch, with the actual section and weight-tensoring dictionaries. The
paper uses integral weights and does not impose diagonalizable or finite-order
T. This subsection's native consumer retains the current diagonal actual
gauge carrier; applying the broader matrix-log/Jordan statement requires the
separate analytic carrier and exact section transport. For bundle gluing retain
an exponent adapted to the ± central decomposition, or prove commutation with
ρ(-I). The original whole-matrix central compatibility makes that automatic
in the fixed-weight branch below.

**Actual localization.** Given a weak actual F of weight k, its finite gauge
principal part is killed by multiplying by sufficiently large Δ^m. The actual
function Δ^m F has weight k+12m and is holomorphic in the same λ gauge.
Conversely division of a holomorphic form by Δ^m gives a weak actual form,
since Δ is nonzero on ℍ, modular of weight 12 and has a simple cusp zero.
Prove the exact graded localization identity
`⊕_w M!_w(ρ)=H_λ[Δ⁻¹]`, including its evaluation, weight and gauge maps.
Clearing is existential per form here; this does not supply a uniform pole
bound for an allowed family. Graded freeness and clearing then give

`F=Σ_i F_i h_i`, with unique scalar weak forms h_i of weight k−k_i.

To prove uniqueness, clear the finitely many scalar denominators by a common
Δ power and apply the actual graded basis theorem. No inversion of a vector
matrix at an elliptic point is used.

**Fixed-weight scalar normal form.** Retain the independently qualified scalar
ring identity `⊕_w M!_w(1)=C[E4,E6,Δ⁻¹]` and the classical J of §2.2.
For each even integer v there are unique a∈{0,1,2}, b∈{0,1}, c∈ℤ with
`4a+6b+12c=v`. Its weight-v piece is the free C[J] module generated by
`B_v=E4^a E6^b Δ^c`. Prove the scalar normal form using
`E4³=ΔJ` and `E6²=Δ(J−1728)` and the actual scalar q-expansion/ring
identification. Negative c is allowed; only Δ is inverted. Odd scalar-weight
pieces are zero. Under `ρ(-I)=(-1)^k I`, every nonzero homogeneous F_i has
k_i of parity k, so

`G_i=F_i B_(k−k_i)` freely generate `M!_k(ρ)` over C[J], with rank d.

For mixed central signs use the compatible central part and its rank, not
the full ambient d. The scalar normal form is unique after the classical
normalization and exact ring identities are proved; it is not obtained by
rounding weights or by a numerical rank test.

This gives an alternate existence provider for the native
`polynomial_fundamental_basis` headline. It does not identify G_i with
§2.2's specified X(i;0), normalize their leading matrix, produce a bijective
principal exponent or prove an image/cokernel/index formula. Those original
targets remain. The graded module and a fixed-weight weak C[J] module are
different objects, and the localization/weight extraction is a required
adapter between them. Neither freeness makes the modular-form functor exact
on arbitrary representation extensions nor realizes arbitrary coefficient
keys or arithmetic candidates.

**Source boundaries and controls.** The selected source statement is the graded
freeness theorem and its fixed-exponent remark. Do not use the v2 printed
Jordan-logarithm table in Theorem 3.7: the nilpotent logarithm's m-th term needs
the factor 1/m; an exact exponent is supplied independently here. No dimension
formula or weak-duality dimension equality is substituted for the actual
principal-obstruction pairing. For trivial ρ, k=0, λ=0, the graded basis {1}
gives the weak generator 1 and C[J]. The scalar v=2 generator is
E4²E6/Δ, illustrating a negative Δ exponent without division by E4 or E6.
For nonzero λ the basis need not be the normalized principal-part preimage.
For trivial rank two and λ=(1,−1), the holomorphic-gauge graded module is
Δ·C[E4,E6]⊕Δ⁻¹·C[E4,E6], with generators Δe₁ and Δ⁻¹e₂ of weights
12 and −12. Fixed weight-zero weak extraction gives e₁,e₂ over C[J];
this does not assert that P_λ is bijective.

*Needs:* actual §1.1 carrier/central/gauge dictionary; a proved fixed-exponent
graded basis with the source's geometric suppliers or another qualified proof;
actual Δ multiplication, nonvanishing and Laurent pole clearing; scalar graded
ring identification and finite polynomial normal-form algebra. Neither the
general chosen-bijectivity theorem nor downstream finite candidate verification
is a dependency of this branch. Prove the localization and geometric
adapters with the stated canonical section and scalar-ring dictionaries.

### 2.3 Normalized actual columns plus trace: sufficient data

Suppose Ψ has **actual columns in `M!_k(ρ)`** and the convergent normalized
expansion `Ψ=q^λ(I+Σ_(n≥1) B(n)qⁿ)`, and `Trλ=c(ρ,k)`. Prove P_λ is
surjective using the C[J]-span of those columns and triangular pole-degree
induction. The index of §2.1 then makes it injective; Ψ is the chosen
fundamental matrix. This is the criterion stated on Gannon p. 15.

A finite formal prefix, a proposed ODE, or a normalized leading matrix with
trace equality does not meet these hypotheses: it does not certify an actual
modular function or all its cusp/elliptic conditions. Do not infer bijectivity
from trace without the surjectivity argument. The resulting identity with the
basis matrix is equality of actual functions.

*Needs:* §§1.1, 2.1–2.2; actual holomorphic/modular column hypotheses and
convergent full expansion as stated, not a formal-data validator.

**Checks.** Ψ=I at trivial ρ, k=0, λ=0 satisfies the criterion. A purported
normalized Ψ at λ=(1,-1) for trivial rank two cannot have all stated actual
column properties, since that P is not bijective.

### 2.4 Change of exponent: the finite matrix criterion

Given a chosen bijective Λ and all coefficient functions of §2.2's basis, let
λ=Λ+diag(ℓ), ℓ∈ℤᵈ. Form a finite matrix C_ℓ with rows `(i,m)` where
`0<m≤ℓ_i`, columns `(j,n)` where `0≤n<-ℓ_j`, and entry
`[a_(X(j;n))(m)]_i` in the Λ-gauge. Negative or zero interval lengths contribute
no indices. Prove the kernel of P_λ identifies with the right nullspace of C_ℓ
and its cokernel with the cokernel of C_ℓ; the algebraic dual of that cokernel
identifies with the nullspace of C_ℓᵗ. Thus λ is bijective iff
C_ℓ is square and invertible, equivalently a linear equivalence between its
coordinate domain indexed by its columns and coordinate codomain indexed by its rows (Gannon Proposition 3.1, p. 13).

Correct trace is equivalent to the row and column counts agreeing, since
`Σ max(ℓ_i,0)=Σ max(-ℓ_i,0)` iff Σℓ_i=0. It does not establish invertibility.
For ℓ=0 the empty matrix is the unique linear equivalence between zero spaces.
The matrix is computed **after an actual basis is supplied**; a list of guessed
coefficients or a numerical full-rank claim is not that hypothesis.

*Needs:* §§1.1, 2.1–2.2; finite index types, kernels/cokernels and exact
complex-linear maps. No rational or floating-point rank certificate is asserted.

**Checks.** Λ=0, trivial rank two and ℓ=(1,-1) gives the zero 1-by-1 matrix.
For ℓ=0 it gives bijectivity. If Σℓ_i≠0 the dimensions differ, so λ cannot be
bijective. The rows start at m=1 and columns at n=0; exchanging these endpoints
changes the theorem.

### 2.5 Right-matrix recurrence, resonance and actual validation

For the actual fundamental matrix of §2.2, use its classical normalization
`J=q⁻¹+744+…`,
`D=q*d/dq=(2πi)⁻¹*d/dτ`, `E₁₀=E₄E₆`,
`Λ_k=Λ-(k/12)I`, `χ_k=χ+2kI`, and
`[A,B]=AB-BA`. The matrix form of Gannon Theorem 3.3(b), equation (32), is

```
(E₁₀/Δ) * (DΞ-(k/12)E₂Ξ)
  = Ξ * ((J-984)Λ_k+χ_k+[Λ_k,χ_k]).
```

The coefficient matrix multiplies Ξ on the **right**, while the cusp gauge
is `Ξ=q^Λ C(q)` on the **left**. Keep both sides in this order. This actual
identity is obtained from the free basis, the native scalar covariant derivative
and principal-part comparison; it is not inferred by fitting finite data.
In the weight-zero specialization, Bantay–Gannon equations (2.14)–(2.16)
give the same right-matrix convention. Their zero-constant Hauptmodul and
principal-part exponent differ from the present ones by the fixed conversions
`J_2007=J-744`, `Λ_2007=Λ+I`; do not mix their `J-240` with this `J-984`.

Write the cusp-holomorphic scalar series

```
f=(J-984)Δ/E₁₀=Σ_(n≥0) f_n qⁿ,
g=Δ/E₁₀=Σ_(n≥0) g_n qⁿ,
E₂=Σ_(n≥0) t_n qⁿ,
H_n=f_n Λ_k+(k/12)t_n I+g_n(χ_k+[Λ_k,χ_k]).
```

Their initial coefficients are `f_0=1`, `f_1=0`, `g_0=0`, `g_1=1`,
`t_0=1`, `t_1=-24`; hence `H_0=Λ` and `H_1=χ+[Λ,χ]`.
For `C=Σ_(n≥0) C_n qⁿ`, `C_0=I`, the exact gauged equation and recurrence are

```
DC+ΛC=C H,
(n+λ_i-λ_j)(C_n)_ij
  = Σ_(l=0)^(n-1) (C_l H_(n-l))_ij,       n≥1.
```

The n=1 equation is consistent with the prescribed `C_1=χ`.
For n≥2 this is Gannon equation (36); each right-hand side uses only previously
supplied coefficients. Prove the finite coefficient identity formally, then
prove its compatibility with a normally convergent actual expansion. The
entry denominator is the complex number `n+λ_i-λ_j`, not a real ordering or
an absolute-value test.

If that number is nonzero, its entry is determined by division. At a resonance
`λ_j-λ_i=n`, the corresponding lower-coefficient right-hand side must be zero.
If it is nonzero, no formal coefficient extension satisfies the equation.
If it is zero, this equation imposes no value on that entry at that stage;
later equations or global conditions may still constrain it. Record such
free data rather than dividing by zero or declaring uniqueness from C_0=I.
Gannon p. 15's statement that an integer difference ≥2 cannot occur invokes
uniqueness beyond this formal calculation; it is not a generic consequence
of the recurrence or of a singular-point normalization.

Formal coefficient consistency is distinct from the following validation
obligations for a candidate matrix:

- Prove normal convergence of C near q=0 and verify the exact differential
  identity there. Ordinary-point ODE existence does not by itself prove
  convergence at the singular cusp.
- Continue to a single-valued holomorphic matrix on H, including every
  elliptic orbit. Check the actual local expansions and cancellation there;
  permitted residue eigenvalues alone do not exclude logarithms or poles.
- Prove the prescribed representation's laws
  `Ξ(τ+1)=T Ξ(τ)` and `Ξ(-1/τ)=τ^k S Ξ(τ)` and the required cusp growth,
  with S and T the specified representation matrices from Conventions.
  The periodic C-gauge gives the local T-law, but not the S-law. Local spectra,
  a conjugacy class of monodromy, or a representation reconstructed from a
  differential system do not identify it with the supplied ρ in its chosen basis.

Only after these obligations hold do the columns belong to the actual
`M!_k(ρ)`; §2.3 can then consume normalized columns and the trace condition.
For a previously chosen bijective Λ, two validated normalized matrices for the
same ρ agree by injectivity of P_Λ. This is actual principal-part uniqueness,
not an unconditional uniqueness theorem for formal resonant series.
Exact ordinary-point comparison may use the existing analytic ODE supplier
after covariance, regular-domain hypotheses and initial data are proved; it
does not replace singular-cusp or elliptic regularity checks.

*Needs:* §§1.1, 2.2–2.3; native scalar normalized/Serre derivative, scalar
J/E₂/E₄/E₆/Δ identities and their cusp expansions; finite formal-series matrix
products with exact complex coefficients. Normal convergence, global
continuation, elliptic holomorphy and the prescribed S-law are explicit
analytic proof obligations. ModularFormsPartII's continuation/minimal ordinary
operators and the native ordinary ODE library retain their existing scope.

**Checks.** At C_0=I the zeroth equation requires H_0=Λ. The first equation
uses H_1=χ+[Λ,χ], fixing the commutator sign. A zero resonance right-hand side
does not specify the resonant entry; a nonzero one rejects that extension.
For the algebraic control H=Λ=diag(0,2), the formal family
`C=I+a*q²*E_(1,2)` satisfies the gauged equation for arbitrary a and has
C_0=I, C_1=0. This control illustrates resonance, not a claim that it is the
modular H-series or an actual fundamental matrix. A convergent local solution
with unchecked elliptic or S-law conditions cannot invoke §2.3.

## Layer 3: the exact obstruction and the cusp specialization

### 3.1 Dual weight and finite constant-term pairing

Use the contragredient `ρ*(γ)=(ρ(γ)⁻¹)^t`, not the conjugate representation.
For any exponent λ, the dual T has exponent -λ. Given
`p(q)=Σ_(n=-N)^0 p(n)qⁿ ∈ PP` and
`Y=q^(-λ)Σ_(m≥0)b_Y(m)qᵐ ∈ M^(-λ)_(2-k)(ρ*)`, define

```
obstruction(p,Y)=Σ_(n=-N)^0 p(n)^t b_Y(-n).
```

It is bilinear over ℂ and is the constant term of
`(q^λ p(q))^t Y`. The exponent factors cancel; no conjugation and no numerical
integration is used. Prove it vanishes on `p=P_λ F` for every actual F,
since `F^tY` is a scalar weight-two weakly holomorphic full-group form whose
constant coefficient is zero. The scalar proof descends `f(τ)dτ` to a
meromorphic differential on the compactified full-group quotient, checks
holomorphy in its elliptic quotient charts, and identifies the only possible
cusp residue with the q⁰ coefficient divided by `2πi`. The residue theorem
forces that residue to vanish. Positive coefficients of F cannot contribute,
because Y has no negative coefficients in its -λ-gauge.

*Needs:* §§1.1, 2.2; ModularForms 10B's meromorphic differentials and residue
foundation, FuchsianOrbifolds' quotient charts; imported scalar weak-form
multiplication and the full-group
weight-two constant-term vanishing theorem, proved here from the scalar
principal-part/residue argument. It must establish this scalar vanishing
before the vector obstruction proof; using vector obstruction itself would
be circular.

**Independent scalar j-derivative route.** Alternatively prove the same scalar
weight-two prerequisite before any vector obstruction or dual fundamental matrix.
Use the native unshifted invariant `j=E₄³/Δ` and
`D=(2πi)⁻¹ d/dτ`; set `ω=E₄²E₆/Δ`. For an actual scalar weak form f
of weight two, elliptic covariance forces a zero of order at least one at
every point of the SL₂(ℤ)-orbit of i and at least two at every point of
the SL₂(ℤ)-orbit of ρ. Native JInputs' simple E₆/E₄ zero orders,
nonvanishing Δ and scalar valence show that ω has exactly these zero orders
at the corresponding orbit points and no zeros outside these two orbits.
Transport the local orders of f and ω along each orbit using their weight-two
covariance; the factor `(cτ+d)²` is nonzero on the upper half-plane.
Construct the analytic extension h of f/ω across every point of both orbits;
total pointwise division's value at a zero is not that extension. Prove h is holomorphic, exactly invariant and meromorphic
at the actual cusp, then consume
`TauCeti.ModularForm.exists_aeval_j_eq` from
`TauCeti/NumberTheory/ModularForms/LevelOne/WeaklyHolomorphic.lean`,
specialized to ℂ, to obtain the actual identity h=P(j) for a polynomial P.
The coefficient-in-range premise is automatic over ℂ; the analytic and
transformation premises still require proof.

Derive `Dj=−ω` from the normalized Ramanujan/discriminant identities.
Choose a polynomial Q over ℂ with Q′=P, and prove `f=−D(Q(j))`
on the whole upper half-plane, including the removable elliptic points.
Supply the actual meromorphic Laurent derivative adapter
`a_(Dg)(n)=n·a_g(n)` for every integer n and period-one g, with exact
q-coordinate chain rule and pole-cleared or punctured-disk differentiation.
At n=0 this proves the scalar vanishing; differentiating an unrelated formal
series does not. The route has no vector index, bijective-exponent or
vector-duality premise. It retains the original residue route as an alternative.
Both routes feed the same actual scalar-product/finite-pairing comparison above;
neither establishes §3.2's perfectness or complete reconstruction.

*Needs for this alternative:* native JInputs' actual j and
`TauCeti.ModularForm.analyticOrderAt_E₄_comp_ofComplex_ρ` /
`TauCeti.ModularForm.analyticOrderAt_E₆_comp_ofComplex_I` in
`TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean`;
`TauCeti.ModularForm.valence_formula` in
`TauCeti/NumberTheory/ModularForms/LevelOne/ValenceFormula.lean`;
`TauCeti.ModularForm.exists_aeval_j_eq` in LevelOne/WeaklyHolomorphic.lean;
`Derivative.normalizedDerivOfComplex_E₄` in
`Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean` and
`ModularForm.normalizedDerivOfComplex_discriminant` in
`Mathlib/NumberTheory/ModularForms/Discriminant.lean`.
The two local consumers are analytic quotient extension, including transport
along both complete elliptic orbits, and the actual all-integer Laurent
coefficient derivative adapter. These are scalar consumers of the existing
ModularForms foundation, not a second automorphic carrier.

**Checks.** The pairing uses p(n) with b(-n), including n=0. A Hermitian pairing
would be antilinear and does not give this obstruction. General -λ-holomorphic
Y need not be a cusp form or even bounded at the cusp in actual exponents.

### 3.2 Complete obstruction and shifted dimension formula

The corresponding native headlines are `principalPart_image_iff_dual_obstruction`
and `principalPart_cokernel_duality`.

Prove the pairing induces a complex-linear isomorphism

```
coker P_λ ≅ (M^(-λ)_(2-k)(ρ*))*,
```

where * on the right is the algebraic complex dual of a finite-dimensional
space. Hence p is realizable iff `obstruction(p,Y)=0` for every Y in that dual
form space. When it is realizable, all solutions form an affine translate of
`ker P_λ=M^(λ+I)_k(ρ)`; the theorem does not assert uniqueness unless that
kernel vanishes. Prove also

```
dim M^η_k(ρ) - dim M^(I-η)_(2-k)(ρ*) = c(ρ,k)+d-Trη.
```

This is Gannon Theorem 3.5, equations (50)–(51), pp. 22–23, with η=λ+I for the
kernel formula. The proof uses finite-dimensionality and the paired dual
index formulas; it is not a general assertion of arbitrary bundle Serre duality.

*Route:* nondegeneracy on the dual-form side is obtained by a finite
coefficient-pivot basis. Repeat for the dual pair at exponent -I-λ.
Construct the dual fundamental matrix using §2.2,
`Ξ*=(E₄² E₆/Δ)(Ξᵗ)⁻¹`, with dual exponent `-I-Λ`. Check the prefactor's
weight two, its zero orders one and two at the elliptic points, the inverse
matrix's corresponding possible poles, and its cusp leading term. The factor
cancels those poles; this proves actual dual-column holomorphy. Prove
`c(ρ*,2-k)=-d-c(ρ,k)` from the elliptic multiplicities. The two index identities force
matching dimensions and hence perfect pairing. All these steps are required;
vanishing against a nonspanning list of Y is only a necessary test.
The source's p. 22 prose calls the prefactor a simple "pole" at i; its displayed
formula has a simple **zero** there. Use the actual scalar zero orders,
not that word, in the cancellation proof.

*Needs:* §§2.1–2.2, 3.1; the contragredient/dual fundamental-matrix and elliptic
local order adapters specified in the route; finite-dimensional duality.

**Checks.** The trivial rank-two λ=(1,-1) example has a nonzero cokernel and
nonzero obstruction space despite index zero. A realizable principal part can
have multiple solutions. A finite cutoff on p makes each pairing evaluation
finite, but the completeness claim still requires the full dual space or a
proved basis of it.

### 3.3 Strict polar parts and actual cusp-form obstructions

For this specialization assume T's eigenvalues have modulus one and let
`r=diag(r_i)` with `0≤r_i<1` and `exp(2πi r)=T`. No global invariant Hermitian
form is needed. The strict negative **actual-exponent** polar part is the same
data as P_(r-I), after explicit gauge reindexing. Its obstruction space is
`M^(I-r)_(2-k)(ρ*)`, whose actual exponents are strictly positive; this is the
usual dual vector-valued cusp-form space. Prove the identification and apply
§3.2 to obtain realizability iff every cusp-form pairing vanishes.

At r_i=0 the dual shift is 1, not 0. Therefore its translation-fixed component
has zero constant term. The strict polar map's kernel is `M^r_k(ρ)`, the usual
holomorphic form space, so constants can remain in weight zero. This result
must not be confused with the map P_r, which also records n=0 in the r-gauge
and whose obstruction space is M^(-r), not generally cuspidal.

*Needs:* §§1.1, 3.1–3.2; unit-modulus diagonal cusp monodromy and actual
holomorphic/cusp-growth identification from QSeries §§8.1, 8.4a.

**Checks.** Scalar trivial k=0 has indistinguishable strict polar parts for
0 and 1. For trivial scalar k=-10 the cusp obstruction includes Δ at weight
12: a strict polar coefficient at q⁻¹ pairs with Δ's q coefficient 1, so that
principal part is not realizable. This supplies a generic non-realizability
example without imposing unitarity or finite-image hypotheses on general λ.

## Layer 4: independently bounded spaces and finite comparisons

### 4.1 Bounded principal image and kernel coordinates

Fix an integral weight k, an actual full-group representation ρ, its compatible
value subspace, a specified translation eigenbasis and an arbitrary chosen
exponent λ with exp(2πiλ)=ρ(T). Retain the actual weak-form carrier W and exact
principal linear map P_λ of §1.1. A chosen exponent is data; §2.1's existence of
some bijective exponent Λ does not make the supplied λ bijective. In particular,
ker P_λ=M^(λ+I)_k(ρ) can be nonzero. Here M^η membership means no negative integer
indices in the η-gauge; for general η it does not mean bounded at the cusp in
actual exponents. Constants belong to ker P_(-1) in the trivial weight-zero case.

Independently supply componentwise integers N_i≥0 with the uniform statement
`∀F, Allowed(F) → ∀i,n, n<−N_i → a^λ_F,i(n)=0`.
Allowed is defined before selecting parameters, and includes actual membership,
the prescribed transformation law and any normalization/additional predicates.
A real bound on actual exponents must first be converted using Re(λ_i+n); an
integer gauge bound is not silently substituted for it. After a change of gauge,
a positive lower cutoff
also imposes the corresponding finitely many zero conditions at nonnegative
indices. Changing the basis or exponent requires exact transport of these bounds.

Let Q_N⊆PP consist of vectors supported at gauge indices −N_i,…,0, including
zero, and let W_N=P_λ⁻¹(Q_N). The finite space Q_N has dimension Σ_i(N_i+1).
Assuming the finite-kernel theorem of §2.1, or the independently proved
bounded congruence specialization of §4.4 or the internal finite-index-kernel
specialization of §4.6, define
`K=ker P_λ` and `R_N=range(P_λ)∩Q_N`.
The target is the exact sequence `0→K→W_N→R_N→0`, hence
`dim W_N=dim K+dim R_N≤dim K+Σ_i(N_i+1)`.
This is a finite-dimensional complex space. The potentially proper image R_N,
not all Q_N, indexes realizable bounded principal data; §3.2's complete dual
obstruction may characterize that image once its own providers are proved.

Choose a basis p_a of R_N and actual lifts X_a∈W_N with P_λ X_a=p_a. Choose an
actual basis H_b of K. The parameterization target is
`∀F∈W_N, ∃! (z,t)∈ℂ^a×ℂ^b, F=Σ_a z_a X_a+Σ_b t_b H_b`.
Its reverse direction proves that every displayed combination belongs to W_N.
Every Allowed object is therefore covered, with its extra predicates pulled back
through this exact actual-function identity. No arbitrary principal part is
assumed realizable, and no additional predicate is inferred merely from the
linear parameterization. Linear coefficient normalizations give affine equations
in (z,t); their solution set may be empty or have positive dimension.

The kernel coordinates can be read from finitely many additional positive-index
coefficients. Prove their linearity on W and the analytic separation statement:
if P_λF=0 and all positive-index coefficients vanish, F=0. Finite-dimensionality
of K then permits a finite coefficient set A separating K. With an actual kernel
basis, the coefficient matrix on A must have full column rank, or a checked left
inverse. Principal data and these additional coefficients form an injective
augmented key on W_N. The resulting identity
`coeff_A(F)=coeff_A(X)z+coeff_A(H)t`
keeps kernel freedom explicit. Existence of some finite A supplies neither a
prescribed cutoff nor a numerical rank certificate; both require their own proof.
For the unitary weight-zero actual-polar convention, VectorValuedModularFunctions §§2.2/3.2 separately use
an actual-exponent-zero vector to kill invariant constants. That vector is not an
arbitrary gauge's index-zero coefficient and is not a general-weight substitute.

If a proved bijective Λ is used instead, its kernel is zero and reconstruction
comes from P_Λ⁻¹. In the same diagonal basis write λ_i=Λ_i+ℓ_i with exact integers
ℓ_i. The conversion is `a^λ_i(n)=a^Λ_i(n+ℓ_i)`; the original lower bound becomes
`a^Λ_i(u)=0 for u<ℓ_i−N_i`. If ℓ_i−N_i>0, retain its extra nonnegative-index
zero conditions. Do not replace the original family by an unrestricted Λ-prefix
or assume trace equality makes Λ bijective. Identifying the specified preimage
generators remains stronger than the existential polynomial-basis headline.

Even fixed ρ and k do not give a uniform pole bound: for trivial ρ, k=0,
`J^m` for m≥0 are actual weak forms with leading term q^(−m), where
J is the native invariant q^(−1)+744+…. More generally multiplying a nonzero
actual weak form by J^m preserves ρ and k while increasing its cusp pole.
Thus rank, translation order, central compatibility and a fixed index constant
do not bound N_i. If the input class also varies a specified scalar parameter c,
weights, exponents or their integer lifts, admissible ranges and exact no-loss
transport need independent bounds. The index constant c(ρ,k) is fixed by ρ,k;
it is not an extra free parameter. No particular numerical ranges are inserted.

Finite complex coordinates are not a finite integer candidate set. Integrality
of Fourier coefficients does not make coordinates in an arbitrary complex basis
integral. An exact lattice/coordinate identification, integral-coordinate witnesses
and independently proved bounded ranges are needed before finite integer
enumeration; integrality alone leaves infinitely many integer vectors.

### 4.2 Qualified finite equality and degenerate coordinate cases

| Branch | Required qualified statement | Boundary |
| --- | --- | --- |
| Principal/augmented comparison | Both objects are actual members with the same data; use a proved bijective P_Λ or the proved kernel-separating coefficient map above, retaining their cutoffs and exact identities. | This route consumes its own injectivity theorem. It has no unconditional finite-prefix rule and does not require a new congruence hypothesis. |
| Native scalar finite-coefficient comparison | VectorValuedModularFunctions §§4.1–4.2 require actual holomorphy, full transformation laws, all-cusp growth, independent Γ(L)⊆kerρ, L>0, and all-cusp Δ^m pole clearing with k+12m≥0. | At the native strict width L use B=((k+12m)·index Γ(L)).toNat/12 and compare scalar Laurent indices −mL≤ℓ≤B−mL. Index, width and every cusp bound belong to that same subgroup. An infinity-only bound, finite image or finite T-order does not supply these inputs. |
| Exact ODE jet comparison | ModularCovariantDifferentialEquations Layer 4 requires two actual solutions of the exact analytic equation, regular-domain coefficients, a regular initial point and matching full initial jets. | A fitted operator, matching q-prefix or local slit-disc solution does not establish the equation, prescribed global representation or global modular membership. |
| Repeated translation eigenvalues | Keep a fixed eigenbasis and exact inverse/transport maps; allow mixing within an equal-eigenvalue block with its integer-lift coefficient transport. | Do not infer independence of scalar component functions from translation-eigenvalue multiplicities; retain exact component relations and effective value rank. Old component cutoffs require transport after mixing. Jordan blocks require their separate logarithmic carrier. |
| Zero coordinates / dimension zero | Zero components have all coefficients zero and no leading exponent; a zero compatible space has only the zero form and empty parameter indices. | No indicial-root test is applied to a zero component. A nonzero normalization in the zero space is inconsistent. |
| Linear value relations | Retain any exact component relations or the actual stable value subspace; choose bases of W_N, K and R_N, not a presumed basis of component functions. | Parameter counts are dim W_N and dim K, not ambient rank. ModularCovariantDifferentialEquations §§2.2/3.1 use the effective value rank for each nonzero function; no full-span assumption is added. |
| Reducible, direct-sum and tensor data | Retain every allowed reducible representation. A direct-sum identification must transport the exact value spaces, exponents, normalization and bounds; a tensor-product construction must retain the resulting weight, coefficient convolution and pole bounds. | Decomposition is not a new equivalence by default. A finite-list reduction through a decomposition requires both no-loss reconstruction and exact preservation of the independently specified allowed predicate. |

### 4.2a Direct finite equality for the unit-circle bounded space

Use exactly the actual full-group, integral-weight and complete-expansion
hypotheses of §2.1d, with fixed diagonal translation phases r_j in [0,1),
specified integer lifts g_j, and λ_j=r_j+g_j. Independently fix the component
gauge pole bounds N_j≥0 of W_N in §4.1. Thus every member has actual
coefficients a^λ_F,j(n)=0 for n<−N_j. Neither rank nor the translation
phases alone provides these N_j. Retain the same explicitly sufficient
physical-index cutoff L_S of §2.1d and define the finite complex-linear key

```
U_j=L_S−g_j−1,
E_N(F)=(a^λ_F,j(n))_(j,−N_j≤n≤U_j),
R_N^S=Σ_j max(0,L_S−g_j+N_j).
```

All interval endpoints are integers; an upper endpoint below −N_j gives
an empty interval, not a coordinate at zero. Its number of coordinates is
exactly max(0,U_j+N_j+1). The phase r_j is not rounded into that integer
index. For two actual F,G∈W_N with the same representation, weight, gauge
and pole bounds, equality of E_N kills every physical coefficient of F−G
at integer index ℓ<L_S: n=ℓ−g_j is either below −N_j, where both actual
coefficients vanish, or is in the compared interval. Section 2.1d then gives
F=G as functions on all of ℍ. Conversely equality of actual functions gives
equality of their exact coefficients. The resulting targets are

```
E_N(F)=E_N(G) ↔ F=G,
E_N injective,    dim_ℂ W_N≤R_N^S,    W_N≅range E_N.
```

Finite dimensionality follows from this injection into the finite coordinate
space; it is not an assumed finite kernel or index theorem. A basis of the
actual range and its unique actual preimages parameterizes W_N. The range
may be proper, and this statement supplies no algorithm to compute its
basis, no realization of arbitrary keys, no integral coordinate lattice,
and no finite integer candidate catalogue. Uniform input-dependent pole
bounds and all additional allowed predicates remain independent obligations.

This branch needs no congruence subgroup, all-cusp scalar pole clearing,
chosen bijective exponent, initial principal-part surjectivity, or free
ℂ[J] basis. It preserves the separate general non-unit-circle and scalar
Sturm branches. Equal finite fitted series without actual membership and
the complete-expansion hypotheses cannot consume this theorem. Repeated
translation eigenvalues, zero components and exact component relations are
allowed in the retained basis; the coordinate count is an upper bound,
not a claim of independent scalar components. Changing that basis still
requires the exact gauge and bound transports of §4.2/§4.4.

**Controls.** For trivial rank-one ρ, k=0, λ=0 and N=0, σ_k=1 and L_S=2;
the key includes coefficient zero, so the scalar constant is detected.
For the same representation and weight at λ=0, N=1,
the negative-index coordinate distinguishes J from a constant. If every
interval is empty, the cutoff proof forces W_N=0, rather than producing
an untested equality rule. Replacing U_j by L_S−g_j omits no needed data
but enlarges the key; replacing it by L_S−g_j−2 can lose the physical
index L_S−1 and is not justified by the vanishing statement.

*Needs:* §1.1 actual coefficient linearity, §4.1's fixed bounded space and
§2.1d's proved direct vanishing statement, then finite-dimensional linear
algebra. This is the displayed deduction from that cutoff, not a new theorem
attributed to Gannon. BoundedPrincipalParts.lean consumes the cutoff/key
theorem; the downstream collocation/candidate checker is not its supplier.

### 4.3 Providers, source qualification and dependency order

| Provider | Direct owner / exact source | Qualification |
| --- | --- | --- |
| Actual carrier, exact coefficient linearity and analytic separation | PrincipalPartsOfVectorValuedModularForms §1.1 / acceptance dictionary; VectorValuedModularFunctions §2.1 with QSeriesPartitionsAndMockModularForms §§8.1,8.4a | Actual-function and coefficient providers |
| Finite kernel for arbitrary λ; some chosen bijective Λ | PrincipalPartsOfVectorValuedModularForms §2.1, Gannon Theorem 3.2(a),(b) | Gannon gives a sketch referring to an in-preparation source |
| Specialized finite kernel | This roadmap §4.4 when Γ(n)⊆kerρ; §4.6 when a normal finite-index H≤kerρ is supplied | Existing native scalar Sturm key plus exact actual scalar/gauge/pole adapters; independent of the general index and chosen-bijectivity theorems |
| Direct bounded-space finite equality | This roadmap §4.2a, consuming §2.1d's unit-circle T cutoff | Actual full-group expansion and fixed gauge pole bounds; independent of congruence, initial surjectivity and the index formula |
| Q_N support adapter, bounded preimage/image/kernel sequence, actual lifts and parameter basis | This layer; native submodules/Finsupp/finite-dimensional linear algebra | Consumes finite kernel, not the explicit index formula or polynomial freeness |
| Finite positive-coefficient augmentation | This layer; analytic separation plus finite-dimensional kernel duality; Gannon 3.5 proof's coefficient-pivot argument gives source context | No explicit cutoff or numeric rank supplied |
| Actual chosen-bijective reconstruction | PrincipalPartsOfVectorValuedModularForms §§2.2–2.4, Gannon Theorem 3.3(a) and Proposition 3.1 | Normalized actual columns and the separate index/trace criterion retain their hypotheses |
| Scalar finite comparison and regular ODE comparison | VectorValuedModularFunctions §§4.1–4.2; ModularCovariantDifferentialEquations Layer 4 | Native Sturm / ordinary ODE suppliers do not discharge membership inputs |
| Uniform bounds and any integer lattice/finite box | Independently specified Allowed-input class and its exact transport | Not obtained from fixed ρ, finite rank or finite translation order |

DAG: actual carrier/coefficients + independent bounds → Q_N and W_N;
finite kernel (general §2.1, or the independently qualified specializations
of §§4.4/4.6) + finite Q_N → bounded parameterization; analytic coefficient
separation + finite kernel → augmentation. A chosen-bijective reconstruction is
an alternative after its own existence theorem, not a prerequisite of bounded
finite-dimensionality. Scalar-Sturm and exact-ODE comparison remain separate
qualified consumers. No finite-prefix, sample or integer-candidate result supplies
an upstream actual membership or uniform-bound theorem.

In the unit-circle T subcase, §2.1d plus fixed W_N pole bounds instead gives
§4.2a's direct injection and bounded-space parameterization. That route does
not pass through finite-kernel or chosen-bijectivity existence. Its analytic
and exact coefficient inputs retain their own proof gates.

*Source qualification:* Gannon2013 §3.2/Theorem 3.2(a),(b), equation (23), §3.3/Theorem 3.3(a), Definition 3.1, and Theorem 3.5's coefficient-pivot proof. The bounded preimage and augmentation implications above are conditional finite-dimensional linear algebra targets derived here; the finite kernel, actual coefficient dictionary and analytic separation remain independent obligations. No positive-tail or arithmetic classification theorem is attributed to those statements. Proposed implementation files are BoundedPrincipalParts.lean and AugmentedCoordinates.lean under the proposed principal-parts location; neither reimplements the actual carrier or general integer enumeration.

### 4.4 Bounded congruence spaces and the native finite Sturm key

Retain the actual full-group integral-weight carrier and exact coefficient
linearity of §1.1. Independently fix n≥1 with Γ(n)⊆kerρ, a translation
eigenbasis, real exponents λ_i with exp(2πiλ_i)=ρ(T)_ii, and exact integers
nλ_i. The latter follow from the kernel clause and exponential periodicity;
the adapter must prove that identity in the retained basis. Finite T order,
finite image or unitarity alone does not supply a congruence kernel. Integer
lifts are not restricted to [0,1), and the specified λ need not be bijective.

For fixed N_i≥0 use the actual linear space W_N of §4.1: its members have
convergent gauge expansions and a_i(ℓ)=0 for ℓ<−N_i. Choose one integer m≥1,
independent of F∈W_N, with m+λ_i−N_i≥0 for every i and K=k+12m>0. Fixed
finite λ, N and k permit such a choice; fixed ρ and n alone do not bound N.
The scalar discriminant has expansion Δ=q(1+O(q)) and is nonzero on ℍ.
In q_n=exp(2πiτ/n), Δ has order n and Δ^m has order mn. The exact coefficient
transport shows h_i(F)=Δ^m F_i is holomorphic and bounded at infinity: its
lowest possible q_n exponent is n(m+λ_i−N_i)≥0. This uses the locally
convergent actual expansion, not formal support or an approximate exponent.

The full-group transformation laws give h(F)|_K γ=ρ(γ)h(F) for every
γ∈SL₂(ℤ). A fixed finite matrix sends bounded components to bounded
components, so each cusp translate is bounded at infinity. Thus the same m
clears every Γ(n) cusp, without requiring ρ to be unitary. Component
holomorphy, scalar Γ(n) invariance and these all-cusp bounds identify every
h_i(F) with an actual weight-K scalar modular form on the native real image
of Γ(n). An infinity bound for a merely subgroup-automorphic function would
not give this conclusion. Individual existential pole clearing likewise does
not give a common linear map on the whole W_N.

Put I=[SL₂(ℤ):Γ(n)] and B=(K·I).toNat/12=floor(K·I/12). The exact native
strict width at infinity is n. Define the complex-linear key

`J_N(F)=(coeff_(q_n,j)(Δ^m F_i))_(i,0≤j≤B)`.

The endpoint B and the constant coefficient are included. Consume the existing
native `ModularForm.sturmCoeffsₗ` and `sturmCoeffsₗ_injective` on that same
subgroup and weight. Their bound is B; it is not multiplied by n or replaced
by a projective index. Equal keys give equal cleared scalar components;
pointwise nonvanishing of Δ then gives equality of the actual vector forms.
The resulting targets are

`J_N injective`, `dim_ℂ W_N≤d(B+1)`, and `W_N≅range J_N`.

The last range can be a proper subspace of the finite jet space. A basis of
that range and its unique actual preimages parameterize every W_N member;
arbitrary jets are not asserted realizable. Additional allowed predicates
remain conditions on those actual functions. Finite complex coordinates do
not supply an integral lattice or a finite integer catalogue.

Since P_λ includes every gauge index ℓ≤0, ker P_λ⊆W_0. Applying this route
with zero pole cutoffs proves the congruence-specialized finite-kernel theorem,
without consuming the general §2.1 index or existence theorem. It can supply
§4.1's bounded image/kernel sequence and parameterization in this subcase.
It does not supply a general noncongruence finite cokernel, obstruction
completeness, chosen bijective exponent or free ℂ[J] basis. Those targets and
their source limitations remain independent.

**Finite original-gauge comparison.**

The same key can be computed from exact finite original-gauge data. Put
L_i=nλ_i∈ℤ, U_i=floor((B−mn−L_i)/n), and
Δ^m=q^m Σ_(v≥0)D_m(v)q^v, with D_m(0)=1. For 0≤j≤B, the scalar q_n
coefficient of Δ^m F_i is zero if j−mn−L_i is not divisible by n. Otherwise
set t=(j−mn−L_i)/n and use the finite convolution

`coeff_(q_n,j)(Δ^m F_i)=Σ_(−N_i≤u≤t) a_i(u)D_m(t−u)`.

The fixed clearing bound makes every scalar F_i coefficient below −mn zero;
thus this is exactly the original Laurent comparison interval [−mn,B−mn]
from VectorValuedModularFunctions §4.2. For each i, only original gauge indices
−N_i≤u≤U_i are needed. Empty intervals and negative upper bounds stay in ℤ;
there is no conversion of a negative cutoff to zero. On the actual W_N,
equality of this direct finite gauge key is equivalent to equality of actual
functions, through the cleared native Sturm key and exact coefficient maps.
It does not assert that arbitrary coefficient keys have actual preimages.

**Exact basis/gauge transport.**

In this congruence specialization, for an invertible constant C, transport F'=CF and ρ'=CρC⁻¹. In specified
diagonal translation bases, C_ji≠0 requires equal translation eigenvalues;
compatible λ,λ' give exact integers b_ji=λ_i−λ'_j. The coefficient identity is

`a'_j(ℓ)=Σ_(C_ji≠0) C_ji a_i(ℓ−b_ji)`.

The transformed lower bound is L'_j=min_(C_ji≠0)(b_ji−N_i), which can be
positive. Retain those positive-index zero conditions. The inverse identity is
`a_i(ℓ)=Σ_((C⁻¹)_ij≠0) (C⁻¹)_ij a'_j(ℓ+b_ji)`; its integer b_ji is proved
on that inverse support too. Zero matrix entries across distinct phases do
not justify indexing an integer coefficient array at a noninteger shift.
The exact transported bounded space imposes the original cutoffs after C⁻¹.
The space defined only by the derived rowwise lower bounds L'_j can be larger,
but the same m clears that entire space: m+λ'_j+L'_j is the minimum of
m+λ_i−N_i over the corresponding nonzero row entries, and is nonnegative.
Clipping a positive L'_j to zero gives a still larger space and can require
larger m. Neither enlargement replaces the original family without an exact
no-loss statement. On the exact image Δ^m F'=C(Δ^m F), so the same-period
finite scalar key transports by C. Arbitrary C does not preserve an integral
lattice, reality, nonnegativity or additional allowed predicates; these
remain explicit pullbacks.

For trivial rank-two ρ,k=0, old λ=(0,0),N=(0,1), C=[[1,1],[0,1]] and
λ'=(-2,0), use coordinates 0,1. The derived lower bounds are (1,−1).
Inside the further clipped bounds (0,−1), the exact image requires both
`a'_0(0)=0` and `a'_0(1)=a'_1(−1)`. The first excludes (J²,0); the second
excludes (J,0), even though it satisfies that first zero condition. The
allowed old (0,J) maps to (J,J) and satisfies both. Original m=1 clears the
derived lower-bound space and exact image, but fails to clear ΔJ² in the
further clipped space. The zero compatible space has only its zero function
and empty keys; zero components impose no leading-root condition. Changing
representation basis is not automatically a permitted raw modular-data
relabeling or an allowed arithmetic equivalence.

**Controls.** For trivial ρ, n=1, k=0, λ=0, N=0 and m=1, F=1 gives h=Δ
and B=1: degree zero alone misses F, while the included degree-one coefficient
is 1. For n=1 or 2, Γ(n) contains −I; the kernel clause and odd k force the
actual space to be zero. This does not exclude odd weights at n≥3. Repeated
T eigenvalues, mixed ambient central signs, zero components and exact linear
relations retain their fixed-basis/value-subspace transport; the upper bound
d(B+1) is not an assertion of component independence or dimension equality.

**Suppliers and proof order.** VectorValuedModularFunctions §§4.1–4.2 supplies
the native scalar comparison conventions. Mathlib
`CongruenceSubgroup.strictWidthInfty_Gamma` in
`Mathlib/NumberTheory/ModularForms/Cusps.lean` supplies width n;
`ModularForm.discriminant_ne_zero`, `CuspForm.discriminant` and
`ModularForm.discriminant_qExpansion_coeff_one` in `Mathlib/NumberTheory/ModularForms/Discriminant.lean` supply
pointwise nonvanishing and the width-one leading term. TauCeti's
`Subgroup.card_quotient_mapGL_eq_index` in
`TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Basic.lean` transports
the SL₂ index to the native real-image subgroup. `TauCeti.exists_modularForm_coe_eq_iff`
in `TauCeti/NumberTheory/ModularForms/WeakForm.lean` converts actual weak membership and every-cusp boundedness;
`ModularForm.discriminant_slash` in `TauCeti/NumberTheory/ModularForms/MulDiscriminant.lean` and
`TauCeti.UpperHalfPlane.laurentQExpansion_pnat_mul`, `laurentQExpansion_mul`
and `laurentQExpansion_pow` in `TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.lean` supply the exact
same-period discriminant transport. The scalar key and its injectivity are
in `TauCeti/NumberTheory/ModularForms/SturmBound.lean`.

DAG: exact actual carrier/gauge + independent kernel and uniform pole bounds
→ fixed-m clearing and every-cusp scalar membership → existing native Sturm
key → bounded dimension and proper-image parameters → specialized finite
principal kernel and §4.1's image/kernel coordinates. The local coefficient,
scalar-bundling and linear-map compositions must be proved.
VectorValuedModularFunctions' headline `compare_via_scalar_sturm` is not a supplier. Proposed
BoundedCongruence.lean adds this specialization and consumes the existing
scalar theorems; it does not recreate Sturm or the automorphic carrier.

### 4.5 Actual scalar realization by finite covariance conditions

Retain §4.4's exact positive n, full representation ρ, independently proved
Γ(n) kernel, fixed diagonal-T gauge, cutoffs N_i and common m. Put
K=k+12m, L_i=nλ_i, s_i=mn+L_i−nN_i≥0 and B=floor(KI/12).
Start with an actual tuple h_i in M=ModularForm_K Γ(n), with its strict-width
q_n coefficients c_i(j). Proposed finite jets alone are not members of M.

Normality of Γ(n) makes h|_K S and h|_K T actual tuples in the same M.
For g=S,T impose, for every i and 0≤j≤B,
`coeff_j((h|_K g−ρ(g)h)_i)=0`.
The native scalar Sturm theorem gives both actual covariance identities.
Right slash satisfies `(h|γ)|δ=h|(γδ)` and commutes with constant matrices;
the given homomorphism ρ then propagates covariance to products and inverses.
Full SL₂(ℤ) generation by S,T supplies the law at every γ, including −I.
Arbitrary S/T matrices or merely projective generation would not suffice.

Also impose `c_i(j)=0` for `0≤j<min(s_i,B+1)`. If s_i≤B, this tests the
entire required low interval. If s_i>B, it tests every Sturm coordinate
0,…,B and forces h_i=0, so all further low coefficients vanish as well.
Thus the shortened finite condition is equivalent to vanishing below s_i;
it does not discard an unproved tail condition. Global T covariance forces
the exact residue support j≡L_i mod n, using the actual coefficient/phase
dictionary rather than numerical phase tolerance.

Define F=Δ^(−m)h. Pointwise nonvanishing of Δ gives holomorphy and inverse
linear maps with multiplication by Δ^m. Its full scalar transformation law
gives weight-k covariance. The exact q_n order mn of Δ^m, its leading unit
and the residue support give the convergent original-gauge expansion with
`a_i(ℓ)=0` for ℓ<−N_i. Native negative discriminant powers and weak-form
multiplication provide all-cusp exponential growth; the gauge, quotient and
bundled actual-vector adapters must still be proved. Conversely every F∈W_N
gives an actual h=Δ^mF satisfying these tests by §4.4. Consequently the
tested actual scalar subspace is exactly the cleared image of W_N.

A complete actual basis f_a of M turns these tests into a finite homogeneous
complex-linear system. Write h_i=Σ_a D_ai f_a and
`f_a|γ=Σ_b (A_γ)_ba f_b`. These column-coordinate matrices obey
`A_(γδ)=A_δ A_γ`, an anti-action. Covariance is
`A_γ D=Dρ(γ)^T`; with Y_ja=coeff_j(f_a), its finite tests are
`Y(A_g D−Dρ(g)^T)=0` for g=S,T, together with the stated low-coordinate
zeros in YD. The solution space, interpreted through the complete actual
basis and Δ^(−m), parameterizes all of W_N. An abstract basis from finite
dimensionality does not supply effective or arithmetic basis coefficients,
an integral lattice, or realizability of arbitrary jets. Additional allowed
predicates remain pullbacks on the actual F.

For n=1, trivial ρ,k=0,λ=0,N=0,m=1, h=Δ passes and gives F=1; h=ΔJ
satisfies covariance but fails the low constant-coefficient condition.
With λ=1 instead, s=2>B=1: testing degrees 0 and 1 forces h=0. Repeated
T eigenvalues, component relations, an empty scalar basis and odd-weight
zero spaces retain the branches of §4.4.

Suppliers: Mathlib `CongruenceSubgroup.Gamma_normal`,
`SpecialLinearGroup.SL2Z_generators`, `SlashAction.slash_mul` and
`Module.finBasis`; TauCeti `IsWeakForm.slash_of_normal`,
`exists_modularForm_coe_eq_iff`, `isWeakForm_discriminant_zpow`, and §4.4's
native Sturm/width/index/discriminant interfaces. Same-group bundled slash,
finite covariance propagation, phase/gauge support and the actual linear
equivalence are assembly obligations, not existing acceptance proofs.
The DAG is actual scalar membership plus normality → finite Sturm covariance
→ full law and supported cutoffs → actual Δ^(−m) realization; a complete
actual scalar basis then gives the finite linear presentation. This branch
does not consume the general finite-kernel theorem of §2.1 or a fitted
modular linear differential equation to prove existence.

### 4.6 Internal finite-index kernels and the actual bounded space

The full modular group remains the domain of the actual F and representation
ρ. An auxiliary subgroup used to clear poles and compare scalar components
need not be a principal congruence subgroup. Independently give a finite-index
normal H≤SL₂(ℤ) with H≤kerρ. In particular, finite image of the actual ρ
supplies finite index of H=kerρ via SL₂(ℤ)/kerρ≃imρ. Finite order of ρ(T) alone
supplies neither finite image nor a congruence kernel. No general representation
or chosen exponent in Layers 1–3 is silently restricted to this branch.

Use the positive integer strict cusp width w of the real image of H; identify
it with the least positive w with T^w∈H. This is a strict period, even when
−I is absent from H. In a fixed diagonal translation basis require real λ_i
with exp(2πiλ_i)=ρ(T)_ii. Kernel triviality gives wλ_i∈ℤ. For the same
independently bounded W_N of §4.1 choose one uniform natural m≥1 such that
m+λ_i−N_i≥0 for every component and K=k+12m>0. The actual tuple
h_i=Δ^m F_i has convergent q_w coefficients and is bounded at infinity.
Full-group covariance transports this bound to every cusp. H acts trivially,
so each h_i is an actual scalar ModularForm_K on H, with its function equality
retained. The subgroup/kernel/width and actual bundling adapters must be proved.

Put I=[SL₂(ℤ):H] and B=floor(KI/12). The existing general finite-index
`ModularForm.sturmCoeffsₗ` supplies a linear key recording q_w coefficients
0,…,B in each component. Its injectivity and Δ's pointwise nonvanishing
make the key on W_N injective; hence dim W_N≤d(B+1). Equality in this bounded
actual space is equivalent to equality of the finite key. For H=kerρ one may
identify I with the finite cardinality of imρ; a computed bound or enumeration
requires its own exact group/image data. Neither rank nor the order of ρ(T) determines I.

Normality of H keeps actual scalar S/T slash residuals on the same subgroup.
Thus the finite covariance tests of §4.5 apply using this general Sturm key.
For s_i=w(m+λ_i−N_i)∈ℕ, the low-zero tests are j<min(s_i,B+1): when s_i>B,
the complete key forces h_i=0; otherwise every required low coefficient is
included. T covariance fixes the residue class wλ_i modulo w. The exact
Δ^-m function/gauge inverse then yields the bounded actual F. All other
coefficient identities, all-cusp growth, central-compatible zero branches and
complete-basis column anti-action of §4.5 remain required. No extra factor w
multiplies B, and no automatic odd-weight exclusion is made when −I∉H.

This also supplies the specialized finite ker P_λ by zero gauge pole bounds,
and can feed §4.1's actual image/kernel coordinates without the general finite-kernel theorem of §2.1. It does
not prove an arbitrary principal datum realizable, a general index/cokernel or
obstruction formula, or a finite integer catalogue. Pole bounds, arithmetic
lattices, exact basis computations and additional predicates stay independent.
The Γ(n) formulas of §4.4 remain a computable special case; no congruence kernel
is deduced from finite image. Normalizer, width, gauge and linear-map compositions
are source-qualified implementation obligations.

*Needs:* §§1.1, 4.1, 4.5; `ModularForm.sturm_bound_finiteIndex_SL2Z`,
`sturmCoeffsₗ_injective` and `TauCeti.finiteDimensional_modularForm_finiteIndex`
in TauCeti/NumberTheory/ModularForms/SturmBound.lean; actual scalar conversion
`TauCeti.exists_modularForm_coe_eq_iff` in TauCeti/NumberTheory/ModularForms/WeakForm.lean;
finite-index kernel/image and strict-width dictionaries, exact discriminant
clearing and existing actual gauge coefficients. Existing general Sturm and
scalar carriers are consumed rather than reconstructed.

### 4.6a Finite-image weight-zero comparison from strict actual-exponent polar data

Fix a finite-dimensional complex representation ρ with finite image, and
weight-zero actual functions F,G in the same fixed translation basis and
exponent/width convention. Work on the even effective carrier ρ(−I)=I, or
supply the exact transport to it. Require holomorphy on ℍ, full-group
covariance and actual meromorphy at the cusps. Suppose every coefficient
with negative actual exponent agrees. Here the physical frequency is this
same actual exponent n+λ_j (divided by the fixed positive cusp width); its
sign defines the complete strict polar part, not the gauge-label band n≤0
of P_λ.

Consume VectorValuedModularFunctions §1.3 for the invariant positive-definite
Hermitian form from finite image, and specialize its §§3.1–3.2 to the full
modular group. Its one cusp class and the full covariance law carry the
pole-free difference at infinity to every cusp. The exact actual-exponent
Laurent dictionary identifies absence of negative exponents with the
supplier's all-cusp boundedness hypothesis. The resulting comparison gives
F−G=v with v∈V^ρ. Conversely every invariant constant has empty strict
polar part, so this strict polar map's kernel is V^ρ in the present branch.
The invariant-constant theorem retains its existing owner; the new work
here is this actual-function/strict-polar/gauge dictionary and its consumers.

An independently fixed constant normalization or an injective evaluation on
V^ρ gives equality of the actual functions. Without it, all positive-actual-
exponent coefficients still agree, while the constant may differ. Prove
that a constant has zero coefficients at nonzero actual exponents; physical
zero need not be gauge label zero. Repeated T eigenvalues and invariant
summands are retained. This does not replace §§1.1,2.1's inclusive chosen-
gauge kernel, prove surjectivity, or change the general-weight targets.

As an alternative to the invariant-Hermitian supplier, retain §4.6's
H=kerρ of finite index and descend each coordinate of F−G. Use
FuchsianOrbifolds §1.5 for elliptic descent without a freeness assumption,
§3.5 for the bounded cusp extension, §§4.1–4.3 for the compact connected
quotient and its complex atlas, and §5.4 for extension to the compactification.
FuchsianOrbifolds §6.1 supplies the cofinite effective level-one group.
After the actual effective-image and finite-index dictionary, its subgroup
is cofinite by `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex`; this branch is not
restricted to congruence subgroups. The descended holomorphic coordinates
are constant by `MDifferentiable.exists_eq_const_of_compactSpace` in
Mathlib/Geometry/Manifold/Complex.lean, and full covariance gives v∈V^ρ.
This is an alternative comparison route, not another owner of the same
invariant-constant theorem. All actual quotient, Laurent and function maps
must be matched before consuming the geometric and scalar suppliers.

For comparison with an independently constructed Rademacher combination R,
first prove R is an actual holomorphic weight-zero modular function for the
same ρ, meromorphic at the cusps and with the same strict polar data. Only
then apply the preceding specialization to identify every positive-actual-
exponent coefficient with that of F. Complete function equality additionally
requires the invariant constant normalization. An automorphic integral with
a nonzero shadow fails the modular-function hypothesis; existence of F alone
does not prove the obstruction pairing or shadow vanishing. Whalen
arXiv:1406.0571v2 Definition 3 and Theorem 1 are subject to this qualification.
Dual obstructions, existence, effective zeta bounds, all-index arithmetic,
enumeration and realization predicates remain independent.

*Needs:* VectorValuedModularFunctions §§1.3,3.1–3.2; §§1.1,4.6's exact
finite-index kernel and actual coefficient/gauge transport. The alternative
route consumes FuchsianOrbifolds §§1.5,3.5,4.1–4.3,5.4,6.1 and the named
cofiniteness/compact constancy suppliers. These owners retain their general
constructions and invariant-constant theorem. This roadmap owns the strict
actual-exponent versus inclusive-gauge dictionary and the stated same-function
Rademacher comparison under its explicit modularity and normalization inputs.

## Dependency DAG and implementation files

Proposed implementation namespace: `TauCeti.PrincipalPartsOfVectorValuedModularForms`.
The following proposed modules would live under
`TauCeti/NumberTheory/ModularForms/PrincipalParts/`; their names designate
planned files, not existing modules:

| Proposed module | Targets | Direct predecessors |
| --- | --- | --- |
| `Basic.lean` | gauge principal parts, cutoffs, shifted kernel | QSeries carrier/Vector integral specialization and central compatibility/Laurent coordinates |
| `Existence.lean` | special RH, Levelt, pullback and fixed-basis normalization; §1.2e's unit-circle alternative and §1.2f's owned general-complex-T meromorphic B/common-certainty and weak Θ constructions | `Basic`, specialized analytic existence/elliptic pole clearing; the alternative uses ModularCovariantDifferentialEquations §3.6 and scalar-J/gauge adapters instead of the special RH frame; §1.2f constructs the associated bundle, weak B and common certainty using ComplexComparisonPartII C5.6/C1.9(ii) or the Röhrl route, then proves finite all-orbit clearing and actual gauge/cusp comparisons |
| `IndexBasic.lean` | finite kernel/cokernel, §2.1b's exact one-entry gauge sequence and §2.1c's terminating chosen-exponent construction | `Basic`, `Existence`, high-decay adapter/ModularCovariantDifferentialEquations §§2.2, 3.1 (actual value span and Wronskian); actual scalar-J closure and Laurent coefficient separation |
| `BoundedFiniteIndex.lean` | §4.6 internal normal finite-index kernel, fixed-m actual Sturm key and scalar realization | `Basic`, exact kernel/index/strict-width and actual gauge/pole adapters, existing scalar weak-form/discriminant/Sturm suppliers; no `IndexBasic` |
| `BoundedCongruence.lean` | §§4.4–4.5 fixed-m Sturm/gauge keys, exact basis/cutoff transport, finite scalar covariance and actual realization, bounded dimension and specialized finite kernel | `Basic`, exact actual gauge/kernel/pole adapters, existing scalar weak-form/discriminant/Sturm/normality and full SL₂ generation suppliers; no `IndexBasic` |
| `StrictPolarComparison.lean` | §4.6a strict actual-exponent/gauge dictionary and Rademacher comparison | `Basic`, VectorValuedModularFunctions §§1.3,3.1–3.2; alternative finite-index descent uses `BoundedFiniteIndex` and the named geometric/scalar suppliers |
| `BoundedPrincipalParts.lean` | finite principal support, bounded preimage/image/kernel sequence and actual parameterization | `IndexBasic` finite kernel or the `BoundedCongruence`/`BoundedFiniteIndex` specialized kernel, `Basic`, finite-dimensional submodule algebra |
| `AugmentedCoordinates.lean` | finite positive-coefficient kernel separation and injective augmented coordinates | `BoundedPrincipalParts`, `Basic`, actual coefficient separation and kernel duality |
| `IndexFormula.lean` | explicit c and trace/index formula | `IndexBasic`, `Reconstruction` basic free-basis theorem, elliptic multiplicity computation |
| `Reconstruction.lean` | basis and C[J]-freeness | `IndexBasic`, scalar J, determinant algebra |
| `ActualColumnCriterion.lean` | normalized actual-column plus trace criterion | `Reconstruction`, `IndexFormula` |
| `ChangeExponent.lean` | finite matrix and kernel/cokernel identifications | `Reconstruction`, finite complex linear algebra |
| `Recurrence.lean` | right-matrix coefficient transport, resonance and conditional actual validation | `Reconstruction`, `ActualColumnCriterion`, native scalar derivative/series; stated analytic validation obligations |
| `Obstruction.lean` | bilinear pairing, duality, realizability, cusp specialization | `IndexFormula`, `Reconstruction`, scalar weight-two vanishing and dual local orders |

`IndexBasic → Reconstruction → IndexFormula → ActualColumnCriterion`
is the proof order. In particular the existence of a bijective exponent
does not use the explicit c formula; the free basis may be used to compute
it. There is no dependency from these modules to the obstruction theorem.
Obstruction uses the completed formula. The construction of a chosen exponent
precedes the finite matrix test and does not depend on that test. This general
existence/index/reconstruction branch has no dependency on unitary weight-zero
uniqueness, harmonic Maass surjectivity, congruence kernels or minimal scalar
differential operators. The separate `BoundedCongruence` specialization in §4.4
requires its independently proved congruence kernel. The `BoundedFiniteIndex`
branch in §4.6 instead requires an independently proved normal finite-index
subgroup inside the actual kernel, without a congruence-kernel conclusion.

The optional §1.2e branch has the one-way edge
`ModularCovariantDifferentialEquations §3.6 → Existence initial surjectivity`.
The frame supplier does not consume this roadmap's initial surjectivity,
bijective exponent, index formula or reconstruction. The original general
RH branch remains available independently, including outside unit-circle T.


The optional §1.2f branch has the one-way edges
`ComplexComparisonPartII C5.6/C1.9(ii) (or Röhrl realization) → §1.2f owned weak meromorphic B/common certainty → Existence weak Θ`
and `Existence weak Θ → §1.2d scalar-J normalization`.
The exact scalar/elliptic/cusp adapters are shared existing targets, not
consumers of the special strong-RH realization. Neither the owned weak-frame construction
nor those adapters use this roadmap's surjectivity, index or free basis.
The strong-RH/no-apparent-pole target stays independently owned by §1.2a.

The recurrence branch follows the established free-basis/actual-column
interfaces. Neither `IndexBasic` nor `IndexFormula` uses a formally fitted
recurrence to establish its own existence theorem. Analytic validation may
invoke the existing actual-column criterion; it never supplies that criterion
with a finite prefix in place of actual modular columns.

## Examples and controls

For trivial rank two at k=0, choose Λ=(0,0). Then M!=C[J]² and Ξ=I. At
λ=(1,-1), `Trλ=c=0`, but ker P_λ is the second component's constants and the
cokernel is represented by the first component's missing constant principal
part. They both have dimension one. Thus p=(1,0) is not realizable, while the
zero principal part has multiple solutions. The finite change matrix has one
row `(1,1)`, one column `(2,0)` (coordinates numbered from 1 for this example),
and entry zero. This is an actual square singular matrix, not a floating-point
rank phenomenon. The dual obstruction form is the first coordinate's nonzero
weight-two form `-D J` with leading term q⁻¹; the constant-term pairing with p
is nonzero. The scalar normalized derivative D is `q d/dq` in this example.

For a supplied bijective Λ, arbitrary finite p is realized by the finite
linear combination of X(j;n) corresponding to its coefficients, uniquely.
At a nonbijective λ, neither trace equality nor testing only an incomplete
subset of the dual space supplies that conclusion. Reindexing λ without
reindexing the principal-part coefficients must fail the transport check.

## Scope and existing owners

[QSeriesPartitionsAndMockModularForms](../QSeriesPartitionsAndMockModularForms/README.md)
§§8.1, 8.4a owns the general multiplier,
metaplectic and logarithmic cusp carrier. Its §8.6 owns Weil-representation
harmonic preimages, xi exact sequences, cusp primitives and descent, using
ModularForms 10B and ComplexKahlerGeometry K2/K5b.1 for bundle
Dolbeault/Riemann–Roch/Serre duality and high twists. This roadmap adds the
full-group holomorphic exponent-dependent principal-part/index/reconstruction
and explicit constant-term obstruction; it does not re-own those generic
bundle results or a general xi-surjectivity theorem.

[ModularFormsPartII](../ModularFormsPartII/README.md)
§§7.7–7.8 owns continuation spaces and minimal scalar
operators; none is reconstructed here. [VectorValuedModularFunctions §3.2](../VectorValuedModularFunctions/README.md)
owns all-cusp polar-plus-zero uniqueness for unitary weight-zero forms using
a local maximum argument. Section 4.6a consumes its §§1.3,3.1–3.2 in the
full-group finite-image specialization; only the strict actual-exponent/gauge
dictionary and the stated Rademacher consumer are new here.
Its congruence-kernel coefficient comparison remains independent. Section 4.6
here uses an internal finite-index kernel for functions and representations
whose domain is still the full modular group. Actual automorphy on general
finite-index subgroup domains, other genus-zero groups, nondiagonal T and general
complex weights remains outside this roadmap and needs separate explicit
source/hypothesis extensions. A statement on the full modular group does not establish those cases.

## Exact supplier contracts

**Qualified finite comparisons.** VectorValuedModularFunctions §2.1 supplies
actual coefficient uniqueness and §§4.1–4.2 the separately qualified
finite-comparison routes. Layer 4 retains their actual membership, exact
coefficient transport and all-cusp pole-clearing hypotheses; each scalar
Sturm branch additionally retains its specified congruence or finite-index
kernel hypotheses;
finite principal data do not supply those hypotheses. ModularCovariantDifferentialEquations
§§2.2, 3.1 supplies the actual value-span/Wronskian interfaces, and its Layer 4
the regular-ODE comparison route with exact common coefficients and complete
initial jets. Singular points and missing initial data require separate
adapters; a fitted recurrence is not an actual-solution provider.

**Period coefficient bound.** CertifiedFourierApproximation §1.1 supplies
the Fourier coefficient bound from a pointwise bound on an unshifted period.
Section 2.1d here proves its centered-period [−1/2,1/2] and real-gauge
exp(−2πi r_j x) transport; that adapter is not attributed to §1.1.

**Compatible-weight weak frame.** ModularCovariantDifferentialEquations
§3.6 supplies actual weakly holomorphic weight-k columns with determinant
not identically zero, under semisimple unit-circle ρ(T) and
ρ(-I)=(-1)^k I. Section 1.2e consumes this frame for local Laurent inversion
and scalar-J matching.

**Scalar full-group invariant.** `TauCeti.ModularForm.j` and its invariance, holomorphy and Laurent-expansion declarations in `TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean` supply the scalar J used here. In the width-one coordinate it has order −1, leading coefficient 1 and constant coefficient 744 (`meromorphicOrderAt_cuspFunction_j`, `laurentQExpansion_j_coeff_neg_one`, `laurentQExpansion_j_coeff_zero`), with a convergent expansion (`hasSum_j_sub_inv_qParam`). Set `J=j`; the `J−984` in §2.5 uses precisely this normalization.

**Scalar derivative.** `Derivative.normalizedDerivOfComplex` and `Derivative.serreDerivative` in `Mathlib/NumberTheory/ModularForms/Derivative.lean` supply `D=(2πi)⁻¹d/dτ` and `∂_k=D−(k/12)E₂`. `Derivative.serreDerivative_slash_equivariant` supplies integral-weight covariance for holomorphic scalar functions. Applying it entrywise and preserving weakly holomorphic cusp growth are adapters in §2.5; the bounded `serreDerivativeMF` is not a replacement for them.

**Quotient charts.** FuchsianOrbifolds §§1.1–1.5 supplies the elliptic invariant-disc coordinates and descent; §§3.3–3.5 supplies the width-normalized cusp q-chart and its extension criterion; §§4.1–4.3 supplies the compactified quotient and compact Riemann-surface atlas. Its §§6.1–6.4 specializes these to the full modular group, with one cusp and elliptic stabilizer orders 2 and 3. These contracts supply the charts in which the pole-clearing and differential-descent adapters are proved here.

**Residues.** ModularForms §10B supplies meromorphic differentials on a nonempty connected compact Riemann surface and the residue theorem. Section 3.1 here proves that a scalar weight-two full-group weak form descends holomorphically through the elliptic charts and has cusp residue equal to its constant coefficient divided by `2πi`; the one-cusp residue theorem then gives zero constant coefficient. This scalar adapter precedes the vector obstruction theorem. Neither generic line-bundle Serre duality nor vector obstruction is needed to prove it.

**Logarithmic extension.** ComplexComparisonPartII §C5.6 supplies
`CanonicalLogExtension`, its retained horizontal local system and residue-strip
convention, together with the regular-singular comparison contract. Section
1.2a consumes this extension on P¹\{0,1,∞}; its special global
trivialization and apparent-pole removal remain targets here. Section 1.2f
uses C5.6 and C1.9(ii)'s projective coherent GAGA to construct the
associated logarithmic bundle and its generic rational frame, with actual
left-deck/common-certainty comparisons owned by 1.2f. Section 2.1 owns
the prescribed lattice and actual section/finite-jet dictionary, consumes
C1.6's Cartan–Serre finite coherent cohomology, and uses C1.9(ii)
for algebraic/analytic cohomology comparison when E is algebraic.
These geometric contracts are named providers, not completed native proofs.

**Carrier and central restriction.** QSeriesPartitionsAndMockModularForms
§§8.1, 8.4a and VectorValuedModularFunctions §§1.1–1.2 own the general
actual-function carrier, Laurent coordinates and actual-value central
compatibility. The local `NativeWeak` predicate in `Suggested.lean` is the
integral-weight dictionary: component holomorphy, the full-group weight-k
matrix covariance law, and a componentwise exponential bound on each vertical
strip above any positive height. These are the conditions of
ModularFormsPartII §7.3 without its central-sign clause. The predicate has no
separate central-sign or semisimplicity condition. The headlines assume
`ρ(-I)=(-1)^k I` for every integral k; an `Exponent` identifies ρ(T) with a
diagonal matrix. This local dictionary neither changes the general carrier's
ownership nor requires importing another roadmap's acceptance module.

The linear-algebra interfaces quantify an actual weak-form submodule W and
its exact membership equivalence with `NativeWeak`. A principal-part linear
map P is identified with the inclusive gauge coefficients by
`ExactPrincipalMap`; its linearity and existence are targets, rather than
admitted fields of a definition. The dual submodule has exact membership in
the weight-(2-k) contragredient weak forms with no negative coefficients in
the -λ gauge. It is not replaced by the span of that set. Formal Laurent
support bounded below makes `principalPart` finitely supported; identifying
that formal Laurent series with the expansion of the actual function retains
the analytic hypotheses in §1.1.

Gannon's wider complex-weight and half-integral multiplier results are outside
this integral-weight implementation scope; the metaplectic carrier alone
does not prove those wider principal-part results.

## References and source qualification

- Daniel Whalen, *Vector-valued Rademacher sums and automorphic integrals*,
  [arXiv:1406.0571v2](https://arxiv.org/abs/1406.0571v2), Definition 3 and
  Theorem 1. The automorphic-integral/shadow conclusion is not by itself an
  ordinary modular-function theorem; §4.6a requires the exact modularity,
  polar-data and invariant-constant inputs separately.
- Knopp–Mason, *Logarithmic vector-valued modular forms*,
  [arXiv:0910.3976v1](https://arxiv.org/abs/0910.3976v1), §3.4,
  Theorems 3.11 and 3.13. The high-weight existence theorem assumes
  ρ(S²)=±I and unit-modulus eigenvalues of ρ(T); §1.2e consumes it in
  its semisimple, compatible-weight subcase. Theorem 3.13 is the separate
  free-module result and is not the frame input.
- Candelori–Franc, *Vector valued modular forms and the modular orbifold of
  elliptic curves*, [arXiv:1506.09192v2](https://arxiv.org/abs/1506.09192v2),
  Propositions 3.2–3.3, Theorem 3.4, Definition 3.8, Theorem 4.7,
  Theorem 5.5(i) and Remark 5.6. Section 2.2a retains valid central-adapted
  fixed-L bundle gluing and proves the localization/weight-extraction adapters.

- Terry Gannon, *The theory of vector-valued modular forms for the modular
  group*, [arXiv:1310.4458](https://arxiv.org/abs/1310.4458), Definition 2.1
  (p. 5), Definition 3.1/equation (40) (p. 17); Theorems 3.1–3.3 and Proposition
  3.1 (pp. 9–15); Proposition 3.4 and Theorem 3.5 (pp. 21–23).
  The correction on p. 11 explicitly rejects trace-only bijectivity. Proofs of 3.2/3.3 are labeled
  sketches and refer to [6], listed as “in preparation” in that PDF. The
  roadmap targets require complete proofs despite that source
  limitation. The proof of 3.5 is displayed, but relies on the earlier
  existence/index/dual matrix results, which must be established before
  this conclusion is used.
- P. Bantay and T. Gannon, *Vector-valued modular functions for the modular
  group and the hypergeometric equation*,
  [arXiv:0705.2467](https://arxiv.org/abs/0705.2467). This is Gannon's [5],
  whose restricted reconstruction
  results are prior work; use the 2013 correction of trace sufficiency.
- A. A. Bolibrukh, *The Riemann–Hilbert problem* (1990),
  [official MathNet record rm4714](https://www.mathnet.ru/eng/rm4714),
  [DOI 10.1070/RM1990v045n02ABEH002350](https://doi.org/10.1070/RM1990v045n02ABEH002350).
  Section 1.1, printed pp. 4–6, gives the diagonalizable-monodromy
  sufficient condition. The general Plemelj argument has a gap at the
  final Fuchsian reduction; the special case invokes [9], V. I. Arnol’d
  and Yu. S. Il’yashenko, *Ordinary differential equations*, VINITI,
  1985. This final reduction remains an analytic proof dependency.
  The arbitrary-three-point Theorem 2, printed p. 3, is rank-three only
  and is not the all-rank input here.
- Helmut Röhrl, *Das Riemann-Hilbertsche Problem der Theorie der linearen
  Differentialgleichungen*, Math. Ann. 133 (1957), 1–25,
  [DOI 10.1007/BF01343983](https://doi.org/10.1007/BF01343983),
  §§1–4 and Theorem I; *Druckfehlerberichtigung*, same volume, p. 472,
  [DOI 10.1007/BF01343759](https://doi.org/10.1007/BF01343759).
  The erratum replaces the p. 5 vector η by the matrix B in lines 20
  and 25, and line 30's solution-space element by an integral matrix.
  Section 1.2f retains the common matrix certainty gauge and the source's
  weak meromorphic realization, separately from strong RH and apparent-
  pole removal. The original analytic Runge, bundle and gluing inputs
  remain proof dependencies of this source route.

- Röhrl [30], Bolibruch [7], Kimura [16] and Levelt [20], as cited in
  Gannon pp. 9–10, retain their external analytic existence/local-normal-form
  proof obligations. The available UCSB Röhrl text is a translation marked
  subject to correction; its meromorphic realization does not alone establish
  an everywhere invertible frame with no apparent pole. The Levelt theorem and relevant
  Arnol’d–Il’yashenko reduction remain explicit analytic proof inputs. In
  particular, §1.2b's semisimple log-free local factorization and §1.2d's retained
  diagonal-T cusp normalization remain distinct proof targets.
- The existing main-roadmap contracts named in Scope provide the automorphic
  and Laurent vocabulary, while Mathlib finite-dimensional linear maps,
  quotients, polynomial modules, matrices and Laurent series provide the
  algebraic vocabulary. Each implementation must prove the stated adapters
  and consume the suppliers under their exact hypotheses.

Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap
work; Codex; and the public mathematical sources cited above.
