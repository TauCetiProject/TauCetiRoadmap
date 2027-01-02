module

import Mathlib.FieldTheory.IsAlgClosed.Basic
import Mathlib.RingTheory.Kaehler.Basic

/-!
# Donaldson–Thomas theory, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. Of the four headline statements of the
README's summary, one is statable at the pinned Mathlib and Tau Ceti; this file states it, with
`sorry`, together with the one definition it needs.

Stated here:
* the splitting of Joyce's sheaf `S_X` in characteristic `0` (README §2.1), in its affine form: for
  `X = Spec (A ⧸ I)`, the image of `S_X(X) = ker(A ⧸ I² → Ω[A⁄K] ⧸ I·Ω[A⁄K])` in the functions on
  `X_red` is the space of locally constant functions, the `K`-span of the idempotents of
  `A ⧸ √I`. The README states the affine form for `A` smooth over `K`; the theorem below holds for
  every commutative `K`-algebra `A`, finitely generated or not, and its hypotheses `IsAlgClosed K`
  and `CharZero K` are both needed. In characteristic `p`, `x ^ p` lies in `S_X` for `X = 𝔸¹`
  (README §2.1, Checks); for `K = ℝ`, `A = ℂ` and `I = 0`, every element of `ℂ` lies in `S_X`, as
  `Ω[ℂ⁄ℝ] = 0`, while the only idempotents of `ℂ` are `0` and `1`.

Not statable at the pins:
* the Behrend function of the fat point and of the node, `ν = 2` and `ν = −2` (README §1.1). The
  Behrend function needs the local Euler obstruction of prime cycles, hence Nash blow-ups and
  Segre classes of closed subschemes (README §0.2), constructible functions on schemes and
  Deligne–Mumford stacks (README §0.1) and the intrinsic normal cone; neither library has these.
  Tau Ceti has cycles, Chow groups and the normal cone of a closed immersion
  (`AlgebraicGeometry.Scheme.Hom.normalCone`), but no Chern or Segre class operation on Chow groups.
* the twisted monodromy of `z₁² + ⋯ + z_n²` (README §3.2). It needs perverse sheaves and the
  vanishing-cycle functor with its monodromy on complex varieties or analytic spaces. Tau Ceti has
  constructible étale sheaves (`AlgebraicGeometry.Scheme.constructibleSheaf`), but neither library
  has constructible complexes in the analytic topology, perverse sheaves, or nearby and vanishing
  cycles.
* the agreement of the two tilt slopes (README §5.2). Its content is a statement about the tilted
  heart of the derived category of a smooth projective threefold and the Chern character of its
  objects in the numerical classes of that threefold; the pins have no Chern character on `K_0` of
  a scheme and no Néron–Severi group of a threefold. Stated on free real variables it is an
  identity of rational functions, which is not the headline.
* the DT perverse sheaf of an oriented d-critical stack (README §3.4), the pushforward theorem for
  the categorical Hall product (README §7.2), the BPS sheaves (README §8.2), Joyce's vertex algebra
  (README §9.2) and the motivic DT invariants (README §10.4). They need algebraic stacks, d-critical
  structures, perverse sheaves on stacks, quasi-coherent sheaves on quotient stacks, the homology of
  a stack of objects and Grothendieck rings of varieties; none is at the pins. Tau Ceti has stacks
  in groupoids for the fppf topology (`TauCeti.AlgebraicGeometry.StackInGroupoids`), fppf quotient
  stacks `[X/G]` (`CategoryTheory.Over.actionQuotient`) and algebraic spaces
  (`TauCeti.AlgebraicGeometry.Spaces.IsAlgebraicSpace`), but no algebraic stacks with their smooth
  atlases, and nothing built on them. Tau Ceti's formal vertex algebras
  (`TauCeti.FormalVertexAxioms`) carry no Koszul signs, so they cover only the evenly graded case
  of the graded vertex algebras of README §9.1.
-/

namespace TauCetiRoadmap.DonaldsonThomasTheoryDictionary

/-- Joyce's sheaf `S_X` on the affine scheme `X = Spec (A ⧸ I)`, as a `K`-subspace of `A ⧸ I²`:
the classes of the `f : A` whose Kähler differential lies in `I • Ω[A⁄K]`. Since `d(I²) ⊆ I • Ω[A⁄K]`
by the Leibniz rule, this is the kernel of `d : A ⧸ I² → Ω[A⁄K] ⧸ I • Ω[A⁄K]`, which is `S_X(X)` when
`A` is smooth over `K` (README §2.1, affine form; Joyce 2015, Theorem 2.1). -/
noncomputable def sSections (K : Type*) {A : Type*} [Field K] [CommRing A] [Algebra K A]
    (I : Ideal A) : Submodule K (A ⧸ I ^ 2) :=
  Submodule.map (Ideal.Quotient.mkₐ K (I ^ 2)).toLinearMap
    (Submodule.comap (KaehlerDifferential.D K A).toLinearMap
      ((I • (⊤ : Submodule A Ω[A⁄K])).restrictScalars K))

/-- **The splitting of `S_X` in characteristic `0`**, affine form. Let `K` be an algebraically
closed field of characteristic `0`, `A` a commutative `K`-algebra and `I` an ideal of `A`.
The image of `S_X(X)` (`sSections`) under the reduction `A ⧸ I² → A ⧸ √I` to the functions on
`X_red` is the `K`-span of the idempotents of `A ⧸ √I`, the locally constant functions on `X`.
Together with `K ⊆ S_X` this is the splitting `S_X = K_X ⊕ S⁰_X` on global sections (README §2.1). -/
theorem sSections_map_eq_span_idempotents (K : Type*) {A : Type*} [Field K] [IsAlgClosed K]
    [CharZero K] [CommRing A] [Algebra K A] (I : Ideal A) :
    (sSections K I).map
        (Ideal.Quotient.factorₐ K ((Ideal.pow_le_self two_ne_zero).trans I.le_radical)).toLinearMap =
      Submodule.span K {e : A ⧸ I.radical | IsIdempotentElem e} := by
  sorry

end TauCetiRoadmap.DonaldsonThomasTheoryDictionary
