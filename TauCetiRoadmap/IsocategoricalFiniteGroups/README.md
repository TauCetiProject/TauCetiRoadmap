# Roadmap: isocategorical finite groups and categorical rigidity

**Summary.** Two finite groups are *isocategorical* over a field `k` when their
finite-dimensional representation categories are equivalent as tensor
categories after the symmetric braiding is forgotten. A symmetric tensor
equivalence recovers the group, but a plain tensor equivalence need not. This
roadmap develops the Etingof–Gelaki classification over an algebraically
closed field of characteristic zero: every group isocategorical to `G` is a
specific modification `G_b` of `G` along a normal abelian `2`-subgroup carrying
an invariant nondegenerate skew form. It then proves categorical-rigidity
criteria, the prime-to-characteristic comparison, the affine
pseudosymplectic counterexamples, and the resulting criterion for ordinary
Hopf-algebra isomorphisms between twists of finite group algebras.

The general twist, gauge-equivalence and representation-category machinery is
not rebuilt here. `QuasiHopfAlgebrasAndTwists` §2.2 owns ordinary Hopf twists
and the induced monoidal equivalence. `NonsymmetricTannakaReconstruction`
§§4.2–4.3 owns twisted fibre functors and the commutativity criterion for a
twist supported on a normal abelian subgroup. This roadmap consumes those
constructions and owns their finite-group classification and rigidity
application.

**Authorship and sources.** Jin-Cheng Guu (`jcguu95@gmail.com`) selected this
scope from EGNO §9.18.1. The roadmap was developed from the sources listed
below, aided by Muse Spark and Codex.

## Conventions and scope

- Unless a section explicitly says otherwise, `k` is algebraically closed of
  characteristic zero and all groups are finite. The primary classification
  is stated over `ℂ`; Etingof–Gelaki Remark 3.8 gives this extension to `k`.
- `Rep_k(G)` is Mathlib's monoidal category `FDRep k G`. An isocategorical
  witness is an equivalence whose forward functor is strong monoidal. The
  inverse strong-monoidal structure is supplied by Mathlib
  `CategoryTheory.Equivalence.inverseMonoidal`.
- Isocategorical means tensor equivalent, not symmetrically tensor
  equivalent. It is stronger than equality of based Grothendieck rings and
  weaker than group isomorphism. No implication from equality of character
  tables, fusion rings, Drinfeld doubles or modular data is used.
- For an abelian group `A`, write `A^∨ = Hom(A,kˣ)`. A skew form is an
  isomorphism `R : A^∨ ≃ A` such that `⟨Rχ,χ⟩=1` for every `χ`; its associated
  bicharacter is `R(χ,ψ)=⟨Rχ,ψ⟩`. Nondegeneracy is the isomorphism condition,
  not merely trivial diagonal values.
- A normalized `2`-cocycle `J` on `A^∨` represents the form when
  `R(χ,ψ)=J(χ,ψ)/J(ψ,χ)`. Through the primitive idempotents of `k[A]`, the same
  symbol denotes the corresponding Drinfeld twist in `k[A]⊗k[A]`. These two
  carriers and their conversion are always distinguished in formal statements.
- If `A ◁ G`, put `K=G/A`. The `K`-action on `A` and `A^∨` is induced by
  conjugation. Group cohomology uses this action; it is not silently replaced
  by trivial coefficients.

## Layer 0: tensor equivalence and Hopf twists

### 0.1 Isocategorical groups

Define `Isocategorical k G₁ G₂` by a monoidal equivalence
`FDRep k G₁ ≌ FDRep k G₂`. Prove reflexivity, symmetry and transitivity using
the native composition and inverse monoidal structures. Define
`CategoricallyRigid k G` to mean that every finite `H` isocategorical to `G`
is group-isomorphic to `G`. Prove invariance under group isomorphism and
transport of witnesses under field isomorphism within the stated scope.

Record the comparison hierarchy:

1. a symmetric monoidal equivalence determines a group isomorphism by
   Tannakian reconstruction;
2. a monoidal equivalence gives an isomorphism of based Grothendieck rings;
3. the converse in (2) fails, for example for the dihedral and quaternion
   groups of order eight;
4. those two groups are not isocategorical.

The last statement is eventually reproved from §2.1, not inferred from their
character tables. *Needs:* Mathlib `FDRep`, monoidal equivalences and
`NonsymmetricTannakaReconstruction` §4.1. Source: [EG] Definition 1.1 and
Remark 1.5; [EGNO] §9.18.1.

### 0.2 The Hopf-twist criterion

Prove that finite groups `G₁,G₂` are isocategorical exactly when there is a
normalized Drinfeld twist `J` for `k[G₁]` and a Hopf-algebra isomorphism
`k[G₁]^J ≅ k[G₂]`. In the forward direction, compose the tensor equivalence
with the forgetful functor of `Rep_k(G₂)` and reconstruct its Hopf algebra. In
the reverse direction, use the identity-on-underlying-modules equivalence for
a twist and restriction along the Hopf isomorphism.

The Hopf isomorphism need not preserve the triangular structures. Requiring
it to do so would incorrectly force a symmetric equivalence at this stage.
*Needs:* 0.1; `QuasiHopfAlgebrasAndTwists` §2.2;
`NonsymmetricTannakaReconstruction` §§2.2 and 4.2–4.3. Source: [EG] Lemma 3.1.

## Layer 1: normal abelian support and the modified group

### 1.1 Minimal triangular support

For a twist `J` in 0.2 whose twisted group algebra is cocommutative, form
`R^J=J₂₁⁻¹J` and the span `H_J` of its left, equivalently right, tensorands.
Prove that `H_J` is a minimal triangular Hopf subalgebra and is a group algebra
`k[A]` for an abelian subgroup `A≤G`. After a gauge change, arrange
`J∈k[A]⊗k[A]`. Prove that `A` is normal and that conjugation by `G` preserves
the nondegenerate skew form determined by `R^J`.

This section consumes the general R-matrix and gauge formulas; it owns the
support reduction forced by cocommutativity. *Needs:* 0.2;
`HopfBraidingAndDoubles` ordinary R-matrix API;
`QuasiHopfAlgebrasAndTwists` §§2.1–2.2. Source: [EG] Corollary 3.2 and
Propositions 3.3–3.5.

### 1.2 Reduction to a `2`-group

Write `A=A₀×A₁`, where `A₀` is the Sylow `2`-subgroup and `A₁` has odd order.
Split the cohomology class of `J` accordingly. Construct the invariant twist
on `A₁` whose alternating form equals the odd component of `R^J`, and remove
that component without changing the Hopf-algebra isomorphism class. Conclude
that the support can be chosen with `|A|=2^(2m)`.

Prove separately that the existence of a nondegenerate alternating pairing
forces the exponent of the order to be even. Do not infer elementary
abelianness: `A` need not be a vector space over `𝔽₂`. *Needs:* 1.1, primary
decomposition of finite abelian groups and finite-group cohomology. Source:
[EG] Lemma 3.6.

### 1.3 The transgression class

Let `J` represent the invariant class `R̄∈H²(A^∨,kˣ)^K`. For every `g∈K`, prove
that `J^gJ⁻¹` is symmetric and hence a coboundary. Choose a normalized cochain
`z(g):A^∨→kˣ` with `d z(g)=J^gJ⁻¹`, and define

`b̃(g,h)=z(gh)/(z(g)·z(h)^g)`.

Prove that `b̃(g,h)` is a character of `A^∨`, hence an element of `A`, that it
is a `2`-cocycle in `Z²(K,A)`, and that its class is independent of `J`, `z`
and all representatives. This constructs the homomorphism
`τ:H²(A^∨,kˣ)^K→H²(K,A)` and the class `b=τ(R̄)`.

The current Mathlib low-degree group cohomology API does not yet identify
`H²(K,A)` with extension classes; the cochain construction and independence
proofs are targets here, while generic cohomology complexes are consumed.
*Needs:* 1.1–1.2; Mathlib `groupCohomology`; explicit normalized cochains.
Source: [EG] equations (1)–(2), Lemma 2.3 and Lemma 3.7.

### 1.4 The modified extension `G_b`

For `γ∈G`, let `γ̄∈K`. On the underlying set of `G`, define

`γ₁ * γ₂ = b̃(γ̄₁,γ̄₂) γ₁γ₂`.

Prove the group laws, identify `A` as a normal subgroup and `K` as the quotient,
and prove independence up to group isomorphism under replacement of `b̃` by a
cohomologous cocycle. Denote the resulting group by `G_b`. Construct the
grouplikes `z(γ)⁻¹γ` in `k[G]^J`, prove they exhaust all grouplikes, and obtain
a Hopf isomorphism `k[G]^J≅k[G_b]`.

Track left/right action conventions explicitly: reversing the exponent on
`z(h)^g` changes the extension cocycle. *Needs:* 1.3, finite group extensions,
monoid algebras and grouplikes. Source: [EG] equation (3) and the proof of
Theorem 1.3 in §3.

### 1.5 Classification theorem

Prove both directions of the classification:

- every datum `(A,R)` of §§1.1–1.3 produces `G_b` isocategorical to `G`;
- every finite group isocategorical to `G` is isomorphic to a group obtained
  this way.

Package the result as a classification of isomorphism classes, quotienting the
input data by the precise automorphism, gauge and coboundary relations used by
the construction. Do not state only surjectivity of a construction when the
target says classification. *Needs:* 0.2 and 1.1–1.4. Source: [EG] Theorem 1.3.

## Layer 2: categorical rigidity and change of characteristic

### 2.1 Rigidity criteria

Define a finite group to be strongly categorically rigid when every normal
abelian subgroup admitting a nondegenerate invariant skew isomorphism
`A^∨≃A` is trivial. Prove that strong categorical rigidity implies categorical
rigidity. From the classification show that a non-rigid group has a normal
abelian subgroup of order `2^(2m)` with `m≥1` and the specified invariant form.

Deduce categorical rigidity for:

- every group of odd order;
- every group whose order is twice an odd number;
- every finite simple group.

Also recover that the dihedral and quaternion groups of order eight are not
isocategorical. The simple-group conclusion uses absence of a nontrivial
proper normal abelian subgroup; it does not invoke the classification of
finite simple groups. *Needs:* 1.5 and elementary finite-group order
arguments. Source: [EG] Corollary 1.4 and Remark 1.5.

### 2.2 Prime-to-characteristic comparison

For an algebraically closed field `k` of characteristic `p`, define
`p`-isocategorical finite groups using `Rep_k`. If `p∤|G₁||G₂|`, prove that
`G₁,G₂` are `p`-isocategorical exactly when their characteristic-zero
representation categories are isocategorical, with the same data `(A,R,b)`
from Theorem 1.3.

The prime-to-order hypothesis is essential to the semisimple lifting argument
and must be present in the formal signature. No modular-representation
classification when `p` divides a group order is asserted. *Needs:* 1.5,
Maschke semisimplicity and roots-of-unity/scalar-extension comparisons.
Source: [EG] Definition 3.9 and Theorem 3.10.

## Layer 3: affine pseudosymplectic groups

### 3.1 The affine symplectic datum

Let `Y` be an `n`-dimensional vector space over `𝔽₂`, `V=Y⊕Y*` with its
standard symplectic form, `K=Sp(V)` and `G=K⋉V`. Use the symplectic form to
identify `A=V` with `A^∨`, construct the twist
`J((v,f),(v',f'))=(-1)^(⟨v,f'⟩)`, and calculate the class
`b=τ(R̄)∈H²(K,V)`. Define `APs(V)=G_b` and `ASp(V)=K⋉V`.

Keep the base-field roles distinct: `V` is over `𝔽₂`, while the twist and
representation categories are over the characteristic-zero coefficient field
`k`. *Needs:* 1.3–1.4, finite symplectic spaces and semidirect products.
Source: [EG] §4 before Theorem 4.1.

### 3.2 Nontriviality of the extension

For `n≥3`, prove `b≠0`. Restrict to the parabolic
`P=GL(Y)⋉S²Y*`, construct the explicit cocycle
`β∈H²(P,Y*)`, and prove that it is not in the image of the connecting map
`H¹(P,Y)→H²(P,Y*)`. The proof must include:

- the cocycle and restriction calculations of Lemma 4.2;
- nonvanishing after restriction to the one-dimensional subgroup generated by
  the first diagonal form (Lemma 4.4);
- `H¹(S²Y*,Y)^{GL(Y)}=0` for `n≥3` (Lemma 4.5);
- naturality of the long exact sequence used to pass to `H²(P,V)`.

This is a genuine cohomological nontriviality proof, not a small-order matrix
sanity check. *Needs:* 3.1 and the low-degree cohomology exact sequence.
Source: [EG] Theorem 4.1 and Lemmas 4.2–4.5.

### 3.3 Nonisomorphic isocategorical groups

For `n≥3`, prove that `ASp(V)` and `APs(V)` are isocategorical but not
isomorphic. The tensor equivalence follows from 1.5. For nonisomorphism, show
that an isomorphism would preserve the unique normal subgroup `V` of its order
and therefore identify the extension classes, contradicting 3.2.

Construct the projective Weil representation of `APs(V)` and record that, for
`n≥4`, its small degree gives an independent nonisomorphism witness. State
explicitly that the tensor equivalence does not extend to an equivalence of
projective representations. The latter is a distinction check, not an extra
input to Theorem 1.2. *Needs:* 3.1–3.2 and projective representations from
`InductionRestriction`. Source: [EG] Theorem 1.2, Proposition 6.1 and the
discussion following Remark 6.2.

### 3.4 Intrinsic model and pseudosymplectic subgroup

Build the extraspecial central extension `T` of `V`, identify
`Aut₀(T)≅APs(V)`, and match its distinguished projective representation with
the Weil representation. Construct `Ps(V)` as the subgroup of pairs `(g,Q)`
and identify it with the preimage of the appropriate orthogonal group under
`APs(V)→Sp(V)`. This section is downstream structure and is not needed for the
classification proof. *Needs:* 3.3, extraspecial groups and quadratic forms in
characteristic two. Source: [EG] Proposition 6.3 and §6.4.

## Layer 4: ordinary Hopf isomorphisms of triangular twists

### 4.1 Categorical isomorphisms

Define a categorical isomorphism `G₁→G₂` as data `(A,J,f)` where `A◁G₁` is
abelian, `J∈k[A]⊗k[A]` has invariant maximal-rank `R^J`, and
`f:k[G₁]^J≅k[G₂]` is a Hopf isomorphism. Define gauge equivalence and trivial
categorical isomorphisms, and prove that categorical isomorphisms exist exactly
for isocategorical groups. Establish finiteness up to gauge equivalence.

Maximal rank is nondegeneracy of the supported R-matrix; it is not matrix rank
over `k` of the underlying group algebra. *Needs:* 1.1–1.5. Source: [EG]
Definition 5.1.

### 4.2 Hopf-isomorphism criterion

Given twists `J₁,J₂`, classify Hopf isomorphisms
`k[G₁]^{J₁}→k[G₂]^{J₂}`. Prove that every such map factors as a triangular Hopf
isomorphism followed by a categorical isomorphism `(J,A,f)`, and that an
isomorphism exists exactly when `J·f⁻¹(J₂)` is gauge equivalent to `J₁`.

Preserve the order of twist multiplication and pullback in the formal theorem;
commuting these factors is not justified. *Needs:* 4.1 and the exact gauge
comparison of `QuasiHopfAlgebrasAndTwists` §2.2. Source: [EG] Theorem 5.2.

### 4.3 Strong rigidity and triangular structures

If either `G₁` or `G₂` is strongly categorically rigid, prove that every Hopf
isomorphism between their twisted group algebras is automatically an
isomorphism of the corresponding triangular Hopf algebras. State the result
with the triangular structures as data; an ordinary Hopf isomorphism cannot
preserve an unnamed R-matrix. *Needs:* 2.1 and 4.2. Source: [EG]
Corollary 5.3.

## Dependency map and non-goals

- `QuasiHopfAlgebrasAndTwists` §§2.1–2.2 supplies normalized twists, gauge
  equivalence, twisted coproducts and monoidal equivalences of modules.
- `NonsymmetricTannakaReconstruction` §§2.2 and 4.1–4.3 supplies
  reconstruction, twisted fibre functors and the normal-abelian commutativity
  criterion.
- `HopfBraidingAndDoubles` supplies ordinary triangular Hopf and R-matrix
  conventions. Equality or braided equivalence of doubles is not used as an
  isocategorical criterion.
- `InductionRestriction` supplies projective representations and twisted group
  algebras. A Drinfeld twist of the coproduct is not a twisted group-algebra
  multiplication.
- Generic finite-group extension and cohomology complexes are consumed from
  Mathlib and the relevant algebraic-topology roadmaps. The missing explicit
  transgression-to-extension comparison is built in §§1.3–1.4.
- This roadmap does not classify all monoidal autoequivalences of `Rep(G)`, all
  triangular semisimple Hopf algebras, or all groups with equivalent character
  tables. It does not claim a modular-characteristic theorem when `p∣|G|`.

## References

- [EG] P. Etingof and S. Gelaki, *Isocategorical Groups*, International
  Mathematics Research Notices 2001, no. 2, 59–76,
  arXiv:[math/0007196](https://arxiv.org/abs/math/0007196). Definition 1.1,
  Theorems 1.2–1.3, Corollary 1.4, Lemma 3.1, Theorems 3.10, 4.1 and 5.2,
  Corollary 5.3, and §6.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor
  Categories*, Mathematical Surveys and Monographs 205, AMS, 2015,
  §9.18.1.
