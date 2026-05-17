// scripts/seed_firestore.dart
// ─────────────────────────────────────────────────────
// Run with:
//   dart run scripts/seed_firestore.dart
// ─────────────────────────────────────────────────────

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:hamza_hussain_dev/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final firestore = FirebaseFirestore.instance;
  final seeder = FirestoreSeeder(firestore);

  print('🌱 Starting Firestore seed...\n');

  await seeder.seedAll();

  print('\n✅ All collections seeded successfully!');
  print('🚀 Open your portfolio and admin panel to see the data.');
}

class FirestoreSeeder {
  final FirebaseFirestore db;

  FirestoreSeeder(this.db);

  Future<void> seedAll() async {
    await seedHero();
    await seedAbout();
    await seedSkills();
    await seedProjects();
    await seedExperience();
    await seedServices();
    await seedCertifications();
    await seedTestimonials();
    await seedContact();
  }

  // ── HERO ─────────────────────────────────────────────────────────────
  Future<void> seedHero() async {
    print('📌 Seeding hero...');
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
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    print('   ✅ Hero seeded');
  }

  // ── ABOUT ─────────────────────────────────────────────────────────────
  Future<void> seedAbout() async {
    print('📌 Seeding about...');
    await db.collection('about').doc('data').set({
      'summary':
          'I am a passionate Flutter developer with over 3 years of experience building cross-platform mobile and web applications. I specialize in creating seamless user experiences with clean, maintainable code. My expertise spans from UI/UX design to Firebase backend integration, allowing me to deliver complete, production-ready solutions.',
      'objective':
          'To leverage my Flutter and Firebase expertise in building innovative digital products that solve real-world problems. I am actively seeking opportunities to collaborate with forward-thinking teams on challenging projects that push the boundaries of mobile and web development.',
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
          'degree': 'Intermediate in Computer Science (ICS)',
          'institution': 'Government College of Science',
          'year': '2016 – 2018',
          'grade': 'A+',
          'description':
              'Specialized in mathematics, physics, and computer science fundamentals.',
        },
      ],
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    print('   ✅ About seeded');
  }

  // ── SKILLS ────────────────────────────────────────────────────────────
  Future<void> seedSkills() async {
    print('📌 Seeding skills...');

    final skills = [
      // Frontend / Mobile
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
      // Frontend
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
      // Backend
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
      // Database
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
      // Tools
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
    for (final skill in skills) {
      final ref = db.collection('skills').doc();
      batch.set(ref, {
        ...skill,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${skills.length} skills seeded');
  }

  // ── PROJECTS ──────────────────────────────────────────────────────────
  Future<void> seedProjects() async {
    print('📌 Seeding projects...');

    final projects = [
      {
        'title': 'E-Commerce Flutter App',
        'description':
            'A full-featured e-commerce mobile app with product catalog, cart, payments, and order tracking.',
        'longDescription':
            'Built a complete e-commerce solution using Flutter and Firebase. Features include product browsing with advanced filters, real-time cart management, Stripe payment integration, push notifications for order updates, and an admin dashboard for inventory management. Implemented offline support using Hive for local data caching.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1563013544-824ae1b704d3?w=800&h=500&fit=crop',
          'https://images.unsplash.com/photo-1523206489230-c012c64b2b48?w=800&h=500&fit=crop',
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
            'A modern, animated developer portfolio built with Flutter Web and Firebase.',
        'longDescription':
            'Designed and developed a stunning portfolio website using Flutter Web with Firebase Firestore as the backend. Features include dynamic content management, smooth scroll animations, glassmorphism UI design, dark/light theme support, and an integrated admin panel for content updates without code changes.',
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
            'Real-time food delivery application with live order tracking and restaurant management.',
        'longDescription':
            'Developed a comprehensive food delivery platform consisting of a customer app, restaurant app, and delivery driver app. Features include real-time GPS tracking using Google Maps, live order status updates, multiple payment methods, ratings and reviews system, and a restaurant analytics dashboard.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=800&h=500&fit=crop',
          'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800&h=500&fit=crop',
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
            'A collaborative project management tool with real-time updates and team features.',
        'longDescription':
            'Built a full-featured SaaS project management application similar to Trello. Supports multiple boards, drag-and-drop cards, real-time collaboration, team member management, file attachments, deadline notifications, and detailed activity logs. The web version was built with Flutter Web for seamless cross-platform experience.',
        'thumbnailUrl':
            'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=600&h=400&fit=crop',
        'images': [
          'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=800&h=500&fit=crop',
        ],
        'techStack': [
          'Flutter Web',
          'Firebase',
          'Cloud Functions',
          'BLoC',
          'Drift',
        ],
        'category': 'Web',
        'githubUrl': 'https://github.com',
        'liveUrl': 'https://taskapp.web.app',
        'featured': false,
        'order': 4,
      },
      {
        'title': 'Fitness Tracking App',
        'description':
            'A comprehensive fitness app with workout plans, progress tracking, and nutrition logging.',
        'longDescription':
            'Created a feature-rich fitness application that helps users achieve their health goals. Includes customizable workout plans, exercise library with video demonstrations, progress charts using FL Chart, calorie and nutrition tracking, integration with Google Fit and Apple Health, and social features for sharing achievements.',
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
            'Property listing and search app with map integration and virtual tours.',
        'longDescription':
            'Developed a modern real estate application with advanced property search filters, interactive map view using Google Maps, 360-degree virtual property tours, mortgage calculator, saved searches with notifications, agent chat system, and appointment scheduling. Implemented a powerful search algorithm with Algolia for instant results.',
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
    for (final project in projects) {
      final ref = db.collection('projects').doc();
      batch.set(ref, {
        ...project,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${projects.length} projects seeded');
  }

  // ── EXPERIENCE ────────────────────────────────────────────────────────
  Future<void> seedExperience() async {
    print('📌 Seeding experience...');

    final experiences = [
      {
        'company': 'TechCorp Solutions',
        'role': 'Senior Flutter Developer',
        'duration': 'Jan 2023 – Present',
        'location': 'Remote',
        'type': 'Full-time',
        'description':
            'Leading the mobile development team in building and maintaining cross-platform Flutter applications for enterprise clients. Responsible for architecture decisions, code reviews, and mentoring junior developers.',
        'achievements': [
          'Led development of 3 major Flutter apps serving 50,000+ users',
          'Reduced app crash rate by 75% through improved error handling',
          'Implemented CI/CD pipeline reducing deployment time by 60%',
          'Mentored a team of 4 junior Flutter developers',
          'Migrated legacy Android app to Flutter, reducing codebase by 40%',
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
            'Developed mobile applications for a fast-growing startup focused on fintech solutions. Worked closely with the design team to implement pixel-perfect UIs and collaborated with backend engineers for API integration.',
        'achievements': [
          'Built the flagship fintech app from scratch, now with 10K+ downloads',
          'Integrated payment gateways including Stripe, PayPal, and EasyPaisa',
          'Improved app performance score from 65 to 94 on Firebase Performance',
          'Implemented biometric authentication increasing user retention by 30%',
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
            'Gained hands-on experience building mobile applications during an intensive internship at a digital agency. Worked on client projects ranging from e-commerce apps to service booking platforms.',
        'achievements': [
          'Delivered 2 client projects within deadline and budget',
          'Learned clean architecture and state management patterns',
          'Contributed to open-source Flutter packages',
          'Received full-time offer upon internship completion',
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
            'Providing freelance Flutter development services to clients globally through Upwork and direct contracts. Specializing in MVP development for startups and feature development for established businesses.',
        'achievements': [
          'Completed 25+ freelance projects with 5-star ratings',
          'Maintained Top Rated Plus status on Upwork',
          'Worked with clients across USA, UK, UAE, and Australia',
          'Generated consistent 5-figure monthly revenue',
        ],
        'logoUrl': 'https://logo.clearbit.com/upwork.com',
        'order': 4,
      },
    ];

    final batch = db.batch();
    for (final exp in experiences) {
      final ref = db.collection('experience').doc();
      batch.set(ref, {
        ...exp,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${experiences.length} experience entries seeded');
  }

  // ── SERVICES ──────────────────────────────────────────────────────────
  Future<void> seedServices() async {
    print('📌 Seeding services...');

    final services = [
      {
        'title': 'Flutter App Development',
        'description':
            'End-to-end Flutter application development for iOS, Android, and Web from concept to deployment on app stores.',
        'icon': 'mobile',
        'color': '#6C63FF',
        'order': 1,
      },
      {
        'title': 'Firebase Integration',
        'description':
            'Complete Firebase setup including Authentication, Firestore, Storage, Cloud Functions, and Analytics integration.',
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
            'Responsive Flutter Web applications with SEO optimization, Firebase Hosting, and progressive web app features.',
        'icon': 'web',
        'color': '#4DC8FF',
        'order': 6,
      },
    ];

    final batch = db.batch();
    for (final service in services) {
      final ref = db.collection('services').doc();
      batch.set(ref, {
        ...service,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${services.length} services seeded');
  }

  // ── CERTIFICATIONS ────────────────────────────────────────────────────
  Future<void> seedCertifications() async {
    print('📌 Seeding certifications...');

    final certifications = [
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
    for (final cert in certifications) {
      final ref = db.collection('certifications').doc();
      batch.set(ref, {
        ...cert,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${certifications.length} certifications seeded');
  }

  // ── TESTIMONIALS ──────────────────────────────────────────────────────
  Future<void> seedTestimonials() async {
    print('📌 Seeding testimonials...');

    final testimonials = [
      {
        'name': 'Sarah Mitchell',
        'role': 'CEO',
        'company': 'TechStartup Inc.',
        'message':
            'Alex delivered our Flutter app ahead of schedule with exceptional quality. The UI is stunning and the performance is outstanding. He communicated clearly throughout the project and was always available for questions. Highly recommend for any Flutter development work!',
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
            'Working with Alex was a fantastic experience. He took our complex requirements and turned them into a beautifully designed, fully functional app. His Firebase expertise was particularly impressive — the real-time features work flawlessly. Will definitely work with him again.',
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
            'Alex built our fitness tracking app from scratch and the result exceeded all expectations. Clean code, beautiful design, and delivered on time. The app currently has 15K+ downloads and 4.8 star rating. Cannot recommend him enough!',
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
            'We hired Alex to migrate our legacy Android app to Flutter and he did an amazing job. The new app is faster, looks better, and works on both iOS and Android. He also reduced our codebase by 40%. Extremely professional and skilled developer.',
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
            'Alex developed our e-learning Flutter app with live streaming, quizzes, and payment integration. The attention to detail in the UI was remarkable. He was proactive in suggesting improvements and the final product was beyond what we imagined.',
        'avatarUrl':
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&h=100&fit=crop&crop=face',
        'rating': 5.0,
        'order': 5,
      },
    ];

    final batch = db.batch();
    for (final t in testimonials) {
      final ref = db.collection('testimonials').doc();
      batch.set(ref, {
        ...t,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    await batch.commit();
    print('   ✅ ${testimonials.length} testimonials seeded');
  }

  // ── CONTACT ───────────────────────────────────────────────────────────
  Future<void> seedContact() async {
    print('📌 Seeding contact...');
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
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
    print('   ✅ Contact seeded');
  }
}
