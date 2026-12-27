enum TaskFilter {
  all('All'),
  active('Active'),
  done('Done');

  const TaskFilter(this.label);

  final String label;
}
