# Roadmap: geometric motivic integration

**Summary.** Let k be a field of characteristic zero. This roadmap builds Kontsevich's motivic
integration on arc spaces of varieties over k, with values in the completed Grothendieck ring of
varieties, and its classical applications. Its objects are the relative Grothendieck rings
K₀(Var_S) and M_S = K₀(Var_S)[𝕃⁻¹] of varieties over a base S, the completion M̂_k of M_k along the
dimension filtration, the motivic measure μ on the arc space L(X) of a reduced variety X of pure
dimension d (normalized so that the cylinder over a constructible set B of n-jets has measure
[B]𝕃^(−(n+1)d)), and the motivic integral of 𝕃^(−α) for a function α on arcs. Its first theorems
are Greenberg's theorem on approximate solutions over k⟦t⟧, the existence of the measure with the
limit formula μ(L(X)) = lim [π_n L(X)]𝕃^(−(n+1)d), and the change of variables formula along a
proper birational morphism h : Y → X with Y smooth, ∫_(L(X)) 𝕃^(−α) dμ = ∫_(L(Y))
𝕃^(−α∘h − ord_t Jac_h) dμ. The headline theorem is **Kontsevich's theorem: K-equivalent smooth
projective varieties have the same class in M̂_k; in particular birational smooth projective
varieties with trivial canonical bundle have the same Hodge numbers h^(p,q) = dim H^q(Ω^p)**, over
every field of characteristic zero, and over ℂ the same Betti numbers.

The roadmap then defines Batyrev's stringy invariants of a Kawamata log terminal pair (the
motivic stringy class, the stringy E-function and the stringy Euler number), proves their
independence of the log resolution, their invariance under crepant birational morphisms and
Poincaré duality, and proves Batyrev's McKay correspondence: for a finite group G acting on a
smooth variety V the stringy E-function of the pair (V/G, Δ) equals the orbifold E-function of
(V, G), and for G ⊂ SL_n(ℂ) with a crepant resolution Y → ℂⁿ/G the cohomology of Y is pure of
Hodge–Tate type with dim H^(2i)(Y) the number of conjugacy classes of age i. For a regular function
f on a smooth variety it proves the rationality of the Denef–Loeser motivic zeta function Z_f(T)
by an explicit formula on an embedded resolution, defines the topological zeta functions, computes
the motivic Milnor fibre S_f on the resolution, proves that S_f has the Hodge characteristic of the
Milnor fibre (so that it determines the Hodge spectrum), and states the monodromy and holomorphy
conjectures. Finally it compares with p-adic integration: Denef's formula for Igusa's local zeta
function at primes of good reduction, which is the specialization of the motivic formula,
Batyrev's equality of point counts of K-equivalent varieties at almost all primes, and the
comparison of the Denef–Loeser measure with the Cluckers–Loeser motivic integral.

The roadmap builds on JetSchemesAndArcSpaces, which supplies jet schemes and arc spaces, cylinders
and their codimension, contact loci of simple normal crossings divisors, the Denef–Loeser fibre
lemma and Mather discrepancies, the last four over an algebraically closed field (the fibrations
over k that classes in K₀(Var_k) need are stated here); on MotivesAndAlgebraicCycles, whose
scissor ring `K₀Var k` is the case S = Spec k of Layer 0; on DonaldsonThomasTheoryDictionary,
which defines the monodromic Grothendieck rings, the motivic zeta function and the motivic Milnor
fibre whose formulas Layer 4 proves; on ResolutionOfSingularitiesCharacteristicZero for log
resolutions; and on LogicAndDefinabilityInNumberTheory for Pas's quantifier elimination, the
p-adic measures of gauge forms and the Cluckers–Loeser motivic integral. The Hodge realizations
use the compactly supported E-polynomials of TopologicalMirrorSymmetryForHitchinSystems and the
Hodge nearby cycles of MixedHodgeModulesAndIrregularHodgeTheory. The discrepancies of klt pairs
are MultiplierIdealsOfPairsAndPointSeparation's.

Layer 0 builds the Grothendieck rings, the completion and the realizations (point counts, Euler
characteristics, E-polynomials). Layer 1 builds the motivic measure, the change of variables
formula, the formula on a log resolution and the rationality of the arc Poincaré series. Layer 2
proves Kontsevich's theorem and its Hodge-number and Betti-number consequences. Layer 3 builds the
stringy invariants and the McKay correspondence. Layer 4 computes the motivic zeta function and
the motivic Milnor fibre on a resolution and states the monodromy conjecture. Layer 5 compares
with p-adic integration.

## How to read the build

| Layer | Content | Base field |
| --- | --- | --- |
| 0 | K₀(Var_S), M_S, the completion M̂_k, monodromic rings, point counts, Euler characteristic, E-polynomials | any field for 0.1; characteristic zero for 0.2, 0.3; ℂ for the Hodge realizations |
| 1 | Greenberg's theorem, cylinders and the measure, change of variables, the formula on a log resolution, rationality of P(T) | any field for 1.1; characteristic zero otherwise |
| 2 | K-equivalence, Kontsevich's theorem, Hodge and Betti numbers | characteristic zero |
| 3 | Stringy invariants of klt pairs, crepant invariance, Poincaré duality, orbifold E-function, McKay | characteristic zero; E-functions over ℂ |
| 4 | Motivic zeta function, topological zeta functions, motivic Milnor fibre, Hodge spectrum, monodromy conjecture | characteristic zero; Hodge statements over ℂ |
| 5 | Denef's formula, specialization at good primes, Batyrev's point counts, comparison with Cluckers–Loeser | number fields and p-adic fields |

`Suggested.lean` states Greenberg's theorem, the K-equivalence predicate, the Hodge and Betti
numbers, and the Hodge-number and Betti-number forms of Kontsevich's theorem. The Grothendieck
rings, arc spaces, measures, zeta functions and Hodge realizations have no carrier in the pinned
libraries and are specified in this README; the docstring of `Suggested.lean` lists them.

## Conventions

1. **Varieties.** A variety over a field k is a separated scheme of finite type over k; it need not
   be reduced, irreducible or equidimensional unless stated. For a variety S, an S-variety is a
   variety X with a morphism X → S. Dimension is Krull dimension (SchemeAndStackFoundations §0.7),
   with dim ∅ = −∞. A smooth projective variety of dimension n is `IsSmoothProjectiveVariety k X n`
   (smooth of relative dimension n, projective and geometrically integral over k), the definition
   of EllipticSurfacesAndUniruledness §0.1 restated in `Suggested.lean`. Its sheaf of p-forms Ω^p_X
   is Tau Ceti's `TauCeti.AlgebraicGeometry.differentialForms`, and its canonical sheaf ω_X = Ω^n_X
   is Tau Ceti's `AlgebraicGeometry.Scheme.canonicalBundle`. Its Hodge numbers are
   `hodgeNumber k X p q = dim_k H^q(X, Ω^p_X)`; for a scheme X over ℂ, `bettiNumber X i` is the
   dimension of the i-th rational singular homology of the space X(ℂ) of complex points with its
   classical topology (`Suggested.lean`), Tau Ceti's `TauCeti.bettiNumber` with coefficients in ℚ
   of that space, which is MorseTheory §4.1's Betti number.
2. **Base field.** Layers 1–4 assume char k = 0 unless a section says otherwise (`CharZero k`); §1.1
   and §0.1 hold over every field. Statements about Hodge structures, Betti numbers or
   topological Euler characteristics are over ℂ, and are transported to a field k of
   characteristic zero only where a section says so, through a finitely generated subfield and an
   embedding into ℂ (§0.5).
3. **Birational morphisms.** A morphism p : Z → X is birational (`IsBirationalHom`) if some dense
   open subscheme of Z maps isomorphically onto a dense open subscheme of X by p, phrased with
   Mathlib's `Scheme.PartialIso`. A resolution of a variety X of pure dimension d is a proper
   birational morphism h : Y → X with Y smooth over k of dimension d. A log resolution of an ideal
   sheaf (or of a pair) is a resolution on which the ideal (or the boundary) together with the
   exceptional locus is a simple normal crossings divisor (SchemeAndStackFoundations §4.17), with
   components E_i, i ∈ J; for I ⊆ J, E_I = ⋂_(i∈I) E_i (with E_∅ = Y) and
   E_I° = E_I ∖ ⋃_(j∉I) E_j. Components are taken over k; they are smooth but need not be
   geometrically irreducible.
4. **Jets and arcs.** L_n(X) = J_n(X) is the scheme of n-jets, with K-points X(K[t]/t^(n+1)), and
   L(X) = J_∞(X) the arc space, with K-points X(K⟦t⟧), as in JetSchemesAndArcSpaces §§4.1, 4.4;
   π_n : L(X) → L_n(X) and π^m_n : L_m(X) → L_n(X) are the truncations. For an ideal sheaf 𝔞 and an
   arc γ, ord_t 𝔞(γ) ∈ ℕ ∪ {∞} is the t-adic order of γ^*𝔞. The Jacobian ideal of a morphism
   h : Y → X of varieties of pure dimension d, Y smooth, is Jac_h = Fitt₀(Ω_(Y/X)); when X is also
   smooth it is the ideal of the divisor K_(Y/X) (JetSchemesAndArcSpaces §7.3). For X of pure
   dimension d, Jac_X = Fitt_d(Ω_X) is the Jacobian ideal of X and X_sing = V(Jac_X); for X reduced
   and char k = 0, X_sing is the singular locus of X (JetSchemesAndArcSpaces §7.3).
5. **Normalization of the measure.** The motivic measure is defined on the arc space of a reduced
   variety, as in Denef–Loeser 1999, §1 (§1.3's Checks show why). For X reduced of pure dimension
   d, the cylinder π_n⁻¹(B) over a constructible B ⊆ π_n(L(X)) with n large has measure
   [B]𝕃^(−(n+1)d). So μ(L(X)) = [X]𝕃^(−d) for X smooth (Denef–Loeser 1999, Denef–Loeser 2001).
   Looijenga and Veys normalize by the extra factor 𝕃^d, so that μ(L(X)) = [X]; translating a
   formula multiplies by 𝕃^d.
6. **Monodromic classes.** μ_n is the group scheme of n-th roots of unity, μ̂ = lim μ_n. A good μ̂-action
   on an S-variety is an action over S factoring through a μ_n-action whose orbits each lie in an
   affine open (Denef–Loeser 2001, §2.4). For a character, μ̂ acts on cohomology through the
   generator e^(2πi/n) of μ_n(ℂ) acting by z ↦ e^(2πi/n)z.

## Layer 0: Grothendieck rings and their realizations

### 0.1 Relative Grothendieck rings

For a variety S over a field k, define K₀(Var_S) as the abelian group generated by isomorphism
classes [X] = [X/S] of S-varieties with the relations [X] = [Z] + [X ∖ Z] for every closed
subscheme Z ⊆ X, with ring structure [X][Y] = [X ×_S Y] and unit [S/S]. Write
𝕃 = [𝔸¹ × S/S] and M_S = K₀(Var_S)[𝕃⁻¹]. Construct it on a small model, as
MotivesAndAlgebraicCycles §4.20 does for S = Spec k, and prove that K₀(Var_(Spec k)) is
§4.20's `K₀Var k` (same generators and relations); write K₀(Var_k) and M_k.

Prove the API:

- [X] = [X_red]; for a constructible subset A of an S-variety, the class [A/S] = Σ [A_i/S] over a
  partition into locally closed subschemes is independent of the partition, and is additive and
  inclusion–exclusion compatible.
- For f : S → T, the pushforward f_! [X/S] = [X/T] is a group homomorphism K₀(Var_S) → K₀(Var_T),
  linear over K₀(Var_T); the pullback f^*[Y/T] = [Y ×_T S/S] is a ring homomorphism; projection
  formula f_!(x · f^*y) = f_!(x) · y. Both pass to M_S, M_T. For s ∈ S(k), the fibre map
  Fiber_s = s^* : K₀(Var_S) → K₀(Var_k).
- **Piecewise trivial fibrations.** A morphism X → B of S-varieties is a piecewise trivial
  fibration with fibre F (a k-variety) if B has a finite partition into locally closed B_j with
  X ×_B B_j ≅ B_j × F over B_j (on reduced subschemes). Then [X/S] = [B/S] · [F]. Zariski locally
  trivial bundles with fibre F, in particular vector bundles of rank r ([E] = [B]𝕃^r) and
  𝔾_m-torsors and GL_r-torsors (Hilbert 90), are piecewise trivial.
- [ℙⁿ] = 1 + 𝕃 + ⋯ + 𝕃ⁿ and [GL_n] = Π_(i=0)^(n−1)(𝕃ⁿ − 𝕃^i), by the cell and flag
  decompositions.
- **Universal property.** A map χ from S-varieties to a commutative ring R that respects
  isomorphism, closed–open decompositions and fibre products over S, with χ(S) = 1, factors
  uniquely through a ring homomorphism K₀(Var_S) → R; it extends to M_S iff χ(𝔸¹ × S) is a unit.
  For S = Spec k this is §4.20's universal property.

(Denef–Loeser 2001, §2.3; Looijenga, §2 for K₀(Var_k) and §4 for K₀(Var_S); Bittner, §3, as cited
in MotivesAndAlgebraicCycles §4.20.)

*Needs:* MotivesAndAlgebraicCycles §4.20; SchemeAndStackFoundations §0.7; Mathlib
`AlgebraicGeometry.Scheme`, `IsConstructible`, `Limits.pullback`.

**Checks.**

- [𝔾_m] = 𝕃 − 1 and [ℙ¹] = 1 + 𝕃; [Spec k[ε]/ε²] = 1.
- Non-example (piecewise triviality is needed), for char k ≠ 2: X = {x² = s} ⊂ 𝔾_m × 𝔾_m over
  B = 𝔾_m (coordinate s), an étale double cover with fibre two points. X ≅ 𝔾_m by x, so
  [X] = 𝕃 − 1, while [B] · 2 = 2(𝕃 − 1); the cover is not piecewise trivial over k.
- The pushforward is not multiplicative: for S two points and f : S → Spec k, f_!(1 · 1) = [S] = 2
  while f_!(1) · f_!(1) = 4.

### 0.2 The dimension filtration and the completion

For a field k of characteristic zero, let F^m M_k ⊆ M_k be the subgroup generated by the classes
[S]𝕃^(−i) with i − dim S ≥ m (S a k-variety, i ∈ ℤ). Prove F^m ⊇ F^(m+1),
F^m · F^(m′) ⊆ F^(m+m′), M_k = ⋃_m F^m, and define the completion M̂_k = lim_m M_k/F^m with its
ring structure and the image M̄_k of M_k in M̂_k. Prove that 1 − 𝕃^(−a) is a unit of M̂_k for
a ≥ 1 (inverse Σ_(j≥0) 𝕃^(−aj)), so that 𝕃^a − 1 is a unit and (𝕃 − 1)/(𝕃^a − 1) ∈ M̂_k; a
series Σ_j x_j with x_j ∈ F^(m_j), m_j → ∞, converges. For r ≥ 1 let
M̂_k[𝕃^(1/r)] = M̂_k[s]/(s^r − 𝕃), a free M̂_k-module with basis 1, s, …, s^(r−1), with the
filtration in which s^j has degree −j/r; 1 − 𝕃^(−a) is a unit there for every positive a ∈ (1/r)ℤ.

No injectivity of M_k → M̂_k is asserted. (Denef–Loeser 1999, §1.)

*Needs:* §0.1; SchemeAndStackFoundations §0.7; Mathlib `Localization`, `AdicCompletion`.

**Checks.**

- 𝕃^(−1) ∈ F^1 and [X] ∈ F^(−dim X); [X]𝕃^(−dim X) ∈ F^0.
- In M̂_k, (1 − 𝕃^(−1))^(−1) = Σ_(j≥0) 𝕃^(−j); in M_k, 1 − 𝕃^(−1) is not a unit when k ⊆ ℂ, since the
  topological Euler characteristic with compact support (§0.4) sends it to 0
  (LogicAndDefinabilityInNumberTheory §3.11 records the same obstruction).

### 0.3 Monodromic Grothendieck rings

For a variety S over a field k of characteristic zero, K₀^μ̂(Var_S) and
M^μ̂_S = K₀^μ̂(Var_S)[𝕃⁻¹] are the monodromic Grothendieck rings of DonaldsonThomasTheoryDictionary
§10.2: classes [X/S, μ̂] of S-varieties with good μ̂-action (Convention 6), modulo isomorphism, the
scissor relations for invariant closed subschemes, and [X × V, μ̂] = [X × 𝔸ⁿ, μ̂] for V the
n-dimensional affine space with a good μ̂-action, X × V with the diagonal action and 𝔸ⁿ with the
trivial action; the product is the fibre product over S with the diagonal action, and 𝕃 is the
class of 𝔸¹ × S with the trivial action (Denef–Loeser 2001, §2.4).

Prove the API: pullback and pushforward along morphisms of bases and Fiber_s, as in §0.1; the
forgetful ring homomorphism K₀^μ̂(Var_S) → K₀(Var_S), well defined because X × V ≅ X × 𝔸ⁿ as
S-varieties once the action is forgotten, and the ring homomorphism K₀(Var_S) → K₀^μ̂(Var_S)
(trivial action), whose composite is the identity; classes of invariant constructible subsets. No
map [X, μ̂] ↦ [X/μ_n] to K₀(Var_S) is asserted: its compatibility with the relation would need
[V/μ_n] = 𝕃ⁿ for every good action on V, which Looijenga, §5, Lemma 5.1 gives for linear actions
over an algebraically closed field.

*Needs:* §0.1; DonaldsonThomasTheoryDictionary §10.2; Mathlib `AlgebraicGeometry.Scheme`.

**Checks.**

- For k containing n distinct n-th roots of unity and n ≥ 2, μ_n with the translation action and n
  points with the trivial action both have forgetful image n, and they are different classes: over ℂ,
  §0.4's E^μ̂ sends them to Σ_(α ∈ (1/n)ℤ/ℤ) [α] and n·[0].

### 0.4 Realizations

Construct the following ring homomorphisms and prove their stated values.

- **Point counts.** For k = 𝔽_q, the homomorphism K₀(Var_k) → Π_(r≥1) ℤ, [X] ↦ (#X(𝔽_(q^r)))_r, of
  WeilConjectures §7.3, extended to M_k → Π_r ℤ[1/q].
- **Topological Euler characteristic.** For k = ℂ, χ_c : K₀(Var_ℂ) → ℤ, the alternating sum of the
  dimensions of compactly supported Betti cohomology of X(ℂ), with χ_c(𝕃) = 1; it equals the
  ordinary Euler characteristic.
- **E-polynomial.** For k = ℂ, E : K₀(Var_ℂ) → ℤ[u, v],
  E(X) = Σ_(i,p,q) (−1)^i h^(p,q)(H^i_c(X, ℚ)) u^p v^q, the case G = 1 of
  TopologicalMirrorSymmetryForHitchinSystems §0.1, which is additive on closed–open
  decompositions and multiplicative on products; E(𝕃) = uv, deg E(X) = 2 dim X, and
  E(1, 1) = χ_c. It extends to M_ℂ → ℤ[u, v, (uv)⁻¹]. Since deg E(x) ≤ −2m for x ∈ F^m M_ℂ, E kills
  the kernel of M_ℂ → M̂_ℂ and induces E : M̄_ℂ → ℤ[u, v, (uv)⁻¹] (Denef–Loeser 1999, (6.1)); it
  extends to M̄_ℂ[((𝕃 − 1)/(𝕃^i − 1))_(i≥1)] by (𝕃 − 1)/(𝕃^i − 1) ↦ (uv − 1)/((uv)^i − 1), and
  χ_c to the same ring with value 1/i (Denef–Loeser 1999, after Corollary 6.3.4).
- **Monodromic E-polynomial.** For k = ℂ, E^μ̂ : K₀^μ̂(Var_ℂ) → ℤ[u, v][ℚ/ℤ], the group ring of the
  character group ℚ/ℤ of μ̂, sending [X, μ̂] with action through μ_n to Σ_(α ∈ (1/n)ℤ/ℤ) E^α(X)·[α],
  where E^α is the character E-polynomial of TopologicalMirrorSymmetryForHitchinSystems §0.1 for
  G = μ_n and the character e^(2πi/n) ↦ e^(2πiα). It is a ring homomorphism: the Künneth rule of
  §0.1 there for abelian G convolves characters. It respects the relation [X × V] = [X × 𝔸ⁿ],
  since μ_n acts trivially on H^(2n)_c(V). Its augmentation Σ_α E^α is E∘(forget). The Hodge
  spectrum of x is hsp(x) = Σ_(α ∈ ℚ∩[0,1)) t^α E^α(x)(t, 1) ∈ ℤ[t^(1/ℕ)], an additive map
  (Denef–Loeser 2001, §3.1.3).

(WeilConjectures §7.3; Denef–Loeser 1999, (6.1); Denef–Loeser 2001, §§2.2, 2.4 and 3.1.)

*Needs:* §§0.1–0.3; WeilConjectures §7.3; TopologicalMirrorSymmetryForHitchinSystems §0.1.

**Checks.**

- E(ℙⁿ) = 1 + uv + ⋯ + (uv)ⁿ; E(𝔾_m) = uv − 1; #𝔾_m(𝔽_q) = q − 1.
- For an elliptic curve C, E(C) = 1 − u − v + uv and χ_c(C) = 0.
- A single character projection E^α is additive but not multiplicative: for μ₂ with translation
  action, E^0(μ₂) = 1, while E^0(μ₂ × μ₂) = 2 for the diagonal action.
- The Hodge spectrum of the class of μ₂ with translation action is 1 + t^(1/2).

### 0.5 E-polynomials of smooth projective varieties

For X smooth projective over ℂ, prove E(X) = Σ_(p,q) (−1)^(p+q) h^(p,q)(X) u^p v^q with
h^(p,q)(X) = `hodgeNumber ℂ X p q` = dim H^q(X, Ω^p): the mixed Hodge structure on
H^i_c(X) = H^i(X) is pure of weight i, and its (p, q) part has dimension dim H^q(X^an, Ω^p_an)
(Hodge decomposition) = dim H^q(X, Ω^p) (GAGA). Hence the h^(p,q) are determined by E(X), and the
Betti numbers b_i(X) = Σ_(p+q=i) h^(p,q).

Prove the transport to a field k of characteristic zero: for X smooth projective over k, there are
a finitely generated subfield k₀ ⊆ k, a smooth projective X₀ over k₀ with X ≅ X₀ ⊗_(k₀) k, and an
embedding σ : k₀ → ℂ; then `hodgeNumber k X p q = hodgeNumber ℂ (X₀ ⊗_σ ℂ) p q`, by flat base
change of coherent cohomology and the base change of Ω^p, and the right side does not depend on σ.
Given finitely many varieties and morphisms over k, k₀ can be chosen to contain the field of
definition of all of them. Define E(X) ∈ ℤ[u, v] for any k-variety X as E(X₀ ⊗_σ ℂ) only when it is
independent of the choices, which holds for X smooth projective by the formula above; no
E-polynomial of an arbitrary k-variety is defined. (Denef–Loeser 1999, (6.1), second paragraph.)

*Needs:* §0.4; ComplexKahlerGeometry §6.3; ComplexComparisonPartII §C1.9;
MixedHodgeModulesAndIrregularHodgeTheory §§5.1, 5.2; SchemeAndStackFoundations §0.9;
EllipticSurfacesAndUniruledness §0.1; Tau Ceti
`cohomologyBaseChangeLinearEquiv`, `isIso_pullbackExteriorPowerComparison_app`.

**Checks.**

- For a smooth quartic surface S ⊂ ℙ³, E(S) = 1 + 20uv + (uv)² + u² + v² (h^(2,0) = h^(0,2) = 1,
  h^(1,1) = 20), with the signs (−1)^(p+q) = +1 for p + q even.
- For an elliptic curve the formula gives 1 − u − v + uv, matching §0.4.

### Dependencies

MotivesAndAlgebraicCycles §4.20; DonaldsonThomasTheoryDictionary §10.2; WeilConjectures §7.3;
TopologicalMirrorSymmetryForHitchinSystems §0.1; MixedHodgeModulesAndIrregularHodgeTheory §§5.1–5.2;
ComplexKahlerGeometry §6.3; ComplexComparisonPartII §C1.9; SchemeAndStackFoundations §§0.7, 0.9.

## Layer 1: the motivic measure

### 1.1 Greenberg's theorem

For every field k, state and prove `greenberg`: for a finite system F of polynomials in n
variables over k⟦t⟧ there are N ≥ 1, c ≥ 1 and s ≥ 0 such that for all ν ≥ N and x ∈ k⟦t⟧ⁿ with
F(x) ≡ 0 mod t^ν there is y ∈ k⟦t⟧ⁿ with F(y) = 0 and y ≡ x mod t^(⌊ν/c⌋ − s). Prove Greenberg's
theorem in his generality: R a Henselian discrete valuation ring whose completion has a fraction
field separable over that of R; the case R = k⟦t⟧ is then a corollary, since R is complete.
Deduce, for a variety X over k, with N, c, s the integers of Corollary 1 for X ⊗_k k⟦t⟧: the
n-jet of an m-jet of X lifts to an arc whenever m + 1 ≥ N and m + 1 ≥ c(n + 1 + s) (Theorem 1 with
ν = m + 1 gives agreement modulo t^(n+1)), so π_n(L(X)) = π^m_n(L_m(X)) for such m, the inclusion
⊆ holding for every m; in particular there is c′ ≥ 1 with π_n(L(X)) = π^(c′n)_n(L_(c′n)(X)) for
all n ≥ 1 (Looijenga, §2). Hence π_n(L(X)) is a constructible subset of L_n(X), and a subset of
L(X) is a cylinder (JetSchemesAndArcSpaces §7.1) iff it is π_n⁻¹ of a constructible subset of
π_n(L(X)) for some n. Prove also Greenberg's Corollary 2: an
R-scheme of finite type has an R-point iff it has an R/t^ν-point for every ν. (Greenberg 1966,
Theorem 1 and Corollaries 1–2.)

The proof is by induction on the dimension of the zero locus over the fraction field, using the
Jacobian criterion and Hensel's lemma on the smooth locus, as in the source.

*Needs:* JetSchemesAndArcSpaces §§4.1, 4.4, 7.1; Mathlib `PowerSeries`, `HenselianLocalRing`,
`IsConstructible`, `MvPolynomial.eval`.

**Checks.**

- Greenberg's example F = y² − x³ needs c > 1, while for a nonsingular K-irreducible zero locus with
  separably generated function field over a complete R one can take c = 1 (Néron's case, quoted by
  Greenberg).
- F = x² over k⟦t⟧: x² ≡ 0 mod t^ν means ord x ≥ ⌈ν/2⌉, and the only solution is y = 0, so c = 2,
  s = 0 works; c = 1 fails for x = t^m, ν = 2m, since x ≢ 0 mod t^(2m−s) for m large.
- Non-example (separability): for R Henselian with inseparable completion, Greenberg's Remark gives
  a counterexample to Corollary 2; the statement for k⟦t⟧ is unaffected.

### 1.2 Stable cylinders and the naive measure

Let X be a reduced variety of pure dimension d over k of characteristic zero. A subset A ⊆ L(X)
is a stable cylinder of level n if A = π_n⁻¹(π_n A) with π_n A constructible and, for every
m ≥ n, the truncation π_(m+1)(A) → π_m(A) is a piecewise trivial fibration with fibre 𝔸^d. Prove:

- For X smooth every cylinder π_n⁻¹(B) is stable of level n (JetSchemesAndArcSpaces §4.3: the
  truncations are Zariski locally trivial 𝔸^d-bundles).
- For arbitrary X there is c ≥ 1 such that, for all e and all n ≥ ce, π_(n+1)(L(X)) → π_n(L(X))
  is a piecewise trivial fibration over k with fibre 𝔸^d over π_n of the arcs whose e-jets do not
  lie in L_e(X_sing) (Denef–Loeser 1999, Lemma 4.1, over any field of characteristic zero; over an
  algebraically closed field, with Cont^(≤e)(Jac_X) and the bound n ≥ e, this is the fibration
  statement of JetSchemesAndArcSpaces §7.1). An arc of Jac_X-order at most e has its e-jet outside
  L_e(X_sing), since Jac_X vanishes on X_sing; so a cylinder contained in Cont^(≤e)(Jac_X) is
  stable at every level n ≥ ce (and n at least its level).
- The naive measure μ̃(A) = [π_n A/X]𝕃^(−(n+1)d) ∈ M_X (relative over X through π_0) of a stable
  cylinder is independent of n; its image in M_k is μ̃(A) = [π_n A]𝕃^(−(n+1)d). It is additive on
  finite disjoint unions of stable cylinders, and stable cylinders are closed under finite unions,
  intersections and differences (Looijenga, §2), but not under complement in L(X) (see the Checks).

(Denef–Loeser 1999, §§2–3 and Lemma 4.1; Denef–Loeser 2001, §4.1; Looijenga, §2.)

*Needs:* §§0.1, 1.1; JetSchemesAndArcSpaces §§4.3, 7.1.

**Checks.**

- μ̃(L(𝔸^d)) = 𝕃^d · 𝕃^(−d) = 1; μ̃(π_0⁻¹(0)) = 𝕃^(−d) for the origin of 𝔸^d.
- For X smooth, μ̃(L(X)) = [X]𝕃^(−d) and μ̃(Cont^(≥m)(x₁)) = 𝕃^(−m) on 𝔸^d.
- Negative control (no complements): on the cusp X = V(y² − x³) the arcs through the origin are
  (s², s³) with ord_t s ≥ 1, so over the zero m-jet the fibre of π_(m+1)(L(X)) → π_m(L(X)) is the
  line {(c²t^(m+1), 0)} for m odd and a single point for m even. Hence π_0⁻¹(0), the complement of
  the cylinder π_0⁻¹(X ∖ 0), which is stable at level 0, is stable at no level, and neither is L(X).

### 1.3 The motivic measure

For X reduced of pure dimension d over k of characteristic zero, construct μ = μ_(L(X)) with
values in M̂_k:

- on cylinders: A ∖ L(X_sing) is the disjoint union of the stable cylinders A ∩ Cont^e(Jac_X),
  e ≥ 0 (§1.2), and μ(A) = Σ_e μ̃(A ∩ Cont^e(Jac_X)) in M̂_k. The series converges because
  π_n(π_i⁻¹ L_i(X_sing)) has dimension at most (n + 1)d − e − 1 for n ≥ i ≥ γ(e), γ the Greenberg
  function of X_sing (§1.1; Denef–Loeser 1999, Lemma 4.4), and μ is independent of the choice of
  the proper closed subset removed (Denef–Loeser 1999, proof of Definition–Proposition 3.2, (3.2.5));
  subsets of L(S) with dim S < d have measure 0;
- on measurable sets: A ⊆ L(X) is measurable if for every m there are a cylinder A_m and
  cylinders C_(m,i) (i ∈ ℕ) with μ(C_(m,i)) ∈ F^m for all i, such that the symmetric difference of
  A and A_m lies in ⋃_i C_(m,i); then μ(A) = lim μ(A_m) exists and is independent of the choices
  (Looijenga, §2, Proposition 2.2; Denef–Loeser 2002, Appendix, Definition A.5 and Theorem A.6).
  Cylinders are measurable with the measure above, and a countable disjoint union of measurable
  sets with measures tending to 0 is measurable, with μ σ-additive;
- integrals: for a measurable A and α : A → ℤ ∪ {∞} with measurable fibres α⁻¹(m),
  ∫_A 𝕃^(−α) dμ = Σ_(m∈ℤ) μ(α⁻¹(m))𝕃^(−m) when the series converges in M̂_k, and 𝕃^(−α) is then
  called integrable on A; it is integrable when α is bounded below, since μ(B) ∈ F^c for every
  measurable B ⊆ A once μ(A) ∈ F^c (Denef–Loeser 2002, Definition–Proposition 1.13, Proposition
  A.7 (ii) and the definition after Theorem A.6); with values in M̂_k[𝕃^(1/r)] for α valued in
  (1/r)ℤ ∪ {∞}.

Prove the limit formula μ(A) = lim_n [π_n A]𝕃^(−(n+1)d) for every cylinder A, from Lemmas 4.1
and 4.4 of Denef–Loeser 1999 as in the proof of its Theorem 7.1 (Denef–Loeser 2001, §4.3, where
cylinders are the constructible subsets of L(X)), μ(L(X)) ≠ 0 when X ≠ ∅ (Denef–Loeser 1999,
Theorem 7.1), and the dimension statement: for X smooth and a nonempty cylinder C of
codimension c in the sense of JetSchemesAndArcSpaces §7.1, μ(C) ∈ F^c ∖ F^(c+1), proved for
k = ℂ from deg E = 2 dim (§0.4) and
for general k by §0.5's transport applied to the finitely many varieties defining C. The relative
version over X (values in the completion of M_X along the analogous filtration) is constructed in
the same way (Looijenga, §2).

*Needs:* §§0.2, 0.4, 0.5, 1.1, 1.2; JetSchemesAndArcSpaces §7.1.

**Checks.**

- μ(π_0⁻¹(0)) = 𝕃^(−d) on 𝔸^d; μ(Cont^m(x₁)) = (1 − 𝕃^(−1))𝕃^(−m), and Σ_(m≥0) of these is 1.
- The set {0} ⊂ L(𝔸¹) of the zero arc is measurable of measure 0, as ⋂_m Cont^(≥m)(x) with
  μ = 𝕃^(−m) → 0; it is not a cylinder.
- For the cusp X = V(y² − x³), d = 1, the arcs through the origin form the cylinder π_0⁻¹(0), of
  codimension 2 (JetSchemesAndArcSpaces §7.1), and μ(π_0⁻¹(0)) = 𝕃^(−1)(𝕃 − 1)/(𝕃² − 1) =
  𝕃^(−1)/(𝕃 + 1) (§1.5) lies in F^2 ∖ F^3; its constant arc alone lies in L(X_sing) and has
  measure 0.
- Negative control (reducedness): for the non-reduced X = Spec k[x]/(x²), d = 0, the only arc is
  x = 0, on which Jac_X = Fitt₀(Ω_X) = (x) has order ∞, and X_sing = X; the construction on
  cylinders would give μ(L(X)) = 0, while lim [π_n L(X)]𝕃⁰ = 1 = μ(L(X_red)).

### 1.4 The change of variables formula

Let h : Y → X be a proper birational morphism of reduced varieties of pure dimension d over k of
characteristic zero with Y smooth, and A ⊆ L(Y) measurable with L(h) injective on A off a set of
measure 0 (the latter holds automatically for A disjoint from L(V(Jac_h)) ∪ L(h⁻¹X_sing)). Prove:
L(h)(A) is measurable, and for α : L(h)(A) → ℤ ∪ {∞} with 𝕃^(−α) integrable (§1.3),
𝕃^(−α∘L(h) − ord_t Jac_h) is integrable on A and

∫_(L(h)(A)) 𝕃^(−α) dμ_(L(X)) = ∫_A 𝕃^(−α∘L(h) − ord_t Jac_h) dμ_(L(Y)),

also for α valued in (1/r)ℤ, and the relative version over X. The proof: for e, e′ ≥ 0 let
Δ_(e,e′) ⊆ L(Y) be the arcs of Jac_h-order e whose images have e′-jets outside L_(e′)(X_sing).
Prove over k that there is c ≥ 1 such that, for m ≥ 2e and m ≥ e + ce′, π_m(Δ_(e,e′)) is a union
of fibres of L_m(h) and maps onto its image by a piecewise trivial fibration with fibre 𝔸^e, and
that L(h) is injective on Δ_(e,e′) (Denef–Loeser 1999, Lemma 3.4 and its proof, over any field of
characteristic zero; over an algebraically closed field, with the Jac_X-order e′ and the bound
m ≥ max(2e, e + e′), this is the fibre lemma of JetSchemesAndArcSpaces §7.3); decompose by e and
the least such e′, and sum. Since Ω_Y is locally free of rank d, Jac_h = Fitt₀(Ω_(Y/X)) is the
ideal 𝓘(h^*Ω^d_X) with image 𝓘(h^*Ω^d_X)·Ω^d_Y of h^*Ω^d_X → Ω^d_Y, the ideal used by
Denef–Loeser; for X smooth it is the ideal of K_(Y/X).
(Denef–Loeser 1999, Lemma 3.3 for semi-algebraic A and the ideal of h^*Ω^d_X; Denef–Loeser 2002,
Appendix, Theorem A.10; Looijenga, Theorem 3.2 with Fitt₀; Denef–Loeser 2001, Theorem 4.1.1.)

**k[t]-morphisms.** Let X and Y be reduced varieties of pure dimension d over k, Y not necessarily
smooth. A k[t]-morphism h : L(Y) → L(X) is the map on arcs induced by a morphism of k[t]-schemes
Y ⊗_k k[t] → X ⊗_k k[t]; it need not come from a morphism Y → X, nor be birational. For an arc φ
of Y over K off L(Y_sing), ord_t Jac_h(φ) ∈ ℕ ∪ {∞} is the n with the image of
φ^*h^*Ω^d_(X⊗k[t]/k[t]) in φ^*Ω^d_Y ⊗ K((t)) equal to t^n times the lattice spanned by the image of
φ^*Ω^d_Y (∞ when that image is 0), and ord_t Jac_h = ∞ on L(Y_sing) (Denef–Loeser 2002, 1.14);
for h induced by a morphism Y → X over k with Y smooth it is the order of the ideal Jac_h above.
Call a measurable A ⊆ L(X) strongly measurable if the cylinders A_m of §1.3 can be taken inside A;
cylinders are strongly measurable. Prove:

- for a closed subscheme S ⊆ X ⊗_k k[t] of relative dimension less than d over k[t], L(S) is
  measurable of measure 0 (Denef–Loeser 2002, Appendix, after Theorem A.6);
- **fibre lemma.** For Y smooth, a cylinder B ⊆ L(Y) on which ord_t Jac_h has a constant value
  e < ∞ and with h(B) disjoint from π_(e′)⁻¹(L_(e′)(X_sing)) for some e′, the image h(B) is a
  cylinder; if h is injective on B then, for n large, π_n(h(φ)) = π_n(h(φ′)) with φ, φ′ ∈ B
  implies π_(n−e)(φ) = π_(n−e)(φ′), and π_n(B) → π_n(h(B)) is a piecewise trivial fibration with
  fibre 𝔸^e (Denef–Loeser 2002, Lemma 1.17, whose proof follows that of Lemma 3.4 of
  Denef–Loeser 1999);
- the image under h of a measurable, or strongly measurable, set is measurable, or strongly
  measurable (Denef–Loeser 2002, Theorem A.8);
- **change of variables.** If h maps a strongly measurable B ⊆ L(Y) bijectively onto a strongly
  measurable A ⊆ L(X), then for every α : A → ℤ ∪ {∞} with 𝕃^(−α) integrable, α∘h + ord_t Jac_h
  is integrable on B and ∫_A 𝕃^(−α) dμ_(L(X)) = ∫_B 𝕃^(−α∘h − ord_t Jac_h) dμ_(L(Y))
  (Theorem A.10 there; Theorem 1.16 there for k[t]-semi-algebraic sets). The route: reduce to
  Y smooth by a resolution of Y, and, by σ-additivity and the first item, to B a cylinder as in
  the fibre lemma, which then gives the formula on each level set of α∘h.

*Needs:* §§1.2, 1.3; JetSchemesAndArcSpaces §7.3; ResolutionOfSingularitiesCharacteristicZero §7.5.

**Checks.**

- h : Bl₀𝔸² → 𝔸² with exceptional curve E ≅ ℙ¹: Jac_h = 𝒪(−E), [Y ∖ E] = 𝕃² − 1 and [E] = 𝕃 + 1,
  so by §1.5 ∫_(L(Y)) 𝕃^(−ord_t E) dμ = 𝕃^(−2)(𝕃² − 1 + (𝕃 + 1)(𝕃 − 1)/(𝕃² − 1)) = 1 = μ(L(𝔸²)).
- Omitting the Jacobian term would give μ(L(Y)) = 𝕃^(−2)[Y] = 1 + 𝕃^(−1) ≠ 1.
- Non-example (injectivity): for the normalization of the nodal cubic (JetSchemesAndArcSpaces
  §7.3, Checks) L(h) is two-to-one on the arcs over the node, which lie in L(h⁻¹X_sing).

### 1.5 The formula on a log resolution

Let Y be smooth of pure dimension d, E = Σ_(i∈J) E_i a simple normal crossings divisor, and
D = Σ_i (ν_i − 1)E_i, ν_i ∈ (1/r)ℤ. Prove, with the contact loci of JetSchemesAndArcSpaces §7.2:

- μ(Cont^m(E)) = [E_I°](𝕃 − 1)^(|I|)𝕃^(−d − Σ_i m_i) for m ∈ ℕ^J with support I, from the statement
  over k that, for n ≥ max_i m_i, π_n(Cont^m(E)) → E_I° is Zariski locally trivial with fibre
  𝔾_m^(|I|) × 𝔸^(nd − Σ_i m_i): near a point of E_I° take functions y_1, …, y_d étale over 𝔸^d with
  E_i = {y_i = 0} for i ∈ I, and use the étale base change of jets (Denef–Loeser 1999, proof of
  Theorem 5.1′, formula (4); over an algebraically closed field this is JetSchemesAndArcSpaces
  §7.2);
- ∫_(L(Y)) 𝕃^(−ord_t D) dμ = 𝕃^(−d) Σ_(I⊆J) [E_I°] Π_(i∈I) (𝕃 − 1)/(𝕃^(ν_i) − 1) when every ν_i > 0,
  in M̂_k[𝕃^(1/r)]; the integral diverges if some ν_i ≤ 0 with E_i ≠ ∅;
- relative version over a closed W ⊆ Y: replace [E_I°] by [E_I° ∩ W] for the arcs in π_0⁻¹(W).

For X reduced of pure dimension d and a log resolution h : Y → X on which Jac_h is invertible, with
Jac_h = 𝒪_Y(−Σ(ν_i − 1)E_i) (ν_i − 1 the Mather discrepancy of E_i, JetSchemesAndArcSpaces §7.4),
deduce μ_(L(X))(π_0⁻¹W) = 𝕃^(−d) Σ_I [E_I° ∩ h⁻¹W] Π_(i∈I) (𝕃 − 1)/(𝕃^(ν_i) − 1) (Denef–Loeser 1999,
Proposition 6.3.2), so μ(L(X)) ∈ M̄_k[((𝕃 − 1)/(𝕃^i − 1))_(i≥1)] (Corollary 6.3.3), and over ℂ
χ_c(μ(L(X))) = Σ_I χ_c(E_I°) Π_(i∈I) ν_i⁻¹ and E(μ(L(X))) are defined (Corollary 6.3.4). For X
smooth and h a log resolution with K_(Y/X) = Σ(ν_i − 1)E_i: [X] = Σ_I [E_I°] Π_(i∈I) (𝕃 − 1)/(𝕃^(ν_i) − 1)
in M̂_k (Veys, §4.2; Looijenga, Corollary 4.3).

The computation: on Cont^m(E), ord_t D = Σ m_i(ν_i − 1), and Σ_(m≥1) (𝕃 − 1)𝕃^(−m)𝕃^(−m(ν − 1)) =
(𝕃 − 1)/(𝕃^ν − 1).

*Needs:* §§1.3, 1.4; JetSchemesAndArcSpaces §§4.2, 7.2, 7.4; ResolutionOfSingularitiesCharacteristicZero
§§5.1, 7.5.

**Checks.**

- Y = 𝔸¹, E = {0}, ν = 2: the arcs of order m ≥ 1 contribute (𝕃 − 1)𝕃^(−1−m)𝕃^(−m), and the sum is
  𝕃^(−1)((𝕃 − 1) + (𝕃 − 1)/(𝕃² − 1)), as the formula says; over ℂ, χ_c of it is 0 + 1/2.
- The blowup of 𝔸² at the origin (ν = 2) recovers μ(L(𝔸²)) = 1, as in §1.4's check.
- The cusp X = V(y² − x³), d = 1, with the normalization t ↦ (t², t³) as resolution: the Mather
  discrepancy of the point over the origin is 1 (JetSchemesAndArcSpaces §7.4, Checks), so ν = 2 and
  μ(L(X)) = 𝕃^(−1)([X ∖ 0] + (𝕃 − 1)/(𝕃² − 1)); over ℂ, χ_c(μ(L(X))) = 0 + 1/2, while χ_c(X) = 1.
- For the A₁ surface singularity X = V(xy − z²), the minimal resolution has one exceptional curve
  E ≅ ℙ¹ with K_(Y/X) = 0 and ord_E Jac_X = 1, so Jac_h = 𝒪_Y(−E) (JetSchemesAndArcSpaces §7.4, for
  normal local complete intersections) and ν = 2. With [X ∖ 0] = 𝕃² − 1 (a Zariski locally trivial
  𝔾_m-bundle over the conic), μ(L(X)) = 𝕃^(−2)(𝕃² − 1 + (𝕃 + 1)(𝕃 − 1)/(𝕃² − 1)) = 1.

### 1.6 Products

By JetSchemesAndArcSpaces §§4.2 and 4.4 (products), L_n(X × X′) = L_n(X) × L_n(X′) and
L(X × X′) = L(X) × L(X′), compatibly with the truncations. Prove, for X and X′ reduced of pure
dimensions d and d′ (X × X′ is then reduced of pure dimension d + d′, k being of characteristic
zero): for cylinders A ⊆ L(X), A′ ⊆ L(X′) the product A × A′ is a cylinder with
μ(A × A′) = μ(A)μ(A′); for measurable A, A′ the product is measurable with the same formula; and
∫_(A×A′) 𝕃^(−α(γ)−α′(γ′)) dμ = ∫_A 𝕃^(−α) dμ · ∫_(A′) 𝕃^(−α′) dμ when both converge. These
statements are derived from §§1.2–1.3, with no separate source: the proof is the product of the
defining partitions and the multiplicativity of classes.

*Needs:* §§1.2, 1.3; JetSchemesAndArcSpaces §§4.2, 4.4.

**Checks.**

- μ(Cont^(≥1)(x) × Cont^(≥1)(y)) = 𝕃^(−2) = 𝕃^(−1)𝕃^(−1) in L(𝔸²).
- μ(L(X × X′)) = [X][X′]𝕃^(−d−d′) for smooth X, X′.

### 1.7 Semi-algebraic sets and rationality of the arc Poincaré series

Let X be a reduced variety of pure dimension d over k; in the rationality of P(T) and J(T) below,
X is any variety. Define semi-algebraic subsets of L(X) and simple functions as in Denef–Loeser
1999, §2, through formulas in the Denef–Pas language over k((t)) with residue field k; prove that
images of semi-algebraic sets under L(h) are semi-algebraic (Pas's theorem, through
LogicAndDefinabilityInNumberTheory §1.3), that semi-algebraic sets are measurable, and that the
measure of Denef–Loeser 1999, Definition–Proposition 3.2 agrees with §1.3. Define likewise
k[t]-semi-algebraic subsets of L(X) and k[t]-simple functions, in which the polynomials inside the
order and angular-component conditions have coefficients in k[t] (Denef–Loeser 2002, 1.4 and 1.6).
Prove Pas's theorem for them, through the parameter form of LogicAndDefinabilityInNumberTheory
§1.3 (Denef–Loeser 2002, Theorem 1.5); that their images under the k[t]-morphisms of §1.4 are
k[t]-semi-algebraic and their truncations π_n(A) constructible (Proposition 1.7 there); that
ord_t Jac_h of a k[t]-morphism, and the order along arcs of a rational d-form on an irreducible X,
are k[t]-simple (1.14 and Lemma 1.15 there); and that k[t]-semi-algebraic sets are strongly
measurable, with the measure of Definition–Proposition 1.13 there (Appendix, after Theorem A.6).
Prove:

- **Limit formula.** μ(A) = lim_n [π_n A]𝕃^(−(n+1)d) for every semi-algebraic A (Denef–Loeser
  1999, Theorem 7.1).
- **Rationality of integrals.** For a semi-algebraic family A_n (n ∈ ℕ^r) and a simple α with
  values in ℕ, the series Σ_n T^n ∫_(A_n) 𝕃^(−α(·, n)) dμ lies in the subring of M̂_k[[T]]
  generated by the image of M_k[T], (𝕃^i − 1)⁻¹ (i ≥ 1) and (1 − 𝕃^(−a)T^b)⁻¹ (a ∈ ℕ,
  b ∈ ℕ^r ∖ 0) (Denef–Loeser 1999, Theorem 5.1); in particular μ(A) ∈ M̄_k[((𝕃^i − 1)⁻¹)_(i≥1)]
  (its Corollary).
- **Rationality of P(T).** P(T) = Σ_n [π_n L(X)]T^n ∈ M_k[[T]] lies in the subring generated by
  M_k[T] and (1 − 𝕃^a T^b)⁻¹, a ∈ ℤ, b ≥ 1 (Denef–Loeser 1999, Theorem 1.1, through Theorem 5.4);
  relatively over X, P(T) and J(T) = Σ_n [L_n(X)/X]T^n are rational in M_X[[T]] with such
  denominators (Denef–Loeser 2001, Theorem 2.3.1). Every additive multiplicative invariant χ with
  χ(𝔸¹) not a zero divisor gives rational series χ(P), χ(J) (Denef–Loeser 2001, Theorem 2.2.1).
  For X not reduced, π_n L(X) = π_n L(X_red), since every arc factors through X_red; and the proof
  of Denef–Loeser 1999, Theorem 5.4, run on affine charts of X closed in a smooth W with the
  family Cont^(≥n+1)(𝓘_X) ⊆ L(W) (n ∈ ℕ), whose n-th member truncates onto L_n(X), gives J(T).

*Needs:* §§1.3, 1.4, 1.5; LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 3.4;
ResolutionOfSingularitiesCharacteristicZero §§5.1–5.2.

**Checks.**

- X = 𝔸^d: P(T) = Σ_n 𝕃^((n+1)d)T^n = 𝕃^d/(1 − 𝕃^d T).
- X smooth of dimension d: [π_n L(X)] = [X]𝕃^(nd), so P(T) = [X]/(1 − 𝕃^d T).
- P(T) and J(T) differ for singular X: for X = Spec k[x]/(x²), π_n L(X) is a single point (the
  only arc is x = 0), so P(T) = 1/(1 − T), while L_n(X) = {ord_t x ≥ ⌈(n+1)/2⌉} ≅ 𝔸^(⌊(n+1)/2⌋).
- Negative control (α with values in ℕ): on X = 𝔸¹ with r = 1, A_n = L(𝔸¹) and the simple
  function α(x, n) = −n, the series is Σ_n 𝕃^n T^n = (1 − 𝕃T)⁻¹, which for k ⊆ ℂ is not in the
  subring: the T-coefficients of each generator, hence of each element, lie in one F^(−C), while
  𝕃^n ∉ F^(−n+1), since deg E(𝕃^n) = 2n and deg E ≤ −2m on F^m (§0.4).

### Dependencies

JetSchemesAndArcSpaces §§4.1–4.4, 7.1–7.4; ResolutionOfSingularitiesCharacteristicZero
§§5.1–5.2, 7.5; LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 3.4; Layer 0.

## Layer 2: K-equivalence and Kontsevich's theorem

### 2.1 K-equivalence

Define `IsKEquivalent k X Y n` for smooth projective varieties of dimension n over k: there are a
smooth projective Z of dimension n and birational morphisms p : Z → X, q : Z → Y over k with
p^*ω_X ≅ q^*ω_Y (`Suggested.lean`). Prove:

- For X, Y, Z, p, q as in the definition, write ω_Z ≅ p^*ω_X ⊗ 𝒪_Z(K_(Z/X)) with K_(Z/X) effective
  and p-exceptional, and likewise K_(Z/Y). Then p^*ω_X ≅ q^*ω_Y iff
  K_(Z/X) = K_(Z/Y) as divisors. (⇐ is immediate. ⇒: 𝒪(K_(Z/X)) ≅ 𝒪(K_(Z/Y)); since
  p_*𝒪_Z(K_(Z/X)) = 𝒪_X for an effective p-exceptional divisor on normal X, h⁰(𝒪(K_(Z/X))) =
  h⁰(𝒪_X) = 1, so the effective divisors linearly equivalent to K_(Z/X) are K_(Z/X) alone, and
  K_(Z/Y) is one of them.) Hence K-equivalence is the notion of Veys, §4.1.
- K-equivalence is an equivalence relation; reflexivity with Z = X, symmetry evident,
  transitivity through a resolution of the component of Z ×_Y Z′ dominating Y, by
  ResolutionOfSingularitiesCharacteristicZero §7.5 applied to the closure of the graph, with the
  pullback of the canonical isomorphisms.
- `isKEquivalent_of_birationalOver`: birational smooth projective X, Y over k with ω_X ≅ 𝒪_X and
  ω_Y ≅ 𝒪_Y are K-equivalent. Take Z a resolution of the closure of the graph of the birational
  map in X ×_k Y (ResolutionOfSingularitiesCharacteristicZero §7.5), projective over X ×_k Y; then
  p^*ω_X ≅ 𝒪_Z ≅ q^*ω_Y (Batyrev 1998, proof of Corollary 6.29; Batyrev 1999, Definition 4.1).

*Needs:* ResolutionOfSingularitiesCharacteristicZero §7.5; EllipticSurfacesAndUniruledness §0.1;
SchemeAndStackFoundations §2.6; Mathlib `Scheme.PartialIso`, `Scheme.BirationalOver`; Tau Ceti
`InvertibleSheaf.pullback`, `InvertibleSheaf.trivial`, `AlgebraicGeometry.Scheme.canonicalBundle`.

**Checks.**

- The blowup p : Bl_x X → X of a point on a surface is birational but X and Bl_x X are not
  K-equivalent through (p, id): p^*ω_X ≇ ω_(Bl), which differs by 𝒪(E).
- Two smooth projective Calabi–Yau threefolds related by an Atiyah flop are K-equivalent through
  the blowup of the flopping curve on either side.

### 2.2 Kontsevich's theorem

Prove: if X and Y are K-equivalent smooth projective varieties over k of characteristic zero, then
[X] = [Y] in M̂_k. By §1.4 for p and q,
[X]𝕃^(−n) = μ(L(X)) = ∫_(L(Z)) 𝕃^(−ord_t K_(Z/X)) dμ = ∫_(L(Z)) 𝕃^(−ord_t K_(Z/Y)) dμ = [Y]𝕃^(−n), the
middle equality by §2.1. (Veys, §4.1, Theorem; Batyrev 1998, Theorem 6.27 for the
E-function version; Batyrev 1999, Theorem 4.2 for Betti numbers.) Since [X], [Y] ∈ M_k, the
equality holds in M̄_k.

*Needs:* §2.1; §§1.4, 1.5.

**Checks.**

- For the Atiyah flop of §2.1, X ∖ C ≅ Y ∖ C′ and C ≅ C′ ≅ ℙ¹, so [X] = [Y] already in K₀(Var_k),
  consistent with the theorem.
- The blowup Bl_x S of a surface has [Bl_x S] = [S] + 𝕃 ≠ [S] in M̂_k (E-polynomials differ by uv),
  matching the failure of K-equivalence in §2.1.

### 2.3 Consequences for realizations

Deduce from §2.2: for K-equivalent X, Y over ℂ, E(X) = E(Y) and χ_c(X) = χ_c(Y), by §0.4's E on M̄_ℂ.
Point counts over finite fields are Layer 5's. For a reduced variety X of pure dimension d over
ℂ, E(μ(L(X))) and the rational number χ_c(μ(L(X))) of §1.5 are invariants of X; for X smooth they
are E(X)(uv)^(−d) and χ_c(X) (Denef–Loeser 1999, Introduction and Corollary 6.3.4).

*Needs:* §§0.4, 1.5, 2.2.

**Checks.**

- For the cusp, χ_c(μ(L(X))) = 1/2 (§1.5, Checks), not an integer, so it is not χ_c of a variety.
- For the A₁ surface singularity, μ(L(X)) = 1 = μ(L(𝔸²)) (§1.5, Checks): the motivic volume does
  not distinguish it from a smooth surface with the same class, while the stringy class of §3.1
  does.

### 2.4 Hodge and Betti numbers

Prove `hodgeNumber_eq_of_isKEquivalent`: K-equivalent smooth projective varieties over k of
characteristic zero have equal `hodgeNumber k X p q` for all p, q. Over ℂ: §2.3 gives E(X) = E(Y),
and §0.5 recovers the h^(p,q) from E. Over k: choose k₀, σ as in §0.5 for X, Y, Z, p, q and the
isomorphism p^*ω_X ≅ q^*ω_Y; the base change to ℂ along σ is K-equivalent (smoothness,
projectivity, geometric integrality, birationality and the isomorphism of line bundles are
preserved by field extension), so the Hodge numbers over ℂ agree, and §0.5 transports them back.
Deduce `hodgeNumber_eq_of_birationalOver` for birational varieties with trivial canonical sheaf
(Batyrev 1998, Corollary 6.29, over ℂ). Over ℂ, deduce `bettiNumber_eq_of_isKEquivalent`:
K-equivalent smooth projective complex varieties have equal `bettiNumber X i` for every i, since
`bettiNumber X i` = dim_ℚ H^i(X(ℂ), ℚ) by universal coefficients and this is Σ_(p+q=i) h^(p,q) by
§0.5 (Batyrev 1999, Theorem 4.2); and `bettiNumber_eq_of_birationalOver` for birational ones with
trivial canonical sheaf (Batyrev 1999, Theorem 1.1).

*Needs:* §§0.5, 2.1, 2.3; MorseTheory §4.1; SchemeAndStackFoundations §0.9; Mathlib
`AlgebraicTopology.singularHomologyFunctor`; Tau Ceti `TauCeti.bettiNumber`,
`TauCeti.SchemePointTopology.complexPointsFunctor`.

**Checks.**

- Birational K3 surfaces are isomorphic, so the theorem is new only from dimension three, where
  flops give non-isomorphic birational Calabi–Yau threefolds.
- The hypothesis on ω cannot be dropped: ℙ² and Bl_x ℙ² are birational with h^(1,1) = 1 and 2.

### Dependencies

Layers 0–1; ResolutionOfSingularitiesCharacteristicZero §7.5; EllipticSurfacesAndUniruledness
§0.1; MorseTheory §4.1; SchemeAndStackFoundations §§0.9, 2.6.

## Layer 3: stringy invariants and the McKay correspondence

### 3.1 The motivic stringy class of a klt pair

Let X be a normal variety over k of characteristic zero and Δ a ℚ-divisor with K_X + Δ ℚ-Cartier,
with discrepancies a(E; X, Δ) as in MultiplierIdealsOfPairsAndPointSeparation §9.10a; let (X, Δ)
be klt with coefficients of Δ less than 1. For a log resolution h : Y → X of (X, Δ) with
components D_i (i ∈ I) of the exceptional locus and the strict transform of Supp Δ, write
K_Y = h^*(K_X + Δ) + Σ_i a_i D_i, so a_i > −1, and let r be a common denominator. Define the
motivic stringy class

ℰ_st(X, Δ) = Σ_(J⊆I) [D_J°] Π_(j∈J) (𝕃 − 1)/(𝕃^(a_j+1) − 1) ∈ M̂_k[𝕃^(1/r)],

and prove it is independent of h: by §1.5 it equals 𝕃^d ∫_(L(Y)) 𝕃^(−ord_t(Σ a_i D_i)) dμ, and for a
log resolution h′ = h ∘ σ dominating two given ones, §1.4 for σ (with K_(Y′/Y) + σ^*Σ a_i D_i the
corresponding divisor on Y′) identifies the integrals. Any two log resolutions are dominated by a
third, by ResolutionOfSingularitiesCharacteristicZero §7.5 and §5.1 applied to the fibre product.
For X smooth and Δ = 0, ℰ_st(X) = [X]. (Veys, Definition 7.7 (iii) and 7.8 (1) for Gorenstein X;
Batyrev 1998, Definition 3.1 and Theorem 3.4 at the level of E-functions; the fractional case is
the same argument with §1.4 for (1/r)ℤ-valued functions.)

*Needs:* §§1.4, 1.5; MultiplierIdealsOfPairsAndPointSeparation §9.10a;
ResolutionOfSingularitiesCharacteristicZero §§5.1, 7.5.

**Checks.**

- The A₁ surface singularity is canonical with a = 0 on the minimal resolution, so
  ℰ_st(X) = [Y] = [X ∖ 0] + [E] = 𝕃² + 𝕃, which differs from 𝕃²μ(L(X)) = 𝕃² of §1.5: the motivic
  volume uses Mather discrepancies, the stringy class the discrepancies of K_X.
- The cone over a smooth plane cubic is not klt (a = −1), and the defining sum diverges
  ((𝕃 − 1)/(𝕃⁰ − 1) is undefined).

### 3.2 Stringy E-functions, Euler numbers and Poincaré duality

For k = ℂ define E_st(X, Δ) = E(ℰ_st(X, Δ)) = Σ_J E(D_J°) Π_(j∈J) (uv − 1)/((uv)^(a_j+1) − 1), an
element of the extension of ℤ[u, v, (uv)⁻¹] by (uv)^(1/r) and the inverses of (uv)^(a+1) − 1 (it
lies in ℤ[[u, v]] ∩ ℚ(u, v) when the a_j are integers), and e_st(X, Δ) = lim_(u,v→1) E_st =
Σ_J χ_c(D_J°) Π_(j∈J) (a_j + 1)⁻¹, and the stringy Hodge numbers when E_st is a polynomial. Prove:

- independence of the resolution (from §3.1), and E_st(X) = E(X) for X smooth (Batyrev 1998,
  Theorem 3.4 and Corollary 3.6; for pairs, Batyrev JEMS, Definition 3.7 and Theorem 3.8);
- **Poincaré duality.** For X irreducible and projective of dimension d, with log-terminal
  singularities and Δ = 0,
  E_st(X; u, v) = (uv)^d E_st(X; u⁻¹, v⁻¹) and E_st(X; 0, 0) = 1 (Batyrev 1998, Theorem 3.7), from
  Poincaré–Serre duality for the smooth projective D_J and the inclusion–exclusion expression of
  E(D_J°) through closed strata;
- **crepant invariance.** If ρ : Y → X is projective birational with ρ^*K_X = K_Y, X log
  terminal, then ℰ_st(X) = ℰ_st(Y); if Y is smooth, ℰ_st(X) = [Y], E_st(X) = E(Y) and the stringy
  Hodge numbers of X are the h^(p,q)(Y) (Batyrev 1998, Theorem 3.12). Two crepant resolutions
  of X have equal classes in M̂_k and equal Hodge numbers.

*Needs:* §§0.4, 0.5, 3.1.

**Checks.**

- The A₁ singularity: E_st = E(X ∖ 0) + E(ℙ¹) = (uv)² + uv, the E-polynomial of the crepant resolution; e_st = 2,
  the number of conjugacy classes of ℤ/2 (§3.3).
- For X = ℂ²/μ₃ with weights (1, 1), the minimal resolution has one curve E ≅ ℙ¹ with E² = −3 and
  a = −1/3, so E_st = (uv)² − 1 + (1 + uv)(uv − 1)/((uv)^(2/3) − 1), not a polynomial; e_st =
  0 + 2 · 3/2 = 3 = |μ₃|.

### 3.3 The orbifold E-function and Batyrev's McKay correspondence

Let G be a finite group acting on a smooth complex variety V of dimension n (no SL condition), and
X = V/G with Δ_X = Σ_i (1 − 1/ν_i)Δ_i over the divisorial components Δ_i of the branch locus with
cyclic inertia of order ν_i; (X, Δ_X) is klt (Batyrev JEMS, Theorem 1.9). For g ∈ G and a component
W of V^g, the weight wt(g, W) = Σ_i α_i where e^(2πiα_i), α_i ∈ [0, 1), are the eigenvalues of g on
T_x V at x ∈ W (the age). Define E_orb(V, G) = Σ_([g]) Σ_(W) (uv)^(wt(g,W)) E(W/C(g, W)), over
conjugacy classes and representatives of the C(g)-orbits of components of V^g (Batyrev JEMS,
Definition 6.3, the case D = 0), and identify it with TopologicalMirrorSymmetryForHitchinSystems
§0.6's E_st([V/G]) (the same sum, with F(γ, Z) the age and E([Z/C(γ, Z)]) the E-polynomial of the
geometric quotient, since rational compactly supported cohomology of a finite quotient is the
invariant part). Prove:

- E_st(X, Δ_X) = E_orb(V, G) (Batyrev JEMS, Theorem 7.5), through the canonical abelianization
  (a canonical sequence of equivariant blowups of invariant submanifolds making all stabilizers
  abelian, Batyrev JEMS, §5) and the toroidal computation; hence e_st(X, Δ_X) = e(V, G) =
  |G|⁻¹ Σ_(gh=hg) χ(V^g ∩ V^h) (Theorem 1.9);
- for G ⊆ SL_n(ℂ) acting on V = ℂⁿ with a crepant resolution Y → ℂⁿ/G: χ(Y) is the number of
  conjugacy classes (Batyrev JEMS, Theorem 1.10), and H^*(Y, ℂ) is pure, H^(odd) = 0, H^(2i) is of
  type (i, i), and dim H^(2i)(Y) is the number of conjugacy classes of age i (Theorem 8.4).

*Needs:* §§3.1, 3.2; TopologicalMirrorSymmetryForHitchinSystems §0.6;
ResolutionOfSingularitiesCharacteristicZero §5.2.

**Checks.**

- G = μ₂ acting by −1 on ℂ²: two classes, ages 0 and 1, so E_orb = (uv)² + uv, which is E(T^*ℙ¹) =
  (1 + uv)uv for the crepant resolution; dim H⁰ = dim H² = 1.
- G = μ₂ acting by −1 on ℂ (not in SL₁): X = ℂ, Δ_X = (1/2)·{0}; E_orb = uv + (uv)^(1/2), matching
  TopologicalMirrorSymmetryForHitchinSystems §0.6's check for [𝔸¹/C₂], and E_st(ℂ, (1/2)·0) =
  (uv − 1) + (uv − 1)/((uv)^(1/2) − 1) = uv − 1 + (uv)^(1/2) + 1 equals it.

### 3.4 The motivic McKay correspondence

Let k be a field of characteristic zero containing the d-th roots of unity, G ⊆ SL_n(k) finite of
order d, and X = 𝔸ⁿ_k/G. X is Gorenstein with canonical singularities, and a rational n-form ω_X on
X with pullback dx₁ ∧ ⋯ ∧ dx_n to 𝔸ⁿ generates Ω^n_X at the smooth points (Denef–Loeser 2002,
§3.2). For a k[t]-semi-algebraic A ⊆ L(X) (§1.7), the Gorenstein measure is
μ^Gor(A) = ∫_A 𝕃^(−ord_t ω_X) dμ, where ord_t ω_X(γ) ∈ ℤ ∪ {∞} is the order of γ^*ω_X against the
lattice spanned by γ^*Ω^n_X (Denef–Loeser 2002, 1.14 and §3.1); the values of ord_t ω_X need not
be bounded below (for G = μ₂ ⊂ SL₂ they are 0, −1, −2, …), and the series over them converges
because X is canonical. Let M_(k,/) be the quotient of M_k by the relations [V/H] = [V] for every
k-vector space V with a linear action of a finite group H, and M̂_(k,/) its completion.

For a resolution h : Y → X (Y smooth, h proper birational) whose exceptional locus is a divisor
with normal crossings, with components E_i (i ∈ J) over k, let ν_i − 1 be the multiplicity of E_i
in K_(Y/X), the divisor of h^*ω_X on Y, that is, the length of Ω^n_Y/h^*ω_X·𝒪_Y at the generic point
of E_i: the discrepancy against K_X, not the Mather discrepancy of §1.5. On arcs of Y,
ord_t ω_X ∘ L(h) + ord_t Jac_h = ord_t K_(Y/X), so §1.4 for h, applied on each level set of
ord_t ω_X, and §1.5 give
μ^Gor(π_0⁻¹(0)) = 𝕃^(−n) Σ_I [E_I° ∩ h⁻¹(0)] Π_(i∈I) (𝕃 − 1)/(𝕃^(ν_i) − 1) in M̂_k (Denef–Loeser
2002, §5, formula (∗)). Prove μ^Gor(π_0⁻¹(0)) = Σ_([γ]) 𝕃^(−w(γ)) in M̂_(k,/), where
w(γ) = Σ_i e_(γ,i)/d with 1 ≤ e_(γ,i) ≤ d and ξ^(e_(γ,i)) the eigenvalues of γ for a fixed primitive
d-th root ξ; so w(γ) = age(γ) + #{i : eigenvalue 1}. If h is crepant (every ν_i = 1),
[h⁻¹(0)] = Σ_([γ]) 𝕃^(n−w(γ)) in M̂_(k,/), and over ℂ E(h⁻¹(0)) = Σ_([γ]) (uv)^(n−w(γ)) and
χ(h⁻¹(0)) = #Conj(G). (Denef–Loeser 2002, Theorem 3.6 (2), Theorem 5.1 and Corollaries 5.2–5.3.)

Prove first the **quotient fibre lemma**: for a finite H ⊆ GL_n(k), the projection
q : L(𝔸ⁿ) → L(𝔸ⁿ/H), and an H-stable cylinder B ⊆ L(𝔸ⁿ) on which ord_t Jac_q has a constant value
e < ∞, with q(B) disjoint from π_(e′)⁻¹(L_(e′)((𝔸ⁿ/H)_sing)) for some e′, the map
π_m(B)/H → π_m(q(B)) is a piecewise vector bundle of rank e for m large, so
[π_m(B)/H] = 𝕃^e[π_m(q(B))] (Denef–Loeser 2002, Lemma 3.5: for m large H acts freely on
π_m(B), the bundle structure is built H-equivariantly on π_m(B) by the argument of §1.4's fibre
lemma, and it descends to π_m(B)/H by étale descent, Hilbert 90 of §0.1). The route to Theorem 3.6
works on the singular X: the arcs through 0 off L(Δ), Δ the image of the points of 𝔸ⁿ with
nontrivial stabilizer, are the disjoint union over Conj(G) of the sets L(X)^g_(0,γ) of arcs with a
lift φ̃ ∈ 𝔸ⁿ(K⟦t^(1/d)⟧) satisfying φ̃(ξt^(1/d)) = γ·φ̃(t^(1/d)). Let G_γ be the centralizer of γ and
q : L(𝔸ⁿ) → L(𝔸ⁿ/G_γ) the projection. The k[t]-morphism λ : L(𝔸ⁿ/G_γ) → L(X) induced by
(x₁, …, x_n) ↦ (t^(e_(γ,1)/d)x₁, …, t^(e_(γ,n)/d)x_n) in an eigenbasis of γ maps q(L(𝔸ⁿ)) ∖ λ⁻¹L(Δ)
bijectively onto L(X)^g_(0,γ), which is therefore k[t]-semi-algebraic (§1.7), and
λ^*ω_X = t^(w(γ))ω_(𝔸ⁿ/G_γ) (Denef–Loeser 2002, 2.3–2.7 and Proposition 2.4). The change of
variables of §1.4 for λ gives μ^Gor(L(X)^g_(0,γ)) = 𝕃^(−w(γ)) μ^Gor_(L(𝔸ⁿ/G_γ))(q(L(𝔸ⁿ)))
(Lemma 3.3 there). For every finite H ⊆ SL_n(k), the quotient fibre lemma and the cylinder
statement of §1.4's fibre lemma show that μ^Gor_(L(𝔸ⁿ/H))(q(L(𝔸ⁿ))) differs from
[𝔸^((m+1)n)/H]𝕃^(−(m+1)n), for m large with respect to a cutoff M on the Jacobian order, by a
remainder tending to 0 with M; since [𝔸^((m+1)n)/H] = 𝕃^((m+1)n) in M_(k,/), its image in M̂_(k,/)
is 1 (Lemma 3.4 there). Take H = G_γ.

*Needs:* §§0.1, 1.3–1.5, 1.7, 3.2; ResolutionOfSingularitiesCharacteristicZero §5.2;
SchemeAndStackFoundations §1.17 (quotients by finite groups).

**Checks.**

- n = 2, G = μ₂: w(1) = 2, w(−1) = 1, so [h⁻¹(0)] = 1 + 𝕃 = [ℙ¹] for the minimal resolution.
- Negative control (the discrepancy is against K_X): for n = 2, G = μ₂ the minimal resolution is
  crepant with one curve E ≅ ℙ¹ and ν = 1, so the formula reads 𝕃^(−2)(𝕃 + 1) = 𝕃^(−2) + 𝕃^(−1).
  With the Mather discrepancy of §1.5 (ν = 2, §1.5's Checks) the left side would be
  𝕃^(−2)(𝕃 + 1)(𝕃 − 1)/(𝕃² − 1) = 𝕃^(−2), which over ℂ the realization E separates from the right
  side: (uv)^(−2) against (uv)^(−2) + (uv)^(−1).
- The relation [V/H] = [V] is what M̂_(k,/) adds; E and χ respect it (E(V/H) = E(V) for linear H),
  so the Hodge corollary holds without the quotient.

### Dependencies

Layers 0–2; MultiplierIdealsOfPairsAndPointSeparation §9.10a;
ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.2, 7.5; TopologicalMirrorSymmetryForHitchinSystems
§0.6; SchemeAndStackFoundations §1.17.

## Layer 4: motivic zeta functions and the motivic Milnor fibre

### 4.1 The motivic zeta function

Let X be smooth of pure dimension d over k of characteristic zero, f : X → 𝔸¹ regular, X₀ = f⁻¹(0).
For n ≥ 1 let 𝔛_n = {φ ∈ L_n(X) : ord_t f(φ) = n}, an X₀-variety through π^n_0, with
f̄_n : 𝔛_n → 𝔾_m the coefficient of t^n in f(φ), and 𝔛_(n,1) = f̄_n⁻¹(1) with the good μ_n-action
induced by a·φ(t) = φ(at). The motivic zeta function is that of DonaldsonThomasTheoryDictionary
§10.2,

Z_f(T) = Σ_(n≥1) [𝔛_(n,1)/X₀, μ̂]𝕃^(−nd)T^n ∈ M^μ̂_(X₀)[[T]];

define the naive motivic zeta function

Z_f^naive(T) = Σ_(n≥1) [𝔛_n/X₀]𝕃^(−nd)T^n ∈ M_(X₀)[[T]]

(Denef–Loeser 2001, Definition 3.2.1). Prove that f̄_n becomes trivial after the base change
b ↦ bⁿ of 𝔾_m, the map (φ, b) ↦ (b⁻¹·φ, b) identifying the pullback with 𝔛_(n,1) × 𝔾_m (so f̄_n is
étale-locally, not Zariski-locally, trivial; see the second Check), that
𝔛_n ≅ (𝔛_(n,1) × 𝔾_m)/μ_n over 𝔾_m × X₀, for the action a(φ, b) = (aφ, a⁻¹b) (Denef–Loeser 2001,
§3.2), and the relation J(T𝕃^(−d)) = ([X₀] − Z_f^naive(T))/(1 − T) for X = 𝔸^d, with J the series of
§1.7 for the hypersurface X₀ (Denef–Loeser 2001, §3.3.3).

*Needs:* §0.3; DonaldsonThomasTheoryDictionary §10.2; JetSchemesAndArcSpaces §§4.1, 4.3;
SchemeAndStackFoundations §§1.20–1.23 (quotients by finite groups).

**Checks.**

- f = x on 𝔸¹: 𝔛_n = {φ = a_n t^n + …, a_n ≠ 0} truncated at order n, so [𝔛_n] = 𝕃 − 1 and
  [𝔛_(n,1)] = 1 with trivial action; Z_f^naive = (𝕃 − 1)𝕃^(−1)T/(1 − 𝕃^(−1)T).
- f = x² on 𝔸¹: 𝔛_n = ∅ for n odd; for n = 2m, 𝔛_n = {a_0 = ⋯ = a_(m−1) = 0, a_m ≠ 0} ≅ 𝔾_m × 𝔸^m
  with f̄_n = a_m², and 𝔛_(n,1) = {a_m² = 1} × 𝔸^m, on which a ∈ μ_(2m) multiplies a_(m+j) by
  a^(m+j) (0 ≤ j ≤ m). For m ≥ 2 this action does not factor through μ₂ (for m = 2 and a = i it
  multiplies a₃ by −i), but by the relation of §0.3 the class of 𝔛_(n,1) is [μ₂, μ̂]𝕃^m, where
  μ₂ = {a_m² = 1} is swapped by μ_(2m) through a ↦ a^m. Negative control (the triviality is étale,
  not Zariski): for m = 1, f̄₂ = a₁² on 𝔛₂ ≅ 𝔾_m × 𝔸¹ is the double cover of §0.1's non-example
  times 𝔸¹, so [𝔛₂] = (𝕃 − 1)𝕃, not the 2(𝕃 − 1)𝕃 that a piecewise trivial fibration with fibre
  f̄₂⁻¹(1) ≅ 𝔸¹ ⊔ 𝔸¹ would give.

### 4.2 The formula on an embedded resolution

Let h : Y → X be a resolution of f: Y smooth, h proper, an isomorphism over X ∖ X₀, h⁻¹(X₀) a
normal crossings divisor with components E_i (i ∈ J), N_i the multiplicity of E_i in div(f∘h),
ν_i − 1 that in div(h^*dx) (K_(Y/X)). For I ≠ ∅, m_I = gcd(N_i)_(i∈I), and Ẽ_I° → E_I° the
unramified μ_(m_I)-cover {z^(m_I) = u⁻¹} where f∘h = u v^(m_I) locally, glued. Prove (Denef–Loeser
2001, Theorem 3.3.1 and Corollary 3.3.2):

Z_f(T) = Σ_(∅≠I⊆J) (𝕃 − 1)^(|I|−1)[Ẽ_I°/X₀, μ̂] Π_(i∈I) 𝕃^(−ν_i)T^(N_i)/(1 − 𝕃^(−ν_i)T^(N_i)),
Z_f^naive(T) = Σ_(∅≠I⊆J) (𝕃 − 1)^(|I|)[E_I°/X₀] Π_(i∈I) 𝕃^(−ν_i)T^(N_i)/(1 − 𝕃^(−ν_i)T^(N_i)).

In particular both are rational, with denominators products of 1 − 𝕃^(−ν)T^N, and the right sides
are independent of h. Route: the change of variables of §1.4 applied to the arcs with
ord_t f = n, decomposed by the contact orders with the E_i (§1.5), with the angular component of f
on each piece (Looijenga, Proposition 4.2; Denef–Loeser 2001, §4.2). Also prove the rationality
of J(T) for hypersurfaces as a corollary (Denef–Loeser 2001, §3.3.3).

*Needs:* §§1.4, 1.5, 4.1; ResolutionOfSingularitiesCharacteristicZero §5.2.

**Checks.**

- f = x on 𝔸¹ (h = id, N = ν = 1, Ẽ = point): Z_f = 𝕃^(−1)T/(1 − 𝕃^(−1)T), matching §4.1.
- f = x^N on 𝔸¹: Ẽ = μ_N with translation action, Z_f = [μ_N]𝕃^(−1)T^N/(1 − 𝕃^(−1)T^N).

### 4.3 Topological zeta functions

For k = ℂ, prove that Z_f^naive(𝕃^(−s)) for integers s ≥ 1 is
Σ_(I≠∅) [E_I°]Π_(i∈I) [ℙ^(sN_i+ν_i−1)]⁻¹ in M_(X₀) localized at the [ℙ^i], and define the
topological zeta functions as the rational functions in s

Z_top(s) = Σ_(I≠∅) χ_c(E_I°) Π_(i∈I) 1/(sN_i + ν_i),
Z_top^(e)(s) = Σ_(I≠∅, e | m_I) χ_c(E_I°) Π_(i∈I) 1/(sN_i + ν_i),

the latter from (𝕃 − 1)Z_f(𝕃^(−s)) and the equivariant Euler characteristic at a character of order
e. Prove that they are independent of the resolution, as the specializations of Z_f^naive and Z_f
(a rational function is determined by its values at the integers s ≥ 1), and define the local versions
at x ∈ X₀ by Fiber_x. (Denef–Loeser 2001, §3.4, formulas (∗) and (∗∗).)

*Needs:* §§0.4, 4.2.

**Checks.**

- f = x^N on ℂ: Z_top(s) = 1/(sN + 1), with pole s = −1/N; Z_top^(e) = Z_top if e | N and 0 otherwise.
- f = xy on ℂ²: Z_top(s) = χ(E₁°)/(s+1) + χ(E₂°)/(s+1) + 1/(s+1)² with E_i° ≅ ℂ^×, so
  Z_top = 1/(s+1)².

### 4.4 The motivic Milnor fibre

The motivic Milnor fibre S_f = −lim_(T→∞) Z_f(T) ∈ M^μ̂_(X₀), the negative of the constant term of
the expansion of the rational function Z_f in T⁻¹, its fibre S_(f,x) = Fiber_x S_f at x ∈ X₀, and
the motivic vanishing cycles S^φ_f = (−1)^(d−1)(S_f − [X₀]) and S^φ_(f,x) = (−1)^(d−1)(S_(f,x) − 1)
are those of DonaldsonThomasTheoryDictionary §10.2 (Denef–Loeser 2001, Definition 3.5.3 and
Notation 3.5.4); the limit exists by §4.2. Prove S_f = Σ_(I≠∅) (1 − 𝕃)^(|I|−1)[Ẽ_I°/X₀, μ̂]
(independent of h by §4.2).

*Needs:* §4.2; DonaldsonThomasTheoryDictionary §10.2.

**Checks.**

- f = x^N on ℂ at 0: S_(f,0) = [μ_N] with translation action; its E^μ̂ is Σ_(α ∈ (1/N)ℤ/ℤ) [α], the
  Milnor fibre being N points permuted cyclically by monodromy.
- f = xy on ℂ² (h = id, N_i = ν_i = 1): S_f = [E₁°] + [E₂°] + (1 − 𝕃)[E₁₂], and E₁°, E₂° do not
  meet the origin, so S_(f,0) = 1 − 𝕃 with trivial action and E(S_(f,0)) = 1 − uv.

### 4.5 The Hodge characteristic of the Milnor fibre

For k = ℂ prove E^μ̂(S_(f,x)) = Σ_i (−1)^i E^μ̂(H^i(F_x)) with the monodromy, in the eigenvalue-graded
form of §0.4: the Hodge characteristic of S_(f,x) equals that of the mixed Hodge structure on the
cohomology of the Milnor fibre with its semisimplified monodromy (Denef–Loeser 2001, Theorem 3.5.5;
Denef–Loeser 1998, Theorem 4.2.1). Hence the Hodge spectrum hsp(f, x) = (−1)^(d−1) hsp(χ_h(F_x) − 1)
equals hsp(S^φ_(f,x)) (Denef–Loeser 2001, after Theorem 3.5.5; Denef–Loeser 1998, Corollary 4.3.1).
Setting u = v = 1 gives the eigenvalue-graded Euler characteristics χ^α(F_x) = χ^α(S_(f,x)), hence
the Lefschetz numbers Λ(M_x^n) = Σ_α χ^α(S_(f,x)) e^(2πinα) and the monodromy zeta function of f at
x, since the trace of M_x^n depends only on the semisimplification.
Route: the Hodge nearby cycles ψ_f of MixedHodgeModulesAndIrregularHodgeTheory §5.3, computed on
the embedded resolution through the normal crossings divisor (Steenbrink's description), and
compared term by term with §4.4's formula.

*Needs:* §§0.4, 4.4; MixedHodgeModulesAndIrregularHodgeTheory §§5.1, 5.3;
LefschetzPencilsAndVanishingCycles §§0.5, 0.8a.

**Checks.**

- f = x^N on ℂ at 0: the Milnor fibre is N points of type (0, 0) permuted cyclically, so
  hsp(f, 0) = hsp(H⁰) − 1 = Σ_(j=1)^(N−1) t^(j/N), and Λ(M_0^n) = N if N | n and 0 otherwise.
- f = xy at 0: the Milnor fibre ℂ^× has E = 1 − uv with trivial monodromy, matching
  E(S_(f,0)) = 1 − uv of §4.4.
- f = x² + y² at 0: the Milnor fibre is ℂ^× with trivial monodromy, H¹ of type (1, 1), so
  hsp(f, 0) = −(1 − t − 1) = t.

### 4.6 The monodromy and holomorphy conjectures

State, without proof:

- **Monodromy conjecture for Z_top^(e)** (Denef–Loeser 2001, Conjecture 3.4.1, for X smooth over ℂ):
  if s₀ is a pole of Z_top^(e)(s), then e^(2πi s₀) is an eigenvalue of the monodromy on the
  cohomology of the Milnor fibre F_x of f at some point x ∈ X₀.
- **Holomorphy conjecture** (Conjecture 3.4.2 there): Z_top^(e)(s) is a polynomial in s unless some
  monodromy eigenvalue at some x ∈ X₀ has order divisible by e.
- The motivic question: whether Z_f lies in the subring of M^μ̂_(X₀)[[T]] generated by M^μ̂_(X₀)
  and the (1 − 𝕃^(−ν)T^N)⁻¹ for the pairs N, ν ≥ 1 with e^(2πiν/N) an eigenvalue of monodromy on the
  nearby cycles Rψ_f on X₀. Denef–Loeser 1998, end of §2.4, ask it of their motivic Igusa zeta
  function, valued in a Grothendieck ring of Chow motives, in which 𝕃^(−s) plays the role of T; the
  form for Z_f is its analogue.

Prove the candidate-pole statement: for every resolution of f, every pole s₀ of Z_top^(e) is −ν_i/N_i
for some i ∈ J with e | N_i (from the formula of §4.3), so e^(2πis₀) is an N_i-th root of unity; over
ℂ the monodromy eigenvalues are roots of unity (LefschetzPencilsAndVanishingCycles §1.1 with §0.8a).
The conjectures are stated in this README with the monodromy read from
LefschetzPencilsAndVanishingCycles §§0.5, 0.8a. The case X = 𝔸² (Loeser; Veys), cited by
Denef–Loeser 2001, §3.4, is not a target here.

*Needs:* §4.3; LefschetzPencilsAndVanishingCycles §§0.5, 0.8a, 1.1.

**Checks.**

- f = x^N: the only pole is −1/N and e^(−2πi/N) is a monodromy eigenvalue on H⁰(F₀) (N points
  cyclically permuted), consistent with the conjecture.
- f = xy: Z_top = 1/(s+1)², pole −1, and the eigenvalue 1 occurs on H⁰ and H¹ of F₀ = ℂ^×.

### Dependencies

Layers 0–1; DonaldsonThomasTheoryDictionary §10.2; ResolutionOfSingularitiesCharacteristicZero §5.2;
MixedHodgeModulesAndIrregularHodgeTheory §§5.1, 5.3; LefschetzPencilsAndVanishingCycles §§0.5,
0.8a, 1.1; SchemeAndStackFoundations §§1.20–1.23.

## Layer 5: comparison with p-adic integration

### 5.1 Denef's formula at primes of good reduction

Let F be a number field, f ∈ F[x₁, …, x_m] nonzero, and h : Y → 𝔸^m_F a resolution of f as in
§4.2 (with ν_i, N_i). For all but finitely many finite places P of F, with completion F_P, ring of
integers R, residue field 𝔽_q: h has good reduction mod P (Y has a smooth model Y_R with h
extending, and the closure of h⁻¹(f = 0)_red is a relative normal crossings divisor whose components
have no common components mod P) (SchemeAndStackFoundations §0.9a), and Igusa's local zeta
function Z(s) = ∫_(R^m) |f(x)|^s |dx| (Haar measure with vol R^m = 1) satisfies

Z(s) = q^(−m) Σ_(I⊆J) #Ē_I°(𝔽_q) Π_(i∈I) (q − 1)q^(−N_i s − ν_i)/(1 − q^(−N_i s − ν_i)),

with Ē_I° the reduction of E_I° (I = ∅ giving the complement of the reduced divisor) (Denef–Loeser
1998, Theorem 2.4.1, the case of the trivial character). Prove it directly: by
LogicAndDefinabilityInNumberTheory §2.5 (a) the measure of R^m pulls back along h to |Jac_h| times
the measure of the gauge form on Y_R(R) (§2.7 there); partition Y_R(R) by the reduction point in
Ē_I°(𝔽_q); on each residue polydisc, by Hensel's lemma there are coordinates with
f∘h = unit·Π_(i∈I) y_i^(N_i) and Jac_h = unit·Π y_i^(ν_i−1), the volume of each polydisc is q^(−m)
(§2.9 there), and the integral over it is a product of geometric series.

*Needs:* §4.2; LogicAndDefinabilityInNumberTheory §§2.5, 2.7, 2.9; SchemeAndStackFoundations §0.9a.

**Checks.**

- f = x on ℤ_p: Z(s) = (1 − p⁻¹)/(1 − p^(−1−s)); the formula gives p⁻¹(#{𝔽_p ∖ 0} + (p − 1)p^(−s−1)/(1 −
  p^(−s−1))) = p⁻¹(p − 1)(1 + p^(−s−1)/(1 − p^(−s−1))) = (1 − p⁻¹)/(1 − p^(−s−1)).
- LogicAndDefinabilityInNumberTheory §2.6 owns the rationality of Z(s) for every p; the formula
  here holds only at good-reduction places and names the poles.

### 5.2 Specialization of the motivic zeta function

With F, f, h as in §5.1, prove: at every good-reduction place P, Igusa's Z(s) is obtained from the
formula of §4.2 for Z_f^naive (for f on 𝔸^m_F) by replacing [E_I°] by #Ē_I°(𝔽_q), 𝕃 by q and T by
q^(−s), multiplying by q^(−m), and adding the term q^(−m)#Ū(𝔽_q) of the complement Ū of the reduced
divisor. Denef–Loeser 1998 draw this consequence of their Theorems 2.2.1 and 2.4.1 at the end of
§2.4. The
coefficientwise identity #𝔛_n(𝔽_q) = #{x mod P^(n+1) : ord f(x) = n} is not claimed: the
jets of §4.1 over 𝔽_q are 𝔽_q[t]/t^(n+1)-points, not R/P^(n+1)-points.

*Needs:* §§4.2, 4.3, 5.1.

**Checks.**

- f = x on 𝔸¹: Z_f^naive = (𝕃 − 1)𝕃^(−1)T/(1 − 𝕃^(−1)T) specializes to
  (q − 1)q^(−s−1)/(1 − q^(−s−1)), and q⁻¹((q − 1) + (q − 1)q^(−s−1)/(1 − q^(−s−1))) is §5.1's Z(s).

### 5.3 Batyrev's point counts of K-equivalent varieties

Let X, Y be K-equivalent smooth projective varieties over a number field F, with Z, p, q as in
§2.1. Prove: for all but finitely many finite places P, with smooth projective models over R and
residue field 𝔽_q, #X(𝔽_(q^r)) = #Y(𝔽_(q^r)) for every r ≥ 1, so the Weil zeta functions of the
reductions agree (Batyrev 1999, Theorem 4.2 and Remark 4.5). Route: spread out Z, p, q and the
isomorphism p^*ω_X ≅ q^*ω_Y over R (SchemeAndStackFoundations §0.9a); the canonical p-adic measures
of X(R) and Y(R) pull back to the same measure on a dense open of Z(R), so their volumes agree, and
by LogicAndDefinabilityInNumberTheory §2.9 these volumes are #X(𝔽_q)/q^n and #Y(𝔽_q)/q^n; apply this
to every unramified extension of F_P. With the Weil conjectures this is Batyrev's proof of equal
Betti numbers (Batyrev 1999, Theorem 1.1); here §2.4 supplies the Betti numbers instead.

*Needs:* §2.1; LogicAndDefinabilityInNumberTheory §§2.5, 2.7, 2.8, 2.9; SchemeAndStackFoundations
§0.9a.

**Checks.**

- If X = Y the statement is trivial; for the Atiyah flop of §2.1 over ℚ, the point counts agree at
  every good prime, as the flopping curves are ℙ¹'s on both sides.

### 5.4 Comparison with the Cluckers–Loeser motivic integral

Let k be a field of characteristic zero, X a reduced variety of pure dimension d over k,
𝒳₀ = X ⊗_k k⟦t⟧ and 𝒳 = X ⊗_k k((t)). Construct the canonical volume form |ω₀| on h_𝒳 of the model 𝒳₀: on a finite
cover of the locus where Ω^d_(𝒳₀/k⟦t⟧) is invertible by opens on which it is generated by a form
ω_i, the volume forms |ω_i| (LogicAndDefinabilityInNumberTheory §3.7, volume forms on varieties)
glue to a unique |ω₀|, independent of the cover (Cluckers–Loeser, §8.6). A definable subassignment
W of h_𝒳 in the Denef–Pas language with coefficients in k is small if, on affine charts embedded
over k⟦t⟧, its points have coordinates of order ≥ 0; its defining formulas then define a
semi-algebraic subset W̃ ⊆ L(X) (§1.7), and a definable ℤ-valued α on W defines a semi-algebraic
function α̃ on W̃. Prove: for W small and α bounded below, 𝟙_W 𝕃^(−α)|ω₀| is integrable and

(δ ∘ γ)(∫_(h_𝒳) 𝟙_W 𝕃^(−α)|ω₀|) = ∫_(W̃) 𝕃^(−α̃) dμ,

where γ : SK₀(RDef_k) ⊗ A₊ → K₀(Var_k) ⊗_(ℤ[𝕃]) A is the map of LogicAndDefinabilityInNumberTheory
§3.11 (through the theory of algebraically closed fields) and δ : K₀(Var_k) ⊗_(ℤ[𝕃]) A → M̂_k
expands each (1 − 𝕃^(−i))⁻¹ as a series (Cluckers–Loeser, Theorem 16.3.1). In particular the
Denef–Loeser measure of a semi-algebraic set lies in the image of K₀(Var_k) ⊗ A, before
completion. Route: reduce to X affine, then by resolution and the change of variables formulas on
both sides (§1.4 and LogicAndDefinabilityInNumberTheory §3.8) to monomial data, where both sides
are products of one-variable integrals. The uniform comparison with p-adic integrals for large
residue characteristic is LogicAndDefinabilityInNumberTheory §§2.6, 3.9 and is not restated.

*Needs:* §§1.4, 1.7; LogicAndDefinabilityInNumberTheory §§3.5, 3.7, 3.8, 3.11;
ResolutionOfSingularitiesCharacteristicZero §5.1.

**Checks.**

- W = {ord x ≥ 1} in h_(𝔸¹), α = 0: W̃ = π_0⁻¹(0) ⊂ L(𝔸¹) has measure 𝕃^(−1), and the
  Cluckers–Loeser volume of the ball {ord x ≥ 1} is 𝕃^(−1) (one-cell volume 𝕃^(−α−1) at α = 0).

### Dependencies

Layers 1–4; LogicAndDefinabilityInNumberTheory §§2.5–2.9, 3.5, 3.7, 3.8, 3.11; SchemeAndStackFoundations
§0.9a.

## Scope and ownership

**Owned here.** Relative Grothendieck rings of varieties K₀(Var_S) and M_S with their functorial
API and piecewise trivial fibrations, the dimension filtration and the completion M̂_k with its
fractional extensions, the base-change and forgetful maps of the monodromic Grothendieck rings,
the monodromic E-polynomial and the Hodge spectrum of a class, and the extension of E and χ_c to
M̄_ℂ (Layer 0); Greenberg's theorem over Henselian discrete valuation rings, stable cylinders, the
forms over an arbitrary field of characteristic zero of the fibration statements of
JetSchemesAndArcSpaces §§7.1–7.3 (Denef–Loeser's Lemmas 3.4 and 4.1 and the contact loci of a
simple normal crossings divisor), the naive and completed motivic measures on arc spaces of
varieties of pure dimension, measurable sets, motivic integrals of 𝕃^(−α), the limit formula, the
change of variables formula, also for k[t]-morphisms, the formula on a log resolution, Fubini,
semi-algebraic and k[t]-semi-algebraic sets and the rationality of the series P(T), J(T) and of
motivic integrals (Layer 1); K-equivalence, Kontsevich's theorem and the Hodge-number and
Betti-number corollaries (Layer 2); the motivic stringy class, stringy E-functions and Euler numbers
of klt pairs, Poincaré duality, crepant invariance, orbifold E-functions, Batyrev's McKay
correspondence, the Gorenstein measure of a quotient singularity, the quotient fibre lemma and the
motivic McKay correspondence (Layer 3); the naive motivic zeta function, the formulas and rationality of both
motivic zeta functions, topological zeta functions, the formula for the motivic Milnor fibre on a
resolution, the comparison of Euler and Hodge characteristics with the Milnor fibre, and the statements of the monodromy and
holomorphy conjectures (Layer 4); Denef's good-reduction formula with trivial character, the
specialization at good primes, Batyrev's point-count equality and the comparison with the
Cluckers–Loeser integral (Layer 5).

**Consumed, not restated.** The scissor ring `K₀Var k`, its universal property and χᶜ into
geometric motives (MotivesAndAlgebraicCycles §4.20); jet schemes, arc spaces, cylinders and
codimension, contact loci of SNC divisors, the fibre lemma, discrepancies of pairs with ideals,
Mather and Mather–Jacobian discrepancies, and the contact-locus formulas for mld and lct
(JetSchemesAndArcSpaces Layers 4 and 7, Layer 7 over an algebraically closed field; the motivic
forms of its §7.5 are the codimension statements there, of which §1.5 here is the measure-valued
refinement); the monodromic Grothendieck rings, the motivic zeta function, the motivic Milnor
fibre and the motivic vanishing cycles (DonaldsonThomasTheoryDictionary §10.2); discrepancies and klt
pairs (MultiplierIdealsOfPairsAndPointSeparation §9.10a); resolution, principalization and
embedded resolution (ResolutionOfSingularitiesCharacteristicZero §§5.1, 5.2, 7.5); Pas's
quantifier elimination, the Cluckers–Loeser motivic functions and pushforward, their
specialization and transfer, Igusa rationality for every p, the p-adic measures of gauge forms and
the Weil volume formula (LogicAndDefinabilityInNumberTheory §§1.1, 1.3, 2.5–2.9, 3.4–3.11); point
counts on the scissor ring (WeilConjectures §7.3); character E-polynomials and orbifold stringy
E-polynomials of quotient stacks (TopologicalMirrorSymmetryForHitchinSystems §§0.1, 0.6); derived
operations, weights and Hodge nearby and vanishing cycles on mixed Hodge modules
(MixedHodgeModulesAndIrregularHodgeTheory §§5.1–5.3); nearby cycles,
Milnor fibres, their Betti comparison and the monodromy theorem (LefschetzPencilsAndVanishingCycles
§§0.5, 0.8a, 1.1); Hodge decomposition and GAGA (ComplexKahlerGeometry §6.3, ComplexComparisonPartII
§C1.9); spreading out and good reduction (SchemeAndStackFoundations §§0.9, 0.9a).

**Not owned here.** Bittner's presentation of K₀(Var_k) by smooth projective varieties and blowup
relations, and its equivariant form (they rest on weak factorization; see
WeakFactorizationOfBirationalMaps and TopologicalMirrorSymmetryForHitchinSystems); the
Grothendieck ring of Chow motives and the motivic measure into it; Larsen–Lunts and the
zero-divisor property of 𝕃; arithmetic motivic integration and P_arith; motivic integration in
mixed characteristic and Greenberg schemes over Witt vectors (ReductiveGroupsPartII RG2.3.7 owns
finite-level Greenberg realizations); the motivic Thom–Sebastiani theorem and motivic vanishing
cycles of a pair (f, g); A'Campo's formula for the Lefschetz numbers on a resolution and the
identity Λ(M_x^n) = χ_c(Fiber_x 𝔛_(n,1)) (Denef–Loeser 2001, Theorems 3.5.1–3.5.2), the Lefschetz
numbers being obtained in §4.5 from S_(f,x) instead;
proofs of the monodromy and holomorphy conjectures in any case; Kontsevich's theorem for
K-equivalence in the sense of nef canonical classes beyond the definition of §2.1 (no negativity
lemma is supplied); the orbifold measure and Yasuda's twisted arcs beyond §3.4; Denef's formula for
nontrivial characters, which needs ℓ-adic Kummer sheaves; uniform statements over large residue
characteristic (LogicAndDefinabilityInNumberTheory §§2.6, 3.9, 3.10).

## Exact supplier contracts

### From Mathlib

`AlgebraicGeometry.Scheme`, `Scheme.Over`, `Smooth`, `SmoothOfRelativeDimension`,
`GeometricallyIntegral`, `IsProper`, `IsConstructible`,
`Limits.pullback`; `Scheme.PartialIso`, `PartialIso.IsOver`, `Scheme.BirationalOver`
(`Mathlib/AlgebraicGeometry/Birational/`); `PowerSeries`, `PowerSeries.X`, `MvPolynomial`,
`MvPolynomial.eval`, `HenselianLocalRing`; `Localization`, `AdicCompletion`; `Module.finrank`;
`AlgebraicTopology.singularHomologyFunctor`
(`Mathlib/AlgebraicTopology/SingularHomology/Basic.lean`), `ModuleCat`.

### From Tau Ceti

`InvertibleSheaf`, `InvertibleSheaf.trivial` (`AlgebraicGeometry/LineBundle/Basic.lean`),
`InvertibleSheaf.pullback` (`AlgebraicGeometry/LineBundle/Pullback.lean`);
`Scheme.Modules.Cohomology` and `cohomologyBaseChangeLinearEquiv` (`AlgebraicGeometry/Cohomology/`);
`isIso_pullbackExteriorPowerComparison_app`
(`AlgebraicGeometry/Modules/ExteriorPower/Pullback/Basic.lean`);
`TauCeti.AlgebraicGeometry.differentialForms` and `AlgebraicGeometry.Scheme.canonicalBundle`, the
invertible sheaf of n-forms of a scheme smooth of relative dimension n
(`AlgebraicGeometry/Modules/Differentials/Forms/Basic.lean`); `Scheme.IsProjectiveOver`
(`AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean`);
`TauCeti.SchemePointTopology.complexPointsFunctor`, the classical topology on the complex points
(`Topology/Algebra/PointTopology/Scheme/Functor.lean`); `TauCeti.bettiNumber`, the Betti number
`finrank_k H_j(X; k)` of a topological space with coefficients in a ring k, with its homotopy
invariance (`AlgebraicTopology/Singular/BettiNumber.lean`).

### From EllipticSurfacesAndUniruledness

§0.1: the definition of a smooth projective variety, restated as `IsSmoothProjectiveVariety` in
`Suggested.lean` (smooth of relative dimension n, projective and geometrically integral).

### From MorseTheory

§4.1: the Betti numbers of a topological space with coefficients in a field, the dimensions of its
singular homology; `bettiNumber X i` in `Suggested.lean` is that number for the space X(ℂ) of complex
points and the field ℚ.

### From MotivesAndAlgebraicCycles

§4.20: `K₀Var k` of separated finite-type k-schemes over any field, its ring structure,
[X] = [X_red], its universal property for invariants additive on closed–open decompositions and
multiplicative on products, and 𝕃. Layer 0 identifies K₀(Var_(Spec k)) with it.

### From DonaldsonThomasTheoryDictionary

§10.2: over a field of characteristic zero, the monodromic Grothendieck rings K₀^μ̂(Var_S) and
M^μ̂_S (relation [X × V] = [X × 𝔸ⁿ] for every good μ̂-action on V), the motivic zeta function Z_f of
a regular function on a smooth variety, the motivic Milnor fibre S_f, its fibres S_(f,x) and the
motivic vanishing cycles S^φ_f, S^φ_(f,x), defined as in Denef–Loeser 2001. §§0.3, 4.1, 4.2 and 4.4
above prove their API, formulas and rationality; no map from K₀^μ̂(Var_S) to K₀(Var_S) other than
the forgetful one is used.

### From JetSchemesAndArcSpaces

§4.1 jet schemes, §4.2 products and étale base change of jet schemes, §4.3 smooth morphisms
(truncations of jets of smooth varieties are Zariski locally trivial affine bundles), §4.4 the arc
space and its products; §7.1 cylinders, codimension and the piecewise trivial fibration
π_(m+1)(L(X)) → π_m(L(X)) over the arcs of bounded Jacobian order; §7.2 contact loci of SNC
divisors, their codimension and local triviality over E_J°; §7.3 the fibre lemma for C_(e,e′) and
injectivity of L(h) on K-points off the stated loci; §7.4 Mather discrepancies and the comparison
with discrepancies for normal local complete intersections. Layer 7 there works over an
algebraically closed field of characteristic zero; the fibrations of §§7.1–7.3 over an arbitrary
field of characteristic zero, which classes in K₀(Var_k) need, are stated in §§1.2, 1.4 and 1.5
above (Denef–Loeser 1999, Lemmas 3.4 and 4.1).

### From ResolutionOfSingularitiesCharacteristicZero

§5.1 principalization (log resolutions of ideals and pairs), §5.2 embedded resolution (resolutions
of a function f as in §4.2), §7.5 strong resolution with projective birational resolution maps.

### From MultiplierIdealsOfPairsAndPointSeparation

§9.10a: discrepancies a(E; X, Δ) of pairs with K_X + Δ ℚ-Cartier, klt pairs, and their
computation on a log resolution.

### From LogicAndDefinabilityInNumberTheory

§§1.1, 1.3: the Denef–Pas language and relative quantifier elimination over k((t)) (Pas's theorem),
for §1.7. §2.5 (a): analytic change of variables over a nonarchimedean local field; §2.7 measures of
gauge forms; §2.8 nullity of positive-codimension loci; §2.9 the Weil volume
vol_ω(X(R)) = #X(k_R)/q^d. §§3.4, 3.5, 3.7: Presburger and constructible motivic functions and the
Cluckers–Loeser pushforward; §3.11: the map γ from residue Grothendieck rings to K₀(Var_k) ⊗ A.

### From WeilConjectures

§7.3: the ring homomorphism [X] ↦ (#X(𝔽_(q^r)))_r from `K₀Var 𝔽_q`.

### From TopologicalMirrorSymmetryForHitchinSystems

§0.1: the character E-polynomial Eχ_G for a finite group G with a good action and its additivity,
the product rule for abelian G, and, at G = 1, its identification with the compactly supported
mixed Hodge realization. §0.6: the stringy E-polynomial of a smooth quotient stack [Y/Γ] with the
age F(γ, Z). Both rest on that roadmap's geometric compact-support mixed Hodge and equivariant
scissor contracts.

### From MixedHodgeModulesAndIrregularHodgeTheory

§5.1 derived operations on mixed Hodge modules and §5.2 weights (H^i of a smooth projective
variety is pure of weight i, with Hodge filtration from the filtered de Rham realization);
§5.3 Hodge nearby and vanishing cycles with the
monodromy, for §4.5.

### From LefschetzPencilsAndVanishingCycles

§0.5 RΨ, RΦ and Milnor fibres; §0.8a the Betti comparison, giving the topological Milnor fibre and
monodromy over ℂ; §1.1 the local monodromy theorem (quasi-unipotence).

### From ComplexKahlerGeometry and ComplexComparisonPartII

ComplexKahlerGeometry §6.3: Hodge decomposition H^i(X, ℂ) = ⊕_(p+q=i) H^q(X, Ω^p) for compact Kähler
manifolds. ComplexComparisonPartII §C1.9: GAGA for coherent cohomology of projective varieties.

### From SchemeAndStackFoundations

§0.7 dimension theory; §0.9 limits and spreading out; §0.9a good reduction at almost all primes;
§1.17 geometric quotients by finite groups (for §3.4); §§1.20–1.23 quotients by finite groups; §2.6 coherent cohomology and higher direct images; §4.17
simple normal crossings divisors.

## References

- (Batyrev 1998) Victor V. Batyrev, *Stringy Hodge numbers of varieties with Gorenstein canonical
  singularities*, in Integrable Systems and Algebraic Geometry (Kobe/Kyoto 1997), World
  Scientific, 1998, 1–32; [arXiv:alg-geom/9711008](https://arxiv.org/abs/alg-geom/9711008).
  Definition 2.2 (log-terminal), Definition 3.1 (E_st), Definition 3.3 (e_st), Theorem 3.4
  (independence), Corollary 3.6, Theorem 3.7 (Poincaré duality), Theorem 3.12 (crepant
  morphisms), Theorem 6.27 (change of variables), Corollary 6.29 (Hodge numbers of birational
  varieties with trivial canonical class).
- (Batyrev 1999) Victor V. Batyrev, *Birational Calabi–Yau n-folds have equal Betti numbers*, in New Trends in
  Algebraic Geometry (Warwick 1996), LMS Lecture Note Series 264, 1999, 1–11;
  [arXiv:alg-geom/9710020](https://arxiv.org/abs/alg-geom/9710020). Theorem 1.1, Theorem 2.7
  (Weil's volume formula), Definition 4.1, Theorem 4.2, Remark 4.5.
- (Batyrev JEMS) Victor V. Batyrev, *Non-Archimedean integrals and stringy Euler numbers of log-terminal pairs*,
  J. Eur. Math. Soc. 1 (1999), 5–33; [arXiv:math/9803071](https://arxiv.org/abs/math/9803071), whose
  numbering is used. Definitions 1.1–1.4 (log resolutions, discrepancies, klt pairs, e_st), Theorem
  1.5 (independence of e_st), Theorem 3.8 (independence of E_st), Definition 1.8 and Theorem 1.9 (orbifold Euler number), Theorem 1.10 (Reid's
  conjecture), §5 (canonical abelianization), Definitions 6.1 and 6.3 (orbifold E-function),
  Definition 3.7 (E_st of a pair), Theorem 7.5, Theorem 8.4 (cohomological McKay correspondence).
- Raf Cluckers and François Loeser, *Constructible motivic functions and motivic integration*,
  Invent. Math. 173 (2008), 23–121; [arXiv:math/0410203](https://arxiv.org/abs/math/0410203).
  §8.6 (models and volume forms), §16.3 and Theorem 16.3.1 (comparison with the Denef–Loeser
  measure).
- Jan Denef and François Loeser, *Motivic Igusa zeta functions*, J. Algebraic Geom. 7 (1998),
  505–537; [arXiv:math/9803040](https://arxiv.org/abs/math/9803040). §2.2 (resolutions), Theorem
  2.2.1, §2.3 (topological zeta function), Theorem 2.4.1 (Denef's formula) and the end of §2.4,
  Theorem 4.2.1 (Hodge realization), Corollary 4.3.1 (Hodge spectrum).
- Jan Denef and François Loeser, *Germs of arcs on singular algebraic varieties and motivic
  integration*, Invent. Math. 135 (1999), 201–232;
  [arXiv:math/9803039](https://arxiv.org/abs/math/9803039), whose numbering is used. §1 (M, M_loc,
  M̂), Theorem 1.1, (2.6), Definition–Proposition 3.2 and (3.2.5), Lemma 3.3 (change of variables),
  Lemma 3.4 (fibre lemma), Lemmas 4.1, 4.2 and 4.4, Theorem 5.1 and its Corollary, the proof of
  Theorem 5.1′, Theorem 5.4, (6.1), Proposition 6.3.2, Corollaries 6.3.3–6.3.4, Theorem 7.1.
- Jan Denef and François Loeser, *Geometry on arc spaces of algebraic varieties*, in European
  Congress of Mathematics (Barcelona 2000), Progr. Math. 201, Birkhäuser, 2001, 327–348;
  [arXiv:math/0006050](https://arxiv.org/abs/math/0006050). Theorems 2.2.1 and 2.3.1, §§2.3–2.4,
  §§3.1–3.2, Definition 3.2.1, Theorem 3.3.1, Corollary 3.3.2, §3.3.3, §3.4 (formulas (∗), (∗∗),
  Conjectures 3.4.1–3.4.2), Theorems 3.5.1–3.5.2, Definition 3.5.3, Notation 3.5.4, Theorem 3.5.5,
  §§4.1–4.3, Theorem 4.1.1.
- Jan Denef and François Loeser, *Motivic integration, quotient singularities and the McKay
  correspondence*, Compositio Math. 131 (2002), 267–290;
  [arXiv:math/9903187](https://arxiv.org/abs/math/9903187). Theorem 1.5 (Pas's theorem),
  Definition–Proposition 1.13, 1.14 (order of a form along an arc),
  §3.1 (Gorenstein measure), §3.2, Theorem 3.6, §5 (formula (∗)), Theorem 5.1, Corollaries 5.2–5.3,
  Appendix (Definition A.5, Theorem A.6, Proposition A.7, Theorem A.8, Theorem A.10).
- Marvin J. Greenberg, *Rational points in Henselian discrete valuation rings*, Publ. Math. IHÉS
  31 (1966), 59–64. Theorem 1, Corollaries 1–2, Remark.
- Eduard Looijenga, *Motivic measures*, Séminaire Bourbaki 874, Astérisque 276 (2002), 267–297;
  [arXiv:math/0006220](https://arxiv.org/abs/math/0006220). §2 (the Grothendieck ring, Greenberg's
  theorem), Proposition 2.2, Theorem 2.5, Theorem 3.2 (transformation rule), §4 (relative
  Grothendieck rings), Proposition 4.2 and Corollary 4.3 (basic formula), Lemma 5.1.
- Willem Veys, *Arc spaces, motivic integration and stringy invariants*, in Singularity Theory and
  its Applications (Sapporo 2003), Adv. Stud. Pure Math. 43, 2006, 529–572;
  [arXiv:math/0401374](https://arxiv.org/abs/math/0401374). §4.1 (Kontsevich's theorem and
  K-equivalence), §4.2, Definition 7.7 and 7.8 (stringy invariants).
