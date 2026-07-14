import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/refresh_indicator_bloc.dart';
import 'bloc/refresh_indicator_state.dart';

class RefreshIndicatorPreview extends StatefulWidget {
  const RefreshIndicatorPreview({super.key});

  @override
  State<RefreshIndicatorPreview> createState() => _RefreshIndicatorPreviewState();
}

class _RefreshIndicatorPreviewState extends State<RefreshIndicatorPreview> {
  int _refreshCount = 0;
  DateTime? _lastRefresh;

  Future<void> _handleRefresh() async {
    await Future<void>.delayed(const Duration(seconds: 1));
    if (mounted) {
      setState(() {
        _refreshCount++;
        _lastRefresh = DateTime.now();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RefreshIndicatorConfigBloc, RefreshIndicatorConfigState>(
      builder: (context, state) {
        return RefreshIndicator(
          color: state.color,
          backgroundColor: state.backgroundColor,
          strokeWidth: state.strokeWidth,
          displacement: state.displacement,
          edgeOffset: state.edgeOffset,
          triggerMode: state.triggerMode,
          onRefresh: _handleRefresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              const SizedBox(height: 40),
              const Icon(
                Icons.arrow_downward,
                size: 48,
                color: Colors.grey,
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Pull down to trigger refresh',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Refresh Count: $_refreshCount',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _lastRefresh == null
                            ? 'Never refreshed'
                            : 'Last refreshed: ${_lastRefresh!.hour.toString().padLeft(2, '0')}:${_lastRefresh!.minute.toString().padLeft(2, '0')}:${_lastRefresh!.second.toString().padLeft(2, '0')}',
                        style: const TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              ...List.generate(10, (index) => ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('List Item ${index + 1}'),
                subtitle: const Text('Drag down from here to refresh'),
              )),
            ],
          ),
        );
      },
    );
  }
}
