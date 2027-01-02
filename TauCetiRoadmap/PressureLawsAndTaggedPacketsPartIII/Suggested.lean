module

public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.RingTheory.TensorProduct.Basic

/-!
# Pressure laws and tagged packets, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need.

Stated here:

* the prism statement (README 3.8): `prismAPI`, which says that `PrismAPI` holds, that is, for
  every Galois number field `K`, every ring map `v : K → ℂ_p`, every `J ∈ ℤ` and every `ε > 0`
  there is a Witt prism at `(v, J)` (`Prism`, README 3.7) of mesh `μ < ε`, and every element of a
  number field that is integral at `v` has a local fraction. The ring `A_inf` of two-sided ghost
  sequences in `ℂ_p` (PressureLawsAndTaggedPackets §1.4) is a subring of the product ring
  `ℤ → ℂ_p`; a ring map into `A_inf` is written here as a ring map into `ℤ → ℂ_p` whose values
  lie in `A_inf` (`IsAinf`), its ghosts being the coordinates.

Not statable at the pins:

* compactness of realizable profiles and their least upper bounds along filters (README 1.1);
* arenas from chip agreement and from modular prices (README 1.3(b), (c));
* the world rules at every scene and prime (README 2.5);
* the tag rule under `PrismAPI`, and WAPI (README 4.9(b)–(d));
* layer structures, `Local` and `Local_p` (README 4.10).

Each of these lacks carriers that neither Mathlib nor Tau Ceti has at the pins, and this file
imports no roadmap's file: scenes, frames and cells (PressureLawsAndTaggedPackets §1.1), signal
models with their symbols and words (§1.3), the ring `W(A)` of two-sided ghost sequences in a
general algebra as a ring (§1.4: that the ghost condition is closed under the ring operations is a
theorem there, and `W(A) ⊗ O_K` needs `W(A)` as a ring), worlds with `Hit`, `Quiet`, `Tag` and
`Carries` (§1.5), the world rules, the tag rule and WAPI as statements (§2.1), and the
configurations, costs, means, engines and chip agreement of PressureLawsAndTaggedPacketsPartII
§§1.1–1.5, on which the tests and arenas of README 1.2 are defined.
-/

@[expose] public section

noncomputable section

open NumberField IsLocalRing

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII

/-! ## Conventions: Frobenius elements, ramification and `A_inf` -/

/-- README Conventions: `σ ∈ Gal(K/ℚ)` is a *Frobenius at* `v : K → ℂ_p` if
`|v(σx) − v(x)^p| < 1` for every `x ∈ K` with `|v(x)| ≤ 1`; stated for every field `K`, the
statements applying it to number fields. -/
def IsFrobeniusAt (p : ℕ) [Fact p.Prime] {K : Type*} [Field K] (v : K →+* ℂ_[p])
    (σ : K ≃ₐ[ℚ] K) : Prop :=
  ∀ x : K, ‖v x‖ ≤ 1 → ‖v (σ x) - v x ^ p‖ < 1

/-- README Conventions: `Frob_v`, a chosen Frobenius at `v`, any automorphism when none exists;
stated for every field `K`, the statements applying it to number fields. -/
def frobeniusAt (p : ℕ) [Fact p.Prime] {K : Type*} [Field K] (v : K →+* ℂ_[p]) :
    K ≃ₐ[ℚ] K :=
  Classical.epsilon (IsFrobeniusAt p v)

/-- README Conventions: `Unram(K, p)`, the prime `p` does not divide the discriminant of `K`. -/
def Unram (p : ℕ) (K : Type*) [Field K] [NumberField K] : Prop :=
  ¬ (p : ℤ) ∣ discr K

/-- README Conventions: `diffLog(K, p) = −log|disc K|_p / [K : ℚ]`. -/
def diffLog (p : ℕ) [Fact p.Prime] (K : Type*) [Field K] [NumberField K] : ℝ :=
  -Real.log ‖((discr K : ℤ) : ℂ_[p])‖ / Module.finrank ℚ K

/-- README Conventions: the operator `D` on sequences, `(Dx)_j = (x_j − x_(j−1)^p)/p`. -/
def ghostD (p : ℕ) [Fact p.Prime] (x : ℤ → ℂ_[p]) : ℤ → ℂ_[p] :=
  fun j ↦ (x j - x (j - 1) ^ p) / p

/-- README Conventions: a sequence `x : ℤ → ℂ_p` lies in `A_inf = W(ℂ_p)` (PressureLawsAndTaggedPackets
§1.4) when every iterate `D^n x`, `n ≥ 0`, has all its entries of norm at most `1`. -/
def IsAinf (p : ℕ) [Fact p.Prime] (x : ℤ → ℂ_[p]) : Prop :=
  ∀ (n : ℕ) (j : ℤ), ‖(ghostD p)^[n] x j‖ ≤ 1

/-! ## Layer 3: Witt prisms -/

/-- README 3.7: the shifts `j ≤ J`. -/
abbrev Shift (J : ℤ) : Type := {j : ℤ // j ≤ J}

/-- README 3.7: the nodes `(j, σ)`, a shift and an automorphism of `K`; stated for every
field `K`. -/
abbrev Node (K : Type) [Field K] (J : ℤ) : Type := Shift J × (K ≃ₐ[ℚ] K)

/-- README 3.7: the data of a prism at `(v, J)`: a local domain `R`, an element `u`, the mesh
`μ`, a ring map `R → A_inf` (here into the sequences `ℤ → ℂ_p`), the exponents `e_j`, the
elements `Ξ_j ∈ R`, the branch elements `β(i) ∈ R ⊗_ℤ O_K` and the overlap numbers `c(i, k)`. -/
structure PrismData (p : ℕ) [Fact p.Prime] {K : Type} [Field K] [NumberField K]
    (v : K →+* ℂ_[p]) (J : ℤ) : Type 1 where
  /-- The local domain. -/
  R : Type
  [commRing : CommRing R]
  [isDomain : IsDomain R]
  [isLocalRing : IsLocalRing R]
  /-- The second generator of the maximal ideal. -/
  u : R
  /-- The mesh. -/
  μ : ℝ
  /-- The map to `A_inf`, through its ghosts. -/
  map : R →+* (ℤ → ℂ_[p])
  /-- The exponents `e_j`. -/
  e : Shift J → ℕ
  /-- The Eisenstein elements `Ξ_j`. -/
  Ξ : Shift J → R
  /-- The branch elements. -/
  β : Node K J → TensorProduct ℤ R (𝓞 K)
  /-- The overlap numbers. -/
  c : Node K J → Node K J → ℕ

namespace PrismData

attribute [instance] commRing isDomain isLocalRing

/-- README 3.7: `ζ_j = ghost_j ∘ map : R → ℂ_p`. -/
def ζ {p : ℕ} [Fact p.Prime] {K : Type} [Field K] [NumberField K] {v : K →+* ℂ_[p]} {J : ℤ}
    (P : PrismData p v J) (j : ℤ) : P.R →+* ℂ_[p] :=
  (Pi.evalRingHom (fun _ : ℤ ↦ ℂ_[p]) j).comp P.map

/-- README 3.7: the evaluation `eval_(j,σ) : R ⊗_ℤ O_K → ℂ_p`, `x ⊗ a ↦ ζ_j(x)·v(σa)`. -/
def eval {p : ℕ} [Fact p.Prime] {K : Type} [Field K] [NumberField K] {v : K →+* ℂ_[p]} {J : ℤ}
    (P : PrismData p v J) (i : Node K J) : TensorProduct ℤ P.R (𝓞 K) →+* ℂ_[p] :=
  (Algebra.TensorProduct.productMap
    ({ P.ζ i.1 with commutes' := fun n ↦ by simp } : P.R →ₐ[ℤ] ℂ_[p])
    ({ (v.comp (i.2 : K →+* K)).comp (algebraMap (𝓞 K) K) with commutes' := fun n ↦ by simp } :
      𝓞 K →ₐ[ℤ] ℂ_[p])).toRingHom

/-- README 3.7: `U = u ⊗ 1`. -/
def U {p : ℕ} [Fact p.Prime] {K : Type} [Field K] [NumberField K] {v : K →+* ℂ_[p]} {J : ℤ}
    (P : PrismData p v J) : TensorProduct ℤ P.R (𝓞 K) :=
  P.u ⊗ₜ 1

/-- README 3.7: `q = #(R/m_R)`. -/
def q {p : ℕ} [Fact p.Prime] {K : Type} [Field K] [NumberField K] {v : K →+* ℂ_[p]} {J : ℤ}
    (P : PrismData p v J) : ℕ :=
  Nat.card (P.R ⧸ maximalIdeal P.R)

end PrismData

/-- README 3.7: a *prism at* `(v, J)`, with the conditions on the base, the mesh, lifting, the
Eisenstein elements, the branches, the overlaps, the colours of overlapping branches and the
discriminant. -/
structure Prism (p : ℕ) [Fact p.Prime] {K : Type} [Field K] [NumberField K]
    (v : K →+* ℂ_[p]) (J : ℤ) extends PrismData p v J where
  /-- The map lands in `A_inf`. -/
  isAinf_map (r : R) : IsAinf p (map r)
  /-- The base: `q > 1`. -/
  one_lt_q : 1 < toPrismData.q
  /-- The base: `p` is prime in `R`. -/
  prime_p : Prime (p : R)
  /-- The base: `u` is prime in `R`. -/
  prime_u : Prime u
  /-- The base: `p` does not divide `u`. -/
  not_p_dvd_u : ¬ (p : R) ∣ u
  /-- The base: `u` does not divide `p`. -/
  not_u_dvd_p : ¬ u ∣ (p : R)
  /-- The base: `m_R = (p, u)`. -/
  maximalIdeal_eq : maximalIdeal R = Ideal.span {(p : R), u}
  /-- The mesh is positive. -/
  μ_pos : 0 < μ
  /-- The mesh: `map(u)` is Teichmüller. -/
  teich (j : ℤ) : map u (j + 1) = map u j ^ p
  /-- The mesh: `|ghost_0(map u)| = e^(−μ)`. -/
  norm_map_u : ‖map u 0‖ = Real.exp (-μ)
  /-- The mesh: `e_j > 0`. -/
  e_pos (j : Shift J) : 0 < e j
  /-- The mesh: `e_j·μ = p^(−j)·log p`. -/
  e_mul (j : Shift J) : (e j : ℝ) * μ = (p : ℝ) ^ (-(j : ℤ)) * Real.log p
  /-- Lifting: every `v(x)` with `|v(x)| ≤ 1` is a value of `ζ_j`. -/
  lifts (j : Shift J) (x : K) : ‖v x‖ ≤ 1 → ∃ r, toPrismData.ζ j r = v x
  /-- The Eisenstein elements: `Ξ_j = p·a − u^(e_j)·b` with `a`, `b` units. -/
  Ξ_eq (j : Shift J) : ∃ a b : R, IsUnit a ∧ IsUnit b ∧ Ξ j = p * a - u ^ e j * b
  /-- The Eisenstein elements: `∏_σ β(j, σ) = Ξ_j ⊗ 1`. -/
  prod_β (j : Shift J) : ∏ σ, β (j, σ) = Ξ j ⊗ₜ 1
  /-- The branches: each `β(i)` is a nonzerodivisor. -/
  isRegular_β (i : Node K J) : IsRegular (β i)
  /-- The branches: `β(i)` divides `x` exactly when `eval_i(x) = 0`. -/
  β_dvd_iff (i : Node K J) (x : TensorProduct ℤ R (𝓞 K)) :
    β i ∣ x ↔ toPrismData.eval i x = 0
  /-- The branches: `β(i)` does not divide `U`. -/
  not_β_dvd_U (i : Node K J) : ¬ β i ∣ toPrismData.U
  /-- The branches: `β(i)` does not divide `p`. -/
  not_β_dvd_p (i : Node K J) : ¬ β i ∣ (p : TensorProduct ℤ R (𝓞 K))
  /-- The branches: every `x` with `|eval_i(x)| = 1` is invertible modulo `β(i)`. -/
  invertible_mod_β (i : Node K J) (x : TensorProduct ℤ R (𝓞 K)) :
    ‖toPrismData.eval i x‖ = 1 → ∃ y, β i ∣ x * y - 1
  /-- The branches: `#T/(β(i), U) = q`. -/
  card_quotient (i : Node K J) :
    Nat.card (TensorProduct ℤ R (𝓞 K) ⧸ Ideal.span {β i, toPrismData.U}) = toPrismData.q
  /-- The overlaps: `β(i)` divides `β(k) − U^(c(i,k))·(a ⊗ 1)` for a unit `a`. -/
  c_spec (i k : Node K J) : i ≠ k →
    ∃ a : R, IsUnit a ∧ β i ∣ β k - toPrismData.U ^ c i k * (a ⊗ₜ 1)
  /-- The overlaps are symmetric. -/
  c_symm (i k : Node K J) : c i k = c k i
  /-- The overlaps vanish on the diagonal. -/
  c_self (i : Node K J) : c i i = 0
  /-- The overlaps of one shift sum to the discriminant. -/
  c_sum (j : Shift J) (σ : K ≃ₐ[ℚ] K) :
    (∑ τ, (c (j, σ) (j, τ) : ℝ)) * μ = (p : ℝ) ^ (-(j : ℤ)) * diffLog p K
  /-- The overlaps with another shift sum to the exponent of the later shift. -/
  c_sum_ne (j j' : Shift J) (σ : K ≃ₐ[ℚ] K) : j ≠ j' → ∑ τ, c (j, σ) (j', τ) = e (max j j')
  /-- Colours of overlapping branches differ by a power of Frobenius on residues. -/
  c_residue (i k : Node K J) (m : ℕ) : 0 < c i k → (k.1 : ℤ) = i.1 + m → ∀ x : K,
    ‖v (i.2 x)‖ ≤ 1 → ‖v (k.2 x) - v (i.2 x) ^ (p ^ m)‖ < 1
  /-- Colours of overlapping branches at an unramified prime. -/
  c_frob (i k : Node K J) (m : ℕ) : Unram p K → 0 < c i k → (k.1 : ℤ) = i.1 + m →
    k.2 = frobeniusAt p v ^ m * i.2
  /-- Colours of overlapping branches induce the same absolute value. -/
  c_norm (i k : Node K J) : 0 < c i k → ∀ x : K, ‖v (k.2 x)‖ = ‖v (i.2 x)‖
  /-- The discriminant: at a ramified prime, `diffLog(K, p) ≥ (log p)/2`. -/
  diffLog_ge : ¬ Unram p K → Real.log p / 2 ≤ diffLog p K

/-- README 3.7: *PrismAPI*, the conjunction of *fine* (prisms of arbitrarily small mesh at every
embedding of a Galois number field into `ℂ_p` and every `J`) and *local fractions* (every element
`x` of a number field with `|v(x)| ≤ 1` is `b/a` with `a, b ∈ O_K` and `|v(a)| = 1`). -/
def PrismAPI : Prop :=
  (∀ (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [NumberField K] [IsGalois ℚ K]
      (v : K →+* ℂ_[p]) (J : ℤ) (ε : ℝ), 0 < ε → ∃ P : Prism p v J, P.μ < ε) ∧
  (∀ (p : ℕ) [Fact p.Prime] (K : Type) [Field K] [NumberField K] (v : K →+* ℂ_[p]) (x : K),
      ‖v x‖ ≤ 1 → ∃ a b : 𝓞 K, ‖v (a : K)‖ = 1 ∧ (a : K) * x = b)

/-- **The prism statement holds** (README 3.8; OAI26lib `Spindle/Prism.lean`, `prismAPI`). -/
theorem prismAPI : PrismAPI := sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIII
