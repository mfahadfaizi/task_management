import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/task_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

enum TaskStatus { loading, loaded, error }

class TaskState {
  final TaskStatus status;
  final List<Task> tasks;
  final bool hasReachedMax;

  TaskState({
    required this.status,
    this.tasks = const [],
    this.hasReachedMax = false,
  });
}

class TaskCubit extends Cubit<TaskState> {
  final ApiService _apiService;
  final StorageService _storageService;
  int _skip = 0;
  final int _limit = 10;

  TaskCubit(this._apiService, this._storageService)
    : super(TaskState(status: TaskStatus.loading));

  Future<void> loadTasks() async {
    // Try to load from cache first
    final cachedTasks = _storageService.getTasks();
    if (cachedTasks.isNotEmpty && _skip == 0) {
      emit(TaskState(status: TaskStatus.loaded, tasks: cachedTasks));
    }

    try {
      final newTasks = await _apiService.fetchTasks(_skip, _limit);
      if (newTasks.isEmpty) {
        emit(
          TaskState(
            status: TaskStatus.loaded,
            tasks: state.tasks,
            hasReachedMax: true,
          ),
        );
      } else {
        final List<Task> updatedTasks = _skip == 0
            ? newTasks
            : [...state.tasks, ...newTasks];
        _storageService.saveTasks(updatedTasks);
        _skip += _limit;
        emit(
          TaskState(
            status: TaskStatus.loaded,
            tasks: updatedTasks,
            hasReachedMax: false,
          ),
        );
      }
    } catch (e) {
      if (state.tasks.isEmpty) {
        emit(TaskState(status: TaskStatus.error));
      }
    }
  }

  Future<void> addTask(String todo) async {
    final newTask = await _apiService.addTask(todo, 1); // Mock userId 1
    if (newTask != null) {
      final updatedTasks = [newTask, ...state.tasks];
      _storageService.saveTasks(updatedTasks);
      emit(
        TaskState(
          status: TaskStatus.loaded,
          tasks: updatedTasks,
          hasReachedMax: state.hasReachedMax,
        ),
      );
    }
  }

  Future<void> toggleTask(Task task) async {
    final updated = await _apiService.updateTask(task.id, !task.completed);
    if (updated != null) {
      final updatedList = state.tasks
          .map((t) => t.id == task.id ? updated : t)
          .toList();
      _storageService.saveTasks(updatedList);
      emit(
        TaskState(
          status: TaskStatus.loaded,
          tasks: updatedList,
          hasReachedMax: state.hasReachedMax,
        ),
      );
    }
  }

  Future<void> deleteTask(int id) async {
    final success = await _apiService.deleteTask(id);
    if (success) {
      final updatedList = state.tasks.where((t) => t.id != id).toList();
      _storageService.saveTasks(updatedList);
      emit(
        TaskState(
          status: TaskStatus.loaded,
          tasks: updatedList,
          hasReachedMax: state.hasReachedMax,
        ),
      );
    }
  }
}
