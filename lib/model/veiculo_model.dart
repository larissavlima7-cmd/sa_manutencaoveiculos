class Veiculo{
  int? id;
  String marca;
  String modelo;
  int ano;
  String placa;
  int kmInicial;

  //constructor 
  Veiculo({this.id, required this.marca, required this.modelo, required this.ano,
  required this.placa, required this.kmInicial});

//mapeamento: para o objeto conversar com o bd
Map<String,dynamic> toMap(){
  return{
    "id":id,
    "marca":marca,
    "modelo":modelo,
    "ano":ano,
    "placa":placa,
    "kmInicial":kmInicial
  };
}

//From map: para o bd conversar com o objeto
factory Veiculo.fromMap(Map<String,dynamic> map){
  return Veiculo(
    id:map["id"],
    marca:map["marca"],
    modelo: map["modelo"],
    ano:map["ano"],
    placa: map["placa"],
    kmInicial: map["kmInicial"]
  );
}
}