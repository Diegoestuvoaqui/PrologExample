letra([],[]).
means(0,zero).
means(1,one).
means(2,two).
means(3,three).
letra([A|L],[R|P]):-means(A,R),letra(L,P).



