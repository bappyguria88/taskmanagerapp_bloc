class TaskModel {
  final String? id;
  final String? title;
  final String? description;
  final String? status;
  final String? email;
  final String? createdDate;

  TaskModel({
    this.id,
    this.title,
    this.description,
    this.status,
    this.email,
    this.createdDate,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['_id']?.toString(),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      status: json['status']?.toString(),
      email: json['email']?.toString(),
      createdDate: json['createdDate']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'description': description,
      'status': status,
      'email': email,
      'createdDate': createdDate,
    };
  }
}
