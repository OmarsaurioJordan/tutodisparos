//las variables globales pueden ser ascedidas desde cualquier instancia o script
globalvar huellas, vapores, tipohuella, tipovapor_rojo, tipovapor_azul, tipovapor_negro;

//dos sistemas de particulas, uno encargado de las huellas y otro de
//los rastros que dejan los proyectiles, los valores de profundidad usados
//pueden verse en el archivo rtf "Game Information"
huellas = part_system_create();
part_system_depth(huellas, 10);

vapores = part_system_create();
part_system_depth(vapores, 8);

//configuracion huellas
tipohuella = part_type_create();
part_type_shape(tipohuella, pt_shape_cloud);
part_type_scale(tipohuella, 0.4, 0.4);
part_type_speed(tipohuella, 0, 0, 0, 0);
part_type_gravity(tipohuella, 0, 0);
part_type_color_rgb(tipohuella, 160, 170, 170, 180, 110, 120);
part_type_alpha2(tipohuella, 0.7, 0.1);
part_type_life(tipohuella, room_speed * 9, room_speed * 9);

//configuracion rastro proyectil rojo
tipovapor_rojo = part_type_create();
part_type_shape(tipovapor_rojo, pt_shape_smoke);
part_type_scale(tipovapor_rojo, 0.2, 0.2);
part_type_speed(tipovapor_rojo, 0, 0, 0, 0);
part_type_gravity(tipovapor_rojo, 0, 0);
part_type_color_rgb(tipovapor_rojo, 220, 230, 130, 140, 60, 70);
part_type_alpha2(tipovapor_rojo, 0.6, 0.1);
part_type_life(tipovapor_rojo, room_speed * 1.5, room_speed * 1.5);

//configuracion rastro proyectil azul
tipovapor_azul = part_type_create();
part_type_shape(tipovapor_azul, pt_shape_smoke);
part_type_scale(tipovapor_azul, 0.2, 0.2);
part_type_speed(tipovapor_azul, 0, 0, 0, 0);
part_type_gravity(tipovapor_azul, 0, 0);
part_type_color_rgb(tipovapor_azul, 90, 100, 170, 180, 190, 200);
part_type_alpha2(tipovapor_azul, 0.6, 0.1);
part_type_life(tipovapor_azul, room_speed * 1.5, room_speed * 1.5);

//configuracion rastro proyectil negro
tipovapor_negro = part_type_create();
part_type_shape(tipovapor_negro, pt_shape_smoke);
part_type_scale(tipovapor_negro, 0.2, 0.2);
part_type_speed(tipovapor_negro, 0, 0, 0, 0);
part_type_gravity(tipovapor_negro, 0, 0);
part_type_color_rgb(tipovapor_negro, 80, 90, 80, 90, 80, 90);
part_type_alpha2(tipovapor_negro, 0.6, 0.1);
part_type_life(tipovapor_negro, room_speed * 1.5, room_speed * 1.5);

//nota:
//ver referencia GMS para entender configuracion particulas
