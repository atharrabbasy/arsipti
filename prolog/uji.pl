:- consult('knowledge_base.pl').

cetak(Label, Goal) :-
    (   call(Goal)
    ->  format("~w -> true~n", [Label])
    ;   format("~w -> false~n", [Label])
    ).

main :-
    cetak('Q1 saran_dokumen(m002, d01)', saran_dokumen(m002, d01)),
    cetak('Q2 saran_dokumen(m002, d06)', saran_dokumen(m002, d06)),
    findall(MK, tanpa_arsip(MK), L3),
    format("Q3 tanpa_arsip(MK) -> ~w~n", [L3]),
    findall(D, saran_dokumen(m001, D), L4),
    format("Q4 saran_dokumen(m001, D) -> ~w~n", [L4]),
    findall(D2, saran_dokumen(m002, D2), L4b),
    format("   saran_dokumen(m002, D) -> ~w~n", [L4b]),
    findall(P, harus_dikuasai(pemrograman_lanjut, P), L5),
    format("Q5 harus_dikuasai(pemrograman_lanjut, P) -> ~w~n", [L5]).