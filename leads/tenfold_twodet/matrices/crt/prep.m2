-- prep.m2 (main session, 29 Nov 2026): for a prime p = 1 mod 6 and an embedding sign (+1: zeta -> z_p, -1: zeta -> z_p^5),
-- write the exact 25-term arc reduced to integers mod p, and the period table for the matching (conjugated) problem.
-- usage (repository root): M2 --script prep.m2 p sign arcin arcout tableout
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
debug HodgeLociCI;
pp = value(scriptCommandLine#1); sg = value(scriptCommandLine#2);
S = fermatRing(3, 6, pp); z = fermatRoot S;
zz = if sg == 1 then z else z^5;
use S;
prev = select(lines get scriptCommandLine#3, l -> #l > 0 and l#0 != "#");
arc = apply(prev, l -> value replace("z", "(" | toString zz | ")", replace("x_", "S_", l)));
f = openOut scriptCommandLine#4;
f << "# exact arc reduced mod " << pp << " with zeta -> " << toString zz << " (sign " << sg << ")" << endl;
scan(arc, T -> f << toString T << endl); close f;
e1 = if sg == 1 then 1 else 5;
L1 = {{0,1,e1},{2,3,e1},{4,5,e1},{6,7,e1}};
L2 = {{1,2,3},{3,4,3},{0,5,3},{6,7,3}};
P = fermatPeriodPolynomial(S, L1) - fermatPeriodPolynomial(S, L2);
pd = fmPdata P; inf0 = pd#"info";
forms = fermatPeriodForms S;
(fexps, consts) = fmFormData(S, inf0, forms);
g = openOut scriptCommandLine#5;
scan(keys pd#"table", r -> g << "T " << demark(" ", apply(r, toString)) << " " << toString lift(pd#"table"#r, ZZ) << endl);
scan(#fexps, i -> g << "F " << demark(" ", apply(fexps#i, toString)) << " " << toString lift(consts#i, ZZ) << endl);
close g;
<< "prepared p = " << pp << " sign " << sg << " ; " << #arc << " terms" << endl;
