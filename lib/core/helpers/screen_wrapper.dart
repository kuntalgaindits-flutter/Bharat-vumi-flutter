import 'package:flutter/material.dart';

class CommonScreenWrapper extends StatelessWidget {
  final Widget? header;
  final Widget body;
  final bool containsScrollable;

  const CommonScreenWrapper({
    super.key,
    this.header,
    required this.body,
    this.containsScrollable = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = Theme.of(context).scaffoldBackgroundColor; // 👈

    if (containsScrollable) {
      return ColoredBox(
        color: bgColor,
        child: CustomScrollView(
          slivers: [
            if (header != null) SliverToBoxAdapter(child: header!),
            SliverToBoxAdapter(child: body),
          ],
        ),
      );
    }

    return ColoredBox(
      color: bgColor,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (header != null) header!,
                    Expanded(child: body),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
