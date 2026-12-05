% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Alejandro De Vincenzo
%  Carnet: 1910109
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B): La materia A es requisito previo directo
% o indirecto de la materia B.
prelacion_total(A, B) :- prela(A, B).
prelacion_total(A, B) :-
    prela(A, C), prelacion_total(C, B).


% cadena(?A, ?B, ?Camino): secuencia ordenada de materias que
% comienza en A, termina en B y en la que cada materia prela
% directamente a la siguiente.
cadena(A, B, [A, B]) :- prela(A,B).
cadena(A, B, [A | Subcamino]) :-
    prela(A, C), cadena(C, B, Subcamino).


% no_miembro(+X, +Lista): verificar si X no pertenece a la lista.
no_miembro(_, []).
no_miembro(X, [Cabeza | Culo]) :-
    X \== Cabeza,
    no_miembro(X, Culo).

% cadena_segura(+A, ?B, ?Camino): es una secuencia ordenada de materias sin
% nodos repetidos que comienza en A, termina en B y en la que cada materia
% prela directamente a la siguiente.
cadena_segura(A, B, Camino) :-
    cadena_seguraAux(A, B, [A], Camino).

cadena_seguraAux(A, B, Visitados, [A, B]) :-
    prela(A, B), no_miembro(B, Visitados).
cadena_seguraAux(A, B, Visitados, [A | Subcamino]) :-
    prela(A, C),
    no_miembro(C, Visitados),
    cadena_seguraAux(C, B, [C | Visitados], Subcamino).