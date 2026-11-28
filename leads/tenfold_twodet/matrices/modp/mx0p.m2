-- mx0p (main session, 28 Nov 2026): MOD p variant of mx0_export_periods.m2. Taylor coefficients (orders 0..N) of the
-- periods of all quartic monomials for the class P1 - P2 along T2's sixfold arc, read entirely from arcfile.
-- usage (repository root): M2 --script mx0p.m2 outfile arcfile N p
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
pp = value(scriptCommandLine#4); NN = value(scriptCommandLine#3);
S = fermatRing(3, 6, pp); z = fermatRoot S;
prev = select(lines get scriptCommandLine#2, l -> #l > 0 and l#0 != "#");
use S;
arc = apply(take(prev, NN), l -> value replace("z", "(fermatRoot S)", replace("x_", "S_", l)));
<< "arc terms: " << #arc << " ; order " << NN << endl << flush;
L1 = {{0,1,1},{2,3,1},{4,5,1},{6,7,1}};
L2 = {{1,2,3},{3,4,3},{0,5,3},{6,7,3}};
P = fermatPeriodPolynomial(S, L1) - fermatPeriodPolynomial(S, L2);
forms = flatten entries basis(4, S);
tm = cpuTime();
E = fermatExpansion(P, arc, NN, Forms => forms);
<< "expansion: " << numrows E << " x " << numcols E << " ; cpu " << cpuTime() - tm << endl;
c0 = apply(forms, Q -> fermatPeriod(P, Q));
out = openOut(scriptCommandLine#1);
out << "# MOD " << pp << " ; z = " << toString z << " ; form exponents (8 integers) ; then the values for orders 0..N" << endl;
scan(#forms, i -> (
    out << toString first exponents forms#i << " ;";
    out << " " << toString lift(c0#i, ZZ);
    scan(numcols E, j -> out << " " << toString lift(E_(i,j), ZZ));
    out << endl));
close out;
<< "written " << #forms << " forms" << endl;
