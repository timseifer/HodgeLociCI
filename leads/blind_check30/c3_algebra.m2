-- Blind check 30, claim 3 algebra: S/K^m in degree t+md, top degree of S/K^m, span of P*G1^m.
-- usage: M2 --script c3_algebra.m2 <p> <k> <d> <degphi> <mmax> <seed>
args = drop(scriptCommandLine, 1);
p = value args#0; k = value args#1; d = value args#2; dphi = value args#3; mmax = value args#4; sd = value args#5;
setRandomSeed sd; Kf = ZZ/p; n = 2*k+2; t = (k+1)*(d-2);
S = Kf[x_0..x_(n-1)];
phi = apply(k+1, nu -> if dphi == 1 then x_nu else random(dphi, S));
psi = apply(k+1, nu -> random(d - dphi, S));
K = ideal(phi | psi);
print("p=" | p | " k=" | k | " d=" | d | " deg phi=" | dphi | " t=" | t | "; S/K: dim " | dim(S/K) | ", vdim " | degree(S/K) | ", top degree " | max select(toList(0..t+2), i -> hilbertFunction(i, S/K) != 0));
mg = max(dphi, d - dphi);
for m from 1 to mmax do (
  Km := K^m; A := S/Km;
  top := max select(toList(0..t+m*d+1), i -> hilbertFunction(i, A) != 0);
  -- generator degrees of K^j/K^(j+1) are those of products of j generators: max j*mg
  print("m=" | m | ": top nonzero degree of S/K^m = " | top | " (bound t+(m-1)*maxgendeg = " | t + (m-1)*mg | "), dim (S/K^m)_(t+md) = " | hilbertFunction(t+m*d, A));
  -- span of P G1^m, random samples
  D := t + m*d; N := binomial(D + n - 1, n - 1);
  if N <= 2500 then (
    samples := apply(N + 20, s -> (a := apply(k+1, nu -> random(dphi, S)); b := apply(k+1, nu -> random(d - dphi, S));
         random(t, S) * (sum(k+1, nu -> phi#nu * b#nu + a#nu * psi#nu))^m));
    M := (coefficients(matrix{samples}, Monomials => flatten entries basis(D, S)))#1;
    print("   rank span{P G1^m} = " | rank M | " of dim S_(t+md) = " | N);
  );
);
