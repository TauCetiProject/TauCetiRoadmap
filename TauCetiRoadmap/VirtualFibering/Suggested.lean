import Mathlib
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.Topology.MappingTorus.Basic
import TauCeti.Topology.VirtuallyFibered

/-!
# Virtual fibering: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which is definitive. This file
states the roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the few definitions their statements need; every definition has a
real body. It is not an exhaustive checklist of the README's targets.

The group theory of Layer 1 is stated in full generality. A *character* of a group `G` is a
homomorphism `G →* Multiplicative ℝ`, read additively through `Multiplicative.toAdd`; the trivial
character is `1` and the negative of `χ` is `χ⁻¹`. The invariant `sigmaOne G` is defined by the
Cayley graph of a finite generating set, Mathlib's `SimpleGraph.mulCayley`, restricted to the
elements on which the character is nonnegative (Strebel's convention, README Conventions).

The `3`-manifold statements are stated for compact manifolds that may have boundary: compact,
connected, Hausdorff, smooth and orientable, charted on the half-space `EuclideanHalfSpace 3` with
the model `𝓡∂ 3`, and irreducible in the sense of Tau Ceti's `TauCeti.IsSphereBoundsBall`; a closed
manifold is the case of empty boundary. Agol's theorem asks for toral boundary, written as every
connected component of `(𝓡∂ 3).boundary M` being homeomorphic to `Circle × Circle`.

Not statable at the pins: the Thurston norm on `H¹(M; ℝ)`, which neither Mathlib nor Tau Ceti has
(Tau Ceti's `TauCeti.minimalGenus` is the least genus of a closed connected surface representing an
integral class), and with it the Thurston cones, fibred cones and fibred faces of Layer 3, Agol's
theorem in its relative form (a class becomes subordinate to a fibred class in a finite cover,
README §5.3) and the many-fibred-faces theorem of README §6.1; and Agol's virtual depth-one theorem
(README §6.2), whose taut sutured manifolds and foliations of finite depth on manifolds with
corners Tau Ceti does not have.

The definitions `rationalDerivedSubgroup`, `IsRFRS` and `IsVirtuallyRFRS` are copied verbatim from
the `Suggested.lean` of RightAngledArtinGroupsAndSpecialCubeComplexes, which owns them. The new
definitions are `Character.val`, `nonnegSubgraph` and `sigmaOne`.
-/

noncomputable section

open Set Topology
open scoped Manifold ContDiff

namespace TauCetiRoadmap.VirtualFibering

open TauCeti

/-! ## Copied from RightAngledArtinGroupsAndSpecialCubeComplexes

The definitions in this section are copied verbatim from the `Suggested.lean` of
RightAngledArtinGroupsAndSpecialCubeComplexes, Conventions and §8.3, and are owned there. -/

section RFRS

/-- RightAngledArtinGroupsAndSpecialCubeComplexes Conventions (copied): the rational derived
subgroup `H_r^{(1)}` of a subgroup `H`, the elements of `H` with a positive power in `[H, H]`: the
preimage in `H` of the torsion of the abelianization of `H`, as a subgroup of the ambient group. -/
def rationalDerivedSubgroup {G : Type*} [Group G] (H : Subgroup G) : Subgroup G :=
  ((CommGroup.torsion (Group.Abelianization H)).comap (Group.Abelianization.of (G := H))).map
    H.subtype

/-- RightAngledArtinGroupsAndSpecialCubeComplexes Conventions (copied; Agol 2008, Definition
2.1): a residually finite rationally solvable group, with a decreasing sequence of finite-index
normal subgroups starting at the whole group, with trivial intersection, each containing the
rational derived subgroup of the previous one. -/
def IsRFRS (G : Type*) [Group G] : Prop :=
  ∃ Gs : ℕ → Subgroup G, Gs 0 = ⊤ ∧ Antitone Gs ∧ (∀ i, (Gs i).Normal ∧ (Gs i).FiniteIndex) ∧
    (⨅ i, Gs i) = ⊥ ∧ ∀ i, rationalDerivedSubgroup (Gs i) ≤ Gs (i + 1)

/-- RightAngledArtinGroupsAndSpecialCubeComplexes §8.3 (copied): a virtually RFRS group, one with
a finite-index RFRS subgroup. -/
def IsVirtuallyRFRS (G : Type*) [Group G] : Prop :=
  ∃ K : Subgroup G, K.FiniteIndex ∧ IsRFRS K

end RFRS

/-! ## Layer 1: the BNS invariant -/

section BNS

variable {G : Type*} [Group G]

/-- README §1.1: the real value `χ(g)` of a character `χ : G →* Multiplicative ℝ`. -/
def Character.val (χ : G →* Multiplicative ℝ) (g : G) : ℝ :=
  Multiplicative.toAdd (χ g)

/-- README §1.2: the full subgraph of the Cayley graph of `S` on the elements where the character
`χ` is nonnegative (Strebel, *Notes on the Sigma invariants*, (A2.1)). -/
def nonnegSubgraph (S : Set G) (χ : G →* Multiplicative ℝ) :
    SimpleGraph {g : G | 0 ≤ Character.val χ g} :=
  (SimpleGraph.mulCayley S).induce {g : G | 0 ≤ Character.val χ g}

/-- README §1.2: the **Bieri–Neumann–Strebel invariant** `Σ¹(G)`, as a set of characters: the
nontrivial characters `χ` for which, for some finite generating set `S`, the subgraph of the
Cayley graph on `{χ ≥ 0}` is connected (Strebel, (A2.2)). It is empty when `G` is not finitely
generated. By `nonnegSubgraph_connected_iff` the choice of `S` does not matter. -/
def sigmaOne (G : Type*) [Group G] : Set (G →* Multiplicative ℝ) :=
  {χ | χ ≠ 1 ∧ ∃ S : Finset G, Subgroup.closure (S : Set G) = ⊤ ∧
    (nonnegSubgraph (S : Set G) χ).Connected}

/-- README §1.2 (Strebel, Theorem A2.3): connectedness of the subgraph on `{χ ≥ 0}` does not
depend on the finite generating set. -/
theorem nonnegSubgraph_connected_iff (χ : G →* Multiplicative ℝ) (hχ : χ ≠ 1) (S T : Finset G)
    (hS : Subgroup.closure (S : Set G) = ⊤) (hT : Subgroup.closure (T : Set G) = ⊤) :
    (nonnegSubgraph (S : Set G) χ).Connected ↔ (nonnegSubgraph (T : Set G) χ).Connected := by
  sorry

/-- README §1.3 (Strebel, Theorem A3.3): `Σ¹(G)` is open. For a finite generating set `S`, a
character close to a character of `Σ¹(G)` on the generators lies in `Σ¹(G)`. -/
theorem exists_forall_mem_sigmaOne {χ : G →* Multiplicative ℝ} (hχ : χ ∈ sigmaOne G)
    (S : Finset G) (hS : Subgroup.closure (S : Set G) = ⊤) :
    ∃ ε > 0, ∀ ψ : G →* Multiplicative ℝ,
      (∀ s ∈ S, |Character.val ψ s - Character.val χ s| < ε) → ψ ∈ sigmaOne G := by
  sorry

/-- README §1.4: the real character of a homomorphism to `ℤ`. -/
def realCharacter (φ : G →* Multiplicative ℤ) : G →* Multiplicative ℝ :=
  (AddMonoidHom.toMultiplicative (Int.castAddHom ℝ)).comp φ

/-- README §1.4 (Strebel, Proposition A3.4): a discrete character lies in `Σ¹(G)` exactly when `G`
is an ascending HNN extension over a finitely generated base in the kernel, with stable letter
`t` of value `1`: `t⁻¹ H t ⊆ H` and the conjugates `tⁿ H t⁻ⁿ`, `n ≥ 0`, exhaust the kernel. -/
theorem realCharacter_mem_sigmaOne_iff [Group.FG G] (φ : G →* Multiplicative ℤ)
    (hφ : Function.Surjective φ) (t : G) (ht : φ t = Multiplicative.ofAdd 1) :
    realCharacter φ ∈ sigmaOne G ↔
      ∃ H : Subgroup G, H.FG ∧ H ≤ φ.ker ∧ (∀ h ∈ H, t⁻¹ * h * t ∈ H) ∧
        ⨆ n : ℕ, H.map (MulAut.conj (t ^ n)).toMonoidHom = φ.ker := by
  sorry

/-- README §1.4 (Strebel, Corollary A4.3): the kernel of a surjection onto `ℤ` is finitely
generated exactly when its real character and the negative of it both lie in `Σ¹(G)`. -/
theorem fg_ker_iff [Group.FG G] (φ : G →* Multiplicative ℤ) (hφ : Function.Surjective φ) :
    φ.ker.FG ↔ realCharacter φ ∈ sigmaOne G ∧ (realCharacter φ)⁻¹ ∈ sigmaOne G := by
  sorry

/-- README §1.5, **the Bieri–Neumann–Strebel theorem** (Strebel, Theorem A4.1; Bieri–Neumann–
Strebel, Theorem B1): a normal subgroup `N` containing the commutator subgroup of a finitely
generated group is finitely generated exactly when every nontrivial character vanishing on `N`
lies in `Σ¹(G)`. -/
theorem fg_iff_forall_mem_sigmaOne [Group.FG G] (N : Subgroup G) (hN : commutator G ≤ N) :
    N.FG ↔ ∀ χ : G →* Multiplicative ℝ, χ ≠ 1 → (∀ n ∈ N, χ n = 1) → χ ∈ sigmaOne G := by
  sorry

/-- README §1.6 (Strebel, Example 1 of A2.1a and Proposition A2.4): for a finitely generated
commutative group, every nontrivial character lies in `Σ¹`. -/
theorem sigmaOne_of_comm {A : Type*} [CommGroup A] [Group.FG A] :
    sigmaOne A = {χ | χ ≠ 1} := by
  sorry

/-- README §1.6 (Strebel, Example 3 of A2.1a): a free group of rank at least two has empty
`Σ¹`. -/
theorem sigmaOne_freeGroup (n : ℕ) (hn : 2 ≤ n) : sigmaOne (FreeGroup (Fin n)) = ∅ := by
  sorry

/-- README §1.6 (Strebel, Proposition B1.11): for a subgroup `H` of finite index, a nontrivial
character of `G` lies in `Σ¹(G)` exactly when its restriction to `H` lies in `Σ¹(H)`. -/
theorem mem_sigmaOne_iff_comp_subtype [Group.FG G] (H : Subgroup G) [H.FiniteIndex]
    (χ : G →* Multiplicative ℝ) (hχ : χ ≠ 1) :
    χ ∈ sigmaOne G ↔ χ.comp H.subtype ∈ sigmaOne H := by
  sorry

end BNS

/-! ## Layer 4: RFRS groups and homology -/

section RFRSHomology

variable {G : Type*} [Group G]

/-- README §4.1: a nontrivial finitely generated RFRS group maps onto `ℤ`; equivalently its first
Betti number is positive. Finite generation is needed: a torsion-free abelian group such as
`ℤ[1/3]` can have a nontrivial finite quotient and no nontrivial homomorphism to `ℤ`. -/
theorem IsRFRS.exists_surjective_int [Group.FG G] [Nontrivial G] (hG : IsRFRS G) :
    ∃ φ : G →* Multiplicative ℤ, Function.Surjective φ := by
  sorry

end RFRSHomology

/-! ## Layers 2, 3 and 5: compact `3`-manifolds -/

section ThreeManifolds

variable {M : Type} [TopologicalSpace M] [T2Space M]
  [ChartedSpace (EuclideanHalfSpace 3) M] [IsManifold (𝓡∂ 3) ∞ M] [CompactSpace M]
  [ConnectedSpace M] [Orientable (𝓡∂ 3) M]

/-- README §2.3, **Stallings' fibration theorem** (Stallings, *On fibering certain 3-manifolds*,
1962): a compact orientable irreducible `3`-manifold, with or without boundary, whose fundamental
group maps onto `ℤ` with finitely generated kernel fibres over the circle. The README states the
stronger form, that the fibration can be chosen to induce the given map. -/
theorem fibersOverCircle_of_fg_ker (hM : IsSphereBoundsBall M) (x : M)
    (φ : FundamentalGroup M x →* Multiplicative ℤ) (hφ : Function.Surjective φ)
    (hker : φ.ker.FG) : FibersOverCircle M := by
  sorry

/-- README §3.4 (Bieri–Neumann–Strebel, Theorem E and Corollary F): `Σ¹` of the fundamental group
of a compact orientable irreducible `3`-manifold, with or without boundary, is symmetric. -/
theorem inv_mem_sigmaOne_fundamentalGroup (hM : IsSphereBoundsBall M) (x : M)
    {χ : FundamentalGroup M x →* Multiplicative ℝ} (hχ : χ ∈ sigmaOne (FundamentalGroup M x)) :
    χ⁻¹ ∈ sigmaOne (FundamentalGroup M x) := by
  sorry

/-- README §2.3, **Stallings' theorem, one-sided** (Bieri–Neumann–Strebel, proof of Theorem E,
p. 469): a compact orientable irreducible `3`-manifold, with or without boundary, fibres over the
circle as soon as some discrete character of its fundamental group lies in `Σ¹`. -/
theorem fibersOverCircle_of_realCharacter_mem_sigmaOne (hM : IsSphereBoundsBall M) (x : M)
    (φ : FundamentalGroup M x →* Multiplicative ℤ) (hφ : Function.Surjective φ)
    (hmem : realCharacter φ ∈ sigmaOne (FundamentalGroup M x)) : FibersOverCircle M := by
  sorry

/-- README §5.4, **Agol's virtual fibering theorem** (Agol, *Criteria for virtual fibering*,
Theorem 5.1, with §4.3 for the positive Betti number): a compact orientable irreducible
`3`-manifold whose boundary is empty or a union of tori, with infinite, virtually RFRS fundamental
group, has a connected finite cover that fibres over the circle. Infinite `π₁` is needed: `S³`
and `ℝP³` are irreducible with virtually RFRS fundamental group and are not virtually fibred. -/
theorem isVirtuallyFibered_of_isVirtuallyRFRS (hM : IsSphereBoundsBall M)
    (hbdry : ∀ y ∈ (𝓡∂ 3).boundary M,
      Nonempty (connectedComponentIn ((𝓡∂ 3).boundary M) y ≃ₜ (Circle × Circle)))
    (x : M) (hinf : Infinite (FundamentalGroup M x))
    (hR : IsVirtuallyRFRS (FundamentalGroup M x)) : IsVirtuallyFibered M := by
  sorry

end ThreeManifolds

end TauCetiRoadmap.VirtualFibering
