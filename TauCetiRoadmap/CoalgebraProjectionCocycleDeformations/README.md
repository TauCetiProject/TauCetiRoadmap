# Roadmap: cocycle deformations with coalgebra projections

**Summary.** A *splitting datum* (A,H,π,σ) consists of a bialgebra A, a
Hopf algebra H, a bialgebra map σ:H→A and an H-bilinear coalgebra map
π:A→H with πσ=id; π need not be multiplicative. This roadmap develops
the theory of such data over an arbitrary field, following Ardizzoni,
Beattie and Menini. Its headline theorems are: every splitting datum is
isomorphic to a biproduct R#_ξH, where R, the π-coinvariants, is a
coalgebra in left-left Yetter–Drinfeld modules over H carrying a possibly
nonassociative multiplication and an H-valued cocycle ξ, and conversely
every such pair (R,ξ) gives a splitting datum; when R is connected its
multiplication is associative exactly when ξ(R⊗R) acts trivially on R;
H-bilinear normalized 2-cocycles on A correspond bijectively to
H-linear 2-cocycles on (R,ξ); and the cocycle twist A^γ by such a
cocycle is again a splitting datum with the same π and σ, isomorphic to
the biproduct of the twisted pair. A final layer computes the cocycle
that twists the bosonization of a quantum plane over a finite abelian
group into its liftings, shows that the linked lifting with r>2 has no
H-bilinear coalgebra projection with associative coinvariants, and works
out an equivariant root-power twist over a nonabelian group of odd order.

The roadmap builds on NonsymmetricTannakaReconstruction, which supplies
the Yetter–Drinfeld category, Radford's projection theorem for the case
of a multiplicative π, the ordinary cocycle twist of a bialgebra, and
bialgebra reconstruction, from which the monoidal equivalence of the
finite comodule categories of A and A^γ follows. It uses
CoalgebraFiltrationsAndChevalley for the coradical filtration behind
connectedness and for Nichols algebras, DiagonalNicholsAlgebrasAndPointedGeneration
for quantum linear spaces and their monomial bases, and Tau Ceti's
Gaussian binomial coefficients for the root-of-unity calculations.

Layer 0 sets up the convolution operators Ψ and Φ and convolution
inverses on connected coalgebras. Layer 1 proves the generalized
projection theorem and the connected associativity criterion. Layer 2
restricts and extends scalar 2-cocycles. Layer 3 compares the twisted
biproducts and transports finite comodule categories. Layer 4 is the
quantum-plane example and its equivariant variant.

## Conventions

Work over a field k, of arbitrary characteristic in Layers 0–3. The
source assumes characteristic zero "for simplicity of the exposition"
and remarks that many results hold under weaker hypotheses
([ABM, §1, last paragraph]). The printed proofs of the results restated
in Layers 0–3 (Lemmas 2.3 and 2.7, Proposition 2.6, Theorem 3.7, Lemmas
4.3, 4.5 and 4.6, Corollary 4.4, Proposition 4.9, Theorems 4.10 and 4.11,
Corollaries 4.12 and 4.13) divide by no integer. The pre-bialgebra
structure on the coinvariants and the isomorphism ω of §1.2 are quoted
there from [Scha, 6.1] and [AMSte, Theorem 3.64], and the properties of τ
from [AMStu, Proposition 3.4]; §1.2 asks for their proofs over k.

H is a Mathlib `HopfAlgebra`; its antipode is not assumed bijective, in
agreement with the source and with `Suggested.lean`. Coalgebra objects
are taken in the monoidal category YD(H) of left-left Yetter–Drinfeld
modules of NonsymmetricTannakaReconstruction §5.4, with action h⋅r and
coaction r↦r₋₁⊗r₀. The three switches

c_(R,S)(r⊗s)=r₋₁⋅s⊗r₀, c_(R,H)(r⊗h)=r₋₁h⊗r₀, c_(H,R)(h⊗r)=h₁⋅r⊗h₂

are explicit linear maps, used in this direction only; no inverse
braiding occurs. Bijectivity of S_H is assumed only where YD(H) is used
as a Mathlib `BraidedCategory`: the comparison with Radford's projection
theorem in the Checks of §1.2, and the Nichols algebras of Layer 4, over
group algebras, whose antipode is bijective. A is
a bialgebra. Products, coproducts and coactions below are k-linear maps;
Sweedler notation denotes finite sums, not a choice of tensor factors.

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

A 2-cocycle on a bialgebra B is a convolution-invertible γ:B⊗B→k with
γ(y₁,z₁)γ(x,y₂z₂)=γ(x₁,y₁)γ(x₂y₂,z) and γ(x,1)=γ(1,x)=ε(x), and B^γ is
B with product x⋅_γy=γ(x₁,y₁)x₂y₂γ⁻¹(x₃,y₃) ([ABM, (21)–(22) and the
following paragraph]); this is the convention of
NonsymmetricTannakaReconstruction §4.2. For a splitting datum, Z²_H(A,k)
denotes the H-bilinear 2-cocycles on A ([ABM, §4, after (22)]),
H-bilinearity being defined in §2.1.

A realization of a diagonally braided space with basis x_i over a group
G, by degrees g_i∈G and an action of G, is *principal* when every g_i is
central in G and G acts on each line kx_i through a character χ_i:G→kˣ.

The primary source is Ardizzoni–Beattie–Menini [ABM],
arXiv:0906.0239v3. Locators below are its printed numbers of statements
and displayed equations, with the page of the arXiv v3 PDF where useful.
The following source slips must not enter the interfaces:

- [ABM, Example 2.10, p. 5] prints π(r#h)=rε_H(h); the projection is
  π(r#h)=ε_R(r)h.
- [ABM, §2.2.3, p. 7] prints the adjoint action with a repeated h₍₁₎;
  it is h⋅r=σ(h₁)rσ(S_H h₂).
- [ABM, opening of §3, p. 8] says m_R is associative if Ψ(ξ) is the
  identity; the condition is that Φ(ξ) is the identity.
- [ABM, Example 3.5, pp. 8–9] uses a(g₁g₂−1) in one intermediate line and
  prints the final coefficient a(q²−1); with x₂x₁=q x₁x₂+a(1−g₁g₂) they
  are a(1−g₁g₂) and a(1−q²) (§4.2).
- [ABM, (25), p. 13] normalizes v with 1_H and ε_H; it is 1_R and ε_R.
- [ABM, (31), p. 19] asserts G(r+k,k)(q)=1 for k≤r; it holds for k<r
  only (§4.1).

## Layer 0: linear maps and convolution

### 0.1 Convolution, coaction extension and action operators

Reuse native tensor products, coalgebra maps and convolution of linear
maps. Construct Ψ as an algebra isomorphism from Hom_k(C,k) to the
left-colinear maps C→H, with inverse f↦ε_H∘f, for a left H-comodule
coalgebra C. Construct Φ_M as an algebra homomorphism from Hom_k(C,H)
under convolution to End_k(C⊗M) under composition. Prove
Φ_M(f)=id exactly when f(z)⋅t=ε_C(z)t for every z,t. For a left
H-module coalgebra C and convolution-invertible v:C→k, prove that v is
H-linear exactly when v⁻¹ is.

Source: [ABM, Definition 2.1, Lemma 2.3, Remark 2.4(ii), Lemma 2.7,
Remark 2.8].

*Needs:* Mathlib tensor products, coalgebras, convolution and linear maps;
NonsymmetricTannakaReconstruction §5.4 for the Yetter–Drinfeld ambient.

**Checks.** Φ uses composition in the stated order. Ψ preserves inverses.
The braided tensor coproduct is not replaced by the ordinary one.

### 0.2 Connected coalgebras and convolution inverses

A coaugmented coalgebra (C,u_C) has 1_C=u_C(1) group-like; in YD(H) the
unit is also H-linear and H-colinear ([ABM, (1)]). Call it *connected*
when C₀=k1_C for the coradical filtration (Cₙ) of
CoalgebraFiltrationsAndChevalley §0.2 ([ABM, §2.1, after (1)]). For
connected C prove:

- for n>0 and x∈Cₙ, Δ(x)−1_C⊗x−x⊗1_C lies in the image of
  C_(n−1)⊗C_(n−1) ([Mo, Lemma 5.3.2(2)], as used in the proof of
  [ABM, Theorem 3.7]);
- for an algebra B and a linear f:C→B with f(1_C)=1_B, the powers of
  γ=u_Bε_C−f satisfy γ^(n+1)=0 on Cₙ, f is convolution invertible with
  inverse the locally finite sum Σₙγⁿ, and f⁻¹=u_Bε_C on C₀
  ([Mo, Lemma 5.2.10], as used in [ABM, Remark 2.4(i)]).

Construct the inverse as an actual linear map, not an infinite sum
without a local-finiteness proof.

Source: [ABM, Remark 2.4(i) and the proof of Theorem 3.7, pp. 4 and 9].

*Needs:* CoalgebraFiltrationsAndChevalley §0.2; Mathlib coalgebras and
convolution.

**Checks.** The group coalgebra k[G] of a nontrivial group, coaugmented
by 1, is not connected: its coradical is all of k[G]. Connectedness is
needed for the geometric series, not for the two algebra maps of §0.1.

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

Prove the equivalence of the displayed twisted associativity axiom with
the source's expanded action formula. Define morphisms as YD coalgebra
maps preserving m, u and ξ. Prove ξ⁻¹=m_H(id_H⊗S_Hξ)ρ_C using the dual
Sweedler identity.

Source: [ABM, Definition 2.9, Definition 2.5 with (2), Proposition 2.6,
§2.2.1 with (3)–(8), and (9)].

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
R={a | (id_A⊗π)Δ_A(a)=a⊗1_H} (`coinvariants` in `Suggested.lean`).
Define τ(a)=a₁σ(S_Hπ(a₂)), h⋅r=σ(h₁)rσ(S_Hh₂),
ρ_R(r)=π(r₁)⊗r₂, Δ_R(r)=τ(r₁)⊗r₂,
m_R(r,s)=τ(rs), ξ(r,s)=π(rs). Prove all restrictions land in the
asserted submodules; R need not be a subalgebra of A. Prove that the
linear map R⊗H→A, r⊗h↦rσ(h), is bijective with inverse a↦τ(a₁)⊗π(a₂)
(`bijective_coinvariants_mulInclusion` in `Suggested.lean`), and that it
is a bialgebra isomorphism ω:R#_ξH→A. Prove the two constructions are
inverse up to natural isomorphism, with all π,σ compatibility squares.

Source: [ABM, §§2.2.2–2.2.4, (10), (13), (14), pp. 6–8]; the source
quotes the pre-bialgebra structure and ω from [Scha, 6.1] and
[AMSte, Theorem 3.64], and the properties of τ from
[AMStu, Proposition 3.4].

*Needs:* §1.1; Mathlib submodules and tensor linear equivalences.

**Checks.** For a trivial datum with A a Hopf algebra and S_H bijective,
recover the projection theorem of NonsymmetricTannakaReconstruction §5.4,
with ξ=u_Hε_C. For A=H and π=σ=id recover R=k. Do not assert π
multiplicative for general ξ.

### 1.3 Connected associativity criterion

For a connected pre-bialgebra with cocycle prove equivalence of:
m_R associative; ξ(z)⋅t=ε_C(z)t for every z,t; and Φ_R(ξ)=id.
The forward implication is the coradical induction of the source;
the reverse implications require no connectedness. Include each direction
as a separate theorem and record its exact hypotheses.

Source: [ABM, Theorem 3.7 and its proof, with (19)–(20); Remark 2.11].

*Needs:* §§0.1, 0.2, 1.1.

**Checks.** Associativity does not imply ξ=u_Hε_C or colinearity of m.
An action-trivial nonzero H-valued cocycle is not silently discarded.

## Layer 2: restriction and extension of scalar cocycles

### 2.1 Bilinear balanced maps and their convolution correspondence

For scalar γ:A⊗A→k define H-bilinearity by
γ(σ(h)a,bσ(h′))=ε_H(h)γ(a,b)ε_H(h′), and H-balancedness by
γ(aσ(h),b)=γ(a,σ(h)b) (`IsHBilinear` and `IsHBalanced` in
`Suggested.lean`). On A=R#_ξH construct inverse linear maps
Ω(γ)(r,s)=γ(r#1,s#1) and
Ω′(v)(r#h,s#h′)=v(r,h⋅s)ε_H(h′)
between bilinear balanced maps and H-linear maps C→k. Prove these
preserve convolution, units and inverses, including the full simple-tensor
calculation with the braided coproduct.

Source: [ABM, Lemma 4.8 with (26)–(28), Proposition 4.9, pp. 13–14].

*Needs:* §§0.1, 1.2.

**Checks.** The extension contains h acting on s and the factor ε_H(h′).
Restriction alone is not a bijection on all scalar maps A⊗A→k.

### 2.2 Normalized 2-cocycles and the exact bijection

Reuse the normalized invertible scalar 2-cocycles of the Conventions,
from NonsymmetricTannakaReconstruction §4.2. Prove that an H-bilinear 2-cocycle
γ on A is H-balanced, and its convolution inverse is H-bilinear and
H-balanced (`IsTwoCocycle.isHBalanced_of_isHBilinear` in
`Suggested.lean` for the first claim).

Prove the composition lemma: for a bialgebra B, if β is a 2-cocycle on B
and γ a 2-cocycle on B^β, then γ∗β is a 2-cocycle on B. Prove it, as the
source does, from the criterion that for convolution-invertible β,γ with
the product β(x₁,y₁)x₂y₂γ(x₃,y₃) associative and unital, β is a
2-cocycle exactly when γ⁻¹ is. The convolution product of H-bilinear maps
is H-bilinear, so the lemma restricts to Z²_H.

Define Z²_H(R,k) to consist of normalized convolution-invertible H-linear
v:C→k with
(ε_R⊗v)*[v(id_R⊗m_R)] =
(v⊗ε_R)*[v(m_R⊗id_R)Φ_R(ξ)],
and v(r,1_R)=v(1_R,r)=ε_R(r).
Prove Ω and Ω′ restrict to inverse bijections
Z²_H(A,k)≃Z²_H(R,k). Include the explicit evaluation of both ordinary
cocycle sides on x#h⊗y#h′⊗z#h″ as the corresponding modified sides on
x⊗h₁⋅y⊗(h₂h′)⋅z times ε_H(h″).

Source: [ABM, (21)–(22), Lemma 4.3, Corollary 4.4, Lemma 4.5,
Definition 4.7 with (24)–(25), Theorem 4.10 and its proof with (29),
pp. 11–15].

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
ω comparison, and prove that (R^v,ξ_v) is exactly the pre-bialgebra with
cocycle of (A^γ,H,π,σ), not merely an abstractly isomorphic one.

Source: [ABM, Lemma 4.6, Theorem 4.11, Corollary 4.12, pp. 13–17].

*Needs:* §§1.2, 2.2; NonsymmetricTannakaReconstruction §4.2.

**Checks.** The coaction term Ψ(v⁻¹) is essential. ξ_v is not generally
the ordinary convolution conjugate (u_Hv)*ξ*(u_Hv⁻¹).

### 3.2 Associativity transport and finite comodule equivalences

Prove that Φ_R(Ψ(v))=Φ_R(u_Hv) implies
Φ_R(ξ)=id iff Φ_R(ξ_v)=id, and that if both equalities hold then
Φ_R(Ψ(v))=Φ_R(u_Hv). For connected R convert this to the corresponding
associativity statement using §1.3. Without the compatibility hypothesis
do not assert that an associative R remains associative after twisting.

Construct the actual k-linear monoidal equivalence of the finite **right**
comodule categories of A and A^γ: NonsymmetricTannakaReconstruction §4.2
makes J^γ a monoidal structure on the forgetful functor of the comodules
of A and identifies the bialgebra it reconstructs with A^γ, and its §2.2
turns this into a monoidal equivalence with the comodules of A^γ, over
the forgetful functors. State its tensor constraints and inverse in that
supplier's convention; compose with §3.1's bialgebra isomorphism. Check
the embedded H-comodules: γ restricts to ε_H⊗ε_H, so their comparison is
untwisted. Require no semisimplicity, finite dimension of A, or
characteristic zero.

Source: [ABM, Corollary 4.13, p. 18]; the tensor-category statement is
the cited supplier's.

*Needs:* §§1.3, 3.1; NonsymmetricTannakaReconstruction §§0.1, 2.2, 4.2.

**Checks.** Equality of coalgebras alone is not a monoidal equivalence.
Keep the associativity corollary separate from the comodule theorem,
which applies even when the coinvariant multiplication is nonassociative.

## Layer 4: explicit quantum-plane liftings

In this layer k is algebraically closed of characteristic zero, the base
field of DiagonalNicholsAlgebrasAndPointedGeneration.

### 4.1 Root-power and linking cocycles with fixed multiplication order

Let Γ be finite abelian, H=k[Γ], and let V=kx₁⊕kx₂ in YD(H) have x_i of
degree g_i and character χ_i, a quantum linear space in the sense of
[ABM, Definition 3.2]. Assume χ₁χ₂=1, q=χ₁(g₁)=χ₁(g₂) primitive of
order r>1, χ₂=χ₁⁻¹, χ_i^r=1, g_i^r≠1 and g₁g₂≠1. Let R=B(V) be its
Nichols algebra (CoalgebraFiltrationsAndChevalley §3.1), the quantum
linear space with x_i^r=0 and x₂x₁=q x₁x₂, with basis x₁^ix₂^j,
0≤i,j<r (DiagonalNicholsAlgebrasAndPointedGeneration §4.1), and let
A=R#H, the biproduct of §1.2 with trivial ξ. Do not divide by a
vanishing q-factorial.

The Gaussian binomials are Tau Ceti's: G(n,j)=`TauCeti.gaussianBinomial`
q n j, the evaluation of `TauCeti.gaussianPoly`, which is defined by
G(n,0)=1, G(0,j+1)=0 and G(n+1,j+1)=G(n,j)+Q^(j+1)G(n,j+1)
(`TauCeti.gaussianPoly_zero_right`, `TauCeti.gaussianPoly_zero_succ`,
`TauCeti.gaussianPoly_succ_succ`), with truncation for j>n
(`TauCeti.gaussianBinomial_eq_zero_of_lt`); and [m]_q! is the Gaussian
q-factorial `TauCeti.qFactorial` q m, the product of the
[i]_q=1+q+⋯+q^(i−1). Derive the three identities the cocycle calculation
uses in this normalization:

- the q-Chu–Vandermonde identity
  Σ_k G(a,k)G(b,j−k)q^((a−k)(j−k))=G(a+b,j) ([ABM, (30)],
  [K, Proposition IV.2.3]), from `TauCeti.quantumBinomial_add_left_eq`
  through `TauCeti.gaussianBinomial_sq` over an extension of k containing
  a square root of q, transported back by `TauCeti.map_gaussianBinomial`;
- the inverse-q identity G(n,k)(q⁻¹)q^(k(n−k))=G(n,k)(q) ([ABM, (32)]),
  by induction on n from `TauCeti.gaussianBinomial_succ_succ` at q⁻¹ and
  `TauCeti.gaussianBinomial_succ_succ'` at q;
- for q primitive of order r, G(r+k,k)(q)=1 for **0≤k<r**
  (`gaussianBinomial_add_self_eq_one` in `Suggested.lean`), from the
  quotient formula `TauCeti.gaussianBinomial_eq_prod_div`, since q^r=1
  and q^i≠1 for 0<i<r.

The source's (31) includes k=r, where the value is 2, as the quantum Lucas
theorem `TauCeti.quantumBinomial_mul_add_mul_add` shows through
`TauCeti.gaussianBinomial_sq`: for example G(6,3)(q)=2 at a primitive
cube root. The cocycle calculation uses only
the strict range, since the PBW exponents are less than r.

For a₁,a₂,a∈k define bilinear balanced extensions of the maps which equal
ε⊗ε on PBW monomials except for γ_i(x_i^m,x_i^(r−m))=a_i for 0<m<r, and
γ_a(x₂^m,x₁^m)=[m]_q! a^m for 0<m<r. Prove that a bilinear balanced map
vanishes on x₁^ix₂^j⊗x₁^kx₂^l unless q^(i+k)=q^(j+l). Prove γ₁,γ₂ are
cocycles, commute, and each is a cocycle on the other's twist; prove γ_a
is a cocycle on A^(γ₁*γ₂). By the composition lemma of §2.2, γ₁*γ₂ is a
cocycle on A (γ₂ on A and γ₁ on A^(γ₂)), and α=γ_a*(γ₁*γ₂) is a cocycle
on A (γ₁*γ₂ on A and γ_a on A^(γ₁*γ₂)). Prove its twist has the actual
presentation
x_i^r=a_i(1−g_i^r),
x₂x₁=q x₁x₂+a(1−g₁g₂),
h x_i=χ_i(h)x_i h,
with the original coproduct Δx_i=x_i⊗1+g_i⊗x_i, the lifting of
[ABM, Proposition 3.3] with a_12=a. Construct the generator-level Hopf
isomorphism and PBW dimension r²|Γ|. Transport its finite comodule
category by §3.2.

Source: [ABM, Lemma 5.1, Corollary 5.2, (30)–(32), Proposition 5.3 with
(33), Corollaries 5.4 and 5.5, Proposition 5.6 with (34), Corollaries 5.7
and 5.8, Proposition 5.9, Example 5.10, pp. 19–21]; [ABM, Definition 3.2
and Proposition 3.3, p. 8] for the presentation conventions.

*Needs:* §§2.2, 3.1, 3.2; CoalgebraFiltrationsAndChevalley §3.1;
DiagonalNicholsAlgebrasAndPointedGeneration §4.1; Mathlib group algebras,
algebra presentations and primitive roots; Tau Ceti Gaussian binomials,
quantum binomials and q-factorials.

**Checks.** γ_a(x₂²,x₁²)=[2]_q! a²=(1+q)a², the value of
α(x₂²⊗x₁²) in [ABM, Example 5.10]: the factorial is the Gaussian
`TauCeti.qFactorial`, not the symmetric `TauCeti.quantumFactorial`. γ_a need not commute with γ_i,
so the convolution order is fixed. Verify root-power and linking signs on
the generators. With all parameters zero recover the original biproduct.
This is the stated two-generator abelian-group example, not
classification over an arbitrary odd-order ambient group.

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
x₂x₁=q x₁x₂+a(1−g) and τ((1−g)x₁)=(1−q²)x₁; the source's sign slips
here are listed in the Conventions.

Source: [ABM, Example 3.4 and Example 3.5 with (18), pp. 8–9].

*Needs:* §§1.2, 4.1; Mathlib group algebra bases and primitive roots.

**Checks.** r=2 does not satisfy q²≠1, and a=0 does not give the
contradiction. Do not infer that every nontrivial cocycle forces
nonassociativity: §1.3 allows cocycles whose images act trivially.
The cocycle equivalence of finite comodules in §4.1 still applies to this
nonassociative coinvariant presentation.

### 4.3 An equivariant nonprincipal root-power example

Construct a derived worked example over k with a primitive fifth root ζ.
Let N=(ℤ/25)³, written multiplicatively with generators g₁,g₂,g₃, and
G=N⋊C₃ where t rotates these generators.
The three-dimensional YD module has x_i in degree g_i,
g_j⋅x_i=ζ^(δ_ij)x_i and t⋅x_i=x_(i+1), with indices cyclic.
Check the group-action and YD identities, and prove that its braiding has
q_ii=ζ and q_ij=1 for i≠j. Prove that its Nichols algebra R
(CoalgebraFiltrationsAndChevalley §3.1) is the tensor product of three
truncated quantum lines, with commuting x_i and x_i⁵=0, by comparison
with the quantum linear space of DiagonalNicholsAlgebrasAndPointedGeneration §4.1
with the same braiding.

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

This section has no source locator: it specializes the root-power
calculation of §4.1 ([ABM, Proposition 5.3]) and combines it with the
cocycle correspondence of §2.2. It is not a theorem asserted in [ABM] and
does not settle arbitrary nonprincipal odd-order ambient-group liftings.

*Needs:* §§1.2, 1.3, 2.2, 3.1, 4.1; CoalgebraFiltrationsAndChevalley §3.1;
DiagonalNicholsAlgebrasAndPointedGeneration §4.1; Mathlib semidirect
products, finite cyclic groups and group algebras.

**Checks.** G has order 46,875 and is nonabelian of odd order. Taking
a=0 recovers the graded biproduct. The symmetric product v, rather than
an individual noninvariant coordinate map, is extended to H. Nonzero ξ_v
with trivial action illustrates precisely why associativity is weaker
than triviality of the H-valued cocycle.

## Scope and ownership

This roadmap owns splitting data, pre-bialgebras with cocycle in YD(H),
the biproduct R#_ξH and its coinvariant inverse, the connected
associativity criterion, the restriction and extension of H-bilinear
scalar 2-cocycles, the comparison of twisted biproducts, and the
quantum-plane computations of Layer 4. NonsymmetricTannakaReconstruction
owns Yetter–Drinfeld modules, the projection theorem for multiplicative
π, ordinary cocycle twisting and bialgebra reconstruction;
CoalgebraFiltrationsAndChevalley owns the coradical filtration and
Nichols algebras; DiagonalNicholsAlgebrasAndPointedGeneration owns
quantum linear spaces and their bases. This roadmap does not construct a
cocycle for every pointed Hopf algebra over an arbitrary ambient group,
and a principal realization is not inferred merely from diagonal
braiding. Section 4.3 is a derived example, not a result of the source.

`Suggested.lean` states, on native bialgebra, coalgebra and linear-map
carriers, the splitting datum, the coinvariants and the linear core of
§1.2, the H-bilinear and H-balanced predicates and the first claim of
§2.2, and the root-of-unity value of §4.1; its module docstring lists the
headline theorems that are not statable at the pins and the carrier each
lacks. Do not replace the missing constructions with opaque predicates
whose hypotheses already contain the conclusions.

## Exact supplier contracts

### From NonsymmetricTannakaReconstruction

§5.4: the monoidal category YD(H) of left-left Yetter–Drinfeld modules,
with δ(h⋅v)=h₁v₋₁S(h₃)⊗h₂⋅v₀ and braiding c(v⊗w)=v₋₁⋅w⊗v₀, coalgebras in
it, and Radford's projection theorem for Hopf algebra projections, used
in §§0.1, 1.1 and the Checks of §1.2. §4.2: 2-cocycles on a bialgebra and
the twist H_σ in the convention of the Conventions above, the twisted
monoidal structure J^σ on the forgetful functor and the identification of
the bialgebra it reconstructs with H_σ, used in §§2.2, 3.1 and 3.2. §2.2:
bialgebra reconstruction, used in §3.2. §0.1: the forgetful functor of
comodules as a monoidal functor, used in §3.2.

### From CoalgebraFiltrationsAndChevalley

§0.2: the coradical filtration Cₙ of a coalgebra, with every element in
some Cₙ and Δ(Cₙ)⊆Σ_(i+j=n)Cᵢ⊗Cⱼ, used in §0.2. §3.1: the Nichols algebra
B(V)=T(V)/I of an object V of YD(H), used in §§4.1 and 4.3, where H is a
group algebra and so has bijective antipode.

### From DiagonalNicholsAlgebrasAndPointedGeneration

§4.1: the quantum linear space of a diagonal braiding with q̃_ij=1 and
finite N_i>1, with its basis of ordered bounded monomials and dimension
∏N_i, used in §4.1 with N₁=N₂=r and in §4.3 with N_i=5.

### From Mathlib and Tau Ceti

Mathlib tensor products, `Coalgebra`, `Bialgebra`, `HopfAlgebra`,
coalgebra and bialgebra maps, the convolution product on `WithConv`,
submodules, group algebras, semidirect products and primitive roots.
Tau Ceti `TauCeti.gaussianPoly`, `TauCeti.gaussianBinomial` and its
recursion, truncation, quotient formula and functoriality lemmas cited
in §4.1, `TauCeti.gaussianBinomial_sq`, `TauCeti.quantumBinomial_add_left_eq`,
`TauCeti.quantumBinomial_mul_add_mul_add` and `TauCeti.qFactorial`.

## References

- [ABM] A. Ardizzoni, M. Beattie and C. Menini, *Cocycle deformations for
  Hopf algebras with a coalgebra projection*, J. Algebra (2010),
  doi:10.1016/j.jalgebra.2010.04.027;
  [arXiv:0906.0239v3](https://arxiv.org/abs/0906.0239v3). All locators
  are to the arXiv v3 numbering and pagination.
- [AMSte] A. Ardizzoni, C. Menini and D. Ştefan, *A monoidal approach to
  splitting morphisms of bialgebras*, Trans. Amer. Math. Soc. 359 (2007),
  991–1044, Theorem 3.64 (as cited in [ABM, §2.2.3]).
- [AMStu] A. Ardizzoni, C. Menini and F. Stumbo, *Small bialgebras with
  projection*, J. Algebra 314 (2007), 613–663, Definitions 3.1–3.2 and
  Proposition 3.4 (as cited in [ABM, §2.2]).
- [K] C. Kassel, *Quantum Groups*, GTM 155, Springer, 1995,
  Proposition IV.2.3 (as cited in [ABM, (30)]).
- [Mo] S. Montgomery, *Hopf Algebras and Their Actions on Rings*, CBMS
  Regional Conference Series in Mathematics 82, 1993, Lemmas 5.2.10 and
  5.3.2 (as cited in [ABM, Remark 2.4 and Theorem 3.7]).
- [Scha] P. Schauenburg, *The structure of Hopf algebras with a weak
  projection*, Algebr. Represent. Theory 3 (2000), 187–211, 6.1 (as cited
  in [ABM, §§2.2.3–2.2.4]).
