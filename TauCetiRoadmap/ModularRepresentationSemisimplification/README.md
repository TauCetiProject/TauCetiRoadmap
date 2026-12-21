# Roadmap: Green correspondence and semisimplification of modular group representations

**Summary.** Let `k` be algebraically closed of characteristic `p>0`, let
`G` be finite, let `P` be a Sylow `p`-subgroup and let `N=N_G(P)`. Etingof--Ostrik prove that
restriction from `G` to `N` induces a tensor equivalence between the
semisimplifications of their representation categories. Their proof isolates
exactly the indecomposable modules of nonzero dimension by relative
projectivity, vertices and Green correspondence. This roadmap develops that
modular-representation layer, proves the normalizer equivalence, and then
computes its cyclic-Sylow, symmetric-group and Deligne-category consequences.

QuantumGroupsAtRootsOfUnity supplies the negligible ideal and general
semisimplicity theorem; TensorCategorySemisimplificationFunctoriality supplies
tensor-functor descent and compatibility with equivariantization. Existing
induction, Mackey and Sylow theory supply the modular-representation interfaces.

Layer 0 builds relative projectivity, vertices and Green correspondence.
Layer 1 constructs the normalizer equivalence; Layers 2–3 develop the cyclic-Sylow
coherence class and symmetric-group applications; Layer 4 constructs the
abelian Deligne-envelope comparison.

## Conventions

- In Layers 0–3, `k` is algebraically closed of characteristic `p>0`, with
  `p` prime. Layer 4 works over `ℂ` and has its own hypotheses. All
  representations are finite-dimensional. `Rep̄_k(G)` denotes the
  quotient by negligible morphisms, not the semisimplification of the group
  algebra as an ordinary algebra.
- Relative `H`-projectivity means being a direct summand of `Ind_H^G(V)` for
  some `H`-module `V`. A vertex is inclusion-minimal among such subgroups and
  is defined only up to conjugacy after the conjugacy theorem is proved.
- `N_G(P)` is the subgroup normalizer and `L=N_G(P)/P`. Since `P` is Sylow,
  `[G:N_G(P)]` and `|L|` are nonzero in `k`.
- Statements about simple objects of a semisimplification use the
  nonzero-dimensional indecomposable representatives supplied by the general
  semisimplification theorem over this algebraically closed field. In
  particular the local endomorphism ring of an indecomposable has residue
  field `k`; this is not asserted over an arbitrary field.
- `Ver_p` denotes the Verlinde category of QuantumGroupsAtRootsOfUnity §9.2.
  Its identification with the semisimplification of `Rep_k(ℤ/p)` is a target
  of §2.1, not a second definition or an assumed supplier theorem.
  For odd `p`, `Ver_p=Ver_p⁺⊠Supervec` with the standard symmetric structure.
- The superscript `C^L` means equivariantization by an action, not a fixed
  full subcategory. The action on `Ver_p` may carry nontrivial coherence even
  when it is trivial on equivalence classes of objects.

## Layer 0: vertices and Green correspondence

### 0.1 Relative projectivity

Define `IsRelativelyProjective H M` by a split monomorphism
`M ⟶ Ind_H^G(V)` for some finite-dimensional `H`-module `V`. Prove invariance
under isomorphism and conjugation of both `H` and `M`. Relate the categorical
retract definition to direct summands of group-algebra modules.

The subgroup and induced object must remain explicit. An existential claim
that `M` is merely projective as a `k[G]`-module is the special case `H=1`,
not the definition.

Source: [EO] Definition 4.4.

`IsRelativelyProjective` uses the pinned finite-dimensional induction carrier
`TauCeti.indFDRep`. The proved `IsRelativelyProjective.of_iso` is a sanity
check for transport of this definition.

*Needs:* `TauCeti.indFDRep`; native split monomorphisms and retracts.

### 0.2 Vertices

For an indecomposable `G`-module, prove existence of a subgroup minimal for
relative projectivity, that all minimal choices are conjugate, and that they
are `p`-groups. Define `IsVertex` as such a minimal subgroup and prove transport
under module isomorphism and group conjugation.

Do not identify a module vertex with the defect group of its block. Existing
block roadmaps deliberately construct defect groups through Brauer maps and
relative traces without owning module vertices.

*Needs:* §0.1.

Source: [EO]
Proposition 4.5 and Definition 4.6, p.16; [A] Chapter III, §9.
The EO vertex paragraph allows any characteristic-p field. Existence
also uses finite subgroup minimality and relative G-projectivity; neither
conjugacy nor p-group structure is a field of `IsVertex`.

### 0.3 Mackey decomposition and Green indecomposability

State the Mackey decomposition of
`Res_P^G Ind_H^G(V)` over `P\\G/H`. Prove Green's indecomposability theorem in
the needed form: induction from a subnormal subgroup of a finite `p`-group
sends an absolutely indecomposable module to an absolutely indecomposable
module. Over the standing algebraically closed field, finite-dimensional
indecomposable modules are absolutely indecomposable. No arbitrary-field
version with mere indecomposability is asserted. Deduce that every
direct summand contributed by a proper intersection `P∩sHs⁻¹` has dimension
divisible by `[P:P∩sHs⁻¹]`, hence zero in `k`.

Use this to prove that an indecomposable module whose dimension is nonzero in
`k` has Sylow `p`-subgroup vertex. The converse is not asserted: a module with
Sylow vertex can still have zero dimension.

*Needs:* §§0.1--0.2;
RepresentationTheory/InductionRestriction §3.1.

Source: [EO] Proposition 4.7, pp.16–17, including its Mackey/Green proof;
[G] Theorem 9 is cited indirectly through EO. Here “dimension nonzero”
is `(Module.finrank k M : k) ≠ 0`, not positivity of its natural-number
dimension. The nonzero indecomposable hypothesis is retained. The
absolute-indecomposability step is needed before concluding that
indecomposable summands of an induction are themselves induced; total
dimension divisibility alone would not prove the assertion for summands.

### 0.4 Green correspondence

Construct the Green bijection between indecomposable `G`-modules with Sylow
vertex `P` and indecomposable `N_G(P)`-modules with vertex `P`. For the
correspondent `X°`, prove

`Res_N^G(X) ≅ X° ⊕ R`,

where every indecomposable summand of `R` has vertex different from `P`.
Prove uniqueness of `X°`; derive compatibility with conjugation and module
isomorphism from that uniqueness.

Only the Sylow-vertex instance needed below is owned here; a broader Green
triple must separately assume the usual normalizer-containment hypotheses.
The Brauer-tree application for a cyclic defect block remains with its
specialized roadmap.

*Needs:* §§0.1--0.3.

Source: [EO] Theorem 4.8; [A]
Chapter III. The statement is restricted to `H=P`: for a broader vertex H≤N_G(P),
the Green triple must additionally provide N_G(H)≤N_G(P). The raw
EO formulation for every H≤N_G(P) is false, even over an algebraically
closed characteristic-2 field (S₃, P=C₂, H=1 gives two versus one
projective isomorphism classes). For our P, P is normal in N_G(P),
so “vertex different from P” is equivalently “vertex not conjugate to P”.
Uniqueness means uniqueness of the correspondent up to representation
isomorphism; no canonical splitting or uniqueness of all remainders is
asserted. EO p.17 states the decomposition and uses this Sylow case.
The three Green statements in Suggested.lean retain algebraic closedness
as an explicit scope choice matching the later semisimplification applications;
the Mackey and Krull–Schmidt correspondence itself holds over any
field of characteristic p.

## Layer 1: the Sylow-normalizer equivalence

### 1.1 Restriction preserves negligible morphisms

Let `F:Rep_k(G)⥤Rep_k(N)` be restriction, carried natively by
`sylowNormalizerRestriction` on finite-dimensional representations.
Since `[G:N]` is nonzero in `k`,
apply the dimension-scaling restriction criterion to prove that every
negligible `G`-morphism remains negligible after restriction. Construct the
descended tensor functor `F̄:Rep̄_k(G)⥤Rep̄_k(N)` and its commuting square
with the two quotient functors.

Restriction does not preserve negligibility for an arbitrary subgroup whose
index vanishes in `k`; the Sylow-normalizer index is an essential hypothesis.
The `IsAlgClosed k` binder in the Suggested `res_negligible` signature
is an explicit scope choice matching the later semisimplification
applications, not a claimed necessary condition of trace preservation.

*Needs:* QuantumGroupsAtRootsOfUnity §9.1;
TensorCategorySemisimplificationFunctoriality §4.3.

Source: [EO]
Proposition 4.1 and Corollary 3.23.
`IsNegligible` defines the native FDRep trace pairing; `res_negligible` states
its preservation under `sylowNormalizerRestriction`.

### 1.2 Equivalence on semisimplifications

Use §§0.3--0.4 to prove that `F̄` sends every simple object represented by a
nonzero-dimensional indecomposable `X` to the simple represented by its Green
correspondent `X°`; all other summands of `Res_N^G(X)` are negligible. Deduce
injectivity on simple isomorphism classes.

For surjectivity, show that an indecomposable `N`-module representing a simple
object is a direct summand of `Res_N^G Ind_N^G(Y)`. Conclude that `F̄` is a
tensor equivalence. For simple representatives the quotient endomorphism
rings are `k`; prove that restriction gives the unital `k`-linear
isomorphism on each such endomorphism ring and that Hom spaces between
distinct simples vanish. Extend this to finite direct sums to establish full
faithfulness, together with essential surjectivity. A bijection on simple
objects alone is not the full-faithfulness proof.

*Needs:* §§0.3--0.4 and 1.1.
Source: [EO] Theorem 4.2.

### 1.3 Equivariantization by the Sylow quotient

Prove that `P` is normal in `N` and that `L=N/P` has order nonzero in `k`.
Identify `Rep_k(N)` with the `L`-equivariantization of `Rep_k(P)` for the
extension `1→P→N→L→1`. Combine §1.2 with semisimplification commuting with
finite-group equivariantization to obtain

`Rep̄_k(G) ≃ Rep̄_k(P)^L`.

Do not replace the extension action by a semidirect-product action unless the
extension splits.

*Needs:* §1.2;
TensorGroupActionsAndEquivariantization §1.1b;
TensorCategorySemisimplificationFunctoriality §§3.2–3.3.

Source: [EO]
Corollary 4.3.

## Layer 2: cyclic Sylow subgroups

### 2.1 The Verlinde description

Assume `P≅ℤ/p`. This unit owns the following additional inputs over the
standing algebraically closed field; they are targets, not facts discharged
by the tilting-module construction alone. Construct a symmetric tensor
equivalence from the negligible quotient of `Rep_k(ℤ/p)` to the
tilting-module model of `Ver_p` in QuantumGroupsAtRootsOfUnity §9.2
([O] §4.3.2, using §4.3.1 and Theorem 1.5, for p>2).
For p=2, construct the comparison directly with `Ver_2=Vec`.
For odd `p`, construct `Ver_p⁺` as
the full tensor subcategory with simple labels `L_1,L_3,…,L_(p−2)`, prove
the symmetric tensor decomposition `Ver_p≃Ver_p⁺⊠Supervec`, and prove
that every symmetric tensor autoequivalence of `Ver_p` is monoidally
isomorphic to the identity, while the identity of `Ver_p⁺` has no
nontrivial tensor automorphisms ([EO] §4.3 after Corollary 4.9, citing [O]).
The autoequivalence statement concerns isomorphism classes of functors; it
does not eliminate coherence data for actions. [O] §3.1 and Definition 3.1 give the cyclic-group model; Proposition
3.3(iii) gives the decomposition for p>3, and p=3 is the direct Supervec case.
The two autoequivalence/identity-automorphism assertions are targets
of this unit, asserted without proof in [EO] §4.3, p.18. Equality
of fusion rings alone does not identify the symmetric tilting model.

This unit constructs `Supervec` over the standing field of odd
characteristic: objects are finite-dimensional ℤ/2-graded vector spaces,
morphisms preserve degree, tensor degree is addition modulo two,
and the symmetry on homogeneous vectors of degrees i,j is the flip
multiplied by (−1)^(ij). Prove the symmetry, rigidity and split-simple
properties, with the even and odd lines as simples. The symmetry used
here is the Supervec factor of [O] Proposition 3.3(iii) and [EO] §4.3;
[O] §1.1 introduces Supervec and the parity-representation category in
Examples 1.1(i),(iii).

For two symmetric finite split semisimple `k`-linear factors over the
standing field, equip the monoidal product of PivotalSpherical §6.4 with
componentwise symmetry: on pairs it is the tensor product of the two
factor symmetries, extended to finite direct sums. Prove naturality, both
hexagon identities, the unit compatibility and that the symmetry composed
with its reverse is the identity. Prove independence of the chosen split
presentation. This construction supplies the symmetric product used in
§§2.1, 2.3 and 3.1 in characteristic `p`; it does not invoke a
characteristic-zero braided-product theorem.
The symmetry axioms are [EGNO] Definitions 8.1.1 and 8.1.12
(pp.195,197); Example 8.2.2 gives the odd-characteristic Supervec symmetry.

Identify `Rep̄_k(P)` with `Ver_p` and deduce
`Rep̄_k(G)≃Ver_p^L`. For `p=2`, specialize `Ver_2=Vec` and recover
`Rep̄_k(G)≃Rep_k(L)`. For odd `p`, use
`Ver_p=Ver_p⁺⊠Supervec` and the absence of nontrivial symmetric tensor
autoequivalences of `Ver_p`, together with the absence of nontrivial tensor
automorphisms of the identity functor of `Ver_p⁺`, to isolate the action on
`Supervec`.

*Needs:* §1.3; QuantumGroupsAtRootsOfUnity §§9.1–9.2;
PivotalSpherical §6.4 for the finite split semisimple product;
the odd-characteristic Supervec and componentwise product-symmetry
constructions of this unit.

Source: [EO]
Example 2.7(2), §4.3 and Corollary 4.9; [O].

### 2.2 The canonical super cocycle

Assume `p` is odd and `|L|` is prime to `p`. This unit also owns the
action-classification input: prove that symmetric tensor autoequivalences
of `Supervec` have one isomorphism class and that tensor automorphisms of
its identity are `ℤ/2` (parity). Classify coherent `k`-linear symmetric
tensor `L`-actions, up to equivalence of actions, by
`H²(L,ℤ/2)`. Show that the
class is pulled back through `L→Aut(ℤ/p)=ℤ/(p−1)` from a canonical class
`c̄∈H²(ℤ/(p−1),ℤ/2)`. Prove that `c̄` is nontrivial by restricting to the
order-two subgroup and analyzing the semisimplification of the dihedral group
`D_p=ℤ/2⋉ℤ/p` and its invertible object of dimension `p−1`.

Use the pinned `TauCeti.FactorSet` and `TauCeti.FactorSet.Extension` with
`M=Multiplicative (ZMod 2)` and trivial coefficient action. Their additive
notation gives the central-extension law `(a,l)(b,m)=(a+b+c(l,m),lm)`.
`TauCeti.FactorSet.cohomologyClass`, `TauCeti.FactorSet.cohomologyClass_eq_iff` and
`TauCeti.FactorSet.cohomologyClassEquiv` provide the comparison with `groupCohomology.H2`
and factor sets modulo coboundaries. Use `TauCeti.FactorSet.comap`,
`TauCeti.FactorSet.comapExtension` and `TauCeti.FactorSet.cohomologyClass_comap` for pullback along
`L→ℤ/(p−1)`, with the compatibility of the two trivial actions explicit;
`TauCeti.GroupExtension.pullback` provides the extension pullback.
For normalized sections inducing that action, consume
`TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`
for equivalence of extensions. These APIs supply the factor-set,
central-extension and cohomological pullback constructions; the new targets
here are their comparison with coherent symmetric tensor actions, the
canonical class and its nontriviality.

The coherence class cannot be discarded merely because `Ver_p` has no
nontrivial symmetric tensor autoequivalences.

*Needs:* §2.1; Mathlib `groupCohomology.H2`;
Tau Ceti `TauCeti.FactorSet`, `TauCeti.FactorSet.Extension`,
`TauCeti.FactorSet.cohomologyClass`, `TauCeti.FactorSet.cohomologyClass_eq_iff`,
`TauCeti.FactorSet.cohomologyClassEquiv`, `TauCeti.FactorSet.comap`,
`TauCeti.FactorSet.comapExtension`, `TauCeti.FactorSet.cohomologyClass_comap`,
`TauCeti.GroupExtension.pullback`,
`TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`;
the action-classification and canonical-class targets of this unit.

Source: [EO]
§4.3, paragraph preceding Proposition 4.10 and Proposition 4.10.

**Check.** For `G=S₃`, `p=3`, the four surviving indecomposables have
dimensions `1,1,2,2`. Prove that the invertible objects form `ℤ/4`,
generated by the image of `V_2`; a trivial coherence class would instead
give `ℤ/2×ℤ/2`. 

### 2.3 Central extension and supergroup representations

Continue to assume `p` is odd. Let `L̃` be the central extension of `L` by
`ℤ/2` defined by the cocycle of §2.2, with central generator `z`. Identify
`Supervec^L` with the category
`Rep_k(L̃,z)` in which `z` acts by parity. Deduce

`Rep̄_k(G) ≃ Ver_p⁺ ⊠ Rep_k(L̃,z)`.

This unit constructs `Rep_k(L̃,z)` over the standing field of odd
characteristic as finite-dimensional super representations with
degree-preserving action, where the central involution z acts as
+1 on the even part and −1 on the odd part. Give it tensor products,
duals and the Koszul symmetry from §2.1, and prove finite split
semisimplicity using that |L̃| is invertible in k. The equality with
the equivariantization is a theorem with the specified coherent action,
as in [EO] Corollary 4.11.

Track the chosen cocycle only up to cohomology and prove independence of the
extension presentation.

*Needs:* §§2.1--2.2, including the componentwise product symmetry of §2.1;
PivotalSpherical §6.4 for finite split semisimple products;
the odd-characteristic parity-representation construction of this unit.

Source: [EO] Corollary 4.11.

## Layer 3: symmetric groups

### 3.1 Restriction from `S_(p+n)`

For `0≤n<p`, compute the normalizer of a Sylow `p`-subgroup of `S_(p+n)` as
`S_n×(ℤ/(p−1)⋉ℤ/p)`. Deduce the product description

`Rep̄_k(S_(p+n)) ≃ Rep_k(S_n) ⊠ Ver_p⁺ ⊠ Rep_k(ℤ/2(p−1),z)`

for odd `p`, with the stated `p=2` exceptions. Prove that
`S_n×S_p↪S_(p+n)` induces an isomorphism of Sylow normalizers and hence that
restriction induces an equivalence on semisimplifications. For p=2 or p=3, this subgroup is the Sylow normalizer, so §1.1
applies directly. For p≥5 it is strictly larger than the Sylow normalizer:
construct descent using
`[S_(p+n):S_n×S_p]=C(p+n,n)≡1 (mod p)` for `n<p` and the index
criterion of TensorCategorySemisimplificationFunctoriality §4.3
([EO] Corollary 3.23). Then use the coincident Sylow normalizers to prove
the descended restriction is an equivalence.

State the endpoints rather than hiding them: for `p=2` and `n=0,1`, prove
`Rep̄_k(S_(n+2))≃Rep_k(S_n)`. For odd `p` and `n≥2`, also identify the group
of invertible objects as `ℤ/2×ℤ/2(p−1)`.

*Needs:* §§1.2 and 2.3; TensorCategorySemisimplificationFunctoriality §4.3;
PivotalSpherical §6.4 for finite split semisimple products;
§2.1 for componentwise product symmetry;
§2.3 for odd-characteristic parity representations;
finite symmetric-group Sylow theory.

Source: [EO]
Proposition 4.12.

### 3.2 Explicit generators for `Rep̄_k(S_p)`

For odd `p`, use the block partition, principal block and defect of
RepresentationTheory/ModularCharactersAndBlocks §§4.2, 4.3 and 6.2.
This unit owns the specific `S_p` block inputs: prove that the principal block is the unique
nonsemisimple block, has defect one and has simple modules
`Λ^i V_(p−2)` for `0≤i≤p−2`, where `V_(p−2)` is the middle
composition factor of the permutation module. Prove that all other blocks
have defect zero, all their indecomposable modules have dimension zero in
`k`, and therefore become negligible under the standing split-field
hypothesis. These are targets from [EO] §4.4 before Proposition 4.13; the
cited modular-block sections provide the notions and the split-field
defect-zero matrix-algebra criterion, while the `S_p`-specific assertions
remain targets here. Also
prove that `Λ^i V_(p−1)` is indecomposable for `0≤i≤p−1`, and
for `0<i<p−1` its vector-space dimension is greater than one,
so it is isomorphic neither to the trivial nor to the sign representation.
Its semisimplified image is nevertheless invertible: its dimension is
`C(p−1,i)≡(−1)^i` in k. Use the distinct indecomposable representatives
to deduce that this image is neither `𝟙` nor `χ^(p−1)` and determine
the character generator as in [EO] §4.4, p.19.
Compute the images of the
`(p−2)`-dimensional irreducible `V_(p−2)`, its exterior powers, and the
permutation quotient `V_(p−1)`. Choose the generator `χ` of
`Rep_k(ℤ/2(p−1),z)` so that

`S̄(V_(p−2))=L_(p−2)⊗χ^(p−1)` and `S̄(V_(p−1))=χ`.

Compute every exterior power explicitly:
`S̄(Λ^iV_(p−2))=L_(p−1−i)⊗χ^(p−1)` for odd `i`, and
`S̄(Λ^iV_(p−2))=L_(i+1)` for even `i`. Record that the suitable generator is
determined only up to `χ↦χ^p`, while the well-defined character `χ²` is the
natural inclusion `𝔽_pˣ↪kˣ`.

Prove that these two objects generate and that the simple objects are
`V̄_(p−1)^⊗m⊗Λ^i V̄_(p−2)` for `0≤m,i≤p−2`, giving exactly `(p−1)²` simples.
*Needs:* §3.1; RepresentationTheory/ModularCharactersAndBlocks §§4.2, 4.3 and 6.2;
the specific block and exterior-power targets of this unit.
Source: [EO] Proposition 4.13.

## Layer 4: Deligne categories

### 4.1 The abelian envelope

Consume, rather than reprove, the Karoubian quotient
`overline(Rep̲(S_n))≃Rep_k(S_n)` from
`DeligneInterpolationCategories` §4.1. Consume the surviving-label
comparison and abelian-envelope recognition from
`DeligneAbelianEnvelopesAndTensorIdeals` §§0.3 and 4.4. First take `k=ℂ`, as in the cited ultraproduct proof.
For every integer `n≥0`, this unit owns the realization and restriction
inputs in [Ha] Theorem 1.1(b), as used in [EO] §4.5, Theorem 4.14:
choose a nonprincipal ultrafilter on sequences t_i=p_i+n and primes p_i
tending to infinity, with t_i tending to infinity, and a field
isomorphism from the ultraproduct of `F̄_p` to `ℂ`, and identify the
abelian tensor subcategory generated by the ultraproduct permutation
object in `Rep_(F̄_p)(S_(p+n))` with `Rep̲^ab_ℂ(S_n)`. Construct
the restriction functor to `Rep_ℂ(S_n)⊠Rep̲^ab_ℂ(S_0)` from the
finite-level restrictions to `S_n×S_p`; prove it preserves the generated
subcategories, is symmetric tensor, and takes the permutation generator
to the direct sum of the `S_n` permutation representation and the
permutation generator at parameter zero. Prove that this specific generated
ultraproduct realization commutes with the negligible quotient by identifying
the trace-zero ideal on its finite-dimensional Hom spaces, including the
required uniform bounds and compatibility of quotient Hom spaces. Harman Theorem 1.1(b) gives the
subcategory closed under duals, tensors, sums and subquotients; part (a)
uses retracts and gives the Karoubian category. Neither statement proves
negligible-quotient compatibility, which remains a separate target. From
§3.1, prove that the constructed restriction descends and is an equivalence
on semisimplifications. These are local targets; neither a general
ultraproduct compatibility theorem nor the one-step interpolation
restriction is assumed to supply them.

Define the limiting objects by the nonsplit exact sequences
`0→𝟙→P→V_(−1)→0` and `0→V_(−2)→V_(−1)→𝟙→0`, and prove that the sequences
`V_(p−1)` and `V_(p−2)` converge to them. Use §3.2 to show that `V̄_(−1)`
generates `Rep_ℂ(GL(1),−1)` and `V̄_(−2)` generates
`Rep_ℂ(SL(2),−1)`. Deduce the symmetric tensor equivalence

`overline(Rep̲^ab(S_n)) ≃ Rep_ℂ(S_n) ⊠ Rep_ℂ(GL(1)×SL(2),(−1,−1))`,

where `(−1,−1)` acts as parity. A version over a general characteristic-zero
field requires a separate scalar-extension and descent theorem with explicit
hypotheses; it is not inferred from the complex ultraproduct argument.

This unit also constructs the product carriers needed here beyond
finite tensor categories. For the semisimple split factors in the final
equivalence, form the additive completion of the category of pairs
with tensor-product Hom spaces and finite direct sums of pairs of
simples. Allow infinitely many simple classes while every object is a
finite sum, and prove the bilinear universal property, componentwise
tensor product, rigidity and symmetry. For the intermediate product
`Rep_ℂ(S_n)⊠Rep̲^ab_ℂ(S_0)`, use the finite split semisimple first
factor to construct finite families indexed by its simple classes in
the second factor, prove the right-exact bilinear universal property,
and supply the tensor structure. PivotalSpherical §6.4 and
FiniteTensorAndExactModuleCategories §0.4 supply the finite cases;
the stated extensions are local targets of this unit, with the locally
finite universal property of [EGNO] Definition 1.11.1 and Proposition 1.11.2
(pp.15–16). Define
`Rep_ℂ(G,ε)` using the central involution acting by parity and the
Koszul symmetry, and identify the finite-dimensional algebraic
representation category for `G=GL(1)×SL(2)`. The characteristic-zero
parity framework is TannakianCategories §4.4; no finite-category
product theorem is applied to its infinitely many simple classes.

The ultraproduct compatibility is a proof obligation; it must not be assumed
for arbitrary filtered products of tensor categories.

*Needs:* §§3.1--3.2;
DeligneInterpolationCategories §4.1;
DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4; the realization,
restriction, product and quotient-compatibility targets of this unit;
TannakianCategories §4.4 for characteristic-zero parity representations.

Source: [EO]
Theorem 4.14; [Ha] Theorem 1.1(b).

## Scope and ownership

The critical paths are `0.1→0.2→0.3→0.4`,
`{0.4,1.1}→1.2→1.3→2.1→2.2→2.3`, and
`{1.2,2.3}→3.1→3.2→4.1`. Completion requires the Sylow-vertex Green
correspondence, the actual descended normalizer equivalence, the cyclic-Sylow
coherence class and the abelian Deligne-envelope comparison. Integer dimension
checks or a bijection of candidate simples alone do not prove a tensor
equivalence. The supplier chain runs through DeligneInterpolationCategories
§4.1 and DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4, with
TensorCategorySemisimplificationFunctoriality §§3.2–3.3 and 4.3 as
additional dependencies. Every locally owned supplier target in §§2.1,
2.2, 3.2 and 4.1 must also be discharged; the local constructions and their stated compatibility theorems are part of completion.
The factor-set, central-extension and cohomological pullback APIs are
consumed from Tau Ceti. Section 2.2 owns their comparison with coherent
actions, the canonical class and nontriviality; §2.1 owns the
positive-characteristic componentwise product symmetry.

## Suggested theorem targets

`vertex_conjugacy` states §0.2; `sylow_vertex` states the nonzero-dimension
conclusion of §0.3. `green_existence_unique`, `green_injective` and
`green_surjective` state the decomposition and the isomorphism-class
bijection of §0.4. `IsNegligible` and `res_negligible` state §1.1.  `GreenDecomposition` spells out the actual restriction isomorphism
and exclusion of vertex-P indecomposable retracts of the remainder.
The later categorical statements use the quotient, action, parity and product
carriers specified in the corresponding units.


## Exact supplier contracts

### From QuantumGroupsAtRootsOfUnity

Sections 9.1–9.2 provide the general negligible ideal, semisimplification and
tilting-model Verlinde category. This roadmap owns its cyclic-representation
comparison and the special modular-representation applications.

### From TensorCategorySemisimplificationFunctoriality

Sections 3.2–3.3 provide equivariantization compatibility; §4.3 provides
nonzero-index restriction descent. They do not construct the special
Sylow-normalizer equivalence or the generated ultraproduct comparison here.

### From the finite-product and parity roadmaps

PivotalSpherical §6.4 provides finite split semisimple products;
FiniteTensorAndExactModuleCategories §0.4 provides finite abelian products.
TannakianCategories §4.4 provides the characteristic-zero parity framework.
PivotalSpherical supplies the monoidal product, while §2.1 here constructs
its componentwise symmetry over the standing characteristic-p field.
The odd-characteristic constructions and products allowing infinitely many
simple classes belong to §§2.1–2.3 and 4.1 of this roadmap.

### From Tau Ceti

`TauCeti/GroupTheory/GroupExtension/Of/FactorSet.lean` supplies
`TauCeti.FactorSet`, its `TauCeti.FactorSet.Extension`,
`TauCeti.FactorSet.comap` and `TauCeti.FactorSet.comapExtension`.
`TauCeti/GroupTheory/GroupExtension/Cohomology.lean` supplies
`TauCeti.FactorSet.cohomologyClass`, `TauCeti.FactorSet.cohomologyClass_eq_iff`,
`TauCeti.FactorSet.cohomologyClassEquiv` and
`TauCeti.GroupExtension.nonempty_equiv_iff_cohomologyClass_factorSet_eq`.
`TauCeti/GroupTheory/GroupExtension/Cohomology/Comap.lean` supplies
`TauCeti.FactorSet.cohomologyClass_comap`;
`TauCeti/GroupTheory/GroupExtension/Pullback.lean` supplies
`TauCeti.GroupExtension.pullback`. Section 2.2 uses these with
`Multiplicative (ZMod 2)`, trivial action, normalized sections and explicit
action compatibility. They do not classify coherent tensor actions.

### From RepresentationTheory/ModularCharactersAndBlocks

Sections 4.2, 4.3 and 6.2 supply the block partition, principal block,
defect groups and defect, including the split-field defect-zero
matrix-algebra criterion. Section 3.2 here owns the specific symmetric-group
block facts and the exterior-power comparison.

### From the Deligne roadmaps

DeligneInterpolationCategories §4.1 provides the negligible ideal and
Karoubian quotient equivalence with ordinary symmetric-group representations;
DeligneAbelianEnvelopesAndTensorIdeals §§0.3 and 4.4 provide the
surviving-label comparison and abelian-envelope recognition. The specific generated ultraproduct,
two-factor restriction and quotient compatibility belong to §4.1 here.

## References

- **[EO]** P. Etingof and V. Ostrik, *On Semisimplification of Tensor
  Categories*, arXiv:1801.04409v4, §3.3, Corollaries 3.22–3.23;
  §4, Proposition 4.1 through Theorem 4.14.
- **[EGNO]** Pavel Etingof, Shlomo Gelaki, Dmitri Nikshych and Victor Ostrik,
  *Tensor Categories*, Mathematical Surveys and Monographs 205,
  American Mathematical Society, 2015;
  [author’s final version](https://math.mit.edu/~etingof/egnobookfinal.pdf),
  §1.11, Definition 1.11.1 and Proposition 1.11.2, pp.15–16;
  Definitions 8.1.1 and 8.1.12 and Example 8.2.2, pp.195,197.
- **[A]** J. L. Alperin, *Local Representation Theory*, Cambridge Studies in
  Advanced Mathematics 11, Chapter III.
- **[G]** J. A. Green, *On the indecomposable representations of a finite
  group*, Math. Z. 70 (1959), Theorem 9.
- **[Ha]** N. Harman, *Deligne categories as limits in rank and
  characteristic*, arXiv:1601.03426, Theorem 1.1(b).
- **[O]** V. Ostrik, *On symmetric fusion categories in positive
  characteristic*, arXiv:1503.01492; the autoequivalence input cited in
  [EO] §4.3.

