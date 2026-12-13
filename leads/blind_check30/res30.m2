-- Blind check 30: own Grothendieck residue code (Macaulay2 1.22). Claude (AI), unreviewed.
-- resData(g): precompute for a homogeneous regular sequence g (list of n forms in n variables of ring S)
--   returns hashtable {G (gb), sig (socle degree), mon (the standard monomial of degree sig), cJ (coefficient of
--   NF(det Jac) on mon), pd (prod deg)}.
-- resVal(RD, Q): Res[Q/g] (normalised Res[Jac/g] = prod deg = vdim).
-- jacDet: optional precomputed det of Jacobian (e.g. block product); otherwise det(..., Strategy => Cofactor).
resData = method(Options => {JacDet => null, Check => true});
resData List := opts -> g -> (
    S := ring first g;
    n := numgens S;
    assert(#g == n);
    I := ideal g;
    G := gb I;
    sig := sum(g, f -> first degree f) - n;
    pd := product(g, f -> first degree f);
    if opts.Check then (
        A := S/I;
        assert(dim A == 0);
        assert(degree A == pd);
    );
    B := flatten entries basis(sig, S/I);
    assert(#B == 1);
    mon := lift(B#0, S);
    jd := if opts.JacDet =!= null then opts.JacDet else det(jacobian matrix{g}, Strategy => Cofactor);
    cJ := coefficient(mon, jd % G);
    assert(cJ != 0);
    new HashTable from {"G" => G, "sig" => sig, "mon" => mon, "cJ" => cJ, "pd" => pd}
);
-- Q may be given as a list of factors: reduced factor by factor
resVal = method();
resVal(HashTable, RingElement) := (RD, Q) -> (
    if Q == 0 then return 0_(coefficientRing ring Q);
    if not isHomogeneous Q then error "inhomogeneous numerator";
    if first degree Q != RD#"sig" then return 0_(coefficientRing ring Q);
    (RD#"pd") * coefficient(RD#"mon", Q % RD#"G") / RD#"cJ"
);
resVal(HashTable, List) := (RD, L) -> (
    G := RD#"G";
    if sum(L, f -> first degree f) != RD#"sig" then return 0_(coefficientRing ring first L);
    q := fold((u, v) -> (u * (v % G)) % G, (first L) % G, drop(L, 1));
    (RD#"pd") * coefficient(RD#"mon", q) / RD#"cJ"
);
-- all a in N^r with |a| = m
compositions' = (r, m) -> if r == 1 then {{m}} else flatten apply(m + 1, i -> apply(compositions'(r - 1, m - i), c -> prepend(i, c)));
