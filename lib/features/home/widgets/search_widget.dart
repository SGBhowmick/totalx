import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/home/users/users_bloc.dart';
import 'package:totalx/features/home/users/users_event.dart';

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45,
      child: SearchBar(
        side: WidgetStatePropertyAll(
          BorderSide(color: Colors.black.withAlpha(100)),
        ),
        elevation: WidgetStatePropertyAll(0),

        backgroundColor: WidgetStatePropertyAll(Colors.grey.shade200),
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Icon(
            Icons.search_sharp,
            size: 30,
            color: Colors.grey.shade700,
          ),
        ),
        hintText: 'search by name ',
        hintStyle: WidgetStatePropertyAll(
          TextStyle(color: Colors.grey.shade500, fontSize: 14),
        ),
        onChanged: (value) {
          context.read<UserBloc>().add(UpdateSearch(value));
        },
      ),
    );
  }
}
