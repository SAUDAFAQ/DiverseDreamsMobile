// orders_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'dashboard_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final FirebaseFirestore _firestore;

  OrdersCubit(this._firestore)
      : super(const OrdersState(
          selectedFilter: 'all',
          searchDate: '',
          isSearchExpanded: false,
        ));

  void updateFilter(String filter) {
    emit(state.copyWith(selectedFilter: filter));
  }

  void updateSearchDate(String date) {
    emit(state.copyWith(searchDate: date));
  }

  void toggleSearchExpanded() {
    emit(state.copyWith(isSearchExpanded: !state.isSearchExpanded));
  }

  Future<void> updateDeliveredStatus(String docId) async {
    try {
      await _firestore.collection('print_stories').doc(docId).update({
        'delivered': true,
      });
    } catch (e) {
      throw Exception('Error updating status: $e');
    }
  }

  Future<void> deleteStory(String docId) async {
    try {
      await _firestore.collection('print_stories').doc(docId).delete();
    } catch (e) {
      throw Exception('Error deleting story: $e');
    }
  }
}
