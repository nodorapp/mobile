import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/documents/documents.dart';

class _FakeDocumentsRepository implements DocumentsRepository {
  final _documentsController = StreamController<List<Document>>.broadcast();
  AppFailure? failure;
  String? lastProjectId;
  String? lastTitle;
  String? lastCategory;
  String? lastPickedFilePath;
  String? lastMimeType;
  int? lastSizeBytes;

  void emitDocuments(List<Document> documents) =>
      _documentsController.add(documents);

  @override
  Stream<List<Document>> watchDocuments(String projectId) =>
      _documentsController.stream;

  @override
  Future<Result<Empty, AppFailure>> createDocument({
    required String projectId,
    required String title,
    required String category,
    required String pickedFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    lastProjectId = projectId;
    lastTitle = title;
    lastCategory = category;
    lastPickedFilePath = pickedFilePath;
    lastMimeType = mimeType;
    lastSizeBytes = sizeBytes;
    if (failure != null) return Result.failure(failure!);
    return const Result.success(empty);
  }
}

Document _document({String? serverId}) => Document(
      id: 'local-1',
      projectId: 'project-1',
      title: 'Permit',
      category: DocumentCategories.legal,
      createdAt: DateTime.utc(2026),
      serverId: serverId,
    );

void main() {
  late _FakeDocumentsRepository repository;

  setUp(() => repository = _FakeDocumentsRepository());

  group('DocumentsListCubit —', () {
    test('reflects whatever the repository stream emits', () async {
      final cubit = DocumentsListCubit(repository);
      cubit.watch('project-1');

      repository.emitDocuments([_document()]);
      await Future<void>.delayed(Duration.zero);

      expect(cubit.state, isA<DocumentsListLoaded>());
      expect((cubit.state as DocumentsListLoaded).documents, hasLength(1));
    });
  });

  group('DocumentFormCubit —', () {
    test('createDocument forwards the picked file and reaches success',
        () async {
      final cubit = DocumentFormCubit(repository);

      await cubit.createDocument(
        projectId: 'project-1',
        title: 'Permit',
        category: DocumentCategories.legal,
        pickedFilePath: '/tmp/permit.pdf',
        mimeType: 'application/pdf',
        sizeBytes: 1024,
      );

      expect(cubit.state, const DocumentFormState.success());
      expect(repository.lastProjectId, 'project-1');
      expect(repository.lastTitle, 'Permit');
      expect(repository.lastCategory, DocumentCategories.legal);
      expect(repository.lastPickedFilePath, '/tmp/permit.pdf');
      expect(repository.lastMimeType, 'application/pdf');
      expect(repository.lastSizeBytes, 1024);
    });

    test('surfaces a repository failure', () async {
      repository.failure = const ServerFailure(message: 'nope');
      final cubit = DocumentFormCubit(repository);

      await cubit.createDocument(
        projectId: 'project-1',
        title: 'Permit',
        category: DocumentCategories.legal,
        pickedFilePath: '/tmp/permit.pdf',
        mimeType: 'application/pdf',
        sizeBytes: 1024,
      );

      expect(cubit.state, isA<DocumentFormFailureState>());
    });

    test('reset returns to initial', () {
      final cubit = DocumentFormCubit(repository);
      cubit.reset();
      expect(cubit.state, const DocumentFormState.initial());
    });
  });
}
