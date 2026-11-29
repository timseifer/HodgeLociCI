-- t2: test R_(m+1)(sum A_i dF/dx_i) = R_m(sum dA_i/dx_i) for R_m(P) = sum_(|a| = m) prod(a_nu!) Res[P/(phi_nu^(a_nu+1), psi_nu^(a_nu+1))].
-- MOD p, random F = sum phi_nu psi_nu (phi linear coordinates, psi random of degree d-1). AI-written, unreviewed.
-- usage (repository root): M2 --script leads/third_order/t2_general_m.m2 P SEED K D MMAX NTEST
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; k = value args#2; d = value args#3; mmax = value args#4; ntest = value args#5;
setRandomSeed sd; kk = ZZ/p; n = 2*k + 2; R = kk[x_0..x_(n-1)];
phi = toList apply(k+1, i -> x_i); psi = toList apply(k+1, i -> random(d-1, R));
F = sum(k+1, i -> phi#i * psi#i);
comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(comps(m-j, parts-1), c -> prepend(j, c)));
rcache = new MutableHashTable;
RFa = a -> (if not rcache#?a then rcache#a = residueFunctional(flatten apply(k+1, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); rcache#a);
Rm = (m, P) -> sum(comps(m, k+1), a -> (product(a, j -> j!)) * (RFa a) P);
t = (k+1)*(d-2); sig = n*(d-2);
mons = deg -> first entries basis(deg, R);
randA = deg -> (B := mons deg; apply(n, i -> sum(3, s -> random(kk) * B#(random(#B)))));
for m from 0 to mmax-1 do (
  degA = t + (m+1)*d - (d-1);
  ok = 0; nz = 0;
  for s from 1 to ntest do (
    A := randA degA; lhs := sum(n, i -> A#i * diff(x_i, F)); rhs := sum(n, i -> diff(x_i, A#i));
    a1 := Rm(m+1, lhs); a0 := Rm(m, rhs); if a1 == a0 then ok = ok + 1; if a0 != 0 then nz = nz + 1);
  print("k = " | toString k | ", d = " | toString d | ", m = " | toString m | " -> " | toString(m+1) | " (degree " | toString(t + (m+1)*d) | ", socle " | toString sig | "): identity holds in " | toString ok | " of " | toString ntest | " tests (" | toString nz | " with nonzero value)"));
