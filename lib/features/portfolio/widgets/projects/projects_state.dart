import 'package:equatable/equatable.dart';
import 'package:hamza_hussain_dev/models/project_model.dart';

abstract class ProjectsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProjectsInitial extends ProjectsState {}

class ProjectsLoading extends ProjectsState {}

class ProjectsLoaded extends ProjectsState {
  final List<ProjectModel> allProjects;
  final List<ProjectModel> filteredProjects;
  final String selectedCategory;
  final String searchQuery;

  ProjectsLoaded({
    required this.allProjects,
    required this.filteredProjects,
    required this.selectedCategory,
    required this.searchQuery,
  });

  @override
  List<Object?> get props => [
    allProjects,
    filteredProjects,
    selectedCategory,
    searchQuery,
  ];
}

class ProjectsError extends ProjectsState {
  final String message;
  ProjectsError({required this.message});
  @override
  List<Object?> get props => [message];
}
