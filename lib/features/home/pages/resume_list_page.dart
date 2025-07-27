import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/route_constants.dart';
import '../../../core/database/database.dart';
import '../../../shared/services/resume_dao.dart';
import '../../../shared/services/sample_data_service.dart';

class ResumeListPage extends StatelessWidget {
  const ResumeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ResumeListCubit(
        context.read<ResumeDatabase>(),
      )..loadResumes(),
      child: const _ResumeListPageView(),
    );
  }
}

class _ResumeListPageView extends StatelessWidget {
  const _ResumeListPageView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(
                        Icons.description,
                        size: 48,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.push(RouteConstants.resumeCreate);
                        },
                        icon: const Icon(Icons.add),
                        label: const Text('Create'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'My Resumes',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create and manage your professional resumes',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            // Content Section
            Expanded(
              child: BlocBuilder<ResumeListCubit, ResumeListState>(
                builder: (context, state) {
                  if (state.isLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (state.resumes.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.description_outlined,
                            size: 64,
                            color: Theme.of(context).colorScheme.primary.withOpacity(0.6),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'No resumes yet',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Create your first resume to get started',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.push(RouteConstants.resumeCreate);
                            },
                            icon: const Icon(Icons.add),
                            label: const Text('Create Resume'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextButton.icon(
                            onPressed: () async {
                              try {
                                await context.read<ResumeListCubit>().generateSampleData();
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Sample data generated successfully!'),
                                    ),
                                  );
                                }
                              } catch (e) {
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error generating sample data: $e'),
                                    ),
                                  );
                                }
                              }
                            },
                            icon: const Icon(Icons.data_usage),
                            label: const Text('Generate Sample Data'),
                          ),
                        ],
                      ),
                    );
                  }

                  return Column(
                    children: [
                      // Resumes List
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.resumes.length,
                          itemBuilder: (context, index) {
                            final resume = state.resumes[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Theme.of(context).colorScheme.primary,
                                  child: Icon(
                                    Icons.description,
                                    color: Colors.white,
                                  ),
                                ),
                                title: Text(
                                  resume.title,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Template: ${resume.template}'),
                                    Text(
                                      'Updated: ${_formatDate(resume.updatedAt)}',
                                      style: TextStyle(
                                        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                trailing: resume.isActive
                                    ? Chip(
                                        label: const Text('Active'),
                                        backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                        labelStyle: TextStyle(
                                          color: Theme.of(context).colorScheme.primary,
                                          fontSize: 12,
                                        ),
                                      )
                                    : null,
                                onTap: () {
                                  context.push(RouteConstants.resumeEditWithId(resume.id));
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }
}

// Cubit for managing resume list state
class ResumeListCubit extends Cubit<ResumeListState> {
  final ResumeDatabase _database;
  late final ResumeService _resumeService;
  late final SampleDataService _sampleDataService;
  StreamSubscription<List<Resume>>? _resumeSubscription;

  ResumeListCubit(this._database) : super(ResumeListState.initial()) {
    _resumeService = ResumeService(_database);
    _sampleDataService = SampleDataService(_resumeService);
  }

  @override
  Future<void> close() {
    _resumeSubscription?.cancel();
    return super.close();
  }

  void loadResumes() {
    emit(state.copyWith(isLoading: true));
    
    // Cancel any existing subscription
    _resumeSubscription?.cancel();
    
    _resumeSubscription = _resumeService.resumeDao.getAllResumes().listen((resumes) {
      if (!isClosed) {
        emit(state.copyWith(
          resumes: resumes,
          isLoading: false,
        ));
      }
    });
  }

  Future<void> generateSampleData() async {
    try {
      await _sampleDataService.generateSampleData();
    } catch (e) {
      // Error will be handled by the UI
      rethrow;
    }
  }
}

// State for resume list
class ResumeListState {
  final List<Resume> resumes;
  final bool isLoading;

  ResumeListState({
    required this.resumes,
    required this.isLoading,
  });

  factory ResumeListState.initial() {
    return ResumeListState(
      resumes: [],
      isLoading: false,
    );
  }

  ResumeListState copyWith({
    List<Resume>? resumes,
    bool? isLoading,
  }) {
    return ResumeListState(
      resumes: resumes ?? this.resumes,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}