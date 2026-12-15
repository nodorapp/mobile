import 'package:flutter_test/flutter_test.dart';
import 'package:nodorap/core/core.dart';
import 'package:nodorap/features/tickets/tickets.dart';

class _FakeTicketsRepository implements TicketsRepository {
  List<Ticket> tickets = const [];
  AppFailure? listTicketsFailure;
  AppFailure? createTicketFailure;
  AppFailure? createMessageFailure;
  AppFailure? attachMediaFailure;
  AppFailure? closeTicketFailure;
  Map<String, List<TicketMessage>> messagesByTicket = {};
  Map<String, List<TicketAttachment>> attachmentsByMessage = {};
  String? lastAttachedMessageId;
  String? lastClosedTicketId;

  @override
  Future<Result<List<Ticket>, AppFailure>> listTickets(
    String organizationId,
  ) async {
    if (listTicketsFailure != null) {
      return Result.failure(listTicketsFailure!);
    }
    return Result.success(tickets);
  }

  @override
  Future<Result<Ticket, AppFailure>> createTicket({
    required String organizationId,
    required String title,
  }) async {
    if (createTicketFailure != null) {
      return Result.failure(createTicketFailure!);
    }
    return Result.success(
      Ticket(
        id: 'ticket-1',
        organizationId: organizationId,
        title: title,
        isClosed: false,
      ),
    );
  }

  @override
  Future<Result<Empty, AppFailure>> closeTicket(String ticketId) async {
    lastClosedTicketId = ticketId;
    if (closeTicketFailure != null) return Result.failure(closeTicketFailure!);
    return const Result.success(empty);
  }

  @override
  Future<Result<List<TicketMessage>, AppFailure>> listMessages(
    String ticketId,
  ) async {
    return Result.success(messagesByTicket[ticketId] ?? const []);
  }

  @override
  Future<Result<TicketMessage, AppFailure>> createMessage({
    required String ticketId,
    required String message,
  }) async {
    if (createMessageFailure != null) {
      return Result.failure(createMessageFailure!);
    }
    final created = TicketMessage(
      id: 'message-${messagesByTicket[ticketId]?.length ?? 0}',
      ticketId: ticketId,
      authorId: 'user-1',
      message: message,
    );
    messagesByTicket[ticketId] = [
      ...messagesByTicket[ticketId] ?? const [],
      created,
    ];
    return Result.success(created);
  }

  @override
  Future<Result<List<TicketAttachment>, AppFailure>> listMessageMedia(
    String messageId,
  ) async {
    return Result.success(attachmentsByMessage[messageId] ?? const []);
  }

  @override
  Future<Result<Empty, AppFailure>> attachMedia({
    required String messageId,
    required String localFilePath,
    required String mimeType,
    required int sizeBytes,
  }) async {
    lastAttachedMessageId = messageId;
    if (attachMediaFailure != null) return Result.failure(attachMediaFailure!);
    attachmentsByMessage[messageId] = [
      ...attachmentsByMessage[messageId] ?? const [],
      const TicketAttachment(id: 'attachment-1', status: 'pending'),
    ];
    return const Result.success(empty);
  }
}

void main() {
  late _FakeTicketsRepository repository;

  setUp(() => repository = _FakeTicketsRepository());

  group('TicketsListCubit —', () {
    test('loads the organization\'s tickets', () async {
      repository.tickets = const [
        Ticket(
          id: 'ticket-1',
          organizationId: 'org-1',
          title: 'Broken scale',
          isClosed: false,
        ),
      ];
      final cubit = TicketsListCubit(repository);

      await cubit.load('org-1');

      expect(cubit.state, isA<TicketsListLoaded>());
      expect((cubit.state as TicketsListLoaded).tickets, hasLength(1));
    });

    test('surfaces a repository failure', () async {
      repository.listTicketsFailure = const ServerFailure(message: 'nope');
      final cubit = TicketsListCubit(repository);

      await cubit.load('org-1');

      expect(cubit.state, isA<TicketsListFailureState>());
    });
  });

  group('TicketFormCubit —', () {
    test('createTicket reaches success with the created ticket', () async {
      final cubit = TicketFormCubit(repository);

      await cubit.createTicket(organizationId: 'org-1', title: 'Broken scale');

      final state = cubit.state as TicketFormSuccess;
      expect(state.ticket.title, 'Broken scale');
    });
  });

  group('TicketDetailCubit —', () {
    test('load fans out an attachment fetch per message', () async {
      repository.messagesByTicket['ticket-1'] = const [
        TicketMessage(
          id: 'message-1',
          ticketId: 'ticket-1',
          authorId: 'user-1',
          message: 'It broke',
        ),
      ];
      repository.attachmentsByMessage['message-1'] = const [
        TicketAttachment(id: 'attachment-1', status: 'available'),
      ];
      final cubit = TicketDetailCubit(repository);

      await cubit.load('ticket-1');

      final state = cubit.state as TicketDetailLoaded;
      expect(state.messages, hasLength(1));
      expect(state.attachmentsByMessageId['message-1'], hasLength(1));
    });

    test('sendMessage reloads the thread on success', () async {
      final cubit = TicketDetailCubit(repository);
      await cubit.load('ticket-1');

      final failure = await cubit.sendMessage(
        ticketId: 'ticket-1',
        message: 'Still broken',
      );

      expect(failure, isNull);
      final state = cubit.state as TicketDetailLoaded;
      expect(state.messages, hasLength(1));
    });

    test('attachMedia forwards the message id and refreshes it', () async {
      repository.messagesByTicket['ticket-1'] = const [
        TicketMessage(
          id: 'message-1',
          ticketId: 'ticket-1',
          authorId: 'user-1',
          message: 'It broke',
        ),
      ];
      final cubit = TicketDetailCubit(repository);
      await cubit.load('ticket-1');

      final failure = await cubit.attachMedia(
        messageId: 'message-1',
        localFilePath: '/tmp/photo.jpg',
        mimeType: 'image/jpeg',
        sizeBytes: 2048,
      );

      expect(failure, isNull);
      expect(repository.lastAttachedMessageId, 'message-1');
      final state = cubit.state as TicketDetailLoaded;
      expect(state.attachmentsByMessageId['message-1'], hasLength(1));
    });

    test('closeTicket surfaces a repository failure', () async {
      repository.closeTicketFailure = const ServerFailure(message: 'nope');
      final cubit = TicketDetailCubit(repository);

      final failure = await cubit.closeTicket('ticket-1');

      expect(failure, isNotNull);
      expect(repository.lastClosedTicketId, 'ticket-1');
    });
  });
}
