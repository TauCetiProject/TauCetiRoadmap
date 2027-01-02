# Roadmap: simultaneous near minimizers

**Summary.** The results this roadmap ultimately serves are three arithmetic theorems, each stated given named inputs: for an elliptic curve over ℚ, every zero of the completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and the rank equals the order of vanishing at s = 1 (RankAndOrderOfVanishing); for an abelian variety over a number field, the Tate–Shafarevich group is finite (TateShafarevichFiniteness). One step of the source collection's formal proofs of all three takes as input that the selection oracle of HyperfiniteLengthCategoriesPartV is ready, an input that InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares carry to the three assemblies and that this roadmap proves, with no hypothesis.

The mathematics behind it is a selection lemma for convex systems, a simultaneous choice of one candidate per task, which is a different theorem from the first selection lemma on a point lying in many simplices. Let Ω be a compact convex set in a real vector space carrying a topology, and let L be a family of closed convex sets, the *cells*; L is *feasible through n* if any at most n of its cells meet inside Ω. Consider finitely many tasks i ∈ I, a nonempty set C of candidates, continuous affine costs c_(i,c) on the space, and reals 0 < e ≤ 1 ≤ M. The headline theorems:

- *The selection lemma.* Let R ≥ max(2, #I) be an integer with 16·#I·M ≤ e·R and T a natural number with 2M < (1 + e)^T. If L is feasible through R^(7+20T) and every cost c_(i,c) is forced into [1, M] by at most 2R cells of L, then one candidate a_i per task can be chosen so that L, with every comparison c_(i,a_i) ≤ (1 + e)·c_(i,c) adjoined, is still feasible through R. Neither the number of tasks nor the number of candidates enters the exponent.
- *The sparse obstruction.* In a challenge game with these constants, in which each row of choices is challenged by finitely supported measures on candidates, some set of at most R^(2+20T) rows has the property that no cost table with values in [1, M] claims to be undercut by a factor 1 + e at all of them.
- *Local responses.* For a good clock (e, M, T, N, r), with reaches reach(n) = r^((9+20T)^n), a ledger feasible through reach(r₀ + k) has extensions F(l), increasing along lists l, each feasible through 3 and responding at tier r₀ to every query bundle of l that asks for the values of at most N queries and near-minimal choices in at most N menus, for all lists l of length at most k.
- *Readiness.* In the bounded universe of HyperfiniteLengthCategories, some observer with fullness True satisfies the specification of HyperfiniteLengthCategoriesPartV, so the proposition ready holds. More generally ready holds at every parameter triple that admits an admissible clock.

The finite-support measures of HyperfiniteLengthCategoriesPartII carry the game; Mathlib's Carathéodory and Helly theorems and the strict separation from the negative orthant of ConvexAnalysisAndDuality carry the selection lemma; HyperfiniteLengthCategories gives the universe, its samples and transfer, HyperfiniteLengthCategoriesPartV the readers, observers and specification, and GlobalAndLocalRegisters the levels of cardinality that let letters code reader queries.

## How to read the build

Layer 1 builds the challenge game on rows of choices: thinning and product laws of finite-support probabilities, a deterministic reference flow, certificates improved round by round through lines of slopes on a discrete torus, and the sparse obstruction. Layer 2 sets up deduction with few cells on a compact convex desk, pins by Helly's theorem, separation, and proves the selection lemma from the obstruction. Layer 3 turns the lemma into responses to query bundles below N at every tier of a clock, trees of responses to all short lists of them at once, and an explicit schedule of constants. Layer 4 passes to the collection's universe: tickets as a desk, the shelf queue of the collection's samples, the coding of reader queries by letters, trails of internal ledgers, the observer of a trail, and readiness. Layers 2 and 3 are stated for any real vector space with a topology and continuous affine queries; their coordinate forms, with the space ℝ^X and the coordinate queries, are the ones Layer 4 uses.

## Conventions

- **Section numbers.** Sections are numbered k.n, where k is the layer and n runs once through the roadmap: 1.1–1.8, 2.9–2.12, 3.13–3.15 and 4.16–4.21. A clause (x) of section k.n is cited as §k.n(x). Other roadmaps of the family cite this one by the short form §n(x), which means §k.n(x) here: §8(c) is §1.8(c), §12 is 2.12, §17(d) is §4.17(d) and §21 is 4.21.
- **The suppliers' numbering.** HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters number their sections k.n with n the number by which the family cites them, so that the family's §1, §3, §4–§8 and §13 of HyperfiniteLengthCategories are its 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 and 4.13, the family's §1 and §2 of HyperfiniteLengthCategoriesPartV are its 1.1 and 1.2, and the family's §1 of GlobalAndLocalRegisters is its 1.1. HyperfiniteLengthCategoriesPartII numbers the family's §1, §2 and §10 as its 1.1, 1.2 and 4.10. The section of ConvexAnalysisAndDuality used here is its §1.5, *Alternatives for convex sets*.
- **Finite-support measures.** Finite-support measures and probabilities on a type, their weights, support supp μ, mass, Dirac laws δ_c, bind(μ, ν), images, densities, the exchange of two integrations and the Cauchy–Schwarz inequality are those of HyperfiniteLengthCategoriesPartII §4.10(a). E_μ[f] is the integral of f against μ, and E_(c∼μ)[g(c)] the integral of c ↦ g(c). avg_A is the uniform probability on a finite nonempty set A. For a row a : I → C, a task i and c ∈ C, a[i ↦ c] is the row equal to a off i with value c at i. #A is the number of elements of a finite set A.
- **The Lean statements.** The file Suggested.lean reads a finite-support measure on C as a finitely supported function `C →₀ ℝ` with nonnegative values, which HyperfiniteLengthCategoriesPartII §4.10(e) identifies with it, its integral of f as the sum of the weights times the values of f, and a cost table as a map I → C → ℝ. There a challenge game asks no nonemptiness of the tasks, which the total mass 1 of the challenges of a row forces, and the theorem on games assumes the candidates nonempty. Layers 2 and 3 are stated there for a real vector space E with a topology and the queries `E →ᴬ[ℝ] ℝ`, as below.
- **Convex setting.** In Layers 2 and 3, E is a real vector space carrying a topology; no compatibility between the two is used, so every real topological vector space is an instance. A *query* is a continuous affine map E → ℝ (Mathlib `ContinuousAffineMap`); queries are written q(x). The *coordinate setting* is E = ℝ^X for a set X, with the product topology, and the coordinate queries x ↦ x_f for f ∈ X; there a query f ∈ X stands for the coordinate x ↦ x_f, and each section's coordinate form is the reading of its general clauses there. Layer 4 uses the coordinate setting with X the set of readers.
- **The universe.** In Layer 4, internal types, the standard internal type αˢ of a type α, the quotation ★ and transfer, internal maps A →ᵢ B, internal predicates and internal finite sets are those of HyperfiniteLengthCategories §§2.4–3.7, in the collection's universe, the stage system of HyperfiniteLengthCategories §1.3(f) for its fixed source of fresh coordinates. Plane samples, plane stages, trims, letters, scrolls, the plane ultrafilter and capture are those of HyperfiniteLengthCategories §1.1, stages and their trims those of §1.3, idx that of §3.6(e) and horizonN that of §3.8(a). H is horizonN read in ℝˢ, as in HyperfiniteLengthCategoriesPartII §1.2. Tickets, worlds, readers, forms, internal readers Read, menus, fitting sets, the window, Wins and the collection's parameter triple (width, precision, ceiling) are those of HyperfiniteLengthCategoriesPartV §1.1; observers with a fullness, nearness, the specification and ready those of HyperfiniteLengthCategoriesPartV §1.2.
- **Words renamed here.** The collection's names are kept where no other object of this roadmap or its sources carries them; otherwise:
  - a *lot sequence* (1.2) is what the collection calls a tape; *tape* is kept for the tape of a plane sample (HyperfiniteLengthCategories §1.1(a));
  - a cost table *in range* (1.2) is what the collection calls boxed; *x lies in the window* is HyperfiniteLengthCategoriesPartV's reading of the collection's Box(x), 1 < ρ − x < γ;
  - the *reach* reach(n) of a clock (3.13) and *tier n* of a response are what the collection calls span(n) and level n; they are neither linear spans, nor levels of cardinality (GlobalAndLocalRegisters §1.1), nor universe levels;
  - the *holding ledger* hold(p, W, N) (4.16) is what the collection calls base; base_j is the ultrafilter of HyperfiniteLengthCategories §2.4;
  - a *reader query* (4.18) is what the collection calls a request; the requests of HyperfiniteLengthCategories §1.3(a) are maps ℕ → ℕ;
  - an *index point* is a point of the index set of the collection's stage system, which HyperfiniteLengthCategories calls a world; a *world* here is always a finite set of tickets;
  - a *query bundle* (3.13) is what the collection calls a query; a *query* here is a continuous affine map to ℝ;
  - *capacity* (4.17) is not the register capacity of the GlobalAndLocalRegisters family;
  - the *fit of the reach* of 4.18(a), that dial is good and reach(2·capacity)·size ≤ width, is what the collection's Lean calls window, a word kept here for the window of HyperfiniteLengthCategoriesPartV; the bound #s ≤ size for fitting s, the first claim of 4.18(a), keeps the collection's name size_bound.
  Games, plans, dockets, certificates, panels, desks, cells, ledgers, pins, menus, clocks, schedules, trails and observers of a trail are defined where they first appear.
- **Conventions with witnesses.**
  - *Claims point at cheaper challengers.* With one task, M = 2, e = 1/2 and R = 64 (a budget: 16·1·2 = 32 = e·R), let the row a choose c₁ and be challenged by δ_(c₂). The table with w(c₁) = 2 and w(c₂) = 1 claims at a: (1 + e)·riv = 1.5 ≤ 2 = inc. The table with the two values exchanged does not: 3 > 1.
  - *Comparison cells.* cmp_e(f, g) is the set of points x with f(x) ≤ (1 + e)·g(x): the selected candidate f costs at most 1 + e times the rival g. For e = 1/2 the point with f(x) = 1 and g(x) = 3 lies in cmp_e(f, g) and not in cmp_e(g, f).
  - *Reach.* For the clock with r = 16 and T = 2, reach(0) = 16 and reach(1) = 16^49, as 9 + 20T = 49; a reading with (9 + 20T)·n in the exponent would give 16^49 at n = 1 but 16^98 instead of 16^2401 at n = 2.
  - *Wins and the window*, as in HyperfiniteLengthCategoriesPartV: for ρ = 10 and γ = 100 the window is (−90, 9), and Wins(9, 5) holds while Wins(5, 9) fails.
- **Routes, statuses and the collection's proofs.** Every route is complete from Mathlib, the cited sections of the named roadmaps and earlier sections, with every inequality written out (*Status: T1*); a section that only defines says *definitions*. The collection's Lean development (OAI26lib, files under `lean/OAI/NumberTheory`, with P = `EllipticRank/Particle` and NS = `RankCircuits/NSA`) proves, in its coordinate form and at the collection's parameters, every statement of this roadmap except the explicit product law of §1.1(c), §1.8(d) and §2.12(c), by a declaration with a closed term at the file and declarations each section names; those files contain no sorry, axiom or native_decide. The general forms of Layers 2 and 3 and of 4.19–4.21, the explicit product law of §1.1(c), §1.8(d) and §2.12(c) are this roadmap's, by the routes written. Files and declarations of OAI26lib are cited by path and name in plain type; they are the collection's names, not Lean names of this roadmap.
- **The manuscripts.** OAI26BSD (M1) and OAI26TSF (M2) state a simultaneous selection theorem for local answers in another form. They are compared in the *Relation* paragraphs of the sections, and no route uses them.

## Layer 1: The challenge game and its sparse obstruction

A challenge game asks one candidate per task and challenges every row of choices by sparse finite-support measures; a cost table claims at a row if the row's cost exceeds the challengers' by a factor 1 + e. This layer proves that some sparse set of rows defeats every cost table with values in [1, M]. It thins laws by Carathéodory's theorem (1.1), runs a deterministic reference flow whose bill measures the cost of claims (1.2, 1.3), and improves certificates round by round (1.4–1.8) through panels on lines of slopes, whose errors are orthogonal across slopes.

### 1.1 Finite-support laws: uniform laws, binds, thinning and product laws

(a) Prove that for a finite nonempty set A, a permutation π of A and f : A → ℝ, E_(avg_A)[f ∘ π] = E_(avg_A)[f]. Prove that if μ is a finite-support measure on a type I and ν_i (i ∈ I) are finite-support measures on a type J with #supp ν_i ≤ n for every i, then #supp bind(μ, ν) ≤ #supp μ · n.

(b) *Thinning.* Let P be a probability on a type I, K a finite set and f_k : I → ℝ for k ∈ K. Prove that some probability Q on I has supp Q ⊆ supp P, #supp Q ≤ #K + 1 and E_Q[f_k] = E_P[f_k] for every k ∈ K.

(c) *Product laws and joint laws.* Let I be a finite type, C a nonempty type and x = (x_i)_(i∈I) a family of probabilities on C. The *product law* ⊗x is the finite-support measure on rows a : I → C with weight ∏_i x_i(a_i) at each row a with a_i ∈ supp x_i for every i, and weight 0 at every other row. Prove:

- ⊗x is a probability, and every row a ∈ supp ⊗x has a_i ∈ supp x_i for every i ∈ I;
- *resampling*: if x and y are families that agree off a task i, then for every f : (I → C) → ℝ,
  `E_(⊗x)[f] = E_(c∼x_i)[ E_(a∼⊗y)[ f(a[i ↦ c]) ] ]`.

Hence for every family x there is a probability joint(x) on rows with the resampling identity (for every y agreeing with x off i, and every f) and with a_i ∈ supp x_i for every row a in its support; we take joint(x) = ⊗x.

The product law has these further properties:

- E_(⊗x)[g] is the sum, over the rows a with a_i ∈ supp x_i for all i, of ∏_i x_i(a_i)·g(a); for functions of product form, E_(⊗x)[a ↦ ∏_i g_i(a_i)] = ∏_i E_(x_i)[g_i].
- The image of ⊗x under a ↦ a_i is x_i, and the product of Dirac laws δ_(c_i) is the Dirac law at the row (c_i)_i.
- ⊗x depends only on x, and on x_j only through the factor x_j.

Route. (a) The uniform probability gives f the value (1/#A)·Σ_(a∈A) f(a), and reindexing the sum by π (Mathlib `Equiv.sum_comp`) leaves it unchanged. A function vanishing on the union of the supports of the ν_i, i ∈ supp μ, integrates to 0 against bind(μ, ν), so the support of the bind lies in that union, of size at most #supp μ · n. (b) Put v(i) = (f_k(i))_(k∈K) ∈ ℝ^K. Then E_P[v] = Σ_(i∈supp P) P(i)·v(i) lies in the convex hull of v(supp P). Carathéodory's theorem (Mathlib `eq_pos_convex_span_of_mem_convexHull`) writes it as Σ_j λ_j·v(i_j) with λ_j > 0, Σ_j λ_j = 1, i_j ∈ supp P and the v(i_j) affinely independent, hence at most #K + 1 of them (Mathlib `AffineIndependent.card_le_finrank_succ`); Q = Σ_j λ_j·δ_(i_j). (c) The mass is Σ_a ∏_i x_i(a_i) = ∏_i Σ_c x_i(c) = 1 (Mathlib `Finset.prod_univ_sum` over `Fintype.piFinset` of the supports). For resampling, expand both sides as finite sums. On the right, the factor y_i(a_i) is summed out, since f(a[i ↦ c]) does not depend on a_i and y_i has mass 1; the remaining factors ∏_(j≠i) y_j(a_j) equal ∏_(j≠i) x_j(a_j), and with the weight x_i(c) at a_i = c this is the left side. The collection's own route builds joint(x) by induction over finite sets s of tasks, binding over c ∼ x_k the image of the law for s under a ↦ a[k ↦ c]; for s = I the result is ⊗x.

The collection's Lean development proves (a)–(c), with joint fixed by choice (OAI26lib, `P/Basic.lean`: card_bind, fair, fair_perm; `P/Thin.lean`: thin; `P/Joint.lean`: partial_joint, joint, resample, supported). The product law as an explicit measure is this roadmap's.

*Relation.* (b) is Carathéodory's theorem (BK22, §1) applied to the vectors of test values; it is also the finitely supported case of the Richter–Tchakaloff theorem of MultivariateMomentProblemsAndPositivstellensatze §5.1, for the span of 1 and the f_k, of dimension at most #K + 1, and the set supp P. (c) is the product law with its resampling identity. The proof of OAI26BSD Lemma 3.27 (pp. 47–49) uses random finite measures with second-moment bounds; here exact matching of integrals by (b) replaces them.

*Needs:* HyperfiniteLengthCategoriesPartII 4.10; Mathlib `Equiv.sum_comp`, `eq_pos_convex_span_of_mem_convexHull`, `AffineIndependent.card_le_finrank_succ`, `Finset.prod_univ_sum`, `Fintype.piFinset`.

*Status:* T1.

**Checks.**

- *No tests.* For K empty, (b) gives a single atom: Q = δ_i for some i ∈ supp P.
- *The bound #K + 1 is attained.* For P = ½δ_0 + ½δ_2 on I = ℝ and the single test f(i) = i, no Dirac law δ_i with i ∈ supp P = {0, 2} has mean 1, so Q needs two atoms, and Q = P is the only choice.
- *A product law, computed.* For x_1 = ½δ_0 + ½δ_1 and x_2 = ⅓δ_0 + ⅔δ_1 on C = {0, 1}, ⊗x gives the row (1, 1) the weight ½·⅔ = ⅓, and its image under a ↦ a_2 is x_2.
- *Resampling singles out the product among couplings.* For x_1 = x_2 = ½δ_0 + ½δ_1, the diagonal coupling with weight ½ at (0, 0) and at (1, 1) has the same marginals as ⊗x. For f(a) = 1 if a_1 = a_2 and 0 otherwise, it gives E[f] = 1, while the right side of the resampling identity at i = 1, with y = x and the diagonal coupling in place of ⊗y, is E_(c∼x_1)[P(a_2 = c)] = ½. The product law gives ½ on both sides.

### 1.2 Challenge games

(a) A *budget* (`IsBudget`) is a quadruple (e, M, n, R) of reals e, M and naturals n, R with 0 < e ≤ 1, 1 ≤ M, 2 ≤ R, n ≤ R and 16·n·M ≤ e·R.

(b) A *challenge game* (`ChallengeGame`) consists of a finite nonempty set I of tasks, n = #I, a nonempty set C of candidates, a natural R and reals e, M with (e, M, n, R) a budget, and, for every row a : I → C and task i, a finite-support measure ch(a, i) on C, the *challenge*, with #supp ch(a, i) ≤ R and Σ_i mass ch(a, i) = 1. A *cost table* is a map w : I × C → ℝ; it is *in range* (`ChallengeGame.InRange`) if all its values lie in [1, M]. The *hit* of task i at row a is hit(i, a) = mass ch(a, i). The *incurred cost* is inc(w, a) = Σ_i hit(i, a)·w(i, a_i) (`ChallengeGame.inc`) and the *rival cost* is riv(w, a) = Σ_i E_(ch(a,i))[w(i, ·)] (`ChallengeGame.riv`); w *claims at* a (`ChallengeGame.Claims`) if (1 + e)·riv(w, a) ≤ inc(w, a). A *lot* is a family (y_i)_(i∈I) of probabilities on C, a *lot sequence* is a sequence (y_t)_(t∈ℕ) of lots, and a *plan* is a probability on rows.

(c) For a lot y, a task i and c ∈ C put Q(y, i, c) = E_(a∼joint y)[hit(i, a[i ↦ c])]. Prove that Q(y, i, c) ∈ [0, 1]; that E_(y_i)[Q(y, i, ·)] = E_(joint y)[hit(i, ·)]; that Q(x, i, ·) = Q(y, i, ·) when x and y agree off i; and that for every cost table w, E_(joint y)[inc(w, ·)] = Σ_i E_(c∼y_i)[Q(y, i, c)·w(i, c)].

Route. (c) 0 ≤ hit(i, a) ≤ Σ_j hit(j, a) = 1, and Q is an integral of hit against a probability. The three identities are the resampling identity of §1.1(c) at the task i, with y = x for the first and the last; the last is summed over i, after writing inc(w, a) as Σ_i hit(i, a)·w(i, a_i).

The collection's Lean development proves (c) and states (a)–(b) (OAI26lib, `P/Game.lean`: Budget, Game, Box, hit, incur, rival, Claim, Q, eval_Q, eq_Q, incur_joint).

*Needs:* §1.1.

*Status:* definitions and T1.

**Checks.**

- *One task.* For n = 1 every row is a single candidate, a[1 ↦ c] is the row c, and Q(y, 1, c) = hit(1, c) whatever y is; the challenges of a row are one measure of mass 1.
- *M = 1.* The only cost table in range is the constant 1, and it never claims: inc = 1 < 1 + e = (1 + e)·riv.
- *The budget forces large R.* (1, 1, 3, 48) is a budget, 16·3·1 = 48 = 1·48, and (1, 1, 3, 47) is not.

### 1.3 The reference flow, presented flows and the bill

Fix a challenge game.

(a) For a plan D and a task i, the *arrivals* are arr(D, i) = bind(D, a ↦ ch(a, i)). For a lot x, a plan D, a task i and a finite-support measure μ on C, rise(x, D, i, μ) = (1 − Q(x, i, ·))·μ + arr(D, i), the density of μ with weight 1 − Q(x, i, ·) plus the arrivals. The *reference flow* is the lot sequence ξ with ξ_(0,i) = δ_(c₀) for a fixed c₀ ∈ C and ξ_(t+1,i) = rise(ξ_t, joint(ξ_t), i, ξ_(t,i)); prove that each ξ_(t,i) is a probability. Write q_t = Q(ξ_t, ·, ·) and dense_t = joint(ξ_t). For a sequence of plans D = (D_t)_t, the *presented flow* is fl_(0,i) = ξ_(0,i) and fl_(t+1,i) = rise(ξ_t, D_t, i, fl_(t,i)).

(b) Prove that #supp rise(x, D, i, μ) ≤ #supp μ + #supp D·R, and that if #supp D_t ≤ d for every t < R, then #supp fl_(t,i) ≤ 1 + t·d·R for every t ≤ R and every i.

(c) *Matching tests.* Prove that for t ∈ ℕ, a task i and f : C → ℝ there are functions F_s on rows (s ∈ ℕ) such that every sequence of plans D with E_(D_s)[F_s] = E_(dense_s)[F_s] for all s < t has E_(fl_(t,i))[f] = E_(ξ_(t,i))[f].

(d) *The bill.* The bill of a lot sequence y at a cost table w is bill(y, w) = Σ_(t<R) Σ_i E_(c∼y_(t,i))[q_t(i, c)·w(i, c)]. Prove that it is monotone in w. Prove that if E_(y_(t,i))[q_t(i, ·)] = E_(ξ_(t,i))[q_t(i, ·)] for every t < R and every i, then bill(y, z) = R·z for every constant table z. Prove that if y_(t,i) = fl_(t,i) for every t < R and every i, and w is in range, then bill(y, w) ≤ Σ_(t<R) E_(D_t)[riv(w, ·)] + n·M.

Route. (a) The mass of ξ_(t+1,i) is 1 − E_(ξ_(t,i))[q_t(i, ·)] + E_(dense_t)[hit(i, ·)] = 1 by §1.2(c). (b) The support of rise lies in supp μ ∪ supp arr(D, i), and §1.1(a) bounds the second by #supp D·R; induction on t from #supp fl_(0,i) = 1. (c) Induction on t, with no tests at t = 0. For t + 1 take the tests of t for f′ = (1 − q_t(i, ·))·f, and replace the test at s = t by a ↦ E_(ch(a,i))[f]. Then E_(fl_(t+1,i))[f] = E_(fl_(t,i))[f′] + E_(D_t)[a ↦ E_(ch(a,i))[f]], and the same holds for ξ with dense_t. (d) Monotonicity: q_t ≥ 0. Constants: Σ_i E_(ξ_(t,i))[q_t(i, ·)] = E_(dense_t)[Σ_i hit(i, ·)] = 1 by §1.2(c). Last claim: with W_t = Σ_i E_(fl_(t,i))[w(i, ·)], (a) gives W_(t+1) − W_t = E_(D_t)[riv(w, ·)] − Σ_i E_(y_(t,i))[q_t(i, ·)·w(i, ·)] for t < R, so bill(y, w) = Σ_(t<R) E_(D_t)[riv(w, ·)] − (W_R − W_0), with W_R ≥ 0, as w ≥ 1 and fl_t is a measure, and W_0 = Σ_i w(i, c₀) ≤ n·M.

The collection's Lean development proves (a)–(d) (OAI26lib, `P/Flow.lean`: arrivals, rise, eval_rise, advance, x, float, card_rise, card_float, due; `P/Bill.lean`: bill, bill_mono, bill_flat, bill_float).

*Needs:* §§1.1 and 1.2.

*Status:* definitions and T1.

**Checks.**

- *Presented flows drift.* For D_0 = δ_a, the mass of fl_(1,i) is 1 − E_(dense_0)[hit(i, ·)] + hit(i, a), which differs from 1 whenever hit(i, a) differs from the average hit of task i under dense_0; only the matched tests of (c) keep the integrals of the reference flow, and §1.8(a) matches the constant test to keep the masses.
- *The bill of a constant table.* Under the hypothesis of the second claim of (d), bill(y, 1) = R; this is the value that §1.4(c) compares with R·B.

### 1.4 Certificates

Fix a challenge game.

(a) A lot sequence y is *certified* (B, N), for B ∈ ℝ and N ∈ ℕ, if #supp y_(t,i) ≤ N for every t < R and every i, and some *docket* (a finite set of rows) of at most N rows has the following property: every cost table w in range that claims at every row of the docket has bill(y, w) ≤ R·B. The game *can* (B, H) if, for every finite set K and all tests f_k : ℕ × I × C → ℝ (k ∈ K), some lot sequence y is certified (B, (#K + 1)·H) and has E_(y_(t,i))[f_k(t, i, ·)] = E_(ξ_(t,i))[f_k(t, i, ·)] for every t < R, every i and every k.

(b) Prove that the game can (M + 1/2, R).

(c) Prove that if the game can (B, H) with B < 1, some docket of at most 2H rows has no cost table in range claiming at all its rows.

Route. (b) Apply §1.1(b) to ξ_(t,i) with the #K + 1 tests q_t(i, ·) and f_k(t, i, ·): supports have at most #K + 2 ≤ (#K + 1)·R atoms, as R ≥ 2. Take the empty docket: bill(y, w) ≤ bill(y, M + 1/2) = R·(M + 1/2) by §1.3(d). (c) "Can (B, H)" with the single test q gives a lot sequence certified (B, 2H) whose integrals of q_t(i, ·) match. A cost table w in range claiming on its docket would have R = bill(y, 1) ≤ bill(y, w) ≤ R·B < R by §1.3(d), as R ≥ 2 > 0.

The collection's Lean development proves (b)–(c) and states (a) (OAI26lib, `P/Certificate.lean`: Cert, Can, can_zero, finish).

*Needs:* §§1.1–1.3.

*Status:* definitions and T1.

**Checks.**

- *The route of (c) needs B < 1.* At B = 1 the chain of (c) reads R ≤ bill(y, w) ≤ R, which is no contradiction.

### 1.5 Lines of slopes and panels

Fix a challenge game.

(a) *The design.* The slopes are S = {0, …, R² − 1}, Z = ℤ/R³ℤ and the vertices are V = Z × Z; slot : I → {0, …, n − 1} is a fixed bijection. For b ∈ S, u ∈ V and a task i, line(b, u, i) = u + (slot i, b·slot i). Prove: for fixed b and u, i ↦ line(b, u, i) is injective; for fixed b and i, u ↦ line(b, u, i) is a permutation of V, and through(v, i, b) denotes the u with line(b, u, i) = v. *Incidence*: if b ≠ b′ and line(b, through(v, i, b), j) = line(b′, through(v, i, b′), k), this point is v.

(b) A *panel* y is a lot sequence y(v) for every vertex v. Its *sight* is sight(y, t, b, u) = (y(line(b, u, i))_(t,i))_(i∈I), a lot, and its *exhibit* is exhibit(y, t, b, u) = joint(sight(y, t, b, u)), a plan.

(c) *Installation.* Suppose the game can (B, H). Let K be finite, F : ℕ × S × V × K × rows → ℝ, y a panel and v a vertex with y(v) = ξ. Prove that some panel z equals y off v, has z(v) certified (B, (R²·#K + 1)·H), and has E_(exhibit(z,t,b,u))[F(t, b, u, k, ·)] = E_(exhibit(y,t,b,u))[F(t, b, u, k, ·)] for every t < R and all b, u, k.

(d) The *error* is err(y, t, v, i, b, c) = Q(sight(y, t, b, through(v, i, b)), i, c) − q_t(i, c), and the *cross term* is cross(y, t, v, i, b, d) = E_(c∼y(v)_(t,i))[err(y, t, v, i, b, c)·err(y, t, v, i, d, c)]. The panel y is *diagonal* if cross(y, t, v, i, b, d) = 0 for every t < R, all v, i and all slopes b ≠ d. Put vw(d, H) = (R²·(d + n·R²) + 1)·H. For F : ℕ × K × rows → ℝ, y is *tested* by F if E_(exhibit(y,t,b,u))[F(t, k, ·)] = E_(dense_t)[F(t, k, ·)] for every t < R and all b, u, k.

(e) *Panels.* Prove that if the game can (B, H), then for every finite K and every F as in (d) some panel is diagonal and tested by F, with every y(v) certified (B, vw(#K, H)).

Route. (a) |slot i − slot j| < n ≤ R < R³, so first coordinates separate tasks. Incidence: the first coordinates give j = k, and the second give (b − b′)·(slot j − slot i) ≡ 0 mod R³ with |b − b′| < R² and |slot j − slot i| < R, so the integer product is 0, j = i, and the point is v. (c) Apply "can (B, H)" with the index set S × K and the tests (b, k) ↦ ((t, i, c) ↦ E_(exhibit(y,t,b,u))[F(t, b, u, k, a[i ↦ c])]) at u = through(v, i, b); it gives a lot sequence x′, and z is y with z(v) = x′. If no line(b, u, ·) meets v, the sight is unchanged. If line(b, u, i) = v, then u = through(v, i, b), the sight changes only at i by injectivity, and the resampling identity of §1.1(c) at i on both sides, with the matched test and y(v) = ξ, gives the equality. (e) Induction over finite sets s of vertices, with y(v) = ξ off s. Start: y ≡ ξ has err = 0 and exhibit = dense_t. Step at a vertex p ∉ s: apply (c) with the index set K ⊔ (I × S), the tests F(t, k, ·) and pol(y, t, b, u, i, d)(a) = (hit(i, a) − q_t(i, a_i))·err(y, t, line(b, u, i), i, d, a_i); R²·(#K + n·R²) + 1 gives vw. By §1.1(c), E_(exhibit(y,t,b,through(v,i,b)))[pol(y, t, b, through(v, i, b), i, d)] = cross(y, t, v, i, b, d). For b ≠ d: if no line(d, through(v, i, d), j) with j ≠ i equals p, then err(z, …, d) = err(y, …, d) by §1.2(c), pol(z, …) = pol(y, …) at through(v, i, b), and cross(z) = cross(y) = 0 by the preserved integral. Otherwise incidence shows that no such point of slope b equals p, and the same argument applies with b and d exchanged, cross being symmetric.

The collection's Lean development proves (a), (c) and (e) and states (b) and (d) (OAI26lib, `P/Design.lean`: S, Torus, V, slot, visit, line, line_inj, ray, ray_at, incident; `P/Panel.lean`: Panel, sight, exhibit, through, install, err, cross, cross_comm, polar, eval_polar, Diagonal, polar_step, vertexWidth, Tested, panel).

*Relation.* The proof of OAI26BSD Lemma 3.27 (pp. 47–49) moves random measures along linear dependences; here the lines of slopes with the diagonal condition keep the errors orthogonal across slopes.

*Needs:* §§1.1–1.4; Mathlib `ZMod`.

*Status:* definitions and T1.

**Checks.**

- *The modulus R³ is needed.* For the budget (1, 1, 3, 48), slopes b = 1152 and b′ = 0 and tasks with slots 0 and 2 give (b − b′)·2 = 2304 = R². With Z = ℤ/R²ℤ, the lines of slopes b and b′ through v at the first task would meet again at the second, at v + (2, 0) ≠ v; modulo R³ = 110592 they do not.
- *The constant panel.* The panel equal to ξ at every vertex is diagonal, with err = 0, and every exhibit is dense_t.

### 1.6 Energy and exposure

Fix a challenge game, a diagonal panel y and a cost table w in range.

(a) For t < R, put off(v, i, c) = avg_(b∈S) err(y, t, v, i, b, c). Prove that E_(y(v)_(t,i))[off²] ≤ 1/R² and E_(c∼y(v)_(t,i))[off(v, i, c)·w(i, c)] ≤ M/R.

(b) The *pool* is pool(y, t) = avg_(b∈S) avg_(u∈V) exhibit(y, t, b, u), a plan. Prove that if bill(y(v), w) ≤ R·B for every vertex v, then Σ_(t<R) E_(pool(y,t))[inc(w, ·)] ≤ R·B + n·M.

Route. (a) err² ≤ 1, as Q and q_t lie in [0, 1]. E[off²] = avg_b (Σ_d cross(b, d))/R² = avg_b cross(b, b)/R² ≤ 1/R², by diagonality. The Cauchy–Schwarz inequality for finite-support measures (HyperfiniteLengthCategoriesPartII §4.10(a)) gives E[off·w]² ≤ E[off²]·E[w²] ≤ M²/R². (b) §1.2(c) on each exhibit and the permutations of §1.5(a) give E_(pool(y,t))[inc(w, ·)] = avg_v Σ_i avg_b E_(c∼y(v)_(t,i))[Q(sight(y, t, b, through(v, i, b)), i, c)·w(i, c)]. The average over b of the integrand is (q_t(i, c) + off(v, i, c))·w(i, c), so by (a) each term is at most E_(y(v)_(t,i))[q_t(i, ·)·w(i, ·)] + M/R. Summing over t < R and i, the total is at most avg_v (bill(y(v), w) + R·n·M/R) ≤ R·B + n·M.

The collection's Lean development proves (a)–(b) (OAI26lib, `P/Energy.lean`: err_bound, offset, variance, error, pool, eval_pool, exposure).

*Needs:* §§1.2, 1.3 and 1.5; HyperfiniteLengthCategoriesPartII 4.10.

*Status:* T1.

**Checks.**

- *The constant panel.* For y ≡ ξ, off = 0 and pool(y, t) = dense_t, and (b) reads bill(ξ, w) ≤ R·B + n·M, since E_(dense_t)[inc(w, ·)] = Σ_i E_(ξ_(t,i))[q_t(i, ·)·w(i, ·)] by §1.2(c).

### 1.7 Presentation

Fix a challenge game and a finite set K.

(a) Let P be a plan every row of whose support takes values in a finite set s ⊆ C. Prove that for tests F_k on rows (k ∈ K) some plan D has #supp D ≤ #K + n·#s + 1, E_D[F_k] = E_P[F_k] for every k, and E_D[inc(w, ·)] = E_P[inc(w, ·)] for every cost table w.

(b) Suppose the game can (B, H). Put rw(d, H) = d + n·(R⁶·n·vw(d, H)) + 1 and dw(d, H) = R⁶·vw(d, H) + R·rw(d, H). Prove that for F : ℕ × K × rows → ℝ there are plans D_t with #supp D_t ≤ rw(#K, H) and E_(D_t)[F(t, k, ·)] = E_(dense_t)[F(t, k, ·)] for every t < R and every k, and a docket of at most dw(#K, H) rows such that every cost table w in range claiming at all its rows has (1 + e)·Σ_(t<R) E_(D_t)[riv(w, ·)] ≤ R·B + n·M.

(c) Prove that for naturals k ≥ 1 and H ≥ 1 and d = R·n·k, dw(d, H) ≤ k·H·R²⁰ and 1 + R·rw(d, H)·R ≤ k·H·R²⁰.

Route. (a) On such rows inc(w, a) = Σ_i Σ_(c∈s) [a_i = c]·hit(i, a)·w(i, c), so §1.1(b) with the #K + n·#s tests F_k and a ↦ [a_i = c]·hit(i, a) gives D, with supp D ⊆ supp P. (b) Take the panel of §1.5(e) for F with its vertex dockets. D_t is given by (a) for pool(y, t), whose rows take values in the union of the supp y(v)_(t,i), of size at most R⁶·n·vw, as #V = R⁶ and the joint laws are supported on products of supports (§1.1(c)). The docket is the union of the vertex dockets and of the supp D_t (t < R). For w claiming on it, (1 + e)·E_(D_t)[riv(w, ·)] ≤ E_(D_t)[inc(w, ·)] = E_(pool(y,t))[inc(w, ·)], and §1.6(b) concludes. (c) With n ≤ R, R ≥ 2, and a + b ≤ R·c whenever a, b ≤ c: d ≤ R³k and n·R² ≤ R³k, so d + n·R² ≤ R⁴k and vw ≤ (R⁶k + 1)·H ≤ R⁷kH; d ≤ R¹⁵kH and n·R⁶·n·vw ≤ R¹⁵kH, so rw ≤ R¹⁷kH; R⁶·vw ≤ R¹³kH and R·rw ≤ R¹⁸kH, so dw ≤ R²⁰kH; and 1 + R²·rw ≤ 1 + R¹⁹kH ≤ R²⁰kH.

The collection's Lean development proves (a)–(c) (OAI26lib, `P/Scatter.lean`: scatter, keys, keys_pool, card_keys, tested_pool, rowWidth, docketWidth, present; `P/Widths.lean`: widths).

*Needs:* §§1.1–1.6.

*Status:* T1.

**Checks.**

- *Every plan takes finitely many values.* The rows in the support of a plan P take values in s = {a_i : a ∈ supp P, i ∈ I}, with #s ≤ n·#supp P, so (a) applies to every plan, with a bound on #supp D that grows with #supp P. In (b) it is applied to the pool, where the supports of the y(v)_(t,i) give #s ≤ R⁶·n·vw(#K, H), however large the support of the pool.
- *The incidence tests are needed.* For one task, C = ℕ, K = ∅ and P = ½δ_0 + ½δ_2, s = {0, 2} and hit = 1, so the tests [a = 0] and [a = 2] have integrals ½ and ½ and force D = P, with E_D[inc(w, ·)] = (w(1, 0) + w(1, 2))/2. Without them, δ_0 meets the conclusion of §1.1(b) with no test, and its incurred cost w(1, 0) differs from that of P whenever w(1, 0) ≠ w(1, 2).

### 1.8 Rounds and the sparse obstruction

Fix a challenge game.

(a) *A round.* Prove that if H ≥ 1 and the game can (z + 1/2, H), it can (z/(1 + e) + 1/2, H·R²⁰).

(b) Prove that the game can (M/(1 + e)^T + 1/2, R^(1+20T)) for every T ∈ ℕ.

(c) *The sparse obstruction* (`ChallengeGame.exists_sparse_obstruction`). Prove that if 2M < (1 + e)^T, some docket of at most R^(2+20T) rows has no cost table in range claiming at all its rows.

(d) *The elementary obstruction.* A *move* from a row a is a passage to a[i ↦ c] for a task i and c ∈ supp ch(a, i). Prove that if M < (1 + e)^T, then for every row a₀ the rows reached from a₀ by fewer than n·T moves, at most (n·R + 1)^(n·T) of them, form a docket at which no cost table in range claims at all rows.

Route. (a) Given K and tests f, let L = {0, …, R − 1} × I × (K ⊔ {∗}) and f′(t, i, ∗) = 1, f′(t, i, k) = f_k(t, i, ·). §1.3(c) for each element of L gives tests, and §1.7(b) with the index set L, #L = R·n·(#K + 1), gives plans D_t matching them, so E_(fl_(t,i))[f′(t, i, k)] = E_(ξ_(t,i))[f′(t, i, k)] for t < R; by k = ∗ each fl_(t,i) with t < R is a probability. Put y_(t,i) = fl_(t,i) for t < R and ξ_(t,i) after. By §1.3(b) and §1.7(c) with k = #K + 1, supports have at most 1 + R·rw·R ≤ (#K + 1)·H·R²⁰ atoms and the docket at most dw ≤ (#K + 1)·H·R²⁰ rows. For w in range claiming on it, c = Σ_(t<R) E_(D_t)[riv(w, ·)] has (1 + e)·c ≤ R·(z + 1/2) + n·M, hence (1 + e)·(c + n·M) ≤ R·(z + 1/2) + (2 + e)·n·M ≤ R·(z + 1/2) + e·R/2 = (1 + e)·R·(z/(1 + e) + 1/2), using (4 + 2e)·n·M ≤ 6·n·M ≤ 16·n·M ≤ e·R. With §1.3(d), bill(y, w) ≤ c + n·M ≤ R·(z/(1 + e) + 1/2). (b) Induction on T from §1.4(b) by (a), as R^(1+20T)·R²⁰ = R^(1+20(T+1)) and R^(1+20T) ≥ 1. (c) 2M < (1 + e)^T gives M/(1 + e)^T + 1/2 < 1, and §1.4(c) with (b) gives a docket of at most 2·R^(1+20T) ≤ R^(2+20T) rows. (d) If w in range claims at a, then Σ_i E_(ch(a,i))[w(i, a_i) − (1 + e)·w(i, ·)] ≥ 0, with total mass Σ_i mass ch(a, i) = 1, so some i and c ∈ supp ch(a, i) have (1 + e)·w(i, c) ≤ w(i, a_i), and the move to a[i ↦ c] lowers Φ(a) = Σ_j log w(j, a_j) by at least log(1 + e). As Φ takes values in [0, n·log M], a w claiming at every row reached in fewer than n·T moves would reach a row with Φ ≤ n·(log M − T·log(1 + e)) < 0, which is impossible. Each move has at most n·R choices, so at most Σ_(m<nT) (n·R)^m ≤ (n·R + 1)^(n·T) rows are reached.

The collection's Lean development proves (a)–(c) (OAI26lib, `P/Round.lean`: reduce, step, many_rounds, obstruct). Clause (d) is this roadmap's.

*Relation.* The bound of (c) has the exponent 2 + 20T, in which neither n nor the number of candidates occurs, while (d) has n in the exponent; 2.12 and 3.13 apply (c) with up to N tasks and with the candidates an arbitrary set. Carathéodory's theorem (§1.1(b)) and the sampling theorem of ApproximateNashEquilibria §3.1 thin one law against a finite family of functions, exactly and up to a given error respectively; against all cost tables in range that family is indexed by I × C, and C may be infinite. The proof of OAI26BSD Lemma 3.27 (pp. 47–49) reaches its contradiction through Brouwer's fixed point theorem applied to a product law P with AP = BP (p. 47); here the rounds of (a) divide the bound by 1 + e.

*Needs:* §§1.2–1.4 and 1.7.

*Status:* T1.

**Checks.**

- *T = 0 never applies.* 2M < (1 + e)^0 = 1 fails for M ≥ 1, so (c) needs T ≥ 1. For e = 1 and M = 1 the least T is 2, as 2 < 4, giving at most R^42 rows.
- *The two bounds, compared.* For n = 3, R = 48, e = 1, M = 1 and T = 2, (c) gives 48^42 ≈ 4·10^70 rows and (d), which needs only M < (1 + e)^T with T = 1, gives (145)^3 ≈ 3·10^6 rows; for n = 100 and R = 1600 with the same e and M, (d), again at T = 1, gives (160001)^(100), far above (c)'s 1600^42 ≈ 4·10^134. The bound of (c) does not grow with n.

### Examples

- With M = 1 the empty docket already fails (every table claims vacuously at all rows of the empty set), and any single row is a docket at which no table in range claims, since the only such table is the constant 1 (Check of 1.2).
- For one task the game is a single measure ch(a, 1) of mass 1 for each candidate a; a table w in range claims at a exactly when w(a) ≥ (1 + e)·E_(ch(a,1))[w], and the moves of §1.8(d) go to cheaper candidates.

### Dependencies

1.1 needs HyperfiniteLengthCategoriesPartII 4.10 and Mathlib. 1.2 needs 1.1. 1.3 needs 1.1 and 1.2. 1.4 needs 1.1–1.3. 1.5 needs 1.1–1.4. 1.6 needs 1.2, 1.3, 1.5 and HyperfiniteLengthCategoriesPartII 4.10. 1.7 needs 1.1–1.6. 1.8 needs 1.2–1.4 and 1.7.

## Layer 2: Feasible systems and the selection lemma

This layer works on a compact convex desk in a real vector space with a topology. A family of closed convex cells deduces a property with n cells if n of its cells force it on the desk; it is feasible through n if no n cells are inconsistent. The layer proves the rules of deduction (2.9), pins the values of finitely many queries by Helly's theorem (2.10), separates by a probability vector (2.11), and proves the selection lemma by contradiction from the sparse obstruction (2.12).

### 2.9 Desks, cells and deduction with n cells

(a) A *cell* is a closed convex subset of E, a *ledger* is a set of cells (`IsLedger`), and a *desk* is a compact convex subset Ω ⊆ E. For a finite set s of cells, locus(s) = Ω ∩ ⋂_(c∈s) c; prove that it is compact and convex. For a property P of points, L *deduces* P with n cells, written L ⊢_n P (`Deduces`), if some finite s ⊆ L with #s ≤ n has P at every point of locus(s). L is *feasible through* n (`FeasibleThrough`) if L ⊢_n false fails, that is, any at most n cells of L meet inside Ω.

(b) Prove the rules: L ⊢_n P gives L′ ⊢_m Q whenever L ⊆ L′, n ≤ m and P implies Q; L ⊢_n P and L ⊢_m Q give L ⊢_(n+m) (P and Q); if L ⊢_n P_j for every j, then L ⊢_(#s·n) (P_j for all j ∈ s) for every finite set s of indices; c ∈ L gives L ⊢_1 (x ∈ c). Feasibility through n passes to every m ≤ n; if L is feasible through m and L ⊢_n P with n ≤ m, some point of Ω has P.

(c) Prove that if L ∪ {c_j : j ∈ J} is not feasible through n, then L ⊢_n (some c_j with j ∈ s misses x) for some finite s ⊆ J with #s ≤ n; and, for a single cell c, that L ∪ {c} not feasible through n gives L ⊢_n (x ∉ c).

(d) *Coordinate form.* For a set X, in the coordinate setting E = ℝ^X a cell is a closed convex subset of ℝ^X, a desk a compact convex subset of ℝ^X, and (a)–(c) hold as stated.

Route. (a) A closed subset of a compact set is compact (Mathlib `IsCompact.inter_right`), and intersections of convex sets are convex. (b) Unions of the finite sets of cells, and the bound #(⋃_(j∈s) s_j) ≤ #s·n. (c) Split an inconsistent family of at most n cells into those of L and the new ones, indexed by s; the cells of L among them deduce that the new ones do not all contain x.

The collection's Lean development proves (a)–(c) in the coordinate setting (OAI26lib, `P/Ledger.lean`: Point, Cell, Ledger, Desk, locus, Ded, Viable, locus_anti, compact_locus, convex_locus, Ded.implies, Ded.mono, Ded.weaken, Viable.weaken, Viable.here, Viable.witness, Ded.pair, gather, ax, fail, fail_one). The general setting is this roadmap's, by the same route.

*Relation.* Feasibility through S, for finite families of cells, is the notion of OAI26BSD Definition 3.25 (p. 46) and OAI26TSF Definition 7.5 (p. 130), which take internally compact convex domains in products of real lines, closed convex constraints and continuous affine queries; the general setting here has that generality without the internal one, and in the collection's application only the coordinate desk of tickets of 4.16 occurs.

*Needs:* Mathlib `IsCompact.inter_right`, `ContinuousAffineMap`.

*Status:* definitions and T1.

**Checks.**

- *Feasibility through 0.* L is feasible through 0 exactly when Ω is nonempty, whatever L is: the locus of the empty set of cells is Ω.
- *Three intervals.* For Ω = [0, 3] ⊆ ℝ and L = {[0, 1], [1, 2], [2, 3]}, L is feasible through 1 and not through 2, since [0, 1] ∩ [2, 3] = ∅; and L ⊢_1 (x ≤ 1) by the cell [0, 1].

### 2.10 Pins

Let L be a ledger on a desk Ω ⊆ E. For a finite set s of queries and v ∈ ℝ^s, L *pins* s at v (`Pins`, with v given at every query) if L ⊢_1 (q(x) = v_q for every q ∈ s).

(a) Prove that if L is feasible through (#s + 1)·n, some ledger L′ ⊇ L is feasible through n and pins s at some v ∈ ℝ^s.

(b) *Coordinate form.* In the coordinate setting E = ℝ^X, L pins a finite s ⊆ X at v ∈ ℝ^X if L ⊢_1 (x_f = v_f for all f ∈ s); if L is feasible through (#s + 1)·n, some ledger L′ ⊇ L is feasible through n and pins s at some v ∈ ℝ^X.

Route. (a) Let π : E → ℝ^s be x ↦ (q(x))_(q∈s), continuous and affine. The sets π(locus(t)), for finite t ⊆ L with #t ≤ n, are compact (Mathlib `IsCompact.image`) and convex in ℝ^s, and any #s + 1 of them meet, as the union of their t has at most (#s + 1)·n cells and a nonempty locus (§2.9(a)). Helly's theorem with compactness (Mathlib `Convex.helly_theorem_compact'`, in dimension #s) gives a common point u; with t = ∅, u = π(w) for some w ∈ Ω. Put L′ = L ∪ {π⁻¹(u)}, a cell. If L′ were not feasible through n, §2.9(c) would give t ⊆ L with #t ≤ n and π(x) ≠ u on locus(t), against u ∈ π(locus(t)). The new cell pins s at u. (b) is (a) for the coordinate queries, with v any point of ℝ^X restricting to u on s.

The collection's Lean development proves (b) (OAI26lib, `P/Pin.lean`: Pins, pin). The general form (a) is this roadmap's, by the same route.

*Relation.* This is Helly's theorem (BK22, §1) with compactness, applied as in the proof of OAI26TSF Theorem 7.6 (pp. 130–131), which prescribes the answers to each list of queries while keeping feasibility through R_(j+1) = ⌊√R_j⌋ (p. 131); here one pin is made per response (3.13), with the feasibility lengths reach(n) of 3.13(a).

*Needs:* §2.9; Mathlib `IsCompact.image`, `Convex.helly_theorem_compact'`.

*Status:* T1.

**Checks.**

- *Nothing to pin.* For s = ∅, (a) holds with L′ = L, since L ⊢_1 of a true statement holds with no cell.
- *A forced value.* For Ω = [0, 2] ⊆ ℝ, L = {[0, 1], [1, 2]} and s the identity query, L is feasible through 4. A pin cell {x = v} with L ∪ {x = v} feasible through 2 needs v ∈ [0, 1] and v ∈ [1, 2], so v = 1 is the only value, the common point that Helly's theorem gives.

### 2.11 Separation

Let L be a ledger on a desk Ω ⊆ E, I a finite set and p : E → ℝ^I a continuous affine map.

(a) Prove that if L is feasible through n and L ⊢_n (p(x)_i > 0 for some i ∈ I), then L ⊢_n (E_π[p(x)] > 0) for some probability π on I.

(b) *Coordinate form.* In the coordinate setting, the same holds for every continuous linear map p : ℝ^X → ℝ^I.

Route. (a) For the at most n cells t of the deduction, K = p(locus(t)) is compact, convex and nonempty by feasibility, and has no point with all coordinates ≤ 0; in particular I is nonempty. The strict separation from the closed negative orthant of ConvexAnalysisAndDuality §1.5 (its second statement: for a finite nonempty ι, a compact convex K ⊆ ℝ^ι containing no point whose coordinates are all ≤ 0 has a probability vector with positive pairing on K) gives π with ⟨π, y⟩ > 0 on K, read as a probability on I (HyperfiniteLengthCategoriesPartII §4.10(e)); the same t deduces E_π[p(x)] > 0. (b) is (a), a continuous linear map being affine.

The collection's Lean development proves (b) (OAI26lib, `P/Separate.lean`: separate, through its private lemma orthant, proved from Mathlib `geometric_hahn_banach_closed_compact`). The general form (a) is this roadmap's, by the same route.

*Relation.* This is Gordan's alternative in convex form, strict, as used in the proof of OAI26BSD Lemma 3.27 (pp. 47–49). Gordan's alternative for a finite family of vectors is Tau Ceti's `TauCeti.exists_forall_dual_pos_iff`, which ConvexAnalysisAndDuality §1.4 names.

*Needs:* §2.9; ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets); HyperfiniteLengthCategoriesPartII 4.10.

*Status:* T1.

**Checks.**

- *Feasibility cannot be dropped.* If L ⊢_n false, then L ⊢_n (p(x)_i > 0 for some i) holds even for I empty, where no probability on I exists; feasibility makes the locus nonempty and so I nonempty.
- *A computed separator.* For a ledger whose locus image K is the segment from (2, −1) to (−1, 2) in ℝ², π = (a, 1 − a) is positive on K exactly for 1/3 < a < 2/3, so π = (½, ½) works and the probability with a = 1/3, which is only nonnegative there, does not.

### 2.12 The selection lemma

For e ∈ ℝ and queries f, g, the *comparison cell* is cmp_e(f, g) = {x : f(x) ≤ (1 + e)·g(x)} (`comparisonCell`), a cell.

(a) Let Ω ⊆ E be a desk, L a ledger, I a finite set, C a nonempty set, key : I × C → queries, T ∈ ℕ, e and M reals and R ∈ ℕ with 2M < (1 + e)^T and (e, M, #I, R) a budget. Let L be feasible through R^(7+20T), with L ⊢_(2R) (key(i, c)(x) ∈ [1, M]) for every i and c. Prove that for some a : I → C the ledger L ∪ {cmp_e(key(i, a_i), key(i, c)) : i ∈ I, c ∈ C} is feasible through R (`exists_selection`).

(b) *Coordinate form.* In the coordinate setting, with key : I × C → X, cmp_e(f, g) = {x : x_f ≤ (1 + e)·x_g}, and L feasible through R^(7+20T) with L ⊢_(2R) (x_(key(i,c)) ∈ [1, M]) for every i and c, some a : I → C makes L ∪ {cmp_e(key(i, a_i), key(i, c)) : i ∈ I, c ∈ C} feasible through R.

(c) *With the elementary obstruction.* Let the data be as in (a), or as in the coordinate form (b), except that M < (1 + e)^T replaces 2M < (1 + e)^T and L is feasible through R⁵·(#I·R + 1)^(#I·T) in place of R^(7+20T). Prove that for some a : I → C the ledger L ∪ {cmp_e(key(i, a_i), key(i, c)) : i ∈ I, c ∈ C} is feasible through R. In particular this holds under the hypotheses of (a), or of (b), with feasibility through R⁵·(#I·R + 1)^(#I·T) in place of R^(7+20T), since 2M < (1 + e)^T gives M < (1 + e)^T.

Route. (a) L is feasible through R ≤ R^(7+20T); if I is empty there is nothing to add. Otherwise suppose that every a fails. For each a, §2.9(c) gives s ⊆ I × C with #s ≤ R and L ⊢_R (key(i, a_i)(x) − (1 + e)·key(i, c)(x) > 0 for some (i, c) ∈ s); §2.11 with these coordinates gives a probability π on s. Let ch(a, i) be the image on C of π restricted to {i} × C: its support has at most #s ≤ R points, Σ_i mass ch(a, i) = 1, and Σ_i E_(ch(a,i))[w(i, ·)] = E_π[w]. With clip(x)(i, c) = max(1, min(M, key(i, c)(x))), which equals key(i, c)(x) under the deductions of [1, M], L ⊢_(R⁵) ((1 + e)·Σ_i E_(ch(a,i))[clip(x)(i, ·)] ≤ Σ_i mass ch(a, i)·clip(x)(i, a_i)), using R + R·4R ≤ 5R² ≤ R⁵ cells (R ≥ 2). This is a challenge game (§1.2(b)), and §1.8(c) gives a docket d with #d ≤ R^(2+20T). §2.9(b) gathers the deductions for the rows of d with #d·R⁵ ≤ R^(7+20T) cells, so some point x satisfies all of them; the cost table clip(x), in range as M ≥ 1, then claims at every row of d, a contradiction. (b) is (a) for the coordinate queries. (c) The route of (a), with §1.8(d) in place of §1.8(c), which is the one step that uses the growth hypothesis: for a fixed row a₀ (C is nonempty), the rows reached from a₀ by fewer than #I·T moves form a docket d with #d ≤ (#I·R + 1)^(#I·T) at which no cost table in range claims at all rows, as each challenge has at most R support points, and §2.9(b) gathers the deductions for the rows of d with #d·R⁵ ≤ R⁵·(#I·R + 1)^(#I·T) cells; the earlier steps use feasibility through R ≤ R⁵.

The collection's Lean development proves (b) (OAI26lib, `P/Picks.lean`: compares, split, clip, contest, picks). The general form (a) and clause (c) are this roadmap's, by the routes written.

*Relation.* The exponent 7 + 20T of (a) contains neither the number of tasks nor that of candidates; clause (c), from the elementary obstruction of §1.8(d), has #I in its exponent, and neither feasibility length bounds the other (Checks). OAI26BSD Lemma 3.27 (p. 46) states a lemma of the same shape with T = ⌈10·log(2M)/ε⌉ and log R ≥ C·T·log(rnM/ε) for an unnamed absolute constant C, the cost bounds being among the constraints; here T is any natural with 2M < (1 + e)^T, (e, M, #I, R) is a budget, feasibility is through R^(7+20T), and the cost bounds are deduced with 2R cells. The proof of Lemma 3.27 uses Brouwer's fixed point theorem, random finite measures and random moves (pp. 47–49); this route uses the deterministic flow of 1.3, exact matching by 1.1(b), the lines of slopes of 1.5 and 1.6, and the rounds of 1.8.

*Needs:* §§1.2, 1.8, 2.9 and 2.11.

*Status:* T1.

**Checks.**

- *A common point.* If all cells of L have a common point x of Ω (for instance, in the coordinate setting with X finite, if L is feasible through #X + 1, by Helly's theorem with compactness), any a with key(i, a_i)(x) ≤ (1 + e)·inf_c key(i, c)(x) for every i serves; such an a exists since the costs at x are at least 1 > 0.
- *One task, computed.* For Ω a single point at which key(1, f) = 1 and key(1, g) = 3, and e = ½, the choice a_1 = f gives the cells 1 ≤ 1.5·1 and 1 ≤ 1.5·3, which hold, while a_1 = g would need 3 ≤ 1.5·1, which fails; the lemma's conclusion selects the cheaper candidate, and the reversed comparison cells would select g.
- *The feasibility lengths of (a) and (c), compared.* For #I = 1, R = 16, e = M = 1 and T = 2 ((1, 1, 1, 16) is a budget and 2 < 4), (c) asks feasibility through 16⁵·17² = 303,038,464, against 16^47 ≈ 3.9·10^56 in (a); with T = 1, which (c) admits as 1 < 2, it asks 16⁵·17 = 17,825,792. For #I = 100, R = 1600 and the same e, M and T = 2, (c) asks 1600⁵·160001^200 ≈ 7·10^1056, against 1600^47 ≈ 3.9·10^150 in (a), whose exponent does not grow with #I.

### Examples

- On the desk Ω = [1, 2]² ⊆ ℝ², with one task whose two candidates are the coordinate queries f and g and M = 2, the empty ledger deduces the bounds f(x), g(x) ∈ [1, 2] with no cell, and both choices serve: the point (1, 1) lies in every comparison cell, so the extended ledger is feasible through every n.
- In the coordinate setting with X the readers of HyperfiniteLengthCategoriesPartV, the desk of tickets of 4.16 is the desk to which Layer 4 applies the lemma, internally.

### Dependencies

2.9 needs Mathlib only. 2.10 needs 2.9. 2.11 needs 2.9, ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) and HyperfiniteLengthCategoriesPartII 4.10. 2.12 needs 1.2, 1.8, 2.9 and 2.11.

## Layer 3: Responses and the schedule

A query bundle asks for the values of finitely many queries and a near-minimal choice in each of finitely many menus. This layer defines clocks and their reaches (3.13), proves that a ledger feasible through the next reach can be extended to respond to one query bundle below N (3.13), builds trees responding at once to the query bundles below N of all lists of at most k query bundles (3.14), and fixes an explicit schedule of constants (3.15).

### 3.13 Clocks, queries and responses

Fix a desk Ω ⊆ E.

(a) A *clock* (`Clock`) is a tuple (e, M, T, N, r) with e, M real and T, N, r natural; it is *good* (`Clock.Good`) if (e, M, N, r) is a budget, r ≥ 3 and 2M < (1 + e)^T. Its *reach* (`Clock.reach`) is reach(n) = r^((9+20T)^n). Prove that for a good clock reach is monotone, r ≤ reach(n), (e, M, k, reach(n)) is a budget and (k + 1)·reach(n)^(7+20T) ≤ reach(n + 1), for every n and every k ≤ N.

(b) A *menu* is a set of queries. A *query bundle* (`QueryBundle`) is a pair (s, m) of a finite set s of queries and a finite set m of menus; it is *below* n (`QueryBundle.Below`) if #s ≤ n and #m ≤ n, and (s, m) ≤ (s′, m′) componentwise. A menu μ is *answered* in a ledger L (`Answered`) if some a ∈ μ has L ⊢_1 (a(x) ≤ (1 + e)·f(x)) for every f ∈ μ, and *broken* in L (`Broken`) if some f ∈ μ has L ⊢_1 (not 1 < f(x) < M). For ledgers Base and L, L *responds at tier n* to (s, m) over Base (`RespondsAt`) if, for some v ∈ ℝ^s, L pins s at v and every nonempty μ ∈ m is answered in L or broken in some ledger B ⊇ Base that is feasible through reach(n) and pins s at v. Prove that for a good clock responses persist for larger L, smaller tiers and smaller query bundles.

(c) *Respond.* Let the clock be good, Base ⊆ L, L feasible through reach(n + 1) and (s, m) below N. Prove that some ledger Z ⊇ L is feasible through reach(n) and responds at tier n to (s, m) over Base.

(d) *Coordinate form.* In the coordinate setting, a query bundle is a pair (s, m) of a finite s ⊆ X and a finite set m of menus, a menu being a predicate on X, and answers, breaks and responses read a(x), f(x) as x_a, x_f; L responds at tier n if, for some v ∈ ℝ^X, L pins s at v and every nonempty menu of m is answered in L or broken in some B ⊇ Base feasible through reach(n) pinning s at v. For a good clock responses persist as in (b), and if X is nonempty, Base ⊆ L, L is feasible through reach(n + 1) and (s, m) is below N, some Z ⊇ L is feasible through reach(n) and responds at tier n to (s, m) over Base.

Route. (a) The exponents (9 + 20T)^n ≥ 1 increase with n and r ≥ 1, so reach is monotone and r ≤ reach(n). With S = reach(n): k ≤ N ≤ r ≤ S and 16·k·M ≤ 16·N·M ≤ e·r ≤ e·S; k + 1 ≤ S + 1 ≤ S², as S ≥ 2, and S²·S^(7+20T) = S^(9+20T) = reach(n + 1). (b) Pins and deductions persist in larger ledgers (§2.9(b)), and a ledger feasible through reach(n) is feasible through reach(k) for k ≤ n by (a). (c) By (a), L is feasible through (#s + 1)·S^(7+20T), and §2.10 gives L′ ⊇ L feasible through S^(7+20T) pinning s at some v. Call μ bad if it is broken in some B ⊇ L′ feasible through S. For f in a nonempty μ that is not bad, adding the cell {f(x) ≤ 1}, or {f(x) ≥ M}, to L′ would break μ, so by §2.9(c) L′ ⊢_S (f(x) > 1) and L′ ⊢_S (f(x) < M), whence L′ ⊢_(2S) (f(x) ∈ [1, M]). Apply §2.12 with the tasks the nonempty menus of m that are not bad (at most N), the candidates the set of all queries, key(μ, f) = f for f ∈ μ and a fixed member of μ otherwise, R = S and the budget of (a): it gives choices a_μ, and Z = L′ with the cells cmp_e(key(μ, a_μ), key(μ, f)) adjoined is feasible through S. A task μ is answered in Z by key(μ, a_μ) ∈ μ, as key(μ, f) = f for f ∈ μ, and Z pins s at v; a bad μ is broken in some B ⊇ L′ ⊇ Base, which pins s at v. (d) is (b) and (c) for the coordinate queries; X nonempty provides the candidates of §2.12(b).

The collection's Lean development proves (a)–(d) in the coordinate setting (OAI26lib, `P/Clock.lean`: Clock, OK, span, span_mono, room, budget, split; `P/Response.lean`: Query, Below, Answer, Break, Response, Pins.lift, Response.lift, safe, respond). The general form is this roadmap's, by the same route.

*Relation.* OAI26BSD Theorem 3.26 (p. 46) optimises at most N tasks with internally finite candidate sets and all cost answers in [1, M]; OAI26TSF Theorem 7.6 (p. 130) gives the local answers only, with no optimisation. Here menus are arbitrary sets of queries, and the breaks of (b) are the counterpart of the prescription of a cost outside [1, M] in the proof of Theorem 3.26 (pp. 49–50).

*Needs:* §§1.2, 2.9, 2.10 and 2.12.

*Status:* definitions and T1.

**Checks.**

- *A good clock, computed.* (1, 1, 2, 1, 16) is good: (1, 1, 1, 16) is a budget (16·1·1 ≤ 16), 16 ≥ 3 and 2 < 2² = 4. Its reaches are 16, 16^49 and 16^2401.
- *Tiers go down, not up.* A break witnessed by B feasible through reach(n) is a break at every tier k ≤ n, as reach(k) ≤ reach(n); the converse fails, so a response at tier n is a response at all lower tiers and not necessarily at higher ones.
- *Empty menus.* An empty menu asks nothing: the response condition is on nonempty menus only, and §2.12 needs nonempty candidate sets.

### 3.14 Trees of responses

(a) Let the clock be good, L a ledger on a desk Ω, Base ⊆ L and L feasible through reach(r₀ + k) for naturals r₀ and k. Prove that there is a map F from finite lists of query bundles to ledgers (`exists_responseTree`) with L ⊆ F(l), F(l) ⊆ F(l′) whenever l is a prefix of l′, and, for every list l of length at most k, F(l) feasible through 3 and responding at tier r₀ over Base to every query bundle of l that is below N.

(b) *Coordinate form.* In the coordinate setting with X nonempty, the same holds for finite lists of query bundles (s, m) with s ⊆ X and menus predicates on X.

Route. (a) Induction on k. For k = 0, F ≡ L, feasible through reach(r₀) ≥ r ≥ 3. Step: for each query bundle q, §3.13(c) at tier r₀ + k gives Z_q ⊇ L feasible through reach(r₀ + k) and responding to q (Z_q = L if q is not below N); the induction hypothesis from Z_q gives F_q; put F(empty list) = L and F(q followed by l) = F_q(l). Responses at tier r₀ + k persist at tier r₀ (§3.13(a)–(b)). (b) is (a) through (d) of 3.13.

The collection's Lean development proves (b) (OAI26lib, `P/Tree.lean`: tree). The general form is this roadmap's, by the same route.

*Relation.* The proof of OAI26BSD Theorem 3.26 (pp. 49–50) enumerates queries and requests externally on a countable substructure; here all lists of length at most k are answered at once.

*Needs:* §3.13.

*Status:* T1.

**Checks.**

- *k = 0.* The tree is constant, F ≡ L; the only list of length 0 is empty and asks for no response, and feasibility through 3 comes from reach(r₀) ≥ r ≥ 3.

### 3.15 The schedule

For p ∈ ℝ and n ∈ ℕ, sched(p, n) is the clock (1/p², exp p, ⌈8p³⌉, n², n⁶).

(a) Prove that if p ≥ 2, n ≥ 16 and exp p ≤ n, then sched(p, n) is good.

(b) Let k ≥ 1 and H be naturals with ⌈exp(exp(exp(exp(1000k))))⌉ ≤ H; put l = log log H, u = log log l, p = max(2, exp(l/u)) and n = H^k. Prove that sched(p, n) is good and reach(2k)·n ≤ exp(exp((17/16)·l)) for its reach.

Route. (a) 0 < 1/p² ≤ 1, exp p ≥ 1, 2 ≤ n⁶, n² ≤ n⁶ and n⁶ ≥ 3; 16·n²·exp p ≤ n⁶/p² as p² ≤ n² (p + 1 ≤ exp p ≤ n), 16 ≤ n and exp p ≤ n. In logarithms, 2·exp p < (1 + 1/p²)^⌈8p³⌉ follows from log 2 + p ≤ 1 + p < 4p = 8p³·(1/(2p²)) ≤ ⌈8p³⌉·log(1 + 1/p²), since log(1 + y) ≥ 1 − 1/(1 + y) = 1/(p² + 1) ≥ 1/(2p²) at y = 1/p² (Mathlib `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`). (b) From exp⁴(1000k) ≤ H: exp(l) = log H, 1000k ≤ u, exp(u) = log l, and u ≤ l, as u + 1 ≤ log l and log l + 1 ≤ l (Mathlib `Real.add_one_le_exp`). So t = l/u ≥ 1 and 1000·k·t ≤ l, as 1000k ≤ u; p = exp t ≥ t + 1 ≥ 2; n = exp(exp l)^k ≥ exp(exp l) ≥ exp(l) + 1 ≥ l + 2 ≥ 16, as l ≥ 1000·k·t ≥ 1000; and, as t ≤ l, exp p ≤ exp(exp l) ≤ n, so (a) applies. Further 9 + 20·⌈8p³⌉ < 29 + 160p³ ≤ 256p³ ≤ p¹¹, so F = (9 + 20·⌈8p³⌉)^(2k) ≤ exp(22kt), and reach(2k)·n = n^(6F+1) = exp(k·exp(l)·(6F + 1)), with (6F + 1)·k ≤ 7k·exp(22kt) ≤ exp(22kt + 7k) ≤ exp(l/16), because 16·(22kt + 7k) ≤ 464kt ≤ l. Hence reach(2k)·n ≤ exp(exp(l)·exp(l/16)) = exp(exp((17/16)·l)).

The collection's Lean development proves (a)–(b) (OAI26lib, `P/Schedule.lean`: schedule, days, schedule_ok, scheduled).

*Needs:* §3.13; Mathlib `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Nat.ceil`.

*Status:* T1.

**Checks.**

- *The least schedule.* sched(2, 16) = (1/4, e², 64, 256, 16⁶) is good: exp 2 ≈ 7.389 ≤ 16, 16·256·7.389 ≈ 30265 ≤ 16⁶/4 ≈ 4.19·10⁶, and 2e² ≈ 14.78 < 1.25^64 ≈ 1.6·10⁶.

### Examples

- For the good clock (1, 1, 2, 1, 16) of the Check of 3.13, a ledger feasible through reach(1) = 16^49 extends, by §3.13(c), to a ledger feasible through 16 that responds at tier 0 to any one query bundle with at most one query and one menu.
- In Layer 4, sched(precision, size) is the internal clock of the collection, and 3.14 is transferred with k = capacity.

### Dependencies

3.13 needs 1.2, 2.9, 2.10 and 2.12. 3.14 needs 3.13. 3.15 needs 3.13 and Mathlib.

## Layer 4: Readiness of the selection oracle

This layer passes to the bounded universe of HyperfiniteLengthCategories. Tickets and their worlds form a coordinate desk whose points are forms (4.16); the collection's samples carry a queue of scrolls that eventually lists every internal letter (4.17); letters code reader queries, and the reach of the schedule fits the collection's parameters, reach(2·capacity)·size ≤ width (4.18). A trail of internal ledgers along the plane stages responds to every reader query below size (4.19), its residual values form an observer with fullness True (4.20), and that observer satisfies the specification (4.21).

### 4.16 Tickets as a desk

Worlds, readers, forms and supported forms are those of HyperfiniteLengthCategoriesPartV §1.1(a). Here X is the set of readers, in the coordinate setting.

(a) The bounded readers (|f(w)| ≤ b for all worlds w, for some real b) form a linear subspace. Fix a linear map clamp from readers to bounded readers that fixes every bounded reader, and for every reader f a real b_f ≥ 0 with |clamp(f)(w)| ≤ b_f for every world w. For p ∈ ℝ, run_p(w) ∈ ℝ^X is f ↦ p − clamp(f)(w), and desk_p is the box of the points x with |x_f − p| ≤ b_f for every f. Prove that desk_p is compact and convex and contains every run_p(w). Every statement below holds for each choice of clamp and of the bounds.

(b) For a set A of worlds, cell_p(A) is the closed convex hull of run_p(A). Prove that for x ∈ cell_p(A), σ(f) = p − x_f is a form supported on A.

(c) For a real W and a world t, holds(t) = cell_p({w : #w ≤ W, t ⊆ w}); the *holding ledger* hold(p, W, N) is the ledger of the cells holds(t) with #t ≤ N. Prove that if hold(p, W, N) ⊆ L and #t ≤ N, then L ⊢_1 (f ↦ p − x_f is a form supported on {w : #w ≤ W, t ⊆ w}); and that if n·N ≤ W, the holding ledger on desk_p is feasible through n.

Route. (a) Sums and multiples of bounded readers are bounded. A linear left inverse of the inclusion exists (Mathlib `LinearMap.exists_leftInverse_of_injective`), and composing with the inclusion gives clamp. desk_p is a product of compact intervals (Mathlib `isCompact_Icc` in ℝ^X, Tychonoff), convex, and contains run_p(w) as |clamp(f)(w)| ≤ b_f. (b) The maps x ↦ x_(f+g) − x_f − x_g, x ↦ x_(c·f) − c·x_f and, for a constant reader c, bounded so that clamp c = c, x ↦ x_c are continuous and affine on ℝ^X; on run_p(A) they take the values −p, p − c·p and p − c, so they take them on the closed convex hull (Mathlib `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`). Hence σ is linear with σ(constant c) = c. For f bounded and ≥ 0 on A, clamp f = f, so run_p(w)_f ≤ p on A, hence x_f ≤ p and σ(f) ≥ 0. (c) The first claim is §2.9(b) with (b). For at most n cells holds(t_j), the union z of the t_j has #z ≤ n·N ≤ W, and run_p(z) lies in desk_p and in every holds(t_j).

The collection's Lean development proves (a)–(c) (OAI26lib, `P/Tickets.lean`: bounded, clamp, clamp_bounded, clamp_eq, run, desk, mem_domain, filterCell, realizes, holds, base, honored, feasible), with clamp and the bounds fixed by choice.

*Relation.* desk_p is the desk of OAI26TSF Definition 7.5 (p. 130) for the queries of the oracle: the points are residual values p − σ(f), and the constraints are the cells of 4.16(c).

*Needs:* §2.9; HyperfiniteLengthCategoriesPartV 1.1; Mathlib `LinearMap.exists_leftInverse_of_injective`, `isCompact_Icc`, `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`.

*Status:* definitions and T1.

**Checks.**

- *The form of a world is clamped evaluation.* For x = run_p(w), the form of (b) is f ↦ clamp(f)(w): evaluation at w on bounded readers, and in general not on unbounded ones, since clamp(f) is bounded. It is supported on {w}, like evaluation at w in the Check of HyperfiniteLengthCategoriesPartV §1.1.
- *Too few tickets.* For W < N, a cell holds(t) with #t = N > W is empty, so hold(p, W, N) is not feasible through 1; the hypothesis n·N ≤ W at n = 1 excludes this.

### 4.17 The shelf queue

For a plane sample h (HyperfiniteLengthCategories §1.1(a)), scrolls(h) is its flattened tape with every scroll cut to its first max(idx h, horizonCount(idx h)) letters. *capacity* ∈ ℕˢ is the element represented at a first stage by (h, z) ↦ budget(h). For a plane stage j, the *bare stage* of j is the stage with horizon j, z = 0, exponent 0 and any coordinate, a stage by HyperfiniteLengthCategories §1.3(b), as z = 0 < rootCount^0 = 1 and the trim does not involve the coordinate; queue(j) is the internal list of scrolls represented at the bare stage of j by (h, z) ↦ scrolls(h).

(a) Prove that std(n) ≤ capacity for every n ∈ ℕ, and ★(f(capacity)) ≤ idx for every f : ℕ → ℕ.

(b) Prove that for every plane stage j, queue(j) has length at most capacity and scrolls of length at most horizonN; and that if i ≤ j, queue(i) is a prefix of queue(j).

(c) Prove that every internal letter lies in the flattening of queue(j) for some plane stage j.

(d) *Two-stage transfer.* Let x ∈ αˢ and y ∈ βˢ be represented at stages i and j by families a and b (HyperfiniteLengthCategories §2.4(d)), and let p be a relation between α and β. Prove that ★(p(x, y)) holds if and only if p(a(trim_i(w)), b(trim_j(w))) holds for most index points w.

Route. (d) Transfer (HyperfiniteLengthCategories §2.5) at a common upper bound of i and j (HyperfiniteLengthCategories §1.3(e)), where the reindexed families represent x and y (HyperfiniteLengthCategories §2.4(d)) and the reindexings agree with trim_i and trim_j at most index points. Each claim of (a)–(c) is (d) applied to a property of plane-most samples (HyperfiniteLengthCategories §1.1(c)), which holds of the head of most index points (HyperfiniteLengthCategories §1.3(a)). (a) budget ≥ n and idx ≥ f(budget) for plane-most samples. (b) The flattened tape has at most budget scrolls (HyperfiniteLengthCategories §1.1(c)), and the flattened tape of a trim is a prefix of it (HyperfiniteLengthCategories §1.1(a)); a cut scroll has length at most max(idx, horizonCount(idx)), which represents horizonN (HyperfiniteLengthCategories §3.8(a)); for i ≤ j, trim_i(trim_j(h)) = trim_i(h) for plane-most h (HyperfiniteLengthCategories §1.1(a), (d)). (c) Represent the letter at a stage j by a family a (HyperfiniteLengthCategories §2.4(d)), and let ask(h) be the scroll (a(h, z))_(z < max(idx h, horizonCount(idx h))). Capture (HyperfiniteLengthCategories §1.1(c)) for the horizon s_j of j and ask puts ask(trim_(s_j)(h)) into the flattened tape of trim_(s_j+1)(h). Since z_j(w) < max(idx, horizonCount(idx)) at most index points (HyperfiniteLengthCategories §1.3(d)) and trims keep idx, the representative is a letter of that scroll, which the cut keeps whole. So the plane stage s_j + 1 serves.

The collection's Lean development proves (a)–(d) (OAI26lib, `NS/ShelfQueue.lean`: test₂, repr_idx, scrolls, queue, capacity, repr_queue, repr_capacity, capacity_large, capacity_small, queue_short, queue_bound, queue_mono, queue_hits).

*Relation.* The shelf queue is the collection's own device. Through capture it replaces the countable saturation used by the manuscripts, which obtain local answers in a further elementary extension by compactness for the elementary diagram, downward Löwenheim–Skolem, Helly's theorem and a nonprincipal ultrapower (OAI26BSD, proof of Theorem 3.26, pp. 49–50; OAI26TSF, proof of Theorem 7.6, pp. 130–131). No step of this layer uses countable saturation, whether that of NonstandardExtensionsAndTransfer §4.7(a) or that of HyperfiniteLengthCategories §4.13(e).

*Needs:* HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 1.3, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8.

*Status:* definitions and T1.

**Checks.**

- *The least plane stage.* At the plane stage 0 every sample is trimmed to the empty tape, so queue(0) is the empty list, and (b) at i = 0 says that the empty list is a prefix of every queue(j).
- *Capacity is infinite and small.* By (a) with f = id, capacity ≤ idx, and by (a) with the constants, capacity exceeds every std(n): it is an infinite hypernatural below idx.

### 4.18 The size bound and the coding of reader queries

(a) size = horizonN^capacity ∈ ℕˢ and dial = ★(sched(precision, size)), an internal clock, with precision as in HyperfiniteLengthCategoriesPartV §1.1(c). Prove that every fitting internal finite set s (HyperfiniteLengthCategoriesPartV §1.1(b)) has ★(#s ≤ size); that horizonN ≤ size; that ★(dial is good); and that ★(reach(2·capacity)·size ≤ width) for the reach of dial.

(b) A *reader query* is a query bundle of the coordinate form of 3.13 with X the set of readers. Prove that some map decode from letters to reader queries is onto. For a scroll l and n ∈ ℕ, bundle_n(l) is the componentwise union of the reader queries decode(a), a ∈ l, that are below n. Prove that if a ∈ l and decode(a) is below n, then decode(a) ≤ bundle_n(l), and that if l has length at most n, bundle_n(l) is below n².

Route. (a) A fitting s has #s ≤ H^k for a standard k (HyperfiniteLengthCategoriesPartV §1.1(b), HyperfiniteLengthCategoriesPartII §1.1(a), with H > 2 by HyperfiniteLengthCategoriesPartII §1.2(a)); k ≤ capacity and horizonN > 1 (§4.17(a), HyperfiniteLengthCategories §4.13(b)) give ★(#s ≤ horizonN^capacity) by transfer, and horizonN ≤ size as capacity ≥ 1. The last two claims are the transfer of §3.15(b) at k = capacity and H = horizonN. Its hypotheses are capacity ≥ 1 and ★(⌈exp⁴(1000·capacity)⌉ ≤ horizonN), from §4.17(a) with f(k) = ⌈exp⁴(1000k)⌉ and idx ≤ horizonN (HyperfiniteLengthCategories §3.8(a)); its l, p and bound are those of precision and width (HyperfiniteLengthCategoriesPartV §1.1(c)). (b) By GlobalAndLocalRegisters §1.1(a)–(b): tickets have level 32, a ticket being an element of Alphabet_32, and so have worlds, finite sets injecting into multisets; ℝ has level 32; readers have level 33, finite sets of readers level 33 and hence 34, menus (sets of readers) and finite sets of them level 34, so reader queries have level 34. An injection g of reader queries into Alphabet_34 gives the injection q ↦ (34, g(q)) into letters, and its left inverse is onto, reader queries forming a nonempty set. A bundle joins at most #l ≤ n reader queries, each with at most n readers and n menus.

The collection's Lean development proves (a)–(b), with decode fixed by choice (OAI26lib, `P/Params.lean`: size, dial, size_bound, horizon, window; `P/Scroll.lean`: Request, exists_decode, decode, decode_onto, smallMail, bundle, bundle_contains, bundle_below).

*Relation.* OAI26BSD Theorem 3.26 (p. 46) assumes feasibility through an infinite S, log N ≤ (log S)^a and log M and 1/ε subpower at log S, and (3.9) takes 1/ε = log M = e_(.9); here the holding ledger of tickets is feasible through reach(2·capacity) because reach(2·capacity)·size ≤ width, with M = ceiling, ε = precision^(−2) and N = size².

*Needs:* §§3.13, 3.15 and 4.17; HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.7, HyperfiniteLengthCategories 3.8 and HyperfiniteLengthCategories 4.13; HyperfiniteLengthCategoriesPartII 1.1 and HyperfiniteLengthCategoriesPartII 1.2; HyperfiniteLengthCategoriesPartV 1.1; GlobalAndLocalRegisters §1.1.

*Status:* T1.

**Checks.**

- *The levels, computed.* Tickets 32, worlds 32, ℝ 32 (it has every level ≥ 1), readers 33 (maps from worlds to ℝ), menus 34 (sets of readers), reader queries 34. A menu is any set of readers, not a finite one, which is why reader queries sit at level 34 and not 33.
- *Bundles of the empty scroll.* bundle_n(empty scroll) is (∅, ∅), below every n.

### 4.19 Trails

Fix a parameter triple (ν, ρ, γ) (HyperfiniteLengthCategoriesPartV §1.1(c)). An *admissible clock* for it is an internal clock c = (ρ^(−2), γ, T, N, r) with T, N, r ∈ ℕˢ, ★(c is good), size² ≤ N and ★(reach_c(2·capacity)·size ≤ ν). Internal ledgers on readers are elements of (ledgers on readers)ˢ; inclusion, the desk ★(desk_ρ), feasibility, ⊢_1 and responses are taken internally (★) with the clock c. Put origin = ★(hold(ρ, ν, size)) and reachˢ(n) = ★(reach_c(n)) for n ∈ ℕˢ. A *trail* of reserve r ∈ ℕˢ is a map j ↦ stage(j) from plane stages to internal ledgers with stage(i) ⊆ stage(j) for i ≤ j, origin ⊆ stage(j), stage(j) feasible through 3, and, for every internal reader query q below size, some j with stage(j) responding at tier r to q over origin.

(a) Prove that if an internal ledger A contains origin and is feasible through reachˢ(r + capacity), some trail of reserve r has A ⊆ stage(0), 0 the least plane stage.

(b) Prove that some trail of reserve capacity exists.

(c) *The collection's case.* Prove that dial is an admissible clock for the collection's triple (width, precision, ceiling). With origin = ★(hold(precision, width, size)) and reachˢ = ★(reach of dial), (a) and (b) hold: every internal ledger containing origin and feasible through reachˢ(r + capacity) starts a trail of reserve r, and some trail of reserve capacity exists.

Route. (a) Transfer §3.14(b) with X the readers, Base = origin, L = A, r₀ = r and k = capacity, the clock c being good: it gives an internal map F on internal lists of reader queries. Put stage(j) = F(the list of bundle_size(l) over the scrolls l of queue(j)). The list has length at most capacity (§4.17(b)), so stage(j) is feasible through 3; prefixes give monotonicity (§4.17(b)); origin ⊆ A ⊆ F(l). For q below size, q = decode(a) for an internal letter a (§4.18(b) transferred); a lies in a scroll l of queue(j) (§4.17(c)) of length at most horizonN ≤ size (§§4.17(b), 4.18(a)), so bundle_size(l), below size² ≤ N, is on the list and answered, and q ≤ bundle_size(l) (§4.18(b)); responses persist for smaller query bundles (§3.13(b)). (b) (a) with A = origin, which is feasible through reachˢ(2·capacity) by the transfer of §4.16(c) with n = reach_c(2·capacity), N = size and W = ν, as reach_c(2·capacity)·size ≤ ν. (c) dial = ★(sched(precision, size)) has e = precision^(−2), M = exp(precision) = ceiling (HyperfiniteLengthCategoriesPartV §1.1(c)) and N = size², and §4.18(a) gives ★(dial is good) and ★(reach(2·capacity)·size ≤ width).

The collection's Lean development proves (c) (OAI26lib, `P/Trail.lean`: Book, incl, origin, desk, viable, cost, response, Trail, messages, trail, first). The forms (a)–(b) at an admissible clock are this roadmap's, by the same route.

*Relation.* The trail replaces the manuscripts' external enumeration of a countable substructure (OAI26BSD, proof of Theorem 3.26, pp. 49–50).

*Needs:* §§2.9, 3.13, 3.14, 4.16, 4.17 and 4.18; HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartV 1.1.

*Status:* definitions and T1.

**Checks.**

- *The reserve is a tier.* A trail of reserve r responds at tier r; a trail of reserve capacity is what 4.21 needs, since a break must be witnessed by a ledger feasible through reachˢ(capacity), from which (a) with r = 0 starts a second trail.
- *Admissibility pins the constants.* An internal clock with M ≠ γ would read breaks as leaving another interval than the window, and one with e ≠ ρ^(−2) would compare with another factor than that of Wins; admissibility asks c = (ρ^(−2), γ, …) exactly.

### 4.20 The observer of a trail

Keep (ν, ρ, γ) and the admissible clock c of 4.19, and let t be a trail of reserve r. An *event* is an internal predicate on internal points Read →ᵢ ℝˢ; t *knows* an event P if stage(j) ⊢_1 P internally for some plane stage j.

(a) Prove that for fitting internal finite sets s of readers and m of menus some stage responds at tier r to (s, m); that for fitting s, t knows the pin x_f = v_f (f ∈ s) for some v; and that if t knows events P, Q and R, some internal point satisfies all three. Prove that for every f ∈ Read some a ∈ ℝˢ has t knowing x_f = a; residual(f) denotes one such a, fixed by choice, and residual(f) = v_f whenever t knows the pin of s at v and f ∈ s.

(b) Prove that eval(f) = ρ − residual(f) is an observer with fullness True at (ν, ρ, γ) (HyperfiniteLengthCategoriesPartV §1.2(a)).

(c) *The collection's case.* For a trail t of 4.19(c), (a) holds, and eval(f) = precision − residual(f) is an observer with fullness True at the collection's triple.

Route. (a) The response: the hitting clause of 4.19 with §4.18(a), fitting sets having at most size elements. The pin: the response to (s, ∅), the empty set of menus being fitting (HyperfiniteLengthCategoriesPartV §1.1(d)). Three known events: a common upper bound of their plane stages (HyperfiniteLengthCategories §1.1(d)), monotonicity, feasibility through 3 and §2.9(b), transferred. The residual: the pin of {f}, fitting by HyperfiniteLengthCategoriesPartV §1.1(d); the last claim by a common point of the two known events. (b) Let s be a fitting set of readers and w a fitting world. t knows the pin of s at some v, and t knows that f ↦ ρ − x_f is a form supported on {u : #u ≤ ν, w ⊆ u}, since origin ⊆ stage(0) and #w ≤ size (§§4.16(c) and 4.18(a), transferred). A common point x of the two events gives an internal form σ, supported on those worlds and hence on all worlds (HyperfiniteLengthCategoriesPartV §1.1(a)), with σ(f) = ρ − x_f = ρ − v_f = eval(f) for f ∈ s. (c) (a)–(b) at dial, admissible by §4.19(c).

The collection's Lean development proves (c) (OAI26lib, `P/Observe.lean`: Vector, Event, ded, pin, Knows, query, pinned, learns, consistent3, consistent, atCost, atExists, residual, exactCost, at_pin, observer). The forms (a)–(b) at an admissible clock are this roadmap's, by the same route.

*Needs:* §§2.9, 4.16, 4.18 and 4.19; HyperfiniteLengthCategories 1.1 and HyperfiniteLengthCategories 2.5; HyperfiniteLengthCategoriesPartV 1.1 and HyperfiniteLengthCategoriesPartV 1.2.

*Status:* T1.

**Checks.**

- *Residuals are consistent with pins.* If t knows the pins of s at v and of s′ at v′, then v_f = v′_f for f ∈ s ∩ s′: a common point of the two known events gives both values.
- *Fullness True needs the holding ledger.* With the empty ledger in place of origin, both in the clause origin ⊆ stage(j) and as the ledger over which responses are taken, the internal ledgers whose one cell is the point run_ρ(w₀) of one internal world w₀ would qualify: such a ledger pins every internal finite set of readers at the values of that point and is itself feasible through every n, so a nonempty menu with a member f whose coordinate x_f there lies outside (1, γ) is broken in it, and any other nonempty menu is answered in it, its coordinates there being at least 1 > 0. Their residual observer would be f ↦ clamp(f)(w₀), evaluation at w₀ on bounded readers; by the Check of HyperfiniteLengthCategoriesPartV §1.2 such an evaluation is an observer with fullness False only. Dropping the clause origin ⊆ stage(j) alone does not admit these ledgers: for an internal ticket a ∉ w₀ and the bounded reader f equal to ρ + 5 at w₀ and to 0 at every other world, the reader query with no readers and the one menu {f} gets no response, since {f} is not answered (x_f = −5 at the point, and −5 > −5·(1 + ρ^(−2))), and it is broken in no ledger containing origin and feasible through 2, as x_f = ρ on the cell holds({a}) of origin and ρ ∈ (1, γ), the triple having ρ ≥ 2 and γ ≥ 2ρ. The holding ledger forces support on the worlds of at most ν tickets containing each fitting world.

### 4.21 Readiness of the selection oracle

(a) *At an admissible clock.* Let (ν, ρ, γ) be a parameter triple with an admissible clock. Prove that some observer ω with fullness True at (ν, ρ, γ) satisfies the specification (HyperfiniteLengthCategoriesPartV §1.2(c)), so that the proposition ready (HyperfiniteLengthCategoriesPartV §1.2(d)) holds at (ν, ρ, γ).

(b) *The headline: the oracle is ready.* At the collection's triple (width, precision, ceiling), prove that some observer ω with fullness True satisfies the specification: for every fitting internal finite set s of menus such that, for some fitting internal finite set s′ of readers, every observer u with fullness True and u.eval(f) = ω.eval(f) for all f ∈ s′ has every m ∈ s nonempty and every member f of every m ∈ s with u.eval(f) in the window, that is 1 < precision − u.eval(f) < ceiling, there is an internal map p from menus to readers with p(m) ∈ m and precision − ω.eval(p(m)) ≤ (1 + 1/precision²)·(precision − ω.eval(f)) for every m ∈ s and every f ∈ m. So the proposition ready of HyperfiniteLengthCategoriesPartV §1.2(d) holds. The statement has no hypothesis and no class argument.

Route. (a) Let ω be the observer of a trail t of reserve capacity (§§4.19(b), 4.20(b)). Given s and s′, some stage(i) responds at tier capacity to (s′, s) (§4.20(a)): t knows the pin of s′ at some v, and each m ∈ s, nonempty by the hypothesis at u = ω, is answered in stage(i) or broken in some B ⊇ origin feasible through reachˢ(capacity) pinning s′ at v. A break is impossible: the trail t′ of reserve 0 from B (§4.19(a), with reachˢ(0 + capacity)) has an observer u with u.eval(f) = ρ − v_f = ω.eval(f) on s′ (§4.20(a)), and t′ knows ¬(1 < x_f < γ) for some f ∈ m, the M of c being γ; at a common point with the known event x_f = ρ − u.eval(f) (§4.20(a)), u.eval(f) does not lie in the window, against the hypothesis at u. So every m ∈ s is answered. Transfer of choice makes the answers an internal p; t knows x_(p(m)) ≤ (1 + ρ^(−2))·x_f, and a common point with the residuals (§4.20(a)) gives residual(p(m)) ≤ (1 + ρ^(−2))·residual(f), with residual = ρ − ω.eval: this is Wins(ω.eval(p(m)), ω.eval(f)). (b) (a) at the collection's triple with the admissible clock dial (§4.19(c)); its window is 1 < precision − x < ceiling and its Wins has the factor 1 + precision^(−2) (HyperfiniteLengthCategoriesPartV §1.1(c)).

The collection's Lean development proves (b) (OAI26lib, `P/Ready.lean`: lost, won, Trail.loses, Trail.wins, Won, Escape, reply, witness, Trail.spec, and the headline ready in the namespace of the collection's oracle). The form (a) at an admissible clock is this roadmap's, by the same route.

*Relation.* OAI26BSD Theorem 3.26 (p. 46) and OAI26TSF Theorem 7.6 (p. 130) state simultaneous selection in another form: answers local through N, in a further elementary extension whose expansion by the answer graph is countably saturated, with the optimisation of at most N tasks in OAI26BSD and without it in OAI26TSF. Here one observer in the collection's universe comes from the transfer of the finite tree of 3.14 to the internal depth capacity, run along the shelf queue (4.17–4.19), and its specification is the optimisation of fitting sets of menus whose members lie in the window at every observer near ω.

*Needs:* §§3.13, 4.19 and 4.20; HyperfiniteLengthCategories 2.5 and HyperfiniteLengthCategories 3.6; HyperfiniteLengthCategoriesPartV 1.1 and HyperfiniteLengthCategoriesPartV 1.2.

*Status:* T1.

**Checks.**

- *The hypothesis is about every near observer.* The specification asks the window at every observer u near ω, not at ω alone; the route uses it at the observer u of a second trail, which agrees with ω on s′ and may differ elsewhere. A hypothesis at ω alone would not exclude the breaks.
- *The direction of the answer.* With precision = 10 and two members with ω.eval values 8 and 5 (residuals 2 and 5, both in the window), the answer is the member with value 8: 2 ≤ 1.01·5 holds, while the member with value 5 would need 5 ≤ 1.01·2. The selector picks the nearly largest evaluation, the nearly smallest residual.

### Examples

- The master oracle of HyperfiniteLengthCategoriesPartV §1.3(d) has fullness ready; by 4.21(b) ready holds, so the master oracle is an observer with fullness True at the collection's triple.
- For a parameter triple (ν, precision, ceiling) with ν ≥ width, dial is still an admissible clock, so ready holds there by 4.21(a).

### Dependencies

4.16 needs 2.9, HyperfiniteLengthCategoriesPartV 1.1 and Mathlib. 4.17 needs HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 1.3, HyperfiniteLengthCategories 2.4, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 3.7 and HyperfiniteLengthCategories 3.8. 4.18 needs 3.13, 3.15, 4.17, HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.7, HyperfiniteLengthCategories 3.8, HyperfiniteLengthCategories 4.13, HyperfiniteLengthCategoriesPartII 1.1, HyperfiniteLengthCategoriesPartII 1.2, HyperfiniteLengthCategoriesPartV 1.1 and GlobalAndLocalRegisters §1.1. 4.19 needs 2.9, 3.13, 3.14, 4.16, 4.17, 4.18, HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6 and HyperfiniteLengthCategoriesPartV 1.1. 4.20 needs 2.9, 4.16, 4.18, 4.19, HyperfiniteLengthCategories 1.1, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategoriesPartV 1.1 and HyperfiniteLengthCategoriesPartV 1.2. 4.21 needs 3.13, 4.19, 4.20, HyperfiniteLengthCategories 2.5, HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategoriesPartV 1.1 and HyperfiniteLengthCategoriesPartV 1.2.

## Downstream consumers

The roadmaps below cite this one by the short form §n(x) of the Conventions.

- InterpolationAtRetainedPlaces, Parts I–V, cite §21 (4.21): readiness is one input of the delivery theorem of its Part III, and the other parts name it in their scope.
- RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares cite §21 (4.21), through the delivery theorem and in the steps of their headline terms.
- VerticalFluxReductionPartII cites §17 and §17(d) (4.17): an internal list of length at most capacity contains ★x for every x of a type injecting into letters, by capture and the two-stage transfer.

Through these, the three arithmetic results named in the overview use 4.21.

## Scope and ownership

This roadmap owns the challenge game: budgets, games, cost tables, incurred and rival costs, claims, Q and its identities (1.2), the product law of a finite family of finite-support probabilities with its resampling identity and thinning by Carathéodory's theorem (1.1), the reference and presented flows and the bill (1.3), certificates and the predicate "can" (1.4), lines of slopes, panels, installation and diagonal tested panels (1.5), energy and exposure (1.6), presentation (1.7), and the rounds with the sparse and the elementary obstructions (1.8). It owns desks, cells, ledgers, deduction with n cells and feasibility through n on a compact convex set in a real vector space with a topology (2.9), pins (2.10), separation of a ledger's deductions (2.11) and the selection lemma (2.12); clocks, reaches, query bundles, menus, answers, breaks and responses (3.13), trees of responses (3.14) and the schedule (3.15); and, in the collection's universe, the desk of tickets with its holding ledgers (4.16), the shelf queue with capacity and the two-stage transfer (4.17), size, dial and the coding of reader queries (4.18), admissible clocks and trails (4.19), the observer of a trail (4.20) and the proof that the oracle is ready (4.21).

Stated by other roadmaps and cited, not restated:

- finite-support measures and probabilities, with bind, images, densities, uniform probabilities, the binary product, the exchange of integrations and the Cauchy–Schwarz inequality, and their reading as nonnegative finitely supported weights, are HyperfiniteLengthCategoriesPartII §§4.10(a) and 4.10(e); the comparison relations and the horizon H are its §§1.1(a) and 1.2(a); the product of a finite family is stated here, in §1.1(c), because the resampling identity is about it;
- the strict separation of a compact convex set from the closed negative orthant by a probability vector is the second statement of ConvexAnalysisAndDuality §1.5; 2.11 applies it;
- the bounded universe of a stage system, transfer, internal types and maps, hyper arithmetic, the collection's samples, stages, idx and horizonN are HyperfiniteLengthCategories §§1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 and 4.13(b); 4.17 builds the shelf queue from them;
- tickets, worlds, readers, forms, menus, fitting sets, the window, Wins and the collection's parameter triple are HyperfiniteLengthCategoriesPartV §1.1, and observers, nearness, the specification and the proposition ready are its §1.2; that roadmap defines ready and leaves its proof to this one, and 4.21 proves it;
- levels of cardinality and their rules are GlobalAndLocalRegisters §1.1, used in 4.18(b).

Compared, not used in any route: the Richter–Tchakaloff theorem of MultivariateMomentProblemsAndPositivstellensatze §5.1 (in 1.1); the sampling theorem of ApproximateNashEquilibria §3.1 (in 1.8); countable saturation, NonstandardExtensionsAndTransfer §4.7(a) and HyperfiniteLengthCategories §4.13(e) (in 4.17); Gordan's alternative for finite families, Tau Ceti's `TauCeti.exists_forall_dual_pos_iff` (in 2.11); and the manuscripts OAI26BSD and OAI26TSF, whose route through countable saturation, compactness for the elementary diagram, downward Löwenheim–Skolem and ultrapowers this roadmap does not treat. The selection lemma of 2.12 is a different theorem from the first selection lemma of HellyTypeTheoremsAndPiercing §3.1, the covering number theorem (BK22, §7.4, Theorem 7.1, p. 32): for n ≥ d + 1 points of ℝ^d, some point lies in at least (d + 1)^(−d)·C(n, d + 1) of the simplices they span; this roadmap does not treat it.

Already in the library and cited, not restated: Mathlib's Carathéodory theorem with the cardinality bound for affinely independent families, Helly's theorem for compact convex families in finite dimension, compactness of closed subsets, images and boxes (Tychonoff), closed convex hulls, linear left inverses over a field, sums over products of finite sets, the residue rings ℤ/mℤ, and the inequalities x + 1 ≤ exp x, 1 − 1/x ≤ log x and log x ≤ x − 1.

The two-stage transfer of §4.17(d) is stated in the collection's universe, where its consumers use it; its route uses only the directedness of the stage system, and its form for every directed stage system belongs with the transfer calculus of HyperfiniteLengthCategories §2.5.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Analysis/Convex/Caratheodory.lean`: `eq_pos_convex_span_of_mem_convexHull` (a point of the convex hull of s is a positive convex combination of an affinely independent finite family in s), for §1.1(b).
- `Mathlib/LinearAlgebra/AffineSpace/FiniteDimensional.lean`: `AffineIndependent.card_le_finrank_succ` (an affinely independent family in a space of finite dimension d has at most d + 1 members), for §1.1(b).
- `Mathlib/Algebra/BigOperators/Ring/Finset.lean`: `Finset.prod_univ_sum` (a product over a finite type of sums is the sum over `Fintype.piFinset` of products), for §1.1(c); `Mathlib/Data/Fintype/Pi.lean`: `Fintype.piFinset`; `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`: `Equiv.sum_comp` (reindexing a sum over a finite type by an equivalence, the additive form of `Equiv.prod_comp`), for §1.1(a).
- `Mathlib/Data/ZMod/Defs.lean`: `ZMod`, the torus of §1.5(a).
- `Mathlib/Topology/Compactness/Compact.lean`: `IsCompact.inter_right` (a compact set meets a closed set in a compact set) and `IsCompact.image` (continuous images of compact sets are compact), for §§2.9(a) and 2.10; `Mathlib/Topology/Order/Compact.lean`: `isCompact_Icc`, with the instance making closed boxes of ℝ^X compact, for §4.16(a).
- `Mathlib/Topology/Algebra/ContinuousAffineMap.lean`: `ContinuousAffineMap`, the queries of Layers 2 and 3.
- `Mathlib/Data/Finsupp/Defs.lean`: `Finsupp`, whose nonnegative elements carry the finite-support measures of the Lean statement of §1.8(c), as the Conventions say.
- `Mathlib/Analysis/Convex/Radon.lean`: `Convex.helly_theorem_compact'` (in a Hausdorff real space of finite dimension d, a family of compact convex sets any at most d + 1 of which meet has a common point), for §2.10.
- `Mathlib/Analysis/Convex/Topology.lean`: `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`, for §4.16(b).
- `Mathlib/LinearAlgebra/Basis/VectorSpace.lean`: `LinearMap.exists_leftInverse_of_injective` (an injective linear map between vector spaces has a linear left inverse), for §4.16(a).
- `Mathlib/Analysis/Complex/Exponential.lean`: `Real.add_one_le_exp`; `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.one_sub_inv_le_log_of_pos` (1 − 1/x ≤ log x for x > 0) and `Real.log_le_sub_one_of_pos` (log x ≤ x − 1 for x > 0); `Mathlib/Algebra/Order/Floor/Defs.lean`: `Nat.ceil`; for §3.15.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §1.5, *Alternatives for convex sets*, its second statement: for a finite nonempty type ι and a compact convex set K ⊆ ℝ^ι containing no point all of whose coordinates are ≤ 0, some probability vector p (p_i ≥ 0, Σ_i p_i = 1) has Σ_i p_i·x_i > 0 for every x ∈ K. Used in 2.11 for K the image of a locus.

### From TauCetiRoadmap.HyperfiniteLengthCategories

- §1.1: alphabets Alphabet_n, letters and scrolls (§1.1(a)), plane samples with budget, idx and tape, plane stages and trims with the prefix property (§1.1(a)), the properties of plane-most samples and capture (§1.1(c)), and the preorder on plane stages with common upper bounds (§1.1(d)); for 4.17, 4.18 and 4.20.
- §1.3: the world ultrafilter and its relation to plane-most samples (§1.3(a)), stages with horizon, z, coordinate and exponent with their trims (§1.3(b)), horizonCount and rootCount (§1.3(c)), the bound on z_j (§1.3(d)) and common upper bounds of stages (§1.3(e)); for 4.17.
- §§2.4 and 2.5: internal types, representation at a stage and its reindexing (§2.4(d)), transfer and the quotation ★; for Layer 4.
- §§3.6 and 3.7: internal maps, predicates and finite sets, internal cardinality, idx (§3.6(e)), and hyper arithmetic with exp, log and ceilings on ℝˢ (§3.7(c)); for Layer 4.
- §3.8(a): horizonN; §4.13(b): std(n) ≤ idx and std(n) < horizonN for every n; for 4.17 and 4.18.

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartII

- §4.10(a): finite-support measures and probabilities on a type, with weights, support, mass, Dirac laws, bind, images, densities, uniform probabilities, the exchange of two integrations and the Cauchy–Schwarz inequality E(fg)² ≤ E(f²)·E(g²); §4.10(e): their reading as nonnegative finitely supported weights; for Layer 1 and 2.11.
- §1.1(a): the relation ≼_g; §1.2(a): H > 0 and 1 ≺ H; for 4.18(a).

### From TauCetiRoadmap.HyperfiniteLengthCategoriesPartV

- §1.1: tickets, worlds, readers, forms and support on a property of worlds with its monotonicity (§1.1(a)); internal readers Read, menus, fitting internal finite sets (§1.1(b)); the collection's triple (width, precision, ceiling), the window and Wins (§1.1(c)); the closure of fitting sets (§1.1(d)); for Layer 4.
- §1.2: observers with a fullness (§1.2(a)), nearness (§1.2(b)), the specification (§1.2(c)) and the proposition ready (§1.2(d)); for 4.20 and 4.21.

### From TauCetiRoadmap.GlobalAndLocalRegisters

- §1.1(a)–(b): a type has level n of cardinality if its cardinality is at most that of Alphabet_n; the rules for larger levels, ℝ, injections, products, multisets, sets and maps; for 4.18(b).

## References

- [OAI26BSD] OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint (OpenAI Math Release, edition of December 19, 2026), in the authors' repository openai/math at commit 25d68c0 (Apache License 2.0), machine-written and not refereed: §3.3.2 (p. 45), Definition 3.25, Theorem 3.26 with (3.9) and Lemma 3.27 (p. 46), the proof of Lemma 3.27 (pp. 47–49) and the proof of Theorem 3.26 (pp. 49–50). Compared in 1.1, 1.5, 1.8, 2.9, 2.11, 2.12, 3.13, 3.14, 4.17, 4.18, 4.19 and 4.21; no route uses it.
- [OAI26TSF] OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, preprint (OpenAI Math Release, edition of December 19, 2026), same repository and commit, machine-written and not refereed: §7.3.2 with Definition 7.5 and Theorem 7.6 (p. 130) and the proof of Theorem 7.6 (pp. 130–131). Compared in 2.9, 2.10, 3.13, 4.16, 4.17 and 4.21; no route uses it.
- [OAI26lib] OpenAI, formal library of the repository openai/math, folder `lean/OAI/NumberTheory`, at commit 25d68c0 (Apache License 2.0), machine-written and not refereed, consulted as text and cited by file and declaration: the files of `EllipticRank/Particle` (Basic, Thin, Joint, Game, Flow, Bill, Certificate, Design, Panel, Energy, Scatter, Widths, Round, Ledger, Pin, Separate, Picks, Clock, Response, Tree, Schedule, Tickets, Params, Scroll, Trail, Observe, Ready) and `RankCircuits/NSA/ShelfQueue.lean`.
- [BK22] Imre Bárány and Gil Kalai, *Helly-type problems*, arXiv:2108.08804v2 (2021), published in Bull. Amer. Math. Soc. 59 (2022); cited by the section of the arXiv version: §1, Helly's theorem and Carathéodory's theorem in ℝ^d; §7.4, Theorem 7.1 (p. 32), the covering number theorem. Cited in 1.1 and 2.10, and §7.4 under Scope and ownership.
- Mathlib and Tau Ceti, at the pinned commits: the files named under Exact supplier contracts.
