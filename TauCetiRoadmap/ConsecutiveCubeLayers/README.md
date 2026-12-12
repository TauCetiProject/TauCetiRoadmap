# Roadmap: induced incidences between consecutive layers of the Boolean cube

**Summary.** Choose $m$ distinct $k$-sets and $n$ distinct $(k+1)$-sets. How many
inclusions can run from the first family to the second? Write $D(m,n)$ for the
maximum over all finite ground sets and all $k$. For $N=m+n$ tending to infinity
and $m/N$ tending to $q$ with $0<q<1$, the target is the unconditional limit

$$
\frac{D(m,n)}{N\log_2 N}\longrightarrow
\frac{q(1-q)}{H_2(q)},\qquad
H_2(q)=-q\log_2 q-(1-q)\log_2(1-q).
$$

A second target decides whether a given finite bipartite graph with specified
parts occurs as the **entire** incidence relation of two such families. Every
missing edge must correspond to a failed inclusion.

Mathlib's finite set families supply uniformity and complete levels. Its real
analysis library supplies binary entropy, concavity and limits. Tau Ceti's
binomial coefficient bounds control the sizes of the complete levels used in
the lower bound.

Layer 1 builds the incidence and recognition interfaces. Layer 2 develops the
maximum, coordinate splits and packing. Layer 3 derives the entropy inequalities.
Layer 4 combines them to prove the sharp limit.

## Conventions

A cube vertex is a finite subset of the coordinate type. The lower part always
comes first. Either part may be empty and isolated vertices count toward its
size. For a finite family $A$, uniformity means `Set.Sized k (A : Set (Finset U))`.
Finite witnesses can use `Fin d` since the union of all their sets is finite.

Let $h$ denote `Real.binEntropy` in nats. Set $H_2=h/\ln 2$, $R(x)=x(1-x)/h(x)$
and $F(x)=(\ln 2)R(x)$. Both ratios take value zero at the endpoints by
Lean's division convention. Write $p=m/N$ when $N>0$. All ratios and
logarithms in estimates are real.

The Lean blocks are suggested interfaces, read in order. The prose specifies
the targets. Admitted statements in the prototypes mark proof obligations.

## Layer 1: induced incidence patterns

### 1.1 Representations and their invariants

Represent a relation $g$ by two injective labellings on consecutive levels,
with an equivalence for every pair [H, Theorem 1.1, condition (2)]. Prove
invariance under equivalences of each vertex type and injective renaming of
coordinates. Restricting either part gives a representation of the restricted
relation. Prove that two distinct lower vertices have at most one common upper
neighbour, since their union already has at least $k+1$ elements.

```lean
import Mathlib
import TauCeti.Analysis.SpecialFunctions.BinaryEntropy

namespace TauCeti.ConsecutiveCubeLayers
open Finset Filter Topology
variable {I J U : Type}

def Represents (g : I → J → Prop) (k : ℕ)
    (a : I → Finset U) (b : J → Finset U) : Prop :=
  Function.Injective a ∧ Function.Injective b ∧
  (∀ i, (a i).card = k) ∧ (∀ j, (b j).card = k + 1) ∧
  ∀ i j, g i j ↔ a i ⊆ b j

def Layered (g : I → J → Prop) : Prop :=
  ∃ (d k : ℕ) (a : I → Finset (Fin d)) (b : J → Finset (Fin d)),
    Represents g k a b
```

*Needs:* Mathlib finite sets, injections and finite equivalences.

*Check:* On two vertices per side, the complete relation fails. On three per
side, $i\ne j$ succeeds with singleton $i$ and the complement of singleton $j$.
A four-cycle therefore fails and a six-cycle succeeds.

### 1.2 Bounded witnesses and recognition

For finite parts put $s=2^{|I|+|J|}$. Prove equivalence with a representation
at ranks $s,s+1$ on $2s+1$ coordinates [L, Cube]. Map each coordinate to
its Boolean membership profile on the disjoint sum of the two parts.
Inclusion between images reflects inclusion between the original sets.
An edge gains exactly one profile. Pad an image of size $r$ to the desired
rank with an initial segment of a separate set of $s+1$ coordinates.
The two padding lengths coincide along every edge. Projection onto the
profile coordinates rules out new edges and preserves injectivity.

Implement a Boolean search by enumerating the two maps on the bounded cube.
Prove soundness and completeness for every finite Boolean matrix. The bound
establishes decidability without an efficiency claim.

```lean
section
variable [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]

def bounded (g : I → J → Prop) : Prop :=
  let s : ℕ := 2 ^ (Fintype.card I + Fintype.card J)
  ∃ (a : I → Finset (Fin (2 * s + 1))) (b : J → Finset (Fin (2 * s + 1))),
    Represents g s a b

theorem layered_iff_bounded (g : I → J → Prop) :
    Layered g ↔ bounded g := by sorry

def recognize (g : I → J → Bool) : Bool :=
  letI : Decidable (bounded (fun i j => g i j = true)) := by
    unfold bounded Represents Function.Injective
    set_option synthInstance.maxSize 5000 in
    infer_instance
  decide (bounded (fun i j => g i j = true))

theorem recognize_correct (g : I → J → Bool) :
    recognize g = true ↔ Layered (fun i j => g i j = true) := by sorry
end
```

*Needs:* §1.1, Mathlib finite function spaces, powersets and decidable quantification.

*Check:* The empty relation on any two finite parts succeeds. For one vertex
per side both Boolean entries are possible.

## Layer 2: extremal counting

### 2.1 Edges and the attained maximum

Define the edge set by filtering the Cartesian product. Give its membership
rule and both formulas summing degrees. Relate this count to the number of
true entries in any representation by taking the images of its two
labellings. Conversely use the family members as their own labels.

Prove that the set of attainable edge counts contains zero, is bounded by
$mn$ and has a greatest element [L, Families]. For zero edges take singleton
and two-element families on disjoint supports. Derive the bound for every
pair of uniform families and an attaining witness at the dimension in §1.2.

```lean
def edges [DecidableEq U] (A B : Finset (Finset U)) :=
  (A ×ˢ B).filter (fun z => z.1 ⊆ z.2)

def attainable (m n : ℕ) : Set ℕ :=
  {e | ∃ (d k : ℕ) (A B : Finset (Finset (Fin d))),
    Set.Sized k (A : Set (Finset (Fin d))) ∧
    Set.Sized (k + 1) (B : Set (Finset (Fin d))) ∧
    A.card = m ∧ B.card = n ∧ (edges A B).card = e}

noncomputable def D (m n : ℕ) : ℕ := by
  classical
  exact Nat.findGreatest (fun e => e ∈ attainable m n) (m * n)

theorem isGreatest_edges (m n : ℕ) :
    IsGreatest (attainable m n) (D m n) := by sorry
```

*Needs:* §§1.1–1.2, Mathlib uniform families, finite products and bounded natural maxima.

*Check:* $D(0,n)=D(m,0)=0$ and $D(2,2)=3$. Three edges occur for lower
sets $\{1\},\{2\}$ and upper sets $\{1,2\},\{2,3\}$.

### 2.2 Coordinate splits

Split each family by absence or presence of a fixed coordinate $x$, writing
$A_0,A_1,B_0,B_1$ for the four subfamilies. There are no edges from $A_1$
to $B_0$. Edges from $A_0$ to $B_1$ form a matching because the maps
adjoining and deleting $x$ are inverse on those edges [AS], [H, §3].
Prove the exact decomposition of the edge count and, with $m_i=|A_i|$,
$n_i=|B_i|$, deduce the upper bound

$$
D(m_0,n_0)+D(m_1,n_1)+\min(m_0,n_1)
$$

for the original family's edge count. When it is positive, choose $x$ from
the difference along an edge so both children have strictly fewer vertices.

*Needs:* §2.1, Mathlib finite set insertion, erasure and filtering.

### 2.3 Disjoint unions and full levels

Prove closure under disjoint unions by using disjoint coordinate copies,
equalizing lower ranks with padding and giving each copy one fresh marker
shared by all its vertices. No cross-copy inclusion survives. Deduce superadditivity
of $D$ under addition of pairs of part sizes and monotonicity in each size.
If a block has sizes $u,v$ and $z$ edges, then $jz\le D(m,n)$ whenever
$ju\le m$ and $jv\le n$ [L, Families].

For $0<k<d$ take all sets of sizes $k-1,k$ on $d-1$ coordinates.
Prove the identities below by counting neighbours and applying Pascal's rule.

$$
u=\binom{d-1}{k-1},\quad v=\binom{d-1}{k},\quad
B=u+v=\binom dk,\quad u/B=k/d,\quad z=kv=(d-k)u.
$$

*Needs:* §2.1, Mathlib disjoint sums of finite sets, fixed-cardinality powersets and binomial coefficients.

*Check:* $d=4$, $k=2$ gives the six-cycle with three vertices on each side.

## Layer 3: entropy and splitting

### 3.1 The normalized coefficient

Prove continuity, symmetry under $x\mapsto1-x$, nonnegativity and concavity
of $R$ and $F$ on $[0,1]$ [H, Lemma 3.2]. At zero use
$0\le R(x)\le 1/(-\ln x)$ in the interior, then use symmetry at one.
For $a=-\ln x$ and $b=-\ln(1-x)$ in the interior, prove
$R''(x)=(h(x)-2ab)/h(x)^3\le0$ using $b>x$ and $a>1-x$.

Prove $x(1-x)\le h(x)$ on $[0,1]$ and the crossing inequality below.
For fixed $q$ the left side is affine on each side of $1-q$ and equality
holds at $0,1-q,1$. Use concavity of $h$ on each interval.

```lean
noncomputable def rate (x : ℝ) := x * (1 - x) / Real.binEntropy x
noncomputable def F (x : ℝ) := rate x * Real.log 2

theorem concave_F : ConcaveOn ℝ (Set.Icc 0 1) F := by sorry

theorem crossing {t q : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) 1)
    (hq : q ∈ Set.Icc (0 : ℝ) 1) :
    min (t * q) ((1 - t) * (1 - q)) ≤ Real.binEntropy t * rate q := by sorry
```

*Needs:* Mathlib real binary entropy, logarithms, derivatives and concavity.

*Check:* $F(1/2)=1/4$. The same input gives $R(1/2)=1/(4\ln 2)$.

### 3.2 A uniform bound for a split

For every $\varepsilon>0$ put $G(x)=R(x)+\varepsilon+\varepsilon x(1-x)$
and $P_c(N,x)=N G(x)\ln N+cN$. Prove there exists $C>0$ such that for every
$c\in\mathbb R$, $X,Y>0$, $a,b\in[0,1]$ with $\ln(X+Y)\ge C$,

$$
P_c(X,a)+P_c(Y,b)+\min(Xa,Y(1-b))
\le P_c\left(X+Y,\frac{Xa+Yb}{X+Y}\right).
$$

Use $t=X/(X+Y)$, $p=ta+(1-t)b$ and $s=a-b$ [H, proof of Theorem 3.1].
After division by $X+Y$ the crossing term equals
$\min(t p,(1-t)(1-p))+t(1-t)s$. Choose $0<\delta\le\varepsilon/2$ by
uniform continuity so that $R$ varies by at most $\varepsilon/2$ over
distances at most $\delta$. For $|s|\le\delta$ use §3.1 and the entropy
terms from expanding the child logarithms. For $|s|>\delta$ use the
concavity gap $\varepsilon t(1-t)s^2\ln(X+Y)$ with
$C=2/(\varepsilon\delta^2)$.

*Needs:* §3.1, Mathlib uniform continuity on compact intervals and logarithm identities.

## Layer 4: sharp density for prescribed part sizes

### 4.1 Uniform upper estimate

For every $\varepsilon>0$ prove there is $c>0$ such that for all $m,n$
with $N=m+n\ge1$, $D(m,n)\le P_c(N,m/N)$. Use strong induction on $N$
at an attaining family [H, Theorem 3.1]. The product bound handles
$N<\exp C$ with $c=\exp C$. Split a positive count as in §2.2 and apply
§3.2. A child with an empty part still has a well-defined proportion.

*Needs:* §§2.1–2.2, §3.2, Mathlib strong induction on natural numbers.

### 4.2 Lower estimate by packing

For $N>1$, $0<k<d$, $a=k/d$ and $L=\ln N$, prove [L, Lower]

$$
\frac{D(m,n)}{NL}\ge
\left(\min\left(\frac p a,\frac{1-p}{1-a}\right)
-\frac{\exp(dh(a))}{N}\right)(1-a)\frac{k}{L}.
$$

Pack $\lfloor\min(m/u,n/v)\rfloor$ copies of the block in §2.3. Rounding
loses at most one block, and $B\le\exp(dh(a))$ by the existing Tau Ceti
binomial bound. For fixed $0<c<1/h(q)$ take $d=\lfloor cL\rfloor$ and
$k=\lfloor qd\rfloor$. As $N\to\infty$ and $p\to q\in(0,1)$, prove
$0<k<d$ eventually, $a\to q$, $k/L\to qc$ and $\exp(dh(a))/N\to0$.
This gives an eventual lower bound by every real number below $q(1-q)c$.

*Needs:* §2.3, §3.1, Mathlib floor estimates and real limits, Tau Ceti binomial upper bound.

### 4.3 The limit and the square case

Under the summary hypotheses, derive the limit for any indexing filter
[H, Theorem 3.1]. Let $\varepsilon$ decrease to zero in the upper estimate
and let $c$ approach $1/h(q)$ from below in the lower estimate. Convert
from nats to bits. Specialize to $m=n$ and normalize by $m\log_2 m$.

```lean
noncomputable def size (m n : ℕ) : ℝ := (m : ℝ) + n
noncomputable def propn (m n : ℕ) : ℝ := m / size m n

theorem density {α : Type} {l : Filter α} {m n : α → ℕ} {q : ℝ}
    (hs : Tendsto (fun i => size (m i) (n i)) l atTop)
    (hq : q ∈ Set.Ioo (0 : ℝ) 1)
    (hp : Tendsto (fun i => propn (m i) (n i)) l (𝓝 q)) :
    Tendsto (fun i => (D (m i) (n i) : ℝ) /
      (size (m i) (n i) * Real.logb 2 (size (m i) (n i)))) l (𝓝 (F q)) := by sorry

theorem square :
    Tendsto (fun m : ℕ => (D m m : ℝ) / (m * Real.logb 2 m))
      atTop (𝓝 (1 / 2)) := by sorry

end TauCeti.ConsecutiveCubeLayers
```

*Needs:* §§4.1–4.2, §3.1, Mathlib filter limits and change of logarithm base.

*Check:* For equal parts the limit is $1/4$ with denominator $2m\log_2(2m)$
and $1/2$ with denominator $m\log_2 m$.

## Scope and ownership

This roadmap covers induced incidences with prescribed parts, including the
empty cases, and the leading asymptotic for interior limiting proportions.
[AMW] studies graph embeddings that can omit incidences. [AS] optimizes
over the split at fixed total size. The exponential-matrix applications in
[H] require separate logarithm hypotheses and lie outside these targets.

*Symmetric chain decompositions, Sperner properties and Dedekind numbers*
treats chains and antichains. *Entropy and source coding* treats information
in random variables and codes. Neither supplies a new target here.

## Exact supplier contracts

### From Mathlib

- `Set.Sized`, `Finset.powersetCard`, `Finset.mem_powersetCard`,
  `Finset.card_powersetCard` and `Finset.disjSum` supply uniform families,
  full levels and padding. Use finite function spaces and decidable
  quantification for the bounded search.
- `Nat.findGreatest`, `Nat.findGreatest_is_greatest` and
  `Nat.findGreatest_of_ne_zero` handle attainment. Use
  `Nat.choose_succ_succ` and `Nat.choose_succ_right_eq` for the block counts.
- `Real.binEntropy_pos`, `Real.binEntropy_continuous`,
  `Real.strictConcave_binEntropy`, `Real.deriv_binEntropy` and
  `Real.deriv2_binEntropy` supply the entropy calculus. Use
  `tendsto_nat_floor_div_atTop`, `Real.tendsto_log_atTop`,
  `Real.tendsto_exp_atBot` and `Real.logb` in the limit arguments.

### From Tau Ceti

`TauCeti.Analysis.SpecialFunctions.BinaryEntropy` supplies
`TauCeti.choose_le_exp_mul_binEntropy`, the upper bound for
$\binom dk$ in §4.2. The proof only needs the upper estimate.

## References

- [H] Adam Henriksson, [*Algebraic entries of exponential matrices and consecutive layers of the cube*](https://zenodo.org/records/25137754),
  preprint v1, 12 December 2026. Sections 1–2 specify the pattern problem.
  Theorem 3.1 and Lemma 3.2 give the extremal estimate and entropy inequalities.
  The preprint credits GPT-6.3 Astra for the main AI contributions to the proof.
- [L] [Accompanying Lean 4 formalization](https://zenodo.org/records/25138461),
  Lean v4.28.0. Within `Exponentials`, the modules `Cube`, `Families`, `Entropy`,
  `Potential`, `Upper`, `Lower` and `Density` give proofs of the combinatorial
  results. The source serves as a reference for an independent implementation.
- [AS] Maria Axenovich and Arsenii Sagdeev,
  [*Largest density of a layered subgraph of a hypercube*](https://arxiv.org/abs/2607.16556),
  2026.
- [AMW] Maria Axenovich, Ryan R. Martin and Christian Winter,
  [*On graphs embeddable in a layer of a hypercube and their extremal numbers*](https://arxiv.org/abs/2303.15529),
  *Annals of Combinatorics* 28 (2024), 1257–1283.
