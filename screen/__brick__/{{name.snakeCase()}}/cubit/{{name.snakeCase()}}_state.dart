part of '{{name.snakeCase()}}_cubit.dart';

class {{name.pascalCase()}}State extends Equatable {
  @override
  List<Object> get props => [];
}

class {{name.pascalCase()}}Initial extends {{name.pascalCase()}}State {}

class {{name.pascalCase()}}StateLoading extends {{name.pascalCase()}}State {}
class {{name.pascalCase()}}StateLoadingNextPage extends {{name.pascalCase()}}State {}

class {{name.pascalCase()}}StateSuccess extends {{name.pascalCase()}}State {}

class {{name.pascalCase()}}StateError extends {{name.pascalCase()}}State {
  final String message;

  {{name.pascalCase()}}StateError({required this.message});
}
