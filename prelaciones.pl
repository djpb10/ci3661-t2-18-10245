% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: David Pereira
%  Carnet: 18-10245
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

% prelacion_total(?A, ?B)
% La materia A prela directa (caso base) 
% o indirectamente a la materia B (recursión).

prelacion_total(A, B) :-
    prela(A, B).
prelacion_total(A, B) :-
    prela(A, Z),
    prelacion_total(Z, B).

% cadena(?A, ?B, ?Camino)
% Camino es una lista de materias que empieza en A, 
% termina en B, y en la que cada materia prela 
% directamente a la siguiente.

cadena(A, B, [A, B]) :-
    prela(A, B).
cadena(A, B, [A | Resto]) :-
    prela(A, Z),
    cadena(Z, B, Resto).

% no_miembro(+X, +Lista)
% El átomo X no aparece como ningún elemento de la lista Lista.
no_miembro(_, []).
no_miembro(X, [Cabeza | Cola]) :-
    X \== Cabeza,
    no_miembro(X, Cola).

% cadena_segura(+A, ?B, ?Camino)
% Camino es una lista de materias sin repetidos que empieza en A, termina en B,
% y en la que cada materia prela directamente a la siguiente.
cadena_segura(A, B, Camino) :-
    cadena_segura_aux(A, B, [A], Camino).

% cadena_segura_aux(+Actual, ?B, +Visitados, ?Camino)
% Camino es una continuación válida desde Actual hasta B sin repetir materias
% ya presentes en Visitados.
cadena_segura_aux(Actual, B, Visitados, [Actual, B]) :-
    prela(Actual, B),
    no_miembro(B, Visitados).
cadena_segura_aux(Actual, B, Visitados, [Actual | Resto]) :-
    prela(Actual, Z),
    no_miembro(Z, Visitados),
    cadena_segura_aux(Z, B, [Z | Visitados], Resto).
