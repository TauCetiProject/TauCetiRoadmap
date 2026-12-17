# Exact sequences of tensor categories

> **Source verification.** The definitions and theorem locators below were
> checked against line-addressed text extractions of the three primary PDFs.
> The MASE receipts are
> `8734119700985759888` for arXiv:1006.0569 (5,280 lines),
> `5665344374435670643` for DOI `10.2969/jmsj/06610257` (2,944 lines), and
> `6356198604395452855` for arXiv:1504.01300 (2,207 lines). These are
> primary-PDF text witnesses, not hashes of the PDF bytes.

**Summary.** This roadmap will develop exact sequences of finite tensor
categories from normal tensor functors and their tensor kernels. It will then
connect finite-kernel sequences to Hopf monads and commutative central
algebras, isolate the Hopf-algebra examples and central exact-sequence
interpretation of modularization, and treat exactness relative to a module
category. Existing roadmaps already own dominance, equivariantization,
de-equivariantization and general tensor Morita reconstruction; they are
consumed here rather than rebuilt.

**Authorship and sources.** Jin-Cheng Guu <jcguu95@gmail.com> selected the
scope. This roadmap is aided by Muse Spark and Codex. Mathematical sources are
Bruguières–Natale and Etingof–Gelaki as listed below; no independent expert
review is claimed.

## Verified native and supplier boundary

- `TauCeti.IsSumOfUnits X` means that `X` is isomorphic to a finite biproduct
  of tensor units. `Suggested.lean` uses it for `tensorKernelObjects`, then
  forms the honest full subcategory `TensorKernel F` and its fully faithful
  inclusion. No monoidal structure on this full subcategory is asserted before
  source-verified closure hypotheses are supplied.
- `TauCeti.SubquotientPresentation A X` is the native carrier exhibiting `X`
  as a subquotient of `A`.
- The live #6631 revision of `TensorMoritaAndCentres` adds §§2.3–2.4 for the
  subquotient notion of dominance and its exchange with full faithfulness
  under tensor-functor duality. Its already-landed §3.1 separately supplies
  the dominant centre-forgetful example and canonical central-algebra
  reconstruction. Rebase on #6631 before publishing this roadmap.
- `FiniteTensorAndExactModuleCategories` §0.3 supplies adjoints for exact
  linear functors between finite categories, and §0.5 supplies general
  Frobenius–Perron dimension.
- `TensorGroupActionsAndEquivariantization` §1.1 supplies `C^G`, its exact
  faithful strong-monoidal forgetful functor, induction and the central
  embedding `Rep_k(G) → C^G`. Its §§2.1–2.2 supply the regular central algebra,
  free-module de-equivariantization and the inverse equivalences.
- `NonsymmetricTannakaReconstruction` owns fibre-functor reconstruction and
  explicitly leaves exact sequences of tensor categories out of scope.

## Layer 0: normality, kernels and exact sequences

### 0.1 Normal tensor functors and the tensor kernel

For a tensor functor `F : C → D`, define a trivial object of `D` to be a finite
sum of copies of its tensor unit. Following Bruguières–Natale Definition 2.4,
say that `F` is normal when, for every `X : C`, there is a subobject `X₀ ⊂ X`
such that `F(X₀)` is the largest trivial subobject of `F(X)`. Define the tensor
kernel as the full subcategory on the objects `X` for which `F(X)` is trivial,
then prove the closure properties making it a tensor subcategory. Compare its
object carrier with `tensorKernelObjects` from `Suggested.lean`.

The proposed native interface now expresses this without a placeholder:
`tensorImageSubobject` maps the witnessed subobject using
`F.PreservesMonomorphisms`; `IsLargestTrivialSubobject` uses the actual order
on `Subobject (F.obj X)`; and `IsNormal F` asks for such a source subobject for
every `X`. The theorem
`tensorKernelObjects_comp_monoidalEquivalence_iff` additionally records that
postcomposition by a monoidal equivalence preserves and reflects the kernel
object locus. Its elaboration remains an upstream-CI obligation because the
exact Mathlib cache is unavailable on this OD.

As the first tensor-subcategory closure witness,
`tensorKernelObjects_tensorUnit` uses the native
`Functor.map_isSumOfUnits` theorem to place the source tensor unit in the
kernel whenever the strong monoidal functor preserves finite products. Tensor
closure and subquotient closure remain separate roadmap targets.

Dominance is Bruguières–Natale Definition 2.2, referring to the equivalent
conditions of their Lemma 2.1. In the fusion setting, the fixed Appendix C
witness spells this out as: every object of `D` admits a monomorphism into some
`F(X)`. Consume the roadmap's existing subquotient-dominance target and prove
the finite/fusion comparison instead of introducing a competing notion.

Do not replace normality by essential surjectivity, faithfulness or a dummy
predicate. In particular, normality carries the largest-trivial-subobject
witness above.

The exact-sequence package in §0.2 additionally consumes
`TensorMoritaAndCentres` §§2.3–2.4 once #6631 lands.

*Needs:* `FiniteTensorAndExactModuleCategories` §§0.1–0.3.

### 0.2 Exact sequences

Following Bruguières–Natale Definition 2.7, package tensor functors
`C′ → C → C″` such that the second functor is dominant and normal, the first
is a full embedding, and its essential image is the tensor kernel of the
second. Package the paper's stated equivalence relation on such sequences by a
tensor equivalence of the middle categories compatible with both functors.
The definition does not add faithfulness of the second functor. The acceptance
interface already records the supporting object-level fact
`tensorKernelObjects_naturallyIso_iff`: naturally isomorphic functors have the
same kernel object locus.

Proposition 2.8 supplies the two endpoint tests: the quotient functor is an
equivalence exactly when the kernel category is trivial, while the kernel
embedding is an equivalence exactly when the quotient category is trivial.
Treat these as the first structural consequences of the package.

*Needs:* §0.1.

## Layer 1: dimensions and elementary constructions

### 1.1 Frobenius–Perron dimensions and finite-group examples

Bruguières–Natale Definition 3.2 calls
`FPdim(C) / FPdim(D)` the Frobenius–Perron index of a dominant tensor functor
`C → D`. For fusion categories, Proposition 3.10 states that if
`i : C′ → C` is full, `F : C → C″` is dominant, and `i(C′) ⊆ Ker(F)`, then
`FPdim(C) ≥ FPdim(C′) FPdim(C″)`; equality holds exactly when the diagram is
an exact sequence. Implement the inequality and use the equality as a
dimension-based exactness criterion, without silently weakening fullness,
dominance, or the kernel-containment hypothesis. Corollary 4.16 separately
states that an extension of fusion categories over an algebraically closed
field is again fusion.

For the finite-group example, consume
`TensorGroupActionsAndEquivariantization` §1.1 and prove only the additional
exact-sequence interpretation of the supplied functors. Do not reconstruct
equivariantization in this roadmap. Bruguières–Natale Definition 4.19 supplies
the comparison predicate: a tensor functor `C → D` is an equivariantization
when `C` is tensor equivalent over `D` to `D^G` for a finite-group action.

*Needs:* §0.2; `FiniteTensorAndExactModuleCategories` §0.5;
`TensorGroupActionsAndEquivariantization` §1.1.

### 1.2 Normal subcategories and simple fusion categories

In the fusion setting, Bruguières–Natale Definition 5.16 calls a full fusion
subcategory normal when it is tensor equivalent to the kernel of some normal
dominant tensor functor. Record this induced notion after the kernel and exact
sequence interfaces; it is not an independent replacement for normality of a
functor.

Definition 5.18 calls a fusion category simple when it is not tensor equivalent
to `Vect_k` and every exact sequence with that middle category has at least one
end tensor equivalent to `Vect_k`. Introduce this predicate and its invariance
under tensor equivalence without conflating it with a simple object or asserting
any unsourced classification of simple fusion categories.

*Needs:* §0.2.

### 1.3 Hopf-algebra exact-sequence examples

Following Bruguières–Natale §2.2, define a strictly exact Hopf-algebra diagram
`K → H → H′` by: `K` is a normal Hopf subalgebra of `H`, `H` is right
faithfully flat over `K`, and `H → H′` is the categorical cokernel; equivalently,
the kernel ideal is normal, `H` is right faithfully coflat over `H′`, and
`K → H` is the categorical kernel. All Hopf algebras here have bijective
antipode. Proposition 2.9 then gives the exact comodule sequence
`comod-K → comod-H → comod-H′`; when `H` is finite-dimensional it also gives
the contravariant module sequence `H′-mod → H-mod → K-mod`. Preserve these
directions in the formal statement. Lemma 2.10 supplies the corresponding
normality and tensor-kernel calculations. Consume the finite Hopf-algebra and
module-category carriers of `HopfologicalAlgebra`; do not duplicate the
specialized Hopf bi-Galois folding sequence of #6838.

*Needs:* §0.2; `HopfologicalAlgebra` §§1.1–2.1.

## Layer 2: finite kernels, Hopf monads and central algebras

### 2.1 Finite-kernel classification

Bruguières–Natale Theorem 4.8 classifies extensions `C′ → C → C″`, assuming
`C′` is finite, by normal faithful k-linear right-exact Hopf monads `T` on
`C″`, together with a tensor equivalence `C′ ≃ comod-H` for the induced Hopf
algebra `H`. Split this equivalence into separately schedulable targets for
the induced monad, the comparison `Ker(U) ≃ comod-H`, and both reconstruction
directions. Corollary 4.14 gives the fusion specialization: over an
algebraically closed field, a faithful normal semisimple Hopf monad on a fusion
category produces an exact sequence `comod-H → C^T → C` of fusion categories.

The definition corpus fixes four safe interface locators: Definition 4.3
calls a right-exact Hopf monad normal when its value on the tensor unit is
trivial; Definition 5.2 names the commutative central algebra induced by a
tensor functor with right adjoint; Definition 5.13 supplies the unique trivial
half-braiding on a trivial object. Definition 4.20 further defines
cocommutativity of a normal right-exact Hopf monad by the compatibility square
for every `g : T(𝟙) → 𝟙` and object `X`. These definitions may be introduced
before the classification, but they do not prove it.

For the central-algebra presentation, Proposition 5.7 says that an exact
tensor functor with exact right adjoint is normal exactly when its induced
central algebra `A` is self-trivializing; then `Ker(F) = ⟨A⟩`. Corollary 5.8
identifies an exact sequence whose quotient functor has faithful right adjoint
with `⟨A⟩ → C → mod_C(A, σ)`. Consume the central-algebra carriers of
`TensorMoritaAndCentres` §3.1 rather than rebuilding them.

*Needs:* §1.1; `TensorMoritaAndCentres` §3.1.

### 2.2 Central exact sequences and modularization

For an exact sequence of finite tensor categories with induced commutative
central algebra `(A, σ)`, Bruguières–Natale Theorem 2.4 identifies centrality
with the existence of an essentially unique central lifting of the kernel
embedding `i : C′ → C` to `Z(C)` that takes `A` to `(A, σ)`. Introduce both
the forgetful-functor formulation and this equivalent canonical-lifting
interface.

Theorem 3.6 says that the sequence is central exactly when its normal Hopf
monad is cocommutative. Theorem 3.5 says that a normal dominant functor between
finite tensor categories is an equivariantization under a finite group-scheme
action exactly when its Hopf monad is exact and cocommutative; the group scheme
is the spectrum of the induced commutative Hopf algebra. Thus perfect central
exact sequences give group-scheme equivariantizations. Preserve the distinction
between a finite group scheme and a discrete finite group.

For fusion categories over an algebraically closed field of characteristic
zero, Proposition 4.2 associates to a central exact sequence a braided
modularization sequence from the centralizer of the lifted kernel inside
`Z(C)`, together with a dominant morphism of exact sequences to the original
one. Both become compatible equivariantization sequences for the same finite
group action. Formalize this domination statement rather than replacing it by
the weaker assertion that some modular quotient exists.

Consume Müger centralizers, transparent centres and nondegeneracy from
`BraidedFusionAndModularData`, and consume the regular central algebra,
de-equivariantization and braided quotient from
`TensorGroupActionsAndEquivariantization`. This section owns their
exact-sequence interpretation; it does not rebuild any of those
constructions, and it does not infer a modular quotient without the source's
field, symmetry and centrality hypotheses.

*Needs:* §0.2; `BraidedFusionAndModularData` §§0.1–0.2, 1.2;
`TensorGroupActionsAndEquivariantization` §§2.1–2.2, 3.2.

### 2.3 Small-prime Frobenius–Perron index

Bruguières–Natale Theorem 6.1 states that a dominant tensor functor between
fusion categories over a field of characteristic zero and of Frobenius–Perron
index two is an equivariantization for a `ℤ/2`-action. Theorem 6.2 states more
generally that if `FPdim(C)` is an integer and the index is the smallest prime
`p` dividing `FPdim(C)`, then the functor is an equivariantization for a
`ℤ/p`-action. Schedule both results as applications of the central-algebra and
equivariantization criteria, retaining all integrality and characteristic
hypotheses.

This section owns the exact-sequence/equivariantization consequence, while
`FusionArithmeticAndLifting` owns the underlying fusion-dimension arithmetic.

*Needs:* §§1.1, 2.2; `FusionArithmeticAndLifting` at its landed revision;
`TensorGroupActionsAndEquivariantization` §1.1.

## Layer 3: free-module reconstruction

### 3.1 Dominant functors as free-module functors

For a tensor functor `F : C → D` with faithful exact right adjoint `R`,
Bruguières–Natale Proposition 5.1 constructs the commutative central algebra
`(A, σ)` with `A = R(𝟙)` and identifies `D` monoidally with
`mod_C(A, σ)`, compatibly with `F` and the free-module functor. In the fusion
case over an algebraically closed field, Corollary 5.6 packages this as an
equivalence between dominant tensor functors and semisimple commutative
central algebras satisfying `Hom_C(𝟙, A) = k`. Construct this comparison using
the supplied free-module construction of
`TensorGroupActionsAndEquivariantization` §2.1 where applicable.

*Needs:* §2.1; `TensorMoritaAndCentres` §3.1;
`TensorGroupActionsAndEquivariantization` §2.1;
`FiniteTensorAndExactModuleCategories` §0.3.

## Layer 4: exactness relative to a module category

### 4.1 Relative exactness and Morita duality

For an indecomposable exact `A`-module category `M`, implement
Etingof–Gelaki's exactness of `A → B → C ⊠ End(M)`. Theorem 3.4 says, for a
surjective `F`, that `FPdim(B) = FPdim(A) FPdim(C)` is equivalent to
`A = Ker(F)` plus normality. Theorem 3.6 identifies this condition with the
equivalence `B ⊠_A M ≃ C ⊠ M`, and dually with the corresponding functor-
category equivalence. Corollary 3.7 recovers the Bruguières–Natale notion at
`M = Vec`. Theorem 3.8 says that if `A` and `C` are fusion, `B` is finite, and
the sequence is exact relative to an indecomposable exact `M`, then `B` is
fusion. Theorem 4.1 makes the construction self-dual with respect to an
indecomposable exact `C`-module category and identifies double dualization
with the original sequence. Consume finite exact module categories and Morita
duals from their existing suppliers.

*Needs:* §0.2; `FiniteTensorAndExactModuleCategories` §§2.1–2.2;
`TensorMoritaAndCentres` §§2.1–2.2.

## Layer 5: a source-driven braided application

### 5.1 Odd square-free braided fusion categories

Bruguières–Natale Theorem 0.1, proved through Lemmas 6.1–6.4, states that a
braided fusion category over an algebraically closed field of characteristic
zero and of odd square-free Frobenius–Perron dimension is tensor equivalent to
the representation category of a finite group. Schedule the proof by exposing
its exact-sequence spine: the transparent subcategory is Tannakian, the
modularization gives `T → C → C̃`, Proposition 3.10 controls
`FPdim(C̃)`, and Lemma 6.3 identifies the modular quotient as pointed. Keep
the final quasitriangular-Hopf-algebra input explicit rather than claiming that
the exact-sequence argument alone proves the classification.

This target owns only the exact-sequence assembly. It consumes the canonical
spherical structure, transparent centre and modularization from
`BraidedFusionAndModularData`, and it must not duplicate the broader dimension
arithmetic scheduled in `FusionArithmeticAndLifting`.

*Needs:* §1.1; `BraidedFusionAndModularData` §§0.1–0.2, 1.2;
`FusionArithmeticAndLifting` at its landed revision.

## Scope and ownership

This roadmap owns normal tensor functors, tensor kernels, exact-sequence
packages, their finite-kernel Hopf-monad/central-algebra classification, the
module-category-relative extension, and the exact-sequence assembly in §5.1.
It does not own the construction of equivariantization or
de-equivariantization, general fibre-functor reconstruction, general braided
dimension arithmetic, Picard crossed modules, or general tensor Morita theory.

## References

- Alain Bruguières and Sonia Natale, *Exact sequences of tensor categories*,
  arXiv:1006.0569, International Mathematics Research Notices 2011(24),
  5644–5705, DOI 10.1093/imrn/rnq294.
- Alain Bruguières and Sonia Natale, *Central exact sequences of tensor
  categories, equivariantization and applications*, Journal of the
  Mathematical Society of Japan 66(1), 257–287,
  DOI 10.2969/jmsj/06610257.
- Pavel Etingof and Shlomo Gelaki, *Exact sequences of tensor categories with
  respect to a module category*, arXiv:1504.01300v1, 2015, 21 pages.
- Taiki Shibata and Kenichi Shimizu, *Exact sequences of Frobenius tensor
  categories*, arXiv:2303.14687v1, 2023, 22 pages. This is presently a
  follow-up lead; its body has not yet been verified.
- Alonso Perez-Lona, Daniel Robbins, Subham Roy, Eric Sharpe, Thomas
  Vandermeulen and Xingyang Yu, *Anomaly resolution by non-invertible
  symmetries*, arXiv:2504.06333v1, 2025. Appendix C, pp. 51–52, restates the
  basic exact-sequence definitions and cites Bruguières–Natale as reference
  [12].

The Bruguières–Natale and Etingof–Gelaki definitions, hypotheses and theorem
locators used above were checked against the three line-addressed primary-PDF
text witnesses recorded at the head of this file. The two follow-up leads
remain outside that completed source check.
