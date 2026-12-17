enum AgeSortOption { all, below60, above60 }

abstract class UserEvent {}

class LoadUsers extends UserEvent {}

class LoadMoreUsers extends UserEvent {}

class UpdateSearch extends UserEvent {
  final String query;
  UpdateSearch(this.query);
}

class ApplyAgeSort extends UserEvent {
  final AgeSortOption option;
  ApplyAgeSort(this.option);
}
