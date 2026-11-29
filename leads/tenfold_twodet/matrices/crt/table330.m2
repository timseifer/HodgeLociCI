-- export the period table of P = P(L1) - P(L2) mod p, the forms and their constants (agent diagnosis helper)
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
debug HodgeLociCI;
pp = value(scriptCommandLine#1); out = scriptCommandLine#2; sg = value(scriptCommandLine#3); e1 = if sg == 1 then 1 else 5;
S = fermatRing(3, 6, pp);
L1 = {{0,1,e1},{2,3,e1},{4,5,e1},{6,7,e1}};
L2 = {{1,2,3},{3,4,3},{0,5,3},{6,7,3}};
P = fermatPeriodPolynomial(S, L1) - fermatPeriodPolynomial(S, L2);
pd = fmPdata P; inf0 = pd#"info";
forms = flatten entries basis(4, S);
(fexps, consts) = fmFormData(S, inf0, forms);
f = openOut out;
scan(keys pd#"table", r -> f << "T " << demark(" ", apply(r, toString)) << " " << toString lift(pd#"table"#r, ZZ) << endl);
scan(#fexps, i -> f << "F " << demark(" ", apply(fexps#i, toString)) << " " << toString lift(consts#i, ZZ) << endl);
-- a check value: Psi of a few monomials by the library's own closed form
scan({{2,0,1,0,1,0,3,1},{4,1,0,3,0,0,2,2},{1,1,1,1,0,0,3,0}}, g -> f << "C " << demark(" ", apply(g, toString)) << " " << toString lift(fmPsiExp(pd, g), ZZ) << endl);
close f;
