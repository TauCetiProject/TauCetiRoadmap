# Roadmap: principal parts of vector-valued modular forms

**Summary.** Build exponent-dependent principal-part maps for full-group,
integral-weight weakly holomorphic vector-valued modular forms: finite kernel
and cokernel, their index and the precise dual obstruction; existence and choice
of bijective exponents; and reconstruction from a chosen bijective exponent.
The resulting library separates existence of a weakly holomorphic form from
uniqueness, trace constraints from bijectivity, and genuine holomorphic column
matrices from finite formal coefficient data.

## Conventions

Let `d > 0`, `V = Fin d → ℂ`, `k : ℤ`, and let
`ρ : SL₂(ℤ) → GL(V)` be a representation with `ρ(-I)=(-1)^k I`.
For an ambient representation with mixed central signs, first restrict to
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

### 1.2 A full-rank weakly holomorphic column matrix

Prove existence of an exponent η and an actual d-by-d matrix Φ whose columns
lie in `M!_k(ρ)`, with `Φ=q^η A(q)` and A holomorphic and invertible near q=0.
This is the full-group integral specialization of Gannon Theorem 3.1, pp.9–10.
It is an implementation target here, not an assumed matrix emitted by a solver.

The source route twists the integral weight to weight zero, realizes the
resulting monodromy by a Fuchsian system on the three-punctured sphere, uses
local normal forms, pulls back to the upper half-plane and clears elliptic
poles. The order-2/3 elliptic monodromies permit removal of the apparent
singularity in the cited Riemann–Hilbert argument. Verify the resulting actual
columns' modularity, elliptic holomorphy and cusp growth, as well as A's
invertibility. No claim is made that det Φ is nonzero at every point of H.

The analytic existence argument is a required proof obligation. Its public
source cites Röhrl [30], Bolibruch [7,8], Kimura [16] and Levelt [20]; those
external proofs have not been independently read for this roadmap. The
implementation must prove the needed specialized existence step here, using
fully checked statements if it imports those results; it must not treat an
unread citation as an available Tau Ceti declaration. This target does not
introduce a general Riemann–Hilbert, bundle or ordinary-ODE library.

*Needs:* §1.1; full-group cusp/elliptic charts and scalar pole-clearing tools;
the specialized analytic existence proof just specified. These are proof
obligations, not a claim of an existing native Riemann–Hilbert theorem.

**Checks.** For trivial ρ and k=0 take Φ=I and η=0. An invertible formal leading
coefficient alone does not supply an actual modular column matrix. Elliptic
poles must be cleared before columns count as weakly holomorphic forms.

## Layer 2: index, chosen exponents and reconstruction

### 2.1 Finite kernel/cokernel and index

Prove that `ker P_λ` and `PP / range P_λ` are finite dimensional, and

```
dim ker P_λ - dim coker P_λ = -Tr λ + c(ρ,k).
```

This is Gannon Theorem 3.2(a), p.11. Also prove existence of an exponent Λ for
which `P_Λ` is a complex-linear isomorphism (Theorem 3.2(b)). Export a structure
containing the chosen Λ and the isomorphism, rather than defining a global
“canonical exponent” without a specified choice.

*Route:* a sufficiently high real part of an exponent gives injectivity;
finite integer gauge changes bound every kernel. §1.2 yields a surjective
principal-part map at an initial exponent. Increase a suitable entry by one
at each step to remove a kernel vector while retaining surjectivity; the
finite kernel dimension ensures termination. Gauge changes give the trace
change of the index. Compute c from elliptic local exponents, retaining the
central sign and multiplicity conventions above. This computation is part of
the target, not a consequence of determinant data alone. For proof ordering,
first establish finite kernel/cokernel, gauge-change indices and existence of
a bijective exponent without the explicit c formula. The conditional free
basis in §2.2 then permits the elliptic determinant/local calculation of
TrΛ=c(ρ,k); gauge-change indices finish the displayed formula. Do not use
that formula to obtain the bijective exponent needed by its own calculation.

*Needs:* §§1.1–1.2; finite-dimensional linear algebra; full-group holomorphic
vanishing for sufficiently strong cusp decay and the source's elliptic local
exponent calculation. The existence/local calculation obligations remain here.

**Checks.** A bijective Λ has `TrΛ=c(ρ,k)`. Correct trace only gives index zero:
nonzero kernel and cokernel of the same dimension are possible. The trivial
rank-two counterexample below must fail bijectivity despite correct trace.
For trivial scalar k=2, α₁=1 and β₂=1 give c=1/6−1/2−2/3=−1.
For the η⁻⁴ multiplier at k=0, α₁=1 and β₂=1 give c=−7/6,
agreeing with Gannon's scalar example. These fix the positive-eigenvalue
β convention and the coefficient 2β₂/3.

### 2.2 Basis and free C[J]-module from chosen bijectivity

Given the structure of §2.1, set
`X(j;n)=P_Λ⁻¹(q⁻ⁿ e_j)` for j∈Fin d and n≥0. Prove these form a complex vector
space basis, and the d elements `X(j;0)` freely generate `M!_k(ρ)` over C[J].
Here J is the classical full-group invariant with a simple pole
`J=q⁻¹+O(1)` and no poles on H; fix the supplied J normalization once. The
free-module rank is d. This is Gannon Theorem 3.3(a), pp.13–14.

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

### 2.3 Normalized actual columns plus trace: sufficient data

Suppose Ψ has **actual columns in `M!_k(ρ)`** and the convergent normalized
expansion `Ψ=q^λ(I+Σ_(n≥1) B(n)qⁿ)`, and `Trλ=c(ρ,k)`. Prove P_λ is
surjective using the C[J]-span of those columns and triangular pole-degree
induction. The index of §2.1 then makes it injective; Ψ is the chosen
fundamental matrix. This is the criterion stated on Gannon p.15.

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
finite column and row spaces (Gannon Proposition 3.1, p.13).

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
Gannon p.15's statement that an integer difference ≥2 cannot occur invokes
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

**Checks.** The pairing uses p(n) with b(-n), including n=0. A Hermitian pairing
would be antilinear and does not give this obstruction. General -λ-holomorphic
Y need not be a cusp form or even bounded at the cusp in actual exponents.

### 3.2 Complete obstruction and shifted dimension formula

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

This is Gannon Theorem 3.5, equations (50)–(51), pp.22–23, with η=λ+I for the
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
The source's p.22 prose calls the prefactor a simple "pole" at i; its displayed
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

## Dependency DAG and implementation files

Planned implementation namespace: `TauCeti.PrincipalPartsOfVectorValuedModularForms`.
Modules under `TauCeti/NumberTheory/ModularForms/PrincipalParts/`:

| Module | Targets | Direct predecessors |
| --- | --- | --- |
| `Basic.lean` | gauge principal parts, cutoffs, shifted kernel | QSeries holomorphic carrier/Laurent coordinates |
| `Existence.lean` | actual full-rank column matrix | `Basic`, specialized analytic existence/elliptic pole clearing |
| `IndexBasic.lean` | finite kernel/cokernel, gauge index change, chosen bijectivity | `Basic`, `Existence` |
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
precedes the finite matrix test and does not depend on that test. No dependency on
unitary weight-zero uniqueness, harmonic Maass surjectivity, congruence kernels
or minimal scalar differential operators is introduced.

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

[QSeriesPartitionsAndMockModularForms](https://github.com/TauCetiProject/TauCetiRoadmap/blob/9862bad074db42c5ed144575b021db2be1f7d34f/TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/README.md)
§§8.1, 8.4a owns the general multiplier,
metaplectic and logarithmic cusp carrier. Its §8.6 owns Weil-representation
harmonic preimages, xi exact sequences, cusp primitives and descent, using
ModularForms 10B and ComplexKahlerGeometry K2/K5b.1 for bundle
Dolbeault/Riemann–Roch/Serre duality and high twists. This roadmap adds the
full-group holomorphic exponent-dependent principal-part/index/reconstruction
and explicit constant-term obstruction; it does not re-own those generic
bundle results or a general xi-surjectivity theorem.

[ModularFormsPartII](https://github.com/TauCetiProject/TauCetiRoadmap/blob/9862bad074db42c5ed144575b021db2be1f7d34f/TauCetiRoadmap/ModularFormsPartII/README.md)
§§7.7–7.8 owns continuation spaces and minimal scalar
operators; none is reconstructed here. [VectorValuedModularFunctions §3.2](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4974)
owns all-cusp polar-plus-zero uniqueness for unitary weight-zero forms using
a local maximum argument; that statement is not duplicated or used here.
Its congruence-kernel coefficient comparison remains independent. Finite-index
subgroups, other genus-zero groups, nondiagonal T and general complex weights
require separate explicit source/hypothesis extensions and are outside this
roadmap. A statement on the full modular group does not establish those cases.

## References and source qualification

- Terry Gannon, *The theory of vector-valued modular forms for the modular
  group*, [arXiv:1310.4458](https://arxiv.org/abs/1310.4458), Definition 2.1
  (p.5), Definition 3.1/equation (40) (p.16); Theorems 3.1–3.3 and Proposition
  3.1 (pp.9–15); Proposition 3.4 and Theorem 3.5 (pp.21–23).
  The full text and relevant equations were read; the correction on p.11
  explicitly rejects trace-only bijectivity. Proofs of 3.2/3.3 are labeled
  sketches and refer to [6], listed as “in preparation” in that PDF. The
  current mathematical targets require complete proofs despite that source
  limitation. The proof of 3.5 is displayed, but relies on the earlier
  existence/index/dual matrix results; it is not an independently verified
  native theorem.
- P. Bantay and T. Gannon, *Vector-valued modular functions for the modular
  group and the hypergeometric equation*,
  [arXiv:0705.2467](https://arxiv.org/abs/0705.2467). This is Gannon's [5],
  whose restricted reconstruction
  results are prior work; use the 2013 correction of trace sufficiency.
- Röhrl [30], Bolibruch [7,8], Kimura [16] and Levelt [20], as cited in
  Gannon pp.9–10, are external analytic existence/local-normal-form proof
  obligations in §1.2. Their full proofs have not been read in this source
  pass. No existing Lean declaration for them is asserted.
- The existing main-roadmap contracts named in Scope provide the automorphic
  and Laurent vocabulary, while Mathlib finite-dimensional linear maps,
  quotients, polynomial modules, matrices and Laurent series provide the
  algebraic vocabulary. These source-level contracts are distinct from a
  compile check or proof receipt.

Scope selected by Jin-Cheng Guu (@jcguu95), extending the original Sol 6.1-assisted
roadmap work. Codex assistance supported drafting and source review, using the
public mathematical sources above. This is a source-only mathematical
specification: every new implementation target is **UNRUN**.
