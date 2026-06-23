class Manutencao{
  int? id;
  int veiculoId;
  String tipoServico;
  String data;
  int kmManutencao;
  double custo;
  String obs;

  //constructor 
  Manutencao({this.id, required this.veiculoId, required this.tipoServico, required this.data,
  required this.kmManutencao, required this.custo, required this.obs});

//mapeamento: para o objeto conversar com o bd
Map<String,dynamic> toMap(){
  return{
    "id":id,
    "veiculoId":veiculoId,
    "tipoServico":tipoServico,
    "data":data,
    "kmManutencao":kmManutencao,
    "custo":custo,
    "obs":obs
  };
}

//From map: para o bd conversar com o objeto
factory Manutencao.fromMap(Map<String,dynamic> map){
  return Manutencao(
    id:map["id"],
    veiculoId:map["veiculoId"],
    tipoServico: map["tipoServico"],
    data:map["data"],
    kmManutencao: map["kmManutencao"],
    custo: (map["custo"] as num).toDouble(),//tem q colocar essas informações a mais, para que mesmo
    //se a pessoa digitar um inteiro ele converta para double(00,00), assim não vai dar erro entre o dart e o SQLite
    obs:map["obs"]
  );
}
}