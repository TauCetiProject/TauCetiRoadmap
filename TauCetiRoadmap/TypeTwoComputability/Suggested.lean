module

public import Mathlib
public import TauCeti.Computability.SingleOracle.Evaln
public import TauCeti.Computability.SingleOracle.Universal

/-!
# Type-2 computability on Baire space: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Stated here: the parity join of two streams and the prefix codes (§§0.1–0.2), the continuity
criterion for maps into Baire space (§0.3), Type-2 computability relative to an advice stream
(§1.1), finite use on Baire-space oracles (§1.2), relativization (§1.3), the continuity of
computable maps (§2.1), the advice table and the fixed interpreter (§§3.1–3.3), the
characterization of continuity (§3.4), composition (§4.1) and the Cantor-space specialization
with its uniform modulus (§§5.1–5.2).

Proved here: the join and prefix lemmas and the continuity criterion (§§0.1–0.3), finite use
(§1.2), the continuity of computable maps (§2.1), the advice-table lemmas (§3.1), the fixed
interpreter (§3.3) from the prefix-search program (§3.2), and the characterization (§3.4). The
other statements are targets, admitted with `sorry`.

Not stated here: partial stream maps, represented spaces and Weihrauch reducibility, which are
outside the roadmap's scope (README, Scope and ownership).
-/

@[expose] public section

noncomputable section

open TauCeti.Oracle.Single Topology

namespace TauCetiRoadmap.TypeTwoComputability

/-! ## Layer 0: Baire space, joins and prefixes -/

/-- §0.1, the parity join of two streams: even addresses read `p`, odd addresses read `x`. -/
def join (p x : ℕ → ℕ) : ℕ → ℕ := fun k => if k % 2 = 0 then p (k / 2) else x (k / 2)

@[simp]
theorem join_two_mul (p x : ℕ → ℕ) (k : ℕ) : join p x (2 * k) = p k := by
  simp [join]

@[simp]
theorem join_two_mul_add_one (p x : ℕ → ℕ) (k : ℕ) : join p x (2 * k + 1) = x k := by
  simp [join, Nat.add_mod, Nat.add_div]

/-- §0.1: streams agreeing below `m` have joins (with the same advice) agreeing below `2 m`. -/
theorem join_mem_cylinder {p x y : ℕ → ℕ} {m : ℕ} (h : y ∈ PiNat.cylinder x m) :
    join p y ∈ PiNat.cylinder (join p x) (2 * m) := by
  rw [PiNat.mem_cylinder_iff] at h ⊢
  intro i hi
  unfold join
  split_ifs
  · rfl
  · exact h _ (by omega)

/-- §0.2, the code of the length-`m` prefix of `x`: the code of Mathlib's `PiNat.res x m`. -/
def prefixCode (x : ℕ → ℕ) (m : ℕ) : ℕ := Encodable.encode (PiNat.res x m)

/-- §0.2: two streams have the same length-`m` prefix code exactly when they agree below `m`. -/
theorem prefixCode_eq_iff {x y : ℕ → ℕ} {m : ℕ} :
    prefixCode y m = prefixCode x m ↔ y ∈ PiNat.cylinder x m := by
  rw [prefixCode, prefixCode, Encodable.encode_inj, PiNat.cylinder_eq_res]
  rfl

/-- §0.3, the continuity criterion: a map into Baire space is continuous exactly when each output
coordinate is determined by a finite prefix of the input. -/
theorem continuous_iff_forall_exists_cylinder {F : (ℕ → ℕ) → ℕ → ℕ} :
    Continuous F ↔ ∀ x n, ∃ m, ∀ y ∈ PiNat.cylinder x m, F y n = F x n := by
  have hb := PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => ℕ)
  have key : ∀ n, Continuous (fun x => F x n) ↔
      ∀ x, ∃ m, ∀ y ∈ PiNat.cylinder x m, F y n = F x n := by
    intro n
    rw [continuous_discrete_rng]
    constructor
    · intro h x
      have hx : (fun y => F y n) ⁻¹' {F x n} ∈ 𝓝 x := (h _).mem_nhds rfl
      obtain ⟨_, ⟨z, m, rfl⟩, hxz, hsub⟩ := hb.mem_nhds_iff.1 hx
      refine ⟨m, fun y hy => hsub ?_⟩
      rwa [← PiNat.mem_cylinder_iff_eq.1 hxz]
    · intro h b
      rw [isOpen_iff_mem_nhds]
      intro x hx
      obtain ⟨m, hm⟩ := h x
      refine Filter.mem_of_superset
        ((PiNat.isOpen_cylinder (E := fun _ : ℕ => ℕ) x m).mem_nhds
          (PiNat.self_mem_cylinder x m)) fun y hy => ?_
      simp only [Set.mem_preimage, Set.mem_singleton_iff] at hx ⊢
      rw [hm y hy, hx]
  rw [continuous_pi_iff, forall_comm]
  exact forall_congr' key

/-! ## Layer 1: oracle computation of stream maps -/

/-- §1.1: the program `e` computes `F` from the advice `p`: on the oracle `join p x` and input `n`
it halts with output `F x n`, for every `x` and `n`. -/
def ComputesIn (p : ℕ → ℕ) (e : Code) (F : (ℕ → ℕ) → ℕ → ℕ) : Prop :=
  ∀ x n, Code.eval (join p x : ℕ →. ℕ) e n = Part.some (F x n)

/-- §1.1: `F` is Type-2 computable relative to the advice `p`. One program serves every input. -/
def Type2ComputableIn (p : ℕ → ℕ) (F : (ℕ → ℕ) → ℕ → ℕ) : Prop :=
  ∃ e : Code, ComputesIn p e F

/-- §1.1: `F` is Type-2 computable: one program computes `F x n` from the oracle `x`. -/
def Type2Computable (F : (ℕ → ℕ) → ℕ → ℕ) : Prop :=
  ∃ e : Code, ∀ (x : ℕ → ℕ) n, Code.eval (x : ℕ →. ℕ) e n = Part.some (F x n)

/-- §1.2, finite use: a halting run on a total oracle `O` keeps its output on every oracle that
agrees with `O` on a long enough prefix. -/
theorem exists_cylinder_mem_eval {O : ℕ → ℕ} {e : Code} {n y : ℕ}
    (h : y ∈ Code.eval (O : ℕ →. ℕ) e n) :
    ∃ m, ∀ O' ∈ PiNat.cylinder O m, y ∈ Code.eval (O' : ℕ →. ℕ) e n := by
  obtain ⟨k, d, hd, rfl⟩ :=
    Code.exists_evaln_eq_some_of_mem_eval (σ := fun z => some (O z))
      (fun z y hy => by simp [Part.mem_some_iff.1 hy]) h
  refine ⟨d.use, fun O' hO' => ?_⟩
  have hd' : Code.evaln (fun z => some (O' z)) k e n = some d :=
    Code.evaln_eq_some_of_eqOn hd fun z hz => by
      simp [(PiNat.mem_cylinder_iff.1 hO' z (Set.mem_Iio.1 hz)).symm]
  exact Code.evaln_sound hd' fun z _ w hw => by
    simp only [Option.some.injEq] at hw
    simp [PFun.coe_val, hw]

/-- §1.3, relativization: a Type-2 computable map is computable relative to every advice stream. -/
theorem Type2Computable.type2ComputableIn {F : (ℕ → ℕ) → ℕ → ℕ} (hF : Type2Computable F)
    (p : ℕ → ℕ) : Type2ComputableIn p F := by
  sorry

/-! ## Layer 2: computable maps are continuous -/

/-- §2.1: a map computable relative to some advice is continuous. -/
theorem Type2ComputableIn.continuous {p : ℕ → ℕ} {F : (ℕ → ℕ) → ℕ → ℕ}
    (hF : Type2ComputableIn p F) : Continuous F := by
  obtain ⟨e, he⟩ := hF
  refine continuous_iff_forall_exists_cylinder.2 fun x n => ?_
  obtain ⟨m, hm⟩ := exists_cylinder_mem_eval (O := join p x) (e := e) (n := n)
    (by rw [he x n]; exact Part.mem_some _)
  refine ⟨m, fun y hy => ?_⟩
  have := hm (join p y) (PiNat.cylinder_anti _ (by omega) (join_mem_cylinder hy))
  rw [he y n] at this
  exact (Part.mem_some_iff.1 this).symm

/-! ## Layer 3: the fixed interpreter -/

open scoped Classical in
/-- §3.1, the advice table of `F`: at `Nat.pair n (prefixCode x m)` it stores `F x n + 1` when every
stream with the same length-`m` prefix as `x` has the same `n`-th output, and `0` otherwise. Every
other address holds `0`. The table is not computable in general. -/
def adviceTable (F : (ℕ → ℕ) → ℕ → ℕ) : ℕ → ℕ := fun k =>
  if h : ∃ x m, k.unpair.2 = prefixCode x m ∧
      ∀ y ∈ PiNat.cylinder x m, F y k.unpair.1 = F x k.unpair.1
  then F h.choose k.unpair.1 + 1 else 0

/-- Auxiliary: equal prefix codes have equal lengths and agreeing streams. -/
theorem eq_and_mem_cylinder_of_prefixCode_eq {x y : ℕ → ℕ} {m m' : ℕ}
    (h : prefixCode y m' = prefixCode x m) : m' = m ∧ y ∈ PiNat.cylinder x m := by
  have hres : PiNat.res y m' = PiNat.res x m := Encodable.encode_injective h
  have hm : m' = m := by simpa using congrArg List.length hres
  subst hm
  exact ⟨rfl, prefixCode_eq_iff.1 h⟩

open scoped Classical in
/-- §3.1: the entry of the advice table at a prefix of `x` is `F x n + 1` when `F · n` is constant
on the cylinder of that prefix, and `0` otherwise. -/
theorem adviceTable_pair_prefixCode (F : (ℕ → ℕ) → ℕ → ℕ) (x : ℕ → ℕ) (n m : ℕ) :
    adviceTable F (Nat.pair n (prefixCode x m)) =
      if ∀ y ∈ PiNat.cylinder x m, F y n = F x n then F x n + 1 else 0 := by
  have hcyl : ∀ {x' : ℕ → ℕ} {m' : ℕ}, prefixCode x m = prefixCode x' m' →
      m = m' ∧ PiNat.cylinder x m = PiNat.cylinder x' m := by
    intro x' m' h
    obtain ⟨rfl, hx⟩ := eq_and_mem_cylinder_of_prefixCode_eq h
    exact ⟨rfl, PiNat.mem_cylinder_iff_eq.1 hx⟩
  unfold adviceTable
  simp only [Nat.unpair_pair]
  split_ifs with h hc hc
  · obtain ⟨hpre, hconst⟩ := h.choose_spec.choose_spec
    obtain ⟨hm, hc'⟩ := hcyl hpre
    rw [← hm] at hconst
    rw [hconst x (hc' ▸ PiNat.self_mem_cylinder x m)]
  · refine absurd (fun y hy => ?_) hc
    obtain ⟨hpre, hconst⟩ := h.choose_spec.choose_spec
    obtain ⟨hm, hc'⟩ := hcyl hpre
    rw [← hm] at hconst
    rw [hconst y (hc' ▸ hy), hconst x (hc' ▸ PiNat.self_mem_cylinder x m)]
  · exact absurd ⟨x, m, rfl, hc⟩ h
  · rfl

/-- §3.2, the prefix-search program: on input `n` it reads `x 0, x 1, …` from the odd addresses
and returns `p (Nat.pair n (prefixCode x m)) - 1` for the least `m` at which that entry is
positive, and diverges when there is no such `m`. -/
theorem exists_prefixSearch :
    ∃ e : Code,
      (∀ p x n m, 0 < p (Nat.pair n (prefixCode x m)) →
        (∀ i < m, p (Nat.pair n (prefixCode x i)) = 0) →
          Code.eval (join p x : ℕ →. ℕ) e n = Part.some (p (Nat.pair n (prefixCode x m)) - 1)) ∧
      ∀ p x n, (∀ m, p (Nat.pair n (prefixCode x m)) = 0) →
        Code.eval (join p x : ℕ →. ℕ) e n = Part.none := by
  sorry

/-- §3.3, the fixed interpreter: one program computes every continuous map from its advice table. -/
theorem exists_interpreter :
    ∃ e : Code, ∀ F : (ℕ → ℕ) → ℕ → ℕ, Continuous F → ComputesIn (adviceTable F) e F := by
  classical
  obtain ⟨e, he, -⟩ := exists_prefixSearch
  refine ⟨e, fun F hF x n => ?_⟩
  have hP : ∀ m, 0 < adviceTable F (Nat.pair n (prefixCode x m)) ↔
      ∀ y ∈ PiNat.cylinder x m, F y n = F x n := by
    intro m
    rw [adviceTable_pair_prefixCode]
    split_ifs with h
    · exact ⟨fun _ => h, fun _ => Nat.succ_pos _⟩
    · exact ⟨fun h0 => absurd h0 (lt_irrefl 0), fun h' => absurd h' h⟩
  have hex : ∃ m, 0 < adviceTable F (Nat.pair n (prefixCode x m)) := by
    obtain ⟨m, hm⟩ := continuous_iff_forall_exists_cylinder.1 hF x n
    exact ⟨m, (hP m).2 hm⟩
  rw [he (adviceTable F) x n (Nat.find hex) (Nat.find_spec hex)
    (fun i hi => Nat.eq_zero_of_not_pos (Nat.find_min hex hi)),
    adviceTable_pair_prefixCode,
    ite_eq_left_of_eq_true _ _ (eq_true ((hP _).1 (Nat.find_spec hex)))]
  rfl

/-- §3.4, Moschovakis, Exercise 3D.21: a map from Baire space to Baire space is continuous exactly
when it is Type-2 computable relative to some advice stream. -/
theorem continuous_iff_exists_type2ComputableIn {F : (ℕ → ℕ) → ℕ → ℕ} :
    Continuous F ↔ ∃ p, Type2ComputableIn p F := by
  refine ⟨fun hF => ?_, fun ⟨_, hp⟩ => hp.continuous⟩
  obtain ⟨e, he⟩ := exists_interpreter
  exact ⟨adviceTable F, e, he F hF⟩

/-! ## Layer 4: composition -/

/-- §4.1, composition with joined advice, uniformly in the programs: one primitive recursive
operation on programs composes computations relative to `p` and to `q` into a computation of the
composite relative to `join p q`. -/
theorem exists_compose :
    ∃ c : Code → Code → Code, Primrec₂ c ∧
      ∀ (p q : ℕ → ℕ) (eF eG : Code) (F G : (ℕ → ℕ) → ℕ → ℕ),
        ComputesIn p eF F → ComputesIn q eG G → ComputesIn (join p q) (c eF eG) (G ∘ F) := by
  sorry

/-- §4.1, corollary: composites of relatively computable maps are computable relative to the joined
advice. -/
theorem Type2ComputableIn.comp {p q : ℕ → ℕ} {F G : (ℕ → ℕ) → ℕ → ℕ}
    (hF : Type2ComputableIn p F) (hG : Type2ComputableIn q G) :
    Type2ComputableIn (join p q) (G ∘ F) := by
  obtain ⟨c, -, hc⟩ := exists_compose
  obtain ⟨eF, hF⟩ := hF
  obtain ⟨eG, hG⟩ := hG
  exact ⟨c eF eG, hc p q eF eG F G hF hG⟩

/-! ## Layer 5: Cantor space -/

/-- §5.1, Cantor space inside Baire space: `false ↦ 0`, `true ↦ 1`. -/
def toBaire (x : ℕ → Bool) : ℕ → ℕ := fun n => (x n).toNat

/-- §5.1: `F : Cantor → Cantor` is computable relative to `p`, through the embedding into Baire
space on both sides. -/
def CantorComputableIn (p : ℕ → ℕ) (F : (ℕ → Bool) → ℕ → Bool) : Prop :=
  ∃ e : Code, ∀ x n, Code.eval (join p (toBaire x) : ℕ →. ℕ) e n = Part.some (F x n).toNat

/-- §5.1: the characterization on Cantor space. -/
theorem continuous_iff_exists_cantorComputableIn {F : (ℕ → Bool) → ℕ → Bool} :
    Continuous F ↔ ∃ p, CantorComputableIn p F := by
  sorry

/-- §5.2, the uniform modulus: on Cantor space a computation relative to `p` has a modulus that is
recursive in `p`. Each output coordinate `n` is determined by the input below `μ n`, for every
input at once. The search for `μ n` tests every binary word of each length with
`Code.primrec_evaln_list` and terminates by compactness. -/
theorem CantorComputableIn.exists_modulus {p : ℕ → ℕ} {F : (ℕ → Bool) → ℕ → Bool}
    (hF : CantorComputableIn p F) :
    ∃ μ : ℕ → ℕ, Nat.RecursiveIn {(p : ℕ →. ℕ)} (μ : ℕ →. ℕ) ∧
      ∀ x y n, (∀ i < μ n, x i = y i) → F x n = F y n := by
  sorry

end TauCetiRoadmap.TypeTwoComputability
