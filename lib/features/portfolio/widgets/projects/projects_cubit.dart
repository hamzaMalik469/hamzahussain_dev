import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hamza_hussain_dev/models/project_model.dart';
import 'package:hamza_hussain_dev/repositories/projects_repository.dart';
import 'projects_state.dart';

class ProjectsCubit extends Cubit<ProjectsState> {
  final ProjectsRepository _repository;

  ProjectsCubit({required ProjectsRepository repository})
    : _repository = repository,
      super(ProjectsInitial());

  Future<void> loadProjects() async {
    emit(ProjectsLoading());
    try {
      final projects = await _repository.getProjects();
      emit(
        ProjectsLoaded(
          allProjects: projects,
          filteredProjects: projects,
          selectedCategory: 'All',
          searchQuery: '',
        ),
      );
    } catch (e) {
      emit(ProjectsError(message: e.toString()));
    }
  }

  void filterByCategory(String category) {
    final current = state as ProjectsLoaded;
    final filtered = category == 'All'
        ? current.allProjects
        : current.allProjects.where((p) => p.category == category).toList();
    emit(
      ProjectsLoaded(
        allProjects: current.allProjects,
        filteredProjects: filtered,
        selectedCategory: category,
        searchQuery: current.searchQuery,
      ),
    );
  }

  void search(String query) {
    final current = state as ProjectsLoaded;
    final filtered = current.allProjects.where((p) {
      final matchesQuery =
          p.title.toLowerCase().contains(query.toLowerCase()) ||
          p.description.toLowerCase().contains(query.toLowerCase());
      final matchesCategory =
          current.selectedCategory == 'All' ||
          p.category == current.selectedCategory;
      return matchesQuery && matchesCategory;
    }).toList();

    emit(
      ProjectsLoaded(
        allProjects: current.allProjects,
        filteredProjects: filtered,
        selectedCategory: current.selectedCategory,
        searchQuery: query,
      ),
    );
  }

  List<String> getCategories(List<ProjectModel> projects) {
    final cats = projects.map((p) => p.category).toSet().toList();
    return ['All', ...cats];
  }
}
