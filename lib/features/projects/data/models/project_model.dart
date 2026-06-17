import '../../domain/entities/project.dart';

/// Modelo de datos para Project con serialización JSON
class ProjectModel extends Project {
  const ProjectModel({
    super.id,
    required super.userId,
    required super.title,
    super.description,
    super.type,
    super.status,
    super.priority,
    super.stack,
    super.githubUrl,
    super.figmaUrl,
    super.deployUrl,
    super.notes,
    super.estimatedDate,
    super.createdAt,
    super.updatedAt,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id']?.toString(),
      userId: json['userId']?.toString() ?? json['user_id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      type: json['type'] ?? 'Other',
      status: json['status'] ?? 'Idea',
      priority: json['priority'] ?? 'Media',
      stack: json['stack'] != null
          ? List<String>.from(json['stack'])
          : const [],
      githubUrl: json['githubUrl'] ?? json['github_url'],
      figmaUrl: json['figmaUrl'] ?? json['figma_url'],
      deployUrl: json['deployUrl'] ?? json['deploy_url'],
      notes: json['notes'],
      estimatedDate: json['estimatedDate'] ?? json['estimated_date'],
      createdAt: json['createdAt'] ?? json['created_at'],
      updatedAt: json['updatedAt'] ?? json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'userId': userId,
      'title': title,
      if (description != null) 'description': description,
      'type': type,
      'status': status,
      'priority': priority,
      'stack': stack,
      if (githubUrl != null) 'githubUrl': githubUrl,
      if (figmaUrl != null) 'figmaUrl': figmaUrl,
      if (deployUrl != null) 'deployUrl': deployUrl,
      if (notes != null) 'notes': notes,
      if (estimatedDate != null) 'estimatedDate': estimatedDate,
    };
  }
}
