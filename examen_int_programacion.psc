Funcion respuesta <- validar_asistencia(valor)
	Definir respuesta Como Logico
	si valor = 0 o valor = 1 
		Entonces
		respuesta <- Verdadero
	SiNo
		respuesta <- Falso
	FinSi
FinFuncion

Algoritmo Examen_int_programacion
	definir n, i, asistencia Como Entero
	definir presentes, ausentes Como Entero
	
	presentes <- 0
	ausentes <- 0
	
	Escribir  "Ingrese la cantidad de estudiantes"
	Leer n
	
	Para i <- 1 hasta n hacer
		Escribir "Estudiante ", i //esto informa al usuario el estudiante en el que va el registro de asistencia
		
		repetir 
			escribir "para la asistencia (1 = Si asiste, 0 = No asiste):" //esto indica al usuario el valor que debe ingresar acorde a si asisti[o o no un estudiante
			escribir "Por favor, solo digite 1 o 0 respectivamente"
			Leer asistencia
		Hasta Que validar_asistencia(asistencia)
		
		si asistencia = 1 Entonces
			presentes <- presentes + 1 //contador que va aumentando si el estudiantes esta presente 
		SiNo
			ausentes <- ausentes + 1  //contador que va aumentando si el estudiante esta ausente
		FinSi
	FinPara
	//Resumen de asistencia posterior a realizar el registro
	
	Escribir "Resumen de Aistencia"
	Escribir "Asistieron: ", presentes
	Escribir "No Asistieron: ", ausentes
	
FinAlgoritmo
