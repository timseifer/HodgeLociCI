needsPackage("HodgeLociCI", FileName => "/home/claude/HodgeLociCI/M2/HodgeLociCI.m2");
for sd in {1,2} do (
  D := randomCyclePair(6, {1}, {1}, {3}, Seed => sd);
  S := D#"ring"; f := D#"f"#0; h := D#"h"#0; p := D#"p"#0; s := D#"s"#0; M := (D#"M")_(0,0); F := D#"F";
  GJ := gb ideal jacobian matrix{{F}};
  c1 := det jacobian matrix{{f, p, M*h, s}}; c2 := det jacobian matrix{{h, p, M*f, s}};
  for lam in {2, 5/3} do (
    cl := c1 + (lam_(ZZ/32003))*c2;
    << "seed " << sd << " lambda " << toString lam << ": fh*c_lambda in J_10 (fh orthogonal to image of L): " << ((f*h*cl) % GJ == 0)
       << "; random P in S_2: " << ((random(2,S)*cl) % GJ == 0) << endl));
