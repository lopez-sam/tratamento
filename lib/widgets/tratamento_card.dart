import 'package:flutter/material.dart';
import '../domain/tratamento_model.dart';
import '../services/icon_service.dart';

class TratamentoCard extends StatelessWidget {
  final Tratamento tratamento;
  final int index;

  const TratamentoCard({
    super.key,
    required this.tratamento,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${index + 1}. ',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              height: 1.5,
            ),
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: '${tratamento.titulo}: ',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: tratamento.descricao),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}