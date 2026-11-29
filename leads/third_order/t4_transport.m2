-- t4: transport test of the third-order formula (PREREG.md, second test). MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/third_order/t4_transport.m2 P SEED K D NTEST
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; k = value args#2; d = value args#3; ntest = value args#4;
setRandomSeed sd; kk = ZZ/p; n = 2*k + 2;
R = kk[x_0..x_(n-1)];
phi = apply(k+1, i -> x_i); psi = apply(k+1, i -> random(d-1, R));
av = apply(k+1, i -> random(1, R)); bv = apply(k+1, i -> random(d-1, R));
F = sum(k+1, i -> phi#i * psi#i);
G1 = sum(k+1, i -> phi#i * bv#i + av#i * psi#i); G2 = sum(k+1, i -> av#i * bv#i);
comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(comps(m-j, parts-1), c -> prepend(j, c)));
rcache = new MutableHashTable;
RFa = a -> (if not rcache#?a then rcache#a = residueFunctional(flatten apply(k+1, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); rcache#a);
Rm = (m, f) -> sum(comps(m, k+1), a -> (product(a, j -> j!)) * (RFa a) f);
-- the deformed sequence over the fraction field of kk[e]
Ke = frac(kk[e]); Re = Ke[y_0..y_(n-1)]; toRe = map(Re, R, apply(n, i -> y_i));
ge = flatten apply(k+1, i -> {toRe(phi#i) + e * toRe(av#i), toRe(psi#i) + e * toRe(bv#i)});
Res_e = residueFunctional ge;
-- Taylor coefficients at e = 0 of a rational function of e
taylor = (r, N) -> (
   num := numerator r; den := denominator r; A := ring num; ee := A_0;
   c0 := sub(den, ee => 0); if c0 == 0 then error "pole at e = 0";
   -- series of num/den to order N
   nc := apply(N+1, j -> coefficient(ee^j, num + 0*ee)); dc := apply(N+1, j -> coefficient(ee^j, den + 0*ee));
   out := new MutableList from toList(N+1 : 0_kk);
   for j from 0 to N do out#j = (lift(nc#j, kk) - sum(j, i -> out#i * lift(dc#(j-i), kk))) / lift(dc#0, kk);
   toList out);
t = (k+1)*(d-2); B = first entries basis(t, R);
ok1 = 0; ok2 = 0; nzs = 0;
for s from 1 to ntest do (
   P := sum(4, u -> random(kk) * B#(random(#B)));
   r := Res_e(toRe P); tc := taylor(r, 2);
   pred0 := Rm(0, P); pred1 := - Rm(1, P * G1); pred2 := (1/2) * Rm(2, P * G1^2) - Rm(1, P * G2);
   if tc#1 == pred1 then ok1 = ok1 + 1; if tc#2 == pred2 then ok2 = ok2 + 1; if pred2 != 0 then nzs = nzs + 1;
   if s <= 2 then print("  test " | toString s | ": taylor " | toString tc | " ; predicted " | toString {pred0, pred1, pred2}));
print("k = " | toString k | ", d = " | toString d | " (degree of P G1^2: " | toString(t + 2*d) | ", socle " | toString(n*(d-2)) | "): e^1 agrees " | toString ok1 | "/" | toString ntest | ", e^2 agrees " | toString ok2 | "/" | toString ntest | " (" | toString nzs | " nonzero)");
