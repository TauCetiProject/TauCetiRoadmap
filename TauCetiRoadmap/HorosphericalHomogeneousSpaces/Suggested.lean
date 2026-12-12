module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.PointsFunctor
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Basic
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Conjugation
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Tangent
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Coinvariants.FiniteType
public import TauCeti.Algebra.AlgebraicGroup.Connected.CommHopfAlgCat
public import TauCeti.Algebra.AlgebraicGroup.Unipotent.Radical.Construction
public import TauCeti.Algebra.AlgebraicGroup.Reductive.Basic
public import TauCeti.Algebra.AlgebraicGroup.Borel.Basic
public import TauCeti.Algebra.AlgebraicGroup.Parabolic.Basic
public import TauCeti.Algebra.AlgebraicGroup.Torus.Basic
public import TauCeti.Algebra.AlgebraicGroup.CommHopfAlgCat.CharacterKernel

/-!
The roadmap is `README.md`; this file is not the roadmap.
It gives suggested forms, not an exhaustive checklist; the README is definitive.

# Horospherical homogeneous spaces: target signatures

The classification is stated below in the form `(P,M) ↦ H_(P,M)`, with `P` a parabolic
subgroup containing `B` and `M ≤ X(P)`. The other headlines are uniqueness of the standard conjugate,
the structure theorem `N_G(H) = HT` parabolic with torus quotient, and the open Borel orbit
and dimension formula. Standardization and uniqueness, the normalizer's parabolicity and
containments, and its torus quotient are stated below, alongside §0's
normalizer and characteristic-zero Lie inclusion adapter.

The following headlines require additional carriers from the README's construction targets:

* Layer 1, `X(P_I)`: coroots of the actual `(G,T)` (ReductiveGroups Layer 7) and the standard
  parabolic Hopf ideal `P_I` (FlagVarieties §2.1, `gap:standard-parabolic-scheme`).
* Layer 3, the README's form `(I,M) ↦ H_(I,M)`: coroots of the actual `(G,T)`
  (ReductiveGroups Layer 7) and `P_I` (FlagVarieties §2.1,
  `gap:standard-parabolic-scheme`), with Layer 1 converting `X(P_I)` to the coroot
  annihilator in `X(T)`.
* Layer 2, `P = HT`: the closed product of `H` with the chosen maximal torus inside `G`.
  The torus quotient alone is stated using the coinvariants of the image of `H` in `O(P)`.
* §2.2, the torsor `G/H → G/P`: represented homogeneous quotients with the descended right
  `P/H`-action and the comparison to their fibre product.
* Layer 4, `G/H ≅_G G/H'` iff conjugate: equivariant maps between represented quotients.
* Layer 5, the open Borel orbit: the Borel orbit in represented `G/H`.
* Layer 5, `dim(G/H) = dim(G/P) + rank(G/H)`: those represented quotients and §2.2's rank
  lattice with its quotient-torus comparison.

Throughout, `k` is algebraically closed of characteristic zero. Closed subgroups are native
Hopf ideals: `J ≤ I` means `V(I) ⊆ V(J)`. In particular, standard means `H ≤ U`, and
`N ≤ B` and `N ≤ H` mean that the normalizer contains the Borel and the subgroup.
-/

public section

open CategoryTheory TauCeti

namespace TauCetiRoadmap.HorosphericalHomogeneousSpaces

universe u

variable {k : Type u} [Field k]

/-- README §0.1: the scheme-theoretic normalizer, tested after every value-algebra extension.
The README's reference is Milne (2017), §1.j “Normalizers”, pp.31–33. -/
def IsNormalizer (G : FiniteTypeCommHopfAlgCat.{u, u} k) (H N : HopfIdeal k G) : Prop :=
  ∀ (A : CommAlgCat.{u} k) (g : WithConv (G.obj →ₐ[k] A)),
    g ∈ CommHopfAlgCat.quotientPointsSubgroup G.obj N A ↔
      ∀ (C : CommAlgCat.{u} k) (φ : A ⟶ C) (h : WithConv (G.obj →ₐ[k] C)),
        h ∈ CommHopfAlgCat.quotientPointsSubgroup G.obj H C ↔
          HopfAlgebra.mapPoints (H := G.obj) φ g * h *
              (HopfAlgebra.mapPoints (H := G.obj) φ g)⁻¹ ∈
            CommHopfAlgCat.quotientPointsSubgroup G.obj H C

/-- README §0.1: every closed subgroup has a closed normalizer.
The README cites Milne (2017), §1.j “Normalizers”, pp.31–33, for this prerequisite. -/
theorem exists_isNormalizer [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k) (H : HopfIdeal k G) :
    ∃ N : HopfIdeal k G, IsNormalizer G H N := by
  sorry

/-- README §0.2: `R_u(B)` viewed inside `G`, by pulling back its defining ideal in `O(B)`.
See [Pas06], Definition 1.1, p.12, for the use of this subgroup in standardness. -/
noncomputable def unipotentRadicalOf (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (B : HopfIdeal k G) : HopfIdeal k G :=
  (FiniteTypeCommHopfAlgCat.unipotentRadicalDefiningIdeal
    (FiniteTypeCommHopfAlgCat.quotient G B)).comapOfSurjective
      (CommHopfAlgCat.mkQuotient G.obj B).hom (CommHopfAlgCat.mkQuotient_surjective _ _)

/-- README §0.2: `H` contains a rational conjugate of `R_u(B)`.
See [Pas06], Definition 1.1, p.12 (the standard convention). -/
def IsHorospherical (G : FiniteTypeCommHopfAlgCat.{u, u} k) (B H : HopfIdeal k G) : Prop :=
  ∃ g : WithConv (G.obj →ₐ[k] k), H ≤ (unipotentRadicalOf G B).conjugate g

/-- README §0.2: `H` contains the chosen `R_u(B)`.
See [Pas06], Definition 1.1, p.12. -/
def IsStandardHorospherical (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (B H : HopfIdeal k G) : Prop :=
  H ≤ unipotentRadicalOf G B

/-- README §0.2: a horospherical subgroup has a standard rational conjugate.
See [Pas06], Definition 1.1, p.12; Layer 4 uses this for Proposition 1.6, pp.13–14. -/
theorem exists_standard_conjugate [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (B H : HopfIdeal k G) (hH : IsHorospherical G B H) :
    ∃ g : WithConv (G.obj →ₐ[k] k), IsStandardHorospherical G B (H.conjugate g) := by
  sorry

/-- README §0.3: Lie inclusion implies subgroup inclusion when the source is connected.
The README cites Humphreys, §13 (Lie correspondence in characteristic zero). -/
theorem le_of_lieSubalgebra_le [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (A K : HopfIdeal k G)
    (hA : geometricallyConnectedCommHopfAlgProperty k
      (FiniteTypeCommHopfAlgCat.quotient G A).obj)
    (hLie : A.lieSubalgebra (B := k) ≤ K.lieSubalgebra (B := k)) : K ≤ A := by
  sorry

/-- README Layer 2, §§2.1–2.2: the normalizer of a standard horospherical subgroup is
parabolic and contains `B` and `H`, including for disconnected `H`.
See [Pas06], Proposition 1.3, pp.12–13. -/
theorem normalizer_isParabolic [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B H N : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B) (hH : IsStandardHorospherical G B H)
    (hN : IsNormalizer G H N) :
    HopfIdeal.IsParabolicOverAlgClosed k G N ∧ N ≤ B ∧ N ≤ H := by
  sorry

/-- README Layer 2, §§2.1–2.2: `H` is normal in `P = N_G(H)` and `P/H` is a torus.
The image ideal is in `O(P)`, and its actual coinvariants, with finite generation asserted,
are the quotient coordinate Hopf algebra. See [Pas06], Proposition 1.3, pp.12–13, and
Remark 1.5, p.13. -/
theorem normalizer_quotient_isTorus [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B H N : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B) (hH : IsStandardHorospherical G B H)
    (hN : IsNormalizer G H N) :
    let J := H.map (CommHopfAlgCat.mkQuotient G.obj N).hom
    ∃ hJ : J.IsNormal,
      ∃ hft : Algebra.FiniteType k (CommHopfAlgCat.coinvariants hJ),
        torusCommHopfAlgProperty k ⟨CommHopfAlgCat.coinvariants hJ, hft⟩ := by
  sorry

/-- README Layer 3: the inverse image in `O(G)` of the Hopf ideal in `O(P)` generated by
`χ - 1` for `χ ∈ M`, defining `H_(P,M) = ⋂_{χ∈M} ker χ`.
This restricts the evaluation used in `CommHopfAlgCat.characterKernelIdeal` to `M`.
No saturation condition is imposed: `G = G_m`, `M = nℤ` gives `μ_n`.
See [MT26], Proposition 4.7 and Corollary 4.9; [Pas06], Proposition 1.6, pp.13–14. -/
noncomputable def characterKernelOf (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (P : HopfIdeal k G)
    (M : Subgroup (GroupLike k (FiniteTypeCommHopfAlgCat.quotient G P).obj)) :
    HopfIdeal k G :=
  (CommHopfAlgCat.kernelHopfIdeal (_root_.CommHopfAlgCat.ofHom
    ((MonoidAlgebra.liftGroupLikeBialgHom
      (R := k) (A := (FiniteTypeCommHopfAlgCat.quotient G P).obj)).comp
        (MonoidAlgebra.mapDomainBialgHom k M.subtype)))).comapOfSurjective
    (CommHopfAlgCat.mkQuotient G.obj P).hom (CommHopfAlgCat.mkQuotient_surjective _ _)

/-- README Layer 3: every pair `(P,M)` with `P` parabolic containing `B` defines a
standard horospherical subgroup whose normalizer is exactly `P`.
See [MT26], Proposition 4.7 and Corollary 4.9; [Pas06], Proposition 1.6, pp.13–14. -/
theorem characterKernelOf_isStandardHorospherical_and_isNormalizer
    [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B P : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B)
    (hP : HopfIdeal.IsParabolicOverAlgClosed k G P) (hPB : P ≤ B)
    (M : Subgroup (GroupLike k (FiniteTypeCommHopfAlgCat.quotient G P).obj)) :
    IsStandardHorospherical G B (characterKernelOf G P M) ∧
      IsNormalizer G (characterKernelOf G P M) P := by
  sorry

/-- README Layer 3: a standard horospherical subgroup is the common kernel of a subgroup
of the characters of its parabolic normalizer, which contains `B`.
See [MT26], Proposition 4.7 and Corollary 4.9; [Pas06], Proposition 1.6, pp.13–14. -/
theorem exists_characterKernelOf_of_isStandardHorospherical [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B H N : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B) (hH : IsStandardHorospherical G B H)
    (hN : IsNormalizer G H N) :
    HopfIdeal.IsParabolicOverAlgClosed k G N ∧ N ≤ B ∧
      ∃ M : Subgroup (GroupLike k (FiniteTypeCommHopfAlgCat.quotient G N).obj),
        H = characterKernelOf G N M := by
  sorry

/-- README Layer 3: for a fixed parabolic `P` containing `B`, the common kernel determines
the character subgroup, including non-saturated subgroups.
See [MT26], Proposition 4.7 and Corollary 4.9; [Pas06], Proposition 1.6, pp.13–14. -/
theorem characterKernelOf_injective [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B P : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B)
    (hP : HopfIdeal.IsParabolicOverAlgClosed k G P) (hPB : P ≤ B)
    (M M' : Subgroup (GroupLike k (FiniteTypeCommHopfAlgCat.quotient G P).obj)) :
    characterKernelOf G P M = characterKernelOf G P M' → M = M' := by
  sorry

/-- README Layer 4: two standard horospherical subgroups that are rationally conjugate
are equal. See [Pas06], Proposition 1.6, pp.13–14. -/
theorem eq_of_conjugate_of_isStandardHorospherical [IsAlgClosed k] [CharZero k]
    (G : FiniteTypeCommHopfAlgCat.{u, u} k)
    (hG : reductiveCommHopfAlgProperty k G) (B H H' : HopfIdeal k G)
    (hB : HopfIdeal.IsBorelOverAlgClosed k G B)
    (hH : IsStandardHorospherical G B H) (hH' : IsStandardHorospherical G B H')
    (g : WithConv (G.obj →ₐ[k] k)) (hconj : H' = H.conjugate g) : H = H' := by
  sorry

end TauCetiRoadmap.HorosphericalHomogeneousSpaces
