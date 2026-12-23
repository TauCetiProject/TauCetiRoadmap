# Roadmap: Tannakian categories over general bases

**Summary.** A neutral Tannakian category over a field `k` is the category of finite-dimensional
representations of an affine group scheme, recovered as the tensor automorphisms of a fiber functor
to `k`-vector spaces. Many Tannakian categories that occur in practice have no such fiber functor
(motives over a field that is not algebraically closed, local systems on a variety without a
rational point, categories descended from a field extension), and many fiber functors of interest
take values in modules over a ring rather than in vector spaces over `k` (fiber functors at points
of a family, over Artinian thickenings, or over integral models). This roadmap develops the general
theory of Deligne's *Catégories tannakiennes* and of Deligne–Milne §3.

Its headline theorems are the following. Let `C` be a tensor category over `k` (a rigid symmetric
monoidal `k`-linear abelian category with `End(𝟙) = k`), and let `ω` be a fiber functor on `C` over
a nonempty affine `k`-scheme `S = Spec R`, that is, an exact `k`-linear symmetric monoidal functor
to finite projective `R`-modules (such a functor is faithful). Then the groupoid `Aut^⊗_k(ω)` of
tensor isomorphisms between the two pullbacks of `ω` to `S × S` is an affine groupoid scheme,
faithfully flat over `S × S`, and `ω` induces an equivalence of `C` with the representations of this
groupoid (Deligne's reconstruction theorem); conversely every affine faithfully flat groupoid acting
on `S` is recovered from its forgetful fiber functor. The equivalence and the representability are
the symmetric case of the reconstruction theorem for nonsymmetric fiber functors over a base algebra
(**NonsymmetricTannakaReconstruction** §§1.0 and 2.0, after Bruguières and Phùng Hồ Hải): symmetry
makes the coend Hopf algebroid commutative, that is, a groupoid; faithful flatness over an arbitrary
field and the converse are proved here. Consequently any two fiber functors are locally isomorphic
for the fpqc topology, the fiber functors form an affine gerbe `FIB(C)` over `k`, and `C` is the
category of representations of this gerbe. In characteristic zero a tensor category whose objects
are annihilated by Schur functors (equivalently, have moderate growth) has a super fiber functor
(Deligne's *Catégories tensorielles*), and Deligne's criterion, that `C` is Tannakian exactly when
every object has a nonnegative integer dimension, is a corollary; in characteristic `p` the
Coulembier–Etingof–Ostrik theorem, a fiber functor to the Verlinde category `Ver_p` for Frobenius
exact categories of moderate growth, is stated as the analogue. The category `C` descends along
finite field extensions and fpqc covers: for a Tannakian category the assignment `R ↦ C_R` is an
fpqc stack of rigid symmetric monoidal linear categories, Galois descent for `k'/k` is the classical
form, and `Rep(G)` descends along any faithfully flat base change. Over a dual-number algebra
`R[ε]`, tensor automorphisms of `ω ⊗ R[ε]` reducing to the identity are the tensor derivations of
`ω`, which form the Lie algebra of `Aut^⊗_R(ω)`; this is the tangent space at the identity of the
fundamental group(oid), and lifts of `ω` to `R[ε]` are classified by pointed torsors, giving the
first-order deformations of the group. For a known flat affine group scheme over a Noetherian ring,
its points are the tensor automorphisms of scalar extension on finitely generated comodules.

The roadmap builds on **MotivesAndAlgebraicCycles**, Layer 6, which owns neutral reconstruction over
a field (§§6.1–6.3) and the torsor of tensor isomorphisms between fiber functors on a neutral
category (§6.8); the general theorems here specialize to those.
**NonsymmetricTannakaReconstruction** supplies the reconstruction theorem over a base algebra, of
which Deligne's theorem is the symmetric case. **AlgebraicModuliForArithmeticGeometry**, Layer 4,
supplies gerbes, bands and their classification on an arbitrary site.
**SchemeAndStackFoundations**, Layer 1, supplies fpqc descent of quasi-coherent modules, groupoids
and torsors. Tau Ceti's comodule and tangent-space libraries supply the known-group dictionary over
a ring and the tangent kernel at the identity. Every category and fiber functor here is symmetric.

Layer 0 sets up fiber functors over commutative `k`-algebras, the `Isom` functors and the stack of
fiber functors. Layer 1 treats a known flat group over a base ring: reconstruction of its points,
torsors as exact tensor functors, and tensor derivations. Layer 2 constructs groupoids acting on an
affine scheme and their representations, proves Deligne's reconstruction theorem and constructs the
fundamental group of a tensor category. Layer 3 defines Tannakian categories and proves that they
are the representation categories of affine gerbes. Layer 4 treats scalar extension and descent, and
the internal characterizations by super fiber functors in characteristic zero and by `Ver_p` in
characteristic `p`. Layer 5 treats first-order deformations. Layer 6 consumes the native
point-representation and finite-stage dictionaries and treats their all-object monoidal extension,
proalgebraic comparison categories and finite-dimensional local-system stalk functors.

## Conventions

- `k` is a field. Algebras are commutative and unital unless stated otherwise. `Aff_k` is the
  category of affine `k`-schemes, equivalently the opposite of commutative `k`-algebras, with the
  fpqc topology restricted from Mathlib's `AlgebraicGeometry.Scheme.fpqcTopology`.
- A **tensor category over `k`** (Deligne's *catégorie tensorielle*) is an essentially small
  `k`-linear abelian category `C` with a symmetric monoidal structure that is `k`-bilinear on
  morphisms, in which every object has a dual, and such that `k → End(𝟙)` is bijective. In Mathlib
  vocabulary: `Abelian C`, `Linear k C`, `MonoidalCategory C`, `MonoidalPreadditive C`,
  `MonoidalLinear k C`, `SymmetricCategory C`, `RigidCategory C`, and bijectivity of
  `c ↦ c • 𝟙 (𝟙_ C)`, exactly the hypotheses of MotivesAndAlgebraicCycles'
  `neutralTannakian_recognition`. The tensor product is then exact in each variable (Deligne 1990,
  2.5, p.122; Deligne–Milne, Proposition 1.16).
- For a `k`-algebra `R`, `Proj_R` is the category of finite projective `R`-modules. A **fiber
  functor on `C` over `R`** is a `k`-linear exact symmetric monoidal functor `ω : C → Mod_R`
  (Mathlib `Functor.Braided`) with values in `Proj_R`. It is faithful when `R ≠ 0` (§0.1); over
  `R = 0` there is exactly one, up to unique isomorphism. Over a `k`-scheme `S`, a fiber functor
  takes values in finite locally free `𝒪_S`-modules; for `S = Spec R` the two notions agree.
  (Deligne 1990, 1.9, pp.114–115, and 2.10, p.124; Deligne–Milne, p.30, add faithfulness to the
  definition, which changes it only over `R = 0`.)
- A **tensor morphism** `u : ω₁ → ω₂` of fiber functors over the same base is a monoidal natural
  transformation (Mathlib `NatTrans.IsMonoidal`); it preserves the unit.
- Groupoid schemes are groupoids in schemes in the sense of SchemeAndStackFoundations §1.14
  (source `s`, target `t`, composition, identity, inverse), here with all objects affine. Following
  Deligne, a **`k`-groupoid acting on `S`** is a `k`-scheme `G` with `(t, s) : G → S × S` and these
  structure maps (Deligne 1990, 1.6, p.113).
- Torsors are fpqc torsors in the sense of SchemeAndStackFoundations §§1.15 and 2.3.
- The deformation theory of Layer 5 uses Mathlib's `DualNumber R = TrivSqZeroExt R R`, with `ε`
  the square-zero generator and `TrivSqZeroExt.fstHom` the reduction `R[ε] → R`.

## Layer 0: fiber functors and their stack

### 0.1 Fiber functors over commutative algebras

Construct the type of fiber functors on `C` over a `k`-algebra `R` and the base change
`ω ↦ ω ⊗_R R'` along a `k`-algebra map `R → R'`, with its unit and composition isomorphisms
(pseudofunctoriality). Prove: a fiber functor over a nonzero `R` is faithful and reflects zero
objects and isomorphisms (Deligne 1990, 2.10(ii) and 2.10.1, p.124); the rank of
`ω(X)` is locally constant on `Spec R` and is the categorical dimension `dim X = ev ∘ coev ∈ k`
read in `R`. The comparison `ω(X^∨) ≅ ω(X)^∨`, compatible with evaluation and coevaluation, holds
for every strong monoidal functor and is Tau Ceti's `CategoryTheory.Functor.mapExactPairing` and
`CategoryTheory.Functor.mapRightDualIso`. (Deligne–Milne, Proposition 1.9 and p.30; Deligne 1990,
p.165, for `dim X`.)

*Needs:* Mathlib `RigidCategory`, `Functor.Braided`, `ModuleCat`, `Module.Projective`,
`Module.Finite`; Mathlib's monoidal scalar extension of modules; Tau Ceti
`CategoryTheory.Functor.mapExactPairing` (with `mapExactPairing_evaluation` and
`mapExactPairing_coevaluation`) and `CategoryTheory.Functor.mapRightDualIso`.

**Checks.**

- For `C = Vect_fd(k)` the scalar extension `V ↦ R ⊗_k V` is a fiber functor over every `R`.
- Over `R = 0` there is, up to unique isomorphism, exactly one functor `C → Mod_0`; it is a fiber
  functor and is not faithful, since `End(𝟙) = k` has more than one element and every `Hom` of
  `Mod_0` has one. A definition requiring faithfulness would leave `FIB(C)` (§0.3) with an empty
  fibre over `Spec 0 = ∅`, which no stack has: the empty family covers the empty scheme, so a
  stack's fibre there is equivalent to the one-object category.
- The forgetful functor on super vector spaces in characteristic different from two is not a fiber
  functor: the odd line has self-symmetry `-1` while its image has symmetry `+1`.

### 0.2 Tensor morphisms and `Isom` functors

Prove that every tensor morphism between fiber functors over the same `R` is an isomorphism, the
inverse at `X` being the transpose of the component at `X^∨` (Deligne–Milne, Proposition 1.13).
For fiber functors `ω₁, ω₂` over `R` define the functor `Isom^⊗_R(ω₁, ω₂)` on `R`-algebras,
`R' ↦ {tensor isomorphisms ω₁ ⊗ R' ≅ ω₂ ⊗ R'}`, and prove it is a sheaf for the fpqc topology.
For fiber functors `ωᵢ` over `Rᵢ` (`i = 1, 2`) define
`Isom^⊗_k(ω₂, ω₁) := Isom^⊗_{R₁ ⊗_k R₂}(pr₂^* ω₂, pr₁^* ω₁)`, and for a single `ω` over `R` the
group functor `Aut^⊗_R(ω)` and the groupoid functor `Aut^⊗_k(ω) := Isom^⊗_k(ω, ω)` acting on
`Spec R`, with composition, identities and inverses making it a `k`-groupoid functor (Deligne 1990,
1.9 and 1.11, p.115).

*Needs:* §0.1; Mathlib `NatTrans.IsMonoidal`, `Pseudofunctor.IsStack`-level descent of morphisms of
modules (SchemeAndStackFoundations §1.1, `qcoh_fpqc_descent`).

**Checks.**

- On `C = Vect_fd(k)` with `ω` the scalar extension over `R`, `Aut^⊗_R(ω)` is the trivial group
  scheme and `Aut^⊗_k(ω)` is the trivial groupoid `Spec(R ⊗_k R) ⇒ Spec R`.
- Over a nonzero `R`, the zero natural transformation is not a tensor morphism, since it does not
  preserve the unit.

### 0.3 The stack of fiber functors

Define the fibred category `FIB(C)` over `Aff_k` whose fibre over `Spec R` is the groupoid of fiber
functors over `R` and tensor isomorphisms, with base change as pullback, as a pseudofunctor
`(Aff_k)ᵒᵖ ⥤ Cat`. Prove that it is a stack for the fpqc topology (Mathlib
`Pseudofunctor.IsStack`), using fpqc descent of modules and of finite projectivity, and that its
fibres are groupoids (§0.2). Define the canonical `k`-linear symmetric monoidal functor
`C → Rep_k(FIB(C))`, where for a fibred category `𝒢` over `Aff_k`, `Rep_k(𝒢)` is the category of
cartesian functors `𝒢 → PROJ` to the stack of finite projective modules, with its rigid tensor
structure; when `𝒢` is a gerbe (for `FIB(C)`, when `C` is Tannakian, §3.2), `End(𝟙) = k`. Without
that hypothesis `End(𝟙)` can differ from `k`. (Deligne–Milne, pp.32–33.)

*Needs:* §§0.1–0.2; SchemeAndStackFoundations §1.1 (`qcoh_fpqc_descent`);
AlgebraicModuliForArithmeticGeometry §3.1 (descent of finite presentation and finite local
freeness); Mathlib `Pseudofunctor.IsStack`.

**Checks.**

- `Rep_k` of the final stack (one object over each `Spec R`) is `Vect_fd(k)`, by descent of finite
  projective modules along `k → R` for every `R`.
- For `C = Vect_fd(k)`, `FIB(C)` is equivalent to the final stack: every fiber functor is uniquely
  isomorphic to scalar extension.
- For super vector spaces in characteristic zero (§3.1), `FIB(C)` has no object over any nonzero
  `R`, so every cartesian functor `FIB(C) → PROJ` takes the zero module as value,
  `Rep_k(FIB(C))` has a single object and morphism, and `End(𝟙) = 0`; for the fibred category
  represented by `Spec R`, `Rep_k` is `Proj_R` and `End(𝟙) = R`.

### Dependencies

Mathlib (monoidal, braided and rigid categories, linear abelian categories, modules, stacks over a
site, the fpqc topology); SchemeAndStackFoundations §1.1; AlgebraicModuliForArithmeticGeometry §3.1.

## Layer 1: a known flat group over a base ring

Here `R₀` is a Noetherian ring and `H` is a commutative Hopf `R₀`-algebra, flat as an `R₀`-module,
with `G = Spec H`. Comodules are right `H`-comodules; Tau Ceti's `TauCeti.FGComoduleCat R₀ H` is the
category of finitely generated ones, with scalar extension
`TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor R₀ H A` to a commutative `R₀`-algebra `A`.

### 1.1 Comodules over a flat Hopf algebra

Prove, for `R₀` Noetherian and `H` flat: for a comodule `E` and a submodule `M ⊆ E`, the set of
`x ∈ E` with coaction in `M ⊗ H` is the largest subcomodule contained in `M`; every finitely
generated submodule of a comodule lies in a finitely generated subcomodule; every comodule, in
particular the regular comodule `H`, is the filtered union of its finitely generated subcomodules.
For `R₀` a Dedekind domain, prove that every finitely generated comodule is a quotient of a finite
projective one and has a two-term resolution by finite projective comodules, and that `H` is the
filtered union of finite projective subcomodules. Define the **resolution property** of `H` over
`R₀`: `H` is a filtered union of subcomodules that are finite projective `R₀`-modules. Denote by
`Rep^proj_{R₀}(G)` the full subcategory of comodules that are finite projective over `R₀`, with its
rigid symmetric monoidal structure. (Serre 1968, §1.5, Lemma 1, Propositions 1–2 and Corollary,
pp.39–40; §2.2, Proposition 3 and Corollary, p.41.)

*Needs:* Tau Ceti `TauCeti.FGComoduleCat` and its `Finite/Abelian`, `Finite/Monoidal`,
`Finite/Rigid` modules; Mathlib `Module.Flat`, `IsNoetherianRing`, `IsDedekindDomain`.

**Checks.**

- For `R₀ = ℤ` and `H = ℤ[t, t⁻¹]` (`G = 𝔾_m`), comodules are `ℤ`-graded modules, and the finitely
  generated subcomodules of `H` are the finite sums `⊕ aₙℤ tⁿ`, all free; `H` has the resolution
  property.
- For `R₀ = ℤ`, the comodule `ℤ/p` with trivial coaction is finitely generated and not projective;
  it is the cokernel of `p : ℤ → ℤ` between trivial free comodules.

### 1.2 Reconstruction of the points

Prove that for every commutative `R₀`-algebra `A`, sending a point `g : H → A` to its action on
scalar extensions is a group isomorphism from `G(A)` (convolution group `WithConv (H →ₐ[R₀] A)`) to
the tensor automorphisms of scalar extension to `A` on finitely generated comodules, natural in `A`.
This is `fgPointTensorIsoHom_bijective` in `Suggested.lean`, packaged as the group isomorphism
`pointsMulEquivTensorAut`. Over a field it is Tau Ceti's `TauCeti.Tannaka.fgPointTensorIsoEquiv`
and `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`; over a principal ideal domain with `H`
free, injectivity is Tau Ceti's `TauCeti.Tannaka.fgPointTensorIsoHom_injective`.
Under the resolution property prove the same with `Rep^proj_{R₀}(G)` in place of finitely generated
comodules.

*Proof route.* Extend a tensor automorphism to the regular comodule as a filtered colimit over the
finitely generated subcomodules of §1.1; it commutes with the comodule endomorphisms of `H` and is
therefore right multiplication by a unique `A`-point, which monoidality makes an algebra map. A
comodule `M` embeds as a comodule into `M₀ ⊗ H` (with `M₀` the underlying module with trivial
coaction) by its coaction, split as a module map by the counit, so the automorphism of `M` is
determined by that of `H`.

*Needs:* §1.1; Tau Ceti `TauCeti.Tannaka.tensorAutFunctor`, `TauCeti.Tannaka.tensorAutMapValueHom`,
`TauCeti.Tannaka.fgPointTensorIsoEquiv`.

**Checks.**

- For `G = μ_p` over `R₀ = ℤ` (`H = ℤ[t]/(t^p − 1)`, flat) and `A = 𝔽_p[ε]`, the group `G(A)` is
  the group of `p`-th roots of unity in `𝔽_p[ε]`, namely the `1 + aε`, `a ∈ 𝔽_p`; the corresponding
  tensor automorphism acts on the weight-`n` summand of a comodule by `1 + naε`.
- The trivial Hopf algebra `H = R₀` gives the trivial group, and every tensor automorphism of
  scalar extension on finitely generated `R₀`-modules is the identity.

### 1.3 Torsors as exact tensor functors over a base

Assume the resolution property. For an `R₀`-algebra `R`, prove that the following groupoids are
equivalent, compatibly with base change in `R` and with change of group along homomorphisms of flat
Hopf algebras with the resolution property: fpqc `G`-torsors over `R` (SchemeAndStackFoundations
§§1.15 and 2.3); and `R₀`-linear symmetric monoidal functors `P : Rep^proj_{R₀}(G) → Proj_R` that
are exact on short exact sequences of comodules whose terms are finite projective. The functor from
torsors is the contracted product `Q ↦ Q ×^G (V ⊗ R)`; its inverse sends `P` to the relative
spectrum of `P(H)`, with `P` extended to the regular comodule as a filtered colimit, which is a
faithfully flat `R`-algebra. For `R₀ = k`
a field this is MotivesAndAlgebraicCycles §6.8 applied to `Rep_k(G)`; for `R₀ = O_E`, finite-free
representations and smooth or flat linear `G` it is the dictionary of RelativeFarguesFontaine §7.0.
The sources prove two cases: Scholze–Weinstein, Theorem 19.5.1 (Appendix to Lecture 19, attributing
it to Saavedra Rivano and Broshi), for a flat linear algebraic group over `ℤ_p` with finite free
representations and fppf torsors; and Deligne–Milne, Theorem 3.2 and its proof (pp.30–31), for a
neutral category over a field. The form stated here, over a Noetherian `R₀` with the resolution
property and fpqc torsors, is this roadmap's extension of the argument of part 3 of
Scholze–Weinstein's proof, which is the route given above.

*Needs:* §§1.1–1.2; SchemeAndStackFoundations §§1.1, 1.15, 1.16 and 2.3 (descent, torsors,
contracted products); MotivesAndAlgebraicCycles §6.8.

**Checks.**

- For `G = GL_n` the standard representation sends a torsor to its associated rank-`n` projective
  module, and the frame torsor of a projective module `P` of rank `n` recovers `P`.
- For `G = μ₂` over `ℤ[1/2]`, an `ℤ[1/2]`-algebra `R` and a unit `u ∈ R`, the Kummer torsor
  `Spec R[x]/(x² − u)` corresponds to the functor sending the nontrivial character to the invertible
  `R`-module `R·x ⊂ R[x]/(x² − u)`; it is the trivial torsor exactly when `u` is a square.

### 1.4 The tangent space at the identity from the fiber functor

For a commutative `R₀`-algebra `B` define the **tensor derivations** of the scalar extension
`ω_B` on finitely generated comodules: `B`-linear natural endomorphisms `D` with
`D_{M ⊗ N} = D_M ⊗ 1 + 1 ⊗ D_N` under the monoidal structure isomorphisms and `D_{𝟙} = 0`. Prove
that `D ↦ 1 + εD` is an isomorphism from the additive group of tensor derivations onto the kernel of
reduction `Aut^⊗(ω_{B[ε]}) → Aut^⊗(ω_B)`, that this kernel is isomorphic to the derivations of `H`
at the identity `B`-point (`exists_tensorAutDualNumberKerMulEquivDerivation` in `Suggested.lean`,
through Tau Ceti's `TauCeti.tangentKer` and `TauCeti.derivationMulEquivTangentKer`), and that the
commutator of tensor derivations corresponds to Tau Ceti's Lie bracket on
`Derivation R₀ H (TauCeti.Bialgebra.CounitAlgebra R₀ H B)`. (No source states this over a base ring;
the route through Tau Ceti's tangent kernel and §1.2 is this roadmap's.)

*Needs:* §1.2; Tau Ceti `TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`,
`TauCeti.derivationLinearEquivTangentKer` and the Lie bracket of
`TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Basic.lean`; Mathlib `DualNumber`,
`TrivSqZeroExt.fstHom`.

**Checks.**

- For `G = 𝔾_m`, the tensor derivations are `D = a · n` on the weight-`n` summand, `a ∈ B`, and
  the bracket is zero.
- For `G = GL_n` over a field, the tensor derivations restricted to the standard representation are
  all of `𝔤𝔩_n(B)`, with the commutator bracket.

### Dependencies

Layer 0 is not used. Tau Ceti (finite comodules, scalar extension, tensor automorphisms, tangent
kernel and Lie bracket); Mathlib (flat and Noetherian modules, dual numbers);
SchemeAndStackFoundations §§1.1, 1.15–1.16, 2.3; MotivesAndAlgebraicCycles §6.8.

## Layer 2: groupoids and Deligne's reconstruction theorem

### 2.1 Groupoids acting on an affine scheme and their representations

For a `k`-groupoid `G` acting on `S = Spec B` with `G = Spec L` affine over `S × S`, construct the
dictionary of Deligne 1990, 1.14–1.15: `L` is a `B ⊗_k B`-algebra (a `B`-bimodule whose two
`k`-structures agree), and the groupoid structure is a commutative Hopf algebroid structure:
comultiplication `L → L ⊗_B L`, counit `L → B`, antipode, all bimodule maps, with the
coassociativity, counit and antipode identities. Define a **representation** of `G` as a
quasi-coherent `𝒪_S`-module `V`, here a `B`-module, with a right coaction `V → V ⊗_B L` satisfying
the two comodule identities, equivalently an action `ρ(g) : s^*V → t^*V` compatible with
composition and identities (Deligne 1990, 1.6–1.7). Define `Rep(S : G)` as the representations on
finite projective `B`-modules, with tensor product over `B`, duals and the forgetful functor
`ω_G : Rep(S : G) → Proj_B`. When `L` is flat over `B` (for either structure), prove that all
comodules form an abelian category with exact forgetful functor, that every comodule is the union of
its subcomodules of finite type over `B` when `B` is Noetherian, and that `Rep(S : G)` is a tensor
category over `k` when `G` is faithfully flat over `S × S` and `S ≠ ∅`. Prove that a commutative
Hopf algebroid in this sense is the same as a commutative Hopf algebroid over `B` in the sense of
NonsymmetricTannakaReconstruction (Conventions; Hai 2008, §§1.6–1.8): a commutative
`B`-bialgebroid whose Galois map is bijective, the inverse of the groupoid supplying the inverse
Galois map; and that representations of `G` are the comodules of the underlying `B`-coring.

*Needs:* SchemeAndStackFoundations §1.14 (groupoids, here in affine schemes); §1.1 and Tau Ceti's
comodule library for the case `S = Spec k`, where `Rep(S : G) = Rep_k(G)`;
NonsymmetricTannakaReconstruction, Conventions (corings, bialgebroids, Hopf algebroids).

**Checks.**

- For `S = Spec k`, a `k`-groupoid acting on `S` is an affine group scheme and `Rep(S : G)` is
  `Rep_k(G)`.
- The trivial groupoid `S × S ⇒ S` has `L = B ⊗_k B`; its representations are `B`-modules with
  descent data along `k → B`, equivalent for `B ≠ 0` to finite-dimensional `k`-vector spaces.
- For a finite Galois extension `B = k'` with group `Γ`, the groupoid `Spec k' × Γ ⇒ Spec k'`
  (constant group scheme acting through the Galois action) has `L = k' ⊗_k k' ≅ ∏_Γ k'`.

### 2.2 Deligne's theorem

Let `C` be a tensor category over `k` and `ω` a fiber functor on `C` over a nonempty affine
`k`-scheme `S = Spec B`. Prove: (i) the groupoid `Aut^⊗_k(ω)` of §0.2 is represented by an affine
scheme faithfully flat over `S × S`; (ii) `ω` induces a tensor equivalence
`C ≃ Rep(S : Aut^⊗_k(ω))` identifying `ω` with the forgetful functor. Conversely, for a
`k`-groupoid `G` acting on `S ≠ ∅`, affine and faithfully flat over `S × S`, with `ω_G` the
forgetful fiber functor on `Rep(S : G)`, prove (iii) `G → Aut^⊗_k(ω_G)` is an isomorphism.
(Deligne 1990, Théorème 1.12, p.116.)

*Derivation from the nonsymmetric theory.* A tensor category with a fiber functor over a nonempty
`S` is locally finite (Deligne 1990, 2.13(i), p.125). So NonsymmetricTannakaReconstruction §§1.0
and 2.0, with `R = B`, apply with no symmetry hypothesis: `L = Coend_B(ω)` is a Hopf algebroid over
`B` and `ω` induces a monoidal equivalence of `C` with the comodules over `L` finitely generated
over `B`. Since `ω` is symmetric, `L` is commutative (the commutative-base part of §2.0 there),
hence by §2.1 the coordinate ring of an affine `k`-groupoid acting on `S`, and the same part of §2.0
shows that `Spec L` represents `Aut^⊗_k(ω)` (every tensor morphism being invertible, §0.2). This
proves (ii) and the representability in (i), and identifies the comonad `− ⊗_B L` of Deligne's proof
(Deligne 1990, 1.16, p.118) with the coend. For `k` perfect, faithful flatness in (i) is the
statement of NonsymmetricTannakaReconstruction §2.0 from Bruguières 1994; it is proved here for an
arbitrary `k`, and (iii) is proved here, by Deligne's symmetric argument.

*Proof route for faithful flatness and (iii).* Following Deligne 1990, §§4–6: construct the tensor
product `C ⊗ C` of abelian categories (Deligne 1990, §5) with its fiber functor `ω ⊠ ω` over
`S × S`; the algebra `L` is the image under `ω ⊠ ω` of an ind-object of `C ⊗ C` containing `𝟙`,
whence faithful flatness. For the existence of `C ⊗ C` use a fiber functor over a finite extension
of `k` on the finitely ⊗-generated pieces, obtained by the generic-quotient argument of Deligne
1990, 3.11. For (iii), the universal property of `Coend_B(ω_G)` gives a map of Hopf algebroids
`Coend_B(ω_G) → O(G)`; prove it is an isomorphism using faithful flatness of `G` over `S × S`.

*Needs:* §§0.2, 2.1; NonsymmetricTannakaReconstruction §§1.0 and 2.0; Mathlib Ind-objects;
MotivesAndAlgebraicCycles §§6.1–6.2 (neutral reconstruction, which gives the case `S = Spec k`).

**Checks.**

- For `S = Spec k` the theorem is neutral reconstruction (MotivesAndAlgebraicCycles §6.2): the
  groupoid is the group scheme `G_ω`.
- For `C = Vect_fd(k)` and any `S`, the groupoid is the trivial groupoid `S × S ⇒ S`.
- For `C = Rep_k(G)` and `ω` the forgetful functor composed with scalar extension to `B`, the
  groupoid is `S × S × G ⇒ S`.

### 2.3 Non-affine bases, disjoint sums and torsors of fiber functors

Prove, for fiber functors `ωᵢ` over nonempty `Sᵢ`: on the disjoint sum `S₁ ⊔ S₂` there is a fiber
functor `ω`, unique up to unique isomorphism, restricting to the `ωᵢ`; the pullback of
`Aut^⊗_k(ω)` to `S₂ × S₁` is `Isom^⊗_k(ω₁, ω₂)`, which is therefore representable and faithfully
flat over `S₂ × S₁`; for `S₁ = S₂ = S` its restriction to the diagonal, `Isom^⊗_S(ω₁, ω₂)`, is
faithfully flat over `S`, so two fiber functors over the same base are fpqc locally isomorphic
(`exists_faithfullyFlat_monoidalIso` in `Suggested.lean`, for an affine base), and
`Isom^⊗_S(ω₁, ω₂)` is a torsor under `Aut^⊗_S(ω₁)`. Extend (i)–(iii) of §2.2 to an arbitrary
nonempty `k`-scheme `S` by affine covers. (Deligne 1990, 1.13(a)–(b), p.116, and 1.10, p.115.)

*Needs:* §2.2; SchemeAndStackFoundations §§1.1, 1.15.

**Checks.**

- For a neutral `C` and fiber functors over `k`, this gives the torsor of MotivesAndAlgebraicCycles
  §6.8 over `R = k`.
- For `C = Rep_ℚ(μ₂)`, the forgetful functor and its twist by the quadratic character of `ℚ(√2)`
  are fiber functors over `ℚ` that are not isomorphic over `ℚ` but become isomorphic over `ℚ(√2)`.

### 2.4 The fundamental group of a tensor category

For a tensor category `C` construct the ind-object `Λ = Λ(id_C)` of `C` (the coend of the identity
functor, `Λ_C(id_C, id_C)` of Deligne 1990, 6.12 and 8.4; when `C` has a fiber functor over a
nonempty base, so that `C ⊗ C` of §2.2 is a tensor category, `Λ` is also `⊗` applied to the
ind-object of `C ⊗ C` of §2.2, by the proof of Deligne 1990, 6.13, p.160) and the `C`-group
`π(C) = Sp(Λ)`, an affine group scheme in `Ind(C)`, representing the functor that attaches to an
affine `C`-scheme `T = Sp(B)` the group of tensor automorphisms of `X ↦ X ⊗ B`; it acts on every
object of `C`, functorially and compatibly with tensor products. Prove that for every fiber functor
`ω` over `S`, `ω(π(C)) ≅ Aut^⊗_S(ω)` as group schemes over `S`, compatibly with the actions on the
`ω(X)`. (Deligne 1990, 6.12, 8.4, 8.11–8.13 and (8.13.1), p.181; (8.13.1) follows by comparing
4.7 with 8.2–8.4.)

*Needs:* §§2.2–2.3; Mathlib Ind-objects.

**Checks.**

- For `C = Rep_k(G)`, `π(C)` is `G` with its conjugation action, viewed as an ind-representation
  (the coordinate ring with the coadjoint coaction).
- For `C = Vect_fd(k)`, `π(C)` is the trivial group.

### Dependencies

Layers 0–1; NonsymmetricTannakaReconstruction §§1.0 and 2.0; SchemeAndStackFoundations §§1.1,
1.14–1.15; MotivesAndAlgebraicCycles §§6.1–6.2 and 6.8; Mathlib (Ind-objects).

## Layer 3: Tannakian categories and gerbes

### 3.1 Tannakian categories

Define a **Tannakian category over `k`** as a tensor category over `k` admitting a fiber functor
over some nonzero `k`-algebra, and call it **neutral** when it admits one over `k`. Prove that a
tensor category with a fiber functor over a field extension `k'/k` is Tannakian, and that the
neutral notion agrees with that of MotivesAndAlgebraicCycles §6.1 (and, in characteristic zero, with
the terminology of its §3.6, whose definition requires a fiber over a field extension). (Deligne–
Milne, Definition 3.7 and Example 3.8, p.33.)

*Needs:* §0.1; MotivesAndAlgebraicCycles §§3.6 and 6.1.

**Checks.**

- `Vect_fd(k')` for a finite extension `k' ≠ k`, viewed over `k`, is not a tensor category over `k`,
  since `End(𝟙) = k'`. Over `k'` it is neutral.
- `Rep_k(G)` is neutral. Super vector spaces in characteristic zero are a tensor category over `k`
  that is not Tannakian: an odd line has dimension `−1` (§4.4).

### 3.2 The gerbe of fiber functors

Prove that for a Tannakian category `C` over `k`, `FIB(C)` is an affine gerbe over `(Aff_k, fpqc)`:
it is a gerbe in the sense of AlgebraicModuliForArithmeticGeometry §4.1 (locally nonempty, and any
two objects locally isomorphic, by §2.3), and for every fiber functor `ω` over `R` the sheaf
`Aut^⊗_R(ω)` is an affine group scheme over `R`. Prove that the functor `C → Rep_k(FIB(C))` of §0.3
is a tensor equivalence. For a neutral `C` with fiber functor `ω` over `k`, prove that `ω` gives an
equivalence `FIB(C) ≃ TORS(G_ω)` with the gerbe of `G_ω`-torsors. (Deligne–Milne, Example 3.8 and
Theorem 3.9, p.33; Deligne 1990, 1.12–1.13.)

*Needs:* §§0.3, 2.2–2.3, 3.1; AlgebraicModuliForArithmeticGeometry §4.1 (`IsGerbe`) and §4.9 (Isom
torsors); §1.3 for the neutral comparison.

**Checks.**

- For `C = Rep_k(G)`, `FIB(C)` is `TORS(G)`, which is neutral (it has the trivial torsor over `k`).
- For `C = Vect_fd(k')` over `k'`, the gerbe is the final gerbe.

### 3.3 Representations of gerbes

For an affine group scheme `G` over `k`, prove that `Φ ↦ Φ_k(G_r)` (evaluation at `G` as a right
torsor) is a tensor equivalence `Rep_k(TORS(G)) ≃ Rep_k(G)` (Deligne–Milne, Example 3.6, p.32). For
an affine gerbe `𝒢` over `k` construct the morphism of gerbes `𝒢 → FIB(Rep_k(𝒢))`, attaching to an
object `Q` over `Spec R` the fiber functor `F ↦ F(Q)`, and prove it is an equivalence (Deligne
1990, (3.2.1) and 3.4–3.6, pp.129–131, with Théorème 1.12(iii); Deligne–Milne, 3.14, p.35, gives
the cases of an algebraic `𝒢` and of a band defined by an affine group scheme over `k`, citing
Saavedra Rivano III 3.2.5, and leaves the general case as a question). *Route.* Choose an object
`Q` of `𝒢` over the spectrum `S` of a field; its groupoid of `k`-automorphisms `G_Q` is affine and
faithfully flat over `S × S`, and evaluation at `Q` identifies `Rep_k(𝒢)` with `Rep(S : G_Q)`
(Deligne 1990, (3.2.1), 3.4 and 3.6), a tensor category over `k` with the forgetful fiber functor
`ω_Q` (§2.1), hence Tannakian. The morphism sends `Q` to `ω_Q` and induces `G_Q → Aut^⊗_k(ω_Q)`,
an isomorphism by §2.2(iii); a morphism of gerbes that is an isomorphism on the automorphism sheaf
of one object over a nonempty base is an equivalence (Deligne 1990, 3.5). Consequently,
`C ↦ FIB(C)` and `𝒢 ↦ Rep_k(𝒢)` are mutually inverse between tensor-equivalence classes of
Tannakian categories over `k` and equivalence classes of affine gerbes over `k`. For a commutative
affine group scheme `A` over `k`, the Tannakian categories whose gerbe is an `A`-gerbe are thereby
classified, up to band-preserving equivalence of gerbes, by `H²_fpqc(k, A)`, through the
classification of AlgebraicModuliForArithmeticGeometry §4.20 (whose cohomological hypotheses are
verified for `(Aff_k, fpqc)` and commutative affine `A` as part of this target).

*Needs:* §§2.1–2.2, 3.2; AlgebraicModuliForArithmeticGeometry §§4.1–4.2, 4.6 and 4.12 (gerbes,
bandings, descended bands, object descent) and §4.20 (the `H²` classification of banded gerbes).

**Checks.**

- The trivial group gives `Rep_k(TORS(1)) ≃ Vect_fd(k)`.
- Saavedra Rivano's weaker definition (a fiber functor over some field `k' ⊇ k`) is not equivalent:
  `Vect_fd(k')` regarded over `k` via `V ↦ V` has the fiber functors `V ↦ V ⊗_{k',σ} k'` for
  `σ ∈ Aut(k'/k)`, which are not fpqc locally isomorphic over `Spec k'`; here `End(𝟙) = k' ≠ k`
  (Deligne–Milne, 3.15, pp.35–36).

### 3.4 Algebraic Tannakian categories and neutralization

Call `C` algebraic when `FIB(C)` is algebraic. Prove: `C` is algebraic if and only if it has a
tensor generator; every Tannakian category is the filtered union of its algebraic Tannakian
subcategories (the subcategories ⊗-generated by one object); an algebraic `C` has a fiber functor
over a finite field extension `k'` of `k`, and `Aut^⊗_{k'}(ω)` is then an algebraic group over `k'`.
(Deligne–Milne, Remark 3.10, p.33, and the Proposition of its Appendix, p.70.)

*Needs:* §§3.2–3.3; MotivesAndAlgebraicCycles §6.3 (finite type and tensor generators in the neutral
case).

**Checks.**

- `Rep_k(𝔾_m)` is algebraic with tensor generator the weight-one character.
- `Rep_k` of the profinite constant group `ℤ̂` is not algebraic, but each `Rep_k(ℤ/n)` inside it is.

### Dependencies

Layers 0 and 2; AlgebraicModuliForArithmeticGeometry Layer 4; MotivesAndAlgebraicCycles §§3.6,
6.1–6.3.

## Layer 4: scalar extension and descent

### 4.1 Modules in a tensor category and scalar extension

For a finite-dimensional commutative `k`-algebra `A` define the `A`-linear abelian category `C_(A)`
of `A`-modules in `C` (pairs `(X, α : A → End X)`), the tensor product
`(X, α) ⊗ (Y, β)` as the largest quotient of `X ⊗ Y` on which `α(a) ⊗ 1` and `1 ⊗ β(a)` agree, the
functor `i : C → C_(A)`, `X ↦ (A ⊗_k X, a′ ↦ a′ ⊗ 1)`, its right adjoint, the forgetful `j`, and the
isomorphism `A ⊗_k Hom(X, Y) ≅ Hom(i X, i Y)`. For a finite field extension `k'/k` and a fiber
functor `ω` on `C` over `k'`, prove that `ω` induces `ω'(X, α) = k' ⊗_{k' ⊗ k'} ω(X)` and a tensor
equivalence `C_(k') ≃ Rep_{k'}(G)` with `G = Aut^⊗_{k'}(ω)`, so that `C_(k')` is a tensor category
over `k'` for a Tannakian `C` with a fiber functor over `k'`; for `C = Rep_k(G)`,
`C_(k') = Rep_{k'}(G_{k'})`. (Deligne–Milne, pp.33–34, Proposition 3.11 and Remark 3.12, p.34.) For
a finite separable extension `k'/k` and an arbitrary tensor category `C` over `k`, prove that
`C_(k')` is a tensor category over `k'`: the separability idempotent `e ∈ k' ⊗_k k'` exhibits
`(X, α) ⊗ (Y, β)` as the image of the idempotent `e` acting on `X ⊗ Y`, a direct summand, so the
tensor product is exact in each variable, duals are `(X^∨, α^∨)` with evaluation and coevaluation
composed with that projection, and `End(i 𝟙) = k' ⊗_k End(𝟙) = k'`. This separable case is the one
§4.4 uses; for inseparable `k'` the statement is made only for Tannakian `C`, as above.

*Needs:* §§3.2–3.3; Mathlib `Adjunction`.

**Checks.**

- For `C = Vect_fd(k)`, `C_(A)` is the category of finite `A`-modules.
- For `C = Rep_ℝ(μ₂)` and `k' = ℂ`, `C_(ℂ) = Rep_ℂ(μ₂)`, with two simple objects.

### 4.2 Descent of representations along faithfully flat base change

For a commutative ring `R₀`, a flat commutative Hopf `R₀`-algebra `H` and a faithfully flat
`R₀`-algebra `R`, prove that comodules over `H` are equivalent to comodules over `H_R = R ⊗ H` with
descent data along `R₀ → R`, compatibly with tensor products, with finite generation and with finite
projectivity. In particular `Rep_k(G)` descends along every field extension `k'/k`, finite or not,
separable or not. Route: Mathlib's `comonadicExtendScalars` (extension of scalars along a
faithfully flat map is comonadic) identifies modules with descent data; a coaction descends because
the coaction maps of the descent data are morphisms of descent data. (No source states this at
this generality; the route through `comonadicExtendScalars` is this roadmap's.)

*Needs:* Layer 1 vocabulary; Tau Ceti `TauCeti.Comodule.baseChange` and
`TauCeti.Comodule.Hom.baseChange` (base change of comodules and their morphisms to `H_R`); Mathlib
`comonadicExtendScalars` (`Mathlib/Algebra/Category/ModuleCat/Descent.lean`),
`Module.FaithfullyFlat`; SchemeAndStackFoundations §1.1.

**Checks.**

- For `R = R₀ × R₀` the descent data are pairs of comodules with an isomorphism, equivalent to one
  comodule.
- For `k'/k` purely inseparable of degree `p`, `k' ⊗_k k'` is a local Artinian ring, not a product
  of fields; descent still holds since only faithful flatness enters.

### 4.3 Descent of Tannakian categories

For a Tannakian category `C` over `k` and a `k`-algebra `R` define `C_R := Rep_R(FIB(C)|_{Aff_R})`,
the cartesian functors from the restriction of `FIB(C)` to `Aff_R` into `PROJ`, a rigid symmetric
monoidal `R`-linear category with base change along `R → R'`. Prove: `C_k ≃ C` (§3.2); for a finite
extension `k'/k`, `C_{k'} ≃ C_(k')` compatibly with §4.1; and `R ↦ C_R` is a stack of categories for
the fpqc topology on `Aff_k`, because `PROJ` is one and cartesian functors into a stack form a
stack. For every finite field extension `k'/k`, prove directly that `i : C → C_(k')` is comonadic
(it is exact and faithful with right adjoint `j`, and `C` is abelian), and identify the coalgebras
with descent data on `C_(k')` relative to `k' ⊗_k k'`. For `k'/k` finite Galois with group `Γ`,
prove the classical form: descent data are families of `σ`-semilinear tensor autoequivalences
`β_σ : C' → C'` with tensor isomorphisms `β_{στ} ≅ β_σ β_τ` satisfying the cocycle condition, and
`C ↦ (C_(k'), β)` is a 2-equivalence from Tannakian categories over `k` to Tannakian categories over
`k'` with descent data relative to `k'/k`. Deduce that a Tannakian category over `k` with a fiber
functor over `k'` is the same as an affine group scheme over `k'` with a descent datum on
`Rep_{k'}(G)`. Finite separable extensions are covered both by the finite statement and by passing
to a Galois closure. (Deligne–Milne, 3.13, p.35, citing Saavedra Rivano III 1.2.)

*Needs:* §§0.3, 3.2, 4.1–4.2; Mathlib
`Comonad.comonadicOfHasPreservesFSplitEqualizersOfReflectsIsomorphisms`; SchemeAndStackFoundations
§1.24 (Galois descent and semilinear automorphisms), §1.25 (Galois gerbs, which are the algebraic
Tannakian categories neutralized over a Galois extension, read through §3.3).

**Checks.**

- For `C = Rep_ℝ(G)` and `k' = ℂ`, the descent datum is complex conjugation `V ↦ V̄` on
  `Rep_ℂ(G_ℂ)` (Deligne–Milne, 4.1).
- Descending `Vect_fd(k')` with the trivial datum along `k'/k` Galois gives `Vect_fd(k)`; it admits
  no other datum, since the identity functor of `Vect_fd(k')` has no nontrivial tensor automorphism.
- On `C' = Rep_{k'}(𝔾_m)`, take `β_σ` to be `σ`-conjugation and the isomorphisms `β_{στ} ≅ β_σ β_τ`
  to be the action of `c(σ, τ)` through the central `𝔾_m` (by `c^n` in weight `n`), for a
  2-cocycle `c` of `Γ` in `k'^×`. The descended category is Tannakian over `k`, its weight-one
  objects are the modules over a central simple algebra of class `±[c]`, and it is neutral exactly
  when `[c] = 0` in `Br(k'/k)`.

### 4.4 Super fiber functors and the internal characterizations

A **super fiber functor** on a tensor category `C` over `k` over a nonzero commutative super
`k`-algebra `R` is a `k`-linear exact symmetric monoidal functor from `C` to super `R`-modules,
symmetric for the Koszul sign rule; it is automatically faithful (Deligne 2002, 0.9), and its values
are dualizable, hence finite projective. Call `C` **super-Tannakian** if it admits one. For a
partition `λ`, the Schur functor `S_λ X` is the image of the Young symmetrizer of `λ` on `X^{⊗n}`
(Deligne 2002, 1.4); `Λⁿ X` is the case `λ = (1ⁿ)`, the image of the antisymmetrizer `Σ_σ (−1)^σ σ`,
and `dim Λⁿ X = (dim X choose n)`. An object `X` has **moderate growth** if every `X^{⊗n}` has
finite length and there is `N` with `length(X^{⊗n}) ≤ Nⁿ` for all `n`.

**Characteristic zero.** Let `k` have characteristic zero. Prove Deligne's theorem on tensor
categories: for an object `X` of `C`, being annihilated by some Schur functor is equivalent to
moderate growth, and the objects with these properties are stable under direct sums, tensor
products, duals, extensions and subquotients (Deligne 2002, Proposition 0.5); if every object of
`C` is annihilated by a Schur functor, `C` admits a super fiber functor over a nonzero commutative
super `k`-algebra (Deligne 2002, Proposition 2.1), and, for `k` algebraically closed, a super fiber
functor over `k`, so that `C ≃ Rep(G, ε)` for an affine super group scheme `G` and `ε ∈ G(k)` of
order dividing two acting by parity (Deligne 2002, Théorème 0.6 and 4.6, stated there for
`⊗`-finitely generated `C`; the general case follows by passing to the filtered union of
`⊗`-finitely generated subcategories, a reduction that Deligne mentions after Théorème 0.6 but
does not write out). Deligne states these for `k` algebraically closed; for an arbitrary `k` of
characteristic zero apply them to the
tensor category over an algebraic closure `k̄` obtained as the filtered 2-colimit of the scalar
extensions `C_(k')` of §4.1 over finite subextensions `k'` (separable, so §4.1 makes them tensor
categories), which inherits annihilation by Schur
functors (`i : C → C_(k')` is a tensor functor and every object of `C_(k')` is a quotient of an
object `i(Y)`), and restrict the super fiber functor along `C → C_(k̄)`.

Deduce Deligne's dimension criterion as a corollary (`tannakian_iff_dim_nat` in `Suggested.lean`
for (i) ⇔ (ii)): for `C` a tensor category over `k` of characteristic zero, the following are
equivalent: (i) `C` is Tannakian; (ii) for every object `X`, `dim X` is a nonnegative integer; (iii)
for every `X` there is `n ≥ 0` with `Λⁿ X = 0`. (Deligne 1990, Théorème 7.1 and (7.1.1)–(7.1.2),
p.165.) *Route.* (i) ⇒ (ii): `dim X` is the rank of `ω(X)` (§0.1). (ii) ⇒ (iii): for `d = dim X`,
`Y = Λ^{d+1} X` has dimension `0`; if `Y ≠ 0`, the evaluation `Y^∨ ⊗ Y → 𝟙` is an epimorphism, and
additivity of `dim` on short exact sequences together with (ii) for its kernel gives
`dim(Y^∨ ⊗ Y) ≥ 1`, contradicting `dim(Y^∨ ⊗ Y) = 0`. (iii) ⇒ (i): `Λⁿ` is a Schur functor, so `C`
has a super fiber functor `ω` over some `R ≠ 0`. The ideal generated by the odd part of `R` consists
of nilpotent elements, so it is proper (Deligne 2002, proof of 4.5); reducing modulo it, `R` is
purely even. Then `ω(Λⁿ X) = Λⁿ ω(X) = 0` forces the odd part of `ω(X)` to vanish, since `Λⁿ` of a
super module has the `n`-th symmetric power of its odd part as a direct summand, which is nonzero
for a nonzero finite projective module. So `ω` takes values in purely even modules, where the Koszul
symmetry is the flip: it is a fiber functor over `R`, and `C` is Tannakian (§3.1).

**Characteristic `p`.** Let `k` have characteristic `p > 0`, and call a tensor category over `k`
*pre-Tannakian* when its objects have finite length. Let `Ver_p` be the Verlinde category, the
semisimplification of the finite-dimensional representations of `ℤ/p` over `k` (Coulembier–
Etingof–Ostrik, Introduction), constructed in QuantumGroupsAtRootsOfUnity §9.2 as the
semisimplification of tilting modules for `SL₂` at `q = 1`; `Ver_2 = Vect_k` and `Ver_3` is super
vector spaces. A tensor category is **Frobenius exact** when its Frobenius functor
`Fr : C → C ⊠ Ver_p` (Coulembier–Etingof–Ostrik, §3, with the tensor product of abelian categories
of §2.4) is exact. State as targets the theorems of Coulembier–Etingof–Ostrik: for `k` algebraically
closed and `C` pre-Tannakian, the following are equivalent, and the functor in (1) is then unique
up to isomorphism: (1) `C` admits a symmetric tensor functor to `Ver_p`; (2) `C` is Frobenius exact
and of moderate growth; (3) `C` is Frobenius exact and every object is annihilated by some `Λⁿ`
(Theorem 1.1, proved as Corollary 4.11 and Theorem 7.13); for an arbitrary `k` of characteristic
`p`, a Frobenius exact pre-Tannakian category of moderate growth has a fiber functor to `Ver_p` over
some field extension (Theorem 7.12); and, for arbitrary `k`, `C` is Tannakian exactly when it is
Frobenius exact, of moderate growth and the lax monoidal functor `Fr₊` is monoidal (Theorem 1.2,
proved as Theorem 5.3). The last statement is the characteristic-`p` replacement for the dimension
criterion, which has no direct analogue there: `dim X` lies in `k` and cannot be asked to be a
nonnegative integer.

*Needs:* §§0.1, 2.2, 3.1–3.2, 4.1; the trace and dimension of PivotalSpherical (symmetric case), as
used in MotivesAndAlgebraicCycles §3.5; super vector spaces with the Koszul symmetry as the case
`G = ℤ/2`, `χ(i, j) = (−1)^{ij}` of HopfologicalAlgebra §7.3, extended here to super modules over
commutative super `k`-algebras with their symmetric monoidal structure; QuantumGroupsAtRootsOfUnity
§9.2 for `Ver_p`. Deligne 2002;
Coulembier–Etingof–Ostrik 2023.

**Checks.**

- Super vector spaces with an odd line `L` have `dim L = −1`, so (ii) fails, consistently with §3.1.
  For the same odd line, `Λⁿ L` is a line for every `n` (the antisymmetrizer acts on `L^{⊗n}` as the
  symmetrizer does on an even line), so (iii) fails as well; but `Sym² L = 0`, so `L` is annihilated
  by a Schur functor, has moderate growth (`length(L^{⊗n}) = 1`), and super vector spaces are
  super-Tannakian with the identity super fiber functor.
- For `C = Rep_k(G)` and `V` of dimension `d`, `Λ^{d+1} V = 0`, and `dim V = d`.
- In characteristic two and three, `Ver_2 = Vect_k` and `Ver_3` is super vector spaces, so over an
  algebraically closed field a pre-Tannakian category of moderate growth that is Frobenius exact is
  Tannakian, respectively super-Tannakian: Deligne's characteristic-zero theorem holds verbatim for
  these categories (Coulembier–Etingof–Ostrik, Introduction).
- Neither hypothesis of (2) can be dropped: the categories `Ver_{pⁿ}`, `n ≥ 2`, are pre-Tannakian
  of moderate growth and not Frobenius exact, and ultrafilter constructions give Frobenius exact
  pre-Tannakian categories that are not of moderate growth (Coulembier–Etingof–Ostrik,
  Remark 1.3(1)).

### Dependencies

Layers 0–3; Mathlib (comonadicity, faithfully flat descent of modules); SchemeAndStackFoundations
§§1.1, 1.24–1.25; for §4.4, PivotalSpherical and MotivesAndAlgebraicCycles §3.5 (trace and
dimension), HopfologicalAlgebra §7.3 (super vector spaces) and QuantumGroupsAtRootsOfUnity §9.2
(`Ver_p`).

## Layer 5: first-order deformations

### 5.1 Tensor derivations and the Lie algebra of the fundamental groupoid

For a Tannakian category `C` over `k` and a fiber functor `ω` over `R`, define the tensor
derivations `Der^⊗(ω)` as in §1.4. Prove: `D ↦ 1 + εD` identifies `Der^⊗(ω)` with
`ker(Aut^⊗_{R[ε]}(ω ⊗ R[ε]) → Aut^⊗_R(ω))`, which is the Lie algebra (tangent space at the
identity) of the affine group scheme `Aut^⊗_R(ω)`, with bracket the commutator; for a second fiber
functor `ω₂` over `R` and `u ∈ Isom^⊗_R(ω, ω₂)(R)`, the tangent space of the torsor at `u` is
`u ∘ Der^⊗(ω) = Der^⊗(ω₂) ∘ u`. Through §2.4 define the Lie algebra object `Lie π(C)` in `Ind(C)`
and prove `ω(Lie π(C)) ≅ Der^⊗(ω)`, compatibly with brackets. For the finitely generated comodules
of Layer 1 this specializes to §1.4. (No source states this for fiber functors over a base; the
route through §§1.4 and 2.4 is this roadmap's.)

*Needs:* §§1.4, 2.2–2.4, 3.2.

**Checks.**

- For `C = Rep_k(G)` with the forgetful functor, `Der^⊗(ω) = Lie(G)`; for `G = μ_p` in
  characteristic `p` it is one-dimensional although `G(k) = 1`.
- For `C = Vect_fd(k)`, `Der^⊗(ω) = 0` for every `ω`.

### 5.2 Lifts of fiber functors to dual numbers

For a fiber functor `ω` over `R`, a **first-order lift** is a fiber functor `η` over `R[ε]` with a
tensor isomorphism `η ⊗_{R[ε]} R ≅ ω`; `ω ⊗_R R[ε]` is the trivial lift. Prove that
`η ↦ Isom^⊗_{R[ε]}(ω ⊗ R[ε], η)` is an equivalence from first-order lifts to
`Aut^⊗_R(ω)_{R[ε]}`-torsors over `R[ε]` with a trivialization over `R`; that the automorphism group
of the trivial lift is `Der^⊗(ω)` (§5.1); and that when `Aut^⊗_R(ω)` is smooth over `R` every
first-order lift is isomorphic to the trivial one, since a smooth torsor has a section lifting a
given section over `R` (Mathlib `Algebra.FormallySmooth` for the square-zero extension
`R[ε] → R`). (No source states this for fiber functors; the route through the `Isom` torsors of
§2.3 is this roadmap's.)

*Needs:* §§2.3, 3.2, 5.1; SchemeAndStackFoundations §§1.15, 2.3; Mathlib `Algebra.FormallySmooth`,
`Algebra.Smooth`.

**Checks.**

- For `G = μ_p` over `𝔽_p` and `C = Rep(G)` (`ℤ/p`-graded vector spaces), the pointed torsors over
  `𝔽_p[ε]` trivial over `𝔽_p` are classified by the units `1 + aε` modulo `p`-th powers, a group
  isomorphic to `𝔽_p`; so nontrivial lifts of the forgetful functor exist although `G` is finite.
- For `G` smooth (for example `GL_n`, or any affine algebraic group in characteristic zero) all
  lifts are trivial.

### 5.3 First-order deformations of the group

For a first-order lift `η` of `ω`, prove that `Aut^⊗_{R[ε]}(η)` is an affine group scheme over
`R[ε]`, flat over `R[ε]`, whose reduction is `Aut^⊗_R(ω)`, so it is a first-order deformation of
`Aut^⊗_R(ω)`; that it is the inner twist of `Aut^⊗_R(ω)_{R[ε]}` by the pointed torsor of §5.2; that
it is isomorphic to the constant deformation when the torsor is trivial; and that it is the constant
deformation for commutative `Aut^⊗_R(ω)`, for every lift. Prove the analogous statement for the
groupoids `Aut^⊗_k(η)` acting on `Spec R[ε]`. (No source states this for fiber functors; the
route through the torsor of §5.2 and the inner twists of MotivesAndAlgebraicCycles §6.8 is this
roadmap's.)

*Needs:* §§2.2–2.3, 5.2; MotivesAndAlgebraicCycles §6.8 for inner twists by torsors.

**Checks.**

- In the `μ_p` example of §5.2, the nontrivial lifts have `Aut^⊗(η) ≅ μ_{p, 𝔽_p[ε]}`, since `μ_p` is
  commutative.
- For the trivial lift `ω ⊗ R[ε]`, the deformation is `Aut^⊗_R(ω) ×_R R[ε]`.

### Dependencies

Layers 1–3; Mathlib (formal smoothness, dual numbers); SchemeAndStackFoundations §§1.15, 2.3;
MotivesAndAlgebraicCycles §6.8.

## Layer 6: elementary rational and proalgebraic representation comparisons

### 6.1 Rational actions and native comodules, with both size conventions

For a field `k` and a commutative coordinate Hopf algebra `H`, put
`G_H(A) = Hom_k-alg(H,A)` with its convolution group. Consume the native
`TauCeti.PointRepresentationCat k H`: its objects are natural actions of
all algebra-valued points on scalar extensions and its morphisms
intertwine every such action. The category and dictionary are supplied by
`TauCeti.pointRepresentationCategoryEquivalence` in
`TauCeti/Algebra/AlgebraicGroup/Representation/Comodule/Equivalence.lean`,
over any commutative base ring, with no flatness or finiteness assumption.
ReductiveGroups Layer 1 consumes this equivalence and owns its further
known-group comparisons; no second point-action category is constructed here.
In `Suggested.lean`, `RationalRep` and `FiniteRationalRep` name the native
`TauCeti.PointRepresentationCat k H` and `TauCeti.FGPointRepresentationCat k H`,
respectively.

Use the native convention `A⊗_k V`, whose coaction formula is
`ρ_A(g)(a⊗v)=Σa g(v₁)⊗v₀` for `δ(v)=Σv₀⊗v₁`.
The formula in `V⊗_k A` is transported through the tensor-factor swap.
The native universal-point construction supplies the counit,
coassociativity, naturality, inverse action and Hom dictionary.
Actions on `G_H(k)` alone are insufficient. The source for this dictionary
is Milne, *Basic Theory of Affine Group Schemes*, Chapter VIII, §§2, 4, 6,
and *Algebraic Groups* (2017), Chapter 4(a), Remark 4.1, as cited by the
pinned files; EGNO Example 2.3.5 (p.27) names the example categories.

Build the all-comodule monoidal category on the native carrier and its
diagonal tensor: `δ(v⊗w)=Σ(v₀⊗w₀)⊗v₁w₁`. The unit is `k` with
coaction `a↦a⊗1`. Reuse the existing tensor/coaction and finite-comodule
coherence APIs, supplying the all-object bundled instances and forgetful
comparisons when needed. Prove that the dictionary is strong symmetric
monoidal, with its actual tensorator/unit and associator formulas. It is
commutativity of the coordinate algebra, not cocommutativity of its
coproduct or commutativity of the group, that makes the usual flip a
comodule braiding. The all-object category is abelian with exact
forgetful functor as in the native comodule library; it is not declared
rigid or finite.

Consume `TauCeti.fgPointRepresentationCategoryEquivalence` for the
finite-dimensional restriction, between `TauCeti.FGPointRepresentationCat k H`
and `TauCeti.FGComoduleCat k H`. The pinned neighbouring `Comodule/Monoidal.lean`
supplies its symmetric monoidal equivalence and field rigidity;
`Comodule/TensorProduct.lean` supplies
`TauCeti.HopfAlgebra.PointRepresentation.ofComodule_tensor`, and `Comodule/Dual.lean`
supplies the contragredient action, evaluation and coevaluation comparisons.
The action on the dual is the transpose of `ρ(g⁻¹)`. These native formulas
and the faithful exact forgetful functor fix the finite comparison conventions.
The all/finite inclusion and filtered-union comparison use §1.1 and
ReductiveGroups Layer 1. The all-object monoidal structure and monoidal
equivalence require the separate construction described above; finite rigidity
does not supply them.

For `G_m`, compare with the integer-weight description in the Check of
§1.1. For `G_a` in characteristic zero, prove that a finite-dimensional
rational representation is `exp(tN)` for a nilpotent `N`; arbitrary
endomorphisms give representations of its one-dimensional Lie algebra,
but do not all integrate to rational `G_a` representations. Establish the
tensor generator `N⊗id+id⊗N` and unit generator `0` in this comparison.
(Milne, *Basic Theory of Affine Group Schemes*, VIII, Example 2.1, p.113.)

*Needs:* §1.1; ReductiveGroups Layer 1; Tau Ceti `PointRepresentationCat`,
`pointRepresentationCategoryEquivalence`, `FGPointRepresentationCat`,
`fgPointRepresentationCategoryEquivalence`, the right-comodule
tensor and finite monoidal APIs, scalar extension and
`HopfAlgebra.pointsFunctor`; Mathlib `FGModuleCat`, module tensor,
linear maps, polynomial identities and finite-dimensional duals.

**Checks.**

- For `N²=0`, `ρ(t)=id+tN` and
  `ρ(s)ρ(t)=ρ(s+t)`. Over `ℚ(i)`, the abstract additive-group action
  `ρ(z)=[[1,conj(z)],[0,1]]` is not rational over `ℚ(i)`: a regular
  additive polynomial in characteristic zero is `ct`, whereas its values
  at `1` and `i` would require both `c=1` and `ci=−i`. Prove the
  additive-polynomial assertion used by this negative comparison. The
  trivial coordinate Hopf algebra gives all vector spaces in the all-size
  category and finite-dimensional vector spaces in the finite-size category.

### 6.2 Inverse affine groups, finite-stage descent and jet groups

For a small **nonempty directed preorder** and a compatible directed
system of commutative coordinate Hopf algebras `H_i` with bialgebra maps
`H_i→H_j`, consume `DirectLimit.instHopfAlgebra` from
`TauCeti/Algebra/HopfAlgebra/DirectLimit.lean` for the Hopf colimit `H`.
Prove the new group comparison `G_H(A)≅lim_i G_{H_i}(A)` naturally in `A`.
Finite-type stages define the proalgebraic example; finite type of an
algebra is not finite dimension as a vector space.

Consume the native finite-stage descent in
`TauCeti/Algebra/Coalgebra/Comodule/DirectLimit.lean`:
`TauCeti.Comodule.exists_comoduleFactor_ofCoalgHom` requires a nonempty
index and a finitely presented underlying module;
`TauCeti.Comodule.exists_lTensor_comp_coact_eq_of_factor` identifies two
choices at an eventual stage, using finite generation;
`TauCeti.Comodule.Hom.exists_map_lTensor_comp_coact_eq` descends an
intertwiner whose source is finitely generated, after both objects have
been descended. Over a field finite dimension supplies these finiteness
premises. Transition maps need not be injective. These native identities
supply the finite-stage coaction and intertwiner comparisons.

Build the comparison category with objects `(i,V_i)` and Hom represented at common upper
stages modulo eventual equality; define identity, composition, tensor
and unit and prove their independence/coherence. Its functor to finite
`H`-comodules is a k-linear strong monoidal equivalence. Use native
corestriction on comodules for the transition functors. Prove that
injective coordinate transitions give fully faithful transition
functors, retaining that hypothesis. General transitions are not
assumed injective or fully faithful. Arbitrary-dimensional rational
representations need not descend to one stage; compare them instead
with the filtered union of their finite-dimensional subcomodules.

For a finite-type affine group `G`, consume the jet group functor
`J_nG(A)=G(A[t]/(t^(n+1)))` from JetSchemesAndArcSpaces:
§1.1 supplies its coordinate algebra, presentation and universal property;
§1.4 supplies truncations and constant jets; §1.5 supplies the arc algebra
and power-series points; §3.2 supplies formally smooth truncations;
§§5.1–5.2 supply represented jet groups and exactness of truncation on
points for smooth groups. Apply the stage-wise representation comparison
to `A↦G(A[[t]])`, with its actual action and pullback comparisons.
Surjectivity of truncation on arbitrary `A`-points requires formal
smoothness of the coordinate algebra; it is not claimed for arbitrary
affine groups. Jet construction, presentation independence, constant jets
and truncation lifting remain owned by that supplier.

*Needs:* §6.1; §1.1; JetSchemesAndArcSpaces §§1.1, 1.4–1.5, 3.2, 5.1–5.2;
Tau Ceti Hopf colimits, comodule finite-stage descent and finite-comodule corestriction;
Mathlib commutative-algebra filtered colimits,
tensor/colimit comparisons, multivariate polynomial quotients, finite
presentation, power series and `Algebra.FormallySmooth`.

**Checks.**

- For `α₂` over `F₂`, `t∈α₂(F₂[t]/t²)` has no lift to
  `α₂(F₂[t]/t³)`: every `t+a t²` squares to the nonzero `t²`.
  In coefficient coordinates the transition from order 1 to order 2
  kills the nonzero square of the degree-one coefficient, so it need not
  be injective. In contrast, a finite-dimensional comodule over the
  colimit uses finitely many coefficients and equations and therefore
  descends after a sufficiently large stage. Eventual-stage descent
  and surjectivity of group points at a fixed stage are distinct claims.

### 6.3 Finite-dimensional local systems and the stalk tensor comparison

For a topological space `X` and a field `k`, use sheaves of `k`-modules
on the open-cover site of `X`. A finite-dimensional local system is
locally isomorphic to the sheafification of a constant presheaf with
value a finite-dimensional vector space. Use native
`CategoryTheory.Sheaf.IsLocallyConstantIn` with the property `Module.Finite k` and
its actual full subcategory, retaining all sheaf morphisms. Finiteness
is local: ranks may vary on disconnected components, with no uniform
rank bound over infinitely many components. Do not use a discrete
category of stalks or replace the constant sheaf by the raw constant
presheaf.
In `Suggested.lean`, `finiteLocalSystemProperty` is this property on native
sheaves, and `FiniteLocalSystems` is its full subcategory; here the site is
`Opens X` with `Opens.grothendieckTopology X`.

Construct the strong symmetric monoidal full-subcategory inclusion
with tensor the sheafification of the pointwise tensor over `k` and
unit the constant sheaf `k`. Reuse `constantSheafTensorIso` and
`CategoryTheory.Sheaf.IsLocallyConstantIn.tensor` for closure. Supply the native
sheafification and restriction-to-slices instances for this open-cover
site: the sheafification class is monoidal, equals locally bijective
maps on the site and its slices, and the needed sheafification and
cokernel preservation on each slice hold. These are proof obligations,
not unconditional claims about every Grothendieck site.

Use the native finite-type kernel/cokernel closure to obtain the
abelian, k-linear category and exact inclusion into sheaves. Give the
local matrix description of sheaf morphisms, the simultaneous
trivializations used for kernels/cokernels and the finite-dimensional
stalk comparisons. Construct the dual by finite local duals, gluing
with inverse-transpose transition matrices; give its actual sheaf,
evaluation, coevaluation and bidual maps. Prove independence of local
bases and charts. The category is rigid and tensoring is exact, by the
stalk/local-vector-space comparisons. The sheaf dual here is not
declared to be an arbitrary sectionwise Hom presheaf.

For every `x∈X`, prove that taking the stalk is an exact k-linear
strong symmetric monoidal functor to finite-dimensional vectors,
with the tensor and unit maps induced by germ representatives. When
`X` is connected and nonempty, prove that this one stalk is faithful
(`stalk_faithful` in Suggested.lean; EGNO Example 5.1.4, p.91),
identifies unit endomorphisms with `k`, detects subobjects and gives
finite length and finite-dimensional Hom. This gives the neutral
Tannakian example after comparison with the chosen Tannakian axioms,
not a finite tensor category or a semisimplicity theorem. For arbitrary
`X`, use the family of all stalks as jointly faithful; one chosen stalk
need not be faithful, and the unit need not be simple. No local
path-connectedness or semilocal simple-connectedness is assumed for
the sheaf/tensor/stalk construction. A monodromy-classification
equivalence requires its own topology hypotheses and is not supplied
by this target.

*Needs:* Tau Ceti `CategoryTheory/Sites/LocallyConstant/Basic`,
`LocallyConstant/Tensor`, `LocallyConstant/Module` and their actual
slice/sheafification comparisons; Mathlib sheaves, the topological
open-cover site, constant sheaves, stalks, sheafification-compatible
tensor, finite-dimensional duals and abelian full subcategories.

**Checks.**

- A discrete two-point space gives a pair of finite-dimensional
  vector spaces with componentwise tensor. Evaluation at the first point
  misses a nonzero map supported at the second; the unit has a proper
  summand. On a connected contractible open interval, compare with
  finite-dimensional vectors. On the circle over `ℚ`, construct the
  rank-one local systems with scalar monodromy `λ∈ℚˣ` and the rank-two
  unipotent example by explicit local gluing. The former give infinitely
  many simples, the latter a nonsplit extension of the unit by itself.
  These examples distinguish finite-dimensional local systems from
  finite tensor categories and semisimple categories. The smooth flat-
  bundle/monodromy dictionary and Kähler deformation remain separate
  suppliers, not hypotheses used for general `X`.

## Scope and ownership

This roadmap owns: fiber functors on tensor categories over commutative `k`-algebras and over
`k`-schemes, their `Isom` functors and the fpqc stack `FIB(C)` (Layer 0); reconstruction of the
points of a flat affine group scheme over a Noetherian ring from finitely generated or finite
projective comodules, the resolution property, the torsor dictionary for such groups over a base,
and tensor derivations of known groups (Layer 1); groupoids acting on affine schemes as Hopf
algebroids, their representation categories, Deligne's reconstruction theorem (derived from the
nonsymmetric reconstruction over a base, with faithful flatness over an arbitrary field) with its
converse, disjoint sums, fpqc local isomorphism of fiber functors, and the fundamental group `π(C)`
(Layer 2); non-neutral Tannakian categories, the affine gerbe of fiber functors, representations of
gerbes, the classification of Tannakian categories by affine gerbes, algebraic Tannakian
categories and their neutralization over finite extensions (Layer 3); modules in a tensor
category, scalar extension, faithfully flat descent of representation categories, the stack
`R ↦ C_R`, finite and Galois descent of Tannakian categories, super fiber functors and Deligne's
theorem on tensor categories of moderate growth, Deligne's dimension criterion as its corollary, and
the Coulembier–Etingof–Ostrik theorems in characteristic `p` (Layer 4); tensor derivations and Lie
algebras of fundamental groups and groupoids, first-order lifts of fiber functors and first-order
deformations of the group (Layer 5); the elementary all/finite rational
all-object monoidal extension of the native representation dictionary,
inverse-coordinate-Hopf and stage-wise comparison categories, their
formal-power-series application and the
finite-dimensional local-system tensor/stalk comparison (Layer 6).
Layer 6 consumes the known-group comodule floor, without making earlier
reconstruction/descent/deformation targets wait for these examples.

It does not own:

- **Neutral reconstruction over a field.** MotivesAndAlgebraicCycles §§6.1–6.3 owns neutral fiber
  data, the reconstruction of `G_ω`, generation, finite type and Proposition 2.21; §6.8 owns
  torsors of tensor isomorphisms between fiber functors on a neutral category and inner twists. This
  roadmap derives its base-ring and non-neutral statements from these and states that they
  specialize to them.
- **Nonsymmetric reconstruction and reconstruction over a base.** NonsymmetricTannakaReconstruction
  owns coend corings, bialgebroids and Hopf algebroids of fiber functors over a base algebra with no
  symmetry hypothesis (its §§1.0 and 2.0), the representability of tensor isomorphisms over a
  commutative base, faithful flatness over a perfect field (Bruguières), coend bialgebras and Hopf
  algebras over `k`, braided and graded versions and bi-Galois objects. §2.2 here specializes its
  §§1.0 and 2.0 to symmetric fiber functors.
- **Semisimplification and `Ver_p`.** QuantumGroupsAtRootsOfUnity §9.2 owns the semisimplification
  of tilting modules and the Verlinde categories; §4.4 uses `Ver_p`.
- **Gerbes and bands.** AlgebraicModuliForArithmeticGeometry Layer 4 owns gerbes on a site, bands,
  band-preserving equivalences, Isom torsors of objects and the `H²` classification; §3.3 applies it
  to `(Aff_k, fpqc)`.
- **Descent, groupoids, torsors and Galois gerbs.** SchemeAndStackFoundations §1.1 owns fpqc descent
  of quasi-coherent modules, §1.14 groupoids, §§1.15–1.16 and 2.3 torsors and contracted products,
  §§1.24–1.25 Galois descent and Galois gerbs.
- **Known affine group schemes over a field.** ReductiveGroups Layers 0–1 and 3 and Tau Ceti's
  comodule and Tannaka libraries own the commutative Hopf algebra and comodule dictionary over a
  field and its tensor-automorphism comparison; Tau Ceti owns the tangent kernel at the identity and
  its Lie bracket. Layer 1 extends the comparison to Noetherian bases.
- **Torsor dictionaries over specific integral bases.** RelativeFarguesFontaine §7.0 (over `O_E`)
  and VectorBundlesAndIsocrystals Layer 6 (over `ℤ_p`) own their scheme and adic torsor
  comparisons; the scheme-theoretic part is an instance of §1.3.
- **Polarizations, gradings and Tate triples** of Deligne–Milne §§4–5 are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

`CategoryTheory.MonoidalCategory`, `SymmetricCategory`, `RigidCategory`, `MonoidalPreadditive`,
`MonoidalLinear`, `Abelian`, `Linear`, `Functor.Braided`, `NatTrans.IsMonoidal`, `Adjunction`,
`Comonad.comonadicOfHasPreservesFSplitEqualizersOfReflectsIsomorphisms`
(`Mathlib/CategoryTheory/Monad/Comonadicity.lean`), `comonadicExtendScalars`
(`Mathlib/Algebra/Category/ModuleCat/Descent.lean`), `Pseudofunctor.IsStack`,
`AlgebraicGeometry.Scheme.fpqcTopology`, `ModuleCat`, `Module.Projective`, `Module.Finite`,
`ModuleCat.extendScalars` with its monoidal structure, `Module.Flat`, `Module.FaithfullyFlat`,
`IsNoetherianRing`, `IsDedekindDomain`, `HopfAlgebra`,
`DualNumber`, `TrivSqZeroExt.fstHom`, `Derivation`, `Algebra.FormallySmooth`, `Algebra.Smooth`.

### From Tau Ceti

For §6.3, the actual local-constancy predicate and its slice
trivializations are in
`TauCeti/CategoryTheory/Sites/LocallyConstant/Basic.lean`.
`constantSheafTensorIso`, `CategoryTheory.Sheaf.overTensorIsoOfIso` and
`CategoryTheory.Sheaf.IsLocallyConstantIn.tensor` are in `LocallyConstant/Tensor.lean`;
`CategoryTheory.Sheaf.locallyConstantMapSieve` and the finite-type
`CategoryTheory.Sheaf.IsLocallyConstantIn.kernel`/
`CategoryTheory.Sheaf.IsLocallyConstantIn.cokernel` results are in
`LocallyConstant/Module.lean`. The kernel uses a Noetherian coefficient
ring and sheafification; the cokernel uses slice preservation of
parallel-pair colimits. §6.3 discharges these native hypotheses over
the open-cover site with field coefficients before using them.

For §6.1, consume `TauCeti.PointRepresentationCat`,
`TauCeti.pointRepresentationCategoryEquivalence`, the finite restriction
`TauCeti.fgPointRepresentationCategoryEquivalence` and its symmetric monoidal
and rigid structures in `Algebra/AlgebraicGroup/Representation/Comodule/`.
The tensor and dual files provide the diagonal and contragredient formulas.
The native `TauCeti.ComoduleCat` abelian/exact-forgetful structure is in
`Algebra/Coalgebra/Comodule/Abelian.lean`. Section §6.1 constructs the all-object
bundled monoidal structure and monoidal form of the all-object equivalence;
finite monoidal instances do not imply them. ReductiveGroups Layer 1 owns
further known-group dictionary comparisons.

For §6.2, consume `DirectLimit.instHopfAlgebra` in
`Algebra/HopfAlgebra/DirectLimit.lean`, and
`TauCeti.Comodule.exists_comoduleFactor_ofCoalgHom`,
`TauCeti.Comodule.exists_lTensor_comp_coact_eq_of_factor`,
`TauCeti.Comodule.Hom.exists_map_lTensor_comp_coact_eq` in
`Algebra/Coalgebra/Comodule/DirectLimit.lean`, with their precise finiteness
and nonempty-index premises. The transition functor is
`TauCeti.FGComoduleCat.corestrict` in
`Algebra/Coalgebra/Comodule/Finite/Corestrict/Basic.lean`.
JetSchemesAndArcSpaces §§1.1, 1.4–1.5, 3.2 and 5.1–5.2 supplies jet/arc
algebras, truncations, constant jets, formal smoothness and jet groups.
The stage-wise category equivalence and its power-series application remain
new targets here; the native descent theorems and jet objects do not.

`CategoryTheory.Functor.mapExactPairing`, `CategoryTheory.Functor.mapExactPairing_evaluation`,
`CategoryTheory.Functor.mapExactPairing_coevaluation` and `CategoryTheory.Functor.mapRightDualIso`
(`TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`), used in §0.1;
`TauCeti.FGComoduleCat` with its abelian, monoidal, rigid and symmetric structures
(`TauCeti/Algebra/Coalgebra/Comodule/Finite/`),
`TauCeti.FGComoduleCat.scalarExtensionMonoidalFunctor`; `TauCeti.Comodule.baseChange` and
`TauCeti.Comodule.Hom.baseChange` (`TauCeti/Algebra/Coalgebra/Comodule/BaseChange.lean`), used in
§4.2; `TauCeti.Tannaka.tensorAutFunctor`, `TauCeti.Tannaka.tensorAutMapValueHom`,
`TauCeti.Tannaka.fgPointTensorIsoEquiv`, `TauCeti.Tannaka.pointsFunctorIsoTensorAutFunctor`,
`TauCeti.Tannaka.fgPointTensorIsoHom_injective`
(`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/`); `TauCeti.Bialgebra.CounitAlgebra`,
`TauCeti.tangentKer`, `TauCeti.derivationMulEquivTangentKer`,
`TauCeti.derivationLinearEquivTangentKer` (`TauCeti/Algebra/AlgebraicGroup/Tangent/Basic.lean`) and
the Lie algebra structure on derivations at the identity
(`TauCeti/Algebra/AlgebraicGroup/Tangent/Lie/Basic.lean`).

### From MotivesAndAlgebraicCycles

§3.5 (categorical rank and the symmetric trace), §3.6 (Tannakian terminology in characteristic
zero), §6.1 (neutral fiber data), §6.2 (`neutralTannakian_recognition`), §6.3 (finite type and
tensor generators), §6.8 (torsors of tensor isomorphisms, inner twists).

### From AlgebraicModuliForArithmeticGeometry

§3.1 (descent of finite presentation and finite local freeness), §4.1 (`IsGerbe`), §4.2 (bandings),
§4.6 (descended bands), §4.9 (Isom torsors), §4.12 (object descent), §4.20 (the `H²` classification
of banded gerbes).

### From SchemeAndStackFoundations

§1.1 (`qcoh_fpqc_descent`), §1.14 (groupoids), §1.15 and §2.3 (torsors and their classes), §1.16
(contracted products), §1.24 (Galois descent), §1.25 (Galois gerbs).

### From PivotalSpherical

The symmetric case of Layer 7 and Layers 1–2 (trace and dimension in a rigid symmetric category),
for §4.4.

### From NonsymmetricTannakaReconstruction

- Conventions: corings, coalgebroids, bialgebroids and Hopf algebroids over a base algebra (Hai
  2008, §§1.1–1.2 and 1.6–1.8); used in §2.1.
- §1.0: coring reconstruction over a base algebra `R` (Hai 2008, Theorem 2.1.2) and the universal
  property of `Coend_R(ω)`; §2.0: the bialgebroid and Hopf algebroid structure and the monoidal
  equivalence (Hai 2008, Theorem 2.2.4, Corollary 2.2.5, Theorem 2.2.6), and over a commutative
  base `B` the representability of monoidal transformations between the two pullbacks of `ω` by
  `B ⊗_k B`-algebra maps from the coend, the commutativity of the coend of a braided fiber functor,
  and faithful flatness over `B ⊗_k B` for `k` perfect (Bruguières 1994). Used in §2.2.

### From HopfologicalAlgebra

§7.3: the bicharacter-braided category of graded vector spaces, whose case `G = ℤ/2`,
`χ(i, j) = (−1)^{ij}` is super vector spaces with the Koszul symmetry; used in §4.4.

### From QuantumGroupsAtRootsOfUnity

§9.2: the semisimplification of tilting modules, which for `SL₂` at `q = 1` in characteristic `p`
is the Verlinde category `Ver_p`; used in §4.4.

## References

- P. Deligne, *Catégories tannakiennes*, in The Grothendieck Festschrift, Vol. II, Progr. Math. 87,
  Birkhäuser, 1990, pp.111–195.
  [Author scan](https://publications.ias.edu/sites/default/files/60_categoriestanna.pdf). §1 (1.6,
  1.9–1.16, pp.113–118), 2.5 (p.122), 2.10 (p.124), 2.13 (p.125), (3.2.1) and 3.4–3.6
  (pp.129–131), 3.11, §§4–6, Théorème 7.1 (p.165), §8 (8.11–8.13, p.181).
- P. Deligne and J. S. Milne,
  [*Tannakian categories*](https://www.jmilne.org/math/xnotes/tc2018.pdf), revised version of LNM
  900 (1982), dated November 4, 2018. Propositions 1.9, 1.13, 1.16; Theorem 3.2 and Remark 3.3,
  pp.30–31; Example 3.6, p.32; Definition 3.7, Example 3.8, Theorem 3.9, Remark 3.10, p.33;
  Proposition 3.11, Remark 3.12, p.34; 3.13–3.15, pp.35–36; Appendix, p.70.
- N. Saavedra Rivano, *Catégories Tannakiennes*, Lecture Notes in Math. 265, Springer, 1972.
  Chapter III, 1.2 (Galois descent) and 3.2.5 (algebraic gerbes), as cited by Deligne–Milne 3.13 and
  3.14.
- J.-P. Serre, *Groupe de Grothendieck des schémas en groupes réductifs déployés*, Publ. Math.
  IHÉS 34 (1968), pp.37–52. [Numdam](http://www.numdam.org/item?id=PMIHES_1968__34__37_0). §1.5,
  pp.39–40; §2.2, Proposition 3, p.41.
- P. Scholze and J. Weinstein, [*Berkeley lectures on p-adic
  geometry*](https://www.math.uni-bonn.de/people/scholze/Berkeley.pdf), Annals of Math. Studies
  207, 2020. Theorem 19.5.1 (Appendix to Lecture 19).
- M. Broshi, *G-torsors over a Dedekind scheme*, J. Pure Appl. Algebra 217 (2013).
- P. Deligne,
  [*Catégories tensorielles*](https://publications.ias.edu/sites/default/files/Tensorielles.pdf),
  Moscow Math. J. 2 (2002), no. 2, 227–248. 0.5–0.6, 0.9, 1.4, Proposition 2.1, 4.5–4.6.
- K. Coulembier, P. Etingof and V. Ostrik, *On Frobenius exact symmetric tensor categories*, Ann. of
  Math. 197 (2023), no. 3, 1235–1279, arXiv:2107.02372. Theorem 1.1, Remark 1.3, §§2.4 and 3,
  Corollary 4.11, Theorems 1.2 and 5.3, Theorems 7.12–7.13 (numbering of arXiv version 2).
- A. Bruguières, *Théorie tannakienne non commutative*, Comm. Algebra 22 (1994), 5817–5860.
- Phùng Hồ Hải, *Tannaka–Krein duality for Hopf algebroids*, Israel J. Math. 167 (2008), 193–225,
  arXiv:math/0206113. §§1.1–1.2, 1.6–1.8; Theorems 2.1.2, 2.2.4, 2.2.6 and Corollary 2.2.5.
- J. S. Milne, [*Basic Theory of Affine Group Schemes*](https://www.jmilne.org/math/CourseNotes/AGS.pdf),
  VIII, Proposition 6.1 (pp.118–120), for the universal-point representation/comodule
  dictionary; VIII, Example 2.1 (p.113), for the characteristic-zero additive-group
  nilpotent-generator comparison.
- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015, Example 2.3.5 (p.27): the all/finite algebraic representation
  categories and the proalgebraic formal-power-series example. This example
  names the categories; the dictionary and descent statements are supplied
  by the pinned files and the Milne references above, not by this locator.
- [EGNO] Example 2.3.13 (p.29) names finite-dimensional local systems;
  Example 5.1.4 (p.91) supplies the connected-space fiber functor statement.
  The general monodromy equivalence requires local path-connectedness and
  semilocal simple-connectedness; Hausdorffness alone is insufficient. See also
  SGA 4, Exposé IX, §2 and the Stacks Project, Section 59.64, for the
  site-level locally constant sheaf suppliers used in §6.3.
