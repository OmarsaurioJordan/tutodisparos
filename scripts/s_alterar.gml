//argument0: punto x del disturbio (num)
//argument1: punto y del disturbio (num)
//argument2: angulo direccion origen del disturbio (num)

var xx, yy;

//todo sucedera dentro de las instancias enemigas
with(o_contrario){
    //verificar estados de desocupe o alteracion
    if(estado == "desocupado" or estado == "alterado"){
        
        //si la bala cayo en el rango de vision
        if(point_distance(x, y, argument0, argument1) < m_visionenemigo){
            
            //y no hay obstaculos entre ese lugar y el enemigo que oye
            if(!collision_line(x, y, argument0, argument1, o_bloque, true, true)){
                //hay dos opciones, ir al lugar donde cayo la bala o mejor, ir
                //al lugar desde donde se supone provino la bala
                
                //se crea un punto imaginario en el lugar donde se supone
                //fue creado el proyectil (aproximadamente), esto usando
                //descomposicion trigonometrica
                xx = argument0 + lengthdir_x(m_visionenemigo, argument2);
                yy = argument1 + lengthdir_y(m_visionenemigo, argument2);
                
                //se evalua si el camino entre el oyente y el punto es libre
                //para poder ir al lugar donde provino el proyectil
                if(!collision_line(x, y, xx, yy, o_bloque, true, true)){
                    mx = xx;
                    my = yy;}
                else{
                    //de no ser asi, se ira al punto donde cayo el proyectil
                    mx = argument0;
                    my = argument1;}
                
                //el enemigo se pone en alerta
                estado = "alterado";
                //se limita el punto de destino para no quedar en un loop
                //intentando salirse del marco del mundo
                if(mx < m_margen){
                    mx = m_margen;}
                else if(mx > room_width - m_margen){
                    mx = room_width - m_margen;}
                if(my < m_margen){
                    my = m_margen;}
                else if(my > room_height - m_margen){
                    my = room_height - m_margen;}}}}}
