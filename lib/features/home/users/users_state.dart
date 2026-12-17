import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:totalx/features/home/users/users_event.dart';
import 'package:totalx/features/home/users/users_model.dart';

const _unset = Object();

class UserState {
  final List<UserModel> users;
  final DocumentSnapshot<Map<String, dynamic>>? lastDoc;
  final bool hasMore;
  final bool loading;
  final bool loadingMore;
  final String search;
  final AgeSortOption sortOption;

  UserState({
    this.users = const [],
    this.lastDoc,
    this.hasMore = true,
    this.loading = false,
    this.loadingMore = false,
    this.search = '',
    this.sortOption = AgeSortOption.all,
  });

  List<UserModel> get visibleUsers {
    final q = search.trim().toLowerCase();
    return users.where((u) {
      final matchText = q.isEmpty ||
          u.name.toLowerCase().contains(q) ||
          u.phone.toLowerCase().contains(q);

      final matchAge = switch (sortOption) {
        AgeSortOption.all => true,
        AgeSortOption.below25 => u.age < 25,
        AgeSortOption.above25 => u.age > 25,
      };

      return matchText && matchAge;
    }).toList();
  }

  UserState copyWith({
    List<UserModel>? users,
    Object? lastDoc = _unset,
    bool? hasMore,
    bool? loading,
    bool? loadingMore,
    String? search,
    AgeSortOption? sortOption,
  }) =>
      UserState(
        users: users ?? this.users,
        lastDoc: identical(lastDoc, _unset)
            ? this.lastDoc
            : lastDoc as DocumentSnapshot<Map<String, dynamic>>?,
        hasMore: hasMore ?? this.hasMore,
        loading: loading ?? this.loading,
        loadingMore: loadingMore ?? this.loadingMore,
        search: search ?? this.search,
        sortOption: sortOption ?? this.sortOption,
      );
}