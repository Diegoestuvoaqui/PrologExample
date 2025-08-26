%swipl

%Concatenar
conc(L,[],L).
conc([],L,L).
conc([X|L1],L2,[X|L3]):-conc(L1,L2,L3).

%Preorden
listaPre(nil,[]).
listaPre(t(SI,R,SD),LS):-listaPre(SI,LI),listaPre(SD,LD),conc([R|LI],LD,LS),!.

%Posorden
listaPos(nil,[]).
listaPos(t(SI,R,SD),LS):-listaPos(SI,LI),listaPos(SD,LD),conc(LI,LD,L1),conc(L1,[R],LS),!.

%Entreorden
listaEnt(nil,[]).
listaEnt(t(SI,R,SD),LS):-listaEnt(SI,LI),listaEnt(SD,LD),conc(LI,[R|LD],LS),!.


%Preorden hojas
listaPreH(nil,[]).
listaPreH(t(nil,R,nil),[R]).
listaPreH(t(SI,R,SD),LS):-listaPreH(SI,LI),listaPreH(SD,LD),conc(LI,LD,LS),!.


%Entreorden hojas
listaEntH(nil,[]).
listaEntH(t(nil,R,nil),[R]).
listaEntH(t(SI,R,SD),LS):-listaEntH(SI,LI),listaEntH(SD,LD),conc(LI,LD,LS),!.

%Entreorden nodos interiores
%3 casos base para que se cumpla la condicion de que sean nodos interiores
listaEntN(nil,[]).
listaEntN(t(t(nil,H1,nil),R,t(nil,H2,nil)),[R]).
listaEntN(t(t(nil,H1,nil),R,nil),[R]).
listaEntN(t(nil,R,t(nil,H2,nil)),[R]).
listaEntN(t(SI,R,SD),LS):-listaEntN(SI,LI),listaEntN(SD,LD),conc(LI,LD,LS),!.

%Posorden nodos interiores
%3 casos base para que se cumpla la condicion de que sean nodos interiores
listaPosN(nil,[]).
listaPosN(t(t(nil,H1,nil),R,t(nil,H2,nil)),[R]).
listaPosN(t(t(nil,H1,nil),R,nil),[R]).
listaPosN(t(nil,R,t(nil,H2,nil)),[R]).
listaPosN(t(SI,R,SD),LS):-listaPosN(SI,LI),listaPosN(SD,LD),conc(LI,LD,LS),!.

%Preorden nodos interiores
%3 casos base para que se cumpla la condicion de que sean nodos interiores
listaPreN(nil,[]).
listaPreN(t(t(nil,H1,nil),R,t(nil,H2,nil)),[R]).
listaPreN(t(t(nil,H1,nil),R,nil),[R]).
listaPreN(t(nil,R,t(nil,H2,nil)),[R]).
listaPreN(t(SI,R,SD),LS):-listaPreN(SI,LI),listaPreN(SD,LD),conc(LI,LD,LS),!.

%Posorden ASCII
codigo(a,1).
codigo(b,2).
codigo(c,3).
codigo(d,4).
codigo(e,5).
codigo(f,6).
listaPosAS(nil,[]).
listaPosAS(t(SI,R,SD),LS):-codigo(R,LETRA),listaPosAS(SI,LI),listaPosAS(SD,LD),conc(LI,LD,L1),conc(L1,[LETRA],LS),!.



%Arbol de ejemplo
%arbol(B),etc...
arbol2(t(t(t(nil, d, nil), b, t(nil, e, nil)), a, t(nil, c, t(nil, f, nil)))).

% Definir un Ã¡rbol binario completo de altura 6
% Definición del árbol
arbol1(t(t(t(nil, hoja1, nil), nodo2, t(nil, hoja2, nil)), nodo1, t(t(nil, hoja3, nil), nodo3, t(nil, hoja4, nil)))).


%imprimir 
preordenImp(nil,X).
preordenImp(t(SI,R,SD),X):-write(R),preordenImp(SI,X),preordenImp(SD,X).

%buscar altura
max(A,B,A):-A>=B,!,max(A,B,B).

altura(nil,-1).
altura(t(SI,R,SD),A):-altura(SI,AI),altura(SD,AD),max(AI,AD,Max),A is Max+1.





