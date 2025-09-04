Algoritmo Calculadora_Interactiva
	Definir opcion_ Como Entero;
	Definir numero_1, numero_2, resultado Como Real;
	Definir continuar Como Logico;
	
	continuar <- Verdadero;
	
	Mientras continuar = Verdadero Hacer
		Limpiar Pantalla;
		Escribir "====================================";
		Escribir "        CALCULADORA INTERACTIVA     ";
		Escribir "====================================";
		Escribir "1. Sumar";
		Escribir "2. Restar";
		Escribir "3. Multiplicar";
		Escribir "4. Dividir";
		Escribir "5. Salir";
		Escribir "------------------------------------";
		Escribir "Seleccione una opción: ";
		Leer opcion_
		
		Segun opcion_ Hacer
			1:
				Escribir "Ingrese el primer número: ";
				Leer numero_1;
				Escribir "Ingrese el segundo número: ";
				Leer numero_2;
				resultado <- numero_1 + numero_2;
				Escribir "Resultado: ", resultado;
			2:
				Escribir "Ingrese el primer número: "
				Leer numero_1
				Escribir "Ingrese el segundo número: "
				Leer numero_2
				resultado <- numero_1 - numero_2
				Escribir "Resultado: ", resultado
			3:
				Escribir "Ingrese el primer número: "
				Leer numero_1;
				Escribir "Ingrese el segundo número: "
				Leer numero_2;
				resultado <- numero_1 * numero_2;
				Escribir "Resultado: ", resultado;
			4:
				Escribir "Ingrese el primer número: "
				Leer numero_1
				Escribir "Ingrese el segundo número: "
				Leer numero_2
				Si numero_2 = 0 Entonces
					Escribir "No se puede dividir entre cero."
				SiNo
					resultado <- numero_1 / numero_2
					Escribir "Resultado: ", resultado;
				FinSi
			5:
				Escribir "Saliendo de la calculadora"
				continuar <- Falso;
			De Otro Modo:
				Escribir "Opción no válida. Intente nuevamente."
				Esperar Tecla
		FinSegun
		
		Si opcion_ >=1 Y opcion_ <=4 Y (opcion_ <> 4 O numero_2 <> 0) Entonces
			Si resultado % 2 = 0 Entonces
				Escribir "El resultado es un número PAR."
				Esperar Tecla
			SiNo
				Escribir "El resultado es un número IMPAR."
				Esperar Tecla
			FinSi
		FinSi
		
	FinMientras
FinAlgoritmo
