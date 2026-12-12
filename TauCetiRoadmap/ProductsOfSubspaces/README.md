# Roadmap: products of subspaces in field extensions

**Summary.** Choose two nonzero subspaces $A,B$ of a finite separable
extension $L/K$ of an infinite field. How small can the span $AB$ of their
products be? Write $H$ for the field of scalars $x\in L$ with $xAB\subseteq AB$.
The linear Kneser theorem of Hou, Leung and Xiang gives

$$
\dim_K AB\ge \dim_K A+\dim_K B-[H:K].
$$

For prime degree $d$ this gives $\dim_K AB\ge\min(d,\dim_K A+\dim_K B-1)$.
In degree six, subspaces of dimensions four and two can have a product of
dimension four. A quadratic intermediate field accounts for the difference.

A second target measures the gain when $A$ contains $1$ and generates $L$
over $K$. Unless $AB=L$, multiplication by $A$ increases the dimension of
$B$ by at least $\lceil\dim_K A/2\rceil$.

Mathlib's submodule operations supply products and quotients. Its field
theory supplies intermediate fields and their degrees. Its linear algebra
controls dimensions under scalar extension and finite covers by subspaces.

Layer 1 identifies the scalars preserving a subspace. Layer 2 proves the
linear Kneser theorem. Layer 3 derives bounds in terms of the two dimensions
and the extension degree.

## Conventions

Let $L/K$ be a finite extension of commutative fields of degree $d$.
Use `Submodule K L`, `IntermediateField K L` and `Module.finrank`.
Write $AB$ for the $K$-span of the products $ab$ and $aB$ for the image
of $B$ under multiplication by $a$. Identify an intermediate field with
its underlying $K$-subspace. Unmarked dimensions are over $K$.

Layers 2 and 3 assume that $K$ is infinite and $L/K$ is separable.
State dimension inequalities additively in Lean to avoid truncated
subtraction. The Lean block in §2.2 gives a suggested statement.

## Layer 1: product spaces and fields of scalars

### 1.1 Multiplication and change of scalars

For $a\ne0$, prove $\dim aA=\dim A$ and $(aA)B=a(AB)$. Deduce
$\dim A\le\dim AB$ when $B\ne0$ and the symmetric bound when $A\ne0$.
For an intermediate field $H$, identify $HA$ with the restriction to $K$
of the $H$-span of $A$ in $L$. Deduce

$$
\dim HA=[H:K]\dim_H\operatorname{span}_H A.
$$

*Needs:* Mathlib submodule products, linear images, restriction of scalars and the tower law.

*Check:* For $x,y\ne0$, the product of the lines $Kx$ and $Ky$ is $K(xy)$.

### 1.2 The stabilizer field

Bundle the submodule quotient $C/C$ as an intermediate field $H(C)$.
Prove $x\in H(C)$ if and only if $xc\in C$ for every $c\in C$. For
$x\ne0$ the inclusion $xC\subseteq C$ forces equality by dimension,
so $x^{-1}$ also preserves $C$.

Prove that $H(C)$ is the largest intermediate field $H$ with $HC=C$,
that $H(aC)=H(C)$ for $a\ne0$ and that $[H(C):K]$ divides both $d$ and
$\dim C$. Prove $H(C)=L$ if and only if $C=0$ or $C=L$.

*Needs:* §1.1, Mathlib submodule quotients and intermediate fields.

*Check:* $H(0)=L$. For any intermediate field $F$, the stabilizer of
its underlying subspace is $F$.

## Layer 2: the linear Kneser theorem

### 2.1 A transform with a distinguished vector

Fix $0\ne a\in A$ and a subspace $C$ containing $AB$. Prove that some
intermediate field $H$ satisfies

$$
\dim A+\dim B\le\dim C+[H:K],\qquad H(aB)\subseteq C.
$$

Induct on $\dim A$ using the transform of [HLX, Lemma 2.1]. If
$(x/a)B\subseteq B$ for every $x\in A$, take $H=H(B)$. The dimension
bound follows from $a^{-1}A\subseteq H$ and $aB\subseteq C$.

Otherwise choose $x\in A$ and $y\in B$ with $(x/a)y\notin B$. Then
$y\ne0$. Put $u=y/a$, $A'=A\cap u^{-1}B$ and $B'=uA+B$. Prove
$a\in A'$, $x\notin A'$ and $A'B'\subseteq AB$. Since
$uA'=uA\cap B$, the dimension formula for a sum gives
$\dim A'+\dim B'=\dim A+\dim B$. Apply the induction hypothesis to
$A',B'$ with the same $a,C$ and use $B\subseteq B'$.

*Needs:* §§1.1–1.2, Mathlib dimensions of sums and intersections.

### 2.2 One field for the whole product

For nonzero subspaces $A,B$, put $C=AB$. Prove the linear Kneser
inequality [HLX, Theorem 2.4], [EKL, Theorem 3.1].

$$
\dim A+\dim B\le\dim C+[H(C):K].
$$

For each intermediate field $H$ with $\dim A+\dim B\le\dim C+[H:K]$,
take the subspace of all $a\in A$ with $H(aB)\subseteq C$. By §2.1
these subspaces cover $A$. There are finitely many intermediate fields
by the primitive element theorem. Over an infinite field one member
of a finite cover by subspaces must be the whole space. For its field
$H$, deduce $HC=C$ and hence $H\subseteq H(C)$.

```lean
import Mathlib
open scoped Pointwise

example {K L : Type*} [Field K] [Field L] [Algebra K L] [Infinite K]
    [FiniteDimensional K L] [Algebra.IsSeparable K L]
    (A B : Submodule K L) (hA : A ≠ ⊥) (hB : B ≠ ⊥) :
    Module.finrank K A + Module.finrank K B ≤
      Module.finrank K (A * B) + Module.finrank K ((A * B) / (A * B)) := by
  sorry
```

*Needs:* §§1.1–1.2, §2.1, Mathlib primitive elements, finiteness of intermediate fields and finite covers by subspaces.

*Check:* Take $A=B=F$ for an intermediate field $F$. Both sides equal
$2[F:K]$, including when $K\subsetneq F\subsetneq L$.

## Layer 3: dimension bounds

### 3.1 Rounding over the stabilizer

For nonzero $A,B$, put $m=\dim A$, $b=\dim B$, $C=AB$, $H=H(C)$ and
$h=[H:K]$. Prove $(HA)(HB)=C$. Apply §2.2 to $HA,HB$ and round their
dimensions up to multiples of $h$ [EKL, proof of Theorem 1.1, §3].
Deduce

$$
\dim C\ge h\bigl(\lceil m/h\rceil+\lceil b/h\rceil-1\bigr).
$$

Take the minimum on the right over degrees of intermediate fields.
Allowing all positive divisors of $d$ gives a lower bound even when
some divisors do not occur as degrees. For prime $d$ deduce
$\dim C\ge\min(d,m+b-1)$.

*Needs:* §§1.1–1.2, §2.2, Mathlib natural ceiling division, divisibility and finite minima.

### 3.2 A factor that generates the extension

In the notation of §3.1 suppose $1\in A$ and $K(A)=L$. If $C\ne L$,
prove $h<d$ and $\dim_H HA\ge2$. An $H$-line containing $1$ is $H$
itself, so equality $\dim_H HA=1$ would put every generator in a
proper intermediate field. Deduce the bound of [H, Lemma 4] over $K$.

$$
\dim C\ge h\bigl(\max(2,\lceil m/h\rceil)+\lceil b/h\rceil-1\bigr).
$$

The gain over $b$ is at least both $h$ and $m-h$. Deduce
$\dim C\ge b+\lceil m/2\rceil$. Allowing $C=L$, bound $\dim C$
below by the minimum of $d$ and the displayed expressions for all
positive proper divisors $h$ of $d$.

*Needs:* §§1.1–1.2, §2.2, §3.1, Mathlib intermediate field adjunction.

*Check:* In degree six take a quadratic intermediate field $F$ and a
generator $\alpha$ of $L/K$. Put $A=F+F\alpha$ and $B=F$. Then
$AB=A$ and the three dimensions are $4,2,4$. The divisor $2$ gives the
sharp bound $4$. Using only the divisor $1$ would give $5$.

## Scope and ownership

The targets concern products of linear subspaces in a field extension.
*Fourier-analytic additive combinatorics* treats sums of sets in additive
groups. The transcendence degree estimates in [H] use §3.2 over the
rationals. The product bounds require no hypothesis on exponentials.

## Exact supplier contracts

### From Mathlib

- `Submodule.span_mul_span`, `Submodule.mul_le`,
  `Submodule.mem_div_iff_forall_mul_mem` and `Submodule.le_div_iff_mul_le`
  in `Mathlib.Algebra.Algebra.Operations` supply products and quotients.
  Represent $aA$ by `A.map (LinearMap.mulLeft K a)`.
- `Submodule.restrictScalars`, `Module.finrank_mul_finrank` and
  `Submodule.finrank_sup_add_finrank_inf_eq` give the dimension formulas.
  Use `Subspace.exists_eq_top_of_iUnion_eq_univ` for the finite cover.
- `IntermediateField.adjoin` expresses generation. Use
  `Field.exists_primitive_element` and
  `Field.finite_intermediateField_of_exists_primitive_element`
  for finiteness of the set of intermediate fields.
- Natural ceiling division `⌈/⌉`, positive divisors and `Finset.min'`
  supply the arithmetic in Layer 3.

## References

- [HLX] Xiang-Dong Hou, Ka Hin Leung and Qing Xiang,
  [*A Generalization of an Addition Theorem of Kneser*](https://doi.org/10.1006/jnth.2002.2793),
  *Journal of Number Theory* 97 (2002), 1–9.
- [EKL] Shalom Eliahou, Michel Kervaire and Cédric Lecouvey,
  [*On the product of vector spaces in a commutative field extension*](https://arxiv.org/abs/0802.4186),
  2008. Section 3 gives the lower bound by rounding over the stabilizer.
- [H] Adam Henriksson, [*The minimum transcendence degree of an exponential grid*](https://zenodo.org/records/25137742),
  preprint v1, 12 December 2026. Lemma 4 gives the generating-factor
  estimates over the rationals. The preprint credits GPT-6.3 Astra
  for the main AI contributions to the proof.
- [L] [Accompanying Lean 4 formalization](https://github.com/ad-he-nx/exponential-grid-lean/blob/cb256ad1d36c356d9537cbbdd1df0d08bfc012c4/Solution.lean),
  Lean v4.36.0. In the namespace `Grid`, `kneser`, `product` and
  `product_gain` give the rational case. The source serves as a reference
  for an independent implementation.
