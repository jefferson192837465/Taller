Algoritmo Carrito_compras
	Definir nombres Como Cadena;
	Definir precios, stock Como Real;
	Definir opcion_, cantidad, seguir, metodoPago, i Como Entero;
	Definir subtotal, total, iva, descuento, totalFinal, montoFinal Como Real;
	
	Dimensionar nombres(4);
	Dimensionar precios(4);
	Dimensionar stock(4);
	
	Escribir "=== REGISTRO DE PRODUCTOS ===";
	Para i <- 1 Hasta 4 Hacer
		Escribir "Ingrese el nombre del producto ", i, ":";
		Leer nombres[i];
		Escribir "Ingrese el precio de ", nombres[i], ":";
		Leer precios[i];
		Escribir "Ingrese el stock disponible de ", nombres[i], ":";
		Leer stock[i];
	FinPara
	
	total <- 0;
	seguir <- 1;
	
	Mientras seguir=1 Hacer
		Escribir '===== MENU DE PRODUCTOS =====';
		Para i<-1 Hasta 4 Hacer
			Escribir i, '. ', nombres[i], ' - $', precios[i], ' (Stock: ', stock[i], ')';
		FinPara
		
		Repetir
			Escribir 'Seleccione un producto (1-4):';
			Leer opcion_;
			Si opcion_<1 O opcion_>4 Entonces
				Escribir "Opción inválida. Intente de nuevo.";
				Esperar Tecla
			FinSi
		Hasta Que opcion_>=1 Y opcion_<=4;
		
		Escribir 'Ingrese cantidad que desea comprar:';
		Leer cantidad;
		
		Si cantidad<=stock[opcion_] Entonces
			subtotal <- precios[opcion_]*cantidad;
			total <- total+subtotal;
			stock[opcion_] <- stock[opcion_]-cantidad;
			Escribir '? Producto agregado. Subtotal: $', subtotal;
			Escribir 'Stock restante de ', nombres[opcion_], ': ', stock[opcion_];
		SiNo
			Escribir '? No hay suficiente stock disponible.';
		FinSi
		
		Escribir '¿Desea seguir comprando? (1=Sí, 0=No)';
		Leer seguir;
	FinMientras
	
	iva <- total*0.19;
	totalFinal <- total+iva;
	
	Escribir '==============================';
	Escribir 'Subtotal: $', total;
	Escribir 'IVA (19%): $', iva;
	Escribir 'Total con IVA: $', totalFinal;
	
	Escribir 'Seleccione método de pago:';
Escribir '1. Tarjeta (-5%)';
	Escribir '2. Efectivo (-10%)';
	Escribir '3. Transferencia (sin descuento)';
	Leer metodoPago;
	
	descuento <- 0
	Segun metodoPago Hacer
		1:
			descuento <- totalFinal*0.05;
		2:
			descuento <- totalFinal*0.10;
		3:
			descuento <- 0;
		De Otro Modo:
			Escribir "Método inválido, no se aplica descuento.";
			descuento <- 0;
	FinSegun
	
	montoFinal <- totalFinal-descuento
	
	Escribir 'Descuento aplicado: $', descuento;
	Escribir 'Monto final a pagar: $', montoFinal;
	Escribir '==============================';
	Escribir ' ¡Gracias por su compra!';
FinAlgoritmo
