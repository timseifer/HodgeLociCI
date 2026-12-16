-- bc_lib.m2  (BC-O5G, blind checker; own code, written before reading the lead's code/logs/RESULTS)
-- Own residue, own first-order map L, own T V, own order-2 test. MOD p.
-- Conventions: a cycle is (phi, psi) with F = sum phi_i psi_i; residue sequence interleaved (phi0,psi0,phi1,psi1,...)
-- (same convention as leads/ci_periods/ciPeriods.m2, so that the relative orientation of the two cycles agrees).
-- Period expansion (D-ALL-ORDER-PERIOD-FORMULA, shared, PAPER_ARGUMENT_AI): with F_eps = F + eps T1 + eps^2 T2,
--   c1(Q) = -R0(Q T1),  c2(Q) = -R0(Q T2) + (1/2) R1(Q T1^2),
--   R0 = Res[ . /(phi,psi)],  R1 = sum_nu Res[ . /(.., phi_nu^2, psi_nu^2, ..)]  (combined with coefficients 1, lambda).

-- det Jac of the interleaved sequence (phi0,psi0,...,phi_k,psi_k), phi linear: change coordinates so that
-- phi_i = X_i; interleaved -> (phi;psi) ordering has sign (-1)^(0+1+..+k) ; det = sign * det M * det(dpsi/dX_(k+1..))
bcDetJac = (phi, psi) -> (
    S := ring first phi; n := numgens S; kk := coefficientRing S; m := #phi;
    Mphi := lift(last coefficients(matrix{phi}, Monomials => vars S), kk);   -- n x m, columns = phi
    -- complete to an invertible matrix with unit vectors
    cols := entries transpose Mphi;
    for i from 0 to n-1 do if #cols < n then (
        e := apply(n, j -> if j == i then 1_kk else 0_kk);
        if rank matrix(kk, append(cols, e)) == #cols + 1 then cols = append(cols, e));
    M := matrix(kk, cols);          -- rows: X = M x
    Minv := inverse M;
    Jx := jacobian matrix{psi};     -- n x m (columns = gradients of psi)
    JX := transpose(Minv) * Jx;     -- d psi / d X  (n x m)
    B := JX^(toList(m..n-1));       -- rows X_m..X_(n-1)
    sgn := (-1)^(sum toList(0..m-1));
    sgn * (det M) * det(transpose B, Strategy => Cofactor)
    );
-- my own residue: returns (I, m0, scale, sigma); dj = det Jac of G
bcRes = (G, dj0) -> (
    S := ring first G; n := numgens S;
    I := ideal G; gb I;
    assert(dim I == 0);
    sigma := sum(G, g -> first degree g) - n;
    dj := dj0 % I;
    m0 := leadMonomial dj; cj := leadCoefficient dj;
    assert(dj == cj * m0);
    assert(rank source basis(sigma, S/I) == 1);
    (I, m0, (product(G, g -> first degree g)) / cj, sigma)
    );
-- residues of the entries of a one-row matrix W (homogeneous of degree sigma)
bcResRow = (rd, W) -> (
    NF := W % rd#0;
    apply(flatten entries lift(contract(matrix{{rd#1}}, NF), coefficientRing ring W), a -> a * rd#2)
    );
interleave = (phi, psi) -> flatten apply(#phi, i -> {phi#i, psi#i});
squaredSeqs = (phi, psi) -> apply(#phi, nu -> interleave(
        apply(#phi, i -> if i == nu then (phi#i)^2 else phi#i),
        apply(#psi, i -> if i == nu then (psi#i)^2 else psi#i)));

-- set up data for a pair of cycles on F
bcSetup = (F, cy1, cy2) -> (
    S := ring F; kk := coefficientRing S;
    for cy in {cy1, cy2} do assert(sum(#(cy#0), i -> (cy#0)#i * (cy#1)#i) == F);
    djs := apply({cy1, cy2}, cy -> bcDetJac(cy#0, cy#1));
    -- self-check of bcDetJac on cycle 1 against a direct (slow-free) evaluation at a random point
    pt := random(kk^1, kk^(numgens S));
    for i from 0 to 1 do (cy := {cy1,cy2}#i; G := interleave(cy#0, cy#1);
        assert(det sub(jacobian matrix{G}, pt) == sub(djs#i, pt)));
    rd0 := apply(2, i -> (cy := {cy1,cy2}#i; bcRes(interleave(cy#0, cy#1), djs#i)));
    rd1 := apply(2, i -> (cy := {cy1,cy2}#i; sq := squaredSeqs(cy#0, cy#1);
        apply(#sq, nu -> bcRes(sq#nu, 4 * (cy#0)#nu * (cy#1)#nu * djs#i))));
    Qs := flatten entries basis(2, S); Ts := flatten entries basis(3, S);
    -- L_i matrices (rows Q, columns T): R0^(i)(Q T)
    Lm := apply(rd0, rd -> (
        W := matrix{flatten apply(Qs, Q -> apply(Ts, T -> Q*T))};
        v := bcResRow(rd, W);
        matrix(kk, apply(#Qs, a -> apply(#Ts, b -> v#(a * #Ts + b))))));
    -- tangent spaces T V_i = (phi, psi)_3 as column spaces in coordinates of Ts
    coordsOf := P -> lift(last coefficients(P, Monomials => matrix{Ts}), kk);
    TVi := apply({cy1, cy2}, cy -> (
        B := mingens image basis(3, ideal(cy#0 | cy#1));
        coordsOf B));
    new MutableHashTable from {"S" => S, "kk" => kk, "F" => F, "rd0" => rd0, "rd1" => rd1, "Qs" => Qs, "Ts" => Ts,
        "L" => Lm, "TVi" => TVi, "coords" => coordsOf}
    );

colspaceIntersect = (A, B) -> (
    -- basis of im A cap im B
    K := gens ker (A | -B);
    mingens image (A * K^(toList(0..numColumns A - 1)))
    );

-- order-2 vector: v_Q = R1^delta(Q T^2), as a column (length #Qs)
bcOrder2 = (D, lam, T) -> bcBilin(D, lam, T, T);
bcOld2 = (D, lam, T) -> (
    W := matrix{apply(D#"Qs", Q -> Q * T^2)};
    vs := apply(2, i -> sum(D#"rd1"#i, rd -> matrix{bcResRow(rd, W)}));
    transpose(vs#0 + lam * vs#1)
    );
bcBilin = (D, lam, T, U) -> (
    vs := apply(2, i -> sum(D#"rd1"#i, rd -> (P := (T * U) % rd#0; matrix{bcResRow(rd, matrix{apply(D#"Qs", Q -> Q * P)})})));
    transpose(vs#0 + lam * vs#1)
    );
inImage = (L, v) -> rank(L | v) == rank L;

bcAnalyse = (D, lam, seedTag) -> (
    kk := D#"kk"; S := D#"S"; Ts := D#"Ts";
    lam = lam_kk;
    L := D#"L"#0 + lam * D#"L"#1;
    rL := rank L;
    K := gens ker L;            -- columns: coordinates in Ts
    TV := colspaceIntersect(D#"TVi"#0, D#"TVi"#1);
    TVsum := rank(D#"TVi"#0 | D#"TVi"#1);
    -- sanity: J_3 inside TV ; TV inside ker L
    J3 := D#"coords"(matrix{flatten apply(gens S, xv -> apply(flatten entries jacobian matrix{{D#"F"}}, g -> xv * g))});
    sJ := rank(TV | J3) == rank TV;
    sTV := (L * TV) == 0;
    ex := numColumns K - rank TV;
    stderr << "  first order done" << endl;
    toPoly := col -> (matrix{Ts} * col)_(0,0);
    out := new MutableHashTable from {"lambda" => lam, "rankL" => rL, "dimKer" => numColumns K, "dimTV" => rank TV,
        "codimTV1" => #Ts - rank D#"TVi"#0, "codimTV2" => #Ts - rank D#"TVi"#1, "dimTV1+TV2" => TVsum,
        "J3inTV" => sJ, "TVinKer" => sTV, "excess" => ex};
    if ex > 0 then (
        setRandomSeed seedTag;
        rnd := random(kk^(numColumns K), kk^1);
        e := toPoly(K * rnd);                     -- random element of ker L (has nonzero excess component generically)
        assert(rank(TV | (K * rnd)) == rank TV + 1);
        v := bcOrder2(D, lam, e);
        out#"order2_random_ker_solvable" = inImage(L, v);
        -- cokernel functionals and the obstruction values
        C := transpose gens ker transpose L;       -- rows: functionals with C*L = 0
        out#"dimCoker" = numRows C;
        val := C * v;
        out#"numNonzeroCokerValues" = #select(flatten entries val, a -> a != 0);
        -- controls: random t in TV -> order 2 solvable; bilinear B(e, t) on TV basis
        t := toPoly(TV * random(kk^(numColumns TV), kk^1));
        out#"control_TV_solvable" = inImage(L, bcOrder2(D, lam, t));
        bil := apply(2, j -> inImage(L, bcBilin(D, lam, e, toPoly(TV * random(kk^(numColumns TV), kk^1)))));
        out#"bilinear_e_2randomTV_in_imL" = all(bil, b -> b);
        -- a second random excess direction (independent check of the quadric on the excess line)
        e2 := toPoly(K * random(kk^(numColumns K), kk^1));
        out#"order2_random_ker2_solvable" = inImage(L, bcOrder2(D, lam, e2));
        );
    out
    );
