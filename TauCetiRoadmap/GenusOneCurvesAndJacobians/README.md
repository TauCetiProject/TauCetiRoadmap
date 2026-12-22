# Roadmap: genus-one curves and their Jacobians

**Summary.** A smooth projective curve C of genus one over a field K need not have a K-rational
point, so it need not be an elliptic curve. It still has a Jacobian, an elliptic curve over K of
which it is a torsor. If C carries a K-rational divisor D of degree n, the complete linear system
`|D|` presents C by equations, and for `n ≤ 5` these equations have a uniform shape: a genus-one
model of degree n. This roadmap builds the invariant theory of genus-one models of degrees 1 to 5
and uses it to compute Jacobians, covering maps and descent classes from equations, over every
field and, where the theory is integral, over ℤ and discrete valuation rings.

A genus-one model of degree n over a commutative ring R is a Weierstrass equation (n = 1), a
generalized binary quartic `y² + P(x, z)y = Q(x, z)` (n = 2), a ternary cubic (n = 3), a pair of
quaternary quadrics (n = 4), or a 5 × 5 alternating matrix of linear forms in five variables, whose
4 × 4 Pfaffians define the curve (n = 5). Each space `X_n(R)` carries an action of a group
`𝒢_n(R)` (`GL₂ × GL₄` for n = 4, `GL₅ × GL₅` for n = 5) with a determinant character. The first
headline theorem (Fisher 2008, Cremona–Fisher–Stoll 2010) is that there are primitive polynomials
`c₄, c₆, Δ ∈ ℤ[X_n]`, invariants of weights 4, 6, 12 with `c₄³ − c₆² = 1728Δ` and equal to the
usual invariants on Weierstrass models, such that over every field the curve `C_Φ` of a model Φ
is a smooth curve of genus one exactly when `Δ(Φ) ≠ 0`, and in characteristic not 2 or 3 the ring
of invariants is `K[c₄, c₆]`.

The second headline is the Jacobian theorem, first observed by Weil (1954) for binary quartics: if
K has characteristic not 2 or 3 and `Δ(Φ) ≠ 0`, then

`jacobian C_Φ ≅ E_Φ : Y² = X³ − 27 c₄(Φ) X − 54 c₆(Φ)`.

In every characteristic the Jacobian is the Weierstrass curve of integral `a`-invariants
`a₁, …, a₆ ∈ ℤ[X_n]` with `c₄`, `c₆` given by Tate's formulas. In characteristic 0 the theorem
holds in every degree `n ≥ 3` (Fisher 2018): a genus-one normal curve `C ⊂ ℙ^{n−1}` has a
canonical alternating matrix Ω of quadratic forms, read off from a minimal free resolution of its
highest secant variety of positive codimension, and `jacobian C ≅ E⟨c₄(Ω), c₆(Ω)⟩` for explicit
invariants of degrees 4 and 6 in Ω; for `n ≤ 5` these are the invariants of models. The third
headline is the arithmetic of models with fixed invariants: for `n = 2, …, 5`, the covering map
`C_Φ → E_Φ`, `P ↦ [nP − H]`, is an n-covering, given explicitly by covariants; and over a perfect field
of characteristic prime to 6n the models with invariants `(c₄, c₆)` up to proper equivalence are in
bijection with the kernel of the obstruction map `Ob_n : H¹(K, E[n]) → Br(K)`, compatibly with the
map to the Weil–Châtelet group `WC(E/K)[n]`. The fourth headline is local and integral: over a
discretely valued field with perfect residue field, a non-singular model is equivalent to an
integral model whose discriminant has the valuation of the minimal discriminant of its Jacobian
exactly when it is soluble over the strict henselization; over a number field of class number one,
every n-covering (n = 2, 3, 4) that is locally soluble at the finite places has a global model with
the minimal discriminant of E.

For binary quartics `g = (a, b, c, d, e)` with `I = 12ae − 3bd + c²` and
`J = 72ace + 9bcd − 27ad² − 27b²e − 2c³`, the model `(0, g)` has `c₄ = 2⁴I`, `c₆ = 2⁵J`, and the
Jacobian theorem becomes Weil's formula `jacobian(z² = g(x, y)) ≅ Y² = X³ − 27IX − 27J`, with
j-invariant `256I³/Δ(g)`. The roadmap derives this and the explicit 2-covering
`(3g₄/(4z²), 27g₆/(8z³))` as the n = 2 corollaries, and studies families of models over `k[t]`:
the j-map `c₄(t)³/Δ(t)` and its degree `max(3 deg c₄, deg Δ) − deg gcd(c₄³, Δ)` with Bézout
certificates and a specialization inequality, and the minimal Weierstrass data of the Jacobian
fibration on `ℙ¹`.

In characteristic not 2, 3 or 5, the stabilizer of a non-singular model of degree n = 2, …, 5 in
`𝒢_n`, modulo the central torus
that acts trivially, is the group of automorphisms of `C_Φ` preserving its hyperplane class, an
extension of `Aut(E_Φ, O)` by `E_Φ[n]`; its determinant-one part, a central extension of `E_Φ[n]`
by `G_m`, is the theta group of the hyperplane class for n ≤ 4 and a double cover of it for n = 5.
Restricting the correspondence with `ker Ob_n` to soluble and
locally soluble models identifies them with `E(K)/nE(K)` and, over a number field, with
`Sel_n(E/K)`.

Neighbouring roadmaps. ArithmeticStatisticsPartI §0.3 supplies the binary quartic carrier with its
invariants and twisted action. ArithmeticStatisticsPartII consumes the models of degrees 2 to 5: its
ternary cubic invariants, stabilizers, descent in degrees 3 to 5 and integral representatives are
the instances of the theory here in the normalizations of arithmetic statistics, beside its explicit
binary-quartic two-descent. EllipticCurves Layers 5 and 7
supply twists, the Kummer sequence and `WC(E/K)`, and HeightsRationalPointsAndObstructions §3.17
the marked-torsor reading of `H¹(K, E)`. SchemeAndStackFoundations §3.6 and JacobianChallengePartII
Layers 0–1 supply Jacobians without a rational point, over a field and over a base. The
EllipticSurfacesAndUniruledness roadmap supplies Weierstrass data on `ℙ¹` and Jacobian elliptic
surfaces, and applies its large-j-degree theorem to the j-maps computed here.

Guide to the layers. Layer 0 fixes the Weierstrass side: the curve `E⟨c₄, c₆⟩` and the geometric
invariants of a genus-one curve with a differential. Layer 1 builds the models, their groups,
curves, invariants, Weierstrass models and invariant differentials. Layer 2 proves the Jacobian
theorem, in characteristic not 2 or 3 by Fisher's twisting argument and in all characteristics by
the `a`-invariants, with the degree-two, three and four forms as corollaries, and in
characteristic 0 for genus-one normal curves of every degree through Fisher's matrix Ω. Layer 3
builds covariants and the n-covering map, with the explicit 2-covering of a binary quartic, and the
stabilizers of models. Layer 4 identifies models, n-coverings and `H¹(K, E[n])` through the
obstruction map and the Weil–Châtelet group, and reads off soluble and locally soluble models.
Layer 5 studies families over `k[t]` and the degrees of their j-maps, and Layer 6 the
minimal Weierstrass data of their Jacobian fibrations. Layer 7 treats minimisation over discrete
valuation rings and number fields, and reduction.

## Conventions

1. **Fields and rings.** Coefficient identities (invariants, covariants, `a`-invariants, syzygies,
   degree bounds) are stated over an arbitrary commutative ring, usually as identities in
   `ℤ[X_n]`. Statements about curves are over a field K; `K^s` is a separable closure, `K̄` an
   algebraic closure, `Γ_K = Gal(K^s/K)`. Each statement records its characteristic hypothesis.
   Layer 4 and the covariant statements of Layer 3 assume K perfect, as their sources do.
2. **Genus-one models** ([CFS], Definitions 2.1–2.4, pp. 4–5; [Fi], §3, pp. 6–7; [Fi5m], §1,
   p. 2). For a commutative ring R:
   - `X_1(R)`: Weierstrass equations `(a₁, a₂, a₃, a₄, a₆)`, Mathlib's `WeierstrassCurve R`.
     `𝒢_1(R)` is Mathlib's `WeierstrassCurve.VariableChange R`, `[u; r, s, t]`, acting by
     `x ← u²x + r`, `y ← u³y + u²sx + t`, with `det [u; r, s, t] = u⁻¹`.
   - `X_2(R)`: generalized binary quartics `(P, Q)`, `P = l x² + m xz + n z²`,
     `Q = a x⁴ + b x³z + c x²z² + d xz³ + e z⁴`, defining `y² + P(x, z)y = Q(x, z)` in the weighted
     projective plane `ℙ(1, 1, 2)` with y of weight 2. `𝒢_2(R)` consists of `[μ, r, M]` with
     `μ ∈ R^×`, `r = (r₀, r₁, r₂) ∈ R³`, `M ∈ GL₂(R)`, acting by `x ← m₁₁x + m₂₁z`,
     `z ← m₁₂x + m₂₂z`, `y ← μ⁻¹y + r₀x² + r₁xz + r₂z²`, with `det = μ det M`.
   - `X_3(R)`: ternary cubics `U = a x³ + b y³ + c z³ + a₂ x²y + a₃ x²z + b₁ xy² + b₃ y²z +
     c₁ xz² + c₂ yz² + m xyz`, recorded by Fisher's ten coordinates `(a, b, c, a₂, a₃, b₁, b₃, c₁,
     c₂, m)` ([Fi], §7.2, p. 27). `𝒢_3(R) = R^× × GL₃(R)`; `[μ, M]` multiplies by μ and substitutes `x_j ← Σ_i m_ij x_i`;
     `det = μ det M`.
   - `X_4(R)`: ordered pairs `(Q₁, Q₂)` of quadratic forms in four variables. `𝒢_4(R) =
     GL₂(R) × GL₄(R)`; `[M, N]` replaces `(Q₁, Q₂)` by `(m₁₁Q₁ + m₁₂Q₂, m₂₁Q₁ + m₂₂Q₂)` and
     substitutes `x_j ← Σ_i n_ij x_i`; `det = det M det N`.
   - `X_5(R)`: 5 × 5 alternating matrices Φ (zero diagonal, `Φᵀ = −Φ`) of linear forms in
     `x₁, …, x₅`. `𝒢_5(R) = GL₅(R) × GL₅(R)`; `[A, B]` sends Φ to `AΦAᵀ` and substitutes
     `x_j ← Σ_i B_ij x_i`; `det [A, B] = (det A)² det B`. The Pfaffian vector `Pf(Φ) = (p₁, …, p₅)`
     has `p_i` equal to `(−1)^{i−1}` times the Pfaffian of the 4 × 4 submatrix obtained by deleting
     row and column i, so that `Pf(Φ)Φ = 0` and `Pf(AΦAᵀ) = Pf(Φ) adj A`.

   Models Φ, Φ' are R-equivalent if `Φ' = gΦ` for some `g ∈ 𝒢_n(R)`, and properly equivalent if
   moreover `det g = 1` ([Fi], Definition 4.12, p. 12). Binary substitutions are row-vector
   substitutions `(x, z) ← (x, z)M`, the convention of ArithmeticStatisticsPartI §0.3; the substitutions
   for n ≥ 3 act on column vectors, `x ← Mᵀx`.
3. **Binary quartics.** A binary quartic `g = (a, b, c, d, e)` (ArithmeticStatisticsPartI §0.3
   `BinaryQuartic R = Fin 5 → R`, descending x-degree) is the model `(0, g) ∈ X_2(R)`. For these
   models we use the coordinates of ArithmeticStatistics: the curve is `C_g : z² = g(x, y)` in
   `ℙ(1, 1, 2)` with z of weight 2, so `(x, z; y)` of item 2 become `(x, y; z)`. The twisted action
   `γ ⋆ g = (det γ)⁻²(γ·g)` of ArithmeticStatisticsPartI §0.3 (`BinaryQuartic.twistedSMul`) is
   proper equivalence by `[(det γ)⁻¹, 0, γ]`. I, J and the integral fixed-degree discriminant `Δ(g)`
   with `27Δ(g) = 4I³ − J²` are those of ArithmeticStatisticsPartI §0.3; `g₄` and `g₆` are the
   Cremona–Fisher covariants of §1.7, with the syzygy `27g₆² = g₄³ − 48Ig²g₄ − 64Jg³`.
4. **Invariants.** `c₄, c₆, Δ ∈ ℤ[X_n]` are the invariants of §1.3. On binary quartics,
   `c₄(0, g) = 2⁴I`, `c₆(0, g) = 2⁵J`, `Δ(0, g) = 2⁴Δ(g)`; on ternary cubics they are Fisher's
   `c₄(U)`, `c₆(U)` of §1.3 (`c₄ = −48A`, `c₆ = −864B` on the Weierstrass cubic
   `y²z − x³ − Axz² − Bz³`); on quadric intersections `c₄(Q) = I(F_Q)`, `c₆(Q) = J(F_Q)/2` and
   `Δ(Q) = 2⁻⁸Δ(F_Q)`, where `F_Q(λ, μ) = det(λA₁ + μA₂)` with `A_i` the matrix of second partial
   derivatives of `Q_i` ([CFS], Definition 2.4, p. 5). A model is non-singular if `Δ(Φ)` is a unit
   (nonzero over a field).
5. **The Jacobian curve.** For `c₄, c₆` in a commutative ring, `E⟨c₄, c₆⟩` is the Weierstrass curve
   `Y² = X³ − 27c₄X − 54c₆`, Tau Ceti's `WeierstrassCurve.shortCurve (−27c₄) (−54c₆)`, and
   `E_Φ := E⟨c₄(Φ), c₆(Φ)⟩`. Its invariant differential is `ω_E = dX/(2Y)` (Tau Ceti
   `WeierstrassCurve.Affine.invariantDifferential`). For binary quartics we also use
   `E_{I,J} : Y² = X³ − 27IX − 27J`, Tau Ceti's `WeierstrassCurve.shortCurve (−27I) (−27J)`; it is
   not Bhargava–Shankar's `y² = x³ − (I/3)x − J/27` ([BS], Theorem 3.2, p. 23), which is isomorphic
   to it by `(x, y) ↦ (x/9, y/27)`. Thus `E_{(0,g)} = E⟨16I, 32J⟩ = E_{16I,64J}`.
6. **Isomorphism of short curves.** For `u ∈ K^×`, `β_u : E⟨u⁴c₄, u⁶c₆⟩ → E⟨c₄, c₆⟩` is
   `(X, Y) ↦ (X/u², Y/u³)`, with `β_u^* ω_E = u ω_E` (Tau Ceti `WeierstrassCurve.smul_shortCurve`).
   The same name is used for `E_{u⁴I,u⁶J} → E_{I,J}`.
7. **The curve of a model.** `C_Φ` is the closed subscheme of `ℙ²` (n = 1, 3), `ℙ(1, 1, 2)`
   (n = 2), `ℙ³` (n = 4) or `ℙ⁴` (n = 5, cut out by `p₁, …, p₅`) defined by Φ. Φ is K-soluble if
   `C_Φ(K) ≠ ∅`. The hyperplane class H of `C_Φ` is the restriction of `O(1)` for n ≥ 3 and the
   pullback of `O_{ℙ¹}(1)` under `(x : z : y) ↦ (x : z)` for n = 2; it has degree n. An element
   `g ∈ 𝒢_n(K)` with `Φ' = gΦ` determines an isomorphism `γ_g : C_{Φ'} → C_Φ`.
8. **The invariant differential** ([Fi], §5.4, pp. 21–22). For non-singular Φ, `ω_Φ` is
   `dx/(2y + a₁x + a₃)` (n = 1), `z²d(x/z)/(2y + P(x, z))` (n = 2),
   `x₁²d(x₂/x₁)/(∂f/∂x₃)` (n = 3),
   `x₁²d(x₂/x₁)/(∂q₁/∂x₄ · ∂q₂/∂x₃ − ∂q₁/∂x₃ · ∂q₂/∂x₄)` (n = 4), and for n = 5 (with
   `(2 : K) ≠ 0`) the expression `x₁²d(x₂/x₁)/(∂φ₁/∂x₃ ∘ ∂φ₂/∂x₄ ∘ ∂φ₃/∂x₅)` built from the maps
   `φ_i` of the minimal free resolution `0 → R → R(−3)⁵ → R(−2)⁵ → R` of the homogeneous
   coordinate ring of `C_Φ` (`φ₁ = Pf(Φ)`, `φ₂ = Φ`, `φ₃ = Pf(Φ)ᵀ`). For a binary quartic in the
   coordinates of item 3, `ω_{(0,g)} = (y dx − x dy)/(2z)`; we write `ω_g := 2ω_{(0,g)}`.
9. **The covering map of a binary quartic.** `π_g(x : y : z) = (3g₄(x, y)/(4z²), 27g₆(x, y)/(8z³))`
   into `E_{I,J}` on `z ≠ 0`, extended by `π_g = O` on `z = 0`.
10. **Degree of a rational function.** For `f ∈ k(t)` (Mathlib's `RatFunc k`), `deg f` is
    `ratFuncMapDegree f = max (f.num.natDegree) (f.denom.natDegree)`, defined by the
    EllipticSurfacesAndUniruledness roadmap (its Convention 10), which equals `[k(t) : k(f)]` for
    nonconstant f (Mathlib's `RatFunc.finrank_eq_max_natDegree`) and is the degree of the induced
    morphism `ℙ¹ → ℙ¹`. A constant has degree 0.
11. **Weierstrass data on `ℙ¹`.** Weierstrass data of weight d on `ℙ¹_k` (fundamental line bundle
    `O(d)`), their chart at `s = 1/t` and their minimality are those of EllipticSurfacesAndUniruledness
    Convention 9 and §3.2 (`HasWeightAtMost`); in characteristic not 2 or 3 they are short,
    `(A, B)` with `deg A ≤ 4d`, `deg B ≤ 6d`. For a section P of `O(w)`, `v_∞(P) = w − deg P`.

## Layer 0: the Weierstrass side

### 0.1 The curve `E⟨c₄, c₆⟩`

For `c₄, c₆` in a commutative ring R, `E⟨c₄, c₆⟩` has invariants `6⁴c₄`, `6⁶c₆` and discriminant
`2⁶3⁹(c₄³ − c₆²)`; when `c₄³ − c₆² = 1728Δ` the discriminant is `6¹²Δ`. Over a field with
`(2 : K) ≠ 0`, `(3 : K) ≠ 0`, `E⟨c₄, c₆⟩` is elliptic iff `c₄³ ≠ c₆²`, and then
`j = c₄³/Δ = 1728c₄³/(c₄³ − c₆²)`; it is the image of Tau Ceti's `WeierstrassCurve.ofCInvariants
c₄ c₆` (the curve with invariants `c₄`, `c₆`) under the scaling `u = 6`. For binary quartics,
`E_{I,J}` has `c₄ = 2⁴3⁴I`, `c₆ = 2⁵3⁶J` and `Δ(E_{I(g),J(g)}) = 2⁴3¹²Δ(g)`, so
`j(E_{I,J}) = 6912I³/(4I³ − J²) = 256I³/Δ(g)` and `j − 1728 = 64J²/Δ(g)`.

The required API is:

- `c₄`, `c₆` and `Δ` of `E⟨c₄, c₆⟩` and of `E_{I,J}` as polynomial identities over every
  commutative ring, and `Δ(E_{I(g),J(g)}) = 2⁴3¹²Δ(g)`.
- Ellipticity iff `c₄³ ≠ c₆²` over a field of characteristic not 2 or 3, and the j formulas.
- Base change, and the comparison with `WeierstrassCurve.ofCInvariants`.

For the proof, expand Mathlib's `b`- and `c`-formulas with `a₁ = a₂ = a₃ = 0` (Mathlib's
`WeierstrassCurve.IsShortNF` family gives `c₄ = −48a₄`, `c₆ = −864a₆`, `Δ = −16(4a₄³ + 27a₆²)`),
and use `27Δ(g) = 4I³ − J²` from ArithmeticStatisticsPartI §0.3.

*Needs:* Mathlib `WeierstrassCurve.c₄`, `WeierstrassCurve.c₆`, `WeierstrassCurve.Δ`,
`WeierstrassCurve.j`, `WeierstrassCurve.IsShortNF`; Tau Ceti `WeierstrassCurve.shortCurve`,
`WeierstrassCurve.ofCInvariants`; ArithmeticStatisticsPartI, binary quartic invariants (§0.3).

([Si], III.1.)

**Checks.**

- The Weierstrass curve `y² = x³ + Ax + B` has `(c₄, c₆) = (−48A, −864B)` and
  `E⟨−48A, −864B⟩ : Y² = X³ + 1296AX + 46656B`, its scaling by `u = 6`.
- `g = x³y − xy³`: `(I, J, Δ) = (3, 0, 4)`, `E_{3,0} : Y² = X³ − 81X`, `j = 1728`.
- `g = x⁴ + xy³`: `(I, J, Δ) = (0, −27, −27)`, `E_{0,−27} : Y² = X³ + 729`, `j = 0`.
- `g = x⁴ + x²y² + y⁴`: `(I, J) = (13, 70)`, `Δ = 144`, `j = 256·2197/144 = 35152/9`.

### 0.2 Geometric invariants of a curve with a differential

Let K be a perfect field, C a smooth projective geometrically integral curve of genus one over K
and ω a nonzero regular differential on C, defined over K. Over `K̄` choose a Weierstrass equation
for `(C, ω)`, that is an isomorphism of `C_{K̄}` with a Weierstrass curve W carrying ω to
`dx/(2y + a₁x + a₃)`. The geometric invariants `c₄(C, ω)`, `c₆(C, ω)` are `c₄(W)`, `c₆(W)`.

The required API is:

- Existence of such W (Riemann–Roch on `C_{K̄}` at a point), independence of the choice
  (two choices differ by a variable change with `u = 1`), and `c₄(C, ω), c₆(C, ω) ∈ K` by Galois
  invariance.
- Scaling: `(C, λ⁻¹ω)` has geometric invariants `λ⁴c₄`, `λ⁶c₆` for `λ ∈ K^×`.
- For an elliptic curve E with its differential `ω_E`, the geometric invariants are `c₄(E)`,
  `c₆(E)`; for `E⟨c₄, c₆⟩` with `3dX/Y = 6ω_E` they are `c₄`, `c₆`.

*Needs:* Mathlib `WeierstrassCurve.variableChange_c₄`, `WeierstrassCurve.variableChange_c₆`;
EllipticCurves Layer 0.5 (Galois actions and descent); Tau Ceti
`WeierstrassCurve.Affine.invariantDifferential`; AlgebraicCurves §§10.1–10.3 (Weierstrass form of an
elliptic function field and its differential).

([Fi], Definition 2.1 and Lemma 2.2, pp. 3–4.)

**Checks.**

- `(E⟨c₄, c₆⟩, dX/(2Y))` has geometric invariants `(6⁴c₄, 6⁶c₆)`, and `λ = 1/6` recovers
  `(c₄, c₆)`.
- Replacing ω by −ω leaves `(c₄, c₆)` unchanged (λ = −1), which is why the invariants do not see
  the sign of ω.

### 0.3 Scalings, twists and isomorphism of short curves

For `u ∈ K^×`, `β_u` is an isomorphism `E⟨u⁴c₄, u⁶c₆⟩ ≅ E⟨c₄, c₆⟩` with `β_u^*ω_E = uω_E`. For
`λ ∈ K^×`, `E⟨λ²c₄, λ³c₆⟩` is the quadratic twist of `E⟨c₄, c₆⟩` by λ (Tau Ceti
`WeierstrassCurve.quadraticTwistOf` in the EllipticCurves Layer 5 normalization). In characteristic
not 2 or 3, two curves `E⟨c₄, c₆⟩`, `E⟨c₄', c₆'⟩` with nonzero discriminant are K-isomorphic iff
`(c₄', c₆') = (u⁴c₄, u⁶c₆)` for some `u ∈ K^×`. The same statements hold for `E_{I,J}`.

For the proof, `β_u` is the Mathlib variable change `⟨u⁻¹, 0, 0, 0⟩`; between short curves every
variable change has `r = s = t = 0` when 2 and 3 are invertible (Tau Ceti
`WeierstrassCurve.smul_shortCurve` and the remark in `ShortWeierstrass.lean`).

*Needs:* §0.1; Mathlib `WeierstrassCurve.VariableChange`, `WeierstrassCurve.variableChange_j`; Tau
Ceti `WeierstrassCurve.smul_shortCurve`, `WeierstrassCurve.quadraticTwistOf`; EllipticCurves Layer 5.

([Si], III.1 (change of variables in Weierstrass equations); X.5 (twists).)

**Checks.**

- `E_{16I,64J} ≅ E_{I,J}` by `β_2`, with `β_2^*ω_E = 2ω_E`.
- `E_{12,0}` and `E_{3,0}` are not ℚ-isomorphic (`u⁴ = 4` has no rational solution); they are
  isomorphic over `ℚ(√2)`.

## Layer 1: genus-one models

### 1.1 Spaces of models and their groups

Define `X_n(R)` and `𝒢_n(R)` (convention 2) for every commutative ring R, functorially in R, with
the action of `𝒢_n(R)` on `X_n(R)` and the character `det : 𝒢_n → G_m`. Prove:

- The action is a left action and `det` is a homomorphism.
- Scalars act through `det`: the central torus `Z_n ≅ G_m` of the elements `[t⁻², 0, tI₂]`
  (n = 2), `[t⁻³, tI₃]` (n = 3), `[t⁻²I₂, tI₄]` (n = 4) and `[tI₅, t⁻²I₅]` (n = 5), that is
  `[A, B]` with `A = aI₅`, `B = bI₅`, `a²b = 1`, acts trivially and has determinant 1; over a field
  it is the kernel of the action of `𝒢_n` on `X_n`.
- Weights and degrees: let `G_n` be the commutator subgroup of `𝒢_n` (`G₃ = SL₃`,
  `G₄ = SL₂ × SL₄`, `G₅ = SL₅ × SL₅`; [Fi], §4, p. 8). A polynomial `F ∈ K[X_n]` is an invariant
  of weight k if `F ∘ g = (det g)^k F` for all `g ∈ 𝒢_n(K̄)`. For n = 3, 4, 5 an invariant homogeneous of degree d
  in the coefficients has weight `k = (6 − n)d/n`. For n = 1, 2 an invariant of degree d has weight
  `k = d` for the grading `deg a_i = i`, `deg(l, m, n) = 1`, `deg(a, …, e) = 2` ([Fi], Lemma 4.3, p. 8).
- Proper equivalence modulo `Z_n`: the elements `[μ, 0, M]` of determinant one, `μ = (det M)⁻¹`,
  act on the models `(0, g)` by the twisted action `M ⋆ g` of ArithmeticStatisticsPartI §0.3
  (convention 3), and modulo `Z_2` they form `PGL₂`; for n = 3, 4, 5 the determinant-one subgroup
  of `𝒢_n` modulo `Z_n` is `{[μ, M] : μ det M = 1}/Z_3 ≅ PGL₃` (acting by
  `U ↦ (det M)⁻¹ U(Mᵀx)`), `{[M, N] : det M det N = 1}/Z_4` and
  `{[A, B] : (det A)² det B = 1}/Z_5`. Over a field K these quotients evaluated on K are the
  quotients of the K-points, because `H¹(K, G_m) = 0`, so their orbits on `X_n(K)` are the proper
  K-equivalence classes.

For the proof, the action laws are direct; the weight statement uses that the rational characters
of `𝒢_n` are products of powers of the determinants of the factors, evaluated on central elements.
The kernel of the action over a field: an element acting trivially fixes every model, so its
linear part is scalar on the ambient space (on the pencil and the ambient space for n = 4, and
on both factors for n = 5), and the scalar relation is read off from one model.

*Needs:* Mathlib `Matrix.GeneralLinearGroup`, `Matrix.det`, `Matrix.ProjGenLinGroup`,
`MvPolynomial`, `WeierstrassCurve.VariableChange`; ArithmeticStatisticsPartI §0.3 (twisted action
of binary quartics).

([CFS], Definitions 2.1–2.4, pp. 4–5; [Fi], §§3–4, pp. 6–8; [Fi5m], §1, p. 2.)

**Checks.**

- `[2, 0, diag(2, 1)] ∈ 𝒢_2` has determinant 4; on `(0, x⁴ − y⁴)` it gives the model with
  `Q = 4(16x⁴ − y⁴)`, while `[1/2, 0, diag(2, 1)]` (determinant 1) gives the twisted transform
  `diag(2, 1) ⋆ (x⁴ − y⁴) = 4x⁴ − y⁴/4`.
- `[−1, 0, I₂]` has determinant −1 and fixes every model `(0, g)`, but not `(P, Q)` with `P ≠ 0`:
  it lies outside `Z_2`, which acts trivially on all of `X_2`.
- `[t⁻²I₂, tI₄]` has `det = t⁻⁴t⁴ = 1`; `[aI₅, a⁻²I₅]` has `det = a¹⁰a⁻¹⁰ = 1`.
- `c₄` has degree 2 in the coefficients of a binary quartic, 4 for ternary cubics, 8 for quadric
  intersections and 20 for n = 5: `4n/(6 − n) = 4, 8, 20` for n = 3, 4, 5.

### 1.2 The curve of a model

For a model Φ over a field K construct `C_Φ` (convention 7) and the isomorphisms `γ_g`. Prove:

- `C_Φ` and `γ_g` commute with base change, and `γ_{gh} = γ_h ∘ γ_g`.
- Jacobian criterion (n = 3, 4, 5): with `J_Φ` the matrix of partial derivatives of
  `f`, `(q₁, q₂)` or `Pf(Φ)`, every point P of `C_Φ` has `rank J_Φ(P) ≤ n − 2`, and `C_Φ` is a smooth
  curve of genus one iff the rank is `n − 2` at every point. For n = 1, 2 the criterion is that of
  Mathlib's `WeierstrassCurve.IsElliptic` and HyperellipticCurves Layer 0 at genus one.
- For n ≥ 3, a non-singular `C_Φ` is a genus-one normal curve of degree n in `ℙ^{n−1}` (smooth,
  genus one, degree n, spanning), and its homogeneous ideal is generated by Φ (for n = 5 by
  `p₁, …, p₅`).
- Conversely, for `n ≤ 5` every smooth genus-one curve C over K with a K-rational divisor D of
  degree n is `C_Φ` for some `Φ ∈ X_n(K)`, with D in the hyperplane class; for n ≥ 3 this is the
  image of `|D|`, and for n = 5 the Pfaffian presentation is the Buchsbaum–Eisenbud structure theorem
  for Gorenstein ideals of codimension 3.
- Over `K̄`, `C_Φ ≅ C_{Φ'}` as curves iff Φ and Φ' are equivalent, for Φ, Φ' defining smooth
  genus-one curves or rational curves with one node, and the stabilizer of Φ in `G_n` acting on
  `ℙ(X_n)` is finite.

*Needs:* HyperellipticCurves §§0.2–0.4 at genus one (n = 2); AlgebraicCurves §10.5 (smooth plane
curves); SchemeAndStackFoundations §3.2 (genus-one curves) and §3.3 (Riemann–Roch on curves); Tau
Ceti `TauCeti.genus_eq_of_sq_eq`, `TauCeti.genus_eq_of_isHomogeneous`; Mathlib `MvPolynomial`,
`Ideal.span`.

([Fi], §3, pp. 6–7, Proposition 4.6, p. 9, Proposition 5.10, p. 18, Definition 5.15, Lemmas 5.16
and 5.18, pp. 20–21; [CFS], Definition 2.2, p. 4.)

**Checks.**

- `g = x⁴ − y⁴`: smooth, ramification points `(±1 : 1 : 0)`, `(±i : 1 : 0)` over `ℚ(i)`.
- `g = −x⁴ − y⁴` over ℝ: smooth of genus one with `C_g(ℝ) = ∅`.
- `g = (x² − y²)²`: `Δ = 0` and `C_g` is singular at `(±1 : 1 : 0)`.
- `xyz` (n = 3) has `Δ = 0` and three singular points.

### 1.3 The invariants

For `n = 1, …, 5` there are polynomials `c₄, c₆, Δ ∈ ℤ[X_n]` with:

- `c₄`, `c₆`, `Δ` invariants of weights 4, 6, 12 and `c₄³ − c₆² = 1728Δ`;
- each primitive, and equal to the usual invariants of the Weierstrass equation on the Weierstrass
  models of §1.4 (`c_i ∘ π_n = c_i`), which fixes them up to sign and then fixes the sign;
- over every field K, `C_Φ` is a smooth curve of genus one iff `Δ(Φ) ≠ 0`;
- if `char K ≠ 2, 3`, `K[X_n]^{G_n} = K[c₄, c₆]`, a polynomial ring;
- in every characteristic `π_n^* : K[X_n]^{G_n} → K[X_1]^{G_1}` is an isomorphism of graded rings;
  for `char K = 2` the ring is `K[a₁, Δ]` with a weight-one invariant `a₁` (the coefficient of `xz`
  in P for n = 2, of `xyz` for n = 3, `Σ a_ij b_kl` over the three splittings `{i, j} ⊔ {k, l}` of
  `{1, 2, 3, 4}`, both orders, for n = 4, and a Pfaffian-type sum over `S₅/D₅` for n = 5), and for
  `char K = 3` it is `K[b₂, Δ]`.

Explicitly: for n = 2, `c₄(P, Q) = I(P² + 4Q)` and `2c₆(P, Q) = J(P² + 4Q)`, so `c₄(0, g) = 2⁴I`,
`c₆(0, g) = 2⁵J`, `Δ(0, g) = 2⁴Δ(g)`; for n = 3, in the coordinates of convention 2, the
invariants of degrees 4 and 6 characterized by Fisher's normalization
`H(λU + μH) = 3(c₄λ²μ + 2c₆λμ² + c₄²μ³)U + (λ³ − 3c₄λμ² − 2c₆μ³)H` with
`H = −½ det(∂²U)`, namely `c₄ = −216abcm + 144abc₁c₂ + … + m⁴` (25 terms) and
`c₆ = 5832a²b²c² − 3888a²bb₃cc₂ + … − m⁶` (103 terms); for n = 4 the formulas of convention 4; for n = 5 the geometric invariants of the
generic model (§1.5), whose existence as polynomials is part of the theorem and which are evaluated
by Fisher's covariant algorithm when `char K ≠ 2, 3, 5` ([Fi], Algorithm 8.5, p. 30).

For n = 3 the invariants are constructed as polynomials over ℤ in the ten coefficients, by reading
off the `λ²μ` and `λμ²` coefficients of `H(λU + μH)` (exact division by the coefficient a), and
then evaluated in R; neither division by 2 or 1728 nor uniqueness from the Hessian identity is
asserted after specialization to characteristic 2 or 3. Their weights give
`c₄(U ∘ M) = (det M)⁴c₄(U)` and `c₆(U ∘ M) = (det M)⁶c₆(U)` for every 3 × 3 matrix M over a
commutative ring, `(U ∘ M)(x) = U(Mᵀx)`, as identities of polynomials in the coefficients of U and
the entries of M, proved over ℚ on elementary and diagonal matrices and specialized.

For the proof, define `c₄`, `c₆` on the generic model over `ℚ(X_n)` as the geometric invariants of
`(C_Φ, ω_Φ)` (§§0.2, 1.5); Proposition 5.19 of [Fi] (§1.5 here) shows they are invariants of
weights 4 and 6, the reduction to Weierstrass models (§1.4) and normality of `ℚ[X_n]` show they are
polynomials, and a p-adic content argument shows they are integral and primitive. The smoothness
criterion compares the irreducible discriminant locus with the closure of the orbit of a
nodal model. The ring of invariants is computed by restriction to the Weierstrass family, injective
because every non-singular model is equivalent to a Weierstrass model over `K̄`.

*Needs:* §§0.2, 1.1, 1.2, 1.4, 1.5; ArithmeticStatisticsPartI, binary quartic invariants (§0.3);
Mathlib `MvPolynomial`, `Matrix.det`, `WeierstrassCurve.c₄`, `WeierstrassCurve.c₆`,
`WeierstrassCurve.Δ`.

([Fi], Theorem 4.4, p. 9, Lemma 4.15 and Remark 4.16, p. 13, §7, pp. 26–28 (the ternary cubic
normalization in §7.2, p. 27), Lemma 10.1, p. 34, Theorem 10.2, p. 35; [CFS], Definitions 2.2–2.4,
pp. 4–5, Theorem 2.8, p. 6, and Lemma 3.11, pp. 13–14; [Fi5I], Theorem 1.2, p. 2.)

**Checks.**

- `(0, x⁴ − y⁴)`: `I = −12`, `J = 0`, `c₄ = −192`, `c₆ = 0`, `Δ = 16·(−256)`.
- The Fermat cubic has `(c₄, c₆) = (0, 5832)` and `Δ = −5832²/1728 = −19683`.
- `c₄(y²z − x³ + xz²) = 48`, not −48: the sign of Fisher's normalization is pinned.
- The zero cubic has `c₄ = c₆ = Δ = 0`, while the singular cubic `xyz` has `c₄ = 1`, `c₆ = −1` and
  `Δ = 0`: a vanishing discriminant does not force both invariants to vanish.
- `c₄` of the Weierstrass cubic of `y² = x³ + Ax + B` moved by any `M ∈ SL₃(ℤ)` is still `−48A`.
- For n = 2, `c₄(P, Q)` and `Δ(P, Q)` are integral although completing the square needs `1/4`: the
  model `y² + xzy = 0` has `c₄ = I(x²z²) = 1`, `c₆ = J(x²z²)/2 = −1`, `Δ = 0` (it is singular).
- Over `𝔽₂`, `y² + xy = x³ + 1` and `y² + xy = x³ + x² + 1` have `a₁ = Δ = 1` but are not
  isomorphic: in characteristic 2 the invariants do not determine the Jacobian (§2.5).

### 1.4 Weierstrass models and comparisons between degrees

For n = 2, …, 5 the complete linear system `|n·O|` on a Weierstrass curve gives morphisms
`π_n : X_1 → X_n` and homomorphisms `γ_n : 𝒢_1 → 𝒢_n` with `π_n(gφ) = γ_n(g)π_n(φ)`,
`det γ_n(g) = det g`, and `C_{π_n(φ)} ≅ C_φ` by `(x, y) ↦ (x : 1)`, `(1 : x : y)`, `(1 : x : y : x²)`,
`(1 : x : y : x² : xy)`:

- `π_2(φ) = (a₁xz + a₃z², x³z + a₂x²z² + a₄xz³ + a₆z⁴)`;
- `π_3(φ) = y²z + a₁xyz + a₃yz² − x³ − a₂x²z − a₄xz² − a₆z³`;
- `π_4(φ) = (x₁x₄ − x₂², x₃² + a₁x₂x₃ + a₃x₁x₃ − x₂x₄ − a₂x₂² − a₄x₁x₂ − a₆x₁²)`;
- `π_5(φ)` the alternating matrix with upper triangle rows `(ℓ, x₅, x₄, x₃)`, `(x₄, x₃, x₂)`,
  `(−x₂, 0)`, `(x₁)`, where `ℓ = a₁x₅ − a₂x₄ + a₃x₃ − a₄x₂ − a₆x₁`.

Prove the equivariance with Fisher's explicit `γ_n`, and that in characteristic not 2 or 3 every
model Φ over `K̄` defining a smooth curve of genus one is properly equivalent to
`π_n(0, 0, 0, A, B)` for some A, B. The uniqueness of A and B is in §1.5, and the comparisons
between models of degrees n and n ± 1 are in §1.6.

*Needs:* §§1.1–1.2; Mathlib `WeierstrassCurve.VariableChange`.

([Fi], Proposition 4.7, p. 10, Proposition 4.13 (existence), p. 12, §6, pp. 25–26; [CFS],
Lemmas 3.11–3.12, pp. 13–14.)

### 1.5 The invariant differential

For a model Φ over a field K whose curve `C_Φ` is smooth of genus one (`(2 : K) ≠ 0` when n = 5),
`ω_Φ` (convention 8) is a nowhere-vanishing regular differential on `C_Φ` defined over K, spanning
`H⁰(C_Φ, Ω¹)`. Prove:

- Transformation law: if `Φ' = gΦ` then `γ_g^*ω_Φ = (det g)ω_{Φ'}`.
- On Weierstrass models, `C_φ ≅ C_{π_n(φ)}` carries `ω_{π_n(φ)}` to `ω_φ`.
- Base change.
- Uniqueness of the normal form: in characteristic not 2 or 3, if `π_n(0, 0, 0, A, B)` and
  `π_n(0, 0, 0, A', B')` over `K̄` define smooth curves of genus one and are properly equivalent,
  then `(A, B) = (A', B')`. With §1.4, every model over `K̄` defining a smooth curve of genus one
  is properly equivalent to `π_n(0, 0, 0, A, B)` for unique A, B.

For the proof, the transformation law is multiplicative in g, so it suffices to check generators:
upper triangular substitutions, the scalars μ (n = 2, 3) and the first factor (n = 4, 5), the
latter by an isomorphism of minimal free resolutions whose top map is `det A`. For uniqueness, the
first two items turn a proper equivalence into an isomorphism between the curves of
`(0, 0, 0, A', B')` and `(0, 0, 0, A, B)` pulling `dx/(2y)` back to `dx/(2y)`, so the two pairs
have the same geometric invariants (§0.2): `(−48A, −864B) = (−48A', −864B')`.

*Needs:* §§0.2, 1.1, 1.2, 1.4; Mathlib `KaehlerDifferential`; AlgebraicCurves §§9.1–9.3
(differentials of a function field and their divisors); JacobianChallenge Layer B (genus as
`h⁰(Ω¹)`).

([Fi], Proposition 5.19, p. 22, Lemmas 5.20–5.22 and the proof of Proposition 4.13, p. 24.)

**Checks.**

- For the Weierstrass cubic `y²z − x³ − Axz² − Bz³`, on `z = 1`, `ω = dx/(2y)`.
- n = 3, `M = λ·1`: `U∘M = λ³U` and `γ^*ω_U = λ³ω_{U∘M}`; the factor is `det M`, not 1.
- n = 2: on `C_g`, `ω_{(0,g)} = (y dx − x dy)/(2z)`, which on `y = 1` is `dX/(2z)`, regular at the
  zeros of z because `2z dz = g'(X, 1)dX`.

### 1.6 Comparisons of model invariants

Prove the degree-changing comparisons: for a ternary cubic U with `b = 0`, that is with
`(0 : 1 : 0)` on `U = 0`, write `U = f₁(x, z)y² − f₂(x, z)y − f₃(x, z)` with `f₁ = b₁x + b₃z`,
`f₂ = −(a₂x² + mxz + c₂z²)` and `f₃ = −(ax³ + a₃x²z + c₁xz² + cz³)`. Its projection quartic is the
binary quartic `F_U = f₂² + 4f₁f₃` in `(x, z)`, the discriminant in y of U along the line through
`(0 : 1 : 0)` with slope `(x : z)`; it has coefficients in every ring containing those of U, and
`I(F_U) = c₄(U)`, `J(F_U) = 2c₆(U)` are identities of polynomials in the coefficients (the factor 4
completes the square of the generalized quartic `y² + f₂y = f₁f₃` without dividing by 2). The model
`(0, F_U)` defines the same curve as U, with `c₄`, `c₆` multiplied by `2⁴`, `2⁶`; for a binary
quartic h, the
double-cover pair `Q^h = (x₁x₃ − x₂², x₄² − h(x₁, x₂, x₃))` with
`h(x₁, x₂, x₃) = ax₁² + bx₁x₂ + cx₂² + dx₂x₃ + ex₃²` defines the image of `C_h` under
`(x : y : z) ↦ (x² : xy : y² : z)`, with `c₄(Q^h) = I(F_{Q^h}) = 16I(h)`; and adding or removing a
K-rational point moves between degrees n and n ± 1 for n = 2, …, 5 (unprojection and projection),
preserving the discriminant.

Over a principal ideal domain O with fraction field K, `SL_m(O)` acts transitively on `ℙ^{m−1}(K)`
for every m ≥ 2: every primitive vector of `O^m` (coordinates generating the unit ideal) is the j-th
column of a matrix in `SL_m(O)`, for each prescribed j. Unprojection and projection
keep integral models integral: if Φ is a model of degree n with coefficients in O and `Δ(Φ) ≠ 0`,
and `P ∈ C_Φ(K)`, there are a model Φ' of degree n + 1 (n = 2, 3, 4), respectively n − 1
(n = 3, 4), with coefficients in O and `Δ(Φ') = Δ(Φ)`, and an isomorphism `C_{Φ'} ≅ C_Φ` over K
carrying the hyperplane class of `C_{Φ'}` to `H + P`, respectively `H − P`.

For a non-singular model Φ over a perfect field K (`(2 : K) ≠ 0` when n = 5):

- The geometric invariants (§0.2) of `(C_Φ, ω_Φ)` are `c₄(Φ)`, `c₆(Φ)`.

For the proof of transitivity, a point of `ℙ^{m−1}(K)` has a representative in `O^m` whose
coordinates generate the unit ideal; it spans a direct summand of `O^m` (the quotient is finitely
generated and torsion-free, hence free), so it extends to a basis; permute the basis to put it in
column j and rescale another column by the inverse of the determinant. For the projection quartic,
the lines through `(0 : 1 : 0)` are parametrized by `(x : z)` and their residual quadratic in y has
discriminant `F_U`; the invariant identities are checked with indeterminate coefficients. For integrality, transitivity with m = n moves the image of P (in `ℙ¹(K)`
for n = 2) to a coordinate point by a substitution of determinant 1. A model with coefficients in O
whose curve passes through a coordinate point has no term that is a power of that coordinate alone
(for n = 2 after `y ← y + ηx²`, where η lies in O because it is integral over O), so it splits,
with coefficients in O, into the forms from which unprojection or projection builds the model of
degree n ± 1. For the proof of the last item, the geometric invariants agree on Weierstrass models,
and every non-singular model is properly equivalent to one over `K̄` (§1.4), where both sides
transform with weights 4 and 6.

*Needs:* §§0.2, 1.1–1.5; ArithmeticStatisticsPartI, binary quartic invariants (§0.3); Mathlib
`WeierstrassCurve.VariableChange`, `IsPrincipalIdealRing`, `Module.free_of_finite_type_torsion_free'`,
`Matrix.SpecialLinearGroup`.

([CFS], Lemmas 3.9–3.10, p. 13, Lemma 3.13, p. 14, Lemmas 3.14–3.15, pp. 15–16, and the proofs of
Lemmas 3.9–3.10, pp. 16–17; [Fi5m], Lemmas 2.3–2.4, pp. 4–5, and the proof of Theorem 2.2, p. 5;
[Fi], Proposition 5.23, p. 24.)

**Checks.**

- `π_4` of `y² = x³ + Ax + B` is `(x₁x₄ − x₂², x₃² − x₂x₄ − Ax₁x₂ − Bx₁²)`, and
  `c₄ = −48A`, `c₆ = −864B`.
- The binary quartic `π_2` of `y² = x³ + Ax + B` is `x³z + Axz³ + Bz⁴`, with `(I, J) = (−3A, −27B)`,
  `c₄ = 2⁴I = −48A`; the projection quartic of the Weierstrass cubic is `4(x³z + Axz³ + Bz⁴)`, with
  `(I, J) = (2⁴(−3A), 2⁶(−27B))`. For `A = −7`, `B = 10` this is `I(F) = 336`, `J(F) = −17280`.
- `v = (1290, −383, 1000)`, the point `2(3, 5)` of `y² = x³ − 2` in projective coordinates, is a
  column of a matrix in `SL₃(ℤ)`, whereas `(2, 0, 0)` is not primitive and is a column of no
  matrix of determinant one.
- For `h = (a, b, c, d, e)`, `F_{Q^h}(λ, μ) = 4λ³μ + 4cλ²μ² + (4bd − 16ae)λμ³ + (4ad² + 4b²e − 16ace)μ⁴`,
  with `I(F_{Q^h}) = 16I(h)`; it has the linear factor μ because the pencil contains the rank-three
  quadric `x₁x₃ − x₂²`.

### 1.7 Binary quartic covariants

For `g = (a, b, c, d, e)` over a commutative ring, define the Cremona–Fisher covariants

- `g₄ = (3b² − 8ac)x⁴ + 4(bc − 6ad)x³y + 2(2c² − 24ae − 3bd)x²y² + 4(cd − 6be)xy³ + (3d² − 8ce)y⁴`;
- `g₆ = (b³ + 8a²d − 4abc)x⁶ + 2(16a²e + 2abd − 4ac² + b²c)x⁵y + 5(8abe + b²d − 4acd)x⁴y² +
  20(b²e − ad²)x³y³ − 5(8ade + bd² − 4bce)x²y⁴ − 2(16ae² + 2bde − 4c²e + cd²)xy⁵ −
  (d³ + 8be² − 4cde)y⁶`

(`g₄`, `g₆`), and prove:

- covariance for the twisted action of convention 3: `g₄(γ ⋆ g)(x, y) = (det γ)⁻² g₄(g)((x, y)γ)` and
  `g₆(γ ⋆ g)(x, y) = (det γ)⁻³ g₆(g)((x, y)γ)`;
- the Hessian relation `3g₄ = −(g_xx g_yy − g_xy²)`;
- the syzygy `27g₆² = g₄³ − 48I g² g₄ − 64J g³` in `ℤ[a, b, c, d, e, x, y]`;
- `Res(g, g₆) = Δ(g)³` ([CF], proof of Lemma 3, p. 3, which gives `(4I³ − J²)³/3⁹` with
  `4I³ − J² = 27Δ(g)`), so over a field g and `g₆` have no common zero in `ℙ¹` when `Δ(g) ≠ 0`.

The seminvariants are `g₄(1, 0) = 3b² − 8ac` and `g₆(1, 0) = b³ + 8a²d − 4abc`.

For the proof, all four statements are polynomial identities over ℤ (with `det γ` inverted for the
first): expand both sides.

*Needs:* ArithmeticStatisticsPartI, binary quartic form (§0.3), binary quartic invariants (§0.3),
twisted action (§0.3).

([CF], Section 1, p. 2, and Lemma 5, p. 5.)

**Checks.**

- `g₄(x³y) = 3x⁴` and `g₆(x³y) = x⁶`.
- At the root `(1, 1)` of `x⁴ − y⁴`, `g₄ = 48x²y²` takes the value `48 ≠ 0`.
- At `(1, 0)` the syzygy is `27r² = p³ − 48Ia²p − 64Ja³` with `p = g₄(1, 0)`, `r = g₆(1, 0)`.
- For `g = x³y − xy³` (`Δ = 4`), `g₆ = x⁶ − 5x⁴y² − 5x²y⁴ + y⁶`, which takes the values `1, 1, −8, −8`
  at the four zeros `(1 : 0), (0 : 1), (±1 : 1)` of g.

## Layer 2: the Jacobian theorem

### 2.1 Translations and the invariant differential

Let E be an elliptic curve over K, `(2 : K) ≠ 0`, `(3 : K) ≠ 0`, and α an automorphism of the
K-scheme E (not necessarily fixing O). Then α is a translation `τ_P` iff `α^*ω_E = ω_E`.

For the proof, translations preserve `ω_E` (Tau Ceti
`WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`). Conversely, compose with
`τ_{−α(O)}` to fix O; automorphisms of `(E, O)` are variable changes `(x, y) ↦ (u²x, u³y)` of a short
model, which scale `ω_E` by `u⁻¹`, so `u = 1`.

*Needs:* Tau Ceti `WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`,
`WeierstrassCurve.toEllipticCurveGeom`; EllipticCurves Layer 0.5 (translations) and Layer 5
(automorphism groups of `(E, O)`).

([Fi], Lemma 2.4, p. 4.)

**Checks.**

- `[−1]` pulls `ω_E` back to `−ω_E` and is not a translation.
- On `Y² = X³ − X` over `ℚ(i)`, `(X, Y) ↦ (−X, iY)` fixes O and pulls `ω_E` back to `iω_E`.
- Over `𝔽₃` the automorphism `(x, y) ↦ (x + 1, y)` of `y² = x³ − x` fixes O and preserves `dx/y`:
  the lemma fails in characteristic 3.

### 2.2 The twisting lemma

Let C be a smooth projective geometrically integral curve of genus one over K, `ω_C` a nonzero
regular differential on C, E an elliptic curve over K, and suppose that for some finite Galois
extension `L/K` there is an L-isomorphism `ψ : C_L → E_L` with `ψ^*ω_E = ω_C`. Then:

- For `σ ∈ Gal(L/K)`, `ξ_σ := σ(ψ) ∘ ψ⁻¹` is the translation by a point `P_σ ∈ E(L)`, and
  `σ ↦ P_σ` is a 1-cocycle; its class `[C] ∈ H¹(Gal(L/K), E(L))`, inflated to the Weil–Châtelet
  group `WC(E/K)` of EllipticCurves Layer 7, does not depend on ψ, and it is the class that
  HeightsRationalPointsAndObstructions §3.17 (`genusOne_torsor_equiv_weilChatelet`) attaches to C
  marked by the isomorphism `Pic⁰(C) ≅ E` below.
- The action `μ : E × C → C`, `μ(P, Q) = ψ⁻¹(P + ψ(Q))`, is independent of ψ, descends to K, and
  makes C a torsor under E.
- The map `Pic⁰(C_L) → E(L)`, `[Σ n_iQ_i] ↦ Σ n_iψ(Q_i)`, is a `Gal(L/K)`-equivariant group
  isomorphism, independent of ψ, and there is an isomorphism of abelian varieties
  `jacobian C ≅ E` over K (SchemeAndStackFoundations §3.6 `jacobian`, with E read as an abelian
  variety by Tau Ceti's `WeierstrassCurve.toAbelianVariety`) inducing it on L-points.
- `[C] = 0` iff `C(K) ≠ ∅` iff C is K-isomorphic to E, restating for this cocycle the vanishing
  criterion owned by HeightsRationalPointsAndObstructions §3.17.

For the proof, σ(ψ) also pulls `ω_E` back to `ω_C` since both are K-rational, so `ξ_σ` preserves
`ω_E` and §2.1 makes it a translation. Translations commute, which gives independence of μ and its
Galois invariance; descend μ by SchemeAndStackFoundations §0.11. Translations act trivially on
degree-zero classes, which gives equivariance on `Pic⁰`; Tau Ceti's
`WeierstrassCurve.pointAddEquivPicZero` identifies `E(L)` with `Pic⁰(E_L)`. The comparison with
`jacobian C` uses `picardComponent_zero` of SchemeAndStackFoundations §3.6 and descent of the
resulting equivariant isomorphism; the comparison with §3.17 is [Si], X.3, Theorem 3.6.

*Needs:* §2.1; SchemeAndStackFoundations §0.11 (`field_extension_descent`) and §3.6 (`jacobian`,
`picardComponent_zero`, `picardComponent_torsor`); Tau Ceti `WeierstrassCurve.toAbelianVariety`,
`WeierstrassCurve.pointAddEquivPicZero`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.degreeOneEquivPicZero`; EllipticCurves Layer 7
(`WC(E/K)`); HeightsRationalPointsAndObstructions §3.17.

([Fi], Lemma 2.5, pp. 4–5; [Si], X.3, Theorem 3.6, as cited in [FiJ], proof of Corollary 1.3, p. 4.)

**Checks.**

- With C = E, ψ = id and L = K, the cocycle is trivial and μ is the group law.
- Replacing ψ by `[−1] ∘ ψ` replaces `ω_C` by `−ω_C`; the hypothesis fixes `ω_C`, not only its line.

### 2.3 The Jacobian from the geometric invariants

Let K have characteristic not 2 or 3, and let `(C, ω)` (as in §0.2) have geometric invariants
`c₄`, `c₆`. Then `E⟨c₄, c₆⟩` is elliptic, and there are a finite Galois extension `L/K` and an
L-isomorphism `ψ : C_L → E⟨c₄, c₆⟩_L` with `ψ^*(3dX/Y) = ω`, that is `ψ^*ω_E = ω/6`. Hence §2.2
applies to `(C, ω/6, E⟨c₄, c₆⟩, ψ)`: `jacobian C ≅ E⟨c₄, c₆⟩` and C is a torsor under it.

For the proof, `(C, ω)` and `(E⟨c₄, c₆⟩, 3dX/Y)` have the same geometric invariants (§0.2), so the
short Weierstrass equations attached to them over `K^s` (a smooth curve has `K^s`-points) are equal
after a variable change with `u = 1`, which gives ψ.

*Needs:* §§0.1–0.3, 2.2.

([Fi], Proposition 2.3, p. 4.)

**Checks.**

- If `(C, ω) = (E⟨c₄, c₆⟩, 3dX/Y)`, ψ is the identity.
- Replacing ω by λω replaces `E⟨c₄, c₆⟩` by `E⟨λ⁻⁴c₄, λ⁻⁶c₆⟩ ≅ E⟨c₄, c₆⟩` (`β_λ`), with the same
  torsor class transported.

### 2.4 The Jacobian theorem in characteristic not 2 or 3

Let K have characteristic not 2 or 3, `n ∈ {1, …, 5}`, and `Φ ∈ X_n(K)` with `Δ(Φ) ≠ 0`. Then
`jacobian C_Φ ≅ E_Φ`, and there is an isomorphism `ψ : C_{Φ,K^s} → E_{Φ,K^s}` with
`ψ^*ω_E = ω_Φ/6`, so that `C_Φ` is a torsor under `E_Φ` with class `[C_Φ] ∈ WC(E_Φ/K)` given by §2.2.
If `Φ' = gΦ`, then `E_{Φ'} = E⟨(det g)⁴c₄, (det g)⁶c₆⟩` and `γ_g` carries the torsor structure of
`C_{Φ'}` to that of `C_Φ` through `β_{det g}`; in particular `[C_Φ]` depends only on the
proper-equivalence class of Φ.

For the proof, combine §1.6 (the geometric invariants of `(C_Φ, ω_Φ)` are `c₄(Φ)`, `c₆(Φ)`) with
§2.3, and use the transformation law of §1.5 with §0.3 for the change of model.

*Needs:* §§1.3, 1.5–1.6, 2.3.

([Fi], Theorem 4.4(iii), p. 9; [CFS], Theorem 2.8(iii), p. 6; [Fi5m], Theorem 1.1(iii), p. 2.)

**Checks.**

- Weierstrass cubic of `y² = x³ + Ax + B`: `E_Φ : Y² = X³ + 1296AX + 46656B`, the curve scaled by
  `u = 6`, and the identity followed by `(x, y) ↦ (36x, 216y)` pulls `ω_E` back to `ω_Φ/6`.
- Fermat cubic `x³ + y³ + z³`: `E_Φ : Y² = X³ − 314928`, j = 0.
- The Weierstrass model `π_5` of `y² = x³ − x` (§1.4) has `(c₄, c₆) = (48, 0)` and
  `E_Φ : Y² = X³ − 1296X`.

### 2.5 The Jacobian theorem in all characteristics

For `n = 1, …, 5` there are `a₁, a₂, a₃, a₄, a₆ ∈ ℤ[X_n]` with `b₂ = a₁² + 4a₂`,
`b₄ = a₁a₃ + 2a₄`, `b₆ = a₃² + 4a₆`, `c₄ = b₂² − 24b₄` and `c₆ = −b₂³ + 36b₂b₄ − 216b₆` (Tate's
formulas, with `c₄`, `c₆` of §1.3). For every field K and every `Φ ∈ X_n(K)` with `Δ(Φ) ≠ 0`,
`jacobian C_Φ` is the elliptic curve `W_a(Φ) : y² + a₁(Φ)xy + a₃(Φ)y = x³ + a₂(Φ)x² + a₄(Φ)x + a₆(Φ)`.
The `a_i` are unique up to `𝒢_1(ℤ[X_n])` transformations `[±1; r, s, t]`; they are not invariants.
For n = 2:

`a₁ = m, a₂ = c − ln, a₃ = ld + nb, a₄ = −4ae + bd − (l²e + lnc + n²a),`
`a₆ = −4ace + ad² + b²e − (l²ce + m²ae + n²ac + lnbd) + lmbe + mnad;`

for n = 4, the `a`-invariants of the generalized binary quartic
`y² + pf(xQ₁ + zQ₂)y = rdet(xQ₁ + zQ₂)`, where `det(∂²Q) = pf(Q)² + 4 rdet(Q)` and
`pf(Q) = c₁₂c₃₄ + c₁₃c₂₄ + c₁₄c₂₃` for `Q = Σ_{i≤j} c_ij x_ix_j`; for n = 3 the Artin–Rodriguez-Villegas–Tate
formulas; for n = 5 any lift of Fisher's weight-one invariant `a₁` mod 2, completed by Kraus's
congruences.

For the proof, the `a_i` exist by a lifting argument from `c₄`, `c₆` primitive with
`c₄³ − c₆² = 1728Δ` and an `a₁` with `a₁²c₄ + c₆ ≡ 0 mod 4` ([Fi5m], Lemma 1.2). For the Jacobian,
let `S = Spec ℤ[X_n][Δ⁻¹]` and `C/S` the universal family, smooth projective with genus-one fibres
by §1.3; its relative Jacobian `Pic⁰_{C/S}` (JacobianChallengePartII §§0.3, 1.2) is an elliptic
curve over S, and since `ℤ[X_n][Δ⁻¹]` is a unique factorization domain, `Pic(S) = 0` and it has a
global Weierstrass equation `W'`. Over `ℚ(X_n)`, `W'` and `W_a` are related by a variable change
`[u; r, s, t]` by §2.4; both are non-singular over every point of S, so `u ∈ ℤ[X_n][Δ⁻¹]^×`, and
`r, s, t` are integral over, hence in, the normal ring `ℤ[X_n][Δ⁻¹]` ([Si], VII.1, change of coordinates between minimal equations).

*Needs:* §§1.3, 2.4; JacobianChallengePartII Layer 0 (§0.3, relative curve Picard scheme) and Layer 1
(§1.2, relative Jacobian, §1.3 base change); EllipticCurves Layer 4.5b (global Weierstrass equations);
Mathlib `WeierstrassCurve.VariableChange`, `UniqueFactorizationMonoid`.

([CFS], Lemma 2.9, p. 7, Theorem 2.10, p. 8; [Fi5m], Theorem 1.1 and Lemma 1.2, p. 2; [Fi],
Remark 10.3, p. 36; [ARVT].)

**Checks.**

- For `P = 0`, `c₄(W_a(0, g)) = 2⁴I` and `c₆(W_a(0, g)) = 2⁵J` (a polynomial identity).
- `W_a(π_2(φ)) = φ` for Weierstrass φ: `a₁ = a₁`, `a₂ = a₂`, …
- Over `𝔽₂`, `y² + xzy = x³z + z⁴`, the model `π_2` of `y² + xy = x³ + 1`, has Jacobian
  `y² + xy = x³ + 1`, while `π_2` of `y² + xy = x³ + x² + 1` has the same `a₁ = Δ = 1` and a
  different Jacobian.

### 2.6 Degrees two, three and four

The following are the specializations of §§2.4–2.5 used elsewhere; each is a corollary.

- **Binary quartics (Weil).** For `char K ≠ 2, 3` and `Δ(g) ≠ 0`,
  `jacobian C_g ≅ E_{(0,g)} = E_{16I,64J} ≅ E_{I(g),J(g)}` (by `β_2`). With `ω_g = 2ω_{(0,g)}`, the
  composite `ψ_g := β_2 ∘ ψ` satisfies `ψ_g^*ω_E = ω_g/6`; `[C_g] ∈ WC(E_{I,J}/K)` depends only on
  the `PGL₂(K)`-orbit of g; `C_g` is K-isomorphic to `E_{I,J}` iff g is K-soluble
  (convention 7: `z² = g(x, y)` has a solution in K with `(x, y) ≠ (0, 0)`); and for `λ ∈ K^×`, `C_{λ²g}` is a torsor
  under `E_{λ⁴I,λ⁶J} ≅ E_{I,J}` with the class transported by `β_λ`.
- **Plane cubics.** `jacobian C_U ≅ E⟨c₄(U), c₆(U)⟩ = E_{c₄(U),2c₆(U)}`; when U has a rational
  point at `(0 : 1 : 0)` the projection of §1.6 induces `jacobian C_U ≅ jacobian C_{F_U}`, compatible
  with `β_2`.
- **Quadric intersections.** `jacobian C_Q ≅ E⟨I(F_Q), J(F_Q)/2⟩ = E_{I(F_Q),J(F_Q)}`; for a binary
  quartic h the embedding `C_h → C_{Q^h}` of §1.6 induces `jacobian C_h ≅ jacobian C_{Q^h}`,
  compatible with `β_2`.

*Needs:* §§1.6, 2.4.

([We]; [Fi], Proposition 2.3, p. 4; [CFS], Theorem 2.8(iii), p. 6.)

**Checks.**

- `g = −x⁴ − y⁴` over ℝ: `E_{12,0} : Y² = X³ − 324X`, `C_g(ℝ) = ∅`, `[C_g] ≠ 0` in
  `WC(E/ℝ) = H¹(ℂ/ℝ, E(ℂ))`; `x⁴ + y⁴` has the same Jacobian and is soluble, so the two classes
  differ.
- Lind–Reichardt: `g = 2x⁴ − 34y⁴` over ℚ has `(I, J) = (−816, 0)` and `[C_g]` is a nonzero element
  of `Ш(E_{−816,0}/ℚ)[2]`: it is soluble over ℝ and every `ℚ_p` but has no rational point.
- The quartic `x³z + Axz³ + Bz⁴` has Jacobian `E_{−3A,−27B} : Y² = X³ + 81AX + 729B`, the curve
  `y² = x³ + Ax + B` scaled by `u = 3`.

### 2.7 The Jacobian of a genus-one normal curve of any degree

Models of the shapes of Convention 2 exist only for `n ≤ 5`; for every `n ≥ 3` the Jacobian of a
genus-one normal curve of degree n is computed from an alternating matrix of quadratic forms
attached to the curve ([FiJ]). Let K have characteristic 0, `n ≥ 3`, and `C ⊂ ℙ^{n−1}` a genus-one
normal curve of degree n (smooth, geometrically integral, genus one, degree n, spanning), with
`R = K[x₁, …, x_n]`.

- **Secant varieties.** For `r ≥ 1` the higher secant variety `Sec^r C` (the Zariski closure of the
  union of the `(r − 1)`-planes spanned by r points of `C_{K̄}`) is irreducible of codimension
  `max(n − 2r, 0)`; for `n = 2r + 1` it is a hypersurface `{F = 0}` of degree n, and for
  `n = 2r + 2` it is a complete intersection `{F₁ = F₂ = 0}` of two forms of degree `r + 1`
  ([FiJ], Theorem 9.1, p. 21). Equations for it are computed from equations for C by linear
  algebra ([FiJ], Propositions 9.2–9.3, p. 22).
- **The matrix Ω** ([FiJ], Theorem 1.1, p. 3). With `∇ = ∇(F)` the row of partial derivatives of F
  (n odd), or `∇ = ∇(F₁, F₂)` the `2 × n` Jacobian matrix (n even), there is an n × n alternating
  matrix Ω of quadratic forms with minimal free resolutions
  `0 → R(−2n) → R(−n−1)ⁿ → R(−n+1)ⁿ → R` (maps `∇ᵀ`, Ω, ∇) for `n = 2r + 1`, and
  `0 → R(−n)² → R(−(n+2)/2)ⁿ → R(−(n−2)/2)ⁿ → R²` for `n = 2r + 2`. Ω is unique up to `K^×`, and
  may be taken with coefficients in K; it is computed from ∇ by linear algebra.
- **The invariant differential** ([FiJ], Theorem 1.2(i), p. 4). `ω_Ω := x_j²d(x_i/x_j)/Ω_ij` is
  independent of `i ≠ j` and is a nowhere-vanishing regular differential on C.
- **The invariants.** With `M_ij = Σ_{r,s} (∂Ω_ir/∂x_s)(∂Ω_js/∂x_r)` and
  `N_ijk = Σ_r (∂M_ij/∂x_r)Ω_rk`, put
  `c₄(Ω) = 3(n − 2)²/(2⁴ n C(n+3, 5)) · Σ_{i,j,r,s} (∂²M_ij/∂x_r∂x_s)(∂²M_rs/∂x_i∂x_j)` and
  `c₆(Ω) = −(n − 2)³/(2⁶ n C(n+5, 7)) · Σ_{i,j,k,r,s,t} (∂³N_ijk/∂x_r∂x_s∂x_t)(∂³N_rst/∂x_i∂x_j∂x_k)`
  ([FiJ], §1, p. 4), homogeneous of degrees 4 and 6 in the coefficients of Ω. They are invariant
  under `g ⋆ Ω = g^{−T} Ω(xg) g^{−1}`, `g ∈ GL_n(K)` ([FiJ], Lemma 2.2, p. 5), and an isomorphism
  `γ : C₁ → C₂` with `γ^*ω₂ = λω₁` gives `c_k(Ω₁) = λ^k c_k(Ω₂)` ([FiJ], Lemma 2.1, p. 5, and
  Corollary 2.3, p. 6).
- **The Jacobian theorem in degree n** ([FiJ], Theorem 1.2(ii), p. 4, and Corollary 1.3, p. 4).
  The geometric invariants (§0.2) of `(C, ω_Ω)` are `c₄(Ω)`, `c₆(Ω)`; hence by §2.3
  `jacobian C ≅ E⟨c₄(Ω), c₆(Ω)⟩`, C is a torsor under it with the class of §2.2, and replacing Ω by
  `λΩ` changes the curve by `β_λ`.
- **Comparison with models** ([FiJ], §3, pp. 6–7). For a non-singular model Φ of degree 3 (resp. 4)
  the matrix `Ω_Φ` with entries `ε_{ijk} ∂f/∂x_k` (resp. the `2 × 2` minors `∂q₁/∂x_k ∂q₂/∂x_l −
  ∂q₁/∂x_l ∂q₂/∂x_k` for `(i, j, k, l)` an even permutation of `(1, 2, 3, 4)`) satisfies the first
  two items, and for degree 5 so does Fisher's covariant `Ω₅` of degree five ([Fi5I], §7,
  Proposition 7.2, p. 23); in each case `ω_{Ω_Φ} = ±ω_Φ` (Convention 8), and `c₄(Ω_Φ) = c₄(Φ)`,
  `c₆(Ω_Φ) = c₆(Φ)` (§1.3), the sign being invisible in even weight. So in characteristic 0 and
  degrees 3 to 5 the theorem of this subsection agrees with §2.4. The explicit integral invariants
  of models (§§1.3, 2.5), valid over every ring and in every characteristic, remain the form used in
  degrees `n ≤ 5`.

For the proof, Corollary 2.3 of [FiJ] reduces each statement to one curve in each `PGL_n`-orbit, and
then to `E ⊂ ℙ^{n−1}` embedded by `|n·0_E|` for a Weierstrass curve E: Ω is first built as a linear
map `∧²L(n·0_E) → S²L(n·0_E)` ([FiJ], §5, Corollary 5.4, p. 13), the resolutions follow from
Theorem 4.1 and Propositions 4.2–4.3 of [FiJ] (pp. 7–8), and `c₄(Ω)`, `c₆(Ω)` are computed in an
explicit basis ([FiJ], Theorem 7.1, p. 16, and §8, pp. 18–21), where the content is the scaling for
all n. The source proves the theorem in characteristic 0 and notes that characteristic large
compared with n suffices ([FiJ], Introduction, p. 3); this roadmap states it in characteristic 0.

*Needs:* §§0.2, 1.2, 1.3, 1.5, 2.2–2.4; SchemeAndStackFoundations §3.2 (genus-one curves) and §3.3
(Riemann–Roch on curves), for projective normality and the Riemann–Roch spaces `L(n·0_E)`; Mathlib
`MvPolynomial.pderiv`, `Matrix`, `Nat.choose`.

**Checks.**

- n = 3, `f = y²z − x³ − Axz² − Bz³` in `(x₁, x₂, x₃) = (x, y, z)`: `Ω_13 = −∂f/∂y = −2yz`, so
  `ω_{Ω_f} = z²d(x/z)/Ω_13 = −dx/(2y)` on `z = 1`, the negative of the invariant differential of
  the Weierstrass curve, while `c₄(Ω_f) = −48A` and `c₆(Ω_f) = −864B` are those of Convention 4.
- Scaling: `c₄(λΩ) = λ⁴c₄(Ω)` and `c₆(λΩ) = λ⁶c₆(Ω)`, matching `ω_{λΩ} = λ⁻¹ω_Ω` and the weights of
  §0.2; the j-invariant `1728c₄³/(c₄³ − c₆²)` does not depend on the choice of Ω.
- n = 6: `Sec² C` is the complete intersection of two cubics, `∇` is `2 × 6`, and C has no model of
  the shapes of Convention 2.

## Layer 3: covariants and the n-covering map

### 3.1 The n-covering map of a model

Let K have characteristic not 2 or 3 and not dividing n, `n ∈ {2, …, 5}`, and Φ a non-singular
model over K with hyperplane class H (convention 7). The covering map
`π_Φ : C_Φ → E_Φ`, `P ↦ [nP − H] ∈ Pic⁰(C_Φ) ≅ E_Φ` (§2.4), is a morphism over K. Prove:

- Over `K^s`, `π_Φ = [n] ∘ ψ` for an isomorphism `ψ : C_Φ → E_Φ` with `ψ^*ω_E = ω_Φ/6`, unique up to
  translation by `E[n]`; so `π_Φ` is an n-covering in the sense of §4.1, of degree `n²`, and
  `π_Φ^*ω_E = (n/6)ω_Φ`.
- The fibre `π_Φ⁻¹(O)` is the `E[n]`-torsor of points P with `nP ∼ H`: the four ramification points
  for n = 2, the nine flexes for n = 3, the 25 points cut out on a quintic by the covariant Z of §3.3
  for n = 5.
- Equivariance: if `Φ' = gΦ` then `π_Φ ∘ γ_g = β_{det g} ∘ π_{Φ'}`.
- Rational points: if `C_Φ(K) ≠ ∅`, then `π_Φ(C_Φ(K))` is a single coset `P₀ + nE_Φ(K)`.

For the proof, choose `Q₀ ∈ C_Φ(K^s)` and `ψ(P) = [P − Q₀]`; then `[nP − H] = n[P − Q₀] + [nQ₀ − H]`
and `nQ₀ − H` is a translation term, which shows `π_Φ = τ ∘ [n] ∘ ψ` and, after adjusting `Q₀` by a
point of `E(K^s)` (`[n]` is surjective), `π_Φ = [n] ∘ ψ'`. For the rational points, the torsor
action of §2.2 gives `π_Φ(R·Q) = π_Φ(Q) + nR` and `π_Φ(Q) − π_Φ(Q') = n[Q − Q']`, a K-rational class.

*Needs:* §§2.2, 2.4; SchemeAndStackFoundations §3.6 (`picardComponent_torsor`); Tau Ceti
`TauCeti.Isogeny.pullbackDifferential_mulByIntIsogeny_invariantDifferential`.

([CFONSS1], Remark 1.15, p. 8; [Fi5c], §8, pp. 17–19.)

**Checks.**

- For a Weierstrass model `π_n(φ)` with `H = n·O`, `π_Φ = [n]` composed with the scaling of §2.4.
- `g = x³y − xy³` over ℚ: the four points with `z = 0` all map to O.

### 3.2 Covariants and the Hesse pencil

Let K be perfect of characteristic not dividing `6n`, `n ∈ {2, …, 5}`. A covariant is a polynomial
map `F : X_n → X_n` with `F ∘ g = g ∘ F` for `g ∈ G_n`, of weight k if `F ∘ g = (det g)^k g ∘ F` for
`g ∈ 𝒢_n`; a contravariant satisfies the same with `g^{−T}`. Prove:

- A homogeneous covariant (contravariant) of degree d has weight k with `d = 1 + kn/(6 − n)`
  (`d = −1 + kn/(6 − n)`).
- The covariants form a free `K[c₄, c₆]`-module of rank 2 on the identity U and the Hessian H, of
  weight 2; the contravariants form a free module of rank 2 on P and Q, of weights 4 and 6.
- Hesse pencil identities: there are binary forms `𝔇(λ, μ)`, `𝔠₄(λ, μ)`, `𝔠₆(λ, μ)` with
  coefficients in `ℤ[1/6][c₄, c₆]` such that `c₄(λU + μH) = 𝔠₄(λ, μ)`, `c₆(λU + μH) = 𝔠₆(λ, μ)`,
  `𝔠₄³ − 𝔠₆² = (c₄³ − c₆²)𝔇ⁿ`, and `(deg 𝔇)H(λU + μH) = −∂_μ𝔇 · U + ∂_λ𝔇 · H`.
- If `λΦ + μH(Φ)` is non-singular, then `C_{λΦ+μH(Φ)} ⊂ ℙ^{n−1}` has the same `E[n]`-action
  (the same Heisenberg group) as `C_Φ`.

For n = 3 the Hessian is `H(U) = −½ det(∂²U)` and the identity reads
`H(λU + μH) = 3(c₄λ²μ + 2c₆λμ² + c₄²μ³)U + (λ³ − 3c₄λμ² − 2c₆μ³)H` (§1.3); for n = 2 the
Hessian of `(0, g)` is a nonzero constant multiple of `(0, g₄)`.

For the proof, restrict to the Hesse family `u_n : 𝔸² → X_n`, on which every non-singular model is
equivalent to one (char ∤ 6n), and identify covariants with discrete covariants for the normalizer
of the Heisenberg group, a finite group whose order is prime to the characteristic.

*Needs:* §§1.1–1.3, 1.7; Mathlib
`MvPolynomial`, `Matrix.SpecialLinearGroup`.

([FiH], Lemma 2.6, p. 3, Theorem 2.7, p. 4, Definition 6.6, p. 13, Theorem 8.2, p. 18,
Theorem 8.5, p. 20; [Fi], §7.2, p. 27.)

**Checks.**

- n = 3, Fermat cubic `U = x³ + y³ + z³`: `H(U) = −108xyz` up to the normalization `−½`, so the
  Hesse pencil `λU + μH` is the classical Hesse pencil.
- For n = 2 and n = 3, the Hessian has degree `1 + 2n/(6 − n) = 2, 3` in the coefficients.

### 3.3 The covering map by covariants

Under the hypotheses of §3.1, for `n ∈ {2, …, 5}` there are covariants `Z, X, Y` (polynomials in
the coefficients of Φ and the coordinates of the ambient space, of degrees `n`, `2n`, `3n` in the
coordinates) such that for non-singular Φ

`Y² ≡ X³ − 27c₄XZ⁴ − 54c₆Z⁶ (mod I(C_Φ))`

and `π_Φ = (X/Z², Y/Z³)`. For n = 2, `(Z, X, Y) = (z, 3g₄, 27g₆)` on `(0, g)` in the coordinates of
convention 3 (z is the weight-two coordinate). For n = 5 the covariants have degrees 50, 110,
165 in the coefficients.

For the proof, for n = 5 the space of Heisenberg-invariant forms of degree `nd` modulo `I(C)` has
dimension d; choose Z, X, Y with orders 1, 0, 0 at a smooth point, so that their monomials of
weighted degree 6 are independent modulo `I(C)`, which forces a relation
`Y² = λX³ + μc₄XZ⁴ + νc₆Z⁶`; the constants are found on a rational nodal quintic, and `(X/Z², Y/Z³)`
is the quotient by `E[5]`, hence `π_Φ` up to the identification of §2.4. For n = 2, 3, 4 the
classical formulas are checked symbolically against §3.1 on Weierstrass models and transported by
equivariance.

*Needs:* §§1.7, 3.1, 3.2.

([AKMMMP]; [Fi5c], Lemmas 8.1–8.5 and Theorem 8.6, pp. 17–19; [CFS], Lemma 4.6, p. 21.)

**Checks.**

- n = 2: with `z² = g`, `(27g₆)² = (3g₄)³ − 27(16I)(3g₄)z⁴ − 54(32J)z⁶` is 27 times the syzygy
  `27g₆² = g₄³ − 48Ig²g₄ − 64Jg³`.
- n = 4: the morphism `C_Q → C_{F_Q}` of [CFS], Lemma 4.6, `(T₁ : −T₂ : J')` with
  `J'² ≡ F_Q(T₁, −T₂) mod (Q₁, Q₂)`, lands on the double cover of the pencil quartic.

### 3.4 The 2-covering of a binary quartic

For a binary quartic g with `Δ(g) ≠ 0` and `char K ≠ 2, 3`, `π_g` (convention 9) is `β_2 ∘ π_{(0,g)}`: it is a morphism `C_g → E_{I,J}` over K of degree 4, with
`π_g^*ω_E = ω_g/3`, `π_g ∘ ι = [−1] ∘ π_g` for `ι(x : y : z) = (x : y : −z)`, and `π_g⁻¹(O)` the four
ramification points. Concretely:

- In the projective coordinates of Tau Ceti's `WeierstrassCurve.projModel` of `E_{I,J}`,
  `π_g = (6g₄(x, y)z : 27g₆(x, y) : 8z³)`, which never vanish simultaneously on `C_g` because
  `Res(g, g₆) = Δ³ ≠ 0` (§1.7).
- The linear-factor form `q_O = x³y − (I/3)xy³ − (J/27)y⁴` (`linearFactorForm`; it has the
  linear factor y and invariants `(I, J)`) has `φ_O : C_{q_O} → E_{I,J}`, `(x : y : z) ↦ (9x/y, 27z/y²)`,
  `(1 : 0 : 0) ↦ O`, an isomorphism with `φ_O^*ω_E = ω_{q_O}/6`, and `π_{q_O} = [2] ∘ φ_O`. At a
  point `(X : 1 : z)` with `z ≠ 0` this reads `π_{q_O}(X : 1 : z) = 2·(9X, 27z)` in the group of
  nonsingular points of `E_{I,J}(K)`, and in this form it holds for all I, J
  (`covering_linearFactorForm_eq_two_smul`).
- For a zero r of g over L, choose `γ ∈ GL₂(L)` with `γ ⋆ q_O = g` and `rγ ∝ (1, 0)` (to
  send r to `(1 : 0)`, translate x to clear the `x²y²` coefficient and rescale: a quartic
  `x³y + cxy³ + dy⁴` has `I = −3c`, `J = −27d`); then `ψ_r := φ_O ∘ γ_γ` is an isomorphism
  `C_{g,L} → E_{I,J,L}` with `ψ_r^*ω_E = ω_g/6`, `ψ_r(r) = O` and `π_g = [2] ∘ ψ_r`; the four
  choices of r give the four translates by `E[2]`.

For the proof, the point identity is the syzygy divided by `z⁶`. The identity `π_{q_O} = [2] ∘ φ_O`
is an equality of rational functions on `E_{I,J}`: with Mathlib's `WeierstrassCurve.Affine.slope`,
`addX`, `addY`, the doubling agrees with `(3g₄/(4z²), 27g₆/(8z³))` after substituting `X = u/9`,
`z = v/27` and reducing modulo the Weierstrass equation (a polynomial identity over
`ℤ[1/6][I, J, u, v]`). For general g, use the equivariance of §3.1.

*Needs:* §§1.7, 2.6, 3.1, 3.3; Mathlib
`WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`, `WeierstrassCurve.Affine.addY`; Tau
Ceti `WeierstrassCurve.projModel`, `WeierstrassCurve.projModelPoint`.

([CF], Section 1, p. 2, Lemma 5, p. 5; [Fi], Proposition 2.3, p. 4, §6, pp. 25–26; [Ca].)

**Checks.**

- For `P = (ξ, η)` an affine point of `E_{I,J}` and
  `g = x⁴ − (ξ/6)x²y² − (η/27)xy³ + ((36I − ξ²)/432)y⁴`, one has `g₄(1, 0) = 4ξ/3` and
  `g₆(1, 0) = −8η/27`, so `π_g(1 : 0 : 1) = (ξ, −η) = −P` and `π_g(1 : 0 : −1) = P`.
- For `(I, J) = (3, 0)`, `q_O = x³y − xy³` and `φ_O(0 : 1 : 0) = (0, 0)`, `φ_O(±1 : 1 : 0) = (±9, 0)`:
  the three affine ramification points go to the three points of order two.
- Dropping the factor `27/8` on `g₆` gives a map to `Y² = (8/27)²(X³ − 27IX − 27J)`, not to `E_{I,J}`.
- For `g = x⁴ − y⁴` over `ℚ(i)`, the four ψ's attached to `±1, ±i` differ pairwise by the three
  points of order two of `E_{−12,0} : Y² = X³ + 324X`.

### 3.5 Rational points of a binary quartic

Let g be K-soluble with `Δ(g) ≠ 0`, `char K ≠ 2, 3`. Then `π_g(C_g(K))` is a single coset
`P₀ + 2E(K)` of `2E(K)` in `E(K) = E_{I,J}(K)` (`covering_image_eq_coset`). This is the
rational-points statement of §3.1 for the model `(0, g)`, transported by the group isomorphism
`β₂` of convention 6.

*Needs:* §§3.1, 3.4.

**Checks.**

- On `y² = x³ − 43x + 42`, which is `E_{I,J}` with `(I, J) = (43/27, −42/27)`, take `P = (−3, 12)`
  and `g = x⁴ − (ξ/6)x²y² − (η/27)xy³ + ((36I − ξ²)/432)y⁴` with `(ξ, η) = (−3, 12)` (§3.4 Checks).
  Then `π_g(C_g(ℚ)) = P + 2E(ℚ)`, which is not `2E(ℚ)`: the roots of `x³ − 43x + 42` are
  `1, 6, −7`, and `x(P) − 1 = −4` is not a square.

### 3.6 Stabilizers of models

Let `n ∈ {2, …, 5}`, K a field of characteristic not 2, 3 or 5, Φ a non-singular model over K with curve
`C = C_Φ`, hyperplane class H and Jacobian `E = E_Φ` (§2.4). Let `Stab_Φ ⊂ 𝒢_n` be the stabilizer
group scheme of Φ and `S_Φ = Stab_Φ ∩ ker(det)`. Prove:

- `g ↦ γ_g` induces an isomorphism of K-group schemes from `Stab_Φ/Z_n` onto the group scheme
  `Aut(C, H)` of automorphisms of C fixing the class H, and `det g` is the scalar by which `γ_g`
  acts on `ω_Φ` (§1.5).
- `Aut(C, H)` is an extension of `Aut(E, O)`, through the linear parts, by the group of
  translations by `E[n]`; here `Aut(E, O)` is the finite étale K-group scheme of the `β_u` (§0.3)
  with `u⁴c₄(Φ) = c₄(Φ)` and `u⁶c₆(Φ) = c₆(Φ)`, that is `μ₂`, `μ₄` or `μ₆`, whose `K^s`-points are
  the group `Aut(E_{K^s}, O)` of EllipticCurves Layer 5 with its Galois action. `S_Φ/Z_n` is the
  translation subgroup, so `S_Φ/Z_n ≅ E[n]` as K-group schemes, and `S_Φ` is a central extension
  of `E[n]` by `Z_n ≅ G_m`.
- Over `K̄`, after choosing ψ as in §3.1, the action on `H⁰(C, H)` maps `S_Φ` onto the theta group
  `G(L)` of `L = ψ_*O_C(H)`. For n = 2, 3, 4 this is an isomorphism, since `Z_n` acts on
  `H⁰(C, H)` by `t ↦ tI_n`. For n = 5, `Z_5` acts by `t ↦ t⁻²I₅`, so the kernel is
  `{[±I₅, I₅]} ≅ μ₂` and `Z_5/μ₂ ≅ G_m`; the commutator pairing of `S_Φ`, with values in
  `Z_5 ≅ G_m`, is the square of that of `G(L)` up to inversion, so `S_Φ` is a double cover of
  `G(L)` and not isomorphic to it as a central extension of `E[5]` by `G_m`.
- `Stab_Φ` is smooth, and on K-points `S_Φ(K)/Z_n(K) = (S_Φ/Z_n)(K) ≅ E(K)[n]` and
  `Stab_Φ(K)/Z_n(K) = Aut(C, H)(K)`.
- For n = 2 and `Φ = (0, g)`: `[−1, 0, I₂] ∈ Stab_Φ` has determinant −1 and acts on `C_g` as
  `ι(x : y : z) = (x : y : −z)`, whose linear part is `[−1]`.

For the proof:

- The map `g ↦ γ_g` has kernel `Z_n`: an element acting trivially on C acts by a scalar on the span
  `ℙ^{n−1}` (on `ℙ(1, 1, 2)` for n = 2), and fixing Φ pins it in `Z_n` as in §1.1.
- It is surjective: an automorphism α of C fixing H acts on `H⁰(C, H)`, so it is the restriction of
  a linear automorphism of the span of C (of `ℙ(1, 1, 2)` for n = 2), that is `α = γ_g` with
  `g ∈ 𝒢_n` and `C_{gΦ} = C`. The homogeneous ideal of C is generated by Φ (§1.2), so gΦ and Φ
  differ by an element of `𝒢_n` acting trivially on the ambient space, and g can be corrected by it.
- Det-one elements preserve `ω_Φ` (§1.5), so `γ_g` is a translation `τ_T` (§2.1, after choosing a
  base point over `K̄`). Since `τ_T^*H ∼ H − nT` in `Pic(C)`, `τ_T` fixes H iff `T ∈ E[n]`.
- Smoothness: an element `1 + εX` of `Stab_Φ(K[ε])` gives an infinitesimal automorphism of C fixing
  H. These are the global vector fields, the infinitesimal translations (`H⁰(C, T_C) = K`), and the
  derivative of `T ↦ τ_T^*H − H` is multiplication by `−n`, injective since `char K ∤ n`. Hence
  `Lie(Stab_Φ) = Lie(Z_n)` has dimension 1, the dimension of `Stab_Φ`.
- K-points: the sequences `1 → Z_n → S_Φ → E[n] → 1` and `1 → Z_n → Stab_Φ → Aut(C, H) → 1` stay
  exact on K-points because `H¹(K, G_m) = 0`.

*Needs:* §§0.3, 1.1, 1.2, 1.5, 2.1, 2.4, 3.1; Tau Ceti
`TauCeti.AlgebraicGeometry.EllipticCurveGeom.torsion` (the group scheme `E[n] = ker [n]` of
`WeierstrassCurve.toEllipticCurveGeom E`, with its points and base change);
AbelianSchemesAndArithmeticModuli §A3.2 (`E[n]` is finite étale since n is invertible in K, for E
read as an abelian scheme over K through Tau Ceti's `WeierstrassCurve.toAbelianVariety` and the
field adapter of §A0.1) and §A3.6 (theta groups); EllipticCurves Layer 2 (`E[N]` as a group of
points) and Layer 5 (`Aut(E_{K^s}, O)` with its Galois action); SchemeAndStackFoundations §3.6
(Picard torsors of a curve).

([BH], Theorem 4.1 and Remarks 4.2–4.3, p. 26 (n = 2), Theorem 4.5, p. 27 (n = 3), Theorem 4.11 and
Remark 4.13, p. 30 (n = 4), Theorem 4.14 and Remark 4.15, p. 31 (n = 5); [CFONSS1], Lemma 1.8 and
its proof, pp. 7–8, for the translations; [Fi5I], (6), p. 7, and Lemma 5.3 with the paragraph after
it, pp. 12–13, for the double cover of the theta group when n = 5. [BH] §4, p. 24, assumes
characteristic not 2, 3 or 5, and so does this section.)

**Checks.**

- If `j(E) ∉ {0, 1728}`, `Stab_Φ(K̄)/Z_n(K̄)` has order `2n²`: 8, 18, 32, 50 for n = 2, 3, 4, 5.
- Fermat cubic `U = x³ + y³ + z³` over `ℚ(ζ₃)`: `[1, M]` with M the cyclic permutation matrix and
  `[1, diag(1, ζ₃, ζ₃²)]` lie in `S_U`; their commutator is `[1, ζ₃I₃] ∈ Z_3`, nontrivial, so `S_U`
  is not commutative while its image `E[3]` is.
- `[−1, 0, I₂]` fixes `(0, g)` but not `(P, Q)` with `P ≠ 0`; its image in `Aut(E, O)` is `[−1]`,
  which does not fix ω.
- n = 5: `[−I₅, I₅]` is the element t = −1 of `Z_5`, of determinant `(−1)¹⁰ = 1`, and acts
  trivially on `H⁰(C, H)`, so `S_Φ → G(L)` is not injective; for n = 2, 3, 4 the only element of
  `Z_n` acting trivially on `H⁰(C, H)` is t = 1.

## Layer 4: models, n-coverings and `H¹(K, E[n])`

Throughout this layer K is perfect, E is an elliptic curve over K and `n ≥ 2` is prime to
`char K`; §4.3 assumes moreover `char K ∤ 6n` and `n ≤ 5`.

### 4.1 Interpretations of `H¹(K, E[n])`

Construct, as twists, the following sets with their bijections with `H¹(K, E[n])` (each object has
automorphism group `E[n]` over `K̄`):

- torsor divisor class pairs `(C, [D])`: a torsor C under E with a K-rational divisor class of
  degree n, twists of `(E, [n·O])`;
- n-coverings `(C, π)`: twists of `(E, [n])`;
- Brauer–Severi diagrams `[C → S]`: twists of `[E → ℙ^{n−1}]` given by `|n·O|`.

The dictionary: `(C, [D])` corresponds to the n-covering `P ↦ [nP − D]` and to the diagram given by
`|D|`, whose target is a Brauer–Severi variety S of dimension `n − 1`. The Kummer maps are
`δ(P) = (E, [(n − 1)O + P]) = (E, τ_P ∘ [n])` and `ι(C, [D]) = C`, so that
`E(K) → H¹(K, E[n]) → WC(E/K)[n] → 0` is the Kummer sequence of EllipticCurves Layer 7.

*Needs:* EllipticCurves Layers 5 (twists) and 7 (Kummer sequence, `WC(E/K)`); SchemeAndStackFoundations
§0.11 (Galois descent); HeightsRationalPointsAndObstructions §3.17.

([CFONSS1], §1, Propositions 1.9, 1.14 and 1.19 and Remarks 1.10 and 1.15, pp. 8–9.)

**Checks.**

- `δ(O)` is the trivial pair `(E, [n·O])` and the trivial covering `[n]`.
- For n = 2 and `E : y² = x³ − x` over ℝ, the point `(0, 0)` gives
  `δ(0, 0) = (E, [O + (0, 0)])`, nonzero because `(0, 0)` lies on the non-identity component.

### 4.2 The obstruction map

Define `Ob_n : H¹(K, E[n]) → Br(K)`, `(C, [D]) ↦ δ_C([D])`, using the Picard–Brauer sequence
`Pic(C) → Pic_{C/K}(K) → Br(K)` of SchemeAndStackFoundations §3.6. Prove:

- `Ob_n(ξ) = 0` iff D is linearly equivalent to a K-rational divisor; if `C(K) ≠ ∅` then
  `Ob_n(ξ) = 0`.
- `Ob_n` sends a Brauer–Severi diagram `[C → S]` to the class of S; `Ob_n(ξ) = 0` iff `S ≅ ℙ^{n−1}`.
- `Ob_n` is quadratic: `Ob_n(aξ) = a²Ob_n(ξ)` for `a ∈ ℤ` and
  `(ξ, η) ↦ Ob_n(ξ + η) − Ob_n(ξ) − Ob_n(η)` is bilinear.
- Over a number field, `Sel_n(E/K) ⊂ ker Ob_n`, by the commutative square with the local maps
  and the injectivity of `Br(K) → ⊕_v Br(K_v)`.

*Needs:* §4.1; SchemeAndStackFoundations §3.6 (`picardSheafPoints`, the Picard–Brauer obstruction);
ClassFieldTheory Layers 5 and 10 (`Br`, `brLocalization_injective`); EllipticCurves Layer 7
(`Sel_n`).

([CFONSS1], Introduction, p. 4, §2, Lemma 2.1, p. 14, Corollary 2.5 and Remark 2.6, p. 16;
[CFONSS2], §2.)

**Checks.**

- For n = 2 the diagram of a binary quartic model is `[C_g → ℙ¹]`, so its class lies in
  `ker Ob_2`; a class whose conic S has no point (for instance a twist of `[E → ℙ¹]` by a
  quaternion algebra) is not represented by a binary quartic.
- `Ob_n(−ξ) = Ob_n(ξ)`.

### 4.3 Models with given invariants

Let `n ∈ {2, …, 5}`, `char K ∤ 6n`, and fix `c₄, c₆ ∈ K` with `c₄³ ≠ c₆²`; write `E = E⟨c₄, c₆⟩`.
To a model Φ with `(c₄(Φ), c₆(Φ)) = (c₄, c₆)` attach `ξ_Φ ∈ H¹(K, E[n])`, the class of the
Brauer–Severi diagram `[C_Φ → ℙ^{n−1}]` with the torsor structure of §2.4 (fixed by `ω_Φ`). Then
`Φ ↦ ξ_Φ` induces a bijection

`{Φ ∈ X_n(K) : c₄(Φ) = c₄, c₆(Φ) = c₆}/(proper K-equivalence) ≅ ker(Ob_n) ⊂ H¹(K, E[n])`.

Moreover, if `g ∈ 𝒢_n(K)` has `det g = −1`, then `gΦ` has the same invariants and
`ξ_{gΦ} = −ξ_Φ`, because `γ_g^*ω_Φ = −ω_{gΦ}` (§1.5); for instance `[−1, 0, I₂]` sends `(P, Q)` to
`(−P, Q)` (n = 2), `[−1, I₃]` sends U to `−U` (n = 3), `[diag(−1, 1), I₄]` sends `(Q₁, Q₂)` to
`(−Q₁, Q₂)` (n = 4), and `[I₅, −I₅]` sends Φ to `−Φ` (n = 5). The class `ξ_Φ` is `δ(P)` for
some `P ∈ E(K)` iff Φ is K-soluble, and the n-covering attached to `ξ_Φ` is `(C_Φ, π_Φ)` of §3.1.

For the proof, the twist of `[E → ℙ^{n−1}]` by `ξ ∈ ker Ob_n` is a genus-one normal curve
`C ⊂ ℙ^{n−1}` (a double cover of `ℙ¹` for n = 2), hence `C_Φ` for some Φ by §1.2; rescaling by `𝒢_n`
fixes `(c₄, c₆)` because `(C, ω_Φ)` is pinned by the torsor structure. Two models with the same
class give diagrams isomorphic as twists, by a linear map of `ℙ^{n−1}` (of `ℙ(1, 1, 2)` for n = 2)
that lifts to some g with `gΦ = Φ'` (§1.2); `γ_g` respects the torsor structures, which are pinned by
`ω_Φ` and `ω_{Φ'}`, so `γ_g^*ω_Φ = ω_{Φ'}` and the transformation law of §1.5 gives `det g = 1`.

*Needs:* §§1.2, 1.5, 2.4, 3.1, 4.1, 4.2.

([Fi5I], Theorem 6.1 and its proof, p. 16, and the remark on `−Φ`, p. 17, for n = 5; [CF],
Theorem 11, p. 7, and §6, Remarks (1)–(2), p. 11, for n = 2; [Fi], Proposition 5.19, p. 22. [Fi5I]
works in characteristic 0 in its §§5–6 and refers the case n = 3 to Fisher's paper on ternary
cubics. The case n = 4, and positive characteristic where a source assumes characteristic 0, are
proved here by the argument above.)

**Checks.**

- n = 2: binary quartics with invariants `I, J` up to `PGL₂(K)` correspond to `ker Ob_2` for
  `E⟨16I, 32J⟩ ≅ E_{I,J}`; the linear-factor form `q_O` gives the class 0.
- n = 3, `E : y² = x³ − x`: the Weierstrass cubic `y²z − x³ + xz²` has `(c₄, c₆) = (48, 0)` and class
  0, with the rational flex `(0 : 1 : 0)`.
- n = 4: `−(Q₁, Q₂) = [−I₂, I₄](Q₁, Q₂)` with `det[−I₂, I₄] = 1`, so `ξ_{−Φ} = ξ_Φ`; a rule
  `ξ_{−Φ} = −ξ_Φ` would force `2ξ_Φ = 0`, false for `ξ_Φ = δ(P)` with `2P ∉ 4E(K)`.

### 4.4 The Weil–Châtelet group and soluble classes

For Φ as in §4.3, `ι(ξ_Φ) = [C_Φ] ∈ WC(E/K)` (§2.4), so `n[C_Φ] = 0`, and `[C_Φ] = 0` iff
`C_Φ(K) ≠ ∅`. A torsor class `c ∈ WC(E/K)` is represented by a model of degree n (n ≤ 5) iff C has a
K-rational divisor of degree n, iff c lifts to `ker Ob_n`. The soluble and everywhere locally
soluble classes are described in §4.5.

*Needs:* §§2.4, 4.1–4.3; HeightsRationalPointsAndObstructions §3.17; SchemeAndStackFoundations §3.6
(period and index).

([CFONSS1], Remark 1.10, p. 8; [CFONSS2], §2.)

**Checks.**

- n = 2: `2[C_g] = 0` for every binary quartic g; Lind–Reichardt (§2.6) gives a nonzero element of
  `Ш[2]` represented by a locally soluble quartic.
- Over a number field, every class in `Ш(E/K)[n]` lifts to `Sel_n(E/K) ⊂ ker Ob_n` (§4.2), so it is
  represented by a model of degree n (n ≤ 5).

### 4.5 Soluble and locally soluble models

Let `n ∈ {2, …, 5}`, `char K ∤ 6n`, `c₄³ ≠ c₆²` and `E = E⟨c₄, c₆⟩`, and restrict the bijection of
§4.3. Prove:

- If Φ is K-soluble (convention 7) and `Q ∈ C_Φ(K)`, then `ξ_Φ = δ(π_Φ(Q))`; so the proper
  K-equivalence classes of K-soluble models with invariants `(c₄, c₆)` correspond to
  `δ(E(K)) ≅ E(K)/nE(K)`, and the class of Φ corresponds to the coset `π_Φ(C_Φ(K))` of §3.1.
- For a field extension `L/K`, `ξ_{Φ_L}` is the restriction of `ξ_Φ`.
- Over a number field K, call Φ everywhere locally soluble if `Φ_{K_v}` is `K_v`-soluble for every
  place v. Then Φ is everywhere locally soluble iff `ξ_Φ ∈ Sel_n(E/K)`, and since
  `Sel_n(E/K) ⊂ ker Ob_n` (§4.2), the proper K-equivalence classes of everywhere locally soluble
  models with invariants `(c₄, c₆)` correspond to `Sel_n(E/K)`.
- If `char K ≠ 5`, each such class has `(S_Φ/Z_n)(K) ≅ E(K)[n]` (§3.6). The elements of determinant −1 of
  `𝒢_n(K)` act on the classes as `ξ ↦ −ξ` (§4.3).

For the proof, put `P = π_Φ(Q)` and `ψ = [· − Q] : C_Φ → E`, an isomorphism over K. By §3.1,
`π_Φ = τ_P ∘ [n] ∘ ψ`, so the n-covering `(C_Φ, π_Φ)` attached to `ξ_Φ` (§4.3) is isomorphic to
`(E, τ_P ∘ [n])`, which is `δ(P)` (§4.1). Conversely the twist by `δ(P)` is soluble. Base change
holds because the Brauer–Severi diagram and the torsor structure of §2.4 commute with base change.
For the local statement apply the first item over each `K_v` together with base change.

*Needs:* §§2.4, 3.1, 3.6, 4.1–4.3; EllipticCurves Layer 7 (`Sel_n`, Kummer sequence);
SchemeAndStackFoundations §3.6.

([CFONSS1], Remark 1.10, p. 8, and Remark 1.15, pp. 8–9.)

**Checks.**

- n = 2: `2x⁴ − 34y⁴` is everywhere locally soluble and not ℚ-soluble, so its class is a nonzero
  element of `Sel_2(E/ℚ)` outside `δ(E(ℚ))`, for `E = E_{I,J}` with `(I, J) = (−816, 0)` (§2.6).
- The Weierstrass model `π_n(φ)` with `H = n·O` is soluble with class `δ(O) = 0`.
- Over ℝ and n odd, `E(ℝ)/nE(ℝ) = 0`, so every ℝ-soluble model is properly ℝ-equivalent to a
  Weierstrass model.

## Layer 5: families of models and their j-maps

### 5.1 Degree bounds

Let `Φ ∈ X_n(k[t])`. If every coefficient of Φ has degree at most m and `n ≥ 3`, then
`deg c₄ ≤ 4nm/(6 − n)`, `deg c₆ ≤ 6nm/(6 − n)` and `deg Δ ≤ 12nm/(6 − n)` (homogeneity, §1.1). For
binary quartics `g = (a₀, a₁, a₂, a₃, a₄)` (coefficient of `x^{4−i}y^i` is `a_i`) with
`deg a_i ≤ α + βi` (a coefficient may be zero), the isobaric bounds are `deg I ≤ 2α + 4β`,
`deg J ≤ 3α + 6β`, `deg Δ ≤ 6α + 12β`; the coefficient of `x^{4−i}y^i` in `g₄` has degree
`≤ 2α + β(i + 2)` and that of `x^{6−i}y^i` in `g₆` degree `≤ 3α + β(i + 3)`. The top coefficients of
I, J, Δ in degrees `2α + 4β`, `3α + 6β`, `6α + 12β` are I, J, Δ of the binary quartic of top
coefficients `(lc_α(a₀), lc_{α+β}(a₁), …)`, where `lc_m(p)` is the coefficient of `t^m` in p.

For the proof, I, J and Δ are homogeneous of degrees 2, 3, 6 and isobaric of weights 4, 6, 12 (every
monomial `∏ a_{i_r}` has `Σ i_r` equal to the weight); `g₄` and `g₆` are isobaric covariants.

*Needs:* §§1.1, 1.3, 1.7; ArithmeticStatisticsPartI, binary quartic invariants (§0.3); Mathlib
`Polynomial.natDegree_mul_le`.

**Checks.**

- `x⁴ + t x²y² + y⁴` with `(α, β) = (1, 0)`: `I = t² + 12`, `J = −2t³ + 72t`, `Δ = 16(t² − 4)²` (degree
  4 < 6, because the top-coefficient quartic `x²y²` has `Δ = 0`).
- `x³y + t x²y² − y⁴`: `I = t²`, `J = 27 − 2t³`, `Δ = 4t³ − 27`.
- The weight of J is 6, not 3: `ace` contributes `0 + 2 + 4`.

### 5.2 The generic fibre

For `Φ ∈ X_n(k[t])` with `Δ(Φ) ≠ 0` in `k[t]` and `char k ≠ 2, 3`, the generic fibre `C_η = C_{Φ_η}`
over `k(t)` is a smooth genus-one curve with `jacobian C_η ≅ E_Φ` over `k(t)` (§2.4), whose
j-invariant is `j_Φ := c₄(t)³/Δ(t) ∈ k(t)`. For `t₀ ∈ k` with `Δ(t₀) ≠ 0`, the fibre `C_{Φ(t₀)}` is a
smooth genus-one curve over k with `j = j_Φ(t₀)`. For binary quartics, `j_g := j_{(0,g)} = 256I³/Δ`.

*Needs:* §§0.1, 2.4, 2.6; Mathlib `RatFunc`, `Polynomial.eval`.

**Checks.**

- `x⁴ + t y⁴`: `I = 12t`, `J = 0`, `j_g = 1728` constant.
- `x⁴ + t xy³`: `I = 0`, `j_g = 0` constant.

### 5.3 Degree of a rational function

For `f ∈ k(t)` nonconstant, `deg f` (convention 10) is the degree of the pole divisor of f,
`deg f = Σ_p deg(p)·max(0, −v_p(f)) + max(0, −v_∞(f))`, with p over monic irreducible polynomials and
`v_∞(f) = deg(f.denom) − deg(f.num)` (Mathlib's `RatFunc.intDegree` with sign `−v_∞`); it is
`Height.logHeight₁ f`, and `deg(f ∘ h) = deg f · deg h` for `h ∈ k(t)` nonconstant. These restate
AlgebraicCurves §3.5 and ArithmeticDynamics §0.27b, which own them. Owned here: for any
representation `f = N/D` with `N, D ∈ k[t]`, `D ≠ 0`, `deg f = max(deg N, deg D) − deg gcd(N, D)`; and
`deg(1/f) = deg f`, `deg((af + b)/(cf + d)) = deg f` for `ad − bc ≠ 0`.

For the proof, Mathlib's `RatFunc.num`, `RatFunc.denom` are coprime with monic denominator; dividing
N and D by their gcd gives a scalar multiple of `(num, denom)`. The Möbius invariance is the
composition rule of ArithmeticDynamics §0.27b with `h = (at + b)/(ct + d)`.

*Needs:* AlgebraicCurves §3.5; ArithmeticDynamics §0.27b; Mathlib `RatFunc.num`, `RatFunc.denom`,
`RatFunc.num_div_denom`, `RatFunc.finrank_eq_max_natDegree`, `RatFunc.intDegree`,
`EuclideanDomain.gcd`.

**Checks.**

- `deg(t² + 1) = 2`; `deg(1/(t² + 1)) = 2`; `deg((t − 1)/(t − 1)) = 0`.
- `deg(16(t² + 12)³/(t² − 4)²) = 6`, with poles of order 2 at `t = ±2` and at ∞.

### 5.4 The j-map degree formula

For `Φ ∈ X_n(k[t])` with `Δ ≠ 0` and `char k ≠ 2, 3`:

`deg j_Φ = max(3 deg c₄, deg Δ) − deg gcd(c₄³, Δ)`,

and `gcd(c₄³, Δ) = gcd(c₄³, c₆²)` up to a unit, since `c₄³ − c₆² = 1728Δ`. For binary quartics this
reads `deg j_g = max(3 deg I, deg Δ) − deg gcd(I³, Δ)`, with `gcd(I³, Δ) = gcd(I³, J²)`. If
`deg a_i ≤ α + βi` (§5.1) then `deg j_g = 6α + 12β − Σ_p deg(p)·min(3v_p(I), v_p(Δ))`, the sum over
the closed points p of `ℙ¹_k` with the orders at ∞ taken in weights `2α + 4β` and `6α + 12β`. `j_Φ` is
constant iff `c₄³` and Δ are proportional, in particular when `c₄ = 0` (`j = 0`) or `c₆ = 0`
(`j = 1728`).

For the proof, §5.3 with `N = c₄³`, `D = Δ`; for the homogeneous form, view I and Δ as binary forms in
`(t, s)` of degrees `2α + 4β` and `6α + 12β`, so `j_g` is a ratio of forms of equal degree.

*Needs:* §§5.1–5.3.

([Mi], Lecture III; [Si], III.1.)

**Checks.**

- `x³y − t xy³ − t y⁴`: `I = 3t`, `J = 27t`, `Δ = t²(4t − 27)`, `gcd(I³, Δ) = t²`, and
  `j_g = 6912t/(4t − 27)` has degree 1, not `max(3, 3) = 3`.
- `x³y + t x²y² − y⁴`: `j_g = 256t⁶/(4t³ − 27)`, degree 6 = `6α + 12β` with `(α, β) = (1, 0)`.
- `x⁴ + t x²y² + y⁴`: degree 6 although `deg Δ = 4`: the missing two poles are at ∞.

### 5.5 Certificates

Let k be a field, `N, D ∈ k[t]` with `D ≠ 0`. If `G, N₁, D₁, A, B ∈ k[t]` satisfy `N = GN₁`, `D = GD₁`
and `AN₁ + BD₁ = 1`, then `deg(N/D) = max(deg N₁, deg D₁)`.

*Needs:* §5.3; Mathlib `IsCoprime`, `Polynomial.natDegree`.

**Checks.**

- Over `𝔽₁₀₁`, `N = t⁶`, `D = 4t³ − 27`: `G = 1`, and a Bézout pair `(A, B)` with `deg A ≤ 2`,
  `deg B ≤ 5` certifies `deg(N/D) = 6`.
- With `N = 3t`, `D = t²(4t − 27)` the certificate requires `G = t`; `G = 1` admits no `(A, B)`.

### 5.6 Specialization

Let R be an integral domain with fraction field F, `φ : R → k` a ring homomorphism to a field, and
`f = N/D ∈ F(t)` with `N, D ∈ R[t]`. If `φ(D) ≠ 0` and f has a representation `f = N₀/D₀` with
`N₀, D₀ ∈ R[t]`, `max(deg N₀, deg D₀) = deg f` and `φ(D₀) ≠ 0`, then `deg(φ(N)/φ(D)) ≤ deg f`. For a
family of models over `R[t]` this gives `deg j_{φ(Φ)} ≤ deg j_Φ` whenever `φ(Δ(Φ)) ≠ 0` and φ does not
kill the denominator of a reduced representation of `j_Φ`; combined with §5.4 and §5.5 at the
specialization, one computation over a finite field can determine `deg j_Φ` exactly.

For the proof, `ND₀ = N₀D` in `R[t]`; applying φ gives `φ(N)/φ(D) = φ(N₀)/φ(D₀)`, and
`deg φ(P) ≤ deg P`. Reduced representations over F are scaled into `R[t]` by a common denominator.

*Needs:* §§5.3–5.5; Mathlib `Polynomial.map`, `Polynomial.natDegree_map_le`, `IsFractionRing`.

**Checks.**

- `R = ℤ`, `φ : ℤ → 𝔽₁₀₁`, `g = x³y + t x²y² − y⁴`: the specialized degree 6 bounds the degree over ℚ
  from below; it is also 6.
- `R = ℚ[s]`, `g = x³y + s x²y² − t y⁴`: `j_g = 256s⁶/(t(4s³ − 27t))` has degree 2 over `ℚ(s)`; under
  `s ↦ 0` it becomes 0, of degree 0. Degrees drop under specialization, never rise.

## Layer 6: the Jacobian fibration of a family of models

Weierstrass data on `ℙ¹` with fundamental line bundle `O(d)`, the Weierstrass model, the
correspondence with Jacobian elliptic surfaces, `χ(O_S) = d`, the discriminant count and the bound
`deg j ≤ 12d` are EllipticSurfacesAndUniruledness §§3.1–3.6. This layer computes those data for the
Jacobian of a family of models and identifies the resulting surface with the Jacobian fibration of
the genus-one fibration of the family.

### 6.1 Minimal Weierstrass data of a short curve over `k(t)`

Let `char k ≠ 2, 3` and E an elliptic curve `Y² = X³ + AX + B` over `k(t)`. There are polynomials
`A₀, B₀ ∈ k[t]` and `u ∈ k(t)^×` with `(A₀, B₀) = (u⁴A, u⁶B)` such that `(A₀, B₀)`, read with weight
`d(E) := max(⌈deg A₀/4⌉, ⌈deg B₀/6⌉)`, are minimal Weierstrass data on `ℙ¹` in the sense of
EllipticSurfacesAndUniruledness Convention 9: for every monic irreducible p, not (`p⁴ ∣ A₀` and
`p⁶ ∣ B₀`), and at `s = 1/t`, not (`s⁴ ∣ s^{4d}A₀(1/s)` and `s⁶ ∣ s^{6d}B₀(1/s)`). The pair is unique
up to `(A₀, B₀) ↦ (λ⁴A₀, λ⁶B₀)` with `λ ∈ k^×`, and `d(E)` depends only on the `k(t)`-isomorphism
class of E. Minimality at p agrees with Mathlib's `WeierstrassCurve.IsMinimal` over the localization
of `k[t]` at p, and at infinity with `IsMinimal` over the localization of `k[s]` at `(s)` applied to
the reflected chart.

The procedure: clear denominators by `u = c ∈ k[t]`, then for each monic irreducible p with
`p⁴ ∣ A₀` and `p⁶ ∣ B₀` replace `(A₀, B₀)` by `(A₀/p⁴, B₀/p⁶)`; this terminates because
`deg(4A₀³ + 27B₀²)` drops by `12 deg p`. Then d is the least weight containing `(A₀, B₀)`, and
minimality at infinity holds because a non-minimal chart at infinity would allow the weight `d − 1`.

*Needs:* EllipticSurfacesAndUniruledness §3.2 and Convention 9; Mathlib `WeierstrassCurve.IsMinimal`,
`Localization.AtPrime`, `Polynomial.reflect`; Tau Ceti `WeierstrassCurve.exists_smul_eq_minimal`;
§0.3.

([Mi], Lecture III; [Si], VII.1.)

**Checks.**

- `(A, B) = (t⁴, t⁶)` minimalizes to `(1, 1)` with `d = 0`.
- `(A, B) = (1, 1)` read with weight 1 is not minimal at infinity: `s⁴ ∣ s⁴` and `s⁶ ∣ s⁶`.
- `(A, B) = (−81t, −729t)` has `d = 1` and is minimal at 0 and at infinity (`v_∞(A) = 3 < 4`).

### 6.2 The index of a family

For `Φ ∈ X_n(k[t])` with `Δ(Φ) ≠ 0`, `char k ≠ 2, 3`, define `d(Φ) := d(E_Φ)` (§6.1 with
`(A, B) = (−27c₄, −54c₆)`). Prove:

- If every coefficient of Φ has degree at most m and `n ≥ 3`, then `d(Φ) ≤ ⌈nm/(6 − n)⌉`. For
  binary quartics with `deg a_i ≤ α + βi`, the data `(−27I, −27J)` of `E_{I,J} ≅ E_{(0,g)}` have
  weight at most `⌈(α + 2β)/2⌉` in the sense of `HasWeightAtMost`, so `d(g) ≤ ⌈(α + 2β)/2⌉`.
- `d(Φ)` and `deg j_Φ` are invariant under `𝒢_n(k(t))`-equivalence and under Möbius changes of t.
- With `D₀ = −16(4A₀³ + 27B₀²)` for the minimal data, `Σ_p deg(p)v_p(D₀) + (12d − deg D₀) = 12d`, and
  the zeros of `D₀` on `ℙ¹` are the points where the minimal Weierstrass fibre is singular.

For the proof, §5.1 bounds the degrees, minimalization only lowers the weight, and §0.3 shows that
equivalent models have isomorphic Jacobians over `k(t)`.

*Needs:* §§0.3, 1.1, 2.4, 5.1, 5.2, 6.1; EllipticSurfacesAndUniruledness §3.2.

**Checks.**

- `x⁴ + t x²y² + y⁴`: data `(−27(t² + 12), −27(−2t³ + 72t))` of weight 1, minimal;
  `D₀ = c(t − 2)²(t + 2)²` with `v_∞ = 8`, and `2 + 2 + 8 = 12`.
- `x³y − t xy³ − t y⁴`: data `(−81t, −729t)`, `d = 1`, `D₀ = ct²(4t − 27)`, `v_∞ = 9`; `2 + 1 + 9 = 12`.
- `x⁴ + t⁴y⁴`: `(A, B) = (−324t⁴, 0)` minimalizes at t to `(−324, 0)`, so `d = 0` and the family is
  isotrivial with constant Jacobian `E_{12,0}`.

### 6.3 The Jacobian fibration and its j-map

For `Φ ∈ X_n(k[t])` with `Δ(Φ) ≠ 0`, k algebraically closed of characteristic not 2 or 3, let
`f : X_Φ → ℙ¹_k` be the relatively minimal regular proper model of the generic fibre `C_η` (a
genus-one fibration, NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.17). Then:

- The Jacobian fibration of `X_Φ` (NeronModelsAndSemistableAbelianVarietiesPartII §4.17) is the
  Jacobian elliptic surface attached by EllipticSurfacesAndUniruledness §3.3 to the minimal data of
  §6.2, because its generic fibre is `jacobian C_η ≅ E_Φ` (§5.2).
- Its fundamental line bundle has degree `d(Φ)`, so `χ(O_{X_Φ}) = d(Φ)` (EllipticSurfacesAndUniruledness
  §§3.4, 3.7).
- The functional j-invariant of `X_Φ` (EllipticSurfacesAndUniruledness Convention 10) is `j_Φ` of
  §5.2, and its degree `ratFuncMapDegree j_Φ` is computed by §5.4 and certified by §§5.5–5.6.

*Needs:* §§2.4, 5.2, 5.4–5.6, 6.1, 6.2; NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.17;
EllipticSurfacesAndUniruledness Convention 10 and §§3.3, 3.4, 3.7.

([Mi], Lectures II–III.)

**Checks.**

- `x⁴ + t y⁴`: data `(−324t, 0)` of weight 1, `D₀ = ct³` with `v_∞ = 9`, fibres of types III and III*,
  `χ(O_{X_g}) = 1`, `j_g = 1728` constant.
- A model with constant coefficients has `d = 0` and `X_Φ ≅ C_Φ × ℙ¹`.
- `x³y + t x²y² − y⁴`: `d = 1`, three `I₁` fibres and an `I₃*` fibre at infinity,
  `deg j_g = 6 ≤ 12d`.

### Worked examples

The following binary-quartic families are acceptance tests; each entry is computed by the stated
layers.

| g over `k[t]` | `I` | `J` | `Δ` | `j_g` | `deg j_g` | d | fibres |
|---|---|---|---|---|---|---|---|
| `x⁴ + t x²y² + y⁴` | `t² + 12` | `−2t³ + 72t` | `16(t² − 4)²` | `16(t² + 12)³/(t² − 4)²` | 6 | 1 | `I₂, I₂, I₂*` |
| `x³y + t x²y² − y⁴` | `t²` | `27 − 2t³` | `4t³ − 27` | `256t⁶/(4t³ − 27)` | 6 | 1 | `3I₁, I₃*` |
| `x³y − t xy³ − t y⁴` | `3t` | `27t` | `t²(4t − 27)` | `6912t/(4t − 27)` | 1 | 1 | `II, I₁, III*` |
| `x⁴ + t y⁴` | `12t` | `0` | `256t³` | `1728` | 0 | 1 | `III, III*` |

Over `𝔽₁₀₁` the second family has `deg j = 6` by the certificate of §5.5, and §5.6 transfers this to a
lower bound over ℚ, matched by §5.4's upper bound `6α + 12β = 6`.

## Layer 7: minimisation and reduction

Throughout §§7.1–7.2, K is a field with a normalized discrete valuation `v`, valuation ring `O_K`,
uniformizer π and perfect residue field k; `K^sh` is the strict henselization.

### 7.1 Integral models and their level

A model `Φ ∈ X_n(K)` is integral if its coefficients lie in `O_K`. For non-singular Φ with
Jacobian E of minimal discriminant `Δ_E` (EllipticCurves Layer 4), `v(Δ(Φ)) = v(Δ_E) + 12ℓ(Φ)` for
an integer `ℓ(Φ)`, the level; it is `v(u)` for a `[u; r, s, t] ∈ 𝒢_1(K)` minimising the Weierstrass
equation `W_a(Φ)` of §2.5. Prove:

- If `char k ≠ 2, 3`, `ℓ(Φ) = min(⌊v(c₄(Φ))/4⌋, ⌊v(c₆(Φ))/6⌋)`.
- The level of an integral model is non-negative, and `ℓ(gΦ) = ℓ(Φ) + v(det g)`.
- An integral model is minimal if its level is least among integral models K-equivalent to it; the
  minimal level of Φ is that least value.

*Needs:* §§1.3, 2.5; EllipticCurves Layer 4 (minimal models over a DVR); Mathlib
`WeierstrassCurve.IsMinimal`; Tau Ceti `WeierstrassCurve.exists_smul_eq_minimal`.

([CFS], Definition 3.1, Lemma 3.2, p. 9, Definition 3.3, p. 10; [Fi5m], §2, p. 3.)

**Checks.**

- A Weierstrass model `π_n(φ)` of a minimal φ has level 0.
- Multiplying a binary quartic by `π²` raises the level by 1 (`[π, 0, 1]` has `det = π`).

### 7.2 The minimisation theorems

For `n ∈ {2, …, 5}` and non-singular `Φ ∈ X_n(K)`:

- (Minimisation.) If `C_Φ(K) ≠ ∅`, Φ is K-equivalent to an integral model of level 0.
- (Strong minimisation.) If `C_Φ(K^sh) ≠ ∅`, Φ has minimal level 0.
- (Converse.) If `C_Φ(K^sh) = ∅`, the minimal level is at least 1, and equal to 1 if `char k ∤ n`.
- The minimal level is unchanged by unramified extensions ([CFS], Theorem 3.6, p. 11, for n ≤ 4;
  [Fi5m], §2, p. 3, and §7, p. 19, for n = 5).
- Critical models ([CFS], Definition 5.1, p. 31; [Fi5m], Definition 7.2, p. 17) are minimal and
  insoluble over `K^sh`. Let Φ be an integral minimal model with `C_Φ(K^sh) = ∅`. For n = 2, 3, Φ is
  `O_K`-equivalent to a critical model; for n = 4 it is K-equivalent to a critical model or to an
  integral model whose doubling `(pf(xQ₁ + zQ₂), rdet(xQ₁ + zQ₂)) ∈ X_2(O_K)` (§2.5) is critical
  ([CFS], Proposition 5.6, p. 34); for n = 5, Φ is `O_{K^sh}`-equivalent to a critical model over
  `K^sh` ([Fi5m], Theorem 7.7, p. 19).

For the proof of minimisation, a K-point makes `(C_Φ, H)` the pair `(E, [D])` for a K-rational divisor
D on the minimal model of E; an integral model of level 0 is built for `D = n·O` by the explicit models
of §1.4, and every other class of degree n is reached from the model of `(n−1)·O` (n = 3, 4, 5) or of
`3·O` (n = 2) by one unprojection or projection of §1.6, which keeps integrality and the discriminant.
The algorithmic proofs reduce the level by explicit substitutions determined by the singular locus of
the reduction.

*Needs:* §§1.4, 1.6, 7.1; RelativeJacobiansAndIntegralCurveModels Layers 0 and 3 (integral models and
Néron comparison, for the strict henselization); EllipticCurves Layer 4.

([CFS], Theorems 3.4 and 3.5, p. 10, Theorem 3.6, p. 11, Theorem 3.8, p. 12, Theorems 4.2, p. 18,
4.3, p. 19, and 4.13, p. 26, Definition 5.1, p. 31, Lemmas 5.2–5.4, pp. 32–33, Proposition 5.6,
p. 34; [Fi5m], Theorem 2.1, p. 3, Theorem 3.1, p. 5, Theorem 7.1 and Definition 7.2, p. 17,
Theorem 7.7, p. 19.)

**Checks.**

- Over `ℚ₂`, CFS's critical models `y² = 2x⁴ + 24x²z² + 8z⁴` and its companions have level 2: the
  hypothesis `char k ∤ n` in the converse cannot be dropped ([CFS], Example 5.5, p. 34).
- `2x⁴ − 34y⁴` over `ℚ₂` is soluble (it is locally soluble everywhere), so it is equivalent to an
  integral model of level 0.

### 7.3 Global minimisation

Let K be a number field of class number one and `n ∈ {2, 3, 4}`. If Φ is non-singular and `C_Φ` is
locally soluble at all finite places, then Φ is K-equivalent to an integral model with
`Δ(Φ) = Δ_E` up to a unit, `Δ_E` the discriminant of a global minimal Weierstrass equation for
`E = jacobian C_Φ`. In particular every element of `Sel_n(E/ℚ)` for `n ≤ 4` is represented by an
integral model of discriminant `Δ_min(E)`. The same holds for n = 5 by §7.2 and the same local to
global argument.

For the proof, apply §7.2 at each finite place where Φ is not already minimal, using that for a
prime `𝔭 = πO_K` and subspaces `U, V ⊂ k^n` of equal dimension there is `M ∈ SL_n(O_K)` reducing to
a map carrying U to V, so the local substitutions are realized by global ones.

*Needs:* §7.2; Mathlib `NumberField.classNumber`, `NumberField.classNumber_eq_one_iff` (class number
one means that the ring of integers is a principal ideal domain); EllipticCurves Layer 4.5b (global
minimal models).

([CFS], Theorem 1.1, p. 2, Theorem 4.17, p. 30; [Fi5m], Introduction, p. 1.)

**Checks.**

- For 571a1 every element of `Sel_2(E/ℚ)` (of order 4, with `E(ℚ) = 0`) has an integral model
  `(P, Q)` with `Δ(P, Q) = Δ_min(E)`; for `P = 0` this means `2⁴Δ(g) = Δ_min(E)`, so models with
  `P ≠ 0` are needed whenever `2⁴ ∤ Δ_min(E)`.
- An integral binary quartic model `(0, g)` with `(I(g), J(g)) = (2⁴I, 2⁶J)` has level 1 at 2 when E
  is minimal; §7.3 improves it to level 0.

### 7.4 Reduction

For `n ≥ 2`, there is a unique `SL_n(ℂ)`-covariant map `φ_ℂ` from genus-one normal curves
`C → ℙ^{n−1}` over ℂ (double covers of `ℙ¹` for n = 2) to positive definite Hermitian forms up to
`ℝ_{>0}`, compatible with complex conjugation; it is
`Σ_{T ∈ E[n]} |det M_T|^{−2/n} M_T^* M_T` for matrices `M_T ∈ GL_n(ℂ)` describing translation by
`T ∈ E[n]`. A real genus-one normal curve is Minkowski (LLL) reduced if `φ_ℝ(C)` is the Gram matrix of
a Minkowski (LLL) reduced lattice. For n = 2 and `Δ(F) > 0`, `φ_ℝ` is given by the roots of the
resolvent cubic; for n = 4 by the roots of `F_Q`; for n = 5 by the real syzygetic quintuples.

*Needs:* §§1.2, 3.2; Mathlib `Matrix.PosDef`; GeometryOfNumbersAndQuadraticArithmetic §5.1
(LLL-reduced families); IntegralLattices Layer 2, item 2G (Minkowski-reduced bases, whose defining
condition is read here with the norm of a positive definite real Gram matrix).

([CFS], Theorem 6.1, p. 40, Corollary 6.3 and Definition 6.4, p. 41, Proposition 6.7, p. 43,
Lemma 6.8, p. 46; [Fi5m], Theorem 8.1, p. 24, Proposition 8.2, p. 25.)

**Checks.**

- Reduction does not change the invariants: it uses `SL_n(ℤ)` substitutions only.
- The covariant is defined by an average over `E[n]`, so it needs no choice of a point of `C(ℂ)`.

## Scope and ownership

Owned here:

- Genus-one models of degrees 1 to 5 over a commutative ring, their groups `𝒢_n` and determinant
  characters, their curves, the Jacobian criterion, the presentation of every pair `(C, D)` with
  `deg D ≤ 5`, and the comparisons between degrees.
- The invariants `c₄`, `c₆`, Δ in degrees 4 and 5 (and the general degree-n statements of which the
  binary-quartic and ternary-cubic invariants of ArithmeticStatistics are instances), the ring of
  invariants in all characteristics, the `a`-invariants, Weierstrass models and the invariant
  differential with its transformation law.
- Geometric invariants of a curve with a differential, the twisting lemma, and the Jacobian theorem
  for models in all characteristics, with Weil's formula for binary quartics and the plane-cubic and
  quadric-intersection forms as corollaries; the Jacobian of a genus-one normal curve of every
  degree `n ≥ 3` in characteristic 0 by Fisher's alternating matrix Ω and its invariants, with the
  comparison to models in degrees 3 to 5 (§2.7).
- The Cremona–Fisher covariants `g₄`, `g₆` of a binary quartic with their syzygy (§1.7), ternary
  cubic invariants and the projection of a plane cubic from a rational point (§§1.3, 1.6).
- Covariants, contravariants and Hesse pencils of genus-one models; the n-covering map of a model
  and its covariant formula; the explicit 2-covering of a binary quartic and the coset of its
  rational points.
- Stabilizer group schemes of models of degrees 2 to 5 and their identification with `E[n]`
  modulo `Z_n` (§3.6).
- The interpretations of `H¹(K, E[n])` (torsor divisor class pairs, n-coverings, Brauer–Severi
  diagrams), the obstruction map `Ob_n`, and the bijection between models with fixed invariants and
  `ker Ob_n`, with the map to `WC(E/K)[n]`; the soluble classes `E(K)/nE(K)` and, over number
  fields, the everywhere locally soluble classes `Sel_n(E/K)` (§4.5).
- Degrees of j-maps of families of models, the gcd formula for `ratFuncMapDegree`, certificates and
  specialization; minimalization of short curves over `k(t)` and the index of a family; the
  identification of the Jacobian fibration of a family.
- Levels, minimisation (local, strong, converse, global over class number one) and reduction of
  genus-one models.

Not owned here, with owners:

- Binary quartic coefficients, invariants, discriminant, twisted action and heights:
  ArithmeticStatisticsPartI §0.3.
- Integral orbit counting, the cubic invariant of a binary quartic, `PGL₂`-orbit classification by
  the cubic invariant, integral representatives in the ArithmeticStatistics scaling and the
  ternary-pair embedding: ArithmeticStatisticsPartII, which consumes conventions 2 and 9 and
  §§1.1, 1.3–1.4, 1.6–1.7, 2.6, 3.1, 3.4–3.6, 4.3, 4.5 and 7.1–7.3 of this roadmap.
- The correspondence between marked genus-one torsors and `H¹(K, E)`, and vanishing exactly when
  there is a rational point: HeightsRationalPointsAndObstructions §3.17.
- Pole-divisor degree and `[k(t) : k(f)]`: AlgebraicCurves §3.5; `Height.logHeight₁` on `RatFunc k`
  and its multiplicativity: ArithmeticDynamics §0.27b.
- The general double-cover model: HyperellipticCurves Layer 0.
- Picard schemes, `jacobian X`, Picard torsors and the Picard–Brauer obstruction over a field:
  SchemeAndStackFoundations §§3.6–3.7 and JacobianChallenge Layer D; relative Picard schemes and
  relative Jacobians over a base: JacobianChallengePartII Layers 0–1.
- Elliptic curves, isogenies, twists, the Kummer sequence, `Sel_n`, `Ш` and `WC(E/K)` as cohomology,
  minimal models over a DVR and global minimal models, Tate's algorithm: EllipticCurves Layers 0.5–7
  and Mathlib. The Brauer group and its local-global principle: ClassFieldTheory Layers 5 and 10.
- Genus-one fibrations, minimal regular models, Kodaira fibres: NeronModelsAndSemistableAbelianVarietiesPartII
  Layers 2 and 4; integral models of curves: RelativeJacobiansAndIntegralCurveModels.
- Weierstrass data on curves of every weight, Jacobian elliptic surfaces, `p_g`, `q`, `χ(O_S) = d`,
  the discriminant count, the functional j-invariant with `deg j ≤ 12χ`, and uniruledness:
  EllipticSurfacesAndUniruledness Layers 0 and 2–4.


## Exact supplier contracts

### From Mathlib

`WeierstrassCurve` with `c₄`, `c₆`, `Δ`, `j`, `IsElliptic`, `IsShortNF`, `VariableChange`,
`variableChange_c₄`, `variableChange_c₆`, `variableChange_j`, `IsMinimal`;
`WeierstrassCurve.Affine.Point`, `slope`, `addX`, `addY`; `RatFunc`, `RatFunc.num`, `RatFunc.denom`,
`RatFunc.num_div_denom`, `RatFunc.intDegree`, `RatFunc.finrank_eq_max_natDegree`; `Polynomial.reflect`,
`Polynomial.natDegree_map_le`, `Polynomial.natDegree_mul_le`, `EuclideanDomain.gcd`, `IsCoprime`;
`MvPolynomial`, `Ideal.span`, `IsPrincipalIdealRing`, `UniqueFactorizationMonoid`;
`Matrix.GeneralLinearGroup`, `Matrix.SpecialLinearGroup`, `Matrix.ProjGenLinGroup`, `Matrix.det`,
`Matrix.PosDef`;
`KaehlerDifferential`; `Localization.AtPrime`, `IsFractionRing`; `NumberField.classNumber`,
`NumberField.classNumber_eq_one_iff`.

### From Tau Ceti

From `TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass`: `WeierstrassCurve.shortCurve`,
`WeierstrassCurve.smul_shortCurve`, `WeierstrassCurve.ofCInvariants`. From the
`TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.*` modules: `WeierstrassCurve.projModel`,
`WeierstrassCurve.projModelPoint`, `WeierstrassCurve.toEllipticCurveGeom`,
`WeierstrassCurve.pointAddEquivPicZero`, `WeierstrassCurve.toAbelianVariety`,
`TauCeti.AlgebraicGeometry.EllipticCurveGeom.torsion` (the group scheme `E[n] = ker [n]`, with its
points and base change; it asserts no finiteness). From the
`TauCeti.AlgebraicGeometry.EllipticCurve.Affine.*` modules:
`WeierstrassCurve.Affine.invariantDifferential`,
`WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`. From the
`TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.*` modules:
`TauCeti.Isogeny.pullbackDifferential_mulByIntIsogeny_invariantDifferential`. From
`TauCeti.AlgebraicGeometry.EllipticCurve.QuadraticTwist.Basic`: `WeierstrassCurve.quadraticTwistOf`.
From `TauCeti.AlgebraicGeometry.EllipticCurve.MinimalModel.Basic`:
`WeierstrassCurve.exists_smul_eq_minimal`. From `TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.GenusOne`:
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.degreeOneEquivPicZero`. From the function-field library:
`TauCeti.genus_eq_of_sq_eq`, `TauCeti.genus_eq_of_isHomogeneous`.

### From ArithmeticStatisticsPartI

Binary quartic form, binary quartic invariants, relative invariance of i and j, quartic
discriminant is the polynomial discriminant, and the twisted action `BinaryQuartic.twistedSMul`
with its scalar triviality and composition law (all §0.3), with their normalizations: descending
x-degree, row-vector substitution, `27Δ = 4I³ − J²` integrally.

### From AbelianSchemesAndArithmeticModuli

§A0.1: the field adapter reading an abelian variety over K as an abelian scheme over `Spec K`.
§A3.2: for an abelian scheme A and `n ≠ 0`, `A[n] = ker [n]` is finite locally free of rank
`n^{2g}`, finite étale where n is invertible, and its formation commutes with base change; used for
an elliptic curve over a field in which n is invertible. §A3.6: the theta group `G(L)` of a line bundle on an abelian scheme, the central extension
`1 → G_m → G(L) → K(L) → 1` and its formation under base change; used over a field for an elliptic
curve and `L` of degree n, where `K(L) = E[n]`.

### From HyperellipticCurves

§§0.2–0.4 and 0.6 at genus one: `Model K 1`, its weighted-projective scheme, discriminant convention
(`Δ = 2⁻⁸disc₄(4f)` at `h = 0`, which is `2⁴Δ(g)`), smoothness criterion, function field and the
involution.

### From SchemeAndStackFoundations, JacobianChallenge and JacobianChallengePartII

SchemeAndStackFoundations §0.11 (`field_extension_descent`), §3.2 (genus-one curves), §3.3
(Riemann–Roch on curves), §3.6 (`jacobian`, `picardComponent_zero`, `picardComponent_torsor`,
`picardSheafPoints` and the Picard–Brauer obstruction, period and index); JacobianChallenge Layers B
and D; JacobianChallengePartII §0.3 (relative curve Picard scheme), §§1.2–1.3 (relative Jacobian and
its base change).

### From EllipticCurves

Layer 0.5 (translations, Galois actions and descent), Layer 2 (`E[N]` as a group of points), Layer 4
(minimal models over a DVR), Layer 4.5b
(global equations and global minimal models), Layer 5 (twists and `Aut(E, O)`), Layer 7 (the Kummer
sequence, `Sel_n`, `Ш` and `WC(E/K)`).

### From ClassFieldTheory

Layer 5 (`Br`), Layer 10 (`brLocalization_injective`: `Br(K) → ⊕_v Br(K_v)` is injective).

### From NeronModelsAndSemistableAbelianVarietiesPartII and RelativeJacobiansAndIntegralCurveModels

NeronModelsAndSemistableAbelianVarietiesPartII §2.1 (genus-one fibration) and §4.17 (global regular
minimal Jacobian fibration); RelativeJacobiansAndIntegralCurveModels Layers 0 and 3 (models over a
Dedekind base and the Néron comparison).

### From EllipticSurfacesAndUniruledness

Convention 9 (Weierstrass data, weights and minimality), Convention 10 (`ratFuncMapDegree` and the
functional j-invariant), §3.2 (Weierstrass data on `ℙ¹` with `HasWeightAtMost`, reduction to short
form), §3.3 (minimal data and Jacobian elliptic surfaces), §3.4 (`χ(O_S) = d`) and §3.7
(`χ(O_X) = χ(O_J)` and equality of functional j-invariants for a fibration without a section).

### From AlgebraicCurves, ArithmeticDynamics, GeometryOfNumbersAndQuadraticArithmetic and IntegralLattices

AlgebraicCurves §3.5 (degree of the pole divisor), §§9.1–9.3 (differentials and their divisors),
§§10.1–10.3 (elliptic function fields) and §10.5 (smooth plane curves). ArithmeticDynamics §0.27b:
`Height.logHeight₁ f = max(deg f.num, deg f.denom)` on `RatFunc k` and `h(f ∘ u) = h(f)·h(u)`.
GeometryOfNumbersAndQuadraticArithmetic §5.1 (LLL-reduced families of a real lattice). IntegralLattices
Layer 2, item 2G (Minkowski-reduced bases; their defining condition is used for real Gram matrices).

### From HeightsRationalPointsAndObstructions

§3.17: `genusOne_torsor_equiv_weilChatelet`, the correspondence between genus-one curves marked by
`Pic⁰ ≅ E` and `H¹(K, E)`, with class zero iff the curve has a K-point.

## References

[Fi] Tom Fisher. [The invariants of a genus one curve](https://arxiv.org/abs/math/0610318).
arXiv:math/0610318v1 (10 October 2006); Proceedings of the London Mathematical Society (3) 97 (2008),
753–782. Locators use the arXiv v1 pagination: §2 (Definition 2.1, Lemma 2.2, Proposition 2.3,
Lemmas 2.4–2.5), pp. 3–5; §3, pp. 6–7; §4 (Lemma 4.3, p. 8; Theorem 4.4 and Proposition 4.6, p. 9;
Proposition 4.7, p. 10; Definition 4.12 and Proposition 4.13, p. 12; Lemma 4.15 and Remark 4.16,
p. 13); §5 (Proposition 5.10, p. 18; Definition 5.15 and Lemmas 5.16, 5.18, pp. 20–21; §5.4 with
Proposition 5.19, pp. 21–22; Lemmas 5.20–5.21 and Proposition 5.23, p. 24); §6, pp. 25–26; §7, pp. 26–28;
Algorithm 8.5, p. 30; §10 (Lemma 10.1, p. 34; Theorem 10.2, p. 35; Remark 10.3, p. 36).

[CFS] J. E. Cremona, T. A. Fisher and M. Stoll. [Minimisation and reduction of 2-, 3- and 4-coverings
of elliptic curves](https://arxiv.org/abs/0908.1741). arXiv:0908.1741v1 (12 August 2009); Algebra &
Number Theory 4 (2010), 763–820. Locators use the arXiv v1 pagination: Theorem 1.1, p. 2;
Definitions 2.1–2.4, pp. 4–5; Theorem 2.8, p. 6; Lemma 2.9, p. 7; Theorem 2.10, p. 8; Definition 3.1
and Lemma 3.2, p. 9; Definition 3.3 and Theorems 3.4–3.5, p. 10; Theorem 3.6, p. 11; Theorem 3.8,
p. 12; Lemmas 3.11–3.12, pp. 13–14; Lemmas 3.14–3.15, pp. 15–16; Theorem 4.2, p. 18; Theorem 4.3,
p. 19; Lemma 4.6, p. 21; Theorem 4.13, p. 26; Theorem 4.17, p. 30; Definition 5.1, p. 31; Lemmas
5.2–5.4, pp. 32–33; Example 5.5 and Proposition 5.6, p. 34; Theorem 6.1, p. 40; Corollary 6.3 and
Definition 6.4, p. 41; Proposition 6.7, p. 43; Lemma 6.8, p. 46.

[Fi5I] Tom Fisher. [Invariant theory for the elliptic normal quintic, I. Twists of X(5)](https://arxiv.org/abs/1110.3520).
arXiv:1110.3520v1 (16 October 2011); Mathematische Annalen 356 (2013), 589–616. Locators use the
arXiv v1 pagination: Theorem 1.2, p. 2; (6), p. 7; Lemma 5.3, pp. 12–13; Theorem 6.1, p. 16;
Proposition 7.2, p. 23.

[Fi5c] Tom Fisher. [Invariant theory for the elliptic normal quintic, II. The covering map](https://arxiv.org/abs/1303.2550).
arXiv:1303.2550v1 (11 March 2013); Proceedings of the London Mathematical Society (3) 107 (2013),
1079–1109. Locators use the arXiv v1 pagination: §8 (Lemmas 8.1–8.3, p. 17; Lemma 8.5 and
Theorem 8.6, p. 19).

[Fi5m] Tom Fisher. [Minimisation and reduction of 5-coverings of elliptic curves](https://arxiv.org/abs/1112.5131).
arXiv:1112.5131v1 (21 December 2011); Algebra & Number Theory 7 (2013), 1179–1205. Locators use the
arXiv v1 pagination: Introduction, p. 1; §1 (Theorem 1.1 and Lemma 1.2), p. 2; §2 (Theorem 2.1,
p. 3; Lemma 2.3, p. 4); Theorem 3.1, p. 5; Theorem 7.1 and Definition 7.2, p. 17; Theorem 7.7, p. 19;
Theorem 8.1, p. 24; Proposition 8.2, p. 25.

[FiH] Tom Fisher. [The Hessian of a genus one curve](https://arxiv.org/abs/math/0610403).
arXiv:math/0610403v2 (30 November 2010); Proceedings of the London Mathematical Society (3) 104
(2012), 613–648. Locators use the arXiv v2 pagination: Lemma 2.6, p. 3; Theorem 2.7, p. 4;
Definition 6.6, p. 13; Theorem 8.2, p. 18; Theorem 8.5, p. 20.

[FiJ] Tom Fisher. [A formula for the Jacobian of a genus one curve of arbitrary degree](https://arxiv.org/abs/1510.04327).
arXiv:1510.04327v1 (14 October 2015); Algebra & Number Theory 12 (2018), 2123–2150. Locators use the
arXiv v1 pagination: Introduction, p. 3 (characteristic); Theorem 1.1, p. 3; Theorem 1.2,
Corollary 1.3 and the definitions of `c₄`, `c₆`, p. 4; Lemmas 2.1–2.2, p. 5; Corollary 2.3, p. 6;
§3, pp. 6–7; Theorem 4.1 and Propositions 4.2–4.3, pp. 7–8; Corollary 5.4, p. 13; Theorem 7.1,
p. 16; §8, pp. 18–21; Theorem 9.1, p. 21; Propositions 9.2–9.3, p. 22.

[CFONSS1] J. E. Cremona, T. A. Fisher, C. O'Neil, D. Simon and M. Stoll. [Explicit n-descent on
elliptic curves, I. Algebra](https://arxiv.org/abs/math/0606580). arXiv:math/0606580v1 (23 June 2006);
Journal für die reine und angewandte Mathematik 615 (2008), 121–155. Locators use the arXiv v1
pagination: Introduction, p. 4; §1, pp. 5–14 (Lemma 1.8, pp. 7–8; Propositions 1.9 and 1.14 and
Remark 1.10, p. 8; Remark 1.15, pp. 8–9; Proposition 1.19, p. 9); §2 (Lemma 2.1, p. 14; Corollary 2.5 and Remark 2.6, p. 16).

[CFONSS2] J. E. Cremona, T. A. Fisher, C. O'Neil, D. Simon and M. Stoll. [Explicit n-descent on
elliptic curves, II. Geometry](https://arxiv.org/abs/math/0611606). arXiv:math/0611606v1 (20 November
2006); Journal für die reine und angewandte Mathematik 632 (2009), 63–84. §2 (the period-index
obstruction map).

[AKMMMP] S. Y. An, S. Y. Kim, D. C. Marshall, S. H. Marshall, W. G. McCallum and A. R. Perlis.
Jacobians of genus one curves. Journal of Number Theory 90 (2001), 304–315.

[ARVT] M. Artin, F. Rodriguez-Villegas and J. Tate. On the Jacobians of plane cubics. Advances in
Mathematics 198 (2005), 366–382.

[CF] J. E. Cremona and T. A. Fisher. [On the equivalence of binary quartics](https://johncremona.github.io/papers/quartequiv.pdf).
Journal of Symbolic Computation 44 (2009), 673–682. Locators use the page numbers printed on the
authors' preprint at the link: Section 1, p. 2; proof of Lemma 3, p. 3; Lemma 5, p. 5; Theorem 11, p. 7; Theorem 13, p. 10;
§6, Remarks (1)–(2), p. 11.

[We] André Weil. Remarques sur un mémoire d'Hermite. Archiv der Mathematik 5 (1954), 197–202.

[Si] Joseph H. Silverman. *The Arithmetic of Elliptic Curves*, second edition, Graduate Texts in
Mathematics 106, Springer, 2009.

[Mi] Rick Miranda. *The Basic Theory of Elliptic Surfaces*. Dottorato di Ricerca in Matematica, ETS
Editrice, Pisa, 1989.

[BS] Manjul Bhargava and Arul Shankar. [Binary quartic forms having bounded invariants, and the
boundedness of the average rank of elliptic curves](https://arxiv.org/abs/1006.1002v3).
arXiv:1006.1002v3; Annals of Mathematics 181 (2015), 191–242. Locators use the arXiv v3 pagination.

[BH] Manjul Bhargava and Wei Ho. [Coregular spaces and genus one curves](https://arxiv.org/abs/1306.4424).
arXiv:1306.4424v1 (19 June 2013); Cambridge Journal of Mathematics 4 (2016), no. 1,
doi:10.4310/CJM.2016.v4.n1.a1. Locators use the arXiv v1 pagination: §4, p. 24; Theorem 4.1 and
Remarks 4.2–4.3, p. 26; Theorem 4.5, p. 27; Theorem 4.11 and Remark 4.13, p. 30; Theorem 4.14 and
Remark 4.15, p. 31.

[Ca] J. W. S. Cassels. *Lectures on Elliptic Curves*. London Mathematical Society Student Texts 24,
Cambridge University Press, 1991.
