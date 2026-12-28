import Mathlib.NumberTheory.NumberField.AdeleRing
import Mathlib.NumberTheory.NumberField.CMField
import TauCeti.NumberTheory.NumberField.Global.Adeles.GaloisAction

/-!
# Adelic unitary groups and algebraic modular forms: target signatures

This file is not the roadmap. The definitive document for this folder is `README.md`, which states
every target of the roadmap. This file states, against the pinned Mathlib and Tau Ceti, one
headline theorem, Landherr's theorem for spaces with adelic frames (3.3 (a)), with the two
definitions its statement needs, and says for each other headline theorem what it lacks.

Every headline is a statement about a hermitian space `V = (J, x)` with an adelic frame over a CM
field `E` (3.1): a hermitian matrix `J` over `E` together with an invertible matrix `x` over the
adeles of `E` that carries the form of `J` to a fixed diagonal sign form at the infinite places and
to the identity at the finite places. The pinned libraries have the carriers of this notion:
Mathlib has CM fields and their complex conjugation (`NumberField.IsCMField`,
`NumberField.IsCMField.complexConj`), the adele ring of a number field (`NumberField.AdeleRing`)
and the unitary group of matrices over a star ring (`Matrix.unitaryGroup`); Tau Ceti has the action
of field automorphisms on the adeles (`TauCeti.GlobalNumberFields.adeleGaloisAction`, with its
finite and infinite components `TauCeti.GlobalNumberFields.finiteAdeleGaloisAction` and
`TauCeti.GlobalNumberFields.infiniteAdeleGaloisAction`). A space with an adelic frame is a
structure on these carriers (`FramedSpace`, with the sign form `signForm`): the frame condition is
an identity of matrices over `NumberField.AdeleRing`, and at an infinite place `w` every
isomorphism of the completion `E_w` with `ℂ` that extends an embedding inducing `w` carries the
conjugation of `E_w` to complex conjugation, so no CM type is needed. An element of the adelic
unitary group `G(s)` of the signs `s` is an adelic matrix that preserves the sign form (3.2 (c)),
which is all that 3.3 (a) uses of `G(s)`. Neither library has `G(s)` with its Haar measure and its
levels, nor the other objects that the remaining headlines need:

* Mahler's criterion and the integral over a definite quotient as a class sum (4.4): they need
  `G(s)` with its rational points and its height (4.2), the quotient measure of `Γ_V\G(s)`
  (1.1, 3.1) and the weighted class sums (1.4).
* The cuspidality, rapid decay and finite dimension of the forms of a cusp kernel (5.4): they need
  cusp kernels on the real points `G_∞(s)` and the spaces `𝒜(V, e, K)` of forms of a type and a
  level (5.1).
* Algebraic modular forms as forms of a discrete-series type on the standard definite space
  (6.4 (a)): it needs the weight representations in the model of products of minors
  (IntegralRepresentationsOfGeneralLinearGroups §1.1), their highest vector, and the
  discrete-series kernel `e_l`, whose coefficient `c_λ` is HolomorphicDiscreteSeriesOfUnitaryGroups
  §4.1 (d).
* The comparison of traces for Hecke functions cuspidal at a split place (7.13): it needs the
  spaces `𝒜(V, l, K)` of forms of a parameter `l` (5.1, with `e_l` as above), the Hecke algebra
  `ℋ(G_f, K)` of a level acting on `𝒜(V, l, K)` (1.4, 7.1), and cuspidality at a split place
  (7.1). Mathlib has the Hecke ring of a Hecke pair (`HeckeRing`, `IsHeckeTriple`) and Tau Ceti
  its product (`HeckeCosetModule.instRingHeckeRing`) and its module of cosets
  (`LeftCosetModule`); neither has the finite adelic group `G_f` with its levels, nor the action
  of a Hecke ring on the invariants of a representation by sums over the cosets `bK`.

Some steps are statable on Mathlib's carriers without these objects, for instance 7.12 (a), on
operators of finite-dimensional complex inner product spaces; they are not headlines, and no
signature is given for them in this file.
-/

namespace TauCetiRoadmap.ShortGRH.AdelicUnitaryGroupsAndAlgebraicModularForms

open NumberField NumberField.IsCMField TauCeti.GlobalNumberFields

/-- The sign form of a sign vector `s ∈ {±1}^n` over the adele ring `𝔸` of a number field `E`
(3.1): the diagonal matrix whose `i`-th entry is `s_i` at every infinite place and `1` at every
finite place, that is `diag(s)` at the infinite places and `1_n` at the finite places. -/
noncomputable def signForm (E : Type*) [Field E] [NumberField E] {n : ℕ} (s : Fin n → ℤˣ) :
    Matrix (Fin n) (Fin n) (AdeleRing (𝓞 E) E) :=
  Matrix.diagonal fun i =>
    ((((s i : ℤ) : InfiniteAdeleRing E), (1 : IsDedekindDomain.FiniteAdeleRing (𝓞 E) E)) :
      InfiniteAdeleRing E × IsDedekindDomain.FiniteAdeleRing (𝓞 E) E)

/-- A hermitian space with an adelic frame of signs `s` over a CM field `E` (3.1): a hermitian
matrix `J ∈ M_n(E)` and a frame `x ∈ GL_n(𝔸)` with `x*Jx = diag(s)` at every infinite place and
`x*Jx = 1_n` at every finite place, where `x* = x̄ᵀ` and complex conjugation acts on `𝔸` through
`TauCeti.GlobalNumberFields.adeleGaloisAction`. At an infinite place `w`, the isomorphism
`Φ_w : E_w ≅ ℂ` of a CM type carries the conjugation of `E_w` to complex conjugation and fixes the
entries `±1`, so this is the condition of 3.1 read through `Φ_w`, whichever CM type is chosen. -/
structure FramedSpace (E : Type*) [Field E] [NumberField E] [IsCMField E] {n : ℕ}
    (s : Fin n → ℤˣ) where
  /-- The Gram matrix `J` of the hermitian form `h_J(u, v) = ūᵀJv` on `E^n`. -/
  J : Matrix (Fin n) (Fin n) E
  /-- The frame `x`. -/
  x : GL (Fin n) (AdeleRing (𝓞 E) E)
  /-- `J` is hermitian: `J* = J`. -/
  hermitian : (J.map (complexConj E)).transpose = J
  /-- The frame condition: `x*Jx` is `diag(s)` at the infinite places and `1_n` at the finite
  places. -/
  frame : ((x : Matrix (Fin n) (Fin n) (AdeleRing (𝓞 E) E)).map
      (adeleGaloisAction (maximalRealSubfield E) E (complexConj E))).transpose *
      J.map (algebraMap E (AdeleRing (𝓞 E) E)) * (x : Matrix (Fin n) (Fin n) (AdeleRing (𝓞 E) E)) =
    signForm E s

/-- **Landherr's theorem for spaces with adelic frames** (3.3 (a)). Let `E` be a CM field, and let
`V = (J, x)` and `V′ = (J′, x′)` be spaces with adelic frames of the same signs `s`. Then there
is `a ∈ GL_n(E)` with `a*Ja = J′`. Moreover `a` and an element `g` of `G(s)`, an adelic matrix
that preserves the sign form (3.2 (c)), can be chosen with `x′ = a⁻¹xg` and
`x⁻¹(aγa⁻¹)x = g(x′⁻¹γx′)g⁻¹` for every `γ ∈ U(J′)(E⁺)`; so the rational points of `V` and `V′`
are conjugate in `G(s)`. The last identity is a consequence of `x′ = a⁻¹xg`, and holds for every
`γ ∈ GL_n(E)`. The README derives it from Landherr's theorem for hermitian spaces
(HermitianFormsAndLattices §3.1). No root of unity in `E` is assumed: 3.3 states (a) for every CM
field, and a proof under the 5040 condition, or under any hypothesis on roots of unity, does not
complete this target. -/
theorem FramedSpace.landherr {E : Type*} [Field E] [NumberField E] [IsCMField E] {n : ℕ}
    {s : Fin n → ℤˣ} (V V' : FramedSpace E s) :
    ∃ (a : GL (Fin n) E) (g : GL (Fin n) (AdeleRing (𝓞 E) E)),
      ((a : Matrix (Fin n) (Fin n) E).map (complexConj E)).transpose * V.J * a = V'.J ∧
      ((g : Matrix (Fin n) (Fin n) (AdeleRing (𝓞 E) E)).map
          (adeleGaloisAction (maximalRealSubfield E) E (complexConj E))).transpose *
          signForm E s * g = signForm E s ∧
      V'.x = (Matrix.GeneralLinearGroup.map (algebraMap E (AdeleRing (𝓞 E) E)) a)⁻¹ * V.x * g ∧
      ∀ γ : GL (Fin n) E,
        ((γ : Matrix (Fin n) (Fin n) E).map (complexConj E)).transpose * V'.J * γ = V'.J →
        V.x⁻¹ * Matrix.GeneralLinearGroup.map (algebraMap E (AdeleRing (𝓞 E) E)) (a * γ * a⁻¹) *
            V.x =
          g * (V'.x⁻¹ * Matrix.GeneralLinearGroup.map (algebraMap E (AdeleRing (𝓞 E) E)) γ * V'.x) *
            g⁻¹ := by
  sorry

end TauCetiRoadmap.ShortGRH.AdelicUnitaryGroupsAndAlgebraicModularForms
