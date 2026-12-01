% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: David Pereira
%  Carnet: 18-10245
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)
% Comprimida es la lista de pares Elemento-Cantidad obtenida al agrupar
% corridas de elementos consecutivos idénticos en Lista.
comprimir([], []).
comprimir([X | Xs], [X-N | Cs]) :-
    contar_corrida(X, Xs, 1, N, Resto),
    comprimir(Resto, Cs).

% contar_corrida(+Elem, +Lista, +Acum, -Total, -Resto)
% Total es Acum más la cantidad de elementos consecutivos al inicio de Lista
% idénticos a Elem, y Resto es el sufijo de Lista a partir del primer elemento
% distinto (o [] si todos son idénticos a Elem).
contar_corrida(_, [], Ac, Ac, []).
contar_corrida(X, [Y | Ys], Ac, N, Resto) :-
    Y == X,
    Ac1 is Ac + 1,
    contar_corrida(X, Ys, Ac1, N, Resto).
contar_corrida(X, [Y | Ys], Ac, Ac, [Y | Ys]) :-
    Y \== X.

% expandir(+Comprimida, ?Lista)
% Lista es la secuencia obtenida al repetir cada elemento Elem según su
% Cantidad positiva en cada par Elem-Cantidad de Comprimida.
expandir([], []).
expandir([Elem-Cant | Resto], Expandida) :-
    Cant > 0,
    repetir(Elem, Cant, Prefijo),
    expandir(Resto, Sufijo),
    append(Prefijo, Sufijo, Expandida).

% repetir(+Elem, +Cant, -ListaRep)
% ListaRep es una lista con exactamente Cant copias de Elem cuando Cant >= 0.
repetir(_, 0, []).
repetir(Elem, Cant, [Elem | Resto]) :-
    Cant > 0,
    Cant1 is Cant - 1,
    repetir(Elem, Cant1, Resto).
