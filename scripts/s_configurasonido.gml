//este es el modelo lineal de sonido que tiene GMS, para otros vease la referencia GMS
audio_falloff_set_model(audio_falloff_linear_distance_clamped);

ini_open("configuracion.ini");

//el motor de audio tiene varios canales, en este caso se escogieron 100, es decir
//pueden sonar 100 sonidos a la vez, sobra decir que a mas canales mas se exige al pc
//para este caso se pone la opcion de modificar el numero manualmente desde el archivo ini
audio_channel_num(real(ini_read_string("config", "canales_sound", "100")));

//cuando se ejecuta el juego la primera vez, nos encargamos de que se cree la key en el ini
//para que el jugador avanzado o nosotros mismos podamos modificarlo facilmente, por eso
//no se aplica el paso a codigo base 64
if(!ini_key_exists("config", "canales_sound")){
    ini_write_string("config", "canales_sound", "100");}

//cerramos ini
ini_close();
