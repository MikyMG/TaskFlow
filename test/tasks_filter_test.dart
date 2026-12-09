import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/features/tasks/domain/task.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

void main() {
  late TasksViewModel model;

  setUp(() async {
    final repository = FakeTaskRepository([
      const Task(
        id: 1,
        title: 'Estudiar Flutter',
        description: 'Repasar widgets',
        priority: 'Alta',
        isCompleted: false,
        userId: 1,
      ),
      const Task(
        id: 2,
        title: 'Comprar libros',
        description: 'Ir a la librería',
        priority: 'Media',
        isCompleted: true,
        userId: 1,
      ),
      const Task(
        id: 3,
        title: 'Practicar Flutter',
        description: 'Resolver ejercicios',
        priority: 'Alta',
        isCompleted: false,
        userId: 1,
      ),
    ]);

    model = TasksViewModel(repository);
    await model.loadTasks();
  });

  tearDown(() {
    model.dispose();
  });

  test('Busca títulos sin distinguir mayúsculas', () {
    model.setQuery('FLUTTER');
    expect(model.visibleTasks.length, 2);
  });

  test('Filtra solamente tareas pendientes', () {
    model.setOnlyPending(true);
    expect(model.visibleTasks.length, 2);
    expect(model.visibleTasks.every((task) => !task.isCompleted), isTrue);
  });

  test('Combina búsqueda y filtro de pendientes', () {
    model.setQuery('estudiar');
    model.setOnlyPending(true);
    expect(model.visibleTasks.length, 1);
    expect(model.visibleTasks.first.id, 1);
  });

  test('Devuelve lista vacía cuando no hay coincidencias', () {
    model.setQuery('No existe');
    expect(model.visibleTasks, isEmpty);
  });

  test('Limpiar filtros restaura todas las tareas', () {
    model.setQuery('Flutter');
    model.setOnlyPending(true);
    model.clearFilters();

    expect(model.query, isEmpty);
    expect(model.onlyPending, isFalse);
    expect(model.visibleTasks.length, 3);
  });

  test('Los filtros no modifican las tareas originales', () {
    model.setQuery('Flutter');
    model.setOnlyPending(true);

    expect(model.tasks.length, 3);
    expect(model.visibleTasks.length, 2);
  });
}
