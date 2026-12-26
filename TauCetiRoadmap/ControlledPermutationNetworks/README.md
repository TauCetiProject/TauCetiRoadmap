# Roadmap: controlled permutation networks

**Summary.** This is general mathematics, written for the tables of permutations with borrowed bits that the formal proofs of three arithmetic statements use, each stated given named inputs: for an elliptic curve over ℚ, that every zero of its completed L-function lies on the central line Re s = 1 (ZerosOfEllipticLFunctions) and that its rank equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and for an abelian variety over a number field, that its Tate–Shafarevich group is finite (TateShafarevichFiniteness). Its tables reach those statements through the ExtractionOfGaussianFlags family, by way of its Parts V and VI; no arithmetic statement is proved here.

It develops the group theory of permutations of bit strings built from controlled gates, and the theory of rearrangeable networks of switches. For a set W of positions, Bits(W) is the set of maps W → 𝔽₂. The objects are the permutations of Bits(W) that act within a set of positions, toggles of one bit controlled by a function of the other bits (the NOT, CNOT and Toffoli gates among them), and permutations of a product S × X controlled by a scratch coordinate s ∈ S. A word of gates *borrows* a bit when it restores that bit whatever the values of all the bits. A *network* on a finite set is a sequence of layers of disjoint transpositions, fixed in advance; it realises the products obtained by using or skipping each transposition, and it is *rearrangeable* when it realises every permutation.

The headline theorems:

- *Generation.* Let W be finite with n ≥ 1 elements. A product of permutations of Bits(W), each acting within fewer than n of the bits, is even. The NOT, CNOT and Toffoli gates of W generate the symmetric group of Bits(W) when n ≤ 3 and its alternating group when n ≥ 4; with one borrowed bit they give every permutation of Bits(W).
- *Rearrangeable networks.* For n ≥ 1, every finite set of at most 2^n points carries a rearrangeable network of depth 2n − 1. On n bits every permutation is a product of 2n − 1 toggles, of the bits n, …, 2, 1, 2, …, n in the order in which they act, each controlled by the other bits; after a normalisation this is a rearrangeable network on N = 2^n points with N log₂ N − N + 1 switches, against the lower bound ⌈log₂ N!⌉ for every rearrangeable network on N points.
- *Borrowed bits.* For m ≥ 3, on 2m − 1 bits the toggle of one bit controlled by the product of m others is a word of 4(m − 2) Toffoli gates in which the remaining m − 2 bits are borrowed; for k ≥ 5, on k + 2 bits the toggle controlled by the product of k bits is a word of 8(k − 3) Toffoli gates with one borrowed bit.
- *Tables.* Let A be a set of at most 2^m addresses, S a finite scratch set whose size is divisible by 2^(m(m+1)), and X a set of at most 2^n points, n ≥ 1. For every family (π_a)_(a∈A) of permutations of X there is one sequence of (2n − 1)(m + 1)(2m + 1) permutations of S × X, each permuting the scratch alone or permuting X under the control of the scratch, such that every (s, x) ↦ (s, π_a(x)) is the ordered product of a subsequence that omits only permutations of the scratch alone.

It builds on Mathlib's permutations and signs, Hall's theorem, Galois fields and Lagrange interpolation. FiniteTwoTransitiveGroups gives the 3-transitivity of the affine group of 𝔽₂^n, which turns one 3-cycle made of gates into all of them; the comparator networks of ComparisonSortingAndSelection, realised in Tau Ceti, are read here as rearrangeable networks; and the words of gates are read as circuits of BooleanCircuitsAndBitArithmetic.

## How to read the build

Layer 1 below sets up bit strings, permutations acting within a set of positions, copies, relabellings and descent to a finite set. Layer 2 defines toggles, controlled toggles of a bit and scratch-controlled permutations. Layer 3 writes toggles controlled by many bits as short words of Toffoli gates with borrowed bits; it needs only 2.2. Layer 4 proves parity and generation: gates on fewer bits are even, NOT and CNOT gates give the affine group, and with Toffoli gates every even permutation from four bits on; its generation theorem uses Layer 3. Layer 5 halves a permutation of Y × 𝔽₂ through a perfect matching, builds rearrangeable networks of depth 2n − 1, their form on bit strings, the switch counts and the lower bound, and the factorisations additive in an address and compatible with a partition; it needs Layers 1 and 2 only and can be built beside Layers 3 and 4. Layer 6 defines words of address-selected gates and decoders and compiles an additive layer through a decoder. Layer 7 constructs decoders by interpolation along lines over a field of characteristic 2 and turns every table of permutations into a word of polynomial length. Layer 8 compares the networks of Layer 5 with comparator networks and the words of Layers 2–4 with Boolean circuits.

## Conventions

- **Bits.** 𝔽₂ = {0, 1} with addition modulo 2 (Mathlib `ZMod 2`). For a set W of positions, called bits, Bits(W) = 𝔽₂^W, the maps W → 𝔽₂. x(u) is the bit of x at u, x|I the restriction of x to I ⊆ W, and e_u the string whose only 1 is at u. For a finite set A and a ∈ A, δ_a ∈ 𝔽₂^A is the indicator of a. For W = {1, …, n} a string is written x(1)x(2)⋯x(n).
- **Permutations and products.** Sym(Z) is the group of permutations of Z (Mathlib `Equiv.Perm Z`), with gh = g ∘ h, Mathlib's multiplication: in a product g_1 g_2 ⋯ g_L the last factor acts first. A *word of length L* in a set Γ of permutations is a product g_1 ⋯ g_L with every g_i ∈ Γ; the empty word is 1. Witness: on W = {1, 2}, with g the NOT of bit 1 and h the CNOT of bit 2 controlled by bit 1, gh sends 00 to 10 while hg sends 00 to 11.
- **Logarithms.** log is the logarithm to base 2 (Mathlib `Real.logb 2`), ⌈log m⌉ is `Nat.clog 2 m`, and N = 2^n.
- **Gates.** The toggles T_(u,f), the C^k-NOT gates and the gates of W are defined in 2.2; borrowed bits at the head of Layer 3; switches, layers and networks in 5.2; gate families, words of gate families and decoders in 6.1 and 6.2.
- **Lean.** `Suggested.lean` states the headline theorems. There a bit string on W is an element of `Bits W`, the maps `W → ZMod 2`; a switch is a two-element `Finset`, a layer a finite set of switches and a network a list of layers. The layers below name the declarations of that file at the sections that state them.
- **Sources.** Shende, Prasad, Markov and Hayes (arXiv version 4), Barenco et al. (arXiv version 1), Pippenger (technical report) and Kannan (arXiv version 4) are cited by their numbered statements and printed pages. OAI26lib is the formal library of the public repository openai/math at commit 25d68c0, folder lean/OAI/NumberTheory, machine-written and unrefereed; it is cited by file, below EllipticRank/XTR/Lookup unless the path begins ShaFiniteness, and by declaration name in plain type. It locates forms of statements; no route below rests on it.

## Layer 1: bit strings and permutations acting within a set

Permutations of Bits(W) that touch only a given set of positions, their transport along injections and relabellings, and the permutation a map induces on a finite set of positions it respects.

### 1.1 Maps acting within a set; extension

Let W be a set and I ⊆ W. A map f : Bits(W) → Bits(W) *acts within* I (`ActsWithin I f`) if

- (B1) f(x)(u) = x(u) for every x and every u ∉ I, and
- (B2) x|I = y|I implies f(x)|I = f(y)|I.

P_I ⊆ Sym(Bits W) is the set of permutations acting within I. For g ∈ Sym(Bits I) the *extension* ĝ is the permutation of Bits(W) with ĝ(x)|I = g(x|I) that fixes every bit outside I.

Prove:

- If f acts within I and I ⊆ J ⊆ W, then f acts within J. A composite of maps acting within I acts within I, and the inverse of a permutation acting within I acts within I. So P_I is a subgroup of Sym(Bits W).
- g ↦ ĝ is an injective group homomorphism Sym(Bits I) → Sym(Bits W) with image P_I. For g ∈ P_I, (B2) defines a permutation ḡ of Bits(I) with g(x)|I = ḡ(x|I), and g is the extension of ḡ.
- P_∅ = {1} and P_W = Sym(Bits W).

Route: the first two claims are direct. Let g be a permutation acting within I. (B1) for g at the string g^(−1)(w) gives g^(−1)(w)(u) = w(u) for u ∉ I. For (B2), let x|I = y|I and let z agree with g^(−1)(x) on I and with y off I. By (B2) for g, g(z)|I = x|I = y|I, and by (B1) g(z) = z = y off I; so g(z) = y and g^(−1)(y)|I = z|I = g^(−1)(x)|I. The extension of a permutation satisfies (B1) and (B2), and the extension of gh is ĝĥ. For g ∈ P_I, each element of Bits(I) is a restriction (extend it by 0 off I), so (B2) defines ḡ; the map defined in the same way by g^(−1), which acts within I, is its inverse, and g is the extension of ḡ by (B1). Injectivity: ĝ determines g on all restrictions, which are all of Bits(I). (Written here. OAI26lib: ShaFiniteness/Flags/Gate.lean, Based and Gate with its group structure, for W = ℕ: maps acting within a set, inverses, and the group of permutations of finite width.)

*Needs:* Mathlib `Equiv.Perm`, `ZMod`.

**Checks.**

- On W = {1, 2} the exchange of the two bits, x(1)x(2) ↦ x(2)x(1), acts within {1, 2} and within none of {1}, {2} and ∅.
- (B1) alone does not make a subgroup isomorphic to Sym(Bits I). On W = {1, 2} the permutations fixing bit 2 are four: the identity, the NOT of bit 1, the toggle x ↦ x + x(2)·e_1 and their product. Only the first two act within {1}, matching the two permutations of Bits({1}); the toggle fails (B2), since its new value at bit 1 depends on bit 2.

### 1.2 Permutations of finite width

Let W be a set. Prove: the permutations of Bits(W) that act within some finite I ⊆ W form a subgroup FW(W) of Sym(Bits W), the *permutations of finite width*. It is the union of the subgroups P_I over the finite I ⊆ W, and this union is directed: P_I ∪ P_J ⊆ P_(I∪J). If W is finite, FW(W) = Sym(Bits W). If W is infinite, the permutation x ↦ x + 1 that changes every bit is not in FW(W).

Route: by 1.1, P_I ⊆ P_(I∪J) ⊇ P_J and each P_I is a subgroup, so the directed union is a subgroup; for finite W take I = W. When W is infinite, x ↦ x + 1 violates (B1) for every finite I, at a bit outside I. (Written here. OAI26lib: ShaFiniteness/Flags/Gate.lean, Gate and its group structure, for W = ℕ.)

*Needs:* §1.1; §1.3 (for the Check only).

**Checks.**

- For W = ℕ, the permutation x ↦ x + x(5)·e_0, which changes bit 0 exactly when bit 5 is 1, lies in P_({0, 5}) and so in FW(ℕ). The permutation x ↦ x + 1 does not, and neither does the relabelling σ♯ of 1.3 for the permutation σ of ℕ that exchanges 2j and 2j + 1 for every j: it sends e_(2j) to e_(2j+1), so it fails (B1) at bits outside any finite I.

### 1.3 Copies along injections and relabellings

Let W be a set. For an injection e : I → W and g ∈ Sym(Bits I), the *copy* e_*(g) of g along e is the permutation of Bits(W) with e_*(g)(x)(e(i)) = g(x ∘ e)(i) for i ∈ I that fixes the bits outside e(I). A permutation σ of W acts on bit strings by σ♯(x) = x ∘ σ^(−1).

Prove:

- e_* is an injective group homomorphism Sym(Bits I) → Sym(Bits W) with image P_(e(I)). When e is the inclusion of a subset I ⊆ W, e_* is the extension g ↦ ĝ of 1.1.
- σ ↦ σ♯ is an injective group homomorphism Sym(W) → Sym(Bits W), and σ♯(e_u) = e_(σ(u)).
- σ♯ e_*(g) (σ♯)^(−1) = (σ ∘ e)_*(g) for every injection e : I → W, every g ∈ Sym(Bits I) and every σ ∈ Sym(W).

Route: transport 1.1 along the bijection e : I → e(I). For the identity, evaluate both sides at a string x and the bit σ(e(i)): the left side gives g(x ∘ σ ∘ e)(i), the right side the same; at a bit σ(u) with u ∉ e(I) both sides give x(σ(u)). (Written here. OAI26lib: Lookup/Local.lean, localize, copies along an injection, and move, relabellings.)

*Needs:* §1.1.

**Checks.**

- Direction of σ♯. On W = {1, 2, 3} with σ(1) = 2, σ(2) = 3, σ(3) = 1, σ♯(e_1) = e_2: the bit at 1 is moved to σ(1). The rule x ↦ x ∘ σ would give e_3, reverses products (it is a right action), and turns the conjugation identity into one with (σ^(−1) ∘ e)_*(g) on the right.

### 1.4 Descent to a finite set

Let W be a set and s ⊆ W finite. A permutation g of Bits(W) *descends* to s if for all x and y, g(x)|s = g(y)|s exactly when x|s = y|s.

Prove:

- If g descends to s, exactly one ḡ ∈ Sym(Bits s) satisfies g(x)|s = ḡ(x|s) for all x. Its extension g_s (1.1), the *action of g on s*, lies in P_s and agrees with g on the bits of s: g_s(x)|s = g(x)|s.
- Every g ∈ P_s descends to s, with g_s = g.
- A permutation g descends to s as soon as g(x)|s depends only on x|s.
- If g and h descend to s, so do gh and g^(−1), with (gh)_s = g_s h_s and (g^(−1))_s = (g_s)^(−1). So the permutations descending to s form a subgroup of Sym(Bits W), and g ↦ g_s is a homomorphism from it onto P_s.

Route: the condition says that x|s ↦ g(x)|s is a well-defined injective map of the finite set Bits(s), hence a permutation ḡ; then 1.1. If g(x)|s depends only on x|s, the induced map of Bits(s) is onto because g is, so it is injective, Bits(s) being finite. For products, gh(x)|s = ḡ(h̄(x|s)) and g^(−1)(x)|s = ḡ^(−1)(x|s). (Written here. OAI26lib: Lookup/Local.lean, Pres, descent to a finite set, and lock, the action g_s, defined there when the whole set of positions is finite.)

*Needs:* §1.1.

**Checks.**

- On W = {1, 2} the toggle x ↦ x + x(2)·e_1 descends to {2}, with the identity as its action there, and not to {1}: the strings 00 and 01 agree on {1}, and their images 00 and 11 do not. It descends to {2} without acting within {2}, since it changes bit 1.

### Examples

On W = {1, 2, 3}, the permutation x ↦ x + x(2)x(3)·e_1, which 2.2 calls the Toffoli gate of bit 1 controlled by bits 2 and 3, acts within {1, 2, 3} and within no smaller set; it descends to {2, 3}, with the identity as its action, and to {1, 2, 3}, with itself as its action. Its copy along the injection {1, 2, 3} → {1, …, 5}, i ↦ i + 2, is x ↦ x + x(4)x(5)·e_3, the Toffoli gate of bit 3 controlled by bits 4 and 5.

### Dependencies

Mathlib only: `Equiv.Perm`, `ZMod`. Sections 1.2, 1.3 and 1.4 each need 1.1. The Check of 1.2 uses 1.3.

## Layer 2: toggles and controlled permutations

Toggles of a two-sided product, toggles of one bit controlled by the others, and permutations of a product controlled by a scratch coordinate.

### 2.1 Toggles of Y × 𝔽₂

Let Y be a set. For z : Y → 𝔽₂ the *toggle* τ_z ∈ Sym(Y × 𝔽₂) is τ_z(y, b) = (y, b + z(y)). Prove: z ↦ τ_z is an injective group homomorphism from the additive group 𝔽₂^Y onto the subgroup of the permutations of Y × 𝔽₂ that keep the first coordinate, and each τ_z is an involution.

Route: τ_z τ_(z′) = τ_(z+z′) by computation. A permutation that keeps the first coordinate permutes each set {y} × 𝔽₂, and the only permutations of 𝔽₂ are its two translations. (Written here. OAI26lib: Lookup/Bisect.lean, toggle, toggles of X × ℤ/2.)

*Needs:* Mathlib `Equiv.Perm`, `ZMod`.

**Checks.**

- For Y = {0, 1}, the four toggles are the four permutations of Y × 𝔽₂ keeping the first coordinate; the exchange of (0, 0) and (1, 0) keeps the second coordinate instead and is no toggle.

### 2.2 Controlled toggles of a bit; NOT, CNOT and Toffoli gates

Let W be a set and u ∈ W. For f : Bits(W ∖ {u}) → 𝔽₂ the *toggle of u controlled by f* is T_(u,f)(x) = x + f(x|(W ∖ {u}))·e_u (`controlledToggle u f`; it is an involution, made a permutation by Mathlib `Function.Involutive.toPerm`). For k distinct bits v_1, …, v_k ≠ u (the *controls*), the *C^k-NOT* of u by v_1, …, v_k is T_(u,f) with f(x) = x(v_1)⋯x(v_k) (`controlledNot u C`, for the set C of the controls): it exchanges x and x + e_u for the strings x with x(v_1) = ⋯ = x(v_k) = 1 and fixes the others. The cases k = 0, 1, 2 are the *NOT*, the *CNOT* and the *Toffoli gate* of u. The *gates of W* are the NOT, CNOT and Toffoli gates with target and controls in W (`gates W`; the Toffoli gates of W form `toffoliGates W`).

Prove:

- Under the bijection Bits(W) → Bits(W ∖ {u}) × 𝔽₂, x ↦ (x|(W ∖ {u}), x(u)), the toggle T_(u,f) is τ_f of 2.1. So T_(u,f) T_(u,f′) = T_(u,f+f′), and the toggles of u form a subgroup of Sym(Bits W) isomorphic to the additive group 𝔽₂^(Bits(W ∖ {u})).
- If f depends only on the bits of a set V ⊆ W ∖ {u}, then T_(u,f) acts within V ∪ {u}. In particular a C^k-NOT acts within its k + 1 bits.

Route: direct computation; for the second claim, (B1) holds since only bit u changes, and (B2) since the change at u is read from the bits of V. (Written here.)

*Needs:* §§1.1 and 2.1; Mathlib `Function.update`, `Function.Involutive.toPerm`.

**Checks.**

- On three bits the Toffoli gate of u by v and w exchanges the two strings with x(v) = x(w) = 1 and fixes the other six.
- The control must not read the target: the map x ↦ x + x(u)·e_u sends both strings that differ only at u to the string with 0 at u, so it is not a permutation. This is why f is a function on Bits(W ∖ {u}).

### 2.3 Controlled permutations and scratch moves

Let S and X be sets. For q : S → Sym(X), the *S-controlled permutation* ctl(q) ∈ Sym(S × X) is (s, x) ↦ (s, q(s)(x)) (Mathlib `Equiv.prodCongrRight`). For g ∈ Sym(S), the *scratch move* is g × id_X ∈ Sym(S × X) (Mathlib `Equiv.prodCongr` with the identity of X).

Prove:

- q ↦ ctl(q) is an isomorphism from the product group Sym(X)^S onto the subgroup of the permutations of S × X that keep the first coordinate.
- g ↦ g × id_X is a group homomorphism Sym(S) → Sym(S × X), injective when X is nonempty.
- (g × id_X)^(−1) ctl(q) (g × id_X) = ctl(q ∘ g).
- The toggles of 2.1 are the case X = 𝔽₂, with q(y) the translation by z(y).

Route: direct computation, as in 2.1 with Sym(X) in place of 𝔽₂: (s, x) goes to (g(s), x), then to (g(s), q(g(s))(x)), then to (s, q(g(s))(x)). (Written here. OAI26lib: Lookup/Compile.lean, dirty, scratch moves as a homomorphism, with the controlled permutations defined beside it.)

*Needs:* §2.1; Mathlib `Equiv.prodCongrRight`, `Equiv.prodCongr`.

**Checks.**

- Direction of the conjugation. For S = {0, 1, 2} and g(s) = s + 1 modulo 3, the conjugate (g × id_X)^(−1) ctl(q) (g × id_X) applies q(1) = (q ∘ g)(0) on {0} × X, not q(2) = (q ∘ g^(−1))(0).

### Examples

On W = {1, 2}, the toggles of bit 2 are four: the identity, the NOT of bit 2, the CNOT of bit 2 controlled by bit 1, and the toggle controlled by f(x) = x(1) + 1, which exchanges 00 and 01. Each is an involution, and the four form a group isomorphic to 𝔽₂^2.

### Dependencies

Layer 1 (2.2 uses 1.1). Within the layer, 2.2 and 2.3 use 2.1. Mathlib: `Equiv.Perm`, `ZMod`, `Function.update`, `Function.Involutive.toPerm`, `Equiv.prodCongrRight`, `Equiv.prodCongr`.

## Layer 3: toggles controlled by many bits, with borrowed bits

Throughout this layer the bits named are distinct elements of a finite set W, and T_(t,f) is as in 2.2. In formulas a bit stands for its value, and a function on Bits(W) that does not depend on the target t is read as a function of the other bits. A bit is *borrowed* by a word if the word, as a permutation of Bits(W), restores that bit for every value of every bit; the word may change it on the way.

### 3.1 Doubling

Let b and t be bits and f, g : Bits(W) → 𝔽₂ functions that depend on neither b nor t. Prove:

- T_(t,g·b) T_(b,f) T_(t,g·b) T_(b,f) = T_(t,f·g), and the product in which the two kinds of factors alternate the other way, T_(b,f) T_(t,g·b) T_(b,f) T_(t,g·b), is also T_(t,f·g). In both words b is borrowed.

Route: only b and t change, and no factor changes f or g. In the first word, acting from the right: b ↦ b + f; t ↦ t + g·(b + f); b ↦ b; t ↦ t + g·(b + f) + g·b = t + f·g. In the other: t ↦ t + g·b; b ↦ b + f; t ↦ t + g·b + g·(b + f) = t + f·g; b ↦ b. (Barenco et al., Lemma 7.3, p. 19, has this shape for gates with many controls; the statement and route here are written for toggles controlled by arbitrary functions.)

*Needs:* §2.2.

**Checks.**

- Computed on all 64 strings of six bits, for 200 random pairs f, g of functions of the four bits other than b and t, in both alternations.
- With f = g = 1 the identity reads T_(t,b) T_(b,1) T_(t,b) T_(b,1) = T_(t,1): two CNOT gates and two NOT gates make the NOT of t, with b borrowed.

### 3.2 The ladder

Let m ≥ 3, with controls v_1, …, v_m, borrowed bits c_1, …, c_(m−2) and a target c_(m−1) = t. Let A_1 be the Toffoli gate of c_1 by v_1, v_2, and for 2 ≤ j ≤ m − 1 let A_j be the Toffoli gate of c_j by v_(j+1), c_(j−1). Put L_k = A_k A_(k−1) ⋯ A_2 A_1 A_2 ⋯ A_k, a word of 2k − 1 gates. Prove:

- L_k adds v_1 ⋯ v_(j+1) to c_j for each j ≤ k and fixes every other bit.
- L_(m−1) L_(m−2), a word of 4(m − 2) Toffoli gates, is the C^m-NOT of t by v_1, …, v_m, and c_1, …, c_(m−2) are borrowed by it. So on 2m − 1 or more bits a C^m-NOT is a word of 4(m − 2) Toffoli gates on 2m − 1 of them.
- In particular, if W has at least 2m − 1 elements, every C^m-NOT of W is a word of 4(m − 2) Toffoli gates of W on its target, its m controls and m − 2 further bits, and these further bits are borrowed (`exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card`).

Route: induction on k. L_1 = A_1 adds v_1v_2 to c_1. L_k = A_k L_(k−1) A_k: the first A_k to act adds v_(k+1)·c_(k−1) to c_k; L_(k−1) adds Δ_j = v_1 ⋯ v_(j+1) to c_j for j ≤ k − 1, values that depend on the controls only, which no gate changes; the second A_k adds v_(k+1)·(c_(k−1) + Δ_(k−1)); in total c_k gains v_(k+1)·Δ_(k−1) = Δ_k. Then L_(m−1) L_(m−2) adds 2Δ_j = 0 to c_j for j ≤ m − 2 and Δ_(m−1) = v_1 ⋯ v_m to t. (Barenco et al., Lemma 7.2, p. 18, for n ≥ 5 bits and 3 ≤ m ≤ ⌈n/2⌉, that is 2m − 1 ≤ n, with the remark after its proof that the bits not involved may be in any state and are reset; the induction is written here.)

*Needs:* §2.2.

**Checks.**

- Computed on all states for m = 3, …, 7 on 2m − 1 bits, with 4, 8, 12, 16 and 20 gates, together with the claim on every L_k.
- For m = 3 the word is A_2 A_1 A_2 A_1 on five bits. Dropping the second factor L_(m−2) = A_1 leaves L_2, which is not the C³-NOT: it also adds v_1v_2 to the borrowed bit c_1.

### 3.3 One borrowed bit

Let k ≥ 3, with controls v_1, …, v_k, a target t and one further bit b. Put k_1 = ⌈(k + 1)/2⌉ and k_2 = k − k_1. Prove:

- For k ≥ 5, the C^k-NOT of t by v_1, …, v_k is a word of 8(k − 3) Toffoli gates on these k + 2 bits, with b borrowed.
- For k = 3 and k = 4 the same construction writes it as a word of 4 and of 10 Toffoli gates on the k + 2 bits, with b borrowed. So for every k ≥ 3 the C^k-NOT on k + 2 bits is a word of Toffoli gates on them with one borrowed bit.
- In particular, for k ≥ 5, if W has at least k + 2 elements, every C^k-NOT of W is a word of 8(k − 3) Toffoli gates of W on its target, its k controls and one further bit, which is borrowed (`exists_toffoli_word_controlledNot_of_add_two_le_card`).

Route: 3.1 with f = v_1 ⋯ v_(k_1) and g = v_(k_1+1) ⋯ v_k writes the C^k-NOT with two C^(k_1)-NOTs of b and two C^(k_2+1)-NOTs of t, the latter with controls v_(k_1+1), …, v_k, b. A C^(k_1)-NOT of b needs k_1 − 2 borrowed bits for 3.2, and v_(k_1+1), …, v_k, t are k_2 + 1 ≥ k_1 − 2 bits it does not involve; a C^(k_2+1)-NOT of t needs k_2 − 1, and v_1, …, v_(k_1) are k_1 ≥ k_2 − 1 such bits. For k ≥ 5, k_1 ≥ 3 and k_2 ≥ 2, so 3.2 applies to both kinds and the count is 2·4(k_1 − 2) + 2·4(k_2 − 1) = 8(k − 3). For k = 3 all four gates are Toffoli gates; for k = 4 the two gates of b are words of 4 by 3.2 and the two gates of t are Toffoli gates. The split k_1 = ⌈(k + 1)/2⌉ is chosen here so that for k ≥ 5 both kinds of gate have at least three controls. (Barenco et al., Corollary 7.4, p. 20: for n ≥ 7 bits, the C^(n−2)-NOT by 8(n − 5) Toffoli gates, the statement for k = n − 2 ≥ 5; Lemma 7.3, p. 19, for the shape.)

*Needs:* §§3.1 and 3.2.

**Checks.**

- Computed on all states for k = 3, …, 9 on k + 2 bits, in both alternations of 3.1: 4, 10, 16, 24, 32, 40 and 48 gates (for k = 5: k_1 = 3, k_2 = 2).
- The construction does not give 8(k − 3) below k = 5: at k = 3 that count is 0, while a word of no gates is the identity; at k = 4 the construction gives 10, while the count 8 is attained by another word: with A the Toffoli gate of t by b, v_1, C that of b by t, v_2, D that of t by v_3, v_4 and B = C D C, the word (A B)² of 8 gates is the C⁴-NOT, computed on all 64 strings, and no word of fewer than 8 Toffoli gates on the six bits is the C⁴-NOT (exhaustive search). For k = 3 no word of fewer than 4 Toffoli gates on the five bits is the C³-NOT (exhaustive search).

### Examples

For k = 5 on seven bits, the C⁵-NOT of t is two C³-NOTs of b by v_1, v_2, v_3, each a ladder of 4 gates borrowing one of v_4, v_5, t, and two C³-NOTs of t by v_4, v_5, b, each a ladder of 4 gates borrowing one of v_1, v_2, v_3: 16 gates in all.

### Dependencies

Layer 2 (2.2 only). Within the layer, 3.3 uses 3.1 and 3.2. No library input beyond Layer 2.

## Layer 4: parity and generation

The sign of gates acting on fewer bits than the string, the affine group made of NOT and CNOT gates, and generation by NOT, CNOT and Toffoli gates.

### 4.1 Parity

Let W be finite with n = |W| ≥ 1. Prove:

- Every permutation of Bits(W) acting within a set I ⊆ W with I ≠ W is even (Mathlib `Equiv.Perm.sign` is 1; `sign_eq_one_of_actsWithin`), so every product of such permutations is even.
- A C^k-NOT of W is even if k ≤ n − 2, and a transposition, hence odd, if k = n − 1.

Route: put J = W ∖ I ≠ ∅. Transport along the bijection Bits(W) → Bits(J) × Bits(I), which keeps the sign (Mathlib `Equiv.Perm.sign_permCongr`): by 1.1 the permutation becomes (y, z) ↦ (y, ḡ(z)), whose sign is sign(ḡ)^(2^|J|) (Mathlib `Equiv.Perm.sign_prodCongrRight`), which is 1 since 2^|J| is even. A C^k-NOT acts within k + 1 bits (2.2), and a C^(n−1)-NOT exchanges exactly two strings. (Shende et al., Lemma 11, p. 8: a circuit on n wires with no gate on all n wires computes an even permutation.)

*Needs:* §§1.1 and 2.2; Mathlib `Equiv.Perm.sign`, `Equiv.Perm.sign_permCongr`, `Equiv.Perm.sign_prodCongrRight`.

**Checks.**

- Computed for n = 1, …, 5: the C^k-NOT is odd exactly when k = n − 1.
- The 24 permutations of Bits({1, 2, 3}) acting within each of the three sets of two bits, 67 permutations in all, are even. The three groups meet pairwise in the group of order 2 of the permutations acting within the common bit, and all three in the identity: 3·24 − 3·2 + 1 = 67.
- The hypothesis I ≠ W is needed: on W = {1, 2} the exchange of the two bits acts within W only and is the transposition of 01 and 10.

### 4.2 The affine group

Let W be finite and regard Bits(W) as an 𝔽₂-vector space. A permutation of Bits(W) is *affine* if it is x ↦ A(x) + c with A an 𝔽₂-linear automorphism of Bits(W) and c ∈ Bits(W). Prove:

- The CNOT of u controlled by v is the transvection x ↦ x + x(v)·e_u, whose matrix in the basis (e_w) is the identity plus the elementary matrix at the place (u, v); the NOT of u is the translation by e_u.
- The words in the CNOT gates of W are exactly the linear automorphisms of Bits(W), and the words in the NOT and CNOT gates of W are exactly the affine permutations.

Route: affine permutations form a subgroup and the gates are affine. Conversely, the translation by c is the product of the NOT gates of the bits where c is 1. A linear automorphism has a matrix of nonzero determinant, and Mathlib's `Matrix.diagonal_transvection_induction_of_det_ne_zero` writes it as a product of an invertible diagonal matrix and transvections; over 𝔽₂ the only invertible diagonal matrix is the identity, and a transvection (`Matrix.TransvectionStruct`) with off-diagonal entry c at (u, v) is the identity for c = 0 and the CNOT of u controlled by v for c = 1. (Shende et al., Lemma 7, p. 7, for the linear part; the affine form is written here.)

*Needs:* §2.2; Mathlib `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `Matrix.TransvectionStruct`, `Matrix.toLin'`.

**Checks.**

- On two bits the affine group has 4·6 = 24 elements and is all of Sym(Bits {1, 2}).
- On three bits the Toffoli gate is not affine: it fixes six of the eight strings, while the fixed points of an affine permutation form an empty set or an affine subspace, of size a power of 2.

### 4.3 Generation

Let W be finite with n = |W| ≥ 1. Prove: for n ≤ 3 every permutation of Bits(W), and for n ≥ 4 every even permutation of Bits(W), is a word in the NOT, CNOT and Toffoli gates of W (all choices of target and controls). So these gates generate Sym(Bits W) for n ≤ 3 and the alternating group of Bits(W) (Mathlib `alternatingGroup`) for n ≥ 4 (`closure_gates_eq_top`, `closure_gates_eq_alternatingGroup`). The standing hypothesis n ≥ 1 excludes only a case in which the first statement holds: for W empty, Bits(W) is one point.

(Shende et al., Theorem 33, p. 17, with Lemma 11, p. 8, for the inclusion in the alternating group.)

Route, for n ≥ 4. By 4.1 every word in the gates is even. Name four of the bits 1, 2, 3, 4. The C^(n−2)-NOT of a bit t controlled by all bits except t and one bit w is a word of Toffoli gates: it is a Toffoli gate for n = 4, and for n ≥ 5 it is 3.3 with k = n − 2 ≥ 3 and w borrowed. It exchanges p with p + e_t and p + e_w with p + e_w + e_t, where p is the string that is 1 exactly at the controls. Conjugating it by an affine permutation α, which is a word in NOT and CNOT gates by 4.2, gives the double transposition (α(p), α(p + e_t))(α(p + e_w), α(p + e_w + e_t)); choosing the linear part of α to send e_t, e_w to any two linearly independent vectors u, v and α(p) = a, every product (a, a + u)(a + v, a + u + v) is a word in the gates. Take g = (0, e_1)(e_2, e_1 + e_2) and h = (0, e_3)(e_4, e_3 + e_4): then gh = (0 e_3 e_1)(e_2, e_1 + e_2)(e_4, e_3 + e_4), so (gh)² is the 3-cycle (0 e_1 e_3). The affine group of Bits(W) is 3-transitive (FiniteTwoTransitiveGroups §2.3), so the conjugates of (gh)² by affine permutations are all the 3-cycles of Bits(W), and the 3-cycles generate the alternating group (Mathlib `Equiv.Perm.closure_three_cycles_eq_alternating`).

Route, for n ≤ 3. The C^(n−1)-NOT is a transposition (4.1). The affine group is 2-transitive (for n = 1 the NOT is the only transposition; for n ≥ 2 by 3-transitivity, FiniteTwoTransitiveGroups §2.3), so the conjugates of this transposition by words in NOT and CNOT gates are all the transpositions, and these generate Sym(Bits W) (Mathlib `Equiv.Perm.closure_isSwap`).

The source's proof, in outline: NOT gates on the bits where π(0) is 1, applied after π, give a permutation fixing 0; such a permutation, any for n = 3 and an even one for n ≥ 4, is written as a word of Toffoli gates, then a word of CNOT gates (a linear map, Shende et al., Lemma 7), then a word of Toffoli gates (its Theorem 31). Words of Toffoli gates give every permutation fixing 0 and the strings with one 1 when n = 3, and every even such permutation when n ≥ 4 (its Theorem 22), through pairs of disjoint transpositions (its Lemma 19), the C^(n−2)-NOT as one such pair (its Lemma 20) and words moving four strings to standard places (its Lemma 21). Its Theorem 31 is stated for n = 3 and n > 4, and its Lemma 20 takes its count from Barenco et al., Corollary 7.4, stated for n ≥ 7; so that proof needs separate arguments for n = 4 (the normal form from its Theorem 22, choosing the first Toffoli word to carry the images of the strings with one 1 to a basis) and for n = 5, 6 (the C^(n−2)-NOT as a word of Toffoli gates by 3.1 and 3.2). The route above avoids the normal form and needs no such case.

*Needs:* §§2.2, 3.3, 4.1 and 4.2; FiniteTwoTransitiveGroups §2.3; Mathlib `alternatingGroup`, `Equiv.Perm.closure_three_cycles_eq_alternating`, `Equiv.Perm.closure_isSwap`.

**Checks.**

- Computed: for n = 1, 2, 3 the gates generate groups of orders 2, 24 and 40,320, that is (2^n)!; for n = 4, 5, by a stabiliser chain, groups of orders 16!/2 and 32!/2.
- On four bits the Toffoli gate of bit 1 controlled by bits 2 and 3 is the double transposition (0110, 1110)(0111, 1111) on the affine plane of strings with x(2) = x(3) = 1, along e_1.
- The bound n ≥ 4 for the alternating group is sharp: for n = 3 the Toffoli gate is a transposition, an odd permutation, so the group generated is all of Sym(Bits W).

### 4.4 One borrowed bit gives every permutation

Let W be finite with n = |W| ≥ 1, w ∉ W and π ∈ Sym(Bits W). Prove: the extension of π to Bits(W ∪ {w}), which acts as π on the bits of W and fixes w, is a word in the NOT, CNOT and Toffoli gates of W ∪ {w}; the bit w is borrowed by it.

By 1.1 these extensions are exactly the permutations of Bits(W ∪ {w}) acting within W. In that form (`mem_closure_gates_of_actsWithin_compl_singleton`): for a finite set W′ of at least two bits and w ∈ W′, every permutation of Bits(W′) acting within W′ ∖ {w} is a word in the gates of W′. The bound |W′| ≥ 2, which is n ≥ 1, excludes only a case in which this holds: for W′ = {w} a permutation acting within ∅ is the identity (1.1).

Route: if n + 1 ≤ 3, by 4.3 for W ∪ {w}. If n + 1 ≥ 4, the extension acts within W ≠ W ∪ {w} (1.1), so it is even by 4.1, and 4.3 applies. (Shende et al., Corollary 13, p. 9: every permutation is computed with at most one wire of temporary storage.)

*Needs:* §§1.1, 4.1 and 4.3.

**Checks.**

- On W = {1, 2, 3, 4} the transposition of the strings 0000 and 0001 is odd, so it is no word in the gates of W (4.1); its extension to five bits is the product of the two transpositions of 00000 with 00010 and of 00001 with 00011 in the order of the bits (1, 2, 3, 4, w), an even permutation, and a word in the gates of the five bits.

### 4.5 Counting words

Prove:

- For a set Γ of b permutations, at most (b + 1)^L permutations are words of length at most L in Γ.
- On n bits there are b = n + n(n − 1) + n(n − 1)(n − 2)/2 ≤ n³ NOT, CNOT and Toffoli gates. So for n ≥ 4 some even permutation of Bits(W), |W| = n, is no word of length less than (log((2^n)!) − 1)/log(b + 1) in them, and this bound is at least ((n − 1)·2^(n−1) − 1)/log(n³ + 1).

Route: a word of length at most L in Γ is a word of length L in Γ ∪ {1}. There are n NOT gates, n(n − 1) CNOT gates and n·(n − 1)(n − 2)/2 Toffoli gates, and n(n − 1)(n − 2)/2 ≤ n²(n − 1). There are (2^n)!/2 even permutations (Mathlib `card_alternatingGroup`), so a length L for which every even permutation is a word of length at most L has (b + 1)^L ≥ (2^n)!/2. Finally (2^n)! ≥ (2^(n−1))^(2^(n−1)), so log((2^n)!) ≥ (n − 1)·2^(n−1), and log(b + 1) ≤ log(n³ + 1). (Shende et al., Lemma 8, p. 7, and Corollary 34, p. 18, in the asymptotic form that worst-case circuits of these gates on n wires need Ω(n·2^n/log n) gates.)

*Needs:* §2.2; Mathlib `card_alternatingGroup`, `Nat.card_perm`, `Real.logb`.

**Checks.**

- With the exact b = 28, 55, 96 for n = 4, 5, 6 the bound is about 8.90, 20.09 and 44.70, so some even permutation is no word of length less than 9, 21 and 45; the weaker closed form gives about 3.82, 9.03 and 20.49.
- For n = 1, 2, 3 there are 1, 4 and 12 gates.

### Examples

On three bits, the exchange of the bits 1 and 2 acts within {1, 2}, so it is even by 4.1: it fixes the four strings with x(1) = x(2) and exchanges 010 with 100 and 011 with 101. It is linear, so by 4.2 it is a word in CNOT gates alone: the CNOT of bit 2 controlled by bit 1, then that of bit 1 controlled by bit 2, then that of bit 2 controlled by bit 1.

### Dependencies

Layers 1–3: 4.1 uses 1.1 and 2.2; 4.2 uses 2.2; 4.3 uses 2.2, 3.3, 4.1, 4.2 and FiniteTwoTransitiveGroups §2.3; 4.4 uses 1.1, 4.1 and 4.3; 4.5 uses 2.2. Mathlib: `Equiv.Perm.sign`, `Equiv.Perm.sign_permCongr`, `Equiv.Perm.sign_prodCongrRight`, `alternatingGroup`, `Equiv.Perm.closure_three_cycles_eq_alternating`, `Equiv.Perm.closure_isSwap`, `Matrix.diagonal_transvection_induction_of_det_ne_zero`, `Matrix.TransvectionStruct`, `Matrix.toLin'`, `card_alternatingGroup`, `Nat.card_perm`, `Real.logb`.

## Layer 5: halving and rearrangeable networks

The halving of a permutation of Y × 𝔽₂ by toggles, rearrangeable networks of depth 2n − 1 built from it, their form as controlled toggles of bit strings, the switch counts, the counting lower bound, and factorisations additive in an address or compatible with a partition.

### 5.1 Halving a permutation of Y × 𝔽₂

Let Y be finite and p ∈ Sym(Y × 𝔽₂). Prove:

- There are l, r : Y → 𝔽₂ such that c = τ_r p τ_l keeps the second coordinate: c(y, b) = (c_b(y), b) with c_0, c_1 ∈ Sym(Y). Then p = τ_r c τ_l.
- If (l, r) is such a pair, so is (l + 1, r + 1); hence for any y_0 ∈ Y one may take l(y_0) = 0.
- If p fixes a point (y_0, b_0), every such pair has l(y_0) = r(y_0); so one may take l(y_0) = r(y_0) = 0, and then τ_l and τ_r fix both points of {y_0} × 𝔽₂.

Route: let t(y) be the set of the first coordinates of p(y, 0) and p(y, 1). For s ⊆ Y, p maps s × 𝔽₂ injectively into (⋃_(y∈s) t(y)) × 𝔽₂, so |s| ≤ |⋃_(y∈s) t(y)|; by Hall's theorem (Mathlib `Finset.all_card_le_biUnion_card_iff_existsInjective'`) some injective g : Y → Y has g(y) ∈ t(y), and g is a bijection as Y is finite. In the language of graphs, the bipartite multigraph with one edge from y to the first coordinate of p(y, b) for each (y, b) is 2-regular, and g is a perfect matching of it. Choose l(y) with p(y, l(y)) = (g(y), β(y)) and put r(g(y)) = β(y). Then c(y, 0) = τ_r(g(y), β(y)) = (g(y), 0), so the points (y, 0) fill Y × {0}, and the bijection c maps Y × {1} onto Y × {1}. For the second claim, τ_(r+1) p τ_(l+1) = τ_1 c τ_1, and τ_1 conjugates c to a permutation that keeps the second coordinate. For the third, c(y_0, b_0 + l(y_0)) = τ_r(p(y_0, b_0)) = (y_0, b_0 + r(y_0)), and its second coordinate is b_0 + l(y_0); then apply the second claim with the constant l(y_0). (Pippenger, Theorem 2.1, pp. 2–3, colours the same 2-regular bipartite multigraph with two colours. OAI26lib: Lookup/Bisect.lean, pairing, the first claim by Mathlib's Hall theorem, and route, the third claim for a permutation of Y × 𝔽₂ less at most one point, with toggles restricted to the complete pairs.)

*Needs:* §2.1; §2.2 (for the first Check only); Mathlib `Finset.all_card_le_biUnion_card_iff_existsInjective'`.

**Checks.**

- For Y = 𝔽₂ and p(y, b) = (b, y), which on bit strings x(1)x(2) is the exchange of two bits, l = r = id_𝔽₂ works: c is the identity on Y × {0} and exchanges (0, 1) and (1, 1). So the exchange of two bits is a word of three CNOT gates: CNOT of bit 2 by bit 1, of bit 1 by bit 2, of bit 2 by bit 1.
- Toggles after p alone do not suffice: with l = 0, τ_r p(y, b) = (b, y + r(b)) keeps the second coordinate only if y + r(b) = b for both y, which is impossible.

### 5.2 Switches, layers and networks

Let X be a finite set. A *switch* is a two-element subset {u, v} of X. A *layer* is a set Λ of pairwise disjoint switches (`IsLayer`), and E(Λ) is the subgroup of Sym(X) generated by the transpositions of its switches (`settings Λ`); its elements are the *settings* of Λ. A *network* on X is a finite sequence (Λ_1, …, Λ_L) of layers; it *realises* the products g_1 g_2 ⋯ g_L with g_i ∈ E(Λ_i) (`Realises`). L is its *depth*, Σ_i |Λ_i| its *number of switches* (`numSwitches`), and it is *rearrangeable* if it realises every permutation of X (`Rearrangeable`).

Prove:

- E(Λ) is abelian with g² = 1 for all its elements g, has order 2^|Λ| (the trivial group when Λ is empty), and its elements are the products of the transpositions of the subsets of Λ, each subset giving a different element.
- Under a bijection X → Y × 𝔽₂ the layer of all the sets {(y, 0), (y, 1)} has the toggles τ_z of 2.1 as its settings.
- If X is the disjoint union of X_0 and X_1 and N_0, N_1 are networks of the same depth L on them, their layerwise union is a network of depth L on X; it realises exactly the permutations that preserve X_0 and X_1 and restrict to permutations realised by N_0 and by N_1. Appending empty layers keeps the realised permutations, and a bijection X → X′ carries networks on X to networks on X′ with the same depth, number of switches and realised permutations, up to conjugation.

Route: the transpositions of disjoint switches commute and have order 2, and distinct subsets give distinct products since they move different points. Settings of layers on disjoint sets commute. (Written here, in switches. Pippenger, Section 1, p. 1, takes a network to be a directed acyclic graph whose edges are counted, and calls its operation rearrangeable when the disjoint paths serving a set of requests may depend on the whole set.)

*Needs:* §2.1; Mathlib `Equiv.swap`, `Subgroup.closure`.

**Checks.**

- The layer {{1, 2}, {3, 4}} has the four settings 1, (1 2), (3 4), (1 2)(3 4). The two switches {1, 2}, {2, 3} are no layer: their transpositions generate Sym({1, 2, 3}), of order 6, which is neither abelian nor of order 2².

### 5.3 Rearrangeable networks of depth 2n − 1

Let n ≥ 1 and |X| ≤ 2^n. Prove: there is a rearrangeable network on X of depth 2n − 1 whose layers have at most 2^(n−1) switches each (`exists_rearrangeable_length_eq`).

Route: induction on n. For n = 1 take the layer {X} if |X| = 2 and the empty layer otherwise. Let n ≥ 2, m = ⌈|X|/2⌉ ≤ 2^(n−1), Y = {1, …, m} and ι : X → Y × 𝔽₂ injective, missing at most one point *. The outer layer Λ consists of the switches ι^(−1)({(y, 0), (y, 1)}) for the y whose two points lie in ι(X). The halves X_b = ι^(−1)(Y × {b}) have at most m ≤ 2^(n−1) points and by induction carry rearrangeable networks of depth 2n − 3 with at most 2^(n−2) switches per layer; their layerwise unions Λ′_1, …, Λ′_(2n−3) are layers on X (5.2). The network is (Λ, Λ′_1, …, Λ′_(2n−3), Λ). Given π, let p be ι π ι^(−1) on ι(X), fixing * if it exists. By 5.1, with its third claim at * when * exists, some l, r give c = τ_r p τ_l that keeps the second coordinate, with l(y_0) = r(y_0) = 0 if * = (y_0, b_0). Then τ_l and τ_r preserve ι(X) and, carried to X, lie in E(Λ); c preserves ι(X) and each Y × {b}, so it restricts to permutations of X_0 and of X_1, which the middle layers realise; and π = τ_r c τ_l carried to X. (Pippenger, Theorem 2.1, pp. 2–3: the recursive construction for connectors, from a colouring of the same 2-regular bipartite multigraph with two colours, counted by edges; Kannan, Section II: the Beneš network of 2 log N − 1 stages on N points, two outer stages joined to two networks on N/2 points, called rearrangeable there. The statement in switches and its route are written here.)

*Needs:* §§5.1 and 5.2.

**Checks.**

- Computed by building the networks of the route, with the least n allowed and no outer switch at an incomplete pair: on 2, 3, …, 8 points one network for each size, independent of the permutation, of depth 1, 3, 3, 5, 5, 5, 5 with 1, 3, 6, 9, 12, 15, 20 switches. For every permutation of sets of 2 to 8 points the route returns settings of that network whose product is the permutation, and for 2 to 7 points the products of all settings are all the permutations.
- On three points, with ι sending 1, 2, 3 to (1, 0), (1, 1), (2, 0), the network is ({1, 2}), ({1, 3}), ({1, 2}): the half {1, 3} of two points costs one switch inside depth 1, the half {2} none.

### 5.4 Bit strings: 2n − 1 controlled toggles

Let W = {1, …, n} with n ≥ 1, and T_(j,h) as in 2.2, for h : Bits(W ∖ {j}) → 𝔽₂. Prove:

- Every π ∈ Sym(Bits W) is π = T_(n,r_n) ⋯ T_(2,r_2) T_(1,h_1) T_(2,l_2) ⋯ T_(n,l_n): 2n − 1 toggles, of the bits n, …, 2, 1, 2, …, n in the order in which they act, each controlled by an arbitrary function of the other n − 1 bits. One may moreover require, for 2 ≤ j ≤ n, that l_j(x) = 0 whenever x(1) = ⋯ = x(j − 1) = 0. The factorisation without the normalisation is `exists_eq_prod_controlledToggle`, on the bits 0, …, n − 1 of `Fin n`, the bit of the step i being `toggleBit n i`.
- So the controlled toggles generate Sym(Bits W); and for any set W′ of bits, the toggles of Bits(W′) controlled by functions of finitely many bits generate the group FW(W′) of 1.2.

Route: induction on n. For n = 1, π is the identity or the NOT, T_(1,h_1) with h_1 constant. For n ≥ 2 apply 5.1 to Bits(W) = Bits({1, …, n − 1}) × 𝔽₂, the last factor being the bit n, with no missing point: τ_z = T_(n,z), and the second claim of 5.1 at y_0 = 0 gives l_n(0) = 0. By induction each c_b is such a product on Bits({1, …, n − 1}), normalised; a toggle of a bit j < n does not change the bit n, so the toggle of j controlled by x ↦ (the function for c_b at b = x(n)) performs the two factorisations together, normalised on each half. For generation, a permutation acting within a finite I is the extension of a permutation of Bits(I) (1.1), and the extension of a toggle of Bits(I) controlled by bits of I is a toggle controlled by bits of I; conversely such toggles act within finite sets (2.2). (Kannan, Section II, describes the network of this shape on N = 2^n points, two outer stages of 2 × 2 switching elements joined to two such networks on N/2 points, 2 log N − 1 stages in all, as the Beneš network, and calls it rearrangeable. The statement for controlled toggles and its route are written here.)

*Needs:* §§1.1, 1.2, 2.2 and 5.1; §5.2 (for the Check only).

**Checks.**

- For n = 2 the factorisation reads π = T_(2,r_2) T_(1,h_1) T_(2,l_2) with l_2(x) = 0 when x(1) = 0. Each toggle of bit j is a setting of the layer of the two switches {x, x + e_j} with x(j) = 0; the network of the three layers of the three toggles, six switches, realises all 24 permutations of Bits({1, 2}), and so does its normalisation, five switches with 32 settings.

### 5.5 Switch counts

Read each toggle T_(j,h) of 5.4 as a setting of the layer of the 2^(n−1) switches {x, x + e_j} with x(j) = 0. Prove:

- The network of 5.4 has (2n − 1)·2^(n−1) switches.
- Under the normalisation of 5.4, the switches of the first toggle of bit j to act (2 ≤ j ≤ n) at the 2^(n−j) pairs with x(1) = ⋯ = x(j − 1) = 0 are never set. The remaining N·log N − N + 1 switches form a rearrangeable network on N = 2^n points.
- Carried along a bijection (5.2): every set of N = 2^n points carries a rearrangeable network of depth 2n − 1 with N·log N − N + 1 switches (`exists_rearrangeable_numSwitches_eq`).

Route: Σ_(j=2..n) 2^(n−j) = 2^(n−1) − 1 switches are never set, and (2n − 1)·2^(n−1) − 2^(n−1) + 1 = n·2^n − 2^n + 1. Every permutation is realised with those switches unset, by 5.4. (Written here.)

*Needs:* §§5.2 and 5.4.

**Checks.**

- For n = 1, 2, 3, 4 the counts are 1, 6, 20, 56 switches and, normalised, 1, 5, 17, 49. For n = 3 the normalised network, 17 switches and 2^17 settings, realises all 40,320 permutations of Bits({1, 2, 3}), computed.

### 5.6 The counting lower bound

Prove: a network with s switches realises at most 2^s permutations, so a rearrangeable network on X has at least ⌈log(|X|!)⌉ switches (`clog_factorial_le_numSwitches`).

Route: the products g_1 ⋯ g_L take at most Π_i |E(Λ_i)| = 2^s values (5.2). (Pippenger, Theorem 2.2, p. 3, the same count for connectors, directed acyclic graphs with N inputs and N outputs realising every one-to-one correspondence by vertex-disjoint paths: at least (N/4)·log N edges for N ≥ 4 a power of 2, from 2^c ≥ N! for c edges; it counts edges, not switches.)

*Needs:* §5.2; §5.5 (for the Check only); Mathlib `Nat.clog`, `Nat.card_perm`.

**Checks.**

- ⌈log N!⌉ = 1, 5, 16 for N = 2, 4, 8, against 1, 5, 17 in 5.5; for N = 2 and 4 the normalised network attains the bound. For N = 16 the bound is 45 against 49.

### 5.7 Factorisations additive in an address

Let G_1, …, G_L be subgroups of Sym(X), each abelian with g² = 1 for all its elements g (as the E(Λ_i) are), A a finite set and (π_a)_(a∈A) a family in the set of products G_1 G_2 ⋯ G_L. Prove:

- There are group homomorphisms φ_i : 𝔽₂^A → G_i with π_a = φ_1(δ_a) ⋯ φ_L(δ_a) for every a ∈ A.
- By 5.3 this applies with L = 2n − 1 to every family in Sym(X) when |X| ≤ 2^n and n ≥ 1, and with L = 0 when |X| ≤ 1. A trivial factor φ_i = 1 may be inserted at any place, so a factorisation of length L gives one of every length L′ ≥ L.

Route: write π_a = g_(1,a) ⋯ g_(L,a) with g_(i,a) ∈ G_i and put φ_i(v) = Π_(a : v(a) = 1) g_(i,a), a product in an abelian group in which every square is 1; so φ_i is a homomorphism and φ_i(δ_a) = g_(i,a). (Written here. OAI26lib: Lookup/Factors.lean, Factors and toggle, additive factorisations and the additive layer of a family of toggles; Lookup/Bisect.lean, factors, the form with 2n layers for |X| ≤ 2^n and n ≥ 0, by the recursion of 5.3.)

*Needs:* §§5.2 and 5.3.

**Checks.**

- The hypothesis g² = 1 is needed: in the cyclic group of order 4 generated by a 4-cycle of Sym({1, 2, 3, 4}), with A = {a} and π_a the 4-cycle, no homomorphism 𝔽₂^A → G_1 sends δ_a to an element of order 4.

### 5.8 Partitions

Let κ : X → Z be a map, |X| ≤ 2^n and n ≥ 1. A permutation π of X *keeps* κ if κ ∘ π = κ, and *respects the fibres* of κ if κ(π(x)) = κ(π(y)) exactly when κ(x) = κ(y). Prove:

- There is a network of depth 2n − 1 whose switches join points of the same fibre of κ and which realises every permutation that keeps κ.
- There are 2(2n − 1) subgroups of Sym(X), each abelian with g² = 1 for all its elements g and consisting of permutations that respect the fibres of κ, whose product contains every permutation that respects them.
- With 5.7, families of permutations that keep κ, or that respect its fibres, factor additively through these groups.

Route: for the first claim apply 5.3 to each fibre, which has at most 2^n points, and take layerwise unions (5.2). For the second, a permutation π that respects the fibres induces a permutation ρ of κ(X) that keeps the size function ω(y) = |κ^(−1)(y)|. Fix bijections ν_y : κ^(−1)(y) → {1, …, ω(y)}. The permutations ρ of κ(X) that keep ω act on X by M(ρ)(x) = ν_(ρ(κ(x)))^(−1)(ν_(κ(x))(x)), and M is a homomorphism into the permutations that respect the fibres, with κ ∘ M(ρ) = ρ ∘ κ. Take for κ(X) and the map ω, a set of at most 2^n points, the network of the first claim: the images M(E(Λ_i)) of its 2n − 1 setting groups are abelian with every square 1, and respect the fibres. Follow them by the 2n − 1 setting groups of the network of the first claim for κ on X. Then π = M(ρ)·(M(ρ)^(−1)π), and the second factor keeps κ. A single switch of M(Λ) need not respect the fibres; only the images M(g) are used. (Written here. OAI26lib: Lookup/Partition.lean, factors_keeps and factors_respects, the forms with 2n and 4n layers; Lookup/Factors.lean, factors_bucket, parallel factorisations on fibres.)

*Needs:* §§5.2, 5.3 and 5.7.

**Checks.**

- Computed for every map κ on sets of at most four points (n = 2): the six groups of the route are abelian with every square 1, respect the fibres, and their product contains every permutation that respects the fibres.
- Keeping and respecting differ: for X = {1, 2, 3, 4} with fibres {1, 2} and {3, 4}, the permutation (1 3)(2 4) respects the fibres and does not keep κ. With the bijections ν numbering each fibre in increasing order, it is M(ρ) for the exchange ρ of the two values of κ, which keeps ω.

### Examples

For X = Bits({1, 2}), with ι reading the second coordinate as bit 2, the network of 5.3 is the network of 5.4: three layers, each of the two switches along one bit (bit 2, then bit 1, then bit 2, in the order of action), six switches. Its normalisation (5.5) drops the switch {00, 01} of the first layer to act.

### Dependencies

Layers 1 and 2: 5.1 and 5.2 use 2.1; 5.4 uses 1.1, 1.2 and 2.2; the first Check of 5.1 uses 2.2. Within the layer, 5.3 uses 5.1 and 5.2, 5.4 uses 5.1 (and 5.2 for its Check), 5.5 uses 5.2 and 5.4, 5.6 uses 5.2 (and 5.5 for its Check), 5.7 uses 5.2 and 5.3, and 5.8 uses 5.2, 5.3 and 5.7. Mathlib: `Finset.all_card_le_biUnion_card_iff_existsInjective'`, `Equiv.swap`, `Subgroup.closure`, `Nat.clog`, `Nat.card_perm`.

## Layer 6: address-selected words and decoders

Families of permutations indexed by addresses in which each step is one fixed permutation, applied or not according to the address, and the compilation of a layer additive in the address through a decoder on a scratch register.

### 6.1 Gate families and words

Let A be a finite set (addresses), S a set (scratch) and X a set (data). A *gate family* is a family (h_a)_(a∈A) in Sym(S × X) of one of two kinds: a *selected move*, h_a = g × id_X for a ∈ A′ and h_a = 1 otherwise, for some g ∈ Sym(S) and A′ ⊆ A; or a *controlled permutation*, h_a = ctl(q) (2.3) for one q : S → Sym(X) and every a. A family (P_a)_(a∈A) is a *word of length L* if P_a = h^(1)_a ⋯ h^(L)_a for gate families h^(1), …, h^(L). For X a single point these are the words of selected moves of S.

Prove:

- The family with every h_a = 1 is a selected move (A′ = ∅), so a word of length L is also a word of every length L′ ≥ L. Concatenating words of lengths L and L′ gives a word of length L + L′, and the inverse family (P_a^(−1))_a of a word of length L is a word of length L, read backwards with inverted gates.
- A word of length L is a sequence of L fixed permutations of S × X, each a scratch move or a controlled permutation, with P_a the ordered product of a subsequence chosen by a. More precisely, a family (P_a)_(a∈A) is a word of length L exactly when there are such a sequence and, for each a, a subsequence that omits only scratch moves, with P_a its ordered product: a controlled permutation is applied at every address, and the address chooses only which scratch moves are applied.
- Carrying along g ↦ g × id_X (2.3) turns a word of selected moves of S into a word of selected moves of S × X of the same length.

Route: direct from the definitions. (Written here. OAI26lib: Lookup/Sequence.lean, Steps, words of gate families, and Click, families with one value other than 1; Lookup/Compile.lean, Gate, the two kinds of gate families.)

*Needs:* §2.3.

**Checks.**

- The family with P_a = g × id_X for every a is a word of length 1 (A′ = A). For A = {a, b} and X nonempty, the family with P_a = g_a × id_X and P_b = g_b × id_X, where g_a and g_b are distinct and both different from 1, is no word of length 1: g ↦ g × id_X is injective (2.3), so P_a and P_b are distinct and both different from 1, while a selected move takes at most one value other than 1, and a controlled permutation the same value at every address. For X empty, Sym(S × X) is trivial, P_a = P_b = 1, and the family is a selected move with A′ = ∅.
- Omitting a controlled permutation is not allowed. For S a single point every scratch move is 1, so every word is one permutation, the same at every address. For A = {a, b} and g ≠ 1 in Sym(X), the family P_a = id_S × g, P_b = 1 is therefore no word of any length, although it is the product of a subsequence of the one-step sequence ctl(s ↦ g) for each address (taken at a, omitted at b).

### 6.2 Decoders and the compilation of an additive layer

An *(m, r)-decoder* for A on S consists of maps ρ_1, …, ρ_r : S → 𝔽₂^A and permutations μ_(i,a) of S (i ≤ r, a ∈ A) such that

- (M1) for each i, (μ_(i,a))_(a∈A) and (μ_(i,a)^(−1))_(a∈A) are words of length m of selected moves of S, and
- (M2) Σ_(i=1..r) ρ_i(μ_(i,a)(s)) = δ_a for every a ∈ A and every s ∈ S.

Prove:

- Let φ : 𝔽₂^A → Sym(X) be a group homomorphism and (ρ, μ) an (m, r)-decoder for A on S. Then (id_S × φ(δ_a))_(a∈A) is a word of length r(2m + 1) in whose controlled permutations ctl(q) every q(s) lies in φ(𝔽₂^A); the scratch is restored whatever its state.
- Hence, if π_a = φ_1(δ_a) ⋯ φ_L(δ_a) for every a ∈ A, for homomorphisms φ_1, …, φ_L : 𝔽₂^A → Sym(X), then (id_S × π_a)_(a∈A) is a word of length L·r(2m + 1) in whose controlled permutations ctl(q) every q(s) lies in one of the groups φ_j(𝔽₂^A).

Route: for each i, Q_i(a) = (μ_(i,a)^(−1) × id_X)·ctl(φ ∘ ρ_i)·(μ_(i,a) × id_X) is a word of length 2m + 1, by (M1) carried along g ↦ g × id_X, and sends (s, x) to (s, φ(ρ_i(μ_(i,a)(s)))(x)) by 2.3. Each Q_i(a) keeps s, so Q_1(a) ⋯ Q_r(a) sends (s, x) to (s, y) with y = φ(ρ_1(μ_(1,a)(s))) ⋯ φ(ρ_r(μ_(r,a)(s)))(x) = φ(Σ_i ρ_i(μ_(i,a)(s)))(x) = φ(δ_a)(x), by (M2), φ being a homomorphism. For the second claim, concatenate the words of the first for φ_1, …, φ_L. (Written here. OAI26lib: Lookup/Sequence.lean, Mask, decoders; Lookup/Compile.lean, query, the word Q_i, and layer and compile, the two claims.)

*Needs:* §§2.3 and 6.1.

**Checks.**

- Computed, with the decoders that 7.2 constructs for m = 1, 2, 3 taken as test data (7.2 rests on 6.2, which does not need it), A of 2^m addresses, X of four points and φ with values in a group of order 4 and exponent 2: for every address and every scratch state the word, of length (m + 1)(2m + 1) = 6, 15, 28, acts on X as φ(δ_a) and restores the scratch.
- If A and S are nonempty, every (m, r)-decoder for A on S has r ≥ 1, since the empty sum is 0 ≠ δ_a. For S empty, (M2) holds vacuously, and so does the compilation, Sym(∅ × X) being trivial.

### Examples

For A = {a} a single address, S a point, r = 1, ρ_1 = δ_a and μ_(1,a) = 1 form a (0, 1)-decoder, and the compiled word for φ is the single controlled permutation ctl(s ↦ φ(δ_a)).

### Dependencies

Layer 2 (2.3). 6.2 uses 6.1.

## Layer 7: decoders by interpolation, and tables of permutations

Decoders from Lagrange interpolation along lines over a finite field of characteristic 2, and the resulting words for every table of permutations.

### 7.1 Decoders over a field of characteristic 2

Let m ≥ 0, K a finite field of characteristic 2 with |K| ≥ m + 2, A a finite set with |A| ≤ 2^m, and S a finite set whose size is divisible by |K|^m. Prove: there is an (m, m + 1)-decoder for A on S.

Route: as |S| = |K^m × T| for a set T, build the decoder on K^m × T and carry it to S along a bijection, which keeps selected moves. Fix an injection a ↦ β(a) of A into the vectors of K^m with entries 0 and 1, and put χ_a(x) = Π_(j=1..m) (x_j if β(a)_j = 1, 1 − x_j otherwise), so that χ_a(β(b)) is 1 if a = b and 0 otherwise. Choose distinct nonzero t_0, …, t_m ∈ K, possible as |K| − 1 ≥ m + 1, and let w_i be the value at 0 of the Lagrange basis polynomial of t_i for these nodes (Mathlib `Lagrange.basis`). For x, y ∈ K^m, t ↦ χ_a(x + t·y) is a polynomial of degree at most m, hence equal to its interpolation at the m + 1 nodes (Mathlib `Lagrange.eq_interpolate`); at t = 0, Σ_i w_i·χ_a(x + t_i·y) = χ_a(x). Let λ : K → 𝔽₂ be 𝔽₂-linear with λ(1) = 1 (Mathlib `Module.Projective.exists_dual_eq_one`). Put ρ_i(y, θ)(b) = λ(w_i·χ_b(t_i·y)) and μ_(i,a)(y, θ) = (y + t_i^(−1)·β(a), θ); the m + 1 maps ρ_i and permutations μ_(i,a) of the decoder are indexed here by the nodes, i = 0, …, m, where 6.2 writes 1, …, r. Then Σ_i ρ_i(μ_(i,a)(y, θ))(b) = λ(Σ_i w_i·χ_b(β(a) + t_i·y)) = λ(χ_b(β(a))) = δ_a(b), which is (M2). μ_(i,a) is the product over j of the translation by t_i^(−1) in the coordinate j, selected on the addresses with β(a)_j = 1, and μ_(i,a)^(−1) = μ_(i,a) because K has characteristic 2: (M1). (Written here. OAI26lib: Lookup/Line.lean, recover, the interpolation identity at 0, and field_mask, the decoder on K^m × T.)

*Needs:* §§6.1 and 6.2; Mathlib `Lagrange.basis`, `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one`, `CharP`.

**Checks.**

- Computed: (M2) holds at every pair of a scratch state of K^m and an address for (m, |K|) = (1, 4), (2, 8), (3, 16), at 8, 256 and 32,768 pairs, and for the smaller fields (2, 4) and (3, 8) allowed here, at 64 and 4,096 pairs.
- The bound |K| ≥ m + 2 is needed for the route: the field with four elements has three nonzero elements, too few nodes for m = 3.
- For m = 0, K = 𝔽₂ will do: K^0 is a point, the one node t_0 = 1 has w_0 = 1 and χ_a = 1, so each ρ_0 is the constant 1 of 𝔽₂^A, which is δ_a exactly when A = {a}; then |A| ≤ 1 as required.

### 7.2 The decoder over the field with 2^(m+1) elements

Let m ≥ 0, A a finite set with |A| ≤ 2^m and S a finite set whose size is divisible by 2^(m(m+1)). Prove: there is an (m, m + 1)-decoder for A on S.

Route: 7.1 with K the field with 2^(m+1) elements (Mathlib `GaloisField 2 (m + 1)`, of cardinality 2^(m+1) by `GaloisField.card`), which has characteristic 2, at least m + 2 elements, and |K|^m = 2^(m(m+1)). (Written here. OAI26lib: Lookup/Line.lean, mask.)

*Needs:* §7.1; Mathlib `GaloisField`, `GaloisField.card`.

**Checks.**

- For m = 0, 1, 2, 3 the scratch of 7.2 has a size divisible by 1, 2^2, 2^6 and 2^12. By 7.1 a field of 2^k elements with 2^k ≥ m + 2 needs only a multiple of 2^(m·k): for m = 3, k = 3 gives 2^9, while k = 2 is excluded, as 4 < 5.

### 7.3 Tables of permutations

Let m ≥ 0, A a finite set with |A| ≤ 2^m, S a finite set whose size is divisible by 2^(m(m+1)), and X a finite set with |X| ≤ 2^n, n ≥ 1. Prove:

- For every family (π_a)_(a∈A) in Sym(X) there is a rearrangeable network of depth 2n − 1 on X (5.3) such that (id_S × π_a)_(a∈A) is a word of length (2n − 1)(m + 1)(2m + 1) in whose controlled permutations ctl(q) every q(s) lies in the setting group E(Λ_j) of one of its layers. Read as in 6.1: one sequence of (2n − 1)(m + 1)(2m + 1) permutations of S × X, each a scratch move or such a controlled permutation, has every id_S × π_a as the ordered product of a subsequence that omits only scratch moves; the controlled permutations are applied at every address, and the address chooses only which scratch moves are applied (`exists_table_sequence`).
- If every π_a keeps a map κ on X, every q(s) keeps κ, with the same length. If every π_a respects the fibres of κ, every q(s) respects them, with length 2(2n − 1)(m + 1)(2m + 1).
- More generally, the same holds with (m + 1)(2m + 1) replaced by r(2m + 1) for every finite A, S for which an (m, r)-decoder for A on S exists; with 7.1 this allows any S whose size is divisible by |K|^m for a finite field K of characteristic 2 with |K| ≥ m + 2.

Route: 5.3 and 5.7, or 5.8 for κ, give homomorphisms φ_1, …, φ_L into the setting groups with π_a = φ_1(δ_a) ⋯ φ_L(δ_a); then 6.2 with the decoder of 7.2, or of 7.1, for which r = m + 1. (Written here. OAI26lib: Lookup/Compile.lean, lookup, the form with 4n(m + 1)(2m + 1) steps in both partition cases, the 2n layers that keep κ being padded to 4n; Lookup/H.lean, hlookup, the form carried to that library's internal sets.)

*Needs:* §§5.3, 5.7, 5.8, 6.1, 6.2, 7.1 and 7.2.

**Checks.**

- For m = 0 the table has at most one address, and the word is 2n − 1 controlled permutations, each constant in s: the factorisation of π_a by 5.3.
- For n = 1, |X| ≤ 2 and the word has length (m + 1)(2m + 1): one setting group, {1, (x_1 x_2)}, and the decoder selects for each address whether the exchange is applied.
- The scratch is needed because an address may omit only scratch moves. For |S| = 1 every scratch move is 1, so a word is one permutation at every address, and A = {a, b}, m = 1, X = {x_1, x_2}, π_a = 1, π_b = (x_1 x_2) has no word, while |S| = 1 is not divisible by 2^2. If addresses could also omit controlled permutations, no scratch would be needed for small n: for n = 2 and m = 1 the six transpositions of the network ({1, 2}, {3, 4}), ({1, 3}, {2, 4}), ({1, 2}, {3, 4}) on four points, one per step as controlled permutations constant in s, padded by identities to the 18 steps allowed, give all 24 permutations as products of subsequences (computed), with |S| = 1 and 24 > 2^m addresses.

### 7.4 A fixed sequence for a finite set of bit permutations

Let I be a finite set with |I| ≥ 1, ℱ a finite set of permutations of Bits(I), m ≥ 0 with |ℱ|·2^|I| ≤ 2^m, and D a set of m(m + 1) bits outside I. Prove: there is a sequence h_1, …, h_L, L = (2|I| − 1)(m + 1)(2m + 1), of permutations of Bits(D ∪ I) = Bits(D) × Bits(I), each a scratch move of Bits(D) or a Bits(D)-controlled permutation of Bits(I), such that for every g ∈ ℱ and every s ⊆ I to which g descends (1.4), the extension to D ∪ I of the action g_s is the ordered product of a subsequence of h_1, …, h_L.

Prove moreover the refined form, from which the statement above follows: the sequence can be chosen so that each of these subsequences omits only scratch moves of Bits(D), the Bits(D)-controlled permutations being applied for every g and s and the pair (g, s) choosing only which scratch moves are applied. That is, the family of these extensions, indexed by the pairs (g, s) with g descending to s, is a word of length L in the sense of 6.1.

Equivalently, by 1.4: for every g ∈ ℱ, every s ⊆ I and every permutation p of Bits(I) that acts within s and agrees with g on the bits of s, the permutation id × p of Bits(D) × Bits(I) is the ordered product of a subsequence (in the refined form, one that omits only scratch moves); for then g descends to s, since g(x)|s = p(x)|s depends only on x|s, and p = g_s, both acting within s and agreeing with g on s. The refined form, written in this way, is `exists_fixed_sequence`, with D and I disjoint sets.

Route: 7.3 for the addresses A = ℱ × {subsets of I}, so that |A| = |ℱ|·2^|I| ≤ 2^m, the data X = Bits(I) (n = |I|), the scratch S = Bits(D) (|S| = 2^(m(m+1))), and π_(g,s) = g_s when g descends to s, the identity otherwise; the h_j are the permutations of the steps of the word (6.1). (Written here. OAI26lib: Lookup/Local.lean, small_menu, the form inside a larger set U of bits, D ∪ I sitting at fixed positions of U through a relabelling of U (1.3), with words of 4|I|(m + 1)(2m + 1) permutations from a menu of at most that many plus one; Lookup/Rep.lean, scripts, the form carried to that library's internal sets.)

*Needs:* §§1.1, 1.4, 6.1 and 7.3.

**Checks.**

- For I = {1}, ℱ = {NOT} and m = 1 (|ℱ|·2^|I| = 2 ≤ 2), D has two bits and the sequence has (2 − 1)·2·3 = 6 permutations; the NOT descends to ∅ and to {1}, with actions 1 and the NOT, and both extensions are products of subsequences. The word of the Examples of this layer, carried to Bits(D) along a bijection with the field of four elements, with a = (NOT, ∅) and b = (NOT, {1}), is a sequence of the refined form.
- The refined form is stronger. The single controlled permutation (y, x) ↦ (y, NOT x), constant in the scratch y, followed by five identities, meets the first statement for the instance above: take the first step for {1} and omit it for ∅. It fails the refined form: a scratch move commutes with a controlled permutation constant in the scratch, so if every controlled permutation of a sequence is constant in the scratch, every product that omits only scratch moves acts on Bits(I) by one and the same permutation, while the actions 1 and NOT differ.

### Examples

For A = {a, b}, m = 1, K the field with four elements, S = K (|S| = 4 = 2^(1·2)) and X = {1, 2} with π_a = 1 and π_b the exchange, the word of 7.3 has (2·1 − 1)·2·3 = 6 steps: for each of the two nodes, a selected translation of K, a controlled permutation that applies the exchange when the ρ-value at b is 1, and the inverse translation.

### Dependencies

Layers 1, 5 and 6: 7.1 uses 6.1 and 6.2; 7.2 uses 7.1; 7.3 uses 5.3, 5.7, 5.8, 6.1, 6.2, 7.1 and 7.2; 7.4 uses 1.1, 1.4, 6.1 and 7.3. Mathlib: `Lagrange.basis`, `Lagrange.eq_interpolate`, `Module.Projective.exists_dual_eq_one`, `CharP`, `GaloisField`, `GaloisField.card`.

## Layer 8: comparison with comparator networks and circuits

Sorting networks read as rearrangeable networks, and words of gates read as Boolean circuits.

### 8.1 Sorting networks as rearrangeable networks

Let c be a comparator network on N wires in the sense of ComparisonSortingAndSelection §4.1 (Tau Ceti `TauCeti.ComparatorNetwork`) that sorts `Bool`, hence every linear order (ComparisonSortingAndSelection §4.2, Tau Ceti `TauCeti.ComparatorNetwork.sorts_of_sorts_bool`). Replace each comparator (i, j) with i ≠ j by the layer {{i, j}} and drop the comparators (i, i). Prove:

- The resulting network on the wires is rearrangeable.
- So a sorting network on N wires has at least ⌈log N!⌉ comparators (i, j) with i ≠ j, by 5.6; this is the bound that ComparisonSortingAndSelection §4.3 proves through comparison trees for all comparators.
- The odd–even merge sorting network of ComparisonSortingAndSelection §4.5 on 2^h wires, h ≥ 2, gives a rearrangeable network with (h² − h + 4)·2^(h−2) − 1 switches, more than h·2^h − 2^h + 1 for h ≥ 3 and equal to it for h = 2; that number is the count of the normalised network of 5.5, quoted for comparison only.

Route: each comparator (i, j) changes its input x to x ∘ (i j) or to x (Tau Ceti `TauCeti.comparator_eq_ite`), so the output on x is x ∘ ρ with ρ = t_1 ⋯ t_s, t_q the transposition of the q-th comparator if it exchanged its two values and the identity otherwise; ρ is realised by the network of layers. For a permutation π of the wires, the input x = π^(−1), a tuple of distinct values of `Fin N`, is sorted to the identity, so x ∘ ρ = id and ρ = π. (Written here.)

*Needs:* §§5.2 and 5.6; §5.5 (for the comparison in the third claim and the second Check only); ComparisonSortingAndSelection §§4.1, 4.2 and 4.5; Tau Ceti `TauCeti.ComparatorNetwork`, `TauCeti.comparator_eq_ite`, `TauCeti.ComparatorNetwork.apply`, `TauCeti.ComparatorNetwork.Sorts`, `TauCeti.ComparatorNetwork.sorts_of_sorts_bool`.

**Checks.**

- The network (0, 1), (2, 3), (0, 2), (1, 3), (1, 2) of the first Check of ComparisonSortingAndSelection §4.1, read as five switches, realises all 24 permutations of four wires, and ⌈log 24⌉ = 5: it is a rearrangeable network of the least possible number of switches.
- For h = 2, 3, 4 the counts of the odd–even network are 5, 19, 63 switches against 5, 17, 49 in 5.5 and the lower bounds 5, 16, 45.

### 8.2 Words of gates as Boolean circuits

Let k ≥ 1 and W finite. Prove:

- A word of r permutations of Bits(W), each acting within a set of at most k bits, computes a permutation of Bits(W) that has a circuit over B_k (the basis of all Boolean functions of one to k arguments) in the sense of BooleanCircuitsAndBitArithmetic §1.1, with |W| inputs and outputs, at most k·r gates and depth at most r.
- A word of r NOT, CNOT and Toffoli gates has a circuit over B₂ with at most 2r gates.

Route: at a bit of the set I within which a step acts, the new value is one Boolean function of the at most k bits of I (1.1), one gate of B_k; the other bits pass unchanged, as sources. Compose the steps (BooleanCircuitsAndBitArithmetic §§1.3 and 1.4, the second for the bits a step passes unchanged). Over B₂ the NOT and the CNOT are one gate each (¬ and ⊕), and the Toffoli gate two (∧, then ⊕). In the other direction, a word keeps one string of fixed length and computes a permutation, an even one when k < |W| (4.1); a circuit may copy and discard values, while the extra bits of 4.4 and of Layer 3 are borrowed and restored. (Written here.)

*Needs:* §§1.1, 2.2 and 4.1; §5.1 (for the Check only); BooleanCircuitsAndBitArithmetic §§1.1, 1.3 and 1.4.

**Checks.**

- The exchange of two bits is a word of three CNOT gates (5.1), for which the bound is 2r = 6 gates and the route gives 3; it needs none, a circuit whose outputs are its inputs in the other order. The bounds are not exact.

### Examples

The odd–even merge sorting network on four wires, (0, 1), (2, 3), (0, 2), (1, 3), (1, 2), read as five switches, and the normalised network of 5.5 on Bits({1, 2}) both have five switches, the least number ⌈log 24⌉ (5.6). The first decides each exchange by comparing the data; in the second the settings are chosen in advance for the permutation to be realised.

### Dependencies

Layers 1, 2, 4 and 5: 8.1 uses 5.2 and 5.6, and 5.5 for its comparisons; 8.2 uses 1.1, 2.2 and 4.1, and 5.1 for its Check. ComparisonSortingAndSelection §§4.1, 4.2 and 4.5; BooleanCircuitsAndBitArithmetic §§1.1, 1.3 and 1.4. Tau Ceti: `TauCeti.ComparatorNetwork` and its API.

## Downstream consumers

- ExtractionOfGaussianFlagsPartV states the padded, relabelled and internal forms of the tables of Layer 7 that the OAI26lib library uses, and takes from here the copies and descent of 1.3 and 1.4, the controlled permutations of 2.3, the halving of 5.1, the networks and factorisations of 5.3, 5.7 and 5.8, the words and decoders of 6.1 and 6.2, and the decoder and fixed sequence of 7.2 and 7.4. Through it ExtractionOfGaussianFlagsPartVI uses the compiled tables.

## Scope and ownership

This roadmap owns the theory stated above: permutations acting within a set of positions, the extension isomorphism, the group of permutations of finite width, copies, relabellings and descent (Layer 1); toggles, controlled toggles of a bit, the C^k-NOT gates, controlled permutations and scratch moves (Layer 2); toggles controlled by many bits as words of Toffoli gates with borrowed bits (Layer 3); parity, the affine group as words in NOT and CNOT gates, generation by NOT, CNOT and Toffoli gates, one borrowed bit, and the counting bound on word length (Layer 4); the halving of a permutation of Y × 𝔽₂, switches, layers, networks and rearrangeability, the networks of depth 2n − 1, their bit-string form, the switch counts and the counting lower bound, and the additive and partitioned factorisations (Layer 5); gate families, words, decoders and the compilation of an additive layer (Layer 6); decoders by interpolation and tables of permutations (Layer 7); and the comparisons of Layer 8.

Stated elsewhere and cited:

- Comparator networks, the zero–one principle, the comparison-tree bound on their size and the odd–even merge sorting network are stated by ComparisonSortingAndSelection §§4.1–4.3 and 4.5, and the first three are in Tau Ceti (`TauCeti.ComparatorNetwork`, `TauCeti.ComparatorNetwork.sorts_of_sorts_bool`, `TauCeti.ComparatorNetwork.clog_factorial_le_length`). 8.1 reads them and restates none.
- Circuits over a basis, their size, depth, composition and juxtaposition are stated by BooleanCircuitsAndBitArithmetic §§1.1, 1.3 and 1.4, which also owns lookup by an address (BooleanCircuitsAndBitArithmetic §7.1) and its comparator networks on words, batched lookup included (BooleanCircuitsAndBitArithmetic Layers 8–10), whose exchanges are decided by the data. 8.2 turns words of gates into its circuits and restates none of its sections.
- The 3-transitivity of the affine group of 𝔽₂^n is stated by FiniteTwoTransitiveGroups §2.3; 4.3 uses it.
- A finite k-regular bipartite multigraph has a perfect matching for k ≥ 1, and its edge set is the disjoint union of k perfect matchings: GraphConnectivityAndFlows §6.9. The perfect matching 5.1 uses is the case k = 2; 5.1 takes it directly from Mathlib's form of Hall's theorem for a finite index type.
- Mathlib has the sign homomorphism and its values on product and transported permutations, the alternating group and its generation by 3-cycles, the generation of the symmetric group by transpositions, Hall's theorem, the factorisation of invertible matrices through transvections, Galois fields and Lagrange interpolation; they are cited, not restated.

This roadmap does not treat: non-blocking networks; superconcentrators (Pippenger, Section 3); the optimality of the depth 2n − 1; routing algorithms and their running time; synthesis of optimal circuits and the circuit equivalences of Shende et al.; the classification of all sets of reversible gates; catalytic computation with arithmetic instructions; gates on quantum states; exact constants in the gate counts of 4.3.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Logic/Equiv/Defs.lean`: `Equiv.Perm Z`, the group of permutations of Z, with (g * h) x = g (h x).
- `Mathlib/Data/ZMod/Defs.lean`: `ZMod 2`, the field 𝔽₂; Bits(W) is `W → ZMod 2`.
- `Mathlib/Logic/Equiv/Prod.lean`: `Equiv.prodCongrRight` (for a family e of equivalences indexed by the first factor, (a, b) ↦ (a, e a b)), the controlled permutations of 2.3; `Equiv.prodCongr`, the product of two equivalences, which gives the scratch moves g × id_X.
- `Mathlib/GroupTheory/Perm/Sign.lean`: `Equiv.Perm.sign`; `Equiv.Perm.sign_prodCongrRight` (for σ : α → Perm β with α finite, the sign of `prodCongrRight σ` is the product of the signs of the σ k); `Equiv.Perm.sign_permCongr` (transport along an equivalence keeps the sign); `Equiv.Perm.closure_isSwap` (for finite α, the transpositions generate the whole permutation group).
- `Mathlib/GroupTheory/SpecificGroups/Alternating.lean`: `alternatingGroup α`, the kernel of the sign; `Equiv.Perm.closure_three_cycles_eq_alternating` (the 3-cycles generate the alternating group); `card_alternatingGroup` (for nontrivial finite α, its cardinality is |α|!/2).
- `Mathlib/Data/Finite/Perm.lean`: `Nat.card_perm` (the number of permutations of a finite type is the factorial of its cardinality).
- `Mathlib/Combinatorics/Hall/Finite.lean`: `Finset.all_card_le_biUnion_card_iff_existsInjective'` (for a finite index type ι and t : ι → Finset α, every finite s ⊆ ι has |s| ≤ |⋃_(i∈s) t(i)| if and only if some injective f has f(i) ∈ t(i) for all i).
- `Mathlib/LinearAlgebra/Matrix/Transvection.lean`: `Matrix.TransvectionStruct` (a transvection: indices i ≠ j and a scalar c, with matrix 1 + c·E_(ij)); `Matrix.diagonal_transvection_induction_of_det_ne_zero` (a property of matrices over a field that holds for invertible diagonal matrices and transvections and is stable under products of invertible matrices holds for every matrix of nonzero determinant). `Mathlib/LinearAlgebra/Matrix/ToLin.lean`: `Matrix.toLin'`, the linear map of a square matrix acting on column vectors.
- `Mathlib/LinearAlgebra/Lagrange.lean`: `Lagrange.basis s v i`, the Lagrange basis polynomial of the node v i for the nodes v j, j ∈ s; `Lagrange.eq_interpolate` (if v is injective on s and deg f < |s|, f equals its interpolation at the nodes).
- `Mathlib/LinearAlgebra/Dual/Lemmas.lean`: `Module.Projective.exists_dual_eq_one` (for a projective module V over a semifield K and x ≠ 0 in V, some linear form takes the value 1 at x); applied to the 𝔽₂-vector space K and x = 1.
- `Mathlib/FieldTheory/Finite/GaloisField.lean`: `GaloisField p n`, the splitting field of X^(p^n) − X over `ZMod p`; `GaloisField.card` (for n ≠ 0 its cardinality is p^n).
- `Mathlib/Algebra/CharP/Defs.lean`: `CharP K 2`, characteristic 2.
- `Mathlib/Logic/Equiv/Basic.lean`: `Equiv.swap`, transpositions. `Mathlib/Algebra/Group/Subgroup/Lattice.lean`: `Subgroup.closure`.
- `Mathlib/Logic/Function/Basic.lean`: `Function.update`, a function with one value changed. `Mathlib/Logic/Equiv/Basic.lean`: `Function.Involutive.toPerm`, an involution as a permutation; the two define the controlled toggles of 2.2. `Mathlib/Algebra/Group/Submonoid/Basic.lean`: `Submonoid.closure`, whose elements are the words in a set (`Mathlib/Algebra/Group/Submonoid/Membership.lean`: `Submonoid.exists_list_of_mem_closure`), used in 4.4. `Mathlib/Data/Set/Pairwise/Basic.lean`: `Set.PairwiseDisjoint`, used for layers in 5.2.
- `Mathlib/Data/Nat/Log.lean`: `Nat.clog 2 m`, the least k with m ≤ 2^k. `Mathlib/Analysis/SpecialFunctions/Log/Base.lean`: `Real.logb`.

### From Tau Ceti

- `TauCeti/Combinatorics/ComparatorNetwork/Basic.lean`: `TauCeti.ComparatorNetwork n`, lists of pairs of wires; `TauCeti.comparator` and `TauCeti.ComparatorNetwork.apply`, which apply the comparators in the order of the list; `TauCeti.comparator_eq_ite` (a comparator (i, j) returns x when x i < x j and x ∘ (i j) otherwise); `TauCeti.ComparatorNetwork.Sorts` and `TauCeti.ComparatorNetwork.sorts_of_sorts_bool` (a network that sorts `Bool` sorts every linear order).
- `TauCeti/Combinatorics/ComparatorNetwork/ComparisonTree.lean`: `TauCeti.ComparatorNetwork.clog_factorial_le_length` (a network on n wires that sorts `Bool` has at least ⌈log n!⌉ comparators), named in 8.1 for comparison.

### From TauCetiRoadmap.ComparisonSortingAndSelection

- §4.1 (comparator networks on N wires, their output, and the first Check network), §4.2 (the zero–one principle), §4.5 (the odd–even merge sorting network on 2^h wires, standard, with (h² − h + 4)·2^(h−2) − 1 comparators for h ≥ 2). §4.3 (at least ⌈log N!⌉ comparators) is named in 8.1 for comparison.

### From TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

- §1.1 (bases, circuits over a basis with their size and depth; B_r, the basis of all Boolean functions of arity 1 to r, in its Conventions), §1.3 (composition: sizes add, depths add at most), §1.4 (juxtaposition: two circuits on the same inputs side by side).

### From TauCetiRoadmap.FiniteTwoTransitiveGroups

- §2.3, its last bullet: for K = 𝔽₂ and V of finite dimension d, the affine group V ⋊ GL(V) is 3-transitive on the 2^d points of V. 4.3 uses it for V = Bits(W), and its consequence, 2-transitivity on at least three points.

## References

- Vivek V. Shende, Aditya K. Prasad, Igor L. Markov and John P. Hayes, *Synthesis of Reversible Logic Circuits*, arXiv quant-ph/0207001, version 4 (the title of its first page; the arXiv listing titles it *Reversible Logic Circuit Synthesis*); IEEE Transactions on Computer-Aided Design of Integrated Circuits and Systems 22(6) (2003), 710–722. Cited by the numbers of the arXiv version: Lemma 7, p. 7; Lemma 8, p. 7; Lemma 11, p. 8; Corollary 13, p. 9; Lemmas 19 and 20, p. 11; Lemma 21, p. 12; Theorem 22, p. 13; Theorem 31, p. 16; Theorem 33, p. 17; Corollary 34, p. 18.
- Adriano Barenco, Charles H. Bennett, Richard Cleve, David P. DiVincenzo, Norman Margolus, Peter Shor, Tycho Sleator, John Smolin and Harald Weinfurter, *Elementary gates for quantum computation*, arXiv quant-ph/9503016, version 1; Physical Review A 52 (1995), 3457. Cited by the numbers of the arXiv version: Section 7.1, Lemma 7.2, p. 18, with the remark after its proof; Lemma 7.3, p. 19; Corollary 7.4, p. 20. Stated there for quantum networks; the gates here are their permutation case.
- Nicholas Pippenger, *Rearrangeable Circuit-Switching Networks*, Technical Report 92-14, Department of Computer Science, University of British Columbia, June 1992: Theorem 2.1, pp. 2–3; Theorem 2.2, p. 3; Section 3.
- Rajgopal Kannan, *The KR-Benes Network: A Control-Optimal Rearrangeable Permutation Network*, arXiv cs/0309006, version 4; IEEE Transactions on Computers 54(5) (2005), 534–544: Section II.
- OpenAI, formal library of the repository openai/math, commit 25d68c0, folder lean/OAI/NumberTheory (Apache License 2.0): ShaFiniteness/Flags/Gate.lean and EllipticRank/XTR/Lookup/ Bisect.lean, Local.lean, Factors.lean, Partition.lean, Sequence.lean, Compile.lean, Line.lean, H.lean and Rep.lean, at the declarations named above. Machine-written and unrefereed; it locates forms of statements.
