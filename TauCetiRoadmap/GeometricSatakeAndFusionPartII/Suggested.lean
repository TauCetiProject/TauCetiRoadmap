module

public import Mathlib.AlgebraicGeometry.Morphisms.Flat
public import Mathlib.RingTheory.DiscreteValuationRing.Basic
public import TauCeti.AlgebraicGeometry.LocalModel.StandardChain.Basic

/-!
# Geometric Satake and fusion, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap and is not exhaustive. It states the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti whenever every carrier in a
statement exists at the pins or is a simple definition on native objects. One headline is
statable at the pins and is stated below: the flatness of the standard `GL` lattice-chain
incidence model of §2.5, on Tau Ceti's `TauCeti.AlgebraicGeometry.standardChainScheme`, the
transition scheme (`TauCeti.AlgebraicGeometry.transitionScheme`) of a standard periodic lattice
chain in a finite product of Grassmannian schemes. Mathlib and Tau Ceti carry no affine
Grassmannian or affine flag variety as an ind-scheme, no Witt-vector or twisted loop group, no
parahoric group scheme, no affine Schubert variety, no symplectic lattice-chain incidence model,
no v-sheaf or kimberlite, and no nearby-cycle functor at the pins; every other headline below
mentions at least one of them. Tau Ceti's loop groups are the equal-characteristic
ones of an affine group over a ring (`TauCeti.HopfAlgebra.loopGroup`,
`TauCeti.HopfAlgebra.positiveLoopGroup`, their polynomial versions and the ind-affine presentation
by pole-bounded pieces), with presheaves of left cosets (`TauCeti.CategoryTheory.cosetPresheaf`)
and no representability of these quotients. Tau Ceti's
`Module.Grassmannian.scheme` represents the Grassmannian of a module over an affine base; the
incidence models are closed subschemes of finite products of these schemes.

The headline theorems and the carriers each lacks:

* Normality, reduced admissible special fibre and adjoint/derived-isogeny comparison of the
  polynomial Schubert-bound closures (Layer 1, §§1.2–1.4): polynomial Beilinson–Drinfeld
  Grassmannians, their schematic Schubert closures and the companion twisted affine flags.
* The auxiliary prime-to-`p` Hodge cover (§1.5): local cocharacter data, reflex fields and
  parahoric levels on the reductive-group carriers.
* Flatness of the standard `GSp` lattice-chain incidence model, and the identification of the
  standard `GL` and `GSp` models with the flat closures of their generic diagonals (§2.5): the
  `GSp` incidence subscheme cut out by the annihilator conditions between dual lattices, and the
  diagonal morphism from the Grassmannian over the fraction field to the `GL` incidence scheme.
  The flatness of the `GL` model is stated below.
* Closed polynomial Hodge, Weyl-lattice, restriction-of-scalars and tame symplectic model
  embeddings and the period-total embedding (§§2.1–2.4, 2.6–2.7): the polynomial local models and
  the symplectic lattice-chain incidence models.
* The canonical local model in the classical abelian-type range, normalization of integral Hodge
  images and good embeddings cut out by descent endomorphisms (§§3.1–3.3): integral local-model
  v-sheaves and their scheme comparison morphisms.
* General minuscule weakly normal representability and its smooth open of maximal orbits
  (§§3.6–3.7): those v-sheaves, kimberlites and the specialization-triple comparison.
* Root and Cartan tangent equalities for the Finkelberg–Mirković bound and curve-spanning of
  affine Schubert and reductive Weil-restriction special-fibre tangent spaces (§§4.7–4.11):
  algebraic affine Schubert schemes, their representation-bound subschemes and the derivative of
  a pointed formal curve on the Zariski tangent space.
* Same-residue-field Schubert curves (§5.5): companion partial affine flags, their valued-root
  orbit strata and the local-model comparison.
* EL/PEL chain torsors, the de Rham kernel comparison and the EL and unitary Drinfeld local-model
  isomorphisms (§§6.2, 6.4–6.6): integral polarized lattice-chain moduli, the represented
  determinant and Eisenstein models, integral modification v-sheaves and their diamond comparison.
* Connected geometric tubes for every dominant bound and normality with geometrically reduced
  special fibre of every minuscule local model (§§7.5–7.6): local-model kimberlites, geometric
  tubes, nearby-cycle sheaf categories and the weakly normal scheme representative.
* Good embeddings for acceptable Hodge data and the admissible lattice-membership criterion
  (§§7.7–7.8): integral Hodge models, their map to a represented Grassmannian and the admissible
  locus with its stratum comparison.
* Splitting-field inertia in the tame polynomial range, and centrality and the
  Satake-parameter characterization of the local-model test function for every reductive group,
  parahoric level and dominant bound (§§8.1–8.4): local-model nearby cycles of the intersection
  complex, central sheaves and parahoric Satake-parameter central functions.

The nondegeneracy of the trace symplectic form on a finite separable restriction of scalars
(§2.8) is statable with `Algebra.trace`, but it is a supporting lemma on linear-algebra data
rather than a headline, so it stays in the README as a target with its Checks.
-/

public section

universe u

namespace TauCetiRoadmap.GeometricSatakeAndFusionPartII

/-- **Flatness of the standard `GL` lattice-chain incidence model** (§2.5). Let `O` be a complete
discrete valuation ring with perfect residue field, whatever the characteristics of `O` and of its
residue field (the ring of integers of a finite extension of `ℚ_p` is the case of the roadmap's
conventions), and let `π` be a uniformizer. For a strictly increasing `a : Fin r → Fin h` with
`r ≥ 1`, the standard periodic lattice chain `Λ_(a 0) ⊋ ⋯ ⊋ Λ_(a (r-1)) ⊋ π Λ_(a 0)` in `O^h`
and every quotient rank `q` (subspaces of rank `d = h - q` when `q ≤ h`; for `q > h` the scheme is
empty), the incidence scheme `TauCeti.AlgebraicGeometry.standardChainScheme O π q a` is flat over
`O` (Görtz, Theorem 4.5.3 and Corollary 4.5.4). -/
theorem flat_standardChainScheme_hom {O : Type u} [CommRing O] [IsDomain O]
    [IsDiscreteValuationRing O] [IsAdicComplete (IsLocalRing.maximalIdeal O) O]
    [PerfectField (IsLocalRing.ResidueField O)] {π : O} (hπ : Irreducible π) {h r : ℕ} [NeZero r]
    {q : ℕ} {a : Fin r → Fin h} (ha : StrictMono a) :
    AlgebraicGeometry.Flat (TauCeti.AlgebraicGeometry.standardChainScheme O π q a).hom := by
  sorry

end TauCetiRoadmap.GeometricSatakeAndFusionPartII
