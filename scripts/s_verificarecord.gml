//verifica que se a superado el maximo puntaje guardado
//de ser asi se guardara inmediatamente, esto es para
//la modalidad por puntos obviamente
if(room == w_puntaje){
    if(o_control.puntos > o_control.record){
        audio_play_sound(a_triunfo,100,false);
        
        var aux;
        ini_open("configuracion.ini");
        
        //se codifica en base 64 por mas seguridad
        aux = base64_encode(string(o_control.puntos));
        ini_write_string("datos", "record", aux);
        
        //se crea clave encriptando en md5 con una cadena dada
        aux = md5_string_unicode(aux + "123456789");
        ini_write_string("datos", "hack_record", aux);
        
        ini_close();}}
