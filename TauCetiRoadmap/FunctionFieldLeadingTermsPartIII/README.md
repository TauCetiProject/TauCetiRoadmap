# Roadmap: function-field leading terms, part III: lengths at one finite level, windows of Laurent matrices at the characteristic, and the input over the torus

**Summary.** The result this roadmap serves is the finiteness of the Tate–Shafarevich group `Ш` and
the rank and leading-coefficient formula of Birch and Swinnerton-Dyer for abelian varieties over global
function fields, which DivisorClassesOnSurfacesOverFiniteFields states given named inputs. One input,
that the formula follows once one primary part of `Ш` is finite, is reached through the four parts of
FunctionFieldLeadingTerms: this third part derives its form over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]`,
for a family of dual abelian schemes and its incomplete L-function, and FunctionFieldLeadingTermsPartIV
carries it to every base through the transfer class, whose proof from the form over the torus
TransferToTheTorus plans. To that end this part builds the lengths of finite abelian groups at one
finite level (probe pairs, Kummer complexes, Bocksteins, scores of frames at `1 + ℓ^m`, `ℓ` prime) and
the `p`-adic linear algebra of windows of overconvergent Laurent matrices (Gauss bounds, Fredholm
polynomials, Dwork's trace formula on windows).

The headline theorems are these.

- *Readouts at every prime.* Let `X`, `Y` be finitely generated abelian groups, `S` a torsion abelian
  group with one finite primary part, `a`, `d`, `ν` positive rationals, `r ≥ 0` and `R` integers. If for
  every prime `ℓ` and all large `m` the level-`m` readout of `S` holds for the lengths of `tor X` and
  `tor Y`, the valuation `v_ℓ(d)` and the value `v_ℓ(a) − v_ℓ(ν) + len_ℓ(tor Y) + m(R − r)`, then `R = r`,
  `S` is finite and `a = d·#S·ν/(#tor X·#tor Y)`.
- *Dwork's trace formula on windows.* Let `f : S → R` be a map of commutative rings, `q > 1`, `V` a
  matrix of Laurent polynomials over `S` of degrees at most `c < M` in absolute value, `A` the matrix on
  the window `|a| < M` whose entries are `f` of the coefficients of degree `a − qb` of `V`, `d > 0`, and
  `t_s` finitely many units of `R` whose `k`-th power sums are `q^d − 1` or `0` according as `q^d − 1`
  divides `k` or not. Then `Σ_s tr V(t_s)V(t_s^q)⋯V(t_s^(q^(d−1))) = (q^d − 1)·tr(A^d)`, where `V(t)`
  applies `f` to the coefficients and evaluates at `t`.
- *The determinant theorem at `p`.* Let `P` and `V = P·diag(1, p)` be matrices over the weak completion
  of `ℤ[T, T⁻¹]` indexed by two copies of `{1, …, g}`, and `L` a fraction over `ℚ` such that, for every
  `d > 0`, `p^d` times its `d`-th ghost component is the Teichmüller trace sum of `V` over `𝔽_(p^d)`.
  Then for all large `H`, and then for all large `m` (how large depending on `H`), every frame whose
  Kummer complexes at the levels `p^k`, `0 < k ≤ m²`, carry a window comparison with `P`, `V` of size
  `H·m²` has score `v_p(L(1 + p^m)) + (2Hm² − 1)·g` at `(p, m)`.
- *The input over the torus.* Given twelve named statements of the family (classes), for every family
  over `𝕋_p` with one finite primary part of `Ш(A_η)`, finitely generated `A_η(K)`, `D_η(K)` and a
  height with regulator `d > 0`: `Ш(A_η)` is finite and some L-fraction of `A` has a lead of order
  `rank A_η(K)` and value `d·#Ш(A_η)·vol/(#tor A_η(K)·#tor D_η(K))`, `vol` the volume of the Néron model
  at the two ends. When the other classes are taken from the theorems of the roadmaps that own them,
  three hypotheses remain: the crystalline trace identity, the class of cells and the class of the sign.

FunctionFieldLeadingTerms supplies fractions, leads, L-fractions, families, inversion costs and the
twisted length test; FunctionFieldLeadingTermsPartII the arithmetic and depth packages;
CrystalsAndSyntomicWindowsPartVI frames, cup products, squares and the window comparison;
CrystalsAndSyntomicWindows the weak completion and Teichmüller evaluation;
PadicDifferentialEquationsAndRigidCohomology Dwork's trace formula for Laurent polynomials in several
variables, whose case of one variable is the formula above.

## How to read the build

Layer 1 below is the algebra of one finite level: probe pairs and the length they compute, Kummer
complexes and their Bocksteins with the identification of the cup product of a good frame with the
Bockstein of its Frobenius-twisted Weil complex, scores of frames at the probe value `1 + ℓ^m`, and the
layers and deep bases that compare a global group with its local quotients. Layer 2 is the side at the
characteristic: `p`-adic precision and Gauss bounds, windows of overconvergent Laurent matrices with
their Fredholm polynomials, Dwork's trace formula on windows matched to the ghost components of a
fraction, the profile of a square with twisted Lang rows and the window score, and the horizon and
determinant theorem at `p`. Layer 3 reads a score at one level, assembles the readouts at every prime,
and states and proves the input over the torus, first under the twelve classes and then under the three
hypotheses that remain once the other classes are taken from the theorems of their homes: the
crystalline trace identity, the class of cells (from which its home derives the class of the twisted
length test) and the class of the sign.

## Conventions

- **Numbering.** The family cites this part as `§N(x)`, which is the section with minor id `N` in the
  layer that holds it, with its clause letters: Layer 1 holds 1.1–1.3 (`§§1–3`), Layer 2 holds
  2.4–2.8 (`§§4–8`) and Layer 3 holds 3.9 and 3.10 (`§§9, 10`); so `§10` is 3.10 and `§6(a)` is
  2.6(a). `§11`, the comparison with the manuscript, is the section on provenance below, and the id 11
  is not used. Section 3.12 is a general form beside 3.10, which follows from it.
- **The family's suppliers.** A family citation `§N(x)` of another part is the section of that part's
  README with minor id `N` and clause `(x)`: FunctionFieldLeadingTerms §§1.1–1.3, 1.5, 2.7, 3.10,
  4.23, 5.16 and 5.20 (the family's `§§1–3, 5, 7, 10, 16, 20`); FunctionFieldLeadingTermsPartII §§3.9,
  3.12, 4.13 and 4.21 (the family's `§§9, 12, 13, 21`); CrystalsAndSyntomicWindows §1.1 with its
  clauses (the family's `§1(x)`); CrystalsAndSyntomicWindowsPartIV §3.4 (`§4`);
  CrystalsAndSyntomicWindowsPartV §2.2 (`§2`); CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1, 2.3, 3.6 and
  3.7 (`§§1, 3, 6, 7`); CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7 (`§§1, 7`);
  AbelianDualityAndLiftingPartII §§1.2, 3.5 and 3.9 (`§§2, 5`); NeronModelsAndHeights §3.4 (`§4`);
  NeronModelsAndHeightsPartII §§1.1 and 3.3 (`§§1, 3`); AbelianDualityOnTori §2.6 (`§6`);
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 (`§3` for the class on `Ш`).
  FunctionFieldLeadingTerms §4.23, CrystalsAndSyntomicWindowsPartVI §0.8 and
  AbelianDualityAndLiftingPartII §3.9 are cited by this roadmap itself, and no family citation names
  them. The family's citations of the first section of TransferToTheTorus (its clauses (a) and
  (c)–(f): families, L-fractions, the statement over the torus, the torus class and the transfer) are carried in 3.10:
  families and L-fractions are those of FunctionFieldLeadingTerms §§1.27 and 1.26, fractions and leads
  those of FunctionFieldLeadingTerms §§1.1 and 1.3, the leading-term statement `KT(f)`, the torus class
  and the transfer class those of FunctionFieldLeadingTermsPartIV §§4.16(b), 4.17(a) and 4.17(b), and
  3.10 recalls the first two for the window of the line.
- **Citations on the lines of needs.** Every section a section uses is cited on its line of needs,
  section by section. On the lines of needs and in the Dependencies paragraphs, a section of
  AbelianDualityAndLiftingPartII is written as its id after the roadmap's full name, with no sign, the
  name repeated before each id; the sections of every other roadmap carry the sign.
- **Lengths and primary parts.** `ℓ` is a prime. For a group `H`, `len_ℓ(H) = v_ℓ(#H)` if `H` is
  finite and `0` otherwise (Mathlib `Nat.card`, `padicValNat`, with `Nat.card H = 0` for infinite `H`).
  For an abelian group `A`, `A[ℓ^∞]` is its `ℓ`-primary component (Mathlib
  `AddCommGroup.primaryComponent`), `A[ℓ^n]` the kernel of `ℓ^n` (the layer), `tor A` the torsion
  subgroup (Mathlib `AddCommGroup.torsion`) and `#tor A` its order. `A[ℓ^∞]` is finite if and only if
  it has finite length as a `ℤ`-module (not: `len_ℓ` finite, which every group has); for finite `A`, `len_ℓ A[ℓ^∞] = len_ℓ A`; `len_ℓ` is additive on short exact
  sequences of finite groups and `len_ℓ H = len_ℓ ker f + len_ℓ f(H)` for a homomorphism `f` on a
  finite `H`. A torsion abelian group `S` whose primary parts `S[ℓ^∞]` are finite of length `v_ℓ(q)`
  for every prime `ℓ`, for one rational `q > 0`, is finite of order `q` (the valuations of `q` have
  finite support). For the cyclic group of order `12`, `len_2 = 2` and `len_3 = 1`.
- **Complexes, fibres and the sign.** Complexes are Mathlib's `CochainComplex AddCommGrpCat ℤ`. The
  fibre `fib(f)` of `f : X → Y` is that of CrystalsAndSyntomicWindowsPartVI §0.8(a), Mathlib's
  `CochainComplex.mappingCocone`, read in the coordinates that Tau Ceti's
  `CochainComplex.mappingCocone.relativeCoordinates` gives for complexes of modules over a ring, here
  for `ℤ`-modules (as CrystalsAndSyntomicWindowsPartVI §0.8(a) reads it): degree-`i` term
  `Xⁱ × Y^(i−1)`, differential `d(x, y) = (dx, f x − dy)`, projection `π(x, y) = x`; its connecting map
  `δ : H^(i−1)(Y) → Hⁱ(fib f)` sends the class of a cycle `y` to the class of `(0, −y)`, and its long
  exact sequence is `⋯ → Hⁱ(fib f) → Hⁱ(X) → Hⁱ(Y) → H^(i+1)(fib f) → ⋯`. For `n ∈ ℕ`, the *Kummer
  complex* `X ⫽ n` is the fibre of `n·id_X`, so `Hʲ(X ⫽ n)` sits between `H^(j−1)(X)/n` and
  `Hʲ(X)[n]`. Witness: for `X = ℤ` in degree `0`, `X ⫽ n` is `ℤ → ℤ`,
  `x ↦ n·x`, in degrees `0`, `1`, so `H¹(X ⫽ n) = ℤ/n` (the Kummer complex is the derived reduction
  shifted by one), and `δ(1) = −1` in `H¹(fib(0 → ℤ)) = ℤ`.
- **Frames.** Frames `F = (ar, geo, Φ, res)` (complexes `ar`, `geo`, an endomorphism `Φ` of `geo`,
  `res : ar → geo` with `Φ∘res = res`), the Weil complex `W(F) = fib(id − Φ)`, the map
  `hs : ar → W(F)`, good frames (every `hs ⫽ n`, `n > 0`, a quasi-isomorphism) and the operations
  `cupMod_n : Hⁱ(ar) → H^(i+2)(ar ⫽ n)` and `cup_n = H(π)∘cupMod_n` are those of
  CrystalsAndSyntomicWindowsPartVI §1.1, clauses (a) and (b) (the case of abelian groups of its §0.8(b)).
  For `v ∈ ℕ`, `T(F, v) = geo ⫽ v` with the endomorphism `TΦ(F, v) = Φ ⫽ v`; for `z ∈ ℕ` the *twist*
  at `(v, z, i)` is `id − z·Hⁱ(TΦ(F, v))` on `Hⁱ(T(F, v))`; the *probe value* at `(ℓ, m)` is the
  integer `z_m = 1 + ℓ^m`; tame frames and passing the test at `(ℓ, m)` with a value are those of
  FunctionFieldLeadingTerms §5.16.
- **Matrices over `ℤ_ℓ`.** For a square matrix `A` over `ℤ_ℓ` indexed by a finite set `ι`, `red_n A` is
  the additive endomorphism of `(ℤ/ℓ^n)^ι` given by its reduction (Mathlib `PadicInt.toZModPow`); `A`
  has *inversion cost* `t` if `AB = BA = ℓ^t·1` for some `B` over `ℤ_ℓ` (FunctionFieldLeadingTerms
  §3.10). Then `len_ℓ ker(red_n A) = v_ℓ(det A)` when `A` has inversion cost `n`, and the length of a
  square is FunctionFieldLeadingTerms §3.10, clause (b).
- **Fractions.** A fraction over a commutative ring is a pair `(num, den)` of polynomials with
  constant term `1`; its value at `x` over a field is `num(x)/den(x)`, and `0` where `den(x) = 0`; its
  ghost components `gh_d` are the coefficients of `X·L′/L`, with `gh_d det(1 − X·A) = −tr(A^d)`;
  fractions, ghost components and leads `(R, a)` (with `a ≠ 0`) are those of FunctionFieldLeadingTerms
  §§1.1 and 1.3, with their calculus there and in its §1.2; L-fractions are those of
  FunctionFieldLeadingTerms §1.26(a), recalled in 3.10(a), and they are the fractions of the class of
  rationality of FunctionFieldLeadingTerms §1.5(a). Witness:
  `gh_d(1, 1 − aX) = a^d`.
- **Valuations and precision.** In Layer 2, `p` is a prime and `v = v_p` on `ℚ_p` (Mathlib
  `Padic.valuation`, `0` at `0`, and `Padic.addValuation`, `⊤` at `0`); on `ℚ`, `v_ℓ` is Mathlib's
  `padicValRat` (`0` at `0`), and `Padic.valuation_ratCast` identifies the two on the image of `ℚ`.
  Every Gauss bound and every precision of Layer 2 is a lower bound in the sense of 2.4(a): it bounds
  the valuations of nonzero elements from below, and `0` meets every such bound. The upper bounds of
  Layer 2 (the hypotheses on `v(det A)` in 2.4(e) and on the Fredholm value in 2.5(e), the growth bound
  and the valuations at most `β` in 2.8) are applied only to elements shown to be nonzero.
- **Statuses.** *T1*: the route written is complete from Mathlib, the pinned Tau Ceti, the cited
  sections of other roadmaps and earlier sections, every side condition recomputed here. *T2*: the
  statement is exact and the route names the formal library's steps in order, its side conditions being
  the library's. "Proved in the collection's Lean development" is said only of a statement that a
  declaration with a closed term proves in the formal library OAI26lib, by the repository's own
  account; the library works in universe `0` with its own complexes, groups and families, which no
  statement here identifies with the objects of these Conventions, and nothing was built for it. Every
  declaration behind Layers 1 and 2 and 3.9 is a closed term without class arguments (besides primality
  and finiteness and decidability of index types); 3.10 takes twelve classes. So Layers 1 and 2 and 3.9
  are proved in the collection's Lean development in this sense, and 3.10 is proved there from its
  twelve classes. A *class* is a
  proposition stated as a definition (one of the twelve, the crystal, carries a construction); a
  section that assumes one says so in its statement.
- **Names.** A *probe pair* (1.1) is not the probe value `1 + ℓ^m` of FunctionFieldLeadingTerms §5.16,
  nor the ring-theoretic probe of CrystalsAndSyntomicWindowsPartVI §2.2; the *window* `win M` of a
  Laurent matrix (2.5) is the set of CrystalsAndSyntomicWindows §1.1, clause (k), not the window of
  the line of FunctionFieldLeadingTerms §1.27 (whose open is the torus, the *torus window*) nor the
  window isomorphism of CrystalsAndSyntomicWindowsPartVI §3.6(b);
  *squares* are those of CrystalsAndSyntomicWindowsPartVI §2.3(b); a *score* (1.2), a *horizon* (2.7),
  a *level* (the exponent `k` of `ℓ^k`) and a *frame* (as above) are named only here or as cited.
  `fro`, `fred`, `floorCost`, `weight` and `win M` (2.5), `cupMod_n` (Frames, above), `KT(f)` (3.10(b),
  after FunctionFieldLeadingTermsPartIV §4.16(b)), `IsL(p, A, L)` (3.10(a), after
  FunctionFieldLeadingTerms §1.26) and `Splits(d)` (3.9(c)) are
  mathematical notation for the objects defined or recalled there, not
  proposed Lean names.
- **Locators.** OAI26lib locators are files of the folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`
  of the repository at the commit the references give, with declaration names after the path; paths
  beginning with `NumberTheory/` are relative to `lean/OAI`. "The assembly file" is
  `Assembly/BirchSwinnertonDyer.lean` there.
- **Acceptance test.** The Lean file states against the pinned libraries the two headlines they can
  carry: Dwork's trace formula on windows (2.6(a)) on Mathlib's `LaurentPolynomial`, with the window
  matrix `windowMatrix` as its one definition, and the readouts at every prime (3.9(e)) on abelian
  groups, with the readout `Readout` of 3.9(b) as its one definition. The determinant theorem at `p`
  (2.8(b)) is not statable at the pins: the weak completion is Tau Ceti's
  `TauCeti.Dagger.weakCompletion`, but frames with their Weil and run complexes and scores (1.2), the
  window comparison relation of CrystalsAndSyntomicWindowsPartVI §3.6(d), and the Laurent coefficients
  and Teichmüller evaluation on the weak completion (CrystalsAndSyntomicWindows §1.1, clauses (d) and
  (e)) are not carried by them. The input over the torus (3.10) and its forms 3.12 are not statable
  either: families over the torus window with their Néron models, `Ш` as a group of étale cohomology
  classes, heights, regulators and volumes, and the twelve classes are not carried by the pinned
  libraries. The other statements of the layers (among them the probe length, the Gauss bounds, the
  horizon and the single level) stay in this README with their Checks.

## Layer 1: Lengths at one finite level

Throughout this layer `ℓ` is a prime and `m ∈ ℕ`.

### 1.1 Probes and Bocksteins

(a) *Probe pairs.* For additive maps `ι : A → G` and `β : A → E` of abelian groups, `(ι, β)` is a
*probe pair at `(ℓ, m)`* if every element of `G` is `ℓ`-primary (`G = G[ℓ^∞]`), `ι` is injective with
image `G[ℓ^m]`, and for `a ∈ A`, `β(a) = 0` if and only if `ι(a) ∈ ℓ^m·G`.

(b) *The probe length.* Let `(ι, β)` be a probe pair at `(ℓ, m)` with `G` finite, `I` a finite set,
`κ : (ℤ/ℓ^m)^I → A` injective and additive, `ev : E → (ℤ/ℓ^m)^I` additive and onto, `ℓ^m·E = 0`, and
`t ∈ ℕ` with `4t < m`, such that `ℓ^t·A ⊆ image κ`, `ev(x) = 0` implies `ℓ^t·x = 0`, and the additive
endomorphism `M = ev∘β∘κ` of `(ℤ/ℓ^m)^I` has `len_ℓ ker M ≤ t`. Then
`len_ℓ G = len_ℓ A + len_ℓ ker M`.

(c) *Reduction.* Let `G` be finite with `G = G[ℓ^∞]` and `f : G → A` additive and onto with kernel
`ℓ^m·G`. If `len_ℓ A < m`, then `len_ℓ G = len_ℓ A`.

Route of (b), in six steps. (i) Every `x ∈ ker M` has `ℓ^t·x = 0`: a finite `ℓ`-group of length at most
`t` is killed by `ℓ^t`. (ii) `β(a) = 0` implies `ℓ^(2t)·a = 0`: write `ℓ^t·a = κ(x)`; then
`M x = ev β(ℓ^t a) = 0`, so `ℓ^(2t)·a = κ(ℓ^t x) = 0` by (i). (iii) `ℓ^(m+2t)` kills `G`: if
`ℓ^(2m)·y = 0` then `ℓ^m·y ∈ G[ℓ^m]`, so `ℓ^m·y = ι(a)` with `β(a) = 0` (as `ι(a) ∈ ℓ^m G`), and
`ℓ^(2t+m)·y = ι(ℓ^(2t) a) = 0`; since `2t + m < 2m` and `G = G[ℓ^∞]`, the exponent `2t + m` kills all of
`G` (if the `ℓ^n`-torsion of an `ℓ`-primary group is killed by `ℓ^s` with `s < n`, so is the whole
group, by induction on the order of an element). (iv) `ev` detects `ℓ^t`-multiples: if
`ev(ℓ^t e) = 0`, then `ℓ^t·ev(e) = 0` in `(ℤ/ℓ^m)^I` gives `ev(e) = ℓ^(m−t)·ev(z)` for some `z`, so
`ℓ^t(e − ℓ^(m−t) z) = 0` and `ℓ^t e = ℓ^m z = 0`. (v) `ι∘κ` maps `ker M` onto `ℓ^m·G`: for `x ∈ ker M`,
`ℓ^t x = 0` and `t ≤ m − t` give `x = ℓ^t y`, so `ev(ℓ^t β(κ y)) = M x = 0`, whence `β(κ x) = 0` by
(iv) and `ικx ∈ ℓ^m G`; conversely, for `y ∈ G`, `ℓ^m(ℓ^(m−t) y) = 0` by (iii) (`2m − t ≥ m + 2t` as
`3t ≤ m`), so `ℓ^(m−t) y = ι(a)` and `ℓ^t a = κ(x)` for some `x`, whence `ικx = ℓ^m y`, `β(κx) = 0` and
`M x = 0`. (vi) The exact sequence `A → G → G` (`ι`, then `ℓ^m`) gives
`len G = len A + len ℓ^m G = len A + len ker M`. Route of (c): `len G[ℓ^m] = len A ≤ m − 1`, so
`ℓ^(m−1)` kills `G[ℓ^m]`, hence (the improvement of (iii)) all of `G`, and `G[ℓ^m] = G`; then
`ℓ^m·G = 0` and `f` is bijective. Status: T1. (OAI26lib, LeadingCoefficient/Probe.lean: Probes,
Probes.length, length_reduction; LeadingCoefficient/Primary.lean: kill_stop, kill_len.)

*Needs:* Mathlib `AddCommGroup.primaryComponent`, `Nat.card`, `padicValNat`, `ZMod`.

**Checks.**

- *A probe pair computing a length.* For `m = 5`, `t = 1`: `G = ℤ/ℓ^6`, `A = G[ℓ^5] ≅ ℤ/ℓ^5` with `ι` the
  inclusion, `E = ℤ/ℓ^5`, `β = ℓ·` (its kernel `ℓ^4 A` is exactly `A ∩ ℓ^5 G`), `I` a point, `κ` and
  `ev` the identities. Then `M = ℓ·` on `ℤ/ℓ^5` has kernel of length `1 ≤ t`, and (b) gives
  `len G = 5 + 1 = 6`, the length of `ℤ/ℓ^6`. The pair `(ι, id)` is not a probe pair: `id` has kernel
  `0` while `ι(ℓ^4 a) ∈ ℓ^5·G` for every `a`; with it `M = id` would give `5 ≠ 6`.
- *The side conditions of (b).* `4t < m` gives both `2t + m < 2m` (step (iii)) and
  `2m − t ≥ m + 2t` (step (v)), which need only `2t < m` and `3t ≤ m`: at `m = 3`, `t = 1` both hold
  (`5 < 6`, `5 ≥ 5`), and at `m = 2`, `t = 1` both fail (`4 < 4`, `3 ≥ 4`).
- *Reduction needs `len A < m`.* For `G = ℤ/ℓ^3`, `m = 2` and `f` the reduction onto `A = ℤ/ℓ^2`,
  `len A = 2 = m` and `len G = 3 ≠ 2`.

(d) *Kummer levels.* Let `X` be a complex and `a, b, c ∈ ℕ` with `a·b = c`. Let `up : X ⫽ a → X ⫽ c` be
the map of fibres of the commutative square `(c·id)∘id = (b·id)∘(a·id)` (CrystalsAndSyntomicWindowsPartVI
§0.8(a)), `(x, y) ↦ (x, b·y)`, and `down : X ⫽ c → X ⫽ b` that of `(b·id)∘(a·id) = id∘(c·id)`,
`(x, y) ↦ (a·x, y)`. Prove: the sequence
`⋯ → Hⁱ(X ⫽ a) → Hⁱ(X ⫽ c) → Hⁱ(X ⫽ b) → H^(i+1)(X ⫽ a) → ⋯` (maps `H(up)`, `H(down)` and
`∂ = δ_a∘Hⁱ(π_b)`, with `δ_a` the connecting map of the fibre of `a·id` and `π_b : X ⫽ b → X` the
projection) is exact; for the map `up′ : X ⫽ b → X ⫽ c` of the factorisation `b·a = c`,
`up′∘down = a·id`; hence `a·Hⁱ(X ⫽ a) = 0` for every `i` (take `b = 1`: multiplication by `a` on
`X ⫽ a` factors through `X ⫽ 1`, the fibre of the identity, which is acyclic). The *Bockstein*
`β_a : H¹(X ⫽ a) → H²(X ⫽ a)` is `−δ_a∘H¹(π_a)` (the minus sign makes the identity of (g) hold with no
sign).

(e) *Probes from levels.* If `0 < m`, `2m ≤ n` and `H⁰(X ⫽ ℓ^k) = 0` for `0 < k ≤ n`, there is an
additive `ι : H¹(X ⫽ ℓ^m) → H¹(X ⫽ ℓ^n)` such that `(ι, β_(ℓ^m))` is a probe pair at `(ℓ, m)`.

(f) *Top degree.* If `H³(X ⫽ ℓ^n)` is finite, `0 < m`, `2m ≤ n`, `H⁴(X ⫽ ℓ^k) = 0` for `0 < k ≤ n` and
`len_ℓ H³(X ⫽ ℓ^m) < m`, then `len_ℓ H³(X ⫽ ℓ^n) = len_ℓ H³(X ⫽ ℓ^m)`.

Route. (d) With `f = a·id` and `g = b·id`, so that `g∘f = c·id`, Mathlib's distinguished triangle of the
mapping cones of `f`, `g∘f` and `g` (`HomotopyCategory.mappingConeCompTriangleh_distinguished`) shifted
by `−1` is a triangle `X ⫽ a → X ⫽ c → X ⫽ b → (X ⫽ a)[1]`, and the homology functor of the homotopy
category is homological (`HomotopyCategory.homologyFunctor`); its first two maps are `up` and `down`, and
its third is `δ_a∘π_b`, the fibre of a composite. `up′∘down = a·id` is checked in coordinates:
`(x, y) ↦ (a·x, y) ↦ (a·x, a·y)`. (e) `ι = H¹(up)` for `ℓ^m·ℓ^(n−m) = ℓ^n`; `ℓ^n` kills the target by (d);
`ι` is injective as `H⁰(X ⫽ ℓ^(n−m)) = 0`; with `down` for that factorisation and
`up′ : X ⫽ ℓ^(n−m) → X ⫽ ℓ^n` (injective on `H¹` as `H⁰(X ⫽ ℓ^m) = 0`), `up′∘down = ℓ^m`, so `ℓ^m·x = 0`
if and only if `down x = 0` if and only if `x ∈ image ι`. For the kernel condition let
`up″ : X ⫽ ℓ^m → X ⫽ ℓ^(n−m)` be the map for `ℓ^m·ℓ^(n−2m) = ℓ^(n−m)`; `π∘up″ = π`, so
`−β(a) = δ(π a) = ∂(up″ a)` with `∂ = δ∘π : H¹(X ⫽ ℓ^(n−m)) → H²(X ⫽ ℓ^m)` the connecting map of the
sequence for `ℓ^m·ℓ^(n−m) = ℓ^n`; by exactness `∂(up″ a) = 0` if and only if `up″ a = down y` for some
`y ∈ H¹(X ⫽ ℓ^n)`, and since `up′` is injective on `H¹`, `up′∘up″ = ι` and `up′∘down = ℓ^m`, this holds
if and only if `ι(a) = ℓ^m·y`. (f) Apply (c) to `down₁ : X ⫽ ℓ^n → X ⫽ ℓ^m` (for `ℓ^(n−m)·ℓ^m = ℓ^n`) on
`H³`, onto as `H⁴(X ⫽ ℓ^(n−m)) = 0`; its kernel is the image of `up₁ : X ⫽ ℓ^(n−m) → X ⫽ ℓ^n`, which is
`ℓ^m·H³(X ⫽ ℓ^n)`, because `down₂ : X ⫽ ℓ^n → X ⫽ ℓ^(n−m)` (for `ℓ^m·ℓ^(n−m) = ℓ^n`) is onto on `H³` as
`H⁴(X ⫽ ℓ^m) = 0` and `up₁∘down₂ = ℓ^m`; `H³(X ⫽ ℓ^n)` is `ℓ`-primary, being killed by `ℓ^n`. Status:
(d)–(f) T2, the identification of the maps of the triangle with `up`, `down` and `δ_a∘π_b` being the
formal library's; the routes of (e) and (f) are complete given (d). (OAI26lib,
LeadingCoefficient/ProbeLES.lean: Kummer.kill, Kummer.β, Kummer.probes, Kummer.reduction;
NumberTheory/Transcendence/Geo/Cx/Fiber.lean: fiber, fiber.δ, les; NumberTheory/Transcendence/Geo/Cx/Cart.lean:
fiber.Triple.left, fiber.Triple.right, fiber.Triple.seq, fiber.triple.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §0.8; Mathlib
`HomotopyCategory.mappingConeCompTriangleh_distinguished`, `HomotopyCategory.homologyFunctor`,
`CochainComplex.mappingCocone`; Tau Ceti `CochainComplex.mappingCocone.relativeCoordinates`,
`CochainComplex.mappingCocone.mapOfHomotopy`, `CochainComplex.mappingCocone.acyclic_mappingCocone_id`.

**Checks.**

- *Kummer levels of `ℤ`.* For `X = ℤ` in degree `0`, `H⁰(X ⫽ k) = 0` and `H¹(X ⫽ k) = ℤ/k` for every
  `k > 0`, and the sequence of (d) is `0 → ℤ/a → ℤ/c → ℤ/b → 0` with `y ↦ b·y` and the reduction:
  exact, as `bℤ/cℤ` is the kernel of `ℤ/c → ℤ/b`. For `ℓ`-power levels (e) gives the probe pair
  `ι = ℓ^(n−m)· : ℤ/ℓ^m → ℤ/ℓ^n` with `β = 0` (`H² = 0`): every `ι(a)` is a multiple of `ℓ^m` in
  `ℤ/ℓ^n` when `2m ≤ n`; for `m ≥ 2` and `n = m + 1 < 2m` the element `ι(1) = ℓ` is not a multiple of
  `ℓ^m`, which is why `2m ≤ n` is asked.
- *The levels are not a short exact sequence of complexes.* For `X = ℤ` and `a = b = 2`, in degree `0`
  `up` is the identity of `ℤ` and `down` is `x ↦ 2x`, so the degreewise sequence `ℤ → ℤ → ℤ` is not
  exact at the middle (image `ℤ`, kernel `0`): (d) needs the triangle of mapping cones, not the long
  exact sequence of a short exact sequence of complexes.

(g) *The shear.* For a frame `F` and `z ∈ ℕ` let `W_z(F) = fib(id − z·Φ)` on `geo`, so that
`W_1(F) = W(F)`. For a good frame `F` and `n > 0` there are additive isomorphisms
`e_i : Hⁱ(ar ⫽ n) → Hⁱ(W_(1+n)(F) ⫽ n)` such that `β_n(e₁(δ a)) = e₂(cupMod_n a)` for every
`a ∈ H⁰(ar)`, where `δ : H⁰(ar) → H¹(ar ⫽ n)` is the connecting map of the fibre of `n·id_ar`.

Route. `e` is the shear after the quasi-isomorphism `hs ⫽ n : ar ⫽ n → W(F) ⫽ n` of goodness. The
shear is the isomorphism of complexes `W(F) ⫽ n → W_(1+n)(F) ⫽ n` given in degree `i` by
`((x₁, x₂), (y₁, y₂)) ↦ ((x₁, x₂ − Φy₁), (y₁, y₂))`, with inverse `+Φy₁`; it intertwines the
differentials because `(id − (1 + n)Φ) − (id − Φ) = −nΦ`. The identity is checked on cocycles: for a
cocycle `x` of `ar⁰` with class `a`, `δa` is the class of `(0, −x)`; its image in `W(F) ⫽ n` is
`((0, 0), (−res x, 0))`, which the shear sends to `((0, res x), (−res x, 0))` as `Φ∘res = res`; then
`π` gives `(0, res x)`, the connecting map `((0, 0), (0, −res x))`, and the minus sign of `β_n` gives
`((0, 0), (0, res x))`. On the other side `cupMod_n a` is carried by `H²(hs ⫽ n)` to the class of
`δ(δ(res x)) = ((0, 0), (0, res x))`, the two signs of `δ` cancelling, which the shear fixes (its `y₁` is
`0`). Status: T1 given CrystalsAndSyntomicWindowsPartVI §1.1, clauses (a) and (b). (OAI26lib,
LeadingCoefficient/Shear.lean: Wt, compare; SelmerComplexes/Frame.lean: cupMod, cup.)

*Needs:* CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1.

**Checks.**

- *The shear intertwines the differentials.* In degree `i`, with `g = id − Φ` and `g′ = id − (1+n)Φ`,
  the second component of `d((x₁, x₂), (y₁, y₂))` is `n x₂ − g y₁ + d y₂` on `W(F) ⫽ n`, and that of
  `d′` after the shear is `n(x₂ − Φy₁) − g′y₁ + d y₂ = n x₂ − g y₁ + d y₂`; the first components agree as
  `g x₁ − nΦx₁ = g′x₁`. A shear with `+Φy₁` would need `g′ = g + nΦ`, the twist `1 − n`.

### 1.2 Scores

(a) *Profiles, nets and scores.* For a frame `F`, a prime `ℓ` and `m, k ∈ ℕ`, the *run complex* is
`R_k(F, ℓ, m) = W_(z_m)(F) ⫽ ℓ^k`. A complex `C` has an *`ℓ`-profile* if every `Hⁱ(C)` is finite,
`H⁰(C) = H⁴(C) = 0` and `len_ℓ H²(C) = len_ℓ H¹(C) + len_ℓ H³(C)`; its *net* is
`len_ℓ H¹(C) − len_ℓ H³(C)`. `F` has *score* `w ∈ ℤ` at `(ℓ, m)` if `R_k(F, ℓ, m)` has an `ℓ`-profile for
every `0 < k ≤ m²` and the net of `R_(m²)(F, ℓ, m)` is `w`.

(b) *The shift.* Let `S` be a complex with an endomorphism `φ`, and suppose that for every `i` an
additive isomorphism `Hⁱ(T(F, ℓ^k)) ≅ H^(i−1)(S)` carries `Hⁱ(TΦ(F, ℓ^k))` to `H^(i−1)(φ)`. Then for
every `j` there is a bijection of sets `Hʲ(R_k(F, ℓ, m)) ≅ H^(j−1)(fib(id − z_m·φ))`.

(c) *The tame score.* If `F` is tame at `ℓ`, `0 < m` and `F` passes the test at `(ℓ, m)` with value `w`
(FunctionFieldLeadingTerms §5.16: `len_ℓ ker(id − z_m Φ on H¹(T(F, ℓ^(m²)))) − len_ℓ ker(id − z_m Φ on H²(T(F, ℓ^(m²)))) = w`),
then `F` has score `w` at `(ℓ, m)`.

Route. (b) Multiplication by `ℓ^k` commutes with `id − z_mΦ`, so `R_k` is isomorphic to the fibre of
`id − z_m·TΦ(F, ℓ^k)` on `T(F, ℓ^k)` (the two fibres exchanged, CrystalsAndSyntomicWindowsPartVI
§0.8(a), last clause); `Hʲ` of the fibre of an endomorphism `g` is an extension of `ker Hʲ(g)` by
`coker H^(j−1)(g)`, hence in bijection with their product as sets; transport along the isomorphisms.
(c) By the two steps of (b) without the shift, `Hʲ(R_k)` is in bijection with
`coker(twist on H^(j−1)) × ker(twist on Hʲ)` at `(ℓ^k, z_m)`, all finite by tameness; the kernel and the
cokernel of an endomorphism of a finite group have equal length; as `Hⁱ(T(F, ℓ^k)) = 0` for
`i ∉ {1, 2}`, `H⁰(R_k) = H⁴(R_k) = 0`, `len H¹ = len ker₁`, `len H³ = len coker₂ = len ker₂` and
`len H² = len coker₁ + len ker₂ = len ker₁ + len ker₂`; so the profile holds for every `0 < k ≤ m²` and
the net at `k = m²` is `w`. Status: T1. (OAI26lib, LeadingCoefficient/Score.lean: Profile, net, runCx,
Score; LeadingCoefficient/ScoreFiber.lean: run_shift, tame_score; LeadingCoefficient/Tests.lean: T, TΦ,
twist, probe, Tame, pass.)

*Needs:* §1.1(g); CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1; FunctionFieldLeadingTerms §5.16.

**Checks.**

- *The twisted unit frame.* For the frame with `ar = 0`, `geo = ℤ` in degree `0` and `Φ = id`,
  `T(F, ℓ^k)` has `H¹ = ℤ/ℓ^k` and nothing else, on which the twist is `id − (1 + ℓ^m) = −ℓ^m`; at
  `k = m²` its kernel has length `m` (for `m ≥ 1`, `m ≤ m²`), so `F` passes with value `m`, and (c) gives
  score `m`: `H¹(R_k) ≅ ker(−ℓ^m on ℤ/ℓ^k)`, of length `min(m, k)`, `H²(R_k) ≅ coker`, of the same length,
  `H³ = 0`, and `min(m, k) = min(m, k) + 0`.
- *The level.* For the same frame the net of `R_k` is `min(m, k)`: a level `k < m` would read `k`,
  every level `k ≥ m` reads `m`, and the score reads the level `k = m²`, where the twist `−ℓ^m` and the
  level are separated by the square.
- *Equal lengths.* In (c), `len H² = len coker₁ + len ker₂ = len ker₁ + len ker₂`, using
  `len coker₁ = len ker₁` on the finite `H¹(T(F, ℓ^k))`.

### 1.3 Layers and bases

(a) *Stabilisation.* Let `X → Q → T → S` be additive maps `loc`, `bd`, `down`, exact at `Q` and at `T`,
with `down` onto, `Q` finite with `ℓ^c·Q[ℓ^∞] = 0`, `T[ℓ^m]` finite and `c + t < m`, and suppose that
either `S[ℓ^∞]` is finite of length at most `t`, or
`len_ℓ T[ℓ^m] − (len_ℓ Q − len_ℓ image(loc)) ≤ t`. Then `S[ℓ^∞]` is finite,
`len_ℓ T[ℓ^m] = len_ℓ Q − len_ℓ image(loc) + len_ℓ S[ℓ^∞]`, and `ℓ^(c+t)` kills `T[ℓ^∞]`.

(b) *Torsion layers.* For a finitely generated abelian group `X` with `len_ℓ tor X ≤ c`, `X[ℓ^c]` is
finite of length `len_ℓ tor X`.

(c) *Determinants.* For a biadditive `h : X × Y → ℚ` and `r`-tuples `x` in `X` and `y` in `Y`, put
`D(h, x, y) = det(h(x_i, y_j))`; a tuple is a *basis modulo torsion* if its images form a `ℤ`-basis of
`X/tor X` (NeronModelsAndHeightsPartII §3.3, clause (d)). If `x` is a basis modulo torsion and `x′` is
another `r`-tuple, then `D(h, x′, y) = det_x(x′ mod tor)·D(h, x, y)`, where `det_x(x′ mod tor)` is the
determinant of the images of `x′` in the basis of `X/tor X` given by `x` (Mathlib `Module.Basis.det`).

(d) *The deep basis.* Let `B` be torsion-free, `i : B → X` injective, `f : X → Q` with
`image i = ker f`, `Q` finite with `ℓ^c·Q[ℓ^∞] = 0`, and `x` a basis modulo torsion of length `r` with
`D(h, x, y) ≠ 0`. Then `δ = len_ℓ image(f) − len_ℓ tor X ≤ c·r`, and `B` has a basis `b` with
`D(h, i∘b, y) ≠ 0` and `v_ℓ D(h, i∘b, y) = v_ℓ D(h, x, y) + δ`.

Route. (a) An `ℓ`-primary element of `T` killed by `down` comes from `Q[ℓ^∞]` (lift it along `bd` and
take the `ℓ`-primary component of the lift; `Q` is finite), so it is killed by `ℓ^c`. The restriction
`f` of `down` to `T[ℓ^m]` has kernel `image(bd) ∩ T[ℓ^m] = image(bd)[ℓ^∞]` (the image of `Q[ℓ^∞]`,
killed by `ℓ^c`, `c < m`), whose `ℓ`-length is `len image(bd) = len Q − len image(loc)` by exactness,
so `len T[ℓ^m] = len Q − len image(loc) + len image f`,
and in either case of the hypothesis `len image f ≤ t`. Then `ℓ^(c+t)` kills `T[ℓ^m]`, hence `T[ℓ^∞]`
(the improvement of 1.1(b), step (iii), as `c + t < m`), and `image f = S[ℓ^∞]` (lift an `ℓ`-primary
`s` to an `ℓ`-primary element of `T`). (b) `X[ℓ^c] = (tor X)[ℓ^c]`, and `(tor X)[ℓ^∞]`, of length
`len tor X ≤ c`, is killed by `ℓ^c`, so `X[ℓ^c] = (tor X)[ℓ^∞]`. (c) Multilinearity of the determinant
in the rows, the values of `h` on torsion being `0` (`ℚ` is torsion-free). (d) `B` maps injectively to
`X/tor X` (`i(B) ∩ tor X = i(tor B) = 0`); `Z = (X/tor X)/image(B)` is isomorphic to
`image(f)/f(tor X)`, and `f` is injective on `tor X`, so `Z` is finite with `len Z = δ`; `Z[ℓ^∞]`,
a quotient of `image(f)[ℓ^∞]`, is killed by `ℓ^c`, so it is a quotient of `(X/tor X)/ℓ^c(X/tor X)`,
of order `ℓ^(c·r)` (Mathlib `AddSubgroup.index_range_nsmul`), and `δ ≤ c·r`; the image of `B` has
finite index, hence is free of rank `r` with a basis `b`; by (c) the determinant changes by the
determinant of the change of basis, whose absolute value is the index `#Z` (Mathlib
`Submodule.natAbs_det_basis_change`), so `v_ℓ` adds `len Z = δ`. Status: T1. (OAI26lib,
LeadingCoefficient/Layer.lean: stabilize; LeadingCoefficient/Bases.lean: tor, len_layer_tor, rawDet,
val_abs, deep_basis; Heights/Reg.lean: BasisMod; Heights/RegAPI.lean: det_change.)

*Needs:* §1.1(b); NeronModelsAndHeightsPartII §3.3; Mathlib `AddCommGroup.torsion`,
`AddCommGroup.primaryComponent`, `Module.Basis.det`, `Submodule.natAbs_det_basis_change`,
`AddSubgroup.index_range_nsmul`.

**Checks.**

- *Stabilisation on a finite `S`.* For `X = Q = 0` and `T = S = ℤ/ℓ^a` with `down = id`, `a ≤ t < m`:
  `len T[ℓ^m] = a = 0 − 0 + len S[ℓ^∞]` and `ℓ^t` kills `T`. For `T = S = ℚ_ℓ/ℤ_ℓ` neither case of the
  trigger holds (`S[ℓ^∞]` is infinite and `len T[ℓ^m] = m > t`), as the conclusion would fail.
- *A second prime in `Q`.* For `ℓ = 2`, `X = 0`, `Q = T = ℤ/3`, `bd = id`, `S = 0` and `c = t = 0`,
  `m = 1`: `image(bd) = ℤ/3` is not killed by `2⁰` and meets `T[2] = 0` in `0`, its `2`-primary part, of
  length `0 = len_2 Q − 0`; (a) reads `len_2 T[2] = 0 = 0 − 0 + 0`. Only the `ℓ`-primary part of
  `image(bd)` lies in `T[ℓ^m]`.
- *The deep basis.* `X = ℤ`, `B = ℓℤ` with `i` the inclusion, `Q = ℤ/ℓ`, `f` the reduction, `c = 1`,
  `r = 1`, `Y = ℤ`, `h(x, y) = xy`, `x = (1)`, `y = (1)`: `δ = len image f − 0 = 1 ≤ c·r`, the basis
  `b = (ℓ)` of `B` has `D(h, i∘b, y) = ℓ`, and `v_ℓ(ℓ) = v_ℓ(1) + 1`.
- *Torsion does not change `D`.* For `X = ℤ ⊕ ℤ/2`, `Y = ℤ` and `h((a, ε), c) = 2ac`, the bases modulo
  torsion `(1, 0)` and `(1, 1)` give `D = 2` both, as (c) predicts with `det_x(x′ mod tor) = 1`.

### Examples

- The Kummer complexes of `ℤ`: `H¹(ℤ ⫽ ℓ^k) = ℤ/ℓ^k`, with the probe pair of 1.1(e) at every `2m ≤ n`.
- The twisted unit frame of 1.2: score `m` at `(ℓ, m)`, the valuation of `1 − (1 + ℓ^m)`.

### Dependencies

1.1(a)–(c) need only Mathlib's primary components, cardinalities and `ZMod`; 1.1(d)–(g) need the
fibres, maps of fibres, frames and cup products of CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1 and
Mathlib's triangle of mapping cones. 1.2 needs 1.1(g), the tame frames and the test of
FunctionFieldLeadingTerms §5.16, and the exchange of fibres and the frames of
CrystalsAndSyntomicWindowsPartVI §§0.8 and 1.1. 1.3 needs 1.1(b) and the bases modulo torsion of
NeronModelsAndHeightsPartII §3.3.

## Layer 2: Windows of overconvergent Laurent matrices at the characteristic

Throughout this layer `p` is a prime, `v = v_p` on `ℚ_p`, and every Gauss bound and every precision is a
lower bound in the sense of 2.4(a): it bounds the valuations of nonzero elements from below, and `0` meets
every such bound.

### 2.4 Precision and Gauss bounds

(a) *Precision.* For `n ∈ ℤ` and `x ∈ ℚ_p`, `x` has *precision* `n` if `x = 0` or `v(x) ≥ n`, that is
`n ≤ Padic.addValuation x`. Prove: precision `n` is stable under sums and differences; if `x`, `x′`
have precisions `n`, `n′`, then `xx′` has precision `n + n′` and `x^a` precision `a·n` (`a ∈ ℕ`); `1` and
the integers have precision `0`, and `p` precision `1`; if `xy` has precision `n`, `y ≠ 0` and
`m + v(y) ≤ n`, then `x` has precision `m`; if `x − y` has precision `n`, `y ≠ 0` and `v(y) < n`, then
`x ≠ 0` and `v(x) = v(y)`; for `x ∈ ℤ_p` and `n ≥ 0`, `x` has precision `n` if and only if `pⁿ` divides
`x`.

(b) *Gauss bounds.* A polynomial `P ∈ ℚ_p[X]` has *Gauss bound* `n ∈ ℤ` if its `j`-th coefficient has
precision `n + j` for every `j`. Then every value of `P` on the disc `v(x) ≥ −1` (the points of precision
`−1`, `0` among them) has precision `n`; equivalently, every nonzero value there has valuation at least `n`.
Prove: `P = 1` has bound `0` and `X` has bound `−1`; bounds add under sums (with the same `n`) and under
products (`n + n′`); every `P` has some bound, and a bound `n` is a bound `n′` for every `n′ ≤ n`; if `P`
has bound `n` and `x` has precision `0`, then `P(x)` has precision `n`.

- *Compatibility.* `P` has Gauss bound `n` if and only if Mathlib's Gauss norm of `P` at radius `p` for
  the `p`-adic absolute value (`Polynomial.gaussNorm`, the supremum of `‖a_j‖·p^j`) is at most `p^(−n)`;
  the laws for sums and products are then the ultrametric and multiplicative properties of that norm
  (Mathlib `Polynomial.isNonarchimedean_gaussNorm`, `Polynomial.gaussNorm_mul`).

(c) *Integration.* Let `R = (num, den)` be a fraction over `ℚ_p`, `d ∈ ℕ`, `C ∈ ℤ`, such that `num`
and `den` have Gauss bound `C` and `gh_j(R)` has precision `3d − j` for every `j`, and let `x` have
precision `0`. Then `num(x) − den(x)` has precision `C + d`.

(d) *Weighted characteristic polynomials.* Let `A` be a square matrix over `ℚ_p` indexed by a finite
set, and `w`, `t` integer weights on the index set with every `w_j ≤ 0` and `A_ij` of precision
`w_j + t_j − t_i + 1` for all `i`, `j`. Then `det(1 − X·A)` has Gauss bound `Σ_j w_j`.

(e) *Weighted inversion cost.* Let `A` be a square matrix over `ℤ_p`, `r ≥ 0`, `n ∈ ℕ` and `w`, `t`
integer weights with `A_ij` of precision `w_j + t_j − t_i` and `w_j + t_j − t_i ≤ r` for all `i`, `j`,
`det A ≠ 0` and `v(det A) ≤ Σ_j w_j − r + n`. Then `A` has inversion cost `n` (at `ℓ = p`).

Route. (a) The ultrametric inequality and additivity of `v` on products (Mathlib
`Padic.addValuation`). (b) Coefficientwise from (a); the coefficient of `X^j` in a product is a sum of
products of coefficients of degrees adding to `j`; for `P ≠ 0` a bound is the minimum of `v(a_j) − j` over
the support of `P` (a coefficient `a_j = 0` has every precision), and for `P = 0` every integer is a bound;
for `x` of precision `0` each term `a_j x^j` has precision `n + j ≥ n` by (a), hence so has their sum
`P(x)`, and for `x` of precision `−1` each term has precision `n` directly. (c) Let `s = num/den` as a
power series (`s₀ = 1`). Newton's recurrence (FunctionFieldLeadingTerms §1.1, clause (b)),
`j·s_j = Σ_(a+b=j) gh_a(R)·s_b`, gives by induction on `0 < j ≤ d` that `s_j` has precision `d`: the
right side has precision `2d`, since `3d − a ≥ 2d`, and `v(j) ≤ j ≤ d`. Then `num − den = (s − 1)·den`,
so for `j < d` the `j`-th coefficient of `num − den` has precision `d + C + b ≥ C + d` term by term, and for `j ≥ d` its coefficient has precision `C + j ≥ C + d`
by the bounds of `num` and `den`; so every coefficient of `num − den` has precision `C + d`, and so has
its value at `x`. (d) Each entry of `1 − X·A` has bound `w_j + t_j − t_i` (the diagonal `1` needs
`w_j ≤ 0`); in the Leibniz expansion of the determinant each term has bound `Σ_j w_j`, the `t` telescoping
along a permutation. (e) The `(i, j)` entry of the adjugate is the determinant of `A` with row `j`
replaced by the unit vector at `i` (Mathlib `Matrix.adjugate_apply`), whose entries have precision
`w′_l + t_l − t_k` with `w′ = w − r` at `i` and `w′ = w` elsewhere (the cap `w_i + t_i − t_j ≤ r` is used
for the entry `1`), so it has precision `Σ w − r`; then `B = pⁿ·adj(A)/det A` is integral and
`AB = BA = pⁿ`. Status: T1. (OAI26lib, DworkTrace/Val.lean: Prec and its lemmas; DworkTrace/Poly.lean:
Bound, exists_bound, eval, integrate; DworkTrace/Weighted.lean: char_bound, weighted_inv.)

*Needs:* Mathlib `Padic.addValuation`, `Padic.valuation`, `Polynomial.gaussNorm`,
`Polynomial.isNonarchimedean_gaussNorm`, `Polynomial.gaussNorm_mul`, `Matrix.det_apply`,
`Matrix.adjugate_apply`, `Matrix.mul_adjugate`; FunctionFieldLeadingTerms §§1.1 and 3.10.

**Checks.**

- *Zero values.* For `p = 2`, `P = 4(X − 1)` has Gauss bound `1` and not `2`: its coefficients `−4` and
  `4` both have valuation `2`, the bound `1` asks for precisions `1` and `2`, the bound `2` for `2` and
  `3`. Its value `P(1) = 0` has precision `1`, as (b) says, although the ordinary valuation `v(0) = 0` is
  below `1`: for `n > 0`, a reading of the bound as `v(P(x)) ≥ n` fails at every root. The disc statement
  does not reverse: `Q = 4X² − 2X` has every value on the disc `v(x) ≥ −1` of precision `1` (with
  `x = y/2` and `y ∈ ℤ_2`, `Q(x) = y(y − 1)` is even), but its best Gauss bound is `0`, the coefficient
  `−2` having valuation `1 < 1 + 1`.
- *Integration.* For `R = (1 − p⁵X, 1)` and `d = 2`, `gh_j(R) = −p^(5j)` has precision `5j ≥ 6 − j`
  for every `j ≥ 1`, `num` and `den` have Gauss bound `C = 0` (a constant term `1` forces `C ≤ 0`), and
  `num(1) − den(1) = −p⁵` has precision `5 ≥ C + d = 2`. For `R = (1 − pX, 1)` and `d = 2` the
  conclusion fails (`−p` has precision `1 < 2`), and so does the hypothesis at `j = 1`
  (`gh_1 = −p` has precision `1 < 5`).
- *The diagonal needs `w ≤ 0`.* For the `1 × 1` matrix `A = (0)` with `w = 1`, `t = 0`, `det(1 − XA) = 1`
  has bound `0` and not `Σ w = 1`.
- *Weighted cost.* `A = (p²)` with `w = 2`, `t = 0`, `r = 2`: the entry has precision `2 ≤ r`,
  `v(det A) = 2 ≤ 2 − 2 + n` for `n ≥ 2`, and `A` has inversion cost `2` with `B = (1)`; it has no inversion cost
  `1`, where the hypothesis `2 ≤ 1` fails.

### 2.5 Windows and Fredholm polynomials

(a) *Coefficient families and windows.* For a finite set `I`, a *coefficient family* is a function
`V : I × I × ℤ → ℤ_p`, `V_ij(k)` being the `k`-th Laurent coefficient of the `(i, j)` entry. `V` is
*overconvergent of slope* `c ∈ ℕ` if `pⁿ` divides `V_ij(k)` whenever `c·n < |k|`. The window of size `M`
is `win M = {a ∈ ℤ : |a| < M}` (CrystalsAndSyntomicWindows §1.1, clause (k)). The *window matrix* of `V`
is the matrix on `I × win M` with entry `V_ij(a − p·b)` at `((i, a), (j, b))`: the matrix, on the
window, of "substitute `T ↦ T^p`, then multiply by `V`" on vectors of Laurent polynomials. Its transpose
is the matrix, on the `T^a·e_i` cut to the window, of `θ = ψ∘U` with `U_ij(T) = V_ji(T⁻¹)` and
`ψ(Σ c_n Tⁿ) = Σ c_(pn) Tⁿ`. For `diag ∈ ℕ^I` and `z ∈ ℕ` the *horizontal
matrix* of `(P, diag, M, z)` is `diag(diag_i) − z·(window matrix of P)` over `ℤ_p`, the diagonal entry
at `(i, a)` being `diag_i`.

(b) *Fredholm polynomials.* For `u ∈ ℚ_p`, `fro(V, M, u)` is `u` times the window matrix of `V` over
`ℚ_p`, and `fred(V, M, u) = det(1 − X·fro(V, M, u))`, the reversed characteristic polynomial of
`fro(V, M, u)` (Mathlib `Matrix.charpolyRev`). For `b > 0`,
`floorCost(I, b) = −4·#(I × win 4b) = −4·#I·(8b − 1)`.

(c) *The Fredholm bound.* If `V` is overconvergent of slope `c` and `u` has precision `−1`, then
`fred(V, M, u)` has Gauss bound `floorCost(I, c + 1)` for every `M`.

(d) *Columns.* `(P, V, diag, e, u)`, with `e ∈ ℕ^I`, satisfy the *column relation* if `e_i ≤ 1`,
`diag_i = p^(e_i)` and `P_ij(k) = u·V_ij(k)·p^(e_j)` in `ℚ_p` for all `i`, `j`, `k`. Put
`weight(e, M) = Σ_(I × win M) e_i`, which is `(2M − 1)·Σ_i e_i` for `M ≥ 1` and `0` for `M = 0`.

(e) *The horizontal cost.* Assume the column relation, `V` overconvergent of slope `c < b`, `u` of
precision `−1`, `z ∈ ℕ`, `n ∈ ℕ`, `fred(V, M, u)(z) ≠ 0` and
`v(fred(V, M, u)(z)) ≤ floorCost(I, b) − 1 − ⌊M/b⌋ + n`. Then the horizontal matrix `H` of
`(P, diag, M, z)` has inversion cost `n` and `v(det H) = v(fred(V, M, u)(z)) + weight(e, M)`.

Route. (c) With the potential `π(a) = ⌊|a|/b⌋` and the discount `δ(a) = −4` for `|a| < 4b`, `0`
otherwise (`b = c + 1 > c`): the window entry at `((i, a), (j, b′))` has precision
`2π(b′) − π(a) − 1`, since `|a − p b′| ≥ 2b·π(b′) − |a| > b(2π(b′) − π(a) − 1)`; so `fro` has precision
`δ(b′) + π(b′) − π(a) + 1` (as `π(b′) − 3 ≥ δ(b′)` in both cases); apply 2.4(d) with `w = δ`, `t = π`, and
`Σ δ ≥ floorCost(I, b)`. (e) Over `ℚ_p`, `H = (1 − z·fro(V, M, u))·diag(p^(e_j))` by the column relation,
so `det H = fred(V, M, u)(z)·p^weight(e, M)` (Tau Ceti `Matrix.eval_charpolyRev_eq_det_one_sub_smul`);
apply 2.4(e) with `w = δ + e`, `t = π` and `r = 1 + ⌊M/b⌋`: the entries have precision
`δ(y) + π(y) − π(x) + e(y)` by (c), the cap holds as `δ ≤ 0`, `e ≤ 1`, `π(y) ≤ ⌊M/b⌋` and `π(x) ≥ 0`,
and `Σ δ ≥ floorCost(I, b)`. Status: T1. (OAI26lib, DworkTrace/Matrix.lean: Coefs, winMat, hor;
DworkTrace/Window.lean: Dagger, fro, floorCost, fred, fred_bound, Columns, weight, hor_cost.)

*Needs:* §2.4; CrystalsAndSyntomicWindows §1.1; Mathlib `Matrix.charpolyRev`, `PadicInt`; Tau Ceti
`Matrix.eval_charpolyRev_eq_det_one_sub_smul`; FunctionFieldLeadingTerms §3.10.

Counterparts. For `V` overconvergent, `θ` acts on vectors of overconvergent Laurent series over `ℚ_p`,
where it is a Dwork operator for the Frobenius lift `T ↦ T^p` of that dagger algebra
(PadicDifferentialEquationsAndRigidCohomology §RD.6.6), and `fred` is the Fredholm determinant of
PadicDifferentialEquationsAndRigidCohomology §RD.6.5 for a finite matrix; no statement of this layer
uses either comparison. Dwork defines the characteristic series of `ψ∘F` as the limit of the
determinants of its truncations to growing finite sets of monomials (Dwo62, §2, pp. 19–20); the windows
here are such truncations, kept at one finite size and estimated, never passed to the limit.

**Checks.**

- *A monomial.* For `p = 2`, `I` a point, `V = T` (`V(1) = 1`, every other coefficient `0`, slope `1` and
  not slope `0`) and `M = 2`, the window is `{−1, 0, 1}` and the window matrix has entry `1` exactly at
  `(1, 0)` and `(−1, −1)` (`a − 2b = 1`); so `fred(V, 2, 1) = 1 − X` and `fred(V, 2, 1/2) = 1 − X/2`, of
  Gauss bounds `−1` and `−2`, both at least `floorCost(I, 2) = −4·15 = −60`.
- *Weights.* For `I = {1, …, g} ⊔ {1, …, g}` and `e = 1` on the first block, `weight(e, M) = (2M − 1)·g`;
  for `M = 0` the window is empty and the weight is `0`, as `2·0 − 1 = 0` in `ℕ`.
- *The column relation fixes the blocks on nonzero columns.* A nonzero coefficient `P_ij(k)` forces
  `p^(e_j) = P_ij(k)/(u·V_ij(k))`, so `(P, V, u)` determine `e_j` on every nonzero column of `P`. Take
  `I` two singleton blocks and `P` the identity (`P_ii(0) = 1`, every other coefficient `0`). With
  `u = p⁻¹` and `V = P·diag(1, p)` the relation reads `1 = p^(e_1 − 1)` and `1 = p^(e_2)`, so `e = (1, 0)`
  and `diag = (p, 1)`, the weights of the window comparison of CrystalsAndSyntomicWindowsPartVI §3.7(e);
  for `V = P·diag(p, 1)` it reads `1 = p^(e_1)` and `1 = p^(e_2 − 1)`, so `e = (0, 1)` and `diag = (1, p)`,
  the two blocks exchanged; with `u = 1` and `V = P·diag(1, p)` the second equation becomes
  `1 = p^(e_2 + 1)`, which no `e_2 ∈ ℕ` satisfies. Zero columns do not determine their weights: for
  `P = V = 0` every `e ∈ {0, 1}^I` and every `u` satisfy the relation.

### 2.6 Dwork's trace formula in finite form and matching

(a) *Dwork's trace formula on windows.* Let `f : S → R` be a homomorphism of commutative rings, `I` a
finite set, `q > 1` and `c < M` natural numbers, `V` an `I × I` matrix of Laurent polynomials over `S`
whose coefficients vanish in degrees `|k| > c`, `A` the matrix on `I × win M` with entry
`f(coefficient of T^(a − q·b) in V_ij)` at `((i, a), (j, b))`, `d > 0`, and `(t_s)` a finite family of
units of `R` with `Σ_s t_s^k = q^d − 1` if `q^d − 1` divides `k` and `0` otherwise, for every `k ∈ ℤ`. Then
`Σ_s tr(V(t_s)·V(t_s^q)⋯V(t_s^(q^(d−1)))) = (q^d − 1)·tr(A^d)`, where `V(t)` applies `f` to the
coefficients and evaluates at `t`, and the product is taken in the order `r = 0, …, d − 1`. The matrix `A`
is `windowMatrix f q M V`, the window being Mathlib's `Finset.Ioo` from `−M` to `M` and `V(t)` the image
of `V` under Mathlib's `LaurentPolynomial.eval₂` at `f` and `t`; the statement is
`dwork_trace_formula_window`.

(b) *Teichmüller sums, rates and moments.* For a finite field `k` with `p^d` elements, the Teichmüller
lifts `t_a = [a] ∈ W(k)`, `a ∈ k^×` (Mathlib `WittVector.teichmuller`), satisfy the hypothesis of (a)
with `q = p` and `R = W(k)`. For a matrix `V` over the weak completion `GW` of `ℤ[T, T⁻¹]`
(CrystalsAndSyntomicWindows §1.1, clause (c)), its *Teichmüller trace in degree `d`* is
`Σ_(a ∈ k^×) tr(ev_a(V)·ev_(a^p)(V)⋯ev_(a^(p^(d−1)))(V))` for `k = GF(p, d)` (Mathlib `GaloisField`), `ev_u`
the Teichmüller evaluation `T ↦ [u]` (clause (e) there). `V` has *rate* `c` if every entry has support
`c` (clause (j) there); then its Laurent coefficients (clause (d) there) form a coefficient family
overconvergent of slope `c`. A fraction `L` over `ℚ` has the *Teichmüller moments* of `V` if
`p^d·gh_d(L)` equals the Teichmüller trace of `V` in degree `d`, in the fraction field of `W(GF(p, d))`,
for every `d > 0`.

(c) *Matching.* For a fraction `L` over `ℚ_p`, a coefficient family `V` and `M, n ∈ ℕ`, `L` *matches*
`V` at `(M, n)` if `(p^d − 1)·tr(W^d) − p^d·gh_d(L)` has precision `n` for every `d > 0`, `W` the window
matrix of `V` of size `M`. If a fraction `L` over `ℚ` has the Teichmüller moments of a matrix `V` over
`GW` of rate `c`, and `c·n < M`, then the image of `L` in `ℚ_p` matches the coefficient family of `V`
at `(M, n)`.

(d) *The cross estimate.* If `L` matches `V` at `(M, n)` and at `(N, n)`, `V` is overconvergent of slope
`c`, `num` and `den` of `L` have Gauss bound `e`, and `x` has precision `0`, then
`fred(V, M, p⁻¹)(x)·den(x) − fred(V, N, 1)(x)·num(x)` has precision `floorCost(I, c + 1) + e + ⌊n/3⌋`.

Route. (a) The case `n = 1` of Dwork's trace formula for Laurent polynomials,
PadicDifferentialEquationsAndRigidCohomology §RD.6.100, over `R`, with `U_ij(T) = f(V_ji)(T⁻¹)` and
`u_s = t_s⁻¹` (whose power sums satisfy the same hypothesis, as `q^d − 1` divides `k` if and only if it
divides `−k`; and `c < M ≤ (q − 1)·M`): the matrix of its `θ` on the window, with entry `U_ij(q·a − b)`
at `((i, a), (j, b))`, is the transpose of `A`, so `tr(θ^d) = tr(A^d)`, and `U(u_s^(q^(d−1)))⋯U(u_s^q)·U(u_s)` is the transpose of
`V(t_s)⋯V(t_s^(q^(d−1)))`. The formal library proves the identity by an induction on `d` coupling partial
products with shifted windows. (b) The `t_a` are the powers of `t_g` for a generator `g` of the cyclic
group `k^×` (Teichmüller lifts are multiplicative and injective on `k^×`); if `p^d − 1` divides `j` every
`t_a^j` is `1`; otherwise the sum `Σ` of the `j`-th powers has `(t_g^j − 1)·Σ = 0` with `t_g^j ≠ 1`, so
`Σ = 0`, `W(k)` being a domain (Mathlib `WittVector.instIsDomain`). The rate statement is the last clause
of CrystalsAndSyntomicWindows §1.1(j). (c) Fix `d`, put `k = GF(p, d)` and let `W_M` be the window
matrix. Modulo `pⁿ` the entries of `V` are Laurent polynomials over `ℤ/pⁿ` whose coefficients, the
reductions of those of `V` (CrystalsAndSyntomicWindows §1.1(d)), vanish in degrees `|l| > c·n`; the
Teichmüller evaluation at `t_a` reduces modulo `pⁿ` to the evaluation of these polynomials (clause (e)
there), and the images of the `t_a` in `W(k)/pⁿ` keep the power sums of (b). So (a), with `S = ℤ/pⁿ`,
`R = W(k)/pⁿ`, `q = p` and the degree bound `c·n < M`, gives `y ∈ pⁿ·W(k)` for
`y = (p^d − 1)·tr(W_M^d) − (the Teichmüller trace)`. By the moments, `y` is the image of
`x = (p^d − 1)·tr(W_M^d) − p^d·gh_d(L) ∈ ℚ_p`. If `x ≠ 0` and `v(x) < n`, then `u = pⁿ/x ∈ p·ℤ_p` and
`u·(y/pⁿ) = 1` in `W(k)`, so `p` would be a unit of `W(k)`, which it is not (`W(k)/p = k`). Hence `x` has
precision `n`. (d) Let `ρ` be the fraction with numerator `fred(V, M, p⁻¹)·den` and denominator
`fred(V, N, 1)·num`. With `T_M = tr(W_M^d)` and `g = gh_d(L)`, `gh_d(ρ) = −p^(−d)·T_M + T_N − g`, since
ghost components add under products, change sign under inverses and `gh_d det(1 − X·uW) = −u^d·tr(W^d)`
(FunctionFieldLeadingTerms §§1.1 and 1.2); hence
`p^d(p^d − 1)·gh_d(ρ) = −[(p^d − 1)T_M − p^d g] + p^d·[(p^d − 1)T_N − p^d g]` has precision `n`, and as
`v(p^d(p^d − 1)) = d`, `gh_d(ρ)` has precision `n − d ≥ 3⌊n/3⌋ − d`. Numerator and denominator have
Gauss bound `floorCost(I, c + 1) + e` by 2.5(c) (`u = p⁻¹` and `u = 1` have precision `−1`) and 2.4(b);
apply 2.4(c) with `d = ⌊n/3⌋`. Status: (a), (d) T1; (b) T2; (c) T1 given (a), (b) and
CrystalsAndSyntomicWindows §1.1, clauses (d) and (e). (OAI26lib, DworkTrace/Affine.lean: trace_formula;
DworkTrace/Teich.lean: weakCoeffs, Rate, Rate.dagger, teichTrace, TeichMoment, match_teich;
DworkTrace/Compare.lean: Match, cross.)

*Needs:* §§2.4 and 2.5; CrystalsAndSyntomicWindows §1.1; FunctionFieldLeadingTerms §§1.1 and 1.2;
PadicDifferentialEquationsAndRigidCohomology §RD.6.100; Mathlib `LaurentPolynomial`, `WittVector.teichmuller`,
`WittVector.instIsDomain`, `GaloisField`, `Matrix.trace`.

Counterparts. The rigid Lefschetz trace formula and the Monsky–Washnitzer fixed point formula
(PadicDifferentialEquationsAndRigidCohomology §§RD.6.23 and RD.6.26) are the cohomological forms of (a);
they are proved there through nuclear traces on dagger algebras, by another route.

**Checks.**

- *A monomial at `d = 2`.* For `q = 2`, `I` a point, `V = T` (`c = 1`), `M = 2`, `R = ℤ[ω]` with `ω` a
  primitive cube root of unity and `(t_s) = (1, ω, ω²)` (power sums `3` or `0`): `A` sends `e_(−1)` to
  itself, `e_0` to `e_1` and `e_1` to `0`, so `tr(A²) = 1`; the left side is
  `Σ_s t_s·t_s² = Σ_s t_s³ = 3 = (4 − 1)·1`.
- *Teichmüller sums for `𝔽_4`.* The lifts `1`, `[ω]`, `[ω²]` have `j`-th power sum `3` if `3 | j` and
  `0` otherwise; modulo `2` this is `1 = −1` and `0`, Mathlib's `FiniteField.sum_pow_units` for `q = 4`.
- *The moments of the constant matrix.* For `I` a point and `V = 1`, the Teichmüller trace in degree `d`
  is `p^d − 1`, the moments say `gh_d(L) = 1 − p^(−d)`, and `L = (1 − X/p, 1 − X)` has them
  (`gh_d(1, 1 − X) = 1`, `gh_d(1 − X/p, 1) = −p^(−d)`). The window matrix sends `e_b` to `e_(pb)` (or to
  `0` outside the window), so `tr(W^d) = 1` (only `b = 0` returns) and
  `(p^d − 1)·1 − p^d(1 − p^(−d)) = 0`: `L` matches `V` at every `(M, n)` with `M ≥ 1`.
- *The valuation of `p^d(p^d − 1)`.* For `p = 3`, `d = 2` it is `v_3(72) = 2 = d`: `p^d − 1` is a unit.

### 2.7 Squares and window scores

(a) *Twisted Lang rows.* For abelian groups `K`, `U`, an additive endomorphism `φ` of `U`, `z ∈ ℕ` and an
additive `j : K → U`, `(j, φ, z)` is a *twisted Lang row* if `j` is injective, its image is the kernel of
`x ↦ x − z·φ(x)`, and `x ↦ x − z·φ(x)` is onto.

(b) *The profile of a square.* Let `F` be a frame, `k, m ∈ ℕ`, `S` a square of
CrystalsAndSyntomicWindowsPartVI §2.3(b) (top `T → T`, bottom `B → B`, maps left and right, commuting;
its complex `T → T × B → B` in degrees `0` to `2`) with an endomorphism `φ` (of `T` and of `B`, commuting
with the four arrows), and suppose that for every `i` an additive isomorphism
`Hⁱ(T(F, p^k)) ≅ H^(i−1)(S)` carries `Hⁱ(TΦ(F, p^k))` to `H^(i−1)(φ)`. Let `A`, `C` be square matrices
over `ℤ_p` with finite index sets `ι`, `ι′`, and `j_T : (ℤ/p^k)^ι → T`, `j_B : (ℤ/p^k)^ι′ → B` twisted
Lang rows for `(φ, z_m)`, `z_m = 1 + p^m`, with `top∘j_T = j_T∘red_k A` and `bottom∘j_B = j_B∘red_k C`.
Then `R_k(F, p, m)` has a `p`-profile, and if `A` and `C` have inversion cost `⌊k/2⌋`, its net is
`v_p(det A) − v_p(det C)`.

(c) *The window score.* Let `F` be a frame, `m > 0`, `I` a finite set, `P`, `V` coefficient families on
`I`, `diag ∈ ℕ^I` and `M ∈ ℕ`, and suppose that for every `0 < k ≤ m²` the window comparison relation
(CrystalsAndSyntomicWindowsPartVI §3.6(d)) holds for `(I, P, V, diag, k, M)`, the complex `T(F, p^k)`
and its endomorphism `TΦ(F, p^k)`. Say that `(P, V, diag, m, M)` has *horizon* `w ∈ ℤ` if the horizontal
matrices `A` of `(P, diag, M, z_m)` and `B` of `(V, 1, ⌊M/2⌋, z_m)` both have inversion cost `⌊m²/2⌋`
and `v(det A) − v(det B) = w`. If it has horizon `w`, then `F` has score `w` at `(p, m)`.

Route. (b) `left` and `right` commute with `φ`, so they map `image j_T = ker(id − z_mφ on T)` into
`image j_B`, which gives additive `u, v : (ℤ/p^k)^ι → (ℤ/p^k)^ι′` with `left∘j_T = j_B∘u` and
`right∘j_T = j_B∘v`; then `v∘red_k A = red_k C∘u` (apply the injective `j_B` and
`right∘top = bottom∘left`), so `D = (red_k A, red_k C, u, v)` is a square and `(j_T, j_B)` a map of
squares `D → S`. In each degree of the square complexes the sequence `0 → D → S → S → 0`, the last map
`id − z_mφ`, is exact (in degree `1`, on the product of the two rows); so the complex of `D` is
quasi-isomorphic to the fibre of `id − z_mφ` on that of `S`, and by 1.2(b) `H^t(R_k)` is in bijection with
`H^(t−1)(D)`. The complex of `D` has the finite terms `(ℤ/p^k)^ι`, `(ℤ/p^k)^ι × (ℤ/p^k)^ι′` and
`(ℤ/p^k)^ι′` in degrees `0`, `1`, `2`, so every `H^t(R_k)` is finite, `H⁰ = H⁴ = 0` and
`len H² = len H¹ + len H³` (the lengths of the terms have alternating sum `0`). As
`H⁰(D) = ker(red_k A) ∩ ker u` and `H²(D)` is the quotient of `(ℤ/p^k)^ι′` by
`image(red_k C) + image v`, the net is the difference of their lengths, which
FunctionFieldLeadingTerms §3.10, clause (b) (at `ℓ = p`, `n = k`), gives as `v_p(det A) − v_p(det C)`.
(c) For `0 < k ≤ m²` the comparison gives a square on the slots (functions on `I × win M` and on
`I × win ⌊M/2⌋` with values in `W_k = W(k_p)/p^k`, `k_p` the algebraic closure of `𝔽_p`,
CrystalsAndSyntomicWindows §1.1(f)), whose top and bottom follow the rule of
CrystalsAndSyntomicWindowsPartVI §3.6(d) for `(P, diag)` and for `(V, 1)`, an endomorphism acting by
`φ_W = a_W⁻¹` in each coordinate, and the isomorphisms that (b) asks. Take a unit `α` of `W_k` with
`a_W(α) = z_m·α` (CrystalsAndSyntomicWindows §1.1(f)(vi), `m > 0`), so `z_m·φ_W(α) = α`, and let `j_T`,
`j_B` be `c ↦ α·c` on `(ℤ/p^k)^(I × win)`. They are twisted Lang rows for `z_m`:
`α·t − z_m·φ_W(α·t) = α·(t − φ_W(t))`, and `t ↦ t − φ_W(t)` is onto `W_k` with kernel the image of
`ℤ/p^k`, which injects (CrystalsAndSyntomicWindows §1.1(f)(iv), (v)). As `a_W` is a ring map fixing that
image, `a_W(α·c) = z_m·α·c`, so the top sends `α·c` to `α·(diag·c − z_m·(window matrix of P)·c) = α·(A·c)`
and the bottom sends `α·c` to `α·(B·c)`. Now (b), with `C = B`, gives the profile for every
`0 < k ≤ m²` and, at `k = m²` with the inversion costs `⌊m²/2⌋`, the net `w`. Status: (a) definition;
(b) T1 given 1.2(b), CrystalsAndSyntomicWindowsPartVI §2.3(b) and FunctionFieldLeadingTerms §3.10(b);
(c) T1 given (b), CrystalsAndSyntomicWindowsPartVI §3.6(d) and CrystalsAndSyntomicWindows §1.1(f).
(OAI26lib, DworkTrace/Square.lean: LangSES, profile_square; DworkTrace/WinScore.lean: Horizon, win_score;
DworkTrace/WinCmp.lean: Slot, WinCmp.)

*Needs:* §§1.2 and 2.5; CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6;
CrystalsAndSyntomicWindows §1.1; FunctionFieldLeadingTerms §3.10.

**Checks.**

- *The slot rule on `α·c`.* With `a_W(α) = z_m·α`, the top rule
  `h(x)(i, l) = diag_i·x(i, l) − Σ z(P_ii′(l − p·l′))·a_W(x(i′, l′))` at `x = α·c` gives
  `α·(diag_i·c(i, l) − z_m·Σ P_ii′(l − p·l′)·c(i′, l′))`, the horizontal matrix of `(P, diag, M, z_m)`
  applied to `c`; with `φ_W` in place of `a_W` in the rule one would get `z_m⁻¹` in place of `z_m`.
- *A one-coordinate square.* For `ι = ι′` a point, `A = (p)`, `C = (1)`, `u = p·`, `v = id` and `k ≥ 2`,
  the net `len(ker(p) ∩ ker(p)) − len(0) = 1 = v_p(p) − v_p(1)`, the square Check of
  FunctionFieldLeadingTerms §3.10.
- *The empty index set.* For `I = ∅` the slots vanish, the comparison says that `T(F, p^k)` is acyclic,
  both horizontal matrices are empty (determinant `1`, every inversion cost), the horizon is `0`, and
  `R_k` is acyclic: score `0`.

### 2.8 The horizon and the determinant theorem at `p`

(a) *The horizon.* Let `H ∈ ℕ`, `(P, V, diag, e, p⁻¹)` satisfy the column relation, `V` be overconvergent
of slope `c`, and `L` be a fraction over `ℚ_p`. Then for all large `m`, for every `M ≤ H·m²` such that `L`
matches `V` at `(M, m²)` and at `(⌊M/2⌋, m²)`, `(P, V, diag, m, M)` has horizon
`v(L(z_m)) + weight(e, M)`.

(b) *The determinant theorem at `p`.* Let `g ∈ ℕ`, `I = {1, …, g} ⊔ {1, …, g}`, `P` and `V` matrices over
`GW` indexed by `I` with `V = P·diag(1 on the first block, p on the second)` (the matrix `E` of
CrystalsAndSyntomicWindows §1.1, clause (l)), and `L` a fraction over `ℚ` with the Teichmüller moments of
`V` (2.6(b)). Then for all large `H`, for all large `m`, every frame `F` such that, for every
`0 < k ≤ m²`, the window comparison relation (CrystalsAndSyntomicWindowsPartVI §3.6(d)) holds for
`(I, coefficients of P, coefficients of V, diag(p on the first block, 1 on the second), k, H·m²)`, the
complex `T(F, p^k)` and its endomorphism `TΦ(F, p^k)`, has score `v_p(L(1 + p^m)) + (2Hm² − 1)·g` at
`(p, m)`.

Route. (a) Put `β = ⌊m²/64⌋` and `b = c + 1 + 64H`. For `m` large: `β ≥ 1`, `β ≥ −floorCost(I, c + 1)`
and `β ≥ −floorCost(I, b)`; `num` and `den` have Gauss bound `−β` (every polynomial has some bound); and
`num(z_m)` and `num(p·z_m)` are nonzero of valuation at most `β`, by the growth bound of
FunctionFieldLeadingTerms §1.3, clause (c), at `ℓ = p` for the nonzero `num` and the constants `1` and `p`
(valuation at most `K·m ≤ β`). *Step*: if `L` matches `V` at `(M′, n)` and `(N, n)`, `x` has precision
`0`, `num(x) ≠ 0` with `v(num(x)) ≤ t` (`num` and `den` with bound `−t`), `fred(V, N, 1)(x) ≠ 0` with
valuation at most `r`, and `r + 2t < floorCost(I, c + 1) + ⌊n/3⌋`, then `fred(V, M′, p⁻¹)(x) ≠ 0`, its
valuation is at most `r + 2t`, and it equals `v(fred(V, N, 1)(x)) + v(L(x))`: by 2.6(d) and 2.4(a), the
product `fred(V, N, 1)(x)·num(x)` has valuation at most `r + t`, below the precision of the difference,
so `fred(V, M′, p⁻¹)(x)·den(x)` has the same valuation, and `den(x)` has precision `−t`. First step at
`x = p·z_m` with `M′ = N = ⌊M/2⌋`: `fred(V, N, 1)(p·z_m) ≡ 1` modulo `p` is a unit (`r = 0`), and
`fred(V, N, p⁻¹)(p·z_m) = fred(V, N, 1)(z_m)`, so `v(fred(V, ⌊M/2⌋, 1)(z_m)) ≤ 2β`. Second step at `x = z_m`
with `M′ = M`, `N = ⌊M/2⌋`, `r = 2β`: `v(fred(V, M, p⁻¹)(z_m)) = v(fred(V, ⌊M/2⌋, 1)(z_m)) + v(L(z_m)) ≤ 4β`.
The conditions `r + 2β < floorCost(I, c + 1) + ⌊m²/3⌋` hold as `5β < ⌊m²/3⌋`. Cheapness:
`⌊M/b⌋ ≤ β` (`M ≤ Hm²` and `64H < b`), so `4β ≤ floorCost(I, b) − 1 − ⌊M/b⌋ + ⌊m²/2⌋` (as
`6β + 1 ≤ ⌊m²/2⌋`). Then 2.5(e) twice, with `(P, diag, e, p⁻¹)` at `M` and with `(V, 1, 0, 1)` at
`⌊M/2⌋`, gives the inversion costs and `v(det A) − v(det B) = v(L(z_m)) + weight(e, M)`; the second step
also shows `L(z_m) ≠ 0`. (b) `V` has some rate `c` (a matrix over `GW` has a common support,
CrystalsAndSyntomicWindows §1.1(j)), hence its coefficients are overconvergent of slope `c` (2.6(b)); for
`H ≥ 2(c + 1)`, `c·m² < ⌊Hm²/2⌋`, so 2.6(c) gives matching at `(Hm², m²)` and `(⌊Hm²/2⌋, m²)`; the column
relation holds with `u = p⁻¹`, `e = 1` on the first block and `0` on the second, `diag = p^e`;
`weight(e, Hm²) = (2Hm² − 1)·g`; apply (a) with `M = Hm²` and 2.7(c), the valuation of `L(1 + p^m)` over
`ℚ` being that of its image in `ℚ_p` (`Padic.valuation_ratCast`). Status: (a) T1 given 2.4–2.6, the growth
bound being FunctionFieldLeadingTerms §1.3(c); (b) T1 given 2.6(b), 2.6(c) and 2.7(c). (OAI26lib,
DworkTrace/Horizon.lean: horizon; DworkTrace/Determinants.lean: Tags, dwork.)

*Needs:* §§2.4, 2.5, 2.6 and 2.7; CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartVI §3.6;
Mathlib `Padic.valuation_ratCast`; FunctionFieldLeadingTerms §1.3.

**Checks.**

- *The inequalities.* With `β = ⌊m²/64⌋ ≥ 1` and both floor costs at least `−β`, the two steps need
  `0 + 2β < ⌊m²/3⌋ − β` and `2β + 2β < ⌊m²/3⌋ − β`, and cheapness needs `4β ≤ −β − 1 − β + ⌊m²/2⌋`; all
  follow from `64β ≤ m²`, which gives `5β < 21β ≤ ⌊m²/3⌋` and `6β + 1 ≤ 32β ≤ ⌊m²/2⌋`. At `m = 8`:
  `β = 1`, `⌊64/3⌋ = 21 > 5` and `⌊64/2⌋ = 32 ≥ 7`.
- *The weight.* `weight(e, Hm²) = (2Hm² − 1)·Σ_i e_i = (2Hm² − 1)·g`; for `H = 1`, `m = 1`, `g = 1` it is `1`,
  the window `{0}` of size `1` with one Lie coordinate.
- *`g = 0`.* The index set is empty, the Teichmüller traces vanish, so `L` is cross-equal to `1`
  (FunctionFieldLeadingTerms §1.1(c)) and `v_p(L(1 + p^m)) = 0`; the comparison makes every `T(F, p^k)`
  acyclic, and the score `0 + (2Hm² − 1)·0 = 0` is that of the acyclic run complexes.

### Examples

- The coefficient family of the constant matrix `1` and the fraction `L = (1 − X/p, 1 − X)`: they match
  at every `(M, n)` with `M ≥ 1` (the Checks of 2.6), and for `m ≥ 1`,
  `L(1 + p^m) = ((p − 1 − p^m)/p)/(−p^m)` has valuation `−1 − m`, as `p − 1 − p^m ≡ −1` modulo `p`
  (for `p = 2`, `m = 1`: `L(3) = 1/4`, of valuation `−2`). Both lower bounds, `M ≥ 1` and `m ≥ 1`, are
  needed. At the empty window
  `M = 0` the window trace is `0` and the discrepancy is `−p^d(1 − p^(−d)) = 1 − p^d`, of valuation `0`, so
  they match at `(0, n)` only for `n = 0`. At `m = 0` and `p = 2` the point is `2`, where the numerator
  `1 − 2/2` vanishes, so `L(2) = 0` has valuation `0` (Conventions), not `−1`.
- A window matrix of a monomial `T^s`: its entries are `1` exactly where `a − p·b = s`.

### Dependencies

2.4 needs Newton's recurrence and the inversion cost of FunctionFieldLeadingTerms §§1.1 and 3.10, and
Mathlib's `p`-adic valuation, Gauss norm and adjugate. 2.5 needs 2.4, the window of
CrystalsAndSyntomicWindows §1.1 and the inversion cost of FunctionFieldLeadingTerms §3.10. 2.6 needs
2.4, 2.5, the ghost calculus of FunctionFieldLeadingTerms §§1.1 and 1.2, the weak completion, Laurent
coefficients, Teichmüller evaluation, Witt vectors and supports of CrystalsAndSyntomicWindows §1.1, and
Dwork's trace formula for Laurent polynomials of PadicDifferentialEquationsAndRigidCohomology §RD.6.100.
2.7 needs 1.2, 2.5, the length of a square of FunctionFieldLeadingTerms §3.10, the fibres, squares,
slots and window comparison of CrystalsAndSyntomicWindowsPartVI §§0.8, 2.3 and 3.6, and the Witt
vectors of CrystalsAndSyntomicWindows §1.1. 2.8 needs 2.4–2.7, the growth bound of
FunctionFieldLeadingTerms §1.3, the supports of CrystalsAndSyntomicWindows §1.1 and the window
comparison of CrystalsAndSyntomicWindowsPartVI §3.6.

## Layer 3: Readouts and the input over the torus

### 3.9 Single levels and the readout

(a) *A single level.* Let `ℓ` be a prime and `m, c, t, r ∈ ℕ`; `X`, `Y` abelian groups,
`h : X × Y → ℚ` biadditive, `x ∈ X^r` a basis modulo torsion and `y ∈ Y^r` with `D(h, x, y) ≠ 0`
(1.3(c)); `B` torsion-free, `Q` finite and `A`, `E`, `G` finite abelian groups; additive maps
`i : B → X`, `loc : X → Q`, `bd : Q → T` and `down : T → S` with `i` injective, `image i = ker loc`,
`image loc = ker bd`, `image bd = ker down` and `down` onto; `ℓ^c·Q[ℓ^∞] = 0`; additive
`κ : B → A`, `π : A → T` and `j : T → E` such that the sequence
`B → B → A → T → T → E` (maps `ℓ^m`, `κ`, `π`, `ℓ^m`, `j`) is exact at each inner term; `ev : E → (ℤ/ℓ^m)^r`
additive and onto with `ev∘j = 0`; `ℓ^m·E = 0`; `len_ℓ E ≤ len_ℓ A + t`; a probe pair `(ι, β)` at `(ℓ, m)`
with `ι : A → G` and `β : A → E`; the *trace identity*: for `b ∈ B` and every `u`, the image of
`ev(β(κ(b)))_u` under `ℤ/ℓ^m → ℚ/ℤ`, `a ↦ a/ℓ^m`, is the class of `h(i(b), y_u)/ℓ^m`; `c ≤ t`; `12t < m`;
`v_ℓ D(h, x, y) + c·r ≤ t`; and the *trigger*: either `S[ℓ^∞]` is finite of length at most `t`, or
`(len_ℓ G − len_ℓ Q − m·r) + len_ℓ tor X + c·r ≤ t`. Then `S[ℓ^∞]` is finite and
`len_ℓ G − len_ℓ Q − m·r = len_ℓ S[ℓ^∞] − len_ℓ tor X + v_ℓ D(h, x, y)`.

(b) *Readouts.* For an abelian group `S`, a prime `ℓ`, `r, m ∈ ℕ` and integers `x`, `y`, `reg`, `u`, the
*readout* `Readout S ℓ r m x y reg u` holds if for every `t ∈ ℕ` with `12t < m`, `⌊√m⌋ ≤ t`, `1 < m`, `reg + ⌊√m⌋·r ≤ t`, `y ≤ t`,
and either `S[ℓ^∞]` finite of length at most `t` or `u + x + ⌊√m⌋·r ≤ t`: `S[ℓ^∞]` is finite and
`u = len_ℓ S[ℓ^∞] − x + reg`.

(c) *Reading a score.* Let `F` be a frame, `ℓ` a prime, `m, r ∈ ℕ`, `X` an abelian group, `Y` a finitely
generated abelian group, `Q` finite and `S` an abelian group, with `H⁰(ar)` torsion-free; `h : X × Y → ℚ`
biadditive, `x ∈ X^r` and `y ∈ Y^r` bases modulo torsion with `D(h, x, y) ≠ 0`; additive
`i : H⁰(ar) → X` injective, `loc : X → Q`, `bd : Q → H¹(ar)` and `down : H¹(ar) → S`, exact at `X`, at `Q`
and at `H¹(ar)`, with `down` onto; `ℓ^⌊√m⌋·Q[ℓ^∞] = 0`; `H³(ar) = 0`; `F` good; an additive
`d : H²(ar) → Hom(Y, ℚ/ℤ)` with `Splits(d)` (AbelianDualityOnTori §2.6(b): onto, with kernel `n`-divisible
within itself for every `n ≥ 1`) and `d(cup_(ℓ^m) z)(v) = h(i(z), v)/ℓ^m` in `ℚ/ℤ` for all `z ∈ H⁰(ar)`
and `v ∈ Y`; `F` with score `w` at `(ℓ, m)`; and `u = w + len_ℓ tor Y − len_ℓ Q − m·r`. Then the readout of
(b) holds for `(S, ℓ, r, m, len_ℓ tor X, len_ℓ tor Y, v_ℓ D(h, x, y), u)`.

(d) *One prime.* Let `S`, `ℓ`, `r` be as in (b), `R ∈ ℤ` and `x, y, reg, u ∈ ℤ`. If the readouts of (b)
hold for `(S, ℓ, r, m, x, y, reg, u + m(R − r))` for all large `m`, and `S[ℓ^∞]` is finite or `R = r`,
then `R = r`, `S[ℓ^∞]` is finite and `u = len_ℓ S[ℓ^∞] − x + reg`.

(e) *All primes.* Let `X`, `Y` be finitely generated abelian groups, `S` a torsion abelian group with
`S[ℓ₀^∞]` finite for some prime `ℓ₀`, `a`, `d`, `ν` rationals `> 0`, `r ∈ ℕ` and `R ∈ ℤ`, and suppose that
for every prime `ℓ` the readouts of (b) hold for
`(S, ℓ, r, m, len_ℓ tor X, len_ℓ tor Y, v_ℓ d, v_ℓ a − v_ℓ ν + len_ℓ tor Y + m(R − r))` for all large `m`.
Then `R = r`, `S` is finite and `a = d·#S·ν/(#tor X·#tor Y)`. This is `readouts_at_every_prime`.

Route. (a) In the formal library's order. 1.3(d) gives a basis `b` of `B` with `D(h, i∘b, y)` of
valuation `v_ℓ D(h, x, y) + δ`, `δ = len image(loc) − len tor X ≤ c·r`. `κ` on the coordinates of `b`
gives an injection `(ℤ/ℓ^m)^r → A` (`B/ℓ^m ≅ (ℤ/ℓ^m)^r`). 1.3(a), with exponent `c + t`, gives
`len T[ℓ^m] = len Q − len image(loc) + len S[ℓ^∞]` and kills `T[ℓ^∞]` by `ℓ^(c+t)` (in the second case of
the trigger its hypothesis holds: `len T[ℓ^m] = len A − m·r ≤ len G − m·r`, `ι` being injective, and
`len image(loc) = δ + len tor X ≤ c·r + len tor X`). The matrix `M = ev∘β∘κ` on `(ℤ/ℓ^m)^r` is the
reduction of the height matrix of `(i∘b, y)`, whose entries are integers by the trace identity, so
`len ker M = v_ℓ D(h, i∘b, y)` (FunctionFieldLeadingTerms §3.10(a), the valuation being at most
`t ≤ m`). The image of `κ` contains `ℓ^(c+t)·A`, as `A/image κ ≅ image π = T[ℓ^m]`. `j` is injective on
`T[ℓ^m]` (an `ℓ^m y` with `ℓ^(2m) y = 0` is `0`, as `ℓ^(c+t)` kills `T[ℓ^∞]`) and, as `ev∘j = 0`,
`j(T[ℓ^m])` is a subgroup of `ker ev` of colength `len E − len A ≤ t` (`len ker ev = len E − m·r`,
`len A = m·r + len T[ℓ^m]`), so `ℓ^(c+2t)` kills `ker ev`. 1.1(b) with exponent `c + 2t`
(`4(c + 2t) < m` since `c ≤ t` and `12t < m`; `len ker M ≤ t`) gives `len G = len A + len ker M`.
Exactness gives `image κ ≅ B/ℓ^m B ≅ (ℤ/ℓ^m)^r` and `image π = T[ℓ^m]`, so `len A = m·r + len T[ℓ^m]`;
then `len G = m·r + (len Q − len image(loc) + len S[ℓ^∞]) + (v_ℓ D(h, x, y) + len image(loc) − len tor X)`,
which is the identity. (b) A definition. (c) Fix `t` as in (b). As `m ≥ 2`, `2m ≤ m²`, and the score gives
the `ℓ`-profile of `R_k = W_(z_m)(F) ⫽ ℓ^k` for `0 < k ≤ m²`. 1.1(g) with `n = ℓ^m` gives
`e_i : Hⁱ(ar ⫽ ℓ^m) ≅ Hⁱ(R_m)` with `β(e₁(δz)) = e₂(cupMod_(ℓ^m) z)`. Top degree: as `H³(ar) = 0`, the
sequence of the fibre gives `H³(ar ⫽ ℓ^m) ≅ H²(ar)/ℓ^m ≅ Hom(Y[ℓ^m], ℚ/ℤ)` (the last clause of
AbelianDualityOnTori §2.6(b)), of length `len Y[ℓ^m] = len tor Y` (1.3(b); `len tor Y ≤ t < m`); so
`len H³(R_m) = len tor Y < m`, 1.1(f) (`H⁴ = 0` by the profile) gives `len H³(R_(m²)) = len tor Y`, and the
net gives `len H¹(R_(m²)) = w + len tor Y`. 1.1(e) (`H⁰ = 0` by the profile) gives a probe pair `(ι, β)`
from `H¹(R_m)` into `H¹(R_(m²))`. Apply (a) with `c = ⌊√m⌋`, `B = H⁰(ar)`, `T = H¹(ar)`,
`A = H¹(ar ⫽ ℓ^m)`, `E = H²(ar ⫽ ℓ^m)`, `G = H¹(R_(m²))` (all three finite by the profile), the sequence of
the fibre `ar ⫽ ℓ^m` (`κ` and `j` its connecting maps), the probe pair `(ι∘e₁, e₂⁻¹∘β∘e₁)`, and `ev(a)_s`
the element of `ℤ/ℓ^m` whose image in `ℚ/ℤ` is `d(H²(π)a)(y_s)`. Its hypotheses: `ev` is onto, since
`H²(π)` maps `E` onto `H²(ar)[ℓ^m]`, `d` induces a map of `E` onto `Hom(Y, ℤ/ℓ^m)` (the third clause of
AbelianDualityOnTori §2.6(b)) and `y` is a basis modulo torsion; `ev∘j = 0` as `H²(π)∘j = 0`;
`ℓ^m·E = 0` by 1.1(d); `len E = len H²(R_m) = len A + len H³(R_m) ≤ len A + t` (the profile at `k = m`);
the trace identity, as `e₂⁻¹βe₁κz = cupMod_(ℓ^m) z` and `d(cup_(ℓ^m) z)(y_s) = h(i(z), y_s)/ℓ^m`; and
`len G − len Q − m·r = u`, so the trigger and the conclusion of (a) are those of (b). (d) For `n` large
put `m = n²`, so `⌊√m⌋ = n`, and `t = n + n·r`; then `12t < m`, `n ≤ t`, `reg + n·r ≤ t` and `y ≤ t` for `n`
large, and the trigger holds (if `S[ℓ^∞]` is finite its length is at most `t` for `n` large; otherwise
`R = r` and `u + x + n·r ≤ t` for `n` large); so `u + n²(R − r) = len S[ℓ^∞] − x + reg` for all large `n`,
which forces `R = r` (compare `n` and `n + 1`). (e) (d) at `ℓ₀` gives `R = r`; then (d) at every `ℓ` gives
`S[ℓ^∞]` finite with `len S[ℓ^∞] = v_ℓ(a·#tor X·#tor Y/(d·ν))`; a torsion group with these primary parts
is finite of that order (Conventions). Status: (a) T2, the side conditions being the formal library's;
(c) T1 given (a), 1.1(e)–(g), 1.3(b) and AbelianDualityOnTori §2.6(b); (b), (d), (e) T1. (OAI26lib,
LeadingCoefficient/Level.lean: level; LeadingCoefficient/ReadScore.lean: Readout, readScore;
LeadingCoefficient/BirchSwinnertonDyer.lean: single_prime, conclude; CompactSupportDuality/Splits.lean:
Splits, tors, coker.)

*Needs:* §§1.1, 1.2 and 1.3; CrystalsAndSyntomicWindowsPartVI §1.1; AbelianDualityOnTori §2.6; Mathlib
`AddCircle`, `Nat.sqrt`, `padicValRat`; FunctionFieldLeadingTerms §3.10.

**Checks.**

- *The exponents.* In (a), `4(c + 2t) ≤ 12t < m`; in (d), `12(n + n·r) < n²` for `n > 12(1 + r)`: at
  `r = 1`, `n = 25`, `600 < 625`.
- *One level says nothing.* For `m = 1` the readout holds for every `u` (its premise `1 < m` fails),
  and for `m = 2` no `t` has `12t < 2` and `⌊√2⌋ = 1 ≤ t`: the content of (d) is in all large `m`.
- *The trivial group.* For `X = Y = S = 0` the readouts of (e) say
  `v_ℓ(a) − v_ℓ(ν) + m(R − r) = v_ℓ(d)` for every `ℓ` and all large `m`, so `R = r` and `a = d·ν`, the
  formula with `#S = #tor X = #tor Y = 1`.
- *Finite support.* `S = ⊕_ℓ ℤ/ℓ` over all primes is torsion with every primary part finite, but no
  positive rational has `v_ℓ = 1` for every `ℓ`: the readouts of (e) cannot hold for it.

### 3.10 The input over the torus

Let `p` be a prime and `f` a family over the torus window, that is, a family over the window of the
line over `𝔽_p` in the sense of FunctionFieldLeadingTerms §1.27, clause (a): the torus
`𝕋_p = Spec 𝔽_p[T, T⁻¹]` is the open of the window of the projective line over `𝔽_p` with ends `0` and
`∞` (NeronModelsAndHeights §1.1(b)), and `f` consists of projective abelian schemes `A`, `D` over `𝕋_p`
forming a dual pair with a biadditive class `P`, commutative groups `A_η`, `D_η` over `K = 𝔽_p(T)` with
Néron models `N`, `M` over the line, and the cartesian arrows that identify `A`, `D` with the restrictions
of `N`, `M` to `𝕋_p`. By clause (b) of that section, `A_η` and `D_η` are the generic fibres of `A` and `D`
(through the unique cartesian arrows `a_η`, `d_η` compatible with the Néron models), abelian varieties
over `K` in duality by the generic class `P_η`.

(a) *L-fractions.* An *L-fraction* of `A` is a fraction `L` over `ℚ` with `IsL(p, A, L)`, the predicate
of FunctionFieldLeadingTerms §1.26(a) for the scheme `𝕋_p`: for every `n > 0`, `gh_n(L)` is the sum,
over the `𝔽_(p^n)`-points `x` of `𝕋_p` (the morphisms `Spec 𝔽_(p^n) → 𝕋_p`), of the trace of the fibre
`A_x` (the trace of the geometric Frobenius polynomial, NeronModelsAndHeightsPartII §1.1). This is the
predicate of the class of rationality of FunctionFieldLeadingTerms §1.5(a): an L-fraction is the
incomplete L-function, over the points of the torus only, with no factor at the two ends. Two
L-fractions of `A` are cross-equal (FunctionFieldLeadingTerms §1.26(b)).

(b) *The statement over the torus.* For a family `f`, `KT(f)` is the leading-term statement of
FunctionFieldLeadingTermsPartIV §4.16(b) for `f`, with the leading value of its §4.16(a); over the window
of the line it reads: if `Ш(A_η)[ℓ^∞]` is finite for some prime `ℓ` (`ℓ = p` allowed), `A_η(K)` and
`D_η(K)` are finitely generated, `h` is a height for `(A_η, D_η, P_η)` (NeronModelsAndHeightsPartII
§3.3(b)) and `d > 0` is a regulator of `h` (NeronModelsAndHeightsPartII §3.3(d)), then `Ш(A_η)` is
finite and some L-fraction `L` of `A` has a lead (FunctionFieldLeadingTerms §1.3(a)) of order
`rank A_η(K)` and value `d·#Ш(A_η)·vol/(#tor A_η(K)·#tor D_η(K))`, where `vol = volume(N, {0, ∞})`
(NeronModelsAndHeights §3.4(c)) and `Ш` is the group of DivisorClassesOnSurfacesOverFiniteFieldsPartIII
§1.2.

(c) *The torus class* is FunctionFieldLeadingTermsPartIV §4.17(a): it asks `KT(f)` for every prime `p`
and every family `f` over `𝕋_p`.

FunctionFieldLeadingTermsPartIV states the leading-term statement for a family over a window of any
base (its §4.16(b)) and the transfer class (its §4.17(b)), by which a property that holds for the
generic data of every family `f` with `KT(f)` over every window of a base holds for every pair of
abelian varieties in duality over its function field, with Néron models; TransferToTheTorus plans the
proof of the transfer class from the torus class and further classes. (b) and (c) recall the statement
and its class for the window of the line, the case this roadmap proves, on the families of
FunctionFieldLeadingTerms §1.27 and the L-fractions of FunctionFieldLeadingTerms §1.26, which that
roadmap states over a window of any base and over any scheme.

**Theorem.** Assume the following twelve classes, each stated where it is cited:

- the crystal: a crystal theory (CrystalsAndSyntomicWindowsPartIV §3.4(g), with its construction §3.4(h));
- the crystalline trace identity (CrystalsAndSyntomicWindowsPartV §2.2(e));
- the syntomic window comparison (CrystalsAndSyntomicWindowsPartVI §3.7(e));
- deep tails (CrystalsAndSyntomicWindowsPartVII §3.7(e));
- existence of universal vector extensions, the class (UV) (AbelianDualityAndLiftingPartII §1.2(e));
- existence of models, the class (Mod) (AbelianDualityAndLiftingPartII §3.5(e));
- the class of the arithmetic package (FunctionFieldLeadingTermsPartII §3.9(b));
- the depth package (FunctionFieldLeadingTermsPartII §4.13(b));
- the class of the twisted length test (FunctionFieldLeadingTerms §5.20(a));
- the class of rationality on the torus (FunctionFieldLeadingTerms §1.5(a));
- the class of the sign on the torus (FunctionFieldLeadingTerms §1.5(b));
- the class on `Ш` (the statement of DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, clauses
  (a)–(c), for every base), of which only the clause that `Ш` is torsion is used.

Then the torus class holds: `KT(f)` for every prime `p` and every family `f` over `𝕋_p`.

In the collection's Lean development this class is proved by an instance with these twelve class
arguments, and the assembly file's closed term of the class applies that instance to a term of each of
the twelve (eleven theorems and, for the crystal, a definition), all outside this part. So here the
statement is conditional on the twelve classes, and it is the input over the torus, for a family and
the incomplete L-function: it is not the rank and leading-coefficient formula, which
FunctionFieldLeadingTermsPartIV deduces over every base (its §4.10) from the transfer class, whose
proof TransferToTheTorus plans from this input, and the factors at the ends. It has the form, for the
library's objects, of the theorem of Kato and Trihan (section on provenance below).

Route, the formal library's, in order. (1) The regulator gives `r` and bases modulo torsion `x`, `y` with
`d = |D(h, x, y)| ≠ 0`. (2) The class of rationality gives an L-fraction `L` of `A`; a lead `(R, a)` of
`L` exists (FunctionFieldLeadingTerms §1.3(a)); the class of the sign gives `a > 0`. (3) At `p`: the ring
of the torus is a principal ideal domain (CrystalsAndSyntomicWindows §1.1(b)), so a universal vector
extension and a model with its crystal exist ((UV), (Mod) and the crystal); the crystalline trace
identity (`p^d` times the trace sum over a field with `p^d` elements is the Teichmüller trace of the
crystal's Verschiebung matrix) and the definition of an L-fraction give the Teichmüller moments of `V`
(2.6(b)); the syntomic window comparison gives `C` with comparisons of window size `j` at every level
`k > 0` and depth `j ≥ C·k` for every condition with a tail there, and deep tails give `T` with tails of
the deep conditions (CrystalsAndSyntomicWindowsPartVII §1.1(h)) at level `k > 0` and depth `j ≥ T·k`; for
`H > max(C, T)`, chosen also large for 2.8(b), with `P` and `V` the crystal's matrices (`V = P·diag(1, p)`,
`g` the relative dimension) and the tangent basis that the package carries, the frame of the deep
condition at depth `H·m²` (CrystalsAndSyntomicWindowsPartVI §1.1(h)) has, for all large `m`, score
`v_p(L(1 + p^m)) + (2Hm² − 1)·g` at `(p, m)` (2.8(b)). (4) As `A_η(K)` is finitely generated, the depth
package makes every large depth good, hence the depth `H·m²` for large `m` (`H·m² ≥ m`); at a good depth
`j`, `Q` is finite with `#Q = vol·p^((2j − 1)g)` (FunctionFieldLeadingTermsPartII §4.13(a)), so
`vol > 0`. (5) For `ℓ ≠ p`, all large `m` and a good depth `H·m²`: multiplication by `ℓ` is bijective on
the geometric local groups of the deep condition at both ends (a clause of goodness), so by the class of
the twisted length test its frame is tame at `ℓ` and passes the test at `(ℓ, m)` with value
`v_ℓ(L(1 + ℓ^m))`, and 1.2(c) gives that score. (6) Apply 3.9(e) with `X = A_η(K)`, `Y = D_η(K)`,
`S = Ш(A_η)` (torsion, by the class on `Ш`) and `ν = vol`: for each `ℓ` and all large `m`, the depth
package gives `ℓ^⌊√m⌋·Q[ℓ^∞] = 0` at depth `H·m²`; the lead gives `v_ℓ(L(1 + ℓ^m)) = v_ℓ(a) + R·m`
(FunctionFieldLeadingTerms §1.3(b)); the class of the arithmetic package (applied to the height `h`, to
`D_η(K)` finitely generated and to three clauses of goodness) gives the data of 3.9(c) for the frame of
the deep condition (`H⁰(ar)` torsion-free and injecting into `A_η(K)`, the maps to `Q`, to `H¹(ar)` and
onto `Ш` with their exactness, `H³(ar) = 0`, goodness of the frame, the map `d` with `Splits(d)` and the
pairing identity); and 3.9(c) gives the readout with `u = w + len tor Y − len Q − m·r`, where
`len Q = v_ℓ(vol·p^((2Hm² − 1)g))`, so `u = v_ℓ(a) − v_ℓ(vol) + len tor Y + m(R − r)` at every prime (the
term `(2Hm² − 1)g` cancels at `p` and is absent at `ℓ ≠ p`). (7) 3.9(e) gives `R = r`, `Ш(A_η)` finite and
`a = d·#Ш(A_η)·vol/(#tor A_η(K)·#tor D_η(K))`, and `rank A_η(K) = r`. Status: T2, the choices of `H` and
of the eventual filters being the formal library's. (OAI26lib, LeadingCoefficient/KatoTrihan.lean: the
instance of GmKT; LFunctions/KT.lean: Family.leading, Family.KT, GmKT; LFunctions/L.lean: traceSum, IsL;
the assembly file: GmKT.functionBSD.)

*Needs:* §§1.2, 2.6, 2.8 and 3.9; CrystalsAndSyntomicWindows §1.1; CrystalsAndSyntomicWindowsPartIV §3.4;
CrystalsAndSyntomicWindowsPartV §2.2; CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7;
AbelianDualityOnTori §2.6; NeronModelsAndHeights §§1.1 and 3.4; NeronModelsAndHeightsPartII §§1.1 and 3.3;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3;
FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20;
FunctionFieldLeadingTermsPartII §§3.9 and 4.13; CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7;
FunctionFieldLeadingTermsPartIV §§4.16 and 4.17;
AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.5.

**Checks.**

- *The exponent identity of step (6).* With `[ℓ = p]` equal to `1` at `p` and `0` elsewhere,
  `u = (v_ℓ(a) + R·m + [ℓ = p](2Hm² − 1)g) + len tor Y − (v_ℓ(vol) + [ℓ = p](2Hm² − 1)g) − m·r`, which is
  `v_ℓ(a) − v_ℓ(vol) + len tor Y + m(R − r)`.
- *A constant elliptic curve.* For an elliptic curve `E` over `𝔽_p` and the constant family `E × 𝕋_p`:
  `A_η(K) = D_η(K) = E(𝔽_p)` (a map from the projective line to `E` is constant), so the rank is `0`,
  the regulator is the empty determinant `d = 1`, and both torsion orders are `#E(𝔽_p)`; `Ш = 0` (the
  constant curve over the line, DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, Checks); and
  `vol = p^1·(#E(𝔽_p)/p)² = #E(𝔽_p)²/p` (NeronModelsAndHeights §3.4, Checks: `16/3` for `y² = x³ − x`
  over `𝔽_3`). The predicted lead is `(0, 1·1·(#E(𝔽_p)²/p)/#E(𝔽_p)²) = (0, 1/p)`, the lead of the
  L-fraction `(1 − (a/p)X + X²/p, 1 − aX + pX²)` of the constant curve (FunctionFieldLeadingTerms §1.5,
  Checks), whose value at `1` is `(#E(𝔽_p)/p)/#E(𝔽_p)`.
- *The depth exponent.* At depth `j = H·m²` the order `#Q = vol·p^((2j − 1)g)` has `p`-adic length
  `v_p(vol) + (2Hm² − 1)g`, the weight of 2.8(b): the window term of the score and the depth term of
  `len Q` are the same number, which is why they cancel at `p`.

### 3.12 The input over the torus from the theorems of its suppliers

(a) *Without the class of the sign.* Given the eleven classes of 3.10 other than the class of the sign,
for every prime `p` and every family `f` over `𝕋_p` under the hypotheses of `KT(f)`: `Ш(A_η)` is finite
and some L-fraction of `A` has a lead `(R, a)` with `R = rank A_η(K)` and
`|a| = d·#Ш(A_η)·vol/(#tor A_η(K)·#tor D_η(K))`.

(b) *From the crystalline trace identity and the class of cells.* Given the crystalline trace identity
(CrystalsAndSyntomicWindowsPartV §2.2(e)) for the crystal theory that
CrystalsAndSyntomicWindowsPartIV §3.4(h) constructs, the class of cells (FunctionFieldLeadingTerms
§2.7(e)) and, in place of the ten other classes of 3.10 besides the class of the sign, the theorems of
their homes that the route names (that crystal theory, from CrystalsAndSyntomicWindowsPartIII §1.1;
CrystalsAndSyntomicWindowsPartVI §3.7(g); CrystalsAndSyntomicWindowsPartVII §3.7(e);
AbelianDualityAndLiftingPartII §§1.2(e) and 3.9; FunctionFieldLeadingTermsPartII §§3.12(b) and 4.21(b);
FunctionFieldLeadingTerms §5.20(c), applied to the class of cells; FunctionFieldLeadingTerms §4.23(d);
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a)), the conclusion of (a) holds.

(c) *With the sign.* Given the crystalline trace identity for that crystal theory, the class of cells,
the theorems named in (b) and the class of the sign, the torus class holds. 3.10 follows from (a), the
class of the sign giving `a > 0`.

Route. (a) Steps (1)–(7) of 3.10 with `|a|` in place of `a`: `a ≠ 0` as the value of a lead
(FunctionFieldLeadingTerms §1.3(a)), and `v_ℓ|a| = v_ℓ(a)`, so the readouts of step (6) are unchanged and
3.9(e), applied with `|a| > 0`, gives the value of `|a|`. (b) In (a) the ten classes other than the
crystalline trace identity are theorems of their homes, the class of the twisted length test given the
class of cells: the crystal is the crystal theory of CrystalsAndSyntomicWindowsPartIV §3.4(h), built
from the weak universality that CrystalsAndSyntomicWindowsPartIII §1.1 proves; the syntomic window comparison is
CrystalsAndSyntomicWindowsPartVI §3.7(g), with its explicit constant; deep tails are proved in
CrystalsAndSyntomicWindowsPartVII §3.7(e), with no class argument; (UV) is proved in
AbelianDualityAndLiftingPartII §1.2(e), and (Mod) follows from AbelianDualityAndLiftingPartII §3.9 with no
named class; the arithmetic package is FunctionFieldLeadingTermsPartII §3.12(b) and the depth package
FunctionFieldLeadingTermsPartII §4.21(b); the class of the twisted length test is
FunctionFieldLeadingTerms §5.20(c) applied to the class of cells (FunctionFieldLeadingTerms §2.7(e)),
which stays a hypothesis: FunctionFieldLeadingTerms states it as a class and gives a route to its
instance through the cells of a cut of the torus (FunctionFieldLeadingTerms §2.25, not used here), as a
known theorem and not as one of its targets; rationality on the torus is FunctionFieldLeadingTerms
§4.23(d); and `Ш` is torsion by DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3(a). (c) (b), with `a > 0` from the class of the
sign, so `|a| = a`; the same step turns (a) into 3.10. Status: (a) T2, as 3.10; (b), (c) T2, and as far
as the named owners prove their statements: several of them are T2 at their homes. The crystalline
trace identity is stated by its home given six inputs, the class of cells is a class at its home, and
the class of the sign is FunctionFieldLeadingTermsPartIV §3.9(c) (not used here) given the resolution
statement (R₀) over `𝔽_p` for every prime `p`, so none of the three is discharged here.

*Needs:* §3.10; CrystalsAndSyntomicWindowsPartIII §1.1; CrystalsAndSyntomicWindowsPartIV §3.4;
CrystalsAndSyntomicWindowsPartV §2.2; CrystalsAndSyntomicWindowsPartVI §3.7;
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3;
FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20; FunctionFieldLeadingTermsPartII §§3.12 and 4.21;
CrystalsAndSyntomicWindowsPartVII §3.7; FunctionFieldLeadingTermsPartIV §§4.16 and 4.17;
AbelianDualityAndLiftingPartII 1.2; AbelianDualityAndLiftingPartII 3.9.

**Checks.**

- *What the readouts cannot see.* The readouts of 3.9 depend on `a` only through `v_ℓ(a)`, the same for
  `a` and `−a`: a lead `(0, −1/p)` for the constant curve of 3.10's Check would give the same readouts as
  `(0, 1/p)`, and only the class of the sign excludes it; (a) states exactly what the readouts give.

### Examples

- The constant elliptic curve over the torus, with predicted lead `(0, 1/p)`, as in the Checks of 3.10.
- The zero family: every group is `0`, every L-fraction is cross-equal to `1`, the lead is `(0, 1)`, and
  the formula reads `1 = 1·1·vol/(1·1)` with `vol = volume(0, {0, ∞}) = 1`.

### Dependencies

3.9 needs Layer 1, the inversion cost of FunctionFieldLeadingTerms §3.10, the frames and cup products of
CrystalsAndSyntomicWindowsPartVI §1.1 and the splittings of AbelianDualityOnTori §2.6. 3.10 needs 1.2, 2.6,
2.8 and 3.9 and, from the family, the fractions, leads, classes, L-fractions and families over the window of
the line of FunctionFieldLeadingTerms §§1.1, 1.3, 1.5, 1.26, 1.27, 3.10, 5.16 and 5.20, the packages of
FunctionFieldLeadingTermsPartII §§3.9 and 4.13, CrystalsAndSyntomicWindows §1.1,
CrystalsAndSyntomicWindowsPartIV §3.4, CrystalsAndSyntomicWindowsPartV §2.2,
CrystalsAndSyntomicWindowsPartVI §§1.1, 3.6 and 3.7, CrystalsAndSyntomicWindowsPartVII §§1.1 and 3.7,
AbelianDualityAndLiftingPartII 1.2 and AbelianDualityAndLiftingPartII 3.5, AbelianDualityOnTori §2.6,
NeronModelsAndHeights §§1.1 and 3.4, NeronModelsAndHeightsPartII §§1.1 and 3.3,
DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3, and the leading-term statement and the
torus class of FunctionFieldLeadingTermsPartIV §§4.16 and 4.17. 3.12 needs 3.10, the statement and the
class of FunctionFieldLeadingTermsPartIV §§4.16 and 4.17, the general forms
CrystalsAndSyntomicWindowsPartIII §1.1, CrystalsAndSyntomicWindowsPartIV §3.4,
CrystalsAndSyntomicWindowsPartVI §3.7, CrystalsAndSyntomicWindowsPartVII §3.7,
AbelianDualityAndLiftingPartII 1.2 and AbelianDualityAndLiftingPartII 3.9,
FunctionFieldLeadingTermsPartII §§3.12 and 4.21, FunctionFieldLeadingTerms §§1.3, 2.7, 4.23 and 5.20
and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3, and the crystalline trace identity of
CrystalsAndSyntomicWindowsPartV §2.2.

## Downstream consumers

- The consumer of the torus class proved here is the proof of the transfer class
  (FunctionFieldLeadingTermsPartIV §4.17(b)) that TransferToTheTorus plans, of which it is a hypothesis;
  3.12 gives it under the crystalline trace identity, the class of cells and the class of the sign, the
  last of which FunctionFieldLeadingTermsPartIV §3.9(c) proves given the resolution statement (R₀) over
  `𝔽_p` for every prime `p`.
- FunctionFieldLeadingTermsPartIV, a supplier of this roadmap, states `KT(f)`, the torus class and the
  transfer class (its §§4.16 and 4.17), and names 3.10 only in the provenance of its assembly (its
  §5.14), which is no prerequisite, as the place where the formal library's closed term of the torus
  class is derived from twelve classes; it deduces the rank and leading-coefficient formula over every
  base from the transfer class and five classes of other roadmaps (its §4.10).
- Through FunctionFieldLeadingTermsPartIV the family reaches the formal library's form of the joint of
  DivisorClassesOnSurfacesOverFiniteFields at which the formula follows from one finite primary part of
  `Ш`; that link is prose.

## Provenance: the formal library and the manuscript

The statements of Layers 1–3 restate, in their own words and on the objects of the Conventions,
declarations of the formal library OAI26lib, folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`, at
the commit the references give; each section names its files and declarations. The class of the input
over the torus is closed in the library's assembly file (GmKT.functionBSD) by applying the instance of
3.10 to closed terms of the twelve classes; several of those terms pass through further classes of the
library (the resolution class among them), so "proved" there is relative to the library's own classes.

This is the section on the manuscript that the family cites as `§11`. The manuscript *The Tate conjecture
for divisors in positive characteristic* (OAI26TCD) attributes to Kato and Trihan, in its introduction
(§1.1, p. 2), the rank and leading-coefficient formulas under the hypothesis that one primary part of
`Ш(A/K)` is finite, citing their reference [39] at p. 541 (KT03); in its section "The leading
coefficient" (§13.2, p. 63) it refers to [39, pp. 537, 541] for the conditional theorem in general; and in
its section "The Frobenius polynomial" (§13.4, pp. 69–70) it treats the part at `p` through the slopes of
a Frobenius polynomial and derives the identity it needs directly, so as not to use the
leading-coefficient formula. Window traces, Fredholm polynomials and Bocksteins do not occur in it. 3.10
is the formal library's own statement of that conditional kind, over the torus, for a family and the
incomplete L-function, under twelve classes. The theorem of Kato and Trihan is
DivisorClassesOnSurfacesOverFiniteFields §5.3: `KT(f)` has the form, for the library's objects, of its
part (a) for the projective line over `𝔽_p` and the open `𝕋_p`, with `L` read at `p^(1−s)`, the regulator
`d·(log p)^r` in natural logarithms and `vol` in the place of its volume `vol(∏_(v∉U) A(K_v))`, which
the local factors turn into the right side of its part (b), as FunctionFieldLeadingTermsPartIV
§4.10(e), (f) states; no identification of the objects is made here. KT03 is named only as the
manuscript prints it, and nothing here compares the route of 3.10 with it. Nothing in Layers 1–3
identifies an L-fraction with an Euler product or with an L-function of another roadmap: an L-fraction is
given by its ghost components, and its relation to the Euler product over the closed points of the torus
is FunctionFieldLeadingTermsPartIV §2.3(c), given the Frobenius-polynomial hypothesis.

## Scope and ownership

This roadmap owns, above: probe pairs, the probe length and reduction (1.1(a)–(c)); Kummer levels, probes
from levels, the top degree and the shear identifying the cup product of a good frame with the Bockstein
of its twisted Weil complex (1.1(d)–(g)); run complexes, profiles, nets and scores with the shift and the
tame score (1.2); stabilisation, torsion layers, the change of basis of `D(h, x, y)` and deep bases (1.3);
precision, Gauss bounds, integration from ghost components and the weighted bounds (2.4); coefficient
families, window and horizontal matrices, Fredholm polynomials of windows, the Fredholm bound, the column
relation and the horizontal cost (2.5); Dwork's trace formula on windows in one variable, Teichmüller sums,
rates, moments, matching and the cross estimate (2.6); twisted Lang rows, the profile of a square and the
window score (2.7); the horizon and the determinant theorem at `p` (2.8); single levels, readouts, the
reading of a score and the readouts at one and at every prime (3.9); the input over the torus, that is
the torus class proved under twelve classes (3.10) and under the classes its suppliers leave (3.12).

Dwork's trace formula for Laurent polynomials in `n` variables over any commutative ring is
PadicDifferentialEquationsAndRigidCohomology §RD.6.100, at the end of its Layer RD.6. 2.6(a) is kept as
its case `n = 1`, written for the window matrix of "substitute `T ↦ T^q`, then multiply by `V`" after a
ring map `f` (the transpose of the matrix of the operator `θ` there for `U_ij(T) = f(V_ji)(T⁻¹)`), with
the window condition `c < M`.

It leaves to named roadmaps:

- TransferToTheTorus plans the proof of the transfer class (FunctionFieldLeadingTermsPartIV §4.17(b))
  from the torus class and further classes;
- FunctionFieldLeadingTerms: fractions, their ghost components, Newton's recurrence and the ghost
  calculus (§§1.1, 1.2), leads, the lead calculus,
  the `ℓ`-adic reading of a lead and the growth bound (§1.3), the classes of rationality and of the sign
  (§1.5) with rationality proved (§4.23), the class of cells (§2.7), inversion costs and the length of
  a square (§3.10), tame frames and the test (§5.16), the class of the twisted length test and its
  derivation from the class of cells (§5.20), trace sums and L-fractions (§1.26), families over windows
  with their generic triples (§1.27);
- FunctionFieldLeadingTermsPartII: the package and the class of the arithmetic package with its proof
  (§§3.9, 3.12), good depths and the depth package with its proof (§§4.13, 4.21);
- CrystalsAndSyntomicWindows: the principal ideal domain `𝔽_p[T, T⁻¹]`, the weak completion `GW`, Laurent
  coefficients, Teichmüller evaluation, Witt vectors of the algebraic closure of `𝔽_p`, supports, windows
  and the matrix `E` (§1.1); CrystalsAndSyntomicWindowsPartIII: weak universality (§1.1);
  CrystalsAndSyntomicWindowsPartIV: the class of crystal theories and its construction (§3.4);
  CrystalsAndSyntomicWindowsPartV: the crystalline trace identity (§2.2);
  CrystalsAndSyntomicWindowsPartVI: fibres, frames, goodness and cup products (§§0.8, 1.1), squares
  (§2.3), slots and the window comparison relation (§3.6), the syntomic window comparison and its
  general form (§3.7); CrystalsAndSyntomicWindowsPartVII: the deep conditions (§1.1) and deep tails
  (§3.7);
- AbelianDualityAndLiftingPartII: universal vector extensions and models with their existence (§§1.2,
  3.5, 3.9); AbelianDualityOnTori: splittings (§2.6); NeronModelsAndHeights: the line over `𝔽_p`, its
  torus and ends (§1.1), and volumes (§3.4);
  NeronModelsAndHeightsPartII: the trace of a fibre (§1.1), heights, bases modulo torsion and regulators
  (§3.3); DivisorClassesOnSurfacesOverFiniteFieldsPartIII: `Ш` (§1.2) and its companion statements
  (§2.3);
- PadicDifferentialEquationsAndRigidCohomology: Fredholm determinants of nuclear operators and Dwork
  operators (§§RD.6.5, RD.6.6) and the cohomological trace formulas (§§RD.6.23, RD.6.26);
- FunctionFieldLeadingTermsPartIV: the leading value and the leading-term statement `KT(f)` of a
  family over a window (§4.16), which 3.10(b) recalls for the window of the line, the torus class and
  the transfer class (§4.17), which 3.10(c) and its closing paragraph recall, the class of the sign
  given the resolution statement (R₀) (§3.9), the passage from L-fractions to Euler products (§2.3),
  and the formula over every base (§4.10).

This roadmap does not treat the limit of the window Fredholm polynomials as the window grows (the
Fredholm series of the Dwork operator on overconvergent Laurent series); its routes never pass to that
limit.

Already in the library, and not restated: the reversed characteristic polynomial `det(1 − X·A)` and its
evaluation `det(1 − t·A)` at any point `t` (Mathlib `Matrix.charpolyRev`, Tau Ceti
`Matrix.eval_charpolyRev_eq_det_one_sub_smul`), which is `fred`; the Gauss norm of a
polynomial with its ultrametric and multiplicative laws (Mathlib `Polynomial.gaussNorm`), which reads the
Gauss bounds of 2.4; multiplicativity and injectivity of Teichmüller representatives and the integrality
of `W(k)` (Mathlib `WittVector.teichmuller`, `WittVector.instIsDomain`); the power sums over the units of
a finite field (Mathlib `FiniteField.sum_pow_units`), the reduction modulo `p` of the Teichmüller sums of
2.6(b); the index of a sublattice as a determinant and the index of `n·M` (Mathlib
`Submodule.natAbs_det_basis_change`, `AddSubgroup.index_range_nsmul`); the triangle of the mapping cones
of a composite (Mathlib `HomotopyCategory.mappingConeCompTriangleh_distinguished`). Tau Ceti's
`CochainComplex.bockstein` is the Bockstein of the quotient model `M/p` for complexes `M` with `p`-torsion-free
terms, in every degree `n`; for such `M`, `(x, y) ↦ y mod p` identifies `M ⫽ p` with `M/p` shifted by one,
so `H¹(M[n] ⫽ p) ≅ Hⁿ(M/p)`, and its degree-`n` map is `β_p` of 1.1(d) for the shifted complex `M[n]`, up
to the sign; 1.1(d) is stated for every complex and every `a`.

## Exact supplier contracts

### From Mathlib

- `AddCommGroup.primaryComponent`, `AddCommGroup.torsion`, `Nat.card`, `padicValNat`, `ZMod` (Conventions,
  1.1, 1.3); `HomotopyCategory.mappingConeCompTriangleh_distinguished` (the distinguished triangle of the
  mapping cones of `f`, `g∘f` and `g`), `HomotopyCategory.homologyFunctor` (homological on the homotopy
  category), `CochainComplex.mappingCocone` (1.1(d)–(g)); `Module.Basis.det`, `Submodule.natAbs_det_basis_change`
  (the absolute determinant of a change of basis is the index), `AddSubgroup.index_range_nsmul` (the index
  of `n·M` in a free module of rank `r` is `n^r`) (1.3); `Padic.addValuation`, `Padic.valuation`,
  `Padic.valuation_ratCast`, `padicValRat`, `Polynomial.gaussNorm`, `Polynomial.isNonarchimedean_gaussNorm`,
  `Polynomial.gaussNorm_mul`, `Matrix.det_apply`, `Matrix.adjugate_apply`, `Matrix.mul_adjugate` (2.4,
  2.8); `Matrix.charpolyRev`, `PadicInt` (2.5); `LaurentPolynomial`, `LaurentPolynomial.eval₂` (the
  evaluation of a Laurent polynomial at a unit along a ring map), `Finset.Ioo`, `Matrix.map`,
  `WittVector.teichmuller`, `WittVector.instIsDomain`, `GaloisField`, `Matrix.trace`,
  `FiniteField.sum_pow_units` (2.6); `PadicInt.toZModPow` (Conventions, 2.7); `AddCircle`, `Nat.sqrt`,
  `IsAddTorsion`, `AddGroup.FG`, `Filter.atTop` (3.9).

### From Tau Ceti

- `CochainComplex.mappingCocone.relativeCoordinates` (for complexes of modules over a ring, here
  `ℤ`-modules, the coordinates `(x, y)` with `d(x, y) = (dx, f x − dy)`),
  `CochainComplex.mappingCocone.mapOfHomotopy` (maps of fibres of commutative squares),
  `CochainComplex.mappingCocone.acyclic_mappingCocone_id` (the fibre of the identity is acyclic),
  in TauCeti/Algebra/Homology/HomotopyCategory (1.1(d)–(g)).
- `Matrix.eval_charpolyRev_eq_det_one_sub_smul` (TauCeti/LinearAlgebra/Matrix/Charpoly/Reverse.lean:
  `det(1 − X·A)` evaluated at `t` is `det(1 − t·A)`, for a square matrix over a commutative ring with a
  finite index type), for 2.5(e).
- `TauCeti.Dagger.weakCompletion` (TauCeti/RingTheory/Dagger/WeakCompletion/Basic.lean), the carrier of
  the weak completion `GW` of CrystalsAndSyntomicWindows §1.1, clause (c) (Conventions, 2.6(b)).
- `CochainComplex.bockstein` (TauCeti/Algebra/Homology/CochainComplex/NormalizedDecalage/Bockstein.lean),
  for comparison only (Scope and ownership).

### From TauCetiRoadmap.FunctionFieldLeadingTerms

§1.1(a) (fractions over a commutative ring, their series and ghost components) for the Conventions and
3.10; §1.1(b) (Newton's recurrence) and §1.2 (`gh_d det(1 − X·A) = −tr(A^d)`) for 2.4 and 2.6;
§1.3(a)–(c) (leads with their existence and uniqueness, `v_ℓ(L(1 + ℓ^m)) = v_ℓ(a) + r·m` for all large
`m`, the growth bound) for 2.8, 3.10 and 3.12; §1.5(a), (b) (the classes of rationality and of the sign,
stated with the predicate `IsL(p, A, L)` of §1.26) for 3.10; §1.26(a), (b) (trace sums of a commutative
group over a scheme, the predicate `IsL(p, A, L)` of an L-fraction, and the cross-equality of two
L-fractions) for 3.10(a); §1.27(a), (b) (families over a window, here over the window of the line over
`𝔽_p`: projective abelian schemes `A`, `D` over `𝕋_p` forming a dual pair, commutative groups `A_η`,
`D_η` over `𝔽_p(T)` with Néron models over the line and the cartesian arrows, with the unique generic
arrows `a_η`, `d_η` and the duality of `A_η` and `D_η` by `P_η`) for 3.10 and 3.12; §3.10(a), (b)
(inversion cost, the kernel length, the length of a square) for the Conventions, 2.4, 2.7 and 3.9; §5.16
(tame frames, the twist, the probe value and passing the test) for the Conventions, 1.2 and 3.10;
§5.20(a) (the class of the twisted length test) for 3.10; §2.7(e), §4.23(d) and §5.20(c) (the class of
cells, stated there as a class and taken as a hypothesis of 3.12(b), (c); rationality with no
hypothesis; the twisted length test from the class of cells) for 3.12.

### From TauCetiRoadmap.FunctionFieldLeadingTermsPartII

§3.9(a), (b) (the package and the class of the arithmetic package) and §4.13(a), (b) (good depths and the
depth package: soundness, finiteness of `Q` with `#Q = vol·p^((2j − 1)g)`, bijectivity of `ℓ ≠ p` on the
geometric local groups, the killing bound at depth `C·m²`) for 3.10; §3.12(b) and §4.21(b) (both classes
hold) for 3.12.

### From TauCetiRoadmap.FunctionFieldLeadingTermsPartIV

§4.16(a), (b) (the leading value `lead(f, d)` of a family over a window of a base and the leading-term
statement `KT(f)`: under one finite primary part of `Ш(A_η)` and finite generation of `A_η(K)` and
`D_η(K)`, for every height and every positive regulator `d`, `Ш(A_η)` is finite and some L-fraction of
`A` has the lead `(rank A_η, lead(f, d))`; here over the window of the line, whose ends are `0` and `∞`)
and §4.17(a) (the torus class: `KT(f)` for every prime `p` and every family over the window of the line
over `𝔽_p`), for 3.10 and 3.12; §4.17(b) (the transfer class) is named in 3.10 and not used.

### From TauCetiRoadmap.CrystalsAndSyntomicWindows

§1.1, clauses (b) (`K[T, T⁻¹]` is a principal ideal domain), (c) (the weak completion `GW`), (d) (Laurent
coefficients and their reductions), (e) (Teichmüller evaluation and its reduction modulo `pⁿ`), (f) (Witt
vectors of the algebraic closure of `𝔽_p`, with (iv) the fixed points of `a_W`, (v) the exact sequence
`0 → ℤ/pⁿ → W_n → W_n → 0` and (vi) a unit `α` with `a_W(α) = (1 + p^m)α`), (j) (supports and the common
support of a matrix), (k) (the window `{a : |a| < M}`) and (l) (the matrix `E = diag(1, p)`), for 2.5–2.8
and 3.10.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIII

§1.1 (weak universality, proved with no class argument), for 3.12.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartIV

§3.4(g), (h) (the class of crystal theories and the crystal theory built from weak universality), for
3.10 and 3.12.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartV

§2.2(e) (the crystalline trace identity: `p^d` times the trace sum of an abelian scheme over `𝔾_m` at the
points of a field with `p^d` elements is the sum of the traces of the ordered products of Teichmüller
evaluations of the Verschiebung matrix), for 3.10 and 3.12.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVI

§0.8 (fibres in relative coordinates, the sign of `δ`, maps of fibres of squares, the exchange of
`fib(u ⫽ n)` and `fib(u) ⫽ n`), §1.1(a), (b), (h) (frames, the Weil complex, goodness, `cupMod`, `cup`, the
frame of a condition), §2.3(b) (squares and their complexes), §3.6(d) (the window comparison relation
WinCmp on slots `Slot(I, n, m)`), §3.7(e) (the syntomic window comparison) and §3.7(g) (its general form),
for Layer 1, 2.7, 2.8, 3.9, 3.10 and 3.12.

### From TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII

§1.1(h) (the deep condition `deep_b(j)`) and §3.7(e) (deep tails, proved with no class argument), for
3.10 and 3.12.

### From TauCetiRoadmap.AbelianDualityAndLiftingPartII

§1.2(e) (universal vector extensions over a principal ideal domain), §3.5(e) (models over a reduction of a
weakly complete dagger-finite ring) and §3.9 (models over henselian pairs `(R, pR)`, giving (Mod) with no
named class), for 3.10 and 3.12.

### From TauCetiRoadmap.NeronModelsAndHeights

§1.1(b) (the projective line over `𝔽_p`, its torus `𝕋_p` and its two ends `0` and `∞`) and §3.4(c)
(`volume(G, E) = q^χ(G)·∏_(v∈E) vol_v(G)`), for 3.10.

### From TauCetiRoadmap.NeronModelsAndHeightsPartII

§1.1 (the geometric Frobenius polynomial of a fibre and its trace) and §3.3(b), (d) (heights, bases modulo
torsion and regulators), for 1.3 and 3.10.

### From TauCetiRoadmap.AbelianDualityOnTori

§2.6(b) (`Splits(d)`, with its torsion and cokernel clauses), for 3.9 and 3.10.

### From TauCetiRoadmap.DivisorClassesOnSurfacesOverFiniteFieldsPartIII

§1.2 (`Ш(A/K)`) and §2.3 (the class on `Ш`, whose clause (a) says that `Ш` is torsion), for 3.10 and 3.12.

### From TauCetiRoadmap.PadicDifferentialEquationsAndRigidCohomology

§RD.6.5 (Fredholm determinants, for finite matrices the reversed characteristic polynomial) and §RD.6.6
(Dwork operators), as counterparts in 2.5; §§RD.6.23 and RD.6.26, as counterparts in 2.6; and
§RD.6.100 (Dwork's trace formula for Laurent polynomials on windows, at the end of Layer RD.6), for
2.6(a) and, through it, 2.6(c). It states, for a commutative ring `R`, integers `q > 1` and `n ≥ 1`, a
matrix `U` of Laurent polynomials in `n` variables over `R` with exponents in `[−c, c]^n` and the operator
`θ(w) = ψ(U·w)` (with `ψ(T^k) = T^(k/q)` when `q` divides every component of `k` and `0` otherwise), that
`θ` preserves the window `W_M` of the monomials with every exponent of absolute value below `M` when
`c < (q − 1)·M`, and that for `d > 0` and a finite family of `n`-tuples of units `u_s` whose `k`-th power
sums are `(q^d − 1)^n` or `0` according as `q^d − 1` divides every component of `k` or not,
`(q^d − 1)^n·tr(θ^d | W_M) = Σ_s tr(U(u_s^(q^(d−1)))⋯U(u_s^q)·U(u_s))`. This roadmap uses the case `n = 1`,
with `c < M`.

## References

- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  github.com/openai/math, folder `lean/OAI`, commit 25d68c0, 2026 (Apache License 2.0; machine-written,
  not refereed, read as text). Files of `AlgebraicGeometry/FunctionFieldBSD`: LeadingCoefficient (Probe,
  ProbeLES, Shear, Score, ScoreFiber, Layer, Bases, Level, ReadScore, BirchSwinnertonDyer, KatoTrihan,
  Length, Primary, Tests), DworkTrace (Val, Poly, Weighted, Matrix, Window, Affine, Teich, Compare,
  Square, WinScore, WinCmp, Horizon, Determinants), LFunctions (KT, L), CompactSupportDuality/Splits,
  Heights (Reg, RegAPI), SelmerComplexes/Frame and Assembly/BirchSwinnertonDyer.lean; and
  `NumberTheory/Transcendence/Geo/Cx` (Fiber, Cart).
- [OAI26TCD] OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint, December 19,
  2026 edition, same repository, not peer reviewed: §1.1 (p. 2), §13.2 "The leading coefficient" (p. 63),
  §13.4 "The Frobenius polynomial" (pp. 69–70), and its reference [39].
- [KT03] K. Kato, F. Trihan, *On the conjectures of Birch and Swinnerton-Dyer in characteristic `p > 0`*,
  Invent. Math. 153 (2003), 537–592: p. 541 (and pp. 537, 541 for the conditional theorem in general),
  as OAI26TCD cites it.
- [Dwo62] B. Dwork, *On the zeta function of a hypersurface*, Publ. Math. IHÉS 12 (1962), 5–68: §2, the
  characteristic series as a limit over finite truncations (pp. 19–20).
