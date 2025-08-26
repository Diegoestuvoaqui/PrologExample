cont([],0).
cont([_|L],R):-cont(L,R1),R is R1+1.