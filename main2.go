package main

import (
	"database/sql"
	"encoding/json"
	"fmt"
	bolt "go.etcd.io/bbolt"
	//"encoding/json"
	_ "github.com/lib/pq"
	"log"
	"os"
	"time"
	"path/filepath"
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

func crearBaseCine() {
	// Conexión a la base postgres (administrativa)
	adminDB, err := conexionABD()
	if err != nil {
		log.Fatal(err)
	}
	defer adminDB.Close()

    fmt.Println("⧗ Esperar…")

	// Primero borramos base
	borrarBase(adminDB)
	fmt.Println("⧗ Esperar…")

	// Esperamos a la base se haya liberado
	//Creamos base
	time.Sleep(1 * time.Second)
	crearBase(adminDB)
	
	// Conectarse a la base creada
	appDB, err := conexionCine()
	if err != nil {
		log.Fatal(err)
	}
	defer appDB.Close()
	limpiarPantalla()
	
	fmt.Println("\n✓ Base borrada\n")	
	fmt.Println("✓ Base de datos creada")
}

func main() {

	limpiarPantalla()

	// Imprimir menú principal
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

		// Conexión a la base de datos (principal) antes de realizar las operaciones
		appDB, err := conexionCine()
		if err != nil {
			log.Fatal(err)
		}
		defer appDB.Close()

		switch opcion {
		case 1:
			crearBaseCine()
		case 2:
			crearTablas(appDB)
		case 3:
			agregarPKsYFKs(appDB)
		case 4:
			eliminarPKsYFKs(appDB)
		case 5:
			cargarDatos(appDB)
		case 6:
			crearProceduresYTriggers(appDB)
		case 7:
			iniciarPruebas(appDB)
		case 8:
			cargarEnBoltDB()
		case 0:
			salir()
		default:
			fmt.Println("Opción no válida.")
		}
	}
}

func salir(){
	fmt.Println("Saliendo del sistema...")
	os.Exit(0)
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

func limpiarPantalla() {
	fmt.Print("\033[H\033[2J")
}
               //puntero a la base de datos de barb       
func crearBase(db *sql.DB) {
	script, err := leerScript("sql-menu/crear_base.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
}

func borrarBase(db *sql.DB) {
	script, err := leerScript("sql-menu/borrar_base.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("✓ Base borrada")
}

func crearTablas(db *sql.DB) {
	script, err := leerScript("sql-menu/crear_tablas.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("✓ Tablas creadas")
}

func agregarPKsYFKs(db *sql.DB) {
	script, err := leerScript("sql-menu/crear_claves.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("✓ PKs y FKs agregadas")
}

func eliminarPKsYFKs(db *sql.DB) {
	script, err := leerScript("sql-menu/borrar_claves.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("✓ PKs y FKs eliminadas")
}

func cargarDatos(db *sql.DB) {
	script, err := leerScript("sql-menu/cargar_datos.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
	
    fmt.Println("✔ Datos cargados")
}

func cargarEnBoltDB() {
	db, err := bolt.Open("barboza_kidjekouchian_oviedo_db1_boltdb", 0600, nil)
	if err != nil {
		log.Fatal(err)
	}
	defer db.Close()
	
	// func publica de mainBoltDb.go
	CargarDatosEnBoltDb(db)

	fmt.Println("✓ Datos cargados en BoltDB")
}

func crearProceduresYTriggers(db *sql.DB) {
    ejecutarScriptDesdeArchivo(db, "sp/apertura_de_funcion.sql")
    ejecutarScriptDesdeArchivo(db, "sp/reserva_de_butaca.sql")
    ejecutarScriptDesdeArchivo(db, "sp/compra_de_butaca.sql")
    ejecutarScriptDesdeArchivo(db, "sp/envio_email_sp.sql")
    ejecutarScriptDesdeArchivo(db, "triggers/envio_email_tr.sql")

    fmt.Println("✓ Stored Procedures y Triggers creados")
}

func ejecutarScriptDesdeArchivo(db *sql.DB, path string) {
    script, err := leerScript(path)
    if err != nil {
        log.Fatalf("Error leyendo el script %s: %v", path, err)
    }

    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatalf("Error ejecutando el script %s: %v", path, err)
    }

    fmt.Printf("✓ Ejecutado: %s\n", path)
}

type PruebaConfig struct {
	Archivo string `json:"archivo"`
	Tipo string `json:"tipo"`
}

func iniciarPruebas(db *sql.DB) {
	fmt.Println("→ Ejecutando pruebas...")
	// devuelven un numero
	//ejecutarPrueba(db, "sql-pruebas/nueva_funcion1.sql","int")
	//ejecutarPrueba(db, "sql-pruebas/nueva_funcion2.sql","int")
	//ejecutarPrueba(db, "sql-pruebas/nueva_funcion3.sql","int")
	//devuelven un boolean
	//ejecutarPrueba(db, "sql-pruebas/reservar_butaca1.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/reservar_butaca2.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/reservar_butaca3.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/comprar_butaca1.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/comprar_butaca2.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/comprar_butaca3.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/comprar_butaca4.sql","bool")
	//ejecutarPrueba(db, "sql-pruebas/comprar_butaca5.sql","bool")
	
	configs, err := leerConfig("json/pruebas.json")
	if err != nil {
		log.Fatalf("No se pudo leer el archivo de configuración: %v", err)
	}
	
	for _, config := range configs {
		path := filepath.Join("sql-pruebas", config.Archivo)
		ejecutarPrueba(db, path, config.Tipo)
	}
	
	fmt.Println("✓ Pruebas ejecutadas")
}

func leerConfig(path string) ([]PruebaConfig, error) {
	file, err := os.ReadFile(path) 
	if err != nil {
		return nil, err
	}
	
	var configs []PruebaConfig
	err = json.Unmarshal(file, &configs)
	if err != nil {
		return nil, err
	}
	
	return configs, nil
} 

func ejecutarPrueba(db *sql.DB, path string, tipo string) {
	query, err := leerScript(path)
	if err != nil {
		log.Fatalf("Error al leer el script %s: %v", path, err)
	}

	switch tipo {
	case "bool":
		var resultado bool
		err = db.QueryRow(query).Scan(&resultado)
		if err != nil {
			log.Fatalf("Error al ejecutar %s: %v", path, err)
		}
		if resultado {
			fmt.Printf("%s: operación realizada = %t\n", path, resultado)
		} else {
			fmt.Printf("%s: operación NO realizada (valor devuelto: %t)\n", path, resultado)
		}
	case "int":
		var resultado int
		err = db.QueryRow(query).Scan(&resultado)
		if err != nil {
			log.Fatalf("Error al ejecutar %s: %v", path, err)
		}
		if resultado > 0 {
			fmt.Printf("%s: operación realizada con id = %d\n", path, resultado)
		} else {
			fmt.Printf("%s: operación NO realizada (valor devuelto: %d)\n", path, resultado)
		}
	default:
		log.Fatalf("Tipo de resultado no soportado: %s", tipo)
	}
}


// Conexión a la base postgres administrativa
func conexionABD() (*sql.DB, error) {
	db, err := sql.Open("postgres", "user=postgres host=localhost dbname=postgres sslmode=disable")
	if err != nil {
		log.Fatal(err)
	}
	return db, nil
}

// Conexión a la base de datos del cine
func conexionCine() (*sql.DB, error) {
	db, err := sql.Open("postgres", "user=postgres host=localhost dbname=barboza_kidjekouchian_oviedo_db1 sslmode=disable")
	if err != nil {
		log.Fatal(err)
	}
	return db, nil
}

func leerScript(path string) (string, error) {
	bytes, err := os.ReadFile(path)
	if err != nil {
		return "", fmt.Errorf("error al leer el archivo SQL: %w", err)
	}
	return string(bytes), nil
}

func ejecutarScript(db *sql.DB, script string) error {
	_, err := db.Exec(script)
	if err != nil {
		return fmt.Errorf("error al ejecutar el script SQL: %w", err)
	}
	return nil
}
