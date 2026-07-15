import 'package:flutter/material.dart';
import '../../bloc/theme_config_state.dart';

class ComponentsPreview extends StatelessWidget {
  final ThemeConfigState state;

  const ComponentsPreview({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final padding = state.defaultPadding;
    final cardMargin = state.cardMargin;

    final headerStyle = TextStyle(
      fontWeight: FontWeight.bold,
      color: state.textPrimaryColor,
      fontSize: 16,
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Component Gallery',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: state.textPrimaryColor,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Preview all common Material Design components styled by the active theme.',
            style: TextStyle(color: state.textSecondaryColor, fontSize: 14),
          ),
          const SizedBox(height: 24),

          // 1. Buttons
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Buttons', style: headerStyle),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Elevated'),
                      ),
                      FilledButton(
                        onPressed: () {},
                        child: const Text('Filled'),
                      ),
                      FilledButton.tonal(
                        onPressed: () {},
                        child: const Text('Tonal'),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        child: const Text('Outlined'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Text'),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add),
                        label: const Text('Icon'),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border),
                        color: state.primaryColor,
                      ),
                      FloatingActionButton.small(
                        onPressed: () {},
                        backgroundColor: state.primaryColor,
                        foregroundColor: state.isDark ? Colors.black : Colors.white,
                        child: const Icon(Icons.navigation),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 2. Chips
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Chips', style: headerStyle),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      FilterChip(
                        label: const Text('Filter (Selected)'),
                        selected: true,
                        onSelected: (val) {},
                      ),
                      FilterChip(
                        label: const Text('Filter (Unselected)'),
                        selected: false,
                        onSelected: (val) {},
                      ),
                      const Chip(
                        label: Text('Basic Chip'),
                      ),
                      InputChip(
                        label: const Text('Input Chip'),
                        onDeleted: () {},
                      ),
                      ActionChip(
                        label: const Text('Action Chip'),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 3. Text Fields
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Text Fields', style: headerStyle),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Outlined Input',
                      hintText: 'Enter some text',
                      prefixIcon: Icon(Icons.edit_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Search with Suffix',
                      hintText: 'Search queries...',
                      suffixIcon: Icon(Icons.search),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. Selection Controls
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selection Controls', style: headerStyle),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Switch(
                        value: true,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Switch (On)', style: TextStyle(color: state.textPrimaryColor)),
                      const SizedBox(width: 24),
                      Switch(
                        value: false,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Switch (Off)', style: TextStyle(color: state.textPrimaryColor)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Checkbox(
                        value: true,
                        activeColor: state.primaryColor,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Checkbox (Checked)', style: TextStyle(color: state.textPrimaryColor)),
                      const SizedBox(width: 24),
                      Checkbox(
                        value: false,
                        activeColor: state.primaryColor,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Checkbox (Unchecked)', style: TextStyle(color: state.textPrimaryColor)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Radio<int>(
                        value: 1,
                        groupValue: 1,
                        activeColor: state.primaryColor,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Radio (Selected)', style: TextStyle(color: state.textPrimaryColor)),
                      const SizedBox(width: 24),
                      Radio<int>(
                        value: 2,
                        groupValue: 1,
                        activeColor: state.primaryColor,
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 8),
                      Text('Radio (Unselected)', style: TextStyle(color: state.textPrimaryColor)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 5. Progress Indicators
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Progress Indicators', style: headerStyle),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      CircularProgressIndicator(
                        value: 0.65,
                        valueColor: AlwaysStoppedAnimation<Color>(state.primaryColor),
                        backgroundColor: state.textSecondaryColor.withAlpha(40),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.65,
                          valueColor: AlwaysStoppedAnimation<Color>(state.primaryColor),
                          backgroundColor: state.textSecondaryColor.withAlpha(40),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 6. Feedback Colors
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Feedback Colors', style: headerStyle),
                  const SizedBox(height: 16),
                  _buildFeedbackBanner(
                    color: state.successColor,
                    textColor: Colors.white,
                    icon: Icons.check_circle_outline,
                    message: 'Success: Action completed successfully.',
                  ),
                  const SizedBox(height: 12),
                  _buildFeedbackBanner(
                    color: state.warningColor,
                    textColor: Colors.white,
                    icon: Icons.warning_amber_outlined,
                    message: 'Warning: Attention is required for this setting.',
                  ),
                  const SizedBox(height: 12),
                  _buildFeedbackBanner(
                    color: state.errorColor,
                    textColor: Colors.white,
                    icon: Icons.error_outline,
                    message: 'Error: Something went wrong, please try again.',
                  ),
                ],
              ),
            ),
          ),

          // 7. List Tiles
          Card(
            margin: EdgeInsets.symmetric(vertical: cardMargin),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('List Tiles', style: headerStyle),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: state.primaryColor.withAlpha(30),
                      child: Icon(Icons.person, color: state.primaryColor),
                    ),
                    title: Text(
                      'ListTile Title',
                      style: TextStyle(fontWeight: FontWeight.bold, color: state.textPrimaryColor),
                    ),
                    subtitle: Text('This is a subtitle description.', style: TextStyle(color: state.textSecondaryColor)),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16, color: state.textSecondaryColor),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: Text(
                      'SwitchListTile Title',
                      style: TextStyle(fontWeight: FontWeight.bold, color: state.textPrimaryColor),
                    ),
                    subtitle: Text('Enable or disable this preference.', style: TextStyle(color: state.textSecondaryColor)),
                    value: true,
                    activeThumbColor: state.primaryColor,
                    onChanged: (val) {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeedbackBanner({
    required Color color,
    required Color textColor,
    required IconData icon,
    required String message,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(state.borderRadius),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
