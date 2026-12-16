-- o5point.m2: the test points of PREREG.md. Set globals MODE ("ts" or "fermat"), p, sd before loading.
-- AI-written (agent O5G), unreviewed. MOD p.
-- TS: X = x6^3 + x7^3 + c(y), y = (x0..x5, x8, x9); c random in I(Q1) cap I(Q2),
--     Q1 = V(x0,x1,x2,x8) = span(e3,e4,e5,e9), Q2 = V(x3,x4,x5,x8) = span(e0,e1,e2,e9), Q1 cap Q2 = {e9};
--     P_i = Q_i joined with {x6 = z x7}: two 4-planes meeting in a line.
-- fermat: X1 of D-X1-ORDER5-FORMULA (spaces as in M2/HodgeLociCI/data/x1_lam2_obstruction.txt).
S = fermatRing(3, 8, p); z = fermatRoot S; kk = coefficientRing S;
assert(z^3 == -1 and z^2 - z + 1 == 0);
yv = {x_0, x_1, x_2, x_3, x_4, x_5, x_8, x_9};
psiC = x_6^2 + z*x_6*x_7 + z^2*x_7^2;   -- x6^3 + x7^3 = (x6 - z x7) psiC
if MODE == "ts" then (
    setRandomSeed sd;
    lin := () -> sum(yv, v -> random(kk) * v);
    qq := sum(subsets(8, 2) | apply(8, i -> {i, i}), ij -> random(kk) * yv#(ij#0) * yv#(ij#1));
    lij := table(3, 3, (i, j) -> lin());
    cc := x_8 * qq + sum(3, i -> sum(3, j -> x_i * x_(3+j) * lij#i#j));
    F0 = x_6^3 + x_7^3 + cc;
    CYC = {
        ({x_0, x_1, x_2, x_8, x_6 - z*x_7}, apply(3, i -> sum(3, j -> x_(3+j) * lij#i#j)) | {qq, psiC}),
        ({x_3, x_4, x_5, x_8, x_6 - z*x_7}, apply(3, j -> sum(3, i -> x_i * lij#i#j)) | {qq, psiC})};
    ) else if MODE == "fermat" then (
    F0 = sum(10, i -> (S_i)^3);
    mk := L -> (phi := apply(L, t -> S_(t#0) - z^(t#2 % 6) * S_(t#1)); psi := apply(#L, i -> ((S_((L#i)#0))^3 + (S_((L#i)#1))^3) // phi#i); (phi, psi));
    CYC = {mk {{0,1,1},{2,3,1},{4,5,1},{6,7,1},{8,9,1}}, mk {{1,2,3},{3,4,3},{0,5,3},{6,7,1},{8,9,3}}};
    ) else error "MODE";
scan(CYC, cy -> assert(F0 == sum(#(cy#0), i -> (cy#0)#i * (cy#1)#i)));
-- 45 quadric monomials independent modulo J_2 (squarefree first, then squares)
J2 = flatten entries jacobian ideal F0;
q2 = select(flatten entries basis(2, S), m -> all(first exponents m, e -> e <= 1)) | apply(10, i -> (S_i)^2);
toV2 = g -> (cf := (coefficients(g, Monomials => flatten entries basis(2, S)))#1; lift(cf, kk));
cur = fold(apply(J2, toV2), (a, b) -> a | b);
QsSel = {};
for m in q2 do (if rank(cur | toV2 m) > rank cur then (QsSel = append(QsSel, m); cur = cur | toV2 m));
assert(#QsSel == 45);
