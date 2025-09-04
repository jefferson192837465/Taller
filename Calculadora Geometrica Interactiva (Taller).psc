Algoritmo Calculadora_Geométrica_Interactiva
		Definir opcion_principal, opcion_sub, continuar Como Entero;
		Definir base, altura, radio, longitud_, ancho, area, volumen Como Real;
		continuar <- 1;
		
		Repetir
			Limpiar Pantalla
			Escribir "=============================="
			Escribir "   CALCULADORA GEOMETRICA"
			Escribir "=============================="
			Escribir "1. Calcular Área"
			Escribir "2. Calcular Volúmen"
			Escribir "3. Salir"
			Escribir "=============================="
			Escribir "Ingrese una opción: "
			Leer opcion_principal
			
			Segun opcion_principal Hacer
				1: 
					Repetir
						Limpiar Pantalla
						Escribir "---- CALCULO DE AREA ----"
						Escribir "1. Triángulo"
						Escribir "2. Rectángulo"
						Escribir "3. Círculo"
						Escribir "4. Volver al menú principal"
						Leer opcion_sub
						
						Segun opcion_sub Hacer
							1: 
								Escribir "Ingrese la base del triángulo: "
								Leer base
								Escribir "Ingrese la altura del triángulo: "
								Leer altura
								area <- (base * altura) / 2
								Escribir "El área del triángulo es: ", area
								Esperar Tecla
							2:
								Escribir "Ingrese la longitud del rectángulo: "
								Leer longitud_
								Escribir "Ingrese el ancho del rectángulo: "
								Leer ancho
								area <- longitud_ * ancho
								Escribir "El área del rectángulo es: ", area
								Esperar Tecla
							3:
								Escribir "Ingrese el radio del círculo: "
								Leer radio
								area <- 3.1416 * radio * radio
								Escribir "El área del círculo es: ", area
								Esperar Tecla
							4: 
							De Otro Modo:
								Escribir "Opción inválida, intente de nuevo."
								Esperar Tecla
						FinSegun
					Hasta Que opcion_sub = 4
					
				2:
					Repetir
						Limpiar Pantalla
						Escribir "---- CALCULO DE VOLUMENES ----"
						Escribir "1. Esfera"
						Escribir "2. Cilindro"
						Escribir "3. Cono"
						Escribir "4. Volver al menú principal"
						Leer opcion_sub
						
						Segun opcion_sub Hacer
							1: 
								Escribir "Ingrese el radio de la esfera: "
								Leer radio
								volumen <- (4/3) * 3.1416 * radio^3
								Escribir "El volumen de la esfera es: ", volumen
								Esperar Tecla
							2:
								Escribir "Ingrese el radio de la base del cilindro: "
								Leer radio
								Escribir "Ingrese la altura del cilindro: "
								Leer altura
								volumen <- 3.1416 * radio^2 * altura
								Escribir "El volumen del cilindro es: ", volumen
								Esperar Tecla
							3:
								Escribir "Ingrese el radio de la base del cono: "
								Leer radio
								Escribir "Ingrese la altura del cono: "
								Leer altura
								volumen <- (3.1416 * radio^2 * altura) / 3
								Escribir "El volumen del cono es: ", volumen
								Esperar Tecla
							4:
							De Otro Modo:
								Escribir "Opción inválida, intente de nuevo."
								Esperar Tecla
						FinSegun
					Hasta Que opcion_sub = 4
					
				3: 
					continuar <- 0
				De Otro Modo:
					Escribir "Opción inválida, intente de nuevo."
					Esperar Tecla
			FinSegun
			
		Hasta Que continuar = 0
		
		Escribir "Gracias por usar"
FinAlgoritmo
