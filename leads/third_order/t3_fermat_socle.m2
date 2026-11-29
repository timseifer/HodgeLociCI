-- t3: at the Fermat hypersurface (degree d, dimension n = 2k), linear cycle Y = {x_(2nu) = z x_(2nu+1)}: compare
-- R_m(f) (the conjectured residue formula, F = sum phi_nu psi_nu with phi_nu = x_(2nu) - z x_(2nu+1)) with the package's
-- Fermat period functional fermatPeriod(P, f) on random monomials f of degree t + m d, and on the socle monomial.
-- The formula predicts a ratio depending on m only. MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/third_order/t3_fermat_socle.m2 P D K MMAX NMON
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1);
p = value args#0; d = value args#1; k = value args#2; mmax = value args#3; nmon = value args#4;
n = 2*k; S = fermatRing(d, n, p); z = fermatRoot S; N = n + 2;
L = apply(k+1, i -> {2*i, 2*i+1, 1});
P = fermatPeriodPolynomial(S, L);
phi = apply(k+1, i -> S_(2*i) - z * S_(2*i+1));
psi = apply(k+1, i -> (S_(2*i)^d + S_(2*i+1)^d) // phi#i);
assert(sum(k+1, i -> phi#i * psi#i) == sum(N, i -> S_i^d));
comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(comps(m-j, parts-1), c -> prepend(j, c)));
rcache = new MutableHashTable;
RFa = a -> (if not rcache#?a then rcache#a = residueFunctional(flatten apply(k+1, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); rcache#a);
Rm = (m, f) -> sum(comps(m, k+1), a -> (product(a, j -> j!)) * (RFa a) f);
t = (k+1)*(d-2); sig = N*(d-2);
setRandomSeed 1;
for m from 0 to mmax do (
  deg := t + m*d; B := first entries basis(deg, S);
  -- monomials with pair sums (d-2) + d j_nu, sum j_nu = m (where Fermat periods of a linear cycle can be nonzero)
  js := comps(m, k+1);
  fs := apply(nmon, s -> (jj := js#(random(#js)); product(k+1, i -> (ps := d-2 + d*(jj#i); a := random(ps+1); S_(2*i)^a * S_(2*i+1)^(ps-a)))));
  if deg == sig then fs = prepend(product(N, i -> S_i^(d-2)), fs);
  -- also random linear combinations (to hit nonzero values)
  fs = fs | apply(nmon, s -> sum(4, u -> random(ZZ/p) * B#(random(#B))));
  rat := {}; zero := 0; bad := 0;
  for f in fs do (a := Rm(m, f); b := fermatPeriod(P, f);
     if b == 0 and a == 0 then zero = zero + 1 else if b == 0 or a == 0 then bad = bad + 1 else rat = append(rat, a / b));
  print("   nonzero pairs: " | toString(#rat));
  print("m = " | toString m | ", degree " | toString deg | " (socle " | toString sig | "): distinct ratios R_m/Psi = " | toString unique rat | " ; both zero " | toString zero | " ; one zero only " | toString bad);
  if deg == sig then (f0 := first fs; print("   socle monomial: R_m = " | toString Rm(m, f0) | ", Psi = " | toString fermatPeriod(P, f0))));
