% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: David Pereira
%  Carnet: 18-10245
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

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante)
% Profesor le da o le dio clases a Estudiante en alguna
% materia registrada en la base de conocimiento.
profesor_de(Profesor, Estudiante) :-
    % Liga Materia y Profesor a partir de un hecho dicta/2.
    dicta(Profesor, Materia),
    % Verifica que Estudiante curse o haya cursado esa misma Materia.
    cursa(Estudiante, Materia).

% aprobado(?Estudiante, ?Materia)
% Estudiante cursó Materia y obtuvo una nota numérica
% mayor o igual a 50.
aprobado(Estudiante, Materia) :-
    % Exige que exista la inscripción en cursa/2 para Estudiante y Materia.
    cursa(Estudiante, Materia),
    % Obtiene la calificación asociada a Estudiante y Materia.
    nota(Estudiante, Materia, Nota),
    % Evalúa aritméticamente que Nota sea al menos 50.
    Nota >= 50.

% aplazado(?Estudiante)
% Estudiante tiene registrada al menos una nota
% estrictamente menor que 50 en alguna materia.
aplazado(Estudiante) :-
    % Busca una nota de Estudiante en alguna materia y comprueba que sea menor a 50.
    nota(Estudiante, _Materia, Nota),
    Nota < 50.

% aprobo_todas(?Estudiante, +Materias)
% Estudiante aprobó cada una de las materias que
% pertenecen a la lista Materias.
% Caso base: la lista vacía de materias se satisface sin exigir aprobaciones.
aprobo_todas(_Estudiante, []).
% Caso recursivo: aprueba la cabeza Materia y luego el resto de la lista Cola.
aprobo_todas(Estudiante, [Materia | Cola]) :-
    % Verifica que Estudiante haya aprobado el primer elemento de la lista.
    aprobado(Estudiante, Materia),
    % Resuelve recursivamente sobre la cola restante de materias.
    aprobo_todas(Estudiante, Cola).

% puede_inscribir(?Estudiante, ?Materia)
% Materia tiene una lista de requisitos registrada y
% Estudiante aprobó todas las materias de dicha lista.
puede_inscribir(Estudiante, Materia) :-
    % Obtiene la lista de prelaciones directas registradas para Materia.
    requisitos(Materia, Requisitos),
    % Comprueba que Estudiante haya aprobado todas las materias en Requisitos.
    aprobo_todas(Estudiante, Requisitos).

% companeros(?E1, ?E2)
% E1 y E2 son estudiantes distintos que cursan o
% cursaron al menos una misma materia.
companeros(E1, E2) :-
    % Liga E1 y Materia a partir de una inscripción existente.
    cursa(E1, Materia),
    % Liga E2 a una inscripción en la misma Materia.
    cursa(E2, Materia),
    % Comprueba al final que los términos E1 y E2 no sean idénticos.
    E1 \== E2.
