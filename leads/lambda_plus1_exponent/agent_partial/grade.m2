p = 0;
load "/home/claude/agent_exp/engine.m2";
KU = value get "/home/claude/agent_exp/keru_0.txt";
KU = sub(KU, K);
dg = apply(mons, m -> degree(x_6, m) + degree(x_7, m));
for g from 0 to 2 do (
  idx := positions(dg, a -> a == g);
  oth := positions(dg, a -> a != g);
  -- kernel elements supported in degree g
  sub0 := fmKernel(KU^oth);
  print(g, #idx, "dim of ker u supported in grade", numcols sub0, "rank of projection", fmRank(KU^idx)));
-- also x8,x9-degree
dg2 = apply(mons, m -> degree(x_8, m) + degree(x_9, m));
for g from 0 to 2 do (
  oth := positions(dg2, a -> a != g); idx := positions(dg2, a -> a == g);
  print("x8x9", g, #idx, numcols fmKernel(KU^oth), fmRank(KU^idx)));
