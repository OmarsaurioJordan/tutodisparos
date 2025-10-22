//movimiento del jugador controlado por teclado,
//hay muchas formas de hacer esto

//argument0: instancia a operar (id)
//argument1: velocidad desplazamiento (num)

//todo sucedera dentro de la instancia que llama
with(argument0){
    var aux;
    //suponemos de inicio que algo se pulso
    aux = true;
    
    //se verifican las posibles combinaciones de teclas
    if(keyboard_check(vk_up)){
        if(keyboard_check(vk_right)){
            direction = 45;}
        else if(keyboard_check(vk_left)){
            direction = 135;}
        else{
            direction = 90;}}
    else if(keyboard_check(vk_down)){
        if(keyboard_check(vk_right)){
            direction = 315;}
        else if(keyboard_check(vk_left)){
            direction = 225;}
        else{
            direction = 270;}}
    else if(keyboard_check(vk_right)){
        direction = 0;}
    else if(keyboard_check(vk_left)){
        direction = 180;}
    else{
        //si nada se undio
        aux = false;}
    
    //si algo fue pulsado entonces hay movimiento
    //mire que se usa delta_time para precision temporal
    //y argument1 es la velocidad del personaje
    if(aux){
        aux = delta_time * m_constante * argument1;
        //las funciones aqui son una descomposicion trigonometrica
        //dada una distancia y un angulo se hallan las componentes
        //x,y que pueden asignarse al x,y del personaje
        x += lengthdir_x(aux, direction);
        y += lengthdir_y(aux, direction);}}
