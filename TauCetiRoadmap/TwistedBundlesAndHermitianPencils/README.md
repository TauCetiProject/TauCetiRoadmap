# Roadmap: twisted bundles and hermitian pencils

**Summary.** The results this roadmap serves are the Tate conjecture for divisors on smooth
projective schemes X₀ of dimension at most two over a finite field F, that CH¹(X₀) ⊗ ℚ_ℓ maps onto
the Galois-invariant part of H²(X₀ ×_F F̄, ℚ_ℓ(1)), and, for abelian varieties over global function
fields, the finiteness of Tate–Shafarevich groups and the Birch and Swinnerton-Dyer formula, which
DivisorClassesOnSurfacesOverFiniteFields is planned to deduce from the first. This roadmap reduces
the first to a uniform bound on the orders of Brauer classes, through the ℓ-adic Kummer theory of the
cohomological Brauer group H²(X, 𝔾_m) of a scheme. Its objects are the Tate module
T_ℓ H²(X, 𝔾_m), the map κ to it from H²(X, ℤ_ℓ(1)) = lim_n H²(X, μ_(ℓⁿ)), the classes that vanish
on every curve, the Frobenius germs of a scheme over an algebraic closure of 𝔽_p, and the relative
classes of a pair (X, Z). Throughout, ℓ is a prime invertible on the schemes involved.

The headline theorems are these.

- Let X be proper over an algebraically closed field k and ℓ ≠ char k. A fixed power of every
  numerically trivial line bundle is an n-th power in Pic(X) for every n invertible in k, so c₁
  induces Num(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1)); this map is injective, a combination of Chern classes
  vanishing on every curve being zero. If X is a smooth projective surface, every vector of
  V_ℓ H²(X, 𝔾_m) has a unique lift to H²(X, ℚ_ℓ(1)) vanishing on all curves, and lifts of
  eigenvectors of endomorphisms are eigenvectors.
- Let k be an algebraic closure of 𝔽_p, X a smooth projective surface over k, Z ⊂ X a closed
  subscheme smooth of dimension at most one, and ℓ ≠ p. Suppose that for all sufficiently
  divisible n, the Brauer images of the classes of H²(X, Z; ℤ/ℓᵗ) that vanish on curves and on
  which the Frobenius germ F_n acts by pⁿ have orders bounded independently of t. Then no nonzero
  vector of T_ℓ H²(X, 𝔾_m) is fixed by the arithmetic Frobenius germs: X is strong at ℓ.
- If X₀ is smooth projective over a finite field F and X₀ ×_F F̄ is strong at ℓ, then
  CH¹(X₀) ⊗ ℚ_ℓ → H²(X₀ ×_F F̄, ℚ_ℓ(1))^(Gal(F̄/F)) is surjective. Given the exclusion statement in
  characteristic p, a named hypothesis never asserted here, this holds for every smooth projective
  scheme of dimension at most two over a finite field of characteristic p.

SchemeAndStackFoundations supplies étale cohomology, the cohomological Brauer group and its
ℓ-adic Kummer sequence, with the kernel of κ the saturated ℤ_ℓ-span of Chern classes when
H²(X, μ_ℓ) is finite. EtaleCohomologyFoundations supplies finiteness, cycle classes, the trace and
the Frobenius comparisons;
AlgebraicModuliForArithmeticGeometryPartII the Picard scheme and numerical equivalence;
PurityForFlatCohomology injectivity at the generic point; MotivesAndAlgebraicCycles the Tate
predicate concluded at the end.

Below, Layer 0 kills the rational Chern classes of numerically trivial line bundles; Layer 1
writes out the ℓ-adic Kummer sequence and proves its naturality; Layer 2 detects divisor classes on
curves and lifts Brauer eigenvectors; Layer 3 carries injectivity at the generic point over to Tate
modules and modifications; Layer 4 defines the Frobenius germs, the strong property, relative
classes, the bound and the exclusion statement; Layer 5 makes the deductions.

## Conventions

**(i) Universes and carriers.** All schemes lie in one universe u. Cohomology is étale
cohomology: for a scheme X and an abelian sheaf F on the small étale site (Mathlib
`AlgebraicGeometry.Scheme.smallEtaleTopology`), Hⁱ(X, F) is Mathlib's `CategoryTheory.Sheaf.H`.
The sheaves 𝔾_m and μ_n are Tau Ceti's `AlgebraicGeometry.Scheme.GmEtale` and
`AlgebraicGeometry.Scheme.muEtale`. Pic(X) is Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`,
identified with H¹(X, 𝔾_m) by SchemeAndStackFoundations §2.11 (`hilbert90`). Pullback along a
morphism f : Y → X, written f^*, is that of SchemeAndStackFoundations §2.1: Tau Ceti's
`CategoryTheory.Sheaf.H.pullback` along the inverse image
`AlgebraicGeometry.Scheme.Hom.smallEtalePullback`, followed by the canonical maps
f⁻¹𝔾_(m,X) → 𝔾_(m,Y) and f⁻¹μ_(n,X) → μ_(n,Y) (§1.1(b)), and for constant coefficients by
the identification of the inverse image of a constant sheaf
(`AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso`).

**(ii) Schemes over a field.** For a field k, a k-scheme is a scheme separated and of finite type
over k. "Projective" is Tau Ceti's `TauCeti.AlgebraicGeometry.IsProjective` for the structure
morphism, and "smooth" is Mathlib's `AlgebraicGeometry.Smooth`. A smooth projective k-scheme need
not be connected and may be empty. Dimension is Krull dimension. A *curve over k* is a smooth
projective connected k-scheme of dimension one; a *surface over k* is a smooth projective k-scheme
whose irreducible components all have dimension two. A *curve on* a k-scheme X is a k-morphism
h : C → X from a curve C over k; constant morphisms are curves on X. A cohomology class y on X
*vanishes on curves* if h^*y = 0 for every curve h on X. For X proper over k, a line bundle is
*numerically trivial* if its degree on every integral closed curve of X is zero
(AlgebraicModuliForArithmeticGeometryPartII §0.4); in Tau Ceti this is
`TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial`, and the subgroup Pic^τ(X) ⊂ Pic(X) of
these classes is `TauCeti.AlgebraicGeometry.LineBundleClass.numericallyTrivialClasses`, so that
Num(X) = Pic(X)/Pic^τ(X) (AlgebraicModuliForArithmeticGeometryPartII §1.1).

**(iii) Root data.** For a scheme X and an integer n ≥ 1 invertible on X, a *root datum of order
n* on X is an isomorphism ζ : ℤ/n → μ_n of sheaves on X_ét. It induces isomorphisms
ζ_* : Hⁱ(X, ℤ/n) → Hⁱ(X, μ_n), and exp_ζ : Hⁱ(X, ℤ/n) → Hⁱ(X, 𝔾_m) is ζ_* followed by the map
induced by μ_n ⊂ 𝔾_m. Root data pull back along morphisms, compatibly with ζ_* and exp_ζ. Two root
data of order n differ by an automorphism u of the sheaf ℤ/n, that is a section of the locally
constant sheaf (ℤ/n)ˣ, a unit of the ring H⁰(X, ℤ/n); u acts on Hⁱ(X, ℤ/n) by cup product, and
exp_(ζ∘u)(v) = exp_ζ(u·v). For X connected and nonempty, H⁰(X, ℤ/n) = ℤ/n and u is a unit of ℤ/n.

**Checks.**

- Over Spec k with k separably closed and n invertible in k, root data of order n correspond to
  the primitive n-th roots of unity of k; there are φ(n) of them.
- A root datum is more than the invertibility of n: on Spec ℚ there is no root datum of order 3,
  since μ₃(ℚ) = {1} while ℤ/3 has three sections.
- On Spec ℝ with n = 2 the unique root datum sends 1 to −1, and exp_ζ : H²(ℝ, ℤ/2) = ℤ/2 →
  H²(ℝ, 𝔾_m) = Br(ℝ) = ℤ/2 is an isomorphism.
- On a disconnected X a change of root datum is a locally constant unit, not a scalar: on
  X = Spec ℂ ⊔ Spec ℂ with n = 3 and ω a primitive cube root of unity, the root datum sending 1 to ω
  on both points and the one sending 1 to ω on the first point and to ω² on the second differ by
  u = (1, 2) ∈ (ℤ/3)ˣ × (ℤ/3)ˣ = H⁰(X, ℤ/3)ˣ, which no unit of ℤ/3 gives.

**(iv) Classical inputs.** Every classical theorem used (Kummer theory, finiteness, duality,
weights, the Picard scheme, numerical equivalence, purity) is a cited supplier theorem and never a
hypothesis. The only hypotheses that are open statements are the bound of §4.4, assumed in 5.1,
and the exclusion statement of §4.5, assumed in 5.2 and in 5.3(b); each is written as a hypothesis
where it is used.

**(v) ℓ-adic notation.** Let ℓ be a prime invertible on X. Then
`H^i(X, Z_l(1)) := lim_n H^i(X, mu_(l^n))`, the plain inverse limit of étale cohomology groups along
the maps induced by μ_(ℓⁿ⁺¹) → μ_(ℓⁿ), ζ ↦ ζ^ℓ, with its module structure over Mathlib's `PadicInt`;
and Hⁱ(X, ℚ_ℓ(1)) := ℚ_ℓ ⊗_(ℤ_ℓ) Hⁱ(X, ℤ_ℓ(1)), with ℚ_ℓ Mathlib's `Padic`. For an abelian group A,
T_ℓ A := lim_n A[ℓⁿ] along multiplication by ℓ is Tau Ceti's `TauCeti.TateModule`, a torsion-free
ℤ_ℓ-module (`TauCeti.TateModule.instIsTorsionFreePadicInt`), and V_ℓ A := ℚ_ℓ ⊗ T_ℓ A. The first
Chern class c₁ : Pic(X) → H²(X, μ_n) is the Kummer boundary of §1.1; its limit is
c₁ : Pic(X) → H²(X, ℤ_ℓ(1)). More generally, for every integer j,
Hⁱ(X, ℤ_ℓ(j)) := lim_n Hⁱ(X, (ℤ/ℓⁿ)(j)) along the coefficient reductions, where (ℤ/ℓⁿ)(j) is the
twist of EtaleCohomologyFoundations §F.0.3 (the tensor power μ_(ℓⁿ)^(⊗j) for j ≥ 0, so ℤ/ℓⁿ for
j = 0, and its dual for j < 0), and Hⁱ(X, ℚ_ℓ(j)) := ℚ_ℓ ⊗_(ℤ_ℓ) Hⁱ(X, ℤ_ℓ(j)); for j = 1 these are
the groups above, and 2.3 uses j = d − 1 and j = d on a scheme of dimension d. The map
κ : H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m) sends (x_n) to the family of images of the x_n in
H²(X, 𝔾_m)[ℓⁿ], and κ_ℚ := ℚ_ℓ ⊗ κ. N(X) ⊂ H²(X, ℚ_ℓ(1)) is the ℚ_ℓ-span of c₁(Pic X).
Statements write H²(X, 𝔾_m), not Br(X): SchemeAndStackFoundations §2.22 reserves Br(X) for the
Azumaya group and writes Br′(X) for the torsion subgroup of H²(X, 𝔾_m), so that
T_ℓ H²(X, 𝔾_m) = T_ℓ Br′(X). These are the objects of SchemeAndStackFoundations §2.26, which
writes T_ℓ Br′(X).

**Checks.**

- The Kummer normalisation is that of EtaleCohomologyFoundations §0.9: on ℙ¹ over an algebraically
  closed field with ℓ ≠ char k, the trace of c₁(O(1)) ∈ H²(ℙ¹, μ_(ℓⁿ)) is +1. With the opposite
  sign of the boundary map it would be −1, and the degree formula of 2.1 would read c₁(L) ↦ −deg L.
- The transition maps go down the tower: on Spec ℝ with ℓ = 2, H²(ℝ, μ_(2ⁿ)) ≅ Br(ℝ)[2ⁿ] is ℤ/2
  for n ≥ 1 (and 0 for n = 0, μ₁ being trivial), and for n ≥ 1 the transition induces
  multiplication by 2 on Br(ℝ)[2ⁿ⁺¹] → Br(ℝ)[2ⁿ], which is zero; so H²(ℝ, ℤ₂(1)) = 0 = T₂ Br(ℝ).
  The colimit along the inclusions μ_(ℓⁿ) ⊂ μ_(ℓⁿ⁺¹) is a different object: on ℙ¹ over ℂ it is
  H²(ℙ¹, ℚ_ℓ/ℤ_ℓ(1)) = ℚ_ℓ/ℤ_ℓ, a torsion group, where the limit is ℤ_ℓ.

**(vi) Formal statements.** `Suggested.lean` states the divisibility statement of 0.1 as
`exists_pow_eq_pow_of_numericallyTrivial`, on Tau Ceti's Picard group and numerical triviality. The
other headline theorems (2.2 and 2.4, 5.1, 5.2 and 5.3) are not stated there: the pinned libraries
have the sheaves 𝔾_m and μ_n on the small étale site and their cohomology, but not the Kummer Chern
class c₁ of §1.1, which needs Pic(X) = H¹(X, 𝔾_m) and the Kummer sequence on the small étale site
(Tau Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass.frameTorsorClassEquiv` identifies Pic(X) with
the torsor classes of 𝔾_m on a big site, a nonabelian H¹ not compared there with the abelian group
`CategoryTheory.Sheaf.H`), nor the canonical maps f⁻¹𝔾_(m,X) → 𝔾_(m,Y) and f⁻¹μ_(n,X) → μ_(n,Y)
through which f^* acts on H²(−, 𝔾_m) and H²(−, μ_n). Its module docstring says what each one lacks.

**Section ids.** A citation §k(x), where x is the n-th letter of the alphabet, means the section
§k.n: §1(a) is §1.1 and §4(e) is §4.5. This roadmap writes §k.n; the letter form is the one in
which its planned continuations name these sections. The title names the series of five parts that
this roadmap opens: Hermitian pencils are planned for its Part II, and twisted bundles, on the
cochain model of RankGapsOnThickCrosses, for its later parts; neither occurs in this part.

## Layer 0: numerically trivial line bundles

### 0.1 Chern classes of numerically trivial line bundles

Let k be an algebraically closed field and X a proper k-scheme. Prove that there is an integer
m ≥ 1, depending only on X, such that for every numerically trivial line bundle L on X
(Conventions (ii)) and every integer n ≥ 1 invertible in k, L^(⊗m) ∈ n·Pic(X): there is a line
bundle M on X with L^(⊗m) ≅ M^(⊗n). Consequently, for every prime ℓ ≠ char k, m·c₁(L) = 0 in every
H²(X, μ_(ℓⁱ)) and in H²(X, ℤ_ℓ(1)), and c₁(L) = 0 in H²(X, ℚ_ℓ(1)), c₁ being the Kummer Chern
class (EtaleCohomologyFoundations §0.9, on the quasi-compact quasi-separated X). So
c₁ ⊗ ℚ_ℓ : Pic(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1)) factors through Num(X) ⊗ ℚ_ℓ. Lean: the divisibility
statement is `exists_pow_eq_pow_of_numericallyTrivial`.

Route. Let G = Pic_(X/k), a commutative group scheme locally of finite type over k
(AlgebraicModuliForArithmeticGeometryPartII §2.1), with G(k) = Pic(X) since k is algebraically
closed (AlgebraicModuliForArithmeticGeometryPartII §2.4: the cokernel of Pic(X) → G(k) lies in the
Brauer group of the spectrum of the finite k-algebra H⁰(X, O_X), a finite product of local Artinian
rings with residue field k, which are strictly henselian, so that this Brauer group is zero). Let G⁰ be its identity component, an open
connected subgroup of finite type (GroupSchemesOverABase §4.6). The numerically trivial classes are
the k-points of Pic^τ_(X/k) = ⋃_(m ≥ 1) [m]⁻¹(G⁰), [m] being multiplication by m on G, which is
open, closed and of finite type (AlgebraicModuliForArithmeticGeometryPartII §2.5; for X
projective, KLE05, Theorem 6.3, pp. 52–53, for the points and Proposition 6.12, p. 57, for the
finite type). So Pic^τ_(X/k) is the
union of finitely many cosets of the open subgroup G⁰, each with a k-point, and the group
Pic^τ_(X/k)(k)/G⁰(k) is finite; take m its order, so that L^(⊗m) ∈ G⁰(k). The group G⁰(k) is
n-divisible by GroupSchemesOverABase §4.10, as G⁰ is connected, commutative and of finite type
over the algebraically closed field k and n is invertible in k. Hence
L^(⊗m) ≅ M^(⊗n) with M ∈ G⁰(k) ⊂ Pic(X). For n = ℓⁱ this gives c₁(L^(⊗m)) = ℓⁱ·c₁(M) = 0 in
H²(X, μ_(ℓⁱ)), and so the limit class vanishes, the classes c₁(L) at the levels ℓⁱ being
compatible with the transition maps (SchemeAndStackFoundations §2.26). For X normal, integral and
projective, (Pic⁰_(X/k))_red is an abelian variety (KLE05, Remark 5.25, p. 51), which gives the divisibility at
once; the route above needs no normality.

The API is the following.

- The integer m can be taken to be the order of the finite group π₀(Pic^τ_(X/k)); for X with
  Pic^τ_(X/k) connected, m = 1.
- For a k-morphism f : Y → X of proper k-schemes, f^* maps numerically trivial bundles to
  numerically trivial bundles, by the finite pullback law of AlgebraicModuliForArithmeticGeometryPartII
  §0.1 on each curve of Y not contracted by f, and the factorisation through Num is compatible with
  f^*.

*Needs:* AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 2.1, 2.4 and 2.5;
GroupSchemesOverABase §§4.6 and 4.10; SchemeAndStackFoundations §§2.11 and 2.26;
EtaleCohomologyFoundations §0.9; Tau Ceti
`TauCeti.AlgebraicGeometry.LineBundleClass`,
`TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial`.

**Checks.**

- Over a field algebraic over a finite field every numerically trivial line bundle has finite order
  (AlgebraicModuliForArithmeticGeometryPartII §2.12(b)), which gives c₁(L) = 0 in H²(X, ℚ_ℓ(1)) at
  once but not m = 1: the Enriques surface of the next Check, over an algebraic closure of a finite
  field of odd characteristic, needs m = 2. Over ℂ, on an elliptic curve E, L = O(P − Q) has
  infinite order when P − Q is not torsion, yet L = M^(⊗n) for every n ≥ 1 because E(ℂ) is
  divisible; there 0.1 holds with m = 1.
- The factor m is needed for the integral statement: on an Enriques surface Y over an algebraically
  closed field of characteristic ≠ 2, Pic(Y) ≅ ℤ¹⁰ ⊕ ℤ/2 with ω_Y the torsion class, which is
  numerically trivial and not in 2·Pic(Y). So m = 1 fails for n = 2, and with ℓ = 2, c₁(ω_Y) ≠ 0
  in H²(Y, μ₂) and in H²(Y, ℤ₂(1)), while m = 2 works and c₁(ω_Y) = 0 in H²(Y, ℚ₂(1)).
- Degree zero on one curve is not numerical triviality, and the conclusion fails for it: on
  ℙ¹ × ℙ¹, with Pic = ℤ², the bundle O(1, −1) has degree 0 on the diagonal and degree 1 on a fibre
  ℙ¹ × {y}. For a fixed m ≥ 1, its power O(m, −m) is an n-th power only when n divides m, so no m
  serves every n invertible in k.

### Examples

- On ℙʳ with r ≥ 1, Pic = ℤ and Pic^τ = 0; on ℙ⁰ = Spec k, Pic = 0. On an elliptic curve E,
  Pic^τ = Pic⁰ = E(k), divisible by every n invertible in k, and m = 1.
- On an Enriques surface in characteristic ≠ 2, Pic^τ ≅ ℤ/2 and m = 2.
- On 𝔾_m over an algebraically closed field, multiplication by n is t ↦ tⁿ: for n invertible it is
  surjective and étale with kernel μ_n, and every element of k^× has an n-th root, the case 𝔾_m of
  the divisibility of GroupSchemesOverABase §4.10 used in 0.1.

### Dependencies

0.1 uses AlgebraicModuliForArithmeticGeometryPartII §§0.1, 0.4, 1.1, 2.1, 2.4 and 2.5,
GroupSchemesOverABase §§4.6 and 4.10, SchemeAndStackFoundations §§2.11 and 2.26 and
EtaleCohomologyFoundations §0.9.

## Layer 1: the ℓ-adic Kummer sequence

### 1.1 The Kummer sequence at finite level

Let X be a scheme and n ≥ 1 an integer invertible on X. The Kummer sequence
0 → μ_n → 𝔾_m → 𝔾_m → 0, with the n-th power map on the right, is exact on X_ét
(SchemeAndStackFoundations §2.11; on the big étale site of X it is Tau Ceti's
`AlgebraicGeometry.Scheme.kummerSequence_shortExact`). Define c₁ : Pic(X) → H²(X, μ_n) as its
boundary map composed with `hilbert90`; on a quasi-compact quasi-separated scheme it agrees with
EtaleCohomologyFoundations §0.9's Kummer Chern class. Clause (a) below is
SchemeAndStackFoundations §2.22's theorem and clause (c) is SchemeAndStackFoundations §2.26's, both
cited and not proved again here; prove (b).

- (a) The sequence 0 → Pic(X)/n → H²(X, μ_n) → H²(X, 𝔾_m)[n] → 0 is exact, the first map induced
  by c₁ and the second by μ_n ⊂ 𝔾_m. This is SchemeAndStackFoundations §2.22's
  `brauer_kummer_sequence`, with Br′(X)[n] = H²(X, 𝔾_m)[n]. Hence c₁(L) = 0 in H²(X, μ_n) if and
  only if L ∈ n·Pic(X); a class of H²(X, μ_n) maps to zero in H²(X, 𝔾_m) if and only if it is
  c₁(L) for some L; and H²(X, 𝔾_m)[n] is the image of H²(X, μ_n).
- (b) For every morphism f : Y → X, f^*c₁(L) = c₁(f^*L), and f^* commutes with the maps of (a).
  On H²(−, μ_n) and H²(−, 𝔾_m) the pullback uses the canonical maps f⁻¹μ_(n,X) → μ_(n,Y) and
  f⁻¹𝔾_(m,X) → 𝔾_(m,Y); on Br′ it is SchemeAndStackFoundations §2.22's pullback.
- (c) For m, n ≥ 1 with mn invertible on X: the map μ_(mn) → μ_n, ζ ↦ ζ^m, sends c₁(L) to c₁(L),
  induces the projection Pic(X)/mn → Pic(X)/n and multiplication by m from H²(X, 𝔾_m)[mn] to
  H²(X, 𝔾_m)[n]; the inclusion μ_n ⊂ μ_(mn) sends c₁(L) to m·c₁(L). This is
  SchemeAndStackFoundations §2.26's first statement.

Route. (a) and (c) are the cited statements. (b) is the naturality of connecting maps under
pullback (SchemeAndStackFoundations §2.1, `pullback_δ`) applied to the pullback of the Kummer
sequence, with EtaleCohomologyFoundations §F.0.3 for the identification of μ_n under pullback.

*Needs:* SchemeAndStackFoundations §§2.1, 2.11, 2.22 and 2.26; EtaleCohomologyFoundations §§0.9
and F.0.3; Tau Ceti `CategoryTheory.Sheaf.H.pullback`,
`AlgebraicGeometry.Scheme.GmEtale`, `AlgebraicGeometry.Scheme.muEtale`,
`TauCeti.AlgebraicGeometry.LineBundleClass`; Mathlib `CategoryTheory.Sheaf.H`.

**Checks.**

- The right-hand term is the n-torsion, not the quotient by n: on Spec ℚ_p with n = 2, Pic = 0 and
  H²(ℚ_p, μ₂) ≅ ℤ/2, which is Br(ℚ_p)[2] for Br(ℚ_p) ≅ ℚ/ℤ, while Br(ℚ_p)/2 = 0.
- On ℙ¹ over an algebraically closed field, Pic(ℙ¹)/n = ℤ/n maps isomorphically onto
  H²(ℙ¹, μ_n) ≅ ℤ/n and H²(ℙ¹, 𝔾_m) = 0.
- The inclusion is not a transition map of the tower: on ℙ¹, the inclusion μ_ℓ ⊂ μ_(ℓ²) sends
  c₁(O(1)), of trace 1 in ℤ/ℓ, to ℓ·c₁(O(1)), of trace ℓ in ℤ/ℓ², whereas ζ ↦ ζ^ℓ from μ_(ℓ²) to
  μ_ℓ sends c₁(O(1)) to c₁(O(1)).

### 1.2 The ℓ-adic limit

Let X be a scheme and ℓ a prime invertible on X. Clauses (a)–(c) below are
SchemeAndStackFoundations §2.26's theorems, written out in the form used in this roadmap and not
proved again here; prove (d).

- (a) The sequence 0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m) → 0, with first map
  induced by c₁ and second map κ, is exact. Hence κ and κ_ℚ are surjective and vanish on c₁(Pic X),
  and κ_ℚ maps onto V_ℓ H²(X, 𝔾_m).
- (b) Strictness: for all i ≥ 0 and m ≥ 0, the kernel of the projection
  Hⁱ(X, ℤ_ℓ(1)) → Hⁱ(X, μ_(ℓᵐ)) is ℓᵐ·Hⁱ(X, ℤ_ℓ(1)). Consequently Hⁱ(X, ℤ_ℓ(1)) is ℓ-adically
  separated and complete, and Hⁱ(X, ℤ_ℓ(1))/ℓᵐ embeds in Hⁱ(X, μ_(ℓᵐ)).
- (c) If Hⁱ(X, μ_ℓ) is finite, then every Hⁱ(X, μ_(ℓᵐ)) is finite and Hⁱ(X, ℤ_ℓ(1)) is a finitely
  generated ℤ_ℓ-module. This applies to every i when X is proper over a separably closed field of
  characteristic ≠ ℓ (EtaleCohomologyFoundations §F.3).
- (d) For every morphism f : Y → X, f^* on Hⁱ(−, ℤ_ℓ(1)) and on T_ℓ H²(−, 𝔾_m) commutes with c₁
  and κ.

Route. (a)–(c) are the cited theorems; their route is a lemma on inverse limits of exact sequences
whose left-hand images have surjective transition maps, applied to §1.1(a) along §1.1(c) and to the
sequences 0 → μ_(ℓⁿ) → μ_(ℓⁿ⁺ᵐ) → μ_(ℓᵐ) → 0. (d) is §1.1(b).

*Needs:* §1.1; SchemeAndStackFoundations §2.26; EtaleCohomologyFoundations §F.3; Tau Ceti
`TauCeti.TateModule`; Mathlib `PadicInt`, `Padic`, `CategoryTheory.Sheaf.H`.

**Checks.**

- On ℙ¹ over an algebraically closed field with ℓ ≠ char k, lim Pic/ℓⁿ = ℤ_ℓ maps isomorphically
  onto H²(ℙ¹, ℤ_ℓ(1)) ≅ ℤ_ℓ, generated by c₁(O(1)), and T_ℓ H²(ℙ¹, 𝔾_m) = 0.
- On Spec ℝ with ℓ = 2 every level H²(ℝ, μ_(2ⁿ)) with n ≥ 1 is ℤ/2 (the level n = 0 is 0), and the
  limit is 0, as is T₂ Br(ℝ); the limit is not the group at any level n ≥ 1.
- (c) needs its hypothesis: for X = Spec ℂ(t) and i = 1, H¹(X, μ_ℓ) = ℂ(t)^×/ℓ is infinite, and
  H¹(X, ℤ_ℓ(1)) = lim_n ℂ(t)^×/ℓⁿ contains a free ℤ_ℓ-module of infinite rank, one generator for
  each t − a with a ∈ ℂ, so it is not finitely generated.

### 1.3 The kernel of κ

Let X be a scheme and ℓ a prime invertible on X such that H²(X, ℤ_ℓ(1)) is a finitely generated
ℤ_ℓ-module (by 1.2(c), for instance when H²(X, μ_ℓ) is finite). Let S ⊂ H²(X, ℤ_ℓ(1)) be the
ℤ_ℓ-span of c₁(Pic X). The following are SchemeAndStackFoundations §2.26's theorems, written out
here and not proved again:

- (a) ker κ = S;
- (b) S is saturated: H²(X, ℤ_ℓ(1))/S is torsion-free, since κ embeds it in T_ℓ H²(X, 𝔾_m);
- (c) ker κ_ℚ = N(X), and κ_ℚ induces an isomorphism H²(X, ℚ_ℓ(1))/N(X) ≅ V_ℓ H²(X, 𝔾_m);
- (d) T_ℓ H²(X, 𝔾_m) is a free ℤ_ℓ-module of rank dim H²(X, ℚ_ℓ(1)) − dim N(X).

Route. These are the cited theorems: there (a) rests on 1.2(a), on strictness (1.2(b)) and on the
Krull intersection theorem for the finitely generated ℤ_ℓ-module H²(X, ℤ_ℓ(1))/S, and (b)–(d) follow
from (a) and the torsion-freeness of T_ℓ.

*Needs:* §1.2; SchemeAndStackFoundations §2.26; Tau Ceti
`TauCeti.TateModule.instIsTorsionFreePadicInt`; Mathlib `PadicInt`.

**Checks.**

- The span S can contain torsion: on an Enriques surface Y over an algebraically closed field of
  characteristic ≠ 2 with ℓ = 2, c₁(ω_Y) is a nonzero torsion element of H²(Y, ℤ₂(1)) (0.1,
  Checks); Br′(Y) is finite, so T₂ H²(Y, 𝔾_m) = 0, κ = 0 and S is all of H²(Y, ℤ₂(1)).
- Finite generation is needed: for X = ⊔_(i∈ℕ) ℙ¹_ℂ, Pic(X) = ∏_ℕ ℤ and H²(X, ℤ_ℓ(1)) =
  lim_n Pic(X)/ℓⁿ = ∏_ℕ ℤ_ℓ, which is larger than the ℤ_ℓ-span of the image of Pic(X): every element
  of that span has coordinates in a finitely generated subgroup of ℤ_ℓ, and ℤ_ℓ has infinite rank
  over ℤ.

### Examples

- For ℙʳ over an algebraically closed field, H²(ℙʳ, ℤ_ℓ(1)) = ℤ_ℓ·c₁(O(1)) = S and
  T_ℓ H²(ℙʳ, 𝔾_m) = 0.
- For a product E × E′ of elliptic curves over an algebraically closed field of characteristic
  ≠ ℓ, H²(E × E′, ℤ_ℓ(1)) ≅ ℤ_ℓ⁶, the rank of S is ρ = 2 + rank Hom(E, E′), and
  T_ℓ H²(E × E′, 𝔾_m) is free of rank 4 − rank Hom(E, E′).

### Dependencies

1.1 uses SchemeAndStackFoundations §§2.1, 2.11, 2.22 and 2.26 and EtaleCohomologyFoundations §§0.9
and F.0.3. 1.2 uses 1.1, SchemeAndStackFoundations §2.26 and EtaleCohomologyFoundations §F.3. 1.3
uses 1.2 and SchemeAndStackFoundations §2.26.

## Layer 2: curves and the detection of divisor classes

In this layer k is an algebraically closed field and ℓ a prime different from char k.

### 2.1 Curves

Let C be a curve over k. Prove the following.

- (a) For every n the trace tr_C : H²(C, μ_(ℓⁿ)) → ℤ/ℓⁿ of EtaleCohomologyFoundations §0.11 is an
  isomorphism, compatible with the transition maps; so H²(C, ℤ_ℓ(1)) ≅ ℤ_ℓ, and under this
  isomorphism c₁(L) ↦ deg L.
- (b) C has a line bundle of degree one, O(P) for any closed point P, and c₁(O(P)) generates
  H²(C, ℤ_ℓ(1)).
- (c) H²(C, ℤ_ℓ(1)) → H²(C, ℚ_ℓ(1)) is injective, and H²(C, ℚ_ℓ(1)) = N(C) ≅ ℚ_ℓ.
- (d) T_ℓ H²(C, 𝔾_m) = 0, and Pic⁰(C) is ℓ-divisible by (a) and §1.1(a). The first follows from
  H²(C, 𝔾_m) = 0, which is SchemeAndStackFoundations §2.16's theorem, cited and not proved again
  here.

For a smooth projective k-scheme of pure dimension one, the same holds component by component:
H²(C, ℤ_ℓ(1)) ≅ ℤ_ℓ^(π₀(C)) through the degrees on the components.

Route. Curve duality (EtaleCohomologyFoundations §0.11) identifies H²(C, μ_(ℓⁿ)) with the dual of
H⁰(C, ℤ/ℓⁿ) = ℤ/ℓⁿ through the trace, compatibly with coefficient maps (EtaleCohomologyFoundations
§F.0.3). Every line bundle on C is O(D) for a divisor D (AlgebraicModuliForArithmeticGeometryPartII
§0.1), cl(D) = c₁(O(D)) and Tr ∘ cl is the degree (EtaleDualityAndPerverseSheaves §1.3), so
tr_C ∘ c₁ = deg. H²(C, 𝔾_m) = 0 is SchemeAndStackFoundations §2.16's `curve_Gm_cohomology`.

*Needs:* §§1.1–1.2; EtaleCohomologyFoundations §§0.11 and F.0.3; EtaleDualityAndPerverseSheaves §1.3;
SchemeAndStackFoundations §2.16; AlgebraicModuliForArithmeticGeometryPartII §0.1.

**Checks.**

- On ℙ¹, c₁(O(1)) ↦ 1, in agreement with EtaleCohomologyFoundations §0.9; with the opposite sign
  convention it would map to −1.
- Connectedness matters for the form of (a): for C = ℙ¹ ⊔ ℙ¹, H²(C, ℤ_ℓ(1)) = ℤ_ℓ², and the line
  bundle equal to O(1) on one component and O(−1) on the other has total degree 0 and nonzero class.
- Over a field that is not algebraically closed (b) fails: a conic over ℝ without real points has
  only line bundles of even degree (AlgebraicModuliForArithmeticGeometryPartII §2.4, Checks).

### 2.2 Curve detection of divisor classes

Let X be a proper k-scheme. Prove:

- (a) if y ∈ N(X) and h^*y = 0 in H²(C, ℚ_ℓ(1)) for every curve h : C → X, then y = 0;
- (b) c₁ ⊗ ℚ_ℓ induces an isomorphism Num(X) ⊗ ℚ_ℓ ≅ N(X), so dim N(X) = ρ(X), the rank of the
  free group Num(X) (AlgebraicModuliForArithmeticGeometryPartII §1.2);
- (c) there are curves h_1, …, h_ρ on X such that y ∈ N(X) with h_j^*y = 0 for all j is zero.

In particular, let k be an algebraic closure of a finite field and X a surface over k that is
integral. An element of N(X) that vanishes on curves is zero, and Num(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1)) is
injective with image N(X): on divisors of X, numerical equivalence and ℓ-adic homological
equivalence agree with ℚ_ℓ-coefficients. Read on a model of X over a finite subfield of k, this is
the injectivity of WeilConjectures §7.12, with Num(X) the free group of finite rank of
SchemeAndStackFoundations §5.10.

Route. By 0.1, c₁ ⊗ ℚ_ℓ induces a surjection Num(X) ⊗ ℚ_ℓ → N(X). The degree functionals
[L] ↦ deg h^*L for curves h on X separate the points of Num(X): by the normalisation form of
AlgebraicModuliForArithmeticGeometryPartII §0.4, over the perfect field k numerical triviality is
tested on smooth projective integral curves mapping to X. As Num(X) is free of finite rank ρ
(AlgebraicModuliForArithmeticGeometryPartII §1.2), ρ of these functionals form a basis of the dual of
Num(X) ⊗ ℚ, hence of Num(X) ⊗ ℚ_ℓ. For z ∈ Num(X) ⊗ ℚ_ℓ with image y, h_j^*y = c₁(h_j^*z)
corresponds to deg h_j^*z under 2.1, by §1.1(b). So y = 0 forces every deg h_j^*z = 0, hence z = 0,
which proves (a), (b) and (c) together.

*Needs:* §0.1; §§1.1 and 2.1; AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1 and 1.2.

**Checks.**

- Over the algebraic closure of a finite field and for X the base change of a smooth proper
  geometrically connected surface over that finite field, (b) is the injectivity of
  WeilConjectures §7.12; there numerically trivial line bundles are even torsion
  (AlgebraicModuliForArithmeticGeometryPartII §2.12(b)).
- The restriction to N(X) is needed: on an abelian surface A with ρ(A) < 6, the classes of
  N(A)^⊥ ⊂ H²(A, ℚ_ℓ(1)) vanish on every curve (2.3) and are nonzero.
- The rational coefficients are needed: for the Enriques surface Y of 0.1 with ℓ = 2, c₁(ω_Y) is
  nonzero in H²(Y, ℤ₂(1)), and its pullback to every curve has degree 0, hence is zero by 2.1.

### 2.3 The trace pairing and the orthogonal decomposition

Let X be a smooth projective k-scheme of pure dimension d, and tr_X the trace of
EtaleCohomologyFoundations §0.11. Prove:

- (a) for every curve h : C → X and y ∈ H²(X, ℚ_ℓ(1)), tr_C(h^*y) = tr_X(y ∪ cl(h_*[C])), where
  cl(h_*[C]) ∈ H²ᵈ⁻²(X, ℚ_ℓ(d−1)) is the cycle class of the pushforward one-cycle (zero for
  constant h);
- (b) y vanishes on curves if and only if tr_X(y ∪ γ) = 0 for every γ in the ℚ_ℓ-span A₁(X) of
  these curve classes;
- (c) if X is a surface, then A₁(X) = N(X), so y vanishes on curves if and only if y lies in the
  orthogonal N(X)^⊥ of N(X) for the pairing (y, s) ↦ tr_X(y ∪ s); this pairing is nondegenerate on
  N(X), and H²(X, ℚ_ℓ(1)) = N(X) ⊕ N(X)^⊥.

Route. The levels being finite (EtaleCohomologyFoundations §F.3), the groups Hⁱ(X, ℚ_ℓ(j)) of
Conventions (v) are those of the étale realisation of MotivesAndAlgebraicCycles §2.7
(EtaleCohomologyFoundations §F.4.2), with the trace of EtaleCohomologyFoundations §0.11 and
Poincaré duality from EtaleCohomologyFoundations §F.6. Let h_* be the pushforward along h of
MotivesAndAlgebraicCycles §2.2, the adjoint of h^* for the Poincaré pairings, defined for every
morphism of smooth projective schemes: h need not be a closed immersion, and when it is one with
smooth image, h_* is the Gysin map of a smooth pair of EtaleCohomologyFoundations §F.6. Then (a)
is the projection formula h_*(h^*y ∪ 1) = y ∪ h_*1 with tr_X ∘ h_* = tr_C, and h_*1 = cl(h_*[C])
by the agreement of h_* with cycle pushforward (MotivesAndAlgebraicCycles §2.2;
EtaleDualityAndPerverseSheaves §1.3, compatibility of cl with proper pushforward); (b) follows,
since tr_C is injective on H²(C, ℚ_ℓ(1)) by 2.1. For (c): a surface X is locally factorial, its
local rings being regular (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`)
and hence factorial (PurityForFlatCohomology §7.4; Tau Ceti
`TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`). So on each connected component of X, which
is integral, every prime divisor is Cartier (Tau Ceti
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorAddEquiv`), and the comparison of
Pic with the divisor class group (`picardToClassGroup` of SchemeAndStackFoundations §3.4, composed
in SchemeAndStackFoundations §5.1) is an isomorphism: every line bundle is O(D) for a Weil divisor
D = Σ n_i D_i with D_i integral curves, and cl(D_i) = c₁(O(D_i)) (EtaleDualityAndPerverseSheaves
§1.3). Each D_i is the image of its normalisation, a curve mapping birationally onto D_i
(AlgebraicModuliForArithmeticGeometryPartII §0.4); so A₁(X) = N(X). If
s ∈ N(X) is orthogonal to N(X), it vanishes on curves by (b), so s = 0 by 2.2; hence N(X) ∩ N(X)^⊥
= 0, and since N(X)^⊥ has codimension at most dim N(X) in the finite-dimensional H²(X, ℚ_ℓ(1))
(1.2(c) with EtaleCohomologyFoundations §F.3), the sum is direct and fills the space. No Hodge index
theorem is used.

*Needs:* §§1.2, 2.1 and 2.2; EtaleCohomologyFoundations §§0.11, F.3, F.4.2 and F.6;
MotivesAndAlgebraicCycles §§2.2 and 2.7; EtaleDualityAndPerverseSheaves §1.3;
SchemeAndStackFoundations §§3.4 and 5.1; PurityForFlatCohomology §7.4;
AlgebraicModuliForArithmeticGeometryPartII §0.4; Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`,
`TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`,
`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorAddEquiv`.

**Checks.**

- On ℙ², tr(c₁(O(1)) ∪ c₁(O(1))) = 1, the self-intersection of a line.
- On ℙ¹ × ℙ¹ with ruling classes a and b, the pairing has matrix [[0, 1], [1, 0]], N = H² and
  N^⊥ = 0. The class a − b is orthogonal to a + b but not to a; it does not vanish on curves, since
  its pullback to a fibre {x} × ℙ¹ has degree −1. Testing orthogonality against a single class is
  not enough.

### 2.4 The eigen-lift on surfaces

Let X be a surface over k, and W(X) ⊂ H²(X, ℚ_ℓ(1)) the subspace of classes that vanish on curves.
Prove:

- (a) κ_ℚ restricts to an isomorphism W(X) ≅ V_ℓ H²(X, 𝔾_m);
- (b) for every k-morphism f : X′ → X of surfaces, f^*W(X) ⊆ W(X′), and the inverse isomorphisms of
  (a) commute with f^*;
- (c) for every k-morphism f : X → X, every λ ∈ ℚ_ℓ and every x ∈ V_ℓ H²(X, 𝔾_m) with f^*x = λx, the
  unique y ∈ W(X) with κ_ℚ(y) = x satisfies f^*y = λy.

In particular, let k be an algebraic closure of a finite field and X a surface over k that is
integral. For every k-morphism f : X → X, every q ∈ ℕ and every x ∈ V_ℓ H²(X, 𝔾_m) with
f^*x = q·x, there is y ∈ H²(X, ℚ_ℓ(1)) vanishing on curves with κ_ℚ(y) = x and f^*y = q·y.

Route. W(X) = N(X)^⊥ is a complement of N(X) = ker κ_ℚ by 2.3(c) and 1.3(c), and κ_ℚ is onto by
1.2(a); this gives (a). If h is a curve on X′, then f ∘ h is a curve on X (constant when h is), so
f^* preserves the classes vanishing on curves; with the naturality of κ (1.2(d)) this gives (b). In
(c), f^*y and λy both lie in W(X) and have image f^*x = λx under κ_ℚ, so they are equal by (a). On
a smooth projective X of dimension d ≥ 3, W(X) is the annihilator of A₁(X), and (a) holds exactly
when dim A₁(X) = ρ(X), that is, when homological and numerical equivalence agree for one-cycles with
ℚ_ℓ-coefficients; this is why the section is stated for surfaces.

*Needs:* §§1.2, 1.3, 2.2 and 2.3; EtaleCohomologyFoundations §F.3.

**Checks.**

- On ℙ² and on ℙ¹ × ℙ¹, N = H², so W = 0 = V_ℓ H²(X, 𝔾_m).
- On an abelian surface A, dim W(A) = 6 − ρ(A) = rank T_ℓ H²(A, 𝔾_m). For A = E × E′ with
  Hom(E, E′) = 0, this is 4.
- For f = [m] on an abelian surface A, f^* is multiplication by m on H¹ and so by m² on
  H²(A, ℚ_ℓ(1)) = Λ²H¹(A, ℚ_ℓ) ⊗ ℚ_ℓ(1); every x ∈ V_ℓ H²(A, 𝔾_m) is an eigenvector with eigenvalue
  m², and so is its lift, as (c) says.

### Examples

- For a curve C, N(C) = H²(C, ℚ_ℓ(1)) ≅ ℚ_ℓ and W(C) = 0.
- For ℙ¹ × ℙ¹ the pairing on N has matrix [[0, 1], [1, 0]].
- For an abelian surface, H²(A, ℚ_ℓ(1)) = N(A) ⊕ W(A) with dim N(A) = ρ(A) and dim W(A) = 6 − ρ(A).

### Dependencies

2.1 uses §§1.1–1.2, EtaleCohomologyFoundations §§0.11 and F.0.3, EtaleDualityAndPerverseSheaves
§1.3, SchemeAndStackFoundations §2.16 and AlgebraicModuliForArithmeticGeometryPartII §0.1. 2.2 uses
§0.1, §§1.1 and 2.1 and AlgebraicModuliForArithmeticGeometryPartII §§0.4, 1.1 and 1.2. 2.3 uses
§§1.2, 2.1 and 2.2, EtaleCohomologyFoundations §§0.11, F.3, F.4.2 and F.6, MotivesAndAlgebraicCycles
§§2.2 and 2.7, EtaleDualityAndPerverseSheaves §1.3, SchemeAndStackFoundations §§3.4 and 5.1,
PurityForFlatCohomology §7.4 and AlgebraicModuliForArithmeticGeometryPartII §0.4. 2.4 uses
§§1.2, 1.3, 2.2 and 2.3 and EtaleCohomologyFoundations §F.3.

## Layer 3: the cohomological Brauer group at the generic point

### 3.1 Injectivity at the generic point

Let X be a noetherian integral scheme all of whose local rings are regular (Mathlib
`IsRegularLocalRing`), with function field K and generic point η : Spec K → X. By
PurityForFlatCohomology §7.9(b), whose hypothesis holds by PurityForFlatCohomology §7.4,
η^* : H²(X, 𝔾_m) → H²(Spec K, 𝔾_m) is injective and H²(X, 𝔾_m) is torsion; these are cited and not
proved again here, and PurityForFlatCohomology §8.10 describes the image, as the intersection of the
groups H²(Spec O_(X,x), 𝔾_m) over the points x of codimension one. Prove that
T_ℓ η^* : T_ℓ H²(X, 𝔾_m) → T_ℓ H²(Spec K, 𝔾_m) is injective for every prime ℓ, the characteristic
included. Route: T_ℓ preserves injective maps (Tau Ceti
`TauCeti.TateModule.map_injective_of_injective`).

The API is the following.

- A flat monomorphism Spec L → X from the spectrum of a field is an isomorphism onto the generic
  point: it factors as an isomorphism Spec L ≅ Spec K followed by η. So the injectivity holds for
  every such morphism.
- For every nonempty open U ⊂ X, restriction H²(X, 𝔾_m) → H²(U, 𝔾_m) is injective, since η
  factors through U.

In particular, let k be an algebraically closed field, X a smooth irreducible k-scheme, K a field,
η′ : Spec K → X a flat monomorphism and n ≥ 1 with n ≠ 0 in k. Every x ∈ H²(X, 𝔾_m) with n·x = 0
and η′^*x = 0 is zero, and η′^* is injective on T_ℓ H²(X, 𝔾_m) for every prime ℓ ≠ char k. Indeed
the local rings of X are regular (Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`), so X is reduced, and being
noetherian and irreducible it is integral; the first API bullet applies.

*Needs:* PurityForFlatCohomology §§7.4 and 7.9; SchemeAndStackFoundations §2.22; Tau Ceti
`TauCeti.TateModule.map_injective_of_injective`,
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`; Mathlib `IsRegularLocalRing`,
`AlgebraicGeometry.IsIntegral`, `AlgebraicGeometry.IsNoetherian`, `AlgebraicGeometry.Flat`.

**Checks.**

- For X = Spec R with R a discrete valuation ring, the statement is the injectivity of
  Br(R) → Br(K).
- Flatness is needed: on ℙ¹_ℝ a closed point with residue field ℂ gives a monomorphism
  Spec ℂ → ℙ¹_ℝ that is not flat, and the pullback H²(ℙ¹_ℝ, 𝔾_m) → Br(ℂ) = 0 kills the nonzero
  class pulled back from Br(ℝ) = ℤ/2 (nonzero, as ℙ¹_ℝ has a real point).
- The formal library's generic-point interface (OAI26lib, file FinitelyGeneratedFields/Generic.lean,
  class Generic) asks the injectivity only on torsion prime to the characteristic, for X smooth and
  irreducible over an algebraically closed field and η flat and a monomorphism; it is a special
  case.

### 3.2 Modifications

Let Y be a noetherian integral scheme with regular local rings, and g : X → Y a morphism of schemes
that restricts to an isomorphism g⁻¹(V) → V over some nonempty open V ⊂ Y. Prove that
g^* : H²(Y, 𝔾_m) → H²(X, 𝔾_m) and T_ℓ g^* are injective for every prime ℓ. Route: the generic point
of Y factors through g, by the inverse of g over V, so η_Y^* factors through g^*, and 3.1 applies.
Blow-ups of a smooth surface at closed points and open immersions with dense image are examples.

In particular, let k be an algebraically closed field, Y a smooth integral k-scheme, X a scheme,
g : X → Y a morphism that restricts to an isomorphism g⁻¹(V) → V over some nonempty open V ⊂ Y, and
ℓ ≠ char k a prime. Then g^* : T_ℓ H²(Y, 𝔾_m) → T_ℓ H²(X, 𝔾_m) is injective, Y being noetherian and
integral with regular local rings as in 3.1. This is the form of the formal library (OAI26lib, file
KummerCohomology/Birational.lean, declaration br_birational).

*Needs:* §3.1.

**Checks.**

- The isomorphism over a nonempty open is needed: Spec ℂ → Spec ℝ is finite and flat, Spec ℝ is
  regular and integral, and Br(ℝ) = ℤ/2 → Br(ℂ) = 0 is not injective.

### Examples

- For a smooth integral surface X over a field and the blow-up g : X̃ → X at a closed point,
  g^* is injective on H²(X, 𝔾_m).
- For a noetherian regular integral X and a dense open U, H²(X, 𝔾_m) injects into H²(U, 𝔾_m).

### Dependencies

3.1 uses PurityForFlatCohomology §§7.4 and 7.9 and SchemeAndStackFoundations §2.22. 3.2 uses 3.1.

## Layer 4: Frobenius germs, the strong property and the bound

In 4.1, 4.2 and 4.5, p is a prime and k an algebraically closed field of characteristic p that is
algebraic over 𝔽_p, so that k is the union of its finite subfields. A property holds *for all
sufficiently divisible n* if there is N ≥ 1 such that it holds for every positive multiple n of N;
n = 0 is never included. Let σ : k → k be a ↦ a^p.

### 4.1 Frobenius germs

Let X be a k-scheme. A *model* of X is a triple (F, X₀, φ) of a finite subfield F ⊂ k, a separated
F-scheme X₀ of finite type and a k-isomorphism φ : X₀ ×_F k → X. For a model with #F = p^e and for
every n divisible by e, define the k-endomorphism F_n of X as φ ∘ (Φ_(X₀)ⁿ × id_k) ∘ φ⁻¹, where
Φ_(X₀) is the absolute Frobenius of X₀ (Tau Ceti `AlgebraicGeometry.Scheme.frobenius`), whose n-th
power is F-linear, and the automorphism ν_n of the scheme X as φ ∘ (id_(X₀) × Spec σⁿ) ∘ φ⁻¹,
which lies over Spec σⁿ : Spec k → Spec k. Here Φ_(X₀)^e is the #F-power Frobenius of X₀ (Tau
Ceti `AlgebraicGeometry.Scheme.qPowerFrobenius`), whose base change to k is the e-fold relative
Frobenius of X₀ ×_F k over k (`AlgebraicGeometry.Scheme.Hom.qPowerFrobenius_baseChange`); so F_e is
its conjugate by φ, and F_n = F_e^(n/e). The *Frobenius germs* of X are the families (F_n) and
(ν_n) up to agreement for all sufficiently divisible n. Prove the following.

- Models exist for every k-scheme, every k-morphism and every closed subscheme, after enlarging F
  (SchemeAndStackFoundations §0.9).
- Two models of X give the same F_n and ν_n for all sufficiently divisible n: they become
  isomorphic over a common finite subfield (SchemeAndStackFoundations §0.9), and the absolute
  Frobenius commutes with every morphism of schemes (Tau Ceti
  `AlgebraicGeometry.Scheme.frobenius_naturality`). So the germs depend only on X.
- For every k-morphism g : X → Y, g ∘ F_n = F_n ∘ g and g ∘ ν_n = ν_n ∘ g for all sufficiently
  divisible n. For a closed subscheme Z ⊂ X, F_n(Z) ⊆ Z and ν_n(Z) = Z for all sufficiently
  divisible n. The germs of a disjoint union are the disjoint unions of the germs.
- ν_n ∘ F_n = F_n ∘ ν_n = Φ_Xⁿ, the n-th power of the absolute Frobenius of X, since the absolute
  Frobenius of X₀ ×_F k is Φ_(X₀) × Spec σ. Also F_(mn) = F_n^m and ν_(mn) = ν_n^m.
- The absolute Frobenius Φ_X acts on Hⁱ(X, 𝔾_m) and on Hⁱ(X, μ_m), for m invertible, as
  multiplication by p, and on Hⁱ(X, ℤ/m) as the identity: it induces the identity of X_ét up to
  the canonical isomorphism (EtaleCohomologyFoundations §§F.0.4 and F.10.2), under which the map
  𝔾_m → Φ_(X*)𝔾_m is u ↦ u^p. Consequently F_n^* ∘ ν_n^* = ν_n^* ∘ F_n^* = pⁿ on H²(X, 𝔾_m), on
  T_ℓ H²(X, 𝔾_m) and on V_ℓ H²(X, 𝔾_m), and for ℓ ≠ p and x ∈ T_ℓ H²(X, 𝔾_m), ν_n^*x = x if and
  only if F_n^*x = pⁿx (T_ℓ being torsion-free and pⁿ a unit of ℤ_ℓ).
- If X = X₀ ×_F k for a finite subfield F with #F = p^e, then for e | n, ν_n^* on Hⁱ(X, μ_(ℓᵐ)) is
  induced by the automorphism id × Spec σⁿ, through which Gal(k/F) acts on cohomology: ν_n^* is the
  action of the arithmetic Frobenius σⁿ ∈ Gal(k/F). On the constant coefficients Hⁱ(X, ℤ/ℓᵐ), F_n^*
  is the geometric Frobenius action, the inverse of that of σⁿ (EtaleCohomologyFoundations §F.10.2),
  as F_n^* ∘ ν_n^* is the identity there. On the twisted groups Hⁱ(X, μ_(ℓᵐ)), with the natural
  pullback of §1.1(b), F_n^* = pⁿ·(ν_n^*)⁻¹ is pⁿ times the geometric Frobenius action, not that
  action itself; through a root datum of Spec k, which the k-morphism F_n preserves, it corresponds
  to F_n^* on Hⁱ(X, ℤ/ℓᵐ). In particular every class of Hⁱ(X, ℚ_ℓ(1)) fixed by Gal(k/F) is fixed by
  ν_n^* for every positive multiple n of e.

*Needs:* SchemeAndStackFoundations §§0.9 and 0.29; EtaleCohomologyFoundations §§F.0.4 and F.10.2;
§§1.1 and 1.2; Tau Ceti `AlgebraicGeometry.Scheme.frobenius`,
`AlgebraicGeometry.Scheme.frobenius_naturality`, `AlgebraicGeometry.Scheme.qPowerFrobenius`,
`AlgebraicGeometry.Scheme.Hom.qPowerFrobenius_baseChange`,
`TauCeti.TateModule.instIsTorsionFreePadicInt`.

**Checks.**

- For X = 𝔸¹_k with the model 𝔸¹_(𝔽_p), F_n is T ↦ T^(pⁿ) with scalars fixed, ν_n fixes T and
  raises scalars to the pⁿ-th power, and their composite is the absolute pⁿ-Frobenius, which
  raises both to the pⁿ-th power.
- The germ, not the single map, is canonical: for X = Spec k ⊔ Spec k, the model
  Spec 𝔽_p ⊔ Spec 𝔽_p gives F_1 = id, while the model Spec 𝔽_(p²) over 𝔽_p, with
  𝔽_(p²) ⊗_(𝔽_p) k ≅ k × k, gives an F_1 that exchanges the two points, because the Frobenius of
  𝔽_(p²) exchanges its two embeddings in k. The two models give the same F_n for every even n.
- On twisted coefficients F_n^* is not the geometric Frobenius action: for X = ℙ¹ over an algebraic
  closure k of 𝔽₂ with the model ℙ¹_(𝔽₂), n = 1 and ℓ = 3, F₁ pulls O(1) back to O(2), so
  F₁^*c₁(O(1)) = 2·c₁(O(1)) in H²(ℙ¹, μ₃) ≅ ℤ/3, while O(1) comes from ℙ¹_(𝔽₂), so ν₁^* and the
  geometric Frobenius of Gal(k/𝔽₂) fix c₁(O(1)). So F₁^* = 2·(ν₁^*)⁻¹ there, in agreement with
  F₁^* ∘ ν₁^* = p = 2; reading F₁^* as the geometric Frobenius action would give 1 ≠ 2 in ℤ/3.
- The formal library defines one semilinear lift for each n by a choice (OAI26lib, file
  KummerCohomology/Strong.lean, declaration motion); any such family that agrees with ν_n for all
  sufficiently divisible n defines the same germ and the same strong property of 4.2.

### 4.2 The strong property

Let X be a k-scheme and ℓ a prime. Say that X is *strong at ℓ* if for all sufficiently divisible n,
the only x ∈ T_ℓ H²(X, 𝔾_m) with ν_n^*x = x is x = 0. This is not the "strong Tate"
property of MotivesAndAlgebraicCycles §7.2, which asks for a Galois-stable complement of the
invariants. Prove the following.

- For ℓ ≠ p, X is strong at ℓ if and only if, for all sufficiently divisible n, the only
  x ∈ T_ℓ H²(X, 𝔾_m) with F_n^*x = pⁿx is 0, if and only if the same holds with V_ℓ in place of
  T_ℓ (4.1; T_ℓ is torsion-free). The property depends only on the germs, and is invariant under
  k-isomorphisms.
- Fixed-model criterion, for every prime ℓ, ℓ = p included. Let (F, X₀, φ) be a model of X with
  #F = p^e, and for e | n let ν_n = φ ∘ (id_(X₀) × Spec σⁿ) ∘ φ⁻¹ be the automorphisms of this model
  (4.1). Then X is strong at ℓ if and only if, for every positive multiple n of e, the only
  x ∈ T_ℓ H²(X, 𝔾_m) with ν_n^*x = x is x = 0. For the forward implication, this model's family
  represents the germ, so strongness gives N ≥ 1 with e | N such that ν_m^* fixes no nonzero vector
  for every positive multiple m of N. For this one model ν_(rn) = ν_nʳ for every r ≥ 1 (4.1), so a vector
  fixed by ν_n^* is fixed by ν_(Nn)^*, and Nn is a positive multiple of N; hence it is 0. The reverse
  implication is the definition with N = e. Nothing is divided by p or by ℓ. The condition at n = e
  alone is weaker: if ν_e^* acted by −1 on a nonzero T_ℓ H²(X, 𝔾_m), it would fix no nonzero vector,
  while ν_(2e)^* would fix every vector.
- If g_1, …, g_r : X_i → Y are k-morphisms such that the maps T_ℓ g_i^* are jointly injective on
  T_ℓ H²(Y, 𝔾_m), and every X_i is strong at ℓ, then Y is strong at ℓ (naturality of the germs,
  4.1). In particular this holds for one g with T_ℓ g^* injective.
- A disjoint union X ⊔ Y is strong at ℓ if and only if X and Y are, as
  H²(X ⊔ Y, 𝔾_m) = H²(X, 𝔾_m) × H²(Y, 𝔾_m) compatibly with the germs.
- If T_ℓ H²(X, 𝔾_m) = 0, X is strong at ℓ: this covers the empty scheme, Spec k and every curve,
  whose H²(−, 𝔾_m) is zero (2.1(d)), and, for ℓ ≠ p, every X with N(X) = H²(X, ℚ_ℓ(1)) and
  H²(X, ℤ_ℓ(1)) finitely generated (1.3).

*Needs:* §§1.3, 2.1 and 4.1; Tau Ceti `TauCeti.TateModule.instIsTorsionFreePadicInt`.

**Checks.**

- n = 0 is excluded: ν_0 is the identity, so admitting n = 0 would make "strong at ℓ" mean
  T_ℓ H²(X, 𝔾_m) = 0.
- The eigenvalue pⁿ in the F_n-form is forced: for ℓ ≠ p, F_n is a k-morphism, so through a root
  datum of Spec k (4.1) it acts on H²(X, ℚ_ℓ(1)) of a surface as on H²(X, ℚ_ℓ), with eigenvalues of
  absolute value pⁿ by the Riemann hypothesis of the Weil conjectures (DeligneWeightsAndPurity
  §4.3, for a model of X over a finite field); so the variant
  "F_n^*x = x implies x = 0" holds for every surface and tests nothing.
- ℙ² and ℙ¹ × ℙ¹ are strong at every ℓ ≠ p, because their H²(−, ℤ_ℓ(1)) is spanned by Chern
  classes, so T_ℓ H²(−, 𝔾_m) = 0 by 1.2(a).

### 4.3 Pairs and relative classes

A *pair* (X, Z) is a scheme X with a closed subscheme Z; let j : U → X be the open complement. For
an abelian sheaf A on X_ét put Hⁱ(X, Z; A) := Hⁱ(X, j_!j^*A), with j_! the extension by zero of
EtaleCohomologyFoundations §0.7, and let π : Hⁱ(X, Z; A) → Hⁱ(X, A) be induced by j_!j^*A → A. A
*map of pairs* f : (X′, Z′) → (X, Z) is a morphism f : X′ → X with f(Z′) ⊆ Z; it induces
f^* : Hⁱ(X, Z; A) → Hⁱ(X′, Z′; f^*A), and an *endomorphism of the pair* is a map of pairs
(X, Z) → (X, Z). For ℓ invertible on X put Hⁱ(X, Z; ℤ_ℓ(1)) := lim_n Hⁱ(X, Z; μ_(ℓⁿ)) along the
maps induced by ζ ↦ ζ^ℓ. Prove the following.

- The long exact sequence ⋯ → Hⁱ⁻¹(X, A) → Hⁱ⁻¹(Z, A|_Z) → Hⁱ(X, Z; A) → Hⁱ(X, A) →
  Hⁱ(Z, A|_Z) → ⋯, from the open–closed short exact sequence j_!j^*A → A → i_*i^*A of
  EtaleCohomologyFoundations §0.7 and the exactness of i_* with vanishing higher direct images, i
  being a closed immersion and hence finite (SchemeAndStackFoundations §2.11,
  `finite_pushforward_exact`), natural for maps of pairs.
- Functoriality: id^* = id and (g ∘ f)^* = f^* ∘ g^* for maps of pairs; π is the pullback along the
  identity (X, ∅) → (X, Z). The groups depend only on the closed set underlying Z.
- Degenerate pairs: π is an isomorphism for Z = ∅, and Hⁱ(X, X; A) = 0.
- A root datum ζ of order m on X induces ζ_* : Hⁱ(X, Z; ℤ/m) ≅ Hⁱ(X, Z; μ_m), compatible with π and
  with maps of pairs (with ζ pulled back).
- The ℓ-adic groups satisfy strictness in every degree, and for each i, if Hⁱ(X, Z; μ_ℓ) is finite,
  then every Hⁱ(X, Z; μ_(ℓᵐ)) is finite and Hⁱ(X, Z; ℤ_ℓ(1)) is a finitely generated ℤ_ℓ-module, by
  the proofs of 1.2(b)–(c) (SchemeAndStackFoundations §2.26) with j_!μ_(ℓⁿ) in place of μ_(ℓⁿ)
  (j_! is exact). If X is proper over an algebraically closed field of characteristic ≠ ℓ, every
  level in every degree is finite (EtaleCohomologyFoundations §F.3, j_!μ_(ℓⁿ) being constructible),
  so the long exact sequence stays exact for ℤ_ℓ(1) and for ℚ_ℓ(1) coefficients.
- For a pair of k-schemes over k as in 4.1, the germs F_n and ν_n are endomorphisms of the pair for
  all sufficiently divisible n, and F_n^* ∘ ν_n^* is the identity on Hⁱ(X, Z; ℤ/m) and multiplication
  by pⁿ on Hⁱ(X, Z; μ_m).

*Needs:* EtaleCohomologyFoundations §§0.7 and F.3; SchemeAndStackFoundations §§2.1 and 2.11; §§1.1,
1.2 and 4.1; Tau Ceti `CategoryTheory.Sheaf.H.pullback`.

**Checks.**

- For X = ℙ¹ over an algebraically closed field k, Z = {0, ∞} and m ≥ 1 invertible in k,
  H⁰(X, Z; ℤ/m) = 0, H¹(X, Z; ℤ/m) ≅ ℤ/m (the cokernel of the diagonal ℤ/m → (ℤ/m)²) and
  π : H²(X, Z; ℤ/m) → H²(ℙ¹, ℤ/m) ≅ ℤ/m is an isomorphism, the last group being ℤ/m by the
  projective bundle formula (EtaleCohomologyFoundations §0.9) through a root datum of order m.
- The invertibility of m is needed for that value: over an algebraic closure of 𝔽₂ with m = 2, the
  Artin–Schreier sequence 0 → ℤ/2 → 𝔾_a → 𝔾_a → 0 (SchemeAndStackFoundations §2.11) and
  H¹(ℙ¹, O) = H²(ℙ¹, O) = 0 give H¹(ℙ¹, ℤ/2) = H²(ℙ¹, ℤ/2) = 0, so H²(X, Z; ℤ/2) = 0 while
  H¹(X, Z; ℤ/2) ≅ ℤ/2 still.
- For Z = {0}, H¹(ℙ¹, {0}; ℤ/m) = 0, since H⁰(ℙ¹, ℤ/m) → H⁰({0}, ℤ/m) is bijective. The identity
  of ℙ¹ is a map of pairs (ℙ¹, {0}) → (ℙ¹, {0, ∞}), as {0} ⊆ {0, ∞}, and induces the zero map
  ℤ/m → 0 on H¹; it is not a map of pairs in the other direction.
- Finiteness passes to finite generation degree by degree only: for X = Spec ℂ(t) and Z = ∅,
  H²(X, ∅; μ₂) = 0, as Pic(X) = 0 and Br(ℂ(t)) = 0 by Tsen's theorem (SchemeAndStackFoundations
  §2.16), while H¹(X, ∅; ℤ₂(1)) = H¹(X, ℤ₂(1)) is not finitely generated (1.2, Checks).

### 4.4 Curve-zero classes and the bound

Let k be an algebraically closed field, (X, Z) a pair of k-schemes and m ≥ 1. A class
v ∈ H²(X, Z; ℤ/m) is *curve-zero* if π(v) vanishes on curves: h^*π(v) = 0 in H²(C, ℤ/m) for every
curve h : C → X. For m invertible in k and a root datum ζ of order m on Spec k, pulled back to X, the
*Brauer image* of v is β_ζ(v) := exp_ζ(π v) ∈ H²(X, 𝔾_m); it is killed by m. For an endomorphism f
of the pair, a prime ℓ and q ∈ ℕ, the *bound holds for (f, ℓ, q)* if there is B ∈ ℕ such that for
every t ∈ ℕ, every root datum ζ of order ℓᵗ on Spec k and every curve-zero v ∈ H²(X, Z; ℤ/ℓᵗ) with
f^*v = q·v, some integer b with 1 ≤ b ≤ B satisfies b·β_ζ(v) = 0. A root datum of order ℓᵗ exists
only when ℓᵗ is invertible in k (Conventions (iii)), so for ℓ = char k only t = 0 occurs. The order
of quantifiers is part of the definition: B is chosen before t, ζ and v. Prove the following.

- The curve-zero classes form a subgroup of H²(X, Z; ℤ/m), preserved by f^* for every map of pairs
  f, since a curve composed with a morphism is a curve.
- For m invertible in k, β_ζ is a homomorphism, β_(ζ∘u)(v) = β_ζ(u·v) for a unit u of ℤ/m (root
  data on the connected Spec k differ by such units, Conventions (iii)), and u·v is curve-zero and
  an eigenclass when v is; so the order of β_ζ(v) does not depend on ζ, and the bound holds for
  all root data as soon as it holds for one root datum of each order ℓᵗ.
- For ℓ ≠ char k, z = (z_t) ∈ H²(X, Z; ℤ_ℓ(1)) and root data ζ_t of order ℓᵗ, the t-th
  component of κ(π z) in H²(X, 𝔾_m)[ℓᵗ] is β_(ζ_t)(ζ_t⁻¹z_t) (Conventions (v) and §4.3).
- A bound with constant B gives a bound with every B′ ≥ B. Over k as in 4.1, the condition "the
  bound holds for (F_n, ℓ, pⁿ) for all sufficiently divisible n" depends only on the germs.

*Needs:* §§1.1, 1.2, 4.1 and 4.3.

**Checks.**

- B must not depend on t: H²(X, Z; ℤ/ℓᵗ) is killed by ℓᵗ, so b = ℓᵗ always kills β_ζ(v), and a
  t-dependent bound holds for every pair, every f and every q.
- b ≥ 1 is needed: with b = 0 allowed the bound holds for everything.
- For Z = X the group H²(X, X; ℤ/ℓᵗ) is zero and the bound holds with B = 1. For ℓ ≠ char k,
  X = ℙ² and Z = ∅, H²(ℙ², ℤ/ℓᵗ) ≅ ℤ/ℓᵗ is generated by the class read from c₁(O(1)) through a
  root datum, and the multiple a of that class pulls back to a line as a class of degree a, so
  only v = 0 is curve-zero, and B = 1 works.
- For ℓ = char k the bound holds with B = 1 for every pair, every f and every q: the only root datum
  of order a power of ℓ has order ℓ⁰ = 1, and H²(X, Z; ℤ/1) = 0, so v = 0 and b = 1 kills
  β_ζ(v) = 0. So the bound carries information only for ℓ ≠ char k, where it is used (4.5).

### 4.5 The exclusion statement

For k as in 4.1, let Excl(k) be the following statement. For every surface Y over k that is integral
and every prime ℓ ≠ p, there are a surface X over k that is integral, a k-morphism g : X → Y that is
an isomorphism over a nonempty open subset of Y, and a closed subscheme D ⊂ X that is a curve over k,
such that for all sufficiently divisible n the bound holds for (F_n, ℓ, pⁿ), with F_n regarded as an
endomorphism of the pair (X, D) (4.1, 4.3). For a prime p, Excl(p) is the statement that Excl(k)
holds for every such k of characteristic p. This is an interface: no statement of this roadmap
asserts it, and 5.2 and 5.3(b) take it as a hypothesis.

The API is the following.

- Excl(k) depends only on the isomorphism class of k; as any two algebraic closures of 𝔽_p are
  isomorphic, Excl(p) holds as soon as Excl(k) holds for one algebraic closure k of 𝔽_p.

*Needs:* §§4.1, 4.3 and 4.4.

**Checks.**

- The formal library states the same interface as a class quantified over all such k and p
  (OAI26lib, file SurfaceTate/Exclusion.lean, declarations Exclusion and Bound), with the bound
  allowed to depend on n but not on the exponent t; Excl(p) is its restriction to characteristic p.
  The library derives an instance of that class from seven further class hypotheses (OAI26lib, file
  BoundedGerbeExponent/UniformBound.lean, instance exclusion), none of them asserted here.

### Examples

- For X = ℙ² or ℙ¹ × ℙ¹ over k, T_ℓ H²(X, 𝔾_m) = 0; X is strong at every ℓ ≠ p, and with Z = ∅
  only the zero class is curve-zero.
- For X = 𝔸¹_k, F_n is T ↦ T^(pⁿ) and ν_n is the Galois twist of the coefficients.

### Dependencies

4.1 uses SchemeAndStackFoundations §§0.9 and 0.29, EtaleCohomologyFoundations §§F.0.4 and F.10.2,
and §§1.1 and 1.2. 4.2 uses §§1.3, 2.1 and 4.1. 4.3 uses EtaleCohomologyFoundations §§0.7 and F.3,
SchemeAndStackFoundations §§2.1 and 2.11, and §§1.1, 1.2 and 4.1. 4.4 uses §§1.1, 1.2, 4.1 and
4.3. 4.5 uses §§4.1, 4.3 and 4.4.

## Layer 5: from the bound to the Tate conjecture for divisors

### 5.1 The bound gives the strong property

Let k be as in 4.1, ℓ ≠ p, X a surface over k, and Z ⊂ X a closed subscheme that is smooth over k of
dimension at most one (Z may be empty). Suppose that for all sufficiently divisible n the bound
holds for (F_n, ℓ, pⁿ) on the pair (X, Z). Prove that X is strong at ℓ. In particular, if X is
integral, D is a smooth integral k-scheme of dimension one and i : D → X is a closed immersion over
k such that for all sufficiently divisible n the bound holds for (F_n, ℓ, pⁿ) on the pair
(X, i(D)), then X is strong at ℓ.

Route. Let n be sufficiently divisible for the bound, for the germs of the pair (4.3) and for the
models of the components of Z, with n ≥ 1, and let x ∈ T_ℓ H²(X, 𝔾_m) with F_n^*x = pⁿx. By 2.4 there
is y ∈ H²(X, ℚ_ℓ(1)) vanishing on curves with κ_ℚ(y) = x and F_n^*y = pⁿy. Each component of Z of
dimension one is a curve on X and each component of dimension zero has H² = 0, so y restricts to
zero on Z; by the long exact sequence of 4.3 with ℚ_ℓ(1) coefficients, y = π(ỹ) for some
ỹ ∈ H²(X, Z; ℚ_ℓ(1)). The class F_n^*ỹ − pⁿỹ lies in the image of H¹(Z, ℚ_ℓ(1)). On H¹(Z, ℚ_ℓ(1))
the eigenvalues of F_n^* have absolute value p^(n/2) under every complex embedding. To see this,
compare first with the untwisted group: a compatible family of root data of the orders ℓᵐ on
Spec k, pulled back to Z, is preserved by the k-morphism F_n, so it identifies F_n^* on
H¹(Z, ℚ_ℓ(1)) with F_n^* on H¹(Z, ℚ_ℓ) := ℚ_ℓ ⊗ lim_m H¹(Z, ℤ/ℓᵐ) (4.1). There F_n restricts to the
pⁿ-power Frobenius of a model of Z (4.1), which on constant coefficients is the geometric Frobenius
action (EtaleCohomologyFoundations §F.10.2), and H¹ of a curve is pure of weight one
(DeligneWeightsAndPurity §§0.12 and 1.7). On the twisted group itself the geometric Frobenius
action has eigenvalues of absolute value p^(−n/2), and F_n^* is pⁿ times it (4.1). Since
pⁿ ≠ p^(n/2) for n ≥ 1, F_n^* − pⁿ is invertible on that image, and correcting ỹ by an element of
it gives an eigenvector, still called ỹ. The ℤ_ℓ-module H²(X, Z; ℤ_ℓ(1)) is finitely generated
(4.3), so some
ℓ^a ỹ is the image of an integral class whose defect from being an eigenvector is torsion; a further
power ℓ^b kills that torsion, giving z = (z_t) ∈ H²(X, Z; ℤ_ℓ(1)) with F_n^*z = pⁿz and κ(π z) =
ℓ^(a+b)x, using that T_ℓ embeds in V_ℓ. For every curve h on X, h^*π(z) is ℓ^(a+b)h^*y = 0 in
H²(C, ℚ_ℓ(1)), hence zero in H²(C, ℤ_ℓ(1)) by 2.1(c), hence zero at every level: each z_t, read in
H²(X, Z; ℤ/ℓᵗ) through a root datum, is a curve-zero eigenclass of F_n with eigenvalue pⁿ (the root
datum comes from Spec k, and F_n is a k-morphism). The bound gives b_t ≤ B with b_t·β(z_t) = 0, so
B!·κ(π z) = 0 by 4.4; as T_ℓ is torsion-free, ℓ^(a+b)x = 0 and x = 0. By 4.2, X is strong at ℓ.

*Needs:* §§1.2, 2.1, 2.4, 4.1, 4.2, 4.3 and 4.4; DeligneWeightsAndPurity §§0.12 and 1.7;
EtaleCohomologyFoundations §§F.3 and F.10.2; Tau Ceti `TauCeti.TateModule.instIsTorsionFreePadicInt`.

**Checks.**

- n ≥ 1 is used in the weight step: for n = 0 the eigenvalue pⁿ = 1 equals p^(n/2).
- For X = ℙ¹ × ℙ¹ and Z = ∅ the hypothesis holds with B = 1 and the conclusion holds because
  T_ℓ H²(X, 𝔾_m) = 0.
- The dimension bound on Z is used: a component of Z of dimension two would be a component of X,
  and y need not restrict to zero on it.

### 5.2 Exclusion gives the strong property in dimension at most two

Let k be as in 4.1 and assume Excl(k). Prove that every smooth projective k-scheme X of dimension
at most two, connected or not and possibly empty, is strong at every prime ℓ ≠ p.

Route. By 4.2, X is strong at ℓ if each of its connected components is, and a connected component
is smooth and connected, hence integral. A component of dimension zero is Spec k, with
H²(k, 𝔾_m) = 0; a component of dimension one is a curve, with T_ℓ H²(−, 𝔾_m) = 0 by 2.1. For a
component Y of dimension two, Excl(k) gives g : X′ → Y and D ⊂ X′; X′ is strong at ℓ by 5.1 with
Z = D, T_ℓ g^* is injective by 3.2 (Y is smooth over a field, hence regular), and Y is strong at ℓ
by 4.2.

*Needs:* §§2.1, 3.2, 4.1, 4.2, 4.5 and 5.1.

**Checks.**

- The empty scheme and Spec k are strong at every ℓ without Excl(k): T_ℓ H²(−, 𝔾_m) = 0.
- Excl(k) is used only for components of dimension two; for a disjoint union of curves the
  statement holds unconditionally by 2.1 and 4.2.

### 5.3 The Tate conjecture for divisors over finite fields

Let F be a finite field of characteristic p, F̄ an algebraic closure, X₀ a smooth projective
F-scheme, X = X₀ ×_F F̄, and ℓ ≠ p.

- (a) If X is strong at ℓ, the cycle class map CH¹(X₀) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1))^(Gal(F̄/F)) is
  surjective; for X₀ a variety this is Tate in codimension one for X₀ at ℓ in the sense of
  MotivesAndAlgebraicCycles §7.2.
- (b) If Excl(p) holds, the conclusion of (a) holds for every finite field F of characteristic p,
  every smooth projective F-scheme X₀ of dimension at most two and every ℓ ≠ p.

Route. H²(X, μ_(ℓⁿ)) is finite (EtaleCohomologyFoundations §F.3), so H²(X, ℚ_ℓ(1)) of Conventions
(v) is the étale realisation of MotivesAndAlgebraicCycles §2.7 (EtaleCohomologyFoundations §F.4.2,
the limit of finite groups having no lim¹ term), and on CH¹(X₀) = Pic(X₀) the cycle class is c₁
(EtaleDualityAndPerverseSheaves §1.3). Here CH¹(X₀) = Pic(X₀) because X₀ is locally factorial, its
local rings being regular (Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`)
and hence factorial (PurityForFlatCohomology §7.4), so that on each connected component, which is
integral, the comparison of SchemeAndStackFoundations §3.4 composed in SchemeAndStackFoundations
§5.1 is an isomorphism. Let y be fixed by Gal(F̄/F). By
4.1, y is fixed by ν_n^* for every positive multiple n of [F : 𝔽_p], so κ_ℚ(y) ∈ V_ℓ H²(X, 𝔾_m) is
fixed by these ν_n^* (1.2(d)); some ℓ^a κ_ℚ(y) lies in T_ℓ, which is torsion-free and embeds in
V_ℓ, and is fixed, so it is zero by the fixed-model criterion of 4.2 for the model X₀ of X, and
y ∈ ker κ_ℚ = N(X) by 1.3 (H²(X, ℤ_ℓ(1)) is finitely generated by 1.2(c)). Write y = Σ a_i c₁(L_i) with a_i ∈ ℚ_ℓ and L_i ∈ Pic(X). Every L_i
comes from X₀ ×_F F′ for a finite extension F′ ⊂ F̄ of F, which may be taken Galois
(SchemeAndStackFoundations §§2.11 and 2.15, Pic being H¹(−, 𝔾_m) and X the limit of the
X₀ ×_F F′). Summing y over representatives of Gal(F′/F) gives [F′ : F]·y = Σ a_i c₁(pr^*Nm(L_i)),
where Nm is the norm along X₀ ×_F F′ → X₀ (AlgebraicModuliForArithmeticGeometryPartII §2.8;
SchemeAndStackFoundations §3.5, whose base change to F̄ turns the norm into the tensor product of the
Galois conjugates) and pr : X → X₀. Dividing by [F′ : F] puts y in the image of
CH¹(X₀) ⊗ ℚ_ℓ. Part (b) follows from (a) and 5.2 applied to X over the algebraic closure F̄.

*Needs:* §§1.2, 1.3, 4.1, 4.2 and 5.2; MotivesAndAlgebraicCycles §§2.7 and 7.2;
AlgebraicModuliForArithmeticGeometryPartII §2.8; SchemeAndStackFoundations §§2.11, 2.15, 3.4, 3.5
and 5.1; PurityForFlatCohomology §7.4; EtaleCohomologyFoundations §§F.3 and F.4.2;
EtaleDualityAndPerverseSheaves §1.3; Tau Ceti
`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`.

**Checks.**

- For X₀ = Spec F ⊔ Spec F, H²(X, ℚ_ℓ(1)) = 0 and (a) holds trivially.
- The norm step is needed: for a smooth quadric surface X₀ over 𝔽_q whose two rulings a and b are
  exchanged by Gal(𝔽_(q²)/𝔽_q), the invariants of H²(X, ℚ_ℓ(1)) = ℚ_ℓa ⊕ ℚ_ℓb are spanned by a + b;
  the ruling a comes from no line bundle on X₀, while a + b = c₁ of the norm of O(1, 0), which is
  O(1, 1) after base change. X is strong at ℓ since T_ℓ H²(X, 𝔾_m) = 0.
- A converse holds under semisimplicity: if the conclusion of (a) holds for X₀ ×_F F′ for every
  finite extension F′ of F and the geometric Frobenius acts semisimply on H²(X, ℚ_ℓ(1)), then X is
  strong at ℓ, since the invariants of H²(X, ℚ_ℓ(1)) then map onto those of V_ℓ H²(X, 𝔾_m).

### Examples

- For X₀ = ℙ¹ × ℙ¹ over 𝔽_q, X is strong at every ℓ ≠ p and both rulings are defined over 𝔽_q.
- For a non-split smooth quadric surface over 𝔽_q, the Galois invariants are spanned by the
  hyperplane class, the norm of a ruling.

### Dependencies

5.1 uses §§1.2, 2.1, 2.4, 4.1, 4.2, 4.3 and 4.4, DeligneWeightsAndPurity §§0.12 and 1.7 and
EtaleCohomologyFoundations §§F.3 and F.10.2. 5.2 uses §§2.1, 3.2, 4.1, 4.2, 4.5 and 5.1. 5.3 uses
§§1.2, 1.3, 4.1, 4.2 and 5.2, MotivesAndAlgebraicCycles §§2.7 and 7.2,
AlgebraicModuliForArithmeticGeometryPartII §2.8, SchemeAndStackFoundations §§2.11, 2.15, 3.4, 3.5
and 5.1, PurityForFlatCohomology §7.4, EtaleCohomologyFoundations §§F.3 and F.4.2 and
EtaleDualityAndPerverseSheaves §1.3.

## Downstream consumers

- TwistedBundlesAndHermitianPencils, Parts II–V, planned continuations of this series: they are
  planned to cite §§1.1–1.3, §3.1, §§4.1–4.5 and §5.2, and Conventions (ii) and (iii). An instance of
  the exclusion statement of §4.5 is planned for Part V; no statement of this roadmap asserts it.
- Any roadmap that needs the naturality of the ℓ-adic Kummer sequence (§§1.1(b) and 1.2(d)), curve
  detection of divisor classes over an algebraically closed field (§2.2), or the Tate-module form of
  injectivity at the generic point of a regular scheme (§3.1).

## Scope and ownership

This roadmap owns the naturality of the ℓ-adic Kummer sequence (§§1.1(b) and 1.2(d)), the
vanishing of Chern classes of numerically trivial line bundles (§0.1), curve detection, the trace
pairing and the eigen-lift (Layer 2), the consequences of injectivity at the generic point for Tate
modules, flat monomorphisms, opens and modifications (Layer 3), the Frobenius germs, the strong
property, relative classes, the bound and the exclusion statement (Layer 4), and the deductions of
Layer 5. SchemeAndStackFoundations §2.22 owns the finite-level Kummer sequence and Br′, which
§1.1(a) cites. SchemeAndStackFoundations §2.26, at the end of SchemeAndStackFoundations Layer 2,
owns the transition maps of the tower, the ℓ-adic limit, its strictness and finiteness and the
kernel of κ, for every scheme, resting on SchemeAndStackFoundations §§2.11 and 2.22; §1.1(c), 1.2(a)–(c) and 1.3 write them out in the form
used here and cite them. SchemeAndStackFoundations §2.16 owns the vanishing of H²(C, 𝔾_m) for a
smooth curve over an algebraically closed field, which §2.1(d) cites.
AlgebraicModuliForArithmeticGeometryPartII owns the Picard scheme, Pic^τ and Num; §0.1 is the
ℓ-adic consequence. WeilConjectures §7.12 states the injectivity of Num(X) ⊗ ℚ_ℓ → H²(X, ℚ_ℓ(1))
for the base change X to an algebraic closure of a smooth proper geometrically connected surface
over a finite field; §2.2 is the same injectivity for every proper scheme over an algebraically
closed field, proved by curve detection, and reads as that section on such a model. PurityForFlatCohomology §7.9 owns the injectivity of H²(X, 𝔾_m) at the generic
point and the torsion of H²(X, 𝔾_m), which §3.1 cites; Layer 3 states their consequences for Tate
modules and modifications. MotivesAndAlgebraicCycles §7.2 owns the Tate predicate; §5.3 concludes
it and does not restate it.

The surjectivity of multiplication by an invertible integer on a connected commutative group scheme
over a field, its étaleness on a smooth one, and the n-divisibility of the points over an
algebraically closed field, which §0.1 uses, are stated by GroupSchemesOverABase §4.10, for every
field, at the end of that roadmap's Layer 4 (groups over a field), where they rest on the reduced
subgroup and the identity component of GroupSchemesOverABase §§4.5 and 4.6. Tau Ceti has the
topological input, that a homomorphism with open image onto a connected group scheme over an
algebraically closed field is surjective, and the case of the points of an elliptic curve over a
separably closed field (`WeierstrassCurve.Affine.zsmul_surjective`), and not the theorem for
connected commutative group schemes.

The divisor statement over finite fields is also the predicate (C_ℚ) of
DivisorClassesOnSurfacesOverFiniteFields, which is planned to identify it with
MotivesAndAlgebraicCycles §7.2's Tate in codimension one; §5.3 reaches the same predicate from the
strong property.

Classes carried by cochain gerbes along a root datum are outside this roadmap, and with them all of
the following: the existence and uniqueness of carried classes and pair classes, with their
products and pullbacks; the Kummer reading of their Brauer images and of Chern classes; the
triviality of a pair class along the closed subscheme; the vanishing of carried classes on a smooth
integral scheme when a generic line exists; the comparison of cochain pair classes with pointed
gerbes (banded μ_n-gerbes and their pointings along a closed subscheme, OAI26TCD, Definitions
3.2–3.3, p. 19); and the classification of gerbes banded by A and neutralised along a closed
subscheme Z by H²(X, j_!j^*A), j the inclusion of the complement of Z, which belongs to
AlgebraicModuliForArithmeticGeometry next to its gerbes. All of them are planned on the cochain
model of RankGapsOnThickCrosses, in TwistedBundlesAndHermitianPencils, Part IV, a planned
continuation of this series and the first part of it that uses them. An instance of the
exclusion statement is outside this roadmap too, and is planned for TwistedBundlesAndHermitianPencils,
Part V; here 5.2 and 5.3(b) take the exclusion statement as a hypothesis.

The formal library OAI26lib, which accompanies the manuscript OAI26TCD, is a source of statements
here, not the specification. Its KummerCohomology files Kummer.lean, LimExact.lean, Strict.lean and
Tate.lean state and prove the forms of 1.1–1.3 for every scheme on which the relevant integer is
invertible, with the finiteness hypotheses of 1.2(c) and 1.3 where those need them;
CurveDetection.lean and SurfaceDecomposition.lean state and prove forms of 2.1–2.4 over an
algebraically closed field, their curve-detection and surface eigen-lift statements only over an
algebraically closed field algebraic over 𝔽_p; FinitelyGeneratedFields/Generic.lean states the
generic-point injectivity of 3.1 for X smooth and irreducible over an algebraically closed field as
the class Generic, and FinitelyGeneratedFields/GenericProof.lean proves an instance of it
(instGeneric) from five further class hypotheses; KummerCohomology/Birational.lean states and proves
the Tate-module injectivity of 3.2 for Y smooth over an algebraically closed field; Strong.lean and
SurfaceStrongProof.lean state and prove the forms of 4.2, 5.1 and 5.2 over such a field, the last
under the exclusion interface (in SurfaceStrongProof.lean, the lemma surface_piece and the instance
of the class SurfaceStrong); and its SurfaceTate files state the bound and the exclusion interface,
of which BoundedGerbeExponent/UniformBound.lean derives an instance from seven further class
hypotheses (4.5, Checks). The library is consulted as text here; it is not built against the pins.
The manuscript states the ℓ-adic Kummer sequence for a surface as display (3.1) inside the proof of
its Lemma 3.1 (OAI26TCD, p. 18), with the norm argument used in 5.3 and an orthogonal decomposition
obtained there from the Hodge index theorem, which 2.3 replaces by curve detection; its Theorem 3.11
(p. 21) is the geometric input whose role the bound of §4.4 and the exclusion statement of §4.5 take
here.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Sheaf.H` (étale cohomology groups), `AlgebraicGeometry.Scheme.smallEtaleTopology`.
- `PadicInt`, `Padic`: ℤ_ℓ and ℚ_ℓ, for Layer 1.
- `AlgebraicGeometry.Smooth`, `AlgebraicGeometry.Flat`, `AlgebraicGeometry.IsIntegral`,
  `AlgebraicGeometry.IsNoetherian`, `AlgebraicGeometry.IsClosedImmersion`, `IsRegularLocalRing`, used
  in the statements of Layers 2–5 with their Mathlib meanings.
- `AlgebraicGeometry.IsProper`, `IsAlgClosed`: the hypotheses of 0.1.

### From Tau Ceti

- `AlgebraicGeometry.Scheme.GmEtale` and `AlgebraicGeometry.Scheme.muEtale`: the sheaves 𝔾_m and μ_n
  on the small étale site (`TauCeti/AlgebraicGeometry/Sites/Etale/MultiplicativeGroup.lean`).
- `TauCeti.TateModule`, with `TauCeti.TateModule.instIsTorsionFreePadicInt` (torsion-freeness over
  ℤ_ℓ) and `TauCeti.TateModule.map_injective_of_injective` (T_ℓ of an injective map is injective)
  (`TauCeti/Algebra/Module/Torsion/TateModule.lean`).
- `TauCeti.AlgebraicGeometry.LineBundleClass`: Pic(X) (`TauCeti/AlgebraicGeometry/LineBundle/Class.lean`).
- `TauCeti.AlgebraicGeometry.LineBundleClass.NumericallyTrivial` and
  `TauCeti.AlgebraicGeometry.LineBundleClass.numericallyTrivialClasses`: numerical triviality of a
  line bundle class on a scheme over a field, and the subgroup Pic^τ(X) of a proper one
  (`TauCeti/AlgebraicGeometry/IntersectionNumber/NumericallyTrivial.lean`), for 0.1.
- `TauCeti.AlgebraicGeometry.IsProjective`: projective morphisms
  (`TauCeti/AlgebraicGeometry/Morphisms/Projective.lean`).
- `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`: the local rings of a scheme smooth
  over a field are regular (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/Regular.lean`), for 2.3, 3.1
  and 5.3.
- `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`: a regular local ring is factorial
  (`TauCeti/RingTheory/RegularLocalRing/UniqueFactorization.lean`), for 2.3.
- `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorAddEquiv`: on a Noetherian integral
  scheme with factorial local rings, Cartier and Weil divisors agree
  (`TauCeti/AlgebraicGeometry/CartierDivisor/Factorial.lean`), for 2.3.
- `CategoryTheory.Sheaf.H.pullback`: the map on sheaf cohomology induced by an exact additive functor
  of abelian sheaf categories, given a comparison map on the constant sheaf ℤ
  (`TauCeti/CategoryTheory/Sites/SheafCohomology/Pullback.lean`).
- `AlgebraicGeometry.Scheme.Hom.smallEtalePullback` and
  `AlgebraicGeometry.Scheme.Hom.smallEtalePullbackConstantSheafIso`: the inverse image of sheaves on
  small étale sites and its value on constant sheaves (`TauCeti/AlgebraicGeometry/Sites/Etale/Pullback.lean`),
  for the pullback of Conventions (i).
- `AlgebraicGeometry.Scheme.kummerSequence_shortExact`: exactness of the Kummer sequence on the big
  étale site (`TauCeti/AlgebraicGeometry/Sites/Big/Kummer.lean`), compared with §1.1.
- `AlgebraicGeometry.Scheme.frobenius` and `AlgebraicGeometry.Scheme.frobenius_naturality`: the
  absolute Frobenius of a scheme in characteristic p and its naturality
  (`TauCeti/AlgebraicGeometry/Frobenius/Basic.lean`).
- `AlgebraicGeometry.Scheme.qPowerFrobenius` and
  `AlgebraicGeometry.Scheme.Hom.qPowerFrobenius_baseChange`: the q-power Frobenius of a scheme over
  a field with q elements and its base change, relative Frobenius over the new base
  (`TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean`, `TauCeti/AlgebraicGeometry/Frobenius/FiniteField.lean`),
  for 4.1.

### From TauCetiRoadmap.SchemeAndStackFoundations

- §0.9: limits of schemes and spreading out, for models in 4.1. §0.29: the scheme Frobenius
  interfaces, for 4.1.
- §2.1: pullback of cohomology (`pullback_δ`), for 1.1 and 4.3.
- §2.11: `hilbert90`, the Kummer sequence, and `finite_pushforward_exact` (pushforward along a finite
  morphism, so along a closed immersion, is exact with vanishing higher direct images), for 4.3;
  §2.15: `etale_cohomology_limits`, for 5.3; §2.16: `curve_Gm_cohomology`, for 2.1.
- §2.22: Br′(X), its pullback, and `brauer_kummer_sequence`, for 1.1 and 3.1.
- §2.26, at the end of Layer 2: the transition maps of the Kummer tower (`kummer_transition`), the
  ℓ-adic Kummer sequence 0 → lim_n Pic(X)/ℓⁿ → H²(X, ℤ_ℓ(1)) → T_ℓ H²(X, 𝔾_m) → 0 for every scheme on which ℓ is
  invertible (`ellAdic_kummer_sequence`), the strictness of the tower and the finite generation of
  Hⁱ(X, ℤ_ℓ(1)) when Hⁱ(X, μ_ℓ) is finite (`ellAdic_tower_strict`), and the kernel of κ, the
  saturated ℤ_ℓ-span of Chern classes, with its rational form and the rank of T_ℓ H²(X, 𝔾_m)
  (`ellAdic_kummer_kernel`); for 0.1 (the limit class c₁(L)), 1.1(c), 1.2 and 1.3.
- §3.4: `picardToClassGroup`, from Pic to the divisor class group of a normal integral locally
  Noetherian scheme, an isomorphism for a locally factorial one; §5.1: the divisor class group is
  CH_(n−1) for X integral separated of finite type of dimension n, so that Pic = CH¹ for such X
  locally factorial; both for 2.3 and 5.3. §3.5: `lineBundleNorm` and its base change, for 5.3.

### From TauCetiRoadmap.EtaleCohomologyFoundations

- §0.7: extension by zero and the open–closed sequence, for 4.3.
- §0.9: the Kummer Chern class and its normalisation (trace of c₁(O(1)) on ℙ¹ is 1).
- §0.11: the trace and curve duality, for 2.1 and 2.3. §F.0.3: Tate twists of μ_n and their
  pullback. §F.0.4: topological invariance and the scheme Frobenius interfaces.
- §F.3: finiteness of the cohomology of constructible sheaves on proper schemes over a separably
  closed field. §F.4.2: finite-level limits, for 2.3 and 5.3. §F.6: smooth purity and Poincaré
  duality, and the Gysin maps of smooth pairs with their projection formula, for 2.3.
  §F.10.2: the Frobenius comparisons with their coefficient identifications (the geometric Frobenius
  multiplies the Tate coordinate of μ_(ℓⁿ) by q⁻¹), for 4.1 and 5.1.

### From TauCetiRoadmap.EtaleDualityAndPerverseSheaves

- §1.3: the cycle class: cl(D) = c₁(O(D)), compatibility with proper pushforward and products, and
  Tr ∘ cl = deg on zero-cycles.

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

- §0.1: degrees of line bundles on curves; §0.4: numerical triviality and its normalisation form;
  §1.1: Num(X); §1.2: Num(X) free of finite rank over every field.
- §2.1: the Picard scheme; §2.4: Pic_(X/k)(k) = Pic(X) over an algebraically closed field; §2.5:
  Pic^τ of finite type and numerical triviality; §2.8: norms of Picard classes.

### From TauCetiRoadmap.GroupSchemesOverABase

- §4.6: `exists_identityComponent_of_field`, the identity component, open, quasi-compact and
  geometrically irreducible, with formation compatible with extension of the base field, for 0.1.
- §4.10, at the end of Layer 4: multiplication by an integer n invertible in the field is
  surjective on a connected commutative group scheme locally of finite type, étale on a smooth
  commutative one, and, over an algebraically closed field, the group of rational points of a
  connected one is n-divisible; for 0.1, applied to the identity component of the Picard scheme.

### From TauCetiRoadmap.PurityForFlatCohomology

- §7.4: regular local rings and their strict henselisations are factorial, for 2.3, 3.1 and 5.3;
  §7.9(b): injectivity of H²(X, 𝔾_m) → H²(K, 𝔾_m) for noetherian integral regular X, for 3.1.
  §8.10, the image of H²(X, 𝔾_m) in H²(K, 𝔾_m) as an intersection over the points of codimension
  one, is named in 3.1 for comparison.

### From TauCetiRoadmap.DeligneWeightsAndPurity

- §0.12 and §1.7: H¹ of a smooth projective curve over a finite field is pure of weight one, also
  after finite extensions. Used in 5.1.

### From TauCetiRoadmap.MotivesAndAlgebraicCycles

- §2.2: the pushforward along a morphism of smooth projective schemes over an algebraically closed
  field, defined as the Poincaré adjoint of pullback, with its projection formula, its trace
  formula and its agreement with cycle pushforward, for 2.3.
- §2.7: the étale realisation, for 2.3 and 5.3; §7.2: Tate in codimension p for smooth projective
  varieties over finitely generated fields, for 5.3.

## References

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, 2026
  (openai/math, paper.pdf). Lemma 3.1 and display (3.1), p. 18; Definitions 3.2–3.3, p. 19;
  Theorem 3.11, p. 21.
- **OAI26lib.** OpenAI, formal library accompanying the OpenAI Math Release preprints (openai/math,
  folder lean/OAI), 2026. Cited by file and declaration: SurfaceTate/Exclusion.lean (Bound,
  Exclusion, absBr), SurfaceTate/CurveZero.lean (CurveZero), KummerCohomology/Strong.lean
  (StrongTate, motion), KummerCohomology/SurfaceStrongProof.lean (strong_of_bound, surface_piece,
  the instance of SurfaceStrong),
  KummerCohomology/Kummer.lean, KummerCohomology/LimExact.lean, KummerCohomology/Tate.lean,
  KummerCohomology/Strict.lean, KummerCohomology/CurveDetection.lean,
  KummerCohomology/SurfaceDecomposition.lean, KummerCohomology/Birational.lean (br_birational),
  FinitelyGeneratedFields/Generic.lean (Generic), FinitelyGeneratedFields/GenericProof.lean (the
  instance instGeneric), BoundedGerbeExponent/UniformBound.lean (the instance exclusion).
- **KLE05.** S. L. Kleiman, *The Picard scheme*, arXiv math/0504020v1, 2005. Remark 5.25, p. 51;
  Theorem 6.3, pp. 52–53; Proposition 6.12, p. 57.
