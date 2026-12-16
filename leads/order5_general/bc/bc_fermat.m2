-- bc_fermat.m2: BC-O5G at the Fermat point X1 (planes as in D-X1-ORDER5-FORMULA). Usage: M2 --script bc_fermat.m2 <p>
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/bc/bc_lib.m2";
pr = s -> (stderr << s << endl);
p = value (drop(scriptCommandLine, 1))#0;
kk = ZZ/p; S = kk[x_0..x_9];
z = (select(toList(2..p-1), a -> (a^2 - a + 1) % p == 0))#0 * 1_kk;
F = sum(10, i -> x_i^3);
-- pair (a, b, r): phi = x_a - r x_b with r^3 = -1, psi = (x_a^3 + x_b^3) // phi
mk = L -> (phi := apply(L, t -> x_(t#0) - (t#2) * x_(t#1)); psi := apply(#L, i -> (x_((L#i)#0)^3 + x_((L#i)#1)^3) // phi#i);
    assert(sum(#L, i -> phi#i * psi#i) == F); (phi, psi));
-- P1 = {x0 = z x1, x2 = z x3, x4 = z x5, x6 = z x7, x8 = z x9}
cy1 = mk {(0,1,z), (2,3,z), (4,5,z), (6,7,z), (8,9,z)};
-- P2 = {x1 = -x2, x3 = -x4, x0 = -x5, x6 = z x7, x8 = -x9}
cy2 = mk {(1,2,-1_kk), (3,4,-1_kk), (0,5,-1_kk), (6,7,z), (8,9,-1_kk)};
pr("dim P1, P2, P1 cap P2 (projective): " | toString {dim ideal cy1#0 - 1, dim ideal cy2#0 - 1, dim ideal(cy1#0 | cy2#0) - 1});
D = bcSetup(F, cy1, cy2);
for lam in {-1, 2, 1} do (
    t0 = cpuTime();
    r = bcAnalyse(D, lam, 77);
    pr("lambda = " | toString lam | "  cpu " | toString(cpuTime() - t0));
    scan(sort keys r, kname -> pr("   " | kname | " = " | toString r#kname));
    );
