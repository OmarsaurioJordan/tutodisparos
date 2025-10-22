//chequeara si la cantidad de muertos es igual a la cantidad
//maxima de enemigos al inicio del room
//esto es para el juego en modalidad aventura (eliminar a todos)
if(o_control.puntos >= o_control.maximos){
    audio_play_sound(a_triunfo, 100, false);
    
    //se guardara el progreso en el archivo de configuracion ini
    var aux;
    ini_open("configuracion.ini");
    
    //el nuevo valor de avance sera el numero que tiene
    //al final el nombre del room actual, por ello se nombraron
    //los rooms de niveles con numeros al final
    //ademas se codifica en base 64 para mas seguridad
    aux = base64_encode(string_digits(room_get_name(room)));
    
    ini_write_string("datos", "avance", aux);
    
    //se guarda un valor encriptado para evitar hackeos, mire
    //que se usa la misma cadena "123..." que en el script cargadatos
    //dicha cadena solo la debe conocer el programa
    aux = md5_string_unicode(aux + "123456789");
    
    ini_write_string("datos","hack_avance",aux);
    
    ini_close();
    
    //se pasa al siguiente mundo o al menu si se esta en el ultimo
    if(room == w_nivel3){
        room_goto(w_menu);}
    else{
        room_goto_next();}}
