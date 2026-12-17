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
    backgroundColor: Colors.white,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
          Widget buildOption(String label, AgeSortOption option) {
            final isSelected = selected == option;
            return ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              onTap: () {
                setModalState(() => selected = option);
                bloc.add(ApplyAgeSort(option));
                Navigator.pop(ctx);
              },
              leading: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? Colors.blueAccent : Colors.grey,
                    width: isSelected ? 5 : 2,
                  ),
                ),
              ),
              title: Text(label),
            );
          }

          return SizedBox(
            height: 280,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sort',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  buildOption('All', AgeSortOption.all),
                  buildOption('Age: Below 60', AgeSortOption.below60),
                  buildOption('Age: Above 60', AgeSortOption.above60),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
