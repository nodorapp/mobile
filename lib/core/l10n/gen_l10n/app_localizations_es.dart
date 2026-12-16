// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get helloWorld => 'Hola mundo';

  @override
  String get loginWelcomeTitle => 'Bienvenido';

  @override
  String get loginSignInWithGoogle => 'Iniciar sesión con Google';

  @override
  String get homeSignedIn => 'Sesión iniciada';

  @override
  String homeSignedInAs(String email) {
    return 'Sesión iniciada como $email';
  }

  @override
  String get homeSignOut => 'Cerrar sesión';

  @override
  String get homeAppearance => 'Apariencia';

  @override
  String get homeDarkMode => 'Modo oscuro';

  @override
  String get organizationsTitle => 'Organizaciones';

  @override
  String get organizationsEmpty =>
      'Todavía no perteneces a ninguna organización';

  @override
  String get projectsTitle => 'Proyectos';

  @override
  String get projectsEmpty =>
      'Todavía no hay proyectos — toca + para crear uno';

  @override
  String get projectPendingSync => 'Pendiente de sincronizar';

  @override
  String get projectCreateTitle => 'Nuevo proyecto';

  @override
  String get projectEditTitle => 'Editar proyecto';

  @override
  String get projectNameLabel => 'Nombre';

  @override
  String get projectNameRequired => 'El nombre es obligatorio';

  @override
  String get projectSaveButton => 'Guardar';

  @override
  String get projectDeleteConfirmTitle => '¿Eliminar proyecto?';

  @override
  String get projectDeleteConfirmMessage => 'Esta acción no se puede deshacer.';

  @override
  String get projectDeleteCancel => 'Cancelar';

  @override
  String get projectDeleteConfirm => 'Eliminar';

  @override
  String get projectFinishedBadge => 'Finalizado';

  @override
  String projectOpenObservationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count observaciones abiertas',
      one: '1 observación abierta',
      zero: 'Sin observaciones abiertas',
    );
    return '$_temp0';
  }

  @override
  String projectActiveChecklistsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checklists pendientes',
      one: '1 checklist pendiente',
      zero: 'Sin checklists pendientes',
    );
    return '$_temp0';
  }

  @override
  String get projectInfoTitle => 'Información del proyecto';

  @override
  String get projectInvestmentLabel => 'Inversión';

  @override
  String get projectSurfaceAreaLabel => 'Superficie';

  @override
  String get projectAddressLabel => 'Dirección';

  @override
  String get projectLocationLabel => 'Ubicación';

  @override
  String get projectLocationNotConfirmed => 'Aún sin confirmar';

  @override
  String projectLocationConfirmedAt(String date) {
    return 'Confirmada el $date';
  }

  @override
  String get projectConfirmLocationButton => 'Confirmar ubicación';

  @override
  String get projectLocationPermissionDenied => 'Permiso de ubicación denegado';

  @override
  String get projectLocationPermissionDeniedForever =>
      'Permiso de ubicación denegado permanentemente — actívalo en Ajustes';

  @override
  String get projectLocationServiceDisabled =>
      'Activa los servicios de ubicación para confirmar la ubicación de este proyecto';

  @override
  String get projectLocationConfirmedSnackbar => 'Ubicación confirmada';

  @override
  String get projectLogProgressButton => 'Registrar avance';

  @override
  String get projectLogProgressTitle => 'Registrar avance';

  @override
  String get projectLogProgressPercentLabel => 'Avance (%)';

  @override
  String get projectLogProgressSnackbar => 'Avance registrado';

  @override
  String projectProgressCardLabel(int percent) {
    return '$percent% completado';
  }

  @override
  String get projectMembersTitle => 'Miembros';

  @override
  String get projectMembersEmpty => 'Todavía no hay miembros';

  @override
  String get projectRemoveMemberConfirmTitle => '¿Quitar miembro?';

  @override
  String get projectRemoveMemberConfirmMessage =>
      'Perderá acceso a este proyecto.';

  @override
  String get observationsTitle => 'Observaciones';

  @override
  String get observationsEmpty =>
      'Todavía no hay observaciones — toca + para crear una';

  @override
  String get observationPendingSync => 'Pendiente de sincronizar';

  @override
  String get observationNoComment => '(sin comentario)';

  @override
  String get observationCreateTitle => 'Nueva observación';

  @override
  String get observationEditTitle => 'Editar observación';

  @override
  String get observationKindPhotoReport => 'Reporte fotográfico';

  @override
  String get observationKindFieldNote => 'Nota de campo';

  @override
  String get observationCommentLabel => 'Comentario';

  @override
  String get observationClassificationLabel => 'Clasificación (1-5)';

  @override
  String observationClassificationValue(int level) {
    return 'Clasificación: $level/5';
  }

  @override
  String get observationSaveButton => 'Guardar';

  @override
  String get observationHideConfirmTitle => '¿Ocultar observación?';

  @override
  String get observationHideConfirmMessage =>
      'Dejará de aparecer en la lista de observaciones del proyecto.';

  @override
  String get observationHideCancel => 'Cancelar';

  @override
  String get observationHideConfirm => 'Ocultar';

  @override
  String get observationMediaTitle => 'Fotos';

  @override
  String get observationMediaEmpty => 'Todavía no hay fotos';

  @override
  String get observationTakePhoto => 'Tomar foto';

  @override
  String get observationChooseFromGallery => 'Elegir de la galería';

  @override
  String get checklistsTitle => 'Listas de verificación';

  @override
  String get checklistsEmpty =>
      'Todavía no hay listas de verificación — toca + para crear una';

  @override
  String get checklistPendingSync => 'Pendiente de sincronizar';

  @override
  String get checklistPendingSyncItems =>
      'Los ítems de esta lista aparecerán cuando termine de sincronizar';

  @override
  String get checklistNoLocation => '(sin ubicación)';

  @override
  String get checklistFinishedBadge => 'Finalizada';

  @override
  String get checklistTemplatePickerTitle => 'Elegir una plantilla';

  @override
  String get checklistTemplatesEmpty =>
      'No hay plantillas disponibles para esta organización';

  @override
  String get checklistLocationLabel => 'Ubicación (opcional)';

  @override
  String get checklistCreateCancel => 'Cancelar';

  @override
  String get checklistCreateConfirm => 'Crear';

  @override
  String get checklistFinishConfirmTitle => '¿Finalizar lista de verificación?';

  @override
  String get checklistFinishConfirmMessage =>
      'Sus ítems ya no podrán editarse después.';

  @override
  String get checklistFinishCancel => 'Cancelar';

  @override
  String get checklistFinishConfirm => 'Finalizar';

  @override
  String get checklistItemPass => 'Cumple';

  @override
  String get checklistItemFail => 'No cumple';

  @override
  String get checklistItemCommentDialogTitle => 'Comentario';

  @override
  String get checklistItemCommentSave => 'Guardar';

  @override
  String get checklistViewPlans => 'Ver planes';

  @override
  String get minutesTitle => 'Actas';

  @override
  String get minutesEmpty => 'Todavía no hay actas — toca + para crear una';

  @override
  String get minutePendingSync => 'Pendiente de sincronizar';

  @override
  String get minuteFinishedBadge => 'Finalizada';

  @override
  String get minuteProjectNotSynced =>
      'Este proyecto debe terminar de sincronizar antes de poder crear un acta';

  @override
  String get minuteNoLocalDetail =>
      'Los puntos y participantes de esta acta no están disponibles en este dispositivo';

  @override
  String get minuteCreateTitle => 'Nueva acta';

  @override
  String get minuteTopicLabel => 'Tema';

  @override
  String get minutePointsLabel => 'Puntos';

  @override
  String get minutePointLabel => 'Punto';

  @override
  String get minuteConclusionLabel => 'Conclusión (opcional)';

  @override
  String get minuteAddPoint => 'Agregar punto';

  @override
  String get minuteParticipantsLabel => 'Participantes';

  @override
  String get minuteSaveButton => 'Guardar';

  @override
  String get minuteSignButton => 'Firmar';

  @override
  String get minuteFinishConfirmTitle => '¿Finalizar acta?';

  @override
  String get minuteFinishConfirmMessage =>
      'Ya no podrá editarse, firmarse ni reabrirse después.';

  @override
  String get minuteFinishCancel => 'Cancelar';

  @override
  String get minuteFinishConfirm => 'Finalizar';

  @override
  String get documentsTitle => 'Documentos';

  @override
  String get documentsEmpty =>
      'Todavía no hay documentos — toca + para agregar uno';

  @override
  String get documentPendingSync => 'Pendiente de sincronizar';

  @override
  String get documentUploadPending => 'Subiendo…';

  @override
  String get documentUploaded => 'Subido';

  @override
  String get documentCreateTitle => 'Nuevo documento';

  @override
  String get documentPickFile => 'Elegir un archivo';

  @override
  String get documentTitleLabel => 'Título';

  @override
  String get documentCategoryLabel => 'Categoría';

  @override
  String get documentCategoryGeneral => 'General';

  @override
  String get documentCategoryLegal => 'Legal';

  @override
  String get documentCategoryTechnical => 'Técnico';

  @override
  String get documentCategoryAdministrative => 'Administrativo';

  @override
  String get documentCategoryOther => 'Otro';

  @override
  String get documentSaveButton => 'Guardar';

  @override
  String get ticketsTitle => 'Tickets de soporte';

  @override
  String get ticketsEmpty => 'Todavía no hay tickets — toca + para abrir uno';

  @override
  String get ticketClosedBadge => 'Cerrado';

  @override
  String get ticketCreateTitle => 'Nuevo ticket';

  @override
  String get ticketTitleLabel => 'Título';

  @override
  String get ticketCreateCancel => 'Cancelar';

  @override
  String get ticketCreateConfirm => 'Crear';

  @override
  String get ticketMessagesEmpty => 'Todavía no hay mensajes';

  @override
  String get ticketMessageHint => 'Escribe un mensaje…';

  @override
  String get ticketTakePhoto => 'Tomar foto';

  @override
  String get ticketChooseFromGallery => 'Elegir de la galería';

  @override
  String ticketAttachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count adjuntos',
      one: '1 adjunto',
    );
    return '$_temp0';
  }

  @override
  String get ticketCloseConfirmTitle => '¿Cerrar ticket?';

  @override
  String get ticketCloseConfirmMessage =>
      'No podrás enviar nuevos mensajes en él después.';

  @override
  String get ticketCloseCancel => 'Cancelar';

  @override
  String get ticketCloseConfirm => 'Cerrar';

  @override
  String get billingTitle => 'Facturación';

  @override
  String get billingCurrentPlanTitle => 'Plan actual';

  @override
  String get billingCancelAtPeriodEnd => 'Se cancela al final del período';

  @override
  String billingLimitsSummary(
      String projects, String users, String storage, String photos) {
    return 'Proyectos: $projects · Usuarios: $users · Almacenamiento: $storage GB · Fotos: $photos';
  }

  @override
  String get billingLimitUnlimited => 'Ilimitado';

  @override
  String get billingPlansTitle => 'Planes';

  @override
  String get billingUpgradeButton => 'Mejorar';

  @override
  String get billingChooseCycleTitle => 'Elige un ciclo de facturación';

  @override
  String billingMonthlyOption(String price) {
    return 'Mensual ($price/mes)';
  }

  @override
  String billingAnnualOption(String price) {
    return 'Anual ($price/año)';
  }

  @override
  String get routeNotFoundTitle => 'Página no encontrada';

  @override
  String get routeNotFoundMessage => '404 – ruta no encontrada';
}
