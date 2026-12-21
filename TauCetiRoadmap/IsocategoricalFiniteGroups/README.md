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

`QuasiHopfAlgebrasAndTwists` supplies ordinary twists and their monoidal
module equivalences. `NonsymmetricTannakaReconstruction` supplies twisted
fibre functors and the normal-abelian commutativity criterion.
`FiniteTensorAndExactModuleCategories` supplies the dimension invariance used
in the change-of-characteristic comparison. This roadmap builds their
finite-group classification and rigidity applications.

Layers 0–1 construct the tensor-equivalence, support and modified-group
classification. Layer 2 develops rigidity and change of characteristic.
Layer 3 builds the affine pseudosymplectic family, and Layer 4 derives the
ordinary Hopf-isomorphism criterion.

## Conventions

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
  Use `e_χ=|A|⁻¹∑_{a∈A}χ(a)⁻¹a`, so evaluation by `ψ` gives `δ_{ψ,χ}`.
  [EG] §2.2, printed p. 5, omits the inverse character value in its
  idempotent formula; that formula is not inverse to character evaluation
  as printed. The conversion here uses the corrected Fourier idempotents.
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
   Tannakian reconstruction, after identifying the two neutral fibre
   functors by a tensor isomorphism;
2. a monoidal equivalence gives an isomorphism of based Grothendieck rings;
3. the converse in (2) fails, for example for the dihedral and quaternion
   groups of order eight;
4. those two groups are not isocategorical.

The last statement is eventually reproved from §2.1, not inferred from their
character tables. For the symmetric equivalence, apply the tensor-isomorphism
torsor to the forgetful fibre and the fibre pulled back along the equivalence.
A torsor under a finite group over algebraically closed `k` has a `k`-point,
so the two fibres are tensor-isomorphic; no canonical point is required.

*Needs:* Mathlib `FDRep`, monoidal equivalences;
`NonsymmetricTannakaReconstruction` §4.1; `MotivesAndAlgebraicCycles` §6.8
for the tensor-isomorphism torsor. Source: [EG2] Lemma 3.2; [EG] Definition 1.1 and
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
Prove that `H_J` is a minimal triangular Hopf subalgebra of `k[G]^J`,
isomorphic to the group algebra of an abstract abelian group. Replace `J`
by a twist `Ĵ∈H_Ĵ⊗H_Ĵ` with a triangular Hopf isomorphism
`k[G]^J≅k[G]^Ĵ`. Only after this replacement identify `H_Ĵ=k[A]`
for an abelian subgroup `A≤G` of the original group. Prove that `A` is
normal and that conjugation preserves the nondegenerate skew form.

This section owns three additional support-reduction lemmas, in the finite,
semisimple, algebraically closed characteristic-zero setting:

1. For the minimal triangular subalgebra `(H_J,R^J)`, the R-matrix induces
   a Hopf isomorphism to its dual with opposite coproduct. Together with
   cocommutativity this proves commutativity. Source: [EG] Proposition 3.3
   and its proof, with the R-pairing attributed there to [R].
2. For this minimal triangular algebra with Drinfeld element `u=1`, construct
   a normalized twist `J′∈H_J⊗H_J` for `(H_J,Δ^J)`. In the commutative,
   cocommutative group-algebra model of this Hopf algebra, `J′` is a
   2-cocycle on the dual of the abstract abelian group, with
   `(J′)₂₁⁻¹J′=R^J`. Its inverse is also a twist in this commutative
   model; applying that inverse after `J` gives the original-group-algebra
   twist `J(J′)⁻¹` used below. Source: [EG] proof of Proposition 3.4;
   [EG1] arXiv:q-alg/9712033v1, Theorem 2.2, supplies the general
   semisimple triangular classification of which this is a special case.
3. Every normalized symmetric twist of `k[G]` is gauge equivalent to `1`:
   there is a unit `x` with `ε(x)=1` trivializing it. Apply this to the
   residual twist `J(J′)⁻¹` in the successive-twist construction, and
   transport `J′` along the resulting triangular Hopf isomorphism to obtain
   `Ĵ`. Source: [EG] proof of Proposition 3.4 and the gauge convention in §2;
   [EG2] arXiv:math/9905168v2, Corollary 3.3. Its proof uses Lemma 3.2
   to identify the two symmetric fibre functors and produce the invertible
   gauge element; counit normalization follows from the normalized twist.

The general minimal R-pairing and symmetric-twist coboundary theorem are
also specified in `TriangularHopfClassification` §§2.1 and 2.3. Coordinate
these two prerequisite lemmas with that supplier: once either contribution
integrates them, the other consumes that implementation rather than keeping
a second owner. The local application is the cocommutative support reduction;
an ordinary R-matrix API alone does not supply these lemmas.
A proof via neutral fibre functors must additionally exhibit
the isomorphism of the two fibres over the algebraically closed field.

This section consumes the general R-matrix and gauge formulas; it owns the
support reduction forced by cocommutativity. *Needs:* 0.2;
`HopfBraidingAndDoubles` §1.1; the three support-reduction lemmas above;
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
`z(g):A^∨→kˣ` using the explicit source convention
`d_source z(x,y)=z(xy)/(z(x)z(y))`. For trivial multiplicative coefficients,
Mathlib's `groupCohomology.d₁₂` instead has
`d_native z(x,y)=z(x)z(y)/z(xy)`, so `d_source=(d_native)⁻¹`.
Choose `d_source z(g)=J^gJ⁻¹`, equivalently
`d_native z(g)=(J^gJ⁻¹)⁻¹`, and define

`b̃(g,h)=z(gh)/(z(g)·z(h)^g)`.

Prove that `b̃(g,h)` is a character of `A^∨`, hence an element of `A`, that it
is a `2`-cocycle in `Z²(K,A)`, and that its class is independent of `J`, `z`
and all representatives. Specify the cochain action so that
`(z(r)^h)^g=z(r)^(gh)`. The character calculation is
`d_source b̃(g,h)=(J^(gh)J⁻¹)/((J^gJ⁻¹)(J^hJ⁻¹)^g)=1`.
The cocycle law follows by cancellation: both
`b̃(g,h)b̃(gh,r)` and `b̃(h,r)^g b̃(g,hr)` equal
`z(ghr)/(z(g)z(h)^g z(r)^(gh))`. Normalization and the character
identification must be proved in their stated carriers.
This constructs the homomorphism
`τ:H²(A^∨,kˣ)^K→H²(K,A)` and the class `b=τ(R̄)`.

At the pin, Mathlib does not identify
`H²(K,A)` with extension classes; its low-degree differential is in
`Mathlib/RepresentationTheory/Homological/GroupCohomology/LowDegree.lean`.
The source/native differential conversion above is part of the adapter;
 the cochain construction and independence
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

Retain the full classification of group isomorphism classes, with an honest
quotient contract. Let `D_G` be the admissible data `(A,R)` with the choices
needed for §§1.3–1.4. Define `d∼d′` exactly when the constructed groups
`G_{b(d)}` and `G_{b(d′)}` are group-isomorphic. Prove this is an equivalence
relation, descend the construction, and prove a bijection
`D_G/∼ ≃ {group isomorphism classes isocategorical to G}`. Well-definedness
and injectivity use the definition of `∼`; surjectivity and membership are
the two parts of [EG] Theorem 1.3. This quotient packaging is a consequence
of the theorem, not a finer parametrisation asserted by the source.

Automorphisms of `G`, gauge changes and extension coboundaries yield
identifications but are not claimed to generate all fibres. Preserve those
invariance lemmas separately. *Needs:* 0.2 and 1.1–1.4; quotient by an
equivalence relation. Source: [EG] Theorem 1.3 (two construction/exhaustion
statements); the quotient contract above is the explicit derived target.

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
isocategorical. For a nonabelian simple group, the support can be neither a nontrivial
proper normal subgroup nor the whole group. For an abelian simple group,
which is cyclic of prime order, every alternating bicharacter on its cyclic
dual is trivial and cannot be nondegenerate on a nontrivial group. This
includes the order-two case and uses no classification of finite simple groups. *Needs:* 1.5 and elementary finite-group order
arguments. Source: [EG] Corollary 1.4 and Remark 1.5; strong categorical
rigidity is defined in section 5 of [EG], immediately before Corollary 5.3.

### 2.2 Prime-to-characteristic comparison

For an algebraically closed field `k` of characteristic `p`, define
`p`-isocategorical finite groups using `Rep_k`. If `p∤|G₁||G₂|`, prove that
`G₁,G₂` are `p`-isocategorical exactly when their characteristic-zero
representation categories are isocategorical, with the same data `(A,R,b)`
from Theorem 1.3.

The primary Theorem 3.10 is stated for two groups of the same order `n`.
Retain the displayed formulation for arbitrary `G₁,G₂` by first proving the
same-order adapter: a monoidal equivalence preserves the based fusion ring
and its Frobenius–Perron dimension, while Maschke and the regular
representation give `FPdim(Rep_k(G))=|G|` when `char k` is prime to `|G|`.
The same calculation applies over `ℂ`. If the two group orders differ,
both isocategoricality assertions are false; if they agree, apply exactly
[EG] Theorem 3.10. This adapter is owned here and consumes
FiniteTensorAndExactModuleCategories §0.5, rather than attributing the
stronger quantifier to the primary theorem.

The prime-to-order hypothesis is essential to the semisimple lifting argument
and must be present in the formal signature. No modular-representation
classification when `p` divides a group order is asserted. *Needs:* 1.5,
Maschke semisimplicity, FiniteTensorAndExactModuleCategories §0.5 and
roots-of-unity/scalar-extension comparisons.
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
`k`.

The standard matrix action is provided in `Suggested.lean` by
`symplecticTranslationAction`, on the translation group `SymplecticTranslations n =
Multiplicative (Fin (n+n) → ZMod 2)`. It transports each element of
`TauCeti.GLSymplecticFin n (ZMod 2)` through
`Matrix.GeneralLinearGroup.toLin`, its additive equivalence and
`AddEquiv.toMultiplicative`. The lemma `symplecticTranslationAction_apply` states
that its underlying additive action is matrix multiplication `g *ᵥ v`.
`AffineSymplectic n` is the semidirect product with this specified action;
`affineSymplecticFintype` supplies finiteness via the product bijection and the
finite translation and matrix groups.

The explicit-family contract `affineSymplectic_nonrigid` states
`¬ CategoricallyRigid ℂ (AffineSymplectic n)` for `3 ≤ n`, beside
`exists_nonrigid`. Its proof is an admitted roadmap obligation of §3.3; the contract here states
the interface. Prove the comparison of this standard-coordinate group with
`ASp(Y⊕Y*)` after a symplectic basis choice; retain the twist, transgression and
`APs(V)` constructions above and the nonisomorphism proof of §§3.2–3.3.
The action is fixed by the matrix group, so an arbitrary-action statement would
not express [EG] Theorem 1.2.

*Needs:* §§1.3–1.4; Mathlib's matrix general-linear group, additive equivalences
and semidirect products; Tau Ceti `GLSymplecticFin` in
`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Basic.lean`;
finite symplectic spaces. Source: [EG] Theorem 1.2 and §4; the displayed twist
is in the proof of Lemma 4.2.

### 3.2 Nontriviality of the extension

For `n≥3`, prove `b≠0`. Restrict to the parabolic
`P=GL(Y)⋉U`, where `U` is the additive group of self-adjoint linear maps
`Y→Y*` (symmetric bilinear forms, denoted `S²Y*` in [EG]), construct the explicit cocycle
`β∈H²(P,Y*)`, and prove that it is not in the image of the connecting map
`H¹(P,Y)→H²(P,Y*)`. The proof must include:

- the corrected full cochain calculation described below, with values in
  `Y*`, its cocycle law and its restriction to `U×U` (Lemma 4.2 requires
  a correction on the full parabolic);
- nonvanishing after restriction to the one-dimensional subgroup generated by
  the first diagonal form (Lemma 4.4);
- `H¹(S²Y*,Y)^{GL(Y)}=0` for `n≥3` (Lemma 4.5);
- naturality of the long exact sequence used to pass to `H²(P,V)`.

Use the source's cochain on the full parabolic, rather than its truncated
equations (8)–(9). For `p=ul`, with binary coordinates `y_j` lifted to integers,
put `z(p)(y,f)=i^(Q_u(y))`, where
`Q_u(y)=2∑_{m<j}u_mj y_m y_j+∑_j u_jj y_j²`.
Define `β̃(p,q)=z(pq)/(z(p)z(q)^p)`. The action on cochains is pullback by
`p⁻¹`; on these functions it evaluates `z(q)` at `l⁻¹y`. For `q=u′l′`,
write `t=l⁻ᵀu′l⁻¹`; then the exponent is
`Q_{u+t}(y)−Q_u(y)−Q_{u′}(l⁻¹y)`, with the binary sum `u+t` and binary
coordinates of `l⁻¹y` formed before their integer lifts.
Show this ratio is a character of `Y`, independent of `f`, hence in `Y*`.
Its character property follows from the coboundary cancellation in §1.3,
and its cocycle law follows from the same full cochain identity there.
For `l=1`, the exponent reduces to the diagonal carry and gives
`β̃(u,u′)_j=u_jj u′_jj` in additive `𝔽₂` coordinates.
For general `l`, retain the additional character with exponent
`Q_t(y)−Q_{u′}(l⁻¹y)`; dropping it is invalid.

**Source error and negative control.** [EG] equations (8)–(9) and the proof
of Lemma 4.2, printed pp. 10–11, incorrectly extend the diagonal carry to
all of `P×P`. At `n=3`, take `l=I+E₁₂`, `u=E₁₁`, `v=E₂₂`.
For that truncated formula, the cocycle identity at `(l,u,v)` has left side
`e₂*` and right side `0`. The full cochain ratio instead gives
`β̃(l,u+v)=e₂*`, restoring the missing term. This negative control does
not replace the general character, cocycle and nonvanishing proofs.

Retain the natural conjugation action of `GL(Y)` on these self-adjoint maps.
In characteristic two, do not replace `U` by a polynomial symmetric-square
carrier or by the diagonal `v↦B(v,v)` without constructing the exact
comparison: a nonzero alternating form has zero diagonal.

This is a genuine cohomological nontriviality proof, not a small-order matrix
sanity check. *Needs:* 3.1 and the low-degree cohomology exact sequence.
Source: [EG] Theorem 4.1 and Lemmas 4.2–4.5.

### 3.3 Nonisomorphic isocategorical groups

For `n≥3`, prove that `ASp(V)` and `APs(V)` are isocategorical but not
isomorphic. The tensor equivalence follows from 1.5. Consume
`TauCeti.GLSymplecticFin.isSimpleGroup_quotient_center_of_two_le`
(`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Simple.lean`)
for the simplicity of the central quotient: its hypotheses are `2 ≤ n` and
either `3 ≤ n` or an element of the field distinct from zero and one. Consume
`TauCeti.GLSymplecticFin.mem_center_iff`
(`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Center.lean`)
for the scalar description of the centre, and
`Matrix.card_symplecticGroup_field`
(`TauCeti/LinearAlgebra/SymplecticGroup/Card.lean`) for the finite order.

The local targets are to identify `Sp(Y⊕Y*)` with
`TauCeti.GLSymplecticFin n (ZMod 2)`, deduce that its centre is trivial
because `c²=1` over `𝔽₂` forces `c=1`, and construct its group comparison with
`Matrix.symplecticGroup (Fin n) (ZMod 2)` to transport the order formula.
Transport simplicity and the order formula to the chosen geometric model. Derive `|Sp_{2n}(𝔽₂)|>|V|=2^{2n}` from
`2^{n²} ∏_{i=1}^{n}(2^{2i}−1)`; this uses the existing order theorem,
not a second construction of that theorem. For `n=3` the two orders are
`1451520` and `64`.

In both extensions, a normal subgroup of order `|V|` has normal image in
the simple quotient. That image cannot be the whole quotient by the order
inequality, so the subgroup is `V`. Prove this unique-normal-subgroup
argument. An abstract isomorphism therefore preserves `V` and induces
compatible automorphisms on the kernel and quotient. Track their induced
transport of extension classes: transport preserves the zero class,
contradicting the nonzero class from §3.2. Do not infer equality of
fixed-coordinate classes without recording these automorphisms.
Source: [EG] §4, the paragraph immediately after Theorem 4.1.

Construct the irreducible projective Weil representation of `APs(V)` of
degree `2^n`. Outside the formal targets, record the independent
Landazuri–Seitz comparison for `n≥4`, as reported by [EG] §6 item 2:
`ASp(V)` has no irreducible nontrivial projective representation of degree
`2^n` or smaller. [LS] is cited through [EG]; the passage from `Sp(V)` to `ASp(V)`
requires a restriction argument controlling projective representations on
`V`. That comparison is outside the proof targets of this section. State
explicitly that the tensor equivalence does not extend to an equivalence of
projective representations. The latter is a distinction check, not an extra
input to Theorem 1.2. *Needs:* 3.1–3.2; `TauCeti.GLSymplecticFin.isSimpleGroup_quotient_center_of_two_le`,
`TauCeti.GLSymplecticFin.mem_center_iff`, `Matrix.card_symplecticGroup_field`;
the local model/centre,
unique-normal-subgroup and extension-transport targets above;
`InductionRestriction` §7.2. Source: [EG] Theorem 1.2, Proposition 6.1 and the
discussion following Remark 6.2.

### 3.4 Intrinsic model and pseudosymplectic subgroup

Build the extraspecial Heisenberg group `E` of order `2^{2n+1}`, then
its central product `T=(E×ℤ/4)/⟨(−1,2)⟩`. Prove `|T|=2^{2n+2}` and
`Z(T)≅ℤ/4`; `T` itself is not extraspecial. Define `Aut₀(T)` to consist
of automorphisms fixing the centre pointwise, identify `Aut₀(T)≅APs(V)`, and match its distinguished projective representation with
the Weil representation. Construct `Ps(V)` as the subgroup of pairs `(g,Q)`
and identify it with the preimage of the appropriate orthogonal group under
`APs(V)→Sp(V)`. This section is downstream structure and is not needed for the
classification proof. *Needs:* 3.3, extraspecial groups and quadratic forms in
characteristic two. Source: [EG] Proposition 6.3 and §6 item 4.

## Layer 4: ordinary Hopf isomorphisms of triangular twists

### 4.1 Categorical isomorphisms

Define a categorical isomorphism `G₁→G₂` as data `(J,A,f)` where `A◁G₁` is
abelian, `J∈k[A]⊗k[A]` has invariant maximal-rank `R^J`, and
`f:k[G₁]^J≅k[G₂]` is a Hopf isomorphism. Use the §2 convention `Δ^J(a)=J⁻¹Δ(a)J` and
`J^x=Δ(x)J(x⁻¹⊗x⁻¹)` for a unit `x` with `ε(x)=1`.
The resulting triangular Hopf isomorphism is `Ad(x):k[G₁]^J→k[G₁]^{J^x}`.
Define the gauge relation on categorical isomorphisms to be generated by
`(J,A,f)∼(J^x,A′,f∘Ad(x)⁻¹)` whenever the transformed triple is admissible;
`A′` is its minimal support. Do not assert that an arbitrary conjugate of
`k[A]` is a subgroup algebra. Define trivial to mean equivalent to
`(1,1,f)` with `f` induced by a group isomorphism. Prove that categorical
isomorphisms exist exactly for isocategorical groups. Establish finiteness up to gauge equivalence.

Maximal rank is nondegeneracy of the supported R-matrix; it is not matrix rank
over `k` of the underlying group algebra. *Needs:* 1.1–1.5. Source: [EG]
Definition 5.1.

### 4.2 Hopf-isomorphism criterion

Given twists `J₁,J₂`, classify Hopf isomorphisms
`k[G₁]^{J₁}→k[G₂]^{J₂}`. Prove that every such map factors as a triangular Hopf
isomorphism followed by a categorical isomorphism `(J,A,f)`, and that an
isomorphism exists exactly when there exists a categorical isomorphism
`(J,A,f):G₁→G₂` such that `J·(f⁻¹⊗f⁻¹)(J₂)` is gauge equivalent to `J₁`.
Here the inverse Hopf map is applied to both tensor factors, and the product
is taken in this order.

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

## Worked examples and completion contract

**Check: different supports, the same output class.** For
`D₈=⟨r,s | r⁴=s²=1, srs=r⁻¹⟩`, put `a=r²`, `b=s` and
`A={1,a,b,ab}`. Write characters of `A` as `χ=(χ₁,χ₂)∈𝔽₂²`.
Conjugation by the nontrivial quotient element acts on characters as
`T(χ₁,χ₂)=(χ₁,χ₁+χ₂)`. Choose
`J(χ,ψ)=(-1)^(χ₁ψ₂)` and `z(q)(χ)=i^χ₁`. The ratio
`J(Tχ,Tψ)/J(χ,ψ)=(-1)^(χ₁ψ₁)` equals both `d_source z(q)` and `d_native z(q)` in this order-two example.
Consequently `b̃(q,q)(χ)=(-1)^χ₁`, which is the element `a` of `A`.
The modified multiplication on coordinates `r^i s^j` is
`(i,j)⋆(k,l)=(i+(-1)^j k+2(i mod 2)(k mod 2) mod 4, j+l mod 2)`.
The assignments from the original group `r↦r⋆s`, `s↦s` satisfy the
D₈ relations and give a bijective homomorphism to the modified group.
Thus this order-four support and the trivial support have the same output
isomorphism class. Their different support orders prevent identification
by group automorphisms, gauge transformations or extension coboundaries.
This finite calculation distinguishes admissible support data from
nonrigidity: an admissible datum alone does not imply nonrigidity.

**Check: inverse differential at order four.** Let `A^∨=(ℤ/4)²`,
`J(x,y)=i^(x₁y₂)`, and `T(x₁,x₂)=(x₁+x₂,x₂)`.
With `ζ=exp(πi/4)`, the incorrect choice `z₋(x)=ζ^(−x₂²)` has
`d_native z₋=J(Tx,Ty)/J(x,y)` rather than its inverse.
At `x=y=(0,1)`, the coefficient of `Δ^J(z₋⁻¹g)` is `−i`, whereas
that of `(z₋⁻¹g)⊗(z₋⁻¹g)` is `i`.
The correct choice `z₊(x)=ζ^(x₂²)` satisfies
`d_native z₊=(J(Tx,Ty)/J(x,y))⁻¹`; both coefficients are `−i`.
This fixes the choice in §1.3 while retaining the grouplikes and modified
product of §1.4. Integer representatives modulo four define these cochains;
the identities hold on all pairs, not only the displayed pair.

**Check: scalar convention.** The definition of `Isocategorical` does not
ask for a `k`-linear functor. Prove that a strong-monoidal equivalence of
these additive categories is semilinear for the field automorphism `σ`
induced on `End(𝟙)=k`. Composing with scalar transport along `σ⁻¹` yields
a `k`-linear tensor equivalence. This normalization is a target needed when
applying the `k`-linear reconstruction theorem in §0.2; it is not assumed
from a bare monoidal structure without proof.

`Suggested.lean` contains proved closure sanity checks, the natural matrix
action and finite affine-symplectic carrier, and six explicitly unproved
headline contracts: odd-order rigidity, twice-odd-order rigidity,
simple-group rigidity, the `D₈/Q₈` distinction, the explicit affine-symplectic family for `n≥3`, and the
prime-to-characteristic comparison. These contracts
are roadmap proof obligations. The retained `exists_nonrigid` statement is
a proved consequence/sanity check of `affineSymplectic_nonrigid` at `n=3`,
so it has no independent deep proof obligation; it still depends on the
admitted family theorem. Full completion also
requires the actual support, transgression, modified group and quotient
classification in §§1.1–1.5, the §3.2 nonvanishing proof and §3.3 extension
comparison, and the §4.2 quantified factorization theorem. None of these
goals is discharged by the simpler consequence signatures.

## Scope and ownership

This roadmap owns the finite-group support, transgression, modified-group
classification, rigidity and ordinary Hopf-isomorphism applications. General
twist, reconstruction and representation APIs are consumed from the supplier
contracts below. The general minimal triangular-support and symmetric-twist
lemmas overlap `TriangularHopfClassification` §§2.1 and 2.3; their use and
coordination are specified in §1.1.

This roadmap does not classify all monoidal autoequivalences of `Rep(G)`, all
triangular semisimple Hopf algebras, or all groups with equivalent character
tables. It does not claim a modular-characteristic theorem when `p∣|G|`.

## Exact supplier contracts

### From QuasiHopfAlgebrasAndTwists

Sections 2.1–2.2 supply normalized twists, gauge equivalence, twisted
coproducts and monoidal equivalences of modules.

### From NonsymmetricTannakaReconstruction

Sections 2.2 and 4.1–4.3 supply reconstruction, twisted fibre functors and the
normal-abelian commutativity criterion.

### From MotivesAndAlgebraicCycles

Section 6.8 supplies the tensor-isomorphism torsor for two neutral fibre
functors used in §0.1; the finite-group specialization has a point over the
algebraically closed coefficient field.

### From HopfBraidingAndDoubles

Section 1.1 supplies ordinary triangular Hopf and R-matrix conventions.
Equality or braided equivalence of doubles is not used as an isocategorical
criterion.

### From InductionRestriction

Section 7.2 supplies the projective representations and factor sets consumed
in §3.3. Section 7.3 is cited only for comparison: its twisted group-algebra
multiplication differs from a Drinfeld twist of the coproduct.

### From FiniteTensorAndExactModuleCategories

Section 0.5 supplies abstract Frobenius–Perron dimension invariance for §2.2;
this roadmap owns the regular-representation order calculation and same-order
adapter.

### From Mathlib and Tau Ceti

Mathlib supplies generic finite-group extension and cohomology complexes;
the explicit transgression-to-extension comparison is built in §§1.3–1.4.
Its general-linear group, additive-equivalence and semidirect-product APIs
support the natural affine-symplectic carrier of §3.1. Tau Ceti supplies
`GLSymplecticFin` and the simplicity, centre and finite-order declarations
named with their exact hypotheses and files in §3.3.

## References

- [EG] P. Etingof and S. Gelaki, *Isocategorical Groups*, International
  Mathematics Research Notices 2001, no. 2, 59–76,
  arXiv:[math/0007196v1](https://arxiv.org/abs/math/0007196v1). All numbered
  locators here use arXiv v1; the journal citation is bibliographic and its
  numbering is not used for the locators. Definition 1.1,
  Theorems 1.2–1.3, Corollary 1.4, Lemma 3.1, Theorems 3.10, 4.1 and 5.2,
  Corollary 5.3, and §6.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor
  Categories*, Mathematical Surveys and Monographs 205, AMS, 2015,
  §9.18.1.

- [R] D. E. Radford, *Minimal quasitriangular Hopf algebras*, Journal of
  Algebra 157 (1993), 285–315. Indirect attribution through [EG] Proposition 3.3.
- [EG1] P. Etingof and S. Gelaki, *Some Properties of Finite Dimensional
  Semisimple Hopf Algebras*, Mathematical Research Letters 5 (1998), 191–197.
  arXiv:[q-alg/9712033v1](https://arxiv.org/abs/q-alg/9712033v1),
  Theorem 2.2. [EG] Proposition 3.4 cites this result as Theorem 2.1;
  the theorem number used here is that of arXiv v1.
- [EG2] P. Etingof and S. Gelaki, *The Classification of Triangular Semisimple
  and Cosemisimple Hopf Algebras Over an Algebraically Closed Field*, IMRN
  2000, no. 5, 223–234.
  arXiv:[math/9905168v2](https://arxiv.org/abs/math/9905168v2), Lemma 3.2
  and Corollary 3.3.
- [LS] V. Landazuri and G. Seitz, *On the minimal degrees of projective
  representations of the finite Chevalley groups*, Journal of Algebra 32
  (1974), 418–443. Indirect comparison through [EG] §6 item 2.
