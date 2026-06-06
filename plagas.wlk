import elementos.*
class Plaga{
  var poblacion

  method condicionAdicional()
  method nivelDeDaño
  method atacar(unElemento){
    unElemento.recibirAtaqueDe(self)
    poblacion = poblacion * 1.1
  }
  method transmiteEnfermedad(){
    return poblacion >= 10
 }
}

class Cucarachas inherits Plaga{
    var peso
    override method nivelDeDaño(){
        return poblacion * 0.5
    }
    override method condicionAdicional(){
        return peso >= 10
    }
    override method atacar(unElemento){
        super(unElemento)
        peso += 2
    }
}   
class Pulgas inherits Plaga{
    override method nivelDeDaño(){
        return poblacion * 2
    }
    override method condicionAdicional(){
        return true
    }
}

class Garrapatas inherits Pulgas{
    override method atacar(unElemento){
        unElemento.recibirAtaqueDe(self)
        poblacion = poblacion * 1.2
    }
}

class Mosquitos inherits Plaga{
    override method nivelDeDaño(){
        return poblacion
    }
    override method condicionAdicional(){
        return poblacion % 3 == 0
    }
}