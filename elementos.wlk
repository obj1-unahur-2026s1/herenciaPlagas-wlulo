import plagas.*
class Hogar {
  var mugre
  const confort
  method esBueno(){
    return mugre <= confort / 2
  }
  method recibirAtaqueDe(unaPlaga){
    mugre += unaPlaga.nivelDeDaño()
  }
}
class Huerta{
  var produccion
  method esBueno(){
    return produccion > nivelCosecha.valor()
  }
  method recibirAtaqueDe(unaPlaga){
    produccion -= unaPlaga.nivelDeDaño() * 0.1 + 
    if(unaPlaga.transmiteEnfermedad()){
      10
    }
    else{
      0
    }
  }
}
class Mascota{
  var salud
  method esBueno(){
    return salud > 250
  }
  method recibirAtaqueDe(unaPlaga){
    if(unaPlaga.transmiteEnfermedad()){
      salud -= unaPlaga.nivelDeDaño()
    }
  }
}

class Barrio{
  const elementos = []
  method esCopado(){
    return self.cantElementosBuenos() > elementos.size() / 2
  }
  method cantElementosBuenos(){
    return elementos.count({e=>e.esBueno()})
  }
}

object nivelCosecha{
  var property valor = 10
  method valor(){
    return valor
  }
}