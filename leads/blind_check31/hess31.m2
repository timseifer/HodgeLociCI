needsPackage("HodgeLociCI", FileName => "/home/claude/HodgeLociCI/M2/HodgeLociCI.m2");
for pr in {(1, ZZ/32003), (2, ZZ/32003), (1, ZZ/10007)} do (
  D := randomCyclePair(6, {1}, {1}, {3}, Seed => pr#0, CoefficientRing => pr#1);
  for lam in {2, -2, 5/3, 3} do (
    so := secondOrderObstruction(D, lam);
    Q := first so#"quadrics"; R := ring Q; n := numgens R;
    H := matrix table(n, n, (i,j) -> sub(diff(R_i, diff(R_j, Q)), coefficientRing R));
    << "seed " << pr#0 << " " << toString pr#1 << " lambda " << toString lam << ": Hessian rank " << rank H
       << ", det " << det H << ", package matrix ranks " << apply(so#"quadricMatrices", rank)
       << ", commonZeroLocusDim " << so#"commonZeroLocusDim" << ", Q = " << toString Q << endl;
  );
  -- lambda0 = 1
  s1 := secondOrderObstruction(D, 1); << "  lambda 1: " << s1#"verdict" << endl;
);
