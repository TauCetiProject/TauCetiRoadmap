# Roadmap: divisor classes on surfaces over finite fields

**Summary.** Let `k` be a finite field of characteristic `p`, `k̄` an algebraic closure and `ℓ ≠ p` a
prime. For a smooth projective variety `X` over `k`, the Kummer sequences give every line bundle on `X`
a class in `H²(X_k̄, ℤ_ℓ(1))` fixed by the geometric Frobenius, and the Tate conjecture for divisors
asks that these classes span the Frobenius-fixed part of `H²(X_k̄, ℚ_ℓ(1))`. This roadmap builds the
objects around that statement in characteristic `p` and what follows from it: the Brauer group and the
zeta function of a variety over a finite field, and, for an abelian variety `A` over a global function
field `K`, the Tate–Shafarevich group over all places, the L-function with all its Euler factors, the
regulator and the leading-coefficient formula of Birch and Swinnerton-Dyer.

Write SurfaceTate(p) for the assertion that divisor classes span the Frobenius-fixed classes for
every smooth projective surface over every finite field of characteristic `p`, at every `ℓ ≠ p`. The
headline theorems are these.

- *Divisors and one-cycles.* Given SurfaceTate(p), for every smooth proper variety `X` over a field `K`
  finitely generated over `𝔽_p` and every `ℓ ≠ p`, `Pic(X) ⊗ ℚ_ℓ` maps onto the Galois invariants of
  `H²(X_{K^sep}, ℚ_ℓ(1))`, and over a finite field `Pic(X) ⊗ ℤ_ℓ` maps onto the invariants with `ℤ_ℓ`
  coefficients; when `X` is moreover projective of pure dimension `e ≥ 2`, one-dimensional cycles span
  the invariants of `H^(2e−2)(X_{K^sep}, ℚ_ℓ(e − 1))`.
- *One surface.* If a smooth projective surface `Y` over `𝔽_q` satisfies the divisor statement at one
  `ℓ ≠ p`, then its Brauer group is finite, the pole of `ζ(Y, s)` at `s = 1` has order the Picard
  number of `Y`, and, when `Y` is geometrically connected, the Artin–Tate formula holds.
- *Birch and Swinnerton-Dyer.* Given SurfaceTate(p), for every abelian variety `A` over every global
  function field `K` of characteristic `p`, the group `Ш(A/K)` is finite, the order of `L(A, s)` at
  `s = 1` is the rank of `A(K)`, and the leading coefficient is `#Ш·Reg/(#A(K)_tors·#A^∨(K)_tors)`
  times `q^χ(B, Lie 𝒜)` times the product of the Tamagawa numbers.
- *The surface statement.* For every prime `p`, SurfaceTate(p) holds given a planar input `(P′)_p` on
  spectral points of tensors over `𝔽̄_p` and three joint statements: a rank-test exclusion, twisted
  bundles on a cross of curves built from a Frobenius-fixed class outside the span of divisors, and a
  rank test built from those bundles.

The first three rest on published theorems (de Jong, Morrow, Ambrosi and Kahn; Tate and Milne; Artin,
Grothendieck, Kato and Trihan). The fourth is the deduction of a machine-written, unrefereed manuscript.
The last layer also states the function-field headline as the manuscript's formal library reaches it,
given a planar statement `(P_L)` in the library's form, a resolution statement (R) in every dimension
and two joints transcribed from the library. No statement here asserts the planar inputs, (R) or a
joint statement other than the first of those two, which the theorem of Kato and Trihan gives, and
every statement that uses one names it.

MotivesAndAlgebraicCycles supplies the predicate "Tate in codimension p" and the passage from rational
to integral divisor Tate over finite fields; EtaleCohomologyFoundations the Kummer classes, adic
cohomology and Galois actions; WeilConjectures and DeligneWeightsAndPurity the zeta factors, purity and
hard Lefschetz; NeronModelsAndSemistableAbelianVarieties and HeightsRationalPointsAndObstructions Néron
models and function-field heights; ArithmeticTensorPrices the geometric prices that give the planar
input.

## How to read the build

Layer 1 fixes the Kummer classes and the divisor predicates and proves the case of dimension at most
one. Layer 2 derives finiteness of the Brauer group, the pole order and the Artin–Tate formula from
the divisor statement on one variety. Layer 3 passes from surfaces to all varieties and to finitely
generated fields. Layer 4 builds `Ш`, `L(A, s)`, the regulator and the Birch–Swinnerton-Dyer predicate
over a global function field. Layer 5 proves finiteness of `Ш` and the formula given SurfaceTate(p).
Layer 6 states the planar input and the library's form `(P_L)` of it, and Layers 7–8 the three joint
statements. Layer 9 deduces SurfaceTate(p) from them. Layer 10 compares the two headlines of the
manuscript's formal statement files with the layers before it, names the resolution statements it takes
from ResolutionInPositiveCharacteristic, and states the two joints and the function-field headline of the
library's route.

## Conventions

- **Finite fields and Frobenius.** `k` is a finite field of characteristic `p`, `q = #k`, and `k̄` an
  algebraic closure. Frob is the geometric Frobenius of `Gal(k̄/k)`, the inverse of `x ↦ x^q`. For a
  `k`-scheme `X`, `X_k̄ = X ×_k k̄`, and Frob acts on the cohomology of `X_k̄` by pullback along
  `id_X × Spec(Frob)`. Arithmetic Frobenius is its inverse. A vector is fixed by one iff it is fixed
  by the other, so the divisor predicates do not depend on this choice. The zeta factors use the
  geometric Frobenius.
- **Varieties.** A variety over a field is a separated scheme of finite type over it. *Smooth
  projective* means smooth and projective over the field, not necessarily connected or geometrically
  connected. A *surface* is a smooth projective variety whose connected components all have dimension
  two. The empty scheme is a smooth projective variety of every dimension. The prime `ℓ` is always
  different from `p`.
- **Cohomology.** `Hⁱ(X_k̄, μ_(ℓⁿ))` is étale cohomology on Mathlib's small étale site, as in
  EtaleCohomologyFoundations. `H²(X_k̄, ℤ_ℓ(1))` is the inverse limit over `n` and
  `H²(X_k̄, ℚ_ℓ(1)) = ℚ_ℓ ⊗ H²(X_k̄, ℤ_ℓ(1))`. The twist is by the roots of unity `μ_(ℓⁿ)`.
- **Picard and Brauer groups.** `Pic X` is the group of isomorphism classes of line bundles (Tau
  Ceti's `TauCeti.AlgebraicGeometry.LineBundleClass`). For `X` smooth over a field it is `CH¹(X)`.
  `Br(X)` is the torsion subgroup of `H²(X, 𝔾_m)`, the cohomological Brauer group of
  SchemeAndStackFoundations §2.22.
- **Zeta functions.** For `X` smooth projective over `𝔽_q`, `P_i(X, T) ∈ ℤ[T]` is the factor of
  WeilConjectures §3.2, `det(1 − T·Frob)` on `Hⁱ(X_k̄, ℚ_ℓ)`, and `ζ(X, s) = Z(X, q^(−s))` with
  `Z(X, T) = ∏_i P_i(X, T)^((−1)^(i+1))` (WeilConjectures §1.4).
- **Picard numbers.** `ρ(X)` is the rank of `Pic X` modulo numerical equivalence. For a surface
  this is the rank of the image of `Pic X` in the Néron–Severi group `NS(X_k̄)`.
- **Global function fields.** A global function field of characteristic `p` is a field `K` with
  `TauCeti.IsFunctionField 𝔽_q K` in which `𝔽_q` is algebraically closed. Equivalently `K = 𝔽_q(B)`
  for a smooth projective geometrically connected curve `B` over `𝔽_q`. Its places are the
  `TauCeti.Place 𝔽_q K`, equivalently the closed points `v` of `B`. `K_v` is the completion
  `TauCeti.Place.Completion`, `κ(v)` the residue field, `deg v = [κ(v) : 𝔽_q]` (`TauCeti.Place.degree`)
  and `q_v = q^(deg v)`. `K^s` is a separable closure and `G_K = Gal(K^s/K)`. For each place one
  embedding of `K^s` into a separable closure of `K_v` is fixed, which makes `G_(K_v)` a closed
  subgroup of `G_K`; another choice conjugates it.
- **Logarithms.** Heights use natural logarithms, with weight `log q_v` at `v`. Prices and spectral
  points of tensors use logarithms to base 2.
- **Conditional statements.** A statement that uses SurfaceTate(p), the planar input `(P′)_p` or its
  library form `(P_L)`, the resolution statement (R) or a joint statement of Layers 7–8 or of §10.7 has
  it as a hypothesis in its own text.

## Layer 1: Kummer classes fixed by Frobenius

This layer fixes the objects of the divisor statement over a finite field, relates the predicates to
MotivesAndAlgebraicCycles §7.2 and proves the statement in dimension at most one.

### 1.1 The adic groups, the Kummer class and Frobenius

Let `X` be smooth projective over `k`. Define `HZ(X) = H²(X_k̄, ℤ_ℓ(1))`, the inverse limit of the
finite groups `H²(X_k̄, μ_(ℓⁿ))` along the maps induced by `μ_(ℓ^(n+1)) → μ_(ℓⁿ)`, `ζ ↦ ζ^ℓ`, and
`HQ(X) = ℚ_ℓ ⊗_(ℤ_ℓ) HZ(X)`. The Kummer class `cl_X : Pic X → HZ(X)` is the limit over `n` of the
Kummer first Chern classes `Pic X → H²(X, μ_(ℓⁿ))` (EtaleCohomologyFoundations §0.9), followed by
pullback along `X_k̄ → X`. Frob acts on `HZ(X)` and `HQ(X)` as in the Conventions.

- `HZ(X)` is a finitely generated `ℤ_ℓ`-module and `HQ(X)` a finite-dimensional `ℚ_ℓ`-vector space.
  `HZ(X)` is the cohomology of the classical adic realization of the `μ_(ℓⁿ)` tower, and the limit has
  no `lim¹` term, the finite levels being finite (EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4,
  F.4.5).
- `cl_X` is additive, natural for pullback along morphisms of smooth projective `k`-varieties, and
  compatible with the transition maps at every level.
- Every class `cl_X(L)` is fixed by Frob. The Galois group acts continuously on `HZ(X)` (§F.4.6 of
  EtaleCohomologyFoundations), so a vector of `HZ(X)` or `HQ(X)` is fixed by Frob iff it is fixed by
  all of `Gal(k̄/k)`.
- For a disjoint union `X = X₁ ⊔ X₂`, `HZ(X) = HZ(X₁) ⊕ HZ(X₂)` compatibly with `cl` and Frob.

*Needs:* EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5 and F.4.6; SchemeAndStackFoundations
§3.4; Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass`.

**Checks.**

- For `X = ℙ¹_k`, `HZ(X) = ℤ_ℓ`, generated by `cl(O(1))`, whose trace is `1`, and Frob acts trivially.
  On the untwisted group `H²(ℙ¹_k̄, ℤ_ℓ)` geometric Frobenius acts by `q` (MotivesAndAlgebraicCycles
  §2.7, Checks) and has no nonzero fixed vector, so a predicate written with untwisted cohomology
  would fail already for `ℙ¹`.
- For `X = Spec k′` with `k′/k` finite, `HZ(X) = 0`, since the second cohomology of a finite set of
  points over `k̄` vanishes.

### 1.2 The divisor predicates and Tate in codimension one

For `X` smooth projective over `k`, let `(C_ℚ)(X, ℓ)` say that the `ℚ_ℓ`-span of `cl_X(Pic X)` is the
Frob-fixed subspace of `HQ(X)`, and `(C_ℤ)(X, ℓ)` that the `ℤ_ℓ`-span of `cl_X(Pic X)` is the Frob-fixed
submodule of `HZ(X)`. For a prime `p`, SurfaceTate(p) says that `(C_ℚ)(S, ℓ)` holds for every finite
field `k` of characteristic `p`, every surface `S` over `k` and every prime `ℓ ≠ p`.

Prove: for `X` smooth projective over a finite field `k`,

- (a) `(C_ℚ)(X, ℓ)` holds iff `X` satisfies Tate in codimension one at `ℓ` in the sense of
  MotivesAndAlgebraicCycles §7.2, with `k^sep = k̄` and `G_k = Gal(k̄/k)`;
- (b) `(C_ℤ)(X, ℓ)` holds iff `CH¹(X) ⊗ ℤ_ℓ → H²(X_k̄, ℤ_ℓ(1))^(G_k)` is onto, the map being the Kummer
  class on `Pic X = CH¹(X)`;
- (c) `(C_ℤ)(X, ℓ)` implies `(C_ℚ)(X, ℓ)`, and `(C_ℚ)(X, ℓ)` implies `(C_ℤ)(X, ℓ)`.

Route. Each connected component of `X` is regular, so locally factorial (PurityForFlatCohomology §7.4),
and `Pic X → CH¹(X)` is an isomorphism (SchemeAndStackFoundations §§3.4, 5.1). In codimension one the
cycle class of MotivesAndAlgebraicCycles §2.7 is §2.4's `cycleClassFromChern` for the Kummer first Chern
class, and the leading-term formula there gives `cl[D] = c₁(O(D))`. Its `H²(X_k̄, ℤ_ℓ(1))` is the
derived limit of the finite levels, which is `HZ(X)` by §1.1. Frob-fixed and Galois-invariant vectors
agree by §1.1. This gives (a) and (b). For the first half of (c), let `y = x/ℓ^m` be Frob-fixed with
`x ∈ HZ(X)`. Then `Frob x − x` is torsion, hence killed by some `ℓ^N` (`HZ(X)` is finitely generated),
so `ℓ^N x` is Frob-fixed and lies in the `ℤ_ℓ`-span of `cl_X(Pic X)`. The second half is the target of
MotivesAndAlgebraicCycles §7.2 that over a finite field rational divisor Tate implies integral divisor
Tate, read through (a) and (b) (Kummer argument: CTS09, §2).

*Needs:* §1.1; MotivesAndAlgebraicCycles §§2.4, 2.7 and 7.2; SchemeAndStackFoundations §§3.4 and 5.1;
PurityForFlatCohomology §7.4; EtaleCohomologyFoundations §§F.3, F.4.2, F.4.4 and F.4.6.

**Checks.**

- `ℙ²` over `𝔽_p` satisfies `(C_ℤ)` and `(C_ℚ)`: `HZ = ℤ_ℓ`, spanned by the class of a line.
- Let `X` be an Enriques surface over `k`, `p ≠ 2`, and `ℓ = 2`. The torsion of `HZ(X)` is `ℤ/2`, the
  class of the canonical bundle `ω_X`, which is defined over `k`. So the Frob-fixed torsion lies in the
  `ℤ_2`-span of `cl_X(Pic X)`, as `(C_ℤ)` requires. A predicate that dropped torsion would not see
  this class.
- For `X = Spec k ⊔ Spec k` both groups are zero and both predicates hold.

### 1.3 Components, constant fields and finite extensions

Prove, for `X` smooth projective over a finite field `k`:

- (a) If `X = ⊔_i X_i` is the decomposition into connected components, `(C_ℚ)(X, ℓ)` holds iff
  `(C_ℚ)(X_i, ℓ)` holds for every `i`; likewise for `(C_ℤ)`.
- (b) If `X` is connected with field of constants `k′ = H⁰(X, O_X)`, then `X` is geometrically
  connected over `k′`, and `(C_ℚ)(X/k, ℓ)` holds iff `(C_ℚ)(X/k′, ℓ)` holds; likewise for `(C_ℤ)`. The
  `Gal(k̄/k)`-module `HZ(X/k)` is induced from the `Gal(k̄/k′)`-module `HZ(X/k′)`, and so is `HQ`.
- (c) For a finite extension `k″/k`, `(C_ℚ)(X_(k″), ℓ)` implies `(C_ℚ)(X, ℓ)`.

Route: (a) by the last bullet of §1.1. (b) `X ×_k k̄` is the disjoint union of the conjugates of
`X ×_(k′) k̄`, permuted transitively. Projection to the factor of the fixed embedding `k′ → k̄` maps the
`Gal(k̄/k)`-invariants of the induced module isomorphically onto the `Gal(k̄/k′)`-invariants of
`HZ(X/k′)`, and `cl_(X/k)(L)` to `cl_(X/k′)(L)` for the same group `Pic X`, so it carries `ℤ_ℓ`- and
`ℚ_ℓ`-spans onto spans. (c) `HQ(X_(k″)) = HQ(X)` with Frobenius `Frob^[k″:k]`, and a
Frob-fixed class `y = Σ a_i cl(L_i)` with `L_i` on `X_(k″)` gives `[k″:k]·y` as the class of the norm of
`Σ a_i L_i`. This is the finite-extension norm of MotivesAndAlgebraicCycles §7.2 (its API), read through
§1.2.

*Needs:* §§1.1–1.2; MotivesAndAlgebraicCycles §7.2.

**Checks.**

- `X = ℙ¹` over `𝔽_(q²)`, viewed over `𝔽_q`, is connected and not geometrically connected.
  `HQ(X) = ℚ_ℓ²`, Frob swaps the coordinates, the fixed part is the diagonal, and `cl(O(1)) = (1, 1)`
  spans it. Over the constant field `𝔽_(q²)`, `HQ = ℚ_ℓ` with trivial Frobenius. Integrally the fixed
  part of `HZ(X) = ℤ_ℓ²` is `ℤ_ℓ·(1, 1)`, which projects onto `HZ(X/𝔽_(q²)) = ℤ_ℓ`, so `(C_ℤ)` holds over
  both fields.

### 1.4 Dimension at most one

Prove that `(C_ℤ)(X, ℓ)` and `(C_ℚ)(X, ℓ)` hold for every smooth projective `X` of dimension at most
one over a finite field and every `ℓ ≠ p`.

Route. By §1.3 (a), (b) one may take `X` connected and geometrically connected over `k`. In dimension
zero `X = Spec k` and `HZ(X) = 0`. For a smooth projective geometrically connected curve the trace
(EtaleCohomologyFoundations §0.11, normalized as in MotivesAndAlgebraicCycles §2.7) gives
`HZ(X) ≅ ℤ_ℓ` with trivial Frobenius and `cl_X(L) = deg L`. A curve over a finite field has a divisor
of degree one (FunctionFieldArithmetic §0.2), so `cl_X` is onto `ℤ_ℓ`.

*Needs:* §§1.1–1.3; EtaleCohomologyFoundations §0.11; MotivesAndAlgebraicCycles §2.7;
FunctionFieldArithmetic §0.2.

**Checks.**

- A curve with no rational point but with closed points of degrees `2` and `3` has a divisor of degree
  `3 − 2 = 1`, so `cl_X` is onto `ℤ_ℓ`. If all closed points had even degree, the image for `ℓ = 2` would
  be `2ℤ_2`, and F. K. Schmidt's theorem is what excludes this.

### Examples

`ℙ¹` and `ℙ²` over `𝔽_q`; a conjugate pair of lines `ℙ¹_(𝔽_(q²))` over `𝔽_q`; an Enriques surface with
its canonical class at `ℓ = 2`.

### Dependencies

§1.1 uses EtaleCohomologyFoundations §§0.9, F.3, F.4.2, F.4.4, F.4.5 and F.4.6, SchemeAndStackFoundations
§3.4 and Tau Ceti's line-bundle classes. §1.2 uses §1.1, MotivesAndAlgebraicCycles §§2.4, 2.7 and 7.2,
SchemeAndStackFoundations §§3.4 and 5.1, PurityForFlatCohomology §7.4 and EtaleCohomologyFoundations
§§F.3, F.4.2, F.4.4 and F.4.6. §1.3 uses §§1.1–1.2 and MotivesAndAlgebraicCycles §7.2. §1.4 uses
§§1.1–1.3, EtaleCohomologyFoundations §0.11, MotivesAndAlgebraicCycles §2.7 and FunctionFieldArithmetic
§0.2.

## Layer 2: Brauer groups and zeta functions of varieties over finite fields

This layer deduces, from the divisor statement on one variety over `𝔽_q`, the order of the pole of its
zeta function at `s = 1`, the finiteness of its Brauer group and, for a surface, the Artin–Tate formula,
with the flat and crystalline statements at `p` that these need.

### 2.1 The Picard number and the pole of the zeta function

Let `Y` be smooth projective over `𝔽_q`, of any dimension. Prove:

- (a) if `(C_ℚ)(Y, ℓ)` holds for one prime `ℓ ≠ p`, it holds for every prime `ℓ ≠ p` (MIL86, Proposition
  0.3, p. 300, and Remark 8.5, p. 347; TAT66, Theorem 5.2, p. 436, for surfaces);
- (b) `(C_ℚ)(Y, ℓ)` holds iff the multiplicity of `q` as a reciprocal root of `P_2(Y, T)` is `ρ(Y)`,
  equivalently iff `−ord_(s=1) ζ(Y, s) = ρ(Y)`; and when it holds, Frob acts semisimply on the
  generalized eigenspace of `HQ(Y)` for the eigenvalue `1` (MOR19, Proposition 4.1, (i) ⇔ (iv), and its
  proof, for `Y` geometrically connected; MIL86, Proposition 0.3 and Section 8; for surfaces TAT66,
  Theorem 5.2 (ii)–(iv), p. 436, MIL75, Theorem 4.1, p. 525, and OAI26TCD, §12.4, last paragraph, p. 61).

Route for (b). Both sides split over the connected components of `Y`, `P_2` being multiplicative and `ρ`
additive. A connected `Y` with field of constants `k′`, `#k′ = q^f`, is geometrically connected over
`k′`, and `P_2(Y/𝔽_q, T) = P_2(Y/k′, T^f)`, in which `q` has the multiplicity of `q^f` in `P_2(Y/k′, T)`;
with §1.3 (a), (b) this reduces (b) to `Y` geometrically connected, of dimension `d`. Write `V = HQ(Y)`,
`V′ = H^(2d−2)(Y_k̄, ℚ_ℓ(d − 1))`, `F` for Frob, `V_1` for the generalized eigenspace of `F` on `V` for
`1`, `C ⊆ V^F` for the `ℚ_ℓ`-span of `cl_Y(Pic Y)`, and `C′ ⊆ V′^F` for the span of the classes of
one-cycles on `Y`. Cup product and the trace give a perfect `F`-invariant pairing `V × V′ → ℚ_ℓ`, equal
to the intersection number on `C × C′` (MotivesAndAlgebraicCycles §§2.2 and 2.7). A numerically trivial
line bundle on `Y` has finite order (AlgebraicModuliForArithmeticGeometryPartII §2.12 (b)), so `cl_Y`
factors through the group `Num(Y)`, free of rank `ρ(Y)` (AlgebraicModuliForArithmeticGeometryPartII
§1.2); curves `Z_j` on `Y` with `det(D_i·Z_j) ≠ 0` for a basis `(D_i)` of `Num(Y)` show that
`C ≅ Num(Y) ⊗ ℚ_ℓ` and that no nonzero vector of `C` is orthogonal to `C′`. The twist divides the
eigenvalues of untwisted `H²` by `q`, so `dim V_1` is the multiplicity of `q` in `P_2(Y, T)`, and
`C ⊆ V^F ⊆ V_1`. If that multiplicity is `ρ(Y) = dim C`, the three spaces agree, which is `(C_ℚ)`.
Conversely let `C = V^F`. If `(F − 1)²u = 0`, then `c = (F − 1)u` lies in `V^F = C`, and
`⟨c, c′⟩ = ⟨Fu, Fc′⟩ − ⟨u, c′⟩ = 0` for every `c′ ∈ C′`, so `c = 0`. Hence `V_1 = V^F`, `F` is the
identity there and `dim V_1 = ρ(Y)`. By purity (WeilConjectures §3.2) no `P_i` with `i ≠ 2` has `q` as a
reciprocal root, so this multiplicity is `−ord_(s=1) ζ(Y, s)` (WeilConjectures §1.4). Then (a) follows
from (b): the multiplicity does not depend on `ℓ` (WeilConjectures §3.2), and `ρ(Y)` does not involve
`ℓ`.

*Needs:* §§1.1–1.3; MotivesAndAlgebraicCycles §§2.2 and 2.7; AlgebraicModuliForArithmeticGeometryPartII
§§1.2 and 2.12; WeilConjectures §§1.4 and 3.2.

**Checks.**

- `ℙ²`: `ρ = 1` and `P_2 = 1 − qT`. `ℙ¹ × ℙ¹`: `ρ = 2` and `P_2 = (1 − qT)²`.
- For an ordinary elliptic curve `E` over `𝔽_q` with Frobenius eigenvalues `α, ᾱ`, the surface `E × E`
  has `P_2 = (1 − qT)²·(1 − α²T)(1 − ᾱ²T)(1 − qT)²`. Here `α² ≠ q`, so `q` has multiplicity `4`, and
  `ρ(E × E) = 2 + rank End(E) = 4`.
- `Y = ℙ²` over `𝔽_(q²)`, viewed over `𝔽_q`, has `ζ(Y, s) = ζ(ℙ²/𝔽_(q²), s)`, with the factor
  `1 − q^(2−2s) = (1 − q^(1−s))(1 + q^(1−s))`, so the pole at `s = 1` is simple, and `ρ(Y) = 1`. The
  geometric Picard number `ρ(Y_k̄) = 2` would give the wrong order: the theorem uses `ρ(Y)`.

### 2.2 Finiteness of the Brauer group

Let `Y` be smooth projective over `𝔽_q`, of any dimension. Prove: if `(C_ℚ)(Y, ℓ)` holds for one prime
`ℓ ≠ p`, then `H²(Y, 𝔾_m)` is finite. In particular `Br(Y)` is finite, its `p`-primary part included
(MIL86, Lemma 9.1 for `r = 1`, p. 349, with the corrections of MIL88, §8, p. 100; as used in OAI26TCD,
Lemma 13.1, p. 62). For the part prime to `p` see also TAT66, Theorem 5.2, p. 436, and for surfaces in
characteristic `≠ 2` MIL75, Theorem 4.1, p. 525. The route uses Gabber's theorem, stated here as part of
this section in the case used: for `Y` smooth projective over the finite field `𝔽_q` of characteristic
`p` and all but finitely many primes `ℓ ≠ p`, the groups `Hⁱ(Y_k̄, ℤ_ℓ)` are torsion-free for every `i`
(GAB83, the theorem of the note; applied in MIL86, proof of Proposition 6.3, p. 333).

Route. `H²(Y, 𝔾_m)` is torsion, `Y` being regular, and is the product of its values on the connected
components, which do not depend on the base field; by §1.3 (a), (b) take `Y` geometrically connected. For
every `ℓ ≠ p`, `(C_ℤ)(Y, ℓ)` holds (§§2.1 (a) and 1.2 (c)); it makes `Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` onto.
Indeed, put `E = H²(Y, ℤ_ℓ(1)) = lim_n H²(Y, μ_(ℓⁿ))` and let `P ⊆ E` be the `ℤ_ℓ`-span of the Kummer
classes of `Pic(Y)`. The Hochschild–Serre sequences (SchemeAndStackFoundations §2.15) at the finite
levels give in the limit `0 → H¹(Gal(k̄/k), H¹(Y_k̄, ℤ_ℓ(1))) → E → H²(Y_k̄, ℤ_ℓ(1))^(Gal(k̄/k)) → 0`. Its
first term is the cokernel of `Frob − 1` on `H¹(Y_k̄, ℤ_ℓ(1))`, and it is finite: the reciprocal roots of
`P_1(Y, T)` have absolute value `q^(1/2)` (WeilConjectures §3.2), so `1` is not an eigenvalue of Frob on
`H¹(Y_k̄, ℚ_ℓ(1))`. Hence `E`, an extension of a submodule of the finitely generated `H²(Y_k̄, ℤ_ℓ(1))`
(EtaleCohomologyFoundations §§F.4.2 and F.4.4) by a finite group, is finitely generated. The
Kummer sequences (SchemeAndStackFoundations §2.11) make `P`, a closed submodule, the kernel of the map
from `E` onto `T_ℓ H²(Y, 𝔾_m)`, so `E/P` is torsion-free; and `(C_ℤ)(Y, ℓ)` says that `P` maps onto the
last term, so `E/P` is a quotient of the finite first term. So `E = P`, and the `ℓ`-adic Tate module of
`H²(Y, 𝔾_m)` is zero. The `ℓ`-primary part is of cofinite type, `H²(Y, μ_ℓ)` being finite (the groups
`Hⁱ(Y_k̄, μ_ℓ)` are finite by EtaleCohomologyFoundations §F.3, `Y_k̄` being proper over a separably closed
field, and the Hochschild–Serre sequence for `Gal(k̄/k) ≅ Ẑ`, of cohomological dimension one, carries this
to `Y`),
hence finite; it is the torsion of `H³(Y, ℤ_ℓ(1))`, which vanishes for all but finitely many `ℓ` by Gabber's
theorem and MIL86, Lemma 6.1, Proposition 6.3 and Corollary 6.4. At `p`, §§2.1 (b) and 2.4 (d) make the
crystalline Chern class onto `H²_crys(Y)^(F = p)`; with §2.4 (b), (c) and the Hochschild–Serre sequence
this gives `rank H²(Y, ℤ_p(1)) = ρ(Y)` (MIL86, Lemma 6.2, for the connected part over `k̄`). The fppf
Kummer sequence (SchemeAndStackFoundations §2.11) gives
`0 → Pic(Y) ⊗ ℤ_p → H²(Y, ℤ_p(1)) → T_p H²(Y, 𝔾_m) → 0`, so `T_p H²(Y, 𝔾_m) = 0`, and the `p`-primary
part, of cofinite type by §2.4 (a), (b), is finite.

*Needs:* §§1.2, 1.3, 2.1 and 2.4; SchemeAndStackFoundations §§2.11, 2.15 and 2.22;
EtaleCohomologyFoundations §§F.3, F.4.2 and F.4.4; WeilConjectures §3.2.

**Checks.**

- `Br(ℙ²_(𝔽_q)) = 0`. In dimension zero, `H²(Spec 𝔽_q, 𝔾_m) = Br(𝔽_q) = 0`, in agreement with Tau
  Ceti's `TauCeti.subsingleton_brauerGroup_of_finite`.
- For elliptic curves `E`, `E′` over `𝔽_q` with traces `a ≠ b`, `(C_ℚ)(E × E′, ℓ)` holds by §2.1 (b)
  (second Check of §2.3), and §2.3 gives `#Br(E × E′) = (a − b)²`, a finite square.

### 2.3 The Artin–Tate formula

Let `Y` be a smooth projective geometrically connected surface over `𝔽_q` such that `(C_ℚ)(Y, ℓ)` holds
for one `ℓ ≠ p`. Let `N` be the image of `Pic Y` in `NS(Y_k̄)`, the group `Pic(Y_k̄)` modulo algebraic
equivalence (MotivesAndAlgebraicCycles §0.4), so that `ρ(Y)` is the rank of `N`. Let `D₁, …, D_ρ ∈ N`
lift a basis of `N/N_tors`, and put `α(Y) = χ(Y, O_Y) − 1 + dim Pic⁰`, where `dim Pic⁰` is the dimension
of the Picard variety of `Y`. Prove

    lim_(s→1) P_2(Y, q^(−s)) / (1 − q^(1−s))^ρ(Y)  =  #Br(Y) · abs(det(D_i·D_j)) / ( q^α(Y) · (#N_tors)² ).

Locators: the formula is TAT66, §4, Conjecture (C), p. 426; MIL75, Theorem 6.1, p. 528, proves it for
`p ≠ 2`; in every characteristic it is MIL88, Proposition 6.4, p. 94 (MIL86, Theorem 0.2, p. 299, with
the corrected exponent) for `r = 1`, whose terms MIL88, Remarks 6.5 and 6.7, pp. 94–95, identify with
those of TAT66's Conjecture (C), with MIL86, Proposition 9.2, p. 350, for the determinant; OAI26TCD,
Corollary 14.1 and its proof, pp. 74–76, states this form. The sign `(−1)^(ρ−1)` of `det(D_i·D_j)` is the
Hodge index theorem (SchemeAndStackFoundations §5.10).

Route. The hypothesis of MIL88, Proposition 6.4, for `r = 1` is that for every prime, `p` included,
Frobenius is semisimple on the generalized `1`-eigenspace of `H²(Y_k̄, ℚ_ℓ(1))`: this is §2.1 (b) for
`ℓ ≠ p` and §2.4 (c), (d) at `p`. Its right side is built from the torsion of `H³(Y, Ẑ(1))`, the torsion
of the Galois invariants of `H²(Y_k̄, Ẑ(1))`, the determinant of the cup product `ε²` with the Frobenius
class, and `q^(α₁(Y))`. By §2.2 and the Kummer sequences (SchemeAndStackFoundations §2.11) the first
torsion group is `Br(Y)`. Over `k̄` the Kummer sequences make the torsion of `H²(Y_k̄, ℤ_ℓ(1))` that of
`NS(Y_k̄) ⊗ ℤ_ℓ`, and `N` is the group of Galois invariants of `NS(Y_k̄)` (`Br(𝔽_q) = 0`, and Lang's
theorem for the Picard variety, ReductiveGroupsPartII §RG2.3.7), so the second is `N_tors`. Since
`Pic(Y) ⊗ ℤ_ℓ → H²(Y, ℤ_ℓ(1))` is onto for every `ℓ` (§2.2) and `N/N_tors` is `Num(Y)`
(AlgebraicModuliForArithmeticGeometryPartII §2.12), MIL86, Proposition 9.2, gives `abs(det(D_i·D_j))` for
the determinant; and `α₁(Y) = χ(Y, O_Y) − 1 + dim Pic⁰` (MIL88, Remark 6.5).

*Needs:* §§1.2, 2.1, 2.2 and 2.4; MotivesAndAlgebraicCycles §0.4; SchemeAndStackFoundations §§2.11 and
5.10; ReductiveGroupsPartII §RG2.3.7; AlgebraicModuliForArithmeticGeometryPartII §2.12; WeilConjectures
§3.2.

**Checks.**

- `ℙ²`: the left side is `1`; `Br = 0`, `D₁` a line with `D₁² = 1`, `N_tors = 0` and `α = 1 − 1 + 0 = 0`,
  so the right side is `1`.
- Let `E`, `E′` be elliptic curves over `𝔽_q` with traces `a ≠ b`, so not isogenous, and
  `Y = E × E′`. Then `ρ = 2`, `N = ℤ²` with intersection matrix `((0, 1), (1, 0))`, of absolute
  determinant `1`, and `α(Y) = 0 − 1 + 2 = 1`. The hypothesis `(C_ℚ)(Y, ℓ)` holds: a product `α_iβ_j` of
  Frobenius eigenvalues of `E` and `E′` equal to `q` would force `β_j = ᾱ_i`, hence `b = a`, so `q` has
  multiplicity `2 = ρ` in `P_2(Y, T)` and §2.1 (b) applies. The four products of Frobenius eigenvalues
  give the left side `∏_(i,j)(1 − α_iβ_j/q) = q^(−4)·q²·Res(x² − ax + q, x² − bx + q) = q^(−4)·q²·q(a − b)² = (a − b)²/q`,
  so `#Br(Y) = (a − b)²`. With `q^α(Y)` in the numerator instead, `#Br(Y)` would be `(a − b)²/q²`, not an
  integer when `a − b = ±1`: the exponent belongs in the denominator.

### 2.4 The p-adic side: logarithmic Hodge–Witt and crystalline divisor classes

Let `Y` be smooth projective over `k = 𝔽_q`, `q = p^m`, of pure dimension `d`. Write `W = W(k)`,
`K₀ = W[1/p]`, `H^i_crys(Y) = H^i_crys(Y/W) ⊗_W K₀` with its `σ`-semilinear absolute Frobenius `F`, and
`W_nΩ^r_(Y,log)` for the logarithmic Hodge–Witt sheaves of CrystallineCohomology §CR.4.8 on the small
étale site of `Y`. Prove:

- (a) for `n ≥ 1` and all `i`, `r`, the groups `H^i(Y, W_nΩ^r_(Y,log))` are finite; there is a trace
  `H^(d+1)(Y, W_nΩ^d_(Y,log)) → ℤ/pⁿ`, the sum of the traces of the connected components of `Y` and an
  isomorphism when `Y` is connected; and cup product followed by the trace pairs
  `H^i(Y, W_nΩ^r_(Y,log))` and `H^(d+1−i)(Y, W_nΩ^(d−r)_(Y,log))` perfectly (MIL86, Corollary 1.12,
  p. 309, and Theorem 1.14 (a), p. 310, for a connected `Y` over its field of constants);
- (b) `dlog` gives isomorphisms `H^i_fppf(Y, μ_(pⁿ)) ≅ H^(i−1)(Y, W_nΩ¹_(Y,log))`, compatible with `n`,
  with the Kummer maps and with base change to `k̄`; so `H^i(Y, ℤ_p(1)) = lim_n H^i_fppf(Y, μ_(pⁿ))` is a
  finitely generated `ℤ_p`-module (MIL86, the notation after Corollary 1.12, p. 309);
- (c) over `k̄`, `H^i(Y_k̄, ℤ_p(1)) ⊗ ℚ_p` is the kernel of `F − p` on `H^i_crys(Y_k̄)`, and `F − p` is
  onto there (MIL86, Proposition 1.15, p. 310, with the step supplied in MIL88, §8, p. 100);
- (d) for `Y` geometrically connected the following are equivalent: `(C_ℚ)(Y, ℓ)` for one `ℓ ≠ p`; the
  multiplicity of `q` as an eigenvalue of `F^m` on `H²_crys(Y)` is `ρ(Y)`; the crystalline Chern class
  `Pic(Y) ⊗ ℚ_p → H²_crys(Y)^(F = p)` is onto. When they hold, `F^m` is semisimple on its generalized
  eigenspace for `q` (MOR19, Proposition 4.1, (i) ⇔ (iii) ⇔ (iv), and its proof).

Route. (a)–(c) are the source's: Milne's duality for the sheaves `W_nΩ^r_log` (MIL86, Theorem 1.11, by
induction on `n` from Theorem 1.4) and the degeneration of the slope spectral sequence after inverting `p`
(MIL86, proof of Proposition 1.15), on the de Rham–Witt theory of CrystallineCohomology §§CR.4.7 and
CR.4.8. In (a) every group splits as the direct sum over the connected components of `Y`; a connected `Y`
is smooth, projective and geometrically connected over its field of constants, and its étale cohomology
does not depend on the base field, so the source's case gives `ℤ/pⁿ` and a perfect pairing on each
component, and the sum of the component traces pairs the direct sums perfectly. In (b), `dlog` identifies
the étale sheaf `𝔾_m/(𝔾_m)^(pⁿ)` with `W_nΩ¹_log`, and the fppf Kummer sequence (SchemeAndStackFoundations
§2.11), with the comparison of fppf and étale cohomology of `𝔾_m` (SchemeAndStackFoundations §2.10), gives
the isomorphism; finite generation follows from (a) for `n = 1` by Nakayama's lemma for compact
`ℤ_p`-modules. For (d), the Katz–Messing theorem (PadicDifferentialEquationsAndRigidCohomology §RD.7.7)
makes `det(1 − T·F^m)` on `H²_crys(Y)` equal to `P_2(Y, T)`, and the crystalline realization
(MotivesAndAlgebraicCycles §2.9 (b), (c)) supplies Poincaré duality, cycle classes of divisors and of
one-cycles, fixed by `p^(−j)F` in degree `2j`, and intersection numbers, so the argument of §2.1 (b) runs
with `q^(−1)F^m` in place of Frob. On the `K₀`-subspace where `F^m = q`, `ψ = p^(−1)F` is a `σ`-semilinear
bijection with `ψ^m = 1`, so Galois descent along the cyclic extension `K₀/ℚ_p` makes that subspace the
`K₀`-span of the vectors with `F = p`.

*Needs:* §2.1; CrystallineCohomology §§CR.4.7 and CR.4.8; SchemeAndStackFoundations §§2.10 and 2.11;
PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9.

**Checks.**

- For `Y = ℙ¹_k`, `H²_crys(Y) = K₀·h` with `F(h) = p·h` for `h = c₁(O(1))`, so the vectors with `F = p`
  form the line of `h`, `F^m = q` there with multiplicity `1 = ρ(ℙ¹)`, and `H²(ℙ¹_k̄, ℤ_p(1)) = ℤ_p` by
  the fppf Kummer sequence, `Br(ℙ¹_k̄)` being zero. The untwisted condition `F = 1` has no nonzero
  solution in `H²_crys(ℙ¹)`, so a predicate written with it would fail for `ℙ¹`.
- For `Y = Spec k`, (b) with `i = 1` reads `k^×/(k^×)^(pⁿ) ≅ H⁰(Spec k, W_nΩ¹_log)`, and both sides are
  trivial: every element of the finite field `k` is a `p`-th power, and `Ω¹_k = 0`.
- For `Y = Spec k ⊔ Spec k`, `d = 0` and `n = 1`, `W_1Ω⁰_log` is the constant sheaf `ℤ/p` and
  `H¹(Y, ℤ/p) = H¹(k, ℤ/p)² = (ℤ/p)²`, so the top group is not `ℤ/p` for a disconnected `Y`. The trace is
  `(b₁, b₂) ↦ b₁ + b₂`, and `H⁰(Y, ℤ/p) = (ℤ/p)²` pairs with `H¹` by `a₁b₁ + a₂b₂`, which is perfect.

### Examples

`ℙ²`, `ℙ¹ × ℙ¹`, `E × E` and `E × E′` over `𝔽_q`; `ℙ²` over `𝔽_(q²)` viewed over `𝔽_q`; `ℙ¹` and
`Spec 𝔽_q` in flat and crystalline cohomology; `Spec 𝔽_q ⊔ Spec 𝔽_q` for the duality of logarithmic
Hodge–Witt cohomology.

### Dependencies

§2.1 uses §§1.1–1.3, MotivesAndAlgebraicCycles §§2.2 and 2.7, AlgebraicModuliForArithmeticGeometryPartII
§§1.2 and 2.12 and WeilConjectures §§1.4 and 3.2. §2.2 uses §§1.2, 1.3, 2.1 and 2.4,
SchemeAndStackFoundations §§2.11, 2.15 and 2.22, EtaleCohomologyFoundations §§F.3, F.4.2 and F.4.4 and
WeilConjectures §3.2. §2.3 uses §§1.2,
2.1, 2.2 and 2.4, MotivesAndAlgebraicCycles §0.4, SchemeAndStackFoundations §§2.11 and 5.10,
ReductiveGroupsPartII §RG2.3.7, AlgebraicModuliForArithmeticGeometryPartII §2.12 and WeilConjectures
§3.2. §2.4 uses §2.1, CrystallineCohomology §§CR.4.7 and CR.4.8, SchemeAndStackFoundations §§2.10 and
2.11, PadicDifferentialEquationsAndRigidCohomology §RD.7.7 and MotivesAndAlgebraicCycles §2.9.

## Layer 3: Divisor and one-cycle Tate classes in characteristic p

This layer passes from surfaces over finite fields to all smooth projective varieties over all fields
finitely generated over `𝔽_p`, and from divisors to one-cycles.

### 3.1 From surfaces to all varieties over a finite field

Let `k` be a finite field of characteristic `p` and `ℓ ≠ p`. Prove: if `(C_ℚ)(S, ℓ)` holds for every
surface `S` over every finite extension of `k`, then `(C_ℚ)(X, ℓ)` holds for every smooth projective
`X` over `k` (de Jong's theorem, as proved in MOR19, Theorem 4.3, with Lemma 4.2, Proposition 4.1 and
Corollary 1.5; the step from dimension `d + 1` to `d ≥ 3` as in KAH23, proof of Théorème 2; OAI26TCD,
Corollary 14.1, proof, pp. 74–75).

Route. By §1.3 take `X` geometrically connected of dimension `d`; dimensions `≤ 2` are the hypothesis and
§1.4. For `Z` smooth projective and geometrically connected over a finite extension `k′` of `k`, write
`μ(Z/k′)` for the multiplicity of `#k′` as an eigenvalue of Frobenius on untwisted `H²`, the same in
`ℓ`-adic and in crystalline cohomology (PadicDifferentialEquationsAndRigidCohomology §RD.7.7). By §§2.1
(b) and 2.4 (d), `(C_ℚ)(Z)` says `ρ(Z) = μ(Z/k′)`, and then the crystalline classes of divisors span the
generalized eigenspace. For `d = 3`, after a finite extension take a Lefschetz pencil of `X` in a high,
very ample multiple of an ample class (LefschetzPencilsAndVanishingCycles §§3.4 and 3.5), so that its
smooth members are ample surfaces to which crystalline weak Lefschetz applies (CrystallineCohomology
§CR.3.5). By Deligne's least common multiple theorem for the pencil (LefschetzPencilsAndVanishingCycles
§5.11, whose hypothesis is DeligneWeightsAndPurity §9.12), some smooth member `S`, defined over a further
extension `k″`, has `μ(S/k″) ≤ μ(X/k″)`. Restriction `H²(X) → H²(S)` is injective and
Frobenius-equivariant in both theories (EtaleCohomologyFoundations §F.7; CrystallineCohomology §CR.3.5),
so it identifies the two generalized eigenspaces. By the hypothesis on `S` these are spanned by
crystalline classes of divisors on `S`; each such class lifts to `H²_crys(X_k″)`, hence by Morrow's
lifting criterion (§3.5 (b)) is the restriction of the class of a rational divisor on `X_k″`. So
`ρ(X_k″) ≥ μ(X/k″)`, `(C_ℚ)(X_k″)` holds by §2.1 (b), and `(C_ℚ)(X)` follows by §1.3 (c). For `d ≥ 4`,
after a finite extension, as for `d = 3`, restriction to a smooth member `S` of a high, very ample
multiple of an ample class is an isomorphism on `H²` in both theories (EtaleCohomologyFoundations §F.7;
CrystallineCohomology §CR.3.5), and §3.5 (b) lifts the divisors of `S`; induct on `d`, and descend to `k`
by §1.3 (c) (KAH23, proof of Théorème 2).

*Needs:* §§1.2–1.4, 2.1, 2.4 and 3.5; LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and 5.11;
DeligneWeightsAndPurity §9.12; EtaleCohomologyFoundations §F.7; CrystallineCohomology §CR.3.5;
PadicDifferentialEquationsAndRigidCohomology §RD.7.7; MotivesAndAlgebraicCycles §2.9.

**Checks.**

- `X = ℙ³`: `HQ(X) = ℚ_ℓ` is spanned by a plane, and a smooth quadric section has `HQ = ℚ_ℓ²`, both
  classes of lines, of which the plane class restricts to their sum.

### 3.2 From finite fields to finitely generated fields

Let `p` be a prime and `ℓ ≠ p`. Prove: if `(C_ℚ)(X, ℓ)` holds for every smooth projective `X` over every
finite field of characteristic `p`, then

- (a) every smooth projective variety over every field `K` finitely generated over `𝔽_p` satisfies Tate
  in codimension one at `ℓ` (MotivesAndAlgebraicCycles §7.2); and
- (b) for every smooth `K`-variety `X`, not necessarily proper, `Pic(X) ⊗ ℚ_ℓ → H²(X_(K^s), ℚ_ℓ(1))^(G_K)`
  is onto.

Locators: AMB18, Corollaries 1.2.2 and 1.2.3; KAH23, Proposition 2, Lemme 3, Théorème 1 and its proof,
and Proposition 3 (arXiv v3 numbering).

Route: Kahn's. Extend the statement to smooth open varieties over the same field (KAH23, Théorème 1 and
its proof), one connected, hence integral, `X` at a time. By Nagata's theorem (EtaleCohomologyFoundations
§G.2) `X` is a dense open subscheme of a proper integral variety `X₀`, which need not be smooth or
projective. Over the perfect closure of the field, SchemeAndStackFoundations §4.19 alters `X₀` by a
regular projective variety, which is smooth there (SchemeAndStackFoundations §4.13), and the alteration
descends to a finite purely inseparable extension of the field (limits, SchemeAndStackFoundations §0.9).
That extension changes neither `Pic(X) ⊗ ℚ_ℓ` nor the Galois module `H²`; after it, and after replacing
`X₀` by its reduced base change, there is an alteration `π : X̃ → X₀` with `X̃` smooth and projective. It
is finite over a dense open subscheme of `X₀` (SchemeAndStackFoundations §4.16) and flat over a smaller
one (generic flatness, SchemeAndStackFoundations §4.12); let `U ⊆ X` be a dense open subscheme over which
`π` is finite and flat, of degree `d`. The statement then passes from the smooth projective `X̃` to its
open subscheme `π⁻¹(U)` (KAH23, Proposition 2 (b), which needs `X̃` projective); from `π⁻¹(U)` to `U`
(KAH23, Lemme 3), since pullback followed by the trace of the finite locally free `π⁻¹(U) → U`
(EtaleCohomologyFoundations §0.8) is multiplication by `d` and the trace carries the Kummer class of a
line bundle to that of its norm (SchemeAndStackFoundations §3.5), so that `d⁻¹` times the trace is a
Galois-equivariant retraction of pullback on `H²(−, ℚ_ℓ(1))` compatible with the Kummer classes; and from
the dense open `U` to `X` (KAH23, Proposition 2 (a)). The two steps between an open subscheme and the
whole use semi-purity for the cohomology with supports along a closed subset (EtaleCohomologyFoundations
§F.6, applied to a stratification by smooth pieces); after a further finite purely inseparable
extension of the field, which again changes neither side, the codimension-one components of the
complement are generically smooth, so that §F.6 applies to them (KAH23, end of the proof of
Proposition 2). For Proposition 2 (b) the steps also use the vanishing of the
Galois invariants of `H¹` of a smooth variety, whose weights are at least `1` (DeligneWeightsAndPurity
§7.12 (ii), at the closed points of a model of the field, DeligneWeightsAndPurity §8.3). Then spread a
smooth projective `K`-variety out to a smooth projective
family `𝒳 → S` over a smooth model `S` of `K` over its field of constants, and use the degeneration of
the Leray spectral sequence given by hard Lefschetz (DeligneWeightsAndPurity §9.6; KAH23, proof of
Proposition 3, step 3) to make `H²(𝒳, ℚ_ℓ(1))^G → H²(X, ℚ_ℓ(1))^(G_K)` onto. Hard Lefschetz is stated
over an algebraically closed field; it applies over `K^s` because `X_K̄ → X_(K^s)` is a universal
homeomorphism, so that the two have the same étale cohomology (EtaleCohomologyFoundations §F.0.4), and
`Gal(K^s/K) = Aut(K̄/K)`.

*Needs:* §1.2; MotivesAndAlgebraicCycles §7.2; SchemeAndStackFoundations §§0.9, 3.5, 4.12, 4.13, 4.16
and 4.19; EtaleCohomologyFoundations §§0.8, F.0.4, F.6 and G.2; DeligneWeightsAndPurity §§7.12, 8.3 and
9.6.

**Checks.**

- *The degree of the cover.* Let `q` be odd, `ℓ = 2` and `π : ℙ¹ → ℙ¹`, `[x : y] ↦ [x² : y²]`, finite and
  flat of degree `d = 2`. Pullback sends `cl(O(1))` to `cl(π^*O(1)) = cl(O(2))`, twice the generator of
  `H²(ℙ¹_k̄, ℤ_2(1)) = ℤ_2`, and the trace sends `cl(π^*O(1))` to `cl(Norm_π(π^*O(1))) = cl(O(1)^(⊗2))`, so
  pullback followed by the trace is multiplication by `2`, although the fibre over `[0 : 1]` has one
  geometric point. It is inverted by `d⁻¹ = 1/2` in `ℚ_2` and not in `ℤ_2`: the step from `π⁻¹(U)` to `U`
  holds with rational coefficients only.

### 3.3 Divisor Tate in characteristic p

Prove, for every prime `p`, given SurfaceTate(p):

- (a) every smooth projective variety over every field finitely generated over `𝔽_p` satisfies Tate in
  codimension one (MotivesAndAlgebraicCycles §7.2) at every `ℓ ≠ p`, and (b) of §3.2 holds for every
  smooth variety over such a field;
- (b) over a finite field `k` of characteristic `p`, for every smooth proper `X` over `k`, not necessarily
  projective, and every `ℓ ≠ p`, the `ℤ_ℓ`-span of the image of the Kummer class
  `cl_X : Pic X → H²(X_k̄, ℤ_ℓ(1))` is the Frob-fixed submodule of `H²(X_k̄, ℤ_ℓ(1))`. Here
  `H²(X_k̄, ℤ_ℓ(1))`, `cl_X` and the action of Frob are those of §1.1, whose definitions use of `X` only
  that it is a `k`-scheme: `cl_X` is the limit over `n` of the Kummer first Chern classes
  `Pic X → H²(X, μ_(ℓⁿ))` (EtaleCohomologyFoundations §0.9), followed by pullback along `X_k̄ → X`. For
  `X` projective the assertion is `(C_ℤ)(X, ℓ)`;
- (c) over a finite field `k` of characteristic `p`, for every smooth projective `X` over `k`, every
  `ℓ ≠ p` and every `n ≥ 1`, with `k_n` the extension of `k` of degree `n`: the generalized eigenspace
  `W_n` of `Frobⁿ` on `HQ(X)` for the eigenvalue `1` is the `Frobⁿ`-fixed subspace, it is the
  `ℚ_ℓ`-span of the classes of line bundles on `X_(k_n)`, and Frob acts semisimply on it. Consequently,
  for every root of unity `ζ ∈ ℚ̄_ℓ`, of order `n`, the generalized eigenspace of Frob on
  `ℚ_ℓ(ζ) ⊗ HQ(X)` for `ζ` is an eigenspace, and it lies in the `ℚ_ℓ(ζ)`-span of the classes of line
  bundles on `X_(k_n)`.

Locators: OAI26TCD, Main Theorem, p. 1, and Corollary 14.1, pp. 74–75 (for (b), its statement on p. 74,
for smooth proper varieties, and the Kummer argument at the end of its proof, p. 75; for (c), its
statement on p. 74 and the end of its proof, p. 75); CTS09, §2, Remarques 2.2, 3, p. 5, for the Kummer
argument; GEI21, Corollary 5.4, (1) ⇔ (2), pp. 21–22, for the equivalence of (a) over finite fields with
SurfaceTate(p).

Route: (a) is §3.1 for each finite field, then §3.2. (b) for `X` projective is (a) with §1.2 (c). For `X`
smooth and proper, the Kummer argument (CTS09, §2, Remarques 2.2, 3, written there for `X` projective,
uses only that `X` is smooth and proper) runs over `k` itself. Put `Γ = Gal(k̄/k)`,
`HZ = H²(X_k̄, ℤ_ℓ(1))` and `E = lim_n H²(X, μ_(ℓⁿ))`, the adic cohomology of `X` over `k`
(EtaleCohomologyFoundations §F.4.2). As `Γ ≅ Ẑ` has cohomological dimension one, the Hochschild–Serre
sequences (SchemeAndStackFoundations §2.15) at the finite levels, all finite, give in the limit an exact
sequence `0 → H¹(Γ, H¹(X_k̄, ℤ_ℓ(1))) → E → HZ^Γ → 0`. Its first term is the cokernel of `Frob − 1` on
`H¹(X_k̄, ℤ_ℓ(1))`, and it is finite: Frobenius on `H¹(X_k̄, ℚ_ℓ)` has eigenvalues of absolute value
`q^(1/2)`, `q = #k`, because `X` is proper and smooth (DeligneWeightsAndPurity §7.15 (ii)), so `1` is not an
eigenvalue of Frob on `H¹(X_k̄, ℚ_ℓ(1))`. Hence `E` is finitely generated, `HZ` being so
(EtaleCohomologyFoundations §F.4.4). The Kummer sequences on `X` (SchemeAndStackFoundations §2.11) make the
`ℤ_ℓ`-span `P` of the Kummer classes of `Pic X` in `E` the kernel of `E → T_ℓ H²(X, 𝔾_m)`: an element of
that kernel lies in `P + ℓⁿE` for every `n`, and the submodule `P` of the finitely generated `E` is
closed. So `E/P` is torsion-free. The image of `P` in `HZ^Γ` is the `ℤ_ℓ`-span `M` of `cl_X(Pic X)`, and
`HZ^Γ/M` is torsion by (a), which includes §3.2 (b) over the finite field `k`, since `ℚ_ℓ ⊗ HZ^Γ` is the
`Γ`-invariant part of `H²(X_k̄, ℚ_ℓ(1))`. So `E/P` is torsion modulo the image of a finite group, hence
torsion, hence zero, and `M = HZ^Γ`. Frob-fixed and `Γ`-invariant vectors agree
(EtaleCohomologyFoundations §F.4.6). (c): `HQ(X_(k_n)) = HQ(X)`
with Frobenius `F^n`, where `F` is Frob over `k`, and `(C_ℚ)(X_(k_n), ℓ)` holds by (a) over the finite
field `k_n` and §1.2 (a). So §2.1 (b) over `k_n` makes `W_n` equal to the `F^n`-fixed space, spanned
by classes of line bundles on `X_(k_n)`, and `F^n = 1` on `W_n`. `F` commutes with `F^n`, so it preserves
`W_n`, and it satisfies there `T^n − 1`, whose roots are distinct in characteristic zero; so `F` is
semisimple on `W_n`, and on `ℚ_ℓ(ζ) ⊗ W_n`, over which `T^n − 1` splits, it is diagonalizable. For `ζ` of
order `n`, `T − ζ` divides `T^n − 1` in `ℚ_ℓ(ζ)[T]`, so a vector killed by a power of `F − ζ` is killed
by a power of `F^n − 1`, and lies in the generalized `1`-eigenspace of `F^n` on `ℚ_ℓ(ζ) ⊗ HQ(X)`, which is
`ℚ_ℓ(ζ) ⊗ W_n`, the kernel of a power of `F^n − 1` being compatible with extension of scalars. There `F`
is diagonalizable, so that generalized eigenspace is the `ζ`-eigenspace.

*Needs:* §§1.2, 2.1, 3.1 and 3.2; EtaleCohomologyFoundations §§0.9, F.4.2, F.4.4 and F.4.6;
SchemeAndStackFoundations §§2.11 and 2.15; DeligneWeightsAndPurity §7.15.

**Checks.**

- Over a finite field, the surfaces case of (a) is SurfaceTate(p) itself, so (a) over finite fields is
  equivalent to SurfaceTate(p).
- For an Enriques surface at `ℓ = 2`, (b) includes the torsion class of `ω_X` (§1.2, Checks).
- *Why the route of (b) needs properness.* For the smooth affine `X = 𝔾_m` over `k = 𝔽_q`,
  `H¹(X_k̄, ℤ_ℓ(1)) = ℤ_ℓ` is spanned by the Kummer class of the coordinate `t`, which is defined over `k`,
  so Frob acts trivially (on untwisted `H¹` with eigenvalue `q`, weight two), and the first term of the
  Hochschild–Serre sequence is `ℤ_ℓ`, not finite. As `HZ = 0`, `E = ℤ_ℓ`, while `Pic X = 0` gives `P = 0`:
  `E/P = ℤ_ℓ` is torsion-free and not zero, matching `T_ℓ Br(𝔾_(m,k)) = ℤ_ℓ`. The equality asserted in (b)
  holds for `𝔾_m` too, both sides being zero, but the step `E/P = 0` fails: it needs the weight of `H¹` of
  a proper smooth variety, and the bound "weights at least `1`" for smooth varieties
  (DeligneWeightsAndPurity §7.12) does not exclude the eigenvalue `q`.
- *Other roots of unity.* Let `X ⊂ ℙ³` be a smooth quadric surface over `𝔽_q` whose two rulings are
  swapped by Frobenius (it exists over every `𝔽_q`: the restriction of scalars of `ℙ¹` from `𝔽_(q²)`).
  On `HQ(X) = ℚ_ℓ²`, with the ruling classes as basis, `F = [[0, 1], [1, 0]]`, with eigenvalues `1` and
  `−1` and eigenvectors `(1, 1)` and `(1, −1)`, and `F² = 1`. So (c) at `n = 2` and `ζ = −1` is not the
  statement of §2.1 (b) at the eigenvalue `1`. The `−1`-eigenvector is the class of a line bundle on
  `X_(𝔽_(q²))` but not in `ℚ_ℓ·cl_X(Pic X) = ℚ_ℓ·(1, 1)`, so the span in (c) cannot be taken over `k`
  itself.
- *A root of unity outside `ℚ_ℓ`.* Let `X` be the restriction of scalars of `ℙ¹` from `𝔽_(q³)` to `𝔽_q`
  with `q` odd, a smooth projective geometrically connected threefold with `X_k̄ ≅ ℙ¹ × ℙ¹ × ℙ¹`, and
  `ℓ = 2`. With the classes `h₁, h₂, h₃` of `O(1)` pulled back from the three factors as basis,
  `HQ(X) = ℚ_2³`, and the factors can be numbered so that Frob carries `h₁` to `h₂`, `h₂` to `h₃` and
  `h₃` to `h₁`; its characteristic polynomial is `T³ − 1 = (T − 1)(T² + T + 1)`, and `T² + T + 1` is
  irreducible modulo `2`, hence over `ℚ_2`. For a primitive cube root of unity `ω`, no nonzero vector of
  `ℚ_2³` is a generalized `ω`-eigenvector, and over `ℚ_2(ω)` the `ω`-eigenline is spanned by
  `h₁ + ω²h₂ + ωh₃`, which is not in `ℚ_2³`. Here `W_3 = ℚ_2³`, `F³ = 1`, and `h₁, h₂, h₃` are classes of
  line bundles on `X_(𝔽_(q³)) ≅ ℙ¹ × ℙ¹ × ℙ¹`, so the eigenline lies in their `ℚ_2(ω)`-span, as (c)
  says. A form of (c) that takes the `ω`-eigenspace inside `HQ(X)` itself asserts nothing about the
  plane on which Frob has the eigenvalues `ω` and `ω²`, and one that puts that eigenspace in a `ℚ_2`-span
  is false.

### 3.4 One-cycles

Prove, for every prime `p`, given SurfaceTate(p): for every smooth projective `X` of pure dimension
`e ≥ 2` over a field `K` finitely generated over `𝔽_p` and every `ℓ ≠ p`, the classes of
one-dimensional cycles span `H^(2e−2)(X_(K^s), ℚ_ℓ(e − 1))^(G_K)` over `ℚ_ℓ` (MIL86, Remark 8.7, p. 348,
over finite fields; GEI21, Corollary 5.4, (1) ⇔ (3), over finite fields; OAI26TCD, Corollary 14.1, p. 74).

Route. Choose an ample line bundle `L` on `X` over `K` with class `η`. Hard Lefschetz
(DeligneWeightsAndPurity §9.6), applied over `K̄` and carried to `K^s` through the universal
homeomorphism `X_K̄ → X_(K^s)` (EtaleCohomologyFoundations §F.0.4), with `Gal(K^s/K) = Aut(K̄/K)`, makes
`η^(e−2) ∪ − : H²(1) → H^(2e−2)(e − 1)` a `G_K`-equivariant isomorphism. It sends `cl(D)` to the class of
`D·L^(e−2)`, so §3.3 (a) gives the one-cycle statement.

*Needs:* §3.3; DeligneWeightsAndPurity §9.6; EtaleCohomologyFoundations §F.0.4; MotivesAndAlgebraicCycles
§2.7.

**Checks.**

- For `e = 2` the statement is §3.3 (a).
- For `X = ℙ³`, `H⁴(ℙ³, ℚ_ℓ(2)) = ℚ_ℓ` is spanned by a line, the image of a plane under `η`.
- *Pure dimension.* `X = ℙ² ⊔ ℙ¹` over a finite field has dimension `2`, and Frob fixes all of
  `H²(X_k̄, ℚ_ℓ(1)) = ℚ_ℓ ⊕ ℚ_ℓ`, spanned by the class of a line in `ℙ²` and that of a point of `ℙ¹`.
  A curve in `ℙ²` has its class in the first summand, and the one-dimensional cycle `ℙ¹` has its class
  in `H⁰`, so one-cycles give only `ℚ_ℓ ⊕ 0` in degree `2 dim X − 2 = 2`: the statement needs pure
  dimension. On `ℙ² ⊔ ℙ²`, of pure dimension `2`, the two line classes span `ℚ_ℓ²`.

### 3.5 Morrow's variational theorem for divisors and the lifting criterion

Let `k` be a perfect field of characteristic `p`, `W = W(k)`, and write `H²_crys(−)` for
`H²_crys(−/W) ⊗_W W[1/p]`, with its absolute Frobenius `F`. Prove:

- (a) let `f : 𝒳 → S` be a smooth projective morphism of smooth `k`-varieties, `s ∈ S` a closed point and
  `L ∈ Pic(𝒳_s) ⊗ ℚ`. Then `c₁(L) = c₁(L̃)|_(𝒳_s)` for some `L̃ ∈ Pic(𝒳) ⊗ ℚ` iff `c₁(L)` is the
  restriction of a class of `H²_crys(𝒳)`, iff it is the restriction of a class `x` with `F(x) = p·x`
  (MOR19, Theorem 1.4, which is its Theorem 0.2);
- (b) let `X` be smooth projective over `k`, `Y ⊂ X` a smooth divisor with `O_X(Y)` ample and
  `L ∈ Pic(Y) ⊗ ℚ`. Then `c₁(L) = c₁(L̃)|_Y` for some `L̃ ∈ Pic(X) ⊗ ℚ` iff `c₁(L)` lifts to
  `H²_crys(X)`, iff it lifts to a class `x` with `F(x) = p·x` (MOR19, Corollary 1.5);
- (c) the pencil case: the three conditions of (b) are equivalent, for `X` smooth projective over `k`,
  a smooth divisor `Y ⊂ X` with no positivity asked and every `L ∈ Pic(Y) ⊗ ℚ`, whenever `O_X(Y)` has a
  global section `s′` whose restriction to `Y` vanishes identically on no connected component of `Y`
  and has a smooth zero scheme `Z ⊂ Y`, possibly empty, such that, if `dim Y ≥ 2`, `Z` meets each
  connected component of `Y` in a connected set or not at all. Such an `s′` exists when `k` is
  infinite and `O_X(Y)` is very ample.

Route. (a) is the source's. The two cohomological conditions agree by the crystalline form of Deligne's
fixed-part theorem (MOR19, Theorem 2.6). A line bundle is first produced over the completed strict local
ring of `S` at `s` (MOR19, Corollary 3.4, proved there with topological cyclic homology) and then
descended by Néron–Popescu approximation (SchemeAndStackFoundations §0.15), a section of a smooth algebra
over the strictly henselian local ring (SchemeAndStackFoundations §0.14), an étale neighbourhood of `s`,
the strict local ring being the limit of the étale neighbourhoods (SchemeAndStackFoundations §0.12), and
an alteration of the base (SchemeAndStackFoundations §4.19).

In (b) and (c) only "lifts to `H²_crys(X)`" implies the existence of `L̃` needs proof, and all three
conditions split over the connected components of `X`; so take `X` connected, and of dimension at least
two, as `H²_crys(Y) = 0` when `Y` is finite.

(c) The section `s_Y` with zero scheme `Y` and `s′` span a pencil with base locus `Z`. Let `π : X′ → X`
be the blow-up along `Z` and `f : X′ → ℙ¹` the morphism of the pencil; the strict transform of `Y` is
the fibre `f⁻¹(0) ≅ Y`, so `f` is smooth over an open `V ∋ 0`. Apply (a) to `f⁻¹(V) → V` and extend
the resulting class to `L″ ∈ Pic(X′) ⊗ ℚ`. By the blow-up formula (SchemeAndStackFoundations §§5.1 and
5.7), `L″ = π^*M + Σ_i a_i·O(E_i)` with `M ∈ Pic(X) ⊗ ℚ`, `a_i ∈ ℚ` and one exceptional divisor `E_i`
over each connected component `Z_i` of `Z`, and `O(E_i)` restricts on `Y` to `O_Y(Z_i)`. It remains to
write each `c₁(O_Y(Z_i))` as the restriction of a class of `Pic(X) ⊗ ℚ`. Let `Y_j` be the connected
component of `Y` that contains `Z_i`. The bundle `O_X(Y_j)` restricts to `O_(Y_j)(Z ∩ Y_j)` on `Y_j`,
through `s′`, and trivially to the other components of `Y`. If `dim Y ≥ 2`, `Z_i = Z ∩ Y_j`, so
`O_Y(Z_i) = O_X(Y_j)|_Y`. If `dim Y = 1`, `Z_i` is a closed point, and on the connected curve `Y_j` the
class `c₁` of a line bundle is fixed by its degree (MotivesAndAlgebraicCycles §2.9 (b) and its curve
statements, after the base change of CrystallineCohomology §CR.3.2), so
`c₁(O_Y(Z_i)) = (deg Z_i / deg(Z ∩ Y_j))·c₁(O_X(Y_j)|_Y)`, degrees over `k`. Correcting `M` by these
multiples of the `O_X(Y_j)` gives `L̃`. When `k` is infinite and `O_X(Y)` is very ample, Bertini's
theorem for `Y` in the embedding by `|O_X(Y)|` (SchemeAndStackFoundations §4.13) gives `s′` with `Z`
smooth of codimension one in `Y`. Each `Z ∩ Y_j` is then a smooth hyperplane section of `Y_j`;
when `dim Y_j ≥ 2` it is connected, since over `k̄` weak Lefschetz in degree zero
(EtaleCohomologyFoundations §F.7) matches its connected components with those of `Y_j`.

(b) Fix `n ≥ 2` prime to `p` with `O_X(nY)` very ample. Bertini's theorem over `k̄`
(SchemeAndStackFoundations §4.13) gives a member `B` of `|O_X(nY)|` with `B` and `B ∩ Y` smooth and
`B ∩ Y` of codimension one in `Y`; `B` is defined over a finite Galois extension `k′` of `k`, taken to
contain `μ_n`, and the route works over `k′` (descent below). Let `φ : X̃ → X` be the cyclic cover
`w^n = s_B` inside the total space of `O_X(Y)`, `w` the tautological coordinate. As `n` is prime to `p`
and `B` is smooth, `X̃` is smooth and projective, `φ` is finite and flat of degree `n`, and
`G = μ_n(k′)` acts on `X̃` over `X` with quotient `X`. The divisor `Ỹ = φ⁻¹(Y)` is the cyclic cover of `Y` branched along `B ∩ Y`, hence smooth, and the
section `w` of `φ^*O_X(Y) = O_X̃(Ỹ)` vanishes on a copy of `B` meeting `Ỹ` in a copy of `B ∩ Y`. For each
connected component `Y_j` of `Y`, `B ∩ Y_j` is not empty, `O_X(nY)` being ample, so `φ⁻¹(Y_j)`, totally
ramified over it, is connected; when `dim Y_j ≥ 2`, `B ∩ Y_j` is a smooth hyperplane section of `Y_j`,
connected as in (c). So (c) applies to `Ỹ ⊂ X̃` with `s′ = w`: with `φ_Y : Ỹ → Y` and `x` a lift of
`c₁(L)`, `φ^*x` lifts `c₁(φ_Y^*L)`, and (c) gives `M̃ ∈ Pic(X̃) ⊗ ℚ` with `c₁(M̃)|_Ỹ = φ_Y^*c₁(L)`. Put
`M = n⁻¹·Norm_φ(M̃)`, the norm of SchemeAndStackFoundations §3.5. Writing `M̃` as the class of a
`ℚ`-divisor `D̃` (SchemeAndStackFoundations §5.1), `Norm_φ(M̃) = O(φ_*D̃)` by `sectionNorm`, and
`φ^*φ_*D̃ = Σ_(g∈G) g^*D̃`, since `G` permutes transitively the prime divisors of `X̃` over each prime
divisor of `X`; so `φ^*M = n⁻¹·Σ_g g^*M̃`. As `Ỹ` is `G`-stable and `φ_Y ∘ g = φ_Y`, this gives
`φ_Y^*(c₁(M)|_Y) = φ_Y^*c₁(L)`. Finally `φ_Y^*` is injective on `H²_crys(Y)`: after base change to `k̄`
(CrystallineCohomology §CR.3.2), `φ_(Y*)φ_Y^*` is multiplication by `n`, by the projection formula of the
Gysin maps and `φ_(Y*)(1) = cl(φ_(Y*)[Ỹ]) = n` (MotivesAndAlgebraicCycles §2.9 (b′)). So `L̃ = M` serves
over `k′`.

MOR19 proves Corollary 1.5 by placing `Y` in a pencil inside `|O_X(Y)|` (p. 8), which an ample `Y` need
not have, and writes the Picard group of the blow-up with a single exceptional divisor (p. 9), which
holds only when the base locus meets each connected component of `Y` in a connected set; routes (b) and
(c) replace both steps. When `k′ ≠ k` the routes give `L̃′` on `X_(k′)`, and `L̃ = [k′:k]⁻¹·Norm(L̃′)`, the
norm along `X_(k′) → X` (SchemeAndStackFoundations §3.5), serves over `k`: its pullback to `X_(k′)` is
`[k′:k]⁻¹` times the sum of the Galois conjugates of `L̃′`, the `c₁` of each conjugate restricts on
`Y_(k′)` to the pullback of `c₁(L)`, `L` being defined over `k`, and pullback to `k′` is injective on
rational crystalline cohomology (CrystallineCohomology §CR.3.2).

*Needs:* MotivesAndAlgebraicCycles §2.9; CrystallineCohomology §§CR.3.2, CR.3.3 and CR.3.4;
EtaleCohomologyFoundations §F.7; SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13, 4.19, 5.1 and
5.7.

**Checks.**

- For `X = ℙ²` and a line `Y`, `H²_crys(Y)` is the line spanned by `c₁(O_Y(1))`, the restriction of
  `c₁(O(1))`; so every `L ∈ Pic(Y) ⊗ ℚ` is the restriction of a rational multiple of `O(1)`, and the
  three conditions of (b) hold together.
- Over `𝔽₅`, the conics `Y = V(x² + y² − 2z²)` and `Y′ = V(x² + 2y² − 3z²)` of `ℙ²` are smooth and meet
  transversally in the four rational points `(±1, ±1, 1)`. The blow-up `X′` of `ℙ²` at them has
  `Pic(X′) = ℤH ⊕ ℤE₁ ⊕ ⋯ ⊕ ℤE₄`, of rank `5`, not `2`: one exceptional divisor per point. On `Y ≅ ℙ¹`,
  `O(E_i)` restricts to a point of degree `1` and `O(Y)` to `O_Y(Z)` of degree `4`, so
  `c₁(O(E_i)|_Y) = c₁(O(Y)|_Y)/4`, the ratio of (c).
- For the Jacobian `A` of a non-hyperelliptic curve `C` of genus `3` over `k` with a rational point
  `P`, the theta divisor `Θ`, the image of `C^(2)` under `D ↦ D − 2P`, is isomorphic to `C^(2)` (the
  curve has no `g¹₂`), so it is a smooth ample surface, and `h⁰(O_A(Θ)) = 1`, so
  `|O_A(Θ)|` contains no pencil and (c) does not apply to `Θ ⊂ A`. (b) does, through `O_A(nΘ)` very ample
  for `n ≥ 3` (Lefschetz), with `n = 3`, or `n = 4` when `p = 3`.

### Examples

`ℙ³` with a smooth quadric section; the squaring map of `ℙ¹` at `ℓ = 2` for the degree of a finite flat
cover; an Enriques surface at `ℓ = 2`; `𝔾_m` for the role of properness in the Kummer argument; a line in
`ℙ²` for the lifting criterion; two conics through four points of `ℙ²` for the exceptional divisors of a
pencil; the theta divisor of a Jacobian of genus `3`, an ample divisor in no pencil.

### Dependencies

§3.1 uses §§1.2–1.4, 2.1, 2.4 and 3.5, LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and 5.11,
DeligneWeightsAndPurity §9.12, EtaleCohomologyFoundations §F.7, CrystallineCohomology §CR.3.5,
PadicDifferentialEquationsAndRigidCohomology §RD.7.7 and MotivesAndAlgebraicCycles §2.9. §3.2 uses §1.2,
MotivesAndAlgebraicCycles §7.2, SchemeAndStackFoundations §§0.9, 3.5, 4.12, 4.13, 4.16 and 4.19,
EtaleCohomologyFoundations §§0.8, F.0.4, F.6 and G.2 and DeligneWeightsAndPurity §§7.12, 8.3 and 9.6. §3.3
uses §§1.2, 2.1, 3.1 and 3.2, EtaleCohomologyFoundations §§0.9, F.4.2, F.4.4 and F.4.6,
SchemeAndStackFoundations §§2.11 and 2.15 and DeligneWeightsAndPurity §7.15. §3.4 uses §3.3,
DeligneWeightsAndPurity §9.6, EtaleCohomologyFoundations §F.0.4 and MotivesAndAlgebraicCycles §2.7. §3.5
uses MotivesAndAlgebraicCycles §2.9, CrystallineCohomology §§CR.3.2, CR.3.3 and CR.3.4,
EtaleCohomologyFoundations §F.7 and SchemeAndStackFoundations §§0.12, 0.14, 0.15, 3.5, 4.13, 4.19, 5.1
and 5.7.

## Layer 4: Abelian varieties over global function fields

This layer builds the objects of the Birch–Swinnerton-Dyer formula over a global function field `K`
with all places and all Euler factors. Throughout, `K = 𝔽_q(B)` as in the Conventions and `A` is an
abelian variety over `K` (Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`) of dimension `g`.

### 4.1 Points, duals and Néron models

Let `A(L)` be the group of `L`-points of `A` for a field `L` over `K` (HeightsRationalPointsAndObstructions
§1.0a), `A^∨` the dual abelian variety with its Poincaré bundle (JacobianChallenge §E.3), and `𝒜 → B`
the Néron model of `A` (NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9). Make `A(K^s)` a
discrete `G_K`-module.

- `G_K` acts on `A(K^s)` through its action on `Spec K^s`, every point is fixed by an open subgroup,
  and `A(K^s)^(G_K) = A(K)`.
- A homomorphism `A → A′` induces a `G_K`-equivariant homomorphism `A(K^s) → A′(K^s)`.
- The same holds over each `K_v` for `A(K_v^s)`, and `A(K^s) → A(K_v^s)` is `G_(K_v)`-equivariant.

*Needs:* HeightsRationalPointsAndObstructions §1.0a; JacobianChallenge §§E.3 and E.4;
NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`,
`TauCeti.Place`, `TauCeti.Place.Completion`.

### 4.2 The Tate–Shafarevich group

Define `Ш(A/K)` as the kernel of `H¹(G_K, A(K^s)) → ∏_v H¹(G_(K_v), A(K^s))` over all places `v`, in
continuous cohomology of the discrete module. This is Mathlib's `ContinuousCohomology.tateShafarevich`
in degree one for the family of completions. Prove:

- `Ш(A/K)` does not depend on the chosen embeddings `K^s → K_v^s`;
- a homomorphism `A → A′` induces `Ш(A/K) → Ш(A′/K)`, functorially, and `Ш(A × A′) = Ш(A) ⊕ Ш(A′)`;
- `H¹(G_K, A(K^s))` is torsion: a class split by a finite separable extension of degree `m` is killed by
  `m`;
- `Ш(A/K)` is the kernel of `H¹(K, A) → ∏_v H¹(K_v, A)` with `H¹(K_v, A) = H¹(G_(K_v), A(K_v^s))`, because
  the henselization and the completion at `v` give the same local condition (OAI26TCD, Proposition 13.2,
  proof, p. 63); and for `A` smooth this Galois cohomology is étale and fppf `H¹`, so the `p`-primary
  part is included.

Route for the last bullet. The subgroup `G_(K_v)` of `G_K` is the absolute Galois group of the
henselization `K_v^h` of `K` at `v`, the fraction field of the henselization of the local ring of `B`
at `v`, whose separable closure is `K^s`; so the defining condition is triviality over `K_v^h`, and it
suffices that a torsor under `A` over `K_v^h` with a `K_v`-point has a `K_v^h`-point. The map from the
henselization of the local ring of `B` at `v` to its completion is regular (SchemeAndStackFoundations
§0.31, for the coordinate ring `R` of an affine neighbourhood of `v`, of finite type over `𝔽_q`, and its
maximal ideal at `v`, the henselization of that pair being the henselization of the local ring by the
recognition of henselizations in SchemeAndStackFoundations §0.13), so the completion is a filtered
colimit of smooth algebras over the henselization (SchemeAndStackFoundations §0.15); a `K_v`-point of
the torsor, which is of finite type, factors through one of these algebras with the uniformizer
inverted, and that algebra has a section over the henselization by henselian smooth lifting
(SchemeAndStackFoundations §0.14), which gives a `K_v^h`-point. Étale and fppf `H¹` of `Spec K` agree with Galois cohomology for the smooth group
`A` (SchemeAndStackFoundations §§2.10 and 2.15).

*Needs:* §4.1; SchemeAndStackFoundations §§0.13, 0.14, 0.15, 0.31, 2.10 and 2.15; Mathlib
`ContinuousCohomology.tateShafarevich`.

**Checks.**

- `A = 0` gives `Ш = 0`.
- For a constant elliptic curve `E₀ ×_(𝔽_q) K` over `K = 𝔽_q(t)`, §5.1 identifies `Ш` with
  `Br(E₀ × ℙ¹) = Br(E₀) = 0`, in agreement with the value `#Ш = 1` forced by the formula of §4.5.

### 4.3 The L-function with all Euler factors

For a place `v` let `P_v(T)` be the local Euler factor of `A ⊗_K K_v` of ArithmeticGaloisRepresentations
§6.3, `det(1 − T·Φ_v)` on the inertia invariants of `H¹_ℓ = V_ℓ(A)^∨` with geometric Frobenius `Φ_v`,
for any `ℓ ≠ p`. Define `L(A, s) = ∏_v P_v(q_v^(−s))^(−1)`. Prove:

- (a) `P_v ∈ ℤ[T]`, `P_v(0) = 1`, `P_v` does not depend on `ℓ`, and its reciprocal roots have absolute
  value `1` or `q_v^(1/2)` (NeronModelsAndSemistableAbelianVarieties §5.6); `deg P_v ≤ 2g`, with
  equality iff inertia acts trivially on `H¹_ℓ` (ArithmeticGaloisRepresentations §6.3);
- (b) the product converges absolutely and locally uniformly on `Re s > 3/2`;
- (c) there are polynomials `N, D ∈ ℚ[T]` with constant term `1` such that `L(A, s) = N(q^(−s))/D(q^(−s))`
  on `Re s > 3/2`; so `L(A, s)` extends to a meromorphic function on `ℂ`, and `ord_(s=1) L(A, s)` is
  its order there (Mathlib `meromorphicOrderAt`).

Route for (c): with `j : U → B` the inclusion of the locus of good reduction and `V` the lisse sheaf
`H¹_ℓ` on `U`, `P_v(T)^(−1)` is the local factor of `j_*V` at `v`, whose stalk is the inertia invariants.
The rational trace formula for all powers of Frobenius (InverseGaloisAndArithmeticFundamentalGroups
§IG.0.T3), with the identity between the traces of the powers of an endomorphism and its characteristic
power series (DeligneWeightsAndPurity §0.10 (ii), used in the same way in WeilConjectures §1.4), writes
`L(A, s)` as `∏_i det(1 − Frob·q^(−s) | Hⁱ_c(B_k̄, j_*V))^((−1)^(i+1))`, with finite-dimensional groups
(EtaleCohomologyFoundations §F.4.5). Locators: OAI26TCD, §1.2, p. 2; GS20, §§2 and 4.

*Needs:* §4.1; ArithmeticGaloisRepresentations §6.3; NeronModelsAndSemistableAbelianVarieties §5.6;
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; DeligneWeightsAndPurity §0.10;
EtaleCohomologyFoundations §F.4.5.

**Checks.**

- `A = 0` gives `L = 1`.
- Let `E₀` be an elliptic curve over `𝔽_q` with Frobenius eigenvalues `α, ᾱ` and `N₀ = #E₀(𝔽_q) =
  (1 − α)(1 − ᾱ)`, and `A = E₀ ⊗ 𝔽_q(t)`. At a place of degree `d`, `P_v = (1 − α^d T)(1 − ᾱ^d T)`, so
  `L(A, s) = Z(ℙ¹, αq^(−s))·Z(ℙ¹, ᾱq^(−s))` with `Z(ℙ¹, T) = 1/((1 − T)(1 − qT))`, and
  `L(A, 1) = 1/((1 − α/q)(1 − ᾱ/q)(1 − α)(1 − ᾱ)) = q/N₀²`. For `q = 2` and trace `1`: `N₀ = 2` and
  `L(A, 1) = 1/2`.
- A split multiplicative place has `P_v = 1 − T`. Arithmetic Frobenius on the homological invariants
  would give `1 − qT` (NeronModelsAndSemistableAbelianVarieties §5.6, Checks).

### 4.4 Heights, the regulator and finite generation

Prove:

- (a) `A(K)` is finitely generated: `A(K)` modulo the image of the trace points `Tr(A)(𝔽_q)` is finitely
  generated (HeightsRationalPointsAndObstructions §1.10), and `Tr(A)(𝔽_q)` is finite.
- (b) Define the Néron–Tate pairing `⟨ , ⟩ : A(K) × A^∨(K) → ℝ` through the Poincaré bundle, with natural
  logarithms and weight `log q_v` at `v`. It is `log q` times the pairing of
  HeightsRationalPointsAndObstructions §0.21 for the polarized function field of
  HeightsRationalPointsAndObstructions §0.10, whose
  weights are `deg v`, so that `⟨P, φ_L(P′)⟩ = (log q)·b_L(P, P′)` for a symmetric ample `L`. It is
  bilinear and vanishes on torsion.
- (c) `⟨ , ⟩` is nondegenerate modulo torsion (HeightsRationalPointsAndObstructions §1.11, the trace
  points being finite), and `rank A(K) = rank A^∨(K)`.
- (d) Define `Reg(A/K)` as the absolute value of `det(⟨P_i, Q_j⟩)` for bases `(P_i)` of `A(K)/tors` and
  `(Q_j)` of `A^∨(K)/tors`, equal to `1` in rank zero. Then `Reg(A/K) ≠ 0`, and it does not depend on
  the bases.

*Needs:* §4.1; HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; JacobianChallenge
§E.3.

**Checks.**

- Rank zero gives `Reg = 1`.
- For an elliptic curve with the principal polarization, `⟨P, φ(P)⟩ = (log q)·b(P, P)`, and
  HeightsRationalPointsAndObstructions §0.21 has `b(P, P) = 2ĥ_(O)(P)`, the canonical height there. With
  HeightsRationalPointsAndObstructions' normalization the regulator is divided by `(log q)^r`, which is
  the factor between `(s − 1)^r` and `(1 − q^(1−s))^r` at `s = 1` (§4.5, GS20 form).

### 4.5 Tamagawa numbers, the Lie Euler characteristic and the Birch–Swinnerton-Dyer predicate

Let `c_v` be the number of `κ(v)`-rational points of the component group of the fibre of `𝒜` at `v`
(NeronModelsAndSemistableAbelianVarieties §2.2), and `Lie 𝒜` the Lie algebra of `𝒜`: the `O_B`-dual of
`ω_𝒜 = e^*Ω¹_(𝒜/B)`, the pullback of the relative differentials along the zero section `e`, a locally
free sheaf of rank `g` on `B` (NeronModelsAndSemistableAbelianVarieties §1.11). Its Euler characteristic
is `χ(B, Lie 𝒜) = dim H⁰(B, Lie 𝒜) − dim H¹(B, Lie 𝒜)`, dimensions over `𝔽_q` (SchemeAndStackFoundations
§2.6). Prove that `c_v ≥ 1` for every `v` and `c_v = 1` at every place of good reduction.

Define BSD(A) to say: `Ш(A/K)` is finite; `ord_(s=1) L(A, s) = r`, where `r = rank A(K)`; and

    lim_(s→1) L(A, s)/(s − 1)^r  =  #Ш(A/K) · Reg(A/K) · q^χ(B, Lie 𝒜) · ∏_v c_v / ( #A(K)_tors · #A^∨(K)_tors ).

Prove that the formula is equivalent to the form with `(1 − q^(1−s))^r` on the left and the regulator
of HeightsRationalPointsAndObstructions' normalization on the right (GS20, Corollary 4.5). Locators:
OAI26TCD, §1.2 and formula (1.1), p. 2; GS20, Conjecture 2.1, Proposition 4.4 and Corollary 4.5; TAT66,
§1.

*Needs:* §§4.1–4.4; NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11 and 2.2;
SchemeAndStackFoundations §2.6.

**Checks.**

- `A = 0`: `Ш = 0`, `r = 0`, `Reg = 1`, `Lie 𝒜 = 0` so `χ = 0`, every `c_v = 1`, `L = 1`: both sides are `1`.
- For `A = E₀ ⊗ 𝔽_q(t)` of §4.3: `A(K) = E₀(𝔽_q)` (a map `ℙ¹ → E₀` is constant), so `r = 0`, `Reg = 1` and
  both torsion orders are `N₀`; the Néron model is `E₀ × ℙ¹`, `Lie 𝒜 = O_(ℙ¹)`, `χ = 1` and `c_v = 1`. The
  formula reads `q/N₀² = #Ш·q/N₀²`, so `#Ш = 1`, as §4.2 found. With `q^(−χ)` the formula would force
  `#Ш = q²`, which is false.

### Examples

The zero abelian variety; a constant elliptic curve over `𝔽_q(t)`.

### Dependencies

§4.1 uses HeightsRationalPointsAndObstructions §1.0a, JacobianChallenge §§E.3 and E.4,
NeronModelsAndSemistableAbelianVarieties §§1.1 and 1.9 and Tau Ceti's abelian varieties, places and
completions. §4.2 uses §4.1, SchemeAndStackFoundations §§0.13, 0.14, 0.15, 0.31, 2.10 and 2.15 and Mathlib's
Tate–Shafarevich group. §4.3 uses §4.1,
ArithmeticGaloisRepresentations §6.3, NeronModelsAndSemistableAbelianVarieties §5.6,
InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3, DeligneWeightsAndPurity §0.10 and
EtaleCohomologyFoundations §F.4.5. §4.4 uses
§4.1, HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11 and JacobianChallenge §E.3.
§4.5 uses §§4.1–4.4, NeronModelsAndSemistableAbelianVarieties §§1.9, 1.11 and 2.2 and
SchemeAndStackFoundations §2.6.

## Layer 5: Finiteness of Ш and the Birch–Swinnerton-Dyer formula

This layer proves finiteness of `Ш` and the formula for every abelian variety over a global function
field of characteristic `p`, given SurfaceTate(p).

### 5.1 Regular models and the Artin–Grothendieck comparison

Let `Γ` be a smooth projective geometrically connected curve over `K` with a `K`-point.

- (a) There is a proper flat `π : Y → B` with `Y` regular, projective and integral, generic fibre `Γ`,
  `π_*O_Y = O_B`, geometric fibres connected and a section; `Y` is a smooth projective geometrically
  connected surface over `𝔽_q`. Route (after OAI26TCD, Proposition 13.2, proof, p. 63): take the
  normalization of the closure of `Γ` in a projective space over `B` and a resolution of it
  (AdicCoefficientsAndComparisonsPartII §0.11). `Y` is integral and dominates the Dedekind scheme `B`, so
  `π` is flat. `π_*O_Y` is a finite `O_B`-algebra inside `H⁰(Γ, O_Γ) = K`, hence equal to `O_B` because
  `B` is normal, and Zariski's connectedness theorem for the proper `π` with `π_*O_Y = O_B` (Stein
  factorization, SchemeAndStackFoundations §4.9) gives connected geometric fibres. `Y` is regular and of finite
  type over the perfect field `𝔽_q`, hence smooth (SchemeAndStackFoundations §4.13), and the valuative
  criterion of properness extends the `K`-point to a section.
- (b) For every `π` as in (a), with `J` the Jacobian of `Γ` (JacobianChallenge §D.8), `Br(Y) ≅ Ш(J/K)`
  (TAT66, Theorem 3.1, p. 424, with `Br(B) = 0`; GEI21, Theorem 1.1 and formula (1), pp. 1–2, the
  section making all the indices one). Route: the source's, the Leray spectral sequence of `π` for
  `𝔾_m` (SchemeAndStackFoundations §2.2), with the local conditions of §4.2.

*Needs:* §4.2; AdicCoefficientsAndComparisonsPartII §0.11; JacobianChallenge §D.8;
SchemeAndStackFoundations §§2.1, 2.2, 2.22, 4.9 and 4.13.

**Checks.**

- `Γ = E₀ ⊗ K` for an elliptic curve `E₀` over `𝔽_q` and `B = ℙ¹`: `Y = E₀ × ℙ¹`, and
  `Br(Y) = Br(E₀) = 0`, the Brauer group of a curve over a finite field being zero; so `Ш = 0`, as §4.5
  requires.

### 5.2 Finiteness of Ш

Prove, for every prime `p`, given SurfaceTate(p): `Ш(A/K)` is finite for every abelian variety `A` over
every global function field `K` of characteristic `p` (OAI26TCD, Proposition 13.2, pp. 62–63; compare
KAH23, Remarque 1, and GEI21, Corollary 5.4, proof).

Route. For `g = 0` there is nothing to prove. Otherwise, `K` being infinite, JacobianChallenge §E.8
gives a curve `Γ ⊂ A^∨` through `0` with a closed immersion `i : A → J = Jac(Γ)`: the curve is a
complete intersection of hyperplane sections, as in the classical proof that every abelian variety over
an infinite field is a quotient of a Jacobian (MILJV, Theorem 10.1 and its proof, pp. 198–200, applied
to `A^∨`, which gives the surjection `J → A^∨` dual to `i`), and the closed immersion is the
strengthening proved in OAI26TCD, Proposition 13.2, proof, p. 62. Take
`Y` as in §5.1 (a). It is a surface over `𝔽_q`, so `(C_ℚ)(Y, ℓ)`
holds by SurfaceTate(p), `Br(Y)` is finite by §2.2, and `Ш(J/K)` is finite by §5.1 (b). For the kernel
of `i_* : H¹(K, A) → H¹(K, J)`: a complement `B′ ⊆ J` and a homomorphism `e : J → B′` with `e ∘ i = 0`
and `(ker e)/A` finite (AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5) make the `G_K`-invariants of
`J(K^s)/A(K^s)` an extension of a subgroup of `B′(K)`, finitely generated by §4.4 (a), by a finite
group. So the kernel of `i_*`, a quotient of those invariants, is finitely generated, and torsion by
§4.2, hence finite. Then `Ш(A/K) → Ш(J/K)` has finite kernel and finite image.

*Needs:* §§1.2, 2.2, 4.2, 4.4 and 5.1; JacobianChallenge §§E.3 and E.8; AbelianSchemesAndArithmeticModuli
§§A6.3 and A6.5.

**Checks.**

- For `A` an elliptic curve with a rational point one may take `Γ = A^∨ ≅ A` and `J = A`, and the route
  reduces to §5.1 (b) and §2.2.

### 5.3 The theorem of Kato and Trihan

Let `A` be an abelian variety of dimension `g` over a global function field `K`, `ω` a nonzero invariant
top form of `A`, and `U ⊆ B` a dense open subscheme over which `A` has good reduction and `ω` extends to a
generator of the line bundle `det ω_𝒜 = ∧^g ω_𝒜`, with `ω_𝒜` as in §4.5, the dual of `det Lie 𝒜` (GS20,
§2). Every `ω` generates it over some dense open, so `U` can always be shrunk to such a one. Let
`L(U, A, s) = ∏_(v∈U) P_v(q_v^(−s))^(−1)` be the product of the Euler factors of §4.3 over `U`. For each
place `v` put on `K_v` the Haar measure giving its ring of integers measure `1`, transport it by `ω` to
`Lie(A)(K_v)` and to `A(K_v)`, and let `vol(∏_(v∉U) A(K_v))` be the product of the measures of the
`A(K_v)`, `v ∉ U`, divided by the measure of `Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)`. It does not depend on `ω` among the
forms that generate `det ω_𝒜` over the same `U`: two of them differ by a unit `f` of `O(U)`, which
multiplies the measure at `v` by `|f|_v`, and `∏_(v∉U) |f|_v = ∏_v |f|_v = 1` by the product formula: with
`|f|_v = q_v^(−ord_v(f)) = q^(−deg v · ord_v(f))` the product is `q` to the power minus the degree of the
principal divisor of `f`, which is zero (Tau Ceti `TauCeti.Divisor.degree_principal`).
Prove, for every such pair `(U, ω)`:

- (a) if for some prime `ℓ`, `ℓ = p` allowed, the `ℓ`-primary part of `Ш(A/K)` is finite, then `Ш(A/K)`
  is finite, `ord_(s=1) L(U, A, s) = r` and `lim_(s→1) L(U, A, s)/(s − 1)^r` equals
  `#Ш(A/K) · Reg(A/K) · vol(∏_(v∉U) A(K_v))` divided by `#A(K)_tors · #A^∨(K)_tors` (KT03, the main
  theorem of Chapter I, p. 541, in the normalization of GS20, Conjecture 2.2, and the end of GS20, §1;
  stated in the form "one primary part finite implies BSD" in OAI26TCD, §1.1, p. 2, and §13.2, p. 63).
  Kato and Trihan define `Ш` with fppf cohomology, which for `A` agrees with the group of §4.2;
- (b) for every `A` and `(U, ω)` as above,
  `vol(∏_(v∉U) A(K_v)) = ∏_v c_v · q^χ(B, Lie 𝒜) · ∏_(v∉U) P_v(q_v^(−1))`, and `L(A, s)/L(U, A, s)` tends
  to `∏_(v∉U) P_v(q_v^(−1))^(−1) ≠ 0` as `s → 1`; hence the order and the formula of (a) for one pair
  `(U, ω)` are equivalent to those of BSD(A) (GS20, Propositions 3.2, 4.1–4.3 and 4.4). The factor
  `q^χ(B, Lie 𝒜)` rests on the adelic description of the cohomology of a locally free sheaf, proved here
  for every locally free sheaf `E` of finite rank on `B`. Write `E(K)` for its generic stalk,
  `E(K_v) = E(K) ⊗_K K_v`, `E(Ô_v) = E_v ⊗ Ô_v`, `E(𝔸_K)` for the restricted product of the `E(K_v)`
  with respect to the `E(Ô_v)` and `E(𝒪_𝔸) = ∏_v E(Ô_v)`. Then `H⁰(B, E)` and `H¹(B, E)` are finite and
  are the kernel and the cokernel of the diagonal map `E(K) → E(𝔸_K)/E(𝒪_𝔸)`, so every Haar measure on
  `E(𝔸_K)` gives `E(𝔸_K)/E(K)` the measure `q^(−χ(B, E))` times that of `E(𝒪_𝔸)` (GS20, Proposition 3.2
  and its proof, stated there for `E = Lie 𝒜`).

So if one primary part of `Ш(A/K)` is finite, BSD(A) holds.

Route. (a) is the published theorem, used in the normalization that GS20 records (Conjecture 2.2, from
KT03, 1.3.1, 1.4.1 and 1.8.1); its proof extends the theorem of Schneider recalled in GS20, §1, to all
primes. (b) follows GS20, §§3–4. The adelic description comes from the localization sequences of
cohomology with supports (SchemeAndStackFoundations §2.7). For a nonempty affine open `U′ ⊆ B` with
complement `Z`, a finite set of closed points, the sequence for `Z` reads
`0 → H⁰(B, E) → E(U′) → ⊕_(v∈Z) H¹_v(B, E) → H¹(B, E) → 0`: `H⁰_Z(B, E) = 0` because `E` is torsion-free
on the integral `B`, `H¹(U′, E) = 0` because `U′` is affine (SchemeAndStackFoundations §2.6), and
`H¹_Z(B, E)` is the sum of the `H¹_v(B, E)`, the sections supported on a disjoint union of closed sets
splitting. Excision and flat excision (SchemeAndStackFoundations §2.7) identify `H¹_v(B, E)` with the local
cohomology at the maximal ideal of the free `O_(B,v)`-module `E_v`, which is `E(K)/E(O_(B,v))`. The
nonempty affine opens are cofinal among the dense opens, `B` being irreducible, and the filtered
colimit over them is exact: it gives `H⁰(B, E)` and `H¹(B, E)` as the kernel and the cokernel of
`E(K) → ⊕_v E(K)/E(O_(B,v))`. Each summand is `E(K_v)/E(Ô_v)`, since `K` is dense in `K_v` and
`E(O_(B,v)) = E(K) ∩ E(Ô_v)`, so the sum is `E(𝔸_K)/E(𝒪_𝔸)`. Both groups are finite-dimensional over `𝔽_q`
(SchemeAndStackFoundations §2.6). So `E(𝒪_𝔸)/H⁰(B, E)` is an open subgroup of index `#H¹(B, E)` in
`E(𝔸_K)/E(K)`, and the measure of `E(𝔸_K)/E(K)` is that of `E(𝒪_𝔸)` times
`#H¹/#H⁰ = q^(−χ(B, E))`; for `E = Lie 𝒜` this is the factor `q^(−χ(B, Lie 𝒜))` in the measure of
`Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)`. At each place `v`, with `𝒪_v` the ring of integers of `K_v`, `𝒜(𝒪_v) → 𝒜(κ(v))`
is onto, by henselian lifting along an affine open of the smooth `𝒜` over the complete, hence henselian,
`𝒪_v` (SchemeAndStackFoundations §0.14), with kernel of measure
`q_v^(−g)` times that of `Lie(𝒜)(𝒪_v)`, and that measure is `1` at every `v ∈ U`, where `ω` generates
`det ω_𝒜`, so the product over `v ∉ U` of the measures of the `Lie(𝒜)(𝒪_v)` is that of `Lie(𝒜)(𝒪_𝔸)` (GS20, Proposition
4.2); `#𝒜(κ(v)) = c_v · #𝒜⁰(κ(v))` by Lang's theorem for the identity component
(ReductiveGroupsPartII §RG2.3.7; NeronModelsAndSemistableAbelianVarieties §2.2); and
`#𝒜⁰(κ(v)) = q_v^g · P_v(q_v^(−1))`, because the inertia invariants of the Tate module of `A` are the
Tate module of the identity fibre, whose Chevalley decomposition
(NeronModelsAndSemistableAbelianVarieties §2.3) splits the count into a torus factor, a unipotent factor
equal to `q_v` to the power of its dimension and an abelian-variety factor (GS20, Proposition 4.1). The
Haar measures are Mathlib's `MeasureTheory.Measure.addHaarMeasure`.

*Needs:* §§4.2–4.5; NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2 and 2.3; ReductiveGroupsPartII
§RG2.3.7; SchemeAndStackFoundations §§0.14, 2.6 and 2.7; Mathlib `MeasureTheory.Measure.addHaarMeasure`;
Tau Ceti `TauCeti.Divisor.degree_principal`.

**Checks.**

- The adelic description on `B = ℙ¹`, with the Haar measure giving `𝒪_𝔸` measure `1`. For `E = O` the
  kernel of `K → 𝔸_K/𝒪_𝔸` is `𝔽_q` and the cokernel is `0` (`χ = 1`), so `𝔸_K/K` has measure `q^(−1)`.
  For `E = O(−2·∞)`, `E(𝒪_𝔸)` is the lattice of the adeles integral everywhere and divisible by the
  square of a uniformizer at `∞`, of measure `q^(−2)`; the kernel is `0` and the cokernel is
  `H¹(ℙ¹, O(−2)) = 𝔽_q` (`χ = −1`), so the same group `𝔸_K/K` gets `q · q^(−2) = q^(−1)` again. With
  `q^χ` in place of `q^(−χ)` the two lattices would give `q` and `q^(−3)`.

- For `A = E₀ ⊗ 𝔽_q(t)` and `U = B = ℙ¹`, every place is good, so `vol` is `1` divided by the measure of
  `Lie(𝒜)(𝔸_K)/Lie(𝒜)(K)`; with `ω` the invariant differential of `E₀`, which generates `ω_𝒜` everywhere,
  that measure is `q^(−χ)` with `χ = χ(ℙ¹, O) = 1`: `vol = q`, and (b) reads `q = 1 · q^1 · 1`. Then (a)
  gives `L(A, 1) = #Ш · q/N₀²`, which is the computation of §4.5.
- *Non-example.* Keep `A = E₀ ⊗ 𝔽_q(t)` and take `U = 𝔸¹ = ℙ¹ ∖ {∞}`. With the invariant differential
  `ω₀` of `E₀`, `A(K_∞)` has measure `N₀ · q^(−1)`, so `vol = (N₀/q)/q^(−1) = N₀`, and (b) reads
  `N₀ = 1 · q · (N₀/q)`, with `P_∞(q^(−1)) = N₀/q`. The form `tω₀` vanishes at `t = 0 ∈ U` and is
  excluded: it multiplies the measure at `∞` by `|t|_∞ = q` and the adelic measure by `∏_v |t|_v = 1`,
  giving `vol = qN₀`; for `q = 2` and trace `1`, `4` against the right side `2`. Over `U = 𝔾_m` both `ω₀`
  and `tω₀` generate, `|t|_0 · |t|_∞ = 1`, and both give `vol = N₀²/q = q · (N₀/q)²`.

### 5.4 The Birch–Swinnerton-Dyer formula

Prove, for every prime `p`, given SurfaceTate(p): BSD(A) holds for every abelian variety `A` over every
global function field of characteristic `p` (OAI26TCD, Theorem 1.2 and formula (1.1), p. 2).

Route: §5.2 gives finiteness of `Ш(A/K)`, so of every primary part, and §5.3 gives BSD(A).

*Needs:* §§5.2–5.3.

**Checks.**

- For `A = E₀ ⊗ 𝔽_q(t)` the conclusion is the computation of §4.5, Checks, with `Ш = 0`.

### Examples

Constant elliptic curves over `𝔽_q(t)`; Jacobians of curves with a rational point.

### Dependencies

§5.1 uses §4.2, AdicCoefficientsAndComparisonsPartII §0.11, JacobianChallenge §D.8 and
SchemeAndStackFoundations §§2.1, 2.2, 2.22, 4.9 and 4.13. §5.2 uses §§1.2, 2.2, 4.2, 4.4 and 5.1,
JacobianChallenge §§E.3 and E.8 (abelian varieties in Jacobians of curves) and
AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5. §5.3 uses §§4.2–4.5,
NeronModelsAndSemistableAbelianVarieties §§1.11, 2.2 and 2.3, ReductiveGroupsPartII §RG2.3.7,
SchemeAndStackFoundations §§0.14, 2.6 and 2.7, Mathlib's Haar measures and Tau Ceti's product formula
`TauCeti.Divisor.degree_principal`. §5.4 uses §§5.2–5.3.

## Layer 6: The planar input

This layer states the input on spectral points of tensors placed at finitely many points of the
Euclidean plane, derives it from a geometric price, and states the planar statement in the form that the
formal library of the manuscript takes.

### 6.1 Spectral points on finite planar sets

For a field `κ` and a finite set `S ⊂ ℝ²`, a tensor on `S` over `κ` is a Tau Ceti
`TauCeti.CoordTensor κ S`, one leg at each point, with `⊕`, `⊗` and restriction
(`TauCeti.CoordTensor.restrictLE`). For `#S ≥ 2`, a spectral point on `S` over `κ` is an element of
`TauCeti.asymptoticSpectrum` for restriction on tensors on `S` (AsymptoticSpectra §§1.2 and 3.1): a
nonnegative function, additive under `⊕`, multiplicative under `⊗`, monotone under restriction and `1` at
the unit tensor. These are the spectral points of the Conventions of SpectralPointsOfPlacedTensors. The
label `Δ_S(2) = e₁ ⊗ ⋯ ⊗ e₁ + e₂ ⊗ ⋯ ⊗ e₂`, one leg at each point of `S`, is the unit tensor `⟨2⟩` on
`S`, so `F(Δ_S(2)) = 2` for every spectral point `F`. For `x ≠ y` in `S` the binary wire `w_xy` is the
unit tensor `e₁ ⊗ e₁ + e₂ ⊗ e₂` with legs at `x` and `y` and one-dimensional legs elsewhere: the wire
`E_xy(2)` that SpectralPointsOfPlacedTensors §1.2 defines and that ArithmeticTensorPrices §9.2 (b)
evaluates.

The planar input `(P′)_p` says: for every finite `S ⊂ ℝ²` with `#S ≥ 2` there are a spectral point `F` on
`S` over `𝔽̄_p` and a real `a > 0` such that `a·log₂ F(w_xy) = ‖x − y‖` for all `x ≠ y` in `S` (OAI26TCD,
Definition 2.18 and Theorem 2.20, p. 15, where `a` is the scale `δ(S) = H(Δ_S(2))` of `H = a·log₂ F`). It
is a named input: no statement here asserts it.

*Needs:* AsymptoticSpectra §§1.2 and 3.1; SpectralPointsOfPlacedTensors §1.2; Tau Ceti
`TauCeti.CoordTensor`, `TauCeti.CoordTensor.restrictLE`, `TauCeti.asymptoticSpectrum`.

**Checks.**

- For `#S = 2`, matrix rank is a spectral point, `F(w_xy) = 2`, and `a = ‖x − y‖` satisfies `(P′)_p`.
- *Non-example.* For three non-collinear points the flattening rank across `{x}` is a spectral point
  with wire values `2, 2, 1` on `w_xy, w_xz, w_yz`; then `a·log₂ F` takes the values `a, a, 0`, never three
  positive distances. So `(P′)_p` is a condition on `F`.
- Since `1 ≤ F(w_xy) ≤ rank(w_xy) = 2`, any solution has `a ≥ diam S`.

### 6.2 Geometric prices give the planar input

Prove: if a geometric price over `𝔽̄_p` exists (ArithmeticTensorPrices §8.5), then `(P′)_p` holds, with
`a = V₁(S)`, the first intrinsic volume of the convex hull of `S`.

Route. For `#S ≥ 2`, `V₁(S) ≥ diam S > 0`. ArithmeticTensorPrices §9.3 (b) gives the price as
`V₁(S)·log₂ Φ_S` on nonzero tensors on `S` for a spectral point `Φ_S` on `S` over `𝔽̄_p`. The wire `w_xy`
is `E_xy(2)` (§6.1), so ArithmeticTensorPrices §§9.2 (b) and 9.3 (c) give it the price
`V₁({x, y})·log₂ 2 = ‖x − y‖`;
hence `V₁(S)·log₂ Φ_S(w_xy) = ‖x − y‖`.

*Needs:* §6.1; ArithmeticTensorPrices §§8.5, 9.2 and 9.3.

**Checks.**

- For the unit square, `V₁ = 2` (half the perimeter); a side gives `2·log₂ Φ(w) = 1`, so `Φ(w) = √2`, and a
  diagonal gives `Φ(w) = 2^(√2/2) ≈ 1.633 ≤ 2`.

### 6.3 The planar statement in the form of the formal library

Let `K` be a field. A *placed tensor* over `K` on a set `T` is a tensor whose legs are grouped at finitely
many points of `T` (SpectralPointsOfPlacedTensors §§1.1 and 1.3): a table of coefficients on a finite
index set presented as a product of index sets at points of `T`, taken up to bijections of the index set
at each point, all zero tables being one object `0`. Products `⊗` and restriction (one linear map at each
point) are those of SpectralPointsOfPlacedTensors §§1.1–1.3, and for a map `f : T → T′`, `f_*x` moves the
legs of `x` along `f`, grouping those that land at one point. For a set `U` of placed tensors, a *packet*
of length `l ≥ 1` is a pair `(l, w)` with `w` a restriction of a product of `l` members of `U`. A finite
set `V` of placed tensors on `ℝ²` *covers* a placed tensor `x` on `ℝ²` if for every finite nonempty set
`T`, every map `f : ℝ² → T`, every `m ≥ 0`, all placed tensors `s` and `z` on `T` with `z` a restriction
of `s ⊗ (f_*x)^⊗m`, and every `ε > 0`, there is a finite set `A` of packets for
`U = {s ⊗ f_*y₁ ⊗ ⋯ ⊗ f_*y_m : y₁, …, y_m ∈ V}` such that, for all large `n`, every coefficient table of
`z^⊗n` lies in the `K`-span of at most `2^(εn)` tables with the same presentation, each the table of a
product `w₁ ⊗ ⋯ ⊗ w_r` with `(l_i, w_i) ∈ A` and `l₁ + ⋯ + l_r = n`.

These are the objects, words, dual tests and asymptotic order of the dual-test prices of
ArithmeticTensorPricesPartII §8.4, on the set of sites `ℝ²` over `K`, written out for a field `K` that is
not a number field: a packet `(l, w)` for `U` is one of the pairs of a length and a restriction of a
product of that many members of `U` there, a product `w₁ ⊗ ⋯ ⊗ w_r` with `l₁ + ⋯ + l_r = n` a word of
length `n`, and since every element of such a `K` is short at every precision, the precision of that
section plays no part. A dual test is then membership in a span, which this roadmap takes from Mathlib
and does not state as a target: the vectors `f` on an index set `X` with `Σ_x f(x)·w(x) = 0` for all `w`
in a finite set `Q` of tensors on `X` are the linear functionals on `K^X` vanishing on the `K`-span of
`Q`, so a tensor `t` on `X` passes the test iff it lies in that span (Mathlib
`Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`), and `t` is dual-tested by a set `A` at any
precision and entropy `b` iff it lies in the `K`-span of at most `2^b` objects of `A` in its placement.
Prove, for a field `K` that is not a number field, in particular for every field of characteristic `p`:

- (i) a finite set `V` of placed tensors on `ℝ²` covers `x` iff `{x}` is asymptotically below `V` in the
  sense of ArithmeticTensorPricesPartII §8.4;
- (ii) the real functions `π` on placed tensors over `K` on `ℝ²` with `π(0) = 0`, `π ≥ 0`,
  `π(x ⊗ y) = π(x) + π(y)` for nonzero `x` and `y`, `π(y) ≤ π(x)` whenever `y` is a restriction of `x`,
  and `π(x) ≤ π(y)` for some `y ∈ V` whenever a finite `V` with a nonzero member covers `x`, are exactly
  the dual-test prices on `ℝ²` over `K` of ArithmeticTensorPricesPartII §8.4.

Route. (i) For `m ≥ 1` the two definitions have the same quantifiers, read through the span form of a dual
test above. The case `m = 0` of covering holds for every `V`: if `z` is a restriction of `s`, the
single packet `(1, z)` makes `z^⊗n` one word of length `n`, and `1 ≤ 2^(εn)`. (ii) The first four laws
are those of a dual-test price, and the covering law is its transaction law through (i), a live set
being one with a nonzero member.

The statement `(P_L)` says: for every prime `p` and every field `K` of characteristic `p` (in `Type`) there
is a real function `π` on the placed tensors over `K` on `ℝ²` with `π(0) = 0`, `π ≥ 0`,
`π(x ⊗ y) = π(x) + π(y)` for nonzero `x` and `y`, `π(y) ≤ π(x)` whenever `y` is a restriction of `x`,
`π(x) ≤ π(y)` for some `y ∈ V` whenever a finite `V` with a nonzero member covers `x`, and
`π(w_ab) = ‖a − b‖` for all `a, b ∈ ℝ²`, where `w_ab` is the binary wire with legs at `a` and `b`, both
at `a` when `a = b` (OAI26lib, FunctionFieldBSD/SpectralPrices/Spec.lean, class `Prices.Existence`, with
the laws of `IsPrice` in Schanuel/TensorPrice/Basic.lean). The library's text tests the span by linear
functionals under a size condition that is empty unless `K` is a number field, so over a field of
characteristic `p` it is the span condition above. By (ii), `(P_L)` says that over every field of
characteristic `p` some dual-test price on `ℝ²` has the Euclidean distance as its wire pseudometric.

`(P_L)` is a named input: no statement here asserts it. ArithmeticTensorPricesPartII §8.4 (d) constructs such
a price over every field of characteristic `0` only, and nothing here infers `(P_L)` from it. It is not the
existence of a geometric price (ArithmeticTensorPrices §8.5): it concerns every field of characteristic `p`,
where a geometric price concerns `𝔽̄_p`, and its laws are another list, a covering law where a geometric price
has additivity under `⊕` at the widths `V₁`, and no homogeneity. Whether a geometric price gives `(P_L)`, or
`(P_L)` gives `(P′)_p`, is not settled here. OAI26lib supplies `(P_L)` by a term of its own
(FunctionFieldBSD/SpectralPrices/Existence.lean), and its form of the rank-test exclusion of Layer 7 takes
`(P_L)`, not `(P′)_p` (FunctionFieldBSD/Assembly/TateSurface.lean). §10.7 (b) and §10.8 take `(P_L)` as a
hypothesis.

*Needs:* SpectralPointsOfPlacedTensors §§1.1, 1.2 and 1.3; ArithmeticTensorPricesPartII §8.4; Mathlib
`Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`.

**Checks.**

- *Dual tests are spans.* Over `𝔽₂`, with `X = {1, 2}` and `Q = {e₁}`, the vectors `f` annihilating `Q`
  are those with `f(1) = 0`. Each pairs `0` with `e₁`, while `f = e₂*` pairs `1` with `e₂`; so `e₁` passes
  and `e₂` fails the dual test by `Q`, as `e₁ ∈ 𝔽₂·e₁` and `e₂ ∉ 𝔽₂·e₁`.
- The wire law at `a = b` follows from the other laws: `w_aa`, a nonzero vector at `a`, and the unit `1`
  are restrictions of each other, and `π(1) = π(1 ⊗ 1) = 2π(1)` gives `π(1) = 0`.
- `π = 0` satisfies every law except the wire law at `a ≠ b`, so the wire law carries the content; by
  additivity `π(w_ab^⊗n) = n‖a − b‖`.

### Examples

Two points, three points and the unit square in `ℝ²`.

### Dependencies

§6.1 uses AsymptoticSpectra §§1.2 and 3.1, SpectralPointsOfPlacedTensors §1.2 and Tau Ceti's coordinate
tensors and asymptotic spectrum.
§6.2 uses §6.1 and ArithmeticTensorPrices §§8.5, 9.2 and 9.3. §6.3 uses SpectralPointsOfPlacedTensors
§§1.1, 1.2 and 1.3, ArithmeticTensorPricesPartII §8.4 and Mathlib's description of a subspace by the
linear functionals vanishing on it.

## Layer 7: Rank tests and simultaneous approximation

This layer states the first joint statement: square matrices built from tuples of matrices that admit
a common approximation by small blocks cannot separate zero sums from charged sums by rank. Fix primes
`p` and `ℓ ≠ p` and put `κ = 𝔽̄_p`. All vector spaces are finite-dimensional over `κ`. A level is an
integer `t → ∞` with `n = ℓ^t`, and a positive size is *small* if it is `exp(o(t))`.

### 7.1 Rank fractions, letters and simultaneous approximation

For `D ∈ End V`, `V ≠ 0`, the rank fraction is `ρ(D) = rk D/dim V`, and the rank distance of `D, D′` is
`ρ(D − D′)`. At each level fix a memory `M_t ≠ 0` and, for each symbol `a ∈ ℤ/n`, letters
`u₁(a), …, u_D(a) ∈ End M_t`, with `u₀(a) = id`. The letters *admit simultaneous approximation* when
`D = O(t^C)` for some `C`, `log dim M_t = O(t)`, and each level has a finite stock `𝒯_t` of tuples
`τ ∈ End(V_τ)^D`, `V_τ ≠ 0`, with `log #𝒯_t = o(t)` and `log max_τ dim V_τ = o(t)`, such that for every
symbol `a` the tuple `(u₁(a), …, u_D(a))` lies in the Zariski closure, in `End(M_t)^D`, of the tuples
`(g·(⊕_k τ^(k)_j)·g⁻¹ + R_j)_(1≤j≤D)`, where `τ^(1), τ^(2), …` run through `𝒯_t` with repetitions, `g` is
an isomorphism from `⊕_k V_(τ^(k))` onto `M_t`, and the map `v ↦ (R₁v, …, R_Dv)` has rank at most
`t^(−10)·dim M_t` (OAI26TCD, Definitions 2.1–2.3, p. 8).

- `ρ(D ⊗ D′) = ρ(D)ρ(D′)`, `ρ(∏ D_i − ∏ D′_i) ≤ Σ ρ(D_i − D′_i)` and `1 − ρ(∏ D_i) ≤ Σ (1 − ρ(D_i))`.

*Needs:* nothing beyond Mathlib's linear algebra.

**Checks.**

- With `π_j = diag(I_j, 0)` on `κ^8`, the rank distance from `diag(π₃, π₇)` on `κ^16` to two copies of
  one block, `I₂ ⊗ π_j`, is `(abs(j − 3) + abs(7 − j))/16`: it is `1/4` for every `3 ≤ j ≤ 7` and larger
  outside (`6/16` at `j = 2` and at `j = 8`). The difference of the rank fractions, `abs(10 − 2j)/16`, is
  no substitute: it vanishes at `j = 5`, where the two operators differ by an operator of rank `4`.
- `ρ(id) = 1` and `ρ(0) = 0`; for `D = π_j ⊗ π_k` on `κ^8 ⊗ κ^8`, `ρ = jk/64`.

### 7.2 Rank tests and their inputs

A test is given by `h` rows with signs `ε_i ∈ {1, −1}` (`0 ≤ i < h`), `s + 1` columns, whose cells form
the set `I`, a workspace `W ≠ 0`, and a finite family of summands, each consisting of a letter index
`α(ν, e) ∈ {0, …, D}` for every cell `e ∈ I` and an operator `D_ν ∈ End W`; none of these depends on the
symbols. On an array `a = (a_e)_(e∈I)` of symbols the test is the operator
`T(a) = Σ_ν (⊗_(e∈I) u_(α(ν,e))(a_e)) ⊗ D_ν` of `M_t^(⊗I) ⊗ W`. Fix a subgroup `H_t ⊂ ℤ/n` of bounded
order. The inputs are the arrays for which some `ξ ∈ ℤ/n` has `Σ_j a_(ij) = ε_i ξ` in every row `i`; such
an input is *zero-sum* if `ξ = 0` and *charged* if `ξ ∉ H_t` (OAI26TCD, Definitions 2.5 and 2.6, p. 9).

*Needs:* §7.1.

**Checks.**

- For `n = 27` and `H_t = 9ℤ/27ℤ`, an input with `ξ = 9` is neither zero-sum nor charged, so a test is
  constrained only at `ξ = 0` and at the `24` values outside `H_t`.
- With `W = κ` and one summand using only `u₀`, `T(a) = id` and `ρ(T(a)) = 1` on every input: a test
  separates the two kinds of input only through its letters.

### 7.3 The rank-test exclusion

The joint statement J6 at `p` says, for every prime `ℓ ≠ p`, with `n = ℓ^t` and the letters and tests of
§§7.1 and 7.2 for that `ℓ`: assume `(P′)_p`. Let `h ≥ 1` and the signs be fixed, let `#H_t` be
bounded, let `s = s_t` be a prime power with `s ≍ t²`, and let `δ > 0`. If the letters admit
simultaneous approximation, there is no family of tests, over an unbounded set of levels, with
`log dim W = o(st)`, `ρ(T(a)) ≥ 1 − t^(−10)` on every zero-sum input and `ρ(T(a)) ≤ 1 − δ` on every
charged input (OAI26TCD, Theorem 2.7, p. 9, whose proof uses `(P′)_p` through Lemma 2.12, p. 10, and
Theorem 2.20, p. 15). It is a named input: no statement here asserts it.

*Needs:* §§6.1, 7.1 and 7.2.

### Examples

Two diagonal blocks replaced by two copies of one block; tests with `n = 27` and a subgroup of order
three.

### Dependencies

§7.1 needs only linear algebra. §7.2 uses §7.1. §7.3 uses §§6.1, 7.1 and 7.2.

## Layer 8: Twisted bundles on a cross

This layer states the two joint statements on surfaces: a Frobenius-fixed class outside the span of
divisors gives Brauer classes of growing order and twisted bundles whose transition matrices at a
crossing point admit simultaneous approximation, and these bundles give rank tests. Notation is that
of Layer 7, with `n = ℓ^t` prime to `p`.

### 8.1 Banded gerbes, pointings and charges

For a `κ`-scheme `Y`, a `μ_n`-gerbe over `Y` is an étale gerbe (AlgebraicModuliForArithmeticGeometry
§4.1) with a banding by `μ_n` (AlgebraicModuliForArithmeticGeometry §4.2): the automorphism sheaf of
every local object is identified with `μ_n`, compatibly with all morphisms. Up to banded equivalence
these gerbes are the classes of `H²(Y, μ_n)` (AlgebraicModuliForArithmeticGeometry §4.3). Over a closed
subscheme `Z ⊂ Y`, a pointing is a section of the gerbe over `Z`, and a pointed gerbe is a gerbe with a
pointing; an equivalence of pointed gerbes is a banded equivalence with an isomorphism from the image of
the one pointing to the other. The groups of the pair `(Y, Z)` are those of
TwistedBundlesAndHermitianPencils §4.3: for an abelian sheaf `A` and the open complement `j` of `Z`,
`Hⁱ(Y, Z; A) = Hⁱ(Y, j_!j^*A)`, the cohomology of the fibre of restriction from `Y` to `Z`, with the map
`π : Hⁱ(Y, Z; A) → Hⁱ(Y, A)`, pullback along maps of pairs, and, for `ℓ` invertible on `Y`, the limit
`Hⁱ(Y, Z; ℤ_ℓ(1))` of the `Hⁱ(Y, Z; μ_(ℓ^t))`; for `α` in the limit and `n = ℓ^t`, `α mod n` is its image in
`Hⁱ(Y, Z; μ_n)`. When `(Y, Z)` is the base change to `κ` of a pair over a finite field `𝔽_q`, each
`σ ∈ Gal(κ/𝔽_q)` acts on these groups by pullback along the automorphism `id × Spec σ` of the pair, which
pulls `μ_n` back to `μ_n`. Prove: for `n` invertible on `Y`, pointed `μ_n`-gerbes over `(Y, Z)` up to
equivalence correspond bijectively to the classes of `H²(Y, Z; μ_n)`, and `π` sends the class of a
pointed gerbe to the class of its gerbe (OAI26TCD, Definition 3.3 and the paragraph after it, p. 19). The
class of a pointed gerbe is its pointed class and the image under `π` its absolute class; for
`γ ∈ H²(Y, Z; μ_n)`, the pointed gerbe of `γ` is a pointed gerbe with class `γ`, unique up to
equivalence. A locally free sheaf of
finite rank on a gerbe has charge `a ∈ ℤ/n` when it is a twisted module of weight `a` in the sense of
HeightsRationalPointsAndObstructions §2.6a: each `ζ ∈ μ_n`, acting on its fibres through the banding,
acts as multiplication by `ζ^a`. That section works with fppf gerbes over a noetherian base; every `Y`
below is noetherian, and as `n` is prime to `p` the group `μ_n` is smooth, so étale and fppf `μ_n`-gerbes
over `Y` correspond: on each site they are classified by `H²(Y, μ_n)` (AlgebraicModuliForArithmeticGeometry
§4.3), and the two groups agree (SchemeAndStackFoundations §2.10). Along a
pointing such a twisted bundle pulls back to an ordinary vector bundle on `Z`, its pointed restriction
(OAI26TCD, Definitions 3.2–3.4, p. 19).

- Charges add under `⊗` and a bundle of charge `0` is the pullback of a bundle on `Y`
  (HeightsRationalPointsAndObstructions §2.6a). For the morphism of gerbes that composes the banding with
  `ζ ↦ ζ^a`, whose target has `a` times the class of the source, pullback multiplies charges by `a`.

*Needs:* AlgebraicModuliForArithmeticGeometry §§4.1–4.3; HeightsRationalPointsAndObstructions §2.6a;
SchemeAndStackFoundations §2.10; TwistedBundlesAndHermitianPencils §4.3.

**Checks.**

- On the trivial gerbe `Y × Bμ_n` a bundle of charge `a` is a bundle on `Y` tensored with the character
  `ζ ↦ ζ^a`, and the charges of a tensor product add in `ℤ/n`.
- On `Y = 𝔸²_κ` with `Z` the curve `xy = 1`, isomorphic to `𝔾_m`, `H¹(Y, μ_n) = H²(Y, μ_n) = 0` and
  `H¹(Z, μ_n) ≅ ℤ/n`, generated by the Kummer class of the unit `x`, so `H²(Y, Z; μ_n) ≅ ℤ/n` by the long
  exact sequence of the pair. Every `μ_n`-gerbe on `Y` is neutral, and its pointings up to equivalence are
  the `n` classes of `μ_n`-torsors on `Z`. The classes of `H²(Y, μ_n)` that vanish on `Z`, a plausible
  wrong classifying group, form `0`.

### 8.2 Crosses, corners, frames and letters

Let `X` be a smooth projective surface over `κ`. A cross on `X` is a pair of smooth connected curves
`H₁, H₂ ⊂ X` with `H₁² = H₂² = 0`, meeting transversally in a single point `z` (so `H₁·H₂ = 1`), such
that `H = H₁ + H₂` is ample; `y` and `x` denote local equations of `H₁` and `H₂` at `z`. For `d ≥ 1` the
corner `Z_d = dH₁ ∩ dH₂` is `Spec κ[x, y]/(x^d, y^d)`. Let `U` be a twisted bundle that a pointing makes
an ordinary bundle along `dH`, `D₀` an effective divisor not through `z`, and `M` a `κ`-vector space with
`dim M = rk U`. A frame on the branch `dH_i` with poles bounded by `D₀` is a morphism
`e_i : M ⊗ O_(dH_i)(−D₀) → U|_(dH_i)` that is an isomorphism near `z`. On `Z_d` the comparison of the two
frames expands as `e₂⁻¹e₁ = Σ_(0≤i,j<d) u_ij x^i y^j` with `u_ij ∈ End M`; these `d²` endomorphisms,
listed in a fixed order, together with `u₀ = id`, are the letters of `U` (OAI26TCD, Definitions 3.5 and
3.6, pp. 19–20).

*Needs:* §§7.1 and 8.1.

**Checks.**

- For `d = 2` and `M = κ²`, the transition `1 + x·E₂₁ + xy·E₁₂` has letters `u₀₀ = I`, `u₁₀ = E₂₁`,
  `u₁₁ = E₁₂` and `u₀₁ = 0`. The term `xy·E₁₂` vanishes modulo `x` and modulo `y`, so neither reduced
  branch sees `u₁₁`; only the thickened corner does.

### 8.3 Root stacks, finite étale monodromy and source bundles

Let `Y` be a fixed smooth projective curve or surface over `κ` with a norm on `N¹(Y)_ℝ`. Given a reduced
simple normal crossings divisor `D = Σ D_i` and orders `e_i` prime to `p`, the root stack of
SchemeAndStackFoundations §1.21 adjoins an `e_i`-th root of each pair `(O(D_i), s_(D_i))`; one may also
adjoin gerbes of `e`-th roots, `e` prime to `p`, of line bundles on `Y`. The twisting gerbes are the
gerbes whose bands record charges, and `ρ` is the morphism to their product that forgets the roots and
the other gerbes. A line bundle `L` on such a stack has numerical class `(1/m)·c₁(N) ∈ N¹(Y)_ℚ` when
`L^(⊗m)` is the pullback of a line bundle `N` on `Y`. A bundle `V` has finite étale monodromy when
`V ≅ 𝒱 ⊗_𝔽 O` for a locally constant étale sheaf `𝒱` of finite-dimensional vector spaces over a finite
field `𝔽 ⊂ κ`. A source bundle on the product of the twisting gerbes is a bundle with a given charge on
each twisting band and a filtration by subbundles whose successive quotients have the form `ρ_*(V ⊗ L)`,
with `V` of finite étale monodromy and `L` a line bundle whose numerical class is bounded uniformly over
the family considered (OAI26TCD, Definitions 3.7–3.10, pp. 20–21).

*Needs:* §8.1; SchemeAndStackFoundations §1.21.

### 8.4 Transition matrices from a Frobenius-fixed class

The joint statement J7 at `p` says: suppose that for some surface `S` over a finite field of
characteristic `p` and some prime `ℓ₀ ≠ p`, `(C_ℚ)(S, ℓ₀)` fails. Then for an odd prime `ℓ ≠ p`, which may
be taken arbitrarily large, there are a smooth connected projective surface `X` over `κ`, a cross `H`, a
simple normal crossings boundary transverse to the branches and a pole bound `D₀`, all with their
components defined over one finite field `𝔽_q`, and a class `α ∈ H²(X, H; ℤ_ℓ(1))` fixed by `Gal(κ/𝔽_q)`,
such that for every thickness `d = d(t) ≥ 1` bounded by a polynomial in `t`, for all large `t`:

- (i) the image `β_t ∈ Br(X)` of the absolute class of `α mod n` has order at least `cn` for a fixed
  `c > 0`, so `H_t = ker(a ↦ aβ_t)` has order at most `1/c`;
- (ii) on the pointed gerbe of `α mod n` there are source bundles `T_a` of charge `a` for all `a ∈ ℤ/n`, of
  one positive rank, with the fixed boundary, whose pointed restrictions to the reduced branches are
  source bundles, all bounds uniform in `a` and `t`; for a power `P` of `q` with `P ≍ t^12·d³`,
  `U_a = F_(P,*)T_a`, of charge `a/P`, where `F_P` is the `P`-power Frobenius of the `𝔽_q`-model lifted to
  the pointed gerbe (pullback by it multiplies charges by `P`);
- (iii) the pointed restrictions of `U_a` to `dH₁` and `dH₂` have frames with poles bounded by `D₀` and a
  common memory `M_t` of dimension `P²·rk T_a`;
- (iv) the letters of (iii) admit simultaneous approximation (§7.1), with one list per level whose length
  and dimensions are bounded by polynomials in `t` and `d`.

Locators: OAI26TCD, Lemma 3.1, p. 18, Theorem 3.11, p. 21, and §3.5.1, p. 22, for the Frobenius lift.
It is a named input: no statement here asserts it. The manuscript's proof of it cites log resolution
of threefolds.

*Needs:* §§1.2, 7.1, 8.1, 8.2 and 8.3.

### 8.5 A rank test from the cross

The joint statement J8 at `p` says: for data as in §8.4 (i)–(iii) for one odd `ℓ ≠ p` and every
thickness `d`, with `P` any power of `q` common to all symbols at each level, there are `A ∈ ℤ_(>0)`,
`C > 0` and `δ > 0`, depending only on the fixed geometry and the uniform bounds and not on `P`, with
this property. For all `s = s_t → ∞` and all powers `R = R_t` of `q` with `s/R → 0` and `d ≥ qAR`, for
all large `t` there is a test (§7.2) in the letters of §8.4 (iii) with `h = q + 1` rows, `ε₀ = 1`,
`ε_i = −1` for `1 ≤ i ≤ q`, `s + 1` columns and workspace of dimension `O(R^(2(q+1)))`, each summand using
non-identity letters in at most one row, such that `ρ(T(a)) ≥ 1 − Cs/R` on zero-sum inputs and
`ρ(T(a)) ≤ 1 − δ` on charged inputs, for `H_t` as in §8.4 (i) (OAI26TCD, Theorem 5.1, p. 25). It is a
named input: no statement here asserts it.

*Needs:* §§7.2, 8.2 and 8.4.

### Examples

The corner `Z₂` with a unipotent transition.

### Dependencies

§8.1 uses AlgebraicModuliForArithmeticGeometry §§4.1–4.3, HeightsRationalPointsAndObstructions §2.6a,
SchemeAndStackFoundations §2.10 and TwistedBundlesAndHermitianPencils §4.3. §8.2 uses §§7.1 and 8.1.
§8.3 uses §8.1 and SchemeAndStackFoundations §1.21. §8.4 uses §§1.2, 7.1, 8.1, 8.2 and 8.3. §8.5 uses §§7.2, 8.2 and 8.4.

## Layer 9: The surface statement

### 9.1 The surface statement from the planar input and the three joints

Prove, for every prime `p`:

- (a) if `(P′)_p` and the joint statements J6 (§7.3), J7 (§8.4) and J8 (§8.5) hold at `p`, then
  SurfaceTate(p) holds (OAI26TCD, Theorem 1.1, first assertion, p. 1, and its proof in §12.4, p. 61).
  The inputs are needed at the one characteristic `p`. With §2.1 (b) it gives the second assertion of
  that theorem, `−ord_(s=1) ζ(S, s) = ρ(S)` for every surface `S` over a finite field of
  characteristic `p`;
- (b) if a geometric price over `𝔽̄_p` exists (ArithmeticTensorPrices §8.5) and J6, J7 and J8 hold at
  `p`, then `(C_ℚ)(X, ℓ)` holds for every smooth projective `X` of dimension at most two over every
  finite field of characteristic `p` and every prime `ℓ ≠ p`. This follows from (a): §6.2 gives
  `(P′)_p`, (a) the components of dimension two, §1.4 those of dimension at most one, and §1.3 (a)
  combines them.

Route of (a). Suppose `(C_ℚ)(S, ℓ₀)` fails. J7 with `d = t^14` gives an odd `ℓ` and data (i)–(iv), with `H_t` of
order at most `1/c`. Let `s` be the power of `2` in `[t², 2t²)` and `R` the least power of `q` with
`R ≥ t^13`. With the constants `A, C, δ` of J8: `qAR < q²A·t^13 ≤ t^14 = d` once `t ≥ q²A`, and
`Cs/R < 2C·t^(−11) ≤ t^(−10)` once `t ≥ 2C`. J8 then gives tests with `q + 1` rows whose workspace has
dimension `O(R^(2(q+1))) = O(t^(26(q+1)))`, so `log dim W = O(log t) = o(st)`, with the gap `1 − t^(−10)`
against `1 − δ`, in letters that admit simultaneous approximation by J7 (iv). J6 at that odd `ℓ`, which
uses `(P′)_p`, excludes such tests.

*Needs:* §§1.2–1.4, 6.1, 6.2, 7.3, 8.4 and 8.5; ArithmeticTensorPrices §8.5.

**Checks.**

- For `q = 4`, `A = 1`, `C = 1`: `t ≥ 16` gives `qAR < 16·t^13 ≤ t^14`, and `t ≥ 2` gives
  `Cs/R < 2t^(−11) ≤ t^(−10)`.
- `s = 2^k` with `t² ≤ 2^k < 2t²` exists for every `t ≥ 1`; for `t ≥ 2` it is a prime power (`t = 2` gives
  `s = 4`, `t = 3` gives `s = 16`), while `t = 1` gives `s = 1`, which is not. Since J6 is asymptotic in `t`,
  `s ≍ t²` is all it requires.

### Examples

The parameter choice `d = t^14`, `R ≍ t^13`, `s ≍ t²`.

### Dependencies

§9.1 uses §§1.2–1.4, 6.1, 6.2, 7.3, 8.4 and 8.5 and ArithmeticTensorPrices §8.5; its part (b) alone
uses §§1.3, 1.4 and 6.2 and ArithmeticTensorPrices §8.5.

## Layer 10: The statement-file forms

The manuscript's formal statement files state the two headlines over existential packages of data on
Mathlib's objects. This layer defines those packages, shows that they are determined up to isomorphism, and derives the two headlines from the layers above.

### 10.1 Line packages and étale packages

As in OAI26CC (TateDivisorsSurface.lean), lines are given by Zariski transition units, with one chart for
each point. An *atlas* on a scheme `X`
chooses, for every point `i` of `X`, an open `U_i` containing `i` and, for every two points `i, j`, a unit
`g_ij` of `O_X(U_i ∩ U_j)`, read as the frame on `U_j` divided by the frame on `U_i`. A *line* is an atlas
with `g_ij·g_jk = g_ik` in the stalk at every point of `U_i ∩ U_j ∩ U_k`. An atlas is a *coboundary* if
there are units `u_i` of `O_X(U_i)` with `g_ij = u_j/u_i` in the stalk at every point of `U_i ∩ U_j`. The
*ratio* of two lines `L` and `M` on `X` is the atlas with charts `U_i^L ∩ U_i^M` and units the restriction
of `g^L_ij` divided by the restriction of `g^M_ij`. For `f : X → Y` and a line `L` on `Y`, the *inverse
image* `f^*L` is the atlas on `X` whose chart at `i` is `f⁻¹(U_(f(i)))` and whose units are the pullbacks
along `f` of the `g_(f(i)f(j))`. A morphism `f : X → Y` is *projective* if, for some finite set `I` and
some morphism `g : X → Proj ℤ[x_i : i ∈ I]` (graded by degree), the morphism
`(f, g) : X → Y × Proj ℤ[x_i : i ∈ I]` (product over `Spec ℤ`) is a closed immersion. For `Y = Spec k`, `k`
a field, the target is `Proj k[x_i : i ∈ I]`, the projective space over `k` in the variables `x_i` (the
empty scheme when `I` is empty), so this says that `X` is a closed subscheme of a projective space over
`k`: the projectivity over `k` of the Conventions.

Sheaves are sheaves of abelian groups on Mathlib's small étale site of a scheme in universe `0`, with
values one universe up, and `Hⁱ` is Mathlib's `CategoryTheory.Sheaf.H`. Define, after OAI26CC
(TateDivisorsSurface.lean, the definitions before `Comparator.tate_divisors_surface`):

- a *Picard package*: an abelian group `Pic_P X` for every scheme `X`, additive pullbacks, and a class map
  `cl` from the lines on `X` (above) onto `Pic_P X`, such that two lines have the same class iff their
  ratio is a coboundary, some line with atlas the ratio of `L` and `M` has class `cl L − cl M`, and, for
  `f : X → Y` and a line `L` on `Y`, some line with atlas `f^*L` has class the pullback of `cl L` along `f`;
- an *inverse-image package* for `f : X → Y`: an additive exact left adjoint of the push-forward, with
  generator-preserving isomorphisms on constant sheaves; it induces pullback on `Hⁱ`;
- an *adic package* of degree `i` at `ℓ`: sheaves `F_n(X)` with transition maps `F_(n+1)(X) → F_n(X)`;
  for every `f : X → Y` an inverse-image package `f^*` and coefficient maps `f^*F_n(Y) → F_n(X)`; a
  `ℤ_ℓ`-module `HZ_P(X)` with additive projections `proj_n : HZ_P(X) → Hⁱ(X, F_n(X))` such that
  `proj_n(a·x)` is `proj_n(x)` multiplied by the residue of `a` in `ℤ/ℓⁿ`, the transition map carries
  `proj_(n+1)(x)` to `proj_n(x)`, and every compatible sequence of classes is `(proj_n(x))_n` for exactly
  one `x` (the plain inverse limit); and `ℤ_ℓ`-linear pullbacks `pullZ(f) : HZ_P(Y) → HZ_P(X)` with
  `proj_n(pullZ(f)(x))` the pullback of `proj_n(x)` through `f^*` and the coefficient map at level `n`, for
  every `n`. `HQ_P = ℚ_ℓ ⊗ HZ_P` and `pullQ = ℚ_ℓ ⊗ pullZ`;
- a *Kummer package* for a Picard package `P` at `ℓ`: an adic package of degree two with a sheaf `𝔾_m(X)`
  whose sections over each étale `U → X` are identified with the units of `U`, compatibly with restriction,
  and monomorphisms `F_n(X) → 𝔾_m(X)` onto the kernel of the `ℓⁿ`-th power, such that
  `0 → F_n(X) → 𝔾_m(X) → 𝔾_m(X) → 0`, the last map the `ℓⁿ`-th power, is exact where `ℓ` is a unit on
  `X`; the transition map followed by the inclusion is the `ℓ`-th power of the inclusion one level up
  (`ℓ` times it, written additively);
  the coefficient maps are pullback of units: a section of `F_n(Y)` over `U`, carried to `X` by the
  coefficient map and included in `𝔾_m(X)`, is its unit pulled back along `U ×_Y X → U`; an additive
  bijection `Pic_P X ≅ H¹(X, 𝔾_m(X))` sending the class of a line with units `g_ij` to the class of an
  extension `0 → 𝔾_m(X) → E → ℤ → 0` that has lifts `λ_i` of `1` over the charts `U_i` of the line with
  `λ_j − λ_i = g_ij` on `U_i ∩ U_j` (units written additively in `𝔾_m(X)`); and, where `ℓ` is a unit on
  `X`, an additive `c₁ : Pic_P X → HZ_P(X)` whose `n`-th projection is the Yoneda product of that class in
  `H¹(X, 𝔾_m(X))` with the extension class of the `ℓⁿ`-th power sequence;
- for `X` smooth over a field `k` with `ℓ ≠ 0` in `k` and an algebraic closure `Ω`, the cycle maps
  `cycleZ : ℤ_ℓ ⊗ Pic_P X → HZ_P(X_Ω)` and `cycleQ`, and the action of `Frob_X` by `pullZ`, `pullQ`.

*Needs:* §1.1; Mathlib `CategoryTheory.Sheaf.H`, `AlgebraicGeometry.Scheme.smallEtaleTopology`,
`AlgebraicGeometry.Proj`, `AlgebraicGeometry.IsClosedImmersion`.

**Checks.**

- `F₀(X) = 0`, the kernel of `ℓ⁰ = 1`.
- For `X` empty both sides of the divisor headline are zero.
- *Direction of the transition units.* On `ℙ¹` over `k` with homogeneous coordinates `x₀, x₁`, put
  `t = x₁/x₀` and `∞ = [0 : 1]`. Give `O(1)` the frame `x₀` on the chart `{x₀ ≠ 0}` of every point other
  than `∞`, and the frame `x₁` on the chart `{x₁ ≠ 0}` of `∞`; then `g_(i∞) = x₁/x₀ = t` and
  `g_(∞i) = t⁻¹` for `i ≠ ∞`. In the degree of §10.4 with `a = 1`, the generic point `η` has the chart
  `{x₀ ≠ 0}`, so the order vanishes at every place but `∞`, and at `∞` it is the order of
  `g_(∞η) = x₀/x₁`, a uniformizer there, which is `1`: the class of this line has degree `log q`, which is
  `log q` times the degree `1` of `O(1)`. Read the other way, as the frame on `U_i` divided by the frame on
  `U_j`, the same units describe `O(−1)`, and the units of `O(1)` have `g_(∞η) = t`, of order `−1` at `∞`,
  which gives `O(1)` the degree `−log q`, against the comparison of §10.4.
- *The pullback is pinned by the projections.* On `HZ_P(ℙ¹_k̄) = ℤ_ℓ` of a Kummer package the identity and
  the zero map are both `ℤ_ℓ`-linear, sending `1` to `1` and to `0`. For `f` the identity, the coefficient
  maps of a Kummer package are the identity (pullback of units along the identity, and the inclusions are
  monomorphisms), so `proj_n(pullZ(id)(x)) = proj_n(x)` for every `n`, and the limit law gives
  `pullZ(id) = id`: the zero map is excluded.
- *Unit pullback.* For `ℓ ≠ char k` a primitive `ℓ²`-th root of unity `ζ ∈ k̄` is a section of `F_2` over
  `Spec k̄`. Along the identity the coefficient map carries it to `ζ`, not to `1`; the trivial coefficient
  map, also additive, is excluded by the law of unit pullback.

### 10.2 Uniqueness and existence of the packages

Prove:

- (a) any two Picard packages are isomorphic compatibly with class maps and pullbacks; an inverse-image
  package is unique up to unique isomorphism; and any two Kummer packages are isomorphic compatibly with
  `c₁`, `cycleZ`, `cycleQ` and the Frobenius actions, `c₁` being determined in each by the extension
  classes of its Kummer sequences; so the headlines of §§10.3 and 10.5 hold for one choice iff for every
  choice;
- (b) the standard packages exist: `Pic_P X` the line-bundle classes, a line going to the class of the
  bundle with a frame `e_i` on each chart `U_i` and `e_j = g_ij·e_i` on `U_i ∩ U_j`, `F_n(X) = μ_(ℓⁿ)`,
  `HZ_P(X) = lim_n H²(X, μ_(ℓⁿ))` and `c₁` the Kummer class of EtaleCohomologyFoundations §0.9, up to a
  universal sign fixed by the convention for connecting maps, which changes no image; their `HZ_P`,
  `cycleQ` and Frobenius are `HZ`, `cl` and Frob of §1.1, through two comparisons at each finite level:
  the cohomology of `μ_(ℓⁿ)` as a sheaf of `ℤ/ℓⁿ`-modules, with values in the universe of `X`, in which
  §1.1 and EtaleCohomologyFoundations §0.9 are written, is the cohomology of its underlying sheaf of
  abelian groups, compatibly with pullback and with the connecting maps of the Kummer sequences
  (EtaleCohomologyFoundations §F.1, its finite-coefficient cohomology); and the lift of that abelian
  sheaf one universe up does not change its cohomology, compatibly with the same maps
  (SchemeAndStackFoundations §2.26, universe invariance of sheaf cohomology).

Route for (a): a Picard package is fixed by its class map, which is onto, and the coboundary criterion; an
inverse-image package is a left adjoint of the push-forward, unique up to unique isomorphism, with its
isomorphisms on constant sheaves fixed by the generators. In a Kummer package `F_n(X)` is the kernel of
`ℓⁿ` on `𝔾_m(X)` through a monomorphism, so the transition law and the law of unit pullback fix the
transition and coefficient maps; the projection, compatibility and limit laws make `HZ_P(X)` the inverse
limit of the `H²(X, F_n(X))`, and the projection equations fix `pullZ` from the finite levels. The
extension law fixes the bijection with `H¹(X, 𝔾_m(X))` on classes of lines, and the projections of `c₁`
fix `c₁`.

*Needs:* §§1.1 and 10.1; EtaleCohomologyFoundations §§0.9 and F.1; SchemeAndStackFoundations §§2.1 and
2.26.

**Checks.**

- An adic package whose transition maps are zero has `HZ_P = 0`, the inverse limit along zero maps. In a
  Kummer package the transition relation (the transition map followed by the inclusion into `𝔾_m` is `ℓ`
  times the inclusion one level up) excludes it: on `ℙ¹_k̄`, for `ℓ ≠ char k`, the inclusion of
  `μ_(ℓ^(n+1))` into `𝔾_m`, multiplied by `ℓ`, is nonzero for `n + 1 ≥ 2`.

### 10.3 The divisor headline in statement-file form

Prove:

- (a) given SurfaceTate(p) for every prime `p`: there is a Picard package `P` such that for every prime
  `ℓ` there is a Kummer package for `P` at `ℓ` with the following property: for every finite field `k`,
  every smooth projective `X` over `k` of Krull dimension at most two, every algebraic closure `Ω` of
  `k` and `ℓ ≠ 0` in `k`, the range of `cycleQ` is the subspace of `HQ_P(X_Ω)` fixed by
  `pullQ(Frob_X)`;
- (b) given SurfaceTate(p) for every prime `p`: the same with `cycleZ`, `HZ_P` and `pullZ`;
- (c) without SurfaceTate(p) as a hypothesis: the conclusions of (a) and (b) hold if, for every prime
  `p`, a geometric price over `𝔽̄_p` exists (ArithmeticTensorPrices §8.5) and the joint statements J6,
  J7 and J8 hold at `p`.

Locators: OAI26CC, `Comparator.tate_divisors_surface` and `Comparator.tate_divisors_surface_integral`.

Route: take the standard packages of §10.2 (b). Components of dimension at most one are §1.4 and those
of dimension two are SurfaceTate(p), combined by §1.3 (a); (b) follows by §1.2 (c), whose second half is
the target of MotivesAndAlgebraicCycles §7.2 that over a finite field rational divisor Tate implies
integral divisor Tate. (c) is the headline with the planar input and the joints as hypotheses: by
§9.1 (a), with §6.2 for the planar input, its hypotheses give SurfaceTate(p) for every `p`, and (a) and
(b) apply.

*Needs:* §§1.2–1.4, 6.2, 9.1 and 10.2; ArithmeticTensorPrices §8.5.

**Checks.**

- The file allows `X` of dimension zero or one and the empty scheme, where the statement holds without
  hypothesis (§1.4).

### 10.4 The function-field notions of the statement file

Define, after OAI26CC (FunctionFieldBSD.lean, the definitions before `Comparator.birch_swinnerton_dyer`),
for a Picard package `P` (§10.1):

- a *base* `B`: a finite field `k`, a scheme `X` and `π : X → Spec k` smooth, projective and geometrically
  connected, with `X` of Krull dimension one; `q = #k`. A *place* `v` is a closed point of `X`, with
  `q_v = #κ(v)` (`Nat.card`). `B` is *good* if `X` is integral and locally noetherian and every place has
  coheight one and a finite residue field. `K` is the function field of `X`, the stalk at the generic
  point `η`, with the maps from the local rings `O_(X,v)`;
- *completions*: for each place `v` a domain `Ô_v` with a ring isomorphism from the adic completion of
  `O_(X,v)` at its maximal ideal, a fraction field `K_v` of `Ô_v`, and a ring map `K → K_v` agreeing with
  `O_(X,v) → Ô_v`;
- *degrees* for `P`: a map `deg : Pic_P X → ℝ` such that, for every line `L` (§10.1) and every `a ∈ K^×`,
  the order at `v` (Mathlib `AlgebraicGeometry.Scheme.ord`) of `a·g_(vη)`, where the unit `g_(vη)` of `L`
  is its frame at `η` divided by its frame at `v` (§10.1), so that `a·g_(vη)` is the rational section `a`
  times the frame at `η` read in the frame at `v`, is nonzero for finitely many `v`, and `deg(cl L)` is the
  sum over `v` of `log(q_v)` times that order;
- an *abelian variety* over `K`: a `K`-scheme with a group-object structure, proper and geometrically
  integral; `A(K)` is its group of `K`-points, `rank A = finrank_ℤ A(K)`, and `A(K)_tors` its torsion;
- *algebraic triviality*: a class `L` on a `K`-scheme `Z` is algebraically trivial if, for some connected,
  separated, quasi-compact `K`-scheme `T` locally of finite type, some class on `Z × T` restricts to `L` at
  one `K`-point of `T` and to `0` at another;
- *`0`-families*: for a `K`-scheme `T`, a class `L ∈ Pic_P(A × T)` is a `0`-family if it restricts to `0`
  on `{0} × T` and, for every algebraically closed field `Ω`, every `Spec Ω → Spec K` and every `Ω`-point
  `t` of `T`, its pullback `L_t` to `A_Ω` along `t` is algebraically trivial over `Ω`;
- *duals*: for an abelian variety `D` and `L ∈ Pic_P(A × D)`, `Dual(D, L)` says that `L` is a `0`-family,
  that for every `K`-scheme `T` and every `0`-family `F` on `A × T` there is exactly one `f : T → D` with
  `(1 × f)^*L = F`, and that `(1 × m_D)^*L = (1 × pr₁)^*L + (1 × pr₂)^*L` on `A × D × D`;
- *models*: a model of `(Y, L)`, `L ∈ Pic_P Y`, is a proper `X`-scheme `𝒴` with `Y = 𝒴 ×_X Spec K` and a
  class on `𝒴` restricting to `L`, flatness not asked; a section `s` of `𝒴 → X` extends `y ∈ Y(K)` if it
  restricts to `y`, and `height(s)` is the degree of the pullback of that class along `s`;
- *Néron–Tate functions*: for a biadditive `h : A(K) × D(K) → ℝ`, `NT(h)` says that a model of
  `(A × D, L)` exists, that for every model every `K`-point of `A × D` has exactly one extending section,
  and that for every model, all `x ∈ A(K)`, `y ∈ D(K)` and all sections `s_n` extending `(nx, ny)`,
  `height(s_n)/n² → h(x, y)`;
- *regulators*: `Regulator(h, reg)` says that for `r = rank A` there are `x₁, …, x_r ∈ A(K)` and
  `y₁, …, y_r ∈ D(K)` whose images are bases of `A(K)/tors` and `D(K)/tors` with
  `reg = |det h(x_i, y_j)|`, which is `1` for `r = 0`;
- a *system of `H¹`-packages*: for every prime `ℓ` an adic package of degree one (§10.1) with `F_n(X)`
  isomorphic to the constant sheaf `ℤ/ℓⁿ`, compatibly with the reductions `ℤ/ℓ^(n+1) → ℤ/ℓⁿ` and with
  inverse images;
- *local data* at a place `v`: `C_v` an algebraic closure of `K_v`, `G_v = Aut(C_v/K_v)` and `O_v` the
  integral closure of `Ô_v` in `C_v`. An element `σ ∈ G_v` is *inertia* if for every `x ∈ O_v`,
  `σx ∈ O_v` and `σx − x` is not a unit, and *geometric* if for every `x ∈ O_v`, `σx ∈ O_v` and
  `(σx)^(q_v) − x` is not a unit. `K̄_v` is the algebraic closure of `K` in `C_v`, `A_v = A ×_K K̄_v`, `σ`
  acts on `HQ(A_v)` by `pullQ` along `id × Spec(σ|_(K̄_v))`, and `I_v ⊆ HQ(A_v)` is the subspace fixed by
  all inertia elements. `Setup(v)` says that `K̄_v` is an algebraic closure of `K`, that `O_v` is local
  and that a geometric element exists;
- *local polynomials*: `(P_v)_v` in `ℚ[t]` is a family of local polynomials for the system `T` and `A` if
  for every `v` and every prime `ℓ ≠ char K`, `HQ(A_v)` is finite-dimensional and, for every geometric
  `σ`, `I_v` is `σ`-stable and `P_v(t) = det(1 − (t/q_v)σ | I_v)` for all `t ∈ ℚ_ℓ`;
- *continuations*: for `num, den ∈ ℚ[t]` put `L(s) = num(q^(1−s))/den(q^(1−s))`, read as `0` where the
  denominator vanishes. `Continuation(P, num, den)` says that `den ≠ 0` and that for some real `c` and
  all `s` with `Re s > c`: `P_v(q_v^(1−s)) ≠ 0` for every `v`, `den(q^(1−s)) ≠ 0`, `L(s) ≠ 0`, and
  `∏_v P_v(q_v^(1−s))⁻¹` converges unconditionally to `L(s)` (Mathlib `HasProd`);
- *Néron models*: a Néron model `M` of `A` is a commutative group scheme over `X`, smooth, separated and
  quasi-compact, with `A = M ×_X Spec K` as groups, such that for every smooth `X`-scheme `T` every
  `X`-morphism `T ×_X Spec K → M` extends to exactly one `X`-morphism `T → M`. `c_v(M)` is the number
  (`Nat.card`) of connected components of the fibre of `M` over an algebraic closure of `κ(v)` that are
  fixed by every automorphism of that closure over `κ(v)`;
- *volume data* for `M`: a Zariski sheaf `Lie` of abelian groups on `X` whose sections over each affine
  open `U` are identified, additively and compatibly with restriction, with the `U[ε]`-points of `M`
  reducing to the zero section; naturals `d_i` with `#H^i_Zar(X, Lie) = q^(d_i)` and `d_i = 0` for
  `i > 1`; `c_v(M) ≠ 0` for every `v` and `c_v(M) = 1` for almost every `v`; and `χ = d₀ − d₁`;
- *restriction data* `R` for `A`: étale sheaves on `Spec K` and on each `Spec K_v` whose sections over `U`
  are the `K`-morphisms `U → A`, with restriction by composition; inverse-image packages for
  `Spec K_v → Spec K` whose coefficient maps are restriction of morphisms; and the induced maps `res_v` on
  `H¹`. `Ш(A/K; R)` is `⋂_v ker res_v ⊆ H¹(Spec K, A)`;
- the *formula*:
  `formula(R, D, reg, M, V) = (#Ш(A/K; R)·reg)/(#A(K)_tors·#D(K)_tors)·q^χ·∏_v c_v(M)`, with `Nat.card`
  for the orders and `finprod` for the product.

Prove the comparison with Layer 4: every base is good, a smooth connected scheme of dimension one over
a field being integral and noetherian with every closed point of coheight one, the residue fields of its
closed points being finite over the finite field `k`; the bases are the curves `B` of the Conventions,
with `K` their function field; every place satisfies the setup conditions, because the relative
algebraic closure of `K` in an algebraically
closed field is algebraically closed, the integral closure of a complete discrete valuation ring in an
algebraic extension of its fraction field is local, and the Frobenius of the residue field lifts to the
decomposition group; completions are the `K_v`; `deg` is `log q` times the degree of divisors; `Dual`
determines `A^∨` with its
Poincaré bundle; `NT` determines the pairing of §4.4; `Regulator` gives `Reg(A/K)`; a family of local
polynomials is `P_v(t) = P_v(A, t/q_v)` of §4.3; continuations are the rational continuation of §4.3 in
`q^(1−s)`; Néron models are those of NeronModelsAndSemistableAbelianVarieties §1.1; volume data give
`χ(B, Lie 𝒜)`; `Ш(A/K; R)` is `Ш(A/K)` for every choice of restriction data; and the formula is the right
side of BSD(A), `Nat.card` being `0` only when `Ш` is infinite.

*Needs:* §§4.1–4.5, 10.1 and 10.2; NeronModelsAndSemistableAbelianVarieties §§1.1 and 2.2; Mathlib
`AlgebraicGeometry.Scheme.ord`, `HasProd`.

**Checks.**

- For `A = Spec K`: `A(K) = 0`, `Ш = 0`, every `P_v = 1`, `num = den = 1` is a continuation, the Néron model is
  `X`, `Lie = 0`, `χ = 0`, every `c_v = 1`; the order is `0` and the formula is `1`.
- *Non-example.* For `A = Spec K`, `(num, den) = (0, 1)` is not a continuation: the Euler product is `1`,
  while `L = 0` violates `L(s) ≠ 0`. So the clause `L(s) ≠ 0` rules out the zero quotient.

### 10.5 The function-field headline in statement-file form

Prove, given SurfaceTate(p) for every prime `p`: there are a Picard package and a system of
`H¹`-packages such that every base is good and, with completions and degrees for it, every place
satisfies the setup conditions of §10.4 and, for every abelian
variety `A` over its function field there are restriction data and volume data for every Néron model with
the following: `Ш(A/K; R)` is finite; `A(K)` is finitely generated with finite torsion; a dual exists; for
every dual `rank A = rank D`, there is exactly one `h` with `NT(h)` and for it exactly one `reg` with
`Regulator(h, reg)`; a Néron model exists; there is exactly one family of local polynomials; every such
family has a continuation; and for all these data the continued `L` is meromorphic on `ℂ`, has order
`rank A` at `1`, the formula `c` is nonzero, and `L(s)/(s − 1)^(rank A) → c` (OAI26CC,
`Comparator.birch_swinnerton_dyer`).

Route: the standard packages of §10.2; §10.4 carries every clause to Layer 4 and gives the setup
conditions; finite generation and the
dual are §§4.4 and 4.1, existence of Néron models is NeronModelsAndSemistableAbelianVarieties §1.9,
uniqueness and existence of local polynomials and continuations are §4.3, and finiteness of `Ш`, the order
and the leading coefficient are §5.4.

*Needs:* §§4.1, 4.3, 4.4, 5.4, 10.2 and 10.4; NeronModelsAndSemistableAbelianVarieties §1.9.

### 10.6 The resolution statement

(R) is the statement that (R)_k of ResolutionInPositiveCharacteristic §2.3 holds for every perfect field
`k` of positive characteristic, and (R₀) the statement that (R₀)_k of ResolutionInPositiveCharacteristic
§8.1 holds for every such `k` in `Type`. In words, (R)_k asks: for every integral scheme `X` separated
and of finite type over `k`, every nonzero ideal sheaf `a` whose support `Z` contains every point with a
non-regular local ring and every finite set `M` of ideal sheaves supported in `Z`, there is an ideal sheaf
`I` with support `Z`, all of whose positive powers are integrally closed, whose blow-up `f : Y → X` is a
log resolution: `Y` is integral and smooth over `k`, `f` is proper and an isomorphism over `X ∖ Z`, which
is dense and smooth over `k`, and the complement of `f⁻¹(X ∖ Z)` is a strict normal crossings divisor
along which the pullbacks of `a` and of the members of `M` are monomial. (R₀)_k asks: for every integral
`X` projective over `k` and every nonempty open `U ⊆ X` smooth over `k`, there are an integral `Y` smooth
over `k` and a projective, dominant `f : Y → X` that is an isomorphism over `U`. Over a field, the
projectivity over `k` used there, a closed immersion over `k` into the `Proj` of the symmetric algebra of
a finite `k`-module, is that of §10.1, and the H-projective morphisms used there are the projective
morphisms of §10.1. ResolutionInPositiveCharacteristic §8.1 proves that (R)_k implies (R₀)_k for every
perfect field `k`, so (R) implies (R₀).

Locators: OAI26lib, Resolution/Statement.lean (`SupportedLogResolution`) for (R), and
FunctionFieldBSD/Resolution/Spec.lean (`Resolution.Available`) for (R₀), with its term from (R) in
FunctionFieldBSD/Resolution/Instance.lean.

(R) and (R₀) are named inputs: no statement here asserts them. No hypothesis bounds the dimension of
`X`: AdicCoefficientsAndComparisonsPartII §§0.11–0.12 state resolution in positive characteristic in
dimensions two and three, ResolutionInPositiveCharacteristic derives (R)_k from a graded affine
statement, GAR_k, that it takes as a named input, and (R) asks for resolution in every dimension. OAI26lib
has terms of its own for (R) and (R₀); none of the documents of OAI26TCD announces either, and the
manuscript cites resolution for threefolds and for excellent surfaces only.

*Needs:* ResolutionInPositiveCharacteristic §§2.3 and 8.1.

**Checks.**

- In dimension one (R₀) holds without (R): for an integral projective curve `X` over `k` and a smooth
  open `U`, the normalisation `Y → X` is finite, hence projective, and an isomorphism over `U`, and `Y`
  is a regular curve, smooth over the perfect field `k` (SchemeAndStackFoundations §4.13).

### 10.7 The joints of the formal route

For a Picard package `P`, a system `T` of `H¹`-packages, a good base `B` with function field `K` and
completions, degrees `d`, an abelian variety `A` over `K`, restriction data `R` and volume data `V(M)` for
every Néron model `M` (§10.4), write (1)–(9) for the clauses of the conclusion of §10.5:

- (1) `Ш(A/K; R)` is finite;
- (2) `A(K)` is finitely generated;
- (3) `A(K)_tors` is finite;
- (4) `Dual(D, L)` for some `(D, L)`;
- (5) for every such `(D, L)`: `rank A = rank D`, there is exactly one `h` with `NT(h)` for `d`, and for each
  such `h` exactly one `reg` with `Regulator(h, reg)`;
- (6) a Néron model exists;
- (7) there is exactly one family of local polynomials for `T` and `A`;
- (8) each such family has a continuation `(num, den)`;
- (9) for every dual `(D, L)`, every `h` with `NT(h)`, every `reg` with `Regulator(h, reg)`, every family `P`
  of local polynomials, every continuation `(num, den)` of `P` and every Néron model `M`, with
  `L(s) = num(q^(1−s))/den(q^(1−s))` and `c = formula(R, D, reg, M, V(M))`: `L` is meromorphic on `ℂ`,
  its meromorphic order at `1` is `rank A`, `c ≠ 0`, and `L(s)/(s − 1)^(rank A) → c` as `s → 1`,
  `s ≠ 1`.

Prove (a) and (c). (b), the second joint of the formal route, is a named input: no statement here
asserts it.

- (a) given (R) (§10.6): there are `P` and a system `T` of `H¹`-packages such that every base `B` is good
  and, with `K` its function field, there are completions and degrees `d` with `Setup(v)` for every
  place `v`, and for every abelian variety `A` over `K` there are restriction data `R` such that, if for
  some prime `ℓ` (`ℓ = char K` allowed) the `ℓ`-primary part of `Ш(A/K; R)` is finite, then there are
  volume data `V(M)` for every Néron model `M` with (1)–(9);
- (b) given `(P_L)` (§6.3) and (R): for every good base `B`, all completions of `B`, every abelian
  variety `A` over `K` and all restriction data `R` for `A`, there is a prime `ℓ ≠ char K` with the
  `ℓ`-primary part of `Ш(A/K; R)` finite;
- (c) the conclusion of (a) holds without (R).

Locators: OAI26lib, FunctionFieldBSD/LFunctions/KatoTrihan.lean (`KatoTrihan`) for (a) and
FunctionFieldBSD/TateShafarevich/Spec.lean (`MinSha`) for (b), combined in
FunctionFieldBSD/LFunctions/BirchSwinnertonDyer.lean and carried to the notions of the statement file in
FunctionFieldBSD/StatementComparison/BirchSwinnertonDyer.lean.

Route. The formal library has no declaration with the statement (a) or (b): its two classes are stated
for its own bases, group schemes and `Ш`, and only their combination is carried to the notions of
§10.4, with two further class inputs, on the local Galois groups and on heights from proper models. So
(a) and (b) are this roadmap's transcriptions of the two classes, the passage between the library's `Ш`
and `Ш(A/K; R)` for every `R` being §10.4. No route to (b) is written here; the only proof known is
OAI26lib's, which derives (b) from finiteness of the `ℓ`-primary part of `H²(Y, 𝔾_m)` for smooth
projective `Y` of dimension at most two over finite fields, itself obtained there through `(P_L)` and the
library's own forms of the joints of Layers 7–8, together with (R₀) on a surface. (c) is the theorem of
Kato and Trihan in the notions of §10.4: take the standard packages of §10.2 and the completions of
§10.4, so that every base is good and every place satisfies `Setup(v)`. Given one finite primary part
of `Ш(A/K; R) = Ш(A/K)`, §5.3 gives BSD(A) and the finiteness of `Ш(A/K)`; finite generation and the
dual are §§4.4 and 4.1, Néron models exist by NeronModelsAndSemistableAbelianVarieties §1.9, local
polynomials and continuations are §4.3, and §10.4 carries these and BSD(A) to (1)–(9), with volume data,
as in §10.5 with §5.3 in place of §5.4. (a) follows from (c).

*Needs:* §§4.1, 4.3, 4.4, 5.3, 6.3, 10.2, 10.4 and 10.6; NeronModelsAndSemistableAbelianVarieties §1.9.

**Checks.**

- For `A = Spec K`, `Ш(A/K; R) = 0`, so every primary part is finite; the conclusion of (b) holds with
  any `ℓ ≠ char K`, and (c) gives (1)–(9) with the values of the Checks of §10.4.

### 10.8 The function-field headline on the formal route

Prove, given `(P_L)` (§6.3), (R) (§10.6) and §10.7 (a) and (b): there are a Picard package `P` and a
system `T` of `H¹`-packages such that every base `B` is good and, with `K` its function field, there are
completions and degrees `d` with `Setup(v)` for every place `v`, and for every abelian variety `A` over
`K` there are restriction data `R` and volume data `V(M)` for every Néron model `M` with (1)–(9) of §10.7
(OAI26CC, `Comparator.birch_swinnerton_dyer`).

Route. Take the data of §10.7 (a). For `A`, §10.7 (b) gives `ℓ ≠ char K` with the `ℓ`-primary part of
`Ш(A/K; R)` finite, and §10.7 (a) then gives `V` and (1)–(9). The formal library's last internal step is
the same (FunctionFieldBSD/LFunctions/BirchSwinnertonDyer.lean).

§10.5 has the same conclusion given SurfaceTate(p) for every `p` instead. The headline is existential in
the packages, completions, degrees, restriction data and volume data, whose choice does not change the
conclusion (§§10.2 and 10.4); `L` is any quotient of polynomials in `q^(1−s)` equal on a right half-plane
to the Euler product over all places, bad ones included, with local factors on inertia invariants;
heights come from proper, possibly non-flat models and use the class of a dual pair itself; the
regulator is an absolute determinant; `Ш` includes its `p`-primary part; and `c ≠ 0` excludes the value
`0` that `Nat.card` gives an infinite `Ш`.

*Needs:* §§6.3, 10.6 and 10.7.

**Checks.**

- For `A = Spec K` the conclusion is the Check of §10.4: the order is `0` and `c = 1`.

### Examples

The zero abelian variety; the empty scheme and `ℙ¹` in the divisor headline; a curve for the resolution
statement (R₀).

### Dependencies

§10.1 uses §1.1 and Mathlib's sheaf cohomology on the small étale site. §10.2 uses §§1.1 and 10.1,
EtaleCohomologyFoundations §§0.9 and F.1 and SchemeAndStackFoundations §§2.1 and 2.26 (universe
invariance of sheaf cohomology). §10.3 uses §§1.2–1.4, 6.2, 9.1 and 10.2 and ArithmeticTensorPrices §8.5. §10.4 uses §§4.1–4.5, 10.1 and 10.2, NeronModelsAndSemistableAbelianVarieties §§1.1 and
2.2 and Mathlib's orders of vanishing and unconditional products. §10.5 uses §§4.1, 4.3, 4.4, 5.4, 10.2 and
10.4 and NeronModelsAndSemistableAbelianVarieties §1.9.
§10.6 uses ResolutionInPositiveCharacteristic §§2.3 and 8.1. §10.7 uses §§4.1, 4.3, 4.4, 5.3, 6.3, 10.2,
10.4 and 10.6 and NeronModelsAndSemistableAbelianVarieties §1.9. §10.8 uses §§6.3, 10.6 and 10.7.

## Downstream consumers

- PlanarPricesInPositiveCharacteristic §6.3 provides for every prime `p` the planar input
  `(P′)_p` of §6.1.
- RankTestsAndBlockApproximation §§7.3 and 8.7 treat the formal library's form of the
  rank-test exclusion, whose form in the manuscript is the joint statement J6 of §7.3.
- RankGapsOnThickCrossesPartII, NoPatchRuleByDiagonalization and BooleanCircuitsAndBitArithmetic are
  written for the two headlines of the statement files, §§10.3 and 10.5, as end goals.

## Scope and ownership

This roadmap owns:

- the Kummer-class predicates over finite fields, the surface statement SurfaceTate(p) and the case of
  dimension at most one (Layer 1);
- the consequences of the divisor statement for one variety over a finite field: independence of `ℓ`, the
  pole order, finiteness of the Brauer group and the Artin–Tate formula, with the flat and crystalline
  statements at `p` they use (Layer 2). The pole order and the Artin–Tate formula need the zeta factors
  of WeilConjectures, which builds on MotivesAndAlgebraicCycles;
- the reductions of de Jong–Morrow and Ambrosi–Kahn, Morrow's variational theorem for divisors, and their
  consequences in characteristic `p` (Layer 3), which need PadicDifferentialEquationsAndRigidCohomology,
  a roadmap that also builds on MotivesAndAlgebraicCycles;
- the Tate–Shafarevich group with all places, the L-function with all Euler factors, the regulator, the
  Tamagawa and Lie factors and the Birch–Swinnerton-Dyer predicate for abelian varieties over global
  function fields (Layer 4). HeightsRationalPointsAndObstructions §1.3 and SelmerIwasawaCohomology
  define `Ш` over number fields only;
- the Artin–Grothendieck comparison, finiteness of `Ш` and the formula given SurfaceTate(p), and the
  theorem of Kato and Trihan with the comparison of its normalization with that of Layer 4 (Layer 5);
- the statements of the planar input, of its library form `(P_L)` and of the joint statements J6–J8,
  and the deduction of SurfaceTate(p) from them (Layers 6–9), with the classification of pointed
  `μ_n`-gerbes by the groups of a pair (§8.1). That classification is not special to this roadmap: it
  belongs with the gerbes of AlgebraicModuliForArithmeticGeometry Layer 4, and §8.1 states it because
  the groups of a pair it uses are those of TwistedBundlesAndHermitianPencils §4.3;
- the statement-file packages, their uniqueness and the two statement-file headlines, the two joints of
  the library's route and the function-field headline on that route (Layer 10).

It leaves to other roadmaps, by section:

- the predicate "Tate in codimension p", its finite-extension API and the implication from rational to
  integral divisor Tate over finite fields: MotivesAndAlgebraicCycles §7.2. That section also records, as
  proof targets, the equivalence, for a surface fibred with connected fibres over a curve with smooth
  generic fibre of Jacobian `J`, of divisor Tate, finiteness of the Brauer group, finiteness of `Ш(J)`
  and BSD for `J`. This roadmap proves three arrows of it in other forms: §2.2 proves that divisor Tate
  at one `ℓ` makes the whole group `H²(Y, 𝔾_m)` finite, its `p`-part included, for every smooth
  projective `Y` over a finite field, fibred or not, of every dimension; §5.1 (b) proves the isomorphism
  `Br(Y) ≅ Ш(J/K)` for regular models with a section; and §5.3 proves that finiteness of one primary part
  of `Ш(A/K)` gives BSD(A) for every abelian variety `A`, with the L-function, `Ш` and the formula of
  Layer 4, which MotivesAndAlgebraicCycles §7.2 does not define. The converse arrows, from finiteness of
  the Brauer group or of
  `Ш(J)` back to divisor Tate and from BSD for `J` to the other three, and the equivalence itself remain
  MotivesAndAlgebraicCycles §7.2's. The domain of MotivesAndAlgebraicCycles §7.2 is smooth projective;
  §3.3 (b) carries the integral
  statement over finite fields to smooth proper varieties by the Kummer argument from the open-variety
  statement of §3.2 (b), and through MotivesAndAlgebraicCycles §7.2 only in the projective case;
- Weil cohomology, cycle classes and the étale and crystalline realizations: MotivesAndAlgebraicCycles
  §§2.2, 2.4, 2.7 and 2.9; Kummer classes, traces, finite traces, finite-coefficient cohomology, adic
  realizations, continuous actions, topological invariance, purity, weak Lefschetz and Nagata
  compactification: EtaleCohomologyFoundations §§0.8, 0.9, 0.11, F.0.4, F.1, F.3, F.4.2–F.4.6, F.6, F.7
  and G.2; numerical classes and the finiteness of
  numerically trivial classes over finite fields: AlgebraicModuliForArithmeticGeometryPartII §§1.2 and
  2.12; crystalline cohomology, crystalline weak
  Lefschetz, base change and the logarithmic Hodge–Witt sheaves: CrystallineCohomology §§CR.3.2–CR.3.5,
  CR.4.7 and CR.4.8;
- zeta factors and purity: WeilConjectures §§1.4 and 3.2; traces of powers and characteristic power
  series, weights, purity for proper smooth varieties, hard Lefschetz and the orthogonality of invariant
  and vanishing cohomology: DeligneWeightsAndPurity §§0.10, 7.12, 7.15, 8.3, 9.6 and 9.12; Lefschetz
  pencils and Deligne's least common multiple theorem: LefschetzPencilsAndVanishingCycles §§3.4, 3.5 and
  5.11; the trace formula: InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3; Lang's theorem:
  ReductiveGroupsPartII §RG2.3.7;
- Néron models, invariant differentials, component groups, the Chevalley decomposition and local Euler
  polynomials: NeronModelsAndSemistableAbelianVarieties §§1.1, 1.9, 1.11, 2.2, 2.3 and 5.6,
  ArithmeticGaloisRepresentations §6.3; function-field heights, Lang–Néron and
  positivity: HeightsRationalPointsAndObstructions §§0.10, 0.19, 0.21, 1.10 and 1.11; duals and Jacobians:
  JacobianChallenge §§D.8, E.3 and E.4, and abelian varieties as closed subvarieties of Jacobians of
  curves: JacobianChallenge §E.8 (NeronModelsAndSemistableAbelianVarieties §3.10 states the isogeny form, a
  Jacobian isogenous to `A × B`; the kernel argument of §5.2 uses the closed immersion); Poincaré
  reducibility: AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5;
- resolution of excellent surfaces: AdicCoefficientsAndComparisonsPartII §0.11;
- geometric prices: ArithmeticTensorPrices §§8.5, 9.2 and 9.3; spectral points: AsymptoticSpectra §§1.2
  and 3.1. SpectralPointsOfPlacedTensors defines spectral points on a party set and the wires `E_ab(q)`
  in the same way; this roadmap uses those definitions through the two roadmaps, and its grouping of
  legs, wires and placed tensors (SpectralPointsOfPlacedTensors §§1.1–1.3) for `(P_L)`; dual-test
  prices, their objects, dual tests, asymptotic order and laws, over every field and set of sites: ArithmeticTensorPricesPartII §8.4, of
  which §6.3 states the case of a field of characteristic `p` on `ℝ²`, and `(P_L)` the existence there of one
  with Euclidean wire pseudometric; the description of a dual test over a field that is not a number field
  as membership in a span: Mathlib `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff`, read through
  the definition of short elements in ArithmeticTensorPricesPartII §8.4, which §6.3 uses and does not state;
- the resolution statements (R)_k and (R₀)_k over a perfect field `k` and the implication from the first
  to the second: ResolutionInPositiveCharacteristic §§2.3 and 8.1, of which (R) and (R₀) of §10.6 are the
  conjunctions over the perfect fields of positive characteristic;
- gerbes and root stacks: AlgebraicModuliForArithmeticGeometry §§4.1–4.3 and SchemeAndStackFoundations
  §1.21; limits of schemes, strict local rings, the recognition of henselizations, henselian lifting and
  Néron–Popescu desingularization, pullback on sites, the Leray spectral sequence,
  quasi-coherent cohomology, the comparison of fppf and étale cohomology, the Kummer sequences,
  Hochschild–Serre, cohomology with supports, the cohomological Brauer group, Picard groups and divisor
  classes, norms of line bundles, Stein factorization, generic flatness, regular schemes and
  Bertini's theorem, alterations, de Jong's alteration theorem, G-rings under henselization and
  completion, Chow groups with `Pic = CH¹`, the Chow blow-up formula and the Hodge index theorem:
  SchemeAndStackFoundations §§0.9, 0.12, 0.13, 0.14, 0.15, 0.31, 2.1, 2.2, 2.6, 2.7, 2.10, 2.11, 2.15,
  2.22, 3.4, 3.5, 4.9, 4.12, 4.13, 4.16, 4.19, 5.1, 5.7 and 5.10, and the universe invariance of sheaf
  cohomology, SchemeAndStackFoundations §2.26;
- twisted modules of a given weight on `μ_n`-banded gerbes, with weights adding under tensor products and
  weight-zero modules descending: HeightsRationalPointsAndObstructions §2.6a, whose weight is the charge of
  §8.1;
- the cohomology of a pair `(Y, Z)`, its map to the cohomology of `Y`, its long exact sequence,
  functoriality for maps of pairs and `ℓ`-adic limits: TwistedBundlesAndHermitianPencils §4.3.

Outside this roadmap: the proofs of the joint statements J6–J8, which occupy the manuscript's Parts I
and II, proofs of `(P_L)`, of (R) and of the joint §10.7 (b), and the manuscript's second
computation of the leading coefficient through Weil-étale
cohomology (OAI26TCD, §13.2), which the route of Layer 5 does not need. Tate classes in codimension at
least two other than one-cycles, and characteristic zero, are not treated.

**Provenance of the formal statements.** The formal library that accompanies the manuscript (OAI26lib)
reaches the function-field headline by another route, which §§10.6–10.8 record: it uses the planar
statement `(P_L)` of §6.3 for every field of characteristic `p` (its class `Prices.Existence`) and the
resolution statement (R) of §10.6 in every dimension (`SupportedLogResolution`), for which it supplies
its own terms, and two joints that §10.7 transcribes from its classes. On that route (R₀) is used at
call sites of unbounded dimension, while AdicCoefficientsAndComparisonsPartII §§0.11–0.12 state
resolution in dimensions two and three only. Only §10.7 (a) and (b) and §10.8
take `(P_L)` or (R) as hypotheses. The route of Layer 5 uses only SurfaceTate(p) and published
theorems, and that of Layer 9 the planar input `(P′)_p` of §6.1, the one the manuscript uses.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory.Sheaf.H` (Ext from the constant sheaf) and `AlgebraicGeometry.Scheme.smallEtaleTopology`,
  for the finite levels and the statement-file packages (§§1.1, 10.1).
- `ContinuousCohomology.tateShafarevich` (RepresentationTheory/Homological/ContCohomology/Sha.lean): the
  intersection of the kernels of restriction to the absolute Galois groups of a family of field
  extensions; used in degree one for the completions (§4.2). It quantifies over an arbitrary family of
  fields; the family of all completions is the choice made here.
- `meromorphicOrderAt`, for the order of `L(A, s)` at `s = 1` (§4.3).
- `MeasureTheory.Measure.addHaarMeasure` (MeasureTheory/Measure/Haar/Basic.lean), for the Haar measures
  of the comparison of §5.3 (b).
- `AlgebraicGeometry.Scheme.ord` (AlgebraicGeometry/OrderOfVanishing/Basic.lean), the order of a rational
  function at a point, and `HasProd`, unconditional convergence of products, for the degrees and
  continuations of §10.4.
- `Subspace.forall_mem_dualAnnihilator_apply_eq_zero_iff` (LinearAlgebra/Dual/Lemmas.lean): for a subspace
  `W` of a vector space `V` over a field and `v ∈ V`, every linear functional vanishing on `W` vanishes at
  `v` iff `v ∈ W`; with `W` the span of a finite set of tensors on an index set `X`, the span form of a dual
  test outside number fields (§6.3).

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.LineBundleClass` (AlgebraicGeometry/LineBundle/Class.lean): Picard groups.
- `TauCeti.AlgebraicGeometry.AbelianVariety` (AlgebraicGeometry/AbelianVariety/Basic.lean): abelian
  varieties.
- `TauCeti.IsFunctionField` (FieldTheory/FunctionField/Basic.lean), `TauCeti.Place` and
  `TauCeti.Place.degree` (FieldTheory/FunctionField/Place/Basic.lean), `TauCeti.Place.Completion`
  (FieldTheory/FunctionField/Place/Completion/Basic.lean): global function fields, places, degrees
  and completions.
- `TauCeti.Divisor.degree_principal` (FieldTheory/FunctionField/Divisor/ProductFormula.lean): the
  principal divisor of a nonzero element of a function field has degree zero, with places weighted by
  their degrees; the product formula used in §5.3.
- `TauCeti.CoordTensor` and `TauCeti.CoordTensor.restrictLE` (LinearAlgebra/CoordTensor/Basic.lean),
  `TauCeti.asymptoticSpectrum` (Algebra/Order/AsymptoticSpectrum/Spectrum.lean): tensors on a finite
  party set, restriction and spectral points (Layer 6).
- `TauCeti.subsingleton_brauerGroup_of_finite` (Algebra/BrauerGroup/Trivial.lean): the Brauer group of a
  finite field is trivial (a Check of §2.2).

### From TauCetiRoadmap.MotivesAndAlgebraicCycles

§0.4 (algebraic equivalence), §2.2 (classical Weil cohomology: Poincaré pairings and cycle classes
compatible with products and degrees), §2.4 (`cycleClassFromChern` and the leading-term formula), §2.7
(the étale realization, its Kummer Tate line and the trace normalization), §2.9 (the crystalline
realization, its Poincaré duality, Gysin maps with their projection formula, the compatibility (b′) of
cycle classes with pushforward, the curve statements and the Frobenius on cycle classes) and
§7.2 (Tate in codimension `p`, its finite-extension norm and rational ⇒ integral divisor Tate over finite
fields, assumed as stated there).

### From TauCetiRoadmap.EtaleCohomologyFoundations

§0.8 (the trace of a finite locally free morphism: composed with pullback it is multiplication by the
rank, and it carries Kummer classes to Kummer classes of norms; used in §3.2), §0.9 (Kummer first Chern
classes at finite level), §0.11 (the smooth trace and curve duality), §F.1 (finite-coefficient
cohomology: the cohomology of a sheaf of modules over a finite coefficient ring and its pullbacks are
identified, on bounded-below derived categories, with those of the underlying sheaf of abelian groups, so
that connecting maps correspond; used in §10.2), §F.0.4
(étale topological invariance), §F.3 (finiteness), §F.4.2 (classical adic realization and finite-level
limits), §F.4.4 (integral finiteness), §F.4.5 (rational realization and finite dimension), §F.4.6
(continuous Galois actions), §F.6 (smooth purity and Gysin maps), §F.7 (weak Lefschetz, used in degree
zero in §3.5), §G.2 (Nagata compactification: a separated morphism of finite type to a quasi-compact
quasi-separated scheme factors as an open immersion followed by a proper morphism; used in §3.2).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.9 (limits of schemes and spreading out), §0.12 (étale neighbourhoods and strict local rings), §0.13
(ind-étale algebras and the recognition of the henselization of a pair; used in §4.2), §0.14
(henselian pairs and lifting along smooth algebras), §0.15 (Néron–Popescu desingularization), §1.21 (root
stacks), §2.1 (pullback on sites), §2.2 (the Leray spectral sequence; used in §5.1), §2.6 (quasi-coherent
cohomology), §2.7 (cohomology with supports: the localization sequence, excision and flat excision; used
in §5.3), §2.10 (fppf and étale cohomology of smooth groups), §2.11 (the Kummer sequences, fppf
included), §2.15 (Hochschild–Serre), §2.22 (the cohomological Brauer group), §3.4 (Picard groups and
divisor classes), §3.5 (norms of line bundles along finite locally free morphisms, with `sectionNorm`),
§4.9 (Stein factorization and Zariski's connectedness theorem, `f_*O_X = O_Y` for a proper `f` of
Noetherian schemes giving geometrically connected fibres; used in §5.1), §4.12 (generic flatness over
an integral base), §4.13 (regular schemes, the regular locus of a scheme
locally of finite type over a perfect field is its smooth locus, resolution of curves and Bertini's
theorem over an infinite field), §4.16 (alterations, finite over a nonempty open subscheme of the base),
§4.19 (de Jong's alteration theorem), §5.1 (Chow groups and `Pic = CH¹`), §5.7
(the Chow blow-up formula `chow_blowup_formula`), §5.10 (Hodge index on surfaces), §0.31 (the
completion map of the henselization of a ring of finite type over `ℤ` is regular; used in §4.2), and
§2.26 (universe invariance of sheaf cohomology: for a site whose
topology has an essentially small dense subsite, such as the small étale site of a scheme, and a sheaf
`G` of abelian groups with values in a universe `u`, the lift of `G` to the universe `u + 1` induces
isomorphisms on Mathlib's `CategoryTheory.Sheaf.H` in every degree, natural in `G` and compatible with
connecting maps and with pullback along morphisms of sites; used in §10.2).

### From TauCetiRoadmap.PurityForFlatCohomology

§7.4 (regular local rings are factorial).

### From TauCetiRoadmap.WeilConjectures

§1.4 (the cohomological expression of `Z(X, T)`) and §3.2 (integral, `ℓ`-independent factors `P_i` with
reciprocal roots of absolute value `q^(i/2)`).

### From TauCetiRoadmap.DeligneWeightsAndPurity

§0.10 (the characteristic power series `det(1 − tF)` and the traces of the powers of `F`; used in §4.3),
§7.12 (weight bounds for `Hⁱ_c` and `Hⁱ` over a finite field), §7.15 (purity for proper smooth
varieties over a finite field: the Frobenius eigenvalues on `Hⁱ` are Weil numbers of weight `i`; used in
§3.3), §8.3 (generic mixedness of `R^i f_*`),
§9.6 (hard Lefschetz over an algebraically closed field, Galois-equivariant for a model over a subfield),
§9.12 (invariant and vanishing cohomology of a hyperplane section are orthogonal complements).

### From TauCetiRoadmap.InverseGaloisAndArithmeticFundamentalGroups

§IG.0.T3 (the rational constructible trace formula for all powers of Frobenius).

### From TauCetiRoadmap.LefschetzPencilsAndVanishingCycles

§3.4 (existence of Lefschetz pencils after a Veronese embedding), §3.5 (characteristic two and finite
fields), §5.11 (Frobenius polynomials of the fibres: Deligne's least common multiple theorem).

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.7.7 (equality of crystalline and `ℓ`-adic Weil factors, Katz–Messing).

### From TauCetiRoadmap.CrystallineCohomology

§CR.3.2 (base change), §CR.3.3 (cup products, `c₁` and the Leray spectral sequence), §CR.3.4 (Frobenius
and Künneth), §CR.3.5 (crystalline weak Lefschetz with bounded line-bundle cohomology), §CR.4.7 (the
crystalline comparison, Frobenius and slopes), §CR.4.8 (logarithmic Hodge–Witt sheaves and the exact
sequences of Illusie and Shiho).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometryPartII

§1.2 (the numerical group of a proper scheme over a field is free of finite rank), §2.12 (over an
algebraic extension of a finite field, numerically trivial line bundles have finite order).

### From TauCetiRoadmap.ReductiveGroupsPartII

§RG2.3.7 (Lang's theorem for smooth connected groups over a finite field).

### From TauCetiRoadmap.NeronModelsAndSemistableAbelianVarieties

§1.1 (the Néron mapping property), §1.9 (existence over Dedekind schemes), §1.11 (the
invariant-differential lattice `ω`, whose dual is `Lie 𝒜`), §2.2 (component groups), §2.3 (the Chevalley
decomposition of the identity fibre), §5.6
(integrality and `ℓ`-independence of local Euler polynomials over a nonarchimedean local field, equal
characteristic included).

### From TauCetiRoadmap.ArithmeticGaloisRepresentations

§6.3 (the local Euler factor `det(1 − TΦ_v)` on inertia invariants of `V_ℓ(A)^∨`).

### From TauCetiRoadmap.HeightsRationalPointsAndObstructions

§0.10 (polarized function fields, weights `deg v`), §0.19 (Néron–Tate heights), §0.21 (the bilinear form and
its Poincaré comparison), §1.0a (points of abelian varieties), §1.10 (Lang–Néron), §1.11 (the height kernel
over a function field), §2.6a (twisted modules of weight `i ∈ ℤ/n` on a `μ_n`-banded fppf gerbe over a
noetherian scheme, with weights adding under tensor products and weight-zero modules descending; the
charges of §8.1).

### From TauCetiRoadmap.JacobianChallenge

§D.8 (the Jacobian over any field), §E.3 (the dual abelian variety and Poincaré bundle), §E.4 (duality
API), and §E.8 (abelian varieties in Jacobians of curves: for an
abelian variety `A` of dimension `g ≥ 1` over an infinite field there is a smooth projective
geometrically connected curve `Γ ⊂ A^∨` through `0`, a complete intersection of `g − 1` members of a
very ample linear system, such that restriction of line bundles `A ≅ Pic⁰(A^∨) → Pic⁰(Γ) = Jac(Γ)` is a
closed immersion; used in §5.2).

### From TauCetiRoadmap.AbelianSchemesAndArithmeticModuli

§A6.3 (images of homomorphisms) and §A6.5 (Poincaré complete reducibility).

### From TauCetiRoadmap.AdicCoefficientsAndComparisonsPartII

§0.11 (universal resolvability of quasi-excellent surfaces).

### From TauCetiRoadmap.ResolutionInPositiveCharacteristic

§2.3 (log resolutions by one blow-up and the statement (R)_k over a perfect field `k`) and §8.1 (the
statement (R₀)_k and the implication from (R)_k to (R₀)_k for every perfect field `k`), for the named inputs
(R) and (R₀) of §10.6; neither statement is asserted there or here.

### From TauCetiRoadmap.FunctionFieldArithmetic

§0.2 (a function field over a finite field with exact constants has a divisor of degree one).

### From TauCetiRoadmap.SpectralPointsOfPlacedTensors

§1.1 (grouping of legs along maps of party types), §1.2 (labels and binary wires), §1.3 (placed tensors,
their products and restriction), for the placed tensors of `(P_L)` (§6.3); §1.2 also for the wires
`w_xy` of §6.1.

### From TauCetiRoadmap.ArithmeticTensorPrices

§8.5 (geometric prices), §9.2 (b) (labels and wires), §9.3 (b)–(c) (prices for the trivial absolute value
are scaled logarithms of spectral points, with wire pseudometric the Euclidean distance and shared-bit
price `V₁`).

### From TauCetiRoadmap.ArithmeticTensorPricesPartII

§8.4 (dual-test prices over a field on a set of sites: placed tensors as objects, short elements, which
are all elements of a field that is not a number field, words, dual tests, asymptotic spanning, the
asymptotic order and the laws of a dual-test price, with its wire pseudometric), for the form of `(P_L)`
in §6.3, over fields that are not number fields. Its part (d), an existence statement in characteristic
`0`, is not used.

### From TauCetiRoadmap.AsymptoticSpectra

§1.2 (the duality theorem and asymptotic spectra) and §3.1 (restriction and tensor rank).

### From TauCetiRoadmap.AlgebraicModuliForArithmeticGeometry

§4.1 (gerbes), §4.2 (bandings), §4.3 (neutralizations and the `H²` classification).

### From TauCetiRoadmap.TwistedBundlesAndHermitianPencils

§4.3 (pairs `(Y, Z)` and their groups `Hⁱ(Y, Z; A) = Hⁱ(Y, j_!j^*A)`, with the map to `Hⁱ(Y, A)`, the long
exact sequence, pullback along maps of pairs and the groups `Hⁱ(Y, Z; ℤ_ℓ(1))`), for the pointed classes of
§8.1 and the class `α` of §8.4.

## References

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19, 2026
  edition, OpenAI Math Release preprint, not peer reviewed. Main Theorem, Theorems 1.1, 1.2, 2.7, 2.20,
  3.11, 5.1, Lemmas 2.12, 3.1, 13.1, Proposition 13.2, Corollary 14.1, §§3.5.1, 12.4, 13.2, Definitions
  2.1–2.6, 2.18 and 3.2–3.10.
- **OAI26CC.** OpenAI, statement files TateDivisorsSurface.lean and FunctionFieldBSD.lean
  (`Comparator.tate_divisors_surface`, `Comparator.tate_divisors_surface_integral`,
  `Comparator.birch_swinnerton_dyer`), 2026. In the files these names lie in the namespace
  `OAI.ArithmeticGeometry.FunctionField`, which this README omits throughout.
- **OAI26lib.** OpenAI, the formal library accompanying the OpenAI Math Release preprints, 2026,
  consulted as text for the provenance note and as the locator of `(P_L)` (§6.3), of (R) and (R₀)
  (§10.6) and of the classes that §10.7 transcribes.
- **GEI21.** T. H. Geisser, *Tate's conjecture and the Tate–Shafarevich group over global function
  fields*, J. Inst. Math. Jussieu 20 (2021); arXiv:1801.02406v2. Theorem 1.1, Corollary 5.4.
- **GS20.** T. H. Geisser and T. Suzuki, *A Weil-étale version of the Birch and Swinnerton-Dyer formula
  over function fields*, J. Number Theory 208 (2020); arXiv:1812.03619v2. Conjectures 2.1, 2.2,
  Propositions 3.2, 4.1–4.4, Corollary 4.5.
- **MOR19.** M. Morrow, *A variational Tate conjecture in crystalline cohomology*, J. Eur. Math. Soc. 21
  (2019); arXiv:1408.6783v2. Theorem 1.4 (Theorem 0.2), Corollary 1.5, Theorem 2.6, Corollary 3.4,
  Proposition 4.1, Lemma 4.2, Theorem 4.3.
- **AMB18.** E. Ambrosi, *A note on the behaviour of the Tate conjecture under finitely generated field
  extensions*, Pure Appl. Math. Q. 14 (2018); arXiv:1810.06480v3. Corollaries 1.2.2, 1.2.3.
- **KAH23.** B. Kahn, *Sur la conjecture de Tate pour les diviseurs*, Essent. Number Theory 2 (2023);
  arXiv:2205.05287v3, whose numbering is cited. Théorème 1 and its proof, Théorème 2 and its proof,
  Proposition 2 (a), (b) and the end of its proof, Lemme 3, Proposition 3 and its proof, Remarque 1.
- **CTS09.** J.-L. Colliot-Thélène and T. Szamuely, *Autour de la conjecture de Tate à coefficients `ℤ_ℓ`
  pour les variétés sur les corps finis*, arXiv:0902.1666v3. §2.
- **MILJV.** J. S. Milne, *Jacobian varieties*, in G. Cornell and J. H. Silverman (eds.), *Arithmetic
  Geometry*, Springer (1986), Chapter VII. Theorem 10.1 and its proof, pp. 198–200.
- **TAT66.** J. Tate, *On the conjectures of Birch and Swinnerton-Dyer and a geometric analog*, Séminaire
  Bourbaki, Exposé 306 (1964–1966). §1, Theorem 3.1, §4 Conjecture (C), Theorem 5.2.
- **MIL75.** J. S. Milne, *On a conjecture of Artin and Tate*, Ann. of Math. 102 (1975). Theorems 4.1, 6.1.
- **MIL86.** J. S. Milne, *Values of zeta functions of varieties over finite fields*, Amer. J. Math. 108
  (1986). Theorem 0.2, Proposition 0.3, Theorems 1.4, 1.11, Corollary 1.12, Theorem 1.14, Proposition
  1.15, Lemmas 6.1, 6.2, Proposition 6.3, Corollary 6.4, Remarks 8.5, 8.7, Lemma 9.1, Proposition 9.2.
- **MIL88.** J. S. Milne, *Motivic cohomology and values of zeta functions*, Compositio Math. 68 (1988).
  Proposition 6.4, Remarks 6.5, 6.7, §8.
- **KT03.** K. Kato and F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic
  p > 0*, Invent. Math. 153 (2003). The main theorem, p. 541, in the form of GS20, Conjecture 2.2.
- **GAB83.** O. Gabber, *Sur la torsion dans la cohomologie l-adique d'une variété*, C. R. Acad. Sci.
  Paris Sér. I Math. 297 (1983), no. 3, 179–182. The theorem of the note.
