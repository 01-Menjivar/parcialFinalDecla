#lang racket

;; Clasificador Simple de Temperaturas en Racket
;; Descripción: Programa para clasificar temperaturas en niveles según escala

;; ========================================
;; DEFINICIÓN DE RANGOS DE TEMPERATURA
;; ========================================

;; Rangos en Celsius
(define CELSIUS-MINIMA-MAX 15)      ; Hasta 15°C es mínima
(define CELSIUS-AMBIENTE-MAX 25)    ; 15-25°C es ambiente
                                    ; Mayor a 25°C es alta

;; Rangos en Fahrenheit
(define FAHRENHEIT-MINIMA-MAX 59)   ; Hasta 59°F es mínima
(define FAHRENHEIT-AMBIENTE-MAX 77) ; 59-77°F es ambiente
                                    ; Mayor a 77°F es alta

;; ========================================
;; FUNCIONES DE CLASIFICACIÓN
;; ========================================

;; Clasifica temperatura en Celsius
(define (clasificar-celsius temp)
  (cond
    [(<= temp CELSIUS-MINIMA-MAX) 'minima]
    [(<= temp CELSIUS-AMBIENTE-MAX) 'ambiente]
    [else 'alta]))

;; Clasifica temperatura en Fahrenheit
(define (clasificar-fahrenheit temp)
  (cond
    [(<= temp FAHRENHEIT-MINIMA-MAX) 'minima]
    [(<= temp FAHRENHEIT-AMBIENTE-MAX) 'ambiente]
    [else 'alta]))

;; Clasificador principal
(define (clasificar-temperatura temp escala)
  (cond
    [(member escala '(c celsius)) (clasificar-celsius temp)]
    [(member escala '(f fahrenheit)) (clasificar-fahrenheit temp)]
    [else (error "Escala no válida. Use 'c', 'celsius', 'f' o 'fahrenheit'")]))

;; ========================================
;; PROGRAMA PRINCIPAL
;; ========================================

(define (main)
  (displayln "╔════════════════════════════════════════╗")
  (displayln "║  CLASIFICADOR DE TEMPERATURAS         ║")
  (displayln "╚════════════════════════════════════════╝")
  (displayln "")
  (displayln "Rangos de clasificación:")
  (displayln "  • Mínima:    hasta 15°C (59°F)")
  (displayln "  • Ambiente:  15-25°C (59-77°F)")
  (displayln "  • Alta:      más de 25°C (77°F)")
  (displayln "")
  (clasificar-loop))

;; Bucle de clasificación
(define (clasificar-loop)
  (display "\nIngrese la temperatura (o 'salir' para terminar): ")
  (flush-output)
  (let ([entrada (read-line)])
    (cond
      [(equal? entrada "salir") 
       (displayln "\n¡Hasta luego!")]
      [else
       (let ([temp (string->number entrada)])
         (if (not temp)
             (begin
               (displayln "Error: Debe ingresar un número válido")
               (clasificar-loop))
             (begin
               (display "Ingrese la escala (c/f): ")
               (flush-output)
               (let* ([escala-str (read-line)]
                      [escala (string->symbol (string-downcase (string-trim escala-str)))])
                 (if (member escala '(c celsius f fahrenheit))
                     (let ([resultado (clasificar-temperatura temp escala)])
                       (printf "\nResultado: Temperatura ~a (~a)\n" 
                               (string-upcase (symbol->string resultado))
                               (if (member escala '(c celsius)) "Celsius" "Fahrenheit"))
                       (clasificar-loop))
                     (begin
                       (displayln "Error: Escala no válida. Use 'c' o 'f'")
                       (clasificar-loop)))))))])))

;; Ejecutar programa
(main)