-- d0point.m2: test points of PREREG2.md (step A). Set globals MODE ("d0", "d0gen" or "fermat"), p, sd before loading.
-- AI-written (agent O5D, 16 Dec 2026), unreviewed. MOD p.
-- Normal form of note 1, Section C, (k,m) = (4,1), c = 3 (ARG, from papers/paper1.tex eq. (Ccoords)):
--   x_I1 = (x0,x1,x2), x_I2 = (x3,x4,x5), x_N = (x6,x7), y = (x8,x9);
--   P1 = {x_I1 = x_N = 0}, P2 = {x_N = x_I2 = 0}, line = P1 cap P2 = {x0 = .. = x7 = 0};
--   F = x6 Q6 + x7 Q7 + sum_(i in I1, j in I2) x_i x_j l_ij,  C(y) = (l_ij restricted to the line).
--   Every cubic containing P1 u P2 has this form (I(P1) cap I(P2) = (x_N) + (x_I1)(x_I2)).
-- Normalisation (WLOG, char != 2): Q6|line = x8^2, Q7|line = x9^2 (a base-point-free pencil of binary quadrics has
--   two distinct double members; change of basis of x_N and of y).
-- D = 0 (Theorem C(3)): det C == 0 on the line AND all 2x2 minors of C in span(x8^2, x9^2).
--   "d0": the main (codim 7) component of D-CUBIC-EIGHTFOLD-INVARIANT: common kernel and cokernel vector,
--         C = [[B, 0], [0, 0]] with B a 2x2 pencil whose determinant has no x8 x9 term; everything else random.
--   "d0gen": same layout, C random (D != 0 expected): negative control and orientation check (Hessian zero at
--         lambda = 1 only).
S = fermatRing(3, 8, p); z = fermatRoot S; kk = coefficientRing S;
if MODE == "d0" or MODE == "d0gen" then (
    setRandomSeed(7000 + sd + (if MODE == "d0gen" then 100 else 0));
    offL := toList(x_0 .. x_7);                 -- variables vanishing on the line
    linOff := () -> sum(offL, v -> random(kk) * v);
    quadOff := () -> sum(subsets(8, 2) | apply(8, i -> {i, i}), ij -> random(kk) * offL#(ij#0) * offL#(ij#1))
                     + sum(8, i -> sum({x_8, x_9}, w -> random(kk) * offL#i * w));
    Cm := if MODE == "d0" then (
        a := table(2, 2, (i, j) -> random(kk)); b := new MutableList from flatten table(2, 2, (i, j) -> random(kk));
        -- y1y2-coefficient of det(a x8 + b x9): a00 b11 + a11 b00 - a01 b10 - a10 b01 = 0, solve for b11
        b11 := (a#0#1 * b#2 + a#1#0 * b#1 - a#1#1 * b#0) / a#0#0;
        bb := {{b#0, b#1}, {b#2, b11}};
        table(3, 3, (i, j) -> if i < 2 and j < 2 then a#i#j * x_8 + bb#i#j * x_9 else 0_S)
        ) else table(3, 3, (i, j) -> random(kk) * x_8 + random(kk) * x_9);
    CMAT = matrix Cm;
    lij := table(3, 3, (i, j) -> Cm#i#j + linOff());
    Q6 := x_8^2 + quadOff(); Q7 := x_9^2 + quadOff();
    F0 = x_6 * Q6 + x_7 * Q7 + sum(3, i -> sum(3, j -> x_i * x_(3+j) * lij#i#j));
    CYC = {
        ({x_0, x_1, x_2, x_6, x_7}, apply(3, i -> sum(3, j -> x_(3+j) * lij#i#j)) | {Q6, Q7}),
        ({x_3, x_4, x_5, x_6, x_7}, apply(3, j -> sum(3, i -> x_i * lij#i#j)) | {Q6, Q7})};
    ) else if MODE == "fermat" then (
    F0 = sum(10, i -> (S_i)^3);
    mk := L -> (phi := apply(L, t -> S_(t#0) - z^(t#2 % 6) * S_(t#1)); psi := apply(#L, i -> ((S_((L#i)#0))^3 + (S_((L#i)#1))^3) // phi#i); (phi, psi));
    CYC = {mk {{0,1,1},{2,3,1},{4,5,1},{6,7,1},{8,9,1}}, mk {{1,2,3},{3,4,3},{0,5,3},{6,7,1},{8,9,3}}};
    ) else error "MODE";
scan(CYC, cy -> assert(F0 == sum(#(cy#0), i -> (cy#0)#i * (cy#1)#i)));
-- 45 quadric monomials independent modulo J_2 (squarefree first, then squares): as in ../o5point.m2
J2 = flatten entries jacobian ideal F0;
q2 = select(flatten entries basis(2, S), m -> all(first exponents m, e -> e <= 1)) | apply(10, i -> (S_i)^2);
toV2 = g -> (cf := (coefficients(g, Monomials => flatten entries basis(2, S)))#1; lift(cf, kk));
cur = fold(apply(J2, toV2), (a, b) -> a | b);
QsSel = {};
for m in q2 do (if rank(cur | toV2 m) > rank cur then (QsSel = append(QsSel, m); cur = cur | toV2 m));
assert(#QsSel == 45);
