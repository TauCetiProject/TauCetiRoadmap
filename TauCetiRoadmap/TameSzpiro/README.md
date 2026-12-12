# Roadmap: tame reduction symbols and primitive radicals of elliptic curves

**Summary.** Which primes survive division of $c_4^3-c_6^2=1728\Delta$ by
the common factor of the three terms? On a minimal integral equation of an
elliptic curve over $\mathbb Q$, the reduction symbol at each prime $p\ge5$
determines the order of the common factor and a bound for the contribution
of $p$ to the radical of the primitive triple.

Write $H=\max(|c_4|^3,c_6^2,1728|\Delta|)$. For a bad reduction class $T$ let
$R_T$ be the product of the primes $p\ge5$ in that class. Assuming rational
$abc$, the target for each $\varepsilon>0$ is

$$
H\le C_\varepsilon\prod_T R_T^{g_T+(1+\varepsilon/6)t_T}.
$$

The constant is uniform in the curve. The integers $g_T,t_T$ come from
the local table below. In particular, type $I_0^*$ contributes exponent
six for every $\varepsilon$, while $I_n^*$ for $n>0$ contributes
$12+\varepsilon$.

Tau Ceti supplies minimal models and Tate's algorithm.
Mathlib supplies prime factorization and radicals. Tau Ceti's rational
$abc$ interface supplies the hypothesis for the height estimate.

Layer 1 identifies the local table with the output of Tate's algorithm.
Layer 2 builds the products and proves the primitive radical divisibility.
Layer 3 gives the conditional height estimate.

## Conventions

Let $E/\mathbb Q$ be elliptic. Use a globally minimal integral equation
for $E$ and set

$$
 A=|c_4|^3,\quad B=c_6^2,\quad D=1728|\Delta|,\quad
 G=\gcd(A,B),\quad H=\max(A,B,D).
$$

All five quantities are natural numbers. The identity for the signed
invariants gives $G\mid D$ and $D>0$, hence $G>0$. Use $v_p$ on positive
integers only. Divisibility tests also apply to zero. At a prime $p\ge5$,
write $d=v_p(|\Delta|)=v_p(D)$ and $x=|c_4|$.

Use `TauCeti.ReductionSymbol` with the full indices of the two infinite
families. The classes $I_+$ and $I_+^*$ collect the positive indices only.
The symbol at $p$ means the result of Tate's algorithm over
$\mathbb Z_{(p)}$. All powers with real exponents use positive real bases.

[Suggested.lean](Suggested.lean) gives forms for the numerical tests and
local arithmetic. The prose specifies the targets.

## Layer 1: the local table

### 1.1 Numerical tests and exponents

Attach $d_s,g_s,t_s$ to a reduction symbol $s$ by the following table.
A test requires both $d=d_s$ and the indicated condition on $x$.
In both indexed rows $n>0$.

| Symbol $s$ | $d_s$ | Condition | $g_s$ | $t_s$ |
| --- | ---: | --- | ---: | ---: |
| $I_0$ | $0$ | none | 0 | 0 |
| $I_n$ | $n$ | $p\nmid x$ | 0 | 6 |
| $II$ | $2$ | $p\mid x$ | 2 | 4 |
| $III$ | $3$ | $p\mid x$ | 3 | 3 |
| $IV$ | $4$ | $p\mid x$ | 4 | 2 |
| $I_0^*$ | $6$ | $p\mid x$ | 6 | 0 |
| $I_n^*$ | $n+6$ | $p\mid x$ and $p^3\nmid x$ | 6 | 6 |
| $IV^*$ | $8$ | $p^3\mid x$ | 8 | 4 |
| $III^*$ | $9$ | $p^3\mid x$ | 9 | 3 |
| $II^*$ | $10$ | $p^3\mid x$ | 10 | 2 |

Prove the constructor equations and pairwise disjointness of the tests
for fixed $p,x,d$. Show $g_s\le d_s$, with strict inequality precisely
on the positive indexed rows. Show that $g_s+t_s$ is zero for $I_0$,
six for the unstarred bad symbols and $I_0^*$, and twelve otherwise.
Prove that $d_s+1$ minus the component count is zero for $I_0$, one for
$I_n$ with $n>0$, and two on the additive rows.

*Needs:* Tau Ceti reduction symbols, component counts and algorithmic Ogg exponents.

*Check:* For $p=5$ and $d=8$, the inputs $x=1,25,0$ select $I_8,I_2^*,IV^*$
respectively. The last two inputs distinguish divisibility by $p$ from
divisibility by $p^3$.

### 1.2 Agreement with Tate's algorithm

For an integral equation over $\mathbb Z$ minimal at $p\ge5$ with
nonsingular generic fibre, prove that the local reduction symbol equals
$s$ if and only if the test in §1.1 holds. Prove $v_p(G)=g_s$ and
identify the algorithmic Ogg exponent with the value in §1.1.

First work over $\mathbb Z_{(p)}$ on an equation satisfying the terminal
conditions of Tate's algorithm [T, S]. Derive the exact order of $\Delta$
and the displayed divisibility conditions from those conditions. For the
positive starred indices treat the odd and even stages separately. In
each case prove exact order $n+6$ by the final nondivisibility test and
prove $p^2\mid c_4$ and $p^3\nmid c_4$. For $I_0^*$ use the discriminant
of the residual cubic. Transport the tests to any minimal equation by
unit scaling of $c_4$ and $\Delta$, and prove that the localized tests
agree with integer divisibility. Existence of a terminal equation gives
exhaustiveness on minimal inputs. Disjointness gives the converse.

For the common factor use $G=\gcd(A,D)$, a consequence of the signed
identity. The $I_0^*$ and $II^*$ rows require $p^2\mid c_4$ and
$p^4\mid c_4$ respectively for the claimed gcd orders. Derive these
stronger divisibilities from the terminal equations. Include $c_4=0$
and $c_6=0$.

*Needs:* §1.1, Tau Ceti terminal conditions and invariance of the reduction symbol, Mathlib localizations and Weierstrass invariants.

*Check:* At $p=5$, $y^2=x^3+5^4$ has $c_4=0$ and $d=8$, hence symbol
$IV^*$ and $v_5(G)=8$. The equation $y^2=x^3+25x$ has $c_6=0$ and
$d=6$, hence symbol $I_0^*$ and $v_5(G)=6$. Both are minimal since the
discriminant orders are below twelve.

## Layer 2: prime products

### 2.1 Class radicals and the common factor

Filter the prime factors of $|\Delta|$ by $p\ge5$ and the nine bad rows
of §1.1, grouping indices as in the conventions. For each row $T$ take
the product $R_T$ of the resulting primes. Prove the membership test,
positivity, squarefreeness, pairwise coprimality and independence of the
minimal equation. Show that the product over the rows is the radical of
$|\Delta|$ with its factors at two and three removed.

Put $U=\prod_T R_T^{g_T}$ and $P=\prod_T R_T^{t_T}$. Prove

$$
G=2^{v_2(G)}3^{v_3(G)}U,\qquad v_2(G)\le21,\qquad v_3(G)\le16.
$$

For the small primes use the global minimality implication
$u^4\mid27c_4,\ u^6\mid54c_6\Rightarrow u\mid6$. Take $u=4$ and $u=9$
to rule out simultaneous divisibility by $(2^8,2^{11})$ and
$(3^5,3^9)$ respectively.

*Needs:* §1.2, Tau Ceti global minimal models and the scaling divisibility theorem, Mathlib natural number factorization and finite products.

*Check:* For $y^2=x^3+25x$, the only tame bad prime is $5$. The products
are $U=5^6$ and $P=1$. An empty class contributes one.

### 2.2 The primitive radical

Assume $AB\ne0$. Prove that the signed triple
$(c_6^2/G,1728\Delta/G,c_4^3/G)$ consists of nonzero integers with
coprime first two entries and sum of the first two equal to the third.
Its radical and maximum absolute entry are

$$
R=\mathrm{rad}((A/G)(B/G)(D/G)),\qquad M=H/G.
$$

At every prime put $a=v_p(A)$, $b=v_p(B)$, $e=v_p(D)$ and
$g=\min(a,b)$. Prove $g=v_p(G)\le e$. If $g<e$, then $a=b=g$.
The radical exponent $r=v_p(R)$ is zero when $a=b=e=g$ and one
otherwise. At $p\ge5$ prove

$$
6r+5g\le2a+3b+t_s.
$$

Use $3\mid a$, $2\mid b$ and §1.2. At two and three use the same
inequality with six in place of $t_s$. Sum by prime factorization to
prove the divisibility and its numerical consequence

$$
R^6\mid 6^6(A/G)^2(B/G)^3P,\qquad R^6\le6^6 M^5P.
$$

*Needs:* §1.2, §2.1, Mathlib integer gcd, coprimality, radicals and prime factorizations.

*Check:* For $(a,b,e)=(6,6,6)$, division removes the entire prime from
the triple. For $(6,6,8)$ the prime survives and $t_s=6$. Replacing
$R$ by the radical before division would fail the first case.

## Layer 3: the weighted height estimate

### 3.1 Absorption and the uniform bound

For $\varepsilon>0$ set $\eta=\varepsilon/(36+5\varepsilon)$. Suppose
$K\ge1$ bounds the maximum absolute entry of every nonzero coprime
integer triple $a+b=c$ by $K\mathrm{rad}(|abc|)^{1+\eta}$.
Prove for every $E/\mathbb Q$ as above

$$
H\le 6^{27+\varepsilon}K^{6/(1-5\eta)} U P^{1+\varepsilon/6}.
$$

When $AB\ne0$, combine $M\le K R^{1+\eta}$ with §2.2. Raise to the
sixth power and cancel the positive factor $M^{5(1+\eta)}$. Use
$1-5\eta>0$ and $6(1+\eta)/(1-5\eta)=6+\varepsilon$, then multiply by
$G\le6^{21}U$. When $AB=0$, prove $H=G=D$ directly and apply §2.1.

Deduce the estimate in the summary from `TauCeti.AbcConjecture` by
increasing the supplied constant to at least one. Expand $U$ and $P$,
and derive the bound with $|\Delta|$ on the left as a corollary.

Qualitative $abc$ suffices here. For an explicit constant, [H, §2]
cites the proposed bound in [O, Theorem A]. A bound on positive triples
applies to the signed triple in §2.2 by moving terms across the equality
and taking absolute values. This preserves the radical and makes the
largest absolute entry the sum of the other two.

*Needs:* §§2.1–2.2, Tau Ceti rational abc, Mathlib real powers and finite products.

*Check:* At $\varepsilon=6$ the input exponent is $1+1/11$ and the
power of $P$ is two. The exponents of $I_0^*$ and $I_1^*$ are six
and eighteen respectively.

## Scope and ownership

*Elliptic curves* supplies the local algorithm, minimal equations,
algorithmic conductor and the ordinary implication from $abc$ to
modified Szpiro. The new targets identify the tame valuation tests with
the algorithm's output, retain the separate prime products, and give the
conditional upper estimate of [H, §§1–2]. The three-term height here
includes $1728|\Delta|$. The two-term height in the existing implication
lies between $H/2$ and $H$ by the signed identity.

The effective Szpiro statement in [AA] uses `KodairaSymbol.componentCount`.
The reduction in [CH] uses local conductor bounds to pass from the
rational $abc$ statement in [AA] to its modified Szpiro bound. For
semistable equations, [SA] bounds the common factor by showing that it
divides $1728$. In §2.1 the additive primes can also divide the common
factor. The products $U$ and $P$ keep track of their contributions to
the gcd and the primitive radical separately.

Geometric fibre classification, Artin conductors, a proof of $abc$,
necessity of the weights, endpoint obstructions and optimization of the
multiplier lie outside these targets.

## Exact supplier contracts

### From Mathlib

- `WeierstrassCurve.c_relation`, the invariant formulas for
  `WeierstrassCurve.VariableChange` and the localization at a prime
  supply the signed identity and transport of divisibility.
- `Nat.factorization_gcd`, `Nat.factorization_mul`,
  `Nat.factorization_le_iff_dvd`
  and `Int.gcd_ediv_gcd_ediv_gcd` supply the local calculations and
  primitive triple.
- `Finset.prod`, `Real.rpow_le_rpow` and `Real.rpow_mul` supply the
  finite products and real exponent arithmetic.

### From Tau Ceti

- `TauCeti.AlgebraicGeometry.EllipticCurve.TateAlgorithm.Reduction.Symbol`
  supplies `TauCeti.ReductionSymbol`, `componentCount` and
  `algorithmicOggExponent`. The `Terminal` and `Reduction.Curve` modules
  supply `WeierstrassCurve.IsTateTerminal`, `reductionSymbol_eq_iff`,
  `reductionSymbol_smul` and `natCast_algorithmicOggExponent`.
- `WeierstrassCurve.reducedMinimalModel`,
  `isReducedMinimal_reducedMinimalModel`, `integralModel` and
  `IsGlobalMinimal.dvd_six_of_pow_dvd` supply the global equation and
  the small-prime estimate.
- `TauCeti.RingTheory.Radical.NatInt` supplies
  `Nat.factorization_radical_apply` for the primitive radical.
- `TauCeti.NumberTheory.AbcConjecture` supplies `TauCeti.AbcConjecture`
  and `TauCeti.abcConjecture_iff`. The comparison point is
  `TauCeti.AbcConjecture.algorithmicModifiedSzpiroConjecture` in
  `TauCeti.AlgebraicGeometry.EllipticCurve.Szpiro`.

## References

- [H] Adam Henriksson, [*Sharp Szpiro exponents by Kodaira type for rational elliptic curves*](https://doi.org/10.5281/zenodo.25137776),
  [preprint v1](https://zenodo.org/records/25137776), 12 December 2026.
  Sections 1–2 give the weights and conditional upper estimate. The
  [Lean formalization](https://github.com/ad-he-nx/szpiro-lean/tree/eba29debc1e21d5da491bc52f6c55ba9ee77b11e)
  uses the arithmetic tests of §1.1. The preprint credits GPT-6.3 Astra for the main AI contributions to the proof.
- [AA] L. Alpöge and a collaborator,
  [Lean statement archive](https://alpo.ge/statements_only.tar.gz),
  7 December 2026, `SzpiroConjecture.lean`. The archive contains the
  statement of an effective bound.
- [CH] Chris Hart and contributors, [*Tate’s Algorithm and the Rational abc ⇒ Szpiro Reduction*](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/Reductions/Curves/TateAlgorithm.lean#L2036-L2069),
  9 December 2026. See also the [local conductor bounds](https://github.com/cghart/alpoge-statements-audit/blob/806f5356a815ddc7129f8642623032f2be81c4a2/Reductions/Curves/TateAlgorithm.lean#L1217-L1250).
- [SA] `wwwourstudio/SzpiroABC`, [*abc ⇒ modified Szpiro (Oesterlé)*](https://github.com/wwwourstudio/SzpiroABC/blob/58bda512222ea2409bec9866139fcc3c58958d2b/SzpiroABC/AbcToModSzpiro.lean#L197-L258),
  9 December 2026. See `common_dvd_1728` and `abc_implies_modifiedSzpiro`.
- [O] OpenAI, [*The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf),
  11 December 2026 edition, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  Theorem A. The Lean sources give the
  [qualitative inequality](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Main.lean#L46-L48)
  and an [explicit multiplicative bound](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Main.lean#L56-L59)
  for positive triples.
- [T] J. Tate, *Algorithm for determining the type of a singular fibre in
  an elliptic pencil*, Lecture Notes in Mathematics 476 (1975), 33–52.
- [S] J. H. Silverman, *Advanced Topics in the Arithmetic of Elliptic
  Curves*, Springer, 1994, Chapter IV, §9.
