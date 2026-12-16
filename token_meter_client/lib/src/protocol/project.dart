/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// An AI-assisted developer project tracked by Token Meter.
abstract class Project
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Project._({
    this.id,
    required this.name,
    required this.slug,
    this.description,
    required this.defaultProvider,
    this.monthlyBudgetUsd,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Project({
    int? id,
    required String name,
    required String slug,
    String? description,
    required String defaultProvider,
    double? monthlyBudgetUsd,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProjectImpl;

  factory Project.fromJson(Map<String, dynamic> jsonSerialization) {
    return Project(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String?,
      defaultProvider: jsonSerialization['defaultProvider'] as String,
      monthlyBudgetUsd: (jsonSerialization['monthlyBudgetUsd'] as num?)
          ?.toDouble(),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Display name of the project.
  String name;

  /// URL-friendly unique identifier for the project.
  String slug;

  /// Optional short description of the project.
  String? description;

  /// Primary AI provider used by this project (e.g. google, openai, anthropic).
  String defaultProvider;

  /// Optional monthly AI spend budget in USD.
  double? monthlyBudgetUsd;

  /// Timestamp when the project was created.
  DateTime createdAt;

  /// Timestamp when the project was last updated.
  DateTime updatedAt;

  /// Returns a shallow copy of this [Project]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Project copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    String? defaultProvider,
    double? monthlyBudgetUsd,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Project',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      if (description != null) 'description': description,
      'defaultProvider': defaultProvider,
      if (monthlyBudgetUsd != null) 'monthlyBudgetUsd': monthlyBudgetUsd,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Project',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      if (description != null) 'description': description,
      'defaultProvider': defaultProvider,
      if (monthlyBudgetUsd != null) 'monthlyBudgetUsd': monthlyBudgetUsd,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProjectImpl extends Project {
  _ProjectImpl({
    int? id,
    required String name,
    required String slug,
    String? description,
    required String defaultProvider,
    double? monthlyBudgetUsd,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         description: description,
         defaultProvider: defaultProvider,
         monthlyBudgetUsd: monthlyBudgetUsd,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Project]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Project copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    Object? description = _Undefined,
    String? defaultProvider,
    Object? monthlyBudgetUsd = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Project(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description is String? ? description : this.description,
      defaultProvider: defaultProvider ?? this.defaultProvider,
      monthlyBudgetUsd: monthlyBudgetUsd is double?
          ? monthlyBudgetUsd
          : this.monthlyBudgetUsd,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
