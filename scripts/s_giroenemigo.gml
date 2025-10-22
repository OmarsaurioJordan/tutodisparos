//el angulo de giro actual se actualiza +5 o -5
//para alcanzar el angulo deseado si esta desocupado
//sino, sera el punto de mira mx,my

//argument0: instancia a operar (id)
//argument1: angulo de giro actual (num)
//argument2: angulo final deseado (num)

var respuesta, aux;

if(argument0.estado == "desocupado"){
    respuesta = argument1;
    
    //con esta resta de angulos, obtendremos un valor
    //cercano a cero si los angulos son cercanos, pero
    //si es cercano por la derecha sera un numero poco
    //menor de 360 pues 360 = 0
    aux = s_sumangulos(respuesta, -argument2);
    if(aux < 10 or aux > 350){
        respuesta = argument2;}
    else if(aux < 180){
        respuesta -= 5;}
    else{
        respuesta += 5;}}
else{
    respuesta = point_direction(argument0.x, argument0.y, argument0.mx, argument0.my);}

return(respuesta);
//return: nuevo angulo actual en busca de angulo deseado (num)
