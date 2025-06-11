package main

import (
	"database/sql"
    "fmt"
	_ "github.com/lib/pq"
	"log"
	"os"
)

var opciones = []string{
    "Crear base de datos",
    "Crear tablas",
    "Agregar PKs y FKs",
    "Eliminar PKs y FKs",
    "Cargar datos",
    "Crear stored procedures y triggers",
    "Iniciar pruebas",
    "Cargar datos en BoltDB",
    "Salir",
}

func main() {
	db, err := conexionABD()
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()
//  conexion a base de datos postgres con funcion

    limpiarPantalla()
	for {
        mostrarMenu()
        var opcion int
        fmt.Print("opción> ")
        _, err := fmt.Scanln(&opcion)

        if err != nil {
            fmt.Println("Entrada inválida. Ingresá un número.")
            continue
        }
 		limpiarPantalla()
        switch opcion {
        case 1:
            crearBaseDeDatos(db)
        case 2:
            crearTablas(db)
        case 3:
            agregarPKsYFKs(db)
        case 4:
            eliminarPKsYFKs(db)
        case 5:
            cargarDatos(db)
        case 6:
            crearProceduresYTriggers()
        case 7:
            iniciarPruebas()
        case 8:
            cargarEnBoltDB()
        case 0:
	//		borrarBase(db)
            fmt.Println("Saliendo del sistema...")
            os.Exit(0)
        default:
            fmt.Println("Opción no válida.")
        }
	}
}

func mostrarMenu() {
    fmt.Println("\n### Menú ###")
    for i, opcion := range opciones {
        if i == len(opciones)-1 {
            fmt.Printf("0 %s\n", opcion)
        } else {
            fmt.Printf("%d %s\n", i+1, opcion)
        }
    }
}
func limpiarPantalla(){
	fmt.Print("\033[H\033[2J")
}

func crearBaseDeDatos(db *sql.DB) {
	borrarBase(db)
	script, err := leerScript("sql/crear_base.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
    fmt.Println("✔ Base de datos creada")
}

func crearTablas(db *sql.DB) {
	script, err := leerScript("sql/crear_tablas.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
    fmt.Println("✔ Tablas creadas")
}

func agregarPKsYFKs(db *sql.DB) {
	script, err := leerScript("sql/crear_claves.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
    fmt.Println("✔ PKs y FKs agregadas")
}

func eliminarPKsYFKs(db *sql.DB) {
	script, err := leerScript("sql/borrar_claves.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
    fmt.Println("✔ PKs y FKs eliminadas")
}

func cargarDatos(db *sql.DB) {
	script, err := leerScript("sql/cargar_datos_cliente.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
	
    fmt.Println("✔ Datos cargados desde JSON")
}

func crearProceduresYTriggers() {
    fmt.Println("✔ Stored Procedures y Triggers creados")
}

func iniciarPruebas() {
    fmt.Println("✔ Pruebas iniciadas")
}

func cargarEnBoltDB() {
    fmt.Println("✔ Datos cargados en BoltDB")
}

func borrarBase(db *sql.DB){
	script, err := leerScript("sql/borrar_base.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
	fmt.Println("✔ Base borrada")
}

func conexionABD() (*sql.DB, error) {
	db,err := sql.Open("postgres", "user=postgres host=localhost dbname=postgres sslmode=disable")
  	if err != nil {
  		log.Fatal(err)
  	}
	return db, nil
}

func conexionCine() (*sql.DB, error) {
	db,err := sql.Open("postgres", "user=postgres host=localhost dbname=barboza-kidjekouchian_oviedo_db1 sslmode=disable")
    if err != nil {
        log.Fatal(err)
    }
    return db, nil
}

func leerScript(script string) (string, error) {
	sqlBytes, err := os.ReadFile(script)
	if err != nil {
		return "", fmt.Errorf("error al leer el archivo SQL: %w", err) 
	}
	return string(sqlBytes), nil
}

func ejecutarScript(db *sql.DB, script string) error {
	_, err := db.Exec(script)
	if err != nil {
		return fmt.Errorf("error al ejecutar el script SQL: %w", err)
	}
	return nil
}



