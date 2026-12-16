import Mathlib
import TauCeti.Algebra.TypeAHeckeAlgebra.Finite
import TauCeti.Combinatorics.Young.HookLength.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Shintani.Norm
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperTriangular.Block.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.UpperUnitriangular.Basic
import TauCeti.RepresentationTheory.CharacterTable.GLn.GelfandGraev
import TauCeti.RepresentationTheory.HarishChandra.Basic

/-!
# Deligne–Lusztig theory: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need, and names the headline theorems that are not statable at the pins and what each lacks.

`F` is a finite field with `q = Nat.card F` elements and `GL (Fin n) F` is `GL_n(𝔽_q)`.
Representations are Mathlib's `FDRep ℂ (GL (Fin n) F)`, the irreducible ones those that are
`CategoryTheory.Simple`; the upper unitriangular group `U` is Tau Ceti's
`TauCeti.upperUnitriangularGroup (Fin n) F`, its regular characters are those satisfying Tau Ceti's
`TauCeti.UpperUnitriangularGroup.IsRegularChar`, the Gelfand–Graev representation is Tau Ceti's
`TauCeti.gelfandGraev`, and hook lengths are Tau Ceti's `YoungDiagram.hookLength`. Harish-Chandra
induction is Tau Ceti's `Rep.harishChandraInd`, from the block upper triangular subgroup
`TauCeti.blockTriangularGroup` along its Levi projection `TauCeti.BlockTriangularGroup.diagBlocks`;
for blocks indexed by `β` of sizes `d a`, the group is `GL` of the index type `Σ a, Fin (d a)`. The
Frobenius `Fr` of `𝔽_{q^d}` is an `F`-algebra automorphism `σ` with `σ x = x ^ q`, acting entrywise on
matrices by Tau Ceti's `TauCeti.glMapMulAut`, and the norm `δ·Fr(δ)⋯Fr^{d−1}(δ)` is Tau Ceti's
`AlgEquiv.shintaniNorm`.

## Stated here: Layer 2

* §2.1: the parametrisation of the conjugacy classes of `GL_n(𝔽_q)` (`exists_equiv_conjClasses_GL`),
  through the kernel dimensions that determine the Jordan type of the unipotent part in each factor
  of the centraliser of the semisimple part; the number `q^n − q^{n−1}` of semisimple classes
  (`card_semisimple_conjClasses_GL`); the generating function of the number `c_n(q)` of classes
  (`coeff_card_conjClasses_GL_mul_prod`).
* §2.2 (b), (c), (d): every irreducible cuspidal representation is generic of degree `ϖ_{n−1}(q)`
  (`isGeneric_and_finrank_of_isCuspidal`); the cuspidality criterion by the restriction to the
  mirabolic subgroup, through characters (`isCuspidal_iff_character_mirabolic`); the values of
  cuspidal characters at unipotent elements (`character_unipotent_of_isCuspidal`); the two
  constituents of `σ × σ`, their degrees and which of them is generic
  (`exists_iso_biprod_harishChandraProduct_self`). Cuspidality, genericity and `P_n` are written
  out (`IsCuspidal`, `IsGeneric`, `IsMirabolic`), and so is the Harish-Chandra product
  `π₁ × ⋯ × π_r` (`harishChandraProduct`).
* §2.4: Green's cuspidal characters (`exists_cuspidal_of_regular`). The character `σ_θ` is given by
  its values at every element (`HasCuspidalValues`), which determine a class function.
* §2.5 for one cuspidal type: `End_G(R_L^G σ^{⊠m}) ≅ H_m(q^d)` for `L = GL_d^m`
  (`nonempty_algEquiv_end_harishChandraProduct`), with `H_m(q^d)` Tau Ceti's
  `TauCeti.TypeAHeckeAlgebra` at a square root of `q^d`.
* §2.7: every irreducible cuspidal character is some `σ_θ` (`exists_regular_of_isCuspidal`), and
  Green's degree formula (`exists_equiv_irreducibleCharacters_GL`).
* §2.9: `⟨Γ_n, Γ_n⟩ = q^n − q^{n−1}` for the character of `TauCeti.gelfandGraev`
  (`gelfandGraev_character_pairing_self`) and the number of generic irreducible characters
  (`ncard_generic_characters_GL`).
* §2.10: the bounds `q^n − q^{n−1} ≤ c_n(q) ≤ q^n` (`card_conjClasses_GL_bounds`), the generating
  function (with §2.1), and the numbers of cuspidal and of generic irreducible characters
  (`ncard_cuspidal_characters_GL`, `ncard_generic_characters_GL`). The number of irreducible
  characters is the number `c_n(q)` of conjugacy classes by RepresentationTheory/CharacterTheory
  Layer 2.
* §2.11: Kondo's Gauss sums of the cuspidal characters (`gaussSum_of_hasCuspidalValues`).
* §2.12 (a), (b): the norm classes exhaust the conjugacy classes of `GL_n(𝔽_q)` and separate the
  `Fr`-conjugacy classes of `GL_n(𝔽_{q^d})`, with the count of the fibres (`norm_isConj_bijective`,
  `card_norm_fiber_mul_card`); the isometry of the Shintani lift (`shintaniLift_isometry`). That
  the norm of every `δ` is conjugate to an element of `GL_n(𝔽_q)`, unique up to conjugacy there, is
  Tau Ceti's `AlgEquiv.exists_isConj_map_shintaniNorm` and
  `Matrix.GeneralLinearGroup.isConj_of_isConj_map`, and the lift of `ω∘det` is Tau Ceti's
  `TauCeti.HallAlgebra.character_ofLinearCharacter_detCharExtend_eq_detChar_of_pow_eq_inl`; they
  are not restated.
* §2.12 (d): Shintani's lifting theorem (`exists_shintaniCorrespondence`). An extension of a
  representation `W` of `GL_n(𝔽_{q^d})` to `GL_n(𝔽_{q^d}) ⋊ ⟨Fr⟩` is written as the operator `A` by
  which `Fr` acts: `A ∘ W(g) = W(Fr g) ∘ A` and `A^d = 1`; its value at `δ·Fr` is `tr(W(δ) ∘ A)`.

## Not statable at the pins

* Layer 1, all of it. Every section is about the Deligne–Lusztig varieties `Y_U` of a connected
  reductive group with a Frobenius or Steinberg endomorphism, their compactly supported `ℓ`-adic
  cohomology and the virtual characters `R_T^G(θ)` and Green functions defined from it by Lefschetz
  numbers. Compactly supported `ℓ`-adic cohomology with the action of finite groups
  (EtaleCohomologyFoundations §F.2.5) is not at the pins, nor are the rational maximal tori with
  their types (ReductiveGroups §7a.5).
  Tau Ceti has reductive groups over a field as Hopf algebras (`TauCeti.ReductiveCommHopfAlgCat`)
  and identifies the points fixed by the `q`-Frobenius with the rational points
  (`TauCeti.FiniteField.rationalPointsMulEquiv`), which gives `G^F` for the `q`-Frobenius, but no
  `ℓ`-adic cohomology.
* §2.1: the count of the classes of pairs `(T, θ)` of a rational maximal torus and a character, as
  the rational maximal tori of `GL_n` and their twisted classes are ReductiveGroups' (§7a.5).
* §2.2 (a), the description of the derivatives `π^{(i)}` in (b), and the restriction of the
  non-generic constituent of `σ × σ` to `P_{2d}` in (d): they concern the derivative functors
  `Ψ^±`, `Φ^±` between representations of the mirabolic subgroups `P_n = GL_{n−1} ⋉ V_n`, which are
  not at the pins (Tau Ceti has the mirabolic subgroup of `GL₂` only, `TauCeti.GL2Mirabolic`);
  writing them out here would be a long ad hoc encoding.
* §2.4 and §2.7 in the form of the README: `σ_θ` is `(−1)^{n−1}R_{T_{(n)}}^G(θ)` and the character
  `χ_λ` of a Green datum is `ch_κ(⊗_O s_{λ(O)})`, both defined through Deligne–Lusztig characters.
  The file states `σ_θ` through its values, which determine it, and Green's degree formula as a
  bijection from the irreducible characters onto the Green data carrying the degrees; the bijection
  `λ ↦ χ_λ` itself needs `ch_κ`.
* §2.5 for a Levi subgroup `∏_i GL_{d_i}^{m_i}` carrying several cuspidal types, with
  `End_G(R_L^G σ) ≅ ⊗_i H_{m_i}(q^{d_i})`: the statement needs the grouping of the blocks by type,
  blocks of different sizes in one family and a tensor product of a family of algebras, a long ad
  hoc encoding; the file states the case of one type.
* §§2.6 and 2.8: the characteristic maps `ch_κ`, uniformity, the expansions in the `R_T^G(θ)`, the
  Green functions and the identification `J_n(θ̃) = R_{T_{(n)}}^G(θ̃|_{𝔽_{q^n}^×})` of Green's
  virtual characters all need Deligne–Lusztig characters.
* §2.9: the labels and the semisimple characters, defined through the characters `χ_λ` of §2.6, and
  so the degrees of the generic and semisimple characters of a given label.
* §2.10: the number of semisimple irreducible characters, defined through §2.9.
* §2.12 (c) is not restated: Tau Ceti proves that Shintani descent commutes with induction from a
  parabolic subgroup `P(F′) ⋊ Gal(F′/F)` of `GL_n(F′) ⋊ Gal(F′/F)`
  (`MonoidHom.IsTwistedRoot.descendsOnCoset_indClassFun`), and in the Hall-algebra form with
  Harish-Chandra induction (`TauCeti.HallAlgebra.DescendsTo.indClassFun_parabolic`); on the coset of
  `Fr` the class function induced from `P(F′) ⋊ Gal(F′/F)` of `p·Fr ↦ φ(pr_M(p))` is `R_M^{Fr}(φ)`.
-/

open Polynomial

namespace TauCetiRoadmap.DeligneLusztigTheory

/-! ## Layer 2: the characters of `GL_n(𝔽_q)` -/

section Classes

variable {F : Type*} [Field F] [Finite F]

/-- §2.1 The conjugacy classes of `GL_n(𝔽_q)`. They correspond to the functions `μ` from the
monic irreducible polynomials `f ≠ X` over `F` to partitions with `Σ_f deg(f)·|μ(f)| = n`;
the class of `g` has `μ(f)` the Jordan type of the unipotent part of `g` in the factor of `f` of
the centraliser of its semisimple part, equivalently the partition whose parts are the exponents of
the elementary divisors `f^m` of `g`. The kernel of `f(g)^k` then has dimension
`deg f · Σ_i min(μ(f)_i, k)`, which determines `μ(f)`. -/
theorem exists_equiv_conjClasses_GL (n : ℕ) :
    ∃ e : ConjClasses (GL (Fin n) F) ≃
        {μ : {f : F[X] // f.Monic ∧ Irreducible f ∧ f ≠ X} → (Σ k : ℕ, Nat.Partition k) //
          (Function.support fun f => (μ f).1).Finite ∧
            ∑ᶠ f, (μ f).1 * (f : F[X]).natDegree = n},
      ∀ (g : GL (Fin n) F) (f : {f : F[X] // f.Monic ∧ Irreducible f ∧ f ≠ X}) (k : ℕ),
        Module.finrank F (LinearMap.ker
            (aeval (Matrix.toLin' (g : Matrix (Fin n) (Fin n) F)) ((f : F[X]) ^ k))) =
          (f : F[X]).natDegree *
            (((e (ConjClasses.mk g)).1 f).2.parts.map fun i => min i k).sum := by
  sorry

/-- §2.1 The number of semisimple conjugacy classes of `GL_n(𝔽_q)`, `n ≥ 1`, is `q^n − q^{n−1}`:
they are determined by their characteristic polynomials, the monic polynomials of degree `n` with
nonzero constant term. -/
theorem card_semisimple_conjClasses_GL {n : ℕ} (hn : 1 ≤ n) :
    Nat.card {c : ConjClasses (GL (Fin n) F) //
        ∀ g ∈ c.carrier, Module.End.IsSemisimple (Matrix.toLin' (g : Matrix (Fin n) (Fin n) F))} =
      Nat.card F ^ n - Nat.card F ^ (n - 1) := by
  sorry

/-- §§2.1, 2.10 The generating function `Σ_{n≥0} c_n(q) t^n = ∏_{i≥1} (1 − t^i)/(1 − q t^i)` of
the number `c_n(q)` of conjugacy classes of `GL_n(𝔽_q)`, coefficient by coefficient: the factors
with `i > N` do not change the coefficient of `t^N`. -/
theorem coeff_card_conjClasses_GL_mul_prod (N : ℕ) :
    PowerSeries.coeff N
        (PowerSeries.mk (fun n => (Nat.card (ConjClasses (GL (Fin n) F)) : ℤ)) *
          ∏ i ∈ Finset.Icc 1 N, (1 - (Nat.card F : PowerSeries ℤ) * PowerSeries.X ^ i)) =
      PowerSeries.coeff N (∏ i ∈ Finset.Icc 1 N, (1 - PowerSeries.X ^ i : PowerSeries ℤ)) := by
  sorry

/-- §2.10 For `n ≥ 1`, `q^n − q^{n−1} ≤ c_n(q) ≤ q^n`: the lower bound counts the semisimple
classes, the upper bound is Maslen–Rockmore's. -/
theorem card_conjClasses_GL_bounds {n : ℕ} (hn : 1 ≤ n) :
    Nat.card F ^ n - Nat.card F ^ (n - 1) ≤ Nat.card (ConjClasses (GL (Fin n) F)) ∧
      Nat.card (ConjClasses (GL (Fin n) F)) ≤ Nat.card F ^ n := by
  sorry

end Classes

section Representations

variable {F : Type} [Field F] [Finite F] {n : ℕ}

/-- The mirabolic subgroup `P_n` of `GL_n(𝔽_q)`: the matrices with last row `(0, …, 0, 1)`. -/
def IsMirabolic (p : GL (Fin n) F) : Prop :=
  ∀ i j : Fin n, (i : ℕ) + 1 = n → (p : Matrix (Fin n) (Fin n) F) i j = if i = j then 1 else 0

/-- Cuspidality (§2.2, after ReductiveGroups §7h.1): the Harish-Chandra restriction to every
proper standard Levi subgroup vanishes, that is, no nonzero vector is fixed by the unipotent
radical of a proper standard parabolic subgroup. A standard parabolic subgroup is given by a
monotone block index `b : Fin n → ℕ` (its blocks are the level sets), and it is proper when `b` is
not constant; its unipotent radical consists of the `g` with `g i j = δ_{ij}` unless the block of
`i` precedes that of `j`. -/
def IsCuspidal (V : FDRep ℂ (GL (Fin n) F)) : Prop :=
  ∀ b : Fin n → ℕ, Monotone b → (∃ i j, b i ≠ b j) → ∀ v : V,
    (∀ g : GL (Fin n) F,
      (∀ i j, b i < b j ∨ (g : Matrix (Fin n) (Fin n) F) i j = if i = j then 1 else 0) →
        V.ρ g v = v) → v = 0

/-- Genericity (§2.2) for a character `χ` of `U = U_{n+1}`, in the statements a regular one
(`TauCeti.UpperUnitriangularGroup.IsRegularChar`): a representation `ρ` of `GL_{n+1}(𝔽_q)` on `V`
is generic when there is a nonzero linear form `λ` with `λ(ρ(u)v) = χ(u)λ(v)` for `u ∈ U`, that is
`Hom_U(ρ, χ) ≠ 0`. -/
def IsGeneric {V : Type*} [AddCommGroup V] [Module ℂ V]
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (ρ : Representation ℂ (GL (Fin (n + 1)) F) V) : Prop :=
  ∃ l : V →ₗ[ℂ] ℂ, l ≠ 0 ∧ ∀ (u : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F) (v : V),
    l (ρ u v) = ((χ u : ℂˣ) : ℂ) * l v

/-- §2.2 (b) Every irreducible cuspidal representation of `GL_{n+1}(𝔽_q)` is generic, for every
regular character `χ` of `U`, and has degree `ϖ_n(q) = ∏_{i=1}^{n} (q^i − 1)`. -/
theorem isGeneric_and_finrank_of_isCuspidal
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (hχ : TauCeti.UpperUnitriangularGroup.IsRegularChar χ)
    (V : FDRep ℂ (GL (Fin (n + 1)) F)) [CategoryTheory.Simple V] (hV : IsCuspidal V) :
    IsGeneric χ V.ρ ∧
      (Module.finrank ℂ V : ℤ) = ∏ i ∈ Finset.Icc 1 n, ((Nat.card F : ℤ) ^ i - 1) := by
  sorry

open scoped Classical in
/-- §2.2 (b) The cuspidality criterion by the restriction to the mirabolic subgroup: an
irreducible representation of `GL_{n+1}(𝔽_q)` is cuspidal exactly when its restriction to
`P_{n+1}` is `Ind_U^{P_{n+1}} χ`, for a regular character `χ` of `U`, compared here through
characters by the induced-character formula `|U|⁻¹ Σ_{x ∈ P_{n+1}, xpx⁻¹ ∈ U} χ(xpx⁻¹)`. -/
theorem isCuspidal_iff_character_mirabolic
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (hχ : TauCeti.UpperUnitriangularGroup.IsRegularChar χ)
    (V : FDRep ℂ (GL (Fin (n + 1)) F)) [CategoryTheory.Simple V] :
    IsCuspidal V ↔ ∀ p : GL (Fin (n + 1)) F, IsMirabolic p →
      V.character p = (Nat.card (TauCeti.upperUnitriangularGroup (Fin (n + 1)) F) : ℂ)⁻¹ *
        ∑ᶠ x : GL (Fin (n + 1)) F,
          if h : IsMirabolic x ∧ x * p * x⁻¹ ∈ TauCeti.upperUnitriangularGroup (Fin (n + 1)) F then
            ((χ ⟨x * p * x⁻¹, h.2⟩ : ℂˣ) : ℂ)
          else 0 := by
  sorry

/-- §2.2 (c) The values of a cuspidal character at unipotent elements: at a unipotent `u` with
`ℓ` Jordan blocks (`ℓ = dim ker(u − 1)`, the number of parts of its Jordan type),
`π(u) = (−1)^{n−ℓ} ∏_{i=1}^{ℓ−1} (q^i − 1)`. -/
theorem character_unipotent_of_isCuspidal (V : FDRep ℂ (GL (Fin n) F)) [CategoryTheory.Simple V]
    (hV : IsCuspidal V) (u : GL (Fin n) F)
    (hu : IsNilpotent ((u : Matrix (Fin n) (Fin n) F) - 1)) :
    V.character u =
      (-1) ^ (n - Module.finrank F (LinearMap.ker (Matrix.toLin' ((u : Matrix (Fin n) (Fin n) F) - 1)))) *
        ∏ i ∈ Finset.Icc 1
            (Module.finrank F (LinearMap.ker (Matrix.toLin' ((u : Matrix (Fin n) (Fin n) F) - 1))) - 1),
          ((Nat.card F : ℂ) ^ i - 1) := by
  sorry

/-- The Harish-Chandra product `π_1 × ⋯ × π_r` (§2.2) of representations `π_a` of `GL_{d_a}(𝔽_q)`,
indexed by a finite linearly ordered `β`: the Harish-Chandra induction `R_L^G(⊠_a π_a)` from the
standard Levi subgroup `L = ∏_a GL_{d_a}` of `G = GL_{Σ_a d_a}` through the block upper triangular
parabolic subgroup, the blocks in the order of `β`. The group is `GL` of the index type
`Σ a, Fin (d a)`, whose block `a` is `{s // s.1 = a}`, identified with `Fin (d a)` by
`Equiv.sigmaSubtype`; the outer tensor product `⊠_a π_a` is the tensor product over `β`. -/
noncomputable def harishChandraProduct {β : Type} [Fintype β] [LinearOrder β] {d : β → ℕ}
    (π : ∀ a, FDRep ℂ (GL (Fin (d a)) F)) : Rep ℂ (GL (Σ a, Fin (d a)) F) :=
  (Rep.harishChandraInd ℂ (TauCeti.blockTriangularGroup F (Sigma.fst : (Σ a, Fin (d a)) → β))
      (TauCeti.BlockTriangularGroup.diagBlocks F Sigma.fst)).obj
    (Rep.of (PiTensorProduct.mapMonoidHom.comp (MonoidHom.pi fun a =>
      (π a).ρ.comp ((Matrix.GeneralLinearGroup.reindex F (Equiv.sigmaSubtype a)).toMonoidHom.comp
        (Pi.evalMonoidHom (fun a => GL {s : Σ a, Fin (d a) // s.1 = a} F) a)))))

/-- §2.2 (d) For an irreducible cuspidal representation `σ` of `GL_d(𝔽_q)`, `σ × σ` is the direct
sum of two non-isomorphic irreducible representations: a generic one `V`, of degree `q^d·D`, and a
non-generic one `W`, of degree `D`, where `D = ϖ_{2d−1}(q)/(q^d − 1)`; the degrees are written
multiplied by `q^d − 1`. Genericity is read on `GL_{n+1}(𝔽_q)`, `n + 1 = 2d`, through a bijection
`e` from the index type `Σ _ : Fin 2, Fin d` of the blocks onto `Fin (n + 1)`, which exists only for
`d ≥ 1`; it does not depend on `e`, as two bijections differ by conjugation by a permutation
matrix. -/
theorem exists_iso_biprod_harishChandraProduct_self {d : ℕ} (σ : FDRep ℂ (GL (Fin d) F))
    [CategoryTheory.Simple σ] (hσ : IsCuspidal σ) (e : (Σ _ : Fin 2, Fin d) ≃ Fin (n + 1))
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (hχ : TauCeti.UpperUnitriangularGroup.IsRegularChar χ) :
    ∃ V W : Rep ℂ (GL (Σ _ : Fin 2, Fin d) F),
      CategoryTheory.Simple V ∧ CategoryTheory.Simple W ∧ IsEmpty (V ≅ W) ∧
      Nonempty (harishChandraProduct (fun _ : Fin 2 => σ) ≅ V ⊞ W) ∧
      IsGeneric χ (V.ρ.comp (Matrix.GeneralLinearGroup.reindex F e.symm).toMonoidHom) ∧
      ¬ IsGeneric χ (W.ρ.comp (Matrix.GeneralLinearGroup.reindex F e.symm).toMonoidHom) ∧
      (Module.finrank ℂ V : ℤ) * ((Nat.card F : ℤ) ^ d - 1) =
        (Nat.card F : ℤ) ^ d * ∏ i ∈ Finset.Icc 1 (2 * d - 1), ((Nat.card F : ℤ) ^ i - 1) ∧
      (Module.finrank ℂ W : ℤ) * ((Nat.card F : ℤ) ^ d - 1) =
        ∏ i ∈ Finset.Icc 1 (2 * d - 1), ((Nat.card F : ℤ) ^ i - 1) := by
  sorry

/-- §2.4 The values of Green's cuspidal character `σ_θ`, for a character `θ` of the multiplicative
group of an extension `L` of `F`. A function `χ` on `GL_n(F)` has them when, for all commuting `s`,
`u` with `s` semisimple and `u` unipotent: `χ(su) = 0` unless the characteristic polynomial of `s`
is a power of an irreducible polynomial; and if it is `P^{n/d}` with `P` monic irreducible of
degree `d`, then for every root `z ∈ L` of `P`,
`χ(su) = (−1)^{n−1}·(Σ_{j<d} θ(z^{q^j}))·∏_{i=1}^{ℓ−1}(1 − q^{di})`, where `ℓ = dim_F ker(u − 1)/d`
is the number of Jordan blocks of `u` in the centraliser `GL_{n/d}(𝔽_{q^d})` of `s`. Every element
of `GL_n(F)` is such a product `su`, so these values determine a class function. -/
def HasCuspidalValues {L : Type*} [Field L] [Algebra F L] (θ : Lˣ →* ℂˣ)
    (χ : GL (Fin n) F → ℂ) : Prop :=
  ∀ s u : GL (Fin n) F, Commute s u →
    Module.End.IsSemisimple (Matrix.toLin' (s : Matrix (Fin n) (Fin n) F)) →
    IsNilpotent ((u : Matrix (Fin n) (Fin n) F) - 1) →
      ((∀ P : F[X], Irreducible P → ∀ m : ℕ, (s : Matrix (Fin n) (Fin n) F).charpoly ≠ P ^ m) →
          χ (s * u) = 0) ∧
      ∀ (P : F[X]) (z : Lˣ), P.Monic → Irreducible P →
        (s : Matrix (Fin n) (Fin n) F).charpoly = P ^ (n / P.natDegree) →
        aeval (z : L) P = 0 →
        χ (s * u) = (-1) ^ (n - 1) *
          (∑ j ∈ Finset.range P.natDegree, ((θ (z ^ Nat.card F ^ j) : ℂˣ) : ℂ)) *
          ∏ i ∈ Finset.Ico 1 (Module.finrank F
              (LinearMap.ker (Matrix.toLin' ((u : Matrix (Fin n) (Fin n) F) - 1))) / P.natDegree),
            (1 - (Nat.card F : ℂ) ^ (P.natDegree * i))

/-- §2.4 Green's cuspidal characters. Let `L` be an extension of `F` of degree `n ≥ 1` and `θ` a
regular character of `Lˣ`: its `n` Frobenius conjugates `θ, θ^q, …, θ^{q^{n−1}}` are distinct.
There is an irreducible cuspidal representation `σ_θ` of `GL_n(F)` whose character has the values
`HasCuspidalValues θ`; its value at `1`, `ϖ_{n−1}(q)`, is its degree, and at an element whose
characteristic polynomial is irreducible with root `z ∈ L` it is `(−1)^{n−1} Σ_{j<n} θ(z^{q^j})`. -/
theorem exists_cuspidal_of_regular (hn : 1 ≤ n) (L : Type*) [Field L] [Algebra F L]
    (hL : Module.finrank F L = n) (θ : Lˣ →* ℂˣ)
    (hθ : Function.Injective fun j : Fin n => θ ^ Nat.card F ^ (j : ℕ)) :
    ∃ V : FDRep ℂ (GL (Fin n) F), CategoryTheory.Simple V ∧ IsCuspidal V ∧
      HasCuspidalValues θ V.character := by
  sorry

/-- §2.5 for one cuspidal type: for an irreducible cuspidal representation `σ` of `GL_d(𝔽_q)`,
`d ≥ 1`, the endomorphism algebra of `R_L^G(σ^{⊠m}) = σ × ⋯ × σ`, `L = GL_d^m`, is the Iwahori–Hecke
algebra `H_m(q^d)` of `S_m`, with quadratic relation `(T − q^d)(T + 1) = 0`. Tau Ceti's
`TauCeti.TypeAHeckeAlgebra ℂ u m` has the relation `(T − u)(T + u⁻¹) = 0`, and `T ↦ uT` identifies
it with `H_m(u²)`, so `u` is a square root of `q^d`. For `d = 0` the product is the trivial
representation of the trivial group and the statement fails once `m ≥ 2`. -/
theorem nonempty_algEquiv_end_harishChandraProduct {d m : ℕ} (hd : 1 ≤ d)
    (σ : FDRep ℂ (GL (Fin d) F)) [CategoryTheory.Simple σ] (hσ : IsCuspidal σ) (u : ℂˣ)
    (hu : (u : ℂ) ^ 2 = (Nat.card F : ℂ) ^ d) :
    Nonempty (CategoryTheory.End (harishChandraProduct (fun _ : Fin m => σ)) ≃ₐ[ℂ]
      TauCeti.TypeAHeckeAlgebra ℂ u m) := by
  sorry

/-- §2.7 Every irreducible cuspidal character is some `σ_θ`. Let `L` be an extension of `F` of
degree `n ≥ 1`. The character of every irreducible cuspidal representation of `GL_n(F)` has the
values `HasCuspidalValues θ` for a regular character `θ` of `Lˣ`. -/
theorem exists_regular_of_isCuspidal (hn : 1 ≤ n) (L : Type*) [Field L] [Algebra F L]
    (hL : Module.finrank F L = n) (V : FDRep ℂ (GL (Fin n) F)) [CategoryTheory.Simple V]
    (hV : IsCuspidal V) :
    ∃ θ : Lˣ →* ℂˣ, (Function.Injective fun j : Fin n => θ ^ Nat.card F ^ (j : ℕ)) ∧
      HasCuspidalValues θ V.character := by
  sorry

/-- §2.7 Green's degree formula. There is a bijection from the irreducible characters of
`GL_n(𝔽_q)` onto the Green data of weight `n` in the labelled form, the functions `λ` from the
monic irreducible polynomials `f ≠ X` over `F` to partitions with `Σ_f deg(f)·|λ(f)| = n` (the
index set of `exists_equiv_conjClasses_GL`), under which the character of `λ` has degree
`ϖ_n(q) ∏_f q_f^{n(λ(f))} / H̃_{λ(f)}(q_f)`, `q_f = q^{deg f}`. The factor of `f` is written cell by
cell of the Young diagram of `λ(f)`: `n(μ)` is the sum of the row indices of the cells and
`H̃_μ(t) = ∏_{cells} (t^{h} − 1)`, `h` the hook length. -/
theorem exists_equiv_irreducibleCharacters_GL :
    ∃ e : {χ : GL (Fin n) F → ℂ //
          ∃ V : FDRep ℂ (GL (Fin n) F), CategoryTheory.Simple V ∧ V.character = χ} ≃
        {μ : {f : F[X] // f.Monic ∧ Irreducible f ∧ f ≠ X} → (Σ k : ℕ, Nat.Partition k) //
          (Function.support fun f => (μ f).1).Finite ∧
            ∑ᶠ f, (μ f).1 * (f : F[X]).natDegree = n},
      ∀ χ, χ.1 1 = (∏ i ∈ Finset.Icc 1 n, ((Nat.card F : ℂ) ^ i - 1)) *
        ∏ᶠ f, ∏ c ∈ (YoungDiagram.ofPartition ((e χ).1 f).2).cells,
          ((Nat.card F : ℂ) ^ (f : F[X]).natDegree) ^ c.1 /
            (((Nat.card F : ℂ) ^ (f : F[X]).natDegree) ^
              YoungDiagram.hookLength (YoungDiagram.ofPartition ((e χ).1 f).2) c - 1) := by
  sorry

/-- §2.9 `⟨Γ_{n+1}, Γ_{n+1}⟩ = q^{n+1} − q^n` for the Gelfand–Graev representation
`Γ_{n+1} = Ind_U^G χ` of `GL_{n+1}(𝔽_q)` and a regular character `χ` of `U`: the number of generic
irreducible representations and of semisimple classes. -/
theorem gelfandGraev_character_pairing_self
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (hχ : TauCeti.UpperUnitriangularGroup.IsRegularChar χ) :
    (Nat.card (GL (Fin (n + 1)) F) : ℂ)⁻¹ *
        ∑ᶠ g : GL (Fin (n + 1)) F,
          (TauCeti.gelfandGraev ⟨χ, hχ⟩).character g *
            (TauCeti.gelfandGraev ⟨χ, hχ⟩).character g⁻¹ =
      ((Nat.card F ^ (n + 1) - Nat.card F ^ n : ℕ) : ℂ) := by
  sorry

/-- §2.10 For `n ≥ 1` the number of cuspidal irreducible characters of `GL_n(𝔽_q)` is
`N*_q(n)`, the number of monic irreducible polynomials of degree `n` over `F` other than `X`. -/
theorem ncard_cuspidal_characters_GL (hn : 1 ≤ n) :
    {χ : GL (Fin n) F → ℂ |
        ∃ V : FDRep ℂ (GL (Fin n) F), CategoryTheory.Simple V ∧ IsCuspidal V ∧
          V.character = χ}.ncard =
      Nat.card {f : F[X] // f.Monic ∧ Irreducible f ∧ f.natDegree = n ∧ f ≠ X} := by
  sorry

/-- §§2.9, 2.10 The number of generic irreducible characters of `GL_{n+1}(𝔽_q)`, for a regular
character `χ` of `U`, is `q^{n+1} − q^n`. -/
theorem ncard_generic_characters_GL
    (χ : TauCeti.upperUnitriangularGroup (Fin (n + 1)) F →* ℂˣ)
    (hχ : TauCeti.UpperUnitriangularGroup.IsRegularChar χ) :
    {φ : GL (Fin (n + 1)) F → ℂ |
        ∃ V : FDRep ℂ (GL (Fin (n + 1)) F), CategoryTheory.Simple V ∧ IsGeneric χ V.ρ ∧
          V.character = φ}.ncard =
      Nat.card F ^ (n + 1) - Nat.card F ^ n := by
  sorry

/-- §2.11 Kondo's Gauss sums of the cuspidal characters. Let `L` be an extension of `F` of degree
`n ≥ 1`, `θ` a regular character of `Lˣ`, `ψ₀` a nontrivial additive character of `F` and `V` a
representation whose character has the values `HasCuspidalValues θ` of `σ_θ`. The operator
`Σ_x ψ₀(tr x)·x` on `V` is the scalar `(−1)^{n−1} q^{n(n−1)/2} g_n(θ)`, where
`g_n(θ) = Σ_{z ∈ Lˣ} θ(z)ψ₀(Tr_{L/F} z)` is the Gauss sum of `θ` and `ψ₀ ∘ Tr_{L/F}` (Mathlib's
`gaussSum` of the multiplicative character `θ` and the additive character `ψ₀ ∘ Tr_{L/F}`). -/
theorem gaussSum_of_hasCuspidalValues (hn : 1 ≤ n) (L : Type*) [Field L] [Algebra F L]
    (hL : Module.finrank F L = n) (θ : Lˣ →* ℂˣ)
    (hθ : Function.Injective fun j : Fin n => θ ^ Nat.card F ^ (j : ℕ))
    (ψ₀ : AddChar F ℂ) (hψ₀ : ψ₀ ≠ 1) (V : FDRep ℂ (GL (Fin n) F))
    (hV : HasCuspidalValues θ V.character) :
    ∑ᶠ x : GL (Fin n) F, ψ₀ (Matrix.trace (x : Matrix (Fin n) (Fin n) F)) • V.ρ x =
      ((-1) ^ (n - 1) * (Nat.card F : ℂ) ^ (n * (n - 1) / 2) *
          ∑ᶠ z : Lˣ, ((θ z : ℂˣ) : ℂ) * ψ₀ (Algebra.trace F L (z : L))) •
        LinearMap.id := by
  sorry

end Representations

section Shintani

variable {F F' : Type*} [Field F] [Finite F] [Field F'] [Finite F'] [Algebra F F'] {n : ℕ}

/-- §2.12 (a) Norm classes. Let `σ` be the Frobenius `x ↦ x^q` of `F′` over `F`, acting entrywise
on `GL_n(F′)` as `Fr`, and `Nm(δ) = δ·Fr(δ)⋯Fr^{d−1}(δ)`, `d = [F′ : F]`. Every conjugacy class of
`GL_n(F)` is a norm class, and two elements of `GL_n(F′)` are `Fr`-conjugate, `δ′ = y⁻¹δFr(y)`,
exactly when they have the same norm class. With Tau Ceti's
`AlgEquiv.exists_isConj_map_shintaniNorm` (every norm is conjugate to an element of `GL_n(F)`) and
`Matrix.GeneralLinearGroup.isConj_of_isConj_map` (which is unique up to conjugacy there), taking
the norm class is a bijection from the `Fr`-conjugacy classes of `GL_n(F′)` onto the conjugacy
classes of `GL_n(F)`. -/
theorem norm_isConj_bijective (σ : F' ≃ₐ[F] F') (hσ : ∀ x, σ x = x ^ Nat.card F) :
    (∀ γ : GL (Fin n) F, ∃ δ : GL (Fin n) F',
        IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ)) ∧
      (∀ δ δ' : GL (Fin n) F',
        (∃ y : GL (Fin n) F', δ' = y⁻¹ * δ * TauCeti.glMapMulAut (Fin n) F' (F' ≃ₐ[F] F') σ y) ↔
          ∃ γ : GL (Fin n) F,
            IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ) ∧
              IsConj (σ.shintaniNorm δ') (Matrix.GeneralLinearGroup.map (algebraMap F F') γ)) := by
  sorry

/-- §2.12 (a) The fibres of the norm, for the Frobenius `σ : x ↦ x^q` of `F′` over `F`:
`#{δ ∈ GL_n(F′) : Nm(δ) ∼ γ}·|GL_n(F)| = #(class of γ)·|GL_n(F′)|`. -/
theorem card_norm_fiber_mul_card (σ : F' ≃ₐ[F] F') (hσ : ∀ x, σ x = x ^ Nat.card F)
    (γ : GL (Fin n) F) :
    Nat.card {δ : GL (Fin n) F' //
        IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ)} *
        Nat.card (GL (Fin n) F) =
      Nat.card {γ' : GL (Fin n) F // IsConj γ γ'} * Nat.card (GL (Fin n) F') := by
  sorry

/-- §2.12 (b) The Shintani lift is an isometry. Let `σ : x ↦ x^q` be the Frobenius of `F′` over
`F`. For class functions `f`, `f′` on `GL_n(F)` and their lifts `L = Sh_d f`, `L′ = Sh_d f′`
(`L(δ) = f(γ)` for `γ` in the norm class of `δ`),
`|GL_n(F′)|⁻¹ Σ_δ L(δ)·conj(L′(δ)) = |GL_n(F)|⁻¹ Σ_γ f(γ)·conj(f′(γ))`. -/
theorem shintaniLift_isometry (σ : F' ≃ₐ[F] F') (hσ : ∀ x, σ x = x ^ Nat.card F)
    (f f' : GL (Fin n) F → ℂ) (hf : ∀ g h, IsConj g h → f g = f h)
    (hf' : ∀ g h, IsConj g h → f' g = f' h) (L L' : GL (Fin n) F' → ℂ)
    (hL : ∀ δ γ, IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ) →
      L δ = f γ)
    (hL' : ∀ δ γ, IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ) →
      L' δ = f' γ) :
    (Nat.card (GL (Fin n) F') : ℂ)⁻¹ * ∑ᶠ δ : GL (Fin n) F', L δ * starRingEnd ℂ (L' δ) =
      (Nat.card (GL (Fin n) F) : ℂ)⁻¹ * ∑ᶠ γ : GL (Fin n) F, f γ * starRingEnd ℂ (f' γ) := by
  sorry

end Shintani

section ShintaniLifting

variable {F F' : Type} [Field F] [Finite F] [Field F'] [Finite F'] [Algebra F F'] {n : ℕ}

/-- §2.12 (d) Shintani's lifting theorem. Let `σ : x ↦ x^q` be the Frobenius of `F′` over `F`,
acting entrywise on `GL_n(F′)` as `Fr`, and `d = [F′ : F]`. There is a bijection `χ ↦ χ′` from the
irreducible characters of `GL_n(F)` onto the irreducible characters of `GL_n(F′)` fixed by `Fr`
(`χ′ ∘ Fr = χ′`, that is `ρ ∘ Fr ≅ ρ`), such that for every `χ` there are a representation `W` of
`GL_n(F′)` with character `χ′`, an operator `A` on `W` with `A ∘ W(g) = W(Fr g) ∘ A` for every `g`
and `A^d = 1` (the extension of `W` to `GL_n(F′) ⋊ ⟨Fr⟩` in which `Fr` acts by `A`), and a sign
`ε = ±1` with `χ(γ) = ε·tr(W(δ) ∘ A)` whenever `Nm(δ)` is conjugate to `γ`: the Shintani lift of `χ`
is `ε` times the character of the extension on the coset `GL_n(F′)·Fr`. -/
theorem exists_shintaniCorrespondence (σ : F' ≃ₐ[F] F') (hσ : ∀ x, σ x = x ^ Nat.card F) :
    ∃ e : {χ : GL (Fin n) F → ℂ //
          ∃ V : FDRep ℂ (GL (Fin n) F), CategoryTheory.Simple V ∧ V.character = χ} ≃
        {χ' : GL (Fin n) F' → ℂ //
          (∃ W : FDRep ℂ (GL (Fin n) F'), CategoryTheory.Simple W ∧ W.character = χ') ∧
            ∀ g, χ' (TauCeti.glMapMulAut (Fin n) F' (F' ≃ₐ[F] F') σ g) = χ' g},
      ∀ χ, ∃ (W : FDRep ℂ (GL (Fin n) F')) (A : W →ₗ[ℂ] W) (ε : ℂ),
        W.character = (e χ).1 ∧
          (∀ g, A ∘ₗ W.ρ g = W.ρ (TauCeti.glMapMulAut (Fin n) F' (F' ≃ₐ[F] F') σ g) ∘ₗ A) ∧
          A ^ Module.finrank F F' = 1 ∧ (ε = 1 ∨ ε = -1) ∧
          ∀ (δ : GL (Fin n) F') (γ : GL (Fin n) F),
            IsConj (σ.shintaniNorm δ) (Matrix.GeneralLinearGroup.map (algebraMap F F') γ) →
              χ.1 γ = ε * LinearMap.trace ℂ W (W.ρ δ ∘ₗ A) := by
  sorry

end ShintaniLifting

end TauCetiRoadmap.DeligneLusztigTheory
