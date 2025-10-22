//evita que los actores salgan del margen del mundo,
//en caso de ser IA les cambia la direccion para
//que no se quede rebotando intentando continuar,
//notese se usa la constante global margen por
//comodidad (en caso de querer cambiarla)

//argument0: instancia a operar (id)
//argument1: es inteligencia artificial (bool)

//todo sucedera dentro de la instancia que llama
with(argument0){
    if(x < m_margen){
        x = m_margen;
        if(argument1){
            direccion = irandom(359);}}
    else if(x > room_width - m_margen){
        x = room_width - m_margen;
        if(argument1){
            direccion = irandom(359);}}
    if(y < m_margen){
        y = m_margen;
        if(argument1){
            direccion = irandom(359);}}
    else if(y > room_height - m_margen){
        y = room_height - m_margen;
        if(argument1){
            direccion = irandom(359);}}}
