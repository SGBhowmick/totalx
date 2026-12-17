import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/home/users/users_bloc.dart';
import 'package:totalx/features/home/users/users_event.dart';
import 'package:totalx/features/home/users/users_state.dart';
import 'package:totalx/features/home/widgets/addnewuser.dart';
import 'package:totalx/features/home/widgets/bottomsort_widget.dart';
import 'package:totalx/features/home/widgets/list_widget.dart';
import 'package:totalx/features/home/widgets/location_widget.dart';
import 'package:totalx/features/home/widgets/search_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider<UserBloc>(
      create: (_) => UserBloc()..add(LoadUsers()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: Colors.grey.shade100,
            appBar: AppBar(
              toolbarHeight: 100,
              title: const LocationWidget(),
              backgroundColor: Colors.black,
            ),
            floatingActionButton: FloatingActionButton(
              enableFeedback: true,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(36),
              ),
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              onPressed: () async {
                final added = await showAddUserDialog(context);
                if (added == true && context.mounted) {
                  context.read<UserBloc>().add(LoadUsers());
                }
              },
              child: const Icon(Icons.add),
            ),
            body: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 8),
                  Row(
                    children: [
                      const Expanded(child: SearchWidget()),
                      const SizedBox(width: 10),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: ShapeDecoration(
                          color: Colors.black,
                          shape: ContinuousRectangleBorder(
                            borderRadius: BorderRadius.circular(36),
                          ),
                        ),
                        child: IconButton(
                          onPressed: () => showSortSheet(context),
                          icon: Image.asset(
                            'assets/icons/sort.png',
                            width: 42,
                            height: 42,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Users Lists',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: BlocBuilder<UserBloc, UserState>(
                      builder: (context, state) {
                        final visible = state.visibleUsers;
                        return ListView.builder(
                          itemCount: visible.length,
                          itemBuilder: (context, index) {
                            final u = visible[index];
                            return ListWidget(u: u);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
