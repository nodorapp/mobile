import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:nodorap/features/documents/domain/domain.dart';

part 'documents_list_state.freezed.dart';

@freezed
sealed class DocumentsListState with _$DocumentsListState {
  const factory DocumentsListState.initial() = DocumentsListInitial;
  const factory DocumentsListState.loaded(List<Document> documents) =
      DocumentsListLoaded;
}
