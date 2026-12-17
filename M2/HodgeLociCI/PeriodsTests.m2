-- HodgeLociCI/PeriodsTests.m2: tests of item 5 (period series at any point from residues). Deterministic seeds.

TEST ///
  -- R_0 is the residue of the pair sequence; linearity in the cycles; exact over QQ
  R = QQ[x_0..x_3];
  Rm = cycleResidueSeries({x_0, x_1}, {x_2, x_3});
  assert(Rm(0, 1_R) == grothendieckResidue(1_R, {x_0, x_2, x_1, x_3}) and Rm(0, 1_R) != 0);
  assert(Rm(1, x_0*x_2) == grothendieckResidue(x_0*x_2, {x_0^2, x_2^2, x_1, x_3}) and Rm(1, x_0*x_2) != 0);
  assert(Rm(1, x_1*x_3) == grothendieckResidue(x_1*x_3, {x_0, x_2, x_1^2, x_3^2}));
  Rd = combinationResidueSeries {({x_0, x_1}, {x_2, x_3}, 2), ({x_0, x_1}, {x_2, x_3}, -2)};
  assert(Rd(1, x_0*x_2) == 0);
  Rd = combinationResidueSeries {({x_0, x_1}, {x_2, x_3}, 3)};
  assert(Rd(1, x_0*x_2) == 3 * Rm(1, x_0*x_2));
///

TEST ///
  -- at a random (non-Fermat) cubic sixfold containing a 3-plane, MOD p:
  -- along an arc keeping the plane the class stays Hodge (orders 1..3 vanish); a random arc is nonzero at order 1
  R = ZZ/32003[x_0..x_7]; setRandomSeed 7;
  phi = {x_0, x_1, x_2, x_3}; psi = apply(4, i -> random(2, R));
  assert isSmoothHypersurface sum(4, i -> phi#i * psi#i);
  Qs = apply(8, i -> R_i);
  r = residuePeriodSeries({(phi, psi, 1)}, Qs, {x_0 * random(2, R), x_1 * random(2, R)}, 3);
  assert(r#"vanishingOrder" == 3 and r#"firstNonzeroOrder" === null);
  assert match("^PAPER ARGUMENT \\(AI, unreviewed\\).*MOD p", r#"label");
  r = residuePeriodSeries({(phi, psi, 1)}, Qs, {random(3, R)}, 2);
  assert(r#"firstNonzeroOrder" == 1);
///

TEST ///
  -- the exact certificate of the pair X1 (Fermat cubic eightfold, [P1] + 2[P2]; registry D-X1-ORDER5-FORMULA),
  -- reduced MOD 31081, on its first five forms: orders 1..4 vanish and the order-5 coefficients are proportional
  -- to the certificate's c_5 with one constant (an end-to-end check of code, normalisation and relative sign;
  -- at Fermat points not independent of the Fermat formulas: see D-ALL-ORDER-PERIOD-FORMULA). About 20 s.
  D = fermatReadCertificate(HodgeLociCI#"auxiliary files" | "data/x1_lam2_obstruction.txt", Prime => 31081);
  S = D#"ring"; z = fermatRoot S;
  mk = L -> (
      phi := apply(L, t -> S_(t#0) - z^(t#2 % 6) * S_(t#1));
      psi := apply(#L, i -> ((S_((L#i)#0))^3 + (S_((L#i)#1))^3) // phi#i);
      (phi, psi));
  cycles = apply(#(D#"spaces"), i -> (u := mk((D#"spaces")#i); (u#0, u#1, (D#"coefficients")#i)));
  assert all(cycles, cy -> sum(#(cy#0), i -> (cy#0)#i * (cy#1)#i) == sum(numgens S, i -> (S_i)^3));
  Qs = take(D#"forms", 5);
  r = residuePeriodSeries(cycles, Qs, apply(D#"arc", T -> -T), 5);
  assert(r#"vanishingOrder" == 4 and r#"firstNonzeroOrder" == 5);
  cH = D#"obstructionCoefficients";
  cert = apply(Qs, Q -> if cH#?Q then cH#Q else 0_(coefficientRing S));
  mine = apply(r#"series", l -> last l);
  assert(mine#0 != 0);
  cst = (cert#0) / (mine#0);
  assert all(#Qs, i -> cert#i == cst * mine#i);
///
