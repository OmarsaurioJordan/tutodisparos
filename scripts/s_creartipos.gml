var xx, yy, aux;
//cada 20 puntos se creara un monstruo
if(frac(o_control.puntos * 0.05) == 0 and o_control.puntos != 0){
    do{
        xx=m_margen+irandom(room_width-2*m_margen);
        yy=m_margen+irandom(room_height-2*m_margen);}
    until(!place_meeting(xx,yy,o_bloque));
    aux=instance_create(xx,yy,o_nuevoenemigo);
    aux.esmonstruo=true;}
else{
    //sino se crearan dos enemigos comunes:
    repeat(2){
        do{
            xx=m_margen+irandom(room_width-2*m_margen);
            yy=m_margen+irandom(room_height-2*m_margen);}
        until(!place_meeting(xx,yy,o_bloque));
        instance_create(xx,yy,o_nuevoenemigo);}}
