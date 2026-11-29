-- t1: test of a third-order pointwise period formula against Griffiths-Dwork (PREREG.md). MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/third_order/t1_third_order.m2 P SEED K D
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
args = drop(scriptCommandLine, 1); if #args < 4 then args = {"32003", "1", "3", "3"};
p = value args#0; sd = value args#1; k = value args#2; d = value args#3;
setRandomSeed sd; kk = ZZ/p; n = 2*k + 2; R = kk[x_0..x_(n-1)];
phi = toList apply(k+1, i -> x_i); psi = toList apply(k+1, i -> random(d-1, R));
F = sum(k+1, i -> phi#i * psi#i);
seqWith = pw -> flatten apply(k+1, i -> {(phi#i)^(pw#i), (psi#i)^(pw#i)});
RF = pw -> residueFunctional(seqWith pw);
ones = toList((k+1):1);
R0 = RF ones;
sq = apply(k+1, i -> RF replace(i, 2, ones));
R1 = P -> sum(sq, f -> f P);
cubes = apply(k+1, i -> RF replace(i, 3, ones));
Sa = P -> sum(cubes, f -> f P);
prs = flatten apply(k+1, i -> apply(toList(i+1..k), j -> RF replace(j, 2, replace(i, 2, ones))));
Sb = P -> sum(prs, f -> f P);
t = (k+1)*(d-2);
randA = deg -> apply(n, i -> sum(3, s -> random(kk) * (first entries basis(deg, R))#(random(#(first entries basis(deg, R))))));
gd = (A) -> (sum(n, i -> A#i * diff(x_i, F)), sum(n, i -> diff(x_i, A#i)));
-- sanity: Phi1(sum A dF) = Phi0(sum dA): R1(.)/(k+1) vs R0(.)
san = apply(5, s -> (A := randA(t + d - (d-1)); (lhs, rhs) := gd A; (R1(lhs), R0(rhs))));
print("sanity (R1(sum A dF), R0(sum dA)) prs: " | toString san);
print("ratios R1(lhs)/R0(rhs) (expect k+1 = " | toString(k+1) | "): " | toString apply(san, q -> if q#1 != 0 then q#0 / q#1 else "0/0"));
-- third order: alpha Sa(lhs) + beta Sb(lhs) = R1(rhs)/(k+1)
rws = apply(20, s -> (A := randA(t + 2*d - (d-1)); (lhs, rhs) := gd A; {Sa lhs, Sb lhs, R1(rhs) / (k+1)}));
M = matrix apply(rws, r -> {r#0, r#1}); b = matrix apply(rws, r -> {r#2});
print("rank [Sa Sb] = " | toString rank M | ", rank [Sa Sb | rhs] = " | toString rank (M | b));
sol = solve(M, b);
print("alpha, beta = " | toString flatten entries sol);
print("check residual zero: " | toString(M * sol - b == 0));
lift2 = c -> (a := lift(c, ZZ); if a > p//2 then a - p else a);
print("guesses: 2/((k+1)(k+2)) = " | toString(2/((k+1)*(k+2))) | " ; as residues: alpha*(k+1)*(k+2) = " | toString lift2((sol_(0,0))*(k+1)*(k+2)) | ", beta*(k+1)*(k+2) = " | toString lift2((sol_(1,0))*(k+1)*(k+2)));
