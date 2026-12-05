% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Alejandro De Vincenzo
%  Carnet: 1910109
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida): C es la codificación por longitud de corridas
% de la lista, reemplazando cada secuencia consecutiva de elementos iguales
% por X-Cantidad.
comprimir([], []).
comprimir([X | Xs], C) :-
    comprimirAux(Xs, X, 1, C).

% comprimirAux(+Resto, +Actual, +Cont, ?C): recorre Resto acumulando en Cont 
% cuántas veces consecutivas apareció Actual.
comprimirAux([], Actual, Cont, [Actual-Cont]).
comprimirAux([Y | Ys], Actual, Cont, C) :-
    Y == Actual,
    Cont1 is Cont + 1,
    comprimirAux(Ys, Actual, Cont1, C).
comprimirAux([Y | Ys], Actual, Cont, [Actual-Cont | C]) :-
    Y \== Actual,
    comprimirAux(Ys, Y, 1, C).


% expandir(+Comprimida, ?Lista): L es la lista descomprimida que resulta de repetir
% cada elemento X tantas veces como indique su cantidad en los pares
% Elemento-Cantidad de C. Falla si alguna cantidad no es positiva.
expandir([], []).
expandir([X-1 | Resto], [X | L]) :-
    expandir(Resto, L).
expandir([X-N | Resto], [X | L]) :-
    N > 1,
    N1 is N - 1,
    expandir([X-N1 | Resto], L).