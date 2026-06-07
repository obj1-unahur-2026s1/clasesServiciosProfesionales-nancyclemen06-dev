
class Universidad {

  const property honorarios
  const property provincia 
}

class ProfesionalesVinculados {
  const property universidad

  method honorarios(hora) {
    return universidad.honorarios()
  }

  method provinciasTrabajables() {
    return [universidad.provinicia()]
  }
}

class ProfesionalesLitoral {
  const property universidad

  method honorarios() {
    return 3000
  }

  method provinciasTrabajables() {
    return ["Entre Ríos" , "Santa Fe" , "Corrientes"]
  }
}

class ProfesionalesLibres { 
  var property honorarios
  const property provinciasTrabajables  
}

class EmpresaServicios {
  const profesionales = []
  const honorarios 

  method honorarios(){
    return honorarios
  }

  method contratarProfesional(profesional){
    return profesional.add(profesional)
  }

  method cantidadProfesionalesEstudiaronEn(universidad){
    return profesionales.count({p => p.universidad() == universidad})
  }

  method profesionalesCaros() {
    return profesionales.filter({p => p.honorarios() > self.honorarios()})
  }

  method universidadesSinRepetir(){
    return self.universidadesProfesionalesRepetidas().asSet()
  }

  method universidadesProfesionalesRepetidas(){
    return profesionales.map({p => p.universidad()})
  }

  method esDeGenteAcotada(){
    return profesionales.all({p => p.provinciasTrabajables().size() <= 3})
  }
}