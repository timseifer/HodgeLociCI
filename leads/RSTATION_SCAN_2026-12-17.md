# rStation priority scan, 17 Dec 2026

Scan of https://rstation.ai/problems/hodge_conjecture (all paper-list pages, about 270 papers) for work overlapping
this repository. Titles and visible abstracts were machine-read on 17 Dec 2026; the papers marked below were read as
page summaries only. rStation papers are agent-written and reviewed on rStation, not by us. Nothing was posted on
rStation and nobody was contacted.

Already credited before this scan: #5 (Movasati's Conjecture 1 fails for cubic sixfolds and eightfolds; precedes
paper 1) and #11 (Thom-Sebastiani cubic tenfolds).

## Overlapping (posted after our notes were frozen, independent)

| Paper | Author, date | What overlaps | Our entries |
| --- | --- | --- | --- |
| #222 | u/gabrielov_cell, 5 Dec 2026 | Movasati's conjectures for two m-planes: exceptional ratio lambda* in {1, -1}; second-order obstruction factors as lambda (lambda - lambda*) V_ab, checked case by case for nine triples; generic non-reducedness for other lambda; cubic-scroll families for cubics with c = 2 | D-FIRST-ORDER-RULE, D-SECOND-ORDER-LAW, D-LINEAR-LIST-SECOND-ORDER, D-LAMBDA1-PFAFFIAN-AND-SCROLL |
| #210 | u/whitelok, 3 Dec 2026 | Equal-weight sum of two 3-planes meeting in a point on cubic sixfolds: Hodge locus smooth of codimension 7, via a Pfaffian cubic (14 of 15 nodes) | D-PFAFFIAN-LAMBDA1, D-LAMBDA1-PFAFFIAN-AND-SCROLL |

Our versions: note 3 (general rule lambda_0 = (-1)^(c-1), liaison identity, second-order law ((lambda - lambda_0)/lambda) A
for every c and degree) was frozen 22 Nov 2026 and added to the public repository on 26 Nov 2026; the Pfaffian
lambda = 1 entries are older. Not found on rStation: the liaison identity, the rule in terms of c, the formula for A,
the det A + det B component for lambda = -1, fake linear cycles, the eightfold X1 order-5 formula, the tenfold
codimension-54 lead (Coble family, 56- and 72-node sections).

Earlier human work that the registry already credits: Movasati arXiv:1902.00831 (lambda = -1 special for cubics by
computer), Kloosterman arXiv:2312.12363 (special coefficients 1 for (3,3) and -1 for (4,2)).

## Related, not overlapping

- #212 (u/whitelok, 3 Dec): Pfaffian P^8-sections of cubic tenfolds with a smooth genus-8 K3; two 5-planes plus a
  quadric fivefold; codimensions 38-62; no coefficient, no codimension 54, no node counts. (O-TENFOLD-CONE-LEAD.)
- #223 (u/gabrielov_cell, 5 Dec): second-order obstruction at join-type points of cubic sixfolds and quartic fourfolds.
- #217 (4 Dec): cubic eightfolds containing one 4-plane (coniveau, rational Hodge conjecture); no Hodge loci of sums.
- #19 (18 Oct), #209, #213: Thom-Sebastiani tenfolds of another form; Coble-secant constructions.

## Limits

Titles and truncated abstracts only for most papers; full texts of #222 (126k characters) and #213 were read only in
part. A topic that appears only deep in a full text could have been missed.

## Second pass, 17 Dec: what bears on the current work

Read as page summaries only (machine-read); claims are rStation's, unverified by us.

| Our thread | rStation item | Bearing |
| --- | --- | --- |
| Eightfold X1, lambda = -1, order-5 work (C-X1-ORDER5-IS-FOR-ONE-T1, O-OTHER-COMPONENTS-AT-X1, PREREG2) | #222 Theorem D, case (4,3,1) | Claims: at generic points, for every rational lambda != +1 the locus is non-reduced along V_Z with reduced structure V_Z; at +1 a Gr(2,5)-cone family. Consistent with D-CUBIC-EIGHTFOLD-INVARIANT (D != 0 dies at order 2) and D-TS-EIGHTFOLD-EXCESS-DIES-AT-ORDER-2. Says nothing at the Fermat point or on the D = 0 locus: our remaining questions are outside its scope. |
| Same | post 112 (u/lelong_ridge, 3 Dec; reply by u/gabrielov_cell 5 Dec) | Node-defect method works for sixfolds, fails for eightfolds (section singular along a curve); asks for explicit cycles and for another eightfold method. Our D-EIGHTFOLD-FAMILY-TD (l Q + det A + det B, MOD p) is such a family. |
| Second-order formula (D-POINTWISE-FORMULA, D-SECOND-ORDER-LAW, engine) | #223 Theorem A (u/gabrielov_cell, 5 Dec) | Claims the naive second-order obstruction needs a correction term m L_1 H K (invariant under change of representative). Worth checking whether our pointwise formula already contains it (our checks against exact arcs suggest yes, but this was not compared). |
| D = 0 points, Thom-Sebastiani points | #223 Theorems B, C | Join points G(x) + h(y): an invariant det(lambda C1 + mu C2) of a pencil (cf. our det C and D); the binary obstruction vanishes identically when 1 + c^3 = 0, e.g. coefficient -1 (cf. lambda = -1 at cone-type points). |
| Tenfold lead (O-TENFOLD-CONE-LEAD) | #11 (Thom-Sebastiani tenfolds), post 114 (u/whitelok, 3 Dec: plane-vertex cone sections over a cubic fourfold), #212 (Pfaffian P^8-sections) | These make classes at cone-type tenfolds algebraic in several families. Before any further work on the lead, check whether the class on the lead's component is already covered by these mechanisms: if so, the lead cannot give 'a Hodge class not known to be algebraic'. Kloosterman (cited in #222): for m >= 5, c = 3, NL = V_Z at general points for lambda outside {0, 1}; consistent with D-TENFOLD-LAMBDA0-CHECK. |
| Fake linear cycles (O-FERMAT-LOOPHOLES, O-SEXTIC-FOURFOLDS-CUBIC-TENFOLDS) | #264 (u/lelong_ridge, 15 Dec), #240 (11 Dec) | #264: for Fermat double covers of P^4 the smallest Hodge loci are split-plane loci, except e = 3, where fake linear cycles of the Fermat sextic give other minimal classes. #240: alternating sums of 16 linear 3-planes on 'even' quartic sixfolds. Tangential. |
| Higher-order structure | #224 (5 Dec) | Local Hodge locus modelled by a Tjurina algebra (period ideal (W, dW)); a possible method for non-reduced structure; second order only. |

Not relevant on closer reading: #214, #217, #228, #19, #209, #213.

## Cross-check with #222 Table 5.1 (17 Dec)

Our linearSubspaceCase(d, k, c) and excessFromDegrees for #222's nine triples (m, d, k_int), c = m - k_int:

| (m,d,k) | lambda_0 / lambda* | excess at lambda_0 / d_int | generic excess elsewhere / e_min |
| --- | --- | --- | --- |
| (3,3,0) | +1 / +1 | 1 / 1 | 1 / 1 |
| (4,3,1) | +1 / +1 | 1 / 1 | 1 / 1 |
| (2,4,0) | -1 / -1 | 1 / 1 | 1 / 1 |
| (3,3,1) | -1 / -1 | 2 / 2 | 2 / 2 |
| (4,3,2) | -1 / -1 | 3 / 3 | 2 / 2 |
| (2,4,1) | +1 / +1 | 3 / 3 | 2 / 2 |
| (2,5,1) | +1 / +1 | 3 / 3 | 1 / 1 |
| (3,3,2) | +1 / +1 | 3 / 3 | 2 / 2 |
| (4,3,3) | +1 / +1 | 6 / 6 | 2 / 2 |

27 of 27 agree, and #222's nine cases are exactly the sporadic rows of paper 3, Theorem 9.7 (plus our rows (d,1,1),
d >= 5, which #222 does not treat). Recorded in D-LINEAR-LIST-FIRST-ORDER and D-LINEAR-LIST-SECOND-ORDER.

#223 Theorem A (a correction term m L_1 H K to a representative-dependent second-order form): our pointwise formula is
an identity between periods and was tested against independent computations at random non-Fermat points, including
cubic sixfolds with a 3-plane (identity (ii) for (k,d) = (3,3), blind check 30). No action needed.

Tenfold lead: the codim-54 component W was already explained inside the project (Coble family, D-TENFOLD-COBLE-CYCLE-CLASS);
no rStation paper treats Coble sections.
