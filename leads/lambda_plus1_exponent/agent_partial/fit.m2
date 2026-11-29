-- usage: M2 --script fit.m2 <label> <p>
cl = scriptCommandLine; label = cl#1; p = value cl#2;
needsPackage("HodgeLociCI", FileName => "/home/claude/hodgelocici/M2/HodgeLociCI.m2");
debug HodgeLociCI;
S = if p == 0 then fermatRing(3, 8) else fermatRing(3, 8, p);
z = fermatRoot S; K = coefficientRing S;
R = K[t];
data = apply(select(lines get("/home/claude/agent_exp/out/" | label | "_p" | toString p | ".txt"), l -> #l > 0), l -> (
    pr := separate(" => ", l); (sub(value pr#0, K), value pr#1)));
print("points", #data);
good = select(data, d -> #(d#1#1) > 0);
print("checks", unique apply(data, d -> d#1#0));
vals = apply(good, d -> (d#0, apply(d#1#1, v -> sub(v, K))));
ncomp = #(vals#0#1);
mult = (f, r) -> (m := 0; while f != 0 and sub(f, t => r) == 0 do (f = f // (t - r); m = m + 1); (m, f));
fitComp = j -> (
    pts := apply(vals, v -> (v#0, v#1#j));
    if all(pts, q -> q#1 == 0) then return "identically 0 at all points";
    for tot from 0 to #pts - 3 do for dd from 0 to tot do (
        dn := tot - dd;
        A := matrix(K, apply(pts, q -> apply(dn+1, i -> (q#0)^i) | apply(dd+1, i -> -(q#1)*(q#0)^i)));
        kk := fmKernel A;
        if numcols kk == 1 then (
            num := sum(dn+1, i -> kk_(i,0) * t^i); den := sum(dd+1, i -> kk_(dn+1+i,0) * t^i);
            if den == 0 then continue;

            lc := leadCoefficient den; num = num * (1/lc); den = den * (1/lc);
            return (dn, dd, #pts, num, den, apply({-1_K, 1_K, 0_K}, r -> (r, first mult(num, r), first mult(den, r))))));
    "no fit");
for j from 0 to ncomp-1 do (r := fitComp j; print(j, r));
-- proportionality to a fixed vector: ratios v_j / v_ref
ref = position(vals#0#1, a -> a != 0);
if ref =!= null then (
  print("reference component", ref);
  print("all components proportional to a fixed vector (ratio lambda-independent):",
    all(toList(0..ncomp-1), j -> #unique apply(select(vals, v -> v#1#ref != 0), v -> v#1#j / v#1#ref) <= 1)));
