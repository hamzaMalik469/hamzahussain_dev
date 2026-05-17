// File: lib/core/constants/firestore_constants.dart

class FirestoreConstants {
  FirestoreConstants._();

  // Collection Names
  static const String heroCollection = 'hero';
  static const String aboutCollection = 'about';
  static const String skillsCollection = 'skills';
  static const String projectsCollection = 'projects';
  static const String experienceCollection = 'experience';
  static const String servicesCollection = 'services';
  static const String certificationsCollection = 'certifications';
  static const String testimonialsCollection = 'testimonials';
  static const String contactCollection = 'contact';

  // Single Document IDs (for singleton docs)
  static const String singleDocId = 'data';

  // Field Names — Hero
  static const String fieldName = 'name';
  static const String fieldRoles = 'roles';
  static const String fieldTagline = 'tagline';
  static const String fieldResumeUrl = 'resumeUrl';
  static const String fieldAvatarUrl = 'avatarUrl';
  static const String fieldSocials = 'socials';

  // Field Names — Common
  static const String fieldOrder = 'order';
  static const String fieldCreatedAt = 'createdAt';
  static const String fieldUpdatedAt = 'updatedAt';
  static const String fieldTitle = 'title';
  static const String fieldDescription = 'description';
  static const String fieldIconUrl = 'iconUrl';
  static const String fieldImageUrl = 'imageUrl';

  // Field Names — Skills
  static const String fieldCategory = 'category';
  static const String fieldPercentage = 'percentage';

  // Field Names — Projects
  static const String fieldThumbnailUrl = 'thumbnailUrl';
  static const String fieldImages = 'images';
  static const String fieldTechStack = 'techStack';
  static const String fieldGithubUrl = 'githubUrl';
  static const String fieldLiveUrl = 'liveUrl';
  static const String fieldFeatured = 'featured';

  // Field Names — Experience
  static const String fieldCompany = 'company';
  static const String fieldRole = 'role';
  static const String fieldDuration = 'duration';
  static const String fieldLocation = 'location';
  static const String fieldType = 'type';
  static const String fieldAchievements = 'achievements';
  static const String fieldLogoUrl = 'logoUrl';

  // Field Names — Testimonials
  static const String fieldMessage = 'message';
  static const String fieldRating = 'rating';
  static const String fieldCompanyName = 'company';

  // Storage Paths
  static const String storageAvatars = 'avatars';
  static const String storageProjects = 'projects';
  static const String storageCertifications = 'certifications';
  static const String storageTestimonials = 'testimonials';
  static const String storageResume = 'resume';
  static const String storageLogos = 'logos';
}
