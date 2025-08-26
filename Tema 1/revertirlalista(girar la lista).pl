conc(L,[],L).
conc([],L,L).
conc([X|L1],L2,[X|L3]):-conc(L1,L2,L3).
revertir([],[]).
revertir([X|L],R):-revertir(L,R1),conc(R1,[X],R).
