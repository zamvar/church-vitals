import 'package:auto_route/auto_route.dart';
import 'package:church_vitals/core/di/injection.dart';
import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/core/ui/dynamic_form/dynamic_form_widget.dart';
import 'package:church_vitals/features/vitals/presentation/bloc/vitals_wizard/vitals_wizard_bloc.dart';
import 'package:church_vitals/features/vitals/presentation/bloc/vitals_wizard/vitals_wizard_event.dart';
import 'package:church_vitals/features/vitals/presentation/bloc/vitals_wizard/vitals_wizard_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class VitalsWizardPage extends StatelessWidget {
  const VitalsWizardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VitalsWizardBloc>(
      create: (_) => getIt<VitalsWizardBloc>()..add(const VitalsWizardEvent.started()),
      child: const _VitalsWizardView(),
    );
  }
}

class _VitalsWizardView extends StatefulWidget {
  const _VitalsWizardView();

  @override
  State<_VitalsWizardView> createState() => _VitalsWizardViewState();
}

class _VitalsWizardViewState extends State<_VitalsWizardView> with SingleTickerProviderStateMixin {
  TabController? _tabController;
  int _activeTabLength = 0;

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  void _updateTabController(int length) {
    if (_tabController == null || _activeTabLength != length) {
      _tabController?.dispose();
      _tabController = TabController(length: length, vsync: this);
      _activeTabLength = length;
      _tabController!.addListener(() {
        if (mounted) setState(() {});
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VitalsWizardBloc, VitalsWizardState>(
      listenWhen: (previous, current) => current.mapOrNull(
        loaded: (s) => s.isSubmitting || s.isSaving,
        error: (_) => true,
        submissionSuccess: (_) => true,
      ) != null,
      listener: (context, state) {
        state.mapOrNull(
          error: (err) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(err.message)),
            );
          },
          submissionSuccess: (_) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Report Submitted successfully! 🎉')),
            );
            context.router.maybePop();
          },
          loaded: (loadedState) {
            if (loadedState.isSaving) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Saving draft...')),
              );
            }
          },
        );
      },
      buildWhen: (previous, current) {
        // Prevent expensive rebuilds during rapid text input
        return current.map(
          initial: (_) => true,
          loading: (_) => true,
          loaded: (s) => s.requiresRebuild,
          error: (_) => true,
          submissionSuccess: (_) => false,
        );
      },
      builder: (context, state) {
        return state.maybeMap(
          loading: (_) => const Scaffold(body: Center(child: CircularProgressIndicator())),
          loaded: (loadedState) {
            _updateTabController(loadedState.template.sections.length);
            final activeIndex = _tabController?.index ?? 0;
            final activeSchema = loadedState.template.sections[activeIndex];
            
            final sectionProgress = loadedState.sectionProgress[activeSchema.moduleKey] ?? 0.0;
            
            return Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                backgroundColor: Colors.white,
                elevation: 0,
                scrolledUnderElevation: 0,
                centerTitle: true,
                title: Text(
                  loadedState.template.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryDark,
                  ),
                ),
                leading: IconButton(
                  icon: const Icon(Icons.close, color: AppColors.textPrimary),
                  onPressed: () {
                    context.read<VitalsWizardBloc>().add(const VitalsWizardEvent.draftSaved());
                    Navigator.pop(context);
                  },
                ),
                actions: [
                  TextButton.icon(
                    style: TextButton.styleFrom(foregroundColor: AppColors.accent),
                    icon: const Icon(Icons.save_outlined, size: 18),
                    label: const Text('Save Draft', style: TextStyle(fontWeight: FontWeight.w600)),
                    onPressed: loadedState.isSubmitting 
                        ? null 
                        : () => context.read<VitalsWizardBloc>().add(const VitalsWizardEvent.draftSaved()),
                  )
                ],
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(60),
                  child: Column(
                    children: [
                      TabBar(
                        controller: _tabController,
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        indicatorColor: AppColors.accent,
                        indicatorWeight: 3,
                        labelColor: AppColors.accent,
                        unselectedLabelColor: AppColors.textSecondary,
                        labelStyle: const TextStyle(fontWeight: FontWeight.w700),
                        unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500),
                        dividerColor: AppColors.surfaceVariant,
                        tabs: loadedState.template.sections.map((sec) {
                          return Tab(text: sec.title);
                        }).toList(),
                      ),
                      // Top Overall Progress Bar
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: loadedState.overallProgress),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return LinearProgressIndicator(
                            value: value,
                            minHeight: 4,
                            backgroundColor: AppColors.surfaceVariant,
                            color: AppColors.accent,
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              body: Column(
                children: [
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: loadedState.template.sections.map((section) {
                        return CustomScrollView(
                          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                          slivers: [
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                              sliver: SliverToBoxAdapter(
                                child: Text(
                                  section.title,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primaryDark,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                              ),
                            ),
                            SliverPadding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              sliver: SliverToBoxAdapter(
                                child: DynamicFormWidget(
                                  schema: section,
                                  currentData: loadedState.formData[section.moduleKey] ?? {},
                                  onChanged: (fieldKey, value) {
                                    context.read<VitalsWizardBloc>().add(
                                      VitalsWizardEvent.fieldChanged(
                                        moduleKey: section.moduleKey,
                                        fieldKey: fieldKey,
                                        value: value,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SliverPadding(padding: EdgeInsets.only(bottom: 120)),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                  
                  // Bottom Active Section Progress Row
                  SafeArea(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryDark.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, -4),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Section Progress',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textSecondary,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween<double>(begin: 0, end: sectionProgress),
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOutCubic,
                                    builder: (context, value, child) {
                                      return LinearProgressIndicator(
                                        value: value,
                                        minHeight: 8,
                                        backgroundColor: AppColors.surfaceVariant,
                                        valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primaryDark,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            onPressed: loadedState.isSubmitting
                                ? null
                                : () => context.read<VitalsWizardBloc>().add(const VitalsWizardEvent.reportSubmitted()),
                            child: loadedState.isSubmitting
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                  )
                                : const Text(
                                    'Submit Report',
                                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                                  ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            );
          },
          orElse: () => const Scaffold(body: Center(child: Text('Error loading wizard.'))),
        );
      },
    );
  }
}
