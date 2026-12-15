import 'package:flutter/material.dart';

/// iOS's grouped-table-view section, generalized from the Home screen's
/// pilot of the design system (Fase 8 polish) so every list screen gets
/// the same flat, shadowless card with hairline row dividers — any row
/// widget (usually a [ListTile]) can be a child, nothing here is
/// list-item-specific.
class AppGroupedCard extends StatelessWidget {
  const AppGroupedCard(
      {required this.children, this.dividerIndent = 16, super.key});

  final List<Widget> children;

  /// How far the divider between rows is inset from the left — pass the
  /// width of a row's own leading icon/avatar plus its gap so the line
  /// starts under the row's title, not under its icon.
  final double dividerIndent;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Padding(
                padding: EdgeInsets.only(left: dividerIndent),
                child: const Divider(height: 1),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}
