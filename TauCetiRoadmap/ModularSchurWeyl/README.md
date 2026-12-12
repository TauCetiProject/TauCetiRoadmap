# Roadmap: Schur algebras and modular Schur–Weyl duality

**Summary.** Let `R` be a commutative ring and let `d` and `n` be nonnegative integers. The Schur algebra,
the dual of the degree-`n` polynomial coordinates on `d × d` matrices, acts on
`T = (R^d)^(⊗n)`. This action identifies it with the centralizer of place permutations
and commutes with arbitrary change of scalars. Conversely the place permutations span the
full commutant of the Schur algebra over every commutative ring, in every dimension and
tensor degree. The kernel of the place action is the ideal spanned by
the elements of Murphy's signed basis whose shape has first row longer than `d`
(Härterich's lemma). For `d ≥ n` and a field `k`, the multilinear weight space
gives an exact functor `F` from homogeneous polynomial representations of degree `n` to
`k[𝔖_n]`-modules. It takes the costandard module `∇(λ)` to the row Specht module
`S^λ` and the Weyl module `Δ(λ)` to the dual Specht module `S_λ`. In characteristic
`p > 0` it takes the simple `L(λ)` to `D_λ` for
`p`-restricted `λ` and to zero otherwise. The columns of the Schur decomposition
matrix at the restricted weights thus give the lower-labelled symmetric-group decomposition matrix.

ReductiveGroups supplies the polynomial category, its highest weights and its induced
modules. IntegralRepresentationsOfGeneralLinearGroups supplies the integral minor models of
the costandard modules. SymmetricGroupBlocks supplies the Specht modules and their simple
constituents. TypeAHeckeAlgebras supplies Murphy's basis of the group algebra, and
LanglandsParameterStacks the good filtrations used to compute the commutant dimension over fields.

Layer 0 identifies the Schur algebra with the centralizer and proves the reverse commutant
for `d ≥ n`. Layer 1 constructs the multilinear idempotent and the Schur functor. Layer 2
identifies the minor models with the induced modules and determines the images of
costandard, Weyl and simple modules. Layer 3 proves Härterich's lemma and obtains the
reverse commutant for `d < n` from the field calculation and integral base change.

## Conventions

- Write `v_I = v_(I₁) ⊗ ⋯ ⊗ v_(I_n)` for the basis tensor of a word
  `I : {1, …, n} → {1, …, d}`. The right place action is
  `v_I σ = v_(I ∘ σ)`, with `στ = σ ∘ τ`. The native left
  action sends `v_I` to `v_(I ∘ σ⁻¹)`. Inversion identifies their images in
  `End_R(T)`. The Schur algebra acts on the left.
- Put `C_R(d,n) = R[x_ab]_n`, with comultiplication induced by matrix multiplication,
  and `S_R(d,n) = C_R(d,n)^*` with convolution. A degree-`n` polynomial representation
  is a right `C_R(d,n)`-comodule. Over a field the simple polynomial highest weights are
  partitions of `n` with at most `d` parts. Use the upper triangular positive Borel.
  The Weyl module `Δ(λ)` has head `L(λ)` and its transpose dual
  `∇(λ)` has socle `L(λ)`.
- In characteristic `p > 0`, the upper label `D^μ` denotes the simple head of the row
  Specht module `S^μ` when each positive part of `μ` occurs fewer than `p` times.
  Write `S_λ = (S^λ)^*` with the contragredient action. A partition is
  `p`-restricted if `λ_i − λ_(i+1) < p` for all `i`, using trailing zeros.
  For such `λ` the socle `D_λ` of `S^λ` is isomorphic to
  `D^(λ′) ⊗ sgn`, where `λ′` is the transpose.
  Write `μ ⊴ λ` when `λ` dominates `μ`.
- Tableaux have entries `1, …, n`. As in TypeAHeckeAlgebras §1.2, `d(t)` relabels
  the standard tableau `t` to the row-reading tableau `t^λ`. At `q = 1` the map
  `groupAlgebraEquiv` sends the Hecke basis element
  `T_(d(s))^* x_λ T_(d(t))` to `x_st = d(s)⁻¹ x_λ d(t)`, where `x_λ` is
  the sum of the row stabilizer `𝔖_λ` of `t^λ`. Put
  `y_λ = ∑_(w ∈ 𝔖_λ) sgn(w) w` and
  `y_st = d(s)⁻¹ y_λ d(t)`. Write `t′` for the transpose of `t`, `a^*` for the
  anti-involution induced by `w ↦ w⁻¹`, and `⟨a, b⟩` for the
  coefficient of `1` in `a b^*`. For standard tableaux `s,u` with `n` entries, `s ⊴ u`
  means that for every `j` the shape of the entries at most `j` of `u` dominates that of `s`.

## Layer 0: Tensor space and its two centralizers

*Needs:* Tau Ceti's coefficient-dual Schur algebra, tensor word basis and place action.

Construct the algebra isomorphism `Φ_R : S_R(d,n) → End_{R[𝔖_n]}(T)`
by its matrix in the word basis. Put
`x_(I,J) = ∏_(t = 1)^n x_(I_t,J_t)`. Then

`Φ_R(f) v_J = ∑_I f(x_(I,J)) v_I`.

The identity `Δ x_(I,J) = ∑_K x_(I,K) ⊗ x_(K,J)` gives matrix
multiplication, and the counit gives the identity matrix. Two pairs of words are in
the same simultaneous place-permutation orbit exactly when their matrices of letter-pair
counts agree. The functional dual to the monomial of exponent matrix `m` therefore
acts by the indicator matrix of that orbit. Commuting with every place permutation
says exactly that the entries are constant on these orbits. The indicators form an
integral basis, so the comparison and its inverse commute with extension along every
`R → R′` (Green, Theorem 2.6c, and Benson–Doty, §3, (2)). Transport the equivalence
between right `C_R(d,n)`-comodules and left modules over its finite free dual across
`Φ_R`. Explicitly, if `ξ_m` is dual to
the monomial `x^m`, recover the coaction from a left module by
`v ↦ ∑_m ξ_m v ⊗ x^m`.

For `d ≥ n`, identify `End_{S_R(d,n)}(T)` with the image of the right
place action of `R[𝔖_n]`, over every commutative ring `R`. Put
`w = (1, …, n)`. Its letters are distinct, so `(I,w)` and `(J,w)` have the same
letter-pair counts only when `I = J`. The dual monomial of the counts of `(J,w)` therefore
sends `v_w` to `v_J`, and `T = S_R(d,n) v_w`. The dual monomial of
`∏_(a ≤ n) x_aa` is the projector onto the span of the words `w ∘ σ` with
`σ ∈ 𝔖_n`. An endomorphism `φ` commuting with `S_R(d,n)` commutes
with this projector, so `φ(v_w) = v_w a` for some `a ∈ R[𝔖_n]`. Then
`φ` and the right action of `a` commute with `S_R(d,n)` and agree on the generator
`v_w`, hence everywhere. The words `w ∘ σ` are distinct, so the coordinates of
`v_w a` at those words recover every coefficient of `a`. Thus the place action is faithful
for `d ≥ n` and `End_{S_R(d,n)}(T) ≅ (R[𝔖_n])ᵒᵖ`.
For a nonzero ring `R`, faithfulness also implies `d ≥ n`.
Layer 3 treats `d < n`. The signature `exists_schurAlgebra_equiv_centralizer` fixes
the action on every dual monomial and basis word. [Suggested.lean](Suggested.lean)

**Checks.** For `n = 0` the empty word and the monomial `1` identify `Φ_R` with
scalar multiplication on `R`. For `d = 2, n = 1` the functional dual to `x₁₂` sends
`v₂` to `v₁` and kills `v₁`, as in the degree-one matrix algebra comparison. The
transposed index order `f(x_(J,I))` would send `v₁` to `v₂`, and gives only an
anti-isomorphism. For `k = 𝔽₂` and `d = n = 2` there are ten degree-two monomials in
four matrix entries, so the centralizer of the place permutations has dimension ten.
The six elements of `GL₂(𝔽₂)` span a space of dimension exactly six on `T`,
and their commutant has dimension three. The reverse commutant of the Schur algebra has
basis the identity and the switch of the two tensor factors. Thus over a finite field
the span of the rational-point action can be a proper subalgebra of the Schur algebra.

## Layer 1: The exact Schur functor

*Needs:* Layer 0, Tau Ceti's corner functor, and GrothendieckEulerForms §§2.2 and 4.1.

For each weak composition `α` of `n` into `d` parts, take the basis element
`e_α` dual to `∏_a x_aa^(α_a)`. Its orbit matrix is the diagonal
projector onto words of content `α`. Prove that these idempotents are pairwise
orthogonal and sum to one. On any homogeneous polynomial module `M`, restriction of
the coaction to diagonal matrices identifies `e_α M` with the torus weight
space of weight `α`, also over a finite field.

Fix a field `k` and `d ≥ n`, and abbreviate `S = S_k(d,n)`. Put `e = e_(1^n,0^(d−n))`
and `w = (1, …, n)`. The map `a ↦ v_w a` identifies the right regular
`k[𝔖_n]`-module with `eT`. Restriction to `eT` identifies `eSe` with
`End_{k[𝔖_n]}(eT)`, with inverse given by extension by zero
on `(1 − e)T`. Left multiplication on the right regular module now gives
`k[𝔖_n] ≅ eSe` (Green, §6). Under this isomorphism `π ∈ 𝔖_n` permutes
the first `n` letters and takes `v_w σ` to `v_w(πσ)`.

Transport the corner functor `F(M) = eM` along this isomorphism. Prove that `F` is exact
and induces a map on Grothendieck groups of finite-dimensional modules. Establish the
idempotent correspondence. For a simple `S`-module `L`, `eL` is zero or simple.
For a simple corner module `U`, form `N = Se ⊗_(eSe) U`. Here `eN = U` generates
`N` over `S`, so every proper submodule of `N` is killed by `e`. Their sum is
the unique maximal submodule. The simple quotient is the unique simple `L` up to
isomorphism with `eL ≅ U`.

**Check.** At `n = 3` the corner element of `π = (12)` permutes letters. It sends
`v₁₃₂ = v_w(23)` to `v_w((12)(23)) = v₂₃₁`, whereas the right place action of `(12)`
sends `v₁₃₂` to `v₃₁₂`. The place action of `(12)` does not commute with that of
`(23)`, so it is not in the corner.

## Layer 2: Weyl modules, simple labels and decomposition numbers

*Needs:* Layers 0–1, ReductiveGroups §§1.1, 10B and 10D, IntegralRepresentationsOfGeneralLinearGroups §§1.1–1.2, and SymmetricGroupBlocks §§1.1–1.5.

Let `k` be a field and `λ` a partition of `n` with at most `d` parts. With
`V = ℤ^d`, realize the integral costandard module of shape `λ` as the image of
the Schur map

`⊗_j ⋀^(λ′_j) V → ⊗_i Sym^(λ_i) V`.

Alternate each column in top-to-bottom order and multiply in each row (Krause, §8.5,
pp. 279–280, Proposition 8.5.12). Identify the copy of `v_a` in row `i` with the
entry `y_ai` of a generic `d × d` matrix `y`.
Then a column wedge of height `h` maps to its minor in the first `h` columns. For
`A = ℤ` or `k`, write `P_A(λ)` for the `A`-span of the products with one
such minor for each column of `λ`. Each column of height `d` contributes a
determinant factor. The basis of products in IntegralRepresentationsOfGeneralLinearGroups §1.2 identifies
`P_ℤ(λ) ⊗ k` with `P_k(λ)`, the image of the Schur map over `k`.

Identify `P_A(λ)` with the induced module from the lower Borel `B⁻`.
For `d = 0` the empty partition gives the trivial line on both sides. For `d > 0`,
each `p ∈ P_A(λ)` satisfies `p(yb) = λ(b) p(y)` for upper triangular `b`,
where `λ(b) = ∏_i b_ii^(λ_i)`. The left action is
`(a · p)(y) = p(aᵀ y)`. Send `p` to the regular function
`F_p(g) = p(g⁻ᵀ)` on `GL_d`. The coordinate-ring identities
`F_p(gb⁻) = λ(b⁻)⁻¹ F_p(g)` for `b⁻ ∈ B⁻` and
`F_(a · p)(g) = F_p(a⁻¹ g)` give the equivariance and left translation of
ReductiveGroups §§1.1 and 10B.

Conversely, for an induced function `F`, write `F(y⁻ᵀ) = Q(y)/det(y)^r`
with `Q` polynomial and `r ≥ 0`. Then `Q(yb) = λ(b) det(b)^r Q(y)` for upper
triangular `b`. This is a polynomial identity since localization at `det(y)` and the
diagonal entries of the generic `b` is injective. The weight `λ + r(1, …, 1)`
adds `r` full-height columns, so §1.2(d) of IntegralRepresentationsOfGeneralLinearGroups gives
`Q = det(y)^r p` for a unique `p ∈ P_A(λ)`. Thus `F = F_p`. This identification
commutes with `ℤ → k` on each basis polynomial, giving
`P_ℤ(λ) ⊗ k ≅ ∇(λ)` over every field. Its formal
character is the Schur polynomial of `λ` in `d` variables by §1.2(c).

Now take `d ≥ n`, still over any field `k`.
On multilinear vectors the source is the signed column permutation module and the
target is the row tabloid module. The column wedges for a tableau `t` map to the
polytabloid `∑_(c ∈ C_t) sgn(c) {ct}`. Its coefficient on `{t}`
is one since the row and column stabilizers meet trivially. Taking the multilinear
part preserves the image, giving `F(∇(λ)) ≅ S^λ`. Matrix transpose
fixes `e` and restricts to inversion on permutation matrices, so transpose duality
induces ordinary contragredient duality on the corner. Thus `F(Δ(λ)) ≅ S_λ`.

For the simple labels and decomposition numbers, assume that `k` has characteristic
`p > 0`. SymmetricGroupBlocks §1.3 proves that the prime field splits the symmetric
group, and §1.5 supplies its restricted labels over `k` itself. For each `p`-restricted
`ν`, the idempotent correspondence gives a unique `L(λ)` with `F(L(λ)) ≅ D_ν`. Its inclusion in `∇(λ)` puts
`D_ν` in `S^λ`, so `ν ⊴ λ` by the Specht constituent bound.
Conversely `D_ν` occurs in `S^ν = F(∇(ν))`. Applying `F` to a composition
series of `∇(ν)` shows that `L(λ)` occurs in `∇(ν)`, since it
is the unique simple with that image. The highest-weight bound gives
`λ ⊴ ν`, hence `λ = ν`. The `D_ν` exhaust the corner simples,
so `F(L(λ))` is zero for all other `λ`. By exactness, for every `λ`
and every restricted `μ` prove

`[∇(λ):L(μ)] = [S^λ:D_μ] = [S^(λ′):D^(μ′)]`.

Composition multiplicities are Tau Ceti's `TauCeti.jordanHolderMultiplicity`.
Kleshchev–Nakano §§1.2 and 2.1 give the Schur-functor images over an algebraically
closed field of positive characteristic. The polytabloid and simple-label arguments
above take place over the given field.

**Checks.** For `d = 1` and `λ = (1)`, the minor `y` maps to `F(g) = g⁻¹`.
Left translation by `a` sends `F` to `aF`, giving the natural weight `1`.

The multilinear part of `⋀^n(k^d)` is the sign line, in agreement
with `D_(1^n) ≅ D^(n) ⊗ sgn` in positive degree.
At `n = p`, `L(p)` is the Frobenius twist of the natural module. Its weights are `p`
times the coordinate weights, so its multilinear space vanishes.

At `n = p = 3`, `F(∇(2,1))` is the sum-zero plane of the three-point permutation
module. It contains the constant line, with sign quotient. The `(−1)`-eigenlines
of `(12)` and `(23)` are distinct, so the extension is nonsplit. Its dual
`F(Δ(2,1))` has sign socle and trivial head. Thus `F(L(2,1))` is the trivial
line `D_(2,1) = D^(3)`, and `F(L(1^3))` is the sign line. In particular
`[∇(2,1):L(1^3)] = 1` and `[∇(1^3):L(2,1)] = 0`.

At `p = 3` and `n = 5`, with neither label self-transpose,
`[∇(4,1):L(3,2)] = [S^(4,1):D_(3,2)] = [S^(2,1,1,1):D^(2,2,1)] = 1`. The mixed
forms `[S^(4,1):D^(3,2)]`, `[S^(4,1):D^(2,2,1)]`, `[S^(2,1,1,1):D_(3,2)]` and
`[S^(2,1,1,1):D_(2,2,1)]` are all zero.

## Layer 3: Härterich's lemma and the reverse commutant in small dimension

*Needs:* Layer 0, the minor-model character in Layer 2, TypeAHeckeAlgebras §§1.1–1.2, ReductiveGroups §§10B and 10D, LanglandsParameterStacks §4.1, Tau Ceti's rational tensor-action comparison and Mathlib's Smith normal form.

Let `R` be a commutative ring. The sign automorphism `w ↦ sgn(w) w`
of `R[𝔖_n]` commutes with `*` and sends `x_st` to
`sgn(d(s)) sgn(d(t)) y_st`. So the `y_st`, over pairs
of standard tableaux of a common shape, form a cellular basis with the cell order of
TypeAHeckeAlgebras §1.2. For every set of partitions closed under passing to dominating
partitions, the span of the `y_st` with shape in that set is a two-sided ideal.
Explicitly, `x_st` is the sum of the permutations carrying each row of `t` onto the
same row of `s`, and `y_st` is `sgn(d(s)) sgn(d(t))` times
the signed sum over the same permutations.

Prove Murphy's pairing lemma. Let `s,t` be standard of shape `λ` and `u,v`
standard of shape `μ`. If `⟨x_st, y_(u′,v′)⟩ ≠ 0` then `s ⊴ u` and
`t ⊴ v`, and `⟨x_st, y_(s′,t′)⟩ = ±1`. By the row description,
`⟨x_st, y_(u′,v′)⟩` is, up to sign, the signed count of the permutations
carrying each row of `t` onto the same row of `s` and each column of `v` onto the same
column of `u`. For `(u,v) = (s,t)` such a permutation sends the entry in each box of `t`
to the entry in the same box of `s`, so there is exactly one. Murphy's Lemma 4.16
gives the dominance condition over `ℤ` (also Doty, Lemma 10). Each pairing over `R`
is the image of its integer coefficient. Transposition of standard tableaux reverses `⊴`.

Prove Härterich's lemma over every commutative ring, using the pairing argument of
Doty, Lemma 9, Proposition 11 and Corollary 12, for Härterich's Lemma 3. Let `P` be the set of partitions
`λ` of `n` with `λ₁ > d`, which is closed under passing to dominating
partitions. The kernel of the place action `R[𝔖_n] → End_R(T)` is
the two-sided ideal `A[P]` spanned by the `y_st` with shape in `P`. For the inclusion
of `A[P]`, `y_λ` is a multiple of the alternating sum over the first row of
`t^λ`. Among `λ₁ > d` letters two must agree. Transposing those places pairs the terms
with opposite signs, so the alternating sum kills every basis tensor. Hence every
`y_st = d(s)⁻¹ y_λ d(t)` with shape in `P` kills `T`.
For the converse it suffices to show that no nonzero `b = ∑ b_st y_st` with
`b_st = 0` for all shapes in `P` lies in the kernel. Suppose one does, and choose `(s₀,t₀)` with
`b_(s₀,t₀) ≠ 0` such that no other pair `(s,t)` with `b_st ≠ 0` has `s ⊴ s₀`
and `t ⊴ t₀`. The shape `λ₀` of `s₀′` has at most `d` parts. The
coefficient of `1` in `x_(λ₀) d(s₀′) b d(t₀′)⁻¹` is
`⟨x_(t₀′,s₀′), b^*⟩ = ∑ b_st ⟨x_(t₀′,s₀′), y_ts⟩`. By the
pairing lemma only `(s₀,t₀)` contributes, with `±b_(s₀,t₀) ≠ 0`. Hence `b` does
not annihilate the right ideal `x_(λ₀) R[𝔖_n]`. That ideal is isomorphic to
the weight space of `T` of content `λ₀`, a contradiction. The images of the
`y_st` of shapes with `λ₁ ≤ d` form an `R`-basis of the place image.
For `R ≠ 0` its rank is
`∑_(λ₁ ≤ d) (f^λ)² = ∑_(ℓ(λ) ≤ d) (f^λ)²`, where
`f^λ` is the number of standard tableaux of shape `λ`.
Inversion interchanges `y_st` and `y_ts`, so the kernel has the same spanning set
for the native left action (`ker_permTensorActionAlgHom_eq_span_signedMurphy`).

For `d < n` identify the full commutant with the place image over every commutative
ring (Benson–Doty, Remark 4.6(a)). If `d = 0`, then `n > 0` and `T = 0` over every base.
First take a field `k` and assume `0 < d < n` (compare Doty, Propositions 14–15).
The place image lies in the commutant and has the dimension above,
independent of `k`. Show that `dim_k End_{S_k(d,n)}(T)` is independent
of `k` as well. Through ReductiveGroups §10D, `T` is the polynomial `GL_d`-module
`V^(⊗n)` with `V = ∇(1)` by Layer 2, and its `S_k(d,n)`-endomorphisms are
its endomorphisms as a rational `GL_d`-module. By tensor stability of good filtrations
in LanglandsParameterStacks §4.1, `T` has a good filtration. The bilinear form `β`
with orthonormal basis `v_I` satisfies `β(gv, v′) = β(v, gᵀ v′)`, so
`T` is isomorphic to its transpose dual. Dualizing its good filtration by
ReductiveGroups §10B gives a Weyl filtration with the same multiplicities.
LanglandsParameterStacks §4.1 computes
`H^i(GL_d, ∇(λ) ⊗ ∇(μ))`, and through
`Δ(λ)^* ≅ ∇(−w₀ λ)` this gives
`Hom(Δ(λ), ∇(μ)) = δ_(λ,μ) k` and
`Ext¹(Δ(λ), ∇(μ)) = 0`. Induction along the two
filtrations gives `dim_k End_{GL_d}(T) = ∑_λ (T : ∇(λ))²`.
By Layer 2 the formal characters of the `∇(λ)` are the Schur polynomials.
Their expansions in the monomial symmetric functions are unitriangular for dominance
over `ℤ`. Thus `ch T = (x₁ + ⋯ + x_d)^n` determines the
multiplicities independently of `k`.

Over `ℚ` the two dimensions agree. A polynomial vanishing on all rational
matrices is zero, so `Φ_ℚ(S_ℚ(d,n))` is spanned by the operators
`f^(⊗n)` with `f` a rational `d × d` matrix. Tau Ceti's
`TauCeti.toSubmodule_range_tensorPowerRep_asAlgebraHom_eq_span_range_map_const` replaces
them by the `g^(⊗n)` with `g ∈ GL_d(ℚ)`, and
`TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom` identifies
their commutant with the image of the place action. Over every field both dimensions
therefore equal their common value over `ℚ`, and the image of the place action
is the whole commutant.

To pass to a commutative ring `R`, put `T_ℤ = (ℤ^d)^(⊗n)` and `E = End_ℤ(T_ℤ)`.
Use the integral orbit matrices `A_m` of Layer 0 to define `D : E → ⨁_m E` by
`D(X) = (X A_m − A_m X)_m`. Its kernel after extension to any `R` is the commutant
of `S_R(d,n)`, since the same orbit matrices form a basis over `R`. Over a field,
the nullity is the number of surviving Murphy pairs. Thus the integer matrix of `D`
has the same rank over `ℚ` and over `𝔽_p` for every prime `p`. In Smith normal
form any prime divisor of a nonzero
diagonal entry would lower the rank modulo that prime. Thus all nonzero entries
are units, and `ker(D ⊗ R) = (ker D) ⊗ R` inside `E ⊗ R` for every `R`.

The quotient of `ker D` by the integral place image is finitely generated over
`ℤ`. Its tensors with `ℚ` and every `𝔽_p` vanish by the kernel comparison and the
field theorem. A free summand would survive over `ℚ`, and any nonzero finite
summand would survive modulo a prime dividing its order. Hence the integral place
map surjects onto `ker D`. Tensoring that surjection gives the full commutant over
`R`, with the basis of surviving signed Murphy elements above. This proves
`centralizer_centralizer_range_permTensorActionAlgHom`. [Suggested.lean](Suggested.lean)

**Checks.** Over `ℤ` at `d = 1` and `n = 2` the kernel of the place action is spanned by
`y_(2) = 1 − (12)`. The unsigned `x_(2) = 1 + (12)` acts by `2`, and the condition
`ℓ(λ) > d` in place of `λ₁ > d` would select `y_(1,1) = 1`.

For `λ = (3,1)` and `t = t^λ = 123/4`, the transpose `t′ = 14/2/3` has
`d(t′) = (234)`, so `y_(t′,t′) = 1 − (14)` and `⟨x_λ, y_(t′,t′)⟩ = 1`. With
`d(t′)` replaced by its inverse the element would be `1 − (13)`, whose pairing with
`x_λ` is `0`.

At shape `(3,2)`, `u = 123/45` strictly dominates `s = 135/24`. Each row of `s` meets
each column of `u` at most once, so only the identity contributes to
`⟨x_ss, y_(u′,u′)⟩ = 1`. In the reverse pairing the transposition `(12)`
preserves the rows of `u` and the columns of `s`, giving `⟨x_uu, y_(s′,s′)⟩ = 0`.

For `d = 2` the place image and the commutant both have dimension `5` at `n = 3` and `14`
at `n = 4`, over every field. Over `𝔽₂` with `d = 2` and `n = 3`, the commutant of
`GL₂(𝔽₂)` on `T` has dimension `11`.

At `d = 2`, `n = 3` over `ℤ/4ℤ`, the 20 orbit matrices give commutator equations
in 64 variables. Row and column reduction gives 59 unit pivots and a zero residual
block. The commutant is free of rank five, with `4⁵` elements.

## Scope and ownership

This roadmap supplies the coefficient-dual Schur algebra's action on tensor space and
its identification with the centralizer of place permutations over every commutative
ring, the reverse commutant, Härterich's lemma with Murphy's pairing lemma at `q = 1`, the
identification of the integral minor models with the induced modules of `GL_d` over
every field, the multilinear Schur functor and its effect on decomposition numbers.

StratifiedAlgebras §S8.2 consumes the Layer 0 tensor-centralizer and polynomial-module
comparisons, the Layer 1 weight idempotents and the Layer 2 Weyl and induced modules.
For positive dimension and every tensor degree over a field, §S8.2 constructs projective
Weyl filtrations and proves split quasiheredity in dominance order. Young modules,
tilting modules and the right adjoint of the Schur functor and its derived functors
are outside this roadmap.

## Exact supplier contracts

### From Mathlib

`Submodule.smithNormalForm` gives compatible bases for the image of the integral
commutator map and its ambient free module. Lifting the image basis to the source
and adjoining a basis of the kernel diagonalizes the map used in Layer 3.
[FreeModule.PID](https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/LinearAlgebra/FreeModule/PID.lean)

### From Tau Ceti

Use `TauCeti.SchurAlgebra`, `SchurAlgebra.basis` and `SchurAlgebra.equivMatrix`
for the convolution dual, its dual monomial basis and the degree-one comparison.
`TauCeti.Comodule.convolutionAction` gives the dual algebra action on a right comodule.
Use `TauCeti.tensorPowerBasis` and `TauCeti.permTensorActionAlgHom` for the word basis
and left place action. `TauCeti.permTensorActionAlgHom_injective_of_le` gives
faithfulness for `n ≤ d` over every commutative ring. The converse in
`TauCeti.permTensorActionAlgHom_injective_iff` assumes `[Nontrivial R]`.
[SchurAlgebra.lean](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean) · [Comodule.Convolution](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Algebra/Coalgebra/Comodule/Convolution.lean) · [TensorAction.Basic](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Basic.lean) · [TensorAction.Faithful](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Faithful.lean)

Layer 1 specializes `IsIdempotentElem.cornerFunctor` to the multilinear idempotent.
Composition multiplicities in Layer 2 are `TauCeti.jordanHolderMultiplicity`.
[Morita.Corner](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/Morita/Corner.lean) · [CompositionSeries.Multiplicity](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/CompositionSeries/Multiplicity.lean)

Layer 3 uses `YoungTableau.relabelPerm` to carry each tableau to
`StandardYoungTableau.rowSuperstandard`. Apply `subgroupCharSum` with
`signLinearCharacter` to its `YoungTableau.rowSubgroup`, then transport along
`YoungDiagram.card_ofPartition` to get `signedMurphyElement` in the group algebra on
`Fin n`. [Symmetrizer](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/Symmetrizer.lean)

For the integral character calculation use `TauCeti.schurPolyBasis`. For the comparison
over `ℚ`, apply `TauCeti.toSubmodule_range_tensorPowerRep_asAlgebraHom_eq_span_range_map_const`
with arguments `ℚ d n` and `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`
with `(k := ℚ) (n := d) (d := n)`. Both use infinitude of `ℚ`, and the latter also
uses `NeZero (n.factorial : ℚ)`.
[Schur.Basis](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Basis.lean) · [ClassicalGroups.TensorPower](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean) · [TensorAction.GeneralLinear](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/GeneralLinear.lean)

### From ReductiveGroups

§1.1 supplies cotensor induction and its description by equivariant functions over
the base ring. §10B fixes the lower Borel and left translation for induced modules,
and supplies the simple highest weights, Weyl heads, induced socles, highest-weight
bound on constituents and transpose duality for split `GL_d`. §10D identifies
homogeneous polynomial representations through their matrix coefficient coalgebras
and finite duals over every field.
[§1.1](../ReductiveGroups/README.md#11-rational-cohomology-and-algebraic-induction) · [§10B](../ReductiveGroups/README.md#10b-induction-weyl-modules-and-simple-heads) · [§10D](../ReductiveGroups/README.md#10d-algebraic-peterweyl-and-polynomial-monoid-actions)

### From IntegralRepresentationsOfGeneralLinearGroups

§1.1 supplies the one-colour minor model, its right upper-triangular weight and the
Weyl module dual to the polynomial model. §1.2 gives the basis of products of minors
over every commutative ring and its Schur character. In §1.2(d), adding `r` full-height
columns multiplies each basis polynomial by `det^r`.
[§1.1](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#11-the-polynomial-model) · [§1.2](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#12-a-basis-of-products-of-minors-over-every-ring-and-its-character)

### From SymmetricGroupBlocks

§§1.1–1.2 supply the signed column map, the Specht lattice and its transpose
duality. §§1.3–1.5 supply dominance for constituents, decomposition numbers
and the exhaustive lower labels, with `D_λ = soc(S^λ)`
for restricted `λ`.

### From TypeAHeckeAlgebras

§1.1 supplies `TauCeti.TypeAHeckeAlgebra.groupAlgebraEquiv`, used at `q = 1`. §1.2
supplies Murphy's cellular basis over every commutative ring, its cell order and the
permutations `d(t)`.
[§1.1](../TypeAHeckeAlgebras/README.md#11-the-finite-and-infinite-hecke-algebras) · [§1.2](../TypeAHeckeAlgebras/README.md#12-split-semisimplicity-and-the-specht-modules)

### From LanglandsParameterStacks

§4.1 supplies, for split reductive groups over a field, the cohomology of
`∇(λ) ⊗ ∇(μ)` and tensor stability of good filtrations. Its
induced and Weyl modules are those of ReductiveGroups §10B.
[§4.1](../LanglandsParameterStacks/README.md#41-highest-weight-modules-and-good-filtrations)

### From GrothendieckEulerForms

§2.2 supplies the map induced by an exact functor (`TauCeti.ExactK0.map`). §4.1
supplies the Grothendieck group of finite-dimensional modules over a finite-dimensional
algebra and its basis of simple classes.
[§2.2](../GrothendieckEulerForms/README.md#22-exact-k) · [§4.1](../GrothendieckEulerForms/README.md#41-the-two-groups)

## References

- J. A. Green, *Polynomial Representations of GLₙ*, Theorem (2.6c) for the tensor
  comparison and §6 for the idempotent functor. [§2](https://doi.org/10.1007/978-3-540-46959-9_2) · [§6](https://doi.org/10.1007/978-3-540-46959-9_6)
- D. Benson and S. Doty, *Schur–Weyl duality over finite fields*, §3, (2) and (3),
  for the coefficient-dual comparison and the field case. The proof of Theorem 4.3,
  Corollary 4.5 and Remark 4.6(a) give the enveloping-algebra formulation over
  commutative rings. [Article](https://arxiv.org/abs/0805.1235)
- S. Doty, *Schur–Weyl duality in positive characteristic*, Lemmas 9–10, Proposition 11
  and Corollary 12 for Murphy's pairing and Härterich's lemma at `q = 1` over integral
  domains, and Propositions 14–15 for the dimension count over infinite fields.
  [Article](https://arxiv.org/abs/math/0610591)
- G. E. Murphy, *The representations of Hecke algebras of type Aₙ*, J. Algebra 173
  (1995), 97–121, Lemma 4.16, for the pairing of the two Murphy bases.
  [Article](https://doi.org/10.1006/jabr.1995.1079)
- M. Härterich, *Murphy bases of generalized Temperley–Lieb algebras*, Arch. Math. 72
  (1999), 337–345, Lemma 3, for the kernel of the place action.
  [Article](https://doi.org/10.1007/s000130050341)
- K. Akin, D. A. Buchsbaum and J. Weyman, *Schur functors and Schur complexes*,
  Definition II.1.3. Their `L_(λ′)` is the Schur module of shape `λ` used here
  (Jiang, §1, notation for Schur functors). Krause, *Homological Theory of Representations*,
  §8.5, pp. 279–280 and Proposition 8.5.12, writes out the exterior-to-symmetric map
  in this convention. [Akin–Buchsbaum–Weyman](https://doi.org/10.1016/0001-8708(82)90039-1) · [Jiang](https://arxiv.org/abs/2212.10488) · [Krause](https://www.math.uni-bielefeld.de/~hkrause/HomTheRep.pdf)
- A. Kleshchev and D. Nakano, *On comparing the cohomology of general linear and
  symmetric groups*, §§1.2 and 2.1, for the images of simple, Weyl and costandard
  modules over an algebraically closed field of positive characteristic.
  Layer 2 gives the argument over an arbitrary field of the stated characteristic.
  [Article, pp. 340–342](https://msp.org/pjm/2001/201-2/pjm-v201-n2-p06-s.pdf)
