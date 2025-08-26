count([],0).
count([_|L],R):-count(L,R1),R is R1+1.
par(L):-count(L,R),X is R mod 2,X==0.
