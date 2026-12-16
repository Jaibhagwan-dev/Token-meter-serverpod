import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Manages tracked AI developer projects in Token Meter.
class ProjectEndpoint extends Endpoint {
  /// Returns all tracked projects ordered by creation date descending.
  Future<List<Project>> listProjects(Session session) async {
    return Project.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Creates a new project with a unique slug.
  Future<Project> createProject(
    Session session, {
    required String name,
    String? description,
    String defaultProvider = 'google',
    double? monthlyBudgetUsd,
  }) async {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) {
      throw ArgumentError('Project name cannot be empty.');
    }

    final baseSlug = _slugify(trimmedName);
    var slug = baseSlug;
    var suffix = 2;
    while (await Project.db.findFirstRow(
          session,
          where: (t) => t.slug.equals(slug),
        ) !=
        null) {
      slug = '$baseSlug-$suffix';
      suffix++;
    }

    final now = DateTime.now().toUtc();
    return Project.db.insertRow(
      session,
      Project(
        name: trimmedName,
        slug: slug,
        description: description?.trim().isEmpty == true
            ? null
            : description?.trim(),
        defaultProvider: defaultProvider.trim().isEmpty
            ? 'google'
            : defaultProvider.trim().toLowerCase(),
        monthlyBudgetUsd: monthlyBudgetUsd,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  /// Deletes a project and its cascaded telemetry events and insights.
  Future<bool> deleteProject(Session session, int projectId) async {
    final existing = await Project.db.findById(session, projectId);
    if (existing == null) return false;
    await Project.db.deleteRow(session, existing);
    return true;
  }

  static String _slugify(String input) {
    final lower = input.toLowerCase().trim();
    final slug = lower
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return slug.isEmpty ? 'project' : slug;
  }
}
