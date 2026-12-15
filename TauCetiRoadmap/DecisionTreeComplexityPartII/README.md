# Roadmap: decision tree complexity, part II: full degree, sensitivity, separating functions

**Summary.** The roadmap DecisionTreeComplexity defines, for a Boolean function `f` on `n`
variables, the decision-tree depth `D(f)`, the certificate complexity `C(f)`, the sensitivity
`s(f)`, the block sensitivity `bs(f)` and the degree `deg(f)` of the real polynomial that agrees
with `f` on `{0, 1}ⁿ`, and proves the polynomial relations between them up to Huang's theorem.
Tau Ceti implements these definitions, the chain `s ≤ bs ≤ C ≤ D`, `deg ≤ D` and the
uniqueness of the multilinear representative, and this roadmap continues on them. It adds the
block composition of two functions and three separating families, and proves the following.

- *Full degree and composition.* For `n ≥ 1`, `deg(f) = n` exactly when `f` is true on
  different numbers of inputs of even and of odd weight (Shi and Yao), and the degree of a block
  composition is the product of the degrees.
- *Monotone and symmetric functions.* If `f` is monotone, then `s(f) ≤ deg(f)`. If `f` is
  symmetric and not constant, then `s(f) ≥ (n + 1)/2` (Turán).
- *The equivalence of Gotsman and Linial.* For every `h : ℕ → ℝ`, `s(f) ≥ h(deg f)` holds for
  every Boolean function exactly when, for every `m` and every set `H` of vertices of the cube
  `{0, 1}^m` with `2|H| ≠ 2^m`, the subgraph induced on `H` or the one induced on its complement
  has a vertex of degree at least `h(m)`.
- *Separations.* The `AND` of `k` `OR`s of `k` variables has `s = C = k` and
  `deg = D = k²`; the `k`-fold iterate of the function true on one or two of three variables has
  `s = D = 3^k` and `deg = 2^k`; Rubinstein's function on `4k²` variables has `s = 2k`
  and `bs ≥ 2k²`.

Every statement holds for every `n`, including `n = 0`, unless a hypothesis says otherwise.
No algorithm, running time or complexity class is a target.

Layer 1 proves the lemma of Shi and Yao and the multiplicativity of the degree. Layer 2 treats
monotone and symmetric functions; it uses Layer 1. Layer 3 proves the Gotsman–Linial
equivalence; it uses Layer 1. Layer 4 computes the measures of the separating families; it uses
Layer 1.

## Conventions

- **Inputs, functions, measures.** As in DecisionTreeComplexity and Tau Ceti: an input is
  `x : Fin n → Bool`, a Boolean function is `f : (Fin n → Bool) → Bool`, `TauCeti.flipBlock x B`
  negates the variables of `B`, `x^i` is `TauCeti.flipBlock x {i}`, and `|x|` is the number of
  true variables (the weight). `D`, `C`, `s`, `bs` and `deg` are `TauCeti.decisionTreeDepth`,
  `TauCeti.certComplexity`, `TauCeti.sensitivity`, `TauCeti.blockSensitivity` and
  `TauCeti.exactDegree`; a real polynomial represents `f` (`TauCeti.ExactlyRepresents`) when its
  value at the `0`/`1` point `TauCeti.bit x` is `1` if `f x` is true and `0` otherwise.
- **Order.** `Bool` is ordered by `false < true` and inputs pointwise, so "`f` monotone" is
  Mathlib's `Monotone f`. `f` is symmetric when its value depends only on `|x|`.
- **Restrictions.** In the routes, the restriction of `f` that fixes the variables of a set `S`
  to the values of an input `a` is the function `y ↦ f(a on S, y outside S)` on the same `n`
  variables. Substituting the constants `a i` into a representing polynomial of `f` gives one of
  the restriction, of no larger total degree, so its degree is at most `deg(f)`.
- **Maxonomials.** The multilinear representative of `f` is the polynomial of
  `TauCeti.existsUnique_exactlyRepresents`; its total degree is `deg(f)`
  (`TauCeti.totalDegree_eq_exactDegree`). A maxonomial is a monomial of degree `deg(f)` with nonzero
  coefficient in it; one exists when `deg(f) ≥ 1`.
- **Coefficients.** For a set `S`, the coefficient of `∏_{i ∈ S} X_i` in the multilinear
  representative is `∑_{T ⊆ S} (−1)^(|S| − |T|) f(1_T)`, with `1_T` the input true exactly on `T`:
  evaluate the representative at each `1_T` and invert with Mathlib's
  `Finset.sum_powerset_neg_one_pow_card`.
- **Bounds by the number of variables.** `D(f) ≤ n` (`TauCeti.decisionTreeDepth_le`, by the tree
  that queries every variable). The routes of Layer 4 use this step.

## Layer 1: full degree and composition

### 1.1 The lemma of Shi and Yao

Prove `exactDegree_eq_iff_card_even_ne_card_odd`: for `n ≥ 1`, `deg(f) = n` if and only if the
number of inputs of even weight where `f` is true differs from the number of inputs of odd weight
where `f` is true (Buhrman–de Wolf, Lemma 4, p. 12, due to Shi and Yao).

Route: the only monomial of degree `n` of a multilinear polynomial is `X₀ ⋯ X_(n−1)`, so
`deg(f) = n` exactly when its coefficient is nonzero. By the coefficient formula of the
Conventions it is `(−1)^n` times the difference of the two numbers.

**Checks.**
- `n ≥ 1` is needed: for `n = 0` and `f = false` both numbers are `0`, while `deg(f) = 0 = n`.
- Parity of `n` variables is true only on odd inputs, so its degree is `n`; `OR_n` is true on
  `2^(n−1) − 1` even and `2^(n−1)` odd inputs, so its degree is `n`. The function of three
  variables true when one or two are true is true on `3` even and `3` odd inputs: its degree is
  `2`. The criterion agrees with the degree for all functions on one to four variables.

*Needs:* Tau Ceti `TauCeti.existsUnique_exactlyRepresents`, `TauCeti.totalDegree_eq_exactDegree`;
Mathlib `Finset.sum_powerset_neg_one_pow_card`. (Proved here, following the cited proof.)

### 1.2 The degree of a block composition

Define `blockCompose f g` for `f` on `m` variables and `g` on `k` variables: the function on
`m * k` variables, the variable `(i, j)` being `finProdFinEquiv (i, j)`, whose value at `x` is
`f` at the input `i ↦ g(j ↦ x (i, j))`. Prove `exactDegree_blockCompose`:
`deg(blockCompose f g) = deg(f) · deg(g)`.

Route: if `deg(g) = 0`, then `g` is constant (`TauCeti.exactDegree_eq_zero_iff`), so is the
composition, and both sides are `0`. Let `p` and `q` be the multilinear representatives of `f` and
`g`, `d = deg(f)`, `e = deg(g) ≥ 1`. Substituting for the `i`-th variable of `p` the copy `qᵢ` of
`q` in the variables `(i, ·)` gives a polynomial `r` that represents the composition, since `q`
takes the values `0` and `1` on inputs. Distinct copies use disjoint variables and `p` is
multilinear, so `r` is multilinear, and its total degree is at most `d e`; so `deg ≤ d e`. If
`d = 0` this is the claim. Otherwise let `M` be a maxonomial of `p` and `N` one of `q`, and consider
the monomial `∏_{i ∈ M} Nᵢ`, with `Nᵢ` the copy of `N`. A monomial `∏_{i ∈ T} X_i` of `p`
contributes to it only if `T ⊇ M`, since every copy in `M` must contribute the nonconstant `Nᵢ`; as
`|T| ≤ d = |M|`, only `T = M` contributes, with the coefficient `c_M · c_N^d ≠ 0`. So `r` has a
monomial of degree `d e` and, by uniqueness, `deg = d e`.

**Checks.**
- `AND_k` and `OR_k` have degree `k`, so `AND_k ∘ OR_k` has degree `k²` (Buhrman–de Wolf,
  Example 2, p. 11).
- For `m = 0` both sides are `0`: `f` and the composition are constant.
- The identity holds for all `11748` pairs of functions with `m, k ≤ 3` and `m k ≤ 6`.

*Needs:* Tau Ceti `TauCeti.existsUnique_exactlyRepresents`, `TauCeti.totalDegree_eq_exactDegree`,
`TauCeti.exactDegree_eq_zero_iff`; Mathlib `finProdFinEquiv`, `MvPolynomial.aeval`,
`MvPolynomial.totalDegree`. (Proved here.)

### Examples

Parity, `OR_n` and the function true on one or two of three variables against 1.1; `AND_k ∘ OR_k`
against 1.2.

### Dependencies

Tau Ceti `TauCeti.existsUnique_exactlyRepresents`, `TauCeti.totalDegree_eq_exactDegree`,
`TauCeti.exactDegree_eq_zero_iff`. Mathlib `Finset.sum_powerset_neg_one_pow_card`,
`finProdFinEquiv`, `MvPolynomial.aeval`, `MvPolynomial.totalDegree`.

## Layer 2: monotone and symmetric functions

### 2.1 Sensitivity is at most the degree for monotone functions

Prove `sensitivity_le_exactDegree_of_monotone`: if `f` is monotone, then `s(f) ≤ deg(f)`
(Buhrman–de Wolf, Proposition 4, p. 22).

Route: take `x` with `s(f)` sensitive variables, forming a set `T`, and say `f(x) = false` (the
other case is the same with the values and the order exchanged). Each `i ∈ T` has `x i = false`,
since lowering a variable cannot raise the value. Fix the variables outside `T` to `x`: for an
input agreeing with `x` outside `T`, the value is false if it is false on `T`, and true otherwise,
since it lies above some `x^i` with `i ∈ T`. So the restriction, read as a function of the `|T|`
variables of `T`, is `OR_|T|`, whose degree is `|T|` by 1.1, and restricting does not raise the
degree.

**Checks.**
- `OR_n`: `s = deg = n`. Among the `168` monotone functions on four variables, `136` have
  `s < deg`; `MAJ₃` has `s = 2` and `deg = 3`.
- Monotonicity is needed: the function of 1.1 true on one or two of three variables has `s = 3`
  and `deg = 2`.

*Needs:* 1.1; Tau Ceti `TauCeti.ExactlyRepresents`, `TauCeti.exactDegree`; Mathlib `Nat.sInf_le`.
(Proved here, following the cited proof.)

### 2.2 Turán's bound for symmetric functions

Prove `succ_le_two_mul_sensitivity_of_symmetric`: if `f` is symmetric and not constant, then
`n + 1 ≤ 2 s(f)`, that is `s(f) ≥ ⌈(n + 1)/2⌉` (Buhrman–de Wolf, Proposition 2, p. 21, due to
Turán).

Route: write `f_k` for the value at weight `k`; as `f` is not constant, `n ≥ 1` and some `k < n`
has `f_k ≠ f_(k+1)`. If `2k ≤ n − 1`, at an input of weight `k` each of the `n − k` false
variables is sensitive, and `2(n − k) ≥ n + 1`. Otherwise `2k ≥ n`, and at an input of weight
`k + 1` each of the `k + 1` true variables is sensitive, and `2(k + 1) ≥ n + 2`. In both cases
`s(f)` is at least the sensitivity at that input (Mathlib `Finset.le_sup`).

**Checks.**
- `MAJ_n`, true when `2|x| > n`, has `s = ⌈(n + 1)/2⌉`: the bound is attained.
- The bound holds for the `30` nonconstant symmetric functions on four variables and for all
  smaller `n`.
- Symmetry is needed: `x ↦ x₀` on three variables is not constant and has `s = 1`, while
  `n + 1 = 4`. Nonconstancy is needed: a constant function has `s = 0`.

*Needs:* Tau Ceti `TauCeti.sensitivityAt`, `TauCeti.sensitivity`; Mathlib `Finset.le_sup`.
(Proved here, following the cited proof.)

### Examples

`OR_n` and `MAJ₃` against 2.1; `MAJ_n` and `x ↦ x₀` against 2.2.

### Dependencies

1.1. Tau Ceti `TauCeti.ExactlyRepresents`, `TauCeti.exactDegree`, `TauCeti.sensitivityAt`,
`TauCeti.sensitivity`. Mathlib `Nat.sInf_le`, `Finset.le_sup`.

## Layer 3: the Gotsman–Linial equivalence

### 3.1 The equivalence of Gotsman and Linial

Define `maxDegreeIn H` for a set `H` of inputs: the largest number of neighbours `x^i ∈ H` of an
`x ∈ H` (`0` for empty `H`). Prove `forall_le_maxDegreeIn_iff_forall_le_sensitivity`: for every
`h : ℕ → ℝ`, the following are equivalent.

- For every `m` and every set `H` of inputs on `m` variables with `2|H| ≠ 2^m`,
  `h(m) ≤ max(maxDegreeIn H, maxDegreeIn Hᶜ)`.
- For every `m` and every Boolean function `f` on `m` variables, `h(deg f) ≤ s(f)`.

(Huang, Theorem 1.3, p. 2, for monotone `h`, due to Gotsman and Linial.)

Route: the dictionary is `g(z) = [z ∈ H] xor [|z| odd]`. Since `x^i` has the other parity, `g`
changes at `x^i` exactly when `x` and `x^i` are both in `H` or both outside, so
`s(g) = max(maxDegreeIn H, maxDegreeIn Hᶜ)`. For `m ≥ 1`, `g` is true on `|H ∩ E|` even inputs and
`2^(m−1) − |H ∩ O|` odd inputs (`E`, `O` the even and odd inputs), and these differ exactly when
`2|H| ≠ 2^m`; by 1.1, exactly when `deg(g) = m`. Second to first: for `m = 0` take `f` constant, so
`h(0) ≤ 0`; for `m ≥ 1`, `h(m) = h(deg g) ≤ s(g)`. First to second: if `deg f = 0`, the first
statement for `m = 0` and `H = ∅` gives `h(0) ≤ 0 ≤ s(f)`. If `d = deg f ≥ 1`, take a maxonomial
`S` and the restriction setting the variables outside `S` to false, read through a bijection
`Fin d ≃ S` as a function `g` of `d` variables; its multilinear representative keeps the
coefficient of `∏_{i ∈ S} X_i`, so `deg(g) = d`, and each sensitive variable of `g` at `z` is one of
`f` at the extension of `z` by false, so `s(g) ≤ s(f)`. With `H = {z | g(z) ≠ [|z| odd]}`, `g` is
the dictionary function of `H`, so `2|H| ≠ 2^d` and
`h(d) ≤ max(maxDegreeIn H, maxDegreeIn Hᶜ) = s(g) ≤ s(f)`.

**Checks.**
- The identity `s(g) = max(maxDegreeIn H, maxDegreeIn Hᶜ)` and the criterion `deg g = m` if and
  only if `2|H| ≠ 2^m` (for `m ≥ 1`) hold for every set `H` of inputs with `m ≤ 4`.
- With `h(m) = √m`, the first statement is Huang's theorem (DecisionTreeComplexity 5.1, applied to
  whichever of `H` and `Hᶜ` has more than `2^(m−1)` elements), and the second is
  DecisionTreeComplexity 5.2.
- For `m = 0` both statements force `h(0) ≤ 0`; `2|H| ≠ 2^m` is the form of `|H| ≠ 2^(m−1)` that
  needs no natural-number subtraction.

*Needs:* 1.1; Tau Ceti `TauCeti.existsUnique_exactlyRepresents`,
`TauCeti.totalDegree_eq_exactDegree`; Mathlib `Finset.card_compl`, `Fintype.card_fun`,
`Finset.exists_max_image`. (Proved here; the monotonicity of `h` in the cited statement is not
used.)

### Examples

The even inputs of the cube (`maxDegreeIn = 0`, and `2|H| = 2^m` for `m ≥ 1`) and Huang's
`h(m) = √m` against 3.1.

### Dependencies

1.1. Tau Ceti `TauCeti.existsUnique_exactlyRepresents`, `TauCeti.totalDegree_eq_exactDegree`.
Mathlib `Finset.card_compl`, `Fintype.card_fun`, `Finset.exists_max_image`.

## Layer 4: separating functions

### 4.1 `AND` of `OR`s

Define `orFun k`, `andFun k` and `andOfOrs k = blockCompose (andFun k) (orFun k)` on `k * k`
variables. Prove `measures_andOfOrs`: `s = C = k` and `deg = D = k²` (Buhrman–de Wolf,
Example 2, p. 11, for `s`, `C` and `deg`; the value of `D` is proved in the route); with the
chain `s ≤ bs ≤ C`, also `bs = k`.

Route: at an input true in exactly one variable of each `OR`, each of those `k` variables is
sensitive, so `s ≥ k`. A true input is certified by one true variable in each `OR`, a false input
by the `k` variables of a false `OR`, so `C ≤ k`; with `s ≤ bs ≤ C`
(`TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity`),
`s = C = k`. For `k ≥ 1`, `AND_k` is true on the single input of weight `k` and `OR_k` on
`2^(k−1) − 1` inputs of even and `2^(k−1)` of odd weight, so both have degree `k` by 1.1; for
`k = 0` both are constant, of degree `0`. By 1.2, `deg = k · k`; with `deg ≤ D`
(`TauCeti.exactDegree_le_decisionTreeDepth`) and `D ≤ k²` (`TauCeti.decisionTreeDepth_le`),
`D = k²`.

**Checks.**
- Computed exactly for `k ≤ 3`: `(s, bs, C, deg, D) = (0, 0, 0, 0, 0)`, `(1, 1, 1, 1, 1)`,
  `(2, 2, 2, 4, 4)`, `(3, 3, 3, 9, 9)`.
- `k = 0`: the function on no variables is constantly true.

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.sensitivity_le_blockSensitivity`,
`TauCeti.blockSensitivity_le_certComplexity`, `TauCeti.exactDegree_le_decisionTreeDepth`,
`TauCeti.decisionTreeDepth_le`. (Proved here.)

### 4.2 Iterated `E₁₂`

Define `e12`, true when one or two of three variables are true, and `iterE12 k` on `3 ^ k`
variables: one variable for `k = 0` and `blockCompose e12 (iterE12 k)` at the next step. Prove
`measures_iterE12`: `s = D = 3^k` and `deg = 2^k` (Buhrman–de Wolf, Example 3, p. 11, due to Nisan
and Szegedy, for `s` and `deg`; the value of `D` is proved in the route); with the chain
`s ≤ bs ≤ C ≤ D`, also `bs = C = 3^k`.

Route: by induction, `iterE12 k` is false at the false input and flipping any one variable makes it
true: the flipped copy changes from false to true and the other two stay false, so `e12` sees
exactly one true value. So `s ≥ 3^k`, and the chain `s ≤ bs ≤ C ≤ D ≤ 3^k`
(`TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity`,
`TauCeti.certComplexity_le_decisionTreeDepth`, `TauCeti.decisionTreeDepth_le`) gives equality. By
1.1, `deg(e12) < 3`, and by the coefficient formula of the Conventions the coefficient of `X₀X₁` is
`1 − 1 − 1 + 0 = −1`, so `deg(e12) = 2`; 1.2 with induction gives `deg = 2^k` (renaming the
variables by `Fin.cast` changes neither the degree nor the other measures).

**Checks.**
- Computed exactly: `k = 0, 1, 2` give `s = D = 1, 3, 9` and `deg = 1, 2, 4`.
- So `s(f) = deg(f)^(log₂ 3)` along the family, against `deg ≤ s²` of DecisionTreeComplexity 5.2.

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.sensitivity_le_blockSensitivity`,
`TauCeti.blockSensitivity_le_certComplexity`, `TauCeti.certComplexity_le_decisionTreeDepth`,
`TauCeti.decisionTreeDepth_le`. (Proved here.)

### 4.3 Rubinstein's function

Define `rubinsteinBlock m`, true when exactly two variables are true and they are `2j` and
`2j + 1` for some `j`, and `rubinstein k = blockCompose (orFun (2k)) (rubinsteinBlock (2k))` on
`(2k)²` variables. Prove `measures_rubinstein`: `s = 2k` and `bs ≥ 2k²`, so `bs ≥ s²/2`
(Huang, p. 2, for `bs = s²/2`; Buhrman–de Wolf, Example 1, p. 9).

Route: at the false input the `2k · k` pairs `{2j, 2j + 1}` of all blocks are disjoint sensitive
blocks, so `bs ≥ 2k²`. For `s ≥ 2k` (when `k ≥ 1`): at an input whose first block is `1100…0` and
whose other blocks are false, flipping any variable of the first block makes the value false.
For `s ≤ 2k`: at a true input with two true blocks no single flip changes the value, and with one
true block only flips inside it do, at most `2k`. At a false input a flip changes the value only
if it makes its block true. A false block has at most one such flip: if its weight is `1`, the
partner of its true variable in its pair; if its weight is `3`, the true variable outside the
unique true aligned pair; other weights have none. With `2k` blocks this is at most `2k`.

**Checks.**
- Computed exactly: `k = 1` (`n = 4`) gives `s = bs = 2`; `k = 2` (`n = 16`) gives `s = 4`, with
  the eight pairs of the route sensitive at the false input.
- The pairs must be aligned: with any two consecutive variables, as in the wording of
  Buhrman–de Wolf, the block `0100` has two sensitive flips and for `k = 2` the sensitivity is
  `8`, not `4`.
- `k = 0`: the function on no variables is constantly false and both sides are `0`.

*Needs:* 1.2; Tau Ceti `TauCeti.sensitivity`, `TauCeti.blockSensitivity`. (Proved here.)

### Examples

The three families above, with their measures for small `k`.

### Dependencies

§§4.1–4.2 use 1.1 and 1.2, §4.3 uses 1.2. Tau Ceti `TauCeti.sensitivity`,
`TauCeti.blockSensitivity`, `TauCeti.sensitivity_le_blockSensitivity`,
`TauCeti.blockSensitivity_le_certComplexity`, `TauCeti.certComplexity_le_decisionTreeDepth`,
`TauCeti.exactDegree_le_decisionTreeDepth`, `TauCeti.decisionTreeDepth_le`.

## Scope and ownership

This roadmap owns the block composition, `maxDegreeIn`, the functions `orFun`, `andFun`,
`andOfOrs`, `e12`, `iterE12`, `rubinsteinBlock` and `rubinstein`, and the theorems above.

Already in the libraries: Tau Ceti implements the definitions of DecisionTreeComplexity
(`TauCeti.DecisionTree`, `TauCeti.decisionTreeDepth`, `TauCeti.IsCertificate`,
`TauCeti.certComplexity`, `TauCeti.flipBlock`, `TauCeti.sensitivity`,
`TauCeti.blockSensitivity`, `TauCeti.ExactlyRepresents`, `TauCeti.exactDegree`) and proves the
chain `s ≤ bs ≤ C ≤ D`, `D ≤ n`, the uniqueness of the multilinear representative and
`deg ≤ D`; the statements here are made on these objects. DecisionTreeComplexity also owns
Nisan's bound `C ≤ s · bs`, the bounds `D ≤ C^(b) · bs`, `D ≤ bs³` and `D ≤ C^(0) C^(1)`,
symmetrization, the integer-point lemma, `bs ≤ 2 deg²`, `D ≤ deg² · bs`, Huang's theorem,
`deg ≤ s²` and `bs ≤ 2 s⁴`; these are cited and not restated.

Related formal work, none of it a supplier; nothing is taken from it. Mathlib's
`Archive/Sensitivity.lean`, which `import Mathlib` does not load, proves Huang's theorem on
induced subgraphs of the cube. In `leanprover/cslib`, the file
`Cslib/Computability/QueryComplexity/Measures.lean` (Vignesh Karri) defines the sensitivity, block
sensitivity and certificate complexity of a function `BitString n → Bool`, where `BitString n`
abbreviates `Fin n → Bool`, and proves `s ≤ bs ≤ C`. The repository
`cslib-community/cslib-frontier` (Samuel Schlesinger and others, Apache-2.0; commit `eaa0503e8`),
built on CSLib with that carrier and its own decision trees, degree and approximate degree,
proves without `sorry` the following five results, which for that reason are not targets here.
Its files below lie in `CslibFrontier/Computability/`.

- Nisan's theorem for monotone functions, `C = s`, `bs = s` and `D ≤ s²`:
  `Cslib.QueryComplexity.certificateComplexity_eq_sensitivity_of_monotone`,
  `Cslib.QueryComplexity.blockSensitivity_eq_sensitivity_of_monotone` and
  `Cslib.DecisionTree.complexity_le_sensitivity_sq_of_monotone`, in `QueryComplexity/Monotone.lean`.
- The evasiveness of nonconstant symmetric functions, `D = n`:
  `Cslib.DecisionTree.complexity_eq_card_of_isSymmetric`, in `DecisionTree/Symmetric.lean`.
- The inequality of Nisan and Szegedy, `(1 − 2ε) bs ≤ 2 adeg_ε²` for `ε ≥ 0` (taken in `ℝ≥0`),
  and `bs ≤ 6 adeg²` for `ε = 1/3`: `Cslib.QueryComplexity.one_sub_two_mul_mul_blockSensitivity_le`
  and `Cslib.QueryComplexity.blockSensitivity_le_six_mul_approxDegree_sq`, in
  `QueryComplexity/NisanSzegedy.lean`.
- The approximate degree of `OR_n` (`threshold n 1` there), `n ≤ 6 adeg²` and
  `adeg ≤ ⌊√(2n)⌋ + 1` by a rescaled Chebyshev polynomial:
  `Cslib.QueryComplexity.card_le_six_mul_approxDegree_threshold_one_right_sq` and
  `Cslib.QueryComplexity.approxDegree_threshold_one_right_le_sqrt`, in
  `QueryComplexity/ApproximateDegree/Or.lean`.
- Midrijānis's bound, `D ≤ deg · bs` and `D ≤ 2 deg³`:
  `Cslib.DecisionTree.complexity_le_degree_mul_blockSensitivity` and
  `Cslib.DecisionTree.complexity_le_two_mul_degree_pow_three`, in `QueryComplexity/Midrijanis.lean`.

Near the targets here it proves, in `DecisionTree/Evasive.lean`, that a function with a nonzero
top Fourier coefficient, for `n ≥ 1` one true on different numbers of inputs of even and of odd
weight, has `D = n` (the parity criterion of Rivest and Vuillemin; 1.1 is the statement about
the degree); in `QueryComplexity/Huang.lean`, `deg ≤ s²`; in `QueryComplexity/Threshold.lean`
and `QueryComplexity/Degree.lean`, the measures of threshold functions, majority, parity, `AND`
and `OR`; in `QueryComplexity/AndOrTree.lean`, `D = 4^k` for the binary `AND`–`OR` tree of depth
`2k`; in `QueryComplexity/AdjacentPair.lean` (Christian Reitwiessner), for the `OR` over about
`√n` blocks of the function true when exactly two adjacent variables of the block are true (an
exercise of Arora and Barak, the unaligned form of the function of 4.3), the bounds
`⌊√n⌋ ≤ s ≤ 3⌊√n⌋` and `n ≤ 3 bs`; and in `QueryComplexity/SensitivitySeparation.lean`,
functions with `bs > c s²` for every constant `c`. The repository
`google-deepmind/formal-conjectures` states, with `sorry`, in
`FormalConjectures/Paper/StrongSensitivityConjecture.lean`, the negation of `bs ≤ s²` for all
Boolean functions and the measures of an example of Nisan. The definitions here are those of
Tau Ceti and our own, in the shape `(Fin n → Bool) → Bool` with real multivariate
polynomials, and the statements are not taken from that work.

Outside the scope: randomized and quantum query measures; Simon's lower bound on the sensitivity
of functions depending on all variables and the bound on the number of relevant variables in
terms of the degree; the theorem of von zur Gathen and Roche and Paturi's theorem for symmetric
functions; sharper or superquadratic separations of `bs` from `s` (Rubinstein's function is a
quadratic one); the multiplicativity of `D` and of `bs` under composition; the sharpness of
Huang's theorem.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Order/Lattice/Nat.lean`: `Nat.sInf_le` (the infimum of a set of natural numbers is at
  most every member). `Mathlib/Data/Finset/Lattice/Fold.lean`: `Finset.le_sup` (a member's value
  is at most the `sup`). `Mathlib/Data/Finset/Max.lean`: `Finset.exists_max_image` (a function on
  a nonempty finite set attains a largest value). `Mathlib/Data/Fintype/Card.lean`:
  `Finset.card_compl` (`|Hᶜ| = |α| − |H|`). `Mathlib/Data/Fintype/BigOperators.lean`:
  `Fintype.card_fun` (`|α → β| = |β|^|α|`).
- `Mathlib/Data/Nat/Choose/Sum.lean`: `Finset.sum_powerset_neg_one_pow_card` (the sum of
  `(−1)^|T|` over the subsets of a finite set is `1` for the empty set and `0` otherwise).
- `Mathlib/Logic/Equiv/Fin/Basic.lean`: `finProdFinEquiv : Fin m × Fin n ≃ Fin (m * n)`.
- `Mathlib/Algebra/MvPolynomial/Eval.lean`: `MvPolynomial.aeval`.
  `Mathlib/Algebra/MvPolynomial/Degrees.lean`: `MvPolynomial.totalDegree`.

### From Tau Ceti

- `TauCeti/Combinatorics/DecisionTree/Basic.lean`: `TauCeti.DecisionTree`,
  `TauCeti.decisionTreeDepth` (the least depth of a tree computing `f`) and
  `TauCeti.decisionTreeDepth_le` (`D ≤ n`).
- `TauCeti/Combinatorics/DecisionTree/Sensitivity.lean`: `TauCeti.flipBlock`,
  `TauCeti.IsCertificate`, `TauCeti.certComplexity`, `TauCeti.sensitivityAt`,
  `TauCeti.sensitivity`, `TauCeti.blockSensitivity`, and for every `f` the chain
  `TauCeti.sensitivity_le_blockSensitivity`, `TauCeti.blockSensitivity_le_certComplexity`,
  `TauCeti.certComplexity_le_decisionTreeDepth` (`s ≤ bs ≤ C ≤ D`).
- `TauCeti/Combinatorics/BooleanFunction/Degree.lean`: `TauCeti.ExactlyRepresents`,
  `TauCeti.exactDegree`; for a finite index type, `TauCeti.existsUnique_exactlyRepresents`
  (exactly one polynomial in `MvPolynomial.restrictDegree ι ℝ 1` represents `f`),
  `TauCeti.totalDegree_eq_exactDegree` (its total degree is `exactDegree f`) and
  `TauCeti.exactDegree_eq_zero_iff` (`deg f = 0` exactly when `f` is constant).
- `TauCeti/Combinatorics/DecisionTree/Degree.lean`: `TauCeti.exactDegree_le_decisionTreeDepth`
  (`deg ≤ D`).
- `TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean`: `TauCeti.bit` (the `0`/`1`
  point of an input).

## References

- Harry Buhrman and Ronald de Wolf, *Complexity measures and decision tree complexity: a survey*,
  Theoretical Computer Science 288 (2002), 21–43; the authors' preprint (27 pages) from Ronald de
  Wolf's page at CWI, whose lemma, proposition, example and page numbers are used above.
- Hao Huang, *Induced subgraphs of hypercubes and a proof of the Sensitivity Conjecture*, Annals
  of Mathematics 190 (2019), 949–955; arXiv:1907.00847, version 1, Theorem 1.3 and p. 2.
- Attributions made in prose without a locator: György Turán (sensitivity of symmetric
  functions, 1984); Yaoyun Shi and Andrew Yao (the full-degree criterion); Noam Nisan and Mario
  Szegedy (the iterated `E₁₂`, 1994); Craig Gotsman and Nathan Linial (the equivalence, 1992);
  David Rubinstein (the separating function, 1995); Noam Nisan (monotone functions, 1991) and
  Gatis Midrijānis (`D ≤ deg · bs`, 2004), named in Scope.
