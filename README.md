# Zipper unfoldings of convex polyhedra

## Original statement

Can every convex polyhedron $P$ be cut along a single simple polygonal path visiting all vertices and unfolded without overlap into the plane? The path may cross face interiors.

## Source or original work

In the extended CCCG 2010 paper, Erik D. Demaine, Martin L. Demaine, Anna Lubiw, Arlo Shallit and Jonah L. Shallit ask Open Problem 2. Joseph O’Rourke recorded it as TOPP 77 in 2012.

## Definitions and assumptions

Take the surface of a full-dimensional convex hull of finitely many points in three-space. Use exactly its extreme vertices. A simple polygonal path passes through all vertices. The developed disk preserves distances on each triangular piece and may touch itself only along its boundary.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Zipper Unfoldings of Convex Polyhedra

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000077

File SHA-256: 6508d70a8e0ff4fe75d11bdb6252f2202c7b0a15d2dc3b54553ed5a843fbaa50

Problem 77, Statement, unrestricted polygonal path

Does every convex polyhedron $P$ have a zipper unfolding?
A \emph{zipper unfolding} cuts open $P$ via a single
path, necessarily a Hamiltonian path (to span all vertices), 
and unfolds the surface to a non-overlapping polygon in the plane.
The segments of the path need not lie along edges of $P$.
