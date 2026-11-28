needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
S = fermatRing(3, 6, 31981); z = fermatRoot S;
rd = f -> apply(select(lines get f, l -> #l > 0 and l#0 != "#"), l -> value replace("x_", "S_", replace("z", "(fermatRoot S)", l)));
a = rd "/home/claude/work/mx/arc25_exact.txt"; b = rd "/home/claude/work/mx/arc22p.txt";
<< "terms: exact " << #a << " ; mod p " << #b << endl;
<< "agree on T_1..T_22: " << toString apply(22, i -> a#i == b#i) << endl;
exit 0
