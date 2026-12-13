-- (6;1;1;3): codim V_Z, rank of the first-order map, rank of the second-order quadric. MOD p. AI-written, unreviewed.
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
for sd in {1, 2} do (
  D := randomCyclePair(6, {1}, {1}, {3}, Seed => sd);
  S := D#"ring"; f := (D#"f")#0; h := (D#"h")#0; p := (D#"p")#0; s := (D#"s")#0; M := (D#"M")_(0,0);
  TV := ideal(f*M, h*M, f*h, p, s);
  dTV := numcols basis(6, TV); codimV := numcols basis(6, S) - dTV;
  ex := excessFromData D;
  for lam in {2, -2, 5/3, 3} do (
     so := secondOrderObstruction(D, lam);
     rks := apply(so#"quadricMatrices", m -> rank m);
     print("seed " | toString sd | " lambda " | toString lam | ": dim S_6 = " | toString numcols basis(6, S) | ", dim T V_Z = " | toString dTV
        | ", codim V_Z = " | toString codimV | ", eTau = " | toString ex#"eTau" | ", dimK = " | toString so#"dimK"
        | ", verdict " | so#"verdict" | ", quadric ranks " | toString rks | ", common zero dim " | toString so#"commonZeroLocusDim");
     );
  );
