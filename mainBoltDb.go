package main

import(
	"encoding/json"
	"fmt"
	"log"
	bolt "go.etcd.io/bbolt"
	//"os"
	//"time"
)

type Cliente struct {
	Id_cliente int
	Nombre string
	Apellido string
	Dni int
	//Fecha_nacimiento time.Time
	Fecha_nacimiento string
	Telefono string
	Email string	
}

type Sala_cine struct{
	Id_sala int
	Nombre string
	Formato string
	Nro_filas int
	Nro_butacas int
	Capacidad_total int
}

type Pelicula struct{
	Id_pelicula int
	Titulo string
	//Duracion time.Duration
	Duracion string
	Director string
	Origen string
	Formato string
}

type Funcion struct{
	Id_funcion int
	Id_sala int
	Fecha_inicio string
	Hora_inicio string
	Fecha_fin string
	Hora_fin string
	Id_pelicula int
	Butacas_disponibles int
}

type Butaca_por_funcion struct{
	Id_funcion int
	Nro_fila int
	Nro_butaca int
	Id_cliente int
	Estado string
}

//cargarDatosEnBoltDB(db) es privado!!!
func CargarDatosEnBoltDb(db *bolt.DB) {    
    
    cliente := []Cliente{
    {Id_cliente: 1, Nombre: "Ken", Apellido: "Thompson", Dni: 5153057, Fecha_nacimiento: "1995/05/05", Telefono: "15-2889-7948", Email: "ken@thompson.org"},
    {Id_cliente: 2, Nombre: "Dennis", Apellido: "Ritchie", Dni: 25610126, Fecha_nacimiento: "1955/04/11", Telefono: "15-7811-5045", Email: "dennis@ritchie.org"},
    {Id_cliente: 3, Nombre: "Donald", Apellido: "Knuth", Dni: 9168297, Fecha_nacimiento: "1984/04/05", Telefono: "15-2780-6005", Email: "don@knuth.org"},
    {Id_cliente: 4, Nombre: "Rob", Apellido: "Pike", Dni: 4915593, Fecha_nacimiento: "1946/08/16", Telefono: "15-1114-9719", Email: "rob@pike.org"},
    {Id_cliente: 5, Nombre: "Douglas", Apellido: "McIlroy", Dni: 33187055, Fecha_nacimiento: "1939/06/09", Telefono: "15-9625-0245", Email: "douglas@mcilroy.org"},
    {Id_cliente: 6, Nombre: "Brian", Apellido: "Kernighan", Dni: 13897948, Fecha_nacimiento: "1992/11/22", Telefono: "15-6410-6066", Email: "brian@kernighan.org"},
    {Id_cliente: 7, Nombre: "Bill", Apellido: "Joy", Dni: 34115045, Fecha_nacimiento: "1954/02/04", Telefono: "15-4215-8655", Email: "bill@joy.org"},
    {Id_cliente: 8, Nombre: "Marshall Kirk", Apellido: "McKusick", Dni: 9806005, Fecha_nacimiento: "1995/12/27", Telefono: "15-5197-4379", Email: "marshall_kirk@mckusick.org"},
    {Id_cliente: 9, Nombre: "Theo", Apellido: "de Raadt", Dni: 5149719, Fecha_nacimiento: "1950/02/07", Telefono: "15-6470-9444", Email: "theo@deraadt.org"},
    {Id_cliente: 10, Nombre: "Cristina", Apellido: "Kirchner", Dni: 6250245, Fecha_nacimiento: "1990/08/17", Telefono: "15-5291-0113", Email: "cfk@fpv.gov.ar"},
    {Id_cliente: 11, Nombre: "Diego", Apellido: "Maradona", Dni: 19158655, Fecha_nacimiento: "1985/02/27", Telefono: "15-3361-4854", Email: "diego@dios.com.ar"},
    {Id_cliente: 12, Nombre: "Martín", Apellido: "Palermo", Dni: 5974379, Fecha_nacimiento: "1918/06/09", Telefono: "15-9877-3169", Email: "martin@palermo.com.ar"},
    {Id_cliente: 13, Nombre: "Guillermo", Apellido: "Barros Schelotto", Dni: 3910113, Fecha_nacimiento: "1982/05/03", Telefono: "15-5020-5695", Email: "guille@melli.com.ar"},
    {Id_cliente: 14, Nombre: "Susú", Apellido: "Pecoraro", Dni: 7547862, Fecha_nacimiento: "1935/04/03", Telefono: "15-6695-9505", Email: "susu@pecoraro.com.ar"},
    {Id_cliente: 15, Nombre: "Norma", Apellido: "Aleandro", Dni: 26614854, Fecha_nacimiento: "1992/03/18", Telefono: "15-9155-4115", Email: "norma@aleandro.com.ar"},
    {Id_cliente: 16, Nombre: "Soledad", Apellido: "Silveyra", Dni: 7773169, Fecha_nacimiento: "1957/07/28", Telefono: "15-9184-4522", Email: "sole@silveyra.com.ar"},
    {Id_cliente: 17, Nombre: "Libertad", Apellido: "Lamarque", Dni: 32205695, Fecha_nacimiento: "1971/03/07", Telefono: "15-6363-9690", Email: "libertad@lamarque.com.ar"},
    {Id_cliente: 18, Nombre: "Ana María", Apellido: "Picchio", Dni: 19020903, Fecha_nacimiento: "1946/08/06", Telefono: "15-4819-2117", Email: "ana.maria@picchio.com.ar"},
    {Id_cliente: 19, Nombre: "Niní", Apellido: "Marshall", Dni: 10535508, Fecha_nacimiento: "1951/09/07", Telefono: "15-9799-6045", Email: "nini@marshall.com"},
    {Id_cliente: 20, Nombre: "Claudia", Apellido: "Lapacó", Dni: 30934609, Fecha_nacimiento: "1961/08/03", Telefono: "15-2005-4879", Email: "claudia@lapaco.com.ar"},
}
    sala_cine := []Sala_cine{
    {Id_sala: 1, Nombre: "Maria Luisa Bemberg", Formato: "2d", Nro_filas: 15, Nro_butacas: 12, Capacidad_total: 180},
    {Id_sala: 2, Nombre: "Alfred Hitchcock", Formato: "2d", Nro_filas: 15, Nro_butacas: 12, Capacidad_total: 180},
    {Id_sala: 3, Nombre: "Martin Scorsese", Formato: "2d", Nro_filas: 20, Nro_butacas: 15, Capacidad_total: 300},
    {Id_sala: 4, Nombre: "Federico Fellini", Formato: "2d", Nro_filas: 20, Nro_butacas: 15, Capacidad_total: 300},
    {Id_sala: 5, Nombre: "Pino Solanas", Formato: "2d", Nro_filas: 20, Nro_butacas: 15, Capacidad_total: 300},
    {Id_sala: 6, Nombre: "Pedro Almodovar", Formato: "2d", Nro_filas: 25, Nro_butacas: 20, Capacidad_total: 500},
    {Id_sala: 7, Nombre: "Akira Kurosawa", Formato: "3d", Nro_filas: 15, Nro_butacas: 12, Capacidad_total: 180},
    {Id_sala: 8, Nombre: "Eliseo Subiela", Formato: "3d", Nro_filas: 15, Nro_butacas: 12, Capacidad_total: 180},
    {Id_sala: 9, Nombre: "Stanley Kubrick", Formato: "3d", Nro_filas: 20, Nro_butacas: 15, Capacidad_total: 300},
    {Id_sala: 10, Nombre: "Steven Spielberg", Formato: "4d", Nro_filas: 15, Nro_butacas: 12, Capacidad_total: 180},
}
   
    pelicula := []Pelicula{
    {Id_pelicula: 1, Titulo: "Memento", Duracion: "01:55", Director: "Christopher Nolan", Origen: "Estados Unidos", Formato: "2d"},
    {Id_pelicula: 2, Titulo: "Nueve reinas", Duracion: "01:54", Director: "Fabian Bielinsky", Origen: "Argentina", Formato: "2d"},
    {Id_pelicula: 3, Titulo: "Harry Potter y el caliz de fuego", Duracion: "02:37", Director: "Mike Newell", Origen: "Reino Unido", Formato: "3d"},
    {Id_pelicula: 4, Titulo: "Charly y la fabrica de chocolate", Duracion: "01:56", Director: "Tim Burton", Origen: "Estados Unidos", Formato: "3d"},
    {Id_pelicula: 5, Titulo: "El secreto de sus ojos", Duracion: "02:09", Director: "Juan Jose Campanella", Origen: "Argentina", Formato: "2d"},
    {Id_pelicula: 6, Titulo: "Relatos salvajes", Duracion: "01:59", Director: "Damian Szifron", Origen: "Argentina", Formato: "2d"},
    {Id_pelicula: 7, Titulo: "El codigo Enigma", Duracion: "01:54", Director: "Morten Tyldum", Origen: "Reino Unido", Formato: "2d"},
    {Id_pelicula: 8, Titulo: "Avatar", Duracion: "02:41", Director: "James Cameron", Origen: "Estados Unidos", Formato: "3d"},
    {Id_pelicula: 9, Titulo: "Mision imposible: sentencia final", Duracion: "02:49", Director: "Christopher McQuarrie", Origen: "Estados Unidos", Formato: "4d"},
    {Id_pelicula: 10, Titulo: "Lilo & Stich", Duracion: "01:48", Director: "Dean Fleischer-Camp", Origen: "Estados Unidos", Formato: "4d"},
    {Id_pelicula: 11, Titulo: "Roma", Duracion: "02:15", Director: "Dalfonso Cuaron", Origen: "Mexico", Formato: "2d"},
    {Id_pelicula: 12, Titulo: "Un asunto de familia", Duracion: "02:01", Director: "Hirokazu Koreeda", Origen: "Japon", Formato: "2d"},
    {Id_pelicula: 13, Titulo: "La sociedad de la nieve", Duracion: "02:24", Director: "Juan Antonio Bayona", Origen: "España", Formato: "2d"},
    {Id_pelicula: 14, Titulo: "El señor de los anillos: Las dos torres", Duracion: "02:59", Director: "Peter Jackson", Origen: "Nueva Zelandia", Formato: "3d"},
    {Id_pelicula: 15, Titulo: "Los increibles", Duracion: "01:55", Director: "Brad Bird", Origen: "Estados Unidos", Formato: "2d"},
}
	funcion := []Funcion{
    {Id_funcion: 1, Id_sala: 2, Fecha_inicio: "2025/06/27", Hora_inicio: "15:00", Fecha_fin: "2025/06/27", Hora_fin: "17:37", Id_pelicula: 3, Butacas_disponibles: 180},
    {Id_funcion: 2, Id_sala: 1, Fecha_inicio: "2025/06/27", Hora_inicio: "14:00", Fecha_fin: "2025/06/27", Hora_fin: "15:59", Id_pelicula: 6, Butacas_disponibles: 180},
    {Id_funcion: 3, Id_sala: 9, Fecha_inicio: "2025/06/27", Hora_inicio: "15:00", Fecha_fin: "2025/06/27", Hora_fin: "17:37", Id_pelicula: 3, Butacas_disponibles: 300},
}   
    butaca_por_funcion := []Butaca_por_funcion{
    {Id_funcion: 3, Nro_fila: 1, Nro_butaca: 1, Id_cliente: 10, Estado: "comprado"},
    {Id_funcion: 1, Nro_fila: 10, Nro_butaca: 6, Id_cliente: 15, Estado: "comprado"},
    {Id_funcion: 1, Nro_fila: 10, Nro_butaca: 5, Id_cliente: 8, Estado: "comprado"},
    {Id_funcion: 1, Nro_fila: 10, Nro_butaca: 8, Id_cliente: 15, Estado: "comprado"},
    {Id_funcion: 2, Nro_fila: 19, Nro_butaca: 10, Id_cliente: 1, Estado: "comprado"},
}
    
    fmt.Printf("Clientes:")
    data, err := json.MarshalIndent(cliente, "", "    ")
    if err != nil {
        log.Fatalf("JSON marshalling failed: %s", err)
    }
    fmt.Printf("%s\n", data)
    
    
    fmt.Printf("Sala_cine:")
    data, err = json.MarshalIndent(sala_cine, "", "    ")
    if err != nil {
        log.Fatalf("JSON marshalling failed: %s", err)
    }
    fmt.Printf("%s\n", data)
    
    
    fmt.Printf("Pelicula:")
    data, err = json.MarshalIndent(pelicula, "", "    ")
    if err != nil {
        log.Fatalf("JSON marshalling failed: %s", err)
    }
    fmt.Printf("%s\n", data)
    
    
    fmt.Printf("Funcion:")
    data, err = json.MarshalIndent(funcion, "", "    ")
    if err != nil {
        log.Fatalf("JSON marshalling failed: %s", err)
    }
    fmt.Printf("%s\n", data)
    
    
    fmt.Printf("Butaca_por_funcion:")
    data, err = json.MarshalIndent(butaca_por_funcion, "", "    ")
    if err != nil {
        log.Fatalf("JSON marshalling failed: %s", err)
    }
    fmt.Printf("%s\n", data)
    
     
    for _, cliente := range cliente {
    data, err := json.Marshal(cliente)
    if err != nil {
        log.Fatalf("Error al serializar cliente: %v", err)
    }
    key := fmt.Sprintf("%d", cliente.Id_cliente)
    err = CreateUpdate(db, "clientes", []byte(key), data)
    if err != nil {
        log.Fatalf("Error al guardar cliente: %v", err)
    }  
  }
    
     for _, sala_cine := range sala_cine {
    data, err := json.Marshal(sala_cine)
    if err != nil {
        log.Fatalf("Error al serializar sala_cine: %v", err)
    }
    key := fmt.Sprintf("%d", sala_cine.Id_sala)
    err = CreateUpdate(db, "sala_cines", []byte(key), data)
    if err != nil {
        log.Fatalf("Error al guardar sala_cines: %v", err)
    }
  }
  
  for _, pelicula := range pelicula {
    data, err := json.Marshal(pelicula)
    if err != nil {
        log.Fatalf("Error al serializar pelicula: %v", err)
    }
    key := fmt.Sprintf("%d", pelicula.Id_pelicula)
    err = CreateUpdate(db, "pelicula", []byte(key), data)
    if err != nil {
        log.Fatalf("Error al guardar pelicula: %v", err)
    }
  }
  
  for _, funcion := range funcion {
    data, err := json.Marshal(funcion)
    if err != nil {
        log.Fatalf("Error al serializar funcion: %v", err)
    }
    key := fmt.Sprintf("%d", funcion.Id_funcion)
    err = CreateUpdate(db, "funcion", []byte(key), data)
    if err != nil {
        log.Fatalf("Error al guardar funcion: %v", err)
    }
  }
  
  for _, butaca_por_funcion := range butaca_por_funcion {
    data, err := json.Marshal(butaca_por_funcion)
    if err != nil {
        log.Fatalf("Error al serializar butaca_por_funcion: %v", err)
    }
    key := fmt.Sprintf("%d", butaca_por_funcion.Id_funcion)
    err = CreateUpdate(db, "butaca_por_funcion", []byte(key), data)
    if err != nil {
        log.Fatalf("Error al guardar butaca_por_funcion: %v", err)
    }
  }
   
 
}

//func mostrarMenu() {
//	fmt.Println("\n### Menú ###")
//	for i, opcion := range opciones {
//		if i == len(opciones)-1 {
//			fmt.Printf("0 %s\n", opcion)
//		} else {
//			fmt.Printf("%d %s\n", i+1, opcion)
//		}
//	}
//}

//func limpiarPantalla() {
//	fmt.Print("\033[H\033[2J")
//}

 
  //crea o escribe el bucket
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


//lee el bucket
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


//var opciones = []string{		
//	"Cargar datos en BoltDB",	
//	"Salir",
//}

//func main(){
//		limpiarPantalla() 
//		
//
//	for {
//		mostrarMenu()
//       		 var opcion int
//    		 fmt.Print("opción> ")
//    		  _, err := fmt.Scanln(&opcion)

//    		    if err != nil {
//          			  fmt.Println("Entrada inválida. Ingresá un número.")
//            		  continue
//	   }
	   
//	   limpiarPantalla()
	   

//		switch opcion {				
//		case 1:
//		eliminarBase(db)
//		cargarDatosEnBoltDB(db)
//		case 0:
//			salir(0)
//		default:
//			fmt.Println("Opción no válida.")
//		}
//	}
	
	
//}

//func salir(){
//	fmt.Println("Saliendo del sistema...")
//	os.Exit(0)
//}

//func eliminarBase(db *bolt.DB){
//	db.Close()
//	os.Remove("barboza_kidjekouchian_oviedo_db1_boltdb")					
//}

