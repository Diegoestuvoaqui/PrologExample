count([],0).
count([_|L],R):-count(L,R1),R is R1+1.
impar(L):-count(L,R),X is R mod 2,X==1.


