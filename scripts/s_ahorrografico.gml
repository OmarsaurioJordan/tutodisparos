//esta funcion pone en visible solo a los bloques o moviles que esten cerca a la view
//asi se evita dibujar innecesariamente cosas que no se van a ver.
//wv y hv evitan estar hallando la ubicacion del centro de la view en cada instanica
var wv, hv;
wv = view_xview[0] + view_wview[0] * 0.5;
hv = view_yview[0] + view_hview[0] * 0.5;

//se mide la distancia desde el centro de la view hasta la posicion de la instancia
//y se compara con el largo (horizontal) de la view, lo que traduce en una gran
//circunferencia entorno al centro de la view
with(o_bloque){
    if(point_distance(wv, hv, x, y) > view_wview[0]){
        visible = false;}
    else{
        visible = true;}}

with(o_movil){
    if(point_distance(wv, hv, x, y) > view_wview[0]){
        visible = false;}
    else{
        visible = true;}}

//nota:
//esto se puede hacer con forma de rectangulo, haciendo cuatro comparaciones
