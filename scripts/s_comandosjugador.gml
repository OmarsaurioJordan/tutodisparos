//disparo y recarga del jugador con teclado

//argument0: instancia a operar (id)
//argument1: maxima municion (num)

//todo sucedera dentro de la instancia que llama
with(argument0){
    //para disparar
    if(mouse_check_button(mb_left)){
        //debe tener municion y estar desactivados sus relojes de entretiro y recarga
        if(municion > 0 and reloj_entretiros == -1 and reloj_recarga == -1){
            
            //entonces se crea el proyectil y se le asigna la direccion desde
            //el personaje hasta el mouse, luego se resta 1 a municion
            aux = instance_create(x, y, o_proyectiljugador);
            aux.direction = point_direction(x, y, mouse_x, mouse_y);
            municion -= 1;
            
            //decide si prepararse para lanzar otra o pasar a modo recarga, es decir
            //decide que temporizador encender, si recargar o esperar para poder lanzar
            if(municion == 0){
                reloj_recarga = 0;}
            else{
                reloj_entretiros = 0;}}}
    
    else if(mouse_check_button_released(mb_right)){
        //recarga municion solo si es inferior a la mitad y estan desactivados los relojes
        //de entretiro y recrga, lo que hace es activar el temporizador correspondiente
        if(municion <= argument1 * 0.5 and reloj_entretiros == -1 and reloj_recarga == -1){
            reloj_recarga = 0;}}}
