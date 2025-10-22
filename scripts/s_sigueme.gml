//se crea una alerta para llamar enemigos aliados cercanos

//argument0: instancia que invoca funcion (id)

//todo sucedera dentro de las instancias enemigas
with(o_contrario){
    //si no es quien hace el llamado no esta persiguiendo ni rastreando
    if(id!=argument0 and estado!="persigue" and estado!="rastrea"){
        
        //si esta cerca de quien llama 60% de la vision (puedes cambiarlo)
        if(point_distance(x, y, argument0.x, argument0.y) < m_visionenemigo * 0.6){
            //hay dos opciones, ir al mismo punto que tiene en mira el aliado alterado
            //o si hay obstaculos hacia dicho punto ir hacia el aliado
            
            //se verifica si hay obstaculos entre el y el punto en mira del aliado
            if(!collision_line(x, y, argument0.mx, argument0.my, o_bloque, true, true)){
                //el punto de mira se vuelve comun y se pasa a estado de
                //rastreo, seguramente vera al jugador si este no hulle
                mx = argument0.mx;
                my = argument0.my;
                estado = "rastrea";}
            
            //se verifica si hay obstaculos entre el y el aliado alterado
            else if(!collision_line(x, y, argument0.x, argument0.y, o_bloque, true, true)){
                //el punto de mira es el aliado y se pasa a estado de
                //seguimiento de aliado, seguramente vera al jugador si este no hulle
                mx = argument0.x;
                my = argument0.y;
                estado = "refuerzo";}}}}
