import 'package:material_ui/material_ui.dart';

class EmptyTasks extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: 0.75,
              ),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(Icons.check_rounded),
          ),
          SizedBox(height: 20),
          Text('No tasks yet.', style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 15),
          Text('Add the first thing you need to get done'),
        ],
      ),
    );
  }
}
