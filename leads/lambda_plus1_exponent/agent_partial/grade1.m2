p = 0;
load "/home/claude/agent_exp/engine.m2";
KU = sub(value get "/home/claude/agent_exp/keru_0.txt", K);
dg = apply(mons, m -> degree(x_6, m) + degree(x_7, m));
for g in {1,2} do (
  oth := positions(dg, a -> a != g);
  B := KU * fmKernel(KU^oth);
  -- reduce to sparse basis: rref of transpose
  (R, piv) := fmRref transpose B;
  print("grade", g);
  for i from 0 to numrows R - 1 do print(i, #terms vpoly transpose R^{i}, vpoly transpose R^{i}));
