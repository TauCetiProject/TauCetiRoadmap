# Roadmap: Squares in arithmetic progressions and the strong and super-strong forms of Rudin's conjecture

**Summary.** Among all nonconstant arithmetic progressions of $N$ integers,
$1,25,49,73,\ldots$ contains as many squares as possible for every $N\ge6$.
If $N\ge8$ and $24N-23$ is a square, every maximizing progression is a
positive square multiple of this one, up to reversal. These are the strong
and super-strong forms of Rudin's conjecture on squares in arithmetic progressions.

At length eight the reference progression has five squares, the last
of which is $169$. Starting one term earlier at $-23$ gives only four.
At length nine the two progressions tie. To distinguish these cases the
proof keeps track of both endpoints of the shortest interval containing
a given number of squares.

Mathlib's finite ordered sets supply the passage between counts
and increasing lists of indices. Its theory of factorization and modular
arithmetic supplies the normalization of a progression and the local
restrictions on its roots. The [Elliptic curves roadmap](../EllipticCurves/README.md)
supplies descent, reduction and heights for the test on four chosen indices.

The first layers identify the sharp span and reduce a failure to a primitive
progression. Estimates for five terms, sign matrices and short configurations
then produce a block of twenty-one squares. The last layers develop an
arithmetic test for four positions, prove completeness of the finite search
and deduce the two extremal theorems.

## Conventions

Write $Q(N;q,a)$ for the number of $j\in\{0,\ldots,N-1\}$ such that
$qj+a$ is an integer square. Zero counts. Take $N$ natural, $a$ integral
and $q$ a positive integer after reversing a decreasing progression.
Use $(q,a)$ in that order. Write $K(N)=Q(N;24,1)$ and $M(N)$ for the
maximum over these $q,a$. A **jump** is a length $N$ for which $24N-23$
is a square. Use integer subtraction in this test.

A **hit** is a square index. A list of hits is strictly increasing and may
omit intervening hits. Its span is the last index minus the first. Write
$m$ for the number of hits and $n=m-1$ for the number of gaps. All
logarithms are natural. A decimal in an inequality is an exact rational.
Use the full square multiple in the equality statement before passing to
squarefree gcd.

## Layer 0: Counts and the reference progression

### 0.1 Finite segments

Define `hits` and `count` as in [Suggested.lean](Suggested.lean).
Prove `mem_hits`, the zero and successor formulas, monotonicity in the
length, the bound by $N$ and the rule for splitting a segment at $L$.
The second part starts at $a+qL$. Prove reversal by the bijection
$j\mapsto N-1-j$. Prove that multiplication of both parameters by a
positive square preserves the set of hits, including the converse by
divisibility of the square root.

Show that the set of attainable counts has a greatest element. Relate
$m\le Q(N;q,a)$ both to a strictly increasing map from `Fin m` into the
hits and to a translated list starting at zero with span less than $N$.
In the translated formulation keep the first index $t$ and the inequality
$t+v_{m-1}<N$ for $m>0$.

*Needs:* Mathlib `Finset.range`, `Finset.filter`, `Finset.orderEmbOfFin`,
`IsSquare`, `Nat.sSup_mem` and integer divisibility.

**Check.** The three terms $-1,0,1$ contain two squares. Scaling by zero
would make all three squares.

### 0.2 Reference hits and jump lengths

Enumerate the positive integers coprime to six in increasing order as
$r_n=3n+1+(n\bmod 2)$, starting with $r_0=1$. Prove
$x^2\equiv1\bmod24$ exactly when $\gcd(x,6)=1$. Set
$P(n)=\lfloor r_n^2/24\rfloor$ and $H_m=P(m-1)$ for $m\ge1$.
Prove $24P(n)+1=r_n^2$, strict increase of $P$ and
$P(i+j)>P(i)+P(j)$ for $i>0$ and $j\ge2$ by separating parities.

Prove `reference_threshold`, namely $n<K(N)$ iff $P(n)<N$.
Deduce $K(P(n)+1)=n+1$. Identify `Jump` with $N=P(n)+1$ for some
$n$, and with an increase of the reference count for $N>0$.
Establish the two expressions

$$
H_m=\begin{cases}
m(3m-2)/8 & m\text{ even},\\
(m-1)(3m-1)/8 & m\text{ odd}.
\end{cases}
$$

*Needs:* §0.1, Mathlib `Nat.ModEq`, `Nat.Coprime` and `StrictMono`.

**Check.** The first seven positions are $0,1,2,5,7,12,15$.
The fifth square occurs at length eight.

### 0.3 Compression and the equality case

Translate the first hit to zero. Write the gcd of the start and step as
$b^2g$ with $g$ squarefree and $b,g>0$, then divide out $b^2$.
Write the remaining pair as $(gQ_0,gA)$ with $\gcd(Q_0,A)=1$.
Prove that $g\mid A$, $\gcd(g,Q_0)=1$ and every hit has index divisible
by $g$. Under $j=gt$ the hit condition is precisely that $A/g+Q_0t$
is a square. Record both directions and the factor $g$ on the span.

For a primitive progression treat step one by the bound $(m-1)^2$.
A primitive hit of value zero forces step one. For step 24 use the
reference enumeration and strict inequality of §0.2 to prove that span
at most $H_m$ for $m\ge5$ forces first value one and span exactly $H_m$.
Equality in the original progression then forces $g=1$ and restores
$(24b^2,b^2)$ at the first hit.

Call a **rival** a pair $q>1$, $q\ne24$, $a>0$, $\gcd(q,a)=1$ together
with $m\ge5$ hits $0=v_0<\cdots<v_{m-1}\le H_m$. Prove that if
$n\ge4$, $N\le P(n)+1$ and $n<Q(N;q,a)$, then either $N=P(n)+1$
and `IsScale q a`, or a rival exists. Retain the equality of the first
selected index to zero when the span fills the segment.

*Needs:* §§0.1–0.2, Mathlib `Int.gcd`, `Int.exists_gcd_one`,
`Nat.sq_mul_squarefree_of_pos` and `Squarefree`.

**Check.** For $(q,a)=(2,0)$, the hits at $0,2,8$ become $0,1,4$.
Removing only a common square would miss this compression.

## Layer 1: Estimates and local exclusion tests

### 1.1 Five hits and a block of consecutive gaps

For positive coprime $q,a$, prove the following estimate for any five
hits of span $D$ [S, `Pivot/Five.lean`], with $c_0=0.011595$.

$$
c_0\log q\le 7.725\log D+8+\max(9,\log(7D)).
$$

Develop the signed-pivot argument of [K] and [S]. For the five positive
roots prove the difference-of-squares identities, the selection of
compatible signs and the local valuation and archimedean bounds for each
rotation. Establish the cyclic estimate used to sum them, including the
local-to-global inequality and spectral bound of [O]. Give the finite
support argument for each prime sum, the bound for all complex embeddings,
and the specialization to the five roots. These results, including the
spectral estimate and the product formula calculation, are targets of
this section. The statement of Beal's conjecture is not an input.

For $8\mid q$, prove the supporting-plane estimate of [S, `MeanTangent`]
at the equal gaps $(s,s,s,s)$ for every $s>0$. With $d_i$ the four gaps,
its right side for $s c_0\log q$ is
$sT(s)+\sum_i\lambda_i(d_i-s)$, with the four nonnegative coefficients
`weightA` through `weightD` there and

$$
T(s)=2.020+\tfrac{17}{3}\log2+\tfrac54\log3+4.04638\log s.
$$

Sum over the $k-4$ five-hit sublists in a block of $k\ge5$ selected
hits. Each fixed gap slot sees distinct gaps. Deduce
$c_0\log q\le T(s)$ when the span is at most $(k-4)s$.
Prove the averaged estimate in [H, §4.1] by summing the logarithmic
inequalities before taking the numerical upper bound.

*Needs:* §0.1, Mathlib `Nat.factorization`, `AlgebraicClosure ℚ_[p]`,
`Real.log`, finite sums and the product formula for number fields.

### 1.2 Four positions on a split cubic

Normalize four distinct positions as $z+\varepsilon h i$ for
$i\in\{0,b,c,d\}$ with $0<b<c<d$, $\gcd(b,c,d)=1$, $h>0$ and
$\varepsilon=\pm1$. Prove existence, uniqueness for a fixed direction
and the reflection rule $(b,c,d)\mapsto(d-c,d-b,d)$. Require a positive
square $A=a+qz$ and put $\tau=\varepsilon hq/A$.

Set $u=b(d-c)$ and $v=c(d-b)$. Prove $0<u<v$, nonsingularity of
$E:y^2=x(x+u)(x+v)$ and membership of $T=(bc,bcd)$. Show that the four
hits yield a rational point $P$ at $x=bc+bcd\tau$. The three factors
there are $bc(1+d\tau)$, $bd(1+c\tau)$ and $cd(1+b\tau)$. Each ratio
to the corresponding factor at $T$ is a square. Derive $P-T\in2E(\mathbb Q)$
by identifying the split Kummer map, including its values at the identity
and the points of order two. Prove the change $X=x+v$ to
$y^2=X(X-v)(X-(v-u))$ and $X(T)=cd$.

*Needs:* §0.1, EllipticCurves Layer 6.

**Check.** For $(b,c,d)=(1,2,4)$ the parameters are $(u,v)=(2,6)$,
$T=(2,8)$ and $X(T)=8$. Reversing the order gives $(2,3,4)$.

### 1.3 Rank, torsion and saturation certificates

For the curves of §1.2 build a sound checker for three conclusions.
The rational rank is one, the torsion is killed by two, and $T$ generates
modulo torsion. Prove a finite square-class bound using signs and primes
dividing $2uv(v-u)$. At other primes either all three valuations coincide
and are negative and even, or at most one is positive and it is even.
Prove the real and local image constraints, the reduction to binary
linear algebra and the validity of elimination certificates. An upper
bound of eight on the two-Selmer group gives rank at most one because
there are four rational points killed by two. Require independence of
the two torsion generators and $T$ modulo doubles.

Use good reduction and exact point counts to bound the torsion,
checking the residue characteristic restrictions for each primary part.
For odd saturation derive the finite test of [K, rank-window, §1].
If $T=[\ell]R$ for an odd prime, use each branch point of
$Y^2=\prod_i(z+s_i)$ as origin, with $s_i=0,b,c,d$. For the reduced
fraction $z(R)=A/Q$, $A>0$, show that $Q\ne0$ and each $A+s_iQ$ is a
positive square dividing $|\prod_{j\ne i}(s_j-s_i)|$. This follows
from integrality on the four cubic models and the square classes.
Enumerate the two extreme divisors, recover the signed slope and test
the two middle values.

For the split-coordinate implementation of [H, §7.1], prove separately
that $X(T)=d_0g^2$ with $d_0$ squarefree gives candidates $X(R)=d_0i^2$.
Derive the finite bounds on $i$ and the necessary square tests
$(X(R)-e)(X(T)-e)$ for $e=v,v-u$. Check the surviving candidates
exactly. In each version prove that an accepted certificate excludes
all odd prime divisors of the index. An inconclusive test cannot
exclude a quartet.

Deduce $P=\pm[k]T$ for odd $k\ge3$ from §1.2 and these three group
conclusions. The cases $k=\pm1$ have abscissa $bc$ and cannot realize
a nonzero step.

*Needs:* §1.2, EllipticCurves Layer 3, EllipticCurves §4.2,
EllipticCurves Layer 6, Mathlib `ZMod`, `Matrix.rank` and `Finset`.

### 1.4 A certified finite test for a quartet in a longer list

Develop a test parametrized by the required number of hits, an allowed
step range, a bound for the span and a height bound. Use the normalization
of [K, §2] in the split coordinates. Bound the height of $[k]T$ from above
using the numerator and denominator of $x(P)$ and the explicit duplication
bound. Prove a positive lower bound on the height of $T$ from repeated
duplication with gcd reduction. Quadraticity bounds $k$.

For each remaining multiple and dilation reduce
$(x([k]T)-bc)/(hbcd)=U/V$, with $V>0$. Prove $U/V=\varepsilon q/A$ at
an occurrence and hence $|U|=q$ by coprimality. Each additional hit at
oriented distance $w$ forces $V(V+wU)$ to be a square. Intersect the sets
of square residues over any finite list of moduli. Show that if for
each $k$ the step is impossible or too few offsets survive, the quartet
cannot occur within such a list. Prove the same implication for reflected
and translated positions. A forbidden quartet in a long list need not
be impossible as a four-hit configuration by itself.

*Needs:* §§1.2–1.3, EllipticCurves Layer 6, Mathlib `Int.gcd`,
`ZMod` and `Nat.sqrt`.

## Layer 2: Short and long lists of squares

### 2.1 Minimal rivals and parity

Choose a rival with the least number of hits. A sublist of $k$ of its
hits with $5\le k<m$ has span strictly greater than $H_k$ by translation
and minimality. For $m\ge13$ and odd $q$, odd roots occupy one index
class modulo eight and even roots one class modulo four. With
$u=\lceil m/2\rceil$ and $w=\lfloor m/2\rfloor+1$ prove
$H_m<8H_u$ and $H_m<4H_w$. Pass to the corresponding subprogression
and apply §0.3 to contradict minimality.

For even $q$ the roots are odd. Divide the indices by $8/\gcd(8,q)$
and multiply the step by the same factor. Preserve primitivity and show
that a new step of 24 is impossible by §0.3. Thus in this range there is
a minimal rival with step divisible by eight if there is any minimal rival.

*Needs:* §§0.2–0.3, Mathlib `Nat.ModEq`.

### 2.2 Inclusive searches through twenty-one hits

Prove the short cases $5\le m\le13$ by the inclusive argument in
[V, §7.1]. For the range of [GX, Theorem 1], prove the position
exclusions of [V, `Rudin/Twelve.lean`]. Derive the four-square
obstruction by descent as in [P]. Use square classes modulo 16 and
32 for odd steps. For $8\mid q$ use $H_m\le12(m-4)$ and §1.1 at
$s=12$ to bound $q<10^{660}$. Prove the arithmetic for each excluded
set and coverage of all subsets of $[0,H_m]$ of the required size.
Include the thirteenth hit via [V, `Rudin/Cover12.lean` and
`Rudin/SpanResult.lean`]. The subscript 12 here counts gaps.

For $14\le m\le21$ prove the two-direction selection in [H, §3].
For $f_i=v_i-11i$ take its last maximum and first minimum. Use the
bounds for shorter sublists to prove $f_i-f_{i+t}\le63$ for
$1\le t\le9$. Comparing the two extrema with $f_{10}$ and then $f_9$
gives eleven hits in one direction. Their distances satisfy $s_i<11i$
for $1\le i\le10$ and $s_i+33\le11i$ for at least one of these indices,
or the exceptional bounds below hold.

Prove the soundness of the short quartet tables and the two-direction
search of [S, `SmallWideDFS`] with the inclusive endpoints of [V].
Use §1.4 for arithmetic exclusions and validate each terminal case.
A failed search after deleting one index proves that index compulsory.
Five compulsory positions in span seven reduce to the five-hit case.
Prove the resulting absence of rivals through $m=21$ by strong induction.

*Needs:* §§0.2–0.3, §§1.1–1.4, §2.1.

**Check.** At $m=20$ the endpoint is $145$ and $145-11\cdot19=-64$.
Retain the additional case $s_i\le11i$, $s_9=67$, $s_{10}=78$.
The bound $-65$ would lose this case. For $q=120$ and first root one,
the thirteenth root is $91$, giving span $69=H_{13}+12$.

### 2.3 Signs and prime divisors

Work with a minimal rival satisfying $8\mid q$ and $m\ge22$. Write
$R=q/4$, $Y=3m^2/8$, $P_p=p^{v_p(R)}$ and $w_p=\log P_p$ for each
$p\mid R$. Choose signs $\sigma_{pi}$ by comparing positive roots
$x_i$ to $x_0$ modulo $P_p$. At two require congruence modulo $2P_2$.
Prove the product divisibilities for pairs of roots with equal and
opposite signs. Deduce the centered estimate [S, `MiddleCenter`]

$$
m\left((m-1)\sum w_p^2-(\log R)^2\right)
 \le (m-1)^2\log^2(3m^2/4).
$$

For $22\le m\le219$ first obtain at least 18 distinct primes by the
support estimates of [S, `MiddleShort`, theorem `eighteen`]. Apply
Cauchy–Schwarz separately to the smallest four prime divisors and the
rest, then to the smallest eleven and the rest. Prove the endpoint
comparisons and convexity argument of [H, §4.2] with exact integer
inequalities. Deduce $\omega(q)\ge m-4$ and, for $m\ge25$,
$\omega(q)\ge m-3$. Prove $q\ge8\prod_{3\le p\le61,\ p\ {\rm prime}}p$
using $8\mid q$.

*Needs:* §1.1, §§2.1–2.2, Mathlib `Nat.primeFactors`, `Nat.factorization`,
`Real.log` and finite Cauchy–Schwarz.

**Check.** The product with the factor eight is $469153525437627883933080$.
The factors of $q/4$ still include two.

### 2.4 Exclusion from 220 hits onwards

For $m\ge2000$, group disjoint runs of four gaps. Prove that one has
sum $D\le2m$. Apply §1.1 and the sign lower bound
$\log q\ge 7(m-314)+1984$ from [V, `Rudin/Large.lean`]. Prove this
lower bound by counting sign patterns with the prime-power weights
of §2.3. Compare the two bounds at $m=2000$ and use the tangent bound
for $\log$ beyond this endpoint.

For $220\le m\le1999$ establish the averaged upper bound
$\log q<2195+2(m-220)$ and the estimate $0.96m\log m<\log(q/4)$
of [S]. Select the nonsingular minor with $m-15$ distinct odd prime
rows of [S, `DetChoice` through `DetFinal`]. Prove its divisibility
and Hadamard bounds and then

$$
\log q\ \ge\ \frac{m-1}{m}
\left(2\sum_{p\in S}\log p-\frac m9\log m-10\log Y\right)
\ \ge\ 2195+2(m-220).
$$

Verify the last comparison with the first $m-15$ odd primes and rational
enclosures for logarithms. These two exclusions leave $22\le m\le219$.

*Needs:* §1.1, §§2.2–2.3, Mathlib `Matrix.det`, `Matrix.adjugate` and `Real.log`.

### 2.5 A determinant that records small prime powers

For $176\le m\le219$ construct the matrix of [H, §5.1]. Maximize total
row score among nonsingular choices from the nine rows $(x_i v_i^j)_i$
for $0\le j<9$, the constant and two-adic sign rows, odd-prime sign
rows and coordinate rows. The scores are respectively $8192$, $4096$,
$\min(4096,P_p)$ and zero. Prove the cofactor orthogonality forced by
maximality. For every selected odd prime prove $P_p^9\mid\det A$ by
truncating $(1+qv_i/x_0^2)^{-1/2}$ at degree eight. Justify inversion
modulo $P_p^9$ and the lift from a sign modulo $p$.

Let $S$ be the selected odd primes and $X=x_{m-1}$. Bound powers of
two in the determinant by subtracting one sign row from the others.
Prove the monic change of basis and the nine sup norm bounds of [H, §5.2],
including the separate case of a missing monomial row. With
$Z=2\log X-2\log Y$, prove $(m-1)Z/m\le\log q$ by summing the
pairwise sign bounds. Establish the preliminary determinant inequalities
before using the improved bound on the number of coordinate rows.

*Needs:* §§2.3–2.4, Mathlib `Matrix.det`, `Matrix.adjugate` and polynomial evaluation.

## Layer 3: Selection of twenty-one hits

### 3.1 Weighted cutoffs

For $176\le m\le199$ and $0\le B<4096$, let $S_B$ be the primes of
$S$ with $P_p\le B$ and $C_B$ all odd prime divisors of $R$ with
$P_p\le B$. Prove the projection estimate of [H, §5.3] for $u\ge0$,

$$
|S_B|(2u\log R-u^2)\le m^2(10.31)^2+2um\sum_{p\in C_B}w_p.
$$

Project onto the span of cofactor vectors of rows of score at most $B$.
Use the centered sign matrix, its Frobenius norm bound and the trace of
the projection. Treat a negative left factor separately. Establish the
integer cutoff rule in [H, §5.4] by bounding the odd least common multiple
up to $B$ and rounding outwards. Sum the increments in truncated weights
in increasing order of the cutoffs. Prove the successive bounds with
one fixed matrix throughout the iteration.

Verify the four lower bounds for $\log q$ in §3.2 and the three lower
bounds $2128,2134,2145$ at $m=190$, $191\le m\le193$ and
$194\le m\le199$ respectively. Contradict the last three by §1.1 with
$s=Y/(m-4)$. Prove the remaining estimates of [H, §5.5] for $200$,
$201$–$209$, $210$–$211$ and $212$–$219$. Here the larger bound on
$\log(2Y)$ is $10.5$. Prove the improved prime sums and the dichotomy
between an extra sign row and $\log q\ge Z+6$ where used. This leaves
$m\le189$.

*Needs:* §§2.3–2.5, §1.1, Mathlib `Matrix.trace`, orthogonal projections
and `Nat.lcm`.

**Check.** At $m=181$, $W=1660$ and $j=164$, the first two cutoffs in
[H, §5.4] contribute $163\cdot158+162\cdot187=56048$ to the integer sum.

### 3.2 Step and spacing bounds

Show $3\mid q$. Otherwise hits with roots prime to three lie in a
single class modulo three and the remaining hits in one class modulo
nine. Use $u=\lceil3m/5\rceil$, $w=m+1-u$, $3H_u>H_m$ and $9H_w>H_m$
as in §2.1. Combine this with the bound $T(75.65)<3089c_0\log2$ to obtain

$$
24\mid q,\qquad 469153525437627883933080\le q<2^{3089}.
$$

Apply §1.1 to each sublist of $t+1$ hits, $t\ge4$. For each of the
last four rows below prove $v_{j+t}-v_j>(t-3)\rho$ by verifying
$T(\rho)<c_0\log q$ from the indicated lower bound. Put
$\Delta_m=H_m-73(m-20)$. Check its maxima separately on each parity.

| $m$ | Lower bound for $\log q$ | $\rho$ | Maximum $\Delta_m$ | Lower bound if at most 19 hits follow |
| --- | ---: | ---: | ---: | ---: |
| 22–175 | | | 82 | 145 |
| 176–181 | 1800 | 28 | 442 | 448 |
| 182–185 | 1955 | 44 | 697 | 704 |
| 186–187 | 2020 | 52 | 829 | 832 |
| 188–189 | 2069 | 61 | 964 | 976 |

*Needs:* §§2.1–2.4, §3.1, §1.1.

### 3.3 The strict window

Take the last maximizer $j$ of $v_i-73i$. If $t=m-1-j\le19$ then
$\Delta_m\ge73(19-t)+v_{m-1}-v_j$. For $t\le3$ use $16\cdot73$ as
a lower bound. For $4\le t\le19$ use $H_{t+1}$ on the first row of
§3.2 and the spacing bounds on the other rows. Prove that the right
side is at least the last column, a contradiction.

Take $z_i=v_{j+i}-v_j$ for $0\le i\le20$ and $A=a+qv_j$.
Prove $z_0=0$ and $z_i<73i$ for $i>0$ using the **last** maximum.
For the size field of `Window`, prove the bound
$\log(a+qv_{m-1})<2274$ of [H, §7.2] by applying the pairwise sign
estimate of [K, §2] to the original hits. One can use
$x_{\max}^2\le 5H_m^2q^{m/(m-1)}$, $\log q<2142$,
$\log q/(m-1)<103$ and $H_m<33825$. Show the bound survives translation.
Conclude `rigidity_or_window`. The selected block can belong to a
different progression from the one in the original comparison.

*Needs:* §§0.1–0.3, §§2.1–2.4, §§3.1–3.2.

**Check.** The upper limits for $z_1,z_2,z_{20}$ are $72,145,1459$.
The common step and the translated start are still coprime.

## Layer 4: Arithmetic for the strict window

### 4.1 Bounding the odd multiples

Specialize §§1.2–1.4 to four entries of `Window`. Use the logarithmic
height $\widehat h(P)=\lim_{j\to\infty}4^{-j}h(x([2^j]P))$, without
a factor of one half, where $h$ is the natural logarithm of the maximum
of the absolute numerator and positive denominator in lowest terms.
Prove the height comparison for the split coordinates of [H, §7.2].
Use $d\le1459$, the step bound and the bound on the largest term to
show $\widehat h(P)<2290$. Account explicitly for the translation of
the abscissa in §1.2 and for conversion from the base-two bounds of [K].

After three duplications of $T$, compute an integer $L$ with
$0.69L\le3\cdot4^3\widehat h(T)$. Require $L>0$. Prove that the
integer bound for the candidate multipliers is

$$
3\le k\le M_0=\left\lfloor
\sqrt{\frac{300\cdot2290\cdot4^3-1}{69L}}\right\rfloor,\qquad k\text{ odd}.
$$

Justify the subtraction of one by the strict inequality on the integer
$69k^2 L$. A lower bound of zero on the height of $T$ certifies nothing.

*Needs:* §§1.2–1.4, §3.3, EllipticCurves Layer 6.

### 4.2 Exact tests on signed offsets

For every odd $k$ in §4.1 calculate $x([k]T)$ by duplication and
differential addition. In the original coordinates prove

$$
x(P_1+P_2)x(P_1-P_2)=
\left(\frac{x(P_1)x(P_2)-uv}{x(P_1)-x(P_2)}\right)^2
$$

when all displayed coordinates exist and the denominator is nonzero.
Handle exceptional cases by the group law or leave the quartet available.
Prove that the step test of §1.4 can be performed before cancellation
by multiplying the two bounds and the divisibility modulus by the gcd.
Never use the pair $(0,0)$ to certify a rejection.

For $-1640\le w\le1640$ store the offset at bit $1640-w$.
Prove that the residue masks computed from $V(V+1640U)-iUV$ contain
every offset of a genuine block. In either orientation all 21
distinct offsets lie in this range since the span is at most 1459. Reject only if every
multiplier fails the step test or retains at most twenty offsets.

*Needs:* §1.4, §4.1, Mathlib `Nat.testBit` and `ZMod`.

### 4.3 Certified rows for both orientations

Represent a row $(r,s)\mapsto t$ by its assertion that hits at
$x,x+r,x+s$ in a qualifying block forbid $x+t$. For each accepted
shape and dilation enter both $(hb,hc)\mapsto hd$ and
$(h(d-c),h(d-b))\mapsto hd$. Prove validity under finite union,
translation and reflection. Give a decoder from the packed representation
to sets of forbidden positions and prove that shifts and bitwise union
implement these operations exactly. Include a proof that no out-of-range
bit can rule out a legal position.

*Needs:* §§4.1–4.2, §1.2, Mathlib `Nat.shiftRight` and `Nat.testBit`.

**Check.** The reflected row for $(b,c,d)=(1,2,4)$ at dilation three is
$(6,9)\mapsto12$ if the original row $(3,6)\mapsto12$ is certified.
Neither row may be inserted merely because the shape was proposed.

## Layer 5: Certified exhaustive search

### 5.1 The prefix invariant

Given a finite family of rows, specify a search state by a strictly
increasing prefix starting at zero and the remaining possible positions.
Every completion respecting the rows must extend the prefix using only
the remaining positions. When taking the least available position $x$,
remove $x$ and all fourth positions forbidden by the new triples ending
at $x$. When skipping it remove only $x$. Prove the invariant for both
operations, including that every completion is retained by one branch.
Prove that right shift by the translation realizes the update for the
reverse bit numbering of §4.2.

*Needs:* §4.3, Mathlib `Finset.min'`, `Finset.erase` and `List.Pairwise`.

### 5.2 Pruning and termination

For a prefix of length $\ell$ and an ordered set $y_1<y_2<\ldots$ of
available positions, prove the two pruning rules. Fewer than $21-\ell$
positions cannot suffice. If $y_r\ge73(\ell+r-1)$ for some
$1\le r\le21-\ell$, every completion would violate the strict bound at
the corresponding index. Prove correctness for a search that takes
both branches otherwise. Reaching length 21 or running out of fuel
returns failure to certify. Prove that 1641 steps suffice for this
board. Show that traversal of disjoint ranges of the first positive
index and conjunction of the answers agree with the sequential test.

*Needs:* §3.3, §5.1, Mathlib `Finset.orderEmbOfFin`.

**Check.** The first two positive entries satisfy $1\le b\le72$ and
$b<c\le145$, giving $\sum_{b=1}^{72}(145-b)=7812$ initial pairs.

### 5.3 Arithmetic and traversal on the same data

Construct a finite family of rows satisfying both the arithmetic
checker and the exhaustive traversal. Supply proofs of both evaluations
and of the identity of the input tables, including the effect of deleting
unselected records. Derive `no_window` from the soundness results.
The target admits no assumption that an external checker returned true.
For a kernel proof, split the computations into proved arithmetic batches
and disjoint search branches, with composition lemmas for both.

The reference computation [H, §§7 and 9] selects 7,169,051 of 7,192,384
primitive proposals and uses 9,720,196 dilated quartets before reflection.
It leaves $(0,32,65,825)$ at dilation one available. The arithmetic
rejection of this proposed exclusion is a useful regression test.
The paper reports 443 native arithmetic evaluations and one native
traversal. The target here is proof of the exclusions and of exhaustive
coverage. Matching the recorded counts is a diagnostic.

*Needs:* §§4.1–4.3, §§5.1–5.2, §3.3.

## Layer 6: Extremal consequences

### 6.1 Sharp span and the two conjectures

Deduce `rigidity` from `rigidity_or_window` and `no_window`. Apply it
to the segment between any $m\ge5$ selected hits. Prove that their
span is at least $H_m$ and that equality forces step $24b^2$ and value
$b^2$ at the first selected index. Show sharpness with the reference
progression.

For $N\ge6$ use $n=K(N)\ge4$ and $N\le P(n)$ to rule out an extra
hit. This gives `strong` and $M(N)=K(N)$. At a jump $N\ge8$, the
last reference term gives $K(N)=K(N-1)+1$. Apply rigidity with
$n=K(N-1)$ and recover the original start since there is no slack.
Use square scaling for the converse. Prove `superStrong` and `unique`
and the version with reversal restored [H, Theorems A and B].

*Needs:* §§0.1–0.3, §3.3, §5.3.

### 6.2 Inverting the count and testing uniqueness

Prove that $m\ge5$ hits fit in $N$ terms iff $H_m<N$.
For $N\ge6$, put $r=\lfloor\sqrt{24N-23}\rfloor$. Count the two
invertible classes modulo six to prove

$$
M(N)=\left\lfloor\frac{r+1}{6}\right\rfloor+
     \left\lfloor\frac{r+5}{6}\right\rfloor .
$$

For $N\ge8$ prove uniqueness among increasing progressions with squarefree
gcd iff $N$ is a jump. At a nonjump $(24,-23)$ has $K(N-1)=K(N)$ hits.
For $0\le N\le5$ use the four-square obstruction and the initial segments
of $49+120j$ to obtain $0,1,2,3,3,4$ respectively.

*Needs:* §§0.1–0.2, §2.2, §6.1, Mathlib `Nat.sqrt`.

**Check.** $K(5)=3$ but $M(5)=4$. At length six, $49+120j$ and
$1+24j$ tie even though six is a jump. Both lower cutoffs matter.
At $N=10^{12}$ the formula gives $1632993$.

## Scope and ownership

The objects here are square indices, compression of progressions, sharp
spans, signed root estimates, arithmetic certificates for quartets and
a proof of finite search coverage. The question concerns individual
square terms. The [perfect powers roadmap](../ErdosProgressionPowers/README.md)
concerns a product of terms. The elliptic-curve theory belongs to
[EllipticCurves](../EllipticCurves/README.md). The specialization to the
split cubic, its finite tests and their translation to forbidden positions
belong here.

The ordinary conjecture in [R] asks for an $O(\sqrt N)$ bound.
The exact maximum and its equality cases are the targets here.
[GX] supplies the classical small cases and formulates the uniqueness
question. [K] and [S] give complementary step comparisons for the
maximum. Including the endpoint $H_m$ is necessary for the equality case.
The argument in [H] is a preprint. The mathematics above specifies the
work independently of the layout and execution strategy of its proof files.

## Exact supplier contracts

### From Mathlib

Use `Finset.range`, `Finset.filter`, `Finset.orderEmbOfFin`,
`Finset.card_le_card` and `StrictMono` for segments and ordered
subsets. Use `IsSquare` on integers, `Int.gcd` with values in the
naturals and `Squarefree` on that gcd. Use `Nat.primeFactors` for the
support and `Nat.factorization` for exponents. Use `ZMod` for residue
tests, `Real.log` for heights, and finite-dimensional real inner product
spaces, determinants, adjugates and traces for the sign estimates.
Derive the constants and all specialized inequalities in this roadmap.

### From Tau Ceti and EllipticCurves

Use `WeierstrassCurve.Affine.Point` for rational points. Use
[the explicit rank bound](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/RankBound.lean)
`WeierstrassCurve.Affine.pow_rank_le_card_selmerGroup₂` with the factor
for rational two-torsion. [EllipticCurves](../EllipticCurves/README.md)
Layer 3 supplies finite-field point counts, §4.2 supplies the reduction
filtration and Layer 6 supplies finite generation, explicit descent and
quadraticity of the canonical height. Prove the specialized local image
bounds, saturation tests and numerical height estimates in §§1.2–1.4 and §4.1.

## References

- **[R]** Walter Rudin, *Trigonometric series with gaps*, J. Math. Mech. **9** (1960), 203–227, §4.6.
- **[GX]** Enrique González-Jiménez and Xavier Xarles,
  [On a conjecture of Rudin on squares in arithmetic progressions](https://doi.org/10.1112/S1461157013000259),
  LMS J. Comput. Math. **17** (2014), 58–76, Theorem 1.
  [Open text](https://arxiv.org/abs/1301.5122).
- **[K]** Alexey Kravatskiy, [Strong Rudin](https://github.com/alexlegeartis/RudinConjecture/tree/b9c7abe0cf099a56d608d5e65d6387a52e834277/strong).
  See [weighted signs](https://github.com/alexlegeartis/RudinConjecture/blob/b9c7abe0cf099a56d608d5e65d6387a52e834277/strong/notes/weighted-signs.tex),
  [the prime-factor obstruction](https://github.com/alexlegeartis/RudinConjecture/blob/b9c7abe0cf099a56d608d5e65d6387a52e834277/strong/notes/strong-rudin.tex)
  and [the rank-window argument](https://github.com/alexlegeartis/RudinConjecture/blob/b9c7abe0cf099a56d608d5e65d6387a52e834277/strong/notes/rank-window.md), §§1–3 and 5–6.
- **[S]** Evan Sinclair Smith, [Strong Rudin on two ranges](https://github.com/evnsnclr/rudin-strong-palomar/tree/77dfc92971b0f27c2cb73943a06252f36877703b).
  See [five hits](https://github.com/evnsnclr/rudin-strong-palomar/blob/77dfc92971b0f27c2cb73943a06252f36877703b/Pivot/Five.lean),
  [the supporting plane](https://github.com/evnsnclr/rudin-strong-palomar/blob/77dfc92971b0f27c2cb73943a06252f36877703b/Pivot/MeanTangent.lean)
  and [the relation between the two step ranges](https://github.com/alexlegeartis/RudinConjecture/issues/1).
  The development credits [Vincent Koc](https://github.com/vincentkoc/solved-conjectures/tree/1b550b81d0bfb47077a068c22091aa87aa14c66e/research/wikipedia/rudin-squares)
  for earlier work on primitive progressions.
- **[O]** OpenAI, [Beal, Lean development](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal).
  See [the cyclic estimate](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/Cyclic/Global.lean)
  and [the spectral inequality](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/Beal/SpectralBound/Inequality.lean).
- **[P]** The PaperLib contributors, Google DeepMind,
  [Squares in progression](https://github.com/google-deepmind/formal-papers/blob/6fbdced1be1cb1154052f19f5ca64052e32dc819/PaperLib/NumberTheory/Diophantine/SquaresProgression.lean).
  See also [the Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/Wikipedia/RudinsConjecture.lean)
  for the convention with positive coprime parameters.

### Development of the argument

- **v1 · 17 December 2026.** [Rudin-verification-v1](https://zenodo.org/records/25316930).
  The initial reduction to a sharp bound on the span of the square positions.
- **v2 · 17 December 2026 · [V].** [Lean development and research note](https://zenodo.org/records/25350812).
  The research note *Strong and super-strong Rudin via a sharp span bound*
  (`Rudin-span.pdf` in `Rudin-Lean.zip`) replaces the
  conditional height argument. Sections 7–11 give the proved ranges,
  the test at two successive jumps and the remaining exclusion
  $z_i\le90i$. See `Rudin/Benchmark.lean`, `Rudin/Targets.lean`
  and `Rudin/SpanTwentyOne.lean` in the archive.
- **v3 · 18 December 2026 · [H].** [The Strong and Super-Strong Forms of Rudin's Conjecture](https://zenodo.org/records/25376544).
  Theorems A and B, Lemma 2.1 and §§3–9. Weighted estimates yield
  $z_i<73i$ for positive $i$. Sections 7–9 describe the arithmetic
  exclusions, search and computational verification.
