package main

import (
	"database/sql"
	"fmt"
	bolt "go.etcd.io/bbolt"
	//"encoding/json"
	_ "github.com/lib/pq"
	"log"
	"os"
	"time"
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

	// Borrar y crear base
	borrarBase(adminDB)
	fmt.Println("⧗ Esperar…")

	// Esperamos a la base se haya liberado
	time.Sleep(1 * time.Second)
	crearBase(adminDB)
	

	// Esperamos antes de conectarnos
	time.Sleep(1 * time.Second)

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

func limpiarPantalla() {
	fmt.Print("\033[H\033[2J")
}

func crearBase(db *sql.DB) {
	script, err := leerScript("sql/crear_base.sql")
	if err != nil {
		log.Fatal(err)
	}
	err = ejecutarScript(db, script)
	if err != nil {
		log.Fatal(err)
	}
}

func borrarBase(db *sql.DB) {
	script, err := leerScript("sql/borrar_base.sql")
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
	script, err := leerScript("sql/crear_tablas.sql")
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
	script, err := leerScript("sql/crear_claves.sql")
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
	script, err := leerScript("sql/borrar_claves.sql")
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
	script, err := leerScript("sql/cargar_datos.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
	
    fmt.Println("✔ Datos cargados")
}

func crearProceduresYTriggers(db *sql.DB) {
	script, err := leerScript("sp/apertura_de_funcion.sql")
    if err != nil {
        log.Fatal(err)
    }
    err = ejecutarScript(db, script)
    if err != nil {
        log.Fatal(err)
    }
	fmt.Println("✓ Stored Procedures y Triggers creados")
}

func iniciarPruebas(db *sql.DB) {
	fmt.Println("ejecutando pruebas...")

	query := `
	SELECT id_orden, id_sala, f_inicio_funcion, id_pelicula FROM datos_de_prueba
	WHERE operacion = 'nueva funcion' ORDER BY id_orden;
	`
// QUERY TEMPORAL, DESPUES HAY QUE SACAR LO QUE SEA QUERY SQL

	rows, err := db.Query(query)
	if err != nil {
		log.Fatal(err)
	}
	defer rows.Close()

	var count, exitos, errores int

	for rows.Next() {
		var v_id_orden, v_id_sala, v_id_pelicula int
		var v_f_inicio time.Time

		err := rows.Scan(&v_id_orden, v_id_sala, v_id_pelicula, v_f_inicio)
		if err != nil {
			log.Fatal(err)
			errores++
			continue
		}

		fecha := v_f_inicio.Format("2006-01-02")
		hora := v_f_inicio.Format("15:04:05")

		var v_id_funcion int
		err = db.QueryRow(`SELECT apertura_de_funcion($1, $2, $3, $4)`,v_id_sala, fecha, hora, v_id_pelicula).Scan(&v_id_funcion)
		count++
// LO MISMO, QUERY QUE AGREGUÉ POR CONVENIENCIA, LUEGO LA SACAMOS
		if err != nil {
			log.Fatal(err)
			errores++
			continue
		}

		if v_id_funcion == -1 {
			fmt.Printf("la función NO pudo abrirse, validación fallida")
			errores++
		} else {
			fmt.Printf("funcion abierta con ID: ", v_id_funcion)
			exitos++
		}
	}
	fmt.Printf("Resultado final: %d intentos, %d exitosos, %d con error\n", count, exitos, errores) 
	fmt.Println("✓ Pruebas ejecutadas")
}

func cargarEnBoltDB() {
	fmt.Println("✓ Datos cargados en BoltDB")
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

//parte boltDB

func ConexionBoltDB(path string) (*bolt.DB, error) {
    db, err := bolt.Open(path, 0600, nil)
    if err != nil {
        return nil, err
    }
    return db, nil
}

//presentaciones
func ReadUnique(db *bolt.DB, bucketName string, key []byte) ([]byte, error) {
    var buf []byte

    // abre una transacción de lectura
    err := db.View(func(tx *bolt.Tx) error {
        b := tx.Bucket([]byte(bucketName))
        buf = b.Get(key)
        return nil
    })

    return buf, err
}

func CreateUpdate(db *bolt.DB, bucketName string, key []byte, val []byte) error {
    // abre transacción de escritura
    tx, err := db.Begin(true)
    if err != nil {
        return err
    }
    defer tx.Rollback()

    b, _ := tx.CreateBucketIfNotExists([]byte(bucketName))

    err = b.Put(key, val)
    if err != nil {
        return err
    }

    // cierra transacción
    if err := tx.Commit(); err != nil {
        return err
    }

    return nil
}

