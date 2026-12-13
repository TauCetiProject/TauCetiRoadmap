# Roadmap: additive polynomials and wound unipotent groups

**Summary.** This roadmap builds two linked theories in characteristic `p > 0`. The first is the
algebra of additive polynomials over a commutative ring `R` in which `p = 0`: the polynomials with
`f(x + y) = f(x) + f(y)`, the twisted polynomial ring `R{F}` in which `F·a = aᵖ·F`, its analogue
`R{τ}` for `q = pʳ`, and division with remainder in skew polynomial rings. Over a field these rings
are endomorphism rings of the additive group `𝔾_a`, and their modules classify the subgroups of
vector groups. The second theory is the structure of unipotent groups over an arbitrary, above all
imperfect, field `k` of characteristic `p`: the theory of Rosenlicht and Tits. Every group is an
affine group scheme of finite type over `k`; smoothness, connectedness, commutativity and
unipotence are separate hypotheses. A `k`-group is *split* when it has a composition series with
quotients `𝔾_a`, and *wound* when every morphism of `k`-schemes from the affine line to it is
constant.

The headline theorems are these.

- If `R` is a commutative ring in which `p = 0`, a polynomial in any family of variables is additive
  exactly when it is a sum of monomials `c·x_iᵖʲ`. If `R` has characteristic `p`, the
  homomorphisms `𝔾_aⁿ → 𝔾_aᵐ` over `R` are the `m × n` matrices over `R{F}`, and composition is the
  matrix product.
- (Russell) The forms of `𝔾_a`, the `k`-groups that become isomorphic to `𝔾_a` over a field
  extension, are up to isomorphism the closed subgroups `y^(pⁿ) = a_0x + a_1xᵖ + … + a_mx^(pᵐ)` of
  `𝔾_a²` with `a_0 ≠ 0`.
- (Tits) Every smooth unipotent `k`-group `G` has a largest split closed subgroup `G_split`. It is
  normal, the quotient `G/G_split` is wound, `G ≅ G_split × G/G_split` as `k`-schemes, and the
  formation of `G_split` commutes with every separable field extension, algebraic or not.
- (Tits) A smooth unipotent `k`-group is wound exactly when it has no closed subgroup isomorphic to
  `𝔾_a`. A smooth connected unipotent `k`-group `U` is wound exactly when `U(k[x][1/h]) = U(k)`,
  for any nonzero separable `h ∈ k[x]`, for instance `h = x`. Every action of a `k`-torus on a
  wound smooth connected unipotent `k`-group is trivial.
- (Conrad) A smooth connected solvable group `G` over any field has a largest closed subgroup
  `G_split` with a composition series with quotients `𝔾_a` or `𝔾_m`; it is normal, and every
  morphism of schemes over the field from `𝔸¹ ∖ 0` to `G/G_split` is constant.
- (Oesterlé) If `K` is a nonarchimedean local field of characteristic `p` and `G` a smooth
  unipotent `K`-group, then `G(K)` is compact exactly when `G` is wound.

ReductiveGroups supplies the models of an affine group, quotients, tori, and unipotent groups with
their central series; this roadmap is the imperfect-field theory of the unipotent ones.
GroupSchemesOverABase supplies reduced subgroups, identity components and smooth centralizers,
and SchemeAndStackFoundations descent along field extensions and torsors. Mathlib supplies the
twisted polynomial carrier, and Tau Ceti its degree theory, the additive group and Lazard's
symmetric 2-cocycles. DrinfeldModulesAndTModulesPartII builds its Anderson `t`-modules on
matrices over the rings `L{τ}` of the first two layers.

Layer 1 builds the additive polynomials and the rings `R{F}`, `R{τ}` and `R[[F]]`; Layer 2 division,
modules and roots. Layer 3 studies vector groups and their subgroup schemes, Layer 4 split unipotent
groups, Layer 5 wound commutative groups killed by `p` and the forms of `𝔾_a`. Layer 6 gives Tits'
structure theory, Layer 7 torus actions, Layer 8 solvable groups over arbitrary fields, and Layer 9
rational points over local and global function fields.

## Conventions

- `p` is a prime. From Layer 3 on, `k` is a field of characteristic `p` and `k_s` a separable
  closure. A *separable extension* `K/k` need not be algebraic: it is Mathlib's
  `Algebra.IsTranscendentalSeparable`, every finitely generated subextension being separably
  generated. A separable algebraic extension is Mathlib's `Algebra.IsSeparable`.
- A *k-group* is an affine group scheme of finite type over `k`. It is a
  `TauCeti.FiniteTypeCommHopfAlgCat` read through the three synchronized models of ReductiveGroups
  (Conventions and Layer 0): the Hopf algebra `O(G)`, the group object over `Spec k`, and the
  functor of points `G(A) = Hom_k(O(G), A)` with the convolution product. A *homomorphism*
  `f : G → H` is a Hopf algebra map `f^* : O(H) → O(G)`, so that `(f ∘ g)^* = g^* ∘ f^*`.
  Closed subgroups are Hopf ideals (`TauCeti.HopfIdeal`), the closed subgroup `V(I)` being cut out
  by `I`, so that `V(I) ⊆ V(J)` exactly when `J ≤ I`; the closed subgroup itself is
  `TauCeti.FiniteTypeCommHopfAlgCat.quotient`. Normality is `TauCeti.HopfIdeal.IsNormal`.
  Quotients by normal closed subgroups are those of ReductiveGroups Layer 3, and need no
  smoothness. The quotient `G/N` is again a `k`-group: `N` is the kernel of a homomorphism from
  `G` to a `k`-group (Mil15, Theorem 5.27), and `G/N` is its image, a closed subgroup of that
  target (ReductiveGroups Layer 3). The coordinate ring of `G/N` is the ring of functions
  invariant under right translation by `N`, `TauCeti.CommHopfAlgCat.coinvariants`. Where a
  quotient or a torus enters, the Lean statements take the coordinate ring in the universe of
  `k`; this loses nothing, since a finitely generated `k`-algebra is a quotient of a polynomial
  ring over `k`. The separable extension `K` of the base-change statement of 6.4 is taken in that
  universe too. This also loses nothing: a closed subgroup of `G_K` with (S), together with a
  chain witnessing (S), is defined over a finitely generated subextension of `K`, which is
  separable over `k` and has a copy in the universe of `k`. So is the splitting field in the Lean
  statement of 5.5, which loses nothing either: a form of `𝔾_a` splits over a finite purely
  inseparable extension of `k` (Rus70, Lemmas 1.1 and 1.2).
- *Smooth* means `TauCeti.smoothCommHopfAlgProperty`, i.e. `Algebra.Smooth k O(G)`. *Connected*
  means geometrically connected, `TauCeti.geometricallyConnectedCommHopfAlgProperty`. *Unipotent*
  is the comodule notion of ReductiveGroups Layer 5. For smooth groups it is the property
  `TauCeti.smoothUnipotentCommHopfAlgProperty` of Tau Ceti. *Solvable* is
  `TauCeti.geometricallySolvablePointsCommHopfAlgProperty`, solvability of the group of points
  over an algebraic closure, which for smooth groups is solvability of the algebraic group. A
  *torus* is `TauCeti.torusCommHopfAlgProperty`. A closed subgroup `H ⊆ G` is *central* when the
  commutator morphism `H × G → G` is trivial. An *action* of a `k`-group `T` on a `k`-group `U` is
  an action by group automorphisms in the sense of `TauCeti.GrpObj.Action`, on the group objects
  `CommHopfAlgCat.grpObj` of their coordinate Hopf algebras; it is *trivial* when its
  action morphism `T × U → U` is the second projection.
- `𝔾_a` is `TauCeti.AdditiveGroup.groupScheme`, with coordinate Hopf algebra
  `TauCeti.AdditiveGroup.coordinateHopfAlgebra`, Mathlib's `SymmetricAlgebra k k = k[t]` with the
  Hopf structure `TauCeti.SymmetricAlgebra.instHopfAlgebra`, in which `Δt = t ⊗ 1 + 1 ⊗ t`. The
  *vector group* of a finite-dimensional `k`-vector space `W` is the Tau Ceti additive group
  `Spec Sym(W^∨)`, whose points over `A` are `A ⊗_k W`. `𝔾_aⁿ` is the vector group of `kⁿ`, with
  coordinate ring `SymmetricAlgebra k (Fin n → k)` and coordinates the images of the standard
  basis vectors. `α_p` is Tau Ceti's Frobenius kernel (namespace `TauCeti.AlphaP`).
- **Twisted polynomials.** For a commutative ring `R` with `CharP R p`, `R{F}` is Mathlib's
  `SkewPolynomial R` for the action `RingHom.powersMulSemiringAction (frobenius R p)`. Thus
  `F·a = aᵖ·F`. A Lean statement that multiplies twisted polynomials assumes an action of
  `Multiplicative ℕ` on `R` whose generator acts by `a ↦ aᵖ`; this action is unique, and is the one
  just named. For `q = pʳ` with `r ≥ 1`, `R{τ}` uses `iterateFrobenius R p r`, so that
  `τ·a = a^q·τ`. Tau Ceti's `TauCeti.OreExtension.skewPolynomialEquiv` identifies both with
  Ore extensions and carries the degree API. Coefficients are written on the left,
  `f = Σ aᵢFⁱ`, and `deg 0 = 0` as in `TauCeti.OreExtension.natDegree`. For an element `x` of a
  commutative `R`-algebra, `twistedEval p f x = Σ aᵢ x^(pⁱ)` is the value of `f` at `x`.
- **Ring order is composition.** The element `Σ aᵢFⁱ` acts on points by `x ↦ Σ aᵢ x^(pⁱ)`, and the
  product `f·g` acts as `f ∘ g`. Witness: `F·a` acts as `x ↦ (ax)ᵖ = aᵖxᵖ`, which is the action of
  `aᵖF`. Under the opposite convention `F·a` would act as `x ↦ axᵖ`; at `x = 1` the two readings
  give `aᵖ` and `a`. On Hopf algebras the same product is
  `(f·g)^* = g^* ∘ f^*`: for `f = F` and `g = a`, `t ↦ tᵖ ↦ (at)ᵖ`.
- **Modules.** For a `k`-group `G`, `P(G) = Hom(G, 𝔾_a)` is a *left* `k{F}`-module through
  post-composition: `(φ·χ) = φ ∘ χ`, so `c·χ = cχ` and `F·χ = χᵖ`. Witness: on `G = 𝔾_a`,
  `F·(at) = aᵖtᵖ`, which is the element `F·a` of `k{F}`. Matrices act on column vectors:
  `Hom(𝔾_aⁿ, 𝔾_aᵐ)` is the set of `m × n` matrices, and the automorphism `(x, y) ↦ (x + yᵖ, y)` of
  `𝔾_a²` is `[[1, F], [0, 1]]`.
- **Division.** *Right division* by `g` writes `f = q·g + r` with `r = 0` or `deg r < deg g`, so
  the divisor stands on the right. In `k{F}` with `k = 𝔽_p(t)`, `t·F = t·(F + t) − t²`.
- **Properties (S) and (W).** A `k`-group `U` has *(S)*, or is *split*, when it has a chain of
  closed subgroups `U = U_0 ⊇ U_1 ⊇ … ⊇ U_n = 1`, `n ≥ 0`, each normal in the preceding one, with
  every `U_i/U_(i+1)` isomorphic to `𝔾_a`. A `k`-group `U` has *(W)*, or is *wound*, when the map
  `U(k) → U(k[x])` induced by `k ⊆ k[x]` is bijective: every morphism of `k`-schemes
  `𝔸¹ → U` is constant. These are the `k`-split and `k`-wound groups of Tits and Conrad (Con15,
  Def. 1.3 and 2.1), Oesterlé's *déployé* and *totalement ployé* groups (Oes84, V 2.1 and 3.1),
  and Milne's split and wound groups (Mil15, Def. 15.55 and 15.61). The trivial group has both.
  (W) is defined for every `k`-group: `𝔾_m`, `α_p` and `μ_p` have it. Statements always add
  smoothness and unipotence where they are needed. In Lean, (W) is `IsWound`, the bijectivity of
  `U(k) → U(k[x])`, stated for every `k`-algebra. (S) is the inductive predicate `IsSplit`: `U`
  has (S) when `O(U) = k`, or when `U` has a normal closed subgroup `U_1` with (S) and
  `U/U_1 ≅ 𝔾_a` as `k`-groups. Unwinding the induction gives exactly the chains above.
- **p-polynomials.** A *p-polynomial* over `R` in a family of variables `(x_i)_(i ∈ σ)` is an
  `R`-linear combination of the monomials `x_iᵖʲ`, `j ≥ 0` (`IsPPolynomial`). It is *separable*
  when its linear part `Σ cᵢxᵢ` is nonzero. Its *principal part* is the sum, over the variables
  that occur, of the term of highest degree in that variable (Con15, Def. 1.10; Oes84, V 6.2).
- **Forms.** A *form* of a `k`-group (or `k`-scheme) `X_0` is a `k`-group (or `k`-scheme) `X` with
  `X_K ≅ (X_0)_K` for some field extension `K/k`. For `τ = Σ_(i ≤ m) aᵢFⁱ ∈ k{F}` with `a_0 ≠ 0` and
  `n ≥ 0`, `(Fⁿ, τ)` is the closed subgroup `y^(pⁿ) = Σ aᵢ x^(pⁱ)` of `𝔾_a²`. `τ⁽ⁿ⁾` raises every
  coefficient to the power `pⁿ`, so that `Fⁿ·τ = τ⁽ⁿ⁾·Fⁿ` (Rus70, §2, p. 530).
- A *nonarchimedean local field* is Mathlib's `IsNonarchimedeanLocalField`. Points over a
  topological `k`-algebra `A` carry the point topology of ReductiveGroupsPartII RG2.0.1, induced
  from the product topology on the maps `O(G) → A`: Tau Ceti's scoped instance
  `TauCeti.PointTopology.topology`.

## Layer 1: Additive polynomials and twisted polynomial rings

### 1.1 The additive identity

Let `R` be a commutative ring and `(x_i)_(i ∈ σ)` a family of variables, indexed by any set `σ`.
Call `f ∈ R[x_i : i ∈ σ]` *additive* (`IsAdditivePolynomial`) when `f(x + y) = f(x) + f(y)` in the
polynomial ring on two copies `x_i`, `y_i` of the variables: substituting `x_i + y_i` for every
`x_i` gives the sum of the two copies of `f`. A p-polynomial is uniquely a sum `Σ f_i(x_i)` of
one-variable p-polynomials, and `f(0) = 0` (Con15, Def. 1.5).

Prove that if `p = 0` in `R`, then `f` is additive exactly when it is a p-polynomial
(`isAdditivePolynomial_iff_isPPolynomial`; Con15, Prop. 1.6, over a field in finitely many
variables; Exercise U.2(iii), in one variable). The route compares coefficients
in `f(x + y)`. A monomial involving two variables produces a cross term with coefficient `1`. A
monomial `x_i^m` with `m = pᵉ·m′`, `m′ > 1` prime to `p`, produces `x_i^(m − pᵉ) y_i^(pᵉ)` with
coefficient `binom(m, pᵉ) ≡ m′ (mod p)`. This coefficient is a unit of `R`, since an integer prime
to `p` is invertible modulo `p`. The one-variable statement over power series is Tau Ceti's
`PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`, and the general criterion
`PowerSeries.subst_X_add_X_eq_add_iff` gives the next two facts.

- Over a nonzero `ℚ`-algebra the additive polynomials in one variable are the `c·x` (Con15,
  Exercise U.2(i)).
- If `xⁿ` is additive over a nonzero ring `R` and `n ≥ 2`, then `n` is a power of a prime `ℓ` and
  `ℓ = 0` in `R` (Con15, Exercise U.2(ii)). Route: additivity says `binom(n, i) = 0` in `R` for
  `0 < i < n`. The greatest common divisor of these integers is `ℓ` when `n = ℓᵉ`, and `1`
  otherwise (Tau Ceti `TauCeti.lazardGcd` with its two computations). Since `R ≠ 0` it is not `1`.

*Needs:* Mathlib `MvPolynomial`, `MvPolynomial.aeval`, `MvPolynomial.rename`, `Nat.choose`; Tau Ceti `PowerSeries.subst_X_add_X_eq_add_iff`,
`PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`, `TauCeti.lazardGcd`.

**Checks.**
- A constant `c` is additive exactly when `c = 0`, as `c = 2c`. This agrees with the empty
  p-polynomial. For `σ` empty every polynomial is a constant, and both sides say `f = 0`.
- `x_1x_2` is never additive over a nonzero ring: `(x_1 + y_1)(x_2 + y_2)` contains `x_1y_2`.
- Over `ℤ/4`, `x²` is not additive, the cross term being `2xy ≠ 0`. The hypothesis `p = 0` cannot
  be weakened to "`R` has characteristic a power of `p`".
- Over `𝔽_2[ε]/(ε²)`, `εx³` is not additive, its cross terms being `ε(x²y + xy²)`. The theorem
  needs no reducedness.
- Over `ℤ/6` no `xⁿ` with `n ≥ 2` is additive: `ℤ/6` is not an `𝔽_ℓ`-algebra for any `ℓ`.

### 1.2 The twisted polynomial rings `R{F}` and `R{τ}`

Let `R` be a commutative ring with `CharP R p`. Define the evaluation `ev : R{F} → R[x]`,
`Σ aᵢFⁱ ↦ Σ aᵢ x^(pⁱ)`, the value `twistedEval p f x` of the Conventions at the variable. Prove that
`ev` is additive and injective, that its image is the set of
one-variable p-polynomials, and that `ev(1) = x` and `ev(f·g) = ev(f) ∘ ev(g)`. Thus `R{F}` is
isomorphic to the ring of additive polynomials in one variable under addition and composition.
This ring is the endomorphism ring of the `R`-group `𝔾_a`, with composition as product (Con15,
Exercise U.2(iii); Mil15, Example 15.40 and formula (108); Rus70, §2, p. 530).

Let `q = pʳ` and let `R` be an `𝔽_q`-algebra. Call `f ∈ R[x]` *`𝔽_q`-linear* when it is additive and
`f(cx) = c·f(x)` for every `c ∈ 𝔽_q`. Prove the following (Poo22, §3.1, over a field; ABCLNP26,
Def. 3.1, for the ring).

- The `𝔽_q`-linear polynomials are exactly the `Σ aᵢ x^(qⁱ)`. Route: in `Σ aᵢ x^(pⁱ)` the condition
  reads `aᵢ(c^(pⁱ) − c) = 0` for all `c ∈ 𝔽_q`. If `r ∤ i`, a generator `c` of `𝔽_q^×` makes
  `c^(pⁱ) − c` a nonzero element of `𝔽_q`, hence a unit of `R`.
- `Σ aᵢτⁱ ↦ Σ aᵢ x^(qⁱ)` is a ring isomorphism from `R{τ}` onto the `𝔽_q`-linear polynomials
  under composition.
- The ring map `R{τ} → R{F}`, `a ↦ a`, `τ ↦ Fʳ`, is injective and compatible with the two
  evaluations. Its image is the set of `𝔽_q`-linear elements, which is also the centralizer of
  `𝔽_q` in `R{F}`.

*Needs:* 1.1; Mathlib `SkewPolynomial`, `frobenius`, `iterateFrobenius`, `Polynomial.comp`,
`GaloisField`; Tau Ceti `RingHom.powersMulSemiringAction`,
`TauCeti.OreExtension.skewPolynomialEquiv`.

**Checks.**
- In `𝔽_4{F}`, `F·ω = ω²·F ≠ ω·F` for `ω ∈ 𝔽_4 ∖ 𝔽_2`. In `𝔽_4{τ}` with `q = 4`, `τ·ω = ω⁴·τ = ω·τ`,
  so `𝔽_4{τ}` is commutative, and the image `F²` of `τ` commutes with `ω`.
- `xᵖ` is additive but not `𝔽_q`-linear when `r ≥ 2`: `(cx)ᵖ = cᵖxᵖ ≠ cxᵖ` for `c ∈ 𝔽_q ∖ 𝔽_p`.
- `ev(F·a) = aᵖxᵖ = ev(F) ∘ ev(a)`, while `ev(a) ∘ ev(F) = axᵖ = ev(a·F)`. The composition order of
  the Conventions is the one `ev` respects.

### 1.3 Homomorphisms between vector groups

Let `R` be a commutative ring with `CharP R p`. Prove that `φ ↦ φ^*(t)` identifies the
homomorphisms of `R`-groups `𝔾_aⁿ → 𝔾_a` with the p-polynomials in `n` variables, hence with row
vectors over `R{F}` (Con15, Prop. 1.6, over a field). Prove that `Hom(𝔾_aⁿ, 𝔾_aᵐ)` is the group of
`m × n` matrices over `R{F}`. The matrix `A = (φ_ij)` acts on points by
`(φx)_i = Σ_j ev(φ_ij)(x_j)`. Its Hopf map is `vectorGroupHom p A`, the `R`-algebra map from
`O(𝔾_aᵐ) = SymmetricAlgebra R (Fin m → R)` to `O(𝔾_aⁿ)` sending the coordinate `y_i` to
`Σ_j twistedEval p (φ_ij) (x_j)`. Prove the following.

- `vectorGroupHom p A` is a Hopf algebra map for every `A`, and every Hopf algebra map
  `O(𝔾_aᵐ) → O(𝔾_aⁿ)` is `vectorGroupHom p A` for exactly one `A` (`vectorGroupHom_bijective`).
- Composition of homomorphisms is the matrix product: for `A` of size `m × n` and `B` of size
  `n × l`, `vectorGroupHom p (A·B)` is `vectorGroupHom p A` followed by `vectorGroupHom p B`
  (`vectorGroupHom_mul`), as `(f ∘ g)^* = g^* ∘ f^*`. The identity matrix gives the identity, so
  `Aut(𝔾_aⁿ) = GL_n(R{F})`.

This is derived from 1.1 and 1.2. Route for the first bullet: a Hopf algebra map sends each
coordinate `y_i` to a primitive element of `R[x_1, …, x_n]`, that is, to an additive polynomial, a
p-polynomial by 1.1; its coefficients determine the row `(φ_ij)_j`, since the monomials `x_j^(pᵉ)`
are distinct. For the second, `twistedEval p (f·g) x = twistedEval p f (twistedEval p g x)` in every
commutative `R`-algebra in which `p = 0`, by `aFᵉ·bFᵈ = a·b^(pᵉ)·F^(e+d)` and additivity of
`x ↦ x^(pᵉ)`.

*Needs:* 1.1, 1.2; Mathlib `SymmetricAlgebra`, `SymmetricAlgebra.lift`, `Pi.basisFun`,
`Matrix`; Tau Ceti `TauCeti.AdditiveGroup` (the additive group of a free module, its points
and coordinate Hopf algebra), `TauCeti.SymmetricAlgebra.instHopfAlgebra`,
`TauCeti.AdditiveGroup.frobeniusBialgHom` and `TauCeti.AdditiveGroup.comul_ι_pow` (the case
`A = [F]`); ReductiveGroups Layer 0.

**Checks.**
- `[[1, F], [0, 1]]·[[1, −F], [0, 1]]` is the identity: `(x, y) ↦ (x + yᵖ, y)` has inverse
  `(x, y) ↦ (x − yᵖ, y)`. The transpose `[[1, 0], [F, 1]]` is the different automorphism
  `(x, y) ↦ (x, y + xᵖ)`. A transposing convention would confuse the two.
- For `1 × 1` matrices, `[F]·[a] = [aᵖF] ≠ [aF]` when `a ∉ 𝔽_p`. The Hopf map of `[aᵖF]` sends `y`
  to `aᵖxᵖ`. So does the Hopf map of `[F]` followed by that of `[a]`: `y ↦ zᵖ ↦ (ax)ᵖ`. The other
  order, `y ↦ az ↦ axᵖ`, is the Hopf map of `[aF]`: the composition law of the second bullet fixes
  the order.
- For `m = 0` both sides are singletons: the only Hopf algebra map out of `O(𝔾_a⁰) = R` is the
  structure map, and there is one `0 × n` matrix.

### 1.4 Primitive elements and the module `Hom(G, 𝔾_a)`

Let `R` be a commutative ring with `CharP R p` and `H` a commutative Hopf `R`-algebra. Prove that
`φ ↦ φ^*(t)` is a bijection from `Hom(Spec H, 𝔾_a)` onto the primitive elements of `H` (Mathlib
`Bialgebra.IsPrimitiveElem`). The set `P(H)` of primitive elements is a left `R{F}`-module by
`(Σ aᵢFⁱ)·h = Σ aᵢ h^(pⁱ)`, which corresponds to post-composition (Mil15, formulas (106)–(107) and
the paragraph after Example 15.40). Prove functoriality in `H`. Over a field `k`, prove that for
every `k`-algebra `A` the map `A ⊗_k P(H) → P(A ⊗_k H)` is bijective (Con15, proof of Prop. 4.1).
Primitivity is the kernel of a `k`-linear map, which commutes with the flat base change `k → A`.

*Needs:* 1.2, 1.3; Mathlib `Bialgebra.IsPrimitiveElem`, `Module.Flat`; Tau Ceti
`TauCeti.AdditiveGroup.frobeniusBialgHom` (`F·h = hᵖ` as post-composition with the Frobenius of
`𝔾_a`); ReductiveGroups Layer 0.

**Checks.**
- `P(k[t]) = ev(k{F})` (Mil15, Example 15.40).
- `P(k[x]/(xᵖ)) = k·x` with `F·x = 0`, so `P(α_p) = k{F}/k{F}F`. `P(k[x]/(xᵖ − x)) = k·x` with
  `F·x = x`, so `P(ℤ/p) = k{F}/k{F}(F − 1)`.
- `P(μ_p) = 0`. The coordinate ring `k[t]/(tᵖ − 1)` has the basis `1, t, …, t^(p−1)` of
  group-like elements, so `Δ(Σ cᵢtⁱ) = Σ cᵢ tⁱ ⊗ tⁱ`. Primitivity asks this to equal
  `Σ cᵢ(tⁱ ⊗ 1 + 1 ⊗ tⁱ)`. Comparing coefficients of the basis `tⁱ ⊗ tʲ` gives `cᵢ = 0` for
  `i ≥ 1` and `c_0 = 2c_0`, so every `cᵢ` vanishes. For instance `t − 1` has
  `Δ(t − 1) = (t − 1) ⊗ (t − 1) + (t − 1) ⊗ 1 + 1 ⊗ (t − 1)`, which is not primitive.

### 1.5 Degree, separability and units over a field

Let `k` be a field of characteristic `p` and `f = Σ_(i ≤ m) aᵢFⁱ ∈ k{F}` with `a_m ≠ 0`. Prove the
following (Mil15, Example 15.40; Rus70, §2, p. 530; Poo22, §3.1).

- `k[t]` is free of rank `pᵐ` over `k[ev(f)(t)]`. So `f : 𝔾_a → 𝔾_a` is finite and faithfully flat
  of degree `pᵐ`, and `ker f = Spec k[x]/(ev f)` has order `pᵐ`.
- The derivative of `ev(f)` is the constant `a_0`. Hence `ker f` is étale exactly when `a_0 ≠ 0`,
  and these `f` are the separable endomorphisms.
- `k{F}` is a domain with `deg(fg) = deg f + deg g` (Tau Ceti `TauCeti.OreExtension.isDomain`,
  `TauCeti.OreExtension.natDegree_mul`, through `skewPolynomialEquiv`). Its units are `k^×`, so
  `f` is an automorphism of `𝔾_a` exactly when `m = 0`.

*Needs:* 1.2; Tau Ceti `TauCeti.OreExtension.isDomain`, `TauCeti.OreExtension.natDegree_mul`,
`TauCeti.OreExtension.skewPolynomialEquiv`; Mathlib `Polynomial.derivative`, `Polynomial.Separable`.

**Checks.**
- `F` has degree `p`, kernel `α_p` (not étale) and derivative `0`. `F − 1` has degree `p`, étale
  kernel `ℤ/p` and derivative `−1`.
- Over `𝔽_p[ε]/(ε²)`, `(1 + εF)(1 − εF) = 1 − ε·εᵖF² = 1`. So `1 + εF` is a unit of degree `1`:
  the description of units needs a reduced coefficient ring.
- Over `k = 𝔽_p(t)`, `F` is not surjective on `k`-points, `t ∉ kᵖ`, but it is faithfully flat.
  Surjectivity on rational points is not the right notion of quotient.

### 1.6 Russell's ring `k[[F]]` and the additive formal group

Let `R` be a commutative ring with `CharP R p`. The left ideal `R{F}·Fⁿ` is two-sided, since
`aFⁿ·b = ab^(pⁿ)Fⁿ`. Define `R[[F]]` as the inverse limit of the rings `R{F}/R{F}Fⁿ`. Its elements
are the formal sums `Σ aᵢFⁱ` with `F·a = aᵖ·F`. Prove the following (Rus70, §2, p. 530).

- `Σ aᵢFⁱ ↦ Σ aᵢX^(pⁱ)` is a bijection from `R[[F]]` onto the endomorphisms of the additive formal
  group law `FormalGroup.𝔾ₐ` (Tau Ceti `TauCeti.FormalGroupHom`). It carries the product to
  composition (`TauCeti.FormalGroupHom.comp`) and the sum to the sum of series. On `R{F}` it is
  `ev`. The image is described by Tau Ceti's
  `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`.
- An element of `R[[F]]` is a unit exactly when `a_0 ∈ R^×`. Route:
  `TauCeti.FormalGroupHom.toIso` and `TauCeti.FormalGroupIso.isUnit_coeff_one`.
- Truncation gives ring isomorphisms `R[[F]]/R[[F]]Fⁿ ≅ R{F}/R{F}Fⁿ`. For a field `k` the units of
  `k{F}/k{F}Fⁿ` are the classes with `a_0 ≠ 0`. This unit group is Russell's group `U_n`.

*Needs:* 1.2; Mathlib `FormalGroup.𝔾ₐ`; Tau Ceti `TauCeti.FormalGroupHom`,
`TauCeti.FormalGroupHom.comp`, `TauCeti.FormalGroupHom.toIso`,
`TauCeti.FormalGroupIso.isUnit_coeff_one`, `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`.

**Checks.**
- `1 − F` is a unit of `𝔽_p[[F]]` with inverse `Σ Fⁱ`, which corresponds to the series
  `Σ X^(pⁱ)`. `1 − F` is not a unit of `𝔽_p{F}`, by 1.5.
- `F` is not a unit of `R[[F]]`: the series `Xᵖ` has no compositional inverse.

### Examples

- `k{F}` for `k = 𝔽_p` is the commutative polynomial ring `𝔽_p[F]`. For `k ⊋ 𝔽_p` it is not
  commutative.
- The additive polynomial `x^(p²) − t·xᵖ + x` over `𝔽_p[t]` is `ev(F² − tF + 1)`.

### Dependencies

Mathlib `SkewPolynomial`, `MvPolynomial`, `Bialgebra.IsPrimitiveElem`, `FormalGroup.𝔾ₐ`; Tau Ceti
`OreExtension` (degree API, `skewPolynomialEquiv`), `RingHom.powersMulSemiringAction`, the additive
power series, `FormalGroupHom`, `TauCeti.AdditiveGroup`; ReductiveGroups Layer 0.

## Layer 2: Division, modules and roots

### 2.1 Division with remainder in skew polynomial rings

Let `R` be a ring (not necessarily commutative), `σ` a ring endomorphism of `R`, and `R[X; σ]` the
skew polynomial ring with `X·a = σ(a)·X` (Mathlib `SkewPolynomial` for the action through the
powers of `σ`). Let `g ∈ R[X; σ]` have unit leading coefficient `b`. Prove the following.

- **Right division.** For every `f` there are unique `q, r` with `f = q·g + r` and `r = 0` or
  `deg r < deg g`. Route: the leading coefficient of `cXʲ·g` is `c·σʲ(b)`, a unit times `c`.
  Leading-term induction gives existence, and comparing leading terms gives uniqueness.
- **Left division.** If `σ` is bijective, the same holds with `f = g·q + r`. The leading
  coefficient of `g·cXʲ` is `b·σ^(deg g)(c)`.

This general form contains Ore's theorem for skew polynomial rings over division rings (Ore33,
attribution). It also contains right division in `k{F}` for a field `k` (Mil15, the paragraph
before Prop. 15.48), left division for perfect `k` (Mil15, the paragraph after Prop. 15.48), and
right division in `L{τ}` (ABCLNP26, §3.1).

*Needs:* Mathlib `SkewPolynomial`; Tau Ceti `TauCeti.OreExtension.skewPolynomialEquiv`,
`TauCeti.OreExtension.coeff_mul_degree_add_degree`, `TauCeti.OreExtension.leadingCoeff`.

**Checks.**
- In `k{F}` with `k = 𝔽_p(t)`: `t·F = t·(F + t) − t²`. Left division of `tF` by `F + t` would need
  `c` with `(F + t)·c = cᵖF + tc` having leading coefficient `t`, i.e. `cᵖ = t`. There is no such
  `c` in `k`: left division fails when `σ` is not surjective.
- Division by a unit constant `u` (degree `0`) has remainder `0` and quotient `Σ fᵢσⁱ(u)⁻¹Xⁱ`.

### 2.2 Ideals and modules over `k{F}` and `L{τ}`

Let `k` be a field of characteristic `p`. From right division, prove that every left ideal of
`k{F}` is `k{F}·g` and that every submodule of a finitely generated free left `k{F}`-module is free
(Mil15, Prop. 15.48). For `k` perfect, prove that every finitely generated left `k{F}`-module is a
direct sum of cyclic modules, and a torsion-free one is free (Mil15, Prop. 15.49). The route is the
Smith normal form over a ring with left and right division. For a field `L ⊇ 𝔽_q`, every nonzero
left ideal of `L{τ}` has a unique monic generator (ABCLNP26, §3.1).

*Needs:* 2.1, 1.5; Mathlib `Ideal`, `Module.Free`, `Module.Finite`.

**Checks.**
- The left ideal `k{F}F ∩ k{F}(F − 1)` of `𝔽_p{F}` is generated by `F² − F`.
- In `𝔽_p(t){F}` the left ideal generated by `F` and `F + t` contains `t`, a unit, so it is
  everything.

### 2.3 Kernels and right divisors in `L{τ}`

Let `L ⊇ 𝔽_q` be a field and `L_s` a separable closure. For `f ∈ L{τ}` with constant term `1`, the
polynomial `ev(f)` is separable, so its zero set `ker f ⊆ L_s` is an `𝔽_q`-subspace of dimension
`deg f`, stable under `Gal(L_s/L)`. Prove that `f ↦ ker f` is a bijection from the elements of
`L{τ}` with constant term `1` onto the finite-dimensional `Gal(L_s/L)`-stable `𝔽_q`-subspaces of
`L_s`. The inverse is `V ↦ e_V = x·∏_(v ∈ V, v ≠ 0)(1 − x/v)` (ABCLNP26, Prop. 3.2, which
misprints the subspaces as linear over the base field; Gos96, §1.2, attribution). Write
`a_V = ∏_(v ∈ V)(x − v)`, Tau Ceti's `AddSubgroup.additivePolynomial` of `V`. Then `e_V = c_V⁻¹·a_V` with `c_V = ∏_(v ≠ 0)(−v)`. Galois
stability puts the coefficients in `L`. `𝔽_q`-linearity follows from `a_V(cx) = c^|V|·a_V(x) = c·a_V(x)`
for `c ∈ 𝔽_q^×`.

Prove further that for `f` with constant term `1` and any `g ∈ L{τ}`, `f` right-divides `g`
exactly when `ker f ⊆ ker g` (ABCLNP26, Prop. 3.3). Route: write `g = q·f + r` by 2.1. Then
`ev(r)` vanishes on the `q^(deg f)` elements of `ker f`, while `ev(r)` has degree
`q^(deg r) < q^(deg f)` unless `r = 0`.

*Needs:* 1.2, 2.1; Tau Ceti `AddSubgroup.additivePolynomial`, `AddSubgroup.aeval_additivePolynomial_add`,
`AddSubgroup.separable_additivePolynomial`; Mathlib `separableClosure`, `Polynomial.card_roots'`.

**Checks.**
- `V = 0` gives `e_V = x`, i.e. `f = 1`. `V = 𝔽_q` gives `e_V = x − x^q`, i.e. `f = 1 − τ`, since
  `∏_(c ∈ 𝔽_q)(x − c) = x^q − x` and `∏_(c ≠ 0)(−c) = −1`.
- `1 − τ` right-divides `τ² − 1 = −(1 + τ)(1 − τ)`, and `ker(τ² − 1) = 𝔽_(q²) ⊇ 𝔽_q`.
- Galois stability is needed. Over `L = 𝔽_p(t)`, let `u` be a root of `xᵖ − x − t`. The line
  `𝔽_p·u` is not Galois-stable, since `u + 1 ∉ 𝔽_p·u`. Its polynomial `x − u^(1−p)xᵖ` has the
  coefficient `u^(1−p) = (1 + t/u)⁻¹ ∉ L`.
- The constant term `1` is needed for injectivity: `f` and `τ·f` have the same kernel, since
  `ev(τ·f) = ev(f)^q`; so have `f` and `c·f` for `c ∈ L^×` (ABCLNP26, Remark 3.4). The right
  multiple does not, although that remark asserts it for `f·τ`: `ev(f·τ) = ev(f)(x^q)`, so
  `ker(f·τ) = {x ∈ L_s : x^q ∈ ker f}`. Even over the perfect field `L = 𝔽_4 = 𝔽_2(ω)`,
  `ω² + ω + 1 = 0`, `q = 2`, `f = 1 + ω²τ` has `ker f = 𝔽_2·ω`, while `ev(f·τ) = (x + ωx²)²`
  gives `ker(f·τ) = 𝔽_2·ω²`. For
  `f = 1 + t⁻¹τ` over `L = 𝔽_q(t)`, `ker f = 𝔽_q·u` with `u^(q−1) = −t`, while `ker(f·τ) = 0`: a
  nonzero `x` with `x^q = c·u`, `c ∈ 𝔽_q^×`, would lie in `L(u) = 𝔽_q(u)`, being separable and
  purely inseparable over it, and make `u = (x/c)^q` a `q`-th power there, which it is not.

### Examples

- Over `L = 𝔽_q(t)`, the Carlitz polynomial `t + τ` has kernel the `𝔽_q`-line spanned by a root of
  `x^(q−1) = −t`. Its normalized form `1 + t⁻¹τ` corresponds to that line.

### Dependencies

Layer 1; Mathlib `SkewPolynomial`; Tau Ceti `OreExtension` degree API,
`AddSubgroup.additivePolynomial`.

## Layer 3: Vector groups and their subgroup schemes

### 3.1 Vector groups and linear structures

A *vector group* is a smooth commutative `k`-group isomorphic to `𝔾_aⁿ` for some `n ≥ 0`. A
*linear structure* is the `𝔾_m`-action transported from such an isomorphism (Con15, Def. 1.1).
Prove the following (Con15, Example 1.2).

- The vector group of `W` represents `A ↦ A ⊗_k W`. Its formation commutes with field extension.
- The homomorphisms respecting the canonical linear structures of `W` and `W′` are exactly the
  `k`-linear maps. With bases, they are the matrices with entries in `k ⊆ k{F}` (1.3).
- The linear subgroups of `W`, i.e. the smooth closed subgroups stable under `𝔾_m`, are the vector
  groups of the subspaces of `W`. A linear structure induces the scalar action on `Lie(W)`.

*Needs:* 1.3; Tau Ceti `TauCeti.AdditiveGroup`; ReductiveGroups Layers 0 and 2.

**Checks.**
- The automorphism `α(x, y) = (x + yᵖ, y)` of `𝔾_a²` transports the usual scaling to
  `a·(x, y) = (ax − (a − aᵖ)yᵖ, ay)`. Indeed `α(a·α⁻¹(x, y)) = α(ax − ayᵖ, ay)`. This is a second
  linear structure with the same action on the Lie algebra.
- In characteristic `p`, scaling composed with `a ↦ aᵖ` on `𝔾_m` is not a linear structure: it acts
  on `Lie` by `aᵖ` instead of `a`.

### 3.2 Zero schemes of p-polynomials and smooth subgroups

Prove the following (Con15, Prop. 1.7, Cor. 1.8; Oes84, V 6.1–6.2, p. 61).

- Let `f ∈ k[x_1, …, x_n]` be nonzero with `f(0) = 0`. Then `f⁻¹(0) ⊆ 𝔾_aⁿ` is a smooth closed
  subgroup exactly when `f` is a separable p-polynomial. Route: a translation-invariant zero scheme
  forces `f(x + α) = c(α)f(x)` with `c = 1`, and then additivity (1.1). Smoothness of a hypersurface
  is the Jacobian criterion. The partial derivatives of a p-polynomial are its linear coefficients.
- Every smooth closed subgroup of codimension `1` of `𝔾_aⁿ`, `n ≥ 1`, is `f⁻¹(0)` for a separable
  p-polynomial `f`. Its linear part cuts out the Lie algebra.

*Needs:* 1.1, 1.3, 1.5; ReductiveGroups Layers 2 and 3; Mathlib `Algebra.Smooth`,
`MvPolynomial.pderiv`; for the Checks only, GroupSchemesOverABase §4.5.

**Checks.**
- `xᵖ − x` (one variable) is separable, with zero scheme `ℤ/p`. `xᵖ` is not separable, with zero
  scheme `α_p`.
- For `t ∉ kᵖ`, `xᵖ − t·yᵖ` is a p-polynomial that is not separable. Its zero scheme is reduced and
  not smooth (GroupSchemesOverABase §4.5, Checks).
- For `p` odd, `x² + x` has the étale zero scheme `{0, −1}`, which is not a subgroup since
  `−2 ≠ 0, −1`. Smoothness alone does not make a zero scheme a subgroup.

### 3.3 Elementary unipotent groups and `k{F}`-modules

A `k`-group is *elementary unipotent* when it is isomorphic to a closed subgroup of some `𝔾_aʳ`
(Mil15, Def. 15.45). For a finitely generated left `k{F}`-module `M`, let `U(M)` be
`Spec(Sym_k(M)/(mᵖ − F·m : m ∈ M))`, with every `m ∈ M` primitive. This is Milne's restricted
enveloping algebra of `M` (Mil15, Prop. 15.41 and its proof). Prove the following.

- `U(M)` is elementary unipotent and the map `M → P(U(M))` is bijective (Mil15, Remark 15.42,
  Lemma 15.43).
- **Theorem (Demazure–Gabriel).** `G ↦ P(G) = Hom(G, 𝔾_a)` is a contravariant equivalence from
  elementary unipotent `k`-groups to finitely generated left `k{F}`-modules, with quasi-inverse `U`
  (Mil15, Theorem 15.46; DG70, IV §3, attribution). Short exact sequences of elementary groups
  go to short exact sequences of modules. Route: `P(G″) → P(G)` is injective with image the maps
  vanishing on `G′`, by the universal property of the quotient, and the closed immersion
  `G′ → G`, a monomorphism, goes to an epimorphism `P(G) → P(G′)` under the equivalence.
- **The largest elementary quotient.** For a commutative `k`-group `G`, the `k`-subalgebra
  generated by `P(G)` is a Hopf subalgebra `B`. It is finitely generated (Mil15, 3.52, for smooth
  `G`). Route, for every `G`: for a finite set `S ⊆ P(G)` the subalgebra `k[S]` is a Hopf
  subalgebra, its generators being primitive, and the ideals `O(G)·k[S]⁺` grow with `S`. As `O(G)`
  is Noetherian, one of them, for `S_0` say, is largest. The map `B′ ↦ O(G)·B′⁺` is injective on
  Hopf subalgebras (the Takeuchi correspondence of ReductiveGroups Layer 3), so `k[S] = k[S_0]`
  for every finite `S ⊇ S_0`, and `B`, the union of the `k[S]`, is `k[S_0]`. By the same
  correspondence `B` is the ring of coinvariants of the normal Hopf ideal `O(G)·B⁺` generated by
  its augmentation ideal, that is, the coordinate ring of a quotient of `G` by a normal closed
  subgroup, a `k`-group since `B` is finitely generated. It defines a quotient `v_G : G → G^el`
  that is elementary with `P(G^el) = P(G)`. Every homomorphism `G → 𝔾_a` factors through `v_G`
  (Mil15, Lemma 15.44).
- **Perfect fields.** For `k` perfect, every elementary unipotent group is a product of copies of
  `𝔾_a`, of Frobenius kernels `α_(pʳ)`, and of an étale group of `p`-power order (Mil15,
  Prop. 15.50). The route is 2.2, which writes `P(G)` as a direct sum of cyclic modules
  `k{F}/k{F}g`. For `g ≠ 0` this module is `P(ker g)`: by the exactness in the second bullet,
  `P(ker g)` is `P(𝔾_a) = k{F}` modulo the endomorphisms of `𝔾_a` vanishing on `ker g`, and these
  form the left ideal `k{F}·g` by right division by `g` (2.1). Every nonzero `g` is `h·Fʳ` with
  `r ≥ 0` and `h` of nonzero constant coefficient. For `g = 0` the module is `P(𝔾_a)`, for
  `deg h = 0` it is `P(α_(pʳ))`, and for `r = 0` the group `ker g` is étale (1.5). For `r ≥ 1` and
  `deg h ≥ 1`, for instance
  `g = F² − F = (F − 1)·F`, the group `ker(h·Fʳ) ⊆ 𝔾_a` is an extension of the étale `ker h` by
  `α_(pʳ)` through `x ↦ x^(pʳ)`. Over a perfect field its reduced subgroup is an étale closed
  subgroup meeting the infinitesimal identity component trivially and mapping isomorphically onto
  the component group, so `ker(h·Fʳ) ≅ α_(pʳ) × ker h` and
  `k{F}/k{F}hFʳ ≅ k{F}/k{F}Fʳ ⊕ k{F}/k{F}h`. In particular every smooth connected elementary
  unipotent group is a vector group.

*Needs:* 1.4, 1.5, 2.1, 2.2; ReductiveGroups Layer 3 (quotients, Hopf subalgebras and faithful
flatness, the Takeuchi correspondence, monomorphisms are closed immersions); GroupSchemesOverABase
§4.5 (reduced subgroup over a perfect field) and §4.6 (identity component); Mathlib
`SymmetricAlgebra`, `Algebra.FiniteType.isNoetherianRing`.

**Checks.**
- `U(k{F}) = 𝔾_a`, since the relations `(Fⁱ)ᵖ = Fⁱ⁺¹` leave `k[t]`. `U(k{F}/k{F}F) = α_p`, with
  `k[t]/(tᵖ)`. `U(k{F}/k{F}(F − 1)) = ℤ/p`, with `k[t]/(tᵖ − t)`.
- `μ_p` is not elementary: `P(μ_p) = 0` (1.4) and `μ_p ≠ 1`, so the equivalence would send it to
  the zero module.
- For Rosenlicht's group `{yᵖ = x − axᵖ}`, `P` is generated by `x, y` with the single relation
  `F·y = (1 − aF)·x`.
- Over `𝔽_p`, `ker(F² − F) = Spec 𝔽_p[x]/((xᵖ − x)ᵖ)`, as `(xᵖ − x)ᵖ = x^(p²) − xᵖ`. Its identity
  component is `𝔽_p[x]/(xᵖ) = α_p`, and the constant points `c ∈ 𝔽_p` form an étale complement, so
  it is `α_p × ℤ/p`, a product of a Frobenius kernel and an étale group that is itself neither: a
  cyclic module `k{F}/k{F}g` need not correspond to a single factor.

### 3.4 Commutative groups killed by `p`

Prove the following.

- **Extensions by `𝔾_a`.** A commutative extension `0 → 𝔾_a → E → 𝔾_a → 0` over `k` splits
  exactly when `E` is killed by `p` (Con15, proof of Lemma 1.14, over `k̄`). Route. `E → 𝔾_a` is a
  `𝔾_a`-torsor over the affine line, hence trivial. A section through the origin writes the group
  law as `(x, y)(x′, y′) = (x + x′, y + y′ + c(x, x′))`, with `c` a symmetric additive 2-cocycle
  (Mil15, Prop. 16.10, Cor. 16.11). Each homogeneous component of degree `n ≥ 2` is `r_n·C_n`, by
  Lazard's lemma (Tau Ceti `TauCeti.existsUnique_eq_smul_lazardCocycle` for
  `TauCeti.lazardCocycle`), and the component of degree `1` vanishes. For `n` not a power of `p`,
  the greatest common divisor `d_n` of the `binom(n, i)`, `0 < i < n`, is `1` or a prime other
  than `p` (1.1), so it is invertible in `k`, and `C_n = d_n⁻¹((x + x′)ⁿ − xⁿ − x′ⁿ)` is a
  coboundary. Coboundaries of polynomials vanishing at `0` contribute nothing to
  `p·(x, 0) = (0, Σ_(0<m<p) c(mx, x))`, and over `ℤ`,
  `Σ_(0<m<p) C_(pᵉ)(mx, x) = (p^(pᵉ − 1) − 1)x^(pᵉ)`. So `p·(x, 0) = (0, −Σ_e r_(pᵉ) x^(pᵉ))`, and
  killing by `p` forces every `r_(pᵉ) = 0`.
- **Splitting.** An exact sequence `0 → 𝔾_aⁿ → U → W → 0` of elementary unipotent `k`-groups
  splits (Ros23, Prop. 2.4, with its citation of DG70, IV §3, 6.7). Route: by 3.3 it becomes
  `0 → P(W) → P(U) → k{F}ⁿ → 0`, and `k{F}ⁿ` is free.
- **Quotients of vector groups.** For every closed subgroup scheme `H ⊆ 𝔾_aⁿ`, `𝔾_aⁿ/H ≅ 𝔾_aᵗ` for
  some `t ≥ 0`. So `H` is the common zero scheme of `t` p-polynomials (Ros23, proof of Prop. 2.5,
  citing DG70, IV §3, 6.8). Route: `P(𝔾_aⁿ/H)` is a submodule of `k{F}ⁿ`, free by 2.2. In
  particular every quotient of `𝔾_a` by a closed subgroup scheme other than `𝔾_a` is isomorphic to
  `𝔾_a` (Con15, proof of Lemma 1.9).
- **Extensions of subgroups of `𝔾_a`.** Let `Q ⊆ 𝔾_a` be a closed subgroup scheme. Every commutative
  extension `0 → 𝔾_a → E → Q → 0` with `V_E = 0` splits (Mil15, Remark 15.47, which reduces it to
  the extension `W_2` of the Checks; DG70, IV §3, 6.6, attribution). Route. A splitting is an
  element of `P(E)` that the `k`-linear restriction `P(E) → P(𝔾_a)` sends to the coordinate of
  `𝔾_a`. The restriction commutes with field extension (1.4), so a splitting over `k̄` gives one
  over `k`, and we take `k = k̄`. `V` vanishes on the subgroups and quotients of `E`, and `p·E = 0`
  as `V_E ∘ F_E = p`. If the preimage of a closed subgroup `A ⊆ Q` splits, with section image
  `A′ ⊆ E`, and the extension `E/A′` of `Q/A` splits, then `E` splits. Either `Q = 𝔾_a`, and the
  first bullet applies, or `Q = ker(g·Fʳ)` with `g` of nonzero constant coefficient (the previous
  bullet and 1.3). In the second case take `A = α_p` and induct on `r`, as `Q/α_p ≅ ker(g·Fʳ⁻¹)`
  through `F`. For `r = 0`,
  `Q = ker g` is constant and killed by `p` (1.5), and lifts to `E(k)` of a basis of `Q(k)`, which
  exist as `k = k̄`, have order `p` and define a section. For `Q = α_p`, `E ≅ 𝔾_a × α_p` as a scheme
  (a `𝔾_a`-torsor over an affine scheme), and the law is given by a normalized symmetric cocycle
  `c ∈ k[x, x′]/(xᵖ, x′ᵖ)`. Its homogeneous components of degree `2, …, p − 1` are coboundaries and
  that of degree `p` is `r·C_p`, by Lazard's lemma as in the first bullet. The components of degree
  `d = p + 1, …, 2p − 2` vanish, since in `k[x, x′]/(xᵖ, x′ᵖ)` every homogeneous 2-cocycle
  `Σ bᵢxⁱx′^(d−i)` of such a degree `d` is zero. Indeed, in the identity
  `c(x′, x″) − c(x + x′, x″) + c(x, x′ + x″) − c(x, x′) = 0` the coefficient of
  `xⁱ·x′·x″^(d − i − 1)` is `(d − i)·bᵢ − (i + 1)·b_(i+1)`. For `i = p − 1` this gives
  `(d − p + 1)·b_(p−1) = 0`, and for `d − p < i < p − 1` both coefficients are units, so
  `b_(p−1) = b_(p−2) = … = b_(d−p+1) = 0`. So `E` is the restriction to `α_p` of the pushout
  of `W_2` along multiplication by `−r`. The Verschiebung of `W_2` is `(x, y) ↦ (0, x)`
  (Mil15, §13 j), so `V_E` is `(x, y) ↦ (0, −r·x)`, which vanishes only for `r = 0`.
- **The Verschiebung criterion.** A commutative `k`-group `G` is elementary unipotent exactly when
  its Verschiebung `V_G : G⁽ᵖ⁾ → G` vanishes (Mil15, Remark 15.47; DG70, IV §3, 6.6, attribution).
  The direction "elementary ⇒ `V_G = 0`" is naturality of `V` and `V_(𝔾_a) = 0`. For `G` smooth,
  `V_G = 0` exactly when `G` is killed by `p`, since `V_G ∘ F_G = p` and `F_G` is faithfully flat
  (Mil15, Cor. 13.55). The converse for smooth `G` is the next bullet. For general `G`, reduce to
  `k = k̄`, as `V_G` and `v_G` commute with field extension (1.4). Then `G_red` is smooth,
  commutative and killed by `p`, hence elementary by the next bullet. The finite quotient
  `G/G_red` has zero Verschiebung, so its Cartier dual has zero Frobenius. The dual algebra of
  `O(G/G_red)` is therefore local, which says that `O(G/G_red)` is coconnected. So `G/G_red` is
  unipotent, and so is `G`, an extension of it by the elementary `G_red` (ReductiveGroups
  Layer 5). Induct on the length of a series of `G` whose
  subquotients are closed subgroups of `𝔾_a` (ReductiveGroups Layer 5). For `N ⊆ G` elementary
  with `G/N ⊆ 𝔾_a`, the pushout of `G` along each coordinate `N → 𝔾_a` is a quotient of
  `G × 𝔾_a`, so it has zero Verschiebung and splits by the previous bullet. The coordinates of an
  embedding `N ⊆ 𝔾_aʳ` therefore extend to `G`, and with `G → G/N ⊆ 𝔾_a` they embed `G` in
  `𝔾_a^(r+1)`.
- **Smooth groups killed by `p` (Tits).** Every smooth commutative `k`-group `G` killed by `p` is
  elementary unipotent, so it embeds in a vector group (Con15, Lemma 1.14, first assertion; Oes84,
  V 4.1 c), p. 59). If `k` is perfect and `G` connected, `G ≅ 𝔾_aⁿ` (Mil15, Prop. 15.52; Con15,
  Lemma 1.14, last assertion; Cor. 2.8). Route. `v_G` commutes with field extension (1.4), so take
  `k = k̄`. Then `G = G° × (ℤ/p)ᵐ`, as the component group is constant and killed by `p`. Use
  induction on `dim G°`. A nonzero `φ : G° → 𝔾_a` exists because `G°` is unipotent (ReductiveGroups
  Layer 5). Indeed, the decomposition `G = G_u ⋊ T` of ReductiveGroups Layer 5 writes the smooth
  connected commutative `G°` as `G°_u × T` with `T` a torus, and a torus killed by `p` is trivial,
  its character lattice being torsion-free (ReductiveGroups Layer 4). Let `N′` be the reduced
  identity component of `ker φ`. By induction `N′ ≅ 𝔾_aⁿ⁻¹`, and `G°/N′` is smooth, connected,
  commutative, killed by `p`, of dimension `1`. Show that this quotient is `𝔾_a`. Its largest
  elementary quotient is a smooth connected elementary group of dimension `1`, hence `𝔾_a` by 3.3.
  Suppose the kernel `K′` of that quotient is nontrivial. Push the extension out along a nonzero
  `K′ → 𝔾_a`. The result is a commutative extension of `𝔾_a` by `𝔾_a` killed by `p`. It splits by
  the first bullet, so some homomorphism to `𝔾_a` does not vanish on `K′`. This is absurd. Finally
  `0 → 𝔾_aⁿ⁻¹ → G° → 𝔾_a → 0` splits after pushing out along each coordinate.
- **Perfect fields.** For `k` perfect, the only smooth connected unipotent group of dimension one is
  `𝔾_a` (Mil15, Cor. 15.51). Route: it maps onto `𝔾_a` with finite kernel (ReductiveGroups Layer 5).
  Commutators and `p`-th powers then land in the finite kernel along connected families through
  `1`, so the group is commutative and killed by `p`, and the previous bullet applies.

*Needs:* 3.3, 2.2, 1.1, 1.3, 1.4, 1.5; FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.1 (`F_G`,
`V_G`, naturality and base change, `V_G ∘ F_G = p`, and for finite `G` the Verschiebung as the
Cartier dual of the Frobenius of the dual); SchemeAndStackFoundations §1.15 (torsors), §2.6 and
§2.10 (quasi-coherent cohomology of affine schemes, for the triviality of `𝔾_a`-torsors);
ReductiveGroups Layers 3, 4 and 5; GroupSchemesOverABase §4.5 (reduced subgroup over a perfect
field) and §4.6 (identity component); Tau Ceti `TauCeti.existsUnique_eq_smul_lazardCocycle`,
`TauCeti.lazardCocycle`, `MvPolynomial.IsAddCocycle₂`,
`AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom`.

**Checks.**
- Let `W_2` be `𝔸²` with the law `(x, y)(x′, y′) = (x + x′, y + y′ − C_p(x, x′))`, the Witt
  vectors of length two. It is a commutative extension of `𝔾_a` by `𝔾_a` with `r_p = −1`, so
  `p·(x, 0) = (0, xᵖ) ≠ 0`. It does not split: the extension bullet needs the hypothesis.
- The preimage of `α_p` in `W_2` is a commutative extension of `α_p` by `𝔾_a` killed by `p`, as
  `p·(x, y) = (0, xᵖ) = 0` there, and it does not split. A section `x ↦ (x, h(x))` would need
  `h(x + x′) − h(x) − h(x′) = −C_p(x, x′)` in `k[x, x′]/(xᵖ, x′ᵖ)`, where `h` has degree `< p`, so
  the left side has no component of degree `p`, while `C_p` has the coefficient `1` at `x·x′^(p−1)`.
  Its Verschiebung `(x, y) ↦ (0, x)` is nonzero: for a nonsmooth `Q` the bullet on extensions of
  subgroups of `𝔾_a` needs `V_E = 0`, not only `p·E = 0`.
- `𝔾_a/α_p ≅ 𝔾_a` by `F`, and `𝔾_a/(ℤ/p) ≅ 𝔾_a` by `xᵖ − x`: here `t = 1`. For `H = 𝔾_a`, `t = 0`.
- `μ_p` is commutative, killed by `p` and not smooth. Its Verschiebung is an isomorphism, being
  Cartier dual to the Frobenius of `ℤ/p`, so it is not elementary.

### 3.5 Embeddings as hypersurfaces

Let `G` be a smooth commutative `k`-group killed by `p`, of dimension `n`. Prove the following.

- `G` has an étale isogeny onto a vector group (Con15, Lemma 1.14). Route: choose a linear
  structure on a vector group `V ⊇ G` (3.4), and a linear subgroup `W` whose Lie algebra is
  complementary to `Lie(G)`. Then `G → V/W` is étale.
- If `k` is infinite, `G` is isomorphic to a codimension-one subgroup of `𝔾_aⁿ⁺¹`, hence to the
  zero scheme of a separable p-polynomial in `n + 1` variables (Con15, Prop. 1.17; Oes84, V 4.1 c),
  with `n = dim G + 1` there). If `k` is finite and `G` connected, the same holds because `G` is a
  vector group (Con15, the sentence after Prop. 1.17). Route: project from a `k`-point outside
  `Lie(G) ∪ 𝔾_m·G`, which exists since `V(k)` is dense for infinite `k`.
- For `k` infinite and `G = f⁻¹(0)` as above, `G` is connected exactly when `f` is irreducible over
  `k`, and exactly when `f` is absolutely irreducible (Con15, Example 2.5).

*Needs:* 3.1, 3.2, 3.4; ReductiveGroups Layers 2 and 3 (Lie algebras, quotients);
GroupSchemesOverABase §4.6 (identity component).

**Checks.**
- `ℤ/p` is the zero scheme of `xᵖ − x` in `𝔾_a`, of codimension one, and disconnected; `xᵖ − x` is
  reducible.
- `𝔾_a ⊂ 𝔾_a²` as `y = 0` is the zero scheme of the separable p-polynomial `y`.

### 3.6 Principal parts and Tits' lemma

Prove the following.

- **Tits' lemma.** Let `V` be a vector group of dimension `n ≥ 1` and `f : V → 𝔾_a` a homomorphism.
  The following are equivalent (Con15, Lemma 1.11, for `n ≥ 1` as printed):
  1. there is a nonconstant morphism of `k`-schemes `f′ : 𝔸¹ → V` with `f ∘ f′ = 0`;
  2. for every isomorphism `h : 𝔾_aⁿ ≅ V`, the principal part of `f ∘ h` has a zero in `kⁿ` other
     than `0`;
  3. for some isomorphism `h`, `ker(f ∘ h)` contains the first factor of `𝔾_aⁿ`.

  Route: (1) ⇒ (2) by the coefficient of the top degree in `f(h(φ(t)))`. (2) ⇒ (3) by induction on
  the sum of the degrees in the principal part. A zero `(a_1, …, a_n)` gives an automorphism
  `x_r = a_r y_r`, `x_i = y_i + a_i y_r^(p^(m_r − m_i))` for `i > r`, which lowers that sum. (3) ⇒ (1)
  by the first coordinate line.
- **Descent of zeros.** If `Σ cᵢ xᵢ^(p^(mᵢ))` has a nontrivial zero over a Galois extension `K/k`,
  it has one in `kⁿ` (Con15, Lemma 1.12). The same holds for every separable extension `K/k`,
  algebraic or not (Oes84, V 7, Lemme, p. 62). Route: reduce to `K` finitely generated, use a
  separating transcendence basis, and treat a purely transcendental step by specialization. The
  conditions of Tits' lemma hold over `K` exactly when they hold over `k`, for `K/k` Galois
  (Con15, Lemma 1.13).

*Needs:* 1.1, 1.3, 3.1; Mathlib `Algebra.IsTranscendentalSeparable`, `IsTranscendenceBasis`,
`IsGalois`.

**Checks.**
- For `n = 1`, all three conditions say `f = 0`: a nonzero `f` has finite kernel, and its
  principal part `c_m x^(pᵐ)`, `c_m ≠ 0`, has only the zero `0`.
- One `h` does not suffice in (2). Take `a ∈ k ∖ kᵖ` and `f = yᵖ − x + axᵖ` on `𝔾_a²`. Its principal
  part `yᵖ + axᵖ` has no nontrivial zero in `k²`. After `h(x, y) = (x, y + xᵖ)`, the principal part
  of `f ∘ h` is `yᵖ + x^(p²)`, with the zero `(1, −1)`.
- Descent fails for inseparable extensions: `yᵖ + axᵖ` has the zero `(1, −a^(1/p))` over `k(a^(1/p))`.

### 3.7 Vector subgroups are direct factors

Prove the following (Con15, Prop. 1.15, Cor. 1.16; Oes84, V 2.3, p. 58, citing Tit67).

- Let `V = ∏_(i ≤ n) V_i` with each `V_i ≅ 𝔾_a`. Let `U ⊆ V` be a smooth subgroup such that
  `U_(k_s)` is generated by the images of morphisms `𝔸¹ → V_(k_s)` through `0`. Then some
  automorphism of `V` carries `U` onto a product of some of the `V_i`. So `U` is a vector group and
  a direct factor of `V`.
- In a smooth commutative `k`-group killed by `p`, every smooth subgroup that is a vector group is a
  direct factor.

Route: induction on `n`. The codimension-one case uses 3.2 and Tits' lemma over `k_s` with descent
(3.6). The general case uses the projection to `∏_(i ≥ 2) V_i`. The second bullet uses the
embedding of 3.4.

For a `k`-group `G`, the subgroup generated by the images of an arbitrary family of morphisms
`𝔸¹ → G` through `1` is generated by finitely many of them; the first bullet, 5.3 and 6.4 use it
in this form. Route: each finite subfamily generates a smooth connected closed subgroup
(3.8, for a finite subfamily), and these subgroups form a directed family. A
proper inclusion of smooth connected closed subgroups raises the dimension, since a smooth
connected `k`-group is integral, and the dimension is at most `dim G`. So the family has a largest
member. Every map of the family factors through it, and it lies in every closed subgroup through
which they all factor.

*Needs:* 3.2, 3.4, 3.6, 3.8; for the Checks only, 5.1 and 5.3.

**Checks.**
- Rosenlicht's subgroup `U = {yᵖ = x − axᵖ} ⊂ 𝔾_a²`, `a ∉ kᵖ`, is smooth but not a direct factor:
  a direct factor of a vector group is a vector group, and `U ≇ 𝔾_a` since `U` has (W) (5.1). The
  hypothesis on images of `𝔸¹` fails for it, also over `k_s` (5.3).

### 3.8 Subgroups generated by morphisms

This section belongs in ReductiveGroups Layer 3 and is stated here, over any field `k`, for 3.7,
5.3, 6.2, 6.4, 6.6 and 8.2. Let `G` be a group scheme of finite type over `k` and `f_i : X_i → G`
finitely many morphisms from geometrically reduced `k`-schemes of finite type. Let `f : X → G` be
`f_i` on one copy of each `X_i` and `f_i⁻¹` on another, and let `f_n : Xⁿ → G` be
`(x_1, …, x_n) ↦ f(x_1)⋯f(x_n)`, with `f_0 = 1`. Prove the following.

- The `f_i` all factor through a smallest closed subgroup `H ⊆ G`, the subgroup they *generate*.
  It is the closure of the union of the images of all the `f_n`, with its reduced structure. `H` is
  smooth, its formation commutes with field extension, and it is connected when every `X_i` is
  geometrically connected with a point mapped to `1` (Mil15, Prop. 2.24–2.29).
- If the family is nonempty and every `X_i` is geometrically connected with a point mapped to `1`,
  then `f_n : Xⁿ → H` is surjective, hence schematically dominant, for every large `n`. Route: over
  `k̄`, for an irreducible component `C` of some `X_i` and `c ∈ C(k̄)`, the maps
  `x ↦ f_i(x)f_i(c)⁻¹` and `x ↦ f_i(c)f_i(x)⁻¹` on `C` take the value `1` at `c`, and their images
  lie in that of `f_2`. Take a finite product `P` of such images whose closure has the largest
  dimension. That closure is irreducible and stable under right multiplication by each of these
  images, which come in inverse pairs, so it is a closed subgroup. Following chains of components
  of `X_i` from the point over `1` shows that it contains every `f_i(X_i)`, so it is `H`. As `P` is
  constructible and dense in `H`, `P·P = H`, and the image of `f_n` grows with `n` since
  `1 ∈ f(X)`.

*Needs:* ReductiveGroups Layers 0 and 3 (base change, closed subgroups and images).

**Checks.**
- `Spec k[t]/(tᵖ) ⊂ 𝔾_a` generates `α_p`, not smooth; `1 ∈ 𝔾_a(k)` generates `ℤ/p`, not connected.
- A fixed length does not suffice in general. For `t ∈ k^×` of infinite order, such as `t ∈ 𝔽_p(t)`,
  the point `t ∈ 𝔾_m(k)` generates `𝔾_m`, since an infinite set of points of a curve is dense. The
  image of `f_n` is the finite set `{t^(n−2j) : 0 ≤ j ≤ n}`; here `Spec k` is geometrically
  connected, with no point mapped to `1`. For `Spec k ⊔ Spec k` mapped to `1` and `t`, which has
  such a point but is not connected, the image of `f_n` is `{t^m : |m| ≤ n}`, again finite.

### Examples

- `𝔾_a² ⊃ {yᵖ = x}` is a vector group: `y` identifies it with `𝔾_a`, and it is the graph of `F`.
- `𝔾_a^(n+1) ⊃ {x_0 + x_1ᵖ + … + x_nᵖ = 0}` is a vector group, isomorphic to `𝔾_aⁿ` through
  `(x_1, …, x_n)`.

### Dependencies

Layers 1–2; ReductiveGroups Layers 0, 2, 3, 4 and 5; FiniteFlatGroupsAndIntegralPadicHodgeTheory
§R07.1.1; SchemeAndStackFoundations §§1.15, 2.6, 2.10; GroupSchemesOverABase §§4.5–4.6; Tau Ceti
symmetric cocycles.

## Layer 4: Split unipotent groups

### 4.1 Property (S) and its permanence

Prove the following.

- A `k`-group with (S) is smooth, connected and unipotent (Mil15, Def. 15.55 and the sentence after
  it). `𝔾_aⁿ` has (S).
- If `f : U′ → U` is a surjective homomorphism of smooth connected unipotent groups and `U′` has
  (S), then `U` has (S) (Con15, Lemma 1.9; Bor91, 15.4, attribution). Route: the images of a
  composition series of `U′` form one for `U` whose quotients are quotients of `𝔾_a`, hence `𝔾_a`
  or trivial (3.4, the bullet on quotients of vector groups).
- `U_n`, the upper unitriangular group (Tau Ceti `TauCeti.UpperUnitriangular.groupScheme`), has (S)
  through its filtration by root heights (Mil15, 15.59).
- Every nontrivial unipotent `k`-group has a nonzero homomorphism to `𝔾_a`. This is the first term
  of its central series with quotients in `𝔾_a` (Mil15, Prop. 15.24; ReductiveGroups Layer 5).

*Needs:* 3.4; ReductiveGroups Layers 3 and 5; Tau Ceti `TauCeti.UpperUnitriangular.groupScheme`.

**Checks.**
- `𝔾_m` has no composition series with quotients `𝔾_a`: it is not unipotent.
- `α_p` is unipotent and not smooth, so it does not have (S).

### 4.2 Scheme structure and torsors

Prove the following.

- For a normal smooth closed subgroup `N` of a `k`-group `G`, the quotient map `G → G/N` is smooth.
  Route: `G ×_(G/N) G ≅ G × N`, and smoothness is fpqc local on the base.
- If `N ≅ 𝔾_a` is normal in a smooth `G`, then `G → G/N` has a section that is a morphism of
  `k`-schemes (Oes84, V 2.4, p. 58; KMT74, p. 147, attribution). Route: it is a `𝔾_a`-torsor over
  the affine scheme `G/N`, and `H¹` of an affine scheme with coefficients in `𝔾_a` vanishes.
- A `k`-group with (S) of dimension `n` is isomorphic to `𝔸ⁿ` as a `k`-scheme. Every étale torsor
  under it over an affine `k`-scheme is trivial (Con15, Cor. 3.9 and its proof).
- For a finite extension `k′/k` and a `k′`-group `G′` with (S), the Weil restriction
  `Res_(k′/k) G′` has (S) (Oes84, V 2.5, p. 58; Mil15, 15.60). Route: `Res(𝔾_a) ≅ 𝔾_a^[k′:k]`. The
  scheme sections above make `Res` of each step of the composition series surjective on points,
  and `Res` is left exact on points.

*Needs:* 4.1; ReductiveGroups Layer 3 (quotients, faithful flatness); SchemeAndStackFoundations
§0.11 (smoothness is fpqc local on the base), §1.15 (torsors), §2.6, §2.9, §2.10 (vanishing of
`H¹(X, O_X)` for affine `X` and its comparison with étale and fppf cohomology of `𝔾_a`);
ReductiveGroupsPartII RG2.0a.1–RG2.0a.2 (Weil restriction of group schemes, preservation of
smoothness and closed immersions); for the Checks only, 5.1.

**Checks.**
- `U_2 ≅ 𝔾_a ≅ 𝔸¹` and `U_3 ≅ 𝔸³` as schemes. Rosenlicht's group is not isomorphic to `𝔸¹`, as it
  is wound (5.1).

### 4.3 Perfect fields, purely inseparable splitting and Frobenius twists

Prove the following.

- Over a perfect field every smooth connected unipotent group has (S) (Oes84, V 2.2, p. 58; Mil15,
  15.57; Bor91, 15.5, attribution). Route: replace the terms of the central series of
  ReductiveGroups Layer 5 by their reduced identity components, which are normal subgroups over a
  perfect field. The quotients are smooth connected groups of dimension at most one with a finite
  kernel map to `𝔾_a`, hence trivial or `𝔾_a` (3.4).
- Every smooth connected unipotent `k`-group acquires (S) over a finite purely inseparable extension
  of `k` (Oes84, V 2.2; Mil15, 15.57). Route: over the perfect closure, and descend the composition
  series to a finite stage.
- If `U` acquires (S) over a purely inseparable `k′` with `k′^(pⁿ) ⊆ k`, then its `n`-fold Frobenius
  twist `U^(pⁿ)` has (S) over `k` (Con15, Exercise U.8(i)). Route: the `pⁿ`-power map of `k` factors
  through `k ⊆ k′` and the ring map `k′ → k`, `x ↦ x^(pⁿ)`, so `U^(pⁿ)` is a base change of `U_(k′)`.
- The relative Frobenius `F_(U/k, n) : U → U^(pⁿ)` is a finite flat surjective homomorphism when `U`
  is smooth (Con15, Exercise U.8(ii)). This gives a second route to the fourth bullet of 4.1 for
  smooth connected `U`.

*Needs:* 3.4, 4.1; ReductiveGroups Layer 5; GroupSchemesOverABase §§4.5–4.6;
SchemeAndStackFoundations §0.9 (limits of schemes), §0.29 (scheme Frobenius); Tau Ceti
`AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom`; Mathlib `PerfectField`, `perfectClosure`.

**Checks.**
- Rosenlicht's group acquires (S) over `k(a^(1/p))`: there `(y + a^(1/p)x)ᵖ = x`, so `y + a^(1/p)x`
  is a coordinate. Its Frobenius twist is `{yᵖ = x − aᵖxᵖ}`, which is `𝔾_a` over `k` with
  coordinate `y + ax`.

### 4.4 The commutative case killed by `p`

Prove that a smooth commutative `k`-group killed by `p` has (S) exactly when it is isomorphic to
some `𝔾_aⁿ` (Oes84, V 2.3, p. 58; Mil15, 15.58). Route: the last term of a composition series is a
subgroup `≅ 𝔾_a`, which is a direct factor by 3.7. Induct.

*Needs:* 3.7, 4.1.

**Checks.**
- The group `W_2` (3.4, Checks) has (S) and is not `𝔾_a²`: it is not killed by `p`.

### 4.5 Embeddings into split groups

Prove the following (Oes84, V 4.1–4.2, pp. 59–60; Mil15, 15.66).

- Every smooth unipotent `k`-group is isomorphic to a closed subgroup of a group with (S), for
  instance some `U_n` (ReductiveGroups Layer 5).
- If the group is commutative, the ambient group can be taken commutative. Route (Gabber, in
  Oes84, V 4.1): inside `U_n`, the `k̄`-span of the `g − 1` for `g ∈ G(k̄)` is a subspace of
  `M_n(k̄)` stable under multiplication, as `(1 − γ)(1 − δ) = (1 − γ) + (1 − δ) − (1 − γδ)`, and
  commutative. It is defined over `k_s`, as `G(k_s)` is dense in `G`, and, being Galois-stable,
  descends to a `k`-subspace `V`. Then `1 + V` is a commutative subgroup with (S).
- If the group is commutative and killed by `p`, the ambient group can be taken to be `𝔾_aⁿ`, with
  `n = dim G + 1` when `k` is infinite (3.4, 3.5).

The ambient group cannot in general be chosen with the subgroup normal; this is 6.3.

*Needs:* 3.4, 3.5, 4.1; ReductiveGroups Layer 5; SchemeAndStackFoundations §0.11 (closed
subschemes with descent data descend) and §1.24 (Galois descent of affine schemes); density of
separable points (Tau Ceti `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`, over `k_s`).

### Examples

- `U_3` has (S), with composition series through its centre `Z ≅ 𝔾_a`.
- `Res_(k′/k) 𝔾_a ≅ 𝔾_a^[k′:k]` for every finite `k′/k`.

### Dependencies

Layers 1–3; ReductiveGroups Layers 3 and 5; ReductiveGroupsPartII RG2.0a.1–RG2.0a.2;
SchemeAndStackFoundations §§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10; GroupSchemesOverABase
§§4.5–4.6; Tau Ceti density of separable points.

## Layer 5: Wound commutative groups and forms of `𝔾_a`

### 5.1 Property (W)

Prove the following.

- (W) is equivalent to: every morphism of pointed `k`-schemes `(𝔸¹, 0) → (U, 1)` is trivial (Con15,
  after Def. 2.1).
- If `1 → G′ → G → G″ → 1` is exact and `G′`, `G″` have (W), so does `G`. A closed subgroup of a
  group with (W) has (W) (Oes84, V 3.5, p. 59; Mil15, 15.65). Route: the kernel of
  evaluation at `0` on `G(k[x])` maps to that of `G″`, and the kernel of `G(R) → G″(R)` is `G′(R)`.
- Over a perfect field, a smooth unipotent group has (W) exactly when it is finite. The only smooth
  connected unipotent group with (W) is trivial (Oes84, V 3.1, p. 58; Mil15, 15.62; Con12, the
  paragraph after Def. 7.1.1). Route: 4.3.
- In characteristic zero a nontrivial smooth connected unipotent group contains `𝔾_a`, so it does
  not have (W) (Con15, Remark 2.3; AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent
  groups and their homogeneous quotients in characteristic zero', (a)).
- A group with (S) and (W) is trivial.
- A smooth connected subgroup of a group with (S) need not have (S): Rosenlicht's group (the first
  Check below) lies in `𝔾_a²`.

*Needs:* 3.6, 4.1, 4.3; ReductiveGroups Layer 3; AnabelianGeometryAndNonabelianChabauty, Layer 2,
'Unipotent groups and their homogeneous quotients in characteristic zero', (a); for the Checks
only, 5.2.

**Checks.**
- **Rosenlicht's group** (Con15, Examples 1.4 and 2.4; Ros57, p. 46, attribution). For `a ∈ k ∖ kᵖ`,
  `U = {yᵖ = x − axᵖ} ⊂ 𝔾_a²` is smooth, connected, unipotent, of dimension `1`, and has (W). Its
  principal part `yᵖ + axᵖ` has no nontrivial zero in `k²`, so (W) follows from Tits' lemma (3.6).
  Over `k(a^(1/p))` it is `𝔾_a`. The projection `y` is an étale isogeny onto `𝔾_a`, so a quotient of
  a group with (W) by a finite étale subgroup can have (S).
- **The conic** (Con15, Remark 3.6). For `p = 2`,
  `t ↦ (1/(t² − a), t/(t² − a))` is a nonconstant morphism to `U` from the complement in `𝔸¹` of
  `t² = a`. Indeed `x − ax² = (t² − 2a)/(t² − a)² = t²/(t² − a)²` in characteristic `2`.
- **Oesterlé's examples** (Oes84, V 3.4–3.5, p. 59). For `t ∈ k ∖ kᵖ`,
  `G = {xᵖ − tyᵖ = x} ⊂ 𝔾_a²` has (W). Its first projection is an inseparable isogeny with kernel
  `α_p`, and its second a separable isogeny with kernel `ℤ/p`. The group
  `{x^(p²) + tᵖy^(p²) + tzᵖ = x} ⊂ 𝔾_a³` has (W). Its connected subgroup `z = 0` has quotient `𝔾_a`.
- `𝔾_m` has (W) and is not unipotent. `α_p` has (W) and is not smooth: `α_p(k[x]) = 0` since `k[x]`
  is reduced.

### 5.2 The hypersurface criterion

Let `G` be a smooth commutative `k`-group killed by `p`, of dimension `n`. Prove the following
(Oes84, V 6.3, p. 61, citing Tit67; Con15, Example 2.5).

- If `G` is the zero scheme in `𝔾_aⁿ⁺¹` of a separable p-polynomial whose principal part has no zero
  in `kⁿ⁺¹` other than `0`, then `G` has (W). Route: Tits' lemma (3.6), (1) ⇒ (2), with `h` the
  identity.
- Conversely, if `k` is infinite and `G` has (W), then `G` is isomorphic to such a zero scheme.
  Route: by 3.5, `G = f⁻¹(0)`. While the principal part has a nontrivial zero, the automorphism of
  Tits' lemma lowers its degree sum. A variable dropping out would put a coordinate line in `G`.
- So over an infinite field, the smooth connected commutative groups killed by `p` with (W) are, up
  to isomorphism, the zero schemes of the absolutely irreducible separable p-polynomials whose
  principal part has no nontrivial zero in `k`.

*Needs:* 3.5, 3.6.

**Checks.**
- Over a perfect field, a principal part in two or more variables always has a nontrivial zero,
  since every element is a `pᵐ`-th power. So only zero schemes in `𝔾_a` occur, which are finite.
  This agrees with 5.1.
- `x` in one variable: zero scheme `{0}`, the trivial group, with (W).

### 5.3 Tits' decomposition of commutative groups killed by `p`

Let `U` be a smooth connected commutative `k`-group killed by `p`. Prove the following (Con15,
Theorem 2.6, Cor. 2.7, Cor. 2.8).

- `U = V × W` with `V` a vector group and `W` smooth connected unipotent with `W_(k_s)` wound. `V`
  is unique: `V_(k_s)` is generated by the images of the morphisms `𝔸¹ → U_(k_s)` through `1`. `W` is
  unique up to isomorphism, as `W ≅ U/V`. The complement `W` need not be unique.
- `U` has (W) exactly when `U_(k_s)` has (W), and exactly when there is no nonzero homomorphism
  `𝔾_a → U`. `U` is a vector group exactly when `U_(k_s)` is. Over a perfect field `U` is a vector
  group.
- For every separable extension `K/k`, algebraic or not, `U` has (W) exactly when `U_K` has (W)
  (Oes84, V 7, Proposition and Lemme, pp. 61–62; Con15, Prop. 3.2). Route: for infinite `k`, 5.2
  and the descent of zeros (3.6). For finite `k`, 3.4.

Route for the first bullet: the subgroup of `U_(k_s)` generated by pointed images of `𝔸¹`, which
finitely many of them already generate (3.7), is Galois-stable, so it descends. It is a vector
group and a direct factor by 3.7.

*Needs:* 3.4, 3.6, 3.7, 5.2; SchemeAndStackFoundations §0.11 and §1.24 (Galois descent of closed
subschemes and of affine schemes); 3.8, Tau Ceti density of separable points.

**Checks.**
- For `U = 𝔾_a² × R` with `R` Rosenlicht's group, `V = 𝔾_a²`. The complement `R` is not unique,
  since `Hom(R, 𝔾_a²) ≠ 0` (for instance `y`).

### 5.4 Forms of vector groups

Prove that every smooth connected commutative `k`-group killed by `p` is a form of some `𝔾_aⁿ`.
It becomes a vector group over a finite purely inseparable extension of `k` (Mil15, 15.52–15.53,
15.57). Route: 3.4 over the perfect closure, and descent to a finite stage.

*Needs:* 3.4, 4.3; SchemeAndStackFoundations §0.9.

### 5.5 Forms of `𝔾_a`

Prove the following (Rus70).

- Every form of `𝔾_a` is isomorphic to some `(Fⁿ, τ)` with `τ ∈ k{F}` of nonzero constant
  coefficient. Every such `(Fⁿ, τ)` is a form of `𝔾_a` (`exists_baseChange_iso_additiveGroup_iff`;
  Rus70, Theorem 2.1, p. 530; Mil15, Example 15.54). In Lean, `(Fⁿ, τ)` is the quotient of
  `O(𝔾_a²) = SymmetricAlgebra k (Fin 2 → k)` by a Hopf ideal whose underlying ideal is generated
  by `y^(pⁿ) − twistedEval p τ x`, a primitive element. Route: some
  Frobenius twist of the form is `𝔾_a`, so over `K = k^(p^(−n))` for some `n` the coordinate ring
  becomes `K[t]` with `t` primitive. Expanding `t` in a basis of `K` over `k` gives primitive
  elements `yᵢ` of the coordinate ring over `k`, and `x = t^(pⁿ)` lies in it. Each `yᵢ^(pⁿ)` is a
  p-polynomial in `x`, and for a `yᵢ` that is a separating variable this reads `y^(pⁿ) = ev(τ)(x)`
  with `τ` of nonzero constant coefficient.
- A form of `𝔸¹` has a unique minimal splitting field, finite and purely inseparable over `k`
  (Rus70, Lemma 1.1, p. 528).
- **Isomorphism criterion.** For `n_1 ≤ n`, `(Fⁿ, τ) ≅ (F^(n_1), τ_1)` exactly when there are
  `ρ ∈ k{F}` of nonzero constant coefficient, `σ ∈ k{F}` and `c ∈ k^×` with
  `τ_1⁽ᵐ⁾ = (ρ⁽ⁿ⁾·τ + Fⁿ·σ)·c⁻¹`, where `m = n − n_1` and `τ_1⁽ᵐ⁾` is the coefficient twist of the
  Conventions. For `n ≥ 1` one may take
  `deg ρ < n`, since `ρ⁽ⁿ⁾·τ` changes by an element of `Fⁿ·k{F}` when `ρ` changes by one of
  `k{F}·Fⁿ` (Rus70, Prop. 2.3, p. 532, where the bound is written as the degree `pⁿ⁻¹` of `ρ` as a
  polynomial).
- **Triviality.** `(Fⁿ, τ) ≅ 𝔾_a` exactly when `τ·c` has all its coefficients in `k^(pⁿ)` for some
  `c ∈ k^×`. For `τ = 1 + a_1F + … + a_mFᵐ`, the minimal splitting field is
  `k(a_1^(p⁻ⁿ), …, a_m^(p⁻ⁿ))` (Rus70, Cor. 2.3.1, p. 533).
- `Θᵐ(Fⁿ, τ) = (Fⁿ⁻ᵐ, τ)` for `0 ≤ m ≤ n`, where `Θᵐ` is the `m`-fold Frobenius twist (Rus70,
  Cor. 2.3.2, p. 533).
- A form of `𝔾_a` has (W) exactly when it is not isomorphic to `𝔾_a` (Mil15, 15.63). Route: a
  nonconstant pointed `𝔸¹ → G` gives a nonzero `𝔾_a → G` by 5.3, which is onto by dimension, and
  a quotient of `𝔾_a` is `𝔾_a` (3.4).

*Needs:* 1.2, 1.4, 1.5, 3.4, 4.3, 5.3; SchemeAndStackFoundations §0.29 (Frobenius twist); Tau Ceti
`TauCeti.FiniteTypeCommHopfAlgCat.baseChange`, `CommHopfAlgCat.quotient`.

**Checks.**
- Rosenlicht's group is `(F, 1 − aF)`. For `c ∈ k^×`, `(1 − aF)·c = c − acᵖF` has coefficients in
  `kᵖ` only if `a ∈ kᵖ`. So it is not `𝔾_a`, and its minimal splitting field is `k(a^(1/p))`.
- For `a = bᵖ` with `b ∉ kᵖ`, `(F², 1 + aF) = (F², (1 + bF)⁽¹⁾) ≅ (F, 1 + bF)` by the isomorphism
  criterion with `ρ = 1`, `σ = 0`, `c = 1`. It is a nontrivial form.
- `(F⁰, τ)` is the graph `y = τ(x)`, which is `𝔾_a`. `(Fⁿ, 1)` is `𝔾_a` with coordinate `y`.

### 5.6 Classification of forms of `𝔾_a`, base change and endomorphisms

Let `E(k, n)` be the set of isomorphism classes of forms `G` with `Θⁿ G ≅ 𝔾_a`. Let
`U_n = (k{F}/k{F}Fⁿ)^×` (1.6) and `V_n = U_n × k^×`. Prove the following.

- `(ρ, c)·τ = (ρ⁽ⁿ⁾·τ·c⁻¹ mod Fⁿk{F})` is an action of `V_n` on the classes of separable elements
  modulo `Fⁿk{F}`. `τ ↦ (Fⁿ, τ)` induces a bijection from its orbit set onto `E(k, n)`, compatible
  with field extension (Rus70, §2.4 and Theorem 2.5, pp. 533–534).
- For `n = 1`, choose a `kᵖ`-linear complement `W_0` of `kᵖ` in `k` and copies `W_i = W_0`,
  `i ≥ 1`. Then `E(k, 1) ≅ (⊕_(i ≥ 1) W_i)/k^×`: the class of `(F, 1 + Σ aᵢFⁱ)` corresponds to the
  components of the `aᵢ` in `W_0`, and `c ∈ k^×` acts on `W_i` by multiplication by
  `c^(p(1 − pⁱ))`, an element of `kᵖ` (Rus70, after Theorem 2.5, p. 534). Route: every form is
  `(F, τ)` with `τ` of constant coefficient `1`, and the elements of `U_1 × k^×` keeping the
  constant coefficient `1` are the `(c, cᵖ)`, which send `τ` to `cᵖ·τ·c⁻ᵖ`. This multiplies the
  coefficient `aᵢ` of `Fⁱ` by
  `cᵖ·c^(−p^(i+1)) = c^(p(1 − pⁱ))`, and modulo `F·k{F}` each `aᵢ` matters modulo `kᵖ`.
- For a field extension `K/k`, the base change `E(k) → E(K)` is surjective when `K/k` is purely
  inseparable. It is injective when `K/k` is separable and `k` is algebraically closed in `K`
  (Rus70, Prop. 2.6, p. 534).
- For a form `G ≇ 𝔾_a`, `End_k(G)` is a finite subfield of `k`. If `End_(k_s)(G_(k_s)) = 𝔽_q`, then
  `End_K(G_K) = K ∩ 𝔽_q` for `k ⊆ K ⊆ k_s` (Rus70, Theorem 3.1, p. 536). The `k_s/k`-forms of `G`
  are classified by `H¹(k, μ_(q−1)) = k^×/(k^×)^(q−1)` (Rus70, Cor. 3.1.1, p. 537).

*Needs:* 1.6, 2.1, 5.5; SchemeAndStackFoundations §1.24 (Galois descent), §2.11 (Kummer and Hilbert
90); Tau Ceti density of separable points.

**Checks.**
- Rosenlicht's group `(F, 1 − aF)`, `a ∉ kᵖ`: in Russell's normal form the only exponent of `F` is
  `1`, so `End_k = k ∩ 𝔽_p = 𝔽_p` (Rus70, proof of Theorem 3.1). Since `a ∉ k_sᵖ`, also
  `End_(k_s) = 𝔽_p`, and its `k_s/k`-forms are classified by `k^×/(k^×)^(p−1)`.
- **The exponent of the action for `n = 1`.** Take `p = 2`, `k = 𝔽_2(t)`, `W_0 = t·k²`, `c = t` and
  `i = 1`. The multiplier `c^(p(1 − pⁱ)) = t⁻²` sends `t ∈ W_1` to `t⁻¹ = t·(t⁻¹)² ∈ W_0`. The
  plausible wrong multiplier `c^(1 − pⁱ) = t⁻¹` would send it to `1 ∈ k²`, outside `W_0`, so it
  does not act on `W_1`.

### 5.7 Torsors under forms of `𝔾_a`

Prove the following (Rus70, Lemma 1.2, p. 529; Prop. 4.1, p. 537; the computation after it, p. 538).

- A `k`-group whose underlying scheme is a form of `𝔸¹` is a form of `𝔾_a`. Its group law is unique
  up to the choice of the origin.
- A form `X` of `𝔸¹` such that `X_(k_s)` admits a group structure is a torsor under a unique form
  `G` of `𝔾_a`. In coordinates `X = {y^(pⁿ) = b + f(x)}` and `G = {y^(pⁿ) = f(x)}` with `b ∈ k` and
  `f` a separable p-polynomial.
- For `G = (Fⁿ, τ)` with `f = ev(τ)`, the torsor classes are `H¹(k, G) ≅ k/(f(k) + k^(pⁿ))`.
  Route: compare `0 → ker y → G → 𝔾_a → 0` with `0 → ker τ → 𝔾_a → 𝔾_a → 0` through `x`, and
  use `H¹(k, 𝔾_a) = 0`.

The forms of `𝔸¹` without a group structure, and their genus (Rus70, Theorem 4.2), are not
treated.

*Needs:* 5.5, 5.6; SchemeAndStackFoundations §1.15 (torsors and torsor classes), §2.6, §2.9, §2.10
(cohomology of `𝔾_a` and comparison of topologies for smooth commutative groups).

**Checks.**
- For `G = 𝔾_a = (F⁰, 1)`, `f(x) = x` and `k/(k + k) = 0`, as `H¹(k, 𝔾_a) = 0` requires.
- For `G = (F, 1)`, `f(x) = x`, again `0`. Hence the formula depends only on the isomorphism class.

### Examples

- Over `k = 𝔽_p(t)` the groups `(F, 1 − tF)` and `(F, 1 − t²F)` (for `p ≠ 2`) are forms of `𝔾_a`
  that are not `𝔾_a`. They have the same minimal splitting field `k(t^(1/p))`.

### Dependencies

Layers 1–4; SchemeAndStackFoundations §§0.9, 0.11, 0.29, 1.15, 1.24, 2.6, 2.9, 2.10, 2.11;
AnabelianGeometryAndNonabelianChabauty, Layer 2 (a);
Tau Ceti density of separable points.

## Layer 6: Structure of smooth unipotent groups

### 6.1 The cckp-kernel

Let `G` be a smooth unipotent `k`-group. Prove the following.

- `G` has a largest smooth connected central closed subgroup killed by `p`, its *cckp-kernel*
  `cckp(G)` (Oes84, V 3.2, p. 58; Con15, Def. 3.1; Tit67, attribution). Route: the image of the
  product of two such subgroups under multiplication is another, and dimension bounds them.
- `cckp(G)` is nontrivial unless `G` is finite (Oes84, V 3.2). For connected `G ≠ 1` it contains the
  cckp-kernel of the last nontrivial term of the descending central series (Con15, after
  Def. 3.1).
- Its formation commutes with every separable algebraic extension of `k`, by Galois descent of the
  Galois-stable subgroup `cckp(G_(k_s))`. It commutes with every separable extension: `cckp(G)` is
  the identity component of the largest smooth subgroup of the `p`-torsion of the centre, and the
  largest smooth subgroup commutes with separable extensions (Con15, after Def. 3.1). Its
  formation does not commute with purely inseparable extensions in general (Con15, Exercise
  U.10(ii)).

*Needs:* ReductiveGroups Layers 3 and 5; Tau Ceti `TauCeti.CommHopfAlgCat.image`, the scheme-theoretic
centre (`TauCeti/Algebra/AlgebraicGroup/Center/`, with its base change); SchemeAndStackFoundations
§0.11, §1.24; Tau Ceti density of separable points and 6.7 (non-algebraic
separable extensions).

**Checks.**
- For `U` commutative, smooth, connected and killed by `p`, `cckp(U) = U`. For `U_3`,
  `cckp(U_3) = Z ≅ 𝔾_a`, its centre.
- For `G = ℤ/p` (finite), `cckp(G) = 1`.

### 6.2 Tits' wound criterion

Let `G` be a smooth unipotent `k`-group. Prove the following (Oes84, V 3.2, p. 59, and V 7, p. 61;
Con15, Prop. 3.2 and the paragraph after it; Mil15, 15.63).

- The following are equivalent: `G` has (W); `cckp(G)` has (W); `G` has no closed subgroup
  isomorphic to `𝔾_a`, that is, there is no surjective Hopf algebra map `O(G) → k[t]`
  (`isWound_iff_forall_not_surjective` for the first and third). For smooth connected `G` they are
  also equivalent to: `G` has no central subgroup isomorphic to `𝔾_a`; there is no nonzero
  homomorphism `𝔾_a → G`.
- If `G` has (W), so does `G/cckp(G)`.
- For every separable algebraic extension `K/k`, `G` has (W) exactly when `G_K` has (W). Arbitrary
  separable extensions are treated in 6.3.

Route. If `G_(k_s)` lacks (W), choose a pointed nonconstant `φ : 𝔸¹ → G_(k_s)`. Replace it by
`x ↦ g⁻¹φ(x)⁻¹gφ(x)`, moving down the descending central series, until its image is central. Then
replace it by `pᵉ·φ` until its image is killed by `p`. The subgroup it generates lies in
`cckp(G)_(k_s)`, which therefore lacks (W), and so does `cckp(G)` by 5.3. For the quotient,
reduce to `k = k_s`. A central `𝔾_a ⊆ G/cckp(G)` has central, `p`-torsion preimage. Otherwise
`x ↦ gxg⁻¹x⁻¹` or `x ↦ xᵖ` gives a nonconstant map `𝔸¹ → cckp(G)`.

*Needs:* 5.1, 5.3, 6.1; ReductiveGroups Layer 5 (central series); Tau Ceti derived subgroup and
its base change (`TauCeti.CommHopfAlgCat.derivedDefiningIdeal`,
`TauCeti/Algebra/AlgebraicGroup/Derived/FreeBaseChange.lean`); 3.8 and
Tau Ceti density of separable points.

**Checks.**
- `𝔾_m` has (W) and contains no `𝔾_a`, but it is not unipotent, and `𝔾_m(k[x, 1/x]) ≠ 𝔾_m(k)`.
- `𝔾_a` itself fails both sides: the identity of `k[t]` is a surjective Hopf algebra map, and
  `x ∈ 𝔾_a(k[x])` is not constant. The trivial group satisfies both: `O = k` has no surjection onto
  `k[t]`, and its only point over `k[x]` is constant.
- Rosenlicht's group (5.1) has (W) over `k` and not over the inseparable extension `k(a^(1/p))`:
  the separability hypothesis of the last bullet cannot be dropped.

### 6.3 The ascending cckp series and permanence

Let `U` be a smooth connected unipotent `k`-group with (W). Prove the following (Con15, Cor. 3.3;
Oes84, V 3.3, p. 59; Mil15, 15.64).

- Put `U_0 = 1` and let `U_(i+1)/U_i` be the cckp-kernel of `U/U_i`. The `U_i` are smooth, connected
  and normal, every `U/U_i` has (W), and `U_i = U` for large `i`. The factors `U_(i+1)/U_i` are
  smooth connected commutative groups killed by `p` with (W).
- The `U_i` are stable under every automorphism of `U` and under every action of a smooth `k`-group
  on `U`. Their formation commutes with separable extension.
- For every separable extension `K/k`, algebraic or not, a smooth unipotent `k`-group `G` has (W)
  exactly when `G_K` has (W) (Oes84, V 7 a), p. 61; Con15, Prop. 3.2). Route: (W) over `K` passes to
  `k` by definition. Conversely, for connected `G`, the factors of the series above keep (W) over
  `K` by 5.3, and extensions keep (W) (5.1). For general `G`, a `K[x]`-point lies in one
  connected component, and after extension to `K_s` a translation by a `K_s`-point moves it into
  `G°`.
- In an exact sequence `1 → G′ → G → G″ → 1` of smooth unipotent groups, (W) for `G′` and `G″` gives
  (W) for `G` (5.1). `G″` can have (S) while `G` has (W), also with `G′` connected (Oes84, V 3.5,
  Checks of 5.1).
- A smooth normal subgroup with (W) of a smooth unipotent group with (S) is central
  (Oes84, V 4.2 b), p. 60, where algebraic groups are smooth). Route: over `k_s` the subgroup keeps
  (W) (6.2) and its `k_s`-points are dense. For such a point `g`, `x ↦ xgx⁻¹` is a morphism to the
  subgroup from the split group, hence from an affine space (4.2), so it is constant. Consequently a
  non-commutative group with (W), such as Gabber's (Layer 6, Examples), is a closed subgroup of a
  group with (S) but never a normal one (Oes84, V 4.2).

*Needs:* 4.2, 4.5, 5.1, 5.3, 6.1, 6.2; ReductiveGroups Layer 3; Tau Ceti density of separable points and
6.7 (separable compatibility of the series for non-algebraic extensions);
for the example of the last bullet only, the Examples of this layer.

**Checks.**
- **Smoothness of the normal subgroup is needed.** In `U_3`, with the law
  `(a, b, c)(a′, b′, c′) = (a + a′, b + b′, c + c′ + ab′)`, let `N = {a = 0, bᵖ = 0, cᵖ = 0}`, a
  copy of `α_p × α_p`. Conjugation by `(a′, b′, c′)` sends `(0, b, c)` to `(0, b, c + a′b)`, and
  `(c + a′b)ᵖ = 0`, so `N` is normal. `N(k[x]) = 0 = N(k)` since `k[x]` is reduced, so `N` has
  (W). Over `k[ε]/(εᵖ)` the products of `(1, 0, 0)` and `(0, ε, 0)` in the two orders are
  `(1, ε, ε)` and `(1, ε, 0)`, so `N` is not central in the split group `U_3`.

### 6.4 The split part and the wound quotient

Let `G` be a smooth unipotent `k`-group. Prove the following (Oes84, V 5, p. 60, and V 7 b), p. 62;
Con15, Theorem 3.7; Mil15, 15.67; Tit67, attribution).

For a Hopf ideal `I` of `O(G)`, `IsSplitPart G I` says that `V(I)` is the largest closed subgroup
with (S): `V(I)` has (S), and `V(J) ⊆ V(I)` for every Hopf ideal `J` with `V(J)` split.

- `G` has a largest closed subgroup `G_split` with (S). It is normal, and `G/G_split` has (W).
  `G/G_split` is the largest quotient of `G` with (W). `G_split` is the only subgroup `H` with (S)
  such that `G/H` has (W).
- `G_split` is generated by the images of the morphisms `𝔸¹ → G` through `1`, and finitely many of
  them already generate it (3.7).
- As a `k`-scheme, `G ≅ G_split × G/G_split` (from 4.2, by induction on `dim G_split`). If `G` is
  commutative and killed by `p`, `G_split` is a direct factor as a group (3.7). With the first
  bullet: there is a Hopf ideal `I` with `IsSplitPart G I`, normal, whose quotient `G/V(I)` has
  (W), and `O(G) ≅ O(V(I)) ⊗_k O(G/V(I))` as `k`-algebras (`exists_isSplitPart`).
- `G_split` contains the image of every homomorphism to `G` from a group with (S). It lies in the
  kernel of every homomorphism from `G` to a smooth unipotent group with (W).
- For every separable extension `K/k`, algebraic or not, `(G_split)_K = (G_K)_split`: if
  `IsSplitPart G I`, then the base change `I_K` of `I` (Tau Ceti
  `TauCeti.CommHopfAlgCat.baseChangeHopfIdeal`) has `IsSplitPart G_K I_K`
  (`isSplitPart_baseChange`).

Route: induction on `dim G`, splitting off a central `𝔾_a` (6.2), for `G` connected. For
disconnected `G`, take `G_split = (G°)_split`. Every closed subgroup with (S) is connected, so it
lies in `G°` and hence in `(G°)_split`. The subgroup `(G°)_split` is carried to itself by every
automorphism of `G°`, in particular by conjugation by the `k_s`-points of `G`, which are dense, so
it is normal in `G`. The quotient `G/G_split` is an extension of the finite étale `G/G°` by the
wound `G°/G_split`, so it has (W) by 5.1. For the separable extension, the quotient of
`(G_K)_split` by `(G_split)_K` is a split subgroup of `(G/G_split)_K`, which has (W) by 6.3.

*Needs:* 3.7, 4.1, 4.2, 5.1, 6.2, 6.3; GroupSchemesOverABase §4.6 (identity component); Tau Ceti
`TauCeti.CommHopfAlgCat.coinvariants`, `TauCeti.CommHopfAlgCat.baseChangeHopfIdeal`;
3.8, Tau Ceti density of separable points.

**Checks.**
- **No homomorphic section** (Con15, Example 3.8). Let `U ⊂ U_3` be the preimage of Rosenlicht's
  group under `U_3 → U_3/Z = 𝔾_a²`. Then `U_split = Z`, `U/Z` is Rosenlicht's group, and
  `1 → Z → U → U/Z → 1` does not split: `Z` is the centre of `U` and `U/Z` is commutative.
- For `G = ℤ/p`, `G_split = 1`, and `G/G_split = ℤ/p` has (W).

### 6.5 Criteria by points and by rational curves

Prove the following.

- Let `G` be a smooth unipotent `k`-group. `G` has (W) exactly when `G(k[[T]]) = G(k((T)))` (Oes84,
  V 8, p. 62). Route: if `𝔾_a ⊆ G`, `k[[T]] ≠ k((T))`. Conversely, reduce to `k_s` by 6.2 and
  `G(k[[T]]) = G(k_s[[T]]) ∩ G(k((T)))`. Pass to the factors of 6.3: smooth surjections are
  surjective on `k_s[[T]]`-points, by a `k_s`-point of the closed fibre and lifting along the
  complete ring. In the hypersurface case (5.2), a coordinate of negative valuation gives a
  nontrivial zero of the principal part.
- Let `U` be smooth, connected and unipotent. `U` has (W) exactly when `U(k[x, 1/x]) = U(k)`. More
  generally, for nonzero separable `h ∈ k[x]`, exactly when `U(k[x][1/h]) = U(k)`, that is, when the
  map `U(k) → U(k[x][1/h])` is bijective (Con15, Cor. 3.4; `isWound_iff_bijective_localizationAway`,
  where separability of `h` already forces `h ≠ 0`). Separability of `h` is needed: the conic of
  5.1 (Con15, Remark 3.6).
- Let `U` be smooth, connected and unipotent. `U` has (S) exactly when `U ≅ 𝔸ⁿ` as `k`-schemes
  (Con15, Cor. 3.9). Every morphism to `U` from the complement in `𝔸^d` of a finite union of
  hyperplanes defined over `k` is constant when `U` has (W). Hence `U` has (S) exactly when such a
  complement maps dominantly to `U`. Route: on a line meeting the hyperplanes transversally the
  complement is `𝔸¹` minus the zeros of a separable polynomial, and the second bullet applies. Two
  general points lie on such a line.
- More generally, the same holds for the complement of any closed subscheme `Z ⊊ 𝔸^d` that is
  smooth on a dense open subset of `Z` (Con15, Cor. 3.9). Route: replace `U` by its wound quotient
  (6.4) and extend scalars to `k_s`. For `(v, v′)` in the open set of the next bullet, with `v, v′`
  in the complement `V`, the line through them meets `V` in `𝔸¹` minus the zeros of a separable
  polynomial, so the map is constant on it by the second bullet. Such pairs are dense in `V × V`,
  as `k_s`-points of a dense open, so the map is constant.
- **General lines are transversal.** Let `Z ⊊ 𝔸^d` be a closed subscheme that is smooth on a dense
  open subset of `Z`. There is a dense open subset `X′` of the scheme of pairs of distinct points of
  `𝔸^d` such that for every field `K ⊇ k` and every `(v, v′) ∈ X′(K)`, the line through `v` and
  `v′` meets `Z_K` in a finite étale `K`-scheme (Con15, proof of Cor. 3.9). Route, a dimension
  count over `k̄`: `Z` has dimension at most `d − 1`, and its non-smooth locus at most `d − 2`. The
  pairs whose line meets the non-smooth locus, or is tangent to `Z` at a smooth point, form a
  constructible set of dimension at most `2d − 1`: a point of the locus or of `Z`, a direction
  (`d − 1` or at most `dim Z − 1` parameters) and two points on the line. A line outside it is not
  contained in `Z` and meets `Z` only at smooth points, transversally, so the intersection is
  finite and étale.

*Needs:* 4.2, 5.2, 6.2, 6.3, 6.4; Mathlib `PowerSeries`, `LaurentSeries`, `Localization.Away`, `Polynomial.Separable`,
`Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`; Tau Ceti density of separable points (points
of smooth fibres over `k_s`, and dense `k_s`-points of the open sets of the last two bullets).

**Checks.**
- `𝔾_m(k[[T]]) ≠ 𝔾_m(k((T)))` although `𝔾_m` has (W): unipotence is needed in the first bullet.
- `ℤ/p(k[[T]]) = ℤ/p(k((T))) = 𝔽_p`, both domains: finite groups have (W).
- For Rosenlicht's group over `k((T))`, a solution with `v(x) < 0` or `v(y) < 0` makes the lowest
  terms of `yᵖ` and `axᵖ` cancel, which needs `a ∈ kᵖ`.

### 6.6 The split unipotent radical

For a smooth connected `k`-group `G`, let `R_u,k(G)` be its `k`-unipotent radical
(`TauCeti.FiniteTypeCommHopfAlgCat.unipotentRadical`) and `R_us,k(G)` the largest normal smooth
connected subgroup with (S). Prove the following.

- `R_us,k(G) = R_u,k(G)_split`, the quotient `R_u,k(G)/R_us,k(G)` has (W), and the formation of
  `R_us,k` commutes with every separable extension (Con15, Cor. 3.12). Route: `R_u,k(G)_split` is
  characteristic, hence normal, by density of `G(k_s)` after extension to `k_s`. Compatibility
  combines 6.4 with that of `R_u,k`: for separable algebraic extensions this is ReductiveGroups
  Layers 5 and 9D, and for other separable extensions it is 6.8.
- Let `G` be smooth, connected and commutative with no nontrivial smooth connected unipotent
  subgroup, and `T` its maximal torus. Then `G/T` has (W) (Con15, Example 2.9). Route: over `k_s`,
  a pointed map `𝔸¹ → G/T` lifts to `G`, the `T`-torsor over `𝔸¹` being trivial. The subgroup
  generated by a pointed map `𝔸¹ → G` is unipotent, as its projection to every `𝔾_m` factor over
  `k̄` is a unit of `k̄[x]` with value `1` at `0`.

*Needs:* 6.4; ReductiveGroups Layer 4 (tori), Layer 5 ('Radical descent and quotient comparison'),
Layer 9D (pseudo-reductive basic theory), 'Native unipotent radical'; SchemeAndStackFoundations
§1.15; Tau Ceti density of separable points, 6.8, 3.8 and
6.9 (second bullet).

**Checks.**
- **Weil restrictions of tori** (Con15, Example 2.9; Oes84, VI 5.1, p. 70). For `k′/k` finite purely
  inseparable and a `k`-torus `T`, `G = Res_(k′/k)(T_(k′))` has `R_u,k(G) = 1`, maximal torus `T`, and
  `G/T` unipotent with (W). For `k′ = k(a^(1/p))` and `T = 𝔾_m`, `G/T` has dimension `p − 1`.
- `R_us,k(U_n) = U_n`. `R_us,k(Res_(k′/k) 𝔾_m) = 1` for `k′/k` purely inseparable of degree `p`,
  since `R_u,k` of it is trivial (ReductiveGroups Layer 9D).

### 6.7 The largest smooth subgroup

This section belongs in GroupSchemesOverABase Layer 4 and is stated here, over any field `k`, for
6.1 and 6.3. Prove that a group scheme `G` of finite type over `k` has a largest smooth closed
subgroup `G^sm`, and that `(G^sm)_K = (G_K)^sm` for every separable extension `K/k`, algebraic or
not (CGP15, Appendix C, attribution). Route: for separably closed `k`, the reduced closure of `G(k)`
is smooth at the `k`-points of its dense regular locus, so it is geometrically reduced, a smooth
subgroup, containing every smooth closed subgroup, whose `k`-points are dense; Galois descent gives
every `k`. A smooth subgroup of `G_K` is defined over the function field `k(S) ⊆ K` of a smooth
`k`-variety `S`: spread it out over a dense open of `S` and specialise at its dense `k_s`-points.

*Needs:* SchemeAndStackFoundations §§0.9, 0.11, 1.24; Mathlib `AlgebraicGeometry.smooth_of_grpObj`;
Tau Ceti density of separable points.

**Checks.**
- Over `k = 𝔽_p(t)`, `G = {xᵖ = t·yᵖ} ⊂ 𝔾_a²` is reduced, but `G(k_s) = 0`, so `G^sm = 1`, not `G`.
  Over `k(t^(1/p))` the largest smooth subgroup is the line `x = t^(1/p)·y`: separability is needed.

### 6.8 The unipotent radical under separable extension

This section belongs in ReductiveGroups Layer 9D, beside its separable algebraic case, and is stated
here, over any field `k`, for 6.6. For a smooth connected affine group `G` over `k`, prove that
`R_u,k(G)_K = R_u,K(G_K)` for every separable extension `K/k`, algebraic or not (CGP15,
Prop. 1.1.9(1), attribution; Con15, before Cor. 3.12). Route: `⊆` holds for every extension, with
equality for separable algebraic ones (ReductiveGroups Layer 5, 'Radical descent and quotient
comparison'). For `⊇`, specialise `R_u,K(G_K)` as in 6.7: its fibres at `k_s`-points are smooth
connected unipotent normal subgroups of `G_(k_s)`, so lie in `R_u,k(G)_(k_s)`.

*Needs:* ReductiveGroups Layer 5; SchemeAndStackFoundations §0.9; Tau Ceti density of separable points.

### 6.9 Maximal tori over an arbitrary field

This section belongs in ReductiveGroups Layer 7 and is stated here, over any field `k` of any
characteristic, for 6.6 and 8.3. Let `G` be a smooth connected affine group scheme of finite type
over `k`. Prove that `G` has a `k`-torus `T` with `T_(k̄)` maximal in `G_(k̄)` (Mil15, Theorem 18.65;
Bor91, 18.2, attribution), and that every `k`-torus maximal among the `k`-tori of `G`, such as the
one Tau Ceti's `TauCeti.HopfIdeal.exists_isMaximalTorus` gives, is one: `T_K` is maximal in `G_K`
for every field extension `K/k` (Mil15, Prop. 18.66). Prove that a surjective homomorphism
`f : G → H` of such groups carries such a `T` onto a `k`-torus `f(T)` with `f(T)_(k̄)` maximal in
`H_(k̄)` (Mil15, Prop. 18.24, over `k̄`).

*Needs:* ReductiveGroups Layers 3, 4 and §7.1; Tau Ceti `TauCeti.HopfIdeal.exists_isMaximalTorus`.

### Examples

- **A non-commutative wound group** (Con15, Example 2.10, Gabber). For `p ≠ 2` and `a ∈ k ∖ kᵖ`, let
  `G = {x = x^(p²) + ay^(p²)}` and `C_− = {x = −(xᵖ + ayᵖ)}` in `𝔾_a²`. Both have (W): their
  principal parts `x^(p²) + ay^(p²)` and `xᵖ + ayᵖ` have no nontrivial zero (5.2). The bi-additive
  alternating cocycle `((x, y), (x′, y′)) ↦ (xx′ᵖ − xᵖx′, xy′ᵖ − x′yᵖ)` with values in `C_−` defines a
  non-commutative central extension of `G` by `C_−`, which has (W) by 5.1.
- For `U` the preimage of Rosenlicht's group in `U_3` (6.4, Checks), `U` does not have (W) and
  `U_split = Z`.

### Dependencies

Layers 3–5; ReductiveGroups Layers 3, 4, 5 and 9D, 'Native unipotent radical';
GroupSchemesOverABase §4.6; SchemeAndStackFoundations §§0.11, 1.15, 1.24; Tau Ceti image, centre,
derived subgroup, quotients, maximal tori and base change of Hopf ideals; Tau Ceti density of
separable points; ReductiveGroups Layer 7; SchemeAndStackFoundations §0.9; Mathlib
`AlgebraicGeometry.smooth_of_grpObj`.

## Layer 7: Torus actions

### 7.1 Linearisation

Let an affine `k`-group `T` of finite type act on a smooth commutative `k`-group `U` killed by `p`,
by group automorphisms. Prove that there are a finite-dimensional linear representation `V` of `T`
and a `T`-equivariant isomorphism of `U` onto a closed subgroup of the vector group of `V` (Con15,
Prop. 4.1). Route: `P(U)` is a `T`-stable subspace of `O(U)` with
`A ⊗ P(U) = P(U_A)` (1.4). A finite-dimensional `T`-stable subspace containing the coordinates
of an embedding (3.4) gives the map.

*Needs:* 1.4, 3.4; ReductiveGroups Layer 1 (comodules are unions of finite-dimensional
subcomodules).

### 7.2 Tits' decomposition under a torus

Let `T` be a `k`-torus acting on a smooth commutative `k`-group `U` killed by `p`. Prove the
following (Con15, Prop. 4.2, Theorem 4.3).

- With `V = V^T × V′` the `T`-equivariant decomposition of 7.1, `U = (U ∩ V^T) × (U ∩ V′)`.
- `U = Z_U(T) × U′` with `U′` a `T`-stable vector group carrying a linear structure for which `T`
  acts linearly. `U′` is unique and functorial in `U`. If `V^T = 0`, `U` is a vector group with a
  `T`-equivariant linear structure.

Route: over `k̄`, `v ↦ s·v − v` for a regular `s ∈ T(k̄)` projects onto `V′`. The projection
`U ∩ V′ → Lie(U ∩ V′)` is étale with `T`-stable kernel, centralized by `T`, hence trivial.

*Needs:* 7.1, 3.1; ReductiveGroups Layer 4 (tori, weight decomposition); Tau Ceti
`TauCeti.torusCommHopfAlgProperty.linearlyReductive`.

**Checks.**
- **A non-linear action** (Con15, §4 introduction). `t·(x, y) = (tx, (tᵖ − t)xᵖ + ty)` is an action of
  `𝔾_m` on `𝔾_a²`: `s·(t·(x, y)) = (stx, ((st)ᵖ − st)xᵖ + sty)`. It acts on `Lie` with the single
  weight `t`, and it is not linear. With `α(x, y) = (x, y − xᵖ)`, `α(t·α⁻¹(x, y)) = (tx, ty)`.

### 7.3 Tori act trivially on wound groups

Let `T` be a `k`-torus acting on a smooth connected unipotent `k`-group `U` with (W). Prove that the
action is trivial: its action morphism `T × U → U` is the second projection
(`action_hom_eq_snd_of_isWound`; Con15, Cor. 4.4; Tit67, attribution). Route, needing no
connectedness of centralizers. In `U ⋊ T` the centralizer of `T` is smooth (GroupSchemesOverABase
§3.5), and it is
`U^T ⋊ T`, so the fixed-point subgroup `U^T` is smooth. Its Lie algebra is `Lie(U)^T`. Extend to
`k_s`, where `T` is split. By 6.3 and complete reducibility, it suffices that `T` acts trivially on
the Lie algebra of each factor of the cckp series. A factor is commutative, killed by `p`, with
(W), so 7.2 gives `U′ = 1`. Then `U^T` is smooth of dimension `dim U` in the connected `U`, so
`U^T = U`.

*Needs:* 6.2, 6.3, 7.2; GroupSchemesOverABase §3.5 (smooth centralizers of subgroups of
multiplicative type); ReductiveGroups Layers 2 and 4; Tau Ceti semidirect products
(`TauCeti/Algebra/AlgebraicGroup/Unipotent/SemidirectProduct.lean`); Tau Ceti `TauCeti.GrpObj.Action`,
`CommHopfAlgCat.grpObj`.

**Checks.**
- `𝔾_m` acts on `𝔾_a` by `t·x = tx`, nontrivially. `𝔾_a` does not have (W).
- The weight action `t·(x, y) = (tᵖx, ty)` of `𝔾_m` on `𝔾_a²` preserves the split subgroup
  `{yᵖ = x}`. It preserves Rosenlicht's group `{yᵖ = x − axᵖ}`, `a ∉ kᵖ`, only for `t^(p² − p) = 1`:
  `(ty)ᵖ = tᵖx − a·tᵖxᵖ`, while the image point needs `tᵖx − a·t^(p²)xᵖ`. So this torus action does
  not restrict to the wound group, as 7.3 requires; the automorphism group of Rosenlicht's group is
  the finite group `𝔽_p^×` (5.6).

### Examples

- The diagonal torus of `GL_3` acts on `U_3` by conjugation, and on its centre `Z ≅ 𝔾_a` by the
  character `t_1/t_3`. `U_3` has (S), so 7.3 does not apply.

### Dependencies

Layers 1, 3, 5, 6; ReductiveGroups Layers 1, 2 and 4; GroupSchemesOverABase §3.5; Tau Ceti linear
reductivity of tori and semidirect products.

## Layer 8: Solvable groups over arbitrary fields

### 8.1 Properties (S′) and (W′)

Let `G` be a smooth connected solvable `k`-group (ReductiveGroups Layer 5). It has *(S′)* when it has
a composition series by smooth closed subgroups, each normal in the preceding one, with quotients
`𝔾_a` or `𝔾_m` (Con15, Def. 1.3; Bor91, 15.1, attribution). It has *(W′)* when
`G(k[x, 1/x]) = G(k)` (Con15, Def. 5.1). A torus is *anisotropic* when it has no nontrivial
homomorphism from `𝔾_m`. In Lean, (S′) is the inductive predicate `IsSplitSolvable`, built as
`IsSplit` with `𝔾_m` (coordinate ring Mathlib's `k[T;T⁻¹]`) allowed besides `𝔾_a` as a quotient;
the terms of the chains it unwinds to are smooth and connected by induction. (W′) is
`IsWoundSolvable`, the bijectivity of `G(k) → G(k[x, 1/x])`, stated for every `k`-algebra. Both
make sense over every field. Prove the following.

- For a torus `T` over any field, `T` has (W′) exactly when it is anisotropic (Con15, Remark 2.2).
  Route: a pointed map `(𝔾_m, 1) → (T, 1)` is a homomorphism, by reduction to `𝔾_m` over a
  splitting field, where the pointed units of `F[x, 1/x]` are the `xⁿ`.
- For smooth connected unipotent `U`, (W′) is equivalent to (W) (6.5).
- If `1 → G′ → G → G″ → 1` is exact with `G′` and `G″` (W′), then `G` has (W′) (Con15, Lemma 5.2).
  A smooth connected subgroup of a group with (W′) has (W′). There is no nontrivial homomorphism
  from a group with (S′) to a group with (W′).

*Needs:* 6.5; ReductiveGroups Layers 4 and 5; Mathlib `LaurentPolynomial.instHopfAlgebra` (the
coordinate Hopf algebra `k[T;T⁻¹]` of `𝔾_m`).

**Checks.**
- `𝔾_m` has (W) and not (W′). The norm-one torus `x² + y² = 1` over `ℝ` has (W′).

### 8.2 Split solvable groups

Prove the following.

- A group with (S′) is isomorphic as a `k`-scheme to `𝔸ⁿ × (𝔸¹ ∖ 0)ᵐ` (Con15, Remark 3.10; Ros63,
  Lemma 2 to Theorem 2, attribution). Route: torsors under `𝔾_a` and `𝔾_m` over `𝔸¹` and `𝔸¹ ∖ 0`
  are trivial (Picard groups of principal ideal domains).
- A smooth connected solvable `G` has (S′) exactly when some `𝔸ⁿ × (𝔸¹ ∖ 0)ᵐ` maps dominantly to it
  (Con15, Cor. 5.9).
- The derived group of a group with (S′) is unipotent with (S) (Con15, Cor. 3.11). Route: it is the
  image of a product of commutator maps, so it is dominated by a complement of coordinate
  hyperplanes (6.5).
- **Extensions of split unipotent groups by groups of multiplicative type split.** An exact
  sequence `1 → M → G → U → 1` of `k`-groups, with `M` of multiplicative type and `U` smooth
  connected unipotent with (S), is uniquely split: `G = M × U` (Con15, Lemma 5.7).
  Route: reduce to `U = 𝔾_a`, the extension being central and commutative. Reduce to `M = 𝔾_m`
  through the Kummer sequence, where a `𝔾_m`-torsor over `𝔸¹` has a section and the cocycle
  `f(x, x′) ∈ k[x, x′]^×` is `1`.

*Needs:* 4.2, 6.5, 8.1; ReductiveGroups Layers 4 and 5; SchemeAndStackFoundations §1.15, §2.11;
Tau Ceti derived subgroup; 3.8 (the derived group as an image of commutator
maps).

### 8.3 The structure theorem

Here `k` is an arbitrary field, of any characteristic. Con15 assumes characteristic `p > 0`; in
characteristic `0`, where every field is perfect, the statement follows from Con15, Example 5.5
(the first Check below). Let `G` be a smooth connected solvable `k`-group and `G_split` its largest normal smooth connected subgroup with (S′).
For unipotent `G` this is the `G_split` of 6.4, since a unipotent group has no quotient `𝔾_m`.
Prove the following (Con15, Theorem 5.4).

- `G_split` is the semidirect product of a maximal split torus of `G` with a normal smooth
  connected unipotent subgroup with (S).
- `G/G_split` is a central extension of a smooth connected unipotent group with (W) by an
  anisotropic torus, and it has (W′). `G` has (W′) exactly when `G_split = 1`.
- `G → G/G_split` is initial among homomorphisms from `G` to smooth connected solvable groups with
  (W′). `G_split → G` is final among homomorphisms to `G` from smooth connected solvable groups with
  (S′); in particular `G_split` contains every closed subgroup with (S′), normal or not (Con15, the
  paragraph before Theorem 5.4). With the previous bullet: there is a normal Hopf ideal `I` of
  `O(G)` such that `V(I)` has (S′) and contains every closed subgroup with (S′), and `G/V(I)` has
  (W′) (`exists_isSplitSolvable_isWoundSolvable`).
- For every regular extension `k′/k` (separable, with `k` algebraically closed in `k′`),
  `(G_split)_(k′) = (G_(k′))_split` (Con15, Cor. 5.8).

Route: for `H = G_split`, `D(H)` has (S) (8.2), and a maximal torus of `H` maps isomorphically onto
the unique maximal torus of `H/D(H)`, which splits off by the splitting of extensions of split
unipotent groups by groups of multiplicative type (8.2). For `G_split = 1`, `D(G)` has (W) by 6.4,
so a maximal torus `T` acts trivially on it (7.3). Then `T` is central, and `G/T` has (W) by the
same splitting (8.2). For regular `k′/k`, the restriction `Gal(k′_s/k′) → Gal(k_s/k)` is
surjective, so anisotropy is preserved, and (W) is preserved by 6.3, which covers every separable
extension. In characteristic `0` the unipotent statements used here hold trivially, since every
unipotent group has (S) and only the trivial smooth connected one has (W) (5.1;
AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients
in characteristic zero', (a)).

*Needs:* 5.1, 6.2, 6.3, 6.4, 7.3, 8.1, 8.2; AnabelianGeometryAndNonabelianChabauty, Layer 2,
'Unipotent groups and their homogeneous quotients in characteristic zero', (a); ReductiveGroups
Layers 4, 5 and 7;
6.9 and Tau Ceti density of separable points.

**Checks.**
- **Perfect fields** (Con15, Example 5.5). Over a perfect field `G = T ⋉ U` with `U` split. Then
  `G_split = T_split ⋉ U` and `G/G_split = T/T_split` is anisotropic.
- **Weil restriction** (Con15, Introduction). For `k′/k` purely inseparable of degree `p`,
  `G = Res_(k′/k) 𝔾_m` is commutative, not a torus, and contains no nontrivial smooth connected
  unipotent subgroup. Here `G_split = 𝔾_m` and `G/G_split` is unipotent with (W) (6.6).

### 8.4 Radicals

For a smooth connected `k`-group `G`, let `R_k(G)` be its largest normal smooth connected solvable
subgroup (`TauCeti.FiniteTypeCommHopfAlgCat.solvableRadical`). Prove that the largest normal smooth
connected solvable subgroup with (S′) is `R_k(G)_split` (Con15, Prop. 5.11). Route: such a
subgroup lies in `R_k(G)` and is normal there, hence lies in `R_k(G)_split`; it remains to show
that `R_k(G)_split` is normal in `G`. By density it suffices that, for `K = k(G)`, conjugation by
the generic point `η ∈ G(K)` preserves `(R_k(G)_split)_K`. As `G` is smooth and connected, `K/k`
is regular, so `(R_k(G)_split)_K = (R_k(G)_K)_split` by 8.3. Conjugation by `η` restricts to a
`K`-automorphism of the normal subgroup `R_k(G)_K` of `G_K`, and every automorphism preserves the
split part, the largest normal smooth connected subgroup with (S′).

*Needs:* 8.3; Tau Ceti `TauCeti.FiniteTypeCommHopfAlgCat.solvableRadical`,
`TauCeti.CommHopfAlgCat.isNormal_baseChangeHopfIdeal`.

### Examples

- For `G = GL_n`, `n ≥ 1`, `R_k(G)` is the central `𝔾_m`, already split. For
  `G = Res_(k′/k) 𝔾_m` with `k′/k` purely inseparable, `R_k(G) = G`, with split part `𝔾_m` (8.3).

### Dependencies

Layers 4–7; ReductiveGroups Layers 4, 5 and 7; SchemeAndStackFoundations §§1.15, 2.11;
AnabelianGeometryAndNonabelianChabauty, Layer 2, (a); Mathlib `LaurentPolynomial.instHopfAlgebra`;
Tau Ceti solvable radical, derived subgroup and base change of normal Hopf ideals;
Layer 3 (3.8), Tau Ceti density of separable points.

## Layer 9: Rational points over local and global function fields

### 9.1 Compactness over local fields

Let `K` be a nonarchimedean local field of characteristic `p` and `G` a smooth unipotent `K`-group.
Prove that `G(K)`, with the point topology of the Conventions, is compact exactly when `G` has (W)
(`compactSpace_points_iff_isWound`; Oes84, VI 1, Théorème, pp. 63–64, where `K` is the completion
of a global function field at a place, which every such `K` is). Route.
If `𝔾_a ⊆ G`, the closed subgroup `K` of `G(K)` is not compact. For an exact sequence with compact
`G′(K)` and `G″(K)`, `G(K) → G″(K)` is open, so `G(K)` is compact. This reduces to the factors of
6.3. In the hypersurface case (5.2), with coefficients in the valuation ring, a sequence of points
tending to infinity, rescaled, converges to a nontrivial zero of the principal part.

Over a nonarchimedean local field of characteristic zero, a nontrivial smooth connected unipotent
group has non-compact points, since it contains `𝔾_a` (Con15, Remark 3.5).

*Needs:* 5.1, 5.2, 6.2, 6.3; ReductiveGroupsPartII RG2.0.1 (point topology, Tau Ceti
`TauCeti.PointTopology.topology`) and RG2.0.2 (*points-locally-compact-hausdorff*,
*points-topological-group*, *smooth-morphism-open-map*); AnabelianGeometryAndNonabelianChabauty,
Layer 2, (a); Mathlib `IsNonarchimedeanLocalField`, `CompactSpace`.

**Checks.**
- `𝔾_a(K) = K` is not compact. Over `K = 𝔽_q((t))`, Rosenlicht's group with `a = t` has compact
  points: `yᵖ + txᵖ` has no nontrivial zero.
- `𝔾_m(K) = K^×` is not compact although `𝔾_m` has (W): unipotence is needed.

### 9.2 Global function fields

Let `K` be a global function field of characteristic `p` and `G` a smooth unipotent `K`-group.
Prove that the following are equivalent (Oes84, VI 2.1, p. 64): `G` has (W); `G(K_v)` is compact
for some place `v`; `G(K_v)` is compact for every place `v`. Route: `K_v` is a nonarchimedean local
field of characteristic `p` (GlobalFields §2.1). `K_v/K` is separable, so (W) over `K` and over
`K_v` agree (6.3), and 9.1 applies. For the separability (Oes84, proof of VI 2.1): for every finite
extension `L/K`, separable or not, `L ⊗_K K_v` is reduced (GlobalFields §1.6); the finitely
generated `K`-subalgebras of an algebraic closure `K̄` are such fields `L`, so `K̄ ⊗_K K_v` is
reduced, that is, `K_v` is geometrically reduced over `K`, which is equivalent to
`Algebra.IsTranscendentalSeparable K K_v`.

Oesterlé has two characteristic series whose quotients are commutative and killed by `p`. The
first, of V 1.2 (p. 57), is descending and exists for every unipotent group: it is built from the
identity component, the derived and descending central series and, on commutative subquotients,
the images of multiplication by `n`. The second, of V 3.3 (p. 59), is ascending and exists for
wound groups. The proofs of his that this roadmap cites reduce to commutative groups killed by `p`
along the second (V 7 together with V 3.5, V 8 and VI 1; VI 2.1 follows from V 7 and VI 1), which
is the series of 6.3. In place of the first this roadmap uses the central series of
ReductiveGroups Layer 5 (4.1, 4.3), which is a different series: for `𝔾_a²` the series of V 1.2 is
`𝔾_a² ⊃ 1`, while a central series with quotients that are subgroups of `𝔾_a` has at least two
steps.

*Needs:* 6.3, 9.1; GlobalFields §2.1 (the local fields of a global field) and §1.6 (`L ⊗_K K_v`
reduced for every finite `L/K`); Mathlib `IsReduced.tensorProduct_of_flat_of_forall_fg`,
`Algebra.isGeometricallyReduced_field_iff`; Tau Ceti
`TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable`.

### Examples

- Over `K = 𝔽_p(t)`, the group `{yᵖ = x − txᵖ}` has compact points at every place.

### Dependencies

Layers 5–6; ReductiveGroupsPartII RG2.0.1–RG2.0.2; AnabelianGeometryAndNonabelianChabauty, Layer 2;
GlobalFields §§1.6 and 2.1; Tau Ceti `TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable`.

## Downstream consumers

- HeightsRationalPointsAndObstructions §3.3b remarks that wound unipotent groups obstruct the
  additive reduction in positive characteristic; 5.1 and 6.4 are the theory behind that remark.
- DrinfeldModulesAndTModulesPartII uses `𝔽_q`-linear polynomials and `L{τ}`: its Anderson
  `t`-modules take values in matrices over `L{τ}`. Layers 1–2 give this ring its structure,
  division and the kernel correspondence.

## Scope and ownership

This roadmap owns the following.

- Additive polynomials over rings, the rings `R{F}`, `R{τ}` and `R[[F]]`, and division with
  remainder in skew polynomial rings over arbitrary rings (Layers 1–2). No other roadmap plans
  division in skew polynomial rings or the kernel correspondence in `L{τ}`.
- The classification of elementary unipotent groups by `k{F}`-modules and the theory of smooth
  commutative groups killed by `p` (Layer 3).
- Tits' theory of split and wound unipotent groups, the cckp-kernel, the split part, the split
  unipotent radical, and torus actions on unipotent groups (Layers 4–7).
- Russell's forms of `𝔾_a` and their torsors (Layer 5).
- Conrad's structure theory of smooth connected solvable groups over arbitrary fields (Layer 8),
  including the notion of an anisotropic torus over an arbitrary field, which no other roadmap
  defines.
- Oesterlé's compactness criterion (Layer 9).
- Four results of general theory, each in a section naming the supplier layer where it belongs:
  generated subgroups (3.8), largest smooth subgroups (6.7), radicals (6.8), maximal tori (6.9).

It leaves the following to named owners.

- The definitions and general theory of unipotent and solvable groups, tori, the `k`-unipotent
  radical and its compatibility with separable algebraic extensions, and the embedding in `U_n`:
  ReductiveGroups Layers 4 and 5, 'Native unipotent radical' and Layer 9D.
- Hopf ideals, quotients by normal closed subgroups, base change of closed subgroups, the subgroup
  generated by a family of homomorphisms, and the existence of tori maximal among `k`-tori:
  ReductiveGroups Layers 3 and 7, already in Tau Ceti (`TauCeti.CommHopfAlgCat.coinvariants`,
  `TauCeti.CommHopfAlgCat.baseChangeHopfIdeal`, `TauCeti.CommHopfAlgCat.commonKernelHopfIdeal`,
  `TauCeti.HopfIdeal.exists_isMaximalTorus`).
- The point topology on the points of an affine scheme over a topological ring: ReductiveGroupsPartII
  RG2.0.1, already in Tau Ceti (`TauCeti.PointTopology.topology`).
- The characteristic-zero theory (every unipotent group split, exponential, Baker–Campbell–Hausdorff):
  ReductiveGroups Layer 5P and AnabelianGeometryAndNonabelianChabauty, Layer 2.
- The basic theory of pseudo-reductive groups: ReductiveGroups Layer 9D.
- Power series satisfying the additive identity, formal group homomorphisms and Lazard's symmetric
  cocycles: already in Tau Ceti (`PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`,
  `TauCeti.FormalGroupHom`, `TauCeti.existsUnique_eq_smul_lazardCocycle`), with
  BordismFormalGroups §§1.1 and 1.4 for the formal group theory.
- Artin–Schreier and Artin–Schreier–Witt field theory: FunctionFieldArithmetic §3.1 and Tau Ceti's
  `AddSubgroup.additivePolynomial`.
- Drinfeld and Anderson modules: DrinfeldModulesAndTModulesPartII.

The following are outside this roadmap and have no owner: forms of the affine line that are not
groups and their genus (Rus70, Theorem 4.2); the matrix classification of the forms of `𝔾_aⁿ`
(KMT74, §2, 2.6); commutative unipotent groups not killed by `p` (Witt vector groups,
Dieudonné-type classifications); Tamagawa numbers, adelic points and finiteness of rational points
over global function fields (Oes84, IV 1.3, VI 2.2, VI 3–7); Néron models of unipotent groups;
Moore determinants; the consequences of the theory above for pseudo-reductive groups (Con15,
Prop. 5.10, Cor. 5.12–5.13, Prop. 5.14).

## Exact supplier contracts

### From Mathlib

- `SkewPolynomial` (`Mathlib/Algebra/SkewPolynomial/Basic.lean`): left-coefficient polynomials with
  `X·a = φ(a)·X`, the twist read from a `MulSemiringAction (Multiplicative ℕ) R`, so that
  `monomial n r * monomial m s = monomial (n + m) (r * φ^[n] s)`; `SkewPolynomial.sum` sums over the
  coefficients. No division.
- `frobenius`, `iterateFrobenius` (`Mathlib/Algebra/CharP/Lemmas.lean`), under `ExpChar R p`.
- `Bialgebra.IsPrimitiveElem` (`Mathlib/RingTheory/Bialgebra/Primitive.lean`): `ε a = 0` and
  `Δ a = 1 ⊗ a + a ⊗ 1`.
- `SymmetricAlgebra`, `SymmetricAlgebra.ι`, `SymmetricAlgebra.lift`, and
  `SymmetricAlgebra.instBialgebra` (`Mathlib/RingTheory/Bialgebra/SymmetricAlgebra.lean`): the
  bialgebra structure in which every generator is primitive.
- `MvPolynomial.aeval`, `MvPolynomial.rename`, `Pi.basisFun`, `Module.Basis.constr`, `Matrix`,
  `BialgHom`, `Localization.Away`, `Polynomial.Separable`.
- `FormalGroup.𝔾ₐ` (`Mathlib/RingTheory/FormalGroup/Basic.lean`).
- `LaurentPolynomial.instHopfAlgebra` (`Mathlib/RingTheory/HopfAlgebra/MonoidAlgebra.lean`): the
  Hopf algebra `k[T;T⁻¹]` of `𝔾_m`, in which `T` is group-like.
- `Algebra.IsTranscendentalSeparable` (`Mathlib/FieldTheory/TranscendentalSeparable.lean`): every
  finitely generated subextension is separably generated; no MacLane criterion is supplied.
- `Algebra.isGeometricallyReduced_field_iff`
  (`Mathlib/RingTheory/Nilpotent/GeometricallyReduced.lean`): an algebra over a field `k` is
  geometrically reduced exactly when its tensor product with an algebraic closure of `k` is reduced;
  `IsReduced.tensorProduct_of_flat_of_forall_fg`
  (`Mathlib/RingTheory/Flat/Basic.lean`): for `C` flat over `R`, `C ⊗_R A` is reduced when
  `C ⊗_R B` is reduced for every finitely generated subalgebra `B` of `A`.
- `PerfectField`, `IsNonarchimedeanLocalField` (`Mathlib/NumberTheory/LocalField/Basic.lean`), with
  `ValuativeRel` and `CompactSpace`.
- `Algebra.FormallySmooth.exists_mkₐ_comp_eq_of_isAdicComplete`
  (`Mathlib/RingTheory/Smooth/AdicCompletion.lean`): maps from a formally smooth algebra lift along
  an adically complete ring.
- `CategoryTheory.SemiCartesianMonoidalCategory.snd`, the second projection of a cartesian
  monoidal category, here the opposite of commutative `k`-algebras.
- `Polynomial.comp`, `Polynomial.derivative`, `PowerSeries`, `LaurentSeries`, `Module.Free`,
  `Module.Flat`, `GaloisField`.
- `Algebra.FiniteType.isNoetherianRing` (`Mathlib/RingTheory/FiniteType.lean`): a finitely
  generated algebra over a Noetherian ring is Noetherian.
- `AlgebraicGeometry.smooth_of_grpObj` (`Mathlib/AlgebraicGeometry/Group/Smooth.lean`): a group
  scheme over a field, locally of finite type and geometrically reduced, is smooth.

### From Tau Ceti

- `TauCeti.OreExtension` with `TauCeti.OreExtension.skewPolynomialEquiv`, `natDegree`,
  `leadingCoeff`, `natDegree_mul`, `coeff_mul_degree_add_degree`, `isDomain`
  (`TauCeti/Algebra/OreExtension/`), and `RingHom.powersMulSemiringAction`. No division.
- `AddSubgroup.additivePolynomial`, `AddSubgroup.aeval_additivePolynomial_add`,
  `AddSubgroup.separable_additivePolynomial` (`TauCeti/Algebra/Polynomial/AdditivePolynomial.lean`):
  the polynomial `∏_(v ∈ V)(x − v)` of a finite subgroup, additive and separable.
- `PowerSeries.subst_X_add_X_eq_add_iff`, `PowerSeries.subst_X_add_X_eq_add_iff_of_natCast_eq_zero`
  (`TauCeti/RingTheory/FormalGroup/AdditiveSeries.lean`).
- `TauCeti.FormalGroupHom`, `TauCeti.FormalGroupHom.comp`, `TauCeti.FormalGroupHom.toIso`,
  `TauCeti.FormalGroupIso.isUnit_coeff_one` (`TauCeti/RingTheory/FormalGroup/Hom.lean`).
- `TauCeti.lazardCocycle`, `TauCeti.lazardGcd`, `MvPolynomial.IsAddCocycle₂`,
  `TauCeti.existsUnique_eq_smul_lazardCocycle` (`TauCeti/RingTheory/FormalGroup/SymmetricCocycle/`):
  every homogeneous symmetric additive 2-cocycle of degree `n ≥ 2` over any commutative ring is a
  unique multiple of `C_n`.
- `TauCeti.SymmetricAlgebra.instHopfAlgebra` (`TauCeti/Algebra/HopfAlgebra/SymmetricAlgebra/`): the
  antipode `ι x ↦ −ι x` on Mathlib's symmetric bialgebra.
- `TauCeti.AdditiveGroup.groupScheme`, `TauCeti.AdditiveGroup.coordinateHopfAlgebra` (the bundled
  `SymmetricAlgebra k k`) and the additive group of a module
  (`TauCeti/Algebra/AlgebraicGroup/AdditiveGroup/`); `TauCeti.AdditiveGroup.frobeniusBialgHom` and
  `TauCeti.AdditiveGroup.comul_ι_pow` (`…/AdditiveGroup/Frobenius.lean`, under `[ExpChar R p]`): the
  bialgebra endomorphism `x ↦ xᵖ` of `SymmetricAlgebra R R` and the primitivity of `xᵖ`;
  `TauCeti.AlphaP` (`AdditiveFrobeniusKernel/`);
  `AlgebraicGeometry.Scheme.relativeFrobeniusGrpHom` (`TauCeti/AlgebraicGeometry/Frobenius/Relative.lean`).
- `TauCeti.FiniteTypeCommHopfAlgCat`, `TauCeti.smoothCommHopfAlgProperty`,
  `TauCeti.smoothUnipotentCommHopfAlgProperty`, `TauCeti.geometricallyConnectedCommHopfAlgProperty`,
  `TauCeti.torusCommHopfAlgProperty`, `TauCeti.geometricallySolvablePointsCommHopfAlgProperty`
  (`TauCeti/Algebra/AlgebraicGroup/Solvable/Basic.lean`: the group of points over an algebraic
  closure is solvable; smoothness is a separate hypothesis), `TauCeti.CommHopfAlgCat.image`,
  `TauCeti.CommHopfAlgCat.derivedDefiningIdeal` with its free base change, the scheme-theoretic
  centre (`TauCeti/Algebra/AlgebraicGroup/Center/`), `TauCeti.FiniteTypeCommHopfAlgCat.unipotentRadical`,
  `TauCeti.FiniteTypeCommHopfAlgCat.solvableRadical`, `TauCeti.torusCommHopfAlgProperty.linearlyReductive`,
  `TauCeti.UpperUnitriangular.groupScheme` and
  `TauCeti.UpperUnitriangular.finiteTypeCoordinateHopfAlgebra`
  (`TauCeti/Algebra/AlgebraicGroup/UpperUnitriangular/`), and the semidirect products of
  `Unipotent/SemidirectProduct.lean`.
- `TauCeti.HopfIdeal` with its underlying ideal `TauCeti.HopfIdeal.toIdeal`,
  `TauCeti.HopfIdeal.IsNormal`, `CommHopfAlgCat.quotient` and
  `TauCeti.FiniteTypeCommHopfAlgCat.quotient` (the closed subgroup cut out by a Hopf ideal), and
  `TauCeti.CommHopfAlgCat.coinvariants`
  (`TauCeti/Algebra/AlgebraicGroup/HopfIdeal/Coinvariants/Quotient.lean`): over a field, the
  functions invariant under right translation by a normal closed subgroup form a Hopf subalgebra,
  and the projection to it is the quotient in the category of affine groups. Its identification
  with the fppf quotient (Takeuchi) is ReductiveGroups Layer 3.
- `TauCeti.CommHopfAlgCat.baseChangeHopfIdeal` and `TauCeti.FiniteTypeCommHopfAlgCat.baseChange`
  (`TauCeti/Algebra/AlgebraicGroup/HopfIdeal/BaseChange.lean`, `…/FiniteType/BaseChange.lean`): the
  base change of a closed subgroup and of a group along a field extension;
  `TauCeti.CommHopfAlgCat.isNormal_baseChangeHopfIdeal` (`…/HopfIdeal/Normal/BaseChange.lean`): the
  base change of a normal closed subgroup is normal.
- `TauCeti.CommHopfAlgCat.commonKernelHopfIdeal` (`…/HopfIdeal/CommonKernel/`): the closed subgroup
  generated by a family of homomorphisms, smooth when the sources are geometrically reduced.
- `TauCeti.HopfIdeal.exists_isMaximalTorus` (`…/Torus/Existence.lean`): a torus maximal among
  `k`-tori; maximality after base change to `k̄` is not part of it.
- `TauCeti.GrpObj.Action` (`TauCeti/CategoryTheory/Monoidal/SemidirectProduct/Basic.lean`): an
  internal action by group automorphisms, with the semidirect product; `CommHopfAlgCat.grpObj`
  (`TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Basic.lean`): the group object of a commutative
  Hopf algebra.
- `TauCeti.PointTopology.topology` (`TauCeti/Topology/Algebra/PointTopology/Basic.lean`): the
  topology on `A →ₐ[k] R` induced from the product topology on `A → R`, a scoped instance.
- `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections`
  (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`): the rational points of a smooth
  scheme over a separably closed field are dense. Applied to `X_(k_s)`, whose projection to a smooth
  `k`-scheme `X` is surjective, it makes `X(k_s)` dense in `X`, so that a nonempty smooth `k`-scheme
  has a `k_s`-point.
- `TauCeti.isGeometricallyReduced_iff_isTranscendentalSeparable`
  (`TauCeti/FieldTheory/Separable/GeometricallyReduced.lean`): a field extension `K/k` is
  geometrically reduced exactly when it is `Algebra.IsTranscendentalSeparable`.

### From TauCetiRoadmap.ReductiveGroups

Conventions ('Three synchronized models'); Layer 0 (dictionary, points, base change); Layer 1
(comodules); Layer 2 (Lie algebras); Layer 3 (Hopf ideals, kernels, quotients by normal subgroups,
Hopf subalgebras and faithful flatness, identity component); Layer 4 (tori, multiplicative type,
weights); Layer 5 (unipotent groups, central series, embedding in `U_n`, the `k`-unipotent radical
and its separable algebraic base change); Layer 7 (maximal tori); Layer 9D (pseudo-reductive basic
theory, `Res_(k′/k) 𝔾_m`); 'Native unipotent radical'.

### From TauCetiRoadmap.ReductiveGroupsPartII

RG2.0.1 (the point topology, realised in Tau Ceti by `TauCeti.PointTopology.topology`), RG2.0.2
(points over a local field: locally compact Hausdorff, topological group, smooth morphisms open),
RG2.0a.1–RG2.0a.2 (Weil restriction of group schemes, preservation of smoothness and closed
immersions).

### From TauCetiRoadmap.SchemeAndStackFoundations

§0.9 (limits and spreading out), §0.11 (descent along field extensions; smoothness fpqc local on the
base; closed subschemes with descent data), §0.29 (scheme Frobenius), §1.15 (torsors and torsor
classes), §1.24 (Galois descent of affine schemes), §2.6 (quasi-coherent cohomology), §2.9 (the
sheaf `𝔾_a`), §2.10 (comparison of topologies, smooth commutative groups), §2.11 (Hilbert 90,
Kummer and Artin–Schreier sequences).

### From TauCetiRoadmap.GroupSchemesOverABase

§3.5 (smooth centralizers of subgroups of multiplicative type), §4.5 (reduced subgroup over a perfect
field), §4.6 (identity component over a field).

### From TauCetiRoadmap.FiniteFlatGroupsAndIntegralPadicHodgeTheory

§R07.1.1: the relative Frobenius `F_G` and Verschiebung `V_G` of an affine commutative `k`-group,
natural and compatible with base change, with `V_G ∘ F_G = p` and `F_G ∘ V_G = p`, and for finite
`G` the Verschiebung as the Cartier dual of the Frobenius of the dual.

### From TauCetiRoadmap.GlobalFields

§2.1: at a nonarchimedean place `v` of a global field `K`, the completion `K_v` is a
`IsNonarchimedeanLocalField` and `K` is dense in it.

§1.6: for a global field `K`, a finite extension `L/K`, separable or not, and every place `v` of
`K`, `L ⊗_K K_v` is reduced.

### From TauCetiRoadmap.AnabelianGeometryAndNonabelianChabauty

Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a): every
unipotent group in characteristic zero has (S).

## References

- [Con15] B. Conrad, *The structure of solvable groups over general fields*, Autour des schémas en
  groupes II, Panoramas et Synthèses 46, Soc. Math. France (2015), 159–192. Numbering of the
  author's copy of 7 April 2014.
- [Oes84] J. Oesterlé, *Nombres de Tamagawa et groupes unipotents en caractéristique p*, Invent.
  Math. 78 (1984), 13–88. Chapters V–VI.
- [Rus70] P. Russell, *Forms of the affine line and its additive group*, Pacific J. Math. 32 (1970),
  527–539.
- [Mil15] J. S. Milne, *Algebraic Groups: the theory of group schemes of finite type over a field*,
  course notes iAG, version 2.00 (2015). Numbering of the notes.
- [Ros23] Z. Rosengarten, *Permawound unipotent groups*, arXiv:2303.15605v5.
- [ABCLNP26] C. Armana, E. Berardini, X. Caruso, A. Leudière, J. Nardi, F. Pazuki, *A computational
  approach to Drinfeld modules*, arXiv:2601.02162v1.
- [Poo22] B. Poonen, *Introduction to Drinfeld modules*, Contemp. Math. 779 (2022); author's copy.
- [Con12] B. Conrad, *Finiteness theorems for algebraic groups over function fields*, Compositio
  Math. 148 (2012), 555–639.
- Cited by locator only: [CGP15] Conrad–Gabber–Prasad, *Pseudo-reductive Groups*, 2nd ed.; [DG70]
  Demazure–Gabriel, *Groupes algébriques* I; [KMT74] Kambayashi–Miyanishi–Takeuchi, *Unipotent
  Algebraic Groups*, LNM 414; [Bor91] Borel, *Linear Algebraic Groups*, 2nd ed.; [Ros57], [Ros63]
  Rosenlicht, Annali di Matematica 1957 and 1963; [Ore33] Ore, Annals of Math. 1933; [Gos96] Goss,
  *Basic Structures of Function Field Arithmetic*; [Tit67] Tits, Yale lecture notes.
