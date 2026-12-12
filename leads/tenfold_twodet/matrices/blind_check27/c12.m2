-- claims 1 and 2.  usage: M2 --script c12.m2 E
E = value scriptCommandLine#1;
load "/home/claude/HodgeLociCI/leads/tenfold_twodet/matrices/blind_check27/common.m2";
<< "eps = 1/" << E << ", precision " << p << " bits" << endl;
dA = det3 A; dB = det3 B;
<< "1. |Fmine - Fjson|/|F| = " << sci(nrmP(Fm - Fj)/nrmP Fm) << "   |eps^31 T31|/|F| = " << sci(nrmP T31 / nrmP Fm) << endl;
<< "   |detA + detB - Fmine|/|F| = " << sci(nrmP(dA + dB - Fm)/nrmP Fm) << "   (vs Fjson: " << sci(nrmP(dA + dB - Fj)/nrmP Fm) << ")" << endl;
<< "   |detA|/|F| = " << sci(nrmP dA/nrmP Fm) << "   |detB|/|F| = " << sci(nrmP dB/nrmP Fm) << endl;
<< "   |detA + detB - F - eps^31 T31|/|F| = " << sci(nrmP(dA + dB - Fm - T31)/nrmP Fm) << endl;
-- 2. tangent space: cof_ij * x_k
tanOf = M -> flatten flatten apply(3, i -> apply(3, j -> (c := cof(M,i,j); apply(8, k -> c * x_k))));
tA = tanOf A; tB = tanOf B;
report = (name, L) -> (
    raw := cv(L, 3); S1 := svals raw; S2 := svals normcols raw;
    << "2. " << name << ": " << #L << " cubics; singular values (unit-normalized generators):" << endl;
    << "   " << apply(S2, sci) << endl;
    << "   raw generators: " << apply(S1, sci) << endl;
    (S1, S2));
(a1,a2) = report("A", tA);
(b1,b2) = report("B", tB);
-- B with each row of B scaled to unit coefficient norm (cofactor span unchanged)
rowscale = M -> matrix apply(3, i -> (s := sqrt sum(3, j -> nrmP(M_(i,j))^2); apply(3, j -> M_(i,j) * (1/s))));
(bn1,bn2) = report("B rows normalized", tanOf rowscale B);
(c1,c2) = report("A and B together", tA | tB);
-- with F itself added: is F in the span (it must be, Euler: F = sum cof * entries)
(d1,d2) = report("A, B and F", tA | tB | {Fm});
