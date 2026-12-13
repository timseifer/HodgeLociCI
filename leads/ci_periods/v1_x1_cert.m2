-- v1: validate ciPeriods against the Fermat engine certificate x1_lam2_obstruction (X1, lambda = 2). MOD p.
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2"); load "leads/ci_periods/ciPeriods.m2";
p = value (drop(scriptCommandLine, 1))#0;
file = HodgeLociCI#"auxiliary files" | "data/x1_lam2_obstruction.txt";
D = fermatReadCertificate(file, Prime => p);
S = D#"ring"; z = fermatRoot S; d = 3; n = numgens S; k = (n - 2) // 2;
print("spaces " | toString D#"spaces" | "  coefficients " | toString D#"coefficients" | "  lambda " | toString D#"lambda");
mk = L -> (phi := apply(L, t -> S_(t#0) - z^(t#2 % (2*d)) * S_(t#1)); psi := apply(#L, i -> ((S_((L#i)#0))^d + (S_((L#i)#1))^d) // phi#i); assert(sum(#L, i -> phi#i * psi#i) == sum(n, i -> (S_i)^d)); (phi, psi));
cycles = apply(#(D#"spaces"), i -> (u := mk((D#"spaces")#i); (u#0, u#1, (D#"coefficients")#i)));
Rd = ciRdelta cycles;
Qs = D#"forms"; Ts = D#"arc"; N = #Ts + 1;
Hs = apply(Ts, T -> -T);   -- F_eps = F0 - sum eps^i T_i
t0 = cpuTime();
ser = ciPeriodSeries(Rd, Qs, Hs, N);
print("cpu " | toString(cpuTime() - t0));
print("orders 1.." | toString(N-1) | " all zero: " | toString all(ser, l -> all(take(l, N-1), v -> v == 0)));
mine = apply(ser, l -> last l);
certH = D#"obstructionCoefficients"; cert = apply(Qs, Q -> if certH#?Q then certH#Q else 0_(coefficientRing S));
print("certificate c_N: " | toString cert);
print("residue  c_N:  " | toString mine);
nz = positions(mine, v -> v != 0);
print("nonzero entries: " | toString(#nz));
-- proportional with one constant?
if #nz > 0 then (
   i0 := first nz; r := (cert#i0) / (mine#i0);  -- the one global constant
   print("proportional (one constant " | toString r | "): " | toString all(toList(0..#mine-1), i -> cert#i == r * mine#i));
   );
