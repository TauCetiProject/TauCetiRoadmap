# Progress log: NonintersectingPathsAndLGV

An append-only record of what landed on the NonintersectingPathsAndLGV roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"3b0d44665c42e3591e46a6b2c96256fd2cb8aae6","prs":[52555],"roadmap":"NonintersectingPathsAndLGV","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## NonintersectingPathsAndLGV: 2026-12-03 to 2026-12-05 (`3b0d446` to `2b41f50`)

The first piece of the Lindström–Gessel–Viennot argument is in, as two lemmas on quiver paths (TauCeti#52555). [Simplicity of paths in a finite path space](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/FinitePaths.html#Quiver.Path.vertices_nodup_of_finite) says that if there are only finitely many paths between two vertices, each of them visits every vertex at most once, even when the quiver has directed cycles elsewhere; this is the first step of the roadmap's route to the lemma, which lets the path-swapping involution stay among simple paths. A companion, [finiteness passing to inner segments](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/FinitePaths.html#Quiver.Path.finite_of_comp), says that if there are finitely many paths from `a` to `d` and there are paths from `a` to `b` and from `c` to `d`, then there are finitely many from `b` to `c`. The path matrix, vertex-disjoint path systems and the lemma itself have not landed yet.
