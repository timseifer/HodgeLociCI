-- usage: M2 --script mlin.m2 <p> <lam>   : obstruction vectors for T_1 = tau_* + w_i, w_i = basis of ker u (93), resumable
cl = scriptCommandLine; p = value cl#1; ls = cl#2;
load "/home/claude/agent_exp/engine.m2";
Bc = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
LamB = sub(value get "/home/claude/agent_exp/out/an_p0.txt", K);
KU = sub(value get "/home/claude/agent_exp/keru_0.txt", K);
lam = (value ls) + 0_K;
D = setupLam(lam); D#"Bcols" = Bc;
outFile = "/home/claude/agent_exp/out/mlin_p" | toString p | "_lam" | replace("/", "o", ls) | ".txt";
done = if fileExists outFile then apply(select(lines get outFile, l -> #l > 0), l -> value first separate(" => ", l)) else {};
obsOf = w -> (r := analyze(D, D#"tau" + vpoly w, false);
    if not r#"order4solvable" then return null;
    {zeroQ(LamB*(r#"dc4"|r#"dc5N")), flatten entries(LamB * r#"c5")});
for i from -1 to numcols KU do (
    if member(i, done) then continue;
    w := if i == -1 then 0*KU_{0} else if i == numcols KU then KU_{0} + KU_{5} + KU_{50} + KU_{90} else KU_{i};
    o := obsOf w;
    (openOutAppend outFile) << i << " => " << toExternalString o << endl << close);
