# Roadmap: tensor group actions, equivariantization and de-equivariantization

**Summary.** This roadmap builds coherent finite-group actions on tensor
categories, their categories of equivariant objects and crossed products, and
the inverse de-equivariantization construction. Over an algebraically closed
field of characteristic zero, a fusion category with a central embedding of
Rep(G), fully faithful after forgetting the centre, is the equivariantization
of a fusion category with a G-action. In the braided setting the correct
inverse object is a braided G-crossed category; an ordinary braiding on the
inverse is obtained when Rep(G) lies in the Müger centre.
The basic coherent-action data, equivariant tensor product, unit and
forgetful functor, and Hopf-automorphism smash comparison work for arbitrary
discrete groups; finite-group dimension and averaging conclusions are stated
separately.

FiniteTensorAndExactModuleCategories supplies finite abelian categories and
exact module categories. TensorMoritaAndCentres supplies balanced products,
central algebras and Morita transport. BraidedFusionAndModularData supplies
braided fusion categories and centralizers; CohomologyOfGroups and
InductionRestriction supply the projective stabilizer representations used
to classify equivariant simple objects. SheafTheoreticSmithTheory §7.3 supplies the underlying category of
equivariant objects. HopfologicalAlgebra §§2.1, 3.1, QuantumGroups §8.5
and HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2 supply the algebra/module,
braiding, dual and pivot inputs for §1.1a. Layer 0 constructs coherent tensor actions;
Layer 1 builds equivariantization and crossed products; Layer 2 constructs
and inverts de-equivariantization; Layer 3 gives the braided G-crossed
comparison and its centralizer consequences. Sections 0.3–0.4 add local
modules and their equivariant compatibility; Layer 4 compares vertex operator
algebra extensions with local modules, conditional on the vertex-tensor
suppliers. Layer 5 treats semilinear actions of a finite Galois group and descent of linear and tensor categories: an
idempotent complete K-linear additive category D is recovered from its extension D_L as (D_L)^Γ, and every semilinear
action on an idempotent complete L-linear additive category arises in this way (5.3). The canonical VOA/module specification is
VertexOperatorAlgebrasAndTensorCategories. The generic tensor constructions
are independent of this conditional VOA application.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources.

## Conventions

G is a finite group except in the basic constructions of §0.1, the tensor
product, unit and forgetful functor of §1.1, and §1.1a, where G is an arbitrary
discrete group; multiplication is ordered gh. Induction, its adjunctions,
finiteness, averaging, semisimplicity and FP-dimension conclusions in §1.1
retain finite G.
The action constructions of §0.1 and the abelian and tensor constructions
of §§1.1/1.1a are over an arbitrary field k. Unless a section explicitly
specifies a different field, the
remaining constructions in Layers 0–1, including §§0.2–0.4, 1.2 and 1.3,
are over an algebraically closed field of arbitrary characteristic. Their
finite-category and FP-dimension conclusions retain the algebraically
closed field hypotheses of the named finite-tensor suppliers.
Full faithfulness of the Rep_k(G) embedding requires End_C(1)=k explicitly;
Layer 5 is over an arbitrary field K with a finite Galois extension L;
fusion and inverse-construction results in Layers 2–3 use an algebraically
closed field of characteristic zero. General finite tensor categories are
not assumed semisimple. A coherent action consists of exact k-linear strong
monoidal autoequivalences T_g, monoidal isomorphisms
`η_{g,h}`: T_g T_h → `T_{gh}`, and a unit comparison T_e → Id. The tensorator
of T_g points `T_g(X) ⊗ T_g(Y) → T_g(X ⊗ Y)`.
Source: [EGNO] Definitions 2.7.1–2.7.2 and 4.15.1. Composition of natural
transformations is written right-to-left.

An equivariant object has u_g: T_g(X) → X with
u_g T_g(u_h) = `u_{gh}` `η_{g,h,X}` and the specified unit condition.
All comparisons retain this coherence data, not just a homomorphism into
isomorphism classes of autoequivalences. Central structures on A are
written γ_X: X ⊗ A → A ⊗ X; converting a right A-action ρ_X to a left
action uses ρ_X γ_X⁻¹. Compare explicitly with the orientation of the
existing Drinfeld-centre API: for central A its native
`HalfBraiding.β X` points `A⊗X≅X⊗A`, so `γ_X=(β X).inv`.

## Layer 0: coherent actions and transport

### 0.1 Action objects, morphisms and equivalences

For any discrete group G, construct the action category using existing functor, natural isomorphism
and monoidal-functor structures. State and prove the associativity and unit
diagrams for η, the compatibility with each tensorator, and the action on
morphisms. An action-intertwining tensor functor F has isomorphisms
F T_g → S_g F satisfying the η and unit diagrams. Supply transformations,
composition, equivalences, restriction along group homomorphisms and
transport along tensor equivalences. A braided action requires every T_g
to preserve the specified braiding; a pivotal action requires preservation
of the specified pivotal structure, not mere preservation of dual objects.
*Needs:* `CategoryTheory.Functor.Monoidal`, natural isomorphisms and
`CategoryTheory.NatTrans.IsMonoidal`. Source: [EGNO] Definitions
2.7.1 and 4.15.1; [DGNO] §4.2.1.

### 0.2 Actions on algebra objects and modules

Transport algebra objects, their module categories and internal Homs by a
strong monoidal action. For a G-equivariant algebra A, construct the
induced action on right A-modules, including its tensor comparison when
A is central commutative. Identify equivariant A-modules with modules over
the corresponding algebra in C^G. Supply the forgetful comparisons and
extension/restriction of scalars under equivariant algebra maps.
Construct equivariant structures on module functors between the resulting
module categories: action-intertwining natural isomorphisms must respect
the module-functor tensor comparison and the action coherence of 0.1.
Supply their transformations, composition and identity, and prove
compatibility with extension/restriction of scalars. These equivariant
module-functor refinements are constructed here, using the supplier’s
underlying module-functor structures.
*Needs:* 0.1 and FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1.
Source: [DGNO] §4.2.4, applied to equivariant algebra/module objects;
the internal-Hom comparison follows by the representability in that supplier.

### 0.3 Commutative algebras and local tensor modules

Take C to be a ℂ-linear semisimple abelian braided monoidal category,
with simple unit.
There is no rigidity assumption or bound on the number of simple classes.
Let A be a commutative associative unital algebra object.
Haploid means `dim Hom_C(1,A)=1`; it is a separate property of A.
For a right action `ρ_X:X⊗A→X`, locality means
`ρ_X c_(A,X) c_(X,A)=ρ_X`. Compare with the left-module convention of
[KO] Definition 1.8 by `λ_X=ρ_X c_(A,X)`, keeping the order of both
braidings. Construct the full local-module category `C_A^loc` inside right
A-modules. Construct right modules and their morphisms from the algebra/module
axioms, and relative tensor products as coequalizers. Tensoring is additive
and hence exact in this semisimple ambient category, so it preserves the
coequalizers used. Compare with FiniteTensorAndExactModuleCategories and
TensorMoritaAndCentres only on their finite-category specialization; their
finiteness assumptions are not imported into this general construction.

Use the left action `ρ_Y c_(A,Y)` to form `X⊗_A Y`. Prove that local
modules are closed under this relative tensor product, that A is its unit,
and that the ordinary braiding descends to the balanced quotient. Construct
the associator, unitors, descended braiding and both hexagons from their
universal properties. The full category of A-modules is monoidal, but
an ordinary braiding on all of it requires an additional transparency
hypothesis on A. Neither commutativity nor haploidity alone supplies it.
Source: [KO] Theorems 1.5 and 1.10, Definition 1.8 and Remark 1.9;
the conversion from left modules to the right-module suppliers is proved here.
*Needs:* native algebra/module axioms, abelian coequalizers and
`CategoryTheory.BraidedCategory`; TensorMoritaAndCentres §0.1 for the
finite specialization. BraidedFusionAndModularData §0.1 supplies the
additional transparency criterion, not the ambient braiding.

With a balancing `TauCeti.BalancedCategory` and `θ_A=id_A`, prove
locality iff θ_X is an A-module morphism directly from the balancing
identity and naturality, and descend the balancing to local modules.
This argument, used in [KO] Theorem 1.17(1), requires neither duals
nor finitely many simple classes. The ribbon refinement below adds duals.

For the rigid/ribbon endpoint additionally take C rigid (fusion for a
finite-simple endpoint), with a specified ribbon structure, and use the
precise [KO] Definition 1.11 hypotheses: A is haploid, `ε_A:A→1` is normalized by `ε_A ι_A=id`,
the pairing `ε_A μ:A⊗A→1` is nondegenerate, and its categorical
dimension is nonzero. Require `θ_A=id_A`. Construct dual actions and
evaluation/coevaluation in `C_A^loc`: Figure 11 of [KO] puts the
`1/dim_C(A)` factor on coevaluation, not on evaluation. Prove both
triangles, dual compatibility of the twist, and descend the ribbon structure. Prove module semisimplicity using the explicit
A-bimodule splitting of multiplication; do not infer it from haploidity.
Source: [KO] Theorems 1.15, 1.17 and 3.3. Retain `θ_A=id_A`
in the semisimplicity proof: Lemma 3.4 uses Lemma 1.14, which explicitly
requires this condition, although Theorem 3.3 does not repeat it. This supplies the tensor-category
part of the HKL target below without assuming the VOA extension exists.
*Needs:* relative tensor and locality above; PivotalSpherical Layer 10
and its `TauCeti.BalancedCategory` / `TauCeti.RibbonCategory` carriers.

### 0.4 Equivariantization of local modules

With C and A as in §0.3 (so over ℂ), let the finite group G act on C by coherent braided strong monoidal
functors, and let `a_g:T_g(A)→A` be an equivariant algebra structure.
Construct the induced action on right A-modules: on T_g(X) the action is
`T_g(ρ_X) J_g(X,A) (id⊗a_g⁻¹)`, where J_g is the tensorator.
Prove its group coherence from the algebra equivariance of a, prove that
it preserves locality, and construct its relative-tensor comparisons.
The action restricts to `C_A^loc`; it preserves the ribbon structure when
the original action preserves the specified twist.

Prove the braided tensor equivalence
`(C_A^loc)^G ≃ (C^G)_(A,a)^loc`, with the same underlying X, action ρ
and equivariance maps u on each side. The compatibility equation is
`u_g T_g(ρ_X) J_g(X,A)=ρ_X(u_g⊗a_g)`. Construct both functors and
quasi-inverses, the balanced-tensor and unit comparisons, and prove that
locality is preserved and reflected by the faithful braided forgetful
functor. For the ribbon version verify the twist comparisons as well.
This is an additional theorem proved from 0.1–0.3 and 1.1; neither HKL
nor a bare statement about equivariant objects is cited as its proof.

*Needs:* 0.1–0.3, 1.1 and its ordinary braiding for a braided action;
no G-crossed braiding is used for this equivalence. In the fusion
specialization require |G| invertible, as in 1.1. If the inherited algebra
in C^G is to satisfy the rigid-algebra endpoint, also check its normalized
pairing, nonzero dimension and haploidity; these are not inferred merely
from an equivariant structure.

## Layer 1: equivariant objects and crossed products

### 1.1 The equivariantization category

Consume the equivariant-object and morphism category of
SheafTheoreticSmithTheory §7.3, comparing its action coherence to §0.1.
For any discrete group G, construct its monoidal structure here. On
`(X,u) ⊗ (Y,v)` put `w_g = (u_g ⊗ v_g) J_g(X,Y)⁻¹`, where
`J_g(X,Y):T_g(X) ⊗ T_g(Y) → T_g(X ⊗ Y)` is the strong tensorator.
If `J_g⁰:1 → T_g(1)` is the unit comparison, the unit object's equivariance
is `(J_g⁰)⁻¹:T_g(1) → 1`. Prove the equivariance cocycle and unit condition
from the monoidality of η and the action's unit comparison. Lift the
underlying tensor on morphisms, associator and unitors; verify they are
equivariant and prove the pentagon and triangles through the faithful
forgetful functor `U:C^G → C`. Give U its strong monoidal structure with
identity tensor and unit comparisons. These constructions use no sum over
G, no division by its order and no finiteness of G or of the simple classes
of C. The additive equivariant-object supplier is not claimed to provide
this monoidal refinement. Source: [EGNO] Definitions 2.7.1–2.7.2 and the
monoidal-equivariantization statement following them, pp. 35–36; §4.15.

For finite G, construct limits and colimits used for the abelian structure
on the underlying category and duals when C has them. The abelian,
monoidal and braided constructions also apply to the semisimple setting
of §0.3 without finiteness of simple classes or finite-length objects;
the finiteness and FP-dimension conclusions retain finite tensor C.
Prove U is exact. Construct induction `I(X)=⊕_g T_g(X)` and both
adjunctions with U, with the action on summands dictated by η. Prove
finiteness for finite C, including enough projectives. Prove semisimplicity
when C is semisimple and |G| is invertible in k by averaging a splitting.
For a coherent braided action, equip C^G with the underlying braiding of C
and prove it is an equivariant morphism, with both hexagons inherited
through U. This ordinary braided-action construction supplies §0.4;
§1.1a gives its separate Hopf-automorphism specialization.

Give the canonical tensor embedding Rep_k(G) → C^G via V ⊗ 1 and its
braided lift to Z(C^G). Prove full faithfulness when End_C(1)=k and
identify its composite with U with the ordinary vector-space forgetful
functor followed by V ↦ V ⊗ 1. For finite tensor C, prove
FPdim(C^G)=|G| FPdim(C), using the general projective-weighted FP dimension
when C is not semisimple. *Needs:* §§0.1–0.2,
SheafTheoreticSmithTheory §7.3, FiniteTensorAndExactModuleCategories
§§0.1–0.3, 0.5. Source: [EGNO] Definition 4.15.1, Proposition 8.23.1
and Exercise 6.1.10(ii); [DGNO] Theorem 4.18(iii) and Proposition 4.26
for the fusion specialization. The general finite proof uses induction
and its adjoints with the weighted regular element, without averaging.

### 1.1a Hopf automorphism actions and the smash algebra

Let H be a Hopf k-algebra and let φ:G→Aut_Hopf(H) be a specified action
of an arbitrary discrete group, preserving every algebra/coalgebra map. This basic specialization
works over any field, without finite-dimensional H or semisimplicity.
For an H-module with action π, define T_g on the same vector space by
`π_g(h)=π(φ_(g^-1)(h))`, and on maps by the same linear map. Prove
T_g T_l=T_(gl), the unit/action coherence and the strong-monoidal tensor
comparisons from φ's coproduct/counit laws. An equivariant structure is
exactly a G-action u with `u_g π(h)=π(φ_g(h))u_g`; derive this orientation
from the actual H-linearity of u_g:T_g(V)→V, not by a choice of names.

Consume HopfologicalAlgebra §3.1's smash algebra and compatible-
module dictionary, specialized to the group-algebra action on H. Its
multiplication is `(h#g)(a#l)=h φ_g(a)#gl`. Add the actual Hopf structure
on this same algebra:

`Δ(h#g)=sum(h_1#g)⊗(h_2#g)`, `ε(h#g)=ε_H(h)`,
`S(h#g)=φ_(g^-1)(S_H(h))#g^-1`.

Prove multiplicativity, both antipode identities and the generator embeddings
from the Hopf-automorphism laws, without dividing by |G|. For example the
left antipode product m(S⊗id)Δ is
`φ_(g^-1)(S_H(h_1)h_2)#e`; the right product m(id⊗S)Δ is
`h_1 S_H(h_2)#e`. This equips that supplied algebra with its Hopf maps.

Prove uniqueness of the Hopf structure on this fixed smash algebra when
the two specified embeddings of H and k[G] are Hopf maps. Their images
generate the algebra, with `h#g=(h#e)(1#g)`, so the coproduct and counit
algebra maps are determined by their values on these embeddings. The
antipode is then unique as the convolution inverse of the identity.
State equality of these structure maps, not merely an unmarked Hopf
isomorphism. No finite-group, averaging or finite-dimensional-H
hypothesis enters this uniqueness statement. Source: [EGNO] Exercise
5.5.10(i), p. 101; the construction and uniqueness proof are targets here.

Construct the k-linear tensor equivalence on all modules, following
[EGNO] Exercise 5.5.10(ii), p. 101, with its all-module refinement here:
`Rep_all(H#k[G]) ≃ Rep_all(H)^G` and restrict it to
`Rep_fd(H#k[G]) ≃ Rep_fd(H)^G`, with action
`(h#g)v=π(h)u_g(v)` and inverse restrictions h#e and 1#g. Prove actual
inverse functors, morphism/forgetful comparisons and the tensor/unit diagrams.
Use the general discrete equivariant-object category from
SheafTheoreticSmithTheory §7.3 with the specific T_g action, and apply the
arbitrary-discrete-group tensor product, unit and strong monoidal
forgetful functor constructed in §1.1. There is no
topology or continuity condition on these discrete groups. In particular,
the finite-dimensional restriction means finite-dimensional underlying
vector spaces, not finite-dimensionality of the smash algebra or finiteness
of its set of simple objects.
The tensor action is `sum π_V(h_1)u_g(v)⊗π_W(h_2)u_g(w)`, exactly the
equivariant tensor action. Reuse QuantumGroups §8.5/HopfologicalAlgebra
§2.1's module tensor carriers; compare actual duals when S_H is bijective.
For finite G and finite-dimensional H, dim(H#k[G])=|G|dimH;
finite-category results retain their supplier's field/category hypotheses.
For finite G, semisimplicity for semisimple H uses |G| invertible through
1.1's averaging theorem, while the tensor equivalence
does not. H=k and G=C_p in characteristic p retains the equivalence and
fails semisimplicity.

For an algebraic R-matrix require `(φ_g⊗φ_g)(R)=R` for every g.
Its embedding into the smash algebra supplies the braiding τR:
conjugation by `(1#g)⊗(1#g)` fixes R, and the H-generator relations are
the existing R identities. Prove the two leg identities and braided tensor
comparison; no completed R is constructed for infinite H. For a chosen
ribbon v also require φ_g(v)=v, then compare the actual duals, twist v^-1
and pivot u v^-1. R invariance alone does not preserve a chosen v.
Consume HopfBraidingAndDoubles §§0.1, 1.1, 2.1–2.2; no ribbon existence is asserted.

The declarations `CompatibleAction` and `smashPureAction` record the
covariance `u_g π(h)=π(φ_g(h))u_g` and the action `π(h)u_g` on pure smash
elements. The three theorems `smashPureAction_mul`, `smashPureAction_one`
and `compatibleAction_conjugation` are sanity checks of this orientation,
not additional roadmap targets. Consume the more general pinned
`TauCeti.LeftModuleAlgebra.SmashCompatible` and `IsCompatibleAction`
(`TauCeti/Algebra/Bialgebra/ModuleAlgebra/Compatibility.lean`),
`SmashProduct.pure_mul_pure` and `pure_one_one`
(`.../ModuleAlgebra/SmashProduct.lean`), and `SmashProduct.lsmulAlgHom_pure`
and `moduleEquiv` (`.../ModuleAlgebra/SmashProduct/Module.lean`). Specializing
the bialgebra factor to k[G] with grouplike g makes the library covariance
exactly the displayed one; the complete Hopf structure and monoidal
comparison remain the constructions of this section.

**Checks.** H=k recovers Rep_k(G); G={e} recovers Rep_fd(H).
For G=ℤ and H=k, the smash algebra is k[t,t⁻¹]: its one-dimensional
modules already give infinitely many simple classes when k is infinite.
The finite-dimensional tensor equivalence still holds; neither a finite
algebra dimension nor a finite tensor category follows. For H=ℚ[x] with
x primitive, φ_m(x)=2^m x gives a nontrivial ℤ-action. On ℚ² let x act
by [[0,1],[0,0]] and u_m=diag(2^m,1); the covariance is
u_m π(x)=π(φ_m(x))u_m, which distinguishes it from inverse-action covariance.
The trivial action gives the tensor-product algebra. The inversion action
of C₂ on k[C₃] gives the semidirect-group algebra k[S₃], with noncommuting
mixed factors. The general coherent action of 0.1, including nontrivial η,
is not replaced by this strict Hopf-automorphism specialization; 1.1b
retains nontrivial coherence for finite normal extensions.

*Needs:* §§0.1/1.1; SheafTheoreticSmithTheory §7.3;
HopfologicalAlgebra §§2.1, 3.1 for module tensor/dual
structures, the smash algebra, universal property and compatible modules;
QuantumGroups §8.5 for its module tensor carriers; HopfBraidingAndDoubles
§§0.1, 1.1, 2.1–2.2 for quasitriangular structures, duals, the pivot and ribbon
twist.
Source: [EGNO] §4.15 gives the action formalism; Exercise 5.5.10(i) gives
the Hopf-structure uniqueness target and 5.5.10(ii) the equivariantization
comparison, both on p. 101. They are exercises, with explicit proofs to
be constructed here from these suppliers.

### 1.1b Finite normal extensions and nontrivial action coherence

For a finite group E and a specified normal subgroup N, put Q=E/N and
choose a normalized section s:Q→E, s_e=e. Define
`φ_q(n)=s_q n s_q^-1`, `c_qr=s_q s_r s_(qr)^-1∈N` and
`d_qr=s_(qr)^-1 s_q s_r=s_(qr)^-1 c_qr s_(qr)∈N`.
Prove membership and the group-word identities
`φ_q φ_r=Ad(c_qr)φ_(qr)` and
`c_qr c_(qr,t)=φ_q(c_rt)c_(q,rt)`. Neither φ being a homomorphism nor
c=1 is assumed. N may be nonabelian; use the given E's multiplication.
Abelian/scalar factor-set or H² APIs of CohomologyOfGroups require their
own kernel hypotheses and cannot replace these general crossed identities.

On a representation π of N let T_q have the same vector space with
`π_q(n)=π(s_q^-1 n s_q)`. The comparison
`η_(q,r),V=π(d_qr):T_q T_r V→T_(qr)V` is N-linear: the source action is
`π(d_qr^-1)π(s_(qr)^-1 n s_(qr))π(d_qr)`.
Prove naturality on actual intertwining maps, identity-on-vector tensor
comparisons and their unit diagrams. For triple q,r,t the two coherence
composites act by `d_(qr,t)φ_t^-1(d_qr)` and `d_(q,rt)d_rt`; both equal
`s_(qrt)^-1 s_q s_r s_t`. Retain the pullback in η_(q,r),T_t(V).

An equivariant object is π and invertible maps u_q, u_e=id, with
`u_q π(n)=π(φ_q(n))u_q` and `u_q u_r=π(c_qr)u_(qr)`.
The latter follows from `u_(qr)η_(q,r)=π(c_qr)u_(qr)` with this exact
coherence direction. Construct the actual tensor equivalence
`Rep_fd(E) ≃ Rep_fd(N)^Q`: restriction sends ρ to π=ρ|N and u_q=ρ(s_q);
the inverse sends the unique x=n s_q to `ρ(x)=π(n)u_q`.
The multiplication formula is
`(n s_q)(m s_r)=n φ_q(m)c_qr s_(qr)`.
Prove both inverse functors, all intertwining-map comparisons, and the
natural restriction/forgetful diagrams. Tensor structure uses the same
π tensor action and u_q^V⊗u_q^W; prove the actual module and unit/coherence
comparisons, symmetry for the ordinary flip, and the contragredient dual
comparison. The equivalence over any field uses no semisimplicity;
Maschke's invertible |E| premise stays at its separate semisimple endpoint.

For s'_q=b_q s_q, b_q∈N and b_e=e, prove
`φ'_q=Ad(b_q)φ_q`, `c'_qr=b_q φ_q(b_r)c_qr b_(qr)^-1`.
The tensor natural comparison T'_q→T_q is `π(φ_q^-1(b_q))`, and transports
`u'_q=π(b_q)u_q`. Prove its η/unit compatibility and the same E-action,
so section-independence means a specified coherent equivalence, not literal
equality of raw chosen actions. A homomorphic section recovers 1.1a with
H=k[N]; N={e} and Q={e} give the expected restriction controls.

**Non-split control.** For N=C₂⊂E=C₄, Q=C₂ and an order-four generator
a representing the nontrivial quotient class, φ is trivial but c_(q,q)=a².
Thus η_(q,q)=π(a²) and u_q²=π(a²). Over ℂ the N-character π(a²)=−1
extends with u_q=±i; replacing coherence by a strict trivial action would
wrongly impose u_q²=1 on that same restricted object.

*Needs:* 0.1/1.1's full coherent action and existing finite group/representation,
quotient, tensor and natural-isomorphism APIs. This worked specialization is
[EGNO] Exercise 4.15.3 (printed p.86), with the exact section formulas proved
here. It introduces no nonabelian cohomology classifier or generic group-
extension construction. Stabilizer scalar cocycles remain 1.2, and higher
fusion-category extensions retain their own owner.

### 1.2 Simple objects and stabilizer cocycles

For fusion C with |G| invertible, choose a representative X of a G-orbit
of simple objects and its stabilizer G_X. Form the central extension
whose elements are pairs (g, v: T_g X ≅ X), with product induced by η.
Classify simple equivariant objects over the orbit by irreducible
representations of this extension on which k× acts by its defining
scalar character. Choosing the maps v produces a normalized scalar
2-cocycle; prove change-of-choice invariance and identify the corresponding
projective representations, with the multiplier orientation derived from
the equivariance equation. The dimension formula is
FPdim(Y)=[G:G_X] dim_k(V) FPdim(X).
Supply decomposition and induction maps, not just a numerical bijection.
*Needs:* 1.1, CohomologyOfGroups Layer 6 scalar cochains/extension factor sets and
RepresentationTheory/InductionRestriction Layer 7.
Source: [EGNO] Remark 4.15.8 and Proposition 4.15.9.

### 1.3 Crossed products and the Morita comparison

Define C ⋊ G as the finite direct-sum category with objects in homogeneous
components (X,g) and tensor
(X,g) ⊗ (Y,h)=(X ⊗ T_g(Y),gh).
Construct the associator from η and the tensorators, duals and its faithful
G-grading. Prove FPdim(C ⋊ G)=|G| FPdim(C). Equip C with the actions
making it a Morita witness between C^G and C ⋊ G, state their handedness,
and prove the two dual-category comparisons, including any reversed
tensor product forced by ordinary endofunctor composition. Derive
Z(C^G) ≃ Z(C ⋊ G) by braided Morita transport.
*Needs:* 1.1 and TensorMoritaAndCentres §§1.1–1.2, 2.1–2.2, 3.2.
Source: [EGNO] Definition 4.15.5 and Example 7.12.25.

## Layer 2: inverse equivariantization

### 2.1 Central regular algebras and balanced tensor products

Let D be fusion and j: Rep_k(G) → Z(D) braided strong monoidal, with
U_Z j fully faithful. Set A=j(Fun(G,k)), with pointwise multiplication.
Prove A is connected, commutative in Z(D), and separable. Define D_G to
be right A-modules in D. Its tensor product is ⊗_A using the left action
ρ γ⁻¹, and its unit is A. Construct the associator, unit and duals and
prove D_G is fusion. The free module functor D → D_G is dominant strong
monoidal and FPdim(D_G)=FPdim(D)/|G|. Do not infer tensor structure from
an arbitrary inclusion Rep(G) → D without its central lift.
*Needs:* §§0.1–0.2, 1.1, TensorMoritaAndCentres §§0.1–0.2 and
FiniteTensorAndExactModuleCategories §0.5. Source: [EGNO] Theorem
8.23.3 and Definition 8.23.4; [DGNO] §4.2.4. This is tensor over
the algebra object A; it is distinct from balanced products of categories.

### 2.2 The recovered action and inverse equivalences

Right translations of Fun(G,k) induce the coherent action on D_G by
twisting module structures. Specify the inverse in the pullback so
T_g T_h ≅ `T_{gh}`; prove coherence and monoidality. Construct
D ≃ (D_G)^G via free modules with their regular equivariant structures,
and (C^G)_G ≃ C, compatibly with the given G-actions and central Rep(G)
embeddings. Extend these comparisons to intertwining tensor functors and
transformations, producing the inverse 2-equivalences with the marked
embedding retained. *Needs:* 2.1; [EGNO] Theorem 8.23.3, Remark 8.23.5;
[DGNO] Theorem 4.18 and Proposition 4.19.

## Layer 3: braided G-crossed structures

### 3.1 Definition and equivariantization

A braided G-crossed fusion category has a G-grading (not required faithful),
an action T_g sending C_h to `C_{ghg⁻¹}`, and natural isomorphisms
`c_{X,Y}`: X ⊗ Y → T_g(Y) ⊗ X for X in C_g. Use the equivariance and
two crossed hexagon diagrams of [EGNO] Definition 8.24.1, with the
correct tensorator indices of the authors' errata. Construct their
coherence, extension over finite sums of homogeneous objects, transport
and morphism API. The neutral component is braided and the restricted
G-action on it is braided.

Construct the ordinary braiding on C^G by applying `c_{X,Y}` then
u_g^Y ⊗ id_X on each homogeneous summand X in C_g. Prove naturality,
equivariance and both ordinary hexagons. This gives a braided fusion
category with the canonical Tannakian subcategory Rep(G).
*Needs:* §§0.1–0.2 and Layer 1, Mathlib `CategoryTheory.Limits.HasFiniteBiproducts`
for extension over finite homogeneous sums and
`CategoryTheory.BraidedCategory` for the braided structure. The
G-graded category and crossed-braiding carrier are constructed here;
no pre-existing generic graded finite-sum interface is presumed.
Source: [EGNO] Definition 8.24.1 and Theorem 8.24.3;
[DGNO] Theorem 4.44 and §4.4.4.

### 3.2 De-equivariantization of a braided category

For a fully faithful braided embedding Rep(G) → D with D braided fusion,
construct the central lift, grading and crossed braiding on D_G and prove
the inverse equivalences of 2.2 are braided in the crossed sense. When
the embedding lands in D′, prove that `c_{M,N}` descends directly to an
ordinary braiding on M ⊗_A N and the recovered action is braided.
For the general embedding, the neutral component is the
de-equivariantization of the centralizer of Rep(G) in D. Prove the
G-grading is faithful if D is nondegenerate, and
D is nondegenerate iff the grading is faithful and (D_G)_e is
nondegenerate. The faithful-grading hypothesis is essential. More precisely,
let H be the support of the G-grading, namely the set of g for which
(D_G)_g contains a nonzero object. Prove H is a normal subgroup and
identify D′ ∩ Rep(G) with the inflated subcategory Rep(G/H) inside
Rep(G). Thus the grading is faithful iff this intersection is Vec;
this criterion alone does not imply that D is nondegenerate without
the neutral-component condition above. Supply the subgroup, inflation
functor and both inclusion comparisons, retaining the marked embedding.

Let E be the image of the marked Rep_k(G) embedding. Under the
additional full-centre equality E=D′, with k algebraically closed of characteristic zero
and G finite, prove that D_G is an ordinary nondegenerate braided fusion
category. Section 2.1 supplies the actual regular algebra A=j(Fun(G,k))
and right-A-module tensor product; the central case above supplies its
ordinary braiding. The support/inflation identity gives
D′∩E=E=Rep_k(G/H). Because this is the marked inflated subcategory of
Rep_k(G), every G-representation is trivial on H; the faithful regular
representation forces H={1}. Hence D_G equals its neutral component.
Proposition 4.56(iii) gives (D_G)_e′ equivalent to Vec_k when D′⊆E,
so the whole quotient has trivial transparent centre. One may also use
4.56(i), since E central has E′=D, to identify the neutral component.
Do not assume D already nondegenerate or impose dimension 1 on its
transparent simples. A trivial support is not a faithful G-grading when
G is nontrivial; the earlier faithful-grading criterion concerns D,
not nondegeneracy of this ordinary quotient. Pivotal, ribbon and
spherical descent retain their separate structural hypotheses.
Retain E⊆D′ and the field/group hypotheses, without assuming E=D′.
Prove conversely that nondegeneracy of D_G implies D′=E, as in
[DGNO] Corollary 4.31(i).
This is the ordinary braided quotient; it does not omit the central
embedding or replace the earlier crossed-grading criterion for D.

Include G={1}, D=Rep_k(S₃) and D=C₀⊠Rep_k(G) with C₀ nondegenerate.
The Rep(S₃) case has a transparent simple of dimension 2 and quotient
Vec_k. Retain the full-centre equality: for a proper central embedding
Rep_k(G)⊂Rep_k(G×K), K nontrivial, the quotient is Rep_k(K), still
degenerate despite trivial grading support. These are applications of
the de-equivariantization and regular-algebra constructions of 2.1–2.2,
together with the regular representation and Deligne product. They do not
require new suppliers or recognition theorems.
*Needs:* 2.1–2.2, 3.1 and centralizer/nondegeneracy results of
BraidedFusionAndModularData §§0.1–0.2, 1.2 over algebraically closed
characteristic-zero k; [EGNO] Proposition 8.23.8, Theorem 8.24.3;
[DGNO] Corollary 4.31(i), Theorem 4.44 and Proposition 4.56(i)–(iv),
whose proof identifies
the neutral transparent centre with Vec exactly when D′⊆E.

## Layer 4: vertex operator algebra extensions and local modules

The tensor-category endpoint is the haploid commutative algebra with
trivial twist and its braided category of local modules from 0.3, together
with the equivariant compatibility theorem of 0.4. State the additional
VOA comparison with its full hypotheses rather than identifying an
arbitrary braided category with a vertex tensor category.

For [HKL] Theorem 3.2 take a VOA V whose module category C has the
specified natural vertex tensor category structure, assume V simple,
every V-module completely reducible, irreducible weights nonnegative
real, W(0) nonzero exactly for the vacuum module, and dim V(0)=1.
Then extensions V⊂A with dim A(0)=1 correspond to haploid commutative
associative unital C-algebras A with θ_A=id. Theorem 3.4 identifies
A-VOA modules with local C-algebra modules. Record the extension map,
the intertwining-operator/multiplication correspondence and both inverse
constructions, conditional on these vertex-tensor suppliers.

The pure tensor constructions of 0.3–0.4 are owned here. Actual
intertwining operators, analytic convergence, parallel transport and the
construction of the vertex tensor category belong to
VertexOperatorAlgebrasAndTensorCategories §§1.1/1.6, 5.1–5.3 and Layers 8–10.
They are additional
inputs to the conditional HKL comparison, not dependencies of the general
equivariantization theorem. For the stronger complete-reducibility and
finite-simple endpoint of [HKL] Theorem 3.5 also require A simple as a
C-algebra, finitely many irreducible V-modules and rigidity of C. Do not
remove those hypotheses or claim an orbifold rationality theorem from
this comparison. *Needs:* 0.3–0.4 for the tensor endpoint;
VertexOperatorAlgebrasAndTensorCategories §§1.1/1.6 and Layers 5/8–10 only
for the conditional application.

### Canonical VOA correspondence and exact transport targets

Use VertexOperatorAlgebrasAndTensorCategories §1.1's ordinary V-module
category, §1.6's actual intertwining operators, Layers 8–9's vertex tensor
structure and Layer 10's duality/ribbon data, with their exact hypotheses.
For model transport, take as data a small braided tensor category B and a
specified braided tensor equivalence E:B≃Ord(V), where Ord(V) denotes that
ordinary V-module category, with its actual tensor/unit
maps and chosen dual, twist and pivotal comparisons. The target here is
transport of the algebra/local-module/action constructions along E, not
existence of an unspecified model. Construction of the actual ordinary
VOA category and its categorical realizations belongs to the VOA supplier.
A separate numerical matrix datum does not supply E or those comparisons.

If the required vertex tensor structure is already supplied, HKL 3.2 uses
its own stated hypotheses above; it does not additionally require the
stronger hypotheses of a particular Layer 10 construction. The finite-family
S/T comparison below is optional when that family and ribbon data are
available, not a prerequisite of the general HKL 3.2 extension theorem.

| Comparison | Exact target | Hypotheses and boundary |
| --- | --- | --- |
| Model transport (conditional) | For the specified B and E above, transport algebra multiplication, local modules and coherent actions through E and its dual/twist/pivotal comparisons | E is input; the actual ordinary VOA category and vertex tensor structure come from the VOA supplier. A natural double-dual isomorphism alone is not a monoidal pivotal structure |
| Analytic/categorical matrices (supplied) | Consume VertexOperatorAlgebrasAndTensorCategories §§10.0b and 10.3's S_ab=S_00 H_ab and S_00≠0, and §10.2's twist | Use that roadmap's full ordinary Huang hypotheses: simple V, no negative weights, V_0=ℂ1, V′≅V, complete reducibility of ℕ-gradable weak modules and C₂-cofiniteness. Retain its contragredient labels/orientation; character T has the separate exp(−2πic/24) scalar |
| Algebra/intertwining/extension | Identify algebra multiplication with the actual intertwining operator, recover the extension vertex operator and unit, and prove both inverse constructions and functoriality | Exact HKL 3.2 assumptions above and actual analytic convergence/vertex tensor inputs; regular functions or numerical S/T equality do not construct an extension |
| Extension modules/local modules | Identify the actual extension-module category with the category of local algebra modules through explicit inverse functors | Exact HKL 3.4 data and the handedness/locality conventions of 0.3; no unrestricted extension or arbitrary numerical-datum realization |
| Equivariant transport | Transport the coherent finite-group algebra action, morphisms, induced module action and fixed-algebra comparison through those same equivalences | Action coherence of 0.1–0.2 and local-module compatibility of 0.4; an objectwise numerical match does not give equivariance |

### Same-extension field, grading and fixed-algebra comparisons

Apply the HKL correspondence to the actual V-module A and its
specified multiplication m:A⊠A→A and unit i:V→A. Under the exact HKL 3.2
hypotheses above, construct the corresponding intertwiner Y_A and prove
`m_z(u⊠_(P(z))v)=Y_A(u,z)v` in the completed evaluation, with
`m_z=T_γ ≫ m` (first T_γ, then m).
Specify γ from z to 1 and its logarithm branch; compare with the actual
P(z) maps of the VOA supplier. Trivial twist yields integral weights, but
does not replace truncation, finite graded pieces, analytic associativity
or the all-mode field identity. HKL equations (3.13)–(3.17) use these
actual intertwiner and analytic suppliers.

Prove i preserves the vacuum and conformal vector, and that the inherited
Virasoro action gives `c_A=c_V`. For an algebra morphism preserving m and i,
prove the corresponding extension map intertwines Y_A on every state and
mode; conversely an extension VOA map fixing V preserves m and i. Prove
both inverse constructions on morphisms as well as objects. For local
modules, compare the actual algebra action with the extension-module field
in the same manner; the all-mode identity and locality are required inputs,
not conclusions from a numerical object match. The extension/local-module
correspondence remains owned here, with actual field and P(z) construction
owned by the VOA supplier.

For the rationality/Jacobi proof route cited in HKL Theorem 3.4, record
Huang [Hu3], *Generalized Rationality and a “Jacobi Identity” for
Intertwining Operator Algebras*, q-alg/9704008v3, Lemma 4.1,
Theorems 4.2–4.3, Remark 4.5 and Proposition 1.7. On a supplied finite-colour
realization satisfying Definition 2.1's module, associativity, skew and
other axioms, replace its arbitrary-length product-convergence requirement
by the specified three-variable absolute convergence on |z₁|>|z₂|>|z₃|>0,
exactly as in Remark 4.5; retain the other convergence premises of this route.
For this selected source proof require each colour's weight support to lie
in h_a+ℤ with h_a∈ℝ, as assumed immediately after Definition 2.1.
Two-field formal identities do not supply the three-field analytic premise.
Theorem 2.5's rationality and finite-family assumptions belong to its
conditional realization route; they are not new hypotheses of general
HKL Theorems 3.2–3.4 or a global restriction on all extension modules.

In that realization, use the fixed multivalued function-module basis over
ℂ[x₁,x₁⁻¹,x₂,x₂⁻¹,(x₁−x₂)⁻¹]. Each input has only finitely many rational
coordinates; no finite basis or single rational function for an arbitrary
intertwiner correlation is inferred. Compare the product, opposite product
and iterate through their respective expansions and the same fusing and
braiding maps, including the x₁=x₀+x₂ substitution in the iterate.

For each actual extension-module M, prove the module-specific two-A-state
product/iterate rationality and all-mode Jacobi comparison on the same
A-action, pairing and P(z) branches. Proposition 1.7 is a VOA specialization,
so it cannot directly replace this module proof. When using the finite-colour
route, supply its closed realization and the exact specialization of the
three-field sums; otherwise retain the module-specific proof obligation.
Match integer A-modes, the ordinary weight pieces, truncation, conformal
action and pairings; do not assume the A-module Jacobi identity being proved.
The source's ordinary and older generalized-module definitions do not
establish the modern logarithmic/Jordan or arbitrary weak-module branch.
Those original targets retain their full carriers and analytic suppliers.

The FHL formal-Jacobi input and native inverse-functor/action-field
comparisons remain explicit proof obligations. Associativity and convergence
are inputs to this route, not a construction of its vertex tensor structure.
VertexOperatorAlgebrasAndTensorCategories Layer 8 owns the required analytic
inputs; this roadmap consumes them for the conditional comparison.

When that same underlying A is supplied with a finite semisimple
presentation `A≅⊕_i M_i^(m_i)`, construct its restriction to every actual
weight α piece and prove `dim A_α=Σ_i m_i dim (M_i)_α`. Under the specified
Schur hypotheses End(M_i)=ℂ and pairwise non-isomorphism of the simple
M_i, identify m_i with dim Hom(M_i,A); compare
dim Hom(A,M_i) by finite-semisimple Hom symmetry before using the opposite
orientation in a source formula. If a presentation repeats isomorphic simple
labels, first aggregate their multiplicities by isomorphism class; each
individual repeated summand is not separately identified with dim Hom(M_i,A).
Include zero pieces.
This presentation is an additional input to the graded formula, not an
extra hypothesis of the general HKL correspondence. With the same c/24
shift, the formula gives the character sum only after the actual trace
HasSum/convergence hypotheses are supplied. It concerns this constructed
extension, not arbitrary proposed coefficient series.

Transport a specified finite-group algebra action through those same
inverse functors. Let Γ be its actual image in VOA automorphisms; do not
assume the original action is faithful. Prove normalized averaging over G
equals normalized averaging over Γ in characteristic zero, using the exact
unnormalized identity `Σ_g ρ(g)=|ker ρ| Σ_(γ∈Γ) γ`. If the averaging image
is exactly i(V), identify the fixed
VOA A^Γ with V as a conformal vertex subalgebra, including its actual
inclusion and field maps, rather than only a vector-space isomorphism.

For a stronger extension predicate which also requires specified strong
rationality and positivity conditions on A, compare those conditions only
under their separately supplied definitions, hypotheses and preservation
theorems. This roadmap neither states nor derives those extra predicates.
The finite-group, central-charge, fixed-VOA and all-n multiplicity fields
are compared on the same constructed extension and actual braided
equivalence as above. HKL 3.2/3.4 and the regular-algebra calculation do not
automatically discharge the stronger predicate; HKL 3.5 retains its stated
additional assumptions. No orbifold-rationality or arbitrary-model
realization theorem is inferred here.

Prove the exact multiplication/intertwiner and module-field maps, the two
inverse functors on objects and morphisms, the same-object all-weight
decomposition, and the faithful-image and normalized-average comparisons.
The generic tensor/equivariantization constructions of 0.1–0.4 precede these
conditional VOA applications. Sources: HKL 3.2 proof, (3.13)–(3.17),
Remark 3.3 and Theorems 3.4–3.5.

**Owned superalgebra and twisted-field carriers.** Layer 4 owns the following definitions and the comparisons with the VOA supplier's Layer 1 module carriers and Layers 7–9 tensor/analytic structure. They are targets on actual objects and fields, not assumed external types. The vertex operator superalgebra and g-twisted-module definitions belong with the Layer 0 and Layer 1 definitions of VertexOperatorAlgebrasAndTensorCategories; this Layer 4 specifies and owns their construction and comparisons for the present route. Following McRae, arXiv:1910.13226, Definitions 4.1, 4.3 and 4.6, define a vertex operator superalgebra A as a superspace A=A₀⊕A₁ with a compatible half-integer conformal grading A=⊕_(r∈½ℤ) A_(r), finite-dimensional weight pieces and vanishing pieces for sufficiently negative r, an even field Y(a,x)b=Σ_(n∈ℤ) a_n b x^(−n−1), and even vacuum 1∈A_(0) and conformal vector ω∈A_(2). Require lower truncation Y(a,x)b∈A((x)), vacuum and creation, the all-state super Jacobi identity with sign (−1)^(|a||b|), the Virasoro relations with central charge c and L(0)-weight decomposition, and the L(−1)-derivative identity. Parity and conformal weight are distinct compatible gradings: do not impose A_i=⊕_(r∈i/2+ℤ) A_(r). Define the parity automorphism P_A=id_(A₀)⊕(−id_(A₁)). An automorphism preserves parity, vacuum, conformal vector and every field coefficient; it therefore preserves conformal weights.

For every finite-order such automorphism g, choose the source logarithm η with exp(2πiη)=g: on the eigenspace with eigenvalue exp(2πiα), take the unique 0≤α<1, with α∈(1/N)ℤ when g^N=id. Define a strongly-graded generalized g-twisted A-module W to be a complex-weight-graded superspace W=⊕_(h∈ℂ) W_[h], compatible with parity, with an even field

`Y_W(a,x)w=Σ_(n∈ℂ) Σ_(j≥0) a_(n;j)w x^(−n−1)(log x)^j`.

Each input has finite log degree. Require finite-dimensional generalized-weight pieces and, for every h, W_[h+r]=0 for real r sufficiently negative; do not replace this condition by a uniform bound over all weight cosets. Require integer-translate lower truncation: for every a,w,n, a_(n+m;j)w=0 for sufficiently large integers m≥0, uniformly in j. Require g-equivariance `Y_W(g a,exp(2πi)x)=Y_W(a,x)`, with the positive branch continuation shifting log x by 2πi, the vacuum identity, the generalized L_W(0)-eigenspace grading, and the L(−1)-derivative identity. The all-state twisted super Jacobi identity is

`x₀⁻¹δ((x₁−x₂)/x₀)Y_W(a,x₁)Y_W(b,x₂) − (−1)^(|a||b|) x₀⁻¹δ((−x₂+x₁)/x₀)Y_W(b,x₂)Y_W(a,x₁)`

`= x₁⁻¹δ((x₂+x₀)/x₁)Y_W(Y(((x₂+x₀)/x₁)^η a,x₀)b,x₂)`.

Use the indicated formal binomial expansions and the same logarithm and evaluation branches. For finite-order g the locally nilpotent part of η vanishes; compare this carrier with the conventional fractional-mode, log-zero twisted field by a proved coefficient/branch identity. Retain generalized, possibly nonsemisimple L_W(0), even in this specialization. No extra chosen action of g on W is part of Definition 4.6. Morphisms preserve the stated gradings and intertwine every complex-mode/log coefficient; use even morphisms for the underlying abelian category and parity-homogeneous morphisms with the source's signs for its supercategory. If the supplied HLZ category uses an additional strong grading, require the actual fields, completions and these morphisms to match that grading rather than inferring it from finite-dimensional weight pieces alone.

For A purely even and g=id this recovers the ordinary generalized A-module carrier after the exact field/grade dictionary; L_W(0)-semisimplicity is a further specialization. This definition does not remove the existing arbitrary weak-module, ordinary or logarithmic targets. For the supplied category C and actual A-actions, prove the Definition 4.6 field conditions correspond to Definition 2.3's categorical condition μ_W(g⊠id) M_(A,W)=μ_W, using Propositions 4.11/4.13 and Theorem 4.14 with the same P(z), branch, associativity and locality inputs. A categorical action or a vector-space identification alone does not supply that comparison.

*Needs:* the definitions owned here; VertexOperatorAlgebrasAndTensorCategories Layer 1 and Layers 7–9 for the matched actual module, completion, P(z), analytic and HLZ category structure; this roadmap's 0.1 and Layers 2–3 for action and crossed coherence. All-state field and categorical comparisons remain targets.

**Owned supercategory constructions.** Keep the full super scope of the McRae route. Layer 4 owns the auxiliary supercategory S(C), the superalgebra and module-supercategory definitions and their comparisons with this roadmap's existing constructions in §§2–3; no Tannakian roadmap is assumed to supply them. Following McRae §2.1, work over a field of characteristic different from 2 with a given abelian linear braided tensor category C and right-exact tensoring. An object of S(C) is a pair (X₀,X₁); its morphisms are maps X₀⊕X₁→Y₀⊕Y₁, graded by `f P_X=(−1)^|f| P_Y f`. Define its tensor components by parity sums, and for homogeneous f₂ use the underlying C-map `(f₁ P_X^|f₂|)⊠f₂`. Prove the super interchange law

`(f₁⊠f₂)(g₁⊠g₂)=(−1)^(|f₂||g₁|)(f₁g₁⊠f₂g₂)`.

Its unit is (1,0), associators are the corresponding parity-component sums, and the braiding on X_i⊠Y_j is (−1)^(ij) times the braiding of C. Prove the triangle, pentagon, naturality and braided coherence with these actual maps. This restriction on the super route does not change 0.1/1.1's arbitrary-field action targets.

Define a superalgebra object A as an even unital associative multiplication in S(C), commutative for this signed braiding. Define Rep_C A by actual even unital associative actions μ_W:A⊠W→W and action-intertwining morphisms in S(C). Its tensor product is the even cokernel of the difference between the left A-action on the first factor and the braiding-transported action on the second factor. Construct the resulting action, unit and associators using that cokernel's universal property and right exactness. Preserve homogeneous morphisms and signs; only the even-morphism underlying category is asserted to be abelian, not the full supercategory with arbitrary mixed-parity module morphisms. Compare the actual induction A⊠−, its unit/tensor maps and action-field inverse constructions.

For an automorphism group Γ of A, define the g-sector by μ_W(g⊠id) M_(A,W)=μ_W. Own the braided Γ-crossed supercategory structure of McRae Definition 2.6: sector products g,h↦gh, even action T_g precomposing with g⁻¹ and sending h to ghg⁻¹, even crossed braiding X_g⊠Y→T_g(Y)⊠X_g, action compatibility and both crossed hexagon/heptagon diagrams. Include its tensorator direction and the coherent non-strict comparison required by 0.1; do not silently identify inverse tensorator conventions. This is the full signed extension of the existing crossed constructions, not a claim that a braiding exists on every nonneutral sector.

For the decomposition theorem, retain Assumption 3.1's finite Γ, invertible |Γ|, containment of P_A, haploidity, ε_Aι_A=id, ι_Aε_A=|Γ|⁻¹Σ_γγ, evaluation ε_Aμ_A with an even coevaluation satisfying both triangles, and μ_Acoev_A=|Γ|ι_A. They concern A itself, not rigidity or semisimplicity of all C. Prove sector decomposition and the super crossed coherence under these inputs. For equivariantization, use even equivariant maps and the parity compatibility φ_W(P_A)=P_W; the resulting parity-compatible equivariantization is an ordinary braided category, while Rep_C A retains its supercategory structure. Keep the actual fixed-point/induction unit and counit comparisons and all original generalized/logarithmic targets.

The pure-even construction is an explicit specialization, not a replacement for the super target. The finite marked Rep(Γ) image route below remains the stated ordinary route; a super application must separately supply its actual parity/twist, evaluation, coevaluation and dimension comparisons. TannakianCategories may be consumed only for a specifically stated super fibre-functor interface, not as an owner of these monoidal or crossed supercategories. Sources: McRae §2.1, Definitions 2.1/2.3/2.6, §2.3, Assumption 3.1 and Theorems 3.3, 4.14–4.15 and 4.17, with their actual analytic and algebraic inputs. Appendix A's crossed-coherence proof, external CKM and parity-extension inputs remain separate proof obligations.

For a separate conditional source route on the existing actual VOA-action
carriers, record McRae,
*Twisted modules and G-equivariantization in logarithmic conformal field theory*,
arXiv:1910.13226, Theorems 4.14–4.15 and 4.17. Let A be a simple vertex
operator superalgebra and Γ an actual finite subgroup of Aut(A) containing
its parity automorphism. Supply an abelian category C of strongly-graded
generalized A^Γ-modules which contains A and has the specified HLZ vertex
tensor structure. Define Rep_C A using actual unital, associative A-actions
on objects of C. It is not an arbitrary numerical model, nor is an action
alone its analytic module dictionary. Propositions 4.11 and 4.13 and Theorem 4.14 compare
categorical twisting with the actual g-twisted fields on these same objects;
retain their intertwiner, branch, grading, lower-truncation and analytic
associativity inputs. In particular μ_W(g⊠id) M_(A,W)=μ_W, while
T_g precomposes the action with g⁻¹ and sends the h-sector to ghg⁻¹.

Theorem 4.15 decomposes Rep_C A into its Γ-twisted sectors and supplies
a braided Γ-crossed supercategory. Theorem 4.17 gives the braided tensor
equivalence C ≃ (Rep_C A)^Γ by induction A⊠−, with quasi-inverse given by
Γ-fixed points. Compare the actual unit and counit, including
Ψ_W=μ_W(id_A⊠ι_(W^Γ)), all morphisms and tensor/braiding maps. The source
uses parity-compatible equivariant objects φ_W(P_A)=P_W. For the ordinary
even specialization take pure-even carriers and morphisms; the resulting
braided Γ-crossed category is not automatically fusion. The action's
source tensorator points T_g(X⊠_A Y)→T_g(X)⊠_A T_g(Y), so compare its
inverse with 0.1's tensorator convention and preserve the full coherence.
The neutral sector is the local-module category after the same handedness
comparison; an ordinary braiding on every twisted sector is not asserted.

*Needs:* VertexOperatorAlgebrasAndTensorCategories Layer 1 supplies the
generalized-module ambient C, and Layers 7–9 supply its logarithmic P(z)
tensor products and HLZ coherence, under their exact hypotheses. This
Layer 4 owns the superalgebra, finite-order g-twisted-module and full
supercategory definitions and comparisons specified above; those objects
are not asserted to be supplied by the existing VOA or Tannakian roadmap.
Use 0.1 for coherent actions. Compare Layer 3's crossed diagrams without
its fusion hypotheses. Prove the full supercategory construction with its
Koszul/parity conditions, then its ordinary pure-even specialization.
For the marked-image producer used here, record McRae, *On the tensor
structure of modules for compact orbifold vertex operator algebras*,
arXiv:1810.00747v5, Assumptions 3.1/4.2, Theorem 3.2, Proposition 3.5,
Corollary 4.8 and Proposition 4.15. In the ordinary pure-even finite-Γ
specialization, construct Φ(M)=(M⊗A)^Γ on finite-dimensional Γ-modules,
with Φ(f) induced by f⊗id and Aχ≅Φ(Mχ*). The isotypic decomposition is
A≅⊕χ Mχ⊗Aχ, with nonzero pairwise distinct simple A^Γ-modules Aχ.
Compare the actual P(z)-intertwining maps induced by A's fields and the
natural tensor comparison J:Φ(M₁)⊠Φ(M₂)→Φ(M₁⊗M₂), its unit comparison,
branches, parallel transport, associativity and braiding. Prove J is an
isomorphism before asserting that the full finite-sum image C_A is tensor
closed or transporting rigidity and the ribbon structure to that image.

Assumption 4.2 of this source requires a grading-restricted generalized
ambient category; the given strongly-graded category above retains its
full scope. Supply the actual Φ/isotypic morphisms in C and I_f as C's
P(z)-intertwining maps, with the same completions, evaluations and branches.
Equality on HLZ tensor-product generators must determine these morphisms.
For that broader carrier, compare the same P(z) universal maps and analytic
identities, and prove the corresponding J theorem in that category. The source's Proposition 4.3 proves epimorphy using the
finite semisimple target Φ(M₁⊗M₂), Proposition 3.6 and the actual image
factorization. Theorem 4.7 uses K=ker J, source representation duals,
J's unit/associativity identities and right-exact tensoring by K to prove
monomorphy. These are explicit comparison targets; inclusion of A alone
does not apply the narrower ambient-category theorem as a black box.

For finite Γ, A belongs to C_A by its finite isotypic decomposition.
Transport θ_A=id and dim(A)=Σχ dim(Mχ)dim(Mχ*)=|Γ| in that marked ribbon
image before using KO Lemma 1.20 there. Compare ε_Aι_A=id,
ι_Aε_A=|Γ|⁻¹Σγ, the evaluation ε_Aμ_A and the coevaluation's two triangles;
then compare μ_Acoev_A=|Γ|ι_A with the projection inputs of the crossed
source. A's ordinary integer grading supplies the stated twist comparison.
The actual simple-A-module comparison and the normalized pairing remain
required. Neither the full given C nor its arbitrary modules acquire
rigidity from this construction. For an infinite compact group, A need
not belong to the finite-sum image and the finite formula is not asserted.
The super parity/twist comparison remains a distinct target of this
Layer 4; the ordinary integer-grading argument does not prove it.

No rigidity or semisimplicity
of all C is required for this source route. Its categorical Theorem 3.3
nevertheless requires A's normalized self-duality, dimension |Γ| and
averaging/projection inputs; Theorem 4.15 supplies them using DLM, McRae
and KO results whose external proofs are not newly qualified here. Do not
replace an abstract nonfaithful G by its image Γ without a separate comparison
of equivariant data. The source's noncommuting twisted-intertwiner comparison
with other definitions remains limited as in Remark 4.16. C₂-cofiniteness
and strong rationality occur only in the separate Theorem 4.20/Corollary 4.23 applications;
this route neither constructs the given HLZ category nor proves general
orbifold rationality. Existing ordinary/generalized/logarithmic targets and
all their hypotheses remain unchanged. Appendix A's full crossed-coherence
argument, the categorical self-duality/projection producers, the external
intertwiner/analytic results and the actual native comparisons remain
explicit proof obligations. No ordinary braiding on every twisted sector,
fusion structure or full-C rigidity is inferred.

**Regular algebra orientation.** For the finite-dimensional
representation carrier Rep_k(G), use the function algebra A=k^G over a field k with
pointwise multiplication and unit. Fix the structural left action
`(L_g f)(x)=f(g⁻¹x)` and the commuting algebra action
`(R_h f)(x)=f(xh)`. Prove L_g L_h=L_(gh), R_g R_h=R_(gh) and
L_g R_h=R_h L_g; hence R_h is an algebra automorphism in this actual
representation category. Constants identify Hom(1,A) with k, giving
haploidity. The exact sum satisfies

`(Σ_h R_h)f = (Σ_y f(y))·1`,

so it factors through the unit. When |G| is invertible in k, its normalization gives the
projection onto constants. For the general de-equivariantization setting,
transport the algebra, group action and these maps through the marked
central embedding Rep_k(G)→Z(D) and its forgetful functor to D, using
2.1's ambient category D. A Tannakian equivalence is with the marked
subcategory, not an assumption D≅Rep_k(G).
Retain the fully faithful underlying embedding of Layer 2. The inversion
algebra isomorphism I*f=f∘inv satisfies I* L_g=R_g I* and I* R_g=L_g I*;
it explicitly compares the opposite regular convention. The structural L
and algebra R choices above are those of 2.1–2.2, the worked example and
[DGNO] §§4.1.4/4.2.4. Prove the regular-algebra transport independently
of the VOA-extension correspondence or orbifold rationality.

The pure local-module and equivariantization targets of §§0.3–0.4 are
owned here. The VOA comparison retains all the exact HKL hypotheses above;
stronger simplicity/finite-type/rigidity conclusions retain the additional
HKL 3.5 inputs. An external assembly which assumes existence of an actual
ribbon realization with the extension property is only conditional evidence:
neither existence of a numerical model nor the regular-algebra calculation
discharges that premise. Exact actual category, algebra, module and action
transports are mathematical targets on the canonical VOA specification;
source comparisons are listed in References.

## Layer 5: semilinear actions and descent along a Galois extension

Let L/K be a finite Galois extension of fields, of any characteristic, with
group Γ. A semilinear action of Γ on an L-linear category C is a coherent
action of §0.1 of the group Γ on the underlying K-linear category of C, in
which T_σ(a f)=σ(a) T_σ(f) for a ∈ L and every morphism f. The coherence data
η, the unit comparison and, for monoidal C, the tensorators are those of §0.1.
For an additive category without tensor product, the T_σ are additive equivalences
and only the associativity and unit diagrams of η are required; exactness and tensorators
are present only where C has the corresponding structure.
The category C^Γ is the category of §1.1 for this action. This layer adds the
condition on scalars and its consequences; it does not define a second notion of
action or of equivariant object. An action by L-linear functors is not
semilinear when Γ is nontrivial and C is nonzero.

Simple objects need not be split: End_C(S) may be a division algebra larger
than L. No result of this layer assumes that |Γ| is invertible in K.

### 5.1 Semilinear functors and extension of scalars

For σ ∈ Γ, a σ-semilinear functor between L-linear categories is an additive
functor T with T(a f)=σ(a) T(f). Equivalently, it is an L-linear functor to the
category with the same objects and morphisms and scalars acting through σ.
Prove that composites of σ- and τ-semilinear functors are στ-semilinear and that
a quasi-inverse of a σ-semilinear equivalence is σ⁻¹-semilinear, with the
monoidal and braided versions.

The construction in this paragraph is stated for an arbitrary extension of fields L/K, not
necessarily finite or separable. For a K-linear additive category D, let D_L be the idempotent completion of the category
with the objects of D and morphisms Hom_D(X,Y) ⊗_K L. Prove its universal
property: for every idempotent complete L-linear additive category E, restriction along D → D_L is an
equivalence from the category of L-linear functors D_L → E to the category of K-linear functors D → E, with natural
transformations as morphisms. The extension of F sends f ⊗ a to aF(f). A monoidal, braided or
rigid structure on D with K-bilinear tensor product induces one on D_L.

For the finite Galois extension L/K of this layer, letting Γ act on the second factor gives a semilinear action on D_L, with
identity comparisons η before idempotent completion. If D is semisimple with finite-dimensional Hom spaces,
so is D_L, because L/K is separable; if D has finitely many simple classes, so has D_L.

*Proof sketch.* The universal property follows from that of the idempotent completion and from the extension of a K-linear functor F to Hom_D ⊗_K L;
neither step uses finiteness or separability of L/K.
The linear, monoidal and rigid structures of the idempotent completion are in Tau Ceti; the extension of scalars on morphisms and its action of Γ are constructed here.

Comparison with modules. For the finite Galois extension L/K of this layer and abelian D, let D_(L) be the category of L-modules in D, that is, of pairs (X,α) with α:L → End_D(X) a K-algebra
homomorphism, as in TannakianCategories §4.1. The functor X ↦ L ⊗_K X extends to an equivalence D_L ≃ D_(L) of L-linear categories, under which T_σ sends (X,α)
to (X,ασ⁻¹). For D abelian and monoidal with K-bilinear tensor product it is monoidal for the tensor product of L-modules, and braided or symmetric when D is. It is
fully faithful because Hom_(D_(L))(L ⊗_K X,L ⊗_K Y) ≅ Hom_D(X,Y) ⊗_K L. It is essentially surjective because L/K is
separable: the separability idempotent splits the action map L ⊗_K X → X by a morphism of L-modules. No condition on End(1) or on lengths is needed. So D_L
is the scalar extension of TannakianCategories §4.1 when D is a tensor category in the sense of that roadmap.

This section owns D_L and its universal property, for an arbitrary extension of fields as stated above.
FusionCategoriesOverArbitraryFields §2.1 consumes them for an arbitrary extension k → K, without assuming a split unit,
and adds its own perfect-field algebra models and Deligne products. The semilinear action, the finite Galois
hypothesis and everything the rest of this layer derives from them are this roadmap's.

**Checks.**

- Rep_ℝ(C₃) has two simple objects, and its extension to ℂ has three: the
  object with endomorphism algebra ℂ becomes a sum of two simples, which exist only
  after idempotent completion.
- For a purely inseparable extension L/K, with L ≠ K, the category of finite-dimensional
  L-vector spaces is semisimple over K and its extension to L is not: L ⊗_K L
  has nilpotent elements.

([EGa], §3.1 and Remark 3.2, pp. 4–5, for semisimple categories.)

*Needs:* 0.1; TannakianCategories §4.1; Mathlib `CategoryTheory.Idempotents.Karoubi`,
`CategoryTheory.Idempotents.karoubiUniversal`, `CategoryTheory.Functor.Linear`; Mathlib `Algebra.IsSeparable`;
Tau Ceti `CategoryTheory.Idempotents.instLinearKaroubi`, `CategoryTheory.Idempotents.instLinearToKaroubi`,
`CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, `CategoryTheory.Idempotents.toKaroubiMonoidal`,
`CategoryTheory.Idempotents.Karoubi.instRigidCategory`.

### 5.2 Descent of morphisms

Let C have a semilinear action of Γ and let (X,u), (Y,v) be objects of C^Γ.
Then σ·f=v_σ T_σ(f) u_σ⁻¹ is a semilinear action of Γ on the L-vector space
Hom_C(X,Y), compatible with composition. When the action is monoidal it is compatible with the tensor product, where
T_σ(X) ⊗ T_σ(Y) is identified with T_σ(X ⊗ Y) by the tensorator, as in §1.1. Its invariants are
Hom in C^Γ, and Hom_(C^Γ)((X,u),(Y,v)) ⊗_K L → Hom_C(X,Y) is an isomorphism.
Thus C^Γ is K-linear, and the forgetful functor extends to a fully faithful L-linear functor
(C^Γ)_L → C for idempotent complete additive C.
The Hom spaces may have infinite dimension.

*Proof.* For a vector space V over L with a semilinear action of Γ, of any dimension, the map V^Γ ⊗_K L → V is an isomorphism. It is injective by
`TauCeti.GaloisDescent.liftBaseChange_injective_of_invariant`, applied to the inclusion of V^Γ, and surjective by
`TauCeti.GaloisDescent.span_invariants_eq_top`. Neither assumes that |Γ| is invertible. Apply this to V=Hom_C(X,Y). Full faithfulness extends to the idempotent completion by 5.1.

**Checks.**

- For the category of finite-dimensional complex vector spaces with complex conjugation, C^Γ is equivalent to the category of finite-dimensional
  real vector spaces, and Hom(ℂ,ℂ)^Γ=ℝ when both copies of ℂ have the standard conjugation as equivariant structure.
- For the trivial L-linear action on the same category, C^Γ is Rep_ℂ(C₂), and the map
  Hom_(C^Γ) ⊗_ℝ ℂ → Hom_C is not injective: semilinearity is needed.

*Needs:* 5.1, 1.1; Tau Ceti `TauCeti.GaloisDescent.liftBaseChange_injective_of_invariant`,
`TauCeti.GaloisDescent.span_invariants_eq_top`.

### 5.3 Effective descent

(a) For an idempotent complete K-linear additive category D, the functor
D → (D_L)^Γ, sending X to X with its canonical equivariant structure, is an
equivalence. For an idempotent complete L-linear additive category C with a semilinear action,
(C^Γ)_L → C is an equivalence, compatible with the actions of Γ.
(b) These constructions are inverse biequivalences between two 2-categories. The first has idempotent complete
K-linear additive categories, K-linear functors and natural transformations. The second has idempotent complete L-linear additive categories with a
semilinear action, L-linear functors with the intertwining isomorphisms of §0.1, and the natural transformations compatible with these isomorphisms.
(c) The same holds for monoidal and braided categories with bilinear tensor product, with monoidal or braided functors and monoidal
transformations. Rigidity holds on one side exactly when it holds on the other, and End(1)=K for D exactly when End(1)=L for D_L.
The property of being semisimple with finite-dimensional Hom spaces holds on one side exactly when it holds on the other. For such categories, the set of simple classes is finite
on one side exactly when it is finite on the other, and the condition that every simple object is split passes from D to D_L but not from C to C^Γ.

Being abelian, being symmetric, exactness of a functor, and the existence of a fiber functor over some nonzero commutative algebra also hold on one side exactly when they hold on the other.
So for Tannakian categories and exact functors the braided form of (c) restricts, through the comparison of 5.1, to the Galois form of descent of
TannakianCategories §4.3, which is cited for this case.

*Proof sketch.* Full faithfulness is 5.2. The category C^Γ is idempotent complete: let e=ip be an equivariant idempotent on (X,u), with pi=1 a splitting in C
through an object Y. Then p u_σ T_σ(i):T_σ(Y) → Y, with inverse T_σ(p)u_σ⁻¹i, is an equivariant structure on Y for which i and p are equivariant; its coherence
follows from the equivariance of e. Put I(X)=⊕_σ T_σ(X), as in §1.1. Then X is a
summand of the underlying object of I(X), so every object of C is a summand
of an object from C^Γ. Let a ∈ L have trace 1 over K. For (X,u) in C^Γ the counit
I(X) → X has the equivariant section with components T_σ(a) u_σ⁻¹, where a denotes multiplication by a on X; the composite is
multiplication by Σ_σ σ(a)=1. If C=D_L and X is a summand of the image of X₀ in D, then (X,u)
is a summand of I(X₀). Let b_i be a K-basis of L. The vectors (σ(b_i))_σ are invariant in the semilinear permutation module ⊕_σ L, and
they are an L-basis because the matrix (σ(b_i)) is invertible by linear independence of the elements of Γ. The same matrix gives an equivariant isomorphism of I(X₀) with
the image of a sum of |Γ| copies of X₀. The idempotent of this sum with image (X,u) descends by 5.2 and splits in D. For (c), duals are unique up to
unique isomorphism, and a finite-dimensional K-algebra A is semisimple exactly when A ⊗_K L is. An idempotent complete additive category with finite-dimensional Hom spaces
is semisimple exactly when all its endomorphism algebras are. Each simple object of D has finite length in D_L, and each simple object S of C is a summand of the image of the object I(S) of C^Γ, which has finite length. So if D has finitely many simple classes, so has D_L.
Conversely, let S_i be the finitely many simple objects of C up to isomorphism. The underlying object of (X,u) in C^Γ is a finite sum of the S_i, so I(X) is a finite sum of the I(S_i), and the section above makes
(X,u) a retract of it. All simple objects of C^Γ therefore occur among the finitely many simple constituents of the I(S_i).
If D is abelian, so is D_L by 5.1; if C is abelian, so is C^Γ, because the equivalences T_σ are exact. The functor D → D_L is faithful and exact and reflects exactness, and every object of D_L
is a summand of an object from D, which gives the statement on exact functors. A fiber functor on D over R extends to D_L over R ⊗_K L, and a fiber functor on D_L over R restricts to D.

**Checks.**

- If the characteristic p divides |Γ|, the section defined with trace 1 still
  exists, while the average over Γ does not.
- For C=0 both sides are 0. For Γ=1 both functors are the identity up to equivalence.
- The real category of finite-dimensional ℍ-modules becomes, over ℂ, equivalent to complex vector spaces,
  with its simple object sent to a sum of two simples. The split condition does not descend.

([EGa], Proposition 3.5 and its proof, pp. 7–8, for semisimple categories.)

*Needs:* 0.1, 1.1, 5.1, 5.2; TannakianCategories §4.3; Mathlib `Algebra.trace_surjective`, `linearIndependent_monoidHom`.

### 5.4 Lifting an action from isomorphism classes

Let C be an L-linear monoidal category, idempotent complete and additive, with bilinear tensor
product. Let E be the group of pairs (σ,[T]) with σ ∈ Γ and [T] the
isomorphism class of a σ-semilinear monoidal autoequivalence T, let A be the subgroup of
L-linear classes, and let M=Aut_⊗(Id_C), an abelian group. There is an exact
sequence 1 → A → E → Γ. The group E acts on M by transport along T. For a section s:Γ → E, M is a
Γ-module through s, and H^i(Γ,M) below is formed with this module.

(a) A semilinear monoidal action determines a homomorphism s:Γ → E that is a section of
E → Γ. The existence of such a section is a first condition; it can fail when E → Γ is not surjective or does not split.
(b) Fix s and choose T_σ in s(σ) with T_1=Id, and monoidal isomorphisms η_(σ,τ):T_σ T_τ → T_(στ) that are identities when σ or τ is 1.
The failure of associativity is a 3-cocycle, whose class in H³(Γ,M) is
independent of the choices. It vanishes if and only if s comes from a semilinear action.
(c) If the class in (b) vanishes, the actions with section s, up to equivalences whose
underlying monoidal functor is the identity of C, form a torsor under H²(Γ,M).
The set of actions is empty for a section with nonzero class.
In particular, for M=1 every section comes from exactly one action up to
unique such equivalence. This does not say that the section is unique.
(d) K-forms of C are pairs of an idempotent complete K-linear monoidal category D and an L-linear monoidal equivalence D_L ≃ C. The
categories D that occur, up to K-linear monoidal equivalence, correspond to semilinear
actions up to action-intertwining equivalence. Such an equivalence transports s by
conjugation with an element α of A, and transports the class in the torsor of (c) from s to αsα⁻¹. So the classification
is the set of pairs of a section whose class in (b) vanishes and an element of its torsor, modulo A; for M=1 it is
the set of sections modulo conjugation by A.

The braided version replaces monoidal autoequivalences by braided ones.

*Proof sketch.* Both composites of three comparisons T_ρ T_σ T_τ → T_(ρστ) differ by an element
of M, and changing η changes it by a coboundary. Two associative choices differ by a 2-cocycle, and changes of the
identifications T_σ → T'_σ give the coboundaries. (d) follows from 5.3.

**Checks.**

- For Vec_(C₂) over ℂ and complex conjugation, A=1 and M={±1}, with H²(Γ,M) of order 2.
  There are two forms over ℝ: Vec_(C₂) over ℝ, and a category with simple objects 1 and X,
  End(X)=ℍ and X ⊗ X=4·1.
- For Rep(A₅ × A₅) over ℂ and complex conjugation, M is the centre of the group, which is trivial.
  The section given by entrywise conjugation of matrices and its product with the exchange of
  the two factors give different real forms: all 25 simples are fixed in the first case, and the simples form 15 orbits in the second.
- For the category of finite-dimensional complex vector spaces, M=1 as a monoidal category, and
  ℝ-vector spaces are the only form. The category of ℍ-modules is a form of the linear category
  only.

([EGa], for semisimple categories: (a)–(c) §§3.2–3.4, pp. 5–7, and Proposition 3.8(i)–(ii), pp. 9–10; (d) Proposition 3.8(iii), p. 10; the braided version §3.9, p. 13;
the first Check is Example 3.11, p. 11, and the third is a case of Example 3.9, p. 10.)

*Needs:* 0.1, 5.3; Mathlib `groupCohomology` of `Rep.ofMulDistribMulAction Γ M`, in degrees 2 and 3.

### 5.5 Simple objects of the descended category

Let C be semisimple with finite-dimensional Hom spaces over L, with a semilinear action of Γ.
For a simple object S let H={h ∈ Γ : T_h(S) ≅ S}, D=End_C(S), and let F be
the centre of D, a finite extension of L. Choose isomorphisms v_h:T_h(S) → S with v_1 given by the unit comparison,
and put σ_h(d)=v_h T_h(d) v_h⁻¹ for d ∈ D and v_g T_g(v_h)=c_(g,h) v_(gh) η_(g,h)
with c_(g,h) ∈ D^×. Let B=⊕_(h ∈ H) D u_h with u_h d=σ_h(d) u_h and u_g u_h=c_(g,h) u_(gh).

(a) The σ_h and c_(g,h) form a crossed system on the K-algebra D, and B is its algebra `TauCeti.CrossedSystem.Algebra`. So B is associative, and
`TauCeti.CrossedSystem.Algebra.gaugeEquiv` shows that it is independent of the choice of the v_h up to isomorphism. The target here is the rest of (a): the group H acts faithfully on F, since it does on L,
and B is a central simple algebra over F^H with B ⊗_(F^H) F ≅ M_(|H|)(D).
(b) The simple objects of C^Γ correspond to the Γ-orbits of simple classes
of C. Say that an object of C^Γ lies over the orbit of S if all simple summands of its underlying object, a finite direct sum of simples, are in this orbit. These objects form a category equivalent to finitely generated right
B-modules, by X ↦ Hom_C(S,X); D acts by composition and f·u_h is the f′ with
w_h T_h(f′) v_h⁻¹=f, where w is the equivariant structure of X.
(c) The simple object Ŝ over the orbit of S has End(Ŝ) ≅ Δ, the division algebra with
centre F^H in the Brauer class of B. The underlying object of Ŝ is m·⊕_(g ∈ Γ/H) T_g(S)
with m=ind(Δ)/ind(D), an integer.
(d) If S is split, then D=F=L and B is the crossed product of L/L^H by the 2-cocycle c. Then End(Ŝ) has centre L^H and
m is the index of the class of c in Br(L/L^H).

For linear actions §1.2 uses representations of a central extension of the
stabilizer with scalars acting linearly; here scalars do not commute with u_h, and
the crossed product replaces the twisted group algebra.

FusionCategoriesOverArbitraryFields §§2.2–2.3 compare the multiplicity m of (c) with the Wedderburn decomposition of
L ⊗_K End(Ŝ) ≅ L ⊗_K Δ, the scalar extension of the endomorphism algebra of the simple object Ŝ over the base field,
over a perfect base field and in the other direction along the same Galois extension. In that roadmap's notation, where
the base field is k and S is the simple object over k, the same algebra is written L ⊗_k End(S). Both indices in
m=ind(Δ)/ind(D) are taken over the centre of the algebra, so ind(D)=1 says that D is commutative and not that S is
split; the first Check below is a nonsplit simple with ind(D)=1.

*Proof sketch.* First reduce to H=Γ by a relative induction; §1.1 induces only from the trivial subgroup. For (X,u) over the orbit of S, the
S-isotypic summand X_S has the restricted action of H, and X=⊕ u_g(T_g(X_S)) over representatives g of the left cosets gH. Conversely, for an
H-equivariant S-isotypic object Y, the sum ⊕ T_g(Y) over these representatives has a Γ-equivariant structure: for γg=g′h, the component
T_γ T_g(Y) → T_(g′)(Y) is composed of η and T_(g′) applied to the H-structure of Y. These constructions are inverse equivalences. Now let H=Γ. An
equivariant structure on an S-isotypic object is the same as an extension of the D-module Hom_C(S,X) to a
B-module. An ideal of B is generated by its intersection with D, by the argument on a shortest element, as H acts
faithfully on F. The dimension of B over F^H is |H|² dim_F D. If B ≅ M_r(Δ), the simple right module has endomorphism algebra Δ, and
r ind(Δ)=|H| ind(D). Comparing dimensions gives m.

**Checks.**

- For Rep(C₃) over ℚ(√2) with its canonical descent to ℚ, the nontrivial simple S has
  D=F=ℚ(√2,ζ₃) and H=Γ, so F^H=ℚ(ζ₃), B ≅ M₂(ℚ(ζ₃)) and End(Ŝ)=ℚ(ζ₃). The centre
  is F^H and not L^H=ℚ.
- For ℂ/ℝ, S split with H=Γ and c=1, B is the crossed product ℂ ⋊ C₂ ≅ M₂(ℝ), End(Ŝ)=ℝ and m=1. With
  c_(σ,σ)=−1, B=ℍ, End(Ŝ)=ℍ and m=2. The second case occurs for X in the second real form of Vec_(C₂) in 5.4, and not
  for the unit object of a monoidal action.
- For the canonical descent of Rep(C₃) from ℂ to ℝ, the two nontrivial characters form one orbit with H=1. So B=ℂ, End(Ŝ)=ℂ and m=1.

([EGa], Example 3.10, pp. 10–11, for the split case (d).)

*Needs:* 1.1, 5.2, 5.3; Tau Ceti `TauCeti.CrossedSystem`, `TauCeti.CrossedSystem.Algebra`, `TauCeti.CrossedSystem.Algebra.gaugeEquiv`,
`TauCeti.CrossedSystem.opInv` (for right modules), all in `TauCeti/Algebra/CrossedProduct/Noncommutative/`; Tau Ceti `TauCeti.Algebra.index`.

### 5.6 Fields of moduli and fields of definition

Let C be an L-linear monoidal category as in 5.4. For σ ∈ Γ let ^σC be C with scalars
acting through σ⁻¹, so that L-linear monoidal equivalences ^σC ≃ C are σ-semilinear monoidal
autoequivalences of C.

(a) Γ_C={σ ∈ Γ : ^σC ≃ C} is a subgroup, the image of E → Γ in 5.4. Its fixed field is the field of moduli of C relative to
L/K. If C is semisimple, let Γ_C^lab be the subgroup of those σ for which the equivalence can be chosen to
fix every isomorphism class of simple objects. Its fixed field is the field of moduli of C with
labelled simple objects, and contains the field of moduli.
(b) For an intermediate field K ⊆ K′ ⊆ L, C has a form over K′ if and only if Gal(L/K′) ⊆ Γ_C and there is a section over
Gal(L/K′) whose class in H³(Gal(L/K′),M) vanishes. Hence every intermediate field of L/K over which C has a form contains the field of moduli.
Let C be semisimple. A form is labelled if Gal(L/K′) fixes every simple class of C for the induced action. Let E^lab be the subgroup of E of classes that
fix every simple class. There is a labelled form over K′ if and only if there is a section Gal(L/K′) → E^lab over Gal(L/K′) whose class in H³(Gal(L/K′),M) vanishes, with M
a module through this section. Hence every intermediate field with a labelled form over it contains the field of moduli with labels.
(c) Let x be a function of L-linear monoidal categories with values in L, invariant under equivalence, with
x(^σC)=σ(x(C)) for σ ∈ Γ. Then x(C) lies in the field of moduli. A function of categories with labelled simples with the same properties takes values in the field of moduli with labels.
(d) A field of moduli need not be a field of definition: the remaining conditions are those of (b). They are
satisfied if M=1 and the extension of Γ_C by A has a section.

The braided version uses braided equivalences.

*Proof sketch.* A form over K′ gives a semilinear action of Gal(L/K′) by 5.3, hence classes in E over
every σ. Conversely apply 5.4 (b) and 5.3. For (c), apply the invariance to ^σC ≃ C for σ ∈ Γ_C.

**Checks.**

- The Fibonacci category over ℚ(√5) and its conjugate, the Yang–Lee category, are not equivalent. For K=ℚ the group Γ_C is trivial, and the
  field of moduli is ℚ(√5).
- Rep(C₃) over ℚ(ζ₃) is the extension of Rep_ℚ(C₃), for which Γ exchanges the two nontrivial
  characters. It is also the extension of the category of C₃-graded rational vector spaces, for which Γ
  fixes them. Its field of moduli with labels is ℚ, and one form over ℚ is labelled and the other is not.
- Let ω generate H³(ℤ/5,ℚ(ζ₅)^×) ≅ ℤ/5 and C=Vec^ω over ℚ(ζ₅). The automorphism ζ₅ ↦ ζ₅^a sends [ω] to a[ω], and the
  automorphism b of ℤ/5 sends it to b²[ω]. So Γ_C consists of the squares {1,4}, and the field of moduli is ℚ(√5); with labels it is ℚ(ζ₅).
  There is no form over ℚ(√5). An element of E over the automorphism with a=4 permutes the simple classes by b with b²=4, so b=2 or b=3, of order 4 in (ℤ/5)^×. A section over the group
  {1,4} of order 2 would give b of order at most 2. So the field of moduli is not a field of definition, and the condition that fails is the existence of a section.

([EGa], Examples 3.3, 3.4 and 3.6, pp. 6–8, for the third Check.)

*Needs:* 5.3, 5.4.

[EGa] treats semisimple categories over a perfect field K. The statements for idempotent complete additive categories and the
crossed-product description with nonsplit simple objects are formulated here.

## Worked examples

- For A=1 with its canonical equivariant algebra structure, every module is
  local and 0.4 reduces to the identity equivalence on C^G.
- For a nontransparent Tannakian regular algebra, locality selects the
  neutral centralizer part of de-equivariantization in 3.2; it does not give
  an ordinary braiding on the entire crossed category.

- For the stabilizer extension acting on `Hom(Y,X)`, where Y is
  equivariant and X is the chosen simple, the action is
  `f ↦ v T_g(f) u_g⁻¹`. Replacing v by λv multiplies f by λ.
  On `Hom(X,Y)` the action `f ↦ u_g T_g(f) v⁻¹` instead
  multiplies by λ⁻¹. This fixes the central scalar character in 1.2.

- For the trivial Vec action, `u_g u_h=u_gh`; with tensorator the identity,
  the equation for equivariant tensor products is the ordinary tensor
  representation equation. This detects reversed multiplication of η.
- On Fun(G,k) write `r_g(f)(x)=f(xg)`. Then `r_g r_h=r_gh`.
  Pullback module actions along `r_g⁻¹` compose as `T_g T_h=T_gh`;
  using `r_g` instead produces the opposite action.
- In a pointed braided category, `γ_X` on degrees x,a is a nonzero
  scalar times the flip. The left action `ρ γ_X⁻¹` uses its inverse
  scalar. This example distinguishes the scalar from its inverse.


- Trivial action on Vec gives Vec^G ≃ Rep(G) and Vec ⋊ G ≃ Vec_G;
  the Morita comparison recovers their braided-equivalent centres.
- In characteristic p dividing |G|, Vec^G remains finite tensor but is not
  fusion. This detects an unjustified averaging or semisimplicity claim.
- A weak action on Vec with its monoidal coherence retained gives the
  ordinary Rep(G) case; stabilizer multipliers in a general C cannot be
  discarded merely because each T_g is isomorphic to a chosen functor.
- De-equivariantizing Rep(G) by its own standard embedding gives Vec.
- For a pre-metric group (B,q) and an isotropic subgroup H inside the
  radical of its bicharacter, the ordinary braided quotient has underlying
  group B/H and the descended quadratic form. It need not be nondegenerate.
- A noncentral Tannakian subcategory in a nondegenerate braided category
  gives a faithful crossed grading, rather than an ordinary braiding on all
  of D_G. Compare the neutral centralizer explicitly.

## Scope and ownership

This roadmap owns coherent tensor actions, equivariantization, crossed
products, inverse de-equivariantization and braided G-crossed comparisons. Sections
0.3–0.4 additionally own locality, its braided/ribbon module structures and
their equivariant compatibility; Layer 4 records the conditional HKL interface.
It consumes projective representation theory and centralizer theory;
classification of graded extensions by O₃/O₄ belongs to
FusionExtensionsAndBrauerPicard. Full Tannakian recognition, super
fibre-functor interfaces and Deligne's theorem belong to TannakianCategories.
Layer 4 owns the superalgebra, module-supercategory and crossed-supercategory
constructions specified above. Layer 5 owns semilinear actions of finite Galois groups and descent of linear, monoidal and braided categories,
without assuming them abelian, rigid or symmetric; TannakianCategories Layer 4 owns modules in a tensor category, scalar extension of tensor categories in its sense, and descent of
Tannakian categories, and §§5.1 and 5.3 compare the two. No theorem here identifies an arbitrary
symmetric subcategory with Rep(G).

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Finite algebra models, exact module categories, algebra objects, internal
Homs from §§1.1–1.2, 3.1 support Layers 0–2. Its §0.5 supplies
general finite FP dimension. Equivariant module functors are owned here. Its finite
hypotheses must accompany C^G, and its module comparisons retain handedness.

### From HopfologicalAlgebra, QuantumGroups and HopfBraidingAndDoubles

HopfologicalAlgebra §§2.1, 3.1 supplies module tensor/dual structures and
the smash algebra with its compatible-module dictionary. QuantumGroups
§8.5 supplies the corresponding module tensor carriers. HopfBraidingAndDoubles
§§0.1, 1.1 supplies algebraic R-matrices and their braiding/dual comparisons;
§§2.1–2.2 supplies the grouplike pivot g=u v⁻¹ and ribbon twist v⁻¹ with
their exact hypotheses. Section 1.1a here owns the Hopf-automorphism
specialization, the Hopf structure on that smash algebra and the actual
all-module equivariant tensor comparison for arbitrary discrete groups,
with its finite-dimensional restriction. Cardinality and averaging formulas
use finite G. Bijective antipodes, R/v invariance and
semisimplicity remain separate assumptions for the conclusions using them.

### From TensorMoritaAndCentres

Use mixed bimodule products and balanced tensor over A, exact dual
categories and Morita centre transport in 1.3 and Layer 2. Section 0.1
supplies balanced tensor over algebra objects for the finite case of 0.3. The regular
module dual is C^rev under ordinary endofunctor composition; convert that
orientation rather than silently identifying it with C.

### From SheafTheoreticSmithTheory

Section 7.3 supplies the underlying equivariant-object category and
morphisms. Layers 0–1 here add coherent tensor actions, monoidal and
rigid structures, induction and the finite/fusion hypotheses.

### From CohomologyOfGroups and InductionRestriction

Use scalar group cochains, coboundaries, extension equivalence and
projective/twisted-group-algebra representations for 1.2. Translate the
multiplicative coefficient k× to the existing additive cohomology API.

### From TannakianCategories

Section 4.1 supplies the category of L-modules in a tensor category and its tensor product, compared with D_L in 5.1.
Section 4.3 supplies the Galois descent of Tannakian categories, the case of 5.3 (c) cited there.

### From BraidedFusionAndModularData and PivotalSpherical

Use Müger centralizers and nondegeneracy in Layer 3, the transparency
criterion in 0.3, and PivotalSpherical Layer 10 for balancing/ribbon
structures in 0.3–0.4. The ambient braiding is Mathlib’s native API;
no categorical global dimension is substituted for FP dimension.

### From VertexOperatorAlgebrasAndTensorCategories (conditional)

Its §1.1/§1.6 VOA/module and intertwining specifications, §§5.1–5.3
graded traces and Layers 8–10 analytic/vertex tensor/ribbon targets are the
canonical inputs for Layer 4 under that roadmap's stated hypotheses.
The tensor constructions in §§0.1–3.2
and 0.3–0.4 are independent of it.

### From ConcreteFusionCategories

Sections 2.1–2.2 supply the pointed/pre-metric classification for the
quotient example.

### From Mathlib and Tau Ceti

Reuse `CategoryTheory.Functor.Monoidal`,
`CategoryTheory.NatTrans.IsMonoidal`, functors, natural isomorphisms, limits, finite
biproducts and existing centre carriers. Action coherence
is an extension of those structures, not a new dialect of tensor functors.
Use existing Representation and group algebra APIs for Rep_k(G).

For Layer 5 use from Mathlib `CategoryTheory.Idempotents.Karoubi` with
`CategoryTheory.Idempotents.karoubiUniversal`, `CategoryTheory.Functor.Linear`,
`Algebra.IsSeparable`, `linearIndependent_monoidHom`, `Algebra.trace_surjective`,
`groupCohomology` and `Rep.ofMulDistribMulAction`. From Tau Ceti use the
linear, monoidal and rigid structures of the idempotent completion
(`TauCeti/CategoryTheory/Linear/Karoubi.lean`,
`TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/`), Galois descent of
vector spaces (`TauCeti/RepresentationTheory/GaloisDescent/`), crossed
systems and their algebras (`TauCeti/Algebra/CrossedProduct/Noncommutative/`)
and the index `TauCeti.Algebra.index`.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: §§2.7, 4.15, Exercise 5.5.10, §§7.12, 8.23–8.24.
  Errata: https://math.mit.edu/~etingof/EGNOcorr.pdf; the correction to
  Definition 8.24.1 is applied to the crossed tensorator indices.
- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik, *On braided fusion
  categories I*, Selecta Math. 16 (2010), 1–119, arXiv:0906.0620,
  §§4.2–4.4 (equivariantization, de-equivariantization and crossed structures).

- [EGa] P. Etingof and S. Gelaki, *Descent and forms of tensor categories*,
  Int. Math. Res. Not. IMRN 2012, no. 13, 3040–3063, doi:10.1093/imrn/rnr119;
  arXiv:1102.0657. Page numbers refer to arXiv v2.

- [KO] A. Kirillov Jr. and V. Ostrik, *On a q-analog of the McKay
  correspondence and the ADE classification of sl2 conformal field theories*,
  Adv. Math. 171 (2002), 183–227, arXiv:math/0101219v3:
  Definitions 1.8/1.11, Theorems 1.5/1.10/1.15/1.17/3.3.
- Canonical VOA specification:
  [VertexOperatorAlgebrasAndTensorCategories](../VertexOperatorAlgebrasAndTensorCategories/README.md),
  §1.1/§1.6, §§5.1–5.3 and Layers 8–10. The application consumes its exact
  mathematical hypotheses, not a foreign library's type aliases.
- Additional proof source:
  [jcguu95/Lean_VOA at commit 72b113f](https://github.com/jcguu95/Lean_VOA/tree/72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1/VOA/Maintained),
  commit 72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1.
  Selected files are TensorCategories/Huang/RepPackagingAssembly.lean,
  HuangRigidAssembly.lean, ZhuRepModel.lean, and
  Characters/Huang/TannakianRepG.lean, TannakianAlgebra.lean and
  TannakianInterface.lean.
  They provide proof material for structural/ribbon comparisons, matrix
  normalization, regular functions and the unit-factorization calculation.
  Their supplied actual module-family, rigidity and dual-pairing hypotheses
  must be compared with the canonical carriers. At this commit,
  TannakianRepG's homRightFDRepEquiv and finrank_hom_rightFDRep prove
  regular-representation Hom comparisons; TannakianAlgebra's
  regularAlgebra_of_factorized transports the commutative haploid algebra
  under its Deligne, pseudo-unitary and factorization hypotheses;
  TannakianInterface's sum_leftTranslHom proves the unnormalized sum's
  unit factorization, not normalized idempotence. Its iTannakian_of_inputs
  and the selected MainTannakian consumers take the extension through an
  hHK input. The HKLExtensionProperty record additionally assumes the
  source's strong rationality and positivity predicate, finite Γ,
  central-charge equality, fixed-VOA identification and an all-n graded
  multiplicity formula. These declarations at the cited commit do not prove that stronger
  record or the same-extension construction; this is not a source-wide
  absence claim. No external code is adapted in this roadmap.
  Adapted code must retain its file-header attribution to Fedor K. Popov
  and the applicable Apache 2.0 terms.
- [HKL] Y.-Z. Huang, A. Kirillov Jr. and J. Lepowsky, *Braided tensor
  categories and extensions of vertex operator algebras*, arXiv:1406.3420v1:
  Definition 3.1, Theorems 3.2/3.4/3.5.
- [Hu3] Y.-Z. Huang, *Generalized Rationality and a “Jacobi Identity” for
  Intertwining Operator Algebras*, arXiv:q-alg/9704008v3, Definition 2.1,
  Proposition 1.7, Lemma 4.1, Theorems 4.2–4.3 and Remark 4.5.
  The selected route retains real h_a+ℤ weight supports and its exact
  three-variable convergence premise.
- [McRae] R. McRae, *Twisted modules and G-equivariantization in
  logarithmic conformal field theory*, arXiv:1910.13226v2:
  §§2.1 and 2.3, Definitions 2.1, 2.3, 2.6, 4.1, 4.3 and 4.6;
  Assumption 3.1, Theorems 3.3, 4.14–4.15 and 4.17,
  Propositions 4.11 and 4.13, and Remark 4.16.
- [McRae compact] R. McRae, *On the tensor structure of modules for compact
  orbifold vertex operator algebras*, arXiv:1810.00747v5:
  Assumptions 3.1/4.2, Theorem 3.2, Corollary 4.8, Proposition 4.15.
