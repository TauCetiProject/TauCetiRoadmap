# Roadmap: Green correspondence and semisimplification of modular group representations

**Summary.** Let `k` have characteristic `p>0`, let `G` be finite, let `P`
be a Sylow `p`-subgroup and let `N=N_G(P)`. Etingof--Ostrik prove that
restriction from `G` to `N` induces a tensor equivalence between the
semisimplifications of their representation categories. Their proof isolates
exactly the indecomposable modules of nonzero dimension by relative
projectivity, vertices and Green correspondence. This roadmap develops that
modular-representation layer, proves the normalizer equivalence, and then
computes its cyclic-Sylow, symmetric-group and Deligne-category consequences.

The construction of semisimplification is not repeated:
`QuantumGroupsAtRootsOfUnity` §9.1 owns negligible morphisms and the general
semisimplicity theorem. `TensorCategorySemisimplificationFunctoriality` owns
the general descent criterion. Existing induction/restriction, Mackey,
Sylow, equivariantization, modular-block, Verlinde, supergroup and Deligne
category roadmaps remain suppliers. This roadmap owns relative projectivity,
module vertices and Green correspondence in the generality needed here; it
does not rebuild Brauer correspondence or the cyclic-defect/Brauer-tree
specialization.

**Authorship and sources.** Jin-Cheng Guu (`jcguu95@gmail.com`) selected the
scope from Etingof--Ostrik following the standard EGNO interfaces. The
roadmap was developed from the sources below, aided by Muse Spark and Codex.

## Conventions and ownership boundary

- All representations are finite-dimensional. `Rep̄_k(G)` denotes the
  quotient by negligible morphisms, not the semisimplification of the group
  algebra as an ordinary algebra.
- Relative `H`-projectivity means being a direct summand of `Ind_H^G(V)` for
  some `H`-module `V`. A vertex is inclusion-minimal among such subgroups and
  is defined only up to conjugacy after the conjugacy theorem is proved.
- `N_G(P)` is the subgroup normalizer and `L=N_G(P)/P`. Since `P` is Sylow,
  `[G:N_G(P)]` and `|L|` are nonzero in `k`.
- Statements about simple objects of a semisimplification use the
  nonzero-dimensional indecomposable representatives supplied by the general
  semisimplification theorem.
- `Ver_p` is the Verlinde category obtained by semisimplifying `Rep_k(ℤ/p)`.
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
not the definition. Source: [EO] Definition 4.4.

*Needs:* RepresentationTheory/InductionRestriction §0.1; native split
monomorphisms and retracts.

### 0.2 Vertices

For an indecomposable `G`-module, prove existence of a subgroup minimal for
relative projectivity, that all minimal choices are conjugate, and that they
are `p`-groups. Define a vertex as such a minimal subgroup and prove transport
under module isomorphism and group conjugation.

Do not identify a module vertex with the defect group of its block. Existing
block roadmaps deliberately construct defect groups through Brauer maps and
relative traces without owning module vertices. *Needs:* §0.1. Source: [EO]
Proposition 4.5 and Definition 4.6; [A] Chapter III, §9.

### 0.3 Mackey decomposition and Green indecomposability

State the Mackey decomposition of
`Res_P^G Ind_H^G(V)` over `P\\G/H`. Prove Green's indecomposability theorem in
the needed form: induction from a subnormal subgroup of a finite `p`-group
sends an indecomposable module to an indecomposable module. Deduce that every
direct summand contributed by a proper intersection `P∩sHs⁻¹` has dimension
divisible by `[P:P∩sHs⁻¹]`, hence zero in `k`.

Use this to prove that an indecomposable module whose dimension is nonzero in
`k` has Sylow `p`-subgroup vertex. The converse is not asserted: a module with
Sylow vertex can still have zero dimension. *Needs:* §§0.1--0.2;
RepresentationTheory/InductionRestriction §3.1. Source: [EO] Proposition 4.7;
[G] Theorem 9.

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
specialized roadmap. *Needs:* §§0.1--0.3. Source: [EO] Theorem 4.8; [A]
Chapter III.

## Layer 1: the Sylow-normalizer equivalence

### 1.1 Restriction preserves negligible morphisms

Let `F:Rep_k(G)⥤Rep_k(N)` be restriction. Since `[G:N]` is nonzero in `k`,
apply the dimension-scaling restriction criterion to prove that every
negligible `G`-morphism remains negligible after restriction. Construct the
descended tensor functor `F̄:Rep̄_k(G)⥤Rep̄_k(N)` and its commuting square
with the two quotient functors.

Restriction does not preserve negligibility for an arbitrary subgroup whose
index vanishes in `k`; the Sylow-normalizer index is an essential hypothesis.
*Needs:* QuantumGroupsAtRootsOfUnity §9.1. Source: [EO] Proposition 4.1 and
Corollary 3.23. The exact descent supplier is
`TensorCategorySemisimplificationFunctoriality`, section 4.3, in live PR
#7028, which must land before this dependency is discharged.

### 1.2 Equivalence on semisimplifications

Use §§0.3--0.4 to prove that `F̄` sends every simple object represented by a
nonzero-dimensional indecomposable `X` to the simple represented by its Green
correspondent `X°`; all other summands of `Res_N^G(X)` are negligible. Deduce
injectivity on simple isomorphism classes.

For surjectivity, show that an indecomposable `N`-module representing a simple
object is a direct summand of `Res_N^G Ind_N^G(Y)`. Conclude that `F̄` is a
tensor equivalence. Make full faithfulness a theorem, not an inference from a
bare bijection on objects without semisimplicity. *Needs:* §§0.4 and 1.1.
Source: [EO] Theorem 4.2.

### 1.3 Equivariantization by the Sylow quotient

Prove that `P` is normal in `N` and that `L=N/P` has order nonzero in `k`.
Identify `Rep_k(N)` with the `L`-equivariantization of `Rep_k(P)` for the
extension `1→P→N→L→1`. Combine §1.2 with semisimplification commuting with
finite-group equivariantization to obtain

`Rep̄_k(G) ≃ Rep̄_k(P)^L`.

Do not replace the extension action by a semidirect-product action unless the
extension splits. *Needs:* §1.2;
TensorGroupActionsAndEquivariantization §1.1b. Source: [EO] Corollary 4.3.
The exact semisimplification supplier is
`TensorCategorySemisimplificationFunctoriality`, sections 3.2–3.3, in live PR
#7028.

## Layer 2: cyclic Sylow subgroups

### 2.1 The Verlinde description

Assume `P≅ℤ/p`. Identify `Rep̄_k(P)` with `Ver_p` and deduce
`Rep̄_k(G)≃Ver_p^L`. For `p=2`, specialize `Ver_2=Vec` and recover
`Rep̄_k(G)≃Rep_k(L)`. For odd `p`, use
`Ver_p=Ver_p⁺⊠Supervec` and the absence of nontrivial symmetric tensor
autoequivalences of `Ver_p`, together with the absence of nontrivial tensor
automorphisms of the identity functor of `Ver_p⁺`, to isolate the action on
`Supervec`.

*Needs:* §1.3 and the Verlinde-category supplier. Source: [EO] Corollary 4.9.

### 2.2 The canonical super cocycle

Assume `p` is odd. Classify coherent `L`-actions on `Supervec` by
`H²(L,ℤ/2)`. Show that the
class is pulled back through `L→Aut(ℤ/p)=ℤ/(p−1)` from a canonical class
`c̄∈H²(ℤ/(p−1),ℤ/2)`. Prove that `c̄` is nontrivial by restricting to the
order-two subgroup and analyzing the semisimplification of the dihedral group
`D_p=ℤ/2⋉ℤ/p` and its invertible object of dimension `p−1`.

The coherence class cannot be discarded merely because `Ver_p` has no
nontrivial symmetric tensor autoequivalences. *Needs:* §2.1; finite group
cohomology and supervector spaces. Source: [EO] Proposition 4.10.

### 2.3 Central extension and supergroup representations

Continue to assume `p` is odd. Let `L̃` be the central extension of `L` by
`ℤ/2` defined by the cocycle of §2.2, with central generator `z`. Identify
`Supervec^L` with the category
`Rep_k(L̃,z)` in which `z` acts by parity. Deduce

`Rep̄_k(G) ≃ Ver_p⁺ ⊠ Rep_k(L̃,z)`.

Track the chosen cocycle only up to cohomology and prove independence of the
extension presentation. *Needs:* §§2.1--2.2. Source: [EO] Corollary 4.11.

## Layer 3: symmetric groups

### 3.1 Restriction from `S_(p+n)`

For `0≤n<p`, compute the normalizer of a Sylow `p`-subgroup of `S_(p+n)` as
`S_n×(ℤ/(p−1)⋉ℤ/p)`. Deduce the product description

`Rep̄_k(S_(p+n)) ≃ Rep_k(S_n) ⊠ Ver_p⁺ ⊠ Rep_k(ℤ/2(p−1),z)`

for odd `p`, with the stated `p=2` exceptions. Prove that
`S_n×S_p↪S_(p+n)` induces an isomorphism of Sylow normalizers and hence that
restriction induces an equivalence on semisimplifications.

State the endpoints rather than hiding them: for `p=2` and `n=0,1`, prove
`Rep̄_k(S_(n+2))≃Rep_k(S_n)`. For odd `p` and `n≥2`, also identify the group
of invertible objects as `ℤ/2×ℤ/2(p−1)`.

*Needs:* §§1.2 and 2.3; finite symmetric-group Sylow theory. Source: [EO]
Proposition 4.12.

### 3.2 Explicit generators for `Rep̄_k(S_p)`

For odd `p`, isolate the unique nonsemisimple defect-one block and prove that
defect-zero blocks become negligible. Compute the images of the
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
*Needs:* §3.1 and the modular-block supplier. Source: [EO] Proposition 4.13.

## Layer 4: Deligne categories

### 4.1 The abelian envelope

Consume, rather than reprove, the Karoubian quotient
`overline(Rep̲(S_n))≃Rep_k(S_n)` from
`DeligneAbelianEnvelopesAndTensorIdeals` §0.3 and its abelian-envelope
recognition from §4.4. First take `k=ℂ`, as in the cited ultraproduct proof.
Use Harman's realization of `Rep̲^ab(S_n)` by the modular categories
`Rep_(F̄_p)(S_(p+n))`, and prove that this particular ultraproduct construction
commutes with semisimplification. From §3.1, show that restriction to
`Rep_ℂ(S_n)⊠Rep̲^ab(S_0)` induces an equivalence on semisimplifications.

Define the limiting objects by the nonsplit exact sequences
`0→𝟙→P→V_(−1)→0` and `0→V_(−2)→V_(−1)→𝟙→0`, and prove that the sequences
`V_(p−1)` and `V_(p−2)` converge to them. Use §3.2 to show that `V̄_(−1)`
generates `Rep_ℂ(GL(1),−1)` and `V̄_(−2)` generates
`Rep_ℂ(SL(2),−1)`. Deduce the symmetric tensor equivalence

`overline(Rep̲^ab(S_n)) ≃ Rep_ℂ(S_n) ⊠ Rep_ℂ(GL(1)×SL(2),(−1,−1))`,

where `(−1,−1)` acts as parity. A version over a general characteristic-zero
field requires a separate scalar-extension and descent theorem with explicit
hypotheses; it is not inferred from the complex ultraproduct argument.

The ultraproduct compatibility is a proof obligation; it must not be assumed
for arbitrary filtered products of tensor categories. *Needs:* §§3.1--3.2.
Source: [EO] Theorem 4.14; [Ha] Theorem 1.1(b). The exact suppliers are
`DeligneInterpolationCategories`, section 4.1, in live PR #6419 and
`DeligneAbelianEnvelopesAndTensorIdeals`, sections 0.3 and 4.4, in live PR
#6828.

## Dependency order and completion criterion

The critical paths are `0.1→0.2→0.3→0.4`,
`{0.4,1.1}→1.2→1.3→2.1→2.2→2.3`, and
`{1.2,2.3}→3.1→3.2→4.1`. Completion requires the Sylow-vertex Green
correspondence, the actual descended normalizer equivalence, the cyclic-Sylow
coherence class and the abelian Deligne-envelope comparison. Integer dimension
checks or a bijection of candidate simples alone do not prove a tensor
equivalence. The live supplier chain is `#6419→#6828→this roadmap`, with the
additional semisimplification dependency #7028.

## Sources

- **[EO]** P. Etingof and V. Ostrik, *On Semisimplification of Tensor
  Categories*, arXiv:1801.04409v4, §4, Proposition 4.1 through Theorem 4.14.
- **[A]** J. L. Alperin, *Local Representation Theory*, Cambridge Studies in
  Advanced Mathematics 11, Chapter III.
- **[G]** J. A. Green, *On the indecomposable representations of a finite
  group*, Math. Z. 70 (1959), Theorem 9.
- **[Ha]** N. Harman, *Deligne categories as limits in rank and
  characteristic*, arXiv:1601.03426, Theorem 1.1(b).
