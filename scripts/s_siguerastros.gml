//argument0: instancia a operar (id)
//argument1: distancia de vision (num)
//argument2: velocidad desplazamiento (num)

if(!s_buscajugador(argument0, argument1)){
    //si no vio ningun jugador
    //todo sucedera dentro de la instancia que llama
    with(argument0){
        
        //verifica si esta muy lejos del ultimo punto donde
        //vio al jugador, de ser asi va para alla
        if(point_distance(x, y, mx, my) > 10){
            var aux;
            direction = point_direction(x, y, mx, my);
            aux = delta_time * m_constante * argument2;
            x += lengthdir_x(aux, direction);
            y += lengthdir_y(aux, direction);}
        //sino, pasa a no rastrear nada
        else{
            estado = "desocupado";}}}
