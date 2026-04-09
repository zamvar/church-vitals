import 'dart:math' show pi;

import 'package:auto_route/auto_route.dart';
import 'package:church_vitals/app/router/app_router.dart';
import 'package:church_vitals/core/di/injection.dart';
import 'package:church_vitals/core/theme/app_colors.dart';
import 'package:church_vitals/core/ui/responsive_layout.dart';
import 'package:church_vitals/features/vitals/presentation/bloc/vitals_dashboard_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

@RoutePage()
class VitalsHomePage extends StatelessWidget implements AutoRouteWrapper {
  const VitalsHomePage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<VitalsDashboardBloc>()
        ..add(
          const VitalsDashboardEvent.loadChurchData('CHURCH_123'),
        ), // Mock churchId for now
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<VitalsDashboardBloc, VitalsDashboardState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            ),
            loading: () => const Center(
              child: CircularProgressIndicator(color: AppColors.primaryDark),
            ),
            error: (message) => Center(
              child: Text(
                'Error: $message',
                style: const TextStyle(color: AppColors.error),
              ),
            ),
            loaded:
                (
                  churchId,
                  periodName,
                  modules,
                  completed,
                  total,
                  rank,
                  totalChurches,
                  currentScope,
                  moduleProgress,
                  moduleFractions,
                ) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 600;
                      final isDesktop = constraints.maxWidth >= 1024;
                      final hPad = isDesktop ? 48.0 : isWide ? 32.0 : 24.0;
                      return Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: Breakpoints.maxContentWidth,
                          ),
                          child: CustomScrollView(
                            slivers: [
                              _EditorialAppBar(),
                              SliverToBoxAdapter(
                                child: _ProgressAndLeaderboardHero(
                                  completed: completed,
                                  total: total,
                                  rank: rank,
                                  totalChurches: totalChurches,
                                  periodName: periodName,
                                  currentScope: currentScope,
                                  onScopeChanged: (scope) =>
                                      context.read<VitalsDashboardBloc>().add(
                                        VitalsDashboardEvent
                                            .changeLeaderboardScope(scope),
                                      ),
                                ),
                              ),
                              SliverPadding(
                                padding: EdgeInsets.fromLTRB(
                                  hPad,
                                  32,
                                  hPad,
                                  16,
                                ),
                                sliver: SliverToBoxAdapter(
                                  child: Text(
                                    'REQUIRED MODULES',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 2,
                                      color: AppColors.textSecondary
                                          .withValues(alpha: 0.8),
                                    ),
                                  ),
                                ),
                              ),
                              if (modules.isEmpty)
                                const SliverToBoxAdapter(
                                  child: Padding(
                                    padding: EdgeInsets.all(24),
                                    child: Text(
                                      'No modules required for this period.',
                                    ),
                                  ),
                                )
                              else
                                SliverPadding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: hPad,
                                    vertical: 8,
                                  ),
                                  sliver: isWide
                                      // Tablet / Desktop: 2-column grid
                                      ? SliverGrid(
                                          gridDelegate:
                                              SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: 2,
                                            crossAxisSpacing: 16,
                                            mainAxisSpacing: 12,
                                            childAspectRatio:
                                                isDesktop ? 3.2 : 2.8,
                                          ),
                                          delegate:
                                              SliverChildBuilderDelegate(
                                            (context, index) {
                                              final module = modules[index];
                                              return _EditorialModuleItem(
                                                moduleKey: module.moduleKey,
                                                isSynced: module.isSynced,
                                                index: index,
                                                progressPercent:
                                                    moduleProgress[
                                                      module.moduleKey
                                                    ] ??
                                                    0.0,
                                                fractionText:
                                                    moduleFractions[
                                                      module.moduleKey
                                                    ] ??
                                                    '0 / 0',
                                              );
                                            },
                                            childCount: modules.length,
                                          ),
                                        )
                                      // Mobile: single-column list
                                      : SliverList(
                                          delegate:
                                              SliverChildBuilderDelegate(
                                            (context, index) {
                                              final module = modules[index];
                                              return _EditorialModuleItem(
                                                moduleKey: module.moduleKey,
                                                isSynced: module.isSynced,
                                                index: index,
                                                progressPercent:
                                                    moduleProgress[
                                                      module.moduleKey
                                                    ] ??
                                                    0.0,
                                                fractionText:
                                                    moduleFractions[
                                                      module.moduleKey
                                                    ] ??
                                                    '0 / 0',
                                              );
                                            },
                                            childCount: modules.length,
                                          ),
                                        ),
                                ),
                              const SliverPadding(
                                padding: EdgeInsets.only(bottom: 120),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
          );
        },
      ),
      floatingActionButton:
          BlocBuilder<VitalsDashboardBloc, VitalsDashboardState>(
            builder: (context, state) {
              return state.maybeWhen(
                loaded:
                    (
                      churchId,
                      periodName,
                      modules,
                      completed,
                      total,
                      rank,
                      totalChurches,
                      currentScope,
                      progress,
                      fractions,
                    ) {
                      final isFullyDone = total > 0 && completed >= total;
                      return FloatingActionButton.extended(
                        onPressed: () =>
                            context.pushRoute(const VitalsWizardRoute()),
                        backgroundColor: isFullyDone
                            ? AppColors.success
                            : AppColors.primaryDark,
                        elevation: 0,
                        extendedPadding: const EdgeInsets.symmetric(
                          horizontal: 32,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        icon: Icon(
                          isFullyDone
                              ? Icons.edit_rounded
                              : Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                        label: Text(
                          isFullyDone ? 'UPDATE REPORT' : 'CONTINUE DRAFT',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            fontSize: 13,
                          ),
                        ),
                      );
                    },
                orElse: () => const SizedBox.shrink(),
              );
            },
          ),
    );
  }
}

class _EditorialAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: AppColors.background,
      elevation: 0,
      scrolledUnderElevation: 0,
      flexibleSpace: const FlexibleSpaceBar(
        titlePadding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        title: Text(
          'VITALS',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w900,
            letterSpacing: -1.5,
            fontSize: 28,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.shield_outlined, color: AppColors.primaryDark),
          tooltip: 'Admin Builder',
          onPressed: () => context.pushRoute(const AdminTemplateBuilderRoute()),
        ),
        IconButton(
          icon: const Icon(
            Icons.analytics_outlined,
            color: AppColors.primaryDark,
          ),
          tooltip: 'View Reports',
          onPressed: () => context.pushRoute(const AdminReportsViewRoute()),
        ),
        const SizedBox(width: 16),
      ],
    );
  }
}

class _ProgressAndLeaderboardHero extends StatelessWidget {
  const _ProgressAndLeaderboardHero({
    required this.completed,
    required this.total,
    required this.rank,
    required this.totalChurches,
    required this.periodName,
    required this.currentScope,
    required this.onScopeChanged,
  });
  final int completed;
  final int total;
  final int rank;
  final int totalChurches;
  final String periodName;
  final LeaderboardScope currentScope;
  final ValueChanged<LeaderboardScope> onScopeChanged;

  @override
  Widget build(BuildContext context) {
    final percent = total > 0 ? (completed / total) : 0.0;

    var scopeLabel = '';
    switch (currentScope) {
      case LeaderboardScope.district:
        scopeLabel = 'DISTRICT STANDING';
      case LeaderboardScope.area:
        scopeLabel = 'AREA STANDING';
      case LeaderboardScope.overall:
        scopeLabel = 'OVERALL STANDING';
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      periodName.toUpperCase(),
                      style: TextStyle(
                        color: AppColors.accentLight.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w800,
                        letterSpacing: 2,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '$completed',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 64,
                        height: 1,
                        fontWeight: FontWeight.w300,
                        letterSpacing: -4,
                      ),
                    ),
                    Text(
                      'OF $total COMPLETED',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              _OrganicProgress(percent: percent),
            ],
          ),
          const SizedBox(height: 24),

          // Overall Gamified Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation(
                percent >= 1.0 ? AppColors.success : AppColors.accent,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Leaderboard Benchmark Element
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            scopeLabel,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.5,
                            ),
                          ),
                          DropdownButton<LeaderboardScope>(
                            value: currentScope,
                            dropdownColor: AppColors.primaryDark,
                            icon: Icon(
                              Icons.arrow_drop_down,
                              color: Colors.white.withValues(alpha: 0.5),
                              size: 16,
                            ),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                            underline: const SizedBox(),
                            isDense: true,
                            onChanged: (val) {
                              if (val != null) onScopeChanged(val);
                            },
                            items: const [
                              DropdownMenuItem(
                                value: LeaderboardScope.district,
                                child: Text('District'),
                              ),
                              DropdownMenuItem(
                                value: LeaderboardScope.area,
                                child: Text('Area'),
                              ),
                              DropdownMenuItem(
                                value: LeaderboardScope.overall,
                                child: Text('Overall'),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Ranked ',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            TextSpan(
                              text: '#$rank',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            TextSpan(
                              text: ' of $totalChurches',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrganicProgress extends StatelessWidget {
  const _OrganicProgress({required this.percent});
  final double percent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(72, 72),
            painter: _ProgressPainter(
              percent: percent,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              progressColor: AppColors.accent,
            ),
          ),
          if (percent >= 1.0)
            const Icon(Icons.check_rounded, color: AppColors.accent, size: 32)
          else
            Text(
              '${(percent * 100).toInt()}%',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
        ],
      ),
    );
  }
}

class _ProgressPainter extends CustomPainter {
  _ProgressPainter({
    required this.percent,
    required this.backgroundColor,
    required this.progressColor,
  });
  final double percent;
  final Color backgroundColor;
  final Color progressColor;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const strokeWidth = 8.0;

    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2, // Start at top
      2 * pi * percent,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressPainter oldDelegate) {
    return oldDelegate.percent != percent;
  }
}

class _EditorialModuleItem extends StatelessWidget {
  const _EditorialModuleItem({
    required this.moduleKey,
    required this.isSynced,
    required this.index,
    required this.progressPercent,
    required this.fractionText,
  });
  final String moduleKey;
  final bool isSynced;
  final int index;
  final double progressPercent;
  final String fractionText;

  @override
  Widget build(BuildContext context) {
    String formatKey(String key) {
      return key.replaceAll('_', ' ').toUpperCase();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceVariant, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSynced ? AppColors.successLight : AppColors.background,
              border: Border.all(
                color: isSynced
                    ? AppColors.success.withValues(alpha: 0.3)
                    : AppColors.textDisabled,
                width: 2,
              ),
            ),
            child: isSynced
                ? const Icon(
                    Icons.check_rounded,
                    color: AppColors.success,
                    size: 18,
                  )
                : Center(
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatKey(moduleKey),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5,
                    color: isSynced
                        ? AppColors.textPrimary
                        : AppColors.textPrimary.withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progressPercent,
                          minHeight: 4,
                          backgroundColor: AppColors.background,
                          valueColor: AlwaysStoppedAnimation(
                            progressPercent >= 1.0
                                ? AppColors.success
                                : AppColors.accent,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isSynced ? 'Complete' : fractionText,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: isSynced
                            ? AppColors.success
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
