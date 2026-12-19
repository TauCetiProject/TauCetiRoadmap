# Roadmap: cocycle deformations with coalgebra projections

**Summary.** Develop the splitting-data version of Radford decomposition,
where the projection is a bilinear coalgebra map rather than a bialgebra
map. Construct its coinvariant pre-bialgebra with cocycle, restriction and
extension of scalar cocycles, and the comparison of the two twisted
biproducts. Give the explicit quantum-plane lifting as a worked example.
These constructions supply tools for nonsymmetric tensor categories of
finite comodules, including nonsemisimple ones.

NonsymmetricTannakaReconstruction §5.4 owns Yetter–Drinfeld modules and
ordinary Hopf projections. Its §4.2 owns ordinary scalar cocycle twisting
and the resulting monoidal equivalence of finite right comodule categories.
This roadmap adds the generalized projection and pre-bialgebra layer;
it does not construct a cocycle for every pointed Hopf algebra over an
arbitrary ambient group. In particular a principal diagonal realization
is not inferred merely from diagonal braiding.

## Conventions and source

Work over a field k, in arbitrary characteristic in Layers 0–3. H is a
Mathlib `HopfAlgebra` with **bijective antipode**. This explicit extra
hypothesis allows the left-left YD braiding to be packaged as an actual
`BraidedCategory`: its inverse uses S_H⁻¹. The source's formulas only
use the forward switches, but do not install a categorical braiding for
a general Mathlib Hopf algebra without proving its invertibility.
The preliminary splitting-data definitions in `Suggested.lean` need no
braiding and retain the weaker hypothesis. A is a bialgebra.
Products, coproducts and coactions below are k-linear maps;
Sweedler notation denotes finite sums, not a choice of tensor factors.
Yetter–Drinfeld modules are left-left modules, with action h⋅r and
coaction r↦r₋₁⊗r₀, and braiding r⊗s↦r₋₁⋅s⊗r₀.

The coalgebra on C=R⊗R is the **braided** tensor coalgebra:
Δ_C(r⊗s)=(r¹⊗(r²)₋₁⋅s¹)⊗((r²)₀⊗s²).
Convolution on maps out of C always uses this coproduct. Identify all
parenthesizations by the native tensor associators, explicitly in Lean.
Keep this coalgebra structure explicit, or use a named wrapper when
forgetting the YD coalgebra object to vector spaces. The automatically
inferred ordinary Mathlib tensor-product coalgebra uses the flip and is
not this coalgebra. Reuse its underlying tensor module, not its coproduct.
For f:C→H and a left H-module M, set
Φ_M(f)(z⊗t)=z¹⊗f(z²)⋅t. For v:C→k, set
Ψ(v)(z)=z₋₁ v(z₀). Scalar maps enter H-valued convolutions through u_H.

The primary source is Ardizzoni–Beattie–Menini, *Cocycle deformations for
Hopf algebras with a coalgebra projection*,
[arXiv:0906.0239v3](https://arxiv.org/abs/0906.0239v3), especially §§2–5.
Locators below use the original TeX labels, including labels of unnumbered
statements; no theorem number is inferred from a label.

Two source slips must not enter the interfaces: the example following the
splitting-data definition prints a projection with the wrong codomain;
the projection is π(r#h)=ε_R(r)h. Normalization of v on R uses 1_R and
ε_R, rather than the printed H subscripts. The adjoint action uses h₁
and h₂, not a repeated h₁.

## Layer 0: linear maps and convolution

### 0.1 Convolution, coaction extension and action operators

Reuse native tensor products, coalgebra maps and convolution of linear
maps. Construct Ψ as an algebra isomorphism from Hom_k(C,k) to the
left-colinear maps C→H, with inverse f↦ε_H∘f, for a left H-comodule
coalgebra C. Construct Φ_M as an algebra homomorphism from Hom_k(C,H)
under convolution to End_k(C⊗M) under composition. Prove
Φ_M(f)=id exactly when f(z)⋅t=ε_C(z)t for every z,t.

For a coaugmented connected coalgebra, prove local finiteness of the
geometric convolution inverse of f with f(1)=1: on its nth coradical
piece the powers of uε−f above n vanish. Construct an actual linear map,
not an infinite sum without a local-finiteness proof.

Source: `def: Psi`, `lem: Psi`, `lem: Phi`, `re: Phi`,
`rem: v e v^-1 lin` in §2.

*Needs:* Mathlib tensor products, coalgebras, convolution and linear maps;
NonsymmetricTannakaReconstruction §5.4 for the Yetter–Drinfeld ambient.

**Checks.** Φ uses composition in the stated order. Ψ preserves inverses.
Connectedness is needed for the geometric series, not for the two algebra
maps. The braided tensor coproduct is not replaced by the ordinary one.

## Layer 1: the generalized projection theorem

### 1.1 Splitting data and pre-bialgebras with cocycle

A splitting datum (A,H,π,σ) consists of a bialgebra map σ:H→A and a
coalgebra map π:A→H with πσ=id and
π(σ(h)aσ(h′))=hπ(a)h′. Define its morphisms as bialgebra maps commuting
with π and σ. Call it trivial exactly when π is a bialgebra map.

A pre-bialgebra R is a coaugmented coalgebra in YD(H), with a unital
H-linear multiplication m:R⊗R→R which is a coalgebra map for the braided
tensor coalgebra. It need not be associative or H-colinear. A cocycle
ξ:C→H is H-linear for the adjoint action and satisfies
Δ_Hξ=(m_H⊗ξ)(ξ⊗ρ_C)Δ_C, ε_Hξ=ε_C and the following four axioms:

- c_(R,H)(m⊗ξ)Δ_C=(m_H⊗m)(ξ⊗ρ_C)Δ_C;
- m(id_R⊗m)=m(m⊗id_R)Φ_R(ξ);
- m_H(ξ⊗id_H)[id_R⊗((m⊗ξ)Δ_C)] equals
  m_H(ξ⊗id_H)(id_R⊗c_(H,R))[((m⊗ξ)Δ_C)⊗id_R];
- ξ(r,1_R)=ξ(1_R,r)=ε_R(r)1_H.

Here c_(H,R)(h⊗r)=h₁⋅r⊗h₂ and c_(R,H)(r⊗h)=r₋₁h⊗r₀ are
the action and coaction switches. Prove the equivalence of the displayed
twisted associativity axiom with the source's expanded action formula.
Define morphisms as YD coalgebra maps preserving m, u and ξ. Prove
ξ⁻¹=m_H(id_H⊗S_Hξ)ρ_C using the dual Sweedler identity.

Source: §2, `sec: pre-bialg`, `eq: Sweedler 1-cocycle`,
`eq:YD6'`, `eq:YD7'`, `eq:YD8'`, `eq:YD10'`, `pro: inverse xi`.

*Needs:* §0.1; NonsymmetricTannakaReconstruction §5.4.

**Checks.** Do not install `Bialgebra k R` from this data. The ξ condition
is an H-valued dual 1-cocycle, not the scalar 2-cocycle of Layer 2.

### 1.2 Biproduct and coinvariant constructions

Construct R#_ξH on R⊗H with unit 1_R#1_H, counit ε_R⊗ε_H and
Δ(r#h)=r¹#(r²)₋₁h₁⊗(r²)₀#h₂. Its product is the composite
(id_R⊗m_H)[((m⊗ξ)Δ_C)⊗m_H](id_R⊗c_(H,R)⊗id_H).
Prove the bialgebra laws and the splitting datum
σ(h)=1_R#h, π(r#h)=ε_R(r)h.

Conversely, for a splitting datum, construct the submodule
R={a | (id_A⊗π)Δ_A(a)=a⊗1_H}. Define
τ(a)=a₁σ(S_Hπ(a₂)), h⋅r=σ(h₁)rσ(S_Hh₂),
ρ_R(r)=π(r₁)⊗r₂, Δ_R(r)=τ(r₁)⊗r₂,
m_R(r,s)=τ(rs), ξ(r,s)=π(rs). Prove all restrictions land in the
asserted submodules; R need not be a subalgebra of A. Prove the two
constructions are inverse up to natural isomorphism, with actual maps
ω(r#h)=rσ(h), ω⁻¹(a)=τ(a₁)#π(a₂), and all π,σ compatibility squares.

Source: §2, `sec: splittingdatum`, `sec: A co H`,
`sec: correspondence`, `eq: DeltaA`, `eq: BmultPhi` (a multiline label).

*Needs:* §1.1; Mathlib submodules and tensor linear equivalences.

**Checks.** For a trivial datum recover the ordinary projection theorem
of NonsymmetricTannakaReconstruction §5.4, with ξ=u_Hε_C. For A=H and
π=σ=id recover R=k. Do not assert π multiplicative for general ξ.

### 1.3 Connected associativity criterion

For a connected pre-bialgebra with cocycle prove equivalence of:
m_R associative; ξ(z)⋅t=ε_C(z)t for every z,t; and Φ_R(ξ)=id.
The forward implication is the coradical induction of the source;
the reverse implications require no connectedness. Include each direction
as a separate theorem and record its exact hypotheses.

Source: §3, `te: Rassoc` and its complete coradical-induction proof.

*Needs:* §§0.1, 1.1; coradical filtration and iterated reduced coproducts.

**Checks.** Associativity does not imply ξ=u_Hε_C or colinearity of m.
An action-trivial nonzero H-valued cocycle is not silently discarded.

## Layer 2: restriction and extension of scalar cocycles

### 2.1 Bilinear balanced maps and their convolution correspondence

For scalar γ:A⊗A→k define H-bilinearity by
γ(σ(h)a,bσ(h′))=ε_H(h)γ(a,b)ε_H(h′), and H-balancedness by
γ(aσ(h),b)=γ(a,σ(h)b). On A=R#_ξH construct inverse linear maps
Ω(γ)(r,s)=γ(r#1,s#1) and
Ω′(v)(r#h,s#h′)=v(r,h⋅s)ε_H(h′)
between bilinear balanced maps and H-linear maps C→k. Prove these
preserve convolution, units and inverses, including the full simple-tensor
calculation with the braided coproduct.

Source: §4, the unlabelled proposition immediately preceding
`te:main1`; locate it by the Ω and Ω′ formulas above.

*Needs:* §§0.1, 1.2.

**Checks.** The extension contains h acting on s and the factor ε_H(h′).
Restriction alone is not a bijection on all scalar maps A⊗A→k.

### 2.2 Normalized 2-cocycles and the exact bijection

Reuse the ordinary normalized invertible scalar 2-cocycle on A from
NonsymmetricTannakaReconstruction §4.2. Prove that an H-bilinear such
γ is balanced, and its convolution inverse is bilinear and balanced.
Define Z²_H(R,k) to consist of normalized convolution-invertible H-linear
v:C→k with
(ε_R⊗v)*[v(id_R⊗m_R)] =
(v⊗ε_R)*[v(m_R⊗id_R)Φ_R(ξ)],
and v(r,1_R)=v(1_R,r)=ε_R(r).
Prove Ω and Ω′ restrict to inverse bijections
Z²_H(A,k)≃Z²_H(R,k). Include the explicit evaluation of both ordinary
cocycle sides on x#h⊗y#h′⊗z#h″ as the corresponding modified sides on
x⊗h₁⋅y⊗(h₂h′)⋅z times ε_H(h″).

Source: §4, `lem: balanced`, `form: cocycle1`, `form: cocycle2`,
`te:main1` and its proof.

*Needs:* §2.1; NonsymmetricTannakaReconstruction §4.2.

**Checks.** No connectedness hypothesis is introduced. Omitting Φ_R(ξ)
changes the theorem unless the action-triviality criterion is established.

## Layer 3: deformation and tensor-category transport

### 3.1 Twisted coinvariants and the biproduct comparison

For v=Ωγ construct m_R^v=v*m_R*v⁻¹, explicitly
m_R^v(z)=(v(z¹)v⁻¹(z³))⋅m_R(z²), where ⋅ is scalar multiplication,
using the iterated braided coproduct of C. No associative convolution
algebra with codomain R is assumed. Construct
ξ_v=(u_Hv)*ξ*Ψ(v⁻¹). Prove (R^v,ξ_v) is a pre-bialgebra with cocycle.
Prove (A^γ,H,π,σ) is a splitting datum with the **same** maps π and σ,
the same coinvariant YD coalgebra and the same τ. Construct the bialgebra
isomorphism (R#_ξH)^γ≃R^v#_(ξ_v)H whose underlying linear map is the
identity on R⊗H. For a general splitting datum, identify this with its
ω comparison. Include the unlabelled corollary identifying its deformed
coinvariants, not merely an abstract isomorphism of bialgebras.

Source: §4, `re: splitting`, `teo: smash gamma` and the immediately
following unlabelled corollary.

*Needs:* §§1.2, 2.2; NonsymmetricTannakaReconstruction §4.2.

**Checks.** The coaction term Ψ(v⁻¹) is essential. ξ_v is not generally
the ordinary convolution conjugate (u_Hv)*ξ*(u_Hv⁻¹).

### 3.2 Associativity transport and finite comodule equivalences

Prove that Φ_R(Ψ(v))=Φ_R(u_Hv) implies
Φ_R(ξ)=id iff Φ_R(ξ_v)=id, and that if both equalities hold then
Φ_R(Ψ(v))=Φ_R(u_Hv). For connected R convert this to the corresponding
associativity statement using §1.3. Without the compatibility hypothesis
do not assert that an associative R remains associative after twisting.

Apply NonsymmetricTannakaReconstruction §4.2 to construct the actual
k-linear monoidal equivalence of finite **right** comodule categories of
A and A^γ. State its tensor constraints and inverse in that supplier's
convention; compose with §3.1's bialgebra isomorphism. Check the embedded
H-comodules: γ restricts to ε_H⊗ε_H, so their comparison is untwisted.
Require no semisimplicity, finite dimension of A, or characteristic zero.

Source: §4, the unlabelled associativity corollary immediately before
`sec: qlps`; the tensor-category theorem is the cited supplier.

*Needs:* §§1.3, 3.1; NonsymmetricTannakaReconstruction §§0.1, 4.2.

**Checks.** Equality of coalgebras alone is not a monoidal equivalence.
Keep the associativity corollary separate from the comodule theorem,
which applies even when the coinvariant multiplication is nonassociative.

## Layer 4: explicit quantum-plane liftings

### 4.1 Root-power and linking cocycles with fixed multiplication order

Here k has characteristic zero, Γ is finite abelian, H=k[Γ], and
V=kx₁⊕kx₂ has x_i of degree g_i and character χ_i. Assume
χ₁χ₂=1, q=χ₁(g₁)=χ₁(g₂) primitive of order r>1,
χ₂=χ₁⁻¹, χ_i^r=1, g_i^r≠1 and g₁g₂≠1.
The Nichols algebra R has PBW basis x₁^ix₂^j, 0≤i,j<r,
and x₂x₁=q x₁x₂. Reuse the quantum-linear-space PBW theorem or prove
this two-generator case directly with native algebra presentations and
q-binomial polynomials; do not divide by a vanishing q-factorial.

Construct Gaussian binomial polynomials G(n,j) in k[Q] by
G(n,0)=1, G(0,j+1)=0 and
G(n+1,j+1)=G(n,j)+Q^(j+1)G(n,j+1). Prove truncation for j>n,
the q-Chu–Vandermonde and inverse-q identities used in the cocycle
calculation (`eq: kassel`, `eq: qminus1`). For q primitive of order r,
prove G(r+k,k)(q)=1 for **0≤k<r**. The source's `eq: gm equality`
includes k=r, which is not valid in characteristic zero: for example
G(6,3)(q)=2 at a primitive cube root. The cocycle calculation uses
only the strict range, since the PBW exponents are less than r.

For a₁,a₂,a∈k define bilinear balanced extensions of the maps which equal
ε⊗ε except for γ_i(x_i^m,x_i^(r−m))=a_i for 0<m<r, and
γ_a(x₂^m,x₁^m)=[m]_q! a^m for 0<m<r. Prove γ₁,γ₂ are cocycles,
commute, and remain cocycles on the other's twist; prove γ_a is a
cocycle on A^(γ₁*γ₂). Thus α=γ_a*γ₁*γ₂ is a cocycle on A.
Prove its twist has the actual presentation
x_i^r=a_i(1−g_i^r),
x₂x₁=q x₁x₂+a(1−g₁g₂),
h x_i=χ_i(h)x_i h,
with the original coproduct Δx_i=x_i⊗1+g_i⊗x_i.
Construct the generator-level Hopf isomorphism and PBW dimension r²|Γ|.
Transport its finite comodule category by §3.2.

Source: §5, `pr: gamma(ai)`, `co: gammai cocycle`,
`co: building cocycles`, `gamma a`, `pr: cocycle`, together with
§2 `de: qls` and `pr: lift` for the presentation conventions.

*Needs:* §§2.2, 3.1, 3.2; Mathlib group algebras, algebra presentations,
primitive roots and polynomial rings.

**Checks.** γ_a need not commute with γ_i, so the convolution order is
fixed. Verify root-power and linking signs on the generators. With all
parameters zero recover the original biproduct. This is the stated
two-generator abelian-group example, not classification over an arbitrary
odd-order ambient group.

### 4.2 No associative coinvariants for the linked quantum plane

In §4.1 take r>2, a₁=a₂=1 and a≠0. Prove that **every** H-bilinear
coalgebra retraction π of σ has nonassociative coinvariant multiplication.
This is not merely a calculation for the PBW projection. Use the PBW
independence of x₁,x₂ and the fact q²≠1 throughout.

For any such π, H-bilinearity gives π(x₁^nx₂^m)=0 when n≠m and
0≤n,m<r. The coproduct then gives
π(x₁x₂)=β(g₁g₂−1) for some β∈k, using the classification of skew
primitives in a group algebra. Set g=g₁g₂. Construct τ from §1.2 and
prove τ(σ(h)x_i)=χ_i(h)x_i, τ(σ(h))=ε_H(h)1_R, and
x₁⋅_R x₂=x₁x₂−β(g−1).

Associativity on (x₁,x₂,x₂) forces
−β(q⁻²−1)x₂=0, hence β=0. Associativity on (x₂,x₁,x₁) then forces
a(1−q²)x₁=0, a contradiction. Give both actual differences of the
two parenthesized products. In the second calculation use
x₂x₁=q x₁x₂+a(1−g) and τ((1−g)x₁)=(1−q²)x₁.
The source switches to a(g−1) in one intermediate line and prints the
opposite final coefficient; these sign slips leave the contradiction
valid but must not be copied into the equations.

Source: §2, `ex: qlp`, `ndifferentfromm` and the full example proof.

*Needs:* §§1.2, 4.1; Mathlib group algebra bases and primitive roots.

**Checks.** r=2 does not satisfy q²≠1, and a=0 does not give the
contradiction. Do not infer that every nontrivial cocycle forces
nonassociativity: §1.3 allows cocycles whose images act trivially.
The cocycle equivalence of finite comodules in §4.1 still applies to this
nonassociative coinvariant presentation.

### 4.3 An equivariant nonprincipal root-power example

Construct a derived worked example over a characteristic-zero field k
with a primitive fifth root ζ. Let N=(ℤ/25)³, written multiplicatively
with generators g₁,g₂,g₃, and G=N⋊C₃ where t rotates these generators.
The three-dimensional YD module has x_i in degree g_i,
g_j⋅x_i=ζ^(δ_ij)x_i and t⋅x_i=x_(i+1), with indices cyclic.
Check the group-action and YD identities, and prove that its braiding has
q_ii=ζ and q_ij=1 for i≠j. Its Nichols algebra R is the tensor product
of three truncated quantum lines, with commuting x_i and x_i⁵=0;
prove this with the PBW construction used in §4.1.

For a∈k and PBW monomials x^u,x^w, 0≤u_i,w_i<5, define v(x^u,x^w)
to be zero unless every u_i+w_i belongs to {0,5}; otherwise set it to
a^s, where s is the number of coordinates with sum 5. Prove this is
the convolution product of the three single-coordinate root-power maps.
Their cross-coordinate switches are trivial because q_ij=1. Prove the
normalized modified cocycle identity by the coordinate calculation of
§4.1 and tensor factorization, and prove v⁻¹ by replacing a with −a.

Prove N-invariance from ζ⁵=1 and C₃-invariance by permuting coordinates.
Thus v is H-linear for H=k[G], although the separate coordinate maps
are not C₃-invariant. Apply §2.2 to construct γ=Ω′v on A=R#k[G].
Show its twist has commuting x_i, unchanged G-action and coproduct,
and x_i⁵=a(1−g_i⁵), with an actual generator-level Hopf comparison.
Its dimension is 5³·3·25³=5,859,375. For a≠0 the root-power relations
are nonzero, since g_i⁵ has order five.

Prove this realization over G is not principal: t does not preserve
the individual degree-g_i lines, and χ_i(g_j)=ζ^(δ_ij) is not invariant
under conjugation by t, so χ_i does not extend to an algebra character
of k[G]. No different principal labeling of the same graded G-module
can make every degree central. The normal abelian support subgroup N
is not replaced by the nonabelian ambient group G.

As a check of §1.3, compute the deformed coinvariant product and the
values ξ_v(x_i^m,x_i^(5−m))=a(1−g_i⁵), 0<m<5. The latter are nonzero
for a≠0 but act trivially on R; the coinvariant multiplication remains
the associative truncated-polynomial product. Give the actual action
calculation, rather than inferring centrality in k[G].

This is a new explicit specialization of the source's root-power
calculation, combined with the cocycle correspondence. It is not a
theorem asserted in that paper and does not settle arbitrary
nonprincipal odd-order ambient-group liftings.

*Needs:* §§1.2, 1.3, 2.2, 3.1, 4.1; Mathlib semidirect products,
finite cyclic groups and group algebras.

**Checks.** G has order 46,875 and is nonabelian of odd order. Taking
a=0 recovers the graded biproduct. The symmetric product v, rather than
an individual noninvariant coordinate map, is extended to H. Nonzero ξ_v
with trivial action illustrates precisely why associativity is weaker
than triviality of the H-valued cocycle.

## Implementation interfaces

`Suggested.lean` gives the splitting datum and bilinear/balanced predicates
on native bialgebra, coalgebra and linear-map carriers. The remaining
interfaces depend on the actual YD ambient and twisted bialgebras being
constructed by the cited supplier. Do not replace those constructions
with opaque predicates whose hypotheses already contain the conclusions.
The README is definitive; compilation of suggested definitions would not
prove any target in this roadmap.
