%Tema 1


%Factorial
%5!=5*4*3*2*1=120
fac(0,1):-!.
fac(1,1):-!.
fac(N,R):-N>1,N1 is N-1,fac(N1,R1),R is R1*N.


%Algoritmo de Euclides
%maximo comun divisor
mcd(N,0,R):-R is N,!.
mcd(A,B,R):-A<B,mcd(B,A,R).
mcd(A,B,R):-A>=B,A1 is A mod B,mcd(B,A1,R).


%Suma de numeros enteros hasta N
sumaN(0,0):-!.
sumaN(N,R):-N>0,N1 is N-1,sumaN(N1,R1),R is R1+N.


%Seudocodigo
%procedure suma(n)
%if(n=0)
%return (0)
%if(n>0)
%return (n+suma(n-1))
%end suma


%Algoritmo para obtener el numero de la secuencia de Fibonacci
%Introduces el indice y te da el numero
fib(0,0).
fib(1,1).
fib(N,R):-N>1,N1 is N-1,N2 is N-2,fib(N1,R1),fib(N2,R2),R is R1+R2.


%listas
listaA([1,2,3,4]).
listaB([1,2,3,4,5,6,7,8,9,10]).

%Algoritmo para concatenar 2 listas
conc([],L,L).
conc(L,[],L).
conc([X|L1],L2,[X|L3]):-conc(L1,L2,L3).


%Algoritmo para convertir de numero a letra

means(0,zero).
means(1,one).
means(2,two).
means(3,three).
letra([],[]).
letra([A|L],[R|P]):-means(A,R),letra(L,P).


%Algoritmo para saber si una lista es impar
impar([_]).
impar([_,_|L]):-impar(L).

%Algoritmo para saber si una lista es par
parL([_,_]).
par([_,_|L]):-par(L).

%Algoritmo para multiplicar # de indice par de una lista
multPar([_,X|[]],X).
multPar([_,X|L],R):-multPar(L,R1),R is X*R1.


%Algoritmo para quitar primer y ultimo elemento
borrarPrimer(L,R):-append([_],R,L).
borrarUltimo(L,R):-append(R,[_],L).


%Algoritmo para girar la lista
revertir([],[]).
revertir([X|L],R):-revertir(L,R1),conc(R1,[X],R).

%Algoritmos para sumar elementos de indice impar y par
sumImp([],0).
sumImp([X,_|L],R):-sumImp(L,R1),R is X+R1.
sumPar([],0).
sumPar([_,X|L],R):-sumPar(L,R1),R is X+R1.


%Algoritmo para contar elementos de lista
contarL([],0).
contarL([_|C],R):-contarL(C,R1),R is R1+1.

%Algoritmo para buscar mayor
buscarMayor([X],X).
buscarMayor([X|Y],R):-buscarMayor(Y,R1),(X>R1->R=X;R=R1).

%Algoritmo para suma de todos los elementos de una lista
sumaTodoL([],0).
sumaTodoL([X|Y],R):-sumaTodoL(Y,R1),R is R1+X.



