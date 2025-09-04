Algoritmo Calculadora_Conversion
	Definir kilometros, millas, pulgadas, centimetros, libras, kilogramos, litros, galones como Real;
	Definir opcion_ Como Entero;
	
	Repetir
		Limpiar Pantalla
		Escribir "=================================";
		Escribir "     CALCULADORA CONVERSION      ";
		Escribir "=================================";
		Escribir "¿Que conversion desea realizar?";
		Escribir "1. Convertir kilometros a millas";
		Escribir "2. Convertir pulgadas a centimetros";
		Escribir "3. Convertir libras a kilogramos";
		Escribir "4. Convertir litros a galones";
		Escribir "5. Salir";
		Leer opcion_;
		
		Segun opcion_ Hacer
			1:
				Escribir "Ingrese los kilometros que se convertiran a millas";
				Leer kilometros;
				millas <- kilometros / 0.62137;
				Escribir "La cantidad de millas es: ", millas;
				Esperar Tecla
			2:
				Escribir "Ingrese las pulgadas que se convertiran en centimetros";
				Leer Pulgadas;
				centimetros <- Pulgadas * 2.54;
				Escribir "La cantidad de centimetros es: " centimetros;
				Esperar Tecla
			3:
				Escribir "Ingrese las libras que se convertiran en kilogramos";
				Leer libras;
				kilogramos <- libras / 2.2046;
				Escribir "La cantidad de kilogramos es: ", kilogramos;
				Esperar Tecla
			4:
				Escribir "Ingrese la cantidad de litros que desea convertir a galones";
				Leer litros;
				galones <- litros * 0.264172;
				Escribir "La cantidad de galones es: ", galones;
				Esperar Tecla
			5:
				Escribir "Saliendo de la calculadora";
				
			De Otro Modo:
				Escribir "Opción no válida. Intente nuevamente."
				Esperar Tecla
		FinSegun
	Hasta Que opcion_ = 5;
FinAlgoritmo
