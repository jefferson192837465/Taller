Algoritmo Sensores_temperatura
		Definir opcion_, n, Contador Como Entero;
		Definir suma_celsius, total_fahrenheit Como Real;
		Definir bajos, normales, altos Como Entero;
		Definir sensores Como Real;
		Dimension sensores[100];
		
		n <- 0;
		suma_celsius <- 0;
		bajos <- 0;
		normales <- 0;
		altos <- 0;
		
		Repetir
			Limpiar Pantalla
			Escribir "========= MENU PRINCIPAL =========";
			Escribir "1. Ingresar lecturas de sensores";
			Escribir "2. Mostrar resumen";
			Escribir "3. Reiniciar lecturas";
			Escribir "4. Salir";
			Escribir "=================================";
			Escribir "Seleccione una opción: ";
			Leer opcion_
			
			Segun opcion_ Hacer
				1:
					Escribir "¿Cuántos sensores desea monitorear? (max 100): ";
					Leer n;
					
					suma_celsius <- 0;
					bajos <- 0;
					normales <- 0;
					altos <- 0;
					
					Para Contador <- 1 Hasta n Con Paso 1 Hacer
						Repetir
							Escribir "Ingrese la lectura de temperatura del sensor ", Contador, " (0 a 100 °C): ";
							Leer sensores[Contador];
							Si sensores[Contador] < 0 O sensores[contador] > 100 Entonces;
								Escribir "Valor inválido. Intente nuevamente.";
							FinSi
						Hasta Que sensores[Contador] >= 0 Y sensores[Contador] <= 100;;
						
						suma_celsius <- suma_celsius + sensores[Contador];
						
						Si sensores[Contador] < 20 Entonces
							bajos <- bajos + 1;
						SiNo
							Si sensores[Contador] > 80 Entonces
								altos <- altos + 1;
							SiNo
								normales <- normales + 1;
							FinSi
						FinSi
					FinPara
					
					total_fahrenheit <- (suma_celsius * 9/5) + 32
					Escribir "Lecturas registradas correctamente."
					Esperar Tecla
					
				2:
					Si n = 0 Entonces
						Escribir "Aún no se han ingresado lecturas."
					SiNo
						Escribir "========= RESUMEN ========="
						Escribir "Sensores totales: ", n
						Escribir "Suma total en °C: ", suma_celsius
						Escribir "Suma convertida a °F: ", total_fahrenheit
						Escribir "Sensores bajos (<20°C): ", bajos
						Escribir "Sensores normales (20-80°C): ", normales
						Escribir "Sensores altos (>80°C): ", altos
						Escribir "==========================="
					FinSi
					Esperar Tecla
					
				3:
					n <- 0
					sumaCelsius <- 0
					bajos <- 0
					normales <- 0
					altos <- 0
					Escribir "Lecturas reiniciadas."
					Esperar Tecla
					
				4:
					Escribir "Gracias por usar."
					
				De Otro Modo:
					Escribir "Opción inválida. Intente de nuevo."
					Esperar Tecla
			FinSegun
		Hasta Que opcion_ = 4
	
FinAlgoritmo
