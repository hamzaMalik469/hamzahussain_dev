import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';

import 'package:hamza_hussain_dev/core/theme/theme_cubit.dart';
import 'package:hamza_hussain_dev/features/admin/cubits/auth_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/about/about_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/certifications/certifications_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/contact/contact_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/experience/experience_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/hero/hero_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/projects/projects_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/services/services_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/skills/skills_cubit.dart';
import 'package:hamza_hussain_dev/features/portfolio/widgets/testimonials/testimonials_cubit.dart';

import 'package:hamza_hussain_dev/repositories/about_repository.dart';
import 'package:hamza_hussain_dev/repositories/certifications_repository.dart';
import 'package:hamza_hussain_dev/repositories/contact_repository.dart';
import 'package:hamza_hussain_dev/repositories/experience_repository.dart';
import 'package:hamza_hussain_dev/repositories/hero_repository.dart';
import 'package:hamza_hussain_dev/repositories/projects_repository.dart';
import 'package:hamza_hussain_dev/repositories/services_repository.dart';
import 'package:hamza_hussain_dev/repositories/skills_repository.dart';
import 'package:hamza_hussain_dev/repositories/testimonials_repository.dart';

import 'package:hamza_hussain_dev/services/auth_service.dart';
import 'package:hamza_hussain_dev/services/contact_service.dart';
import 'package:hamza_hussain_dev/services/firebase_service.dart';
import 'package:hamza_hussain_dev/services/storage_service.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // ── Firebase Instances ────────────────────────────
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseStorage>(() => FirebaseStorage.instance);

  // ── Core Services ─────────────────────────────────
  sl.registerLazySingleton<FirebaseService>(
    () => FirebaseService(firestore: sl()),
  );
  sl.registerLazySingleton<AuthService>(() => AuthService(auth: sl()));
  sl.registerLazySingleton<StorageService>(() => StorageService(storage: sl()));
  sl.registerLazySingleton<ContactService>(() => ContactService());

  // ── Theme Cubit (SINGLETON — shared across entire app) ──
  sl.registerLazySingleton<ThemeCubit>(() => ThemeCubit());

  // ── Repositories ──────────────────────────────────
  sl.registerLazySingleton<HeroRepository>(
    () => HeroRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<AboutRepository>(
    () => AboutRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<SkillsRepository>(
    () => SkillsRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<ProjectsRepository>(
    () => ProjectsRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<ExperienceRepository>(
    () => ExperienceRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<ServicesRepository>(
    () => ServicesRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<CertificationsRepository>(
    () => CertificationsRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<TestimonialsRepository>(
    () => TestimonialsRepository(firebaseService: sl()),
  );
  sl.registerLazySingleton<ContactRepository>(
    () => ContactRepository(firebaseService: sl()),
  );

  // ── Cubits (Factory — new per use) ────────────────
  sl.registerFactory<AuthCubit>(() => AuthCubit(authService: sl()));
  sl.registerFactory<HeroCubit>(() => HeroCubit(repository: sl()));
  sl.registerFactory<AboutCubit>(() => AboutCubit(repository: sl()));
  sl.registerFactory<SkillsCubit>(() => SkillsCubit(repository: sl()));
  sl.registerFactory<ProjectsCubit>(() => ProjectsCubit(repository: sl()));
  sl.registerFactory<ExperienceCubit>(() => ExperienceCubit(repository: sl()));
  sl.registerFactory<ServicesCubit>(() => ServicesCubit(repository: sl()));
  sl.registerFactory<CertificationsCubit>(
    () => CertificationsCubit(repository: sl()),
  );
  sl.registerFactory<TestimonialsCubit>(
    () => TestimonialsCubit(repository: sl()),
  );
  sl.registerFactory<ContactCubit>(
    () => ContactCubit(repository: sl(), contactService: sl()),
  );
}
