import 'models/profile.dart';
import 'package:flutter/material.dart';

import 'models/project.dart';
import 'models/service.dart';
import 'models/skill.dart';
import 'models/social_link.dart';

/// Single source of truth for all portfolio content.
/// Edit this file to update text, skills, projects and links.
abstract final class PortfolioData {
  // ---------------------------------------------------------------------------
  // PROFILE
  // ---------------------------------------------------------------------------
  static const Profile profile = Profile(
    name: 'Taseen Alam Dehan',
    initials: 'TAD',
    roles: [
      'Flutter apps.',
      'cross-platform experiences.',
      'clean, scalable code.',
      'pixel-perfect UIs.',
    ],
    tagline:
        'Flutter developer crafting fast, beautiful apps for Android, iOS, '
        'web and desktop from a single codebase.',
    about: [
      'I am a Flutter developer who enjoys turning ideas into polished, '
          'production-ready applications. I care about clean architecture, '
          'smooth interactions and interfaces that feel great on every screen.',
      'From state management with BLoC to Firebase back-ends and '
          'machine-learning powered features, I love solving real problems '
          'end to end.',
    ],
    highlights: [
      'Clean architecture & BLoC state management',
      'Responsive UI for mobile, tablet & desktop',
      'Firebase & REST API integrations',
      'ML-powered app features',
    ],
    // TODO: replace with your public contact details.
    email: 'hello@example.com',
    location: 'Bangladesh',
    availability: 'Available for new opportunities',
    avatar: 'assets/profile/avatar.jpg',
  );

  // ---------------------------------------------------------------------------
  // SKILLS
  // ---------------------------------------------------------------------------
  static const List<Skill> platforms = [
    Skill(
      title: 'Android',
      icon: 'assets/android_icon.png',
      description: 'Native-feel apps for Android phones & tablets.',
    ),
    Skill(
      title: 'iOS',
      icon: 'assets/ios_icon.png',
      description: 'Polished, smooth apps for iPhone & iPad.',
    ),
    Skill(
      title: 'Web',
      icon: 'assets/web_icon.png',
      description: 'Responsive web apps that work on any screen.',
    ),
    Skill(
      title: 'Desktop',
      icon: 'assets/desktop_icon.png',
      description: 'Cross-platform apps for macOS, Windows & Linux.',
    ),
  ];

  static const List<Skill> techStack = [
    Skill(title: 'Flutter', icon: 'assets/flutter.png'),
    Skill(title: 'Dart', icon: 'assets/dart.png'),
    Skill(title: 'Python', icon: 'assets/python.png'),
    Skill(title: 'JavaScript', icon: 'assets/javascript.png'),
    Skill(title: 'HTML5', icon: 'assets/html5.png'),
    Skill(title: 'CSS3', icon: 'assets/css3.png'),
    Skill(title: 'Docker', icon: 'assets/docker.png'),
    Skill(title: 'Hugo', icon: 'assets/hugo.png'),
  ];

  // ---------------------------------------------------------------------------
  // PROJECTS (shown in this order)
  // ---------------------------------------------------------------------------
  static const String _playIcons = 'https://play-lh.googleusercontent.com';

  static const List<Project> projects = [
    // Published apps
    Project(
      title: 'Metro Mart',
      description: 'A trusted marketplace for groceries, electronics and more, '
          'with fast home delivery.',
      image:
          '$_playIcons/DC06rYyEvM9Dl2M2lLMIhpGr4eYHEffQnz4XxvKs0ahGpasuIIa52l7wWOE4vghyVOWLahYf8B0UDiwOYm42Fg=s512',
      isLogo: true,
      category: 'Published App',
      tags: ['E-Commerce', 'Delivery', 'Android'],
      androidLink:
          'https://play.google.com/store/apps/details?id=com.fairvalue.nl.app',
    ),
    Project(
      title: 'AppDevs – FinTech Software',
      description: 'Showcase app for AppDevs, a FinTech company building '
          'cutting-edge financial applications.',
      image:
          '$_playIcons/gAmxEErRx8m8IsXQkCjr5A0rx8i4Bek-0fSKI5muNOYbq-Ca1GSDlNGPfjbBYd4NDxf9rhozSY21_LVBwwqliSs=s512',
      isLogo: true,
      category: 'Published App',
      tags: ['FinTech', 'Android'],
      androidLink: 'https://play.google.com/store/apps/details?id=net.appdevs',
    ),
    Project(
      title: 'Market Audit',
      description:
          'Field audit app for retail auditors: plan store-visit routes, '
          'register outlets, run surveys and document products with photos.',
      image:
          '$_playIcons/ab6TRGPFj7AGfa2RmoUdVUsmRh9lBhpw_93ygpG-B5NTpFQ69lnLjhEubfUfJtrU_zXkfsv4_rKTyRjskU97=s512',
      isLogo: true,
      category: 'Published App',
      tags: ['Retail Audit', 'Surveys', 'Android'],
      androidLink:
          'https://play.google.com/store/apps/details?id=com.neoscoder.marketaudit',
    ),

    // Other projects
    Project(
      title: 'Remote Health Monitoring',
      description:
          'A health monitoring app that uses machine learning to deliver '
          'more accurate, rectified health data.',
      image: 'assets/projects/w01.png',
      category: 'Machine Learning',
      tags: ['Flutter', 'ML', 'Health'],
      githubLink: 'https://github.com/Taseen23/Health_Monitroing_System',
    ),
    Project(
      title: 'BLoC E-Commerce',
      description:
          'An e-commerce app focused on scalable state management with BLoC, '
          'backed by Firebase for data storage.',
      image: 'assets/projects/w02.png',
      category: 'Mobile App',
      tags: ['Flutter', 'BLoC', 'Firebase'],
      githubLink: 'https://github.com/Taseen23/e-commerce_bloc',
    ),
    Project(
      title: 'Task Manager',
      description: 'A to-do task app with persistent local storage using '
          'Shared Preferences.',
      image: 'assets/projects/w03.jpeg',
      category: 'Mobile App',
      tags: ['Flutter', 'Shared Preferences'],
      githubLink: 'https://github.com/Taseen23/task_manager',
    ),
  ];

  static List<String> get projectCategories => [
        'All',
        ...{for (final project in projects) project.category},
      ];

  // ---------------------------------------------------------------------------
  // SUPPORT & MAINTENANCE (products I support, update and maintain)
  // ---------------------------------------------------------------------------
  static const List<Service> supportServices = [
    Service(
      title: 'Project support',
      description:
          'Resolving issues and helping keep live products running smoothly '
          'for their customers.',
      icon: Icons.support_agent_rounded,
    ),
    Service(
      title: 'Regular updates',
      description:
          'Shipping new releases with new features and improvements on a '
          'steady cadence.',
      icon: Icons.rocket_launch_rounded,
    ),
    Service(
      title: 'Maintenance',
      description:
          'Bug fixes, dependency and SDK upgrades, and platform compatibility '
          'so apps stay healthy.',
      icon: Icons.build_circle_rounded,
    ),
  ];

  static const String _envatoImages =
      'https://market-resized.envatousercontent.com/codecanyon.net/files';
  static const String _codecanyon = 'https://codecanyon.net/item';

  static const List<Project> maintainedProducts = [
    Project(
      title: 'QRPay – Money Transfer with QR Code',
      description:
          'Digital wallet and payment platform: QR transfers, merchant '
          'payments, remittance, virtual cards and KYC.',
      image:
          '$_envatoImages/905640715/qrpay.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=e7fcf97524d3a8ff7c37110ed11aa23546abf9d1a072b2af4b9233cb3477f94a',
      category: 'FinTech',
      tags: ['Flutter', 'Laravel', 'Wallet'],
      productLink:
          '$_codecanyon/qrpay-money-transfer-with-qr-code-full-solution/46376528',
    ),
    Project(
      title: 'AdBot – AI Chatbot App',
      description:
          'AI chatbot for Android and iOS with ChatGPT-based chat, image and '
          'text generation, and subscription plans.',
      image:
          '$_envatoImages/723275652/adbot.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=51c413d1ff444a9d2bdf08bf3aa6eec745a03409014787adac855fb2e439c1ff',
      category: 'AI',
      tags: ['Flutter', 'OpenAI', 'Subscriptions'],
      productLink:
          '$_codecanyon/adbot-chatgpt-open-ai-android-and-ios-app/43160720',
    ),
    Project(
      title: 'StripCard – Virtual Credit Card',
      description:
          'Virtual card management with card purchase, funding, gift cards, '
          'KYC and 2FA across web, admin and mobile.',
      image:
          '$_envatoImages/870654302/stripcard.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=45c86943ec7632dc33c0774a77e2e61367ea748731b972ee5a3baee2cd074a5d',
      category: 'FinTech',
      tags: ['Flutter', 'Laravel', 'Virtual Cards'],
      productLink:
          '$_codecanyon/stripcard-virtual-credit-card-solution/47909310',
    ),
    Project(
      title: 'QRPay Pro – All Add-ons Bundle',
      description:
          'Complete wallet platform with user, merchant and agent apps, web '
          'dashboards, Next.js frontend and WooCommerce plugin.',
      image:
          '$_envatoImages/901478028/inline.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=26fd9a886b99c6530fe0728a5e63ed8af1379c4da9c88187abdd90a3ec657ba8',
      category: 'FinTech',
      tags: ['Flutter', 'Laravel', 'Next.js'],
      productLink:
          '$_codecanyon/qrpay-pro-complete-qrpay-solution-with-all-addons-bundle/56101909',
    ),
    Project(
      title: 'CrypInvest – Crypto Investment Platform',
      description:
          'Crypto investment platform with mobile apps, user website and admin '
          'panel for plans, KYC, referrals and payments.',
      image:
          '$_envatoImages/821475532/crypinvest.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=bb3f9e2942eba8dd525cf045345e25795966ab8ae8bb7b573fb94adfa121dcf0',
      category: 'Crypto',
      tags: ['Flutter', 'Laravel', 'Investment'],
      productLink:
          '$_codecanyon/crypinvest-cryptocurrency-investment-platform-full-solution/47446877',
    ),
    Project(
      title: 'Escroc – Money Transfer with Escrow',
      description:
          'Money transfer and escrow solution where funds are held until '
          'buyer and seller conditions are met.',
      image:
          '$_envatoImages/903262962/inline.png?auto=format&q=94&cf_fit=crop&gravity=top&h=8000&w=590&s=bb3f64fc3dda2e126bf1f7c622d38fae713b0b270752a1510b493a35d57f2fa4',
      category: 'FinTech',
      tags: ['Flutter', 'Laravel', 'Escrow'],
      productLink:
          '$_codecanyon/escroc-money-transfer-with-escrow-full-solution/49645580',
    ),
  ];

  // ---------------------------------------------------------------------------
  // SOCIAL LINKS (empty url = hidden)
  // ---------------------------------------------------------------------------
  static const List<SocialLink> _socials = [
    SocialLink(
      name: 'GitHub',
      url: 'https://github.com/Taseen23',
      icon: 'assets/github.png',
    ),
    // TODO: add your profile URLs to show these icons.
    SocialLink(name: 'LinkedIn', url: '', icon: 'assets/linkedin.png'),
    SocialLink(name: 'Facebook', url: '', icon: 'assets/facebook.png'),
    SocialLink(name: 'Instagram', url: '', icon: 'assets/instagram.png'),
    SocialLink(name: 'Telegram', url: '', icon: 'assets/telegram.png'),
  ];

  static List<SocialLink> get socials =>
      _socials.where((social) => social.isAvailable).toList();
}
