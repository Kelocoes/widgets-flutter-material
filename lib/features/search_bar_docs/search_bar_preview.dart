import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/search_bar_bloc.dart';
import 'bloc/search_bar_event.dart';
import 'bloc/search_bar_state.dart';

class SearchBarPreview extends StatefulWidget {
  const SearchBarPreview({super.key});

  @override
  State<SearchBarPreview> createState() => _SearchBarPreviewState();
}

class _SearchBarPreviewState extends State<SearchBarPreview> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchBarConfigBloc, SearchBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<SearchBarConfigBloc>();
        
        // Sync text from state if it changed externally (like reset)
        if (_controller.text != state.text) {
          _controller.text = state.text;
          // Move cursor to the end
          _controller.selection = TextSelection.fromPosition(
            TextPosition(offset: _controller.text.length),
          );
        }

        final theme = Theme.of(context);
        final mockItems = [
          'Flutter Widgets',
          'Material Design 3',
          'State Management BLoC',
          'Layout GridView',
          'BottomSheet Feedback',
          'SearchBar Input',
        ];

        final filteredItems = mockItems
            .where((item) => item.toLowerCase().contains(state.text.toLowerCase()))
            .toList();

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SearchBar(
                controller: _controller,
                hintText: state.hintText,
                elevation: WidgetStateProperty.all(state.elevation),
                backgroundColor: state.backgroundColor != null
                    ? WidgetStateProperty.all(state.backgroundColor)
                    : null,
                padding: WidgetStateProperty.all(
                  EdgeInsets.symmetric(horizontal: state.paddingDouble),
                ),
                leading: state.showLeading
                    ? const Icon(Icons.search)
                    : null,
                trailing: state.showTrailing
                    ? [
                        if (state.text.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              bloc.add(const UpdateText(''));
                            },
                          )
                        else
                          const Icon(Icons.mic),
                      ]
                    : null,
                onChanged: (val) => bloc.add(UpdateText(val)),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  state.text.isEmpty ? 'All Items' : 'Search Results',
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: filteredItems.isEmpty
                    ? Center(
                        child: Text(
                          'No results found',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredItems.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            leading: const Icon(Icons.info_outline),
                            title: Text(filteredItems[index]),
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
