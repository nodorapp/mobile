import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/features/documents/domain/domain.dart';

import 'documents_list_state.dart';

@lazySingleton
class DocumentsListCubit extends Cubit<DocumentsListState> {
  DocumentsListCubit(this._repository)
      : super(const DocumentsListState.initial());

  final DocumentsRepository _repository;
  StreamSubscription<List<Document>>? _subscription;

  void watch(String projectId) {
    unawaited(_subscription?.cancel());
    _subscription = _repository
        .watchDocuments(projectId)
        .listen((documents) => emit(DocumentsListState.loaded(documents)));
  }

  @override
  Future<void> close() {
    unawaited(_subscription?.cancel());
    return super.close();
  }
}
