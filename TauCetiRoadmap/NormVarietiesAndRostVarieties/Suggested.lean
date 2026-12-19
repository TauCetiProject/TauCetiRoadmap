module

public import Mathlib
public import TauCeti.RingTheory.MilnorK.Basic

/-!
# Norm varieties and Rost varieties: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti, the part of the roadmap that is statable there, each theorem with `sorry`:

* splitting fields of a class in Milnor K-theory modulo `ℓ`, `ℓ`-special fields, and the
  `ℓ`-generic splitting condition for a scheme over a field (README §0.1), with the degree one
  computation that makes `Spec k(a^{1/ℓ})` a norm variety;
* the vanishing of `{a, N(b)}` for a norm from the Kummer algebra `k[t]/(t^ℓ - a)` (README §0.1);
* the polynomials `Φ_r` and `Ψ_r` of the symbol chain, with real bodies, and the vanishing of
  `{a_1, …, a_r, b}` for a nonzero value `b` of `Φ_r` or of `Ψ_r` (README §3.3);
* the coefficient computation behind `s_d(ℙ(A)) ≢ 0 (mod ℓ²)` (README §4.1).

Everything else in `README.md` is specified there only. Norm varieties themselves could be stated:
Mathlib has smooth morphisms of a given relative dimension
(`AlgebraicGeometry.SmoothOfRelativeDimension`) and function fields
(`AlgebraicGeometry.Scheme.functionField`), and Tau Ceti has projective morphisms
(`TauCeti.AlgebraicGeometry.IsProjective`). The headline theorems are not statable, for these
reasons, and nothing is stated in their place:

* the existence of norm varieties (README §5.4) assumes `BK(<n, ℓ)`, the bijectivity of the
  Galois symbol `K^M_m(F)/ℓ → H^m(F, μ_ℓ^{⊗m})` for `m < n`, and the pins have no Galois symbol
  in general degree and level;
* that norm varieties are `ν_{n-1}`-varieties and Rost varieties (README §§4.2, 5.3, 5.4) needs
  the characteristic number `s_d`, the degree of a Chern class of the tangent bundle; Tau Ceti has
  Chow groups and the degree of zero-cycles, but neither library has Chern classes of vector
  bundles in Chow groups;
* condition (R-c), the norm principle and the exact sequence of a norm variety (README §§1.4,
  5.2, 5.3) need the group `A₀(X, K₁)` of zero-cycles with coefficients in `K₁` and its norm map,
  which neither library has;
* Rost's chain lemma (README §3.5) needs the first Chern class of an invertible sheaf and its
  powers in the Chow ring of the chain variety.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.NormVarietiesAndRostVarieties

open TauCeti Polynomial

/-! ## Splitting fields and `ℓ`-special fields (README §0.1) -/

/-- A class `a` in the Milnor ring of `k` is *split modulo `ℓ`* by a `k`-algebra `F` if its image
in the Milnor ring of `F` is divisible by `ℓ`. For a symbol `a = {a_1, …, a_n}` and a field `F`
this says that `F` is a splitting field of `a ∈ K_n^M(k)/ℓ`: an element of degree `n` that is `ℓ`
times an element is `ℓ` times its component of degree `n`. -/
def Splits (ℓ : ℕ) {k : Type u} [CommRing k] (a : MilnorK k) (F : Type u) [CommRing F]
    [Algebra k F] : Prop :=
  ∃ y : MilnorK F, MilnorK.map (algebraMap k F) a = ℓ • y

/-- A field is *`ℓ`-special* if `ℓ` is invertible in it and the degree of every finite extension
is a power of `ℓ`. -/
def IsEllSpecial (ℓ : ℕ) (k : Type u) [Field k] : Prop :=
  (ℓ : k) ≠ 0 ∧ ∀ (K : Type u) [Field K] [Algebra k K] [FiniteDimensional k K],
    ∃ m : ℕ, Module.finrank k K = ℓ ^ m

/-- Descent of splitting along an extension of degree prime to `ℓ`: if a finite extension `E/F`
of degree prime to `ℓ` splits `a`, so does `F`. This is the transfer argument: restriction
followed by the Milnor norm is multiplication by the degree. -/
theorem Splits.of_coprime_finrank {ℓ : ℕ} (hℓ : ℓ.Prime) {k : Type u} [Field k] (l : List kˣ)
    {F E : Type u} [Field F] [Field E] [Algebra k F] [Algebra k E] [Algebra F E]
    [IsScalarTower k F E] [FiniteDimensional F E] (hdeg : (Module.finrank F E).Coprime ℓ)
    (h : Splits ℓ (MilnorK.symbol l) E) : Splits ℓ (MilnorK.symbol l) F := by
  sorry

/-- Degree one: a field `F` splits the symbol `{a}` exactly when `a` is an `ℓ`-th power in `F`.
Together with the irreducibility of `X ^ ℓ - a` this is why `Spec k(a^{1/ℓ})` is a norm variety
for `{a}`. -/
theorem splits_ofUnit_iff {ℓ : ℕ} (hℓ : ℓ.Prime) {k : Type u} [Field k] (a : kˣ) (F : Type u)
    [Field F] [Algebra k F] :
    Splits ℓ (MilnorK.ofUnit a) F ↔ ∃ b : F, b ^ ℓ = algebraMap k F a := by
  sorry

/-- A scheme `X` over a field `k`, with structure morphism `f`, is *`ℓ`-generic* for the class `a`
if every field `F` over `k` that splits `a` has a finite extension `E` of degree prime to `ℓ` over
which `X` has a point. An `ℓ`-generic splitting variety is an integral such `X` whose function
field also splits `a`; a norm variety for a nonzero symbol of length `n` is moreover smooth and
projective of dimension `ℓ ^ (n - 1) - 1`. -/
def IsEllGeneric (ℓ : ℕ) {k : Type u} [Field k] (a : MilnorK k) {X : AlgebraicGeometry.Scheme.{u}}
    (f : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of k)) : Prop :=
  ∀ (F : Type u) [Field F] [Algebra k F], Splits ℓ a F →
    ∃ (E : Type u) (_ : Field E) (_ : Algebra F E) (_ : FiniteDimensional F E),
      (Module.finrank F E).Coprime ℓ ∧
      ∃ x : AlgebraicGeometry.Spec (CommRingCat.of E) ⟶ X,
        CategoryTheory.CategoryStruct.comp x f =
          AlgebraicGeometry.Spec.map
            (CommRingCat.ofHom ((algebraMap F E).comp (algebraMap k F)))

/-- The criterion of README §0.1: to check that `X` is `ℓ`-generic it suffices to produce a point
over every `ℓ`-special field that splits the class. -/
theorem isEllGeneric_of_ellSpecial {ℓ : ℕ} (hℓ : ℓ.Prime) {k : Type u} [Field k]
    (hk : (ℓ : k) ≠ 0) (a : MilnorK k) {X : AlgebraicGeometry.Scheme.{u}}
    (f : X ⟶ AlgebraicGeometry.Spec (CommRingCat.of k))
    [AlgebraicGeometry.LocallyOfFiniteType f]
    (h : ∀ (F : Type u) [Field F] [Algebra k F], IsEllSpecial ℓ F → Splits ℓ a F →
      ∃ x : AlgebraicGeometry.Spec (CommRingCat.of F) ⟶ X,
        CategoryTheory.CategoryStruct.comp x f =
          AlgebraicGeometry.Spec.map (CommRingCat.ofHom (algebraMap k F))) :
    IsEllGeneric ℓ a f := by
  sorry

/-! ## Norms from Kummer algebras (README §0.1; HW, Lemma 9.18) -/

/-- For a unit `a` of a field `k` and an element `b` of the Kummer algebra `k[t]/(t^ℓ - a)` whose
norm is a unit `c`, the symbol `{a, c}` is divisible by `ℓ` in the Milnor ring of `k`. -/
theorem symbol_norm_adjoinRoot {ℓ : ℕ} (hℓ : ℓ.Prime) {k : Type u} [Field k] (a : kˣ)
    (b : AdjoinRoot (X ^ ℓ - C (a : k))) (c : kˣ) (hc : (c : k) = Algebra.norm k b) :
    ∃ y : MilnorK k, MilnorK.symbol [a, c] = ℓ • y := by
  sorry

/-! ## The symbol chain (README §3.3; HW, (9.20), (9.21) and Lemma 9.23) -/

section SymbolChain

variable {k : Type u} [CommRing k] (ℓ : ℕ) [NeZero ℓ]

/-- The polynomial `Φ_r` in `ℓ ^ r` variables attached to `a_1, a_2, …` (here `a 0, a 1, …`). The
variables are indexed by `Fin r → Fin ℓ`; the family `x_i` of README §3.3 consists of the
variables whose index begins with `i`. `Φ_0 = t ^ ℓ` and
`Φ_{r+1}(x_0, …, x_{ℓ-1}) = Φ_r(x_0) * ∏_{i ≠ 0} (1 - a_{r+1} Φ_r(x_i))`. -/
noncomputable def Phi (a : ℕ → k) : (r : ℕ) → MvPolynomial (Fin r → Fin ℓ) k
  | 0 => MvPolynomial.X (fun i => i.elim0) ^ ℓ
  | r + 1 =>
    MvPolynomial.rename (Fin.cons 0) (Phi a r) *
      ∏ i ∈ Finset.univ.erase (0 : Fin ℓ),
        (1 - MvPolynomial.C (a r) * MvPolynomial.rename (Fin.cons i) (Phi a r))

/-- The polynomial `Ψ_{r+1}` in the `ℓ ^ (r+1) - ℓ ^ r` variables whose index does not begin with
`0`: `Ψ_{r+1}(x_1, …, x_{ℓ-1}) = ∏_{i ≠ 0} (1 - a_{r+1} Φ_r(x_i))`. -/
noncomputable def Psi (a : ℕ → k) (r : ℕ) : MvPolynomial (Fin (r + 1) → Fin ℓ) k :=
  ∏ i ∈ Finset.univ.erase (0 : Fin ℓ),
    (1 - MvPolynomial.C (a r) * MvPolynomial.rename (Fin.cons i) (Phi ℓ a r))

end SymbolChain

/-- A nonzero value `b` of `Φ_r` formed from units `a_1, …, a_r` of a field satisfies
`{a_1, …, a_r, b} = 0` modulo `ℓ`. -/
theorem symbol_append_Phi_value {ℓ : ℕ} [NeZero ℓ] (hℓ : ℓ.Prime) {k : Type u} [Field k]
    (l : List kˣ) (x : (Fin l.length → Fin ℓ) → k) (b : kˣ)
    (hb : (b : k) =
      MvPolynomial.eval x (Phi ℓ (fun i => ((l.getD i 1 : kˣ) : k)) l.length)) :
    ∃ y : MilnorK k, MilnorK.symbol (l ++ [b]) = ℓ • y := by
  sorry

/-- The same for a nonzero value `b` of `Ψ_{r+1}`, `r = l.length`, formed from the entries of
`l ++ [a]`: `{a_1, …, a_r, a, b}` is divisible by `ℓ`. -/
theorem symbol_append_Psi_value {ℓ : ℕ} [NeZero ℓ] (hℓ : ℓ.Prime) {k : Type u} [Field k]
    (l : List kˣ) (a : kˣ) (x : (Fin (l.length + 1) → Fin ℓ) → k) (b : kˣ)
    (hb : (b : k) =
      MvPolynomial.eval x
        (Psi ℓ (fun i => (((l ++ [a]).getD i 1 : kˣ) : k)) l.length)) :
    ∃ y : MilnorK k, MilnorK.symbol (l ++ [a, b]) = ℓ • y := by
  sorry

/-! ## The coefficient computation (README §4.1; HW, Lemma 10.7) -/

/-- In `(ℤ/ℓ²)[x][y]` reduce `∑_{i < ℓ} (y - i x) ^ (ℓ ^ m - 1)` modulo the monic polynomial
`∏_{i < ℓ} (y - i x)`. The coefficient of `y ^ (ℓ - 1)` in the remainder is `ℓ x ^ (ℓ ^ m - ℓ)`.
With `x = -c₁(J)` and `y = c₁(O(1))` on the projective bundle `ℙ(A)` over the chain variety this
gives `s_d(ℙ(A)) ≡ ℓ · deg x ^ dim S` modulo `ℓ²`. -/
theorem coeff_sum_pow_modByMonic {ℓ : ℕ} (hℓ : ℓ.Prime) {m : ℕ} (hm : 1 ≤ m) :
    ((∑ i ∈ Finset.range ℓ,
          (X - C ((i : (ZMod (ℓ ^ 2))[X]) * X)) ^ (ℓ ^ m - 1)) %ₘ
        (∏ i ∈ Finset.range ℓ, (X - C ((i : (ZMod (ℓ ^ 2))[X]) * X)))).coeff (ℓ - 1) =
      (ℓ : (ZMod (ℓ ^ 2))[X]) * X ^ (ℓ ^ m - ℓ) := by
  sorry

end TauCetiRoadmap.NormVarietiesAndRostVarieties
