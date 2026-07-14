import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/future_builder_bloc.dart';
import 'bloc/future_builder_state.dart';

class FutureBuilderPreview extends StatefulWidget {
  const FutureBuilderPreview({super.key});

  @override
  State<FutureBuilderPreview> createState() => _FutureBuilderPreviewState();
}

class _FutureBuilderPreviewState extends State<FutureBuilderPreview> {
  Future<String>? _future;

  Future<String> _simulatedAsyncCall(int delaySeconds, bool shouldFail) async {
    await Future<void>.delayed(Duration(seconds: delaySeconds));
    if (shouldFail) {
      throw Exception('Failed to fetch data from the server.');
    }
    return 'Data loaded successfully!';
  }

  void _triggerFuture(int delaySeconds, bool shouldFail) {
    setState(() {
      _future = _simulatedAsyncCall(delaySeconds, shouldFail);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FutureBuilderConfigBloc, FutureBuilderConfigState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: () => _triggerFuture(state.delaySeconds, state.shouldFail),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Asynchronous Future'),
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: FutureBuilder<String>(
                  future: _future,
                  initialData: state.useInitialData ? 'Placeholder Initial Data' : null,
                  builder: (context, snapshot) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'FutureBuilder Status:',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Text('Connection State: '),
                            Chip(
                              label: Text(snapshot.connectionState.name),
                              backgroundColor: Colors.blue.withValues(alpha: 0.15),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Divider(),
                        const SizedBox(height: 12),
                        if (snapshot.hasError) ...[
                          const Row(
                            children: [
                              Icon(Icons.error_outline, color: Colors.redAccent),
                              SizedBox(width: 8),
                              Text('Error Occurred', style: TextStyle(color: Colors.redAccent)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('${snapshot.error}', style: const TextStyle(fontFamily: 'monospace')),
                        ] else if (snapshot.hasData) ...[
                          const Row(
                            children: [
                              Icon(Icons.check_circle_outline, color: Colors.green),
                              SizedBox(width: 8),
                              Text('Success / Data Available', style: TextStyle(color: Colors.green)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            snapshot.data!,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                        ] else ...[
                          const Row(
                            children: [
                              Icon(Icons.info_outline, color: Colors.grey),
                              SizedBox(width: 8),
                              Text('Waiting for Future...'),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Center(child: CircularProgressIndicator()),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
