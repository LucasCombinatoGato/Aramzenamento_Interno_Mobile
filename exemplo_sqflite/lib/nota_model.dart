// Modelagem de dados

class Nota {
  // Atributos
  final int? id; // Permitir que a variável seja nula em um primeiro momento a variável é nula somente quando cair no DB irá receber um valor para o ID
  final String titulo;
  final String conteudo;

  // Contructor
  Nota({this.id, required this.titulo, required this.conteudo});

  // Métodos de serialização de dados (toMap() fromMap())

  //toMap() => Converter um obj da Classe Nota para MAP de DB (inserir dados do DB)

  // MAP --> Lista não ordenada de chave-valor
  // Ex:
  //    MG -> Minas Gerais
  //    SP -> São Paulo
  //    BH -> Bahia
  //    PE -> Pernanbuco

  // Assim, não se tem um valor necessariamente de ["index"], e sim uma chave [UF], ligando ao valor dela [Nome_Estado]

  Map<String,dynamic> toMap(){
    return{
      "id":id, // Mapeando as colunas do DB com os atributos da CLasse
      "titulo":titulo,
      "conteudo":conteudo
    };
  }

  // Converter um MAP (Vindo do DB) => Obj da Classe Nota para fazer o from vamos usar um factory
  factory Nota.fromMap(Map<String,dynamic> map){
    return Nota(
      id: map["id"] as int,
      titulo: map["titulo"] as String,
      conteudo: map["conteudo"] as String
      );
  }

  // Método para imprimir dados
  @override
  String toString(){
    return "Nota{id:$id, título:$titulo, conteúdo:$conteudo}";
  }

}