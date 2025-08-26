sumImp([],0).
sumImp([X,_|L],R):-sumImp(L,R1),R is X+R1.







