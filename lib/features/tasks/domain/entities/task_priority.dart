enum TaskPriority {
  low('Low', 1),
  medium('Medium', 2),
  high('High', 3);

  const TaskPriority(this.label, this.meterLevel);

  final String label;
  final int meterLevel;

  static TaskPriority fromName(String? name) => TaskPriority.values.firstWhere(
    (p) => p.name == name,
    orElse: () => TaskPriority.medium,
  );
}
