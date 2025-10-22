//cuenta los enemigos poderosos que hay vivos incluso
//si no han salido de el objeto semilla "nuevoenemigo"
var respuesta;
respuesta = 0;

//aunque se itere confirmando la vida de todos los monstruos
//la variable respuesta es local al script y no a ellos
with(o_monstruo){
    if(vida > 0){
        respuesta += 1;}}

with(o_nuevoenemigo){
    if(esmonstruo){
        respuesta += 1;}}

return(respuesta);
//return: cantidad de monstruos latentes (num)
