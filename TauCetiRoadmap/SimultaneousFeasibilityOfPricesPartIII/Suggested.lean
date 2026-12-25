module

import Mathlib.Algebra.BigOperators.Expect

/-!
# Simultaneous feasibility of prices, part III: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need. None of the four headline theorems is statable at the
pins, so nothing is stated here; each remains a target of the README:

* the twelve laws at a state (README 5.15(a)), with the empty state (README 5.15(b) and (c)): if
  an expedition `D` is ready, the wallet of every state of `D` satisfies the twelve laws of a sound
  wallet for the extra of `D`; for every expedition the empty stage is a state, whose wallet has
  ink 0 and spent `ht(y)`. It lacks palettes, wallets and the twelve laws
  (SimultaneousFeasibilityOfPrices §§1.6, 3.11 and 3.12), and the traces, limiting prices and
  entropy at a foot (ActivationOfProjectedProducts §§3.6–3.8 and 4.11) on which expeditions and
  readiness (README 2.5 and 2.6), stages and states (README 3.8), the wallet of a stage
  (README 4.12) and the extra (README 2.7) are built.
* soundness under every supply (README 3.10): if `D` is ready, `S` is a state and `S` opens `T`,
  then `T` is sound. It lacks traces and their steps, start traces and prices
  (ActivationOfProjectedProducts §§3.6–4.11), seats and permutations of roots
  (ActivationOfProjectedProducts §5.12) and the wallet catalog with its ports
  (SimultaneousFeasibilityOfPrices §3.11).
* the reverse estimate for every working machine (README 4.13(f)(ii), with its ready form
  4.13(b)): if the machine works, `φ ≥ 0`, the shape `α` has `Forward(α, φ)` and `Active(α, ψ)`,
  `x` is typed on `α` and live at `G`, `τ` is good for `G` and `f` is a seat of fuel off the roots
  of `τ`, then `H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + ψ + 6φ`. It lacks environments, stations
  and seats (ActivationOfProjectedProducts §§1.1, 1.2 and 5.12), appending at a fee and liveness
  (its §3.8), the entropy at a foot (its §4.11), and the shapes of a grid
  (SimultaneousFeasibilityOfPrices §1.1), on which machines (README 2.4) are built.
* the triangle (README 4.13(c)): for signals `x`, `x′`, `z` into an abelian group, an exact test
  `A` with `A@0 = A`, a trace `τ` good for `G = A + z` and `x`, `x′` live at `A`,
  `H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1))`. It lacks reads and tests with
  depths (PressureLawsAndTaggedPackets §1.6), traces, their cold prices and feet
  (ActivationOfProjectedProducts §§3.6 and 3.7), liveness (its §3.8) and the entropy at a foot
  (its §4.11).

Neither pinned library has a trace, a limiting price of a test on a trace, or the palettes and
wallets of SimultaneousFeasibilityOfPrices; stating them here would be a long encoding of the
definitions of those roadmaps, not a carrier of the pinned libraries. The counting fact behind
availability (README 3.9(a)) is a step of a route, not a headline theorem.
-/

namespace TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII

end TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII
