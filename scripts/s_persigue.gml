//argument0: instancia a operar (id)
//argument1: distancia de vision (num)
//argument2: velocidad desplazamiento (num)

if(!s_buscajugador(argument0, argument1)){
    //si no ve jugador pasa a estado de rastreo
    argument0.estado = "rastrea";}
else{
    //llama refuerzos
    s_sigueme(argument0);
    
    //todo sucedera dentro de la instancia que llama
    with(argument0){
        var distancia, aux;
        distancia=point_distance(x,y,o_jugador.x,o_jugador.y);
        
        //analiza si puede disparar:
        //verifica si tiene municion y no estan activos los temporizadores entretiros y recarga
        if(municion>0 and reloj_entretiros==-1 and reloj_recarga==-1){
            
            //verifica si no hay un enemigo (aliado) en el medio,
            //esto para evitar una chorrera de balas cuando haya muchos, lo hace
            //con una colision de linea igual que en el script de buscajugador
             if(!collision_line(x, y, mx, my, o_contrario, true, true)){
                
                aux = instance_create(x, y, o_proyectilcontrario);
                //se agrega algo de aleatoriedad (descache) a la direccion de disparo
                aux.direction = point_direction(x, y, mx, my) + choose(-1, 1) * irandom(m_descache);
                //si es monstruo se cambia una variable del proyectil para
                //que este se vea de color negro:
                if(object_index == o_monstruo){
                    aux.clase = 1;}
                //restamos municion y verifica si pasa a preparar otro tiro o recargar
                municion -= 1;
                if(municion == 0){
                    reloj_recarga = 0;}
                else{
                    reloj_entretiros = 0;}}}
        
        //ya vimos el disparo, ahora nos ocupa el movimiento del enemigo:
        //tenemos tres zonas de movimiento: muy cerca al jugador, en el medio y
        //alejado del jugador. el ultimo caso sucede si la distancia es mayor
        //que 3/4 es decir 75% (puedes cambiarlo), alli la direccion
        //sera hacia el jugador, acercarse
        if(distancia > argument1 * 0.75){
                direction = point_direction(x, y, mx, my)}
        
        //el primer caso supone que la distancia sea menor que 1/4 es decir 25%
        //(puedes cambiarlo), alli la direccion sera inversa al jugador, alejarse
        else if(distancia < argument1 * 0.25){
                direction = point_direction(mx, my, x, y)}
        
        //sino, estara en un punto medio ideal para el combate y se movera para
        //los lados dando mas complejidad a la lucha, esto se hace aprovechando
        //la existencia de la variable direccion que cambia con el reloj de
        //cambio de movimiento, como dicho cambio es aleatorio entonces puede
        //tener valores pares o impares, en base a esto definiremos dos casos:
        //moviendose hacia la derecha o izquierda.
        //a la direccion de mira se le suma o resta 80 grados para cada caso y
        //tambien se agrega aleatoriedad para que el movimiento no sea tan
        //tangencial al circulo respecto al jugador
        else{
            if(frac(direccion * 0.5) == 0){
                direction = point_direction(x, y, mx, my) + 80 + choose(-1, 1) * irandom(30);}
            else{
                direction = point_direction(x, y, mx, my) - 80 + choose(-1, 1) * irandom(30);}}
        
        //lo anterior eran definiciones de movimiento, aqui es donde realmente se mueve
        //usando correccion delta_time y descomposicion trigonometrica
        aux = delta_time * m_constante * argument2;
        x += lengthdir_x(aux, direction);
        y += lengthdir_y(aux, direction);}}

//notas:
//este es quiza el segundo mas importante script de la IA pues define el combate
//por ello hay muchas formas de hacerlo, unas mas optimas que otras

//el caso de mayor distancia respecto al jugador hace un acercamiento lineal, cosa que
//da facilidad de matar al enemigo mientras el jugador hulle de el. esto se puede
//corregir agregando algo similar al caso de distancia media o algo mas complejo
