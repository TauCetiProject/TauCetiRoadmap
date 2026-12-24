# Roadmap: metric Poincaré inequalities

**Summary.** This roadmap was written for three results that a machine-written Lean library
(OpenAI's library accompanying its Math Release preprints, the collection of the References)
assembles from named inputs: every zero of the completed L-function of an elliptic curve over ℚ
lies on the central line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals
the order of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of
abelian varieties over number fields are finite (TateShafarevichFiniteness). It serves them
through SamplingFromExpandingNets and its Part II, which state gossip, consensus and expanding
nets on flags in the collection's own form and compare them with the general statements here; it
proves none of the three results, and it is general mathematics in its own right.

The objects are Poincaré inequalities for maps from the states of a finite Markov chain into a
metric space, the nonlinear spectral gaps of Mendel and Naor. For a stochastic matrix Q on a
finite set V, a positive probability π on V, a pseudometric space X and p > 0, the Poincaré
constant γ_p(Q, π; X) is the least γ with `Σ π(x)π(y) d(f x, f y)^p ≤ γ Σ π(x)Q(x, y) d(f x, f y)^p`
for every f : V → X; the two-map constant γ⁺ uses two maps f, g in place of f. Averaging by
midpoints is studied in CN spaces: pseudometric spaces with a midpoint map satisfying the CN
inequality of Bruhat and Tits, with no completeness or geodesics assumed. The headline theorems:

- *Real and Hilbert targets.* If V has at least two states, then for every nonzero real inner
  product space H, γ_2(Q, π; H) = γ_2(Q, π; ℝ) = 1/γ, where γ is the spectral gap of Q for π.
- *Random midpoint rounds.* Let X be a CN space, μ a probability on the permutations of V with
  kernel P_μ(x, y) = μ{σ : σ x = y}, and K > 0 such that every g : V → X satisfies
  Var(g) ≤ K·E(P_μ; g). If f_t is obtained from f by replacing, t times, the current map h by
  x ↦ m(h x, h(σ x)) with independent σ of law μ, then 𝔼 Var(f_t) ≤ (1 − 1/(2K))^t·Var(f), and
  the same bound holds for the Fréchet variance.
- *Lazy walks.* Under the same hypothesis, the lazy walk L = (I + P_μ)/2 satisfies
  γ_2(Lⁿ; X) ≤ 16 for every integer n ≥ 3K, and its Cesàro average stopped at a uniform time
  below k satisfies γ_2 ≤ 16 for every k ≥ 8K.
- *Zig-zag sub-multiplicativity.* For regular multigraphs given by involutive rotation maps R
  and S, the second on the ports of the first, and every symmetric kernel K : X × X → [0, ∞),
  γ⁺(R ⓩ S; K) ≤ γ⁺(R; K)·γ⁺(S; K)².

MarkovChainMixing provides the Dirichlet form and the spectral gap with which the constant for
real targets is identified. ComparisonOfMarkovChains provides the paths, flows and edge loads
whose comparison of Dirichlet forms is extended here to metric targets. ExpanderConstructions
provides rotation maps, the spectral parameter and the zig-zag and replacement products that
Layer 4 bounds. CATZeroSpaces provides the CN inequality, the variance inequality and the
barycentres of complete CAT(0) spaces.

Layer 1 below defines the constants, computes them for real and Hilbert targets and gives their
calculus. Layer 2 treats CN spaces: midpoints and variances, one round of midpoint averaging,
random rounds under a Poincaré inequality, and Jensen's inequality along a lazy walk with the cost
of consensus. Layer 3 compares chains through paths and flows, bounds powers and lazy walks, and
states the nonlinear spectral calculus of Mendel and Naor for barycentric targets. Layer 4 bounds
the two-map constant of tensor, zig-zag, replacement and derandomized products and iterates
Cesàro averaging, edge completion and the zig-zag product.

## Conventions

- **Numbering.** The sections are numbered continuously across the layers (1.1–1.3, 2.4–2.7,
  3.8–3.10, 4.11–4.12), and an item is cited by its section and its letter, as §2.6(b).
- **Statuses.** Every section carries a status. *T1*: the route written in the section is
  complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and the sections of this
  roadmap that its *Needs:* line cites.
  *T2*: the statement is exact and the route is an outline naming its steps, the detailed proof
  being that of the source theorem named. Section 3.10 is T2; every other section is T1, and 4.12
  is T1 relative to 3.10.
- **States and kernels.** V is a finite nonempty type (`Fintype`, `Nonempty`, and `DecidableEq`
  where matrices are multiplied). π is a positive probability vector on V: π(x) > 0 for all x and
  Σ_x π(x) = 1. A kernel is a stochastic matrix Q on V, an element of Mathlib's
  `Matrix.rowStochastic` (entries ≥ 0, rows summing to 1); Qⁿ is the matrix power and Q⁰ = I.
  π is stationary for Q if Σ_x π(x)Q(x, y) = π(y) for all y, and Q is reversible for π if
  π(x)Q(x, y) = π(y)Q(y, x) for all x, y. u is the uniform probability, `uniform` V, with
  u(x) = 1/|V|; where no probability is named it is u.
- **Matrices and Markov kernels.** For a Markov kernel κ on V (measurable singletons), Tau Ceti's
  `ProbabilityTheory.Kernel.transitionMatrix` of κ (entries `(κ x).real {y}`) is stochastic
  (`ProbabilityTheory.Kernel.transitionMatrix_mem_rowStochastic`), and every stochastic matrix,
  read with entries in ℝ≥0, is the matrix of the Markov kernel `Matrix.rowStochastic.toKernel`
  (`Matrix.rowStochastic.toMatrix_toKernel`). A probability measure π is read as the vector
  x ↦ π.real {x}. "The spectral gap of Q for π" is Tau Ceti's `ProbabilityTheory.Kernel.spectralGap`
  of the kernel of Q and the measure with these masses (MarkovChainMixing §2.4).
- **Targets and kernels on X.** X is a pseudometric space and p > 0 a real exponent; d^p is the
  real power, the kernel `distPow` X p. A kernel on X, in the sense of Mendel and Naor (MN14 (3),
  p. 2), is a symmetric function K : X × X → [0, ∞); d^p is one.
- **Energies.** For f, g : V → X and a kernel K on X:
  - the pairwise energy `Var_K(π; f) = Σ_(x,y) π(x)π(y) K(f x, f y)` and the energy of Q,
    `E_K(Q, π; f) = Σ_(x,y) π(x)Q(x, y) K(f x, f y)`;
  - their two-map forms `Var_K(π; f, g) = Σ π(x)π(y) K(f x, g y)` and
    `E_K(Q, π; f, g) = Σ π(x)Q(x, y) K(f x, g y)`, the functions `pairEnergy` and `kernelEnergy`
    (the energies of one map are the case g = f);
  - for K = d^p the index is p (Var_p, E_p), for p = 2 it is dropped, and π is dropped when it
    is u; `D(f, g) = Σ_x π(x) d(f x, g x)²`.

  No factor 1/2 is used. For real f, Var(π; f) = 2·Var_π f (Mathlib's `ProbabilityTheory.variance`)
  and E(Q, π; f) = 2·dirichletForm (Tau Ceti `ProbabilityTheory.Kernel.dirichletForm`, which
  carries the factor 1/2). Witness: on two states with π = u and f = (0, 1), Var(f) = 1/2 and
  Var_π f = 1/4.
- **Constants.** Constants take values in [0, ∞] (Mathlib's `ℝ≥0∞`): an infimum over the empty
  set is ∞, 1/0 = ∞, 1/∞ = 0 and 0·∞ = 0. A two-map constant is 0 only when its kernel vanishes
  on X (1.1), so the products of constants in 4.11 and 4.12 never meet 0·∞. The statements of
  Layers 2 and 3 with a Poincaré hypothesis assume it as an inequality Var(g) ≤ K·E(P_μ; g) for
  all g, with a real K > 0, which involves no infimum.
- **Permutations.** Sym(V) is the group of permutations of V, Mathlib's `Equiv.Perm`. μ is a
  probability vector on Sym(V), and `P_μ = Σ_σ μ(σ)·permMatrix σ` (the matrix `permKernel` μ),
  so that P_μ(x, y) = μ{σ : σ x = y} (Mathlib's `Equiv.Perm.permMatrix` of σ has the entry 1 at
  (x, σ x)). P_μ is doubly stochastic, so u is stationary for it, and by Birkhoff's theorem every
  doubly stochastic matrix is P_μ for some μ (Mathlib `doublyStochastic`,
  `exists_eq_sum_perm_of_mem_doublyStochastic`). Witness: for the
  rotation ρ(x) = x + 1 of ℤ/3 and μ the point mass at ρ, P_μ(0, 1) = 1 and P_μ(1, 0) = 0.
  For one permutation σ, `E(σ; f) = (1/|V|) Σ_x d(f x, f(σ x))²`, the energy of its permutation
  matrix.
- **Lazy walks and averages.** L_μ = (I + P_μ)/2 is the lazy kernel, `lazyKernel` μ: the
  transition matrix of the lazy kernel of MarkovChainMixing §2.4 (Tau Ceti
  `ProbabilityTheory.Kernel.lazyKernel`, in another namespace) applied to the Markov kernel of
  P_μ, by `ProbabilityTheory.Kernel.transitionMatrix_lazyKernel`. The Cesàro
  average of a matrix A is `𝒜_t(A) = (1/t) Σ_(0≤s<t) A^s` for t ≥ 1 (MN14 (16), p. 8), the
  matrix `cesaro` A t, so 𝒜_1(A) = I and
  𝒜_2(A) = (I + A)/2; S_k = 𝒜_k(L_μ) is the lazy walk stopped at a uniform time below k.
- **Runs.** For a midpoint map m (2.4), f : V → X and σ ∈ Sym(V), `f^σ(x) = m(f x, f(σ x))`, the
  map `midpointRound` m f σ. The run from f along σ_1, …, σ_t is f_0 = f,
  f_s = (f_(s−1))^(σ_s), the map `run` m f σ. For a run with law μ, 𝔼 is the finite sum over
  (σ_1, …, σ_t) ∈ Sym(V)^t with the weights μ(σ_1)⋯μ(σ_t), written `runExpect` μ t. A remark, not a
  target: the statements of 2.6(b)–(e), 2.7(b)–(d) and 3.9(c) involve a run only through the
  joint laws of the pairs (f, f_t), t ≥ 0 (and, in 3.9(c)(iii), the numbers 𝔼 R_t), so they hold,
  after averaging over the initial map, for every family of random maps (g_t) such that for each
  t the pair (g_0, g_(t+1)) has the law of (g_0, (g_t)^σ) with σ of law μ independent of
  (g_0, g_t); by induction on t, (g_0, g_t) then has the law of an initial map and its run.
- **Ordered fields.** A remark, not a target: the routes of the statements of 2.5–3.9 about Var,
  E and D (p = 2) use only the operations of an ordered field, except those of 2.7(d), 3.9(c)(i)
  and 3.9(c)(iv) (square roots and the exponential), so they apply verbatim to "distances" with
  values in an ordered field satisfying the axioms of a pseudometric and the CN inequality.
- **Multigraphs.** As in ExpanderConstructions §1.1, a d-regular multigraph G on V is an
  involutive rotation map R : V × P → V × P with |P| = d ≥ 1 ports; A_G is Tau Ceti's
  `TauCeti.normAdj` of R, symmetric (`TauCeti.isSymm_normAdj`) and doubly stochastic
  (`TauCeti.normAdj_mem_doublyStochastic`); constants of G mean those of A_G with π = u. The
  constants depend only on the adjacency counts `TauCeti.adjCount` of R, while the products of
  Layer 4 depend on the labelling. A multigraph described by its adjacency counts (a symmetric matrix of
  natural numbers with constant row sums d ≥ 1) is given by an involutive rotation map
  (`TauCeti.exists_involutive_adjCount_eq`), and the statements about it hold for every such map.
- **Letters with several meanings.** K is a kernel on X in 1.1, 1.3 and Layer 4, the constant of a
  Poincaré hypothesis in Layers 2 and 3, and the constant of p-barycentricity in 3.10, as in the
  sources; each section says which. λ(R) is the spectral parameter of a rotation map and λ a
  probability on pairs of permutations in 3.8(b).
- **Sources.** MN14, MNB, NS and KT are cited by the numbers printed in the arXiv versions listed
  under References. OAI26lib is the source collection's Lean library, cited by the paths of its
  files below lean/OAI/NumberTheory/EllipticRank/, written ER/…, and the names of its
  declarations in plain type; it states special forms (maps into a space of flags, values in an
  ordered field, inequalities up to negligible errors), named where cited, and no statement here
  depends on it.

## Layer 1: Poincaré constants

This layer defines the constants, identifies them with those of the literature, computes them
for real and Hilbert targets, and proves the rules by which they change with the target, the
kernel and the probability.

### 1.1 Poincaré constants of a kernel

Let (V, π, Q) be as in the Conventions, X a pseudometric space and p > 0.

(a) *The Poincaré constant.* Define γ_p(Q, π; X) ∈ [0, ∞], the function `poincareConst`, as the
infimum of the reals γ ≥ 0 such that Var_p(π; f) ≤ γ·E_p(Q, π; f) for every f : V → X, and ∞ if
there is none. API:

- When it is finite the infimum is attained: for each f the admissible γ form a closed
  half-line, all of [0, ∞) or the empty set.
- If a real γ ≥ 0 satisfies the inequality for every f, then γ_p(Q, π; X) ≤ γ.
- γ_p(Q, π; X) = 0 when every f has Var_p(π; f) = 0, for instance when V has one state or X has
  diameter 0; conversely, γ_p(Q, π; X) = 0 forces Var_p(π; f) = 0 for every f.

(b) *The two-map constant.* Define γ⁺_p(Q, π; X), the function `twoMapPoincareConst`, as the
infimum of the γ ≥ 0 such that Var_p(π; f, g) ≤ γ·E_p(Q, π; f, g) for all f, g : V → X. Taking
g = f gives γ_p ≤ γ⁺_p. When finite it is attained.

(c) *Instances.*

- (i) For a symmetric stochastic n × n matrix A and π = u, γ_p(A; X) and γ⁺_p(A; X) are the
  constants γ(A, d_X^p) and γ₊(A, d_X^p) of Mendel and Naor (MN14 (3), p. 2, and (7), p. 5): with
  π = u, Var_p is the left side of those inequalities and E_p the right side without the factor γ.
- (ii) For a d-regular multigraph G with d ≥ 1, given by an involutive rotation map R
  (ExpanderConstructions §1.1), A_G = `TauCeti.normAdj` of R is a symmetric stochastic matrix,
  and the constants of G are those of A_G.
- (iii) A weighted graph is a symmetric m : V × V → [0, ∞) with m(x) = Σ_y m(x, y) > 0 for all x.
  Put π(x) = m(x)/Σ_z m(z) and Q(x, y) = m(x, y)/m(x). Then Q is stochastic and reversible for π,
  and the nonlinear spectral gap λ(G, X) of Kondo and Toyoda (KT, Definition 1.1, p. 1, stated
  there for a connected simple graph with at least two vertices, m positive exactly on its edges,
  and X with at least two points) is 1/γ_2(Q, π; X): both sides of its inequality are those of (a)
  multiplied by Σ_z m(z).
- (iv) For p ≥ 2 and σ ∈ ℝ, the Poincaré modulus Λ_X^(p)(σ) of Naor and Silberman (NS,
  Definition 4.3, p. 12) satisfies Λ_X^(p)(σ)^p = sup γ_p(Q, π; X), the supremum over the finite
  irreducible chains (V, Q, π) reversible for π whose spectral gap (MarkovChainMixing §2.4) is at
  least σ; it suffices to take V = {1, …, n}, as the constants are invariant under relabelling
  the states.

(d) *Kernels on X.* The same definitions with a kernel K on X in place of d^p give γ(Q, π; K) and
γ⁺(Q, π; K), the functions `poincareConstKernel` and `twoMapPoincareConstKernel`, with the same
API; γ_p(Q, π; X) = γ(Q, π; d^p) and γ⁺_p(Q, π; X) = γ⁺(Q, π; d^p). Layer 4 uses them. For nonempty X,
γ⁺(Q, π; K) = 0 exactly when K vanishes on X × X, and otherwise γ⁺(Q, π; K) ≥ 1: for the constant
maps f ≡ a and g ≡ b both sides of the two-map inequality reduce to K(a, b), as π is a probability
and Q is stochastic.

Route. (a) For fixed f the admissible γ are [Var/E, ∞) if E > 0, [0, ∞) if E = 0 = Var, and none if
E = 0 < Var; an intersection of closed up-sets of [0, ∞) is a closed up-set. The converse in the
last item: if 0 is admissible, Var_p(π; f) ≤ 0. (b), (c)(i), (c)(ii) and (c)(iv) unfold the
definitions; the stochasticity of Q in (c)(iii) is m(x)/m(x) = 1, and its reversibility and the
scaling are the identities π(x)π(y)·Σ_z m(z) = m(x)m(y)/Σ_z m(z) and
π(x)Q(x, y)·Σ_z m(z) = m(x, y). (d) as stated.

**Checks.**

- Complete resampling Π(x, y) = π(y) has E_p(Π, π; f) = Var_p(π; f), so γ_p(Π, π; X) = 1 as soon
  as some f has Var_p > 0. A normalisation with the factor 1/2 on the energy only, as in the
  Dirichlet form, would give 2.
- The identity kernel has E_p(I, π; f) = 0 for every f, so γ_p(I, π; X) = ∞ when V has two states
  and X two points at positive distance, and γ_p(I, π; X) = 0 when X is a point.
- For μ uniform on the n(n − 1)/2 transpositions of a set of n ≥ 2 points, P_μ(x, y) = 2/(n(n − 1))
  for x ≠ y, so `E(P_μ; f) = (1/n)·(2/(n(n − 1)))·Σ_(x≠y) d(f x, f y)² = (2/(n − 1))·Var(f)` for
  every f and every n; hence γ_2(P_μ; X) = (n − 1)/2 for every X with two points at positive
  distance. For n = 3 and f = (0, 0, 1) in ℝ: Var(f) = 4/9 and E(P_μ; f) = 4/9.
- On two states with the swap S and f = (a, b) at distance d: Var(f) = d²/2 and E(S; f) = d², so
  γ_2(S; X) = 1/2; but γ⁺_2(S; X) = ∞, since g = (b, a) makes the right side of (b) vanish while
  its left side is d²/2.

The collection's ER/SAM/Port.lean (Expands) is the special form of the inequality of (a) with
p = 2 and γ = 100, for a family of permutations of a finite set indexed by uniformly drawn seeds
and for maps into a bounded part of a space of flags, up to negligible errors; it is a definition
there, with nothing proved.

*Needs:* ExpanderConstructions §1.1; MarkovChainMixing §2.4; Mathlib `Matrix.rowStochastic`;
Tau Ceti `TauCeti.normAdj`, `TauCeti.isSymm_normAdj`, `TauCeti.normAdj_mem_doublyStochastic`.

*Status:* T1.

### 1.2 Real and Hilbert targets

Let (Q, π) be as in the Conventions, and p = 2 except in (c). Item (a), and the last sentence of
(c), which applies (a) to (P + Pᵀ)/2, assume that V has at least two states; the other statements
hold for every nonempty V.

(a) If V has at least two states, then for every stochastic Q and positive probability π,
γ_2(Q, π; ℝ) = 1/γ, where γ is the spectral gap of Q for π (MarkovChainMixing §2.4; Tau Ceti
`ProbabilityTheory.Kernel.spectralGap`), with 1/0 = ∞. The theorem
`poincareConst_real_eq_inv_spectralGap` states it for the transition matrix of a Markov kernel κ
and a probability measure charging every state, which covers every (Q, π) by the dictionary of the
Conventions. On one state it fails: γ_2 = 0 there, while the spectral gap has the junk value 0,
whose reciprocal is ∞.
If Q is irreducible and reversible for π, this is 1/(1 − l₂), with l₂ the greatest eigenvalue of Q
other than 1 (MarkovChainMixing §2.4, its third item; Tau Ceti
`ProbabilityTheory.Kernel.IsReversible.isGreatest_spectrum_diff_one`). For a symmetric stochastic
matrix A and π = u this is the reciprocal spectral gap 1/(1 − λ₂(A)) of MN14 (1), p. 2.

(b) For every real inner product space H ≠ 0, γ_2(Q, π; H) = γ_2(Q, π; ℝ) (MN14 (2), p. 2, for
symmetric stochastic matrices and L_2). The route below uses neither the stochasticity of Q nor
the positivity of π: the identity holds for every real square matrix Q and every real vector π on
V, and `poincareConst_innerProductSpace_eq_real` states it in that generality.

(c) If π is stationary for Q, the adjoint `Q*(x, y) = π(y)Q(y, x)/π(x)` is stochastic, and
E_p(Q, π; f) = E_p(Q*, π; f) = E_p((Q + Q*)/2, π; f) for every target X, every p > 0 and every f;
so γ_p(Q, π; X) = γ_p((Q + Q*)/2, π; X), and (Q + Q*)/2 is reversible for π. The same identities
hold with any kernel K on X in place of d^p. For a doubly stochastic P and π = u, Q* = Pᵀ; if V
has at least two states, then γ_2(P; ℝ) is the reciprocal spectral gap of (P + Pᵀ)/2, by the
identity above and (a) applied to (P + Pᵀ)/2.

(d) *Two maps.* For an involutive rotation map R with at least one port (ExpanderConstructions
§1.1), A = A_R its normalised matrix and π = u: γ⁺_2(A; ℝ) = γ⁺_2(A; H) = 1/(1 − λ(R)) for
every real inner product space H ≠ 0, with 1/0 = ∞ and λ(R) the spectral parameter of
ExpanderConstructions §1.2 (Tau Ceti `TauCeti.secondEigenvalue`) (MN14 (6), p. 5, for symmetric
stochastic matrices and L_2).

(d′) *Two maps, symmetric stochastic matrices.* For a symmetric stochastic matrix A on V let
λ(A), the number `zeroSumSpectralRadius` A, be the supremum of |xᵀAx| over the real vectors x
with Σ_v x(v) = 0 and xᵀx ≤ 1, the quantity of ExpanderConstructions §1.2 for a matrix; it is the
largest |λ_i(A)|, i ≥ 2, of MN14, p. 5 (and 0 on one state). Then
γ⁺_2(A; ℝ) = γ⁺_2(A; H) = 1/(1 − λ(A)) for every real inner product space H ≠ 0, with 1/0 = ∞
(MN14 (6), p. 5); this is `twoMapPoincareConst_eq_inv_one_sub`. By the definitions,
λ(A_R) = λ(R) for the normalised matrix A_R of an involutive rotation map R, so (d) is the case
A = A_R. API of λ(A): 0 ≤ λ(A) ≤ 1; |⟨x, A y⟩| ≤ λ(A)·‖x‖·‖y‖ for all x, y with coordinate sum 0;
the supremum is attained.

Route. (a) By the factor 2 of the Conventions, Var ≤ γ·E for all real f says that
Var_π f/dirichletForm ≤ γ whenever Var_π f ≠ 0 (and that dirichletForm = 0 forces Var_π f = 0 when
γ < ∞); some f has Var_π f ≠ 0, as π(x) > 0 and |V| ≥ 2. So γ_2 is the supremum of
Var_π f/dirichletForm over the f with Var_π f ≠ 0, the reciprocal of the infimum defining the
spectral gap; the identity `Σ π(x)π(y)(f x − f y)² = 2 Var_π f` for a probability π is the
expansion of the square. The second statement is the cited eigenvalue characterisation. (b) ≥:
the map t ↦ t·e with ‖e‖ = 1 is an isometry ℝ → H, and 1.3(a). ≤: given f, the span W of f(V) is
finite-dimensional with an orthonormal basis (e_i) (Mathlib `stdOrthonormalBasis`);
`‖f x − f y‖² = Σ_i ⟨e_i, f x − f y⟩²` (Mathlib `OrthonormalBasis.sum_sq_inner_right`); apply the
real inequality to each coordinate map and add. (c) Exchange x and y in the sum; stationarity
gives the row sums of Q*. (d′) For real f, g write f = f̄ + f′ and g = ḡ + g′ with the means f̄, ḡ
and f′, g′ of coordinate sum 0. The left side of 1.1(b) is (f̄ − ḡ)² + (‖f′‖² + ‖g′‖²)/n, and its
right side without the factor γ is (f̄ − ḡ)² + (‖f′‖² + ‖g′‖² − 2⟨f′, A g′⟩)/n, because A is
doubly stochastic. A is symmetric and preserves the vectors of sum 0, so its restriction there is
a symmetric operator whose norm is the supremum of its absolute Rayleigh quotient (Mathlib
`ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`), λ(A); hence |⟨f′, A g′⟩| ≤ λ(A)‖f′‖‖g′‖,
with equality for f′ a vector attaining the supremum (it exists by compactness) and g′ a multiple
of ±f′. So γ is admissible exactly when γ ≥ 1 and (γ − 1)(s² + t²) ≥ 2γλ(A)·s·t for all s, t ≥ 0,
that is when γ(1 − λ(A)) ≥ 1. On one state both sides agree and γ⁺ = 1 = 1/(1 − 0). Hilbert
targets: coordinates, as in (b), and the isometry of (b) for the converse. (d) For A = normAdj R
the bound and its attainment are `TauCeti.norm_toLp_normAdj_mulVec_le` and
`TauCeti.isGreatest_secondEigenvalue`.

**Checks.**

- The walk on the 6-cycle of MarkovChainMixing §2.4 (stay 1/2, step +1 with probability 9/20, −1
  with 1/20) has u stationary and symmetrisation the lazy walk on the cycle (stay 1/2, ±1 with
  1/4 each), whose gap there is 1/4; so γ_2 = 4 for real targets, and the energies of the walk and
  of its symmetrisation agree (both 1/6 at the indicator of a state, both 5/2 at f(x) = x on
  {0, …, 5}), as (c) requires.
- On two states let A have off-diagonal entry a ∈ (0, 1]. Then γ_2(A; ℝ) = 1/(2a), λ(A) = |1 − 2a|
  and γ⁺_2(A; ℝ) = 1/(1 − |1 − 2a|): the two constants agree for a ≤ 1/2 and differ for a > 1/2;
  at a = 1 (the swap) they are 1/2 and ∞, as in the Checks of 1.1.
- On one state, P = (1) is doubly stochastic and every map has Var = 0, so γ_2(P; ℝ) = 0, while
  (P + Pᵀ)/2 = (1) has the junk spectral gap 0, whose reciprocal is ∞: the last sentence of (c),
  like (a), needs two states, and the rest of (c) holds there (all energies vanish).
- K₅ with the labelling of ExpanderConstructions §1.1: λ = 1/4, so γ⁺_2 = 4/3, while the second
  eigenvalue −1/4 gives γ_2 = 4/5.
- For p = 2, a nonzero Hilbert space H and 0 < σ ≤ 2, (a) and (b) give Λ_H^(2)(σ) = σ^(−1/2) in
  1.1(c)(iv) (NS, the remark after Definition 4.3), the supremum being attained by the two-state
  chain with transition probabilities summing to σ; a Markov chain has spectral gap at most 2
  (Tau Ceti `ProbabilityTheory.Kernel.Invariant.spectralGap_le_two`).

*Needs:* §§1.1 and 1.3; MarkovChainMixing §§2.1 and 2.4; ExpanderConstructions §§1.1 and 1.2;
Tau Ceti `ProbabilityTheory.Kernel.spectralGap`, `ProbabilityTheory.Kernel.dirichletForm`,
`ProbabilityTheory.Kernel.transitionMatrix`,
`ProbabilityTheory.Kernel.IsReversible.isGreatest_spectrum_diff_one`, `TauCeti.secondEigenvalue`,
`TauCeti.norm_toLp_normAdj_mulVec_le`, `TauCeti.isGreatest_secondEigenvalue`; Mathlib
`ProbabilityTheory.variance`, `stdOrthonormalBasis`, `OrthonormalBasis.sum_sq_inner_right`,
`ContinuousLinearMap.norm_eq_iSup_rayleighQuotient`.

*Status:* T1.

### 1.3 Calculus of the constant

Fix (V, π, Q) and p > 0. Items (a) and (b), the general statement of (c) (with the two-map sums
in both of its hypotheses) and (c)(iii) hold for γ⁺_p with the same routes. Item (c)(i) holds for
γ⁺_p when Q′(x, y) ≤ c·Q(x, y) for all x and y, the diagonal included. In place of (c)(ii),
γ⁺_p((1 − a)I + aQ, π; X) ≤ γ⁺_p(Q, π; X)/a for 0 < a ≤ 1, and equality can fail (Checks).

(a) *Targets.* If φ : Y → X is isometric (d_X(φ a, φ b) = d_Y(a, b)), then
γ_p(Q, π; Y) ≤ γ_p(Q, π; X); in particular for a subset Y ⊆ X with the restricted pseudometric.
If c·d_Y ≤ d_X(φ·, φ·) ≤ C·d_Y with 0 < c ≤ C, then γ_p(Y) ≤ (C/c)^p·γ_p(X). Multiplying d by a
constant c > 0 does not change γ_p. For the completion X̂ of X (Mathlib `UniformSpace.Completion`),
γ_p(Q, π; X̂) = γ_p(Q, π; X).

(b) *Products.* For p ≥ 1 and nonempty pseudometric spaces X_1, …, X_k with the ℓ^p product
metric (d^p = Σ_i d_i^p; Mathlib `PiLp`, `PiLp.dist_eq_sum`, and `WithLp` for two factors,
`WithLp.prod_dist_eq_add`), γ_p(Q, π; Π_i X_i) = max_i γ_p(Q, π; X_i). With CATZeroSpaces §6.1,
the L² product of two CAT(0) spaces is CAT(0), so for each K the CAT(0) spaces X with
γ_2(Q, π; X) ≤ K are closed under L² products.

(c) *Domination.* Let (Q′, π′) be a second kernel and positive probability on V. If A, B > 0 are
reals with E_p(Q′, π′; f) ≤ A·E_p(Q, π; f) and Var_p(π; f) ≤ B·Var_p(π′; f) for all f (for instance
B = max_(x,y) π(x)π(y)/(π′(x)π′(y))), then γ_p(Q, π; X) ≤ A·B·γ_p(Q′, π′; X). For X = ℝ, p = 2 and
π stationary for Q, the comparison of MarkovChainMixing §2.4 (its last item) has max_x π(x)/π′(x)
in place of this B; its route uses the mean, which a metric target does not have. Cases:

- (i) the same π, and Q′(x, y) ≤ c·Q(x, y) for all x ≠ y with c > 0, give A = c (the diagonal
  terms vanish): γ_p(Q, π; X) ≤ c·γ_p(Q′, π; X);
- (ii) laziness: for 0 < a ≤ 1, γ_p((1 − a)I + aQ, π; X) = γ_p(Q, π; X)/a, so γ_p of the lazy
  kernel (I + Q)/2 is 2γ_p(Q, π; X);
- (iii) for regular multigraphs G_1 and G_2 on one vertex set, of degrees 1 ≤ d_1 ≤ d_2, with
  adjacency counts of G_1 at most those of G_2 entrywise, γ(G_2) ≤ (d_2/d_1)·γ(G_1); and the
  D-edge completion C_D(G) of a d-regular G, for 2 ≤ d ≤ D with D = md + r and 0 ≤ r < d (each
  edge taken m times and r loops added at each vertex: adjacency counts m·adjCount + r·I, as in
  MN14 Definition 2.8, p. 18), satisfies γ(C_D(G)) ≤ 2γ(G). Both hold for every kernel K on X and
  for γ⁺ as well (MN14 Lemmas 2.7 and 2.9, p. 18).

Route. (a) The inequality for f : V → Y is that for φ ∘ f, with every distance changed by a factor
between c and C. Completion: ≤ by the isometry X → X̂ (`UniformSpace.Completion.dist_eq`) and the
first statement, read with X̂ in place of X; ≥: for F : V → X̂ choose f_j : V → X with
f_j(x) → F(x) for every x (`UniformSpace.Completion.denseRange_coe`); both sides are finite sums
continuous in the values, as t ↦ t^p is continuous on [0, ∞) for p > 0. (b) ≤: d^p is the sum of
the d_i^p; apply each factor's inequality to the coordinate maps and add. ≥: fixing the other
coordinates embeds X_i isometrically, and (a). (c) Var_p(π) ≤ B·Var_p(π′) ≤ B·γ(Q′)·E_p(Q′) ≤
A·B·γ(Q′)·E_p(Q). (ii) E_p((1 − a)I + aQ) = a·E_p(Q), the diagonal contributing 0. (iii) Entrywise
A_(G_2) ≥ (d_1/d_2)·A_(G_1), and A_(C_D(G))(x, y) = (m·E(x, y) + r[x = y])/(md + r) ≥
(m/(m + 1))·E(x, y)/d ≥ A_G(x, y)/2, the diagonal included, which also gives the two-map forms.
For γ⁺ in place of (c)(ii), the two-map energy of (1 − a)I + aQ is (1 − a)·Σ_x π(x)K(f x, g x) +
a·E_K(Q, π; f, g) ≥ a·E_K(Q, π; f, g).

**Checks.**

- On two states with uniform π, the lazy swap (I + S)/2 is Π: γ_2 = 2·(1/2) = 1, as the Checks of
  1.1 give for Π.
- For the two-map constant, γ⁺_2(S) = ∞ (1.1, Checks) while γ⁺_2((I + S)/2) = γ⁺_2(Π) = 1 (for Π
  the two sides of 1.1(b) coincide): laziness does not scale γ⁺. With Q = S and Q′ = Π, the bound
  Q′(x, y) ≤ (1/2)·Q(x, y) holds off the diagonal, and γ⁺_2(S) ≤ (1/2)·γ⁺_2(Π) fails: an
  off-diagonal bound does not control γ⁺.
- Edge completion: for the 4-cycle (d = 2) and D = 5, m = 2 and r = 1, the adjacency counts are
  2·adjCount + I with row sums 5, and A_(C_5)(x, x ± 1) = 2/5 ≥ 1/4 = A_G(x, x ± 1)/2.
- For X = ℚ and its completion ℝ the constants agree, so, when V has at least two states,
  γ_2(Q, π; ℚ) is the value that 1.2(a), a section resting on this one, computes for ℝ (a
  remark: nothing here uses 1.2).

*Needs:* §1.1; MarkovChainMixing §2.4; CATZeroSpaces §6.1; Mathlib `UniformSpace.Completion`,
`UniformSpace.Completion.dist_eq`, `UniformSpace.Completion.denseRange_coe`, `PiLp`,
`PiLp.dist_eq_sum`, `WithLp.prod_dist_eq_add`; Tau Ceti `TauCeti.adjCount`.

*Status:* T1.

### Examples

Complete resampling, the identity kernel, the swap and the lazy swap on two states; transpositions
of n points with γ_2 = (n − 1)/2 for every target; the 6-cycle walk of MarkovChainMixing and its
symmetrisation; the two-state matrices separating γ_2 from γ⁺_2; K₅; the edge completion of the
4-cycle.

### Dependencies

1.1 uses ExpanderConstructions §1.1 for multigraphs and MarkovChainMixing §2.4 for the spectral
gap in (c)(iv). 1.2 uses 1.1, 1.3 (the isometry of (a)), MarkovChainMixing §§2.1 and 2.4 and
ExpanderConstructions §§1.1 and 1.2. 1.3 uses 1.1, CATZeroSpaces §6.1 and Mathlib's completions
and ℓ^p products; it names MarkovChainMixing §2.4 for comparison. The last Check of 1.3 points
to 1.2(a), which rests on 1.3, and uses nothing of it.

## Layer 2: targets with the CN inequality

This layer defines CN spaces and the Fréchet variance of a finite family, and proves that
averaging along random permutations contracts the pairwise energy at the rate fixed by a Poincaré
inequality, with Jensen's inequality along the lazy walk and a bound for the cost of consensus.

### 2.4 Midpoints and variances

A CN space is a pseudometric space X with a map m : X × X → X, its midpoint map, such that

    (CN)   d(z, m(a, b))² ≤ (d(z, a)² + d(z, b)²)/2 − d(a, b)²/4   for all a, b, z ∈ X.

The predicate `IsCNMidpoint` m says that m satisfies (CN).

For the measure (δ_a + δ_b)/2 and a point m(a, b) at distance d(a, b)/2 from a and b, (CN) is the
2-barycentric inequality with constant 1 of Mendel and Naor, who take that inequality for the
measures on at most two points as a definition of CAT(0) metric spaces (MNB, p. 5); for complete
spaces it agrees with the geodesic definition, by (a).

(a) A CAT(0) space in the sense of CATZeroSpaces (Tau Ceti `TauCeti.IsCATZeroSpace`: geodesic, with
the CN inequality at every metric midpoint) is a CN space, with m(a, b) the point at time 1/2 of a
chosen geodesic segment from a to b; a complete CN space is CAT(0) (CATZeroSpaces §1.1,
(ii) ⇒ (i)). A subset closed under m is a CN space, so a CN space need be neither complete nor
geodesic: ℚ, or the dyadic points of ℝⁿ, with m(a, b) = (a + b)/2. The L² product of two CN spaces
with the coordinatewise midpoint map is a CN space.

(b) m(a, b) is a metric midpoint of a and b, and every metric midpoint m′ of a and b has
d(m(a, b), m′) = 0; so d(m(a, b), m(b, a)) = 0 and d(m(a, a), a) = 0.

(c) For every z, the function y ↦ d(z, y)² is midpoint convex: φ(m(a, b)) ≤ (φ(a) + φ(b))/2.

(d) *The Fréchet variance.* For f : V → X put `V*(f) = inf_z Σ_x π(x) d(z, f x)²`, the number
`frechetVariance` π f, the infimum over all z ∈ X. In every
pseudometric space V*(f) ≤ Var(π; f) ≤ 4·V*(f). In every CN space 2·V*(f) ≤ Var(π; f). If X is a
complete CAT(0) space, the infimum is attained at a point b, and
Σ_x π(x) d(z, f x)² ≥ V*(f) + d(z, b)² for all z; when X carries a σ-algebra containing its open
sets, b is a quadratic Fréchet barycentre of the law Σ_x π(x)δ_(f x) (Tau Ceti
`TauCeti.IsFrechetBarycenter`), as in the first statement of CATZeroSpaces §3.4.

Route. (a) For a CAT(0) space, the point at time 1/2 of a geodesic segment is a metric midpoint
(`TauCeti.IsGeodesicSegment.dist_apply_apply_midpoint`,
`TauCeti.IsGeodesicSegment.dist_apply_midpoint_apply`) and the class field gives (CN); the
converse is CATZeroSpaces §1.1, (ii) ⇒ (i). For the product add the two CN inequalities, as
d² = d_1² + d_2² (`WithLp.prod_dist_eq_add`). ℚ: (CN) is Apollonius's identity, an equality.
(b) The first step of (ii) ⇒ (i) in CATZeroSpaces §1.1: z = a and z = b give d(a, m) ≤ d(a, b)/2
and d(m, b) ≤ d(a, b)/2, the triangle inequality forces equality, and z = m′ gives
d(m′, m)² ≤ 0. (c) Drop the last term of (CN). (d) V*(f) ≤ min_y Σ_x π(x)d(f y, f x)² ≤ Var(π; f);
d(f x, f y)² ≤ 2d(f x, z)² + 2d(z, f y)², summed against π(x)π(y), then the infimum over z. CN
spaces: put G(y) = Σ_x π(x)d(y, f x)². (CN) summed against π gives
G(m(z, y)) ≤ (G(z) + G(y))/2 − d(z, y)²/4, and d(z, m(z, y)) = d(z, y)/2 by (b). Fix ε > 0 and z
with G(z) ≤ V*(f) + ε. If G(y) ≥ V*(f) + c·d(y, z)² − e for all y (true for c = e = 0), then this
inequality at the point m(z, y) and the previous one give
G(y) ≥ V*(f) + ((1 + c)/2)·d(y, z)² − (2e + ε) for all y; after k steps c = 1 − 2^(−k) and
e = (2^k − 1)·ε. Put y = f(x′) and sum against π(x′):
Var(π; f) ≥ (2 − 2^(−k))·V*(f) − (2^k − 1)·ε. Let ε → 0, then k → ∞. Complete CAT(0): G is
continuous and midpoint 1-strongly convex (Σ_x π(x) = 1), so CATZeroSpaces §3.2 gives a minimiser
b (existence) and the inequality (the variance inequality); with the open sets measurable,
`TauCeti.frechetPower` of the law at z is G(z), so b is a Fréchet barycentre, which is also the
first statement of CATZeroSpaces §3.4 for this finitely supported measure.

**Checks.**

- In ℝ, Var(π; f) = 2V*(f) for every f (the identity Σ π(x)π(y)(f x − f y)² = 2Σ π(x)(f x − f̄)²):
  for f = (0, 0, 1) with π = u, V* = 2/9 and Var = 4/9.
- The star with k ≥ 2 legs (k half-lines glued at 0, a complete CAT(0) space) and f the k points
  at distance 1 from the centre, π = u: V* = 1, attained at the centre, and Var = 4(k − 1)/k, which is
  8/3 for k = 3 and tends to 4: the constant 4 cannot be lowered, and 2V* ≤ Var can be strict. At a
  point at distance r from the centre, G = 1 + (2(k − 2)/k)·r + r² ≥ V* + r² (exact on the grid of
  tenths of [0, 3] for k ≤ 5).
- Three points at mutual distance 1, f the identity, π = u: Var = V* = 2/3, so 2V* ≤ Var fails;
  this space has no midpoint map satisfying (CN).
- In ℝ² with the ℓ^∞ distance and m(a, b) = (a + b)/2, (c) holds (the norm is convex) but (CN)
  fails at a = (0, 0), b = (2, 0), z = (1, 1), where it reads 1 ≤ 0; and (1, 1) is a metric
  midpoint of a and b at distance 1 from m(a, b), so (b) fails too.
- The infimum in V* runs over all of X: in ℝ with f = (0, 1) and π = u, V* = 1/4 (at z = 1/2),
  while the infimum over z ∈ f(V) is 1/2, and Var = 1/2 = 2V*.

*Needs:* §1.1; CATZeroSpaces §§1.1, 3.2 and 3.4; Tau Ceti `TauCeti.IsCATZeroSpace`,
`TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment.dist_apply_apply_midpoint`,
`TauCeti.IsGeodesicSegment.dist_apply_midpoint_apply`, `TauCeti.IsFrechetBarycenter`,
`TauCeti.frechetPower`; Mathlib `WithLp.prod_dist_eq_add`.

*Status:* T1.

### 2.5 One round of midpoint averaging

Let X be a CN space, π = u, f : V → X and σ ∈ Sym(V), with f^σ(x) = m(f x, f(σ x)).

(a) For every z ∈ X: (1/|V|) Σ_x d(z, f^σ x)² ≤ (1/|V|) Σ_x d(z, f x)² − E(σ; f)/4.

(b) Var(f^σ) ≤ Var(f) − E(σ; f)/2, and V*(f^σ) ≤ V*(f) − E(σ; f)/4. In particular
E(σ; f) ≤ 2·Var(f).

(c) If φ_x : X → ℝ (x ∈ V) are midpoint convex and φ_(σ x) = φ_x for all x, then
Σ_x φ_x(f^σ x) ≤ Σ_x φ_x(f x).

(d) *Matchings and transpositions.* For a matching M (disjoint pairs of points of V) let σ_M
exchange the two points of each pair and fix the others. Then f^(σ_M) replaces both values on each
pair of M by their midpoint (up to distance 0, by 2.4(b)) and keeps the others up to distance 0,
and E(σ_M; f) = (2/|V|) Σ_({x,y}∈M) d(f x, f y)². A transposition is a matching with one pair: the
update of two values by their midpoint.

Route. (a) (CN) with a = f x and b = f(σ x), averaged over x;
Σ_x d(z, f(σ x))² = Σ_x d(z, f x)² (Mathlib `Equiv.sum_comp`). (b)
Var(f^σ) = avg_y avg_x d(f^σ y, f^σ x)² ≤ avg_y avg_x d(f^σ y, f x)² − E/4, by (a) with z = f^σ y;
exchange the averages and apply (a) with z = f x, which gives ≤ Var(f) − E/4 − E/4. For V*, take
the infimum over z in (a). The last claim: Var(f^σ) ≥ 0. (c)
φ_x(f^σ x) ≤ (φ_x(f x) + φ_(σx)(f(σ x)))/2; sum, and reindex the second sum by σ. (d) Unfold, with
2.4(b) for m(f x, f x) and for m(f y, f x).

**Checks.**

- In ℝ, (CN) is an equality and so are (a) and (b): for V = {1, 2, 3, 4}, f = (0, 0, 0, 4) and the
  cycle σ = (1 2 3 4), f^σ = (0, 0, 2, 2), Var(f) = 6, E(σ; f) = 8 and Var(f^σ) = 2 = 6 − 8/2.
- For V = {1, 2}, f = (0, 1) and the transposition: Var(f) = 1/2, E = 1 and Var(f^σ) = 0.

The collection's ER/SAM/Gossip.lean (gossip_fixed and variance_gossip) states (a) and the pairwise
form of (b) for families of flags with values in an ordered field, and ER/SAM/Mix.lean (cost)
states (c) along a run.

*Needs:* §2.4; Mathlib `Equiv.sum_comp`.

*Status:* T1.

### 2.6 Random rounds under a Poincaré inequality

Let X be a CN space, μ a probability on Sym(V), P = P_μ, and K > 0 a real with
Var(g) ≤ K·E(P; g) for every g : V → X (that is, K ≥ γ_2(P; X)). Let (f_s) be a run from f with
law μ.

(a) Σ_σ μ(σ)·E(σ; g) = E(P; g) for every g. Unless every map V → X has pairwise energy 0,
K ≥ 1/2.

(b) 𝔼 Var(f_t) ≤ (1 − 1/(2K))^t·Var(f) and 𝔼 V*(f_t) ≤ (1 − 1/(2K))^t·V*(f) for every t ≥ 0
(`expect_pairEnergy_run_le`).

(c) With no Poincaré inequality: Σ_(0≤s<t) 𝔼 E(P; f_s) ≤ 2·Var(f) − 2·𝔼 Var(f_t) ≤ 2·Var(f).

(d) Items (a)–(c) hold when the maps are restricted to a class of maps V → X that contains f and
is closed under g ↦ g^σ for σ in the support of μ, the Poincaré inequality being assumed for its
members only.

(e) For μ uniform on the transpositions of n ≥ 2 points, K = (n − 1)/2 holds for every X (1.1,
Checks), and 𝔼 Var(f_t) ≤ (1 − 1/(n − 1))^t·Var(f). For μ supported on matchings,
P(x, y) = μ{M : {x, y} ∈ M} for x ≠ y, a symmetric kernel.

(f) *Varying laws.* Items (b)–(d) hold when the law of σ_s given σ_1, …, σ_(s−1) is a probability
on Sym(V) that may depend on s and on σ_1, …, σ_(s−1), provided the kernel of each of these laws
satisfies the hypothesis with the same K at the map f_(s−1) to which it is applied; in (c) the
term of index s is then the energy of f_s for the kernel of the law of σ_(s+1), and 𝔼 is the sum
over (σ_1, …, σ_t) weighted by their joint law.

Route. (a) The definition of P_μ. By 2.5(b), E(P; g) ≤ 2Var(g) ≤ 2K·E(P; g), so E(P; g) = 0 for
all g when K < 1/2, and then Var(g) = 0. (b) For fixed σ_1, …, σ_(s−1), averaging 2.5(b) over σ_s
with (a) gives Σ_σ μ(σ)Var((f_(s−1))^σ) ≤ Var(f_(s−1)) − E(P; f_(s−1))/2 ≤
(1 − 1/(2K))·Var(f_(s−1)); average over the earlier permutations and induct (for K < 1/2 both
sides vanish). For V*, 2.5(b) and (a) give Σ_σ μ(σ)V*(g^σ) ≤ V*(g) − E(P; g)/4 ≤
V*(g) − Var(g)/(4K) ≤ (1 − 1/(2K))·V*(g), using 2V* ≤ Var (2.4(d)). (c) Sum over s < t the first
inequality of (b) before the hypothesis is used. (d) The routes evaluate the hypothesis only at
the maps f_s. (e) The Checks of 1.1, and the definition of P_μ. (f) The route of (b) treats one
round at a time: given σ_1, …, σ_(s−1), average 2.5(b) over σ_s with its conditional law and use
the hypothesis for the kernel of that law at f_(s−1).

**Checks.**

- Transpositions on three points, X = ℝ, f = (0, 0, 1): Var(f) = 4/9; the three transpositions
  give Var = 4/9, 1/9 and 1/9, with mean 2/9 = (1 − 1/2)·4/9, so (e) is an equality here (exact).
- Two states with P the swap: K = 1/2 is admissible (1.1, Checks), the bound of (a) is attained,
  and one round makes f constant up to distance 0, as (b) with 1 − 1/(2K) = 0 requires.

The collection's ER/SAM/Walk.lean (drop) states the first step of (b) for a random permutation in
pairwise form; ER/SAM/Mix.lean (mild_decay to shrink) states one round and (b) in the form (f) for
families of permutations depending on the time and the earlier draws, with the rate
1 − 1/2,000,000 for the constant 1,000,000, up to negligible errors; and ER/SAM/Walk.lean
(range_drop) states (c) averaged over the times.

*Needs:* §§1.1, 2.4 and 2.5.

*Status:* T1.

### 2.7 Jensen's inequality along a lazy walk; the cost of consensus

Let X be a CN space and f : V → X.

(a) For permutations σ_1, …, σ_t, with f_s = (f_(s−1))^(σ_s), every x ∈ V and every midpoint
convex φ : X → ℝ: `φ(f_t x) ≤ 2^(−t) Σ_(ε∈{0,1}^t) φ(f(σ_1^(ε_1) ∘ ⋯ ∘ σ_t^(ε_t)(x)))`.

(b) For a run with law μ and L = L_μ: 𝔼 φ(f_t x) ≤ Σ_y L^t(x, y)·φ(f y).

(c) 𝔼 D(f_t, f) ≤ E(L^t; f).

(d) *Cost of consensus.* Let ℓ ≥ 0, let S_x : X → ℝ (x ∈ V) be midpoint concave and ℓ-Lipschitz,
C ⊆ X closed under m with f(V) ⊆ C, and b a real with (1/|V|)Σ_x S_x(z) ≤ b for all z ∈ C. Under
the hypothesis of 2.6 with a constant K ≥ 1/2 (a smaller constant may be raised to 1/2):
`(1/|V|) Σ_x Σ_y L^t(x, y)·S_x(f y) ≤ b + ℓ·(1 − 1/(2K))^(t/2)·Var(f)^(1/2)`.

Route. (a) Induction on t: f_t x = m(f_(t−1) x, f_(t−1)(σ_t x)), midpoint convexity, and the case
t − 1 at x and at σ_t x. (b) Average (a): with σ_s independent of law μ and fair coins ε_s, the
point σ_1^(ε_1) ∘ ⋯ ∘ σ_t^(ε_t)(x) has law L^t(x, ·), since applying σ_t^(ε_t) to x is one step
of L and each further factor is independent of the earlier ones; induction on t. (c) (b) with
φ = d(f x, ·)², midpoint convex by 2.4(c), averaged over x. (d) (b) for the convex −S_x gives
Σ_y L^t(x, y)S_x(f y) ≤ 𝔼 S_x(f_t x). For each realisation and each y,
(1/|V|)Σ_x S_x(f_t x) ≤ (1/|V|)Σ_x S_x(f_t y) + ℓ·(1/|V|)Σ_x d(f_t x, f_t y); average over y, use
f_t(y) ∈ C (induction on t) and the Cauchy–Schwarz inequality,
(1/|V|²)Σ_(x,y) d(f_t x, f_t y) ≤ Var(f_t)^(1/2) (Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`); then
𝔼 Var(f_t)^(1/2) ≤ (𝔼 Var(f_t))^(1/2), the same inequality for the weights of 𝔼, and 2.6(b).

**Checks.**

- In ℝ with φ affine, (b) is an equality: f^σ is linear in f, the average over σ of f^σ is L f,
  and independence iterates this.
- The law in (b) is L^t: for |V| = 4, t = 3 and μ with five permutations in its support (rational
  weights), the law of σ_1^(ε_1) ∘ σ_2^(ε_2) ∘ σ_3^(ε_3)(x), computed by enumerating all choices,
  equals the row L³(x, ·) for every x (exact).
- Laziness is needed: on two states with μ the point mass at the swap, φ(y) = y² and f = (0, 1),
  one round gives φ(f_1 x) = 1/4 at both states; Σ_y L(x, y)φ(f y) = 1/2, while Σ_y P(x, y)φ(f y)
  is 0 at the second state.
- The direction of P_μ matters: on ℤ/3 with μ the point mass at ρ(x) = x + 1, f = (0, 0, 1) and
  φ(y) = y², φ(f_1(1)) = 1/4 and Σ_y L(1, y)φ(f y) = 1/2, while the transposed kernel would give
  (φ(f(1)) + φ(f(0)))/2 = 0.

The collection's ER/SAM/Walk.lean (compare) states (b) for costs that may depend on the initial
map, ER/SAM/Walk.lean (Wind.range_gap) states (c) averaged over a uniform time,
ER/XTR/Current/Fall.lean (unfold_trail) states (a) for the squared distance from a point with
small midpoint errors, and ER/SAM/Decouple.lean (decouple) states (d) with the variance at the end
driven to a negligible quantity.

*Needs:* §§2.4, 2.5 and 2.6; Mathlib `Finset.sum_mul_sq_le_sq_mul_sq`.

*Status:* T1.

### Examples

ℚ and the dyadic points of ℝⁿ as CN spaces that are not complete, trees and stars as CAT(0)
spaces, the ℓ^∞ plane and the three-point space as non-examples; the cycle on four points and
transpositions on three points as exact rounds; the lazy walk of a single rotation of ℤ/3.

### Dependencies

2.4 uses 1.1 and CATZeroSpaces §§1.1, 3.2 and 3.4; 2.5 uses 2.4; 2.6 uses 1.1, 2.4 and 2.5; 2.7
uses 2.4, 2.5 and 2.6.

## Layer 3: comparison, powers and lazy walks

This layer compares chains through paths and flows for metric targets, treats products of chains,
bounds the constants of powers, of lazy walks and of their Cesàro averages for CN targets with
explicit constants, and states the nonlinear spectral calculus of Mendel and Naor.

### 3.8 Comparison through paths and flows; products of chains

(a) *Paths and flows.* In the notation of ComparisonOfMarkovChains §§1.1–1.2 (kernels κ and κ′,
measures π and π′, weights Q(x, y) = π(x)κ(x, y)), let ν be a flow of paths of (κ, π) for
(κ′, π′) in the sense of its §1.1 and B > 0 a real with edgeLoad κ′ π′ ν z w ≤ B·Q(z, w) for
every edge (z, w) of (κ, π). Then E(κ′, π′; f) ≤ B·E(κ, π; f) for every pseudometric space X and every f : V → X, where E(κ, π; f)
is the energy of the transition matrix of κ for the vector x ↦ π.real {x}. If κ and κ′ are Markov
and π, π′ positive probabilities, γ_2(κ, π; X) ≤ B·max_(x,y)(π(x)π(y)/(π′(x)π′(y)))·γ_2(κ′, π′; X);
for X = ℝ and π stationary for κ, ComparisonOfMarkovChains §1.3 has the factor max_x π(x)/π′(x)
instead (1.3(c)). For p ≥ 1 the same holds for E_p and γ_p with the p-load
Σ_(x,y) Q′(x, y) Σ_Γ ν x y Γ·N((z, w), Γ)·|Γ|^(p−1) in place of the edge load (|Γ|^(p−1) in place of
|Γ|), where N((z, w), Γ) counts the steps of Γ equal to (z, w) and |Γ| is its length.

(b) *Two-step realisations.* If λ is a probability on pairs (σ, τ) of permutations of V such that
σ(τ(x)) is uniformly distributed for every x, then Var(f) ≤ 2·E(P_τ; f) + 2·E(P_σ; f) for every
target and every f, with P_σ and P_τ the kernels of the two marginals of λ.

(c) *Products.* For V = V_1 × V_2 with π = π_1 ⊗ π_2:
`Var(π; f) ≤ 2 Σ_(v₂) π_2(v₂) Var(π_1; f(·, v₂)) + 2 Σ_(v₁) π_1(v₁) Var(π_2; f(v₁, ·))`. Hence the
kernel Q = (Q_1 ⊗ I + I ⊗ Q_2)/2 (Mathlib `Matrix.kronecker`) has
γ_2(Q, π; X) ≤ 4·max(γ_2(Q_1, π_1; X), γ_2(Q_2, π_2; X)) for every X.

(d) *Lifting to a product with residual moves.* Let I and W be finite with uniform measures; μ a
probability on Sym(I) and K > 0 with Var(A) ≤ K·E(P_μ; A) for all A : I → X; λ as in (b) on pairs
(c, c′) of permutations of W; and e a permutation of I × W with E(P_μ; A) = D(A ∘ pr_1, A ∘ pr_1 ∘ e)
for every A : I → X. Let M be the kernel of the random permutation of I × W equal, for (c, c′) of
law λ, to id × c with probability 1/2, to id × c′ with probability 1/4 and to e with probability
1/4. Then Var(F) ≤ (96K + 16)·E(M; F) for every F : I × W → X.

Route. (a) For an admissible path Γ from x to y, the triangle inequality gives
d(f x, f y) ≤ Σ_steps d(f z, f w), and the Cauchy–Schwarz inequality
d(f x, f y)² ≤ |Γ|·Σ_steps d(f z, f w)² (for p ≥ 1 the power mean inequality, Mathlib
`Real.rpow_arith_mean_le_arith_mean_rpow`, with |Γ|^(p−1)); the rest is the route of
ComparisonOfMarkovChains §1.2 unchanged (average over ν x y, multiply by Q′(x, y), exchange the
sums). The constant: 1.3(c). (b) Var(f) = (1/|V|)Σ_x Σ λ(σ, τ)d(f x, f(στ x))², and
d(f x, f(στ x))² ≤ 2d(f x, f(τ x))² + 2d(f(τ x), f(στ x))² termwise; for fixed (σ, τ) reindex the
second sum by τ. (c) d(f(v₁, v₂), f(v₁′, v₂′))² ≤ 2d(f(v₁, v₂), f(v₁′, v₂))² +
2d(f(v₁′, v₂), f(v₁′, v₂′))², summed; and E(Q, π; f) is half the sum of the averaged energies of
the slices. (d) By (c), Var(F) ≤ 2 avg_w Var(F(·, w)) + 2 avg_i Var(F(i, ·)). For
A_w(i, w′) = F(i, w): E(P_μ; F(·, w)) = D(A_w, A_w ∘ e) ≤ 6D(A_w, F) + 4D(F, F ∘ e) (two triangle
steps, and D(A_w ∘ e, F ∘ e) = D(A_w, F) by reindexing), and avg_w D(A_w, F) = avg_i Var(F(i, ·));
so avg_w Var(F(·, w)) ≤ 6K avg_i Var(F(i, ·)) + 4K D(F, F ∘ e). By (b),
Var(F(i, ·)) ≤ 2E(P_c; F(i, ·)) + 2E(P_c′; F(i, ·)). And
4E(M; F) = 2 avg_i E(P_c; F(i, ·)) + avg_i E(P_c′; F(i, ·)) + D(F, F ∘ e). With
a = avg_i E(P_c; F(i, ·)), b = avg_i E(P_c′; F(i, ·)) and D = D(F, F ∘ e):
Var(F) ≤ (12K + 2)(2a + 2b) + 8K·D ≤ (24K + 4)(2a + b + D) = (96K + 16)·E(M; F).

**Checks.**

- For a connected d-regular multigraph on n vertices, routing each pair (x, y) of the resampling
  kernel Π along a path without repeated vertices gives loads at most n − 1, while Q(z, w) ≥ 1/(nd)
  on edges; so γ_2(A_G; X) ≤ (n − 1)nd ≤ dn² for every X, the bound of MN14 Lemma 2.1, (29), p. 13,
  with κ = 1, and the metric form of the canonical-path bound of ComparisonOfMarkovChains §1.4. For
  the n-cycle and X = ℝ, γ_2 = 1/(1 − cos(2π/n)) by 1.2(a): 2/3, 1, 1.447, 2, 2.656 and 3.414 for
  n = 3, …, 8, against the bounds 12, 24, 40, 60, 84 and 112.
- In (d) with K = 100 the constant is 9,616.

The collection's ER/SAM/Price.lean (variance_pair) states the inequality of (c) and (gap_shift)
the shift inequality in (d); ER/SAM/Hinge.lean (residual) states (b), and (hinge) and (mild) state
(d) with K = 100 and the constant 1,000,000 in place of 9,616, up to negligible errors. Kondo and
Toyoda prove a path method with edge weights and one path per pair for every metric target (KT,
Theorem 1.3, p. 3), to be compared with (a).

*Needs:* §§1.1 and 1.3; §1.2 (for the Checks); ComparisonOfMarkovChains §§1.1 and 1.2; Mathlib
`Finset.sum_mul_sq_le_sq_mul_sq`, `Real.rpow_arith_mean_le_arith_mean_rpow`, `Matrix.kronecker`.

*Status:* T1.

### 3.9 Powers and lazy walks

(a) *Every target.* If π is stationary for Q and p ≥ 1, then E_p(Qⁿ, π; f) ≤ n^p·E_p(Q, π; f) for
n ≥ 1, so γ_p(Q, π; X) ≤ n^p·γ_p(Qⁿ, π; X). (Naor and Silberman call inequalities between the
energies of powers of a chain Poincaré inequalities: NS, Definition 4.1, p. 11.)

(b) *Laziness:* 1.3(c)(ii).

(c) *CN targets.* Let X be a CN space, μ, P = P_μ, L = L_μ and S_k as in the Conventions, and
K > 0 with Var(g) ≤ K·E(P; g) for all g : V → X.

- (i) For every integer n ≥ 3K, γ_2(Lⁿ; X) ≤ 16 (`poincareConst_lazyKernel_pow_le_sixteen`).
- (ii) For every integer k ≥ 8K, γ_2(S_k; X) ≤ 16
  (`poincareConst_cesaro_lazyKernel_le_sixteen`).
- (iii) *Relative form*, with no Poincaré hypothesis on P. Let K′ > 0, k ≥ 8K′, f : V → X with its
  run, and R_t (t < k) real functions of (σ_1, …, σ_t), of either sign, with
  𝔼 Var(f_t) ≤ 𝔼 R_t + K′·𝔼 E(P; f_t) for each t < k. Then
  Var(f) ≤ (4/k)Σ_(t<k) 𝔼 R_t + 16·E(S_k; f).
- (iv) *Witness form.* If Var(f) > 16·E(Lⁿ; f) for some f and n ≥ 1, then some state g = f_t,
  t < n, of the run from f, for some σ_1, …, σ_t in the support of μ, has 3·Var(g) > n·E(P; g).
- (v) As in 2.6(d), (i)–(iv) hold within a class of maps closed under the updates.

Route. (a) For the chain Z_0, …, Z_n started from π (a finite sum over paths with the weights
π(z_0)Q(z_0, z_1)⋯Q(z_(n−1), z_n)): d(f Z_0, f Z_n)^p ≤ n^(p−1)Σ_k d(f Z_(k−1), f Z_k)^p by the
power mean inequality, and by stationarity each term has mean E_p(Q, π; f). (c) For all maps g
and h: Var(g) ≤ 2Var(h) + 8D(g, h), from d(g x, g y) ≤ d(g x, h x) + d(h x, h y) + d(h y, g y) and
(a + b + c)² ≤ 2b² + 4a² + 4c². (i) For the run from f:
Var(f) ≤ 2𝔼 Var(f_n) + 8𝔼 D(f_n, f) ≤ 2(1 − 1/(2K))ⁿ·Var(f) + 8E(Lⁿ; f), by 2.6(b) and 2.7(c);
with K ≥ 1/2 (2.6(a)), (1 − 1/(2K))ⁿ ≤ exp(−n/(2K)) ≤ exp(−3/2) < 1/4 (Mathlib
`Real.one_sub_le_exp_neg`; exp(3/2) ≥ e·3/2 > 4 by `Real.add_one_le_exp` and `Real.exp_one_gt_d9`),
so Var(f) ≤ Var(f)/2 + 8E(Lⁿ; f). (ii) For t < k, Var(f) ≤ 2K·𝔼 E(P; f_t) + 8E(L^t; f); average
over t < k, with 2.6(c) for the first term and E(S_k; f) = (1/k)Σ_t E(L^t; f):
Var(f) ≤ (4K/k)·Var(f) + 8E(S_k; f), and 4K/k ≤ 1/2. (iii) The same with
𝔼 Var(f_t) ≤ 𝔼 R_t + K′·𝔼 E(P; f_t): (1 − 4K′/k)·Var(f) ≤ (2/k)Σ_(t<k) 𝔼 R_t + 8E(S_k; f), where
1 − 4K′/k ≥ 1/2 and Var(f) ≥ 0, so Var(f) is at most twice the right side; the sign of R_t is not
used. (iv) If every state g = f_t with t < n had 3Var(g) ≤ n·E(P; g), the route of (i) with
K = n/3 would give Var(f) ≤ 16E(Lⁿ; f), since the route of 2.6(b) up to time n evaluates the
hypothesis only at f_0, …, f_(n−1); for n ≥ 2, K = n/3 ≥ 1/2, and for n = 1,
3Var(f) ≤ E(P; f) ≤ 2Var(f) forces Var(f) = 0, by 2.5(b). (v) As in 2.6(d).

**Checks.**

- On two states with P the swap: K = 1/2, Lⁿ = Π for n ≥ 1 and γ_2(Π) = 1; S_k = (I + (k − 1)Π)/k
  has energy ((k − 1)/k)·Var, so γ_2(S_k) = k/(k − 1) for k ≥ 2, while γ_2(S_1) = γ_2(I) = ∞: some
  lower bound on k is needed.
- On ℤ/3 with μ the point mass at the rotation ρ(x) = x + 1 and X = ℝ: the symmetrisation of P
  has the eigenvalues 1, −1/2, −1/2, so K = γ_2(P; ℝ) = 2/3 by 1.2(a) and (c), attained at
  g = (0, 0, 1) (Var(g) = 4/9, E(P; g) = 2/3). For n = 2 = 3K, the symmetrisation of L² has the
  eigenvalues 1, −1/8, −1/8, so γ_2(L²; ℝ) = 8/9; for k = 6 ≥ 8K = 16/3, that of S_6 has the
  eigenvalues 1, 21/128, 21/128, so γ_2(S_6; ℝ) = 128/107 (exact). Both lie far below 16: the
  constant of (i) and (ii) serves every CN space at once.
- Stationarity is needed in (a): for Q with rows (0, 1, 0), (0, 0, 1), (0, 0, 1), the
  non-stationary π = (1/2, 1/10, 2/5) and f = (0, 0, 1) in ℝ, E(Q, π; f) = 1/10 and
  E(Q², π; f) = 3/5 > 4·(1/10).

The collection's ER/SAM/Power.lean (Wind.discount) states (iii) with K′ = 4,000,000,
k ≥ 32,000,000, R_t twelve times a defect and the conclusion with 100 in place of 16, up to
negligible errors; ER/XTR/Current/Power.lean (power_law) with ER/XTR/Current/Fall.lean (fall and
lag) states (iv) with the constants 50 and 100 in place of 16 and 3, for the n-step lazy walk of a
random permutation and a run with small midpoint errors.

*Needs:* §§1.1, 1.3, 2.4, 2.5, 2.6 and 2.7; §1.2 (for the Checks); Mathlib
`Real.rpow_arith_mean_le_arith_mean_rpow`, `Real.one_sub_le_exp_neg`, `Real.add_one_le_exp`,
`Real.exp_one_gt_d9`.

*Status:* T1.

### 3.10 Nonlinear spectral calculus for Cesàro averages and powers

Let A be a symmetric stochastic n × n matrix, π = u, and γ⁺ as in 1.1(b); the targets are metric
spaces. A finitely supported probability on X is a finite sum μ = Σ_i λ_i δ_(x_i) with λ_i ≥ 0 and
Σ_i λ_i = 1; a coupling of two of them, μ and μ′, is a finitely supported probability θ on X × X
whose marginals are μ and μ′, that is Σ_y θ(x, y) = μ(x) and Σ_x θ(x, y) = μ′(y) for all x and y;
and for p ≥ 1 the Wasserstein distance is `W_p(μ, μ′) = inf_θ (Σ_(x,y) θ(x, y) d(x, y)^p)^(1/p)`,
the infimum over the couplings, a minimum over a compact polytope (MNB, §1.2, p. 4). No
measurability is involved. When the points of X are measurable (for a metric space, with its
Borel σ-algebra), every coupling of μ and μ′ in the sense of measures is concentrated on the
finite product of their supports and is such a coupling, so W_p(μ, μ′) is the Wasserstein distance
of the two measures in the sense of OptimalTransport §3.1 (Tau Ceti `TauCeti.wassersteinEDist`).

(a) *Metric Markov cotype.* A metric space X has metric Markov cotype p with exponent 2 and
constant C if for all m, n ≥ 1, all A and all x_1, …, x_n ∈ X there are y_1, …, y_n ∈ X with
`Σ_i d(x_i, y_i)² + m^(2/p) Σ_(i,j) a_ij d(y_i, y_j)² ≤ C² Σ_(i,j) 𝒜_m(A)_ij d(x_i, x_j)²`
(MN14 Definition 1.4, (16)–(17), p. 8). For such X,
γ⁺(𝒜_m(A); X) ≤ (45C)²·max{1, γ⁺(A; X)/m^(2/p)} for all m, n and A (MN14 Theorem 1.7, p. 9).

(b) *Barycentric spaces.* A barycentre map B (from the finitely supported probabilities on X to
X, with B(δ_x) = x) makes X W_p-barycentric with constant Γ if d(B(μ), B(μ′)) ≤ Γ·W_p(μ, μ′), and
p-barycentric with constant K if d(x, B(μ))^p + K^(−p)∫d(B(μ), y)^p dμ(y) ≤ ∫d(x, y)^p dμ(y) for all
x and μ (MNB Definitions 1.3–1.4, p. 4). There is a universal c such that, for p, Γ, K ≥ 1 and X
W_p-barycentric with constant Γ and p-barycentric with constant K for one map B,
γ⁺((1/t)Σ_(1≤s≤t) A^s; d^p) ≤ (cΓK)^p·max{1, γ⁺(A; d^p)/t} for all n, t ≥ 1 and A (MNB Theorem 1.8,
p. 7). A complete CAT(0) space is W_1-barycentric (hence W_2-barycentric) with constant 1 and
2-barycentric with constant 1 (MNB, p. 5): with the barycentres of CATZeroSpaces §§3.2 and 3.4 the
second is the variance inequality, and the first is the Lipschitz bound of CATZeroSpaces §3.4
applied to a coupling of the two measures. So for complete CAT(0) X,
γ⁺((1/t)Σ_(1≤s≤t) A^s; X) ≤ c₀·max{1, γ⁺(A; X)/t} with a universal c₀ ≥ 1 (MNB Corollary 1.9,
p. 7; c₀ may be enlarged), for every symmetric stochastic A on a nonempty finite set and every
t ≥ 1; this is `exists_twoMapPoincareConst_average_le_of_catZero`.

(c) *Powers.* There is a universal C such that, for p, Γ ≥ 1 and X W_p-barycentric with constant Γ
and p-barycentric with constant 1, γ⁺(A^t; d^p) ≤ (CΓ)^p·(max{1, p·γ⁺(A; d^p)/t})^p for all n,
t ≥ 1 and A (MNB Theorem 1.10, p. 7); in particular for complete CAT(0) X with p = 2 and Γ = 1.

Relation to 3.9: 3.9 bounds γ_2, not γ⁺, for lazy chains of any doubly stochastic P (not
necessarily symmetric), for CN targets without completeness, with explicit constants, through the
averaging run of 2.6; (b) and (c) need barycentres and bound the two-map constant of averages and
powers of A itself.

CN targets through their completion. The bound of (b) for complete CAT(0) spaces, and that of (c)
with p = 2 and Γ = 1, hold with the same constants for every CN space X (2.4), complete or not.
The completion X̂ (Mathlib `UniformSpace.Completion`, a complete metric space) is a CN space: for
x_n → x̂ and y_n → ŷ with x_n, y_n ∈ X, (CN) for x_n, y_n at z = m(x_k, y_k), with
d(m(x_k, y_k), x_k) = d(m(x_k, y_k), y_k) = d(x_k, y_k)/2 (2.4(b)), gives
`d(m(x_k, y_k), m(x_n, y_n))² ≤ ((d_k/2 + d(x_k, x_n))² + (d_k/2 + d(y_k, y_n))²)/2 − d_n²/4`,
where d_k = d(x_k, y_k); the right side tends to 0 as k, n → ∞, so the points m(x_n, y_n) form a
Cauchy sequence and converge in X̂, and a limit satisfies (CN) for x̂, ŷ and every z ∈ X̂, the
distance being continuous and X dense; a choice of such a limit for each pair is a midpoint map of
X̂. So X̂ is CAT(0) by 2.4(a), and γ⁺(M; X) = γ⁺(M; X̂) for every stochastic M by 1.3(a), which
holds for γ⁺ (the opening of 1.3); apply (b) and (c) to X̂.

Route (outline). (a) MN14 §3: Lemma 3.1 (the decay of γ from the cotype inequality applied to the
points x_i), Theorem 3.2 with q = 2, and Lemmas 2.3–2.4 to pass between γ and γ⁺. (b) MNB §3:
barycentric spaces have metric Markov cotype p with constant at most a universal multiple of ΓK
(MNB Theorem 1.5, p. 5), and the inequality of (a) in the form of MNB Theorem 1.7, p. 6. (c) MNB §4,
Lemmas 4.2–4.3.

*Needs:* §1.1; §§1.3 and 2.4 (for CN targets through their completion); CATZeroSpaces §§3.2 and
3.4; Mathlib `UniformSpace.Completion`.

*Status:* T2.

### Examples

The canonical routing of a connected regular multigraph and the cycles; the swap and its lazy
walk; the lazy walk of a rotation of ℤ/3; complete CAT(0) spaces as barycentric spaces.

### Dependencies

3.8 uses 1.1, 1.3 and ComparisonOfMarkovChains §§1.1 and 1.2, and 1.2 in its Checks; 3.9 uses
1.1, 1.3, 2.4, 2.5, 2.6 and 2.7, and 1.2 in its Checks; 3.10 uses 1.1 and CATZeroSpaces §§3.2 and
3.4, and 1.3 and 2.4 for the passage to CN spaces. 3.8 names ComparisonOfMarkovChains §§1.3 and
1.4, and 3.10 names OptimalTransport §3.1, for comparison only.

## Layer 4: graph products and their iteration

This layer bounds the two-map constants of products of regular multigraphs given by rotation maps
and iterates Cesàro averaging, edge completion and the zig-zag product for a class of targets.

### 4.11 Products

Let K be a kernel on X (1.1(d)).

(a) *Tensor products.* For symmetric stochastic matrices A (m × m) and B (n × n),
γ⁺(A ⊗ B; K) ≤ γ⁺(A; K)·γ⁺(B; K), with A ⊗ B the Kronecker product (Mathlib `Matrix.kronecker`)
(MN14 Proposition 8.1, p. 60, and Theorem 1.13 (I), p. 11).

(b) *Zig-zag.* Let R be an involutive rotation map on V × P and S one on P × Q
(ExpanderConstructions §1.1), with n_1 = |V|, d_1 = |P| ≥ 1 and d_2 = |Q| ≥ 1: a d_1-regular
multigraph on n_1 vertices and a d_2-regular multigraph on the d_1 ports of R. The zig-zag product
R ⓩ S of ExpanderConstructions §3.1 (Tau Ceti `TauCeti.zigZag`: a step of S in a cloud, a step of R
between clouds, a step of S) satisfies γ⁺(R ⓩ S; K) ≤ γ⁺(R; K)·γ⁺(S; K)² (MN14 Theorem 1.3, p. 7,
and Theorem 1.13 (II), p. 11, for regular multigraphs with a labelling of the edges at each
vertex; MN14 states the scalar case as (13)); this is `twoMapPoincareConstKernel_zigZag_le`.

(c) *Replacement products and the derandomized square.* With R and S as in (b), let Ã be the
permutation matrix of R on V × P (Mathlib `Equiv.Perm.permMatrix`) and B̃ = I_V ⊗ normAdj S (a
step of S inside a cloud), so that R ⓩ S has the normalised matrix B̃ÃB̃
(`Equiv.Perm.normAdj_zigZag`).

- The replacement product R ⓡ S of ExpanderConstructions §3.2 has the normalised matrix
  (Ã + d_2·B̃)/(d_2 + 1).
- Define the balanced replacement product R ⓑ S as the rotation map on (V × P) × (Q ⊕ Q), two
  copies of Q as ports: at (v, k) the port i of the first copy leads to (v, k′) with the port i′
  of the first copy, where S(k, i) = (k′, i′), and the port i of the second copy leads to
  R(v, k) with the port i of the second copy. It is involutive when R and S are, and it is a
  (2d_2)-regular multigraph on V × P with adjacency counts d_2·Ã + I_V ⊗ adjCount S (the edge of
  R at each port taken d_2 times) and normalised matrix (Ã + B̃)/2 (MN14 §8.3, pp. 66–67).
- Define the derandomized square R ⓢ S as the (d_1·d_2)-regular multigraph on V in which the
  port (k, i) ∈ P × Q at v leads to the vertex of R(w, k″), where (w, k′) = R(v, k) and k″ is the
  first coordinate of S(k′, i); as a rotation map it sends (v, (k, i)) to (u, (ℓ, i′)) with
  (k″, i′) = S(k′, i) and (u, ℓ) = R(w, k″), which is involutive (MN14 §8.4, p. 67).

For a metric space Y, with γ_R = γ⁺(R; d_Y²), γ_S = γ⁺(S; d_Y²) and γ_Z = γ⁺(R ⓩ S; d_Y²):
γ⁺(R ⓡ S; d_Y²) ≤ 3(d_2 + 1)·min(γ_R·γ_S, γ_Z) when d_2 ≥ 2, and
γ⁺(R ⓑ S; d_Y²) ≤ min(γ_R·(8γ_S + 2), 10·γ_Z). When Y has at least two points, γ_S ≥ 1 (two
constant maps), so that γ_R·(8γ_S + 2) ≤ 10·γ_R·γ_S; the first bound is then at most the
3(d_2 + 1)·γ_R·γ_S² of MN14 Theorem 1.13 (IV), p. 12, and the second is at most 6·γ_R·γ_S² when
γ_S ≥ (2 + √7)/3. For every kernel K: γ⁺(R ⓢ S; K) ≤ γ⁺(A_R²; K)·γ⁺(S; K) with A_R = normAdj R
(MN14 Theorem 1.13 (III), p. 12, and Proposition 8.10, p. 68).

Route. (a) For f, g on [m] × [n]: for fixed i, j apply the inequality of B to s ↦ f(i, s) and
t ↦ g(j, t); then, for fixed s, t, that of A to the two maps i ↦ f(i, s) and j ↦ g(j, t) (two maps:
this is why γ⁺ appears); the two averages commute (MN14, proof of Proposition 8.1, p. 60).
(b) Write A_R = normAdj R, B = normAdj S, (w, c′) = R(v, c), and, for maps f, g on a finite set
with a stochastic matrix M, E⁺(M; f, g) for E_K(M, u; f, g), the right side of 1.1(b) without the
factor γ. Then E⁺(B̃ÃB̃; f, g) = (1/(n_1d_1)) Σ_(v,c) Σ_(a,b∈P) B(c, a)·B(c′, b)·K(f(v, a), g(w, b)).

- Step 1: for fixed a, b ∈ P apply the inequality of R to the maps v ↦ f(v, a) and w ↦ g(w, b),
  and average over a, b; as A_R(v, w) = #{c : R(v, c) ∈ {w} × P}/d_1, the left side of 1.1(b) for
  (f, g) on V × P is at most γ⁺(R)·T_1 with T_1 = (1/(n_1d_1³)) Σ_(a,b) Σ_(v,c) K(f(v, a), g(w, b)).
- Step 2: for fixed v and b apply the inequality of S to the maps a ↦ f(v, a) and c ↦ g(w, b) on
  P: (1/d_1²) Σ_(a,c) K(f(v, a), g(w, b)) ≤ (γ⁺(S)/d_1) Σ_(a,c) B(c, a)·K(f(v, a), g(w, b)); so
  T_1 ≤ γ⁺(S)·T_2 with T_2 = (1/(n_1d_1²)) Σ_b Σ_(v,c) Σ_a B(c, a)·K(f(v, a), g(w, b)).
- Step 3: B(c, a) = #{i ∈ Q : S(c, i) ∈ {a} × Q}/d_2; with a_i(c) the first coordinate of S(c, i)
  and (v, c) = R(w, c′), T_2 = (1/(n_1d_1²d_2)) Σ_(i∈Q) Σ_w Σ_(c′,b∈P) K(f(v, a_i(c)), g(w, b)). For
  fixed i and w the inequality of S for the maps c′ ↦ f(v, a_i(c)) and b ↦ g(w, b) on P gives
  (1/d_1²) Σ_(c′,b) K(f(v, a_i(c)), g(w, b)) ≤ (γ⁺(S)/d_1) Σ_(c′,b) B(c′, b)·K(f(v, a_i(c)), g(w, b));
  summing over i and w, T_2 ≤ γ⁺(S)·E⁺(B̃ÃB̃; f, g), by the change of variables (v, c) = R(w, c′)
  in the formula for E⁺(B̃ÃB̃; f, g).

R enters only as a bijection of V × P with normAdj R symmetric, so half-loops need no separate
case; these are the three steps of MN14 §8.2, pp. 62–64, in the notation of rotation maps.

(c) Let Y have at least two points (otherwise every constant is 0), so that γ⁺(S) ≥ 1, and write d
for d_Y. For x, y, z ≥ 0 and α, β > 0 with 2α + β = 1, (x + y + z)² ≤ x²/α + y²/β + z²/α (the
Cauchy–Schwarz inequality).

- Direct bounds. By Step 1 of (b) the left side of 1.1(b) is at most γ⁺(R)·T_1. For v ∈ V and
  a, b, c ∈ P, with (w, c′) = R(v, c), the triangle inequality gives
  d(f(v, a), g(w, b))² ≤ d(f(v, a), g(v, c))²/α + d(g(v, c), f(w, c′))²/β + d(f(w, c′), g(w, b))²/α.
  Average as in T_1. The first distance gives (1/(n_1d_1²)) Σ_v Σ_(a,c) d(f(v, a), g(v, c))² ≤
  γ⁺(S)·E⁺(B̃; f, g), by the inequality of S for the maps a ↦ f(v, a) and c ↦ g(v, c) in each
  cloud; the third gives the same bound after the change of variables (w, c′) = R(v, c), a
  bijection of V × P; the second gives E⁺(Ã; g, f) = E⁺(Ã; f, g), R being an involution. So
  T_1 ≤ (2γ⁺(S)/α)·E⁺(B̃; f, g) + (1/β)·E⁺(Ã; f, g). With α = β = 1/3 and d_2 ≥ 2, as 2 ≤ d_2 and
  1 ≤ γ⁺(S): T_1 ≤ 3γ⁺(S)·(d_2·E⁺(B̃; f, g) + E⁺(Ã; f, g)) =
  3(d_2 + 1)·γ⁺(S)·E⁺((Ã + d_2B̃)/(d_2 + 1); f, g), E⁺ being linear in the matrix. With
  α = 4γ⁺(S)/(8γ⁺(S) + 2) and β = 2/(8γ⁺(S) + 2), for finite γ⁺(S):
  T_1 ≤ (4γ⁺(S) + 1)·(E⁺(B̃; f, g) + E⁺(Ã; f, g)) = (8γ⁺(S) + 2)·E⁺((Ã + B̃)/2; f, g). And
  8γ + 2 ≤ 6γ² exactly when γ ≥ (2 + √7)/3.
- Comparison with the zig-zag product. Along a step of R ⓩ S from (v, a) through (v, c) and
  (w, c′) = R(v, c) to (w, b), the same inequality, summed with the weights B(c, a)·B(c′, b) of the
  walk, gives E⁺(B̃ÃB̃; f, g) ≤ (2/α)·E⁺(B̃; f, g) + (1/β)·E⁺(Ã; f, g): each of the two cloud steps
  contributes E⁺(B̃; f, g), and the middle sum is E⁺(Ã; g, f) = E⁺(Ã; f, g). With α = β = 1/3 and
  d_2 ≥ 2 the right side is at most 3(d_2 + 1)·E⁺((Ã + d_2B̃)/(d_2 + 1); f, g); with α = 2/5 and
  β = 1/5 it is 10·E⁺((Ã + B̃)/2; f, g). Hence γ⁺(R ⓡ S) ≤ 3(d_2 + 1)·γ⁺(R ⓩ S) for d_2 ≥ 2 and
  γ⁺(R ⓑ S) ≤ 10·γ⁺(R ⓩ S) (the first is contained in the case p = 2 of MN14 Corollary 8.4,
  p. 65).
- Derandomized square. A_R being symmetric,
  E⁺(A_R²; f, g) = (1/n_1) Σ_w (1/d_1²) Σ_(i,j∈P) K(f(u_i), g(u_j)), with u_i the vertex of R(w, i).
  For each w the inequality of S for the maps i ↦ f(u_i) and j ↦ g(u_j) on P bounds the inner
  average by (γ⁺(S)/d_1) Σ_(i,j) B(i, j)·K(f(u_i), g(u_j)), and
  (1/n_1) Σ_w (1/d_1) Σ_(i,j) B(i, j)·K(f(u_i), g(u_j)) = E⁺(R ⓢ S; f, g), by the change of
  variables (v, k) = R(w, i) (MN14, proof of Proposition 8.10, p. 68).

**Checks.**

- V = {0, 1, 2}, P = {0, 1}, Q with one port: R exchanges (0, 0) with (1, 1) and (1, 0) with
  (2, 1) and fixes (0, 1) and (2, 0) (a path with a half-loop at each end), and S exchanges the
  two points of P. For the real maps f = (1, 5/6, 1/6, −1/6, −5/6, −1) and
  g = (1/6, 1, −5/6, 5/6, −1, −1/6), listed in the order (0, 0), (0, 1), (1, 0), (1, 1), (2, 0),
  (2, 1), and K(x, y) = (x − y)²: E⁺(B̃ÃB̃; f, g) = 25/18, E⁺(B̃; f, g) = 8/27 and
  E⁺(Ã; f, g) = 1/18, so the balanced and the replacement products (which coincide for d_2 = 1)
  have the energy 19/108. The zig-zag energy 25/18 exceeds 6·19/108 = 19/18 and is below
  10·19/108 = 95/54 (exact): in the energy comparison with the zig-zag product, 10 cannot be
  replaced by 6, and the condition d_2 ≥ 2 cannot be dropped for 3(d_2 + 1).
- K₅ ⓩ K₄ with the labellings of ExpanderConstructions §1.1, for K(x, y) = (x − y)²: by 1.2(d),
  γ_R = 4/3, γ_S = 3/2 and γ_Z = 1/(1 − (1 + √10)/9) = 9/(8 − √10) ≈ 1.860 ≤ γ_R·γ_S² = 3.
- The constant 6 fails for the constants themselves, not only for the energies. Let V = {0, 1, 2, 3},
  P = {0, 1}, R exchange (0, 0) with (1, 1), (1, 0) with (2, 0) and (2, 1) with (3, 0) and fix
  (0, 1) and (3, 1) (the path on four vertices with a half-loop at each end), and let S on P × Q,
  |Q| = 3, fix two ports at each point of P and exchange the third pair, so that normAdj S has the
  rows (2/3, 1/3) and (1/3, 2/3). For real targets, by 1.2(d) and (d′): γ_R = 1/(1 − 1/√2) = 3.4142,
  γ_S = 3/2, λ(R ⓩ S) = 0.772393 and γ_Z = 4.3935 ≤ γ_R·γ_S² = 7.6820; λ(R ⓑ S) = 0.962324, so
  γ⁺(R ⓑ S) = 26.5419, above 6·γ_Z = 26.3612 and below min(γ_R·(8γ_S + 2), 10·γ_Z) = 43.9353; and
  λ(R ⓡ S) = 0.961940, so γ⁺(R ⓡ S) = 26.2741 ≤ 12·min(γ_R·γ_S, γ_Z) = 52.7223 (eigenvalues of the
  symmetric matrices B̃ÃB̃, (Ã + B̃)/2 and (Ã + 3B̃)/4 on the eight points of V × P, computed
  numerically to six places).
- For K(x, y) = (x − y)² on ℝ, (b) reads 1 − λ(R ⓩ S) ≥ (1 − λ(R))(1 − λ(S))² by 1.2(d); on the
  grid of hundredths of [0, 1]² the first bound of
  ExpanderConstructions §3.1 (the function `TauCeti.zigZagBound` at (λ(R), λ(S))) is at least as
  strong at every point.
- If S is the complete graph with loops on P (Q = P and S(k, i) = (i, k)), then R ⓢ S has the
  normalised matrix A_R², and γ⁺(S; K) = 1 when K does not vanish: the bound for the derandomized
  square is an equality.

*Needs:* §1.1; §1.2 (for the Checks); ExpanderConstructions §§1.1, 3.1 and 3.2; Tau Ceti
`TauCeti.zigZag`, `TauCeti.zigZagBound`, `Equiv.Perm.normAdj_zigZag`, `TauCeti.normAdj`,
`TauCeti.adjCount`; Mathlib `Matrix.kronecker`, `Equiv.Perm.permMatrix`,
`Finset.sum_mul_sq_le_sq_mul_sq`.

*Status:* T1.

### 4.12 Iteration of Cesàro averaging and zig-zag products

For a d-regular multigraph G and t ≥ 1, 𝒜_t(G) is the multigraph on the vertices of G with
adjacency counts Σ_(0≤s<t) d^(t−1−s)·adjCount(G)^s (the matrix `cesaroCount` d (adjCount G) t):
for each walk of length s < t from u to v it draws d^(t−1−s) edges. Its degree is t·d^(t−1) and
its normalised matrix is 𝒜_t(A_G) (MN14 (16), p. 8). The adjacency counts m·adjCount + r·I of the
D-edge completion of 1.3(c)(iii), D = md + r, are the matrix `completionCount` D d (adjCount G).

(a) Let K be a kernel on X; d, m, t natural numbers with d ≥ 2 and t·d^(2(t−1)) ≤ m; G_0 a d-regular
multigraph on m vertices with γ⁺(G_0; K) ≤ γ, where γ ≥ 1; C ≥ 1 and ε ∈ (0, 1] with
t ≥ (2Cγ²)^(1/ε) (so t ≥ 2); and suppose that every finite regular multigraph G satisfies
γ⁺(𝒜_t(G); K) ≤ C·max{1, γ⁺(G; K)/t^ε}. Put F_1 = C_(d²)(G_0) and
F_(j+1) = C_m(𝒜_t(F_j)) ⓩ G_0 (edge completion as in 1.3(c)(iii), zig-zag as in 4.11(b); each
multigraph is given by an involutive rotation map with its adjacency counts, the ports of
C_m(𝒜_t(F_j)) being identified with the m vertices of G_0 in any way). Then F_j is d²-regular on
m^j vertices and γ⁺(F_j; K) ≤ 2Cγ² for every j ≥ 1, for every choice of these rotation maps
(MN14 Lemma 4.1, pp. 20–21, stated there for ε < 1; the route does not use it). The theorem
`twoMapPoincareConstKernel_iterate_le` states (a) with F_j on any finite vertex sets V_j, counted
from j = 0, with bijections from V_0 to the vertices of G_0 and from V_(j+1) to V_j × (vertices of
G_0) carrying the adjacency counts; as the constants depend only on the counts, this is the same
statement.

(b) For complete CAT(0) X and K = d_X², the hypothesis of (a) holds with ε = 1 and C = 4c₀ for
every t ≥ 2, with c₀ of 3.10(b). So for a class of complete CAT(0) spaces and a base multigraph
G_0 with γ⁺(G_0; X) ≤ γ for all X in the class, (a) with t ≥ max(2, 8c₀γ²) (that is, t ≥ 8c₀γ²,
as c₀ ≥ 1 and γ ≥ 1) and m ≥ t·d^(2(t−1)) gives γ⁺(F_j; X) ≤ 8c₀γ² for all j and all X in the
class. By the paragraph of 3.10 on CN targets through their completion, the hypothesis of (a),
and hence this bound, hold in the same way for a class of CN spaces. No base multigraph is
constructed here.

Route. (a) Induction (MN14, proof of Lemma 4.1, pp. 20–21): F_j is d²-regular, so 𝒜_t(F_j) has
degree t·d^(2(t−1)), between 2 and m; so C_m(𝒜_t(F_j)) is m-regular (1.3(c)(iii) applies, with
2 ≤ degree ≤ m), and its zig-zag product with the m-vertex G_0 is defined, d²-regular on m^(j+1)
vertices; the rotation maps exist by `TauCeti.exists_involutive_adjCount_eq`. γ⁺(F_1) ≤ 2γ by
1.3(c)(iii); if γ⁺(F_j) ≤ 2Cγ², then
γ⁺(F_(j+1)) ≤ γ⁺(C_m(𝒜_t(F_j)))·γ² ≤ 2γ⁺(𝒜_t(F_j))·γ² ≤ 2Cγ²·max{1, 2Cγ²/t^ε} = 2Cγ², by 4.11(b),
1.3(c)(iii), the hypothesis and t^ε ≥ 2Cγ². (b) 𝒜_t(A) = (1/t)I + ((t − 1)/t)·B_(t−1) with
B_(t−1) = (1/(t − 1))Σ_(1≤s≤t−1) A^s. The two-map energy of the identity is ≥ 0, so the two-map
energy of 𝒜_t(A) is at least (t − 1)/t times that of B_(t−1), and
γ⁺(𝒜_t(A)) ≤ (t/(t − 1))·γ⁺(B_(t−1)) ≤ 2c₀·max{1, γ⁺(A)/(t − 1)} ≤ 4c₀·max{1, γ⁺(A)/t} by 3.10(b),
as t/(t − 1) ≤ 2 and 1/(t − 1) ≤ 2/t for t ≥ 2.

**Checks.**

- For t = 1, 𝒜_1(A) = I, and γ⁺(I; X) = γ(I; X) = ∞ as soon as V has two states and X two points at
  positive distance (for f = g the right sides vanish and the left side does not), so the
  hypothesis of (a) fails at t = 1; this is why (b) takes t ≥ 2.
- Degrees: for d = 2 and t = 2, 𝒜_2(F_j) has degree 2·4 = 8, so m ≥ 8 is required, and
  C_m(𝒜_2(F_j)) takes each edge ⌊m/8⌋ times and adds m − 8⌊m/8⌋ loops at each vertex.

*Needs:* §§1.1, 1.3, 3.10 and 4.11; ExpanderConstructions §§1.1 and 3.1; Tau Ceti
`TauCeti.exists_involutive_adjCount_eq`.

*Status:* T1, relative to 3.10.

### Examples

The path with half-loops and the swap, separating the energy comparisons; K₅ ⓩ K₄; the path on
four vertices with a three-port cloud graph, separating the constants of the zig-zag and balanced
products; the derandomized square with a complete graph with loops; the degrees of the iterated
family for d = t = 2.

### Dependencies

4.11 uses 1.1, 1.2 (in its Checks) and ExpanderConstructions §§1.1, 3.1 and 3.2; 4.12 uses 1.1,
1.3, 3.10 (in (b)), 4.11 and ExpanderConstructions §§1.1 and 3.1.

## Downstream consumers

- SamplingFromExpandingNets and SamplingFromExpandingNetsPartII state gossip on flags, lazy walks,
  consensus and expanding nets over hyperfinite index types with negligible errors; they compare
  their statements with 1.1(a), 1.3(a), 2.4–2.7, 3.8, 3.9, 4.11 and 4.12, among them 2.5(c), 2.6(b),
  2.7(d), 3.8(b)–(d) and 3.9(c)(iii).
- ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIII pass from a failed Poincaré
  inequality for flags to a raw cube; they compare their statements with 1.1(a), 2.5(b), 2.6(b),
  2.7(a) and 3.9(c)(iv).
- Statements on averaging in nonpositively curved spaces, on the stability of a Poincaré
  inequality under powers and products, and on expanders with respect to non-Euclidean targets can
  cite 1.1–1.3, 3.9, 4.11 and 4.12 and keep only their own constructions.

## Scope and ownership

This roadmap owns: the Poincaré constant and the two-map constant of a stochastic matrix with
respect to a metric space and an exponent, or a kernel on a set, with their identification with
the constants of Mendel and Naor, Kondo and Toyoda and Naor and Silberman; their values for real
and Hilbert targets; their calculus under maps of targets, completion, ℓ^p products, domination,
laziness and edge completion; CN spaces and the Fréchet variance of finite families; midpoint
rounds along permutations, random rounds and Jensen's inequality along lazy walks, with the cost
of consensus; comparison through paths and flows for metric targets, products of chains and
lifting with residual moves; the constants of powers, lazy walks and Cesàro averages; the
statements of metric Markov cotype and of barycentric spaces used for the spectral calculus; the
balanced replacement product and the derandomized square of rotation maps, the Cesàro and
edge-completion multigraphs, and the bounds for tensor, zig-zag, replacement and derandomized
products and their iteration.

Left to other roadmaps and to the libraries:

- MarkovChainMixing owns the transition matrix (MarkovChainMixing §2.1), the Dirichlet form, the
  spectral gap, the Poincaré inequality for real functions, the eigenvalue characterisation, the
  lazy kernel and the comparison of spectral gaps (MarkovChainMixing §2.4). 1.2 identifies the
  constant for real targets with the reciprocal of that gap, the factor 2 between the
  normalisations being written in the Conventions; nothing of MarkovChainMixing §2.4 is restated
  there.
- ComparisonOfMarkovChains owns paths, flows and edge loads (ComparisonOfMarkovChains §1.1), the
  comparison of Dirichlet forms (ComparisonOfMarkovChains §1.2), its consequence for spectral gaps
  (ComparisonOfMarkovChains §1.3) and the canonical-path bound (ComparisonOfMarkovChains §1.4).
  3.8(a) above is the statement of ComparisonOfMarkovChains §1.2 with a distance in place of
  |f(y) − f(x)|, with the same flows and the same route; the p-load of 3.8(a) is its edge load
  with |Γ|^(p−1) in place of |Γ|.
- ExpanderConstructions owns rotation maps, adjacency counts, normalised matrices and their
  realisation (ExpanderConstructions §1.1), the spectral parameter (ExpanderConstructions §1.2),
  powers and tensor products (ExpanderConstructions §§2.1 and 2.2), the zig-zag and replacement
  products with their spectral bounds (ExpanderConstructions §§3.1 and 3.2) and the explicit
  family (ExpanderConstructions §4.1). Layer 4 above uses its products and states the nonlinear
  counterparts; 4.12 is the analogue of ExpanderConstructions §4.1 with Cesàro averages in place
  of squares. ExpanderGraphs owns expander families of regular graphs and their spectral
  characterisation (ExpanderGraphs §§1.2 and 2.2), the scalar counterparts of Layers 3 and 4.
- CATZeroSpaces owns the CN inequality and its equivalence with the geodesic definition on
  complete spaces (CATZeroSpaces §1.1), Reshetnyak's inequality (CATZeroSpaces §1.3), the
  minimisers of midpoint strongly convex functions with the variance inequality (CATZeroSpaces
  §3.2), barycentres (CATZeroSpaces §3.4) and L² products (CATZeroSpaces §6.1); Layer 2 and 3.10
  use them and restate none.
- ContinuousRankLatticesAndFiltrationsPartII states a dense criterion for Hadamard spaces
  (complete CAT(0) spaces) in ContinuousRankLatticesAndFiltrationsPartII §1.2: a complete metric
  space is a Hadamard space if each pair of points of a dense subset has a point satisfying the CN
  inequality for that pair at every point of the subset. The passage of 3.10 above from a CN space
  X to its completion X̂ is the case in which the dense subset is the image of X, the midpoint map
  of X giving the points; 3.10 writes out the argument for that case, and either proof serves it.
- OptimalTransport owns couplings and Wasserstein distances of measures on measurable spaces
  (OptimalTransport §§0.1 and 3.1). 3.10 above uses only the finite form for finitely supported
  probabilities, which agrees with that distance when the points of the space are measurable.
- HarmonicMapsDictionary (HarmonicMapsDictionary Layer 1 and HarmonicMapsDictionary §2.3) treats
  energies of maps from Riemannian domains into metric spaces and harmonic maps into Hadamard
  spaces, another setting, not compared here.
- Tau Ceti's `MeasureTheory.Measure.poincareConstant` is the Poincaré constant of a measure on a
  normed space for smooth functions, another object.
- Mathlib provides finite sums and reindexing, the Cauchy–Schwarz and power-mean inequalities,
  stochastic and doubly stochastic matrices with Birkhoff's theorem, permutation matrices,
  Kronecker products, completions, ℓ^p products, orthonormal bases and the exponential bounds.

Not treated here: the construction of base graphs and of expander families for classes of
targets, comparisons of the metric constant with the scalar one for particular targets, Markov
type, embeddings, and products of a small expander with a large graph other than those of 4.11.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`: `Equiv.sum_comp` (reindexing a sum over
  a finite type by an equivalence). `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`:
  `Finset.sum_mul_sq_le_sq_mul_sq` (the Cauchy–Schwarz inequality for finite sums).
- `Mathlib/Analysis/MeanInequalitiesPow.lean`: `Real.pow_arith_mean_le_arith_mean_pow` and
  `Real.rpow_arith_mean_le_arith_mean_rpow` (for weights w ≥ 0 of sum 1, values z ≥ 0 and p ≥ 1,
  `(Σ w z)^p ≤ Σ w z^p`).
- `Mathlib/LinearAlgebra/Matrix/Stochastic.lean`: `Matrix.rowStochastic` (nonnegative entries and
  M·𝟙 = 𝟙). `Mathlib/Analysis/Convex/DoublyStochasticMatrix.lean`: `doublyStochastic`.
  `Mathlib/Analysis/Convex/Birkhoff.lean`: `exists_eq_sum_perm_of_mem_doublyStochastic` (a doubly
  stochastic matrix is a convex combination of permutation matrices).
  `Mathlib/LinearAlgebra/Matrix/Permutation.lean`: `Equiv.Perm.permMatrix` (the entry at (x, y) is
  1 when σ x = y). `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`: `Matrix.kronecker`.
- `Mathlib/Topology/UniformSpace/Completion.lean` and `Mathlib/Topology/MetricSpace/Completion.lean`:
  `UniformSpace.Completion`, `UniformSpace.Completion.denseRange_coe` and
  `UniformSpace.Completion.dist_eq` (for a pseudometric space, the embedding preserves distances).
- `Mathlib/Analysis/Normed/Lp/PiLp.lean`: `PiLp` and `PiLp.dist_eq_sum` (for 0 < p < ∞,
  `dist f g = (Σ dist (f i) (g i)^p)^(1/p)`). `Mathlib/Analysis/Normed/Lp/ProdLp.lean`: `WithLp`
  and `WithLp.prod_dist_eq_add`.
- `Mathlib/Analysis/InnerProductSpace/PiL2.lean`: `stdOrthonormalBasis` and
  `OrthonormalBasis.sum_sq_inner_right` (`Σ_i ⟨b i, x⟩² = ‖x‖²`).
  `Mathlib/Analysis/InnerProductSpace/Rayleigh.lean`:
  `ContinuousLinearMap.norm_eq_iSup_rayleighQuotient` (the norm of a symmetric operator is the
  supremum of its absolute Rayleigh quotient).
- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.variance`.
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.one_sub_le_exp_neg` and
  `Real.add_one_le_exp`. `Mathlib/Analysis/Complex/ExponentialBounds.lean`: `Real.exp_one_gt_d9`.

### From Tau Ceti

- `TauCeti/Probability/MarkovChain/DirichletForm.lean`: `ProbabilityTheory.Kernel.dirichletForm`
  (with the factor 1/2), `ProbabilityTheory.Kernel.spectralGap` (the infimum of the Rayleigh
  quotients over the functions of nonzero variance, 0 when there is none) and
  `ProbabilityTheory.Kernel.Invariant.spectralGap_le_two`.
  `TauCeti/Probability/MarkovChain/RelaxationTime.lean`:
  `ProbabilityTheory.Kernel.IsReversible.isGreatest_spectrum_diff_one` (for an irreducible Markov
  kernel reversible for a probability on at least two states, 1 − γ is the greatest real
  eigenvalue of the transition matrix other than 1).
- `TauCeti/Probability/Kernel/Matrix/Transition.lean`: `ProbabilityTheory.Kernel.transitionMatrix`
  and `ProbabilityTheory.Kernel.transitionMatrix_mem_rowStochastic`.
  `TauCeti/Probability/Kernel/Lazy.lean`: `ProbabilityTheory.Kernel.lazyKernel` and
  `ProbabilityTheory.Kernel.transitionMatrix_lazyKernel` (the real transition matrix of the lazy
  kernel of a finite kernel on a finite type is (I + P)/2), named in the Conventions.
  `TauCeti/Probability/Kernel/Matrix/Basic.lean`: `Matrix.rowStochastic.toKernel` and
  `Matrix.rowStochastic.toMatrix_toKernel`.
- `TauCeti/Combinatorics/Expanders/RotationMap/Basic.lean`: `TauCeti.adjCount`, `TauCeti.normAdj`,
  `TauCeti.isSymm_normAdj`, `TauCeti.normAdj_mem_doublyStochastic` (for an involution with
  nonempty ports) and `TauCeti.exists_involutive_adjCount_eq` (a symmetric matrix of naturals with
  row sums |P| is the adjacency count of an involutive rotation map).
  `TauCeti/Combinatorics/Expanders/RotationMap/Spectral.lean`: `TauCeti.secondEigenvalue`,
  `TauCeti.norm_toLp_normAdj_mulVec_le` and `TauCeti.isGreatest_secondEigenvalue` (with at least two
  vertices, λ(R) is the largest |μ| of an eigenvalue with an eigenvector of sum 0).
  `TauCeti/Combinatorics/Expanders/RotationMap/ZigZag.lean`: `TauCeti.zigZag`, `TauCeti.zigZagBound`
  and `Equiv.Perm.normAdj_zigZag` (the normalised matrix of the zig-zag product is B̃ÃB̃).
- `TauCeti/Topology/MetricSpace/CATZero.lean`: `TauCeti.IsCATZeroSpace`.
  `TauCeti/Topology/MetricSpace/Length.lean`: `TauCeti.IsGeodesicSpace`,
  `TauCeti.IsGeodesicSegment.dist_apply_apply_midpoint` and
  `TauCeti.IsGeodesicSegment.dist_apply_midpoint_apply`.
  `TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`: `TauCeti.frechetPower` and
  `TauCeti.IsFrechetBarycenter`.
- `TauCeti/Probability/Concentration/Poincare/Constant.lean`:
  `MeasureTheory.Measure.poincareConstant`, named in the scope only.
- `TauCeti/MeasureTheory/OptimalTransport/Wasserstein/Basic.lean`: `TauCeti.wassersteinEDist` (the
  infimum over couplings of the `L^p` seminorm of the distance), named in 3.10 for comparison.

### From TauCetiRoadmap.MarkovChainMixing

- 2.1: the transition matrix of a kernel and the singleton forms of stationarity and
  reversibility.
- 2.4: the Dirichlet form and the spectral gap with their junk values; the eigenvalue
  characterisation (its third item), used in 1.2(a); the lazy kernel, whose transition matrix for
  the kernel of P_μ is L_μ of the Conventions; the comparison of spectral gaps (its last item),
  named in 1.3(c) for comparison.

### From TauCetiRoadmap.ComparisonOfMarkovChains

- 1.1: paths of a chain, flows (IsPathFlow there) and edge loads with multiplicities.
- 1.2: the comparison of Dirichlet forms through a flow, whose route 3.8(a) follows with a
  distance in place of |f(y) − f(x)|. 1.3 and 1.4 are named for comparison in 3.8.

### From TauCetiRoadmap.ExpanderConstructions

- 1.1: rotation maps, adjacency counts, normalised matrices, the compression formula and the
  realisation of symmetric matrices of naturals with constant row sums.
- 1.2: the spectral parameter λ(R), with the bound ‖M x‖ ≤ λ(R)‖x‖ on vectors of sum 0 and its
  attainment.
- 3.1: the zig-zag product and its normalised matrix B̃ÃB̃; the zig-zag function, compared in 4.11.
- 3.2: the replacement product on (V × P) × Option Q and its normalised matrix
  (Ã + D·B̃)/(D + 1), D = |Q|.

### From TauCetiRoadmap.CATZeroSpaces

- 1.1: the equivalence of the CN definition with CAT(0) on complete spaces, and its first step (a
  CN point is a metric midpoint, and every metric midpoint is at distance 0 from it).
- 3.2: the variance inequality and the existence of minimisers of midpoint strongly convex lower
  semicontinuous functions on complete geodesically convex sets.
- 3.4: quadratic barycentres of finite measures on complete CAT(0) spaces with the variance
  inequality, and the Lipschitz bound for minimisers of finite weighted sums.
- 6.1: L² products of CAT(0) spaces are CAT(0).

## References

- [MN14] Manor Mendel and Assaf Naor, *Nonlinear spectral calculus and super-expanders*,
  Publications mathématiques de l'IHÉS 119 (2014), 1–95, doi 10.1007/s10240-013-0053-2; cited by
  the numbers and pages of arXiv:1207.4705v3: (1)–(3), p. 2; λ(A), (6) and (7), p. 5; Theorem 1.3 and (13), p. 7;
  Definition 1.4, (16)–(17), p. 8; Theorem 1.7, p. 9; Theorem 1.13 (I)–(IV), pp. 11–12; Lemma 2.1,
  (29), p. 13; Lemmas 2.7, 2.9 and Definition 2.8, p. 18; §3 with Lemmas 2.3–2.4, 3.1 and
  Theorem 3.2; Lemma 4.1, pp. 20–21; Proposition 8.1, p. 60; §8.2, pp. 62–64; §8.3 with
  Corollary 8.4, p. 65, and the balanced replacement product, pp. 66–67; §8.4 and Proposition 8.10, pp. 67–68.
- [MNB] Manor Mendel and Assaf Naor, *Spectral calculus and Lipschitz extension for barycentric
  metric spaces*, Analysis and Geometry in Metric Spaces 1 (2013), 163–199,
  doi 10.2478/agms-2013-0003; cited by the numbers and pages of arXiv:1301.3963v2: §1.2 and Definitions 1.3–1.4, p. 4; the
  barycentric constants of complete CAT(0) spaces, the two-point definition of CAT(0) and
  Theorem 1.5, p. 5; Theorem 1.7, p. 6; Theorem 1.8, Corollary 1.9 and Theorem 1.10, p. 7; §§3–4
  with Lemmas 4.2–4.3.
- [NS] Assaf Naor and Lior Silberman, *Poincaré inequalities, embeddings, and wild groups*,
  Compositio Mathematica 147 (2011), 1546–1572; cited by the numbers and pages of
  arXiv:1005.4084v3: Definition 4.1, p. 11; Definition 4.3 and the remark after it, p. 12.
- [KT] Takefumi Kondo and Tetsu Toyoda, *Uniform estimates of nonlinear spectral gaps*,
  arXiv:1308.4493v2 (its arXiv record says that it is to appear in Graphs and Combinatorics):
  Definition 1.1, p. 1; Theorem 1.3, p. 3.
- [OAI26lib] OpenAI, formal library accompanying the OpenAI Math Release preprints, repository
  openai/math, folder lean/OAI/NumberTheory/EllipticRank, at commit 25d68c0 (machine-written, not
  refereed, Apache License 2.0; consulted as text): SAM/Port.lean (Expands), SAM/Gossip.lean
  (gossip_fixed, variance_gossip), SAM/Mix.lean (mild_decay to shrink, cost), SAM/Walk.lean (drop,
  compare, range_drop, Wind.range_gap), SAM/Decouple.lean (decouple), SAM/Price.lean (variance_pair,
  gap_shift), SAM/Hinge.lean (residual, hinge, mild), SAM/Power.lean (Wind.discount),
  XTR/Current/Fall.lean (fall, unfold_trail, lag) and XTR/Current/Power.lean (power_law).
