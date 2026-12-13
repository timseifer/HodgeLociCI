-- t8: the all-order residue expansion Res[P/(phi + e a, psi + e b)] = sum_j (-1)^j/j! R_j(P (F_e - F)^j), orders 0..MORD
-- (t7/PREREG.md addendum). Same machinery as t5_transport_interp.m2 (evaluation at e = c, rational reconstruction).
-- MOD p. AI-written, unreviewed. Same instance construction (and random-call order) as t4_transport.m2.
-- usage (repository root): M2 --script leads/third_order/t8_allorder.m2 P SEED K D NTEST NPTS OUTPREFIX MORD [DEGPHI]
-- writes OUTPREFIX.pred (one line per test P: pred0 pred1 pred2) and OUTPREFIX.vals (one line per c: c r_1(c) .. r_NTEST(c));
-- resumable: values of c already in OUTPREFIX.vals are skipped. Reconstruction: t5_reconstruct.py.
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; k = value args#2; d = value args#3; ntest = value args#4; npts = value args#5; pre = args#6;
setRandomSeed sd; kk = ZZ/p; n = 2*k + 2;
R = kk[x_0..x_(n-1)];
degphi = if #args > 8 then value args#8 else 1;  -- optional 9th argument: degree of the f_i (complete intersection Y)
phi = apply(k+1, i -> if degphi == 1 then x_i else random(degphi, R)); psi = apply(k+1, i -> random(d-degphi, R));
av = apply(k+1, i -> random(degphi, R)); bv = apply(k+1, i -> random(d-degphi, R));
F = sum(k+1, i -> phi#i * psi#i);
G1 = sum(k+1, i -> phi#i * bv#i + av#i * psi#i); G2 = sum(k+1, i -> av#i * bv#i);
t = (k+1)*(d-2); B = first entries basis(t, R);  -- t = socle degree of (phi, psi) for any degphi
mord = value args#7; dense = true;  -- optional 8th argument "dense": P = random(t, R) instead of 4 random monomials
Ps = apply(ntest, s -> if dense then random(t, R) else sum(4, u -> random(kk) * B#(random(#B))));
lift0 = v -> (a := lift(v, ZZ); if a < 0 then a + p else a);
predFile = pre | ".pred"; valsFile = pre | ".vals";
if not fileExists predFile then (
   comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(comps(m-j, parts-1), c -> prepend(j, c)));
   rcache = new MutableHashTable;
   RFa = a -> (if not rcache#?a then rcache#a = residueFunctional(flatten apply(k+1, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); rcache#a);
   Rm = (m, f) -> sum(comps(m, k+1), a -> (product(a, j -> j!)) * (RFa a) f);
   plines := apply(Ps, P -> (
      pr := apply(mord + 1, m -> sum(0..m, j -> (i := m - j; if i > j then 0 else binomial(j, i) * (-1)^j / j! * Rm(j, P * G1^(j-i) * G2^i))));
      (stderr << "pred " << toString pr << endl);
      concatenate between(" ", apply(pr, v -> toString lift0 v))));
   predFile << concatenate between("\n", plines) << "\n" << close;
   );
done = if fileExists valsFile then set apply(select(lines get valsFile, l -> #l > 0), l -> value first separate(" ", l)) else set {};
for c from 0 to npts - 1 do (
   if done#?c then continue;
   ge := flatten apply(k+1, i -> {phi#i + c * av#i, psi#i + c * bv#i});
   rf := try residueFunctional ge else null;
   if rf === null then (stderr << "c = " << c << ": not regular / no normalisation, skipped" << endl; continue);
   vs := apply(Ps, P -> lift0 rf P);
   f := openOutAppend valsFile; f << toString c << " " << concatenate between(" ", apply(vs, toString)) << "\n" << close;
   );
stderr << "done" << endl;
