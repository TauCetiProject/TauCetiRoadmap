import Mathlib
import TauCeti.KnotTheory.BraidWord.PDCode
import TauCeti.KnotTheory.Khovanov.Resolution.Cube

/-!
# Annular Khovanov homology: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
This file states the roadmap's headline theorems that are statable against the pinned Mathlib and
Tau Ceti, each with `sorry`, together with the definitions those statements need.

Stated here: Rozansky's stabilization of the unnormalized Khovanov complex along full twists, for
closures of braid words (README §7.2), with an abstract isomorphism of the stable cohomology groups
in place of the one induced by the projection of cubes; and the planarity of Tau Ceti's braid
closures (README §1.1), without which the unnormalized complex of a closure is not defined.

Not statable at the pins, with the carrier each lacks:
- the invariance of annular Khovanov homology (README §§3.5–3.6), the spectral sequence to
  Khovanov homology and its rank inequality, the annular Euler characteristic and state-sum
  formula (§3.7), and the braid-closure computations (§3.8): annular PD-codes with their seam
  points (§1.2) and the annular degree of enhanced states (§3.2), from which the annular complex
  of §3.3 is built. Neither exists at the pins, and the annular complex needs the theorem of §3.2
  that the degree-preserving part `d₀` of the Khovanov differential squares to zero;
- the `sl₂` action and the Schur–Weyl and affine Temperley–Lieb comparisons (Layer 4): the
  annular complex, and the identification of its chain modules with tensor products of `V`, `V*`
  and `W` (§4.1);
- the derived horizontal traces and derived relative tensor products, their independence of the
  model, Fubini for disjoint cuts and the arc-algebra comparison (§5.2): strict dg 2-categories
  (categories enriched in small `TauCeti.DGCategory`s) and their strict module families, the
  cyclic and two-sided bar constructions of dg categories, and the Bar-Natan 2-category;
- the annular Bar-Natan category, the trace class of a tangle complex and the quantum annular
  invariant (§§5.3–5.4): horizontal traces of linear bicategories (TwoKacMoodyAlgebras §0.7) and
  the Bar-Natan monoidal 2-categories of Foams;
- the annular gl(N) foam categories, their annular evaluation, annular gl(N) homology with its
  `sl_N` action and its comparison with annular Khovanov homology at `N = 2` (§§5.7–5.8): the gl(N)
  foam 2-category of Foams, horizontal traces (TwoKacMoodyAlgebras §0.7) and the colored tangle
  complexes;
- the Auroux–Grigsby–Wehrli comparison (§5.6): the Khovanov–Seidel algebra `A_m` and its
  complexes of bimodules, Hochschild homology of complexes of bimodules (§5.5), and the annular
  complex;
- the homology of links in thickened surfaces, its invariance and its Euler characteristic
  (Layer 6): diagrams on surfaces and their resolution circles (§6.1); the movie theorem for
  cobordisms in `(F × I) × I` (§6.4), a corollary of the KnottedSurfaceMovies roadmap: in
  addition, its tangles, surfaces and diagram movies in thickened surfaces;
- Morton's theorem for annular braid closures (§2.2): smooth realizations of annular closures
  (§2.1);
- Rozansky's Hochschild description of the stable limit (§7.3): Khovanov's arc algebras `Hⁿ`
  and tangle bimodule complexes, and §5.5; the invariance of the stable limit for links in
  `S¹ × S²` and `#^r(S¹ × S²)` (§§7.3–7.4): the presentation of these links by annular closures of
  balanced tangle diagrams and sphere moves (§7.1).
-/

namespace TauCetiRoadmap.AnnularKhovanovHomology

open CategoryTheory TauCeti

universe u

/-- Tau Ceti's braid closures are planar (README §1.1). -/
theorem isPlanar_closure {m : ℕ} (w : BraidWord m) : w.closure.toPDCode.IsPlanar := sorry

/-- The positive full twist `Δ²_m = (σ₁ ⋯ σ_(m−1))^m` on `m` strands, as a braid word (README,
Convention 6). -/
def fullTwist (m : ℕ) : BraidWord m :=
  (List.replicate m ((List.finRange (m - 1)).map fun i ↦ (i, (1 : ℤˣ)))).flatten

/-- The braid word `β Δ²_m^k`: the word `β` followed by `k` positive full twists (README §7.2). -/
def appendFullTwists {m : ℕ} (β : BraidWord m) (k : ℕ) : BraidWord m :=
  β ++ (List.replicate k (fullTwist m)).flatten

/-- Rozansky's stabilization along full twists (README §7.2), for closures of braid words on any
number `m` of strands: for every cochain degree `i` there is `K` such that, for every `k ≥ K` and
every quantum degree `j`, the degree-`i` cohomology of the unnormalized Khovanov complex of the
closure of `β Δ²_m^(k+1)` is isomorphic to that of the closure of `β Δ²_m^k`. The README's
statement is the stronger one that the projection onto the face of the cube on which every
crossing of the last full twist is `A`-smoothed induces these isomorphisms (Rozansky, *An infinite
torus braid yields a categorified Jones–Wenzl projector*, §2.2.3). -/
theorem khovanovBracket_homology_appendFullTwists_stable {m : ℕ} (β : BraidWord m)
    (R : Type u) [CommRing R] (i : ℤ) :
    ∃ K : ℕ, ∀ k ≥ K, ∀ j : ℤ,
      Nonempty
        ((((appendFullTwists β (k + 1)).closure.toPDCode.khovanovBracket
            (isPlanar_closure _) R) j).homology i ≅
          (((appendFullTwists β k).closure.toPDCode.khovanovBracket
            (isPlanar_closure _) R) j).homology i) := sorry

end TauCetiRoadmap.AnnularKhovanovHomology
