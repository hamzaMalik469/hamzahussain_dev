import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:hamza_hussain_dev/core/theme/app_colors.dart';
import 'package:hamza_hussain_dev/core/theme/app_spacing.dart';
import 'package:hamza_hussain_dev/core/theme/app_typography.dart';
import 'package:hamza_hussain_dev/core/widgets/glass_card.dart';
import 'package:hamza_hussain_dev/core/widgets/gradient_button.dart';

class SeedScreen extends StatefulWidget {
  const SeedScreen({super.key});

  @override
  State<SeedScreen> createState() => _SeedScreenState();
}

class _SeedScreenState extends State<SeedScreen> {
  bool _seeding = false;
  bool _done = false;
  final List<String> _logs = [];
  final ScrollController _logScrollController = ScrollController();

  void _log(String message) {
    setState(() => _logs.add(message));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_logScrollController.hasClients) {
        _logScrollController.animateTo(
          _logScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _runSeed() async {
    setState(() {
      _seeding = true;
      _done = false;
      _logs.clear();
    });

    try {
      final seeder = FirestoreSeeder(
        db: FirebaseFirestore.instance,
        onLog: _log,
      );
      await seeder.seedAll();
      setState(() => _done = true);
      _log('');
      _log('✅ ALL DONE! Your portfolio data is ready.');
      _log('🚀 Visit / to see your portfolio.');
    } catch (e) {
      _log('❌ Error: $e');
    } finally {
      setState(() => _seeding = false);
    }
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkSurface,
        title: Text(
          'Clear All Data?',
          style: AppTypography.headlineMedium.copyWith(
            color: AppColors.textPrimaryDark,
          ),
        ),
        content: Text(
          'This will permanently delete all portfolio data from Firestore. This cannot be undone.',
          style: AppTypography.bodyMedium.copyWith(
            color: AppColors.textSecondaryDark,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() {
      _seeding = true;
      _logs.clear();
    });

    try {
      final collections = [
        'hero',
        'about',
        'skills',
        'projects',
        'experience',
        'services',
        'certifications',
        'testimonials',
        'contact',
      ];

      for (final col in collections) {
        _log('🗑️  Clearing $col...');
        final snapshot = await FirebaseFirestore.instance.collection(col).get();
        final batch = FirebaseFirestore.instance.batch();
        for (final doc in snapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
        _log('   ✅ $col cleared (${snapshot.docs.length} docs)');
      }

      _log('');
      _log('✅ All data cleared successfully.');
    } catch (e) {
      _log('❌ Error clearing: $e');
    } finally {
      setState(() => _seeding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: AppSpacing.sectionPaddingDesktop,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'Sample Data Seeder',
            style: AppTypography.displaySmall.copyWith(
              color: AppColors.textPrimaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Populate all Firestore collections with realistic sample data in one click.',
            style: AppTypography.bodyLarge.copyWith(
              color: AppColors.textSecondaryDark,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),

          // Warning card
          GlassCard(
            margin: EdgeInsets.zero,
            backgroundColor: AppColors.warning.withOpacity(0.05),
            borderColor: AppColors.warning.withOpacity(0.3),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline,
                  color: AppColors.warning,
                  size: 24,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'One-time Setup',
                        style: AppTypography.labelLarge.copyWith(
                          color: AppColors.warning,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Use this to quickly populate your portfolio with sample data. After seeding, go to each section manager to replace with your real information.',
                        style: AppTypography.bodySmall.copyWith(
                          color: AppColors.textSecondaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // What gets seeded
          GlassCard(
            margin: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'What will be seeded:',
                  style: AppTypography.headlineMedium.copyWith(
                    color: AppColors.textPrimaryDark,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ...[
                  ('Hero Section', 'Name, roles, tagline, socials'),
                  ('About Section', 'Summary, stats, 2 education entries'),
                  ('Skills', '15 skills across 5 categories'),
                  ('Projects', '6 sample projects with images'),
                  ('Experience', '4 work experiences with achievements'),
                  ('Services', '6 freelance service offerings'),
                  ('Certifications', '6 professional certifications'),
                  ('Testimonials', '5 client testimonials with ratings'),
                  ('Contact', 'Email, phone, WhatsApp, socials'),
                ].map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Text(
                          item.$1,
                          style: AppTypography.bodyMedium.copyWith(
                            color: AppColors.textPrimaryDark,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '— ${item.$2}',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Action Buttons
          Row(
            children: [
              GradientButton(
                text: _seeding
                    ? 'Seeding...'
                    : _done
                    ? 'Seed Again'
                    : '🌱 Seed Sample Data',
                icon: _done ? Icons.refresh : Icons.download_done,
                onPressed: _seeding ? null : _runSeed,
              ),
              const SizedBox(width: AppSpacing.md),
              OutlinedButton.icon(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                label: Text(
                  'Clear All Data',
                  style: AppTypography.labelLarge.copyWith(
                    color: AppColors.error,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                ),
                onPressed: _seeding ? null : _clearAll,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),

          // Log output
          if (_logs.isNotEmpty)
            GlassCard(
              margin: EdgeInsets.zero,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Output Log',
                        style: AppTypography.headlineSmall.copyWith(
                          color: AppColors.textPrimaryDark,
                        ),
                      ),
                      const Spacer(),
                      if (_seeding)
                        const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    height: 300,
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A0A0F),
                      borderRadius: AppSpacing.borderRadiusMd,
                      border: Border.all(color: AppColors.darkBorder),
                    ),
                    child: ListView.builder(
                      controller: _logScrollController,
                      itemCount: _logs.length,
                      itemBuilder: (context, index) {
                        final log = _logs[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                          child: Text(
                            log,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 13,
                              color: log.contains('✅')
                                  ? AppColors.success
                                  : log.contains('❌')
                                  ? AppColors.error
                                  : log.contains('📌')
                                  ? AppColors.primary
                                  : log.contains('🌱') || log.contains('🚀')
                                  ? AppColors.accent
                                  : AppColors.textSecondaryDark,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

          if (_done) ...[
            const SizedBox(height: AppSpacing.xl),
            GlassCard(
              margin: EdgeInsets.zero,
              backgroundColor: AppColors.success.withOpacity(0.05),
              borderColor: AppColors.success.withOpacity(0.3),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.success,
                    size: 32,
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Portfolio Ready! 🎉',
                          style: AppTypography.headlineSmall.copyWith(
                            color: AppColors.success,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Your portfolio is now populated with sample data. Visit your portfolio URL to see it live, then use the admin managers to replace with your real information.',
                          style: AppTypography.bodySmall.copyWith(
                            color: AppColors.textSecondaryDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Firestore Seeder Class ────────────────────────────────────────────
class FirestoreSeeder {
  final FirebaseFirestore db;
  final void Function(String) onLog;

  FirestoreSeeder({required this.db, required this.onLog});

  Future<void> seedAll() async {
    await _seedHero();
    await _seedAbout();
    await _seedSkills();
    await _seedProjects();
    await _seedExperience();
    await _seedServices();
    await _seedCertifications();
    await _seedTestimonials();
    await _seedContact();
  }

  Future<void> _seedHero() async {
    onLog('📌 Seeding Hero section...');
    await db.collection('hero').doc('data').set({
      'name': 'Alex Johnson',
      'tagline':
          'I craft beautiful, high-performance Flutter applications that users love.',
      'roles': [
        'Flutter Developer',
        'Mobile App Developer',
        'UI/UX Enthusiast',
        'Firebase Expert',
      ],
      'avatarUrl':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop&crop=face',
      'resumeUrl': 'https://www.w3.org/WAI/WCAG21/Techniques/pdf/PDF17',
      'socials': {
        'github': 'https://github.com',
        'linkedin': 'https://linkedin.com',
        'twitter': 'https://twitter.com',
        'whatsapp': '+923001234567',
        'instagram': 'https://instagram.com',
      },
      'updatedAt': FieldValue.serverTimestamp(),
    });
    onLog('   ✅ Hero seeded');
  }

  Future<void> _seedAbout() async {
    onLog('📌 Seeding About section...');
    await db.collection('about').doc('data').set({
      'summary':
          'I am a passionate Flutter developer with over 3 years of experience building cross-platform mobile and web applications. I specialize in creating seamless user experiences with clean, maintainable code. My expertise spans from UI/UX design to Firebase backend integration.',
      'objective':
          'To leverage my Flutter and Firebase expertise in building innovative digital products that solve real-world problems. I am actively seeking opportunities to collaborate with forward-thinking teams on challenging projects.',
      'avatarUrl':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=600&h=700&fit=crop&crop=face',
      'stats': {
        'projectsCompleted': 35,
        'yearsExperience': 3,
        'happyClients': 20,
        'certificationsCount': 8,
      },
      'education': [
        {
          'degree': 'Bachelor of Science in Computer Science',
          'institution': 'University of Technology',
          'year': '2018 – 2022',
          'grade': '3.8 GPA',
          'description':
              'Focused on software engineering, mobile development, and human-computer interaction.',
        },
        {
          'degree': 'Intermediate in Computer Science',
          'institution': 'Government College of Science',
          'year': '2016 – 2018',
          'grade': 'A+',
          'description':
              'Specialized in mathematics, physics, and computer science fundamentals.',
        },
      ],
      'updatedAt': FieldValue.serverTimestamp(),
    });
    onLog('   ✅ About seeded');
  }

  Future<void> _seedSkills() async {
    onLog('📌 Seeding Skills (15 skills)...');
    final skills = [
      {
        'name': 'Flutter',
        'category': 'Mobile',
        'percentage': 95,
        'iconUrl': '',
        'order': 1,
      },
      {
        'name': 'Dart',
        'category': 'Mobile',
        'percentage': 92,
        'iconUrl': '',
        'order': 2,
      },
      {
        'name': 'React Native',
        'category': 'Mobile',
        'percentage': 60,
        'iconUrl': '',
        'order': 3,
      },
      {
        'name': 'HTML & CSS',
        'category': 'Frontend',
        'percentage': 85,
        'iconUrl': '',
        'order': 1,
      },
      {
        'name': 'JavaScript',
        'category': 'Frontend',
        'percentage': 70,
        'iconUrl': '',
        'order': 2,
      },
      {
        'name': 'TypeScript',
        'category': 'Frontend',
        'percentage': 65,
        'iconUrl': '',
        'order': 3,
      },
      {
        'name': 'Firebase',
        'category': 'Backend',
        'percentage': 90,
        'iconUrl': '',
        'order': 1,
      },
      {
        'name': 'Node.js',
        'category': 'Backend',
        'percentage': 65,
        'iconUrl': '',
        'order': 2,
      },
      {
        'name': 'REST APIs',
        'category': 'Backend',
        'percentage': 85,
        'iconUrl': '',
        'order': 3,
      },
      {
        'name': 'Firestore',
        'category': 'Database',
        'percentage': 90,
        'iconUrl': '',
        'order': 1,
      },
      {
        'name': 'SQLite',
        'category': 'Database',
        'percentage': 80,
        'iconUrl': '',
        'order': 2,
      },
      {
        'name': 'PostgreSQL',
        'category': 'Database',
        'percentage': 60,
        'iconUrl': '',
        'order': 3,
      },
      {
        'name': 'Git & GitHub',
        'category': 'Tools',
        'percentage': 88,
        'iconUrl': '',
        'order': 1,
      },
      {
        'name': 'Figma',
        'category': 'Tools',
        'percentage': 78,
        'iconUrl': '',
        'order': 2,
      },
      {
        'name': 'VS Code',
        'category': 'Tools',
        'percentage': 95,
        'iconUrl': '',
        'order': 3,
      },
    ];
    final batch = db.batch();
    for (final s in skills) {
      batch.set(db.collection('skills').doc(), {
        ...s,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${skills.length} skills seeded');
  }

  Future<void> _seedProjects() async {
    onLog('📌 Seeding Projects (6 projects)...');
    final projects = [
      {
        'title': 'E-Commerce Flutter App',
        'description':
            'Full-featured e-commerce mobile app with cart, payments, and order tracking.',
        'longDescription':
            'Built a complete e-commerce solution using Flutter and Firebase. Features include product browsing, real-time cart management, Stripe payment integration, and push notifications.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=800&h=500&fit=crop',
        ],
        'techStack': ['Flutter', 'Firebase', 'Stripe', 'Hive', 'GetX'],
        'category': 'Mobile',
        'githubUrl': 'https://github.com',
        'liveUrl': 'https://play.google.com',
        'featured': true,
        'order': 1,
      },
      {
        'title': 'Portfolio Web App',
        'description':
            'Modern, animated developer portfolio built with Flutter Web and Firebase.',
        'longDescription':
            'Designed and developed a stunning portfolio website using Flutter Web with Firebase Firestore as the backend. Features dynamic content management and smooth animations.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1467232004584-a241de8bcf5d?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1467232004584-a241de8bcf5d?w=800&h=500&fit=crop',
        ],
        'techStack': [
          'Flutter Web',
          'Firebase',
          'Firestore',
          'BLoC',
          'GoRouter',
        ],
        'category': 'Web',
        'githubUrl': 'https://github.com',
        'liveUrl': 'https://yourportfolio.web.app',
        'featured': true,
        'order': 2,
      },
      {
        'title': 'Food Delivery App',
        'description':
            'Real-time food delivery app with live GPS tracking and restaurant management.',
        'longDescription':
            'Comprehensive food delivery platform with customer, restaurant, and driver apps. Features real-time GPS tracking, live order updates, and multiple payment methods.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&h=500&fit=crop',
        ],
        'techStack': ['Flutter', 'Firebase', 'Google Maps', 'FCM', 'Riverpod'],
        'category': 'Mobile',
        'githubUrl': 'https://github.com',
        'liveUrl': '',
        'featured': true,
        'order': 3,
      },
      {
        'title': 'Task Management SaaS',
        'description':
            'Collaborative project management tool with real-time updates.',
        'longDescription':
            'Full-featured SaaS project management app similar to Trello. Supports boards, drag-and-drop, real-time collaboration, and team management.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=800&h=500&fit=crop',
        ],
        'techStack': ['Flutter Web', 'Firebase', 'Cloud Functions', 'BLoC'],
        'category': 'Web',
        'githubUrl': 'https://github.com',
        'liveUrl': 'https://taskapp.web.app',
        'featured': false,
        'order': 4,
      },
      {
        'title': 'Fitness Tracking App',
        'description':
            'Comprehensive fitness app with workout plans and nutrition logging.',
        'longDescription':
            'Feature-rich fitness application with customizable workout plans, exercise library, progress charts, and integration with Google Fit and Apple Health.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?w=800&h=500&fit=crop',
        ],
        'techStack': [
          'Flutter',
          'Firebase',
          'FL Chart',
          'Health API',
          'SQLite',
        ],
        'category': 'Mobile',
        'githubUrl': 'https://github.com',
        'liveUrl': '',
        'featured': false,
        'order': 5,
      },
      {
        'title': 'Real Estate App',
        'description':
            'Property listing app with map integration and virtual tours.',
        'longDescription':
            'Modern real estate app with advanced search, interactive maps, 360-degree virtual tours, and mortgage calculator.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1560518883-ce09059eeffa?w=800&h=500&fit=crop',
        ],
        'techStack': ['Flutter', 'Firebase', 'Google Maps', 'Algolia', 'GetX'],
        'category': 'Mobile',
        'githubUrl': 'https://github.com',
        'liveUrl': '',
        'featured': false,
        'order': 6,
      },
    ];
    final batch = db.batch();
    for (final p in projects) {
      batch.set(db.collection('projects').doc(), {
        ...p,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${projects.length} projects seeded');
  }

  Future<void> _seedExperience() async {
    onLog('📌 Seeding Experience (4 entries)...');
    final experiences = [
      {
        'company': 'TechCorp Solutions',
        'role': 'Senior Flutter Developer',
        'duration': 'Jan 2023 – Present',
        'location': 'Remote',
        'type': 'Full-time',
        'description':
            'Leading mobile development team in building Flutter apps for enterprise clients. Responsible for architecture decisions and mentoring junior developers.',
        'achievements': [
          'Led development of 3 major Flutter apps serving 50,000+ users',
          'Reduced app crash rate by 75% through improved error handling',
          'Implemented CI/CD pipeline reducing deployment time by 60%',
          'Mentored a team of 4 junior Flutter developers',
        ],
        'logoUrl': 'https://logo.clearbit.com/apple.com',
        'order': 1,
      },
      {
        'company': 'StartupXYZ',
        'role': 'Flutter Developer',
        'duration': 'Jun 2021 – Dec 2022',
        'location': 'Karachi, Pakistan',
        'type': 'Full-time',
        'description':
            'Developed fintech mobile applications working closely with design team for pixel-perfect UIs.',
        'achievements': [
          'Built flagship fintech app with 10K+ downloads',
          'Integrated Stripe, PayPal, and EasyPaisa payment gateways',
          'Improved performance score from 65 to 94 on Firebase',
        ],
        'logoUrl': 'https://logo.clearbit.com/stripe.com',
        'order': 2,
      },
      {
        'company': 'Digital Agency Pro',
        'role': 'Junior Flutter Developer',
        'duration': 'Jan 2021 – May 2021',
        'location': 'Lahore, Pakistan',
        'type': 'Internship',
        'description':
            'Gained hands-on experience building mobile applications during an intensive internship.',
        'achievements': [
          'Delivered 2 client projects within deadline',
          'Learned clean architecture and state management',
          'Received full-time offer upon completion',
        ],
        'logoUrl': 'https://logo.clearbit.com/figma.com',
        'order': 3,
      },
      {
        'company': 'Freelance',
        'role': 'Freelance Flutter Developer',
        'duration': '2020 – Present',
        'location': 'Remote',
        'type': 'Freelance',
        'description':
            'Providing Flutter development services to global clients through Upwork and direct contracts.',
        'achievements': [
          'Completed 25+ freelance projects with 5-star ratings',
          'Maintained Top Rated Plus status on Upwork',
          'Worked with clients across USA, UK, UAE, and Australia',
        ],
        'logoUrl': 'https://logo.clearbit.com/upwork.com',
        'order': 4,
      },
    ];
    final batch = db.batch();
    for (final e in experiences) {
      batch.set(db.collection('experience').doc(), {
        ...e,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${experiences.length} experience entries seeded');
  }

  Future<void> _seedServices() async {
    onLog('📌 Seeding Services (6 services)...');
    final services = [
      {
        'title': 'Flutter App Development',
        'description':
            'End-to-end Flutter application development for iOS, Android, and Web from concept to app store deployment.',
        'icon': 'mobile',
        'color': '#6C63FF',
        'order': 1,
      },
      {
        'title': 'Firebase Integration',
        'description':
            'Complete Firebase setup including Authentication, Firestore, Storage, Cloud Functions, and Analytics.',
        'icon': 'cloud',
        'color': '#FF6B35',
        'order': 2,
      },
      {
        'title': 'UI/UX Design',
        'description':
            'Beautiful, intuitive interface design with Figma prototyping, design systems, and pixel-perfect Flutter implementation.',
        'icon': 'design',
        'color': '#00D9C0',
        'order': 3,
      },
      {
        'title': 'API Development',
        'description':
            'RESTful and GraphQL API development, third-party API integration, and backend architecture consulting.',
        'icon': 'api',
        'color': '#FFB347',
        'order': 4,
      },
      {
        'title': 'App Consulting',
        'description':
            'Technical consulting for mobile app strategy, architecture reviews, performance optimization, and code audits.',
        'icon': 'consulting',
        'color': '#FF4D6A',
        'order': 5,
      },
      {
        'title': 'Web Development',
        'description':
            'Responsive Flutter Web apps with SEO optimization, Firebase Hosting, and progressive web app features.',
        'icon': 'web',
        'color': '#4DC8FF',
        'order': 6,
      },
    ];
    final batch = db.batch();
    for (final s in services) {
      batch.set(db.collection('services').doc(), {
        ...s,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${services.length} services seeded');
  }

  Future<void> _seedCertifications() async {
    onLog('📌 Seeding Certifications (6 certs)...');
    final certs = [
      {
        'title': 'Google Associate Android Developer',
        'issuer': 'Google',
        'date': 'March 2023',
        'imageUrl':
            'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=500&h=350&fit=crop',
        'verifyUrl': 'https://developers.google.com/certification',
        'order': 1,
      },
      {
        'title': 'Flutter & Dart – The Complete Guide',
        'issuer': 'Udemy',
        'date': 'January 2022',
        'imageUrl':
            'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=500&h=350&fit=crop',
        'verifyUrl': 'https://udemy.com',
        'order': 2,
      },
      {
        'title': 'Firebase Developer Certification',
        'issuer': 'Google Firebase',
        'date': 'June 2022',
        'imageUrl':
            'https://images.unsplash.com/photo-1518770660439-4636190af475?w=500&h=350&fit=crop',
        'verifyUrl': 'https://firebase.google.com',
        'order': 3,
      },
      {
        'title': 'AWS Cloud Practitioner',
        'issuer': 'Amazon Web Services',
        'date': 'September 2022',
        'imageUrl':
            'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=500&h=350&fit=crop',
        'verifyUrl': 'https://aws.amazon.com/certification',
        'order': 4,
      },
      {
        'title': 'Professional Scrum Master I (PSM I)',
        'issuer': 'Scrum.org',
        'date': 'November 2022',
        'imageUrl':
            'https://images.unsplash.com/photo-1552664730-d307ca884978?w=500&h=350&fit=crop',
        'verifyUrl': 'https://scrum.org',
        'order': 5,
      },
      {
        'title': 'Meta iOS Developer Certificate',
        'issuer': 'Meta (Coursera)',
        'date': 'February 2023',
        'imageUrl':
            'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=500&h=350&fit=crop',
        'verifyUrl': 'https://coursera.org',
        'order': 6,
      },
    ];
    final batch = db.batch();
    for (final c in certs) {
      batch.set(db.collection('certifications').doc(), {
        ...c,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${certs.length} certifications seeded');
  }

  Future<void> _seedTestimonials() async {
    onLog('📌 Seeding Testimonials (5 testimonials)...');
    final testimonials = [
      {
        'name': 'Sarah Mitchell',
        'role': 'CEO',
        'company': 'TechStartup Inc.',
        'message':
            'Alex delivered our Flutter app ahead of schedule with exceptional quality. The UI is stunning and performance is outstanding. Highly recommend!',
        'avatarUrl':
            'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=100&h=100&fit=crop&crop=face',
        'rating': 5.0,
        'order': 1,
      },
      {
        'name': 'James Rodriguez',
        'role': 'Product Manager',
        'company': 'FinTech Solutions',
        'message':
            'Working with Alex was fantastic. He took our complex requirements and turned them into a beautifully designed, fully functional app. His Firebase expertise was particularly impressive.',
        'avatarUrl':
            'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100&h=100&fit=crop&crop=face',
        'rating': 5.0,
        'order': 2,
      },
      {
        'name': 'Emily Chen',
        'role': 'Co-Founder',
        'company': 'HealthApp',
        'message':
            'Alex built our fitness tracking app from scratch and the result exceeded all expectations. The app currently has 15K+ downloads and a 4.8 star rating!',
        'avatarUrl':
            'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100&h=100&fit=crop&crop=face',
        'rating': 5.0,
        'order': 3,
      },
      {
        'name': 'Michael Thompson',
        'role': 'CTO',
        'company': 'RetailPro',
        'message':
            'We hired Alex to migrate our Android app to Flutter. He did an amazing job — the new app is faster, looks better, and works on both platforms. Extremely professional.',
        'avatarUrl':
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100&h=100&fit=crop&crop=face',
        'rating': 4.5,
        'order': 4,
      },
      {
        'name': 'Aisha Patel',
        'role': 'Founder',
        'company': 'EduLearn Platform',
        'message':
            'Alex developed our e-learning app with live streaming and payment integration. The attention to detail in the UI was remarkable. The final product was beyond what we imagined.',
        'avatarUrl':
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&h=100&fit=crop&crop=face',
        'rating': 5.0,
        'order': 5,
      },
    ];
    final batch = db.batch();
    for (final t in testimonials) {
      batch.set(db.collection('testimonials').doc(), {
        ...t,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    onLog('   ✅ ${testimonials.length} testimonials seeded');
  }

  Future<void> _seedContact() async {
    onLog('📌 Seeding Contact...');
    await db.collection('contact').doc('data').set({
      'email': 'alex.johnson@email.com',
      'phone': '+1 (555) 123-4567',
      'whatsapp': '+15551234567',
      'location': 'New York, USA',
      'socials': {
        'github': 'https://github.com',
        'linkedin': 'https://linkedin.com',
        'twitter': 'https://twitter.com',
        'instagram': 'https://instagram.com',
      },
      'updatedAt': FieldValue.serverTimestamp(),
    });
    onLog('   ✅ Contact seeded');
  }
}
