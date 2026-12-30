# Roadmap: Reversible embeddings of finite functions

**Summary.** AND and XOR each map two bits to one. How much information must
we keep alongside the answer to recover the input? AND sends 00, 01 and 10 to
zero. Distinguishing these three inputs takes two extra bits. Each answer of
XOR has just two possible inputs, so one extra bit suffices.

For a function between finite sets the smallest possible auxiliary alphabet
has as many elements as the largest fiber, with size zero for an empty domain.
Call this number the *multiplicity* $\mu$. For a function from $n$ bits to
$m$ bits put $b=\lceil\log_2\mu\rceil$. There exists a bijection realizing the
function with $a$ extra input bits initialized to zero and $k$ auxiliary
output bits exactly when

$$
n+a=m+k \quad\text{and}\quad k\ge b.
$$

The minimum total width is therefore $m+b$. This counts wires over all bijections,
without a gate set or time bound. To keep the answer and restore the input and
workspace, one can add the answer into a separate target and then run the
bijection backwards. The target may start at any value.

The counting argument uses Mathlib's finite combinatorics. Its theory of
permutations gives the extension step. The roadmap on comparison sorting and
selection provides a running example. A comparator forgets which input came
first. Our criterion tells us which registers suffice to make it reversible.
The roadmap on controlled permutation networks studies the implementation
of permutations on such registers.

Layer 1 labels inputs within each fiber. Layer 2 tracks those fibers through
composition. Layer 3 extends the labels to a bijection and finds the exact wire
counts. Layer 4 uses the inverse to restore the work registers.

## Conventions

- Functions are total. Write $F_f(y)=\{x\in X\mid f(x)=y\}$ for the fiber of
  $f\colon X\to Y$ at $y$. In Lean this is the subtype `{x // f x = y}`.
  Counting statements concern finite types, including empty types. An empty supremum
  in the natural numbers is zero.
- An **encoding** of $f$ pairs the answer with a label $g(x)\in G$ so that
  $x\mapsto(f(x),g(x))$ is injective. The auxiliary output is called *garbage*.
  Some values of $G$ may be unused.
- A **completion** realizes $f$ by a bijection $U\colon X\times A\simeq Y\times G$
  and a specified $a_0\in A$. Its first output on $(x,a_0)$ must be $f(x)$.
  Call these inputs the initialized slice. Away from this slice the only
  constraint is bijectivity. A **borrowed** register has a different contract.
  Its initial value is arbitrary and must be returned unchanged.
- A word of width $n$ is a function `Fin n → Bool`. The unique word of width
  zero is the empty word. Write $0^a$ for the all-false word of width $a$.
  Concatenations put the answer first. The separate target in Layer 4 has its
  own wires.

## Layer 1: Encoding finite functions

### 1.1 Counting fibers

Define $\mu(f)=\sup_{y\in Y}|F_f(y)|$ in the natural numbers. Prove the pointwise
bound and the equivalence between $\mu(f)\le k$ and $|F_f(y)|\le k$ for every $y$.
For nonempty $Y$ show that some fiber attains the supremum. Identify $X$ with the
disjoint union of its fibers and deduce

$$
\sum_{y\in Y}|F_f(y)|=|X|,\qquad |X|\le |Y|\,\mu(f).
$$

Prove that $\mu(f)=0$ exactly when $X$ is empty and $\mu(f)\le 1$ exactly when
$f$ is injective. Given equivalences $e\colon X'\simeq X$ and $d\colon Y\simeq Y'$,
identify the fiber of $d\circ f\circ e$ at $d(y)$ with $F_f(y)$ by $e$.
Deduce invariance under both changes of coordinates.

Show that taking the maximum over the image of $f$ and counting by filtering
the input finset gives the same number (`multiplicity_image`). This connects to
the image-based formula in CSLib Reversible. Missing outputs contribute zero.

*Needs:* Mathlib finite subtypes, finite suprema, dependent sums and equivalences.

**Check.** The empty function from the empty set to itself has multiplicity zero.
A constant function to an inhabited type has multiplicity $|X|$, even for empty $X$.

### 1.2 Exactly which alphabets suffice

For a fixed $g\colon X\to G$, show that the pair is injective exactly when $g$
is injective on every fiber of $f$. Prove the existence criterion
(`exists_encoder_iff`)

$$
\bigl(\exists g\colon X\to G,\;x\mapsto(f(x),g(x))\text{ is injective}\bigr)
\quad\Longleftrightarrow\quad \mu(f)\le |G|.
$$

For necessity, restrict $g$ to each fiber. For sufficiency, choose embeddings
$e_y\colon F_f(y)\hookrightarrow G$ and set $g(x)=e_{f(x)}(x)$. Prove the
evaluation rule and show that postcomposing $g$ with an embedding into another
alphabet preserves injectivity of the pair. Deduce that $\mu(f)$ is the least
$k$ admitting an encoding with labels in `Fin k`.

Sharpen this last construction. Enumerate each fiber by its own initial
segment of the naturals, then include that segment in the common label type.
Prove that for every $y$, the labels used over $y$ are exactly the integers
$i$ with $0\le i<|F_f(y)|$. Thus a single encoding also achieves the
per-answer minimum of Yokoyama, Axelsen and Glück, equation (5), on each
attained output.

*Needs:* §1.1, Mathlib finite embeddings and choice.

**Check.** For empty $X$, even empty $G$ works. An injective function with
nonempty domain needs one auxiliary value, which takes zero bits. The Boolean
comparator $s(u,v)=(\min(u,v),\max(u,v))$ has fiber sizes $1,2,0,1$ over
$00,01,10,11$. The swap flag $[u>v]$ separates the two inputs giving $01$.
The flag $[u\ne v]$ fails on that very pair. For AND, assigning label
one to the sole input giving one still permits a three-label encoding, but
that fiber no longer uses the initial segment of length one.

## Layer 2: Sequential composition

### 2.1 Fibers of a composite

For $h\colon Y\to Z$ and $z\in Z$, construct the equivalence

$$
F_{h\circ f}(z)\simeq\coprod_{y\in F_h(z)}F_f(y),
\qquad x\longmapsto(f(x),x).
$$

Prove the forward and inverse evaluation rules. The inverse forgets the
intermediate value. Taking cardinalities gives the sum of the sizes of the
fibers of $f$ indexed by $F_h(z)$. Bound the number of summands and the size of
each summand. For the lower bound include $F_f(y)$ into $F_{h\circ f}(h(y))$.
Deduce (`multiplicity_comp`)

$$
\mu(f)\le\mu(h\circ f)\le\mu(f)\,\mu(h).
$$

Prove equality on the left if $h$ is injective on the image of $f$. Prove
equality on the right if all fibers of $f$ over $Y$ have the same size.
For labels $g$ encoding $f$ and $r$ encoding $h$, prove that
$x\mapsto(g(x),r(f(x)))$ labels the composite. Recover $f(x)$ first and then $x$.

*Needs:* §1.1, §1.2, Mathlib dependent sums and finite sums.

**Check.** Take $f=s$ from the comparator example and $h$ to be XOR. Each
function has multiplicity two. The composite is XOR again. The two fibers
of the composite have sizes $1+1$ and $2+0$, so the product bound of four is
strict. If $h$ is constant on all four pairs, the composite has multiplicity
four even though the comparator alone has multiplicity two.

## Layer 3: Reversible completion and the binary bound

### 3.1 Extension from an initialized slice

Fix $a_0\in A$ and an encoding $x\mapsto(f(x),g(x))$ from §1.2.
If $|X|\,|A|=|Y|\,|G|$, extend **this encoding** to a bijection
$U\colon X\times A\simeq Y\times G$ (`complete_encoder`). Prove both equations

$$
U(x,a_0)=(f(x),g(x)),\qquad U^{-1}(f(x),g(x))=(x,a_0).
$$

Choose any equivalence $E$ of the two products. The maps $x\mapsto E(x,a_0)$
and $x\mapsto(f(x),g(x))$ are injections into the same finite type. Extend the
correspondence between them to a permutation of $Y\times G$ and compose it
after $E$.

Conversely, extract the label $g(x)$ as the second output of any completion
at $(x,a_0)$. Prove that a completion with prescribed first output exists
exactly when the product cardinalities agree and $\mu(f)\le |G|$
(`exists_completion_iff`).

For a nonempty borrowed register $A$ and no other auxiliary output, prove
(`borrowed_iff_bijective`)

$$
\bigl(\exists U\colon X\times A\simeq Y\times A,\;
  \forall x\,a,\;U(x,a)=(f(x),a)\bigr)
\quad\Longleftrightarrow\quad f\text{ is bijective}.
$$

For the forward direction fix a value of $A$ and use both injectivity and
surjectivity of $U$. For the converse pair $f$ with the identity on $A$.
The borrowed-register statement holds for arbitrary types.

*Needs:* §1.2, Mathlib product cardinalities, equivalences and extension of injections.

**Checks.**

- Take $|X|=2$, $|Y|=|A|=1$ and $|G|=3$. The two inputs can receive
  different labels. No bijection exists between the two and three states.
- The comparator can store its swap flag in an initialized bit. If that bit
  must be returned unchanged at every initial value, then $(01,a)$ and
  $(10,a)$ have identical outputs.
- For empty $A$ both products in the borrowed-register statement are empty.
  Even a constant map from two elements to one passes this vacuous test.

### 3.2 Exact wire counts

For $f$ from $n$ bits to $m$ bits, define $b(f)=\lceil\log_2\mu(f)\rceil$
by `Nat.clog 2`. Its argument is positive because every word type is inhabited.
Prove that $b(f)\le k$ exactly when $\mu(f)\le 2^k$. Apply §1.2 to obtain the
criterion for encoding with $k$ auxiliary bits (`encoding_bits_iff`).

For all natural numbers $a,k$, prove that some bijection from pairs of words
of widths $n,a$ to pairs of widths $m,k$ has first output $f(x)$ on
$(x,0^a)$ if and only if (`wires_iff`)

$$
n+a=m+k\qquad\text{and}\qquad b(f)\le k.
$$

Use $2^n\le 2^m\mu(f)\le 2^{m+b(f)}$ to prove $n\le m+b(f)$ before taking a
natural-number difference. Construct a completion at $k=b(f)$ and
$a=m+b(f)-n$ (`optimal_width`). Prove that these values minimize both widths
among all completions. This is the binary bound of Maslov and Dueck,
Theorem 1, with the input count made explicit.

Characterize the case $a=0$. Such a completion exists exactly when $m\le n$
and **every** answer in the whole codomain has $2^{n-m}$ preimages.
With no initialized inputs the specified slice is the whole domain, so the
inverse pairs every answer with every label. Conversely the common fiber size
gives the required encoding.

*Needs:* §1.1, §1.2, §3.1, Mathlib powers, finite function spaces and natural ceiling logarithms.

**Checks.** Duplicating one bit into a two-bit answer needs one initialized bit and
zero garbage bits. Erasing an $n$-bit word to the empty answer needs $n$ garbage
bits and zero initialized bits. The unique map on zero-bit words has width zero.
A constant one-bit function on two input bits has equal fibers over its image
but misses an answer. It needs one initialized bit.

### 3.3 When keeping both labels costs a bit

For composable functions on words prove

$$
b(f)\le b(h\circ f)\le b(f)+b(h).
$$

For the upper bound compare the multiplicity of the composite with
$2^{b(f)}2^{b(h)}$. For the lower bound use §2.1 and the power criterion.
Show equality on the left when $h$ is injective on the image of $f$.

*Needs:* §2.1, §3.2, Mathlib powers.

**Checks.**

- Sort two bits and take XOR as in §2.1. The swap flag and the first sorted
  bit jointly encode the input given the answer. Retaining the first
  **original** bit alone suffices. Thus $1=b(h\circ f)<b(f)+b(h)=2$.
- Compute three-input AND in two stages, $f(u,v,w)=(u\land v,w)$ and
  $h(p,w)=p\land w$. Each stage has multiplicity three. The product rule
  allocates nine possible labels, as in Yokoyama, Axelsen and Glück,
  equation (14). Count the preimages of the final answers directly.
  Seven inputs give zero and one gives one. The optimal encoding therefore
  uses three bits, while reserving nine labels takes four.

## Layer 4: Restoring the work registers

### 4.1 Compute, copy and uncompute

Let $Y$ be an additive group. Commutativity and finiteness are unnecessary.
For any equivalence $U\colon X\times A\simeq Y\times G$, define a permutation
$C_U$ of $(X\times A)\times Y$ by the following three steps
(`cleanTranslation`). For $p\in X\times A$, write $U(p)=(y,g)$.

$$
(p,t)\longmapsto((y,g),t)\longmapsto((y,g),t+y)
\longmapsto(p,t+y).
$$

The last step applies $U^{-1}$ to the first pair. Prove the forward and inverse
rules on every input (`clean_apply`). The inverse sends $(p,t)$ to $(p,t-y)$.
Use **right** addition throughout. For $U$ realizing $f$ at $a_0$, deduce
(`clean_initialized`)

$$
C_U((x,a_0),t)=((x,a_0),t+f(x)).
$$

Prove the inverse formula on this slice and the copy law at $t=0$. Show that
two completions with the same register types and the same prescribed answer
agree after this construction on the initialized slice, even with different
garbage labels. This is the finite-register identity underlying Bennett's
three-stage construction. The target occupies a separate register throughout.

For bit strings, send `false` and `true` to $0$ and $1$ in `ZMod 2` respectively.
Prove that this coordinatewise equivalence takes XOR to addition. Transport
the copy law back to Boolean words and prove that the resulting permutation
is an involution on the **whole** state space.

*Needs:* §3.1, Mathlib additive groups, products of equivalences and integers modulo two.

**Checks.** Copying a one into a target bit initially one gives zero.
In the additive group modulo three, copying one twice into zero gives two.
In a noncommutative test use the symmetric group on three letters in additive
notation with addition interpreted as composition, rightmost map first.
For $t=(0\,1)$ and $y=(1\,2)$, $t+y$ sends zero to one and $y+t$ sends it
to two.

## Worked examples

**AND.** The following table gives a permutation with the input order $(u,v,a)$.
The first output equals $u\land v$ whenever $a=0$. The last two output
bits distinguish inputs with the same answer. The column for $a=1$
fills the four unused words.

| Input pair | Output for a = 0 | Output for a = 1 |
| --- | --- | --- |
| 00 | 000 | 011 |
| 01 | 001 | 101 |
| 10 | 010 | 110 |
| 11 | 100 | 111 |

Check that all eight outputs are distinct. Apply §3.2 to prove minimality.
For input $110$ and separate target $1$, the three stages of §4.1 give
$(110,1)\mapsto(100,1)\mapsto(100,0)\mapsto(110,0)$.

**XOR.** The two-bit permutation $(u,v)\mapsto(u\oplus v,u)$ has inverse
$(s,u)\mapsto(u,s\oplus u)$. Verify both inverse equations. Each answer
has two preimages, so this realizes the minimum with one garbage bit and
no initialized input.

## Scope and ownership

This roadmap covers finite encodings, composition, completion with a prescribed
initialization, optimal wire counts and restoration by inverse computation.
The comparator is a function on pairs. No sorting algorithm is required.
Circuit synthesis, particular gate costs, machine simulation and language
semantics are outside the scope.

The [ControlledPermutationNetworks roadmap, §2.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/70ce0aa1f33745de165fc78eb3321fd70c6639ea/TauCetiRoadmap/ControlledPermutationNetworks/README.md#L148-L163)
studies controlled permutations and conjugation by a scratch move. When $U$
is a permutation, §4.1 specializes that formula to right translations. Here
the input and output register types of $U$ may differ, and the equation on
the specified slice depends only on the answer. Both constructions use
Mathlib directly. Controlled gate generation and synthesis with borrowed
bits belong to ControlledPermutationNetworks.

## Exact supplier contracts

### From Mathlib

- `Fintype.card_subtype` connects subtype cardinalities and finite filters.
  `Finset.sup_le` and `Finset.le_sup` give the bounds on the maximum.
  Use the cardinality of a dependent sum for the fiber identities and
  `Fintype.equivFin` to enumerate each fiber by consecutive natural numbers.
- `Function.Embedding.nonempty_iff_card_le` supplies each fiber embedding.
  `Fintype.card_le_of_injective` gives necessity. `Fintype.equivOfCardEq`
  identifies products of equal size. `Equiv.Perm.exists_extending_pair`
  carries one injection to the other by a permutation of their common codomain.
- `Fintype.card_prod`, the cardinality of a finite function space and
  `Nat.pow_le_pow_iff_right` give the wire equation. `Nat.clog_le_iff_le_pow`
  gives the binary ceiling criterion.
- `Equiv.prodCongr` lifts $U$ to a state with a target.
  `Equiv.prodCongrRight` with `Equiv.addRight` implements controlled right
  addition. The inverse uses group cancellation. `ZMod 2` supplies the
  two-element additive group.

## References

- D. Maslov and G. W. Dueck, [Reversible Cascades With Minimal Garbage](https://www.cs.unb.ca/~gdueck/reversible/MinGarbageTCAD.pdf#page=3),
  Theorem 1, p. 1499, for the sharp Boolean bound in §3.2.
- T. Yokoyama, H. B. Axelsen and R. Glück,
  [Minimizing Garbage Size by Generating Reversible Simulations](https://doi.org/10.1109/ICNC.2012.73),
  equations (5) and (9), pp. 381–382, for per-answer and worst-case sizes.
  Section IV-A, equation (14), p. 384, gives the staged AND example in §3.3.
- M. Soeken, R. Wille, O. Keszocze, D. M. Miller and R. Drechsler,
  [Embedding of Large Boolean Functions for Reversible Logic](https://arxiv.org/pdf/1408.3586#page=2),
  §II.A and Example 1, for the output convention, binary embedding and AND.
- C. H. Bennett, [Logical Reversibility of Computation](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html),
  proof of the simulation theorem, for the compute, copy and reverse stages
  used in §4.1.
- [CSLib Reversible, finite encodings](https://github.com/yokoyama-lab/cslib-reversible/blob/e6be4441d1eca39166a262a54f10850a062c4eb3/CslibReversible/Complexity/Garbage.lean#L172-L346)
  develops `fiberWidth` and `isLeast_garbageCard`. Its maximum over the image
  also works with infinite answer types. The
  [composition results](https://github.com/yokoyama-lab/cslib-reversible/blob/e6be4441d1eca39166a262a54f10850a062c4eb3/CslibReversible/Complexity/GarbageComposition.lean#L115-L173)
  include `card_fiber_comp`, `fiberWidth_comp_le` and `garbageBits_comp_le`.
  These are prior formalizations of parts of Layers 1 and 2 and §3.3.
