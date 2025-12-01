% Calculadora en Prolog con manejo de excepciones
% Autor: Asistente Claude
% Descripción: Calculadora interactiva por consola con validación completa

:- initialization(main).

% Predicado principal
main :-
    writeln('==========================================='),
    writeln('     CALCULADORA EN PROLOG'),
    writeln('==========================================='),
    writeln('Operaciones disponibles: +, -, *, /, ^, mod'),
    writeln('Escribe "salir" para terminar'),
    writeln('==========================================='),
    calculadora.

% Bucle principal de la calculadora
calculadora :-
    nl,
    write('Ingrese el primer número: '),
    flush_output,
    catch(
        (read(Num1), procesar_primer_numero(Num1)),
        Error,
        (manejar_error(Error), calculadora)
    ).

% Procesar el primer número
procesar_primer_numero(salir) :- 
    writeln('Saliendo de la calculadora...'),
    halt.

procesar_primer_numero(Num1) :-
    validar_numero(Num1),
    write('Ingrese la operación (+, -, *, /, ^, mod): '),
    flush_output,
    catch(
        (read(Op), procesar_operacion(Num1, Op)),
        Error,
        (manejar_error(Error), calculadora)
    ).

% Procesar la operación
procesar_operacion(_, salir) :- 
    writeln('Saliendo de la calculadora...'),
    halt.

procesar_operacion(Num1, Op) :-
    validar_operacion(Op),
    write('Ingrese el segundo número: '),
    flush_output,
    catch(
        (read(Num2), procesar_segundo_numero(Num1, Op, Num2)),
        Error,
        (manejar_error(Error), calculadora)
    ).

% Procesar el segundo número y calcular
procesar_segundo_numero(_, _, salir) :- 
    writeln('Saliendo de la calculadora...'),
    halt.

procesar_segundo_numero(Num1, Op, Num2) :-
    validar_numero(Num2),
    catch(
        (calcular(Num1, Op, Num2, Resultado),
         format('~nResultado: ~w ~w ~w = ~w~n', [Num1, Op, Num2, Resultado])),
        Error,
        manejar_error(Error)
    ),
    calculadora.

% Validación de números
validar_numero(N) :-
    number(N), !.

validar_numero(N) :-
    atom(N),
    atom_number(N, _), !.

validar_numero(N) :-
    throw(error(type_error(numero, N), 'El valor ingresado no es un número válido')).

% Validación de operaciones
validar_operacion(+) :- !.
validar_operacion(-) :- !.
validar_operacion(*) :- !.
validar_operacion(/) :- !.
validar_operacion(^) :- !.
validar_operacion(mod) :- !.
validar_operacion(Op) :-
    throw(error(domain_error(operacion, Op), 'Operación no válida')).

% Operaciones matemáticas
calcular(Num1, +, Num2, Resultado) :-
    Resultado is Num1 + Num2.

calcular(Num1, -, Num2, Resultado) :-
    Resultado is Num1 - Num2.

calcular(Num1, *, Num2, Resultado) :-
    Resultado is Num1 * Num2.

calcular(Num1, /, Num2, Resultado) :-
    Num2 =\= 0,
    Resultado is Num1 / Num2.

calcular(_, /, 0, _) :-
    throw(error(arithmetic_error(division_por_cero), 'No se puede dividir por cero')).

calcular(Num1, ^, Num2, Resultado) :-
    catch(
        Resultado is Num1 ** Num2,
        _,
        throw(error(arithmetic_error(potencia_invalida), 'Error al calcular la potencia'))
    ).

calcular(Num1, mod, Num2, Resultado) :-
    Num2 =\= 0,
    integer(Num1),
    integer(Num2),
    Resultado is Num1 mod Num2.

calcular(_, mod, 0, _) :-
    throw(error(arithmetic_error(modulo_por_cero), 'No se puede calcular módulo con divisor cero')).

calcular(Num1, mod, Num2, _) :-
    (\+ integer(Num1) ; \+ integer(Num2)),
    throw(error(type_error(entero, mod), 'La operación mod requiere números enteros')).

% Manejo de errores
manejar_error(error(type_error(numero, _), Msg)) :-
    format('~n[ERROR] ~w~n', [Msg]).

manejar_error(error(domain_error(operacion, Op), _)) :-
    format('~n[ERROR] La operación "~w" no es válida. Use: +, -, *, /, ^, mod~n', [Op]).

manejar_error(error(arithmetic_error(division_por_cero), Msg)) :-
    format('~n[ERROR] ~w~n', [Msg]).

manejar_error(error(arithmetic_error(modulo_por_cero), Msg)) :-
    format('~n[ERROR] ~w~n', [Msg]).

manejar_error(error(type_error(entero, mod), Msg)) :-
    format('~n[ERROR] ~w~n', [Msg]).

manejar_error(error(arithmetic_error(potencia_invalida), Msg)) :-
    format('~n[ERROR] ~w~n', [Msg]).

manejar_error(error(syntax_error(_), _)) :-
    writeln('[ERROR] Error de sintaxis. Por favor, ingrese un valor válido').

manejar_error(Error) :-
    format('~n[ERROR] Error inesperado: ~w~n', [Error]),
    writeln('Por favor, intente nuevamente').

% Predicado de ayuda
ayuda :-
    writeln('==========================================='),
    writeln('           AYUDA - CALCULADORA'),
    writeln('==========================================='),
    writeln('Operaciones disponibles:'),
    writeln('  + : Suma'),
    writeln('  - : Resta'),
    writeln('  * : Multiplicación'),
    writeln('  / : División'),
    writeln('  ^ : Potencia'),
    writeln('  mod : Módulo (resto de división)'),
    writeln(''),
    writeln('Para salir, escriba: salir'),
    writeln('===========================================').