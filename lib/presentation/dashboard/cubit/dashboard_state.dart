// orders_state.dart

class OrdersState {
  final String selectedFilter;
  final String searchDate;
  final bool isSearchExpanded;

  const OrdersState({
    required this.selectedFilter,
    required this.searchDate,
    required this.isSearchExpanded,
  });

  OrdersState copyWith({
    String? selectedFilter,
    String? searchDate,
    bool? isSearchExpanded,
  }) {
    return OrdersState(
      selectedFilter: selectedFilter ?? this.selectedFilter,
      searchDate: searchDate ?? this.searchDate,
      isSearchExpanded: isSearchExpanded ?? this.isSearchExpanded,
    );
  }
}
