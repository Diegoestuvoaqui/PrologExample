conc(L,[],L).
conc([],L,L).
conc([X|L1],L2,[X|L3]):-conc(L1,L2,L3).
borrar([],A).
borrar(L,R):-conc([_],R1,L),conc(R,[_],R1).




