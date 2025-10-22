//este script maneja la evolucion con el tiempo de variables
//internas de los actores, animacion, regeneracion, disparo,
//recarga, cambio de movimiento. todo usando delta_time que
//es el tiempo transcurrido entre el step anterior y este

//argument0: instancia a operar (id)
//argument1: velocidad entretiros (num)
//argument2: velocidad recarga (num)
//argument3: maxima municion (num)
//argument4: maxima vida (num)
//argument5: regenerar vida (bool)
//argument6: cambio movimiento IA (bool)

//todo sucedera dentro de la instancia que llama
with(argument0){
    
    //reloj de animacion
    //animacionpasos es la constante global de la velocidad
    //de animacion, entre mayor mas lenta sera esta
    if(reloj_paso < m_animacionpasos){
        //constante es para disminuir la dimension de delta_time
        //y acercarlo un poco a rango de segundos
        reloj_paso += delta_time * m_constante;}
    else{
        //devolver a 0 el contador para reiniciarlo
        reloj_paso = 0;
        //recuerdese que son 4 imagenes en la animacion
        //por lo que paso va de 0 a 3
        if(paso == 3){
            paso = 0;}
        else{
            paso += 1;}}
    
    //reloj entre disparos
    //en -1 un reloj estara desactivado, por eso se confirma
    //primero que todo que este activado, en este juego tras
    //disparar se activara y mientras este asi no permitira
    //que se hagan mas disparos
    if(reloj_entretiros != -1){
        if(reloj_entretiros < argument1){
            reloj_entretiros += delta_time * m_constante;}
        else{
            reloj_entretiros = -1;}}
    
    //reloj recarga
    //en este juego mientras se este recargando, este reloj
    //estara activo
    if(reloj_recarga != -1){
        //observese todos los relojes tienen la misma estructura
        //verificacion de limite y segun ello aumento o ejecucion
        //de acciones
        if(reloj_recarga < argument2){
            reloj_recarga += delta_time * m_constante;}
        else{
            //al finalizar aumentara la municion en 1
            municion += 1;
            //y repetira hasta llenarla toda, por ello se necesita
            //como argumento el limite de municion
            if(municion == argument3){
                //reloj apagado
                reloj_recarga = -1;}
            else{
                //reloj reiniciado
                reloj_recarga = 0;}}}
    
    //si se regenera vida, se usara este reloj
    if(argument5){
        if(reloj_regeneracion != -1){
            //hay dos constantes, una es la espera (mayor) para iniciar
            //la regeneracion, esto es por ejemplo tras recivir un impacto
            //la otra es una espera (menor) entre regeneracion de puntos
            //de salud sin haber sido golpeado entre ellos
            if(reloj_regeneracion < m_esperaregenera + m_regenera){
                reloj_regeneracion += delta_time * m_constante;}
            else{
                //al finalizar aumentara la vida en 1
                vida += 1;
                //y repetira hasta llenarla toda, por ello se necesita
                //como argumento el limite de vida
                if(vida < argument4){
                    //reloj reiniciado, pero desde esperaregenera, lo que
                    //significa que ya recorrio ese tiempo y debe aumentar
                    //entonces solo el valor dado por regenera
                    reloj_regeneracion = m_esperaregenera;}
                else{
                    //reloj apagado
                    reloj_regeneracion = -1;}}}}
    
    //si es una IA debera cambiar de movimientos cada cierto tiempo
    if(argument6){
        //el reloj tiene como limite la variable movimiento, no es constante
        //por que cambiara en ejecucion para ser impredecible
        if(reloj_movimiento < movimiento){
            reloj_movimiento += delta_time * m_constante;}
        else{
            //siempre se reinicia el reloj
            reloj_movimiento = 0;
            //al finalizar conteo se elije nuevo valor aleatorio de variable movimiento
            //la constante con el mismo nombre es el valor medio posible, luego la funcion
            //choose define si se le suma o se le resta un valor aleatorio entero
            //que puede estar entre 0 y la mitad de la constante movimiento.
            //decimos que entonces la variable queda entre 0.5 y 1.5 x const. movimiento
            movimiento = m_movimiento + choose(-1, 1) * irandom(m_movimiento * 0.5);
            //para dar un efecto de movimiento sin cambios bruscos de direccion
            //se mira primero si esta andando (carrera true) o no
            if(carrera){
                //hay 1/4 de posibilidad de pasar a no andar
                carrera = choose(true, true, true, false);
                //al andar se suma (o resta) a la direccion un angulo aleatorio
                //en este caso un entero entre 0 y 45
                direccion += choose(-1, 1) * irandom(45);}
            else{
                //hay 1/3 de posibilidad de pasar a andar
                carrera = choose(false, false, true);
                //como esta quieto, puede arrancar hacia cualquier lado 360 grados
                direccion = irandom(359);}}}}

//notas:
//la m_constante puede no utilizarse ahorrando asi muchas operaciones multiplicacion
//para ello traz quitarla se multilican las constantes de tiempo por el inverso de m_constante

//si un lenguaje no tiene choose se utiliza por ejemplo para el ultimo cambio de direccion
//direccion += irandom(90) - 45;

//puedes cambiar el rango de animacion de la variable paso, por ejemplo en isometrico
//usualmente uso la imagen 0 como quieto y las proximas 4 para mover, supongamos que
//fueran 6 para mover, quedaria asi:
//if(paso==6){paso=1;}else{paso+=1;}

//todos los relojes de este script pueden haber sido hechos con las alarmas del objeto
//y funcionaria bien para casos simples, pero el tiempo real variaria de un pc a otro
//o dependiendo de si se pone lento el juego, usar delta_time garantiza precision temporal.
//ademas que como los hacemos aqui son directamente afectados por la pausa
