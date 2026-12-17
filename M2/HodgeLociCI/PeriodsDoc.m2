-- HodgeLociCI/PeriodsDoc.m2: documentation of item 5 (period series at any point from residues)

doc ///
  Key
    residuePeriodSeries
    (residuePeriodSeries, List, List, List, ZZ)
  Headline
    period series of a combination of complete-intersection cycles along an arc, at any point, from residues
  Usage
    r = residuePeriodSeries(cycles, Qs, Hs, N)
  Inputs
    cycles:List
      of triples {\tt (phi, psi, c)}: lists {\tt phi}, {\tt psi} of forms with $F_0 = \sum_\nu \phi_\nu \psi_\nu$ for
      every cycle $Y = V(\phi_0, \dots, \phi_k)$ (one decomposition per cycle, the same $F_0$), and a coefficient
      {\tt c}; the class is $\delta = \sum c [Y]$
    Qs:List
      forms $Q$ of the period degree $dk - (2k+2)$ (pole order $k+1$, $2k = \dim X$)
    Hs:List
      the arc $F_\epsilon = F_0 + \sum_{i \ge 1} \epsilon^i H_i$; {\tt Hs} is $\{H_1, H_2, \dots\}$ (forms of degree $d$)
    N:ZZ
      the highest order computed
  Outputs
    r:HashTable
      with keys {\tt "series"} (for each $Q$ the list of the coefficients of $\epsilon^1, \dots, \epsilon^N$ of the
      period function $\Phi_Q(F_\epsilon)$ of $\delta$, without the common factor $\kappa k$), {\tt "forms"},
      {\tt "order"}, {\tt "vanishingOrder"} (the largest $m \le N$ with all coefficients of orders $1..m$ zero),
      {\tt "firstNonzeroOrder"} ({\tt null} if none up to $N$) and {\tt "label"}
  Description
    Text
      The period function of $\delta$ along the arc is computed from Grothendieck residues by the all-order period
      formula
      $$\Phi_Q(F_0 + H) = \kappa k \sum_{j \ge 1} \frac{(-1)^j}{j!} R^\delta_{j-1}(Q H^j),$$
      with $R^\delta_m$ as in @TO combinationResidueSeries@. The class $\delta$ stays a Hodge class to order $N$
      along the arc exactly when all coefficients of orders $1..N$ vanish for all $Q$ spanning the period degree.
      Unlike the functions whose names begin with {\tt fermat}, this works at any smooth $F_0$, not only at
      Fermat points, and for complete intersections of any degrees.
    Text
      {\bf Status.} The formula is registry entry D-ALL-ORDER-PERIOD-FORMULA: {\bf PAPER ARGUMENT (AI, unreviewed)},
      with MOD p evidence and a blind check (identity (ii) of that entry is proved, AI, unreviewed; the induction is
      an argument resting on the zeroth-order formula, LIT). The constant $\kappa$ (the zeroth-order constant) is
      not computed: the output is the series divided by $\kappa k$, enough for vanishing and for ratios. The
      arithmetic is that of the coefficient ring (EXACT over a field of characteristic 0, MOD p otherwise); the
      label says which. In characteristic $p$ the factorials need $p > N$.
    Example
      R = ZZ/32003[x_0..x_7]; setRandomSeed 7;
      phi = {x_0, x_1, x_2, x_3}; psi = apply(4, i -> random(2, R));
      F0 = sum(4, i -> phi#i * psi#i);   -- a cubic sixfold containing the 3-plane x_0 = .. = x_3 = 0
      Qs = apply(8, i -> R_i);            -- the period degree is 1
      r = residuePeriodSeries({(phi, psi, 1)}, Qs, {x_0 * random(2, R)}, 3);
      (r#"vanishingOrder", r#"firstNonzeroOrder")   -- the plane stays in X: the class stays Hodge
      r = residuePeriodSeries({(phi, psi, 1)}, Qs, {random(3, R)}, 2);
      r#"firstNonzeroOrder"
      r#"label"
  SeeAlso
    combinationResidueSeries
    cycleResidueSeries
    residueFunctional
    "Fermat higher-order expansion"
///

doc ///
  Key
    combinationResidueSeries
    (combinationResidueSeries, List)
  Headline
    the residue sums R^delta_m of a combination of complete-intersection cycles
  Usage
    Rd = combinationResidueSeries cycles
  Inputs
    cycles:List
      of triples {\tt (phi, psi, c)} as in @TO residuePeriodSeries@
  Outputs
    Rd:Function
      $(m, f) \mapsto R^\delta_m(f) = \sum_i c_i R^{(Y_i)}_m(f)$, with $R^{(Y)}_m$ from @TO cycleResidueSeries@
  Description
    Text
      {\bf Status:} the residue sums are exact algebra in the coefficient ring; their meaning as periods is the
      formula of @TO residuePeriodSeries@ ({\bf PAPER ARGUMENT (AI, unreviewed)}).
    Example
      R = QQ[x_0..x_3];
      Rd = combinationResidueSeries {({x_0, x_1}, {x_2, x_3}, 1), ({x_2, x_3}, {x_0, x_1}, -1)};
      (Rd(0, 1_R), Rd(1, x_0*x_2))
  SeeAlso
    residuePeriodSeries
    cycleResidueSeries
///

doc ///
  Key
    cycleResidueSeries
    (cycleResidueSeries, List, List)
  Headline
    the residue sums R_m of one complete-intersection cycle
  Usage
    Rm = cycleResidueSeries(phi, psi)
  Inputs
    phi:List
      the equations $\phi_0, \dots, \phi_k$ of the cycle
    psi:List
      forms with $F_0 = \sum_\nu \phi_\nu \psi_\nu$
  Outputs
    Rm:Function
      $(m, f) \mapsto R_m(f) = \sum_{|a| = m} a!\, \mathrm{Res}[f / (\phi_\nu^{a_\nu+1}, \psi_\nu^{a_\nu+1})_\nu]$,
      where $a! = \prod_\nu a_\nu!$; one residue functional is computed and cached per exponent pattern $a$
  Description
    Text
      For $m = 0$ this is the residue of the zeroth-order period formula (Villaflor Loyola, LIT); the higher $R_m$
      enter the all-order formula of @TO residuePeriodSeries@. Residues are normalised as in
      @TO residueFunctional@. {\bf Status:} exact algebra in the coefficient ring.
    Example
      R = QQ[x_0..x_3];
      Rm = cycleResidueSeries({x_0, x_1}, {x_2, x_3});
      (Rm(0, 1_R), Rm(1, x_0*x_2), Rm(1, x_1*x_3))
  SeeAlso
    combinationResidueSeries
    residuePeriodSeries
    grothendieckResidue
///
