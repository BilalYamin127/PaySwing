import 'package:material_ui/material_ui.dart';

import '../../../domain/entities/enums.dart';

// Placeholder until step (d) builds the real screen.
class QuickAddScreen extends StatelessWidget {
  const QuickAddScreen({super.key, this.initialType = TransactionType.expense});

  final TransactionType initialType;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Quick add')),
    body: const Center(child: Text('Quick add')),
  );
}
