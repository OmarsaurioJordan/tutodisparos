//argument0: instancia a operar (id)
//argument1: distancia de vision (num)
//argument2: velocidad desplazamiento (num)
//argument3: maxima municion (num)

if(!s_buscajugador(argument0, argument1)){
    //si no a encontrado jugador
    //todo sucedera dentro de la instancia que llama
    with(argument0){
        
        //carrera dira si esta en movimiento o quieto
        if(carrera){
            //este movimiento varia aleatoriamente con el reloj de movimiento
            var aux;
            aux= delta_time * m_constante * argument2;
            direction = direccion;
            x += lengthdir_x(aux, direction);
            y += lengthdir_y(aux, direction);
            
            //recargara si la municion esta incompleta y estan apagados los
            //temporizadores de recarga y entretiros
            if(municion < argument3){
                if(reloj_entretiros == -1 and reloj_recarga == -1){
                    reloj_recarga = 0;}}}
        
        //esto ultimo no es realmente necesario
        mx=x;
        my=y;}}
