import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/{{name.snakeCase()}}_cubit.dart';

class {{name.pascalCase()}}Screen extends StatelessWidget {
  const {{name.pascalCase()}}Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return _buildMainView();
  }
}

Widget _buildMainView() {
  return Scaffold(
    appBar: AppBar(title: const Text('{{name.titleCase()}}')),
    body: BlocBuilder<{{name.pascalCase()}}Cubit, {{name.pascalCase()}}State>(
      builder: (context, state) {
        return const Center(child: Text('{{name.titleCase()}}'));
      },
    ),
  );
}
