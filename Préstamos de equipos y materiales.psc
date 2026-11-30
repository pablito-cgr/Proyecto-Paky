Algoritmo SistemaGeneralUtmach
    Definir tipoEquipo Como Entero
    Definir codigoEstudiante Como Entero
    Definir estadoEquipo, estado Como Cadena
    Definir horasPrestamo Como Entero
    Definir opcionMenu Como Entero
    Definir i Como Entero
    Definir estadoCasillero Como Cadena
    
	Repetir
        Escribir "Sistema de préstamos UTMACH"
        Escribir "1. Registrar Préstamo de equipo"
        Escribir "2. Registrar Devolución de material"
        Escribir "3. Salir del sistema"
        Escribir "Elija una opción:"
        Leer opcionMenu
        Si opcionMenu == 1 Entonces
            Escribir "Abriendo módulo de préstamo"
            Escribir "Ingrese su código de estudiante UTMACH: (Ej: 1234)"
            Leer codigoEstudiante
            Si codigoEstudiante == 2026230 Entonces
                Escribir "¡Código válido! Estudiante autorizado para proceder."
            FinSi
            Escribir 'UTMACH - Seleción de materiales '
            Escribir '1. Equipos tecnológicos (Laptops / Proyectores)'
            Escribir '2. Materiales de laboratorio'
            Escribir '3. Implementos deportivos'
            Escribir 'Seleccione una categoría:'
            Leer tipoEquipo
            Según tipoEquipo Hacer
		1:
			Escribir 'Ha seleccionado: Equipos tecnológicos.'
		2:
			Escribir 'Ha seleccionado: Materiales de laboratorio.'
		3:
			Escribir 'Ha seleccionado: Implementos deportivos.'
		De Otro Modo:
			Escribir 'Categoría no válida en el sistema del campus.'
	FinSegun
	Escribir "Ingrese el estado actual del proyector en bodega:"
	Leer estadoEquipo
	Si estadoEquipo = "Disponible" Entonces
		estado <- "DISPONIBLE"
		Escribir "El equipo se lo puede utilizar"
	SiNo
		estado <- "OCUPADO"
		Escribir "Lo sentimos, el equipo ya se encuentra ocupado."
	Fin Si
	Escribir "Estado actual: ", estado
	Escribir "Ingrese las horas que usará el equipo:"
	Leer horasPrestamo
	Mientras horasPrestamo <= 0 O horasPrestamo > 4 Hacer
		Escribir "Error: El tiempo permitido es de 1 a 4 horas. Ingrese nuevamente:"
		Leer horasPrestamo
	FinMientras
	Escribir "Plazo de ", horasPrestamo, " horas registrado con éxito."
SiNo
	Si opcionMenu == 2 Entonces
		Escribir "Abriendo módulo de devolución..."
		Escribir "Inicando revisión de casilleros UTMACH"
		Para i <- 1 Hasta 5 Con Paso 1 Hacer
			Escribir ""
			Escribir "Ingrese el estado del casillero número ", i
			Leer estadoCasillero
			Si estadoCasillero = "libre" Entonces
				Escribir "Confirmación: Casillero ", i, " está Libre y listo para uso."
			SiNo
				Si estadoCasillero = "ocupado" Entonces
					Escribir "-> Confirmación: Casillero ", i, " se encuentra Ocupado con material."
				SiNo
					Escribir "[Alerta] Estado no reconocido, registrado como: [", estadoCasillero, "]"
				FinSi
			FinSi
		FinPara
		Escribir "Fin de la auditoría de casilleros en la bodega."
	SiNo
		Si opcionMenu == 3 Entonces
			Escribir "Cerrando sistema de la bodega..."
		SiNo
			Escribir "Opción incorrecta. Intente de nuevo."
		FinSi
	FinSi
FinSi
Hasta Que opcionMenu == 3
FinAlgoritmo