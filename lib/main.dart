import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter/counter_bloc.dart';
import 'counter/counter_event.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const MyApp({super.key});
 
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BloC Counter',
      home: BlocProvider(
        create: (_)=>CounterBloc(),
      child: const CounterPage(),
      ),
    );    
}
}
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});
 
 
  @override
  Widget build(BuildContext context) {
 
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            title: const Text('Counter con BLoC'),
      ),
      body: Center(
        child: BlocBuilder<CounterBloc, int>(
          builder: (context, count) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$count',
                  style: const TextStyle(fontSize: 48),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => context.read<CounterBloc>().add(CounterReset()),
                  child: const Text('Reset'),
                ),
              ],
            );
          },
        ),
      ),
 
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => context.read<CounterBloc>().add(CounterDecremented()),
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            onPressed: () => context.read<CounterBloc>().add(CounterIncremented()),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}