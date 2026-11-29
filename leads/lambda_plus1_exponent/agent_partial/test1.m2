p = 268435399;
load "/home/claude/agent_exp/engine.m2";
D = setupLam(2_K);
D#"Bcols" = chooseB(D#"L"); print D#"Bcols";
T1 = D#"tau" + kap;
time r = analyze(D, T1, true);
scan({"order2OnKernel","y2zero","y3zero","rankM","order4solvable","y4zero","rankV"}, k -> print(k, r#k));
print(r#"value");
