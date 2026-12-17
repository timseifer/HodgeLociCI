-- step A of PREREG2.md: the D = 0 conditions, smoothness, and a non-Fermat invariant. MOD p.
-- AI-written (agent O5D), unreviewed. usage (repo root): M2 --script leads/order5_general/d0/stepA.m2 MODE p seed
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2;
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/d0/d0point.m2";
pr = s -> (<< s << endl << flush);
pr("POINT " | MODE | " p=" | toString p | " seed=" | toString sd);
if MODE != "fermat" then (
    ln := map(S, S, toList(8:0_S) | {x_8, x_9});   -- restriction to the line
    pr("C(y) = " | toString CMAT);
    dC := det CMAT;
    mins := flatten entries gens minors(2, CMAT);
    pr("det C on the line == 0: " | toString(dC == 0));
    pr("x8*x9-coefficients of the 2x2 minors all zero (minors in span(x8^2, x9^2)): "
        | toString all(mins, m -> coefficient(x_8 * x_9, m) == 0) | "; #nonzero minors " | toString(#select(mins, m -> m != 0)));
    pr("Q6|line = " | toString ln((CYC#0#1)#3) | ", Q7|line = " | toString ln((CYC#0#1)#4));
    pr("rank of C at a random point of the line: " | toString rank sub(CMAT, {x_8 => random kk, x_9 => random kk}));
    );
t0 = cpuTime();
pr("smooth (singular locus of F0 empty over the algebraic closure of F_p): " | toString isSmoothHypersurface F0 | "  [cpu " | toString(cpuTime() - t0) | "]");
-- non-Fermat invariant: Hessian hypersurface. For X projectively equivalent to the Fermat cubic, det Hess(F) is a
-- product of 10 linear forms (covariance), so its section by any plane is a union of 10 lines (singular).
-- If the plane section is a smooth curve of degree 10, X is not projectively equivalent to the Fermat cubic.
R = kk[s, t, u];
setRandomSeed(99);
A = random(kk^10, kk^3);
sub3 = map(R, S, flatten entries(A * matrix{{s}, {t}, {u}}));
Hm = sub3 matrix table(10, 10, (i, j) -> diff(S_i, diff(S_j, F0)));
t0 = cpuTime();
hd = det Hm;
pr("plane section of the Hessian: degree " | toString first degree hd | "  [cpu " | toString(cpuTime() - t0) | "]");
sing = ideal(hd) + ideal jacobian ideal hd;
dsing = dim sing;
pr("Krull dim of the singular scheme of the plane Hessian curve: " | toString dsing | " (0 = smooth curve; 1 = singular points)");
if dsing > 0 then pr("  degree of the singular scheme: " | toString degree sing);
fl = factor hd;
pr("factor degrees over F_p: " | toString sort apply(toList fl, f -> (first degree f#0, f#1)));
pr "STEPA DONE";
