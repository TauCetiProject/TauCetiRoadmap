import TauCetiRoadmap.BrownianSnake.Suggested

/-!
# Positive labelled plane trees

**This file is not the roadmap.** The README is definitive. These are suggested
interfaces. The theorems with `sorry` are targets. The roadmap import keeps exactly
the labelled trees, CVS convention, rescaling, reconstruction and normalized law
used in BrownianSnake. The excursion theory enters through theorems about this law.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped BoundedContinuousFunction unitInterval
open TauCetiRoadmap.BienaymeGaltonWatsonTrees TauCetiRoadmap.PlanarMaps
open TauCetiRoadmap.ContinuumRandomTrees TauCetiRoadmap.BrownianSnake

namespace TauCetiRoadmap.PositiveLabelledTrees

/-! ## Layer 1. Conditioning and the minimum corners -/

/-- §1.1. Shift on vertices by the starting label and test strict positivity.
The arguments of `positive` and `positiveLaw` are edges, then start.
PlanarMaps' `positiveLabelCount` takes the start first. -/
def positive (n i : ℕ) : Set (LabelledTree n) :=
  {x | ∀ v ∈ x.1.1.vertices, 0 < (i : ℤ) + x.1.2 v}

/-- §1.1. Check the order of the two natural parameters at the supplier boundary. -/
theorem card_positive (n i : ℕ) :
    Nat.card ↥(positive n i) = positiveLabelCount i n := rfl

/-- §1.1. Uniform positive tree law, retaining the zero-root storage convention. -/
def positiveLaw (n i : ℕ) : Measure (LabelledTree n) := uniformOn (positive n i)

/-- §1.1. Shift back to physical labels before rescaling. -/
def shifted {n : ℕ} (i : ℕ) (x : LabelledTree n) : C(I, ℝ) × C(I, ℝ) :=
  ((scaledContours x).1, (scaledContours x).2 + ContinuousMap.const I (labelScale n * i))

/-- §1.1. Integer height and shifted label of a contour visit. -/
def visit {n : ℕ} (x : LabelledTree n) (k : ℕ) : ℕ × ℤ :=
  let v := contourAddr x.1.1 k
  (v.length, 1 + x.1.2 v)

/-- §1.1. Shifted ancestral label at depth j, extended by the tip above its lifetime. -/
def ancestor {n : ℕ} (x : LabelledTree n) (k j : ℕ) : ℤ :=
  1 + x.1.2 ((contourAddr x.1.1 k).take j)

/-- §1.1. Exact conditioning probability at one and normalization at any positive start. -/
theorem positiveLaw_spec (n : ℕ) :
    (uniformOn (Set.univ : Set (LabelledTree n))).real (positive n 1) = 2 / ((n : ℝ) + 2) ∧
    ∀ i : ℕ, 0 < i → IsProbabilityMeasure (positiveLaw n i) ∧
      positiveLaw n i = (uniformOn Set.univ)[|positive n i] :=
  sorry

/-- §1.1. Rooted planar quadrangulations with the same darts as `PointedQuad`. -/
abbrev RootedQuad {n : ℕ} (hn : 1 ≤ n) : Type :=
  RootedClass (D := Fin (4 * n)) (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation) ⟨0, by omega⟩

/-- §1.1. Forget the marked vertex while keeping the root dart. -/
def forgetMark {n : ℕ} (hn : 1 ≤ n) : PointedQuad hn → RootedQuad hn :=
  Quot.lift (fun q ↦ Quot.mk _ q.1) (by
    rintro x y ⟨τ, hr, hm, _⟩
    exact Quot.sound ⟨τ, hr, hm⟩)

/-- §1.1. Degree of a rooted map at the tail of its distinguished dart. -/
def rootDegree {D : Type*} [Fintype D] [DecidableEq D]
    {P : CombinatorialMap D → Prop} {r : D} (m : RootedClass P r) : ℕ :=
  (Quot.out m).1.vertexDegree r

/-- §1.1. Root degree agrees with the reading on every representative. -/
theorem rootDegree_mk {D : Type*} [Fintype D] [DecidableEq D]
    (P : CombinatorialMap D → Prop) (r : D) (M : CombinatorialMap D) (hM : P M) :
    rootDegree (P := P) (r := r) (Quot.mk _ ⟨M, hM⟩) = M.vertexDegree r :=
  sorry

/-- §1.1. The pointed classes in which the mark is the root tail. -/
def atRoot {n : ℕ} (hn : 1 ≤ n) : Set (PointedQuad hn) :=
  {q | (Quot.out q).1.1.σ.SameCycle (Quot.out q).2 ⟨0, by omega⟩}

/-- §1.1. Membership depends on the marked vertex, independently of its representative. -/
theorem atRoot_mk {n : ℕ} (hn : 1 ≤ n) (M : CombinatorialMap (Fin (4 * n)))
    (hM : M.IsPlanar ∧ M.IsQuadrangulation) (d : Fin (4 * n)) :
    Quot.mk _ (⟨M, hM⟩, d) ∈ atRoot hn ↔ M.σ.SameCycle d ⟨0, by omega⟩ :=
  sorry

/-- §1.1. Forgetting the root-tail mark gives exactly the unpointed rooted classes. -/
theorem existsUnique_rootEquiv {n : ℕ} (hn : 1 ≤ n) :
    ∃! e : ↥(atRoot hn) ≃ RootedQuad hn, ∀ q, e q = forgetMark hn q.val :=
  sorry

/-- §1.1. All minimum corners, keeping separate visits to the same vertex. -/
def minima {n : ℕ} (x : LabelledTree n) : Set (Fin (2 * n)) :=
  {i | ∀ j : Fin (2 * n), contourLabel x.1.1 x.1.2 i ≤ contourLabel x.1.1 x.1.2 j}

/-- §1.1. Translate by one and take the ascending sign to read a uniform rooted map
with its tail marked. The degree of this vertex counts the minimal corners. -/
theorem cvs_atRoot {n : ℕ} (hn : 1 ≤ n) (f : LabelledTree n × Bool ≃ PointedQuad hn)
    (hf : IsCVSEquiv hn f) :
    (positiveLaw n 1).map (fun x ↦ f (x, true)) = uniformOn (atRoot hn) ∧
    ∀ x ∈ positive n 1, rootDegree (forgetMark hn (f (x, true))) = Nat.card (minima x) :=
  sorry

/-- §1.2. The total number of corners at root vertices in rooted maps of size n
is bounded by the count of rooted maps of size n+1. -/
theorem root_corner_count_le {n : ℕ} (hn : 1 ≤ n) :
    let r : Fin (2 * n) := ⟨0, by omega⟩
    let M := RootedClass (D := Fin (2 * n)) (fun Q ↦ Q.IsPlanar) r
    Nat.card (Σ m : M, Fin (rootDegree m)) ≤
      Nat.card (RootedClass (D := Fin (2 * (n + 1))) (fun Q ↦ Q.IsPlanar) ⟨0, by omega⟩) :=
  sorry

/-- §1.2. The mean number of minimum corners under positivity is at most the ratio
of two consecutive rooted map counts. -/
theorem mean_minima_le {n : ℕ} (hn : 1 ≤ n) :
    (∫ x, (Nat.card (minima x) : ℝ) ∂positiveLaw n 1) ≤
      6 * (2 * (n : ℝ) + 1) / ((n : ℝ) + 3) :=
  sorry

/-- §1.3. Unrestricted tree followed by a uniform choice among its minimizing corners. -/
def rotatedLaw (n : ℕ) : Measure (C(I, ℝ) × C(I, ℝ)) :=
  (uniformOn (Set.univ : Set (LabelledTree n))).bind fun x ↦
    (uniformOn (minima x)).map fun i ↦ reroot (cornerTime i) (scaledContours x)

/-- §1.3. Finite comparison on the scale of the unshifted labels. -/
theorem positive_comparison {n : ℕ} (hn : 1 ≤ n) (A : Set (C(I, ℝ) × C(I, ℝ)))
    (hA : MeasurableSet A) :
    ((positiveLaw n 1).real (scaledContours ⁻¹' A)) ^ 2 ≤
      9 * (rotatedLaw n).real A :=
  sorry

/-- §1.3. The law obtained from uniform minimizer sampling has a unique weak limit. -/
theorem tendsto_rotated (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (F : C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ p, F p ∂rotatedLaw n) atTop
      (𝓝 (∫ p, F (reroot (firstArgmin p.2) p) ∂μ)) :=
  sorry

/-- §1.3. On every closed interior interval the scaled unshifted labels stay
away from zero in probability, uniformly for large sizes. -/
theorem interior_positivity (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) (1 / 2)) :
    Tendsto (fun ρ : ℝ ↦ limsup (fun n : ℕ ↦
      (positiveLaw n 1).real {x | ∃ t : I, (t : ℝ) ∈ Set.Icc s (1 - s) ∧
        (scaledContours x).2 t ≤ ρ}) atTop) (𝓝[>] 0) (𝓝 0) :=
  sorry

/-! ## Layer 2. First visits and the conditional limit -/

/-- §2.1. A first hit of level b on a line of descent from label one. -/
def firstHit {n : ℕ} (b : ℕ) (u : List ℕ) (x : LabelledTree n) : Prop :=
  u ∈ x.1.1.vertices ∧ 1 + x.1.2 u = (b : ℤ) ∧
    ∀ j : ℕ, j < u.length → 1 + x.1.2 (u.take j) < (b : ℤ)

/-- §2.1. An exact labelled fringe subtree, including its whole ordered shape. -/
def hasFringe {n m : ℕ} (x : LabelledTree n) (u : List ℕ) (y : LabelledTree m) : Prop :=
  x.1.1.fringe? u = some y.1.1 ∧
    ∀ v ∈ y.1.1.vertices, x.1.2 (u ++ v) = x.1.2 u + y.1.2 v

/-- §2.1. First-hit fringe law at fixed address and size, without division by null events. -/
theorem firstHit_law (n b : ℕ) (hb : 1 < b) (u : List ℕ) (m : ℕ) (A : Set (LabelledTree m)) :
    (positiveLaw n 1).real {x | firstHit b u x ∧ ∃ y ∈ A, hasFringe x u y} =
      (positiveLaw n 1).real {x | firstHit b u x ∧ ∃ y : LabelledTree m, hasFringe x u y} *
      (positiveLaw m b).real A :=
  sorry

/-- §2.1. A large fringe at a low macroscopic level exists with high probability. -/
theorem giant_firstHit (δ ε : ℝ) (hδ : 0 < δ) (hε : 0 < ε) :
    ∀ᶠ a : ℝ in 𝓝[>] 0, ∀ᶠ n : ℕ in atTop,
      1 - ε ≤ (positiveLaw n 1).real {x |
        ∃ (u : List ℕ) (m : ℕ), (1 - δ) * (n : ℝ) ≤ (m : ℝ) ∧
          firstHit ⌊a / labelScale n⌋₊ u x ∧ ∃ y : LabelledTree m, hasFringe x u y} :=
  sorry

/-- §2.2. Labels started a positive macroscopic distance above the barrier. -/
theorem tendsto_shifted_macroscopic (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (i : ℕ → ℕ) (a : ℝ) (ha : 0 < a)
    (hi : Tendsto (fun n ↦ labelScale n * (i n : ℝ)) atTop (𝓝 a))
    (F : C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, F (shifted (i n) x) ∂positiveLaw n (i n)) atTop
      (𝓝 (∫ p, F (p.1, p.2 + ContinuousMap.const I a)
        ∂μ[|{p | -a < sInf (Set.range p.2)}])) :=
  sorry

/-- §2.3. Joint limit of the positive contour and shifted label paths. -/
theorem tendsto_positive (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (F : C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, F (shifted 1 x) ∂positiveLaw n 1) atTop
      (𝓝 (∫ p, F (reroot (firstArgmin p.2) p) ∂μ)) :=
  sorry

/-- §2.4. The full ancestral paths for the uniform rooted quadrangulation encoding. -/
theorem tendsto_positiveHistory (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (ν : Measure History) (hν : ν.map historyCode = μ.map (fun p ↦ reroot (firstArgmin p.2) p))
    (H : ∀ n : ℕ, LabelledTree n → History)
    (hH : ∀ (n : ℕ) (x : LabelledTree n), historyCode (H n x) = shifted 1 x)
    (F : History →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, F (H n x) ∂positiveLaw n 1) atTop (𝓝 (∫ w, F w ∂ν)) :=
  sorry

/-- §2.4. Existence and uniqueness of both lifts in the historical limit statement. -/
theorem exists_positiveHistory (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ) :
    (∀ n : ℕ, ∀ x : LabelledTree n, ∃! w : History, historyCode w = shifted 1 x) ∧
    ∃! ν : Measure History, ν.map historyCode = μ.map (fun p ↦ reroot (firstArgmin p.2) p) :=
  sorry

/-- §2.4. Read the lifetime and every scaled ancestor at a grid visit.
This includes the final visit and both endpoints of the ancestral path. -/
theorem history_grid {n : ℕ} (hn : 1 ≤ n) (x : LabelledTree n)
    (W : History) (hW : historyCode W = shifted 1 x)
    (k : ℕ) (hk : k ≤ 2 * n) (s : I) (hs : 2 * (n : ℝ) * (s : ℝ) = k) :
    ((W.val s).length : ℝ) = ((visit x k).1 : ℝ) / Real.sqrt (2 * n) ∧
      ∀ j ≤ (visit x k).1, W.val s ((j : ℝ) / Real.sqrt (2 * n)).toNNReal =
        labelScale n * (ancestor x k j : ℝ) :=
  sorry

/-! ## Layer 3. Revealing one side of the contour -/

/-- §3.1. Same observation on the closed interval of grid indices. -/
def atom {n : ℕ} (i j : ℕ) (x : LabelledTree n) : Set (LabelledTree n) :=
  {y | ∀ k ∈ Set.Icc i j, visit y k = visit x k}

/-- §3.1. The ancestral path is determined by either side of the visit. -/
theorem ancestor_determined {n k : ℕ} (hk : k ≤ 2 * n) (x y : LabelledTree n)
    (hy : y ∈ atom 0 k x ∨ y ∈ atom k (2 * n) x) :
    ancestor y k = ancestor x k :=
  sorry

/-- §3.1. Reversing all sibling orders reverses the visit sequence and swaps
the two observation fields without changing the positive tree law. -/
theorem exists_contourReverse (n : ℕ) :
    ∃ R : Equiv.Perm (LabelledTree n), Function.Involutive R ∧
      (positiveLaw n 1).map R = positiveLaw n 1 ∧
      ∀ x : LabelledTree n, ∀ k ≤ 2 * n,
        visit (R x) k = visit x (2 * n - k) ∧
        R '' atom 0 k x = atom (2 * n - k) (2 * n) (R x) :=
  sorry

/-- §3.1. Count all positive completions by distributing the remaining edges among
one fringe per ancestor, including the vertex at the current visit. -/
theorem count_prefix {n k : ℕ} (hk : k ≤ 2 * n) (x : LabelledTree n) (hx : x ∈ positive n 1) :
    let h := (visit x k).1
    Nat.card ↥(positive n 1 ∩ atom 0 k x) =
      ∑ m : Fin (h + 1) → Fin (n + 1),
        if k + h + 2 * (∑ j, (m j).val) = 2 * n then
          ∏ j, positiveLabelCount (ancestor x k j.val).toNat (m j).val
        else 0 :=
  sorry

/-- §3.1. When the suffix is known there are k steps left to complete backwards. -/
theorem count_suffix {n k : ℕ} (hk : k ≤ 2 * n) (x : LabelledTree n) (hx : x ∈ positive n 1) :
    let h := (visit x k).1
    Nat.card ↥(positive n 1 ∩ atom k (2 * n) x) =
      ∑ m : Fin (h + 1) → Fin (n + 1),
        if h + 2 * (∑ j, (m j).val) = k then
          ∏ j, positiveLabelCount (ancestor x k j.val).toNat (m j).val
        else 0 :=
  sorry

/-- §3.2. A lower bound for positivity with a start of order at least n^(1/4). -/
theorem positive_lower_bound (β : ℝ) (hβ : 0 < β) :
    ∃ K : ℝ, 0 < K ∧ ∀ n i : ℕ, 0 < i → β * (n : ℝ) ^ (1 / 4 : ℝ) ≤ (i : ℝ) →
      Real.exp (-K * (n : ℝ) / (i : ℝ) ^ 4) ≤
        (uniformOn (Set.univ : Set (LabelledTree n))).real (positive n i) :=
  sorry

/-- §3.3. A one-sided drop estimate on every atom, including the reversed estimate.
The first unexplored block starts at k. At least q ancestral positions are protected. -/
theorem conditional_drop (β : ℝ) (hβ : 0 < β) :
    ∃ K : ℝ, 0 < K ∧ ∀ (n k q r d : ℕ) (x : LabelledTree n),
      x ∈ positive n 1 → k ≤ 2 * n → 0 < q → q ≤ (visit x k).1 → r < q → 0 < d →
      (∀ j : ℕ, j ≤ (visit x k).1 → (visit x k).1 < j + q →
        β * (n : ℝ) ^ (1 / 4 : ℝ) ≤ (ancestor x k j : ℝ)) →
      let P := positiveLaw n 1
      let B := fun i j ↦ {y : LabelledTree n |
        ∀ l ∈ Set.Icc i j, (visit x k).1 ≤ (visit y l).1 + r}
      let c := K * (2 * (n : ℝ)) * ((r : ℝ) + 1) / (d * (q : ℝ))
      (d ≤ k → P.real (atom k (2 * n) x ∩ B (k - d) k) ≤ c * P.real (atom k (2 * n) x)) ∧
      (k + d ≤ 2 * n → P.real (atom 0 k x ∩ B k (k + d)) ≤ c * P.real (atom 0 k x)) :=
  sorry

/-- §3.3. The reverse estimate for unions of suffix atoms on the positive support.
Continuum height thresholds are multiplied by √2 and label thresholds by (8/9)^(1/4). -/
theorem suffix_estimate (η β δ : ℝ) (hη : 0 < η) (hβ : 0 < β) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ α : ℝ, 0 < α → ∀ᶠ n : ℕ in atTop,
      ∀ u : ℝ, δ ≤ u → u ≤ 1 →
      let k := ⌊2 * (n : ℝ) * u⌋₊
      let a := ⌊2 * (n : ℝ) * (u - δ)⌋₊
      ∀ A : Set (LabelledTree n),
        (∀ x ∈ A ∩ positive n 1, atom k (2 * n) x ∩ positive n 1 ⊆ A) →
        (∀ x ∈ A ∩ positive n 1, η * Real.sqrt n ≤ ((visit x k).1 : ℝ) ∧
          ∀ j : ℕ, η * Real.sqrt n / 2 ≤ (j : ℝ) → j ≤ (visit x k).1 →
            β * (n : ℝ) ^ (1 / 4 : ℝ) ≤ (ancestor x k j : ℝ)) →
        (positiveLaw n 1).real (A ∩ {y | ∀ l ∈ Set.Icc a k,
          ((visit y k).1 : ℝ) ≤ ((visit y l).1 : ℝ) + α * Real.sqrt n}) ≤
          K * α * (positiveLaw n 1).real A :=
  sorry

/-- §3.3. Under the prefix observation the drop is tested on the following window.
Both times are rounded down in the original contour direction. -/
theorem prefix_estimate (η β δ : ℝ) (hη : 0 < η) (hβ : 0 < β) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ α : ℝ, 0 < α → ∀ᶠ n : ℕ in atTop,
      ∀ u : ℝ, 0 ≤ u → u + δ ≤ 1 →
      let k := ⌊2 * (n : ℝ) * u⌋₊
      let b := ⌊2 * (n : ℝ) * (u + δ)⌋₊
      ∀ A : Set (LabelledTree n),
        (∀ x ∈ A ∩ positive n 1, atom 0 k x ∩ positive n 1 ⊆ A) →
        (∀ x ∈ A ∩ positive n 1, η * Real.sqrt n ≤ ((visit x k).1 : ℝ) ∧
          ∀ j : ℕ, η * Real.sqrt n / 2 ≤ (j : ℝ) → j ≤ (visit x k).1 →
            β * (n : ℝ) ^ (1 / 4 : ℝ) ≤ (ancestor x k j : ℝ)) →
        (positiveLaw n 1).real (A ∩ {y | ∀ l ∈ Set.Icc k b,
          ((visit y k).1 : ℝ) ≤ ((visit y l).1 : ℝ) + α * Real.sqrt n}) ≤
          K * α * (positiveLaw n 1).real A :=
  sorry

end TauCetiRoadmap.PositiveLabelledTrees
