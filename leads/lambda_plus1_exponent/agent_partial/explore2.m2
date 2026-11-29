needsPackage("HodgeLociCI", FileName => "/home/claude/hodgelocici/M2/HodgeLociCI.m2");
S = fermatRing(3, 8); z = fermatRoot S; K = coefficientRing S;
P1 = {{0,1,1},{2,3,1},{4,5,1},{6,7,1},{8,9,1}};
X1 = {{1,2,3},{3,4,3},{0,5,3},{6,7,1},{8,9,3}};
PP1 = fermatPeriodPolynomial(S, P1); PP2 = fermatPeriodPolynomial(S, X1);
kap = (z-1)*(x_0*x_3*x_6 + x_0*x_4*x_6) + x_1*x_3*x_6 + x_1*x_4*x_6;
tmons = {x_0*x_1*x_8, x_0*x_2*x_8, x_0*x_3*x_8, x_0*x_4*x_8, x_1*x_3*x_8, x_2*x_4*x_8};
tauStar = lam -> (L := fermatFirstOrderMatrix(PP1 + lam*PP2, Monomials => tmons); k := gens ker L; sum(6, i -> (k_(i,0)/k_(5,0)) * tmons#i));
forms = fermatPeriodForms S;
LamF = {(z-1)/2, (z-1)/2, -1/2, -1/2, z/2, 1};  -- on x0x1,x0x2,x0x3,x0x4,x0x5,x1x2
lamIdx = {0,1,2,3,4,9};
lam = 2_K;
t2 = tauStar lam; print t2;
time r = fermatExtendArc(PP1 + lam*PP2, {t2 + kap}, 5);
print(r#"obstructedAtOrder");
print(r#"obstruction");
