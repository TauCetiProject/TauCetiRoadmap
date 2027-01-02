# Roadmap: free and wired currents on infinite networks

**Summary.** Send a unit of current between two vertices of a connected, countably
infinite, locally finite conductance network. Exhaust the network by finite connected
induced subnetworks. Leaving the boundary free or collapsing the exterior to one
vertex gives two currents in the limit. Both limits exist in energy, independently
of the exhaustion. They agree for every adjacent pair precisely when every
finite-energy harmonic function is constant (Doyle's criterion). On a transient
network every finite-energy function splits uniquely into a harmonic part and a
limit of finitely supported functions in the full Dirichlet norm (Royden decomposition).

ElectricalNetworksAndRandomWalks supplies the finite currents and voltages.
TransienceOfInfiniteNetworksAndTrees supplies the ambient energy and wiring, as well
as the resistance from a vertex to infinity used in the decomposition. Mathlib
supplies Hilbert space duality. The two limiting currents give the transfer entries
for free and wired spanning forests.

Layer 1 builds the Dirichlet spaces and both splittings. Layer 2 constructs the two
currents by duality and compares them. Layer 3 derives their approximation by
finite networks.

## Conventions

Throughout, `N : TauCeti.ElectricalNetwork V` has the hypotheses of the summary.
Write $c(x,y)$ for `N.cond x y`. Loops are allowed and carry zero current.
The potential energy $D(f)$ and flow energy $E(J)$ are `N.potentialEnergy` and
`N.flowEnergyToInfty`, with range $[0,\infty]$. Count each unoriented edge once,
equivalently halve the sum over ordered pairs. Use real energies in scalar products
only after proving finiteness. All functions are real. Currents are positive in
the direction of decreasing voltage. The two terminals may coincide, in which
case both currents are zero. LP denotes the edition in References.

## Layer 1: the Dirichlet spaces

### 1.1 Energy modulo constants

Build the real Hilbert space of antisymmetric arrays $J$ vanishing on pairs
of zero conductance and satisfying $E(J)<\infty$. Its inner product sums
$J(x,y)K(x,y)/(2c(x,y))$ over positive-conductance ordered pairs. Prove continuity
of edge evaluations, including $|J(x,y)|^2\le c(x,y)E(J)$.
Use the closed antisymmetric, supported subspace of square-summable arrays after
dividing by $\sqrt{2c}$ on positive pairs, with zero elsewhere. Give the
coordinate formulas in both directions.

Let $\mathcal D$ be the functions of finite energy. Prove closure under linear
combinations and show that $d f(x,y)=c(x,y)(f(x)-f(y))$ is an isometry modulo
constants with inner product `energyPair` given by polarization. Identify the
quotient by fixing $f(o)=0$ for an arbitrary base vertex $o$. Prove completeness
(`complete`) and invariance under changing the base by subtracting a constant.
In particular, for a simple path $P$ between $x$ and $y$, prove
$|f(x)-f(y)|^2\le D(f)\sum_{e\in P}1/c(e)$. Thus an energy-Cauchy sequence
fixed at $o$ converges pointwise, and its gradient limit is the gradient of
the pointwise limit.

The free test space is all of $\mathcal D$ modulo constants. The wired test
space $W$ is the energy closure of classes of finitely supported functions
(`testSpace`). Show it is a closed subspace and that every finitely supported
function has finite energy by local finiteness. In normalized representatives
one subtracts the value at $o$ **after** taking a finitely supported function.
See LP §9.3, pp. 316–317.

*Needs:* Tau Ceti infinite network energies and the gradient identity. Mathlib real Hilbert spaces and square-summable functions.

### 1.2 Orthogonal splitting and Royden decomposition

Call $h\in\mathcal D$ harmonic (`harmonicD`) if
$\sum_y c(x,y)(h(x)-h(y))=0$ at every vertex $x$. Show the left hand side
equals the energy pairing with the point mass function at $x$. Thus harmonic
classes are exactly $W^\perp$. Prove `split_energy` for any $f\in\mathcal D$.
There is a unique $g\in W$ with $g(o)=0$ such that $f-g$ is harmonic, and
$g$ and $f-g$ are orthogonal in energy. Use orthogonal projection (LP (9.6)
and Exercise 9.6(b), in gradient coordinates).

Write $\mathcal D_0$ for the closure of finitely supported functions in the
norm with square $D(f)+|f(o)|^2$ (`vanishesAtInfinity`). Prove this is a
complete norm on $\mathcal D$, independent up to equivalence of $o$, by §1.1
and the value at $o$. If $R(o,\infty)<\infty$, show
$|u(o)|^2\le R(o,\infty)D(u)$ for every finitely supported $u$ by normalizing
at $o$ when the value is nonzero and applying Dirichlet's principle at infinity.
Consequently projection to classes maps $\mathcal D_0$ bijectively onto $W$.
Indeed a sequence of finite-support approximants Cauchy in energy is Cauchy
in the full norm, and the bound passes to its limit. Deduce `royden` for
such networks. For each $f\in\mathcal D$ there is exactly one $g\in\mathcal D_0$
with $f-g$ harmonic (LP Exercise 9.6(f)). No normalization of this $g$ is
imposed.

*Needs:* §1.1. Mathlib orthogonal projection. Tau Ceti Dirichlet's principle at infinity.

**Check.** On the unit half-line based at zero the ramps
$u_n(k)=\max(1-k/n,0)$ for $n>0$ approximate the harmonic constant one in
the full norm, since $D(1-u_n)=1/n$ and $u_n(0)=1$. Uniqueness in `royden`
would fail here.

## Layer 2: two-terminal currents

### 2.1 Construction by duality

For $B$ free or wired and $a,z\in V$, prove existence and uniqueness of
$u_B$ in the corresponding test space with $u_B(z)=0$ and
$\langle u_B,f\rangle_D=f(a)-f(z)$ for every test function in that space
(`represents`, `voltage_spec`). Use §1.1 and Riesz representation. Define
$I_B(a,z)=d u_B$ and $R_B(a,z)=u_B(a)$ (`current`, `resistance`). Prove:

* The divergence at $x$ is $1_{x=a}-1_{x=z}$, by testing at a point mass.
  The energy is $R_B(a,z)$, by testing at $u_B$ (`current_spec`).
* Resistance is symmetric, positive for distinct terminals and zero on the
  diagonal (`resistance_spec`). Use point masses to separate distinct terminals. Currents are
  antisymmetric in either pair and additive along successive terminal pairs,
  by linearity modulo constants (`current_algebra`).
* $I_B(a,z)(x,y)=c(x,y)\langle u_B^{a,z},u_B^{x,y}\rangle_D$.
  Deduce reciprocity $c(a,z)I_B(a,z)(x,y)=c(x,y)I_B(x,y)(a,z)$ and the
  diagonal identity $I_B(a,z)(a,z)=c(a,z)R_B(a,z)$. The prototype derives
  all three in `transfer_identities` from `voltage_spec` and symmetry
  of the pairing (`energyPair_comm`).

These identities give the two currents of LP (9.1)–(9.2) and Exercise 9.4
via the limits in Layer 3.

*Needs:* §1.1. Mathlib Riesz representation.

### 2.2 Resistance gap and Doyle's criterion

Show $u_W$ is the energy projection of $u_F$ onto $W$ by restriction of
the representing identity. Thus $u_F-u_W$ is harmonic and
$R_F(a,z)-R_W(a,z)=E(I_F(a,z)-I_W(a,z))$. Prove nonnegativity and equality
exactly for coinciding currents (`defect`).

Prove `doyle`. If all harmonic Dirichlet functions are constant, the difference
above is constant for every pair. Conversely, if the currents agree on all
adjacent terminal pairs, the free representatives for those pairs belong to
$W$ modulo constants. Testing against any harmonic Dirichlet function shows
it is constant across every edge, hence constant by connectedness.
See LP (9.3) and Theorem 9.5.

*Needs:* §§1.2, 2.1.

## Layer 3: finite approximations

### 3.1 Exhaustions and lifting

Use increasing finite vertex sets $S_n$ covering $V$, each inducing a connected
network (`exhausts`). Construct one by adjoining finite paths from a fixed
vertex to the first $n+1$ vertices of an enumeration (`exists_exhaustion`).
Show every finite set lies in all sufficiently late terms.

For a finite connected interior $S$ containing both terminals, extend the
induced network current by zero outside its pairs. For the wired network pull
the finite voltage back by the collapse map and take the gradient using $c$
on the original edges (`approximant`). Prove that interior currents agree
with the finite currents and that both extensions preserve energy, equal to
the respective finite effective resistance. For wiring, all edges from $x$
to the exterior have the same voltage drop. Their currents sum to the
merged current and their energies sum to the merged energy, even when the
total conductance is zero. Show the wired gradient belongs to $dW$ by
subtracting the common exterior voltage.

*Needs:* §1.1. Tau Ceti induced and wired networks, finite currents and their energy identities.

**Check.** A unit current leaving $x$ through a merged pair of conductances
$1,3$ gives currents $1/4,3/4$ and total energy $1/4$ on those two edges.

### 3.2 Strong convergence

For either boundary condition and every exhaustion prove `current_limit`.
The energy of the difference from $I_B(a,z)$ tends to zero, hence the lifted
entries converge on every ordered pair and the finite effective resistances
(`finiteResistance` on induced or wired networks) converge to $R_B(a,z)$.
Both finite approximants are defined as zero until the two terminals enter.
Work on the tail containing both terminals. Equal
terminals give zero throughout that tail.

For the free case let $J_n$ denote the zero extension. For $m\ge n$, the
smaller current is a feasible unit flow in the larger network for distinct
terminals. Finite Thomson orthogonality gives
$E(J_n-J_m)=E(J_n)-E(J_m)$. Thus the sequence is Cauchy. The limit is a
gradient since the sum of $J(x,y)/c(x,y)$ along every closed walk is zero
by eventual inclusion and passage to the limit. Construct the potential by
integrating from a base vertex with the sign of §1.1. Pairing $J_n$ with
$d f$ for any $f\in\mathcal D$ gives $f(a)-f(z)$ by finite summation by parts.
This identifies the limit by §2.1.

For wiring the lifted voltage class is the orthogonal projection of $u_W$
onto classes represented by functions supported in $S_n$. Prove this by
testing against those functions and summing by parts on the wired network,
where the test function is zero at the merged vertex. The subspaces are
finite dimensional and increase with dense union in $W$. Their distances
to $u_W$ tend to zero. This proves the limit for merged boundary edges and
arbitrary terminals, adapting LP Propositions 9.1–9.2 and Exercises 9.2–9.4.

*Needs:* §§1.1, 2.1, 3.1. Tau Ceti finite flow orthogonality and summation by parts.

## Scope and ownership

The objects here concern two finite terminals in an infinite network.
TransienceOfInfiniteNetworksAndTrees §1.5 treats a single source with sink at
infinity. ElectricalNetworksAndRandomWalks treats finite networks. Local
finiteness makes the finite-support sums in the library wiring literal
conductance sums. The results here make no assertion about infinite-degree
vertices. Uniform spanning forests and planar duality are separate topics.

## Exact supplier contracts

### From Tau Ceti

In `TauCeti.ElectricalNetwork`, use `induce`, `wired`, `connected_wired` and
`wired_cond_some_none` for the finite approximations. The hypotheses here give
a proper finite interior, preconnected graph and finite row supports. Use
`flowEnergyToInfty_cond_mul_sub` for the gradient isometry and
`inv_resistanceToInfty` for the finite-support variational formula.
On the connected finite networks use `current_apply`, `flowEnergy_current`,
`isUnitFlow_current`, `IsUnitFlow.sum_mul_sub` and
`flowEnergy_eq_add_flowEnergy_sub_current`. Apply unit-flow identities only
for distinct terminals.

### From Mathlib

Use real square-summable families, closed Hilbert subspaces,
`Submodule.orthogonalProjectionOnto` and `InnerProductSpace.toDual` on the
normalized real Hilbert spaces of §1.1.

## References

Russell Lyons and Yuval Peres, [*Probability on Trees and Networks*](https://rdlyons.pages.iu.edu/prbtree/),
corrected paperback, authors' version of 19 August 2026, §§9.1 and 9.3,
pp. 312–314 and 316–317. The sections above give individual locators.
