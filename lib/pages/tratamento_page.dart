import 'package:flutter/material.dart';
import '../db/tratamento_repository.dart';
import '../domain/tratamento_model.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/tratamento_card.dart';

class TratamentoPage extends StatefulWidget {
  const TratamentoPage({super.key});

  @override
  State<TratamentoPage> createState() => _TratamentoPageState();
}

class _TratamentoPageState extends State<TratamentoPage> {
  final TratamentoRepository _repository = TratamentoRepository();
  List<Tratamento> _tratamentos = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTratamentos();
  }

  Future<void> _loadTratamentos() async {
    try {
      final tratamentos = await _repository.getAllTratamentos();
      setState(() {
        _tratamentos = tratamentos;
        _isLoading = false;
      });
    } catch (e) {
      print('Erro ao carregar tratamentos: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: const CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_isLoading)
              const CircularProgressIndicator()
            else
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.description, color: Colors.pink),
                        const SizedBox(width: 8),
                        const Text(
                          'Tratamento',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Column(
                      children: _tratamentos.asMap().entries.map((entry) {
                        return TratamentoCard(
                          tratamento: entry.value,
                          index: entry.key,
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            const Spacer(),
            BottomNavigationBar(
              backgroundColor: Colors.grey.shade100,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.calendar_today),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: '',
                ),
              ],
              selectedItemColor: Colors.pink,
              unselectedItemColor: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}