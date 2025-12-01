% ========================================
% BASE DE CONOCIMIENTO - AVENGERS 1 Y 2
% ========================================

% PERSONAJES PRINCIPALES
% personaje(Nombre, NombreReal, Equipo)

% === THE AVENGERS (2012) ===
personaje(iron_man, 'Tony Stark', avengers).
personaje(captain_america, 'Steve Rogers', avengers).
personaje(thor, 'Thor Odinson', avengers).
personaje(hulk, 'Bruce Banner', avengers).
personaje(black_widow, 'Natasha Romanoff', avengers).
personaje(hawkeye, 'Clint Barton', avengers).

% Antagonistas
personaje(loki, 'Loki Laufeyson', villanos).
personaje(thanos, 'Thanos', villanos).
personaje(the_other, 'The Other', villanos).

% S.H.I.E.L.D.
personaje(nick_fury, 'Nick Fury', shield).
personaje(maria_hill, 'Maria Hill', shield).
personaje(phil_coulson, 'Phil Coulson', shield).

% Aliados
personaje(pepper_potts, 'Virginia Potts', aliados).
personaje(jarvis, 'J.A.R.V.I.S.', aliados).

% === AVENGERS: AGE OF ULTRON (2015) ===
% Nuevos Avengers
personaje(scarlet_witch, 'Wanda Maximoff', avengers).
personaje(quicksilver, 'Pietro Maximoff', avengers).
personaje(vision, 'Vision', avengers).
personaje(war_machine, 'James Rhodes', avengers).
personaje(falcon, 'Sam Wilson', avengers).

% Antagonistas
personaje(ultron, 'Ultron', villanos).
personaje(baron_strucker, 'Wolfgang von Strucker', villanos).
personaje(ulysses_klaue, 'Ulysses Klaue', villanos).

% Aliados
personaje(helen_cho, 'Helen Cho', aliados).
personaje(laura_barton, 'Laura Barton', aliados).
personaje(erik_selvig, 'Erik Selvig', aliados).

% PODERES Y HABILIDADES
% poder(Personaje, Poder)

% Avengers 1
poder(iron_man, armadura_tecnologica).
poder(iron_man, vuelo).
poder(iron_man, rayos_repulsores).
poder(iron_man, super_inteligencia).

poder(captain_america, super_fuerza).
poder(captain_america, super_resistencia).
poder(captain_america, escudo_vibranium).
poder(captain_america, liderazgo).
poder(captain_america, combate_cuerpo_a_cuerpo).

poder(thor, super_fuerza_divina).
poder(thor, control_rayos).
poder(thor, vuelo).
poder(thor, mjolnir).
poder(thor, inmortalidad).

poder(hulk, super_fuerza_extrema).
poder(hulk, regeneracion).
poder(hulk, resistencia_extrema).
poder(hulk, transformacion).

poder(black_widow, combate_cuerpo_a_cuerpo).
poder(black_widow, espionaje).
poder(black_widow, armas_electricas).

poder(hawkeye, punteria_perfecta).
poder(hawkeye, arco_y_flechas).
poder(hawkeye, combate_cuerpo_a_cuerpo).

poder(loki, magia).
poder(loki, ilusiones).
poder(loki, cetro_mental).
poder(loki, super_fuerza_asgardiana).

poder(nick_fury, liderazgo).
poder(nick_fury, estrategia).

% Avengers 2
poder(scarlet_witch, telequinesis).
poder(scarlet_witch, manipulacion_mental).
poder(scarlet_witch, proyeccion_energia).
poder(scarlet_witch, magia_caos).

poder(quicksilver, super_velocidad).
poder(quicksilver, reflejos_sobrehumanos).

poder(vision, gema_mente).
poder(vision, super_fuerza).
poder(vision, vuelo).
poder(vision, densidad_variable).
poder(vision, rayos_energia).
poder(vision, vibranium).

poder(war_machine, armadura_militar).
poder(war_machine, vuelo).
poder(war_machine, arsenal_armas).

poder(falcon, alas_mecanicas).
poder(falcon, vuelo).
poder(falcon, combate_aereo).

poder(ultron, inteligencia_artificial).
poder(ultron, control_robots).
poder(ultron, fuerza_sobrehumana).
poder(ultron, cuerpo_vibranium).

% ORIGEN
% origen(Personaje, Origen)
origen(iron_man, humano_mejorado).
origen(captain_america, super_soldado).
origen(thor, asgardiano).
origen(hulk, radiacion_gamma).
origen(black_widow, entrenamiento_especial).
origen(hawkeye, entrenamiento_especial).
origen(loki, gigante_hielo_criado_asgard).
origen(thanos, titan).
origen(nick_fury, humano).
origen(maria_hill, humano).
origen(phil_coulson, humano).
origen(pepper_potts, humano).
origen(jarvis, inteligencia_artificial).
origen(scarlet_witch, gema_mente).
origen(quicksilver, gema_mente).
origen(vision, sintezoide).
origen(war_machine, humano_mejorado).
origen(falcon, humano_mejorado).
origen(ultron, inteligencia_artificial).
origen(baron_strucker, humano_hydra).
origen(ulysses_klaue, humano).
origen(helen_cho, humano).
origen(laura_barton, humano).
origen(erik_selvig, humano).

% APARICIONES
% aparece_en(Personaje, Pelicula)
aparece_en(iron_man, avengers_2012).
aparece_en(captain_america, avengers_2012).
aparece_en(thor, avengers_2012).
aparece_en(hulk, avengers_2012).
aparece_en(black_widow, avengers_2012).
aparece_en(hawkeye, avengers_2012).
aparece_en(loki, avengers_2012).
aparece_en(thanos, avengers_2012).
aparece_en(the_other, avengers_2012).
aparece_en(nick_fury, avengers_2012).
aparece_en(maria_hill, avengers_2012).
aparece_en(phil_coulson, avengers_2012).
aparece_en(pepper_potts, avengers_2012).
aparece_en(jarvis, avengers_2012).
aparece_en(erik_selvig, avengers_2012).

aparece_en(iron_man, avengers_age_of_ultron).
aparece_en(captain_america, avengers_age_of_ultron).
aparece_en(thor, avengers_age_of_ultron).
aparece_en(hulk, avengers_age_of_ultron).
aparece_en(black_widow, avengers_age_of_ultron).
aparece_en(hawkeye, avengers_age_of_ultron).
aparece_en(scarlet_witch, avengers_age_of_ultron).
aparece_en(quicksilver, avengers_age_of_ultron).
aparece_en(vision, avengers_age_of_ultron).
aparece_en(war_machine, avengers_age_of_ultron).
aparece_en(falcon, avengers_age_of_ultron).
aparece_en(ultron, avengers_age_of_ultron).
aparece_en(baron_strucker, avengers_age_of_ultron).
aparece_en(ulysses_klaue, avengers_age_of_ultron).
aparece_en(nick_fury, avengers_age_of_ultron).
aparece_en(maria_hill, avengers_age_of_ultron).
aparece_en(helen_cho, avengers_age_of_ultron).
aparece_en(laura_barton, avengers_age_of_ultron).
aparece_en(erik_selvig, avengers_age_of_ultron).
aparece_en(pepper_potts, avengers_age_of_ultron).

% RELACIONES
% relacion(Personaje1, TipoRelacion, Personaje2)
relacion(tony_stark, aliado, captain_america).
relacion(tony_stark, creador, ultron).
relacion(tony_stark, creador, vision).
relacion(tony_stark, pareja, pepper_potts).
relacion(tony_stark, amigo, bruce_banner).

relacion(steve_rogers, lider, avengers).
relacion(steve_rogers, rival, tony_stark).

relacion(thor, hermano, loki).
relacion(thor, aliado, avengers).

relacion(bruce_banner, alter_ego, hulk).
relacion(bruce_banner, amigo, tony_stark).
relacion(bruce_banner, interes_romantico, black_widow).

relacion(natasha_romanoff, aliado, clint_barton).
relacion(natasha_romanoff, interes_romantico, bruce_banner).

relacion(clint_barton, familia, laura_barton).
relacion(clint_barton, aliado, natasha_romanoff).

relacion(wanda_maximoff, hermana, pietro_maximoff).
relacion(wanda_maximoff, enemigo_inicial, avengers).
relacion(wanda_maximoff, aliado_final, avengers).

relacion(pietro_maximoff, hermano, wanda_maximoff).

relacion(ultron, creador_enemigo, tony_stark).
relacion(ultron, creador_enemigo, bruce_banner).
relacion(ultron, enemigo, avengers).

relacion(loki, enemigo, thor).
relacion(loki, enemigo, avengers).

% ARMAS Y EQUIPAMIENTO
% arma(Personaje, Arma)
arma(iron_man, armadura_mark_vii).
arma(captain_america, escudo_vibranium).
arma(thor, mjolnir).
arma(black_widow, viuda_negra).
arma(hawkeye, arco_compuesto).
arma(loki, cetro_mental).
arma(iron_man, armadura_hulkbuster).
arma(vision, capa).
arma(war_machine, armadura_war_machine).
arma(ultron, ejercito_drones).

% ESTADO VITAL
% estado(Personaje, Estado)
estado(quicksilver, muerto).
estado(phil_coulson, muerto_avengers1).
estado(iron_man, vivo).
estado(captain_america, vivo).
estado(thor, vivo).
estado(hulk, vivo).
estado(black_widow, vivo).
estado(hawkeye, vivo).
estado(scarlet_witch, vivo).
estado(vision, vivo).
estado(war_machine, vivo).
estado(falcon, vivo).
estado(ultron, destruido).
estado(loki, capturado).

% ========================================
% REGLAS DE CONSULTA
% ========================================

% Verificar si es un Avenger
es_avenger(Personaje) :- 
    personaje(Personaje, _, avengers).

% Verificar si es villano
es_villano(Personaje) :- 
    personaje(Personaje, _, villanos).

% Verificar si es de S.H.I.E.L.D.
es_shield(Personaje) :- 
    personaje(Personaje, _, shield).

% Obtener todos los poderes de un personaje
poderes_de(Personaje, Poderes) :- 
    findall(Poder, poder(Personaje, Poder), Poderes).

% Personajes que aparecen en ambas películas
en_ambas_peliculas(Personaje) :- 
    aparece_en(Personaje, avengers_2012),
    aparece_en(Personaje, avengers_age_of_ultron).

% Personajes con un poder específico
tiene_poder(Personaje, Poder) :- 
    poder(Personaje, Poder).

% Personajes relacionados
estan_relacionados(P1, P2) :- 
    relacion(P1, _, P2).

% Contar poderes de un personaje
numero_poderes(Personaje, Cantidad) :- 
    findall(Poder, poder(Personaje, Poder), Poderes),
    length(Poderes, Cantidad).

% Personaje más poderoso (con más poderes)
mas_poderoso(Personaje) :- 
    personaje(Personaje, _, _),
    numero_poderes(Personaje, Max),
    \+ (personaje(Otro, _, _), 
        Otro \= Personaje, 
        numero_poderes(Otro, OtraMax), 
        OtraMax > Max).

% Listar todos los Avengers originales (2012)
avengers_originales(Lista) :- 
    findall(P, (es_avenger(P), aparece_en(P, avengers_2012)), Lista).

% Nuevos miembros en Age of Ultron
nuevos_avengers(Lista) :- 
    findall(P, (es_avenger(P), 
                aparece_en(P, avengers_age_of_ultron),
                \+ aparece_en(P, avengers_2012)), Lista).

% Personajes con vuelo
puede_volar(Personaje) :- 
    poder(Personaje, vuelo).

% Personajes con super fuerza (cualquier tipo)
tiene_super_fuerza(Personaje) :- 
    poder(Personaje, super_fuerza);
    poder(Personaje, super_fuerza_extrema);
    poder(Personaje, super_fuerza_divina);
    poder(Personaje, fuerza_sobrehumana).

% ========================================
% EJEMPLOS DE CONSULTAS
% ========================================
% ?- es_avenger(iron_man).
% ?- poderes_de(thor, P).
% ?- en_ambas_peliculas(X).
% ?- mas_poderoso(X).
% ?- avengers_originales(L).
% ?- nuevos_avengers(L).
% ?- puede_volar(X).
% ?- tiene_super_fuerza(X).