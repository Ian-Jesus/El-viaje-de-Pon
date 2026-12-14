# El viaje de Pon
Mini Juego de Pon y Pin: te mueves con una nave de izquierda a derecha disparando a meteoritos y/o enemigos

# Pon y Pin
Son personajes de un [proyecto de tesis](https://proyectodetesis2026.blogspot.com/?m=1), en busqueda de inspiración para hacer minijuegos en 2D solicite permiso a una de las participantes de la tesis para usar sus personajes en el juego, como esto es un proyecto GNU-v3 quiero aclarar que lo 

## Capa y Mascara
####  El * es para decir que hay cambio de estado:
#### - Si esta antes (\*X) todavia no lo activamos y se activa con alguna señal u otro
#### - Si esta despues (X\*) quiere decir que se desactiva luego con alguna señal u otro.
Las áreas son para detectar daño y los personajes en si colisiones sin daño
|Objeto|C1|C2|C3|C4|M1|M2|M3|M4|
|---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
|Pon|X||||||X||
|__AreaPon||||||X|||
|Bala|X||||||
|Enemigo1||X|||||X||
|__AreaEnemigo1|||||X|||| 
|Enemigo2||X|||||X||
|__AreaEnemigo2|||||\*X|||X|
|BalaEnemigo2||X|||||X||
|Invocador||X|||||X||
|Muros|||X||||||
|DrMedusa||X|||||X||
|Tentaculo||X|||||||
|Bomba||X|||X||||
|__AreaBomba|||||X||||
|__Paraguas|||||X||||
## Grupos
**jugador:** Pon
**enemigo:** Invocador
**inmune:** AreaInmuneE2


## Siguientes push
-
