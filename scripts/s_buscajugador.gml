//rutina para buscar al jugador y pasar a modo persecucion

//argument0: instancia a operar (id)
//argument1: distancia de vision de quien busca (num)

//se inicia suponiendo que no se encontro (false)
var resultado, aux, xx, yy;
resultado = false;

//primero que todo verificar si existe almenos un jugador en el room
if(instance_exists(o_jugador)){
    //todo sucedera dentro de la instancia que llama
    with(argument0){
        
        //verifica que este a una distancia menor que la distancia de vision
        aux = point_distance(x,y,o_jugador.x,o_jugador.y);
        if(aux < argument1){
            
            //detecta al jugador si esta muy muy cerca, analiza todo el alrrededor
            //es como si oyera su presencia cercana. esto se hace simplemente
            //verificando que la distancia sea menor que 30% de la distancia de
            //vision, esto para nuestro caso (puedes variarla u omitirla)
            if(aux < argument1 * 0.3){
                //ademas se verifica con una linea que no haya bloques en el medio
                if(!collision_line(x, y, o_jugador.x, o_jugador.y, o_bloque, true, true)){
                    resultado = true;}}
            
            //verifica con una linea si entre el y el jugador hay algun obstaculo que
            //obstruya la visual, especificamente un obstaculo tipo bloque
            else if(!collision_line(x, y, o_jugador.x, o_jugador.y, o_bloque, true, true)){
                
                //pone un punto imaginario al frente de la visual y a la mitad de la
                //distancia de vision, esto con las funciones de descomposicion
                //trigonometrica, la posicion del punto puede variarse cambiando el
                //50% dado, otro valor aconsejable es usar el 100% es decir aux=argument1
                aux = argument1 * 0.5;
                xx = x + lengthdir_x(aux, giro);
                yy = y + lengthdir_y(aux, giro);
                
                //verifica si el jugador esta en un circulo alrededor de dicho punto donde
                //el radio es la mitad de la visual para nuestro caso, imaginese que es como
                //si se intersectaran dos circulos, dicha interseccion es donde detectara
                if(point_distance(o_jugador.x, o_jugador.y, xx, yy) < aux){
                    resultado = true;}}}
        
        //en caso afirmativo pasar a estado de persecucion y localizar punto de mira
        if(resultado){
            estado = "persigue";
            mx = o_jugador.x;
            my = o_jugador.y;}}}

return(resultado);
//return: verdadero si detecto al jugador (bool)

//notas:
//quiza este sea el script mas importante de la IA, hay muchas formas diferentes de hacerlo
//una de ellas es usando el producto punto entre los vectores de mira del enemigo y el vector
//director del enemigo hacia el jugador (normalizados)

//otra posibilidad es cambiar la collision_circle por:
//if(point_distance(o_jugador.x,o_jugador.y,xx,yy)<aux){
//esto hace un poco mas rapido y generico el algoritmo pues al fin y al cabo detectar
//colision con circulos es facil y en este caso no involucramos el radio del jugador

//el 50% de la distancia de vision puede variarse preferiblemente entre 50% y 100%
//siendo este ultimo el caso de la interseccion de dos circulos de igual radio, cosa
//que resulta en una vision mas realista para los enemigos (debe cambiar el draw del debug)

//en juegos 3D generalmente a la colision de linea se le llama ray-casting
