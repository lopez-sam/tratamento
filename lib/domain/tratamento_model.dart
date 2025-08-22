class Tratamento {
  final int id;
  final String titulo;
  final String descricao;
  final String icone;

  Tratamento({
    required this.id,
    required this.titulo,
    required this.descricao,
    required this.icone,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descricao': descricao,
      'icone': icone,
    };
  }

  factory Tratamento.fromMap(Map<String, dynamic> map) {
    return Tratamento(
      id: map['id'],
      titulo: map['titulo'],
      descricao: map['descricao'],
      icone: map['icone'],
    );
  }
}