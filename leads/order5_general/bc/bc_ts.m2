-- bc_ts.m2: BC-O5G own TS point. Usage: M2 --script bc_ts.m2 <p> <seed>   (run from the repository root)
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/bc/bc_lib.m2";
pr = s -> (stderr << s << endl);
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1;
kk = ZZ/p; S = kk[x_0..x_9];
-- z: primitive 6th root of unity, z^2 - z + 1 = 0
z = (select(toList(2..p-1), a -> (a^2 - a + 1) % p == 0))#0 * 1_kk;
assert(z^3 == -1 and z^2 != 1 and z != 1);
setRandomSeed sd;
yv = {x_0,x_1,x_2,x_3,x_4,x_5,x_8,x_9};
A = random(kk^8, kk^8); assert(det A != 0);
u = flatten entries (matrix{yv} * A);     -- u_0..u_7 random coordinates on P^7_y
-- Q1 = {u0=u1=u2=u7=0}, Q2 = {u3=u4=u5=u7=0}, meeting in the point {u_i = 0, i != 6}
rq = sum(flatten apply(8, i -> apply(toList(i..7), j -> random(kk) * u#i * u#j)));
Lij = table(3, 3, (i,j) -> sum(8, a -> random(kk) * u#a));
c = u#7 * rq + sum(3, i -> sum(3, j -> u#i * Lij#i#j * u#(3+j)));
w = x_6 - z * x_7; s5 = (x_6^3 + x_7^3) // w; assert(w * s5 == x_6^3 + x_7^3);
F = x_6^3 + x_7^3 + c;
-- smoothness of X (own check: Jacobian ideal zero-dimensional)
t0 = cpuTime();
-- X smooth <=> the cubic c in the 8 y-variables is smooth (char != 3)
Ry = kk[yy_0..yy_7]; toY = map(Ry, S, {yy_0,yy_1,yy_2,yy_3,yy_4,yy_5,0,0,yy_6,yy_7});
Jy = ideal groebnerBasis(ideal jacobian matrix{{toY c}}, Strategy => "F4");
pr("smooth: " | toString(dim Jy == 0) | "  (cpu " | toString(cpuTime() - t0) | ")");
cy1 = ({u#0, u#1, u#2, u#7, w}, apply(3, i -> sum(3, j -> Lij#i#j * u#(3+j))) | {rq, s5});
cy2 = ({u#3, u#4, u#5, u#7, w}, apply(3, j -> sum(3, i -> Lij#i#j * u#i)) | {rq, s5});
-- planes are 4-planes meeting in a line
pr("dim P1, P2, P1 cap P2 (projective): " | toString {dim ideal cy1#0 - 1, dim ideal cy2#0 - 1, dim ideal(cy1#0 | cy2#0) - 1});
t0 = cpuTime();
D = bcSetup(F, cy1, cy2);
pr("setup cpu " | toString(cpuTime() - t0));
for lam in {-1, 2, 1} do (
    t0 = cpuTime();
    r = bcAnalyse(D, lam, 1000 + sd);
    pr("lambda = " | toString lam | "  cpu " | toString(cpuTime() - t0));
    scan(sort keys r, kname -> pr("   " | kname | " = " | toString r#kname));
    );
-- cross-check with the package (shared code, different route): cyclePair + secondOrderObstruction
Mm = matrix table(3, 3, (i,j) -> Lij#i#j);
DP = cyclePair({u#0,u#1,u#2}, {u#3,u#4,u#5}, {u#7, w}, Mm, {rq, s5}, CheckSmooth => false);
ef = excessFromData DP;
pr("PKG excessFromData: eTau " | toString ef#"eTau" | " excessAtLambda0 " | toString ef#"excessAtLambda0" | " excessElsewhere " | toString ef#"excessElsewhere" | " codimVZ " | toString ef#"codimVZ");
for lam in {-1, 2, 1} do (
    o = secondOrderObstruction(DP, lam, Strategy => (if lam == 1 then "Formula" else "Both"));
    pr("PKG lambda " | toString lam | ": excess " | toString o#"excess" | " verdict " | o#"verdict" | " rank " | toString o#"rankOfQuadrics" | " strategiesAgree " | toString o#"strategiesAgree");
    );
