import TauCeti.KnotTheory.BraidWord.PDCode
import TauCeti.KnotTheory.Khovanov.EulerCharacteristic

/-!
# Annular Khovanov homology: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states some of the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions those statements need. It is a list of suggested forms, not an exhaustive checklist.

The carrier is the PD-level shadow of an annular closure (README §1.2): a planar oriented PD-code
with the list of arcs and crossing-free components met by the seam, from the puncture outward.
Annular closures of balanced tangle diagrams, of which these are the images, need the open models
of KhovanovHomology §1.6, which are not at the pins; the braid-word instance `braidClosure` is.

Stated here: planarity of Tau Ceti's braid closures (§1.1), invariance of annular homology under
cyclic rotation of braid words (§3.5), the annular homology of trivial braids (§3.8), the top annular
degree of a braid closure (§3.8), the rank inequality from the spectral sequence (§3.7), and
Rozansky's stabilization along full twists for braid closures (§7.2, in the weak form of an abstract
isomorphism of the stable groups).

Not stated here: the `sl₂` action (§4.2) and the Schur–Weyl comparison (§4.4), which need the
`V`/`V*` identification of the vertex modules; the horizontal traces of Layer 5, which need
Foams' Bar-Natan 2-categories; Layer 6, which needs diagrams on surfaces; and the invariance
statements for smooth annular links and links in `S¹ × S²`, which need Layer 2 and §7.1.
-/

namespace TauCetiRoadmap.AnnularKhovanovHomology

open CategoryTheory TauCeti

universe u

/-- An annular PD-code (README §1.2): a planar oriented PD-code together with its seam, the list of
the arcs (named by a half-edge) or crossing-free components met by the seam ray, from the puncture
outward. Realizability, being the image of an annular closure of a balanced tangle diagram, is a
predicate of README §1.2 and is not a field here. -/
structure AnnularPDCode (n : ℕ) extends OrientedPDCode n where
  /-- The underlying code is planar. -/
  isPlanar : toPDCode.IsPlanar
  /-- The arcs and crossing-free components met by the seam, from the puncture outward. -/
  seam : List (Fin (4 * n) ⊕ Fin crossinglessComponentCount)

/-- Tau Ceti's braid closures are planar (README §1.1). -/
theorem isPlanar_closure {m : ℕ} (w : BraidWord m) : w.closure.toPDCode.IsPlanar := sorry

/-- The annular closure of a braid word (README §§1.1–1.2): Tau Ceti's closure, with the seam
meeting strand position `p` on the arc leaving the topmost crossing involving `p`, or on the
crossing-free circle at `p`. -/
noncomputable def braidClosure {m : ℕ} (w : BraidWord m) : AnnularPDCode w.length where
  toOrientedPDCode := w.closure
  isPlanar := isPlanar_closure w
  seam := sorry

variable {n : ℕ}

/-- A resolution circle is essential when it meets the seam an odd number of times
(README §1.3). -/
noncomputable def isEssential (A : AnnularPDCode n) (s : Fin n → Bool)
    (C : A.toPDCode.ResolvedCircle s) : Bool := sorry

/-- The annular Khovanov complex (README §3.3), indexed by quantum degree `q` and annular
degree `k`: the annular-degree-preserving part of the normalized Khovanov complex. -/
noncomputable def annularKhovanovComplex (A : AnnularPDCode n) (R : Type u) [CommRing R] :
    GradedObject (ℤ × ℤ) (CochainComplex (ModuleCat.{u} R) ℤ) := sorry

/-- Annular Khovanov homology `AKh^{h,q,k}` (README §3.3). -/
noncomputable def annularKhovanovHomology (A : AnnularPDCode n) (R : Type u) [CommRing R]
    (h q k : ℤ) : ModuleCat.{u} R :=
  (annularKhovanovComplex A R (q, k)).homology h

/-- Annular closures of cyclically rotated braid words have isomorphic annular homology
(README §3.5). -/
theorem annularKhovanovHomology_braidClosure_append_comm {m : ℕ} (w₁ w₂ : BraidWord m)
    (R : Type u) [CommRing R] (h q k : ℤ) :
    Nonempty (annularKhovanovHomology (braidClosure (w₁ ++ w₂)) R h q k ≅
      annularKhovanovHomology (braidClosure (w₂ ++ w₁)) R h q k) := sorry

/-- The closure of the trivial braid on `m` strands has annular homology `V^{⊗m}`, concentrated in
cochain degree `0` and in bidegrees with `q = k` (README §3.8). -/
theorem finrank_annularKhovanovHomology_braidClosure_nil (m : ℕ) (R : Type u) [CommRing R]
    [Nontrivial R] (q k : ℤ) :
    Module.Free R (annularKhovanovHomology (braidClosure ([] : BraidWord m)) R 0 q k) ∧
      Module.finrank R (annularKhovanovHomology (braidClosure ([] : BraidWord m)) R 0 q k) =
        if q = k then
          (Finset.univ.filter fun l : Fin m → Bool =>
            (∑ i, if l i then (-1 : ℤ) else 1) = k).card
        else 0 := sorry

/-- The top annular degree `k = m` of the closure of a braid word on `m` strands with exponent
sum `w` is one copy of `R`, in bidegree `(h, q) = (0, m + w)` (README §3.8). -/
theorem annularKhovanovHomology_braidClosure_top {m : ℕ} (w : BraidWord m) (R : Type u)
    [CommRing R] :
    Nonempty (annularKhovanovHomology (braidClosure w) R 0 (m + w.closure.writhe) m ≅
      ModuleCat.of R R) := sorry

/-- Outside cochain degree `0` and quantum degree `m + w`, the top annular degree vanishes
(README §3.8). -/
theorem isZero_annularKhovanovHomology_braidClosure_top {m : ℕ} (w : BraidWord m) (R : Type u)
    [CommRing R] (h q : ℤ) (hhq : h ≠ 0 ∨ q ≠ m + w.closure.writhe) :
    Limits.IsZero (annularKhovanovHomology (braidClosure w) R h q m) := sorry

/-- The rank inequality from the spectral sequence from annular to ordinary Khovanov homology
(README §3.7). The annular degree is bounded by the number of seam points. -/
theorem finrank_khovanovHomology_le_sum_finrank_annular (A : AnnularPDCode n) (K : Type u)
    [Field K] (h q : ℤ) :
    Module.finrank K (A.toOrientedPDCode.khovanovHomology A.isPlanar K h q) ≤
      ∑ k ∈ Finset.Icc (-(A.seam.length : ℤ)) A.seam.length,
        Module.finrank K (annularKhovanovHomology A K h q k) := sorry

/-- The positive full twist `(σ₁ ⋯ σ_(m−1))^m` on `m` strands (Convention 6). -/
noncomputable def fullTwist (m : ℕ) : BraidWord m := sorry

/-- The braid word `β Δ^(2k)`. -/
noncomputable def appendFullTwists {m : ℕ} (β : BraidWord m) (k : ℕ) : BraidWord m :=
  β ++ (List.replicate k (fullTwist m)).flatten

/-- Rozansky's stabilization (README §7.2), for braid closures: in each cochain degree the
cohomology of the unnormalized Khovanov complex of the closure of `β Δ^(2k)` is eventually
independent of `k`, in every quantum degree. The roadmap's statement is the stronger one that the
projections onto the identity resolution of the last full twist induce these isomorphisms. -/
theorem khovanovBracket_homology_appendFullTwists_stable {m : ℕ} (β : BraidWord m)
    (R : Type u) [CommRing R] (i : ℤ) :
    ∃ K : ℕ, ∀ k ≥ K, ∀ j : ℤ,
      Nonempty
        ((((appendFullTwists β (k + 1)).closure.toPDCode.khovanovBracket
            (isPlanar_closure _) R) j).homology i ≅
          (((appendFullTwists β k).closure.toPDCode.khovanovBracket
            (isPlanar_closure _) R) j).homology i) := sorry

end TauCetiRoadmap.AnnularKhovanovHomology
