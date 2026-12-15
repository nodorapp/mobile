import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/domain/domain.dart';

import 'document_form_state.dart';

@lazySingleton
class DocumentFormCubit extends Cubit<DocumentFormState> {
  DocumentFormCubit(this._repository)
      : super(const DocumentFormState.initial());

  final DocumentsRepository _repository;

  Future<void> createDocument({
    required String projectId,
    required String title,
    required String category,
    required String pickedFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    emit(const DocumentFormState.submitting());
    final result = await _repository.createDocument(
      projectId: projectId,
      title: title,
      category: category,
      pickedFilePath: pickedFilePath,
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
    result.when(
      success: (_) => emit(const DocumentFormState.success()),
      failure: (failure) => emit(DocumentFormState.failure(failure)),
    );
  }

  void reset() => emit(const DocumentFormState.initial());
}
