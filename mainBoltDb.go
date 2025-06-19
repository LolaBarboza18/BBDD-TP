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

//cargarDatosEnBoltDB(db) es privado!!!
func CargarDatosEnBoltDB(db *bolt.DB) {
    cliente := []Cliente{
        {Id_cliente: 1, Nombre: "Julian", Apellido: "Kid", Dni: 30467630, Fecha_nacimiento: "1983/09/23", Telefono: "1167833335", Email: "juliankidje@hotmail.com"},
        {Id_cliente: 2, Nombre: "Luc", Apellido: "Ovi", Dni: 1111111, Fecha_nacimiento: "2000/02/21", Telefono: "11832335", Email: "luoviedo@hotmail.com"},
    }

    sala_cine := []Sala_cine{
        {Id_sala: 1, Nombre: "Pepe", Formato: "2d", Nro_filas: 10, Nro_butacas: 10, Capacidad_total: 100 },
        {Id_sala: 2, Nombre: "Argento", Formato: "3d", Nro_filas: 23, Nro_butacas: 12, Capacidad_total: 276 },
    }
    
    pelicula := []Pelicula{
        {Id_pelicula: 1, Titulo: "bttf", Duracion: "2hs", Director: "Spilberg", Origen: "yanki", Formato: "2d" },
        {Id_pelicula: 2, Titulo: "tlotr", Duracion: "3hs", Director: "nuse", Origen: "eeuu", Formato: "3d" },
    }

    funcion := []Funcion{
        {Id_funcion: 1, Id_sala: 232 , Fecha_inicio: "2025/07/23", Hora_inicio: "111", Fecha_fin: "222", Hora_fin: "333", Id_pelicula: 22, Butacas_disponibles:20 },
        {Id_funcion: 2, Id_sala: 221 , Fecha_inicio: "2025/03/25", Hora_inicio: "101", Fecha_fin: "202", Hora_fin: "303", Id_pelicula: 98, Butacas_disponibles:1 },
    }

    butaca_por_funcion := []Butaca_por_funcion{
        {Id_funcion: 1, Nro_fila: 22 , Nro_butaca: 12, Id_cliente: 444, Estado: "comprado"},
        {Id_funcion: 2, Nro_fila: 13 , Nro_butaca: 15, Id_cliente: 3423, Estado: "comprado"},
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


