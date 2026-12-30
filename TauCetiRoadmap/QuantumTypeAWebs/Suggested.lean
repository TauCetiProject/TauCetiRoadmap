/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: The Tau Ceti contributors
-/
import Mathlib
import TauCeti.KnotTheory.Foam.WebExpr.Basic
import TauCeti.KnotTheory.Jimbo.Trace
import TauCeti.KnotTheory.Jimbo.Normalization

/-!
# Oriented gl(N) webs: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap. `sorry` is allowed in this human-owned roadmap
library: these are goals, not proofs.

The statements are made against the pinned Mathlib and Tau Ceti.

* **§0.1.** Rank-`N` words and raw webs on Foams §0.9's `TauCeti.WebBoundary ℕ` and
  `TauCeti.WebExpr ℕ`, and the erasure of `0`-labelled edges, all with real bodies.
  Conservation of weight is Tau Ceti's `TauCeti.WebExpr.weight_eq`, through
  `TauCeti.WebExpr.map` to `ℤ`.
* **§3.1.** Manin's `O_q(n)` as a `RingQuot` of `FreeAlgebra` by Brundan's relations (3-5), its
  coproduct and counit as algebra maps, with the facts that they respect (3-5) stated as targets
  of their own, coassociativity, and the basis of normally ordered monomials (3-10).
* **§6.4.** The Hopf-link value of `TauCeti.KnotTheory.jimboWeightedTrace`, proved, and the
  triviality of `TauCeti.MarkovBraid.jimboTrace` with one colour, a sanity check. Base change is
  Tau Ceti's `TauCeti.MarkovBraid.map_jimboTrace`.

Not stated: `OWeb_N` (§1.1) is a quotient of the linearization of `TauCeti.WebDiagramCat ℕ+` by
SpidersAndWebs §0.1's monoidal structure on `CategoryTheory.Free 𝕜 C` and its §0.2 tensor ideals.
Mathlib's `CategoryTheory.Free 𝕜 C` is linear but not monoidal, so at the pinned versions that
monoidal structure has no Lean carrier, and neither do `OWeb_N`, the representation functor
(Layer 2), the comparison with the `SL_N` spider and the presentation theorems (Layers 4–5) and
the crossings (§§6.1–6.3). Of Layer 3, this file states §3.1. The q-Schur algebra
`TauCeti.ConvolutionDual` A `O_q(n, r)` needs a `Coalgebra` structure on the degree-`r` part of
`Oq n`, whose axioms are themselves targets of §3.1, so it is not stated here; neither are the
standard q-Schur category, the Hecke action and the realization functor, which the README
specifies. The
quantum exterior algebra, `FundRep` and the `SL_N` spider are SpidersAndWebs' targets, and this
file does not restate them. The README specifies these milestones in prose.
-/

namespace TauCetiRoadmap.QuantumTypeAWebs

open TauCeti

/-! ## Layer 0 -/

/-- **§0.1.** A signed word has rank `N` when each of its labels lies in `{1, …, N}`. These are
the objects of `OWeb_N`. -/
def IsRankWord (N : ℕ) (s : WebBoundary ℕ) : Prop := ∀ x ∈ s, 1 ≤ x.1 ∧ x.1 ≤ N

/-- **§0.1.** A raw web has rank `N` when every edge carries a label in `{0, …, N}`; the
`0`-labelled edges are then erased by `eraseZero`. At a vertex the two small labels are bounded
by the large one. -/
def IsRankWeb (N : ℕ) : {s t : WebBoundary ℕ} → WebExpr ℕ s t → Prop
  | _, _, .id s => ∀ x ∈ s, x.1 ≤ N
  | _, _, .cup a _ | _, _, .cap a _ => a ≤ N
  | _, _, .merge (c := c) _ | _, _, .split (c := c) _ => c ≤ N
  | _, _, .comp f g => IsRankWeb N f ∧ IsRankWeb N g
  | _, _, .tensor f g => IsRankWeb N f ∧ IsRankWeb N g

/-- §0.1, check: the merge `1↑ 2↑ → 3↑` has rank `3`. -/
example : IsRankWeb 3 (WebExpr.merge (Λ := ℕ) (a := 1) (b := 2) (c := 3) rfl) := by
  simp [IsRankWeb]

/-- §0.1, check: the merge `1↑ 2↑ → 3↑` does not have rank `2`. -/
example : ¬ IsRankWeb 2 (WebExpr.merge (Λ := ℕ) (a := 1) (b := 2) (c := 3) rfl) := by
  simp [IsRankWeb]

/-- **§0.1.** Erase the `0`-labelled strands of a signed word. -/
def eraseZeroWord (s : WebBoundary ℕ) : WebBoundary ℕ := s.filter fun x => x.1 ≠ 0

/-- **§0.1.** Erasure of `0`-labelled strands commutes with concatenation of words. -/
theorem eraseZeroWord_append (s s' : WebBoundary ℕ) :
    eraseZeroWord s ++ eraseZeroWord s' = eraseZeroWord (s ++ s') := by
  simp [eraseZeroWord, List.filter_append]

/-- **§0.1.** Erasure of `0`-labelled strands is idempotent on words. -/
theorem eraseZeroWord_eraseZeroWord (s : WebBoundary ℕ) :
    eraseZeroWord (eraseZeroWord s) = eraseZeroWord s := by
  simp [eraseZeroWord, List.filter_filter]

/-- **§0.1.** Erasure of `0`-labelled edges of a raw web. A cup or cap with label `0` becomes the
empty web, and a vertex with a small label `0` becomes a straight strand. On composition and
tensor product it is defined componentwise, so compatibility with both holds by definition. -/
def eraseZero : {s t : WebBoundary ℕ} → WebExpr ℕ s t →
    WebExpr ℕ (eraseZeroWord s) (eraseZeroWord t)
  | _, _, .id s => .id _
  | _, _, .cup a b =>
      if ha : a = 0 then
        (WebExpr.id []).cast (by simp [eraseZeroWord]) (by simp [eraseZeroWord, ha])
      else (WebExpr.cup a b).cast (by simp [eraseZeroWord]) (by simp [eraseZeroWord, ha])
  | _, _, .cap a b =>
      if ha : a = 0 then
        (WebExpr.id []).cast (by simp [eraseZeroWord, ha]) (by simp [eraseZeroWord])
      else (WebExpr.cap a b).cast (by simp [eraseZeroWord, ha]) (by simp [eraseZeroWord])
  | _, _, .merge (a := a) (b := b) (c := c) h =>
      if ha : a = 0 then
        (WebExpr.id (eraseZeroWord [(c, true)])).cast
          (by subst ha; simp only [Nat.zero_add] at h; subst h; simp [eraseZeroWord]) rfl
      else if hb : b = 0 then
        (WebExpr.id (eraseZeroWord [(c, true)])).cast
          (by subst hb; simp only [Nat.add_zero] at h; subst h; simp [eraseZeroWord, ha]) rfl
      else
        have hc : c ≠ 0 := by omega
        (WebExpr.merge h).cast (by simp [eraseZeroWord, ha, hb]) (by simp [eraseZeroWord, hc])
  | _, _, .split (a := a) (b := b) (c := c) h =>
      if ha : a = 0 then
        (WebExpr.id (eraseZeroWord [(c, true)])).cast rfl
          (by subst ha; simp only [Nat.zero_add] at h; subst h; simp [eraseZeroWord])
      else if hb : b = 0 then
        (WebExpr.id (eraseZeroWord [(c, true)])).cast rfl
          (by subst hb; simp only [Nat.add_zero] at h; subst h; simp [eraseZeroWord, ha])
      else
        have hc : c ≠ 0 := by omega
        (WebExpr.split h).cast (by simp [eraseZeroWord, hc]) (by simp [eraseZeroWord, ha, hb])
  | _, _, .comp f g => (eraseZero f).comp (eraseZero g)
  | _, _, .tensor (s := s) (t := t) (s' := s') (t' := t') f g =>
      ((eraseZero f).tensor (eraseZero g)).cast (eraseZeroWord_append s s')
        (eraseZeroWord_append t t')

/-- **§0.1.** Erasure of `0`-labelled edges commutes with reversal. Induction on the expression;
the vertex cases exchange the merge and split branches. -/
theorem eraseZero_flip {s t : WebBoundary ℕ} (f : WebExpr ℕ s t) :
    eraseZero f.flip = (eraseZero f).flip := by
  sorry

/-- **§0.1.** Erasure of `0`-labelled edges is idempotent. -/
theorem eraseZero_eraseZero {s t : WebBoundary ℕ} (f : WebExpr ℕ s t) :
    eraseZero (eraseZero f) =
      (eraseZero f).cast (eraseZeroWord_eraseZeroWord s).symm
        (eraseZeroWord_eraseZeroWord t).symm := by
  sorry

/-- §0.1, check: erasing the `0`-labelled edge of the merge `0↑ 2↑ → 2↑` leaves the strand
`2↑`. -/
example : HEq (eraseZero (WebExpr.merge (Λ := ℕ) (a := 0) (b := 2) (c := 2) rfl))
    (WebExpr.id (Λ := ℕ) [(2, true)]) := by
  simp only [eraseZero, eraseZeroWord, ↓reduceDIte]
  rfl

/-! ## Layer 3 -/

section Layer3

open LaurentPolynomial TensorProduct

variable (n : ℕ)

/-- **§3.1.** Brundan's relations (3-5) on the generators `x (i, j)` of `O_q(n)`, over
`A = ℤ[q, q⁻¹]` with `q = T 1`. Indices run over `Fin n`, so `i` here is `i + 1` in the README. -/
inductive OqRel :
    FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n) →
      FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n) → Prop
  /-- `x_(i,j) x_(k,l) = x_(k,l) x_(i,j)` for `i < k` and `j > l`. -/
  | comm {i j k l : Fin n} (h₁ : i < k) (h₂ : l < j) :
      OqRel (FreeAlgebra.ι _ (i, j) * FreeAlgebra.ι _ (k, l))
        (FreeAlgebra.ι _ (k, l) * FreeAlgebra.ι _ (i, j))
  /-- `x_(i,j) x_(k,l) = x_(k,l) x_(i,j) − (q − q⁻¹) x_(i,l) x_(k,j)` for `i > k` and `j > l`. -/
  | cross {i j k l : Fin n} (h₁ : k < i) (h₂ : l < j) :
      OqRel (FreeAlgebra.ι _ (i, j) * FreeAlgebra.ι _ (k, l))
        (FreeAlgebra.ι _ (k, l) * FreeAlgebra.ι _ (i, j) -
          (T 1 - T (-1) : LaurentPolynomial ℤ) • (FreeAlgebra.ι _ (i, l) * FreeAlgebra.ι _ (k, j)))
  /-- `x_(i,j) x_(i,l) = q⁻¹ x_(i,l) x_(i,j)` for `j > l`. -/
  | row {i j l : Fin n} (h : l < j) :
      OqRel (FreeAlgebra.ι _ (i, j) * FreeAlgebra.ι _ (i, l))
        ((T (-1) : LaurentPolynomial ℤ) • (FreeAlgebra.ι _ (i, l) * FreeAlgebra.ι _ (i, j)))
  /-- `x_(i,j) x_(k,j) = q x_(k,j) x_(i,j)` for `i < k`. -/
  | col {i j k : Fin n} (h : i < k) :
      OqRel (FreeAlgebra.ι _ (i, j) * FreeAlgebra.ι _ (k, j))
        ((T 1 : LaurentPolynomial ℤ) • (FreeAlgebra.ι _ (k, j) * FreeAlgebra.ι _ (i, j)))

/-- **§3.1.** Manin's quantized coordinate algebra `O_q(n)`, in Brundan's conventions. -/
def Oq : Type := RingQuot (OqRel n)

/-- `O_q(n)` is a ring, as a `RingQuot`. -/
noncomputable instance : Ring (Oq n) := inferInstanceAs (Ring (RingQuot (OqRel n)))

/-- `O_q(n)` is an `A`-algebra, as a `RingQuot` of an `A`-algebra. -/
noncomputable instance : Algebra (LaurentPolynomial ℤ) (Oq n) :=
  inferInstanceAs (Algebra (LaurentPolynomial ℤ) (RingQuot (OqRel n)))

/-- The generator `x_(i,j)` of `O_q(n)`. -/
noncomputable def Oq.x (i j : Fin n) : Oq n :=
  RingQuot.mkAlgHom (LaurentPolynomial ℤ) (OqRel n) (FreeAlgebra.ι _ (i, j))

/-- **§3.1.** The coproduct `Δ(x_(i,k)) = Σ_j x_(i,j) ⊗ x_(j,k)` (Brundan (3-6)) on the free
algebra. -/
noncomputable def Oq.comulFree :
    FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n) →ₐ[LaurentPolynomial ℤ]
      Oq n ⊗[LaurentPolynomial ℤ] Oq n :=
  FreeAlgebra.lift (LaurentPolynomial ℤ) fun p => ∑ j, Oq.x n p.1 j ⊗ₜ Oq.x n j p.2

/-- **§3.1.** The coproduct respects the relations (3-5). Check each relation on the generators.
For `n = 2`, write `a, b, c, d` for the README's `x_(1,1), x_(1,2), x_(2,1), x_(2,2)`; the `cross`
case is then `Δ(d) Δ(a) = Δ(a) Δ(d) − (q − q⁻¹) Δ(c) Δ(b)` in `O_q(2) ⊗ O_q(2)`. -/
theorem Oq.comulFree_rel ⦃a b : FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n)⦄
    (h : OqRel n a b) : Oq.comulFree n a = Oq.comulFree n b := by
  sorry

/-- **§3.1.** The coproduct `Δ(x_(i,k)) = Σ_j x_(i,j) ⊗ x_(j,k)` (Brundan (3-6)) as an algebra
map. -/
noncomputable def Oq.comulAlgHom : Oq n →ₐ[LaurentPolynomial ℤ] Oq n ⊗[LaurentPolynomial ℤ] Oq n :=
  RingQuot.liftAlgHom (LaurentPolynomial ℤ) ⟨Oq.comulFree n, Oq.comulFree_rel n⟩

/-- **§3.1.** The counit `ε(x_(i,j)) = δ_(i,j)` (Brundan (3-6)) on the free algebra. -/
noncomputable def Oq.counitFree :
    FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n) →ₐ[LaurentPolynomial ℤ]
      LaurentPolynomial ℤ :=
  FreeAlgebra.lift (LaurentPolynomial ℤ) fun p => if p.1 = p.2 then 1 else 0

/-- **§3.1.** The counit respects the relations (3-5). In the `cross` case,
`δ_(i,l) δ_(k,j) = 0` when `i > k` and `j > l`. -/
theorem Oq.counitFree_rel ⦃a b : FreeAlgebra (LaurentPolynomial ℤ) (Fin n × Fin n)⦄
    (h : OqRel n a b) : Oq.counitFree n a = Oq.counitFree n b := by
  sorry

/-- **§3.1.** The counit `ε(x_(i,j)) = δ_(i,j)` (Brundan (3-6)) as an algebra map. -/
noncomputable def Oq.counitAlgHom : Oq n →ₐ[LaurentPolynomial ℤ] LaurentPolynomial ℤ :=
  RingQuot.liftAlgHom (LaurentPolynomial ℤ) ⟨Oq.counitFree n, Oq.counitFree_rel n⟩

/-- **§3.1.** The coproduct is coassociative. -/
theorem Oq.comul_coassoc :
    (TensorProduct.assoc (LaurentPolynomial ℤ) (Oq n) (Oq n) (Oq n)).toLinearMap ∘ₗ
        TensorProduct.map (Oq.comulAlgHom n).toLinearMap LinearMap.id ∘ₗ
          (Oq.comulAlgHom n).toLinearMap =
      TensorProduct.map LinearMap.id (Oq.comulAlgHom n).toLinearMap ∘ₗ
        (Oq.comulAlgHom n).toLinearMap := by
  sorry

/-- **§3.1, basis.** The normally ordered monomial `x_M` (Brundan (3-10), (3-14)) of an exponent
matrix `M`: the product of the `x_(i,j) ^ M i j`, with `j` increasing and, for equal `j`, `i`
decreasing. The monomials with `Σ M i j = r` are those of `O_q(n, r)`. -/
noncomputable def Oq.normalMonomial (M : Fin n → Fin n → ℕ) : Oq n :=
  ((List.finRange n).flatMap fun j =>
    (List.finRange n).reverse.map fun i => Oq.x n i j ^ M i j).prod

/-- **§3.1, basis.** The normally ordered monomials are linearly independent over `A`. Realize
`O_q(n)` as a braided tensor product of quantum symmetric algebras (Brundan 2006, §6). -/
theorem Oq.linearIndependent_normalMonomial :
    LinearIndependent (LaurentPolynomial ℤ) (Oq.normalMonomial n) := by
  sorry

/-- **§3.1, basis.** The normally ordered monomials span `O_q(n)` over `A`: straighten with the
relations (3-5). -/
theorem Oq.span_normalMonomial :
    Submodule.span (LaurentPolynomial ℤ) (Set.range (Oq.normalMonomial n)) = ⊤ := by
  sorry

end Layer3

/-! ## Layer 6 -/

open KnotTheory

variable {R : Type*} [CommRing R]

/-- §6.4, check: the Hopf link. `cl₁(σ₁²) = [N]² + (q − q⁻¹) q^N [N]`, with `[N]` the sum of
the Jimbo weights, by the skein relation at `σ₁ · σ₁ · 1`. -/
example (N : ℕ) (q : Rˣ) :
    jimboWeightedTrace (N := N) q (BraidGroup.sigma (0 : Fin (2 - 1)) ^ 2) =
      (∑ a : Fin N, jimboWeight q a) ^ 2 +
        ((q : R) - ↑q⁻¹) * ↑(q ^ N) * ∑ a : Fin N, jimboWeight q a := by
  have h := jimboWeightedTrace_skein (N := N) q (BraidGroup.sigma (0 : Fin (2 - 1))) 1 0
  simp only [mul_one, mul_inv_cancel, jimboWeightedTrace_one,
    jimboWeightedTrace_sigma_two] at h
  rw [sq, h]
  ring

/-- §6.4, sanity check `N = 1`, not a milestone. With one colour the normalized Jimbo trace is
`1` for every Markov braid: `β_(1,1) = q·id` and the weight is `1`, so the writhe factor cancels
the trace. -/
theorem jimboTrace_one_colour (β : MarkovBraid) (q : Rˣ) :
    β.jimboTrace (N := 1) q = 1 := by
  sorry

end TauCetiRoadmap.QuantumTypeAWebs
