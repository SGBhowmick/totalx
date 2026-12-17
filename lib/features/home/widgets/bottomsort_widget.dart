import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/home/users/users_bloc.dart';
import 'package:totalx/features/home/users/users_event.dart';

class BottomSortWidget extends StatelessWidget {
  const BottomSortWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Sort users',
      icon: const Icon(Icons.sort),
      onPressed: () => showSortSheet(context),
    );
  }
}

void showSortSheet(BuildContext context) {
  final bloc = context.read<UserBloc>();
  AgeSortOption selected = bloc.state.sortOption;

  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sort',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                RadioGroup<AgeSortOption>(
                  groupValue: selected,
                  onChanged: (val) {
                    if (val == null) return;
                    setModalState(() => selected = val);
                    bloc.add(ApplyAgeSort(val));
                    Navigator.pop(ctx);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      RadioListTile<AgeSortOption>(
                        title: Text('All'),
                        value: AgeSortOption.all,
                      ),
                      RadioListTile<AgeSortOption>(
                        title: Text('Age: Below 25'),
                        value: AgeSortOption.below25,
                      ),
                      RadioListTile<AgeSortOption>(
                        title: Text('Age: Above 25'),
                        value: AgeSortOption.above25,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
