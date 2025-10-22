//el angulo de giro actual se actualiza +5 o -5
//para alcanzar el angulo deseado

//argument0: angulo de giro actual (num)
//argument1: angulo final deseado (num)

var respuesta, aux;
respuesta = argument0;

//con esta resta de angulos, obtendremos un valor
//cercano a cero si los angulos son cercanos, pero
//si es cercano por la derecha sera un numero poco
//menor de 360 pues 360 = 0
aux = s_sumangulos(respuesta, -argument1);
if(aux < 10 or aux > 350){
    respuesta = argument1;}
else if(aux < 180){
    respuesta -= 5;}
else{
    respuesta += 5;}

return(respuesta);
//return: nuevo angulo actual en busca de angulo deseado (num)
