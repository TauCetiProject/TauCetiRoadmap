module

public import Mathlib.Algebra.Group.Hom.Defs

/-!
# Global and local registers, part III: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need. None of the headline theorems is statable at the pins,
so nothing is stated here; each remains a target of the README. They are the four headlines of the
README's Summary, in its order:

* *Entropy* (README 2.7(b), 2.8(d) and 2.8(e)). For an input `z`, an eye `ω`, a sound stage `c`
  and an exact read `f` on `c`, the cold tap of `f` at depth one records `h(f)`, and
  `0 ≤ h(f) ≤ rate(c)` in the residue field `R_G`, with equality on the right when `f` is
  injective; for exact reads on `c`, `h(x) ≤ Σ_i h(y_i)` for a small family that determines `x`;
  and, at one table `p` satisfying the local core laws on a context `c`,
  `ent_p(c, x) ≤ Σ_(i ∈ s) ent_p(c, y_i)` for a finite family that determines `x`. The residue
  forms lack the internal universe and transfer (HyperfiniteLengthCategories §§2.4 and 2.5), the
  residue field with its residue map (HyperfiniteLengthCategoriesPartII §2.6), observers, eyes and
  the evaluation of internal readers (HyperfiniteLengthCategoriesPartV §§1.2 and 1.4), inputs and
  the price readers of frames (GlobalAndLocalRegisters §§1.3 and 2.5), and the contexts, tables
  and tapes of SimultaneousFeasibilityOfPrices §§1.1 and 2.10, on which stages, reels and records
  (README 1.2, 2.5 and 2.6) are built. The form at one table lacks reads, tests, the relation
  `Can` and the order on tests (PressureLawsAndTaggedPackets §1.6), and contexts, tables,
  stitching and the law `LocalCore` (SimultaneousFeasibilityOfPrices §§1.1, 1.21 and 1.3).
* *Shifts* (README 4.15(b), with the moderate form 4.15(d)). For a good test `t` on a bed `x` and
  a moderate `d`, `price(late(t, d)) = price(t)`; and, for good tests `t` and `u` on `x`, `t ≤ u`
  shifted by a moderate `d ≥ 0` gives `price(t) ≤ price(u) + res(d)·rate(x)`. It lacks beds
  (README 3.11), internal variables whose starts carry an additive test (README 3.9, on the tests
  of PressureLawsAndTaggedPackets §1.6 and the additive tests of PressureLawsAndTaggedPacketsPartIV
  §1.1), together with everything the residue forms of the first item lack.
* *Deleting an input* (README 4.16(a)). For a ready bed `x` and good tests `t` on `x ⊔ y` and `u`
  on `y`, `price(t ∘ ι₁) + price(u) ≤ price(t + u ∘ snd)`. It lacks what the second item lacks,
  and the stitchings of plays of variables (README 3.10).
* *Substitution* (README 4.16(d) and 4.16(e)). `price(t ∘ f) ≤ price(t)` for an admissible link
  `f : x → y` and a good test `t` on `y`, and `price(t ∘ (f − g + k)) ≤ price(t)` for admissible
  `f`, `g`, `k` into a flat bed `y`. It lacks what the third item lacks, and admissible links and
  flat beds (README 3.12 and 3.13), which are defined through the entropy of the first item.

Neither pinned library has an internal universe with a residue field at a scale, an observer of
internal readers, a table on queries with its laws, or a test with depths; stating them here would
be a long encoding of the definitions of the roadmaps that own them, not a carrier of the pinned
libraries. The links of a bed are additive maps of abelian groups (Mathlib's `AddMonoidHom`),
which is the one carrier of the pinned libraries that the headlines use.
-/

namespace TauCetiRoadmap.GlobalAndLocalRegistersPartIII

end TauCetiRoadmap.GlobalAndLocalRegistersPartIII
