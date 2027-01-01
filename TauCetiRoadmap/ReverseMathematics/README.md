# Roadmap: reverse mathematics

**Summary.** Reverse mathematics classifies theorems of ordinary mathematics by the weakest subsystems of second-order arithmetic needed to prove them, and compares combinatorial principles by their uniform and computable problem strength. Over the base theory `RCA₀`, this roadmap develops the classical Big Three equivalences (characterizing weak König's lemma `WKL₀` and arithmetical comprehension `ACA₀` via combinatorics, logic, countable algebra, and real analysis) alongside the modern reverse-mathematics zoo below `ACA₀`—Ramsey's theorem for pairs, cohesiveness, stable Ramsey's theorem, and Weihrauch, computable, and ω-model reducibilities [S, Chs. II–IV; DM, Chs. 3–4, 6, 8, 10].

The headline theorems are these.

- *The Big Three equivalences over `RCA₀`.* Weak König's lemma (`WKL₀`) is equivalent over `RCA₀` to Gödel's completeness theorem for countable theories, the existence of prime ideals in countable nontrivial commutative rings, the Heine–Borel covering theorem for closed bounded intervals, and the uniform continuity, boundedness, and extreme value theorems on `[0, 1]`. Arithmetical comprehension (`ACA₀`) is equivalent over `RCA₀` to König's lemma for finitely branching trees, Ramsey's theorem for triples, the existence of maximal ideals in countable nontrivial commutative rings, the existence of bases for countable vector spaces over `ℚ`, the monotone convergence theorem, the least upper bound principle, and the Bolzano–Weierstrass theorem.
- *The Ramsey's theorem hierarchy and Seetapun's theorem.* `RCA₀` proves Ramsey's theorem for singletons `RT¹_k` for every standard `k` (and every ω-model of `RCA₀` satisfies `RT¹`), while quantified `RT¹` (`∀ k, RT¹_k`) corresponds to `BΣ⁰₂`; over `RCA₀`, `RT²₂` decomposes equivalently into `SRT²₂` plus `COH` (`SRT²₂` proving `BΣ⁰₂` by Cholak–Jockusch–Slaman, with Chong–Lempp–Yang proving `D²₂ → BΣ⁰₂` and `SRT²_k ↔ D²_k`); and by Seetapun's theorem, `RT²₂` does not imply `ACA₀` even in ω-models.
- *Fine-grained computable and Weihrauch taxonomy.* On computable instance–solution problems over `ℕ`, the roadmap establishes strict separations across the zoo—including `TJ ≤_sW KL`, `KL ≡_sW WKL * TJ`, `KL ≰_c TJ`, `KL ≡_ω TJ`, `COH ≰_ω WKL`, `WKL ≰_ω COH`, `WKL ≰_c COH`, `TJ ≰_ω RT²₂`, `RT¹_k ≤_c RT¹_j` vs. `RT¹_k ≰_W RT¹_j` (and `≰_sc`) for `k > j ≥ 1`, and `IVT ≤_c Id` vs. `IVT ≰_W Id`—supporting mixed reducibility chains across strong Weihrauch, Weihrauch, strong computable, computable, and ω-model reductions.

This roadmap builds directly on [SecondOrderArithmetic](../SecondOrderArithmetic/README.md) (for two-sorted arithmetic `L₂`, `RCA₀`, `WKL₀`, `ACA₀`, Turing/Scott/jump ideals, and internal coding of sequences, trees, rationals, and reals) and [ComputabilityTheory](../ComputabilityTheory/README.md) (for relativized computability, Turing joins and jumps, Post's theorem, and oracle program codes).

## How to read the build

Each layer is labelled `Layer 0`, …, `Layer 4`, and its numbered subsections `k.n` are its targets with explicit `*Needs:*` dependencies. Layer 0 builds the external instance–solution problem framework and reducibilities; Layer 1 covers König's lemma, Ramsey's theorems, `COH`, `SRT²₂`, and Seetapun's theorem; Layer 2 covers reversals in logic and countable algebra; Layer 3 covers reversals in real analysis; and Layer 4 synthesizes the Big Three bundles and the zoo below `ACA₀`. Unless explicitly noted, formal reversals are quantified over arbitrary extensional models of `RCA₀`, while problem reducibilities and ω-model separations are formulated externally over subsets of `ℕ`.

## Conventions

1. **Internal mathematical theorems in `M ⊨ RCA₀`.** Internal statements are universe-polymorphic over extensional second-order models `M : SecondOrder.Model N` (`N : Type w`, `[L2.Structure N]`) with `[M ⊨ RCA0]` (`SecondOrder.Theory.Model`), using coded sets `CodedSet M` (`SetLike`, with `X.Infinite` for internal unboundedness, distinct from `Set.Infinite`), reverse-math internal predicates defined directly in `TauCetiRoadmap.ReverseMathematics` (`ModelsKL M`, `ModelsRT M n k`, `ModelsPrimeIdeal M`, `ModelsMCT M`, etc.), and coded `ℤ`, `ℚ`, `ℝ` (`CodedReal M`, `CodedRealSeq M` with `LE`/`LT` instances) from `SecondOrderArithmetic §4`. Inside `M ⊨ RCA₀`, coded algebraic structures (`CodedCommRing`, `CodedField`, `CodedVectorSpace` in `TauCetiRoadmap.ReverseMathematics`) normalize operations to `zero` off `carrier` for extensionality and can carry derived `CommRing`, `Field`, `AddCommGroup`, and `Module` instances, whereas standard-`ℕ`/`Finset` Mathlib classes (`Set.Infinite`, `Module.Basis`, `Archimedean`, `WellFoundedLT`) must NOT be used for internal notions.
2. **Reversal equivalence notation and syntactic vs. semantic principles.** Subsystem axioms such as `WKL`, `RCA0`, `ACA0`, and `sigma0kBound` are syntactic `SecondOrder.Sentence L2` / `Theory L2` objects (so `SecondOrderArithmetic §0.4` Compactness and Löwenheim–Skolem apply to them directly), whereas mathematical principles expressed with `CodedSet M`, `CodedCommRing M`, or `CodedReal M` (`ModelsKL M`, `ModelsPrimeIdeal M`, `ModelsMCT M`, etc.) are semantic predicates on `M` in `TauCetiRoadmap.ReverseMathematics`. When such a principle `ModelsP` is proved equivalent to `WKL0` or `ACA0` over `RCA0`, each reversal is stated as the two-way semantic equivalence `∀ M, M ⊨ RCA0 → (ModelsP M ↔ M ⊨ WKL0)` (or `M ⊨ ACA0`), matching `Theory.Entails` from `SecondOrderArithmetic §0.1`. Informal prose shorthand `RCA₀ ⊢ P` or `RCA₀ ⊢ P ↔ Q` throughout this roadmap denotes semantic validity or equivalence over all extensional models `M ⊨ RCA0` (since `L₂` uses semantic consequence rather than a syntactic deduction calculus, reserving `T ⊢ φ` exclusively for the internal coded first-order derivability predicate of §2.1(b)).
3. **External instance–solution problems.** An instance–solution problem `P` is packaged extensionally on `Set (Set ℕ)` as a pair `(instances, solutions)` where `solutions X = ∅` for `X ∉ instances` [DM, Def. 3.1.1], so problems carry no unconstrained data off `instances`. Totality (`Problem.IsTotal`: `∀ X ∈ P.instances, (P.solutions X).Nonempty`) is an external predicate proved separately for each benchmark problem rather than bundled in `Problem`.
4. **Finite sequences, trees, and colorings in `ℕ`.** External trees on `ℕ` use finite lists `List ℕ` coded into `ℕ` via `Encodable.encode`; binary trees use `List Bool`; colorings of `n`-element subsets of `ℕ` (identified with strictly increasing `n`-tuples) are coded via `ℕ → ℕ` characteristic/graph sets `Set ℕ`.
5. **Uniform functionals via oracle codes.** Computable reducibility (`≤_c`) quantifies per instance (`∀ X ∈ P.instances, ∃ Y ∈ Q.instances, ...`) using `TuringReducible`, whereas Weihrauch reducibility (`≤_W`, `≤_sW`) requires uniform forward and backward indices in `TauCeti.Oracle.Single.Code` via `Code.eval` [DM, §4.2–4.4].
6. **Non-vacuity invariants on algebraic structures.** Every internal countable commutative ring `R` and field `K` satisfies `0 ≠ 1`, every prime, radical, and maximal ideal `I ⊆ R` is proper (`1 ∉ I`), and every field `K` satisfies `x ≠ 0 → ∃ y ∈ K, x · y = 1` [S, II.9.1, III.5.1–III.5.3, IV.6.3], ruling out trivial degenerate counterexamples.

---

## Layer 0: Instance–solution problems and problem reducibilities

This layer builds the external framework of instance–solution problems over subsets of `ℕ` and the five-level reducibility hierarchy (`≤_sW`, `≤_W`, `≤_sc`, `≤_c`, `≤_ω`) [DM, Chs. 3–4] over `TauCeti.Computability` and `SecondOrderArithmetic` Layer 1.

### 0.1 Instance–solution problems and ω-model satisfaction

Define extensional instance–solution problems `Problem` on `Set (Set ℕ)` [DM, §3.1–3.2]: `instances : Set (Set ℕ)` and `solutions : Set ℕ → Set (Set ℕ)` with `solutions_dom : ∀ {X}, X ∉ instances → solutions X = ∅`, equipped with smart constructor `Problem.of`, while `Problem.IsTotal P` (`∀ X ∈ P.instances, (P.solutions X).Nonempty`) is proved separately as totality sanity checks on each benchmark problem (`wkl_isTotal`, `kl_isTotal`, `rt_isTotal`, `srt2_isTotal`, `coh_isTotal`). Define the canonical benchmark problems [DM, §3.1, §3.8, §4.1, §8.1–8.4]:
- `Problem.id` (identity problem on `Set ℕ`, `solutions X = {X}`);
- `Problem.tj` (Turing jump problem, `solutions X = {X.jump}`);
- `Problem.wkl` (paths through infinite binary trees `T ⊆ 2^{<ω}`);
- `Problem.kl` (paths through infinite finitely branching trees `T ⊆ ω^{<ω}`, encoding solutions `f : ℕ → ℕ` via `encodeNatPath`);
- `Problem.rt n k` (infinite homogeneous sets `IsHomogeneousFor` for `k`-colorings `IsColoringSet` of strictly increasing `n`-tuples `IsIncreasingTuple`, `n, k ≥ 1`);
- `Problem.srt2 k` (stable `k`-colorings `IsStableColoringSet` of `[ℕ]^2`);
- `Problem.coh` (cohesive sets `IsCohesiveFor` for sequences `⟨R_i⟩_{i ∈ ω}` of subsets of `ℕ`, where either `G ∩ R_i` or `G \ R_i` is finite for each `i`);
- `IPHP` (the infinitary pigeonhole principle problem [DM, Def. 3.2.3], whose instances—just like `RT¹` [DM, Def. 3.2.5]—are functions `f : ω → ω` with bounded range without fixing the bound `k` as part of the input, distinguishing both from `IPHP⁺`, while `IPHP` returns an index `i ∈ ω` with `f⁻¹{i}` infinite whereas `RT¹` returns an infinite homogeneous set).

Define ω-model satisfaction `ModelsProblem (S : Set (Set ℕ)) (P : Problem) : Prop` [DM, Def. 4.6.2] (`∀ X ∈ P.instances, X ∈ S → ∃ Y ∈ P.solutions X, Y ∈ S`) and the relativized complexity/avoidance predicates [DM, Defs. 3.6.2, 3.6.4, 3.6.7]: `P.AdmitsComputableSolutions` (`∀ X ∈ P.instances, ∃ Y ∈ P.solutions X, TuringReducible Y.oracle X.oracle`), jump coding (`∀ A : Set ℕ, ∃ X ∈ P.instances, TuringReducible X.oracle A.oracle ∧ ∀ Y ∈ P.solutions X, TuringReducible A.jump.oracle (Y.join A).oracle`), PA-degree coding (`∀ A : Set ℕ, ∃ X ∈ P.instances, TuringReducible X.oracle A.oracle ∧ ∀ Y ∈ P.solutions X, IsPAOver (Y.join A) A`), admitting solutions in PA (`∀ A D : Set ℕ, IsPAOver D A → ∀ X ∈ P.instances, X ≤_T A → ∃ Y ∈ P.solutions X, A.join Y ≤_T D`), `P.AdmitsConeAvoidance` (`∀ A C X, ¬ TuringReducible C.oracle A.oracle → X ∈ P.instances → TuringReducible X.oracle A.oracle → ∃ Y ∈ P.solutions X, ¬ TuringReducible C.oracle (Y.join A).oracle` [DM, Def. 3.6.7]), and admitting low solutions (`∀ A X, X ∈ P.instances → X ≤_T A → ∃ Y ∈ P.solutions X, (A.join Y).jump ≤_T A.jump`). Target:
- `Problem.id.AdmitsComputableSolutions` holds and `ω`-models satisfy `Problem.id` trivially;
- `Problem.wkl` admits low solutions (low basis theorem, [DM, Thm. 2.8.18]) and admits cone avoidance (cone-avoidance basis theorem, [DM, Prop. 3.6.8]);
- `Problem.kl` codes the jump [DM, Prop. 3.6.10], hence codes PA degrees.

*Needs:* SecondOrderArithmetic §1.1, §1.2, §3.2; ComputabilityTheory §3.1 (`Set.jump`, `Set.Low`).

### 0.2 Computable, Weihrauch, strong, and ω-model reducibilities

Define the five reducibilities between problems `P` and `Q` [DM, §4.1–4.6]:
- `ComputableReducible P Q` (`P ≤_c Q`): every `X ∈ P.instances` computes some `X̂ ∈ Q.instances` such that every `Ŷ ∈ Q.solutions X̂` satisfies `P`-solvability from `X ⊕ Ŷ` (i.e., `∃ Y ∈ P.solutions X, Y ≤_T X ⊕ Ŷ`) [DM, Def. 4.2.1];
- `StrongComputableReducible P Q` (`P ≤_sc Q`): backward reduction uses `Ŷ` alone (`Y ≤_T Ŷ`) [DM, Def. 4.4.1];
- `WeihrauchReducible P Q` (`P ≤_W Q`): via extensional characteristic-oracle computation `ComputesCharFun O Φ Y := (Code.eval O Φ = Y.oracle)`, there exist uniform codes `Φ Ψ : TauCeti.Oracle.Single.Code` such that for every `X ∈ P.instances`, `ComputesCharFun X.oracle Φ X̂` holds for some `X̂ ∈ Q.instances`, and for every `Ŷ ∈ Q.solutions X̂`, `ComputesCharFun (X.join Ŷ).oracle Ψ Y` holds for some `Y ∈ P.solutions X` [DM, Def. 4.3.1];
- `StrongWeihrauchReducible P Q` (`P ≤_sW Q`): the backward functional `Ψ` takes `Ŷ.oracle` alone [DM, Def. 4.4.1];
- `OmegaModelReducible P Q` (`P ≤_ω Q`): for every Turing ideal `S`, `ModelsProblem S Q → ModelsProblem S P` [DM, Def. 4.6.4].

Equip all five reducibilities and equivalences (`ComputableEquivalent`, `StrongComputableEquivalent`, `WeihrauchEquivalent`, `StrongWeihrauchEquivalent`, `OmegaModelEquivalent`) with scoped notations `≤_c`, `≡_c`, `≤_sc`, `≡_sc`, `≤_W`, `≡_W`, `≤_sW`, `≡_sW`, `≤_ω`, `≡_ω` (`open scoped TauCetiRoadmap.ReverseMathematics`, matching Mathlib's `≤ᵀ` / `≡ᵀ`). Also define the compositional product `Problem.compProd Q P` (`Q * P`, instances encoded via `encodeCompProdInst Z U e` carrying an auxiliary oracle `Z`, a `P`-instance `U ∈ P.instances`, and a functional `e` such that `Φ_e(Z ⊕ U ⊕ Y) ∈ Q.instances` for every `P`-solution `Y ∈ P.solutions U`, returning both answers `Y ⊕ V` where `V ∈ Q.solutions (Φ_e(Z ⊕ U ⊕ Y))`; carrying `Z` and returning both answers corrects an erratum in [DM, Def. 4.5.11], whose `(X, Γ)` drops the original input allowed by adaptive [DM, Def. 4.5.7]; [BP]) and `m`-application adaptive computable reducibility (kept separate from `≤_W` iteration via `Q * … * Q`, [DM, §4.5]). Target:
- Preorder, equivalence, degree partial-order, and cross-hierarchy transitivity laws for `≤_c`, `≤_sc`, `≤_W`, `≤_sW`, `≤_ω` (using `TauCeti.Oracle.Single.Code.subst` for Weihrauch transitivity), together with the adaptive two-call characterization `P ≤_W Q * Q` iff `P` Weihrauch-reduces to two adaptive calls of `Q` [DM, Def. 4.5.7] before iterating `Q * … * Q`, and the strict implications `P ≤_sW Q → P ≤_W Q → P ≤_c Q → P ≤_ω Q`, `P ≤_sc Q → P ≤_c Q`, and `P ≤_sW Q → P ≤_sc Q` [DM, Props. 4.2.2, 4.3.2, 4.4.2, 4.6.5, 4.6.9];
- Characterization of computable and uniformly computable solutions via `Problem.id`: `P.AdmitsComputableSolutions ↔ P ≤_c Problem.id`, and `P ≤_W Problem.id` iff uniform computable solutions exist [DM, Props. 4.2.3, 4.3.3];
- `Problem.tj` and `Problem.wkl` universal characterizations: `P` codes the jump iff `Problem.tj ≤_c P`, `P ≤_c Problem.wkl` iff `P` admits PA solutions relative to instances, and `Problem.wkl ≤_c P` iff `P` codes PA degrees [DM, Props. 4.2.4, 4.2.5];
- Multi-application closure for `Problem.wkl`: if `P` is computably reducible to `m ≥ 1` applications of `Problem.wkl`, then `P ≤_c Problem.wkl` [DM, Prop. 4.5.5]; hence neither `Problem.coh` nor `Problem.kl` reduces to any finite number of applications of `Problem.wkl` [DM, Cor. 4.5.6];
- `Problem.tj ≤_sW Problem.kl` (`tj_strongWeihrauchReducible_kl`, [DM, Prop. 3.6.10; cf. S, III.7.2(3)]), the exact strong Weihrauch degree `Problem.kl ≡_sW Problem.wkl * Problem.tj` (`kl_strongWeihrauchEquivalent_wkl_compProd_tj`; cf. `KL ≡_sW WKL' ≡_sW C'_{2^ℕ}` in [BR; BGP] and `f' ≡_W f * lim` in [BP], realized directly under `≡_sW` for our two-answer `Problem.compProd`: in one direction `T'` computes the binary prefix closure of unary block encodings `a ↦ 1^a 0` of nodes of `T`, and conversely an infinite binary tree alternating first-halting-stage witness `s(i)` and bit `b(i)` enforces finite-use simulation of a `U'`-computable binary tree while recovering both `U'` and a path), `Problem.kl ≰_c Problem.tj` (`kl_not_computableReducible_tj`—setting `Z = U = ∅` with a `∅'`-computable binary tree having no `∅'`-computable path from `SecondOrderArithmetic §3.2` yields a computable finitely branching tree with no `∅'`-computable path, correcting [DM, Prop. 4.2.9], which falsely claims `KL ≡_c TJ` via Prop. 2.8.5 without a computable branching bound), `Problem.kl ≡_ω Problem.tj` (`kl_omegaModelEquivalent_tj`, since in any jump ideal `T''` computes the leftmost extendible path of `T`), `Problem.wkl ≰_c Problem.coh` (`wkl_not_computableReducible_coh`, [DM, Cor. 4.2.7]), and `Problem.coh ≰_c Problem.wkl` [DM, Cor. 4.5.6] (while the full `ω`-model incomparability between `WKL` and `COH` is established in §4.2 once `COH`'s PA avoidance and Jockusch–Stephan characterization are available);
- General separation theorem for `≤_ω` [DM, Def. 3.6.11, Thm. 4.6.13]: for any `≤_T`-downward-closed class `C` (where a problem `R` *admits preservation of `C`* if for every `A ∈ C`, every `A`-computable `R`-instance has a solution `Y` with `A ⊕ Y ∈ C`), if `Q` admits preservation of `C` and `P` does not, then there exists an ω-model `S ⊆ C` satisfying `Q` and not `P`, so `P ≰_ω Q`.

*Needs:* 0.1; SecondOrderArithmetic §1.1, §1.2, §1.3, §3.2; ComputabilityTheory §0.1, §0.2, §1.1, §2.2, §3.1.

### Examples

- `Problem.id <_W Problem.wkl` and `Problem.wkl <_c Problem.tj <_c Problem.kl`, while `Problem.kl ≡_ω Problem.tj` (every jump ideal computes the leftmost path of a finitely branching coded tree via `T''`, whereas Simpson's tree coding `∅'` embeds a `∅'`-computable Kleene tree into a computable finitely branching tree).
- `Problem.rt 1 k ≤_c Problem.rt 1 j` holds while `Problem.rt 1 k ≰_W Problem.rt 1 j` (and `≰_sc`) for standard `k > j ≥ 1`, separating `≤_c` from `≤_W` and `≤_sc`.

### Dependencies

Tau Ceti `ComputabilityTheory` (`Code.eval`, `Code.subst`, `Set.join`, `Set.jump`, `Set.Low`, `TuringReducible`) and `SecondOrderArithmetic` Layer 1 and `§3.2` (`IsTuringIdeal`, `IsScottSet`, `IsJumpIdeal`, `IsPAOver`, `IsDNC2`).

---

## Layer 1: Combinatorial reversals — König's lemma, Ramsey's theorem, and BΣ⁰₂

This layer develops the combinatorial core of reverse mathematics in both the internal `RCA₀` framework and the external reducibility framework: König's lemma (`ACA₀`), Ramsey's theorem for singletons (`BΣ⁰₂`), Ramsey's theorem for triples (`ACA₀`), and Ramsey's theorem for pairs (`SRT²₂`, `COH`, Cholak–Jockusch–Slaman, and Seetapun's cone avoidance).

### 1.1 König's lemma and ACA₀

Consuming coded trees `T : CodedSet M` (`T.IsNatTree`), infinite coded trees (`T.IsInfiniteNatTree`), coded finitely branching trees `T.IsFinitelyBranchingTree` (every `σ ∈ T` has boundedly many immediate extensions `σ ^ ⟨n⟩ ∈ T` with `n < b`), and coded infinite paths `f.IsNatPath T` from `SecondOrderArithmetic §2.3` inside an arbitrary `SecondOrder.Model N` (`M`, `[L2.Structure N]`), define the internal principle `ModelsKL M` [S, III.7.1]. Prove:
- **External↔internal `ω`-model bridge:** for every Turing ideal `S`, `ModelsProblem S Problem.kl ↔ ModelsKL (omegaModel S hS.nonempty)` (`modelsProblem_kl_iff_modelsKL`, translating between `Encodable.encode` lists and canonical `β`-codes, and using local finiteness to convert infinitely many nodes into unbounded height in `ℕ`);
- **König's lemma in `ACA₀`:** `ACA₀ ⊨ KL` (construct the leftmost path via arithmetical comprehension deciding which nodes have infinitely many descendants) [S, III.7.2];
- **Reversal to `ACA₀`:** over `RCA₀`, `KL` entails `Σ⁰₁` comprehension (`ACA₀`) by coding the range of a one-to-one function `f` as the unique leftmost branch of a finitely branching coded tree [S, III.7.2];
- **Combined characterization:** `∀ M, M ⊨ RCA0 → (ModelsKL M ↔ M ⊨ ACA0)` (`modelsKL_iff_models_ACA0`) [S, III.7.2], paired with the external relations `Problem.tj ≤_sW Problem.kl` (`tj_strongWeihrauchReducible_kl`), `Problem.kl ≡_sW Problem.wkl * Problem.tj` (`kl_strongWeihrauchEquivalent_wkl_compProd_tj`), `Problem.kl ≰_c Problem.tj` (`kl_not_computableReducible_tj`), `Problem.kl ≡_ω Problem.tj` (`kl_omegaModelEquivalent_tj`), and `Problem.kl ≰_c Problem.wkl` (`[DM, Prop. 3.6.10; S, III.7.2(3); cf. BR; BP; BGP]`, avoiding [DM, Prop. 4.2.9]'s erratum on `KL ≡_c TJ`).

*Needs:* 0.2; SecondOrderArithmetic §2.3, §2.4, §3.4.

### 1.2 Ramsey's theorem for singletons and BΣ⁰₂

Define coded increasing `n`-tuples `[X]^n` and coded `k`-colorings `IsColoring c n k` together with `IsHomogeneous H c n k` and `ModelsRT M n k` inside `M` [S, III.7.3; DM, §8.1], as well as the external↔internal `ω`-model bridge `modelsProblem_rt_iff_modelsRT` (`ModelsProblem S (Problem.rt n k) ↔ ModelsRT (omegaModel S hS.nonempty) (L2.numOfNat n) (L2.numOfNat k)` for standard `n, k ≥ 1`, computably translating `Nat.pair`/`Encodable.encode` and `L2.pair`/canonical `β`-codes). Define the bounding scheme `BΓ` (`(∀ z) [(∀ x < z)(∃ y) φ(x, y) → (∃ w)(∀ x < z)(∃ y < w) φ(x, y)]`) for `L₂`-formula classes `Γ` (consuming `sigma0kBound k` from `SecondOrderArithmetic §0.3`) [DM, Def. 6.1.1], together with the internal singleton Ramsey principle `ModelsRT1 M` (`∀ k : N, ∀ c, k`-coloring of `N` has a coded infinite homogeneous set) [DM, §6.5]. Also include the internal infinitary pigeonhole principle `IPHP` (every coded `f : N → N` with bounded range has an infinite fiber, corresponding to §0.1's `IPHP` without fixing the bound as an explicit input) [DM, Prop. 6.5.4]. Target:
- Parsons's quantifier-manipulation theorem in `IΣ⁰₀ + BΣ⁰ₙ` (over the ordered-semiring arithmetic proved in `RCA₀` from `SecondOrderArithmetic §2.1–2.2, §2.5`: `(∀ x < t) φ` for `Σ⁰ₙ` `φ` is `Σ⁰ₙ`; `(∃ x < t) φ` for `Π⁰ₙ` `φ` is `Π⁰ₙ`) and equivalence of `BΣ⁰ₙ₊₁` with `BΠ⁰ₙ` [DM, Thms. 6.1.2, 6.1.3] (when adapting [DM, Thm. 6.1.3] to `SecondOrderArithmetic`'s non-surjective quadratic pairing `(y + u)² + y`, guard the universal matrix with `∃ y, u ≤ v, v = pair y u` so non-pairs such as `v = 3` do not pass vacuously);
- For every fixed standard `k ≥ 1`, `RCA₀ ⊢ RT¹_k` (proved using `Σ⁰₁` induction);
- **Hirst's theorem:** over `RCA₀`, quantified `RT¹` (`∀ k, RT¹_k`) is equivalent to the `Σ⁰₂` bounding scheme `BΣ⁰₂` (`modelsRT1_iff_models_BSigma02`, and to `IPHP`) [DM, Thm. 6.5.1, Prop. 6.5.4];
- **External color-count separations:** for all standard `k > j ≥ 1`, `RT¹_k ≰_W RT¹_j` (`rt1_not_weihrauchReducible_of_lt`) and `RT¹_k ≰_sc RT¹_j` (`rt1_not_strongComputableReducible_of_lt`) [DM, Props. 4.3.7, 4.4.6], whereas `RT¹_k ≤_c RT¹_j` (`rt1_computableReducible`) holds (`RT¹_k ≡_c IPHP`) [DM, Prop. 4.2.10] and `RT¹_k` is Weihrauch reducible to `m` applications of `RT¹_j` when `j^m ≥ k` [DM, Cor. 4.5.10].

*Needs:* 0.2; SecondOrderArithmetic §0.2, §0.3, §2.1, §2.3, §2.5.

### 1.3 Ramsey's theorem for triples and ACA₀

Using `IsColoring`, `IsHomogeneous`, `ModelsRT`, and `modelsProblem_rt_iff_modelsRT` from `1.2`, prove:
- **Forward direction in `ACA₀` (Erdős–Rado tree argument):** `ACA₀` proves `RT^n_k` for every standard `n ≥ 1` and `k ≥ 1` (by induction on the exponent `n`, proving the base case `RT^1` and the step `RT^n → RT^{n+1}`) [S, Lemma III.7.4; DM, Prop. 8.1.5];
- **Jockusch's coding lemma & reversal:** inside `RCA₀`, `RT³₂` entails `Σ⁰₁` comprehension (`ACA₀`) by constructing an `f`-computable 2-coloring of `[ℕ]^3` whose infinite homogeneous sets compute the range of an injective function `f` (yielding `RCA₀ ⊢ RT^n_k ↔ ACA₀` for all `n ≥ 3, k ≥ 2`, `modelsRT_iff_models_ACA0`) [S, Lemma III.7.5, Thm. III.7.6; DM, Thm. 8.2.4, Cor. 8.2.6];
- **External effective upper/lower bounds:** Jockusch's theorem that `RT^n` admits `Π⁰_n` solutions [DM, Thm. 8.1.1], `RT^n_2` omits `Σ⁰_n` solutions (`n ≥ 2`) [DM, Thm. 8.2.2], and `Problem.tj ≤_c Problem.rt n 2` for `n ≥ 3` [DM, Cor. 8.2.5]; plus `RT^n_k ≤_W RT^n_j * ...` finite-application bounds [DM, Prop. 4.5.9].

*Needs:* 0.2, 1.2; SecondOrderArithmetic §2.3, §2.4, §3.4.

### 1.4 Ramsey's theorem for pairs: COH, SRT²₂, Cholak–Jockusch–Slaman, and Seetapun's theorem

Define the internal and external variants for pairs: `RT²_k`, stable pair colorings `IsStablePairColoring c k` (`∀ x, ∃ s, ∃ col < k, ∀ y > max(s, x), c(x, y) = col`), `ModelsSRT2 M k`, limit-color diagonalization `D²_k` (every stable `k`-coloring `c : [N]² → k` has an infinite *limit-homogeneous* set `H`, i.e., `∃ col < k, ∀ x ∈ H, ∃ s, ∀ y > max(s, x), c(x, y) = col` [DM, Def. 8.4.6(2)]), the partition principle `PART` (every linear ordering `(N, ≤_X)` of order type `ω + ω*` is strongly of order type `ω + ω*`, meaning every finite partition `ℓ = x₀ ≤_X … ≤_X x_k = g` between its least and greatest elements has an infinite interval `{y | x_i ≤_X y ≤_X x_{i+1}}` [DM, Def. 6.5.7]), and cohesion `ModelsCOH M` (`∀ ⟨R_i⟩, ∃ G infinite, ∀ i, G ∩ R_i finite ∨ G \ R_i finite`) [DM, §8.4–8.5], together with the external↔internal `ω`-model bridges `modelsProblem_srt2_iff_modelsSRT2` and `modelsProblem_coh_iff_modelsCOH`. Target:
- **Non-provability of `RT²₂` in `RCA₀`:** Jockusch's theorem gives a computable coloring `c : [ℕ]^2 → 2` with no `Σ⁰₂` (hence no computable) infinite homogeneous set [DM, Thm. 8.2.2]; hence the `ω`-model `(ℕ, REC)` satisfies `RCA₀` and fails `RT²₂` (`not_modelsProblem_rec_rt2_2`: `¬ ModelsProblem REC (Problem.rt 2 2)`), yielding `RCA₀ ⊬ RT²₂` (`not_RCA0_entails_RT2_2`, concretely via `recModel` and `modelsProblem_rt_iff_modelsRT`) [DM, Cor. 8.2.3];
- **From `SRT²₂` and `D²₂` to `BΣ⁰₂` (Cholak–Jockusch–Slaman; Chong–Lempp–Yang for `D²₂`):** in `RCA₀`, prove Chong–Lempp–Yang's `PART ↔ BΣ⁰₂` [DM, Thm. 6.5.8] and `RCA₀ ⊢ D²₂ → BΣ⁰₂` [DM, Thm. 8.4.9], together with Cholak–Jockusch–Slaman's `RCA₀ ⊢ SRT²_k → BΣ⁰₂` for arbitrary internal `k ≥ 2` (through `SRT²_k → RT¹` and Hirst's theorem of 1.2; `models_BSigma02_of_modelsSRT2`, [DM, Rem. 8.4.10, Ex. 8.10.3]);
- **Cholak–Jockusch–Slaman (CJS) decomposition:** in `RCA₀`, for every `k ≥ 2` (using `BΣ⁰₂` from `SRT²₂` when `k` is nonstandard), `RT²_k ↔ SRT²_k ∧ COH` (`modelsRT2_iff_modelsSRT2_and_COH`, choosing `y ∈ S` above both `x` and the common bound `b` in [DM, Lemma 8.5.3] since `b + 1` need not lie in `S`) [DM, Thm. 8.5.1, Lemmas 8.5.2–8.5.3], together with Chong–Lempp–Yang's `RCA₀ ⊢ SRT²_k ↔ D²_k` [DM, Cor. 8.4.11], external `SRT²_k ≡_c D²_k` [DM, Prop. 8.4.8], `COH ≤_W RT²₂` [DM, Thm. 8.4.16], and `RT²_k ≤_W SRT²_k * COH` (enumerating `S = {s₀ < s₁ < …}`, submitting `d(i, j) = c(s_i, s_j)` on all pairs, and mapping the homogeneous set back) [DM, Thm. 8.5.4];
- **Jockusch–Stephan characterization of `ω`-models of `COH`:** for sets `A, X` with `A ≤_T X`, `IsPAOver X.jump A.jump` (`X' ≫ A'`) iff `X` computes a solution to every `A`-computable `COH` instance (equivalently, for arbitrary `A, X`, `(X.join A).jump` has PA degree over `A.jump` iff `X.join A` computes a solution to every `A`-computable `COH` instance; note that `A ≤_T X` or joining with `A` is needed in the relativization of [DM, Thm. 8.4.13]); deduce that `COH` admits universal instances [DM, Cor. 8.4.14];
- **Seetapun's theorem and strict separation `RT² ⊬ ACA₀`:** prove via `COH` cone avoidance [DM, Lemma 8.5.6] and `RT¹` strong cone avoidance [DM, Lemma 8.5.7] (using `cone_avoidance_basis_theorem` from `SecondOrderArithmetic §3.2` rather than forcing over nonstandard models) that `Problem.rt 2 k` admits cone avoidance (`rt2_admits_cone_avoidance`) [DM, Thm. 8.3.1]; dovetail across all `k ≥ 1` in one Turing ideal to obtain an `ω`-model omitting `∅'` (`exists_turingIdeal_models_rt2_not_jump`: `∃ S, IsTuringIdeal S ∧ ∅' ∉ S ∧ ∀ k ≥ 1, ModelsProblem S (Problem.rt 2 k)`, [DM, §§4.6.12–4.6.14, Thm. 8.3.1]), and deduce `RCA₀ + ∀ k, RT²_k ⊬ ACA₀` (`not_RCA0_RT2_entails_ACA0`) and `Problem.tj ≰_ω Problem.rt 2 2` [DM, Cor. 8.3.2].

*Needs:* 0.2, 1.2, 1.3; SecondOrderArithmetic §3.1, §3.2 (`cone_avoidance_basis_theorem`), §3.3; ComputabilityTheory §3.2, §4.3.

### Examples

- The `ω`-model `(ℕ, REC)` satisfies `RCA₀`, fails `WKL₀`, and fails `RT²₂` (via Jockusch's computable 2-coloring with no computable infinite homogeneous set).
- `ARITH` models `KL`, `RT^n_k` for all standard `n, k`, and `ACA₀`, whereas a cone-avoiding Turing ideal avoiding `∅'` models `RCA₀ + ∀ k, RT²_k` while refuting `ACA₀`.

### Dependencies

Layer 0 (`Problem`, `≤_c`, `≤_W`, `≤_ω`), `SecondOrderArithmetic` Layers 2–3 (`L2.IsSeqCode`, `L2.SeqAt`, `RCA0`, `ACA0`, `omegaModel_models_RCA0_iff`), and `ComputabilityTheory` (`Set.jump`, `TauCeti.ArithmeticalHierarchy`).

---

## Layer 2: Reversals in logic and countable algebra

This layer develops reverse-mathematics equivalences for countable logic, countable commutative rings, and countable vector spaces over `RCA₀` [S, Chs. III–IV].

### 2.1 Countable first-order theories and Gödel's completeness theorem (WKL₀)

Stage logic reversals in two layers inside an arbitrary `SecondOrder.Model N` (`M`, `[L2.Structure N]`):
- **(a) Propositional completeness & compactness:** define countable propositional formulas over atoms `{p_n}`, truth assignments `f : N → {0, 1}`, and propositional syntactic consistency, and prove `RCA₀ ⊢ WKL₀ ↔` propositional completeness `↔` propositional compactness directly from `Σ⁰₀` tree pruning [S, Thm. IV.3.3(5–6)], feeding the Layer 4.1 `WKL₀` logic equivalence independently of Henkin witnesses.
- **(b) First-order Lindenbaum & Gödel completeness:** formalize countable first-order languages `L`, coded `L`-terms/formulas, coded derivations (`T ⊢ φ`), complete consistent extensions (`Lindenbaum`), and coded `L`-models via Henkin witnesses [S, II.8, IV.3.1]—starting from arbitrary coded consistent sets of sentences (not assumed deductively closed, since `[S, Thm. II.8.4, Lemma II.8.5]` already proves weak Lindenbaum/completeness in `RCA₀`) and requiring coded term evaluation and full coded satisfaction for all internal sentence codes with parameters, including nonstandard codes [S, II.8.3–II.8.7, IV.3.3]; construct the completion tree `T_X ⊆ 2^{<N}` in `RCA₀` [S, Lemma IV.3.2] and prove `RCA₀ ⊢ WKL₀ ↔` Lindenbaum's lemma `↔` Gödel's completeness theorem `↔` first-order compactness [S, Thm. IV.3.3(1–4)].

*Needs:* SecondOrderArithmetic §2.3, §2.6, §3.4.

### 2.2 Countable commutative rings: prime ideals (WKL₀) vs. maximal ideals (ACA₀)

Inside a `SecondOrder.Model N` (`M`, `[L2.Structure N]`), define `CodedCommRing M` (`carrier : CodedSet M`, `zero`, `one`, `add`, `neg`, `mul` coded via `IsCodedFun`/`IsCodedFun2`, normalizing operations to `zero` off `carrier`, commutative ring axioms including `zero ≠ one`, with bridges to Mathlib's `CommRing`, `Ideal`, and `IsDomain`) [S, Def. III.5.1], ideals `R.IsIdeal I` (`zero ∈ I`, closure under addition and `R`-multiplication) [S, Def. III.5.2], proper ideals `R.IsProperIdeal I` (`R.IsIdeal I ∧ R.one ∉ I`), prime ideals `R.IsPrimeIdeal P` [S, Def. III.5.3, IV.6.1], proper radical ideals `R.IsProperIdeal I ∧ ∀ r ∈ R.carrier, ∀ n : N, r^(n + 1) ∈ I → r ∈ I` (for internal coded finite powers in `R`), maximal ideals `R.IsMaximalIdeal Max` (`r ∉ Max → ∃ s ∈ R, r * s - 1 ∈ Max`, keeping the inverse-modulo-`I` characterization since even identifying maximality among proper ideals with the field condition costs `WKL₀` [DM, Thm. 11.3.3]) [S, Def. III.5.3, IV.6.3], and integral domains `R.IsIntegralDomain`. Prove:
- **Prime ideal theorem (`WKL₀`):** in `WKL₀`, every countable commutative ring possesses a prime ideal (`ModelsPrimeIdeal`, coding finite approximations along an enumeration of `R` as a binary tree with `Σ⁰₀` consistency conditions) [S, Lemma IV.6.2];
- **Reversal for prime and proper radical ideals:** over `RCA₀`, `WKL₀` is equivalent both to the assertion that every countable commutative ring contains a prime ideal (`modelsPrimeIdeal_iff_models_WKL0`) and to the assertion that every countable commutative ring contains a proper radical ideal (`1 ∉ I`; for injections `f, g` with disjoint ranges, coding `ℚ[x_0, x_1, …]` modulo `x_{f(m)}^{m+1} = 0` and `x_{g(m)}^{m+1} = 1`—where reducing any degree-`d` monomial requires checking only `m < d`—so a separator yields a 0/1 evaluation onto `ℚ` and `Σ⁰₁` separation follows) [S, Thm. IV.6.4];
- **Maximal ideal theorem (`ACA₀`):** over `RCA₀`, `ACA₀` is equivalent both to the assertion that every countable commutative ring has a maximal ideal (`ModelsMaximalIdeal`, `modelsMaximalIdeal_iff_models_ACA0`) and to the restriction to countable integral domains (`ModelsIntegralDomainMaximalIdeal`, `modelsIntegralDomainMaximalIdeal_iff_models_ACA0`) [S, Lemma III.5.4, Thm. III.5.5], localizing `ℚ[x_0, x_1, …]` at a prime ideal built from a `Σ⁰₁` enumeration (`SecondOrderArithmetic §2.5`, Lemma II.3.7; [S, Rem. III.5.6]; while `RCA₀` already constructs quotient rings `R/I` via minimal representatives [S, Def. III.5.2]).

*Needs:* SecondOrderArithmetic §2.4, §2.5, §2.6, §3.4, §4.1.

### 2.3 Countable vector spaces over ℚ and bases (ACA₀)

Inside a `SecondOrder.Model N` (`M`, `[L2.Structure N]`), define `CodedField M` (`zero ≠ one`, field axioms, with bridges to Mathlib's `Field`) [S, Def. II.9.1], the canonical coded rational field predicate `CodedField.IsCodedRatField` (carrier `L2.IsCodedRat` with `0, 1, +, -, ·` matching `L2.RatRep`/`L2.RatEq`) [S, II.4.2, III.4.3], and `CodedVectorSpace K` (`carrier : CodedSet M`, coded Abelian group `(V, +, -, 0)` with scalar multiplication `smul : K → V → V` coded via `IsCodedFun`/`IsCodedFun2`, normalizing operations to `zero` off `carrier`, with bridges to Mathlib's `AddCommGroup` and `Module`) [S, Def. III.4.1], together with finite linear combinations `V.CodesLinearCombination` and bases `V.IsBasis E` (distinct from Mathlib's `Module.Basis` in nonstandard models), the arbitrary-field basis principle `ModelsVectorSpaceBasis`, and the rational-field specialization `ModelsRatVectorSpaceBasis`. Prove:
- **Basis existence in `ACA₀`:** `ACA₀` proves that every countable vector space over a countable field has a basis (define the `ACA₀`-set `S` of linearly dependent tuples `⟨v_0, …, v_{n-1}, v_n⟩` and pick the least independent `v` at each stage) [S, Lemma III.4.2];
- **Reversal chain over `RCA₀`:** over `RCA₀`, establish `ACA₀ → ModelsVectorSpaceBasis M → ModelsRatVectorSpaceBasis M → ACA₀`, yielding both `modelsVectorSpaceBasis_iff_models_ACA0` and `modelsRatVectorSpaceBasis_iff_models_ACA0` (for injective `f`, quotient the free `ℚ`-space by the span of `e_{2f(m)} + m e_{2f(m)+1}` [S, Thm. III.4.3], where span membership is `Σ⁰₀`-decidable because each nonzero block has nonzero even coefficient and its odd/even ratio fixes the unique candidate `m`, while finite basis coordinates decide dependence of `e_{2n}` and `e_{2n+1}`, equivalently `n ∈ range(f)`).

*Needs:* 2.2; SecondOrderArithmetic §2.4, §3.4, §4.1.

### Examples

- The polynomial quotient `ℚ[x_0, x_1, …]` modulo `x_{f(m)}^{m+1} = 0` and `x_{g(m)}^{m+1} = 1` of `[S, IV.6.4]` admits a prime (in fact maximal) ideal in every `ω`-model that is a Scott set via a 0/1 evaluation onto `ℚ`, whereas the localization `ℚ[x_0, x_1, …]_{(P)}` of `[S, III.5.5–III.5.6]` for a computable injection with range `∅'` has `(0)` prime yet every maximal ideal computes `∅'`, hence has no maximal ideal in low Scott sets (`not_WKL0_entails_ACA0`).
- A computable `ℚ`-vector space constructed from a c.e. noncomputable set has no computable basis, realizing `REC ⊭ ACA₀` concretely in linear algebra.

### Dependencies

`SecondOrderArithmetic` Layers 2–4 (`L2.IsSeqCode`, `L2.SeqAt`, `RCA0`, `ACA0`, `WKL0`, `sigma01Sep`, coded `ℚ`).

---

## Layer 3: Reversals in real analysis

This layer develops reverse-mathematics theorems and equivalences over `RCA₀` for coded real numbers, sequences, open coverings, and continuous functions consumed directly from `SecondOrderArithmetic §4` [S, II.6, III.2, IV.1–IV.2; DM, Ch. 10].

### 3.1 Monotone convergence, least upper bound, and Bolzano–Weierstrass (ACA₀)

Using `CodedReal M`, `CodedRealSeq M`, boundedness, monotonicity, Cauchyness, subsequences, and least upper bounds from `SecondOrderArithmetic §4.2–4.3`, prove the real-analysis `ACA₀` reversal bundle [S, III.2.1–III.2.2; DM, §§10.2, 10.5]:
- **Monotone convergence and `lim sup` in `ACA₀`:** `ACA₀` proves every bounded sequence of real numbers has a `lim sup` and a convergent subsequence [S, Lemma III.2.1];
- **Full `ACA₀` equivalence bundle in real analysis:** over `RCA₀`, the following are pairwise equivalent [S, Thm. III.2.2; DM, Thms. 10.2.3, 10.2.4, 10.5.2]:
  1. `ACA₀`;
  2. **Monotone convergence theorem (`ModelsMCT`, `modelsMCT_iff_models_ACA0`):** every bounded monotone increasing sequence of real numbers converges;
  3. Least upper bound principle: every bounded sequence of real numbers has a least upper bound;
  4. Cauchy completeness: every Cauchy sequence of real numbers converges;
  5. **Bolzano–Weierstrass theorem (`ModelsBW`, `modelsBW_iff_models_ACA0`):** every bounded sequence of real numbers has a convergent subsequence.

*Needs:* SecondOrderArithmetic §3.4, §4.2, §4.3.

### 3.2 The Intermediate Value Theorem (RCA₀ vs. ≤_W)

Consuming the coded open/closed sets and coded continuous functions `f : [0, 1] → ℝ` together with their `Σ⁰₁` preimage and algebraic closure lemmas from `SecondOrderArithmetic §4.4`, formalize the external IVT problem on `[0, 1]` (whose instances are coded continuous functions `f : [0, 1] → ℝ` satisfying `f(0) < 0 < f(1)` and whose solutions are coded reals `x ∈ (0, 1)` with `f(x) = 0`) [DM, Def. 3.5.6, §3.7, §10.4] and prove:
- **Intermediate Value Theorem in `RCA₀`:** if `f` is a coded continuous function on `[a, b]` with `f(a) < 0 < f(b)`, then `RCA₀` proves there exists `c ∈ [a, b]` with `f(c) = 0` (handling rational zeroes separately from bisection to avoid non-uniformity internally) [S, Thm. II.6.6; DM, Thm. 10.4.1];
- **Uniform vs. non-uniform separation externally:** the external IVT problem admits computable solutions (`IVT ≤_c Id`), yet does NOT uniformly admit computable solutions (`IVT ≰_W Id`) for `SecondOrderArithmetic §4.4`'s stage-tagged enumerated ball codes `[S, II.6.1; DM, 10.3.3]` (not merely via bisection, `[DM, Props. 3.7.3–3.7.4]`): taking `f_t(x) = min(3x - 1, 0) + max(3x - 2, 0) + t` (`|t| < 1/2`), stage-tagged ball-code names for small `±t` agree on any finite observation of the name at `t = 0` while their unique roots approach `1/3` and `2/3`, contradicting any uniform finite-use approximation within `1/16`.

*Needs:* 0.2; SecondOrderArithmetic §4.3, §4.4.

### 3.3 Heine–Borel covering theorem for [a, b] (WKL₀)

Using coded open coverings `∀ x ∈ [a, b], ∃ i, c_i < x < d_i` from `SecondOrderArithmetic §4.4` (`ModelsHeineBorel`, for arbitrary closed bounded intervals `[a, b]` with `a ≤ b` and in particular `[0, 1]`) [S, IV.1.1; DM, §10.5] and the external disjunctive Heine–Borel problem (whose instances are sequences `⟨(x_k, y_k)⟩` of open real intervals and whose solutions are either a finite cover bound `ℓ ∈ ω` with `[0, 1] ⊆ ⋃_{k < ℓ} (x_k, y_k)` or a coded real `x ∈ [0, 1]` outside every `(x_k, y_k)`) [DM, §§3.3, 3.8], prove:
- **Heine–Borel in `WKL₀`:** `WKL₀` proves that every coded open covering of `[a, b]` has a finite subcovering [S, Lemma IV.1.1; DM, Lemma 10.5.3];
- **Reversal to `WKL₀`:** over `RCA₀`, the Heine–Borel covering theorem for `[0, 1]` (and hence `[a, b]`) entails `WKL₀` (`modelsHeineBorel_iff_models_WKL0`, turning a binary tree without infinite path into an open covering of `[0, 1]` by middle-third Cantor complements) [S, Thm. IV.1.2; DM, Thm. 10.5.5];
- **External computable equivalence:** the disjunctive Heine–Borel problem is computably equivalent to `Problem.wkl` [DM, Cor. 4.2.6].

*Needs:* 0.2; SecondOrderArithmetic §2.6, §4.3, §4.4.

### 3.4 Uniform continuity, boundedness, and Extreme Value Theorem on [0, 1] (WKL₀)

Using coded continuous functions `f : [0, 1] → ℝ` from `SecondOrderArithmetic §4.4`, formalize modulus of uniform continuity `h : N → N` (`|x - y| < 2^{-h(n)} → |f(x) - f(y)| < 2^{-n}`) [S, Def. IV.2.1], suprema/attainment of maxima, and boundedness of continuous functions on `[0, 1]`. Prove:
- **Properties of continuous functions in `WKL₀`:** `WKL₀` proves every coded continuous function `f : [0, 1] → ℝ` is bounded, attains its supremum (and infimum), and has a modulus of uniform continuity [S, Thm. IV.2.2; DM, Lemma 10.5.10];
- **Reversal bundle for `WKL₀`:** over `RCA₀`, the following are pairwise equivalent [S, Thm. IV.2.3; DM, Thms. 10.5.11, 10.5.12]:
  1. `WKL₀`;
  2. Every coded continuous function `f : [0, 1] → ℝ` is bounded;
  3. Every coded continuous function `f : [0, 1] → ℝ` has a supremum (resp. attains its maximum — **Extreme Value Theorem**);
  4. Every coded continuous function `f : [0, 1] → ℝ` is uniformly continuous.

*Needs:* 3.3; SecondOrderArithmetic §2.6, §4.3, §4.4.

### Examples

- The Specker counterexample (`SecondOrderArithmetic §4.3`) witnesses both `REC ⊭ ACA₀` (via monotone convergence / `ModelsBW`, where a convergent subsequence must supply a coded limit `[S, II.4.7, III.2.2]`) and the failure of computable Bolzano–Weierstrass with coded limits on `[0, 1]` (whereas `[DM, Def. 3.5.4]`, which asks only for a convergent subsequence without its limit, is already satisfied by the identity subsequence).
- Kleene's singular covering tree yields a computable open cover of `[0, 1]` with rational endpoints covering every computable real while having no finite subcover, giving a concrete computable counterexample to Heine–Borel in `(ℕ, REC)`.

### Dependencies

Layer 0 (`≤_c`, `≤_W`) and `SecondOrderArithmetic` Layers 2–4 (`WKL0`, `CodedReal`, `CodedRealSeq`, coded open/closed sets, coded continuous functions, Specker sequence).

---

## Layer 4: Synthesis — Big Three equivalences and the Reverse Mathematics Zoo

This layer collects the overarching equivalence theorems across combinatorics, logic, algebra, and analysis and situates the zoo principles below `ACA₀` in the reducibility lattice.

### 4.1 Big Three reversal bundles over RCA₀

Synthesize the two flagship Big Three equivalence theorems over `RCA₀` using Mathlib's `List.TFAE` [S, I.9–I.10, III.8, IV.10]:
- **`WKL₀` Big Three equivalence theorem:** for every `M ⊨ RCA₀`, the following are pairwise equivalent: `M ⊨ WKL0`, bounded König's lemma, `Σ⁰₁` separation, Lindenbaum's lemma, Gödel's completeness theorem, existence of prime (or proper radical) ideals in countable commutative rings (`ModelsPrimeIdeal M`), Heine–Borel for `[0, 1]` (`ModelsHeineBorel M`), boundedness on `[0, 1]`, Extreme Value Theorem on `[0, 1]`, and uniform continuity on `[0, 1]`;
- **`ACA₀` Big Three equivalence theorem:** for every `M ⊨ RCA₀`, the following are pairwise equivalent: `M ⊨ ACA0`, `Σ⁰₁` comprehension (`M ⊨ sigma0kCA 1`), König's lemma (`ModelsKL M`), Ramsey's theorem `RT^n_k` for each fixed standard `n ≥ 3, k ≥ 2` (`ModelsRT M`, noting internal universal quantification over exponents exceeds `ACA₀` [S, Rem. III.7.7(2)]), maximal ideals in countable commutative rings (`ModelsMaximalIdeal M` / `ModelsIntegralDomainMaximalIdeal M`), bases in countable vector spaces over countable fields (`ModelsVectorSpaceBasis M`) or over `ℚ` (`ModelsRatVectorSpaceBasis M`), monotone convergence (`ModelsMCT M`), least upper bound, Cauchy convergence, and Bolzano–Weierstrass (`ModelsBW M`);
- **Strictness of the Big Three spine:** combine the strict separations (`not_RCA0_entails_WKL` via `(ℕ, REC)`, `not_WKL0_entails_ACA0` via a low Scott set) with the IVT baseline (`RCA₀ ⊢ IVT`) [S, I.10.2].

*Needs:* 1.1, 1.3, 2.1, 2.2, 2.3, 3.1, 3.2, 3.3, 3.4; SecondOrderArithmetic §3.3.

### 4.2 The Reverse Mathematics Zoo below ACA₀

Synthesize the `ω`-model, computable-reducibility, and Weihrauch-reducibility map below `ACA₀` [DM, §4.6, §8.5, §8.6, §8.9, §9.12]:
- strict `ω`-model separation chain `Id <_ω WKL <_ω TJ` and `Id <_ω RT²_2 <_ω TJ` (`zoo_omegaModel_separations`, derived from `not_modelsProblem_rec_rt2_2` and `exists_turingIdeal_models_rt2_not_jump` together with `not_RCA0_entails_RT2_2` and `not_RCA0_RT2_entails_ACA0` via `modelsProblem_rt_iff_modelsRT` [DM, Thm. 8.2.2, Cor. 8.2.3, Thm. 8.3.1, Cor. 8.3.2]);
- `≤_c`/`≤_ω`-incomparability between `WKL` and `COH`: `Problem.wkl ≰_c Problem.coh` [DM, Cor. 4.2.7] and `Problem.wkl ≰_ω Problem.coh` (`wkl_not_omegaModelReducible_coh`, via PA avoidance of `COH` [DM, Prop. 8.6.3, Cor. 4.6.15]), together with `Problem.coh ≰_ω Problem.wkl` (`coh_not_omegaModelReducible_wkl`, via `exists_low_scottSet` from `SecondOrderArithmetic §3.2` and a computable `COH` instance whose solutions satisfy `Y' ≫ ∅'` [DM, Thm. 8.4.13, Cor. 8.4.14], strengthening `COH ≰_c WKL` / finite-application exclusion [DM, Cor. 4.5.6]);
- `SRT²₂` and `COH` as the CJS decomposition of `RT²₂` over `RCA₀` and via `RT²_k ≤_W SRT²_k * COH`, with `SRT²₂ → BΣ⁰₂` (Cholak–Jockusch–Slaman; Chong–Lempp–Yang for `D²₂ → BΣ⁰₂`) separating `RT²₂` and `SRT²₂` from pure `IΣ⁰₁`.

*Needs:* 0.2, 1.4, 4.1; SecondOrderArithmetic §3.1, §3.2, §3.3.

### Examples

- Every standard principle formalized across combinatorics, logic, countable algebra, and real analysis in Layers 1–3 lands cleanly in one of four equivalence/zoo tiers over `RCA₀`: `RCA₀` (`IVT`, `RT¹_k`), `WKL₀` (completeness, prime ideals, Heine–Borel, EVT, uniform continuity), `ACA₀` (`KL`, `RT³₂`, maximal ideals, vector space bases, Bolzano–Weierstrass), or strictly intermediate (`BΣ⁰₂`/`RT¹`, `COH`, `SRT²₂`, `RT²₂`).

### Dependencies

Layer 0 (`≤_c`, `≤_W`, `≤_ω`), Layers 1–3 reversals, and `SecondOrderArithmetic` Layer 3 (`not_RCA0_entails_WKL`, `not_WKL0_entails_ACA0`).

---

## Scope and ownership

This roadmap is part of the `math.LO` hierarchy for formalizing reverse mathematics over [SecondOrderArithmetic](../SecondOrderArithmetic/README.md) and [ComputabilityTheory](../ComputabilityTheory/README.md).

- **Owned by `ReverseMathematics`:** external `Problem` and reducibility framework (`≤_c`, `≤_sc`, `≤_W`, `≤_sW`, `≤_ω`, `P * Q`), `BΣ⁰₂` combinatorial reversals (consuming `sigma0kBound` from `SecondOrderArithmetic`), internal and external combinatorial reversals (`KL`, `RT^n_k`, `SRT²_k`, `D²_k`, `COH`, `IPHP`, `PART`, Cholak–Jockusch–Slaman `SRT²_k → BΣ⁰₂`, Chong–Lempp–Yang `D²₂ → BΣ⁰₂` / `SRT²_k ↔ D²_k`, CJS decomposition, Seetapun's theorem), countable first-order syntax/Lindenbaum/Gödel completeness inside `M`, countable commutative rings and vector spaces inside `M`, real-analysis reversals (`MCT`, `LUB`, `BW`, `IVT`, `HB`, `EVT`, uniform continuity), and the Big Three / Zoo syntheses.
- **Consumed from `SecondOrderArithmetic`:** monadic `SecondOrder.BoundedFormula L` (`Formula L`, `BareFormula L`) / `SecondOrder.Model N` over `L2`, `RCA0`, `WKL0`, `ACA0`, `omegaModel`, `recModel`, `CodedSet`, `IsTuringIdeal`, `IsScottSet`, `IsJumpIdeal`, internal pairing/finite-set/function/sequence/tree coding, Low Basis & Cone Avoidance Basis theorems, PA/`DNC₂`, separations of `RCA₀`/`WKL₀`/`ACA₀`, coded `ℤ`/`ℚ`/`ℝ` (`CodedReal`, `CodedRealSeq`), and coded open/closed sets and continuous functions (`4.4`).
- **Consumed from `ComputabilityTheory`:** `Set.oracle`, `Set.join`, `Set.jump`, `Set.Low`, `TuringReducible`, `TauCeti.Oracle.Single.Code` / `Code.eval`, and `TauCeti.ArithmeticalHierarchy`.
- **Not in scope (left to dedicated follow-on roadmaps):** stronger subsystems (`ATR₀`, `Π¹₁-CA₀`, `ACA₀⁺`), `Π¹₁` conservation results (Harrington's theorem `WKL₀` over `RCA₀`, CJS/Chong–Slaman–Yang conservation results for `RT²₂`), CJS `low₂` solutions via effective forcing (`DM, §7.5, Thm. 8.5.8`), Liu's theorem (`RT²₂ ⊬ WKL₀`), zoo principles outside the `RT²`/`COH`/`SRT²` spine (`ADS`, `CAC`, `EM`, `TT²`, Hindman's theorem, `WWKL`, `RRT`, `AMT`, `FIP`), Peano ODEs, Brouwer/Schauder fixed point theorems, separable Hahn–Banach theorem, and compact metric spaces / `C([0,1])` measures.

## Exact supplier contracts

### From Mathlib

- `ComputablePred`, `REPred`, `RecursiveIn`, `ComputableIn`, `TuringReducible`, `TuringEquivalent`, `Encodable`, `Primcodable`, `List.IsPrefix` (`Mathlib/Computability/`, `Mathlib/Logic/Encodable/`, `Mathlib/Data/List/Infix.lean`).
- Algebra, order, and equivalence infrastructure: `CommRing`, `Field`, `Ideal`, `IsDomain`, `AddCommGroup`, `Module`, `RingEquiv`, `LinearEquiv`, `IsPreorder`, `AntisymmRel`, `Equivalence`, `Trans`, and `List.TFAE`.
- Basic `Set`, `Fin`, `Nat`, `Bool`, `List` infrastructure.

### From Tau Ceti (`ComputabilityTheory`)

- `Set.oracle`, `Set.turingReducible_empty_iff` (`TauCeti/Computability/TuringDegree.lean`).
- `Set.join`, `Set.turingReducible_join_left`, `Set.turingReducible_join_right`, `Set.join_turingReducible_iff` (`TauCeti/Computability/Join.lean`).
- `Set.jump`, `Set.turingReducible_jump`, `Set.not_jump_turingReducible` (`TauCeti/Computability/Jump/Basic.lean`).
- `Set.Low`, `Set.low_iff_jump_turingReducible`, `Set.not_low_jump` (`TauCeti/Computability/Jump/Low.lean`).
- `TauCeti.Oracle.Single.Code`, `TauCeti.Oracle.Single.Code.eval`, `TauCeti.Oracle.Single.Code.subst`, `eval_subst`, `encodeCode` (`TauCeti/Computability/SingleOracle/Code.lean`, `SingleOracle/Substitution/Basic.lean`) and `evalStage` / `evaln_eq_some_of_eqOn` (`SingleOracle/Stage.lean`, `SingleOracle/Evaln.lean`, `SingleOracle/Agreement.lean`).
- `TauCeti.Approximation.Converges`, Limit Lemma (`TauCeti.Approximation.computableIn_jump_iff_exists_converges` in `TauCeti/Computability/Approximation/Jump.lean`, and `TauCeti.ArithmeticalHierarchy.isDelta_two_mem_iff_exists_converges` in `Hierarchy/Limit.lean`, `ComputabilityTheory §4.3`).
- `TauCeti.ArithmeticalHierarchy.IsSigma`, `IsPi`, `IsDelta` (`TauCeti/Computability/Hierarchy/Basic.lean`, `Hierarchy/Post.lean`).

### From `SecondOrderArithmetic` (`TauCetiRoadmap.SecondOrderArithmetic.Suggested`)

- `SecondOrder.BoundedFormula`, `SecondOrder.Formula`, `SecondOrder.BareFormula`, `SecondOrder.Sentence`, `SecondOrder.Theory`, `SecondOrder.Model`, `SecondOrder.BoundedFormula.Realize`, `SecondOrder.BareFormula.Realize`, `SecondOrder.CodedSet`, `L2`, `L2.numOfNat`, `L2.lt`, `L2.bAllN`, `L2.bExN`, `SecondOrder.BoundedFormula.IsSigma00`, `IsArithLevel`, `IsSigma0`, `IsPi0`, `IsArithmetical`.
- `SecondOrder.Sentence.Realize` (`M ⊨ φ`), `SecondOrder.Theory.Model` (`M ⊨ T`), `SecondOrder.Theory.Entails`, `SecondOrder.Theory.EntailsTheory`, `omegaModel`, `recModel`, `RCA0`, `WKL`, `WKL0`, `ACA0`, `pi0kInd`, `boundInstance`, `sigma0kBound`, `delta0kCA`, `sigma01Sep`, `SecondOrder.Model.satisfies_indInstance`, `SecondOrder.Model.satisfies_boundInstance`, `SecondOrder.Model.satisfies_caInstance`, `SecondOrder.Model.satisfies_deltaCAInstance`, `SecondOrder.Model.satisfies_sepInstance`, `SecondOrder.Model.satisfies_WKL`, `SecondOrder.CodedSet.IsNatSeq`, `SecondOrder.CodedSet.IsNatTree`, `SecondOrder.CodedSet.IsInfiniteNatTree`, `SecondOrder.CodedSet.IsFinitelyBranchingTree`, `SecondOrder.CodedSet.IsNatPath`, `SecondOrder.CodedSet.IsBinaryTree`, `SecondOrder.CodedSet.IsInfiniteBinaryTree`, `SecondOrder.CodedSet.IsPath`.
- `IsTuringIdeal`, `IsScottSet`, `IsJumpIdeal`, `REC`, `ARITH`, `IsTree`, `IsInfiniteTree`, `IsFinitelyBranching`, `IsBinaryTree`, `IsInfiniteBinaryTree`, `IsPath`, `IsNatPath`, `encodeTree`, `encodeNatTree`, `pathSet`.
- `L2.pair`, `L2.ExtendsSeq`, `L2.IsIncSeq`, `SecondOrder.Model.IsCodedFun`, `SecondOrder.Model.IsCodedFun2`, `SecondOrder.CodedSet.Infinite`, `L2.RepresentsFiniteSet`, `L2.CodesFiniteSet`, `L2.IsSeqCode`, `L2.SeqAt`, `L2.IsBinarySeqCode`, `L2.IsSeqPrefix`, `models_WKL0_of_models_ACA0`, `omegaModel_models_RCA0_iff`, `omegaModel_models_WKL0_iff`, `omegaModel_models_ACA0_iff`, `exists_infinite_binaryTree_no_computable_path`, `low_basis_theorem`, `cone_avoidance_basis_theorem`, `IsPAOver`, `IsDNC2`, `isPAOver_iff_exists_computableIn_DNC2`, `exists_low_scottSet`, `not_RCA0_entails_WKL`, `not_WKL0_entails_ACA0`, `models_WKL0_iff_sigma01Sep`, `models_ACA0_iff_sigma01CA`.
- Layer 4 coded reals: `L2.IsPowTwo`, `L2.RatRep`, `L2.RatEq`, `L2.IsCodedRat`, `SecondOrder.CodedReal` (`LE`/`LT`), `SecondOrder.CodedReal.Eq`, `SecondOrder.CodedReal.Le`, `SecondOrder.CodedReal.Lt`, `SecondOrder.CodedReal.DistLeInv`, `SecondOrder.CodedReal.equivalence_eq`, `SecondOrder.CodedRealSeq`, `SecondOrder.CodedRealSeq.nth`, `SecondOrder.CodedRealSeq.ConvergesTo`.

## References

- **[S]** S. G. Simpson, *Subsystems of Second Order Arithmetic*, 2nd ed., Perspectives in Logic, Cambridge University Press, 2009. Material in scope covers Chapters II.6–9, III.2, III.4–5, III.7–8, IV.1–3, IV.6, and IV.10.
- **[DM]** D. D. Dzhafarov and C. Mummert, *Reverse Mathematics: Problems, Reductions, and Proofs*, Theory and Applications of Computability, Springer, 2022. Material in scope covers Chapters 3.1–3.8, 4.1–4.6, 6.1, 6.5, 8.1–8.6, 8.9, 9.12, 10.2–10.5, and 11.3.
- **[BR]** V. Brattka and T. Rakotoniaina, "On the uniform computational content of Ramsey's theorem", *J. Symbolic Logic* 82 (2017), no. 4, 1278–1316.
- **[BP]** V. Brattka and A. Pauly, "On the algebraic structure of Weihrauch degrees", *Log. Methods Comput. Sci.* 14 (2018), no. 4, 4:1–4:36.
- **[BGP]** V. Brattka, G. Gherardi, and A. Pauly, "Weihrauch complexity in computable analysis", in *Handbook of Computability and Complexity in Analysis*, Springer, 2021, 367–417.
