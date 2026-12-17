import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:totalx/features/home/users/users_event.dart';
import 'package:totalx/features/home/users/users_model.dart';
import 'package:totalx/features/home/users/users_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final FirebaseFirestore db = FirebaseFirestore.instance;
  final int pageSize = 10;

  UserBloc() : super(UserState()) {
    on<LoadUsers>(_onLoadUsers);
    on<LoadMoreUsers>(_onLoadMoreUsers);
    on<UpdateSearch>((e, emit) => emit(state.copyWith(search: e.query)));
    on<ApplyAgeSort>((e, emit) => emit(state.copyWith(sortOption: e.option)));
  }

  Future<void> _onLoadUsers(LoadUsers event, Emitter<UserState> emit) async {
    emit(
      state.copyWith(loading: true, users: [], lastDoc: null, hasMore: true),
    );
    try {
      final snap = await db
          .collection('users')
          .orderBy('createdAt', descending: true)
          .limit(pageSize)
          .get();

      emit(
        state.copyWith(
          users: snap.docs.map(UserModel.fromDoc).toList(),
          lastDoc: snap.docs.isNotEmpty ? snap.docs.last : null,
          hasMore: snap.docs.length == pageSize,
          loading: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(loading: false));
    }
  }

  Future<void> _onLoadMoreUsers(
    LoadMoreUsers event,
    Emitter<UserState> emit,
  ) async {
    if (state.loadingMore || !state.hasMore || state.lastDoc == null) return;
    emit(state.copyWith(loadingMore: true));

    try {
      final snap = await db
          .collection('users')
          .orderBy('createdAt', descending: true)
          .startAfterDocument(state.lastDoc!)
          .limit(pageSize)
          .get();

      final more = snap.docs.map(UserModel.fromDoc).toList();
      emit(
        state.copyWith(
          users: [...state.users, ...more],
          lastDoc: snap.docs.isNotEmpty ? snap.docs.last : state.lastDoc,
          hasMore: snap.docs.length == pageSize,
          loadingMore: false,
        ),
      );
    } catch (_) {
      emit(state.copyWith(loadingMore: false));
    }
  }
}
