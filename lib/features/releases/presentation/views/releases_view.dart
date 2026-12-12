import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_ui_packages_migration/core/constants/app_constants.dart';
import 'package:material_ui_packages_migration/features/releases/domain/entities/release.dart';
import 'package:material_ui_packages_migration/features/releases/presentation/view_models/releases_view_model.dart';
import 'package:material_ui_packages_migration/features/releases/presentation/widgets/release_tile.dart';
import 'package:provider/provider.dart';

/// The list of releases, newest first, with the time since the last check.
class ReleasesView extends StatefulWidget {
  const ReleasesView({super.key});

  @override
  State<ReleasesView> createState() => _ReleasesViewState();
}

class _ReleasesViewState extends State<ReleasesView> {
  int _secondsSinceCheck = 0;
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _secondsSinceCheck++);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('$appName releases'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('Checked $_secondsSinceCheck s ago'),
          ),
          const Expanded(child: _ReleasesBody()),
        ],
      ),
    );
  }
}

/// The part of the page that changes with the view model.
class _ReleasesBody extends StatelessWidget {
  const _ReleasesBody();

  @override
  Widget build(BuildContext context) {
    final ReleasesViewModel viewModel = context.watch<ReleasesViewModel>();
    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (viewModel.error case final String error) {
      return Center(child: Text(error));
    }
    final List<Release> releases = viewModel.releases;
    return ListView.builder(
      itemCount: releases.length,
      itemBuilder: (BuildContext context, int index) => ReleaseTile(
        release: releases[index],
        onTap: () => context.go('/releases/${releases[index].id}'),
      ),
    );
  }
}
