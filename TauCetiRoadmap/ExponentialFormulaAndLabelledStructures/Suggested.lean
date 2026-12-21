import Mathlib
import TauCeti.GroupTheory.Perm.OrbitCount.Basic

/-!
# The exponential formula and labelled structures: target signatures

The roadmap is `README.md`; this file is not the roadmap. It gives suggested forms of the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry` except the sanity check
`egf_add`, and is not an exhaustive checklist. It has the five definitions they need: the
exponential generating function of a sequence (`egf`), the sum over the set partitions of `Fin n` of
the product of weights of the block sizes (`blockProductSum`), the sum over the permutations of a
finite type of the product of weights of their cycle lengths and number of cycles (`permSum`), the
series `∑_{m ≥ 1} f(m) Xᵐ/m` (`cycleSeries`), and classes of labelled graphs that are closed under
isomorphism and determined by their connected components (`ComponentClosedGraphClass`). Every
headline theorem of the README is stated here.

Formal power series are Mathlib's `PowerSeries`; the exponential of a series `C` with constant
coefficient zero is the substitution `(PowerSeries.exp R).subst C`, and its logarithm the series
`PowerSeries.logOf`. Set partitions are Mathlib's `Finpartition`; a labelled graph on `n`
vertices is a `SimpleGraph (Fin n)`.
-/

namespace TauCetiRoadmap.ExponentialFormulaAndLabelledStructures

open PowerSeries Finset

/-! ## Layer 1: the exponential formula for block weights -/

/-- 1.1 The exponential generating function `∑ aₙ Xⁿ / n!` of a sequence `a` with values in a
`ℚ`-algebra. -/
noncomputable def egf {R : Type*} [CommRing R] [Algebra ℚ R] (a : ℕ → R) : PowerSeries R :=
  PowerSeries.mk fun n => algebraMap ℚ R (1 / (n.factorial : ℚ)) * a n

/-- 1.1 The block-product sum of a weight sequence `c`: the sum, over all set partitions `P` of
`Fin n`, of the product over the blocks `B` of `P` of `c (#B)`. For `n = 0` the only partition is
the empty one and the value is `1`. -/
def blockProductSum {R : Type*} [CommSemiring R] (c : ℕ → R) (n : ℕ) : R :=
  ∑ P : Finpartition (univ : Finset (Fin n)), ∏ B ∈ P.parts, c B.card

/-- 1.1 The exponential formula (Flajolet–Sedgewick, Theorem II.1, the constructions `SET_k`
and `SET`; Wilf, Theorem 3.4.1). If `c 0 = 0`, then for all `n` and `k` the block-product sum
restricted to partitions with exactly `k` blocks is `n! [Xⁿ] C^k / k!`, where `C` is the
exponential generating function of `c`; and the exponential generating function of the
block-product sum is `exp C`. -/
theorem exponential_formula {R : Type*} [CommRing R] [Algebra ℚ R] (c : ℕ → R) (hc : c 0 = 0) :
    (∀ n k : ℕ, (k.factorial : R) *
        ∑ P ∈ (univ : Finset (Finpartition (univ : Finset (Fin n)))).filter
          (fun P => P.parts.card = k), ∏ B ∈ P.parts, c B.card =
      (n.factorial : R) * coeff n (egf c ^ k)) ∧
    egf (blockProductSum c) = (exp R).subst (egf c) := by
  sorry

/-- 1.2 The derivative form of the exponential formula (Wilf, Theorem 3.10.1): for every
weight sequence `c` and every `n`,
`n · h(n) = ∑_{k=0}^{n} (n choose k) · k · c(k) · h(n − k)` with `h` the block-product sum. -/
theorem mul_blockProductSum {R : Type*} [CommSemiring R] (c : ℕ → R) (n : ℕ) :
    (n : R) * blockProductSum c n =
      ∑ k ∈ range (n + 1), (n.choose k : R) * k * c k * blockProductSum c (n - k) := by
  sorry

/-- 1.2 Relabelling: a sum over the partitions of a finite set that depends only on the number and
the sizes of the blocks depends only on the number of elements. For `g = 1` the right side is
`blockProductSum c #s`. -/
theorem sum_finpartition_eq_blockProductSum {R α : Type*} [CommSemiring R] [DecidableEq α]
    (c g : ℕ → R) (s : Finset α) :
    ∑ P : Finpartition s, g #P.parts * ∏ B ∈ P.parts, c #B =
      ∑ P : Finpartition (univ : Finset (Fin #s)), g #P.parts * ∏ B ∈ P.parts, c #B := by
  sorry

section Operations

variable {R : Type*} [CommRing R] [Algebra ℚ R]

/-- 1.3 `egf (a + b) = egf a + egf b`: a sanity check of the definition, proved here. -/
theorem egf_add (a b : ℕ → R) : egf (a + b) = egf a + egf b := by
  ext n
  simp [egf, mul_add]

/-- 1.3 Multiplication by `X`: the sequence becomes `n ↦ n · a (n - 1)`. At `n = 0` the factor `n`
makes the value `0`. -/
theorem X_mul_egf (a : ℕ → R) : X * egf a = egf fun n => (n : R) * a (n - 1) := by
  sorry

/-- 1.3 Differentiation shifts the sequence. -/
theorem derivative_egf (a : ℕ → R) : derivative (egf a) = egf fun n => a (n + 1) := by
  sorry

/-- 1.3 The operator `X · d⁄dX` multiplies the `n`-th term by `n`. -/
theorem X_mul_derivative_egf (a : ℕ → R) :
    X * derivative (egf a) = egf fun n => (n : R) * a n := by
  sorry

/-- 1.3 The product of `k` exponential generating functions: the sum over the weak ordered
partitions of `Fin n` into `k` blocks, that is, over the maps `Fin n → Fin k`. -/
theorem prod_egf {k : ℕ} (f : Fin k → ℕ → R) :
    ∏ i, egf (f i) = egf fun n => ∑ c : Fin n → Fin k, ∏ i, f i #{x | c x = i} := by
  sorry

/-- 1.4 The two recurrences that follow from `egf h = exp (egf f)`. -/
theorem succ_eq_sum_of_egf_eq_exp {f h : ℕ → R} (hf : f 0 = 0)
    (hh : egf h = (exp R).subst (egf f)) (n : ℕ) :
    h (n + 1) = ∑ k ∈ range (n + 1), (n.choose k : R) * h k * f (n + 1 - k) ∧
    f (n + 1) = h (n + 1) - ∑ k ∈ Ioc 0 n, (n.choose k : R) * h k * f (n + 1 - k) := by
  sorry

end Operations

/-! ## Layer 2: set partitions and permutations -/

/-- 2.1 The Stirling number of the second kind counts set partitions: for every finite set `s`
and every `k`, the number of partitions of `s` with exactly `k` blocks is `S(#s, k)`, Mathlib's
`Nat.stirlingSecond`. -/
theorem card_finpartition_filter_card_parts {α : Type*} [DecidableEq α] (s : Finset α) (k : ℕ) :
    ((univ : Finset (Finpartition s)).filter (fun P => P.parts.card = k)).card =
      Nat.stirlingSecond s.card k := by
  sorry

/-- 2.2 Exponential generating functions of the Stirling numbers of the second kind and of the
Bell numbers (Flajolet–Sedgewick, §II.3.1; Wilf, (3.6.1)–(3.6.2)): for every `k`,
`k! · ∑ₙ S(n, k) Xⁿ / n! = (eˣ − 1)^k`, and `∑ₙ Bₙ Xⁿ / n! = exp (eˣ − 1)`, with `Bₙ`
Mathlib's `Nat.bell`. -/
theorem egf_stirlingSecond_and_bell :
    (∀ k : ℕ, (k.factorial : ℚ) • egf (fun n => (Nat.stirlingSecond n k : ℚ)) =
      (exp ℚ - 1) ^ k) ∧
    egf (fun n => (Nat.bell n : ℚ)) = (exp ℚ).subst (exp ℚ - 1) := by
  sorry

/-- 2.3 Permutations with restricted cycle lengths (Flajolet–Sedgewick, Proposition II.4;
Wilf, §3.5 and Theorem 3.8.1): for every predicate `p` on cycle lengths, the exponential
generating function of the numbers of permutations of `Fin n` all of whose cycles, fixed points
included, have a length satisfying `p` is `exp (∑_{m ≥ 1, p m} Xᵐ / m)`. The cycle of `σ` through
`i` has length `Function.minimalPeriod σ i`. -/
theorem egf_card_perm_cycle_lengths (p : ℕ → Prop) [DecidablePred p] :
    egf (fun n => (Nat.card {σ : Equiv.Perm (Fin n) //
        ∀ i, p (Function.minimalPeriod σ i)} : ℚ)) =
      (exp ℚ).subst (PowerSeries.mk fun m => if m ≠ 0 ∧ p m then (1 / (m : ℚ)) else 0) := by
  sorry

/-- 2.4 The permutations whose cycles, fixed points included, are the blocks of `P`. -/
theorem card_perm_orbit_eq {α : Type*} [Fintype α] [DecidableEq α]
    (P : Finpartition (univ : Finset α)) :
    Nat.card {σ : Equiv.Perm α // ∀ i j, (∃ k : ℤ, (σ ^ k) i = j) ↔ ∃ B ∈ P.parts, i ∈ B ∧ j ∈ B} =
      ∏ B ∈ P.parts, (B.card - 1).factorial := by
  sorry

/-- 2.4 The permutation sum `P_{f,g}(α) = ∑_σ g(ℓ(σ)) ∏_m f(m)`, the product over the lengths `m` of
the cycles of `σ`, fixed points included, and `ℓ(σ)` the number of cycles, which is Tau Ceti's
`TauCeti.orbitCount σ` by `Equiv.Perm.orbitCount_eq_card_parts_partition`. -/
def permSum {R : Type*} [CommRing R] (f g : ℕ → R) (α : Type*) [Fintype α] [DecidableEq α] : R :=
  ∑ σ : Equiv.Perm α, g (Multiset.card σ.partition.parts) * (σ.partition.parts.map f).prod

/-- 2.4 `L_f = ∑_{m ≥ 1} f(m) Xᵐ/m`. -/
noncomputable def cycleSeries {R : Type*} [CommRing R] [Algebra ℚ R] (f : ℕ → R) :
    PowerSeries R :=
  PowerSeries.mk fun m => if m = 0 then 0 else algebraMap ℚ R (1 / (m : ℚ)) * f m

/-- 2.4 `P_{f,g}(α)` depends only on `card α`. -/
theorem permSum_congr {R : Type*} [CommRing R] (f g : ℕ → R) {α β : Type*} [Fintype α]
    [DecidableEq α] [Fintype β] [DecidableEq β] (h : Fintype.card α = Fintype.card β) :
    permSum f g α = permSum f g β := by
  sorry

/-- 2.4 The compositional form (Stanley EC2, Corollary 5.1.8): the exponential generating function
of the permutation sums is that of `g`, evaluated at the series `L_f = ∑_{m ≥ 1} f(m) Xᵐ/m`. -/
theorem egf_permSum {R : Type*} [CommRing R] [Algebra ℚ R] (f g : ℕ → R) :
    egf (fun n => permSum f g (Fin n)) = (egf g).subst (cycleSeries f) := by
  sorry

/-- 2.4 The exponential form (Stanley EC2, Corollary 5.1.9, and EC1, Theorem 1.3.3): weighting each
permutation by the product of `t(m)` over its cycle lengths `m` gives the exponential generating
function `exp (∑_{m ≥ 1} t(m) Xᵐ/m)`. -/
theorem egf_sum_prod_cycleWeight {R : Type*} [CommRing R] [Algebra ℚ R] (t : ℕ → R) :
    egf (fun n => ∑ σ : Equiv.Perm (Fin n), (σ.partition.parts.map t).prod) =
      (PowerSeries.exp R).subst (cycleSeries t) := by
  sorry

/-! ## Layer 3: labelled graphs -/

/-- 3.1 A class of labelled graphs closed under components: a property `Mem` of simple graphs on
`Fin n`, for every `n`, that is invariant under graph isomorphism and holds for a graph exactly
when every connected component, as an induced subgraph, is isomorphic to a member of the class. -/
structure ComponentClosedGraphClass where
  /-- Membership of a graph on `Fin n`. -/
  Mem : ∀ {n : ℕ}, SimpleGraph (Fin n) → Prop
  /-- Membership is invariant under graph isomorphism. -/
  mem_iff_of_iso : ∀ {m n : ℕ} {G : SimpleGraph (Fin m)} {H : SimpleGraph (Fin n)},
    Nonempty (G ≃g H) → (Mem G ↔ Mem H)
  /-- A graph is a member exactly when each of its connected components is. -/
  mem_iff_forall_component : ∀ {n : ℕ} (G : SimpleGraph (Fin n)),
    Mem G ↔ ∀ C : G.ConnectedComponent,
      ∃ (m : ℕ) (H : SimpleGraph (Fin m)), Nonempty (G.induce C.supp ≃g H) ∧ Mem H

/-- 3.1 The exponential formula for a class of labelled graphs closed under components (Wilf,
Theorem 3.4.1 for the family of §3.3, Example 1; Flajolet–Sedgewick, Example II.15). With `D`
the exponential generating function of the connected members, the number of members on `Fin n`
with exactly `k` connected components is `n! [Xⁿ] D^k / k!`, and the exponential generating
function of all members is `exp D`. -/
theorem ComponentClosedGraphClass.exponential_formula (𝒢 : ComponentClosedGraphClass) :
    (∀ n k : ℕ, (k.factorial : ℚ) *
        (Nat.card {G : SimpleGraph (Fin n) // 𝒢.Mem G ∧ Nat.card G.ConnectedComponent = k} : ℚ) =
      (n.factorial : ℚ) *
        coeff n (egf (fun m => (Nat.card {G : SimpleGraph (Fin m) //
          G.Connected ∧ 𝒢.Mem G} : ℚ)) ^ k)) ∧
    egf (fun n => (Nat.card {G : SimpleGraph (Fin n) // 𝒢.Mem G} : ℚ)) =
      (exp ℚ).subst (egf fun m => (Nat.card {G : SimpleGraph (Fin m) //
        G.Connected ∧ 𝒢.Mem G} : ℚ)) := by
  sorry

/-- 3.2 Connected labelled graphs (Flajolet–Sedgewick, Example II.15, (57); Wilf, §3.10): the
exponential generating function of the numbers of connected simple graphs on `Fin n` is the
logarithm of `∑ₙ 2^(n choose 2) Xⁿ / n!`. -/
theorem egf_card_connected :
    egf (fun n => (Nat.card {G : SimpleGraph (Fin n) // G.Connected} : ℚ)) =
      logOf (egf fun n => ((2 : ℚ) ^ n.choose 2)) := by
  sorry

/-- 3.3 Two-regular labelled graphs (Wilf, §3.9; Flajolet–Sedgewick, Note II.22): there are
`(m − 1)! / 2` connected simple graphs on `Fin m` in which every vertex has exactly two neighbours
when `m ≥ 3`, and none when `m ≤ 2`; and the exponential generating function of all such graphs
is `exp (∑_{m ≥ 3} Xᵐ / (2m))`. -/
theorem card_two_regular :
    (∀ m : ℕ, Nat.card {G : SimpleGraph (Fin m) //
        G.Connected ∧ ∀ v, (G.neighborSet v).ncard = 2} =
      if 3 ≤ m then (m - 1).factorial / 2 else 0) ∧
    egf (fun n => (Nat.card {G : SimpleGraph (Fin n) //
        ∀ v, (G.neighborSet v).ncard = 2} : ℚ)) =
      (exp ℚ).subst (PowerSeries.mk fun m => if 3 ≤ m then (1 / (2 * m : ℚ)) else 0) := by
  sorry

/-- 3.4 Labelled bipartite graphs (Wilf, Theorem 3.11.1; Flajolet–Sedgewick, Note II.27): the
square of the exponential generating function of the numbers of two-colourable simple graphs on
`Fin n` is the exponential generating function of `γₙ = ∑ₖ (n choose k) 2^(k (n − k))`. -/
theorem egf_card_colorable_two_sq :
    egf (fun n => (Nat.card {G : SimpleGraph (Fin n) // G.Colorable 2} : ℚ)) ^ 2 =
      egf fun n => ∑ k ∈ range (n + 1), ((n.choose k : ℚ) * 2 ^ (k * (n - k))) := by
  sorry

end TauCetiRoadmap.ExponentialFormulaAndLabelledStructures
