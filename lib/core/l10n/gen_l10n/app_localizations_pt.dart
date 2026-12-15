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
  String get projectMembersTitle => 'Membros';

  @override
  String get projectMembersEmpty => 'Ainda não há membros';

  @override
  String get projectRemoveMemberConfirmTitle => 'Remover membro?';

  @override
  String get projectRemoveMemberConfirmMessage =>
      'Ele perderá acesso a este projeto.';
}
