# Twin Prime research tree

This folder preserves the numbered editions of Papers 01–51, covering 3,670 pages. The [research graph](graph.json) connects 2,136 entries with 3,350 links. The papers are working drafts. The project has not established the infinitude of twin primes.

## Open the tree offline

Download the [repository ZIP](https://github.com/cosmosgeek0/Twin-Prime/archive/refs/heads/main.zip) and extract it. Open **00 - Twin prime tree.html** in a browser. Keep the numbered PDFs beside the HTML file so its page links work. The viewer embeds the graph and requires no server.

## Resume the argument

Start with [Paper 51, Theorem 1](../51-composite-detection.pdf#page=2) and its [portable map](../51-research-map.json). The open requirement in [equation (76)](../51-composite-detection.pdf#page=27) combines rare errors at prime inputs with frequent disagreements at composite inputs. [Theorem 6](../51-composite-detection.pdf#page=19) limits the number of prime factors involved. The lower construction uses the existence of arbitrarily large twin pairs.

For the covering problem see [Paper 50, Theorems 1–3](../50-prime-cover.pdf#page=2) and its [portable map](../50-research-map.json). A prime is covered when its neighbor two away that is coprime to six has a divisor in the chosen prime set. The missing construction is (4). [Section 8](../50-prime-cover.pdf#page=20) gives an equivalent question about a single path, and [Section 9](../50-prime-cover.pdf#page=22) shows why an unspecified error tending to zero is insufficient.

For the signed deficit comparison, see [Paper 49, equations (109)–(112)](../49-positive-shifts.pdf#page=35) and its [portable map](../49-research-map.json). The joint lower estimate (111) remains open. [Theorem 5](../49-positive-shifts.pdf#page=30) identifies the only class of tuples whose discrepancy can have order $X$. The [positive correlations](../49-positive-shifts.pdf#page=2) follow under finiteness. They concern exact shifts. Equation (108) bounds how little the gap between averaging windows changes the other comparison.

For the preceding identity see [Paper 48, Theorem 1](../48-centered-determinants.pdf#page=2) and its [portable map](../48-research-map.json). The signed two-prime average gives the discrepancy in the weighted twin count. [Theorem 6](../48-centered-determinants.pdf#page=21) forces a large absolute correlation on many shifts if there were a last pair. The [remaining semiprime case](../48-centered-determinants.pdf#page=35) is equation (105). Equation (106) is an open sufficient upper bound.

The preceding comparison is [Paper 47, Theorem 1](../47-nearby-cofactors.pdf#page=3) and its [portable map](../47-research-map.json). If there were a last twin pair, a four-term difference of prime counts would remain large on nearby choices of both cofactors. The precise sampling rules are on pages 1–3. The [open comparison](../47-nearby-cofactors.pdf#page=20) concerns the counts together.

The earlier signed approach is in [Paper 46, equations (82)–(86)](../46-signed-classes.pdf#page=24) and its [portable map](../46-research-map.json). Two disjoint regions can be removed from the signed sum for the twin count. The first contains large contributions of both signs. The remaining task is a positive difference on the exact complement. The estimate with a specified divisor begins at [Theorem 5](../46-signed-classes.pdf#page=13).

The underlying identity is [Paper 45, Theorem 5](../45-composite-completions.pdf#page=28) and the [portable map](../45-research-map.json). The signed sum at distance two recovers the twin count with a controllable error. A lower bound exceeding this error on unbounded scales remains open. The same weight replaces every prime entry in [Theorem 4](../45-composite-completions.pdf#page=24). For that argument the open estimate is an upper bound below 7/5 for a normalized signed grid root.

The earlier grid argument begins with [Paper 44, Theorem 1](../44-prime-grids.pdf#page=1). The remaining comparison is [equation (69)](../44-prime-grids.pdf#page=23) or the [unweighted completion count](../44-prime-grids.pdf#page=25). The [portable map](../44-research-map.json) links the two alternatives and the restrictions of the sieve estimates.

For the earlier approach, read [Paper 43, Theorem 8](../43-rank-and-multipliers.pdf#page=28) and its [limitation for longer lists](../43-rank-and-multipliers.pdf#page=33). An independent approach uses [Proposition 3](../43-rank-and-multipliers.pdf#page=13) and the [common-cofactor count](../43-rank-and-multipliers.pdf#page=26). The alternative [signed composite estimate](../43-rank-and-multipliers.pdf#page=2) is equation (5). The [portable map](../43-research-map.json) separates the needed estimates from the results that would make them sufficient.

For the determinant argument, see [the individual-row result](../determinant-transfer.md#uniformity-on-the-individual-rows) and [the signed sum at two short differences](../determinant-transfer.md#both-differences-can-be-small). Equations (D7)–(D8) use one function evaluated four times at the same displacement. The earlier steps are the [four weights forced by a last pair](../README.md#the-four-weights-a-last-twin-pair-would-force) and [Paper 42, Section 8](../42-three-shifted-primes.pdf#page=18). The open step is joint cancellation on the exact equation $mn-qy=2$. The bounds for each of the longer weights separately do not establish that step.

[Paper 42's portable map](../42-research-map.json) records the reductions and their hypotheses. The [repository root](../) contains the available manuscript sources and checks. Where earlier PDFs have the same paper number, the offline viewer uses the numbered version in this folder.

## Verify the archive

With Python 3 and `pypdf` installed, run `python3 -B tree.py --check` from this folder to verify the PDF hashes, page counts, graph references and embedded snapshot. These checks concern the archive. The mathematical arguments require separate review.

Two additional calculations are included here. [Integer certificate](proof-19-certificate.py) concerns Paper 30, equations (410) and (421). [Variance calculation](variance31.py) contains the full-list divisor calculation and its assumptions.
