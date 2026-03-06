import 'package:flutter/material.dart';
import '../models/personagem.dart';

class PersonagemCard extends StatelessWidget {
  final Personagem personagem;

  const PersonagemCard({super.key, required this.personagem});

  @override
  Widget build(BuildContext context) {
    final corBorda = personagem.vidaCritica ? Colors.red : Colors.blue;
    final corBordaClara = personagem.vidaCritica
        ? Colors.red.withValues(alpha: 0.3)
        : Colors.blue.withValues(alpha: 0.3);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A2E),
            const Color(0xFF16213E),
            const Color(0xFF0F3460),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: corBorda, width: 2.5),
        boxShadow: [
          BoxShadow(color: corBordaClara, blurRadius: 20, spreadRadius: 2),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header com classe e ícone
          _buildHeader(corBorda),
          // Corpo do card
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              children: [
                // Nome do personagem
                Text(
                  personagem.nome,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                // Stats
                _buildStatRow(
                  icone: Icons.shield_outlined,
                  label: 'Classe',
                  valor: personagem.classe.nome,
                  cor: _corDaClasse(personagem.classe),
                ),
                const SizedBox(height: 12),
                _buildStatRow(
                  icone: Icons.star_outline_rounded,
                  label: 'Nível',
                  valor: personagem.nivel.toString(),
                  cor: Colors.amberAccent,
                ),
                const SizedBox(height: 12),
                // Barra de vida
                _buildBarraVida(corBorda),
              ],
            ),
          ),
          // Alerta se vida crítica
          if (personagem.vidaCritica) _buildAlerta(),
        ],
      ),
    );
  }

  Widget _buildHeader(Color corBorda) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            corBorda.withValues(alpha: 0.3),
            corBorda.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(18),
          topRight: Radius.circular(18),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(personagem.classe.icone, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Text(
            personagem.classe.nome.toUpperCase(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: corBorda,
              letterSpacing: 3,
            ),
          ),
          const SizedBox(width: 12),
          Text(personagem.classe.icone, style: const TextStyle(fontSize: 28)),
        ],
      ),
    );
  }

  Widget _buildStatRow({
    required IconData icone,
    required String label,
    required String valor,
    required Color cor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icone, color: cor, size: 22),
          const SizedBox(width: 12),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withValues(alpha: 0.6),
              fontWeight: FontWeight.w500,
            ),
          ),
          const Spacer(),
          Text(
            valor,
            style: TextStyle(
              fontSize: 16,
              color: cor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarraVida(Color corBorda) {
    final porcentagemVida = (personagem.vida / 100).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.favorite_outline, color: corBorda, size: 22),
              const SizedBox(width: 12),
              Text(
                'Vida',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Text(
                '${personagem.vida.toStringAsFixed(1)} HP',
                style: TextStyle(
                  fontSize: 16,
                  color: corBorda,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: porcentagemVida,
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(corBorda),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlerta() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.red.withValues(alpha: 0.2),
            Colors.red.withValues(alpha: 0.1),
          ],
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.red.shade300,
            size: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'VIDA CRÍTICA!',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Colors.red.shade300,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.red.shade300,
            size: 20,
          ),
        ],
      ),
    );
  }

  Color _corDaClasse(ClassePersonagem classe) {
    switch (classe) {
      case ClassePersonagem.guerreiro:
        return Colors.orangeAccent;
      case ClassePersonagem.mago:
        return Colors.purpleAccent;
      case ClassePersonagem.arqueiro:
        return Colors.greenAccent;
    }
  }
}
