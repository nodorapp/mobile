// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:firebase_analytics/firebase_analytics.dart' as _i398;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:nodorap/core/core.dart' as _i956;
import 'package:nodorap/core/dependency_injection/flavors.dart' as _i599;
import 'package:nodorap/core/dependency_injection/modules.dart' as _i986;
import 'package:nodorap/core/router/auth_notifier.dart' as _i909;
import 'package:nodorap/core/sync/document_upload_service.dart' as _i437;
import 'package:nodorap/core/sync/sync_engine.dart' as _i492;
import 'package:nodorap/core/sync/sync_remote_datasource.dart' as _i922;
import 'package:nodorap/core/theme/theme_mode_cubit.dart' as _i287;
import 'package:nodorap/core/utils/helpers/app_info_helper.dart' as _i702;
import 'package:nodorap/core/utils/services/network_service.dart' as _i612;
import 'package:nodorap/core/utils/services/preferences_service.dart' as _i257;
import 'package:nodorap/core/utils/services/secure_storage_service.dart'
    as _i703;
import 'package:nodorap/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i300;
import 'package:nodorap/features/auth/data/datasources/firebase_google_auth_datasource.dart'
    as _i294;
import 'package:nodorap/features/auth/data/repositories/auth_repository_impl.dart'
    as _i14;
import 'package:nodorap/features/auth/domain/domain.dart' as _i842;
import 'package:nodorap/features/auth/presentation/cubit/auth_cubit.dart'
    as _i48;
import 'package:nodorap/features/billing/data/datasources/billing_remote_datasource.dart'
    as _i585;
import 'package:nodorap/features/billing/data/repositories/billing_repository_impl.dart'
    as _i650;
import 'package:nodorap/features/billing/domain/domain.dart' as _i770;
import 'package:nodorap/features/billing/presentation/cubit/billing_cubit.dart'
    as _i339;
import 'package:nodorap/features/billing/presentation/cubit/checkout_cubit.dart'
    as _i561;
import 'package:nodorap/features/checklists/data/datasources/checklists_remote_datasource.dart'
    as _i68;
import 'package:nodorap/features/checklists/data/repositories/checklists_repository_impl.dart'
    as _i144;
import 'package:nodorap/features/checklists/domain/domain.dart' as _i948;
import 'package:nodorap/features/checklists/presentation/cubit/checklist_detail_cubit.dart'
    as _i689;
import 'package:nodorap/features/checklists/presentation/cubit/checklist_form_cubit.dart'
    as _i534;
import 'package:nodorap/features/checklists/presentation/cubit/checklist_sync_status_cubit.dart'
    as _i817;
import 'package:nodorap/features/checklists/presentation/cubit/checklist_templates_cubit.dart'
    as _i444;
import 'package:nodorap/features/checklists/presentation/cubit/checklists_list_cubit.dart'
    as _i880;
import 'package:nodorap/features/documents/data/repositories/documents_repository_impl.dart'
    as _i823;
import 'package:nodorap/features/documents/domain/domain.dart' as _i280;
import 'package:nodorap/features/documents/presentation/cubit/document_form_cubit.dart'
    as _i623;
import 'package:nodorap/features/documents/presentation/cubit/documents_list_cubit.dart'
    as _i97;
import 'package:nodorap/features/minutes/data/datasources/minutes_remote_datasource.dart'
    as _i273;
import 'package:nodorap/features/minutes/data/repositories/minutes_repository_impl.dart'
    as _i819;
import 'package:nodorap/features/minutes/domain/domain.dart' as _i85;
import 'package:nodorap/features/minutes/presentation/cubit/minute_detail_cubit.dart'
    as _i18;
import 'package:nodorap/features/minutes/presentation/cubit/minute_form_cubit.dart'
    as _i590;
import 'package:nodorap/features/minutes/presentation/cubit/minute_participant_picker_cubit.dart'
    as _i344;
import 'package:nodorap/features/minutes/presentation/cubit/minutes_list_cubit.dart'
    as _i426;
import 'package:nodorap/features/observations/data/datasources/observations_remote_datasource.dart'
    as _i604;
import 'package:nodorap/features/observations/data/repositories/observations_repository_impl.dart'
    as _i231;
import 'package:nodorap/features/observations/domain/domain.dart' as _i731;
import 'package:nodorap/features/observations/presentation/cubit/observation_detail_cubit.dart'
    as _i928;
import 'package:nodorap/features/observations/presentation/cubit/observation_form_cubit.dart'
    as _i125;
import 'package:nodorap/features/observations/presentation/cubit/observation_media_cubit.dart'
    as _i1073;
import 'package:nodorap/features/observations/presentation/cubit/observations_list_cubit.dart'
    as _i471;
import 'package:nodorap/features/organizations/data/datasources/organizations_remote_datasource.dart'
    as _i110;
import 'package:nodorap/features/organizations/data/datasources/profile_remote_datasource.dart'
    as _i355;
import 'package:nodorap/features/organizations/data/repositories/organizations_repository_impl.dart'
    as _i997;
import 'package:nodorap/features/organizations/data/repositories/profile_repository_impl.dart'
    as _i522;
import 'package:nodorap/features/organizations/domain/domain.dart' as _i516;
import 'package:nodorap/features/organizations/presentation/cubit/active_org_cubit.dart'
    as _i575;
import 'package:nodorap/features/organizations/presentation/cubit/organizations_list_cubit.dart'
    as _i85;
import 'package:nodorap/features/projects/data/datasources/projects_remote_datasource.dart'
    as _i981;
import 'package:nodorap/features/projects/data/repositories/projects_repository_impl.dart'
    as _i808;
import 'package:nodorap/features/projects/domain/domain.dart' as _i545;
import 'package:nodorap/features/projects/presentation/cubit/project_detail_cubit.dart'
    as _i1021;
import 'package:nodorap/features/projects/presentation/cubit/project_form_cubit.dart'
    as _i1062;
import 'package:nodorap/features/projects/presentation/cubit/project_members_cubit.dart'
    as _i155;
import 'package:nodorap/features/projects/presentation/cubit/projects_list_cubit.dart'
    as _i782;
import 'package:nodorap/features/tickets/data/datasources/tickets_remote_datasource.dart'
    as _i89;
import 'package:nodorap/features/tickets/data/repositories/tickets_repository_impl.dart'
    as _i642;
import 'package:nodorap/features/tickets/domain/domain.dart' as _i16;
import 'package:nodorap/features/tickets/presentation/cubit/ticket_detail_cubit.dart'
    as _i943;
import 'package:nodorap/features/tickets/presentation/cubit/ticket_form_cubit.dart'
    as _i748;
import 'package:nodorap/features/tickets/presentation/cubit/tickets_list_cubit.dart'
    as _i948;
import 'package:package_info_plus/package_info_plus.dart' as _i655;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

const String _staging = 'staging';
const String _development = 'development';
const String _production = 'production';

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final modules = _$Modules();
    await gh.lazySingletonAsync<_i655.PackageInfo>(
      () => modules.packageInfo,
      preResolve: true,
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => modules.firebaseAuth);
    gh.lazySingleton<_i398.FirebaseAnalytics>(() => modules.analytics);
    gh.lazySingleton<_i398.FirebaseAnalyticsObserver>(
        () => modules.analyticsObserver);
    await gh.lazySingletonAsync<_i460.SharedPreferences>(
      () => modules.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i956.AppDatabase>(() => modules.appDatabase);
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => modules.secureStorage);
    gh.lazySingleton<_i361.Dio>(() => modules.dio);
    gh.lazySingleton<_i300.AuthRemoteDatasource>(
        () => _i300.AuthRemoteDatasource());
    gh.lazySingleton<_i585.BillingRemoteDatasource>(
        () => _i585.BillingRemoteDatasource());
    gh.lazySingleton<_i68.ChecklistsRemoteDatasource>(
        () => _i68.ChecklistsRemoteDatasource());
    gh.lazySingleton<_i273.MinutesRemoteDatasource>(
        () => _i273.MinutesRemoteDatasource());
    gh.lazySingleton<_i604.ObservationsRemoteDatasource>(
        () => _i604.ObservationsRemoteDatasource());
    gh.lazySingleton<_i110.OrganizationsRemoteDatasource>(
        () => _i110.OrganizationsRemoteDatasource());
    gh.lazySingleton<_i355.ProfileRemoteDatasource>(
        () => _i355.ProfileRemoteDatasource());
    gh.lazySingleton<_i981.ProjectsRemoteDatasource>(
        () => _i981.ProjectsRemoteDatasource());
    gh.lazySingleton<_i89.TicketsRemoteDatasource>(
        () => _i89.TicketsRemoteDatasource());
    gh.lazySingleton<_i612.INetworkService>(() => _i612.NetworkServiceImpl());
    gh.lazySingleton<_i599.Flavor>(
      () => _i599.Staging(),
      registerFor: {_staging},
    );
    gh.lazySingleton<_i703.SecureStorageService>(
        () => _i703.SecureStorageService(gh<_i558.FlutterSecureStorage>()));
    gh.lazySingleton<_i437.IDocumentUploadService>(
        () => _i437.DocumentUploadService());
    gh.lazySingleton<_i922.ISyncRemoteDatasource>(
        () => _i922.SyncRemoteDatasource());
    gh.lazySingleton<_i516.ProfileRepository>(
        () => _i522.ProfileRepositoryImpl(gh<_i355.ProfileRemoteDatasource>()));
    gh.lazySingleton<_i770.BillingRepository>(
        () => _i650.BillingRepositoryImpl(gh<_i585.BillingRemoteDatasource>()));
    gh.lazySingleton<_i257.PreferencesService>(
        () => _i257.PreferencesService(gh<_i460.SharedPreferences>()));
    gh.lazySingleton<_i516.OrganizationsRepository>(() =>
        _i997.OrganizationsRepositoryImpl(
            gh<_i110.OrganizationsRemoteDatasource>()));
    gh.lazySingleton<_i287.ThemeModeCubit>(
        () => _i287.ThemeModeCubit(gh<_i257.PreferencesService>()));
    gh.lazySingleton<_i702.AppInfoHelper>(
        () => _i702.AppInfoHelper(gh<_i655.PackageInfo>()));
    gh.lazySingleton<_i909.AuthNotifier>(
        () => _i909.AuthNotifier(gh<_i703.SecureStorageService>()));
    gh.lazySingleton<_i561.CheckoutCubit>(
        () => _i561.CheckoutCubit(gh<_i770.BillingRepository>()));
    gh.lazySingleton<_i16.TicketsRepository>(
        () => _i642.TicketsRepositoryImpl(gh<_i89.TicketsRemoteDatasource>()));
    gh.lazySingleton<_i599.Flavor>(
      () => _i599.Development(),
      registerFor: {_development},
    );
    gh.lazySingleton<_i599.Flavor>(
      () => _i599.Production(),
      registerFor: {_production},
    );
    gh.lazySingleton<_i339.BillingCubit>(() => _i339.BillingCubit(
          gh<_i770.BillingRepository>(),
          gh<_i516.OrganizationsRepository>(),
          gh<_i516.ProfileRepository>(),
        ));
    gh.lazySingleton<_i575.ActiveOrgCubit>(() => _i575.ActiveOrgCubit(
          gh<_i516.ProfileRepository>(),
          gh<_i956.AuthNotifier>(),
          gh<_i956.INetworkService>(),
        ));
    gh.lazySingleton<_i492.SyncEngine>(() => _i492.SyncEngine(
          gh<_i956.AppDatabase>(),
          gh<_i956.ISyncRemoteDatasource>(),
          gh<_i956.IDocumentUploadService>(),
          gh<_i956.PreferencesService>(),
          gh<_i956.INetworkService>(),
          gh<_i956.AuthNotifier>(),
        ));
    gh.lazySingleton<_i280.DocumentsRepository>(
        () => _i823.DocumentsRepositoryImpl(
              gh<_i956.AppDatabase>(),
              gh<_i956.SyncEngine>(),
            ));
    gh.lazySingleton<_i545.ProjectsRepository>(
        () => _i808.ProjectsRepositoryImpl(
              gh<_i956.AppDatabase>(),
              gh<_i956.SyncEngine>(),
              gh<_i981.ProjectsRemoteDatasource>(),
            ));
    gh.lazySingleton<_i943.TicketDetailCubit>(
        () => _i943.TicketDetailCubit(gh<_i16.TicketsRepository>()));
    gh.lazySingleton<_i748.TicketFormCubit>(
        () => _i748.TicketFormCubit(gh<_i16.TicketsRepository>()));
    gh.lazySingleton<_i948.TicketsListCubit>(
        () => _i948.TicketsListCubit(gh<_i16.TicketsRepository>()));
    gh.lazySingleton<_i85.MinutesRepository>(() => _i819.MinutesRepositoryImpl(
          gh<_i956.AppDatabase>(),
          gh<_i956.SyncEngine>(),
          gh<_i273.MinutesRemoteDatasource>(),
        ));
    gh.lazySingleton<_i344.MinuteParticipantPickerCubit>(() =>
        _i344.MinuteParticipantPickerCubit(gh<_i545.ProjectsRepository>()));
    gh.lazySingleton<_i1021.ProjectDetailCubit>(
        () => _i1021.ProjectDetailCubit(gh<_i545.ProjectsRepository>()));
    gh.lazySingleton<_i1062.ProjectFormCubit>(
        () => _i1062.ProjectFormCubit(gh<_i545.ProjectsRepository>()));
    gh.lazySingleton<_i155.ProjectMembersCubit>(
        () => _i155.ProjectMembersCubit(gh<_i545.ProjectsRepository>()));
    gh.lazySingleton<_i782.ProjectsListCubit>(
        () => _i782.ProjectsListCubit(gh<_i545.ProjectsRepository>()));
    gh.lazySingleton<_i85.OrganizationsListCubit>(
        () => _i85.OrganizationsListCubit(gh<_i516.OrganizationsRepository>()));
    gh.lazySingleton<_i623.DocumentFormCubit>(
        () => _i623.DocumentFormCubit(gh<_i280.DocumentsRepository>()));
    gh.lazySingleton<_i97.DocumentsListCubit>(
        () => _i97.DocumentsListCubit(gh<_i280.DocumentsRepository>()));
    gh.lazySingleton<_i590.MinuteFormCubit>(
        () => _i590.MinuteFormCubit(gh<_i85.MinutesRepository>()));
    gh.lazySingleton<_i426.MinutesListCubit>(
        () => _i426.MinutesListCubit(gh<_i85.MinutesRepository>()));
    gh.lazySingleton<_i731.ObservationsRepository>(
        () => _i231.ObservationsRepositoryImpl(
              gh<_i956.AppDatabase>(),
              gh<_i956.SyncEngine>(),
              gh<_i604.ObservationsRemoteDatasource>(),
            ));
    gh.lazySingleton<_i294.FirebaseGoogleAuthDatasource>(
        () => _i294.FirebaseGoogleAuthDatasource(
              gh<_i59.FirebaseAuth>(),
              gh<_i956.Flavor>(),
            ));
    gh.lazySingleton<_i948.ChecklistsRepository>(
        () => _i144.ChecklistsRepositoryImpl(
              gh<_i956.AppDatabase>(),
              gh<_i956.SyncEngine>(),
              gh<_i68.ChecklistsRemoteDatasource>(),
            ));
    gh.lazySingleton<_i18.MinuteDetailCubit>(() => _i18.MinuteDetailCubit(
          gh<_i85.MinutesRepository>(),
          gh<_i516.ProfileRepository>(),
        ));
    gh.lazySingleton<_i928.ObservationDetailCubit>(
        () => _i928.ObservationDetailCubit(gh<_i731.ObservationsRepository>()));
    gh.lazySingleton<_i125.ObservationFormCubit>(
        () => _i125.ObservationFormCubit(gh<_i731.ObservationsRepository>()));
    gh.lazySingleton<_i1073.ObservationMediaCubit>(
        () => _i1073.ObservationMediaCubit(gh<_i731.ObservationsRepository>()));
    gh.lazySingleton<_i471.ObservationsListCubit>(
        () => _i471.ObservationsListCubit(gh<_i731.ObservationsRepository>()));
    gh.lazySingleton<_i842.AuthRepository>(() => _i14.AuthRepositoryImpl(
          gh<_i294.FirebaseGoogleAuthDatasource>(),
          gh<_i300.AuthRemoteDatasource>(),
          gh<_i956.SecureStorageService>(),
          gh<_i956.AuthNotifier>(),
        ));
    gh.lazySingleton<_i689.ChecklistDetailCubit>(
        () => _i689.ChecklistDetailCubit(gh<_i948.ChecklistsRepository>()));
    gh.lazySingleton<_i534.ChecklistFormCubit>(
        () => _i534.ChecklistFormCubit(gh<_i948.ChecklistsRepository>()));
    gh.lazySingleton<_i817.ChecklistSyncStatusCubit>(
        () => _i817.ChecklistSyncStatusCubit(gh<_i948.ChecklistsRepository>()));
    gh.lazySingleton<_i444.ChecklistTemplatesCubit>(
        () => _i444.ChecklistTemplatesCubit(gh<_i948.ChecklistsRepository>()));
    gh.lazySingleton<_i880.ChecklistsListCubit>(
        () => _i880.ChecklistsListCubit(gh<_i948.ChecklistsRepository>()));
    gh.lazySingleton<_i48.AuthCubit>(
        () => _i48.AuthCubit(gh<_i842.AuthRepository>()));
    return this;
  }
}

class _$Modules extends _i986.Modules {}
