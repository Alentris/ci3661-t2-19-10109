% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Alejandro De Vincenzo
%  Carnet: 1910109
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o mas.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demas inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante): Profesor le da o le dio clases
% al Estudiante en alguna materia.
profesor_de(Profesor, Estudiante) :-
    dicta(Profesor, Materia), cursa(Estudiante, Materia).


% aprobado(?Estudiante, ?Materia): Estudiante cursó Materia y
% tiene nota de 50 o mas.
aprobado(Estudiante, Materia) :-
    nota(Estudiante, Materia, Nota), Nota >= 50.


% aplazado(?Estudiante): Estudiante tiene nota menor que 50 
% en alguna materia y raspó durísimo.
aplazado(Estudiante) :-
    nota(Estudiante, _, Nota), Nota < 50.


% aprobo_todas(?Estudiante, +Materias): Estudiante aprobó todas las
% materias en la lista Materias.
aprobo_todas(_, []).
aprobo_todas(Estudiante, [Materia | Las_Otras_Materias]) :-
    aprobado(Estudiante, Materia),
    aprobo_todas(Estudiante, Las_Otras_Materias).


% puede_inscribir(?Estudiante, ?Materia): Estudiante cumple con
% los requisitos directos de Materia para poderla inscribir.
puede_inscribir(Estudiante, Materia) :-
    requisitos(Materia, Requisitos),
    aprobo_todas(Estudiante, Requisitos).


% companeros(?E1, ?E2): E1 y E2 son estudiantes distintos que cursan o
% cursaron al menos una materia en común.
companeros(E1, E2) :-
    cursa(E1, Materia),
    cursa(E2, Materia),
    % Carambinha, este ejercicio es difícil solo por tener que hacer esta extra.
    son_distintos(E1, E2).

% son_distintos(?X, ?Y): X e Y son estudiantes distintos.
son_distintos(X, Y) :-
    seleccionar(X, [madoka, homura, sayaka, kyoko, mami], Xs),
    member(Y, Xs).

% seleccionar(?X, +Lista, ?Xs): X pertenece a Lista y Xs es
% la lista que queda al eliminar la aparición de X.
seleccionar(X, [X | Culito], Culito).
seleccionar(X, [Cabeza | Culito], [Cabeza | Xs]) :-
    seleccionar(X, Culito, Xs).