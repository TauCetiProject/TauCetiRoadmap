module

public import Mathlib

/-!
# Skein lasagna modules: target signatures

This file is not the roadmap and is not exhaustive. The definitive document is `README.md`. This
file is for suggested signatures of the roadmap's headline objects and theorems against the pinned
Mathlib and Tau Ceti; at the pins none is statable, as listed below.

Four-manifolds are compact Hausdorff smooth manifolds modelled on a model with corners `I` on
`EuclideanSpace ℝ (Fin 4)`, with an orientation `TauCeti.Manifold.Orientation I W (Fin 4)` as data.
A link in the boundary is a `TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) n` with a
framing tube for each component (README, Conventions 3; SurfacesInFourManifolds §6.1).

Not statable at the pins, and nothing is stated in their place: functorial link
homologies in 3-spheres (README §1.2), which need links in abstract 3-spheres and surfaces in
abstract `S³ × [0, 1]` as carriers, and hence the module `S₀^𝓗` of a general theory; the framed
gl(N) homology `KhR_N` and its Lee specialization (Layer 1, from GlNLinkHomologyFunctoriality
§§7, 8.3), which are the labels of lasagna fillings. Without these carriers there is no gl(N) skein
lasagna module `S₀^N(W; L; R)` with its bigrading and empty-filling class (§§3.2, 3.3, 4.3), no
blob complex (§8.2), and no gl(2) Lee skein lasagna module with its canonical generators (§7.2);
so the README targets about them (invariance under diffeomorphisms of pairs, §3.4; the
four-sphere, §4.3; the connected-sum formula, §4.4; the Ren–Willis basis theorem, §7.2; the
construction of the lasagna `s`-invariants, §7.3; their monotonicity `s(X'; i_*α) ≤ s(X; α)` along
embeddings and `s(X; 0) ≤ 0`, Ren–Willis, Corollaries 4.18–4.19, §7.4; `H₀` of the blob complex,
§8.3) are stated only in prose. Also missing: the ball isomorphism `S₀^N(B⁴; L) ≅ KhR_N(L)` (§4.1)
and the handle formulas (Layer 5); embedded surfaces (from SurfacesInFourManifolds), and hence
gluing along surfaces in three-manifolds (§3.4) and the genus bounds (§7.4); the complement of an
open ball as a smooth manifold with boundary (GeometricTopology §1.2; Tau Ceti's
`TauCeti.ballExterior` is charted only as a topological manifold with boundary), needed for
`S₀^N(X) ≅ S₀^N(X ∖ int B⁴)` (§4.2); an orientation on a disjoint union, needed for the
disjoint-union formula (§3.4); and the products `S¹ × S³` and `S² × D²` as manifolds modelled on
`EuclideanSpace ℝ (Fin 4)` (§§4.5, 6.2).
-/

namespace TauCetiRoadmap.SkeinLasagnaModules

end TauCetiRoadmap.SkeinLasagnaModules
