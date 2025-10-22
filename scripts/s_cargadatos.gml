//este archivo ini tendra toda la configuracion del programa,
//tiene datos protegidos por encriptacion md5
var aux;
ini_open("configuracion.ini");

//traz abrir el .ini se lee el record y se genera el codigo md5 usando
//una cadena de texto "123456789" que solo el programa conoce
//ojo: encriptacion md5 no guarda el dato, solo genera un codigo irreversible
aux = md5_string_unicode(ini_read_string("datos", "record", "MA==") + "123456789");

//se verifica que este codigo coincida con el guardado en el archivo
//para ver si el usuario no manipulo el dato llamado record
if(aux == ini_read_string("datos", "hack_record", "")){
    //de ser asi se asigna el valor de record a la variable con el mismo nombre
    //se aclara lo siguiente:
    
    //utilizo generalmente strings en los ini para evitar basura en datos decimales
    //si guardo 1 me pondra 1.000000 y eso es memoria en el ini, por eso uso strings
    //que deben ser llevadas a real nuevamente (en caso de valores numericos claro)
    
    //por otra parte, se recomienda guardar datos en codigo base 64 para que
    //sean dificiles de leer y manipular por personas, por eso default "MA==" es "0"
    
    //en el codigo anterior de confirmacion no se decodifico la base 64 dado que
    //es recomendable encriptar md5 con la misma para que sea mucho mas seguro
    o_control.record = real(base64_decode(ini_read_string("datos", "record", "MA==")));}

//se hace lo mismo para el valor de avance y en este caso usamos la misma cadena "1234..."
aux = ini_read_string("datos", "avance", "MA==");
if(md5_string_unicode(aux + "123456789") == ini_read_string("datos", "hack_avance", "")){
    o_control.avance = real(base64_decode(aux));}

//cerramos el ini
ini_close();

//notas:
//lo anterior se puede hacer sin la base 64 para mas simplicidad, pero menos seguridad
//cualquier cambio en este script debe hacerse en conjunto con los scripts que escriben el ini
