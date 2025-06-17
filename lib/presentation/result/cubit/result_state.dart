import 'package:freezed_annotation/freezed_annotation.dart';

part 'result_state.freezed.dart';

@freezed
class ResultState with _$ResultState {
  const factory ResultState.initial() = ResultInitial;
  const factory ResultState.loading() = ResultLoading;
  const factory ResultState.audioReady() = ResultAudioReady;
  const factory ResultState.error(String message) = ResultError;
  const factory ResultState.printReady(String checkoutUrl) = ResultPrintReady;
  const factory ResultState.pdfDownloaded() = ResultPdfDownloaded;
}
