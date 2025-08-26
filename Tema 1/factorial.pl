fac(1,1):-!.
fac(N,R):-N>1,N1 is N-1,fac(N1,R1), R is R1*N.
