object gerente {
  method neto() = 15000
}

object cadete {
  method neto() = 20000
}
object vendedor {
  var tieneAumento = false
  
  method activarAumentoPorMuchasVentas() {
    tieneAumento = true
  }
  
  method desactivarAumentoPorMuchasVentas() {
    tieneAumento = false
  }
  
  method neto() {
    return if (tieneAumento) 16000 * 1.25 else 16000
  }
}

object medioTiempo {
  var property categoriaBase = gerente 
  
  method neto() {
    return categoriaBase.neto() / 2
  }
}


object porcentaje {
  method valor(empleado) = empleado.sueldoNeto() * 0.1
}
object montoFijo {
  method valor(empleado) = 800
}

object bonoNulo {
  method valor(empleado) = 0
}
object normal {
  method valor(empleado) {
    return if (empleado.faltas() == 0) 2000 
           else if (empleado.faltas() == 1) 1000 
           else 0
  }
}

object ajuste {
  method valor(empleado) {
    return if (empleado.faltas() == 0) 100 else 0
  }
}

object demagogico {
  method valor(empleado) {
    return if (empleado.sueldoNeto() < 18000) 500 else 300
  }
}

object pepe {
  var property categoria = gerente
  var property bonoResultados = bonoNulo
  var property bonoPresentismo = bonoNulo
  var property faltas = 0
  
  method sueldoNeto() = categoria.neto()
  
  method sueldo() {
    return self.sueldoNeto() + bonoResultados.valor(self) + bonoPresentismo.valor(self)
    }
}

object moria {
  var property categoria = gerente
  var property bonoResultados = bonoNulo
  
  
  method sueldoNeto() = categoria.neto() * 1.3

  method sueldo() {
    return self.sueldoNeto() + bonoResultados.valor(self)
  }
}

object roque {
  var property bonoResultados = bonoNulo
  
  method sueldoNeto() = 28000
  
  method sueldo() {
    return self.sueldoNeto() + bonoResultados.valor(self) + 9000
  }
}

object ernesto {
  var property companiero = pepe 
  var property bonoPresentismo = bonoNulo
  
  method sueldoNeto() = companiero.sueldoNeto()
  
  method faltas() = 0
  
  method sueldo() {
    return self.sueldoNeto() + bonoPresentismo.valor(self)
  }
}