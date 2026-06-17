/// Entidad de dominio que representa un proyecto de software
class Project {
  final String? id;
  final String userId;
  final String title;
  final String? description;
  final String type;
  final String status;
  final String priority;
  final List<String> stack;
  final String? githubUrl;
  final String? figmaUrl;
  final String? deployUrl;
  final String? notes;
  final String? estimatedDate;
  final String? createdAt;
  final String? updatedAt;

  const Project({
    this.id,
    required this.userId,
    required this.title,
    this.description,
    this.type = 'Other',
    this.status = 'Idea',
    this.priority = 'Media',
    this.stack = const [],
    this.githubUrl,
    this.figmaUrl,
    this.deployUrl,
    this.notes,
    this.estimatedDate,
    this.createdAt,
    this.updatedAt,
  });
}
