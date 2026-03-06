import 'dart:math';

enum ClassePersonagem {
  guerreiro('Guerreiro', '⚔️'),
  mago('Mago', '🧙'),
  arqueiro('Arqueiro', '🏹');

  final String nome;
  final String icone;

  const ClassePersonagem(this.nome, this.icone);
}

class Personagem {
  final String nome;
  final ClassePersonagem classe;
  final int nivel;
  final double vida;

  // Construtor Nomeado
  Personagem.criar({
    required this.nome,
    required this.classe,
    required this.nivel,
    required this.vida,
  });

  // Factory que recebe um Map<String, dynamic>
  factory Personagem.fromMap(Map<String, dynamic> map) {
    final classeStr = (map['classe'] as String).toLowerCase();
    final classe = ClassePersonagem.values.firstWhere(
      (c) => c.nome.toLowerCase() == classeStr,
      orElse: () => ClassePersonagem.guerreiro,
    );

    return Personagem.criar(
      nome: map['nome'] as String,
      classe: classe,
      nivel: map['nivel'] as int,
      vida: (map['vida'] as num).toDouble(),
    );
  }

  // Factory para gerar personagem aleatório
  factory Personagem.aleatorio() {
    final random = Random();

    final nomes = [
      'Aldric',
      'Elara',
      'Thorin',
      'Lyra',
      'Kael',
      'Seraphina',
      'Grom',
      'Miriel',
      'Draven',
      'Isolde',
      'Ragnar',
      'Aria',
      'Fenris',
      'Selene',
      'Brom',
    ];

    final sobrenomes = [
      'Sombra Negra',
      'Chama Eterna',
      'Lâmina Veloz',
      'Trovão',
      'Estrela Cadente',
      'Alma Sombria',
      'Punho de Ferro',
      'Vento Cortante',
      'Espírito Selvagem',
      'Luz Prateada',
    ];

    final nome =
        '${nomes[random.nextInt(nomes.length)]} ${sobrenomes[random.nextInt(sobrenomes.length)]}';
    final classe =
        ClassePersonagem.values[random.nextInt(
          ClassePersonagem.values.length,
        )];
    final nivel = random.nextInt(50) + 1;
    final vida = (random.nextDouble() * 100).roundToDouble();

    return Personagem.criar(
      nome: nome,
      classe: classe,
      nivel: nivel,
      vida: vida,
    );
  }

  bool get vidaCritica => vida < 20.0;

  Map<String, dynamic> toMap() {
    return {
      'nome': nome,
      'classe': classe.nome,
      'nivel': nivel,
      'vida': vida,
    };
  }
}
