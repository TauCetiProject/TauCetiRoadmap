module

import Mathlib.Basic.Real.Basic

/-!
# Simultaneous arithmetic realization, part II: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need. None of the four headline theorems is statable at the
pins, so nothing is stated here; each remains a target of the README:

* the translation machine (README 4.11(c), 4.12(b) and 4.13): for a theater `t` and a shard `r`,
  the translator fed by the refinery with delay `1/v` is a machine that works; reading a tuned
  signal `f` at depth `d` and a motor `w` at depth `b/v` gives `T_w f` at depth `d + b` at fee
  `(|d| + |b|)·s^8·vol a`; and if the studio `space(r)` satisfies the activation inequality and
  `vol a ≤ H²`, then `H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; T_w f) + 2·vol(a)/N` for every trace
  `τ` good for `U`, every tuned `f` live at `U` and every motor `w` whose root is not a root of `τ`.
  It lacks traces, feet and the entropy `H_τ` at a foot (ActivationOfProjectedProducts §§3.7,
  3.8 and 4.11), studios, typed signals, beams, pads and the activation inequality
  (ActivationOfProjectedProductsPartII §§2.6, 4.15 and 4.16), machines with Works, Forward and
  Active (SimultaneousFeasibilityOfPricesPartIII §2.4), and theaters, sites and hops
  (SimultaneousArithmeticRealization §§2.9–2.11); neither pinned library has a trace or a studio.
* the festival (README 5.17(b)): if `space(r)` satisfies the activation inequality, a table `𝒯`
  is Ready at tolerance `L ≥ 0`, a mic `w` is live at a foot `A` of a trace `τ` with
  `rate(pump) ≤ H_τ(A; w) + H·leak`, and `ρ` bounds the entropy of `O_(w,𝒯)(x)` at the foot
  enlarged by the root of `x`, for every seat `x` of the full-rate source of the register whose
  root is not a root of `τ`, then `vol S(r) ≤ ρ + L·vol S(r) + s`. Besides the carriers of the
  first item it lacks signed cell tables with their activation problems and Ready
  (SimultaneousArithmeticRealization §1.2) and the fresh sector stations of which the full-rate
  source is built (PressureLawsAndTaggedPacketsPartIV §5.11, on the reels and kits of its §2.2).
* crossings and absorption (README 6.21(c) and (d)): in a frame, for signed cell tables passing
  the square test, `H(play_𝒯 play_𝒯′ x − play_𝒯″ play_𝒯‴ x) ≤ s²`, for a gear,
  `H(play_𝒯(go x) − go(play_𝒯 x)) ≤ s²`, and `H(graph_𝒯(x) − go(graph_𝒯 y)) ≤ vol S(r) + dust`. It
  lacks frames and tracks, which are traces with a foot and signals live there (README 6.18), on
  top of the carriers of the first two items.
* quiet responses (README 6.22): for a lyric `Λ` and signed cell tables `𝒯_a`, `𝒯_b`, `𝒯_c`,
  `𝒯_d`, the render bound `H(render(Λ; x, y, graph_(𝒯_a) p, graph_(𝒯_b) q, graph_(𝒯_c) m,
  graph_(𝒯_d) n)) ≤ 4·vol S + H(y + response(x)) + 6s^5`, and the quietness
  `H(response(x)) ≤ s²` of the square, add and slide lyrics under the hypotheses of README 6.22(b).
  It lacks, besides the carriers above, the lyrics with their report matrices and the slot and
  lane actions (SimultaneousArithmeticRealization §3.14).

The deck calculus of Layer 1 (budgets, the entropy preorder, good flows, independent products) is
built on the decks of PressureLawsAndTaggedPacketsPartV §§1.1 and 1.2, whose flows, contexts,
costs and flow laws (PressureLawsAndTaggedPackets §§1.7 and 1.8) are in neither pinned library; it
is a calculus serving the headlines, not a headline. The common lift of finitely many shards
(README 2.3(a)), the slack inequality `Safe(a, b, 0, 0, 2b)` for `0 ≤ a ≤ b ≤ 1/2` (README
3.7(b)) and the table fee (README 3.9(d)) are statable on Mathlib's finite types and reals, but
they are lemmas on the way to the headlines, not headline theorems, and they stay targets of the
README.
-/

namespace TauCetiRoadmap.SimultaneousArithmeticRealizationPartII

end TauCetiRoadmap.SimultaneousArithmeticRealizationPartII
