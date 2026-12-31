# Roadmap: Exchangeable partitions

**Summary.** Suppose a random partition of the natural numbers has a law
unchanged by every permutation moving finitely many labels. Kingman's
theorem says that each block has a limiting proportion almost surely.
Given the decreasing list of positive proportions, the partition has a
simple sampling rule. Draw independently from boxes of those masses,
put labels drawing the same box together and give each draw from the
remaining mass its own singleton. The law of the proportions is the unique
mixing probability for this construction.

Develop this representation from finite observations. Apply it to the
two-parameter Chinese restaurant process and identify its ranked frequencies
as Poisson–Dirichlet. Extend the representation to invariant measures that
give no mass to the one-block partition and finite mass to each event that
a finite restriction has split. Bertoin's decomposition adds one term for
erosion, the operation of detaching a single label. As an application,
classify sampling-consistent Markov branching trees indexed by every positive
leaf count with no unary branching. Their splitting rules correspond to
nonzero pairs of an erosion coefficient and a paintbox intensity, up to a
common positive factor.

Tau Ceti's de Finetti theorem supplies the representation of a sequence
of random block marks. BellPolynomialsAndRiordanArrays counts partitions
with prescribed sizes. PolyaUrnsAndExchangeableSequences gives the beta
limit for membership in the first block. MarkovBranchingTrees supplies the
labelled root split and the deletion test for the tree application.

Layer 1 constructs laws from finite partitions. Layer 2 proves Kingman's
theorem and its continuity statement. Layer 3 derives the restaurant,
Ewens and stick-breaking laws. Layer 4 returns to Layer 2 to treat infinite
measures. Layer 5 recovers the measure from the tree splitting rules.

## Conventions

- Write $[n]=\{0,\ldots,n-1\}$. A partition is an equivalence relation.
  The universal relation $\top$ is the trivial partition and $\bot$ is
  equality. They coincide on $[0]$ and $[1]$. Write $R_n$ for restriction
  to $[n]$ and $[p]$ for the event $R_n=p$. A law is a probability
  unless a different total mass is specified.
- Write $b(p)$ for the multiset of block sizes, retaining multiplicities.
  Blocks in order of discovery are ordered by their least labels.
  Ranks, labels and box indices start at zero. In a restaurant the first customer
  sits alone. All formulae include the empty restriction unless a lower bound
  on $n$ is given.
- A mass partition $s$ is a decreasing (allowing ties) sequence of
  nonnegative reals of sum at most one. Give this simplex the product
  topology and its Borel sets. Write $d(s)=1-\sum_i s_i$ for dust,
  $\mathbf0$ for all dust and $e=(1,0,\ldots)$ for one box. Integrals of
  nonnegative rates are extended nonnegative integrals.

## Layer 1: Finite laws and exchangeability

### 1.1 Restrictions, finite orbits and cylinders

Use `Setoid ℕ` and `Setoid (Fin n)` for `Part` and `PartN n`. Prove that
the latter is finite and that `blocks` identifies it bijectively with
`Finpartition` of the full finite set. The inverse relates labels belonging
to a common part. Use `Finpartition.mem_part_ofSetoid_iff_rel` and
disjointness to prove both inverse identities. Restriction along an
injection is `Setoid.comap`. Show functoriality and that blocks pull back
to their nonempty preimages. In particular `dropLast` drops any block
emptied by deleting label $n$ from $[n+1]$.

Prove that `sizes` gives the parts of a `Nat.Partition n` and takes every
multiset of positive entries summing to $n$ as a value. Equal size
multisets are equivalent to being related by a permutation (`sizes_eq_iff`).
For surjectivity list the parts and cut consecutive intervals of these
lengths. For the orbit statement match blocks size by size, glue chosen
bijections and use the pullback formula. These finite identifications
are proved here.

Give `Part` the topology induced by its Boolean relation matrix. Prove
it compact metrizable and its Borel σ-algebra equal to the one generated
by `cylinder` (`measurableSpace_eq`). Show that every compatible sequence
of restrictions comes from exactly one partition and every finite partition
extends. The cylinders are nonempty clopen sets forming a countable base.

Route ([B] §2.3, Lemmas 2.5–2.6). Failure of an equivalence axiom is
witnessed on at most three coordinates of the label set, so the matrix image
is closed. Read each pair in a sufficiently long restriction, and extend
a single restriction by fresh singletons. A finite list of pair decisions
can be read at a common level. This proves the base and σ-algebra statements
and identifies the scoped measurable space in the prototype.

*Needs:* Mathlib `Setoid`, `Finpartition.ofSetoid`, `Nat.Partition`, countable products of finite discrete spaces.

**Checks.** At $n=0$ the size multiset is empty. Dropping the last label
of $\{\{0,2\},\{1\}\}$ gives two singletons. Deleting a singleton
from a two-block partition can leave the trivial partition.

### 1.2 Extending finite measures and testing symmetry

Let $a_n(p)\in[0,\infty]$ be weights on labelled partitions of $[n]$.
Assume $a_0(\top)<\infty$ and at every level

$$
 a_n(p)=\sum_{q:\ q|_{[n]}=p}a_{n+1}(q).
$$

Prove that there is a unique finite measure $\mu$ with
$\mu([p])=a_n(p)$ (`existsUnique_extension`), of total mass $a_0(\top)$.
This includes zero and requires no symmetry. For a finite measure prove
that `Invariant`, invariance under pullback by permutations of finite
support, is equivalent to invariance of all the finite weights under
permutations of their labels (`invariant_iff`). Equivalently, restriction
along any injection $[k]\to[n]$ has the same image measure as restriction
to the first $k$ labels.

Route (proved here). Assign mass to finite unions of cylinders by
common refinement. Compatibility gives finite additivity and independence
of the level. A countable cover of one such set by others has a finite
subcover by compactness, giving σ-subadditivity. Apply `AddContent.measure`
on this algebra, then uniqueness on the generating cylinders. A finite
permutation acts inside a sufficiently long prefix, and every injection
of finite label sets extends to a permutation of the larger one after
the standard inclusion.

Prove agreement with Tau Ceti's exchangeable relational law for a
probability family satisfying the symmetry condition. Encode the relation
by one binary symbol and take the images of the finite laws. The
injection identity supplies consistency. The image of $\mu$ on infinite
matrices has the restrictions of `exchangeableRelationalLawEquivInfinite`
by its restriction theorem. Finite matrix cylinders therefore give equal
laws, supported on equivalence relations by §1.1.

*Needs:* §1.1; Mathlib `AddContent.measure`, `AddContent.measure_eq`, `Measure.ext_of_generateFrom_of_iUnion`; Tau Ceti `exchangeableRelationalLawEquivInfinite_law_map_restrict`.

**Checks.** The uniform law on partitions of four labels into two pairs
is invariant but admits no invariant extension to five labels. Such an
extension would almost surely leave two pairs on deletion of **any**
label. Deletion of the last label forces the original sizes to be
$(3,2)$ or $(2,2,1)$, and each has a deletion violating this condition.

### 1.3 Exchangeable partition probability functions

An exchangeable partition probability function (EPPF) assigns to a
multiset $b$ the probability of **one specified** partition of these
sizes. Define `IsEPPF` by nonnegativity, value one on the empty multiset,
value zero on multisets containing a zero and the addition rule for every
multiset $b$ of positive integers

$$
 f(b)=f(b\uplus\{1\})+
 \sum_{j\in b} f((b\setminus\{j\})\uplus\{j+1\}).
$$

Remove one occurrence in each summand and sum over occurrences. Prove
that each such function gives exactly one invariant probability with
$\mu([p])=f(b(p))$, and that a probability is invariant exactly when
it has a unique such function (`existsUnique_of_eppf`,
`invariant_iff_eppf`). For $f(b(p))>0$ the predictive probability of
each particular extension $q$ is $f(b(q))/f(b(p))$.

Route ([P] §2.2, (2.9), p. 43). Classify extensions by the new singleton
or the particular block joined. Apply §1.2 in both directions and use the
orbit and realization results of §1.1. The zero convention fixes values
outside the range of `sizes`. The Lean relation `HasEPPF` converts real
values with `ENNReal.ofReal`, so keep nonnegativity in the uniqueness claim.

*Needs:* §§1.1–1.2.

**Checks.** $f(2,2)=f(2,2,1)+2f(3,2)$. The one-box law has
$f(1,1)=0$, so no predictive ratio is specified at two singletons.

### 1.4 From labelled atoms to size probabilities

For $b$ of positive entries summing to $n$ put $m_j=\#\{i:b_i=j\}$.
Prove the two identities (`card_sizes`, `sizes_law`)

$$
 \#\{p:b(p)=b\}=C(b)=\frac{n!}{\prod_i b_i!\prod_{j\ge1}m_j!},
 \qquad \mathbb P(b(R_n)=b)=C(b) f(b)
$$

for any law of §1.3 in the second identity. Conditional on a size event
of positive probability, the labelled partition is uniform on this orbit.

Route (proved here). Transport the filtered count of
BellPolynomialsAndRiordanArrays §4.2 across `blocks`. Use
`Multiset.bell_mul_eq` for the displayed factor and sum disjoint cylinders.

*Needs:* §§1.1, 1.3; BellPolynomialsAndRiordanArrays §4.2; Mathlib `Multiset.bell_mul_eq`.

**Checks.** $C(\varnothing)=1$, $C(2,2)=3$ and $C(2,1,1)=6$.

## Layer 2: Paintboxes and Kingman's representation

### 2.1 Ranking and the paintbox kernel

Prove that `Mass` is a compact metrizable subspace of $[0,1]^{\mathbb N}$.
The partial sum constraints are closed. Show that dust is measurable.
For a nonnegative sequence $w$ with partial sums bounded by one,
construct `rankMass` by decreasing rearrangement with counting measure,
evaluated at integer ranks. Prove measurability, preservation of total
mass and the characterization
$$
 (\operatorname{rankMass} w)_k>t
 \quad\Longleftrightarrow\quad
 \#\{i:w_i>t\}>k\qquad (t>0).
$$
Thus the output lists all positive entries with multiplicity and uses
zeros for unused positions. Extend by $\mathbf0$ outside the stated domain.

Route (proved here). Convert to extended nonnegative reals. The threshold
sets are finite at positive thresholds, so
`Measure.lt_decreasingRearrangement_iff` gives the characterization
after using the bound one to return to reals. Comparing counts at rational
thresholds gives measurability by countable unions of finite tests.
For each positive value, recover its multiplicity by comparing counts
just below and at that value. Match the positive terms by these finite
fibres, proving equality of sums and the partial sum bound needed to
discharge the guard in `rankMass`.

For $s\in\mathrm{Mass}$ draw independent uniforms on $[0,1)$. Use
successive half-open intervals of lengths $s_i$ as boxes. A label outside
all boxes gets a fresh colour, distinct from all box indices. Let $P_s$
(`paintbox`) be the law of the partition by colour. Prove that
$s\mapsto P_s$ is a measurable probability kernel with invariant values. Define
$K\nu=\int P_s\,\nu(ds)$ by `mixture` and prove the evaluation identity
on measurable sets, including for σ-finite $\nu$.

For a labelled partition $p$, sum over assignments $a$ of each block
to an ordinary box or to dust. Ordinary assignments must be injective
on the blocks they colour, and only singleton blocks may use dust. Prove
(`paintbox_cylinder`)
$$
 P_s([p])=\sum_a\prod_{B\in p}
 \begin{cases}
 d(s)&a(B)=\text{dust},\\
 s_i^{|B|}&a(B)=i .
 \end{cases}
$$

Route ([B] §2.3.2, pp. 98–99, Lemma 2.7, with the assignment sum proved
here). Switching to half-open intervals changes only a countable set of
endpoints, which uniform draws avoid almost surely. The interval tests
are jointly measurable in masses and draws. Take the equality relation
and use §1.1 and measurable integration over the draw sequence. For each
assignment the independent draws give the indicated product, including
repeated dust choices.
Sum the disjoint events over a countable set of assignments. Relabelling
preserves the sum, so §1.2 gives invariance.

*Needs:* §§1.1–1.2; Mathlib `Measure.infinitePi`, `Measure.bind_apply`, measurable integration; Tau Ceti `Measure.decreasingRearrangement`, `Measure.lt_decreasingRearrangement_iff`.

**Checks.** For masses $(1/2,1/4,0,\ldots)$ with dust $1/4$, three
labels give one block with probability $9/64$, a **specified** pair
and a singleton with probability $11/64$, and three singletons with
probability $11/32$. At $\mathbf0$ the partition is $\bot$ almost surely.

### 2.2 Recovering frequencies from samples

For a partition $p$ and label $i$, let $F_i(p)$ be the limit as
$n\to\infty$ of $n^{-1}\#\{j<n:j\sim_p i\}$. Define `HasFrequencies`
to mean that every such limit exists. For ranking keep each frequency
only at the least label of the block. Write $S(p)$ (`ranked`) for the
result, with value $\mathbf0$ if some limit fails to exist.
Prove the sum bound on the retained frequencies by taking finite sums
before passing to the limit. Prove measurability of the existence
event, `blockFreq` (using `limUnder` on convergence and zero elsewhere), and $S$ by the Cauchy criterion,
measurability of limits and the finite least-label tests.

Let $S_n$ rank the block sizes of $R_n$ divided by $n$ and $U_n$ count
its singleton blocks divided by $n$. Use zero at $n=0$. Prove these
statistics measurable. Under $P_s$ prove simultaneously almost surely

- all frequencies exist and $S=s$,
- the block of each $i$ has frequency zero exactly when it is a singleton,
- $S_n\to s$ coordinatewise and $U_n\to d(s)$.

Route ([B] Proposition 2.8(i)–(iii), pp. 99–100, with finite-sample
convergence proved here). Apply the strong law simultaneously to each
box, the dust region and the union of boxes of index at least $m$ for
each $m$. Every positive box appears, and dust labels stay singletons.
For fixed $m$, each positive box before $m$ eventually has at least two
labels. The proportion of extra singletons is bounded by the proportion
in the tail boxes. Their total mass tends to zero as $m$ increases.
For ranks, discard these tail boxes and individual dust singletons.
Restoring them changes each order statistic by at most the largest
restored normalized size, bounded by the tail proportion plus $1/n$.
Sorting a fixed finite vector is continuous, which proves the claim.

*Needs:* §§1.1, 2.1; Mathlib measurable limits; Tau Ceti `strong_law_ae_infinitePi`.

**Checks.** A restriction of the two-equal-box paintbox to two labels
has two singletons with probability $1/2$ despite having no dust.
For the partition into consecutive pairs all frequencies vanish and
$U_n\to0$. Its law as a fixed partition fails invariance.

### 2.3 Kingman's theorem and the joint law

For a probability $\mu$ on partitions prove that invariance is equivalent
to the existence of a unique probability $\nu$ on `Mass` with $\mu=K\nu$
(`kingman`). In this case prove all the conclusions of §2.2 with $s=S(p)$
almost surely. The mixer is $\nu=S_*\mu$, and for measurable $A,B$ prove
the joint identity (`kingman_joint`)
$$
 \mu\{p\in A:S(p)\in B\}=\int_B P_s(A)\,\nu(ds).
$$

Route ([P] Theorem 2.2, pp. 44–45, [B] Theorem 2.1 and proof,
pp. 100–102). For any mixture, §2.2 gives the joint identity by
integration. It recovers the mixer, proving uniqueness. Invariance
follows by integrating the finite tests of §1.2.

For existence, independently mark each block of $p$ by the uniform
draw at its least label. This gives a measurable real sequence. Distinct
blocks have distinct marks almost surely by atomlessness. Conditional on
a fixed partition, a finite vector of marks has one independent uniform
per block meeting those labels. This follows by reindexing distinct
coordinates of the product law, even when the least labels lie outside
the sample. For any permutation of the natural numbers and any finite
prefix there is a finitely supported permutation agreeing on that prefix.
Thus invariance of $\mu$ gives invariance of the mark law under all
permutations by cylinder uniqueness. Its equality partition has law
$\mu$. Apply Tau Ceti's
`ExchangeableLaw.existsUnique_mixingLaw` to the sequence of marks.

For each fixed directing probability $Q$ on $\mathbb R$, let $L_Q$ be
the equality-partition law of independent draws from $Q$. List the
countably many positive point masses and rank them as $s$. Two independent
draws agree outside those points with probability zero by integration of
singleton probabilities. The countable union over pairs is null. The
assignment formula of §2.1 gives $L_Q=P_s$, hence
$L_Q=K(S_*L_Q)$ by §2.2. Integrate **this identity** in the de Finetti
mixture. The map $Q\mapsto L_Q$ is measurable by measurability of the
infinite product law and of equality. Thus the integrated right side is
$K(S_*\mu)$, without a choice of enumeration measurable in $Q$.

*Needs:* §§1.1–1.2, 2.1–2.2; Mathlib `Measure.map_infinitePi_infinitePi_of_inj`, `Measure.map_bind`, `Measure.bind_map`; Tau Ceti `ae_injective_infinitePi`, `Measure.countable_positiveSingletons`, `ExchangeableLaw.existsUnique_mixingLaw`, `measurable_infinitePi_const`.

**Checks.** The equal mixture of the trivial partition and all singletons
has two-label agreement probability $1/2$, as does the two-equal-box
paintbox. Three-label agreement probabilities are $1/2$ and $1/4$.
A single pair statistic cannot identify the mixing law.

### 2.4 Continuity of Kingman's correspondence

For probabilities $\nu_m,\nu$ on `Mass` prove that $\nu_m\Rightarrow\nu$
weakly if and only if $K\nu_m([p])\to K\nu([p])$ for every finite
labelled partition $p$ (`tendsto_iff_cylinders`). Show that cylinder
convergence is weak convergence of the partition laws in the topology
of §1.1.

Route ([P] Theorem 2.3, p. 45, proof here). The probability under
$P_s$ that every prescribed block of $p$ stays together, allowing
distinct blocks to merge, is the product over blocks of size $r\ge2$
of $\sum_i s_i^r$. Indeed disjoint blocks use independent draws.
Singletons impose no condition. For $r\ge2$ the tail starting at $k$
is at most $(k+1)^{1-r}$ by monotonicity and the sum bound. Hence each
factor is continuous. Subtract strict coarsenings by finite induction to
obtain continuity of $P_s([p])$. Test weak convergence against these
bounded functions. The converse follows by §2.3 and compactness of the
space of probabilities on `Mass`, since the continuous map to the product
of cylinder probabilities is injective and the product is Hausdorff.
For laws on partitions use the clopen base and finite unions at common
levels to approximate continuous functions uniformly.

*Needs:* §§1.1–1.2, 2.1, 2.3; Mathlib `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` and compactness of probability measures on compact metrizable spaces.

**Checks.** The paintboxes with $m$ equal boxes converge to all dust.
Each fixed sample of $n$ labels has collision probability at most
$\binom n2/m$. Their dust masses are all zero, while the limit has dust
one. This also distinguishes the product topology from the $\ell^1$ topology.

## Layer 3: The two-parameter family

### 3.1 The Chinese restaurant process and its EPPF

Fix $0\le\alpha<1$ and $\theta>-\alpha$. Write
$(x)_r=\prod_{i=0}^{r-1}(x+i)$, using Mathlib's `ascPochhammer`.
For a partition $p$ of $[n]$ and $q$ of $[n+1]$ define the transition
probability `seating` to be zero unless $q$ restricts to $p$. At $n=0$
the unique extension has probability one. At $n\ge1$, given $k$ blocks,
the extension in which the new label

- joins a particular block of size $m$ has probability $(m-\alpha)/(n+\theta)$,
- starts a new block has probability $(\theta+k\alpha)/(n+\theta)$.

Prove that the probabilities form a row of total mass one with positive
entries on every extension. A probability law $\mu$ follows this seating
rule (`FollowsSeating`) when for all $n,p,q$ the probability of the two
restrictions together is the probability of $p$ times the specified entry.
The restrictions record the whole seating history up to their respective
times.

Prove there is exactly one such law $\mu_{\alpha,\theta}$
(`existsUnique_restaurant`). It is exchangeable. For any probability law on
`Part`, following this rule is equivalent to having the following EPPF
(`followsSeating_iff`). Set $p_{\alpha,\theta}(\varnothing)=1$. Use zero
if any size is zero. On positive sizes $n_1,\ldots,n_k$ with sum $n\ge1$ put

$$
 p_{\alpha,\theta}(n_1,\ldots,n_k)=
 \frac{\prod_{i=1}^{k-1}(\theta+i\alpha)\,
             \prod_{j=1}^k(1-\alpha)_{n_j-1}}{(\theta+1)_{n-1}}.
$$

Route ([P], pp. 62–63, seating plan, Theorem 3.2 and (3.6)–(3.7),
restricted to the indicated parameters). The old-block numerators
sum to $n-k\alpha$. All denominators are positive for $n\ge1$.
Compute the ratio of the two positive EPPF values for each extension,
including the step from the empty partition. This gives the seating rule
and, by summation, the addition identity. Apply §1.3 to construct the
law. Conversely, induction from the empty cylinder gives the displayed
probability for every labelled partition, determining the law by §1.2.

*Needs:* §§1.1–1.3; Mathlib `ascPochhammer`.

**Checks.** With $(\alpha,\theta)=(1/2,-1/4)$ the probabilities for
one block, a specified pair and singleton, and three singletons at
$n=3$ are $4/7,2/21,1/7$. The middle probability occurs three times.
With $(\alpha,\theta)=(1/2,0)$ both possibilities at $n=2$ have mass
$1/2$. Applying the new-block fraction already at $n=0$ would give
$0/0$ at these parameters.

### 3.2 Ewens sampling formula

Take $\alpha=0$, so $\theta>0$. Let $M_j$ count blocks of size $j$
in the restriction to $[n]$ and $K_n$ count all its blocks. For each
multiset of positive sizes summing to $n$, with $m_j$ copies of $j$
and $k=\sum_jm_j$, prove the Ewens sampling formula (`ewens_sizes`)

$$
 \Pr(M_j=m_j,\ 1\le j\le n)=
 \frac{n!\,\theta^k}{(\theta)_n}
 \prod_{j=1}^n\frac1{j^{m_j}m_j!}.
$$

Prove also, for every real $z$, the probability generating function
(`ewens_blockCount_pgf`)

$$
 \mathbb E[z^{K_n}]=\frac{(\theta z)_n}{(\theta)_n}.
$$

Both statements include $n=0$, with empty products and $z^0$ equal to one.

Route ([P], Exercise 2.2.7, p. 47, (2.19)–(2.20), and the independent
increments of $K_n$ on p. 69, just before (3.24)). For each
labelled partition §3.1 gives
$\theta^k\prod_i(n_i-1)!/(\theta)_n$. Multiply by the number of such
partitions from §1.4 and cancel factorials. Given any past with $i$
labels, the next starts a new block with probability $\theta/(\theta+i)$,
including $i=0$. Hence successive new-block indicators are independent
by induction on prefix events. Their generating factors are
$(i+\theta z)/(\theta+i)$, yielding the polynomial above.

**Cycle interpretation.** Give a permutation of $[n]$ weight
$\theta^{\#\text{cycles}}$, counting fixed points. Prove that the sum of
weights is $(\theta)_n$ and that the partition into cycles under the
normalized law has the same labelled probabilities (`ewens_cycles`).
In particular $\theta=1$ gives the cycle partition of a uniform permutation.
The size multiset agrees with `Equiv.Perm.fullCycleType` by identifying
the blocks of `SameCycle.setoid` with the orbits of the cyclic action.
For a direct proof fix the blocks, start each cycle at its least label
and order the remaining labels arbitrarily. This gives
$\prod_i(n_i-1)!$ permutations over the specified partition. Sum the
resulting identity over all labelled partitions to get the normalization.

*Needs:* §§1.1, 1.4, 3.1; Mathlib `ascPochhammer`, `Equiv.Perm.SameCycle.setoid`; Tau Ceti `orbitCount`, `Equiv.Perm.fullCycleType_eq_map_card_orbit`.

**Checks.** At $\theta=2$, sizes $(2,2)$ have probability $1/10$ at
$n=4$, with three pairings of probability $1/30$ each. Omitting the
factor $m_2!$ would double the probability. At $n=3$ the polynomial
is $z/6+z^2/2+z^3/3$.

### 3.3 Discovery order, GEM and Poisson–Dirichlet

Return to $0\le\alpha<1$, $\theta>-\alpha$. Index blocks by order of
least label starting at zero. Write $X_j(p)$ for `discovery p j`, the
`blockFreq` at the least label of the $j$th block, zero if absent.
Let $Dp$ (`deleteFirst`) remove the block of zero and relabel the
complement in increasing order. Use the pullback along `Nat.nth`
of the predicate of being outside that block, with zero at missing
indices. Prove measurability of both maps. The $j$th least label is
recognized by a finite restriction, and absence by a countable
intersection. The same test with the count of earlier outside labels
handles the relabelling map.

**Deletion.** Under $\mu_{\alpha,\theta}$ prove (`deleteFirst_law`)

$$
 \mathcal L(X_0,Dp)=
 \operatorname{Beta}(1-\alpha,\theta+\alpha)\otimes
 \mu_{\alpha,\theta+\alpha}.
$$

**Stick breaking.** Define $W_j(p)=X_0(D^jp)$ (`breaks`). Prove that
the $W_j$ have the product law `betaFactors` with independent factors
$W_j\sim\operatorname{Beta}(1-\alpha,\theta+(j+1)\alpha)$, and
simultaneously almost surely

$$
 X_j=W_j\prod_{i<j}(1-W_i) \qquad(j\ge0).
$$

Thus $\mathcal L(X)$ is $\mathrm{GEM}(\alpha,\theta)$, defined as the
image of the product law under this stick-breaking map (`discovery_law`).
Prove measurability of the stick-breaking map and show that its image
law is a probability. Prove that almost surely all masses are strictly
positive and their sum is one (`gem_full_mass`).
For every finite prefix of breaks, identify the resulting masses and
residual product with the coordinates of Tau Ceti's
`dirichletStickBreaking` applied to the prefix. This is a deterministic
comparison by the coordinate formulas. The distribution of the input
fractions here is the product above.

**Ranking.** Define $\mathrm{PD}(\alpha,\theta)$ as the image of
$\mathrm{GEM}(\alpha,\theta)$ by `rankMass`. Show the image is a probability
by §2.1. Prove this is the law of `ranked` under $\mu_{\alpha,\theta}$,
hence the unique probability on
`Mass` whose paintbox mixture is $\mu_{\alpha,\theta}$, and it has zero
dust almost surely (`restaurant_paintbox`).

Route ([P], p. 63, Theorem 3.2, (3.8) and Definition 3.3 for GEM and PD).
To justify the independence in the construction, prove the following
factorization. Record $Y_i=\mathbf1_{\{i+1\sim_p0\}}$ as a Boolean.
Fix a prefix word with $u$ hits and $v$ misses and specify a partition
$q$ on the $v$ misses in their original order. This prescribes exactly
one labelled partition on $1+u+v$ labels. By §3.1 its probability is

$$
 \frac{(1-\alpha)_u(\theta+\alpha)_v}{(1+\theta)_{u+v}}
 p_{\alpha,\theta+\alpha}(\operatorname{sizes}(q)).
$$

For $v>0$ the shifted law's denominator $(1+\theta+\alpha)_{v-1}$
cancels all but the first factor of $(\theta+\alpha)_v$. For $v=0$ the shifted
EPPF is one. Summing over $q$ gives the word probabilities of
`IsPolyaUrn` by PolyaUrnsAndExchangeableSequences §1.1, with positive
weights $1-\alpha,\theta+\alpha$ for true and false. Its §4.2 gives the
Beta limit of the hit frequency, equal to $X_0$ almost surely since
the initial label changes the counts by one. The limit lies in $(0,1)$,
so there are infinitely many misses almost surely. For any given
prefix and any restriction of $Dp$ to $m$ labels, refine the prefix
into disjoint words stopping as soon as both the prefix and $m$ misses
have been seen. For each word sum the factorization over extensions of
the prescribed restriction. Countable additivity and cylinder uniqueness
give independence of the whole word sequence and $Dp$, proving deletion.

Iterate deletion, observing that $\theta+j\alpha>-\alpha$ at every
stage, and identify the product measure on finite cylinders. On a
common full-measure event each remainder has infinitely many misses
and all its block frequencies exist by §2.3. This gives infinitely
many blocks. The number of outside labels below $n$ tends
to infinity with ratio to $n$ tending to $1-X_0$. Multiplying relative
frequencies along these counts by this ratio proves
$X_{j+1}(p)=(1-X_0(p))X_j(Dp)$, hence the stick-breaking identity.
The residual products decrease to zero almost surely. Indeed, their
expectations are the products of $1-(1-\alpha)/(1+\theta+i\alpha)$.
These tend to zero by $1-x\le e^{-x}$ and divergence of the sum of
the subtracted terms. Apply bounded convergence and telescope. Ranking
now lists the same positive frequencies with the same multiplicities
as in §2.3, which gives the representation and uniqueness.

*Needs:* §§1.1–1.2, §§2.1–2.3, §3.1; PolyaUrnsAndExchangeableSequences §§1.1, 4.2;
Mathlib `Nat.nth`, `Measure.infinitePi`, `betaMeasure`, `isProbabilityMeasureBeta`;
Tau Ceti `ae_mem_Ioo_betaMeasure`, `integral_id_betaMeasure`, `dirichletStickBreaking_castSucc`, `dirichletStickBreaking_last`.

**Checks.** At $(1/2,-1/4)$ the word false, true, false has probability
$10/231$. The two misses form a single block with conditional probability
$2/5$, giving $4/231$ for the labelled partition with blocks
$\{0,2\},\{1,3\}$. The first two breaks have means $2/3,2/5$.
Thus $\mathbb E[X_1]=2/15$. Using identically distributed copies of
the first break would give $2/9$.

## Layer 4: Exchangeable dislocation measures

### 4.1 Extending rates on nontrivial restrictions

Write $D_n=\{p:R_np\ne\top\}$ and $\lambda_n=\kappa(D_n)$ (`rate`).
Call a measure $\kappa$ on partitions a dislocation measure
(`IsDislocation`) if it is invariant, $\kappa\{\top\}=0$ and all
$\lambda_n$ are finite. The sets $D_n$ increase to the complement of
$\{\top\}$, so $\kappa$ is σ-finite. Here the term includes erosion.
We call the mixing measure on the mass simplex the paintbox
intensity.

Suppose $a_n(p)$ are finite nonnegative numbers for every **nontrivial**
$p$ on $[n]$, invariant under permutations of $[n]$, satisfying the
extension sum of §1.2 for those $p$. Prove there exists exactly one
dislocation measure with $\kappa([p])=a_n(p)$ on these cylinders
(`existsUnique_dislocation`). Conversely every dislocation measure gives
such numbers. In a total array the entries at $\top$ are ignored.

Route (proved here, the extension used in [HMPW] §2.4, Proposition 3).
For each $m$ keep at level $n\ge m$ precisely those weights whose
restriction at $m$ is nontrivial, setting the others to zero.
Marginalize below $m$. Use §1.2 to obtain a finite measure supported on
$D_m$. For $l\ge m$ the measure for $l$ restricts on $D_m$ to that
for $m$ by finite uniqueness. Glue by summing on successive differences.
This proves uniqueness as well. A permutation supported on $[l]$
preserves the restrictions of the glued measure to every $D_m$ with
$m\ge l$, by testing at levels $n\ge m$. Pass to the increasing union.

*Needs:* §§1.1–1.2.

**Checks.** Weight one on each partition into all singletons for $n\ge2$
and zero on all other nontrivial partitions extends to $\delta_\bot$.
Assigning weight zero to the trivial partition at size one would violate
the full extension equation there.

### 4.2 Frequencies under an infinite measure

Let $\kappa$ be as in §4.1 and $\tau_n$ the pullback along $i\mapsto n+i$.
Prove that $\kappa$-almost every partition has all block frequencies.
For every $n$ prove the identity of finite measures (`shift_mixture`)
$$
 (\tau_n)_*(\kappa|_{D_n})=K\big(S_*(\kappa|_{D_n})\big).
$$
Define $\nu=(S_*\kappa)|_{\{e\}^c}$ (`intensity`). Prove
(`intensity_bound`)
$$
 \int(1-s_0)\,\nu(ds)\ \le\ \lambda_2 .
$$

Route ([B] §3.2.1, proof of Theorem 3.1, pp. 127–129).
Permuting only tail labels preserves $D_n$. Hence the tail image of the
finite restriction is invariant. If its mass is positive, normalize and
apply §2.3. Zero mass gives the same identity directly. Deleting a finite
prefix preserves every surviving block frequency, while blocks lost entirely
are finite and have frequency zero. This proves existence on $D_n$ and
identifies the ranked sequence before and after the shift. Exhaust by
$D_n$. The tail statement alone gives no information about the sizes of
blocks lost entirely in the deletion.

For the bound, the intersection of $D_n$ with separation of labels
$n,n+1$ has mass at most $\lambda_2$ by invariance. The identity gives
its mass as the integral over $D_n$ of $1-\sum_i S_i^2$, which dominates
$1-S_0$. Use monotone convergence and note that the integrand vanishes at
$e$.

*Needs:* §§1.1, 2.1–2.3, 4.1; Mathlib restriction and monotone convergence.

**Checks.** A partition with a single detached label has ranked sequence
$e$ despite being nontrivial. Thus the image at $e$ cannot be used to
read off a finite intensity by taking its total mass.

### 4.3 Bertoin's decomposition into erosion and paintboxes

Let $\epsilon_i$ be the partition detaching just $i$ and
$E=\sum_{i\ge0}\delta_{\epsilon_i}$ (`erosion`). A pair $(c,\nu)$ is
admissible if $c$ is a nonnegative real, $\nu$ a measure on `Mass` with
$\nu\{e\}=0$ and $\int(1-s_0)\,\nu(ds)<\infty$.

Prove [B] Lemma 3.6 and Theorem 3.1, §3.2.1, pp. 126–130. A measure
$\kappa$ satisfies §4.1 exactly when it has a unique representation
(`bertoin`)
$$
 \kappa=cE+K\nu
$$
by an admissible pair. Prove $\nu$ is the intensity from §4.2 and
$\kappa\{\epsilon_i\}=c$ for each $i$ (`dislocation_recovery`). Include
the zero pair. The rates at zero and one vanish. For $n\ge2$ prove
(`rate_dislocation`)
$$
 \lambda_n=nc+\int\left(1-\sum_i s_i^n\right)\nu(ds).
$$

Route. Admissibility makes $\nu$ σ-finite by exhaustion on
$1-s_0\ge1/m$ for positive integers $m$. Exactly $n$ erosion atoms
split $[n]$ for $n\ge2$. The paintbox stays trivial on $[n]$ precisely
when all draws hit the same ordinary box, up to a null set. The integrand
is bounded by $1-s_0^n\le n(1-s_0)$. For $s\ne e$ the probability of
a trivial infinite partition is zero by §2.2. This gives the forward
construction, and §2.2 recovers $\nu$ off $e$.

Conversely, by §4.2 each invariant set $\{1-S_0\ge1/m\}$ has finite
mass. Normalize its restriction when nonzero and apply §2.3 to the
**whole partition**. Pass to the union to recover $K\nu$ on $S\ne e$.
It remains to identify the part with $S=e$. Restrict to separation of
labels zero and one. The shift by two preserves the ranked frequencies
almost everywhere on this event by §4.2. In the shifted mixture, §2.2
identifies the part with $S=e$ as a multiple of the one-block law $P_e$.
Thus almost everywhere on this part the tail is one block. Either exactly one of zero and
one is detached or both are separate singletons. The latter atom has
mass zero. Keeping zero fixed and moving the second exception gives
infinitely many distinct equal-mass atoms inside $D_2$, a set of finite
mass. Apply this argument to each pair of labels. Their separation
events cover every nontrivial partition. The remaining atoms are the
$\epsilon_i$, each with the same finite mass by invariance. This also
proves uniqueness.

*Needs:* §§1.1, 2.1–2.3, 4.1–4.2.

**Checks.** At $n=2$ both $\epsilon_0$ and $\epsilon_1$ induce the same
two-singleton partition, contributing $2c$. The infinite intensity
$\sum_{j\ge1}\delta_{(1-2^{-j},2^{-j},0,\ldots)}$ has integral of
$1-s_0$ equal to one. With $c=0$ it gives $\lambda_2=4/3$, $\lambda_3=2$,
as does pure erosion with $c=2/3$. At four labels a specified pairing
has mass $8/35$ for the mixture and zero for erosion.

## Layer 5: Sampling-consistent Markov branching rules

### 5.1 Deleting a label from the root partition

Use a leaf-indexed Markov branching family $T$ with split laws $q$ on all
positive sizes. Assume $q_n(\{n\})=0$ at every $n\ge1$, where $\{n\}$
denotes the one-part split. Thus there are almost surely no unary vertices,
$q_1$ is concentrated on the empty split, and at $n\ge2$ the root blocks
give a nontrivial partition. Use `SamplingConsistent T` with the uniform
labelling and `deleteLast` of MarkovBranchingTrees. This contracts any unary
vertex created by deletion, including at the root.

For $n\ge2$ write $Q_n(\pi)$ for the probability of exactly the blocks of
$\pi$ at the root (`rootAtom`). For $k=(k_1,\ldots,k_r)$ the multiset of
block sizes, with $m_j$ parts of size $j$, let

$$
 C(k)=\frac{n!}{\prod_i k_i!\prod_j m_j!}.
$$

Apply the labelled branching rule and §1.4 to identify
$Q_n(\pi)=q_n(k)/C(k)$, with $Q_n(\top)=0$. Prove that for $n\ge2$,
`deletedSplit q n = q n` is equivalent to the following equations, one for
each $\pi\ne\top$ on $[n]$ (`deletedSplit_iff_rootAtom`).

$$
  (1-b_n)Q_n(\pi)=\sum_{\rho|_{[n]}=\pi} Q_{n+1}(\rho),
  \qquad b_n=\frac{q_{n+1}(\{n,1\})}{n+1}.
$$

Route ([HMPW] §2.4, (9), (13)–(14), pp. 9–11). The only nontrivial
partition collapsing to $\top$ detaches the last label as a singleton.
Its probability $b_n$ (`collapseProb`) is at most $1/(n+1)<1$.
Restrict the root partition and replace a collapse by a fresh partition
with law $Q_n$. This law after replacement is exchangeable on $[n]$.
Its size image is `deletedSplit q n`, since each occurrence of size $j$
contains the last label with probability $j/(n+1)$ conditional on the
sizes, using a uniform ordering among equal parts. Two exchangeable laws
coincide exactly when their size images do, by the finite orbits of §1.1.
This gives both directions, including at zero atoms. At $n=1$ the deletion
test is automatic. Hence the displayed equations for all $n\ge2$
characterize sampling consistency by MarkovBranchingTrees §3.2.

*Needs:* §§1.1, 1.4; MarkovBranchingTrees §§1.2, 2.1–2.2, 3.1–3.2.

**Checks.** With split $(2,2,1)$ at five leaves there are 15 equally
likely labelled partitions. Deletion yields $(2,1,1)$ with probability
$4/5$ and $(2,2)$ with probability $1/5$. Counting just one copy of
the size two misses half the first probability. Under pure singleton
detachment at three leaves the restriction to two labels has mass $1/3$
at $\top$, so the displayed equation fails there if extended to $\top$.

### 5.2 From consistent splits to a unique normalized dislocation measure

For a nonzero dislocation measure $\kappa$ of §4.1 let
$D_n=\{\Gamma\mid \Gamma|_{[n]}\ne\top\}$ and
$\lambda_n=\kappa(D_n)$. Prove $0<\lambda_n<\infty$ for $n\ge2$.
Indeed all separation events for distinct pairs have mass $\lambda_2$ by invariance
and their countable union covers the complement of the trivial partition.
For $n\ge2$ define `splitLaw κ n` by mapping
$\lambda_n^{-1}\kappa|_{D_n}$ to the block sizes of the restriction.
At size one use the point mass at the empty split. Compare laws only
on positive sizes.

Prove the dislocation measure correspondence of [HMPW] Proposition 3,
pp. 10–11, (10)–(12), at the level of splitting rules.

- `splitLaw` gives valid laws with zero unary mass, and the resulting
  family is sampling consistent (`splitLaw_family`).
- For a family as in §5.1, sampling consistency holds **if and only if**
  there is a unique dislocation measure $\kappa$ with
  $\kappa\{\Gamma\mid 0\not\sim_\Gamma 1\}=1$ inducing its split laws
  (`samplingConsistent_iff_dislocation`).
- For any dislocation measure inducing a family (necessarily nonzero
  by normalization at size two), prove for $n\ge2$,
  $\pi\ne\top$, the identities (`rate_and_cylinder_of_splitLaw`)
  $$
  \kappa\{\Gamma\mid \Gamma|_{[n]}=\pi\}=\lambda_n Q_n(\pi),
  \qquad
  \lambda_{n+1}=\lambda_n/(1-b_n).
  $$
  Transport the first identity to restrictions along any injection of
  $[n]$ into the labels by extending it to a finite permutation.

Route. For given $\kappa$, the map of the normalized restriction is
supported on allowed non-unary splits, so the tree family exists.
By invariance, atom masses within each size orbit agree. This gives
the cylinder identity. The part of $D_{n+1}$ outside $D_n$ has mass
$\lambda_{n+1} b_n$. Subtract to obtain the recurrence. Sum cylinder
masses over extensions and apply §5.1.

Conversely, start at $\lambda_2=1$ and iterate the recurrence. Each
term is finite and strictly positive. Assign mass $\lambda_n Q_n(\pi)$
to each nontrivial cylinder, with no assignments needed below size two.
By §5.1 these masses are permutation invariant and agree under summing
over extensions. Apply §4.1, then sum at size $n$ to recover the rates
and take the size image to recover $q_n$. The recurrence forces all
rates given $\lambda_2$, hence all nontrivial cylinder masses. Use
uniqueness in §4.1. Without normalization precisely the positive finite
multiples give the same rule.

*Needs:* §§1.1–1.2, 4.1, 5.1; MarkovBranchingTrees §§2.1–2.2, 3.1–3.2.

**Checks.** The zero measure has rate zero, so its normalized formula
would give the zero measure at size two in Lean. Adding a point mass at
$\top$ changes no split or rate, explaining the null condition of §4.1.

### 5.3 Erosion and paintbox formula for the split laws

Take an admissible pair $(c,\nu)$ of §4.3 other than $(0,0)$ and write
$P_s(\pi)$ for the paintbox probability of a **particular** partition
$\pi$ of sizes $k$. For $n\ge2$ and $\pi\ne\top$, prove
(`splitLaw_dislocation_apply`)

$$
 q_n(k)=\frac{nc\,\mathbf 1_{\{k=\{n-1,1\}\}}+
              C(k)\int P_s(\pi)\,\nu(ds)}{Z_n},
 \qquad
 Z_n=nc+\int\left(1-\sum_i s_i^n\right)\nu(ds).
$$

Here $q$ is induced by `dislocation c ν` and $Z_n$ is its measure's
rate at $n$. Expand $P_s(\pi)$ by choosing $\ell$ of the $m_1$
singleton blocks to be dust, giving the factor
$\binom{m_1}{\ell}\operatorname{dust}(s)^\ell$. For the remaining
blocks sum the products of box masses raised to block sizes over
injective assignments to box indices. Equal positive masses still
give distinct choices.

Prove that a family as in §5.1 is sampling consistent exactly when its
rule comes from a unique admissible pair with $Z_2=1$
(`samplingConsistent_iff_erosion_paintbox`). Two nonzero admissible pairs
give the same rule exactly when one is a common positive multiple of
the other (`splitLaw_eq_iff_scale`).

Route ([HMPW] Theorem 1, (1)–(3), p. 3 and proof p. 12). Apply §4.3
and §5.2 in both directions. Sum the erosion atoms directly over the
$n$ possible detached labels. Even for $n=2$ both atoms contribute.
For the mixture sum over the $C(k)$ partitions and use the paintbox
formula. This places $nc$ **outside** the factor $C(k)$, correcting
the printed (2) in arXiv v2 as follows from (8), (9) and (12).
For uniqueness divide by $Z_2$, use normalized uniqueness, then undo
the common scaling.

*Needs:* §§1.1, 1.4, 2.1, 4.3, 5.1–5.2.

**Checks.** Pure erosion with $c=1/2$ gives $Z_n=n/2$ and the comb
with a singleton detached at every split. At three leaves putting
$nc$ inside $C(k)$ gives probability $3$. A unit atom at all dust
with $c=0$ gives rate one and a star at every $n\ge2$. For a unit
atom at $(1/2,1/2,0,\ldots)$ with $c=0$, $Z_4=7/8$. Each particular
partition into two pairs has unnormalized mass $1/8$, so the unordered
split $(2,2)$ has probability $3/7$.

## Downstream consumers

For a fragmentation process, Layer 4 supplies finite jump rates on each
restriction and a unique choice of global intensity and erosion coefficient.
Layer 5 identifies exactly the tree rules that recover them up to time
scale. The endpoint here is the law of the splits. Poissonian dynamics,
self-similar time changes, continuum fragmentation trees and scaling
limits are separate problems.

## Scope and ownership

- This roadmap owns random equivalence relations, their EPPFs, paintboxes,
  ranked frequency laws, the two-parameter examples in the range of §3.1,
  dislocation measures and the classification in Layer 5.
- Use the existing general theory of exchangeable sequences and relational
  laws. The extension needed here also handles finite measures without
  symmetry. The symmetry comparison is in §1.2. The finite permutation
  application in §3.2 identifies the law of the entire cycle partition.
  StirlingLahAndBellNumbers §3.1 counts permutations by number of cycles.
- MarkovBranchingTrees owns tree construction, labelling, deletion and
  the test in terms of split laws. This roadmap takes that test as input.
  It imposes the no-unary hypothesis throughout the tree application.
  No additional restriction on dust or on the number of children is imposed.

### Related formal work

The development [`BGW/Probability/MassPartition.lean`](https://github.com/igor-kortchemski/random-trees-lean/blob/099711584b85c3fbd80ed0601fe9f370fe074f5f/BGW/Probability/MassPartition.lean)
in *random-trees-lean* (revision `099711584`) treats summable masses.
Its `BGW.Probability.rankedMasses`, `exceedance_rankedMasses` and
`tsum_rankedMasses` give a comparison for §2.1. On nonnegative inputs
of total mass at most one the threshold characterization determines
the same coordinates. Here §2.4 requires the product topology, which
allows loss of mass to dust.

For finite relabelling use the convention of
[`Finpartition.congr`](https://github.com/leanprover-community/mathlib4/blob/32104b064924d5a0fb3f8c627b362eb96fb18d3c/Mathlib/Order/Partition/Finpartition.lean)
in `Mathlib/Order/Partition/Finpartition.lean` at revision `32104b064`.
It transports parts **forward** along an equivalence. The blocks of
the pullback in §1.1 therefore agree with transport along its inverse,
by the nonempty-preimage identity. The basic operation here is pullback
along any injection.

## Exact supplier contracts

### From BellPolynomialsAndRiordanArrays

Section 4.2 supplies `Finpartition.card_filter_map_card_parts_eq_bell`.
For a finite set and a multiset of positive sizes summing to its
cardinality, it counts the finite partitions with that size multiset by
`Multiset.bell`. Section 1.4 uses it on the universal set of `Fin n`,
including $n=0$. The orbit classification in §1.1 and the probability
representation in Layer 2 are independent of this enumeration.

### From PolyaUrnsAndExchangeableSequences

Use the definition `IsPolyaUrn` with two strictly positive initial weights,
measurable Boolean draws and the word probabilities of §1.1
(`polyaWordProb_eq`). Section 4.2 supplies
`IsPolyaUrn.exists_tendsto_betaMeasure`, including almost sure convergence
of the frequency of true draws and the beta law of the limit. In §3.3
the weights for true and false are $1-\alpha$ and $\theta+\alpha$.
The factorization with the partition on the misses is proved in §3.3.

### From MarkovBranchingTrees

- Sections 1.2 and 2.1–2.2 supply unordered `Split`, `allSizes`,
  `Valid` for leaf-indexed laws, `IsFamily` and existence and uniqueness
  of the family on positive sizes. In Layer 5 we impose zero mass on
  the unary split at **every** positive size.
- Section 3.1 supplies `labelled`, `rootBlocks` and the labelled root
  probability (`labelled_root`) for a partition into nonempty blocks.
  Section 3.2 supplies `SamplingConsistent` under `deleteLast`, absence
  of unary vertices almost surely and `samplingConsistent_iff` with
  the occurrence-weighted `deletedSplit` and a fresh split after
  collapse. Sections 5.1–5.2 apply this criterion with all positive
  leaf counts and the unary exclusion above.

### From Tau Ceti

- `TauCeti.Probability.Exchangeability.RelationalLaw.Basic` supplies
  `exchangeableRelationalLawEquivInfinite` and its finite marginal
  identity for countable relation symbols. Use the one-symbol language
  of §1.2.
- `TauCeti.MeasureTheory.Function.DecreasingRearrangement` supplies
  `Measure.decreasingRearrangement` and its strict level-set test.
  Use counting measure, extended nonnegative values and real arguments
  $0,1,\ldots$ in §2.1.
- For §2.2 use `TauCeti.Probability.strong_law_ae_infinitePi` for
  bounded indicator functions of a single uniform draw. For §2.3 use
  `TauCeti.Probability.ae_injective_infinitePi` with diffuse real marks,
  `Measure.countable_positiveSingletons` from
  `TauCeti.MeasureTheory.Measure.Decomposition.Atomic` for a probability
  on the reals, and `TauCeti.Probability.ExchangeableLaw.existsUnique_mixingLaw`
  for a sequence law on this standard Borel space.
  `Measure.deFinettiBarycenter_def` expresses the mixture as a bind and
  `TauCeti.MeasureTheory.measurable_infinitePi_const` gives the measurable
  integrand.
- For §3.2 use `TauCeti.orbitCount_def` and
  `Equiv.Perm.fullCycleType_eq_map_card_orbit` for finite permutations.
  For §3.3 use `TauCeti.Probability.ae_mem_Ioo_betaMeasure` and
  `integral_id_betaMeasure` for strictly positive parameters. The
  deterministic rules `dirichletStickBreaking_castSucc` and
  `dirichletStickBreaking_last` from
  `TauCeti.Probability.Distributions.Dirichlet.StickBreaking.Finite`
  give the prefix comparison.

### From Mathlib

- `Setoid.comap`, `Setoid.ker`, `Finpartition.ofSetoid`,
  `Finpartition.mem_part_ofSetoid_iff_rel` and `Multiset.bell_mul_eq`
  supply the finite carriers, block test and factorial normalization.
  `AddContent.measure` extends a σ-subadditive content on a semiring
  generating the measurable space.
- Use countable products of probability measures via `Measure.infinitePi`,
  their restriction along injections, measurable pushforward and bind,
  monotone convergence, and the weak topology on `ProbabilityMeasure`.
  The compactness instance used in §2.4 is for a compact metrizable
  underlying space with its Borel σ-algebra.
- `ascPochhammer` gives the rising factorial, `Nat.nth` enumerates
  the complement of the first block and `isProbabilityMeasureBeta`
  normalizes `betaMeasure` with positive shape parameters.

## References

- [P] J. Pitman, [*Combinatorial Stochastic Processes*](https://www.stat.berkeley.edu/~aldous/206-Exch/Papers/pitman_CSP.pdf),
  2006, §§2.1–2.2 and 3.2, Theorems 2.2, 2.3 and 3.2.
- [B] J. Bertoin, [*Random Fragmentation and Coagulation Processes*](https://doi.org/10.1017/CBO9780511617768),
  Cambridge University Press, 2006, §2.3, pp. 94–102, and
  [§3.2.1](https://doi.org/10.1017/CBO9780511617768.004), pp. 126–130.
- [HMPW] B. Haas, G. Miermont, J. Pitman and M. Winkel,
  [*Continuum tree asymptotics of discrete fragmentations and applications to phylogenetic models*](https://arxiv.org/pdf/math/0604350v2),
  arXiv:math/0604350v2, Theorem 1 and §2.4, Proposition 3, pp. 3 and 9–12.
