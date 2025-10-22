//se checkean colisiones entre circulos, son las mas simples
//junto con las de rectangulos, la normal de colision se
//halla de una forma simple e imprecisa

//argument0: instancia a operar (id)
//argument1: es inteligencia artificial (bool)

//todo sucedera dentro de la instancia que llama
var resultado, aux;
with(argument0){
    //checkeo primero si colision con el escenario
    //recordemos todos los objetos solidos estaticos del
    //escenario tendran como clase padre a bloque
    //si hay colision, aux sera la instancia bloque involucrada
    aux = instance_place(x, y, o_bloque);
    if(aux){
        resultado = false;
        //la direccion sera del centro del bloque hacia el actor
        //es decir la normal del circulo de colision del bloque
        //luego se mueve el actor con velocidad "rebote" dando
        //la impresion de que es repelido por el bloque, esto
        //puede generar una vibracion si se insiste en ir hacia el
        //pero garantiza dinamismo (no atasques entre instancias)
        direction = point_direction(aux.x, aux.y, x, y);
        x += lengthdir_x(m_rebote, direction);
        y += lengthdir_y(m_rebote, direction);
        //en caso de ser una IA debemos cambiar la variable direccion
        //pues esta gobierna el movimiento autonomo aleatorio
        //de no hacerse quedara rebotando contra el bloque
        if(argument1){
            direccion = irandom(359);}}
    else{
        //sino, se repite el mismo procedimiento pero con los objetos
        //tipo movil que son la clase padre de todos los actores como
        //jugadores, NPCs, enemigos IAs. notese este script da
        //prioridad a la colision con solidos
        aux = instance_place(x, y, o_movil);
        if(aux){
            resultado = false;
            direction = point_direction(aux.x, aux.y, x, y);
            x += lengthdir_x(m_rebote, direction);
            y += lengthdir_y(m_rebote, direction);}
        else{
            //sino entonces no habra colisionado con nada
            resultado = true;}}}

return(resultado);
//return: verdadero si No se hizo colision (bool)

//nota:
//este script es muy basico y usado para objetos que tengan caja
//de colision circular, funciona con cualquier caja pero dara resultados
//malucos en por ejemplo un muro largo rectangular de una pieza
//se recomienda usar el sistema de colision de GMs o el Box2D tambien
//incluido en GMS para mejores colisiones
