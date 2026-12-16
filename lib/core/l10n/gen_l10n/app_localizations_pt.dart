// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get helloWorld => 'Olá Mundo';

  @override
  String get loginWelcomeTitle => 'Bem-vindo';

  @override
  String get loginSignInWithGoogle => 'Entrar com o Google';

  @override
  String get homeSignedIn => 'Sessão iniciada';

  @override
  String homeSignedInAs(String email) {
    return 'Sessão iniciada como $email';
  }

  @override
  String get homeSignOut => 'Sair';

  @override
  String get homeAppearance => 'Aparência';

  @override
  String get homeDarkMode => 'Modo escuro';

  @override
  String get organizationsTitle => 'Organizações';

  @override
  String get organizationsEmpty =>
      'Você ainda não pertence a nenhuma organização';

  @override
  String get projectsTitle => 'Projetos';

  @override
  String get projectsEmpty =>
      'Ainda não há projetos — toque em + para criar um';

  @override
  String get projectPendingSync => 'Pendente de sincronização';

  @override
  String get projectCreateTitle => 'Novo projeto';

  @override
  String get projectEditTitle => 'Editar projeto';

  @override
  String get projectNameLabel => 'Nome';

  @override
  String get projectNameRequired => 'O nome é obrigatório';

  @override
  String get projectSaveButton => 'Salvar';

  @override
  String get projectDeleteConfirmTitle => 'Excluir projeto?';

  @override
  String get projectDeleteConfirmMessage => 'Esta ação não pode ser desfeita.';

  @override
  String get projectDeleteCancel => 'Cancelar';

  @override
  String get projectDeleteConfirm => 'Excluir';

  @override
  String get projectFinishedBadge => 'Concluído';

  @override
  String projectOpenObservationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count observações abertas',
      one: '1 observação aberta',
      zero: 'Sem observações abertas',
    );
    return '$_temp0';
  }

  @override
  String projectActiveChecklistsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checklists pendentes',
      one: '1 checklist pendente',
      zero: 'Sem checklists pendentes',
    );
    return '$_temp0';
  }

  @override
  String get projectInfoTitle => 'Informações do projeto';

  @override
  String get projectInvestmentLabel => 'Investimento';

  @override
  String get projectSurfaceAreaLabel => 'Área';

  @override
  String get projectAddressLabel => 'Endereço';

  @override
  String get projectLocationLabel => 'Localização';

  @override
  String get projectLocationNotConfirmed => 'Ainda não confirmada';

  @override
  String projectLocationConfirmedAt(String date) {
    return 'Confirmada em $date';
  }

  @override
  String get projectConfirmLocationButton => 'Confirmar localização';

  @override
  String get projectLocationPermissionDenied =>
      'Permissão de localização negada';

  @override
  String get projectLocationPermissionDeniedForever =>
      'Permissão de localização negada permanentemente — ative-a nos Ajustes';

  @override
  String get projectLocationServiceDisabled =>
      'Ative os serviços de localização para confirmar a localização deste projeto';

  @override
  String get projectLocationConfirmedSnackbar => 'Localização confirmada';

  @override
  String get projectLogProgressButton => 'Registrar progresso';

  @override
  String get projectLogProgressTitle => 'Registrar progresso';

  @override
  String get projectLogProgressPercentLabel => 'Progresso (%)';

  @override
  String get projectLogProgressSnackbar => 'Progresso registrado';

  @override
  String projectProgressCardLabel(int percent) {
    return '$percent% concluído';
  }

  @override
  String get projectMembersTitle => 'Membros';

  @override
  String get projectMembersEmpty => 'Ainda não há membros';

  @override
  String get projectRemoveMemberConfirmTitle => 'Remover membro?';

  @override
  String get projectRemoveMemberConfirmMessage =>
      'Ele perderá acesso a este projeto.';

  @override
  String get observationsTitle => 'Observações';

  @override
  String get observationsEmpty =>
      'Ainda não há observações — toque em + para criar uma';

  @override
  String get observationPendingSync => 'Pendente de sincronização';

  @override
  String get observationNoComment => '(sem comentário)';

  @override
  String get observationCreateTitle => 'Nova observação';

  @override
  String get observationEditTitle => 'Editar observação';

  @override
  String get observationKindPhotoReport => 'Relatório fotográfico';

  @override
  String get observationKindFieldNote => 'Nota de campo';

  @override
  String get observationCommentLabel => 'Comentário';

  @override
  String get observationClassificationLabel => 'Classificação (1-5)';

  @override
  String observationClassificationValue(int level) {
    return 'Classificação: $level/5';
  }

  @override
  String get observationSaveButton => 'Salvar';

  @override
  String get observationHideConfirmTitle => 'Ocultar observação?';

  @override
  String get observationHideConfirmMessage =>
      'Ela deixará de aparecer na lista de observações do projeto.';

  @override
  String get observationHideCancel => 'Cancelar';

  @override
  String get observationHideConfirm => 'Ocultar';

  @override
  String get observationMediaTitle => 'Fotos';

  @override
  String get observationMediaEmpty => 'Ainda não há fotos';

  @override
  String get observationTakePhoto => 'Tirar foto';

  @override
  String get observationChooseFromGallery => 'Escolher da galeria';

  @override
  String get checklistsTitle => 'Listas de verificação';

  @override
  String get checklistsEmpty =>
      'Ainda não há listas de verificação — toque em + para criar uma';

  @override
  String get checklistPendingSync => 'Pendente de sincronização';

  @override
  String get checklistPendingSyncItems =>
      'Os itens desta lista aparecerão quando a sincronização terminar';

  @override
  String get checklistNoLocation => '(sem localização)';

  @override
  String get checklistFinishedBadge => 'Concluída';

  @override
  String get checklistTemplatePickerTitle => 'Escolher um modelo';

  @override
  String get checklistTemplatesEmpty =>
      'Não há modelos disponíveis para esta organização';

  @override
  String get checklistLocationLabel => 'Localização (opcional)';

  @override
  String get checklistCreateCancel => 'Cancelar';

  @override
  String get checklistCreateConfirm => 'Criar';

  @override
  String get checklistFinishConfirmTitle => 'Concluir lista de verificação?';

  @override
  String get checklistFinishConfirmMessage =>
      'Seus itens não poderão mais ser editados depois.';

  @override
  String get checklistFinishCancel => 'Cancelar';

  @override
  String get checklistFinishConfirm => 'Concluir';

  @override
  String get checklistItemPass => 'Conforme';

  @override
  String get checklistItemFail => 'Não conforme';

  @override
  String get checklistItemCommentDialogTitle => 'Comentário';

  @override
  String get checklistItemCommentSave => 'Salvar';

  @override
  String get checklistViewPlans => 'Ver planos';

  @override
  String get minutesTitle => 'Atas';

  @override
  String get minutesEmpty => 'Ainda não há atas — toque em + para criar uma';

  @override
  String get minutePendingSync => 'Pendente de sincronização';

  @override
  String get minuteFinishedBadge => 'Concluída';

  @override
  String get minuteProjectNotSynced =>
      'Este projeto precisa terminar de sincronizar antes de criar uma ata';

  @override
  String get minuteNoLocalDetail =>
      'Os pontos e participantes desta ata não estão disponíveis neste dispositivo';

  @override
  String get minuteCreateTitle => 'Nova ata';

  @override
  String get minuteTopicLabel => 'Tema';

  @override
  String get minutePointsLabel => 'Pontos';

  @override
  String get minutePointLabel => 'Ponto';

  @override
  String get minuteConclusionLabel => 'Conclusão (opcional)';

  @override
  String get minuteAddPoint => 'Adicionar ponto';

  @override
  String get minuteParticipantsLabel => 'Participantes';

  @override
  String get minuteSaveButton => 'Salvar';

  @override
  String get minuteSignButton => 'Assinar';

  @override
  String get minuteFinishConfirmTitle => 'Concluir ata?';

  @override
  String get minuteFinishConfirmMessage =>
      'Ela não poderá mais ser editada, assinada ou reaberta depois.';

  @override
  String get minuteFinishCancel => 'Cancelar';

  @override
  String get minuteFinishConfirm => 'Concluir';

  @override
  String get documentsTitle => 'Documentos';

  @override
  String get documentsEmpty =>
      'Ainda não há documentos — toque em + para adicionar um';

  @override
  String get documentPendingSync => 'Pendente de sincronização';

  @override
  String get documentUploadPending => 'Enviando…';

  @override
  String get documentUploaded => 'Enviado';

  @override
  String get documentCreateTitle => 'Novo documento';

  @override
  String get documentPickFile => 'Escolher um arquivo';

  @override
  String get documentTitleLabel => 'Título';

  @override
  String get documentCategoryLabel => 'Categoria';

  @override
  String get documentCategoryGeneral => 'Geral';

  @override
  String get documentCategoryLegal => 'Jurídico';

  @override
  String get documentCategoryTechnical => 'Técnico';

  @override
  String get documentCategoryAdministrative => 'Administrativo';

  @override
  String get documentCategoryOther => 'Outro';

  @override
  String get documentSaveButton => 'Salvar';

  @override
  String get ticketsTitle => 'Chamados de suporte';

  @override
  String get ticketsEmpty => 'Ainda não há chamados — toque em + para abrir um';

  @override
  String get ticketClosedBadge => 'Encerrado';

  @override
  String get ticketCreateTitle => 'Novo chamado';

  @override
  String get ticketTitleLabel => 'Título';

  @override
  String get ticketCreateCancel => 'Cancelar';

  @override
  String get ticketCreateConfirm => 'Criar';

  @override
  String get ticketMessagesEmpty => 'Ainda não há mensagens';

  @override
  String get ticketMessageHint => 'Escreva uma mensagem…';

  @override
  String get ticketTakePhoto => 'Tirar foto';

  @override
  String get ticketChooseFromGallery => 'Escolher da galeria';

  @override
  String ticketAttachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anexos',
      one: '1 anexo',
    );
    return '$_temp0';
  }

  @override
  String get ticketCloseConfirmTitle => 'Encerrar chamado?';

  @override
  String get ticketCloseConfirmMessage =>
      'Você não poderá enviar novas mensagens nele depois.';

  @override
  String get ticketCloseCancel => 'Cancelar';

  @override
  String get ticketCloseConfirm => 'Encerrar';

  @override
  String get billingTitle => 'Faturamento';

  @override
  String get billingCurrentPlanTitle => 'Plano atual';

  @override
  String get billingCancelAtPeriodEnd => 'Cancela ao final do período';

  @override
  String billingLimitsSummary(
      String projects, String users, String storage, String photos) {
    return 'Projetos: $projects · Usuários: $users · Armazenamento: $storage GB · Fotos: $photos';
  }

  @override
  String get billingLimitUnlimited => 'Ilimitado';

  @override
  String get billingPlansTitle => 'Planos';

  @override
  String get billingUpgradeButton => 'Atualizar';

  @override
  String get billingChooseCycleTitle => 'Escolha um ciclo de cobrança';

  @override
  String billingMonthlyOption(String price) {
    return 'Mensal ($price/mês)';
  }

  @override
  String billingAnnualOption(String price) {
    return 'Anual ($price/ano)';
  }

  @override
  String get routeNotFoundTitle => 'Página não encontrada';

  @override
  String get routeNotFoundMessage => '404 – rota não encontrada';
}
