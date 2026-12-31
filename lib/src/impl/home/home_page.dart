import 'package:dev_widgets/src/impl/home/home_card.dart';
import 'package:dev_widgets/src/impl/layout/yaru/providers/selected_group_provider.dart';
import 'package:dev_widgets/src/impl/tools.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final selectedGroup = ref.watch(selectedGroupProvider);

    final tools = allTools
        .where((t) => selectedGroup != null
            ? t.group.name == selectedGroup.name
            : t.group.name != "home")
        .toList();

    return ResponsiveGridView.builder(
      itemCount: tools.length,
      padding: const EdgeInsets.all(8.0),
      shrinkWrap: true,
      gridDelegate: ResponsiveGridDelegate(
          crossAxisSpacing: MediaQuery.of(context).size.width < 600 ? 8 : 100,
          mainAxisSpacing: MediaQuery.of(context).size.width < 600 ? 8 : 50,
          childAspectRatio: MediaQuery.of(context).size.width < 600 ? 4 / 1 : 3 / 1.5,
          maxCrossAxisExtent: MediaQuery.of(context).size.width < 600 ? 600 : 300,
          minCrossAxisExtent: 300),
      itemBuilder: (BuildContext context, int index) => HomeCard(tools[index]),
    );
  }
}
