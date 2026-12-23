import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../Supports/glass_container.dart';
import '../Supports/launcher.dart';
import '../responsive/responsive.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  int _selectedFilterIndex = 0;

  final List<String> _filters = [
    "Featured (Resume)",
    "All Projects (15+)",
    "Full-Stack & AI",
    "E-Commerce & Social",
    "Enterprise & Logistics",
  ];

  final List<Map<String, dynamic>> projects = [
    {
      "title": "Ridonova: Ride-Booking Platform",
      "platform": "Mobile, Web & Backend",
      "category": "Ride-Booking & Full-Stack",
      "description":
          "Developed Customer and Driver mobile apps in Flutter covering the complete ride-booking flow. Built the web Admin Panel using Next.js and React.js, and designed REST APIs with Node.js, Express.js, and MongoDB.",
      "link": "https://play.google.com/store/apps/developer?id=Anish+Aryadev&hl=en_IN",
      "icon": Icons.local_taxi_rounded,
      "tags": ["Flutter", "Next.js", "React.js", "Node.js", "Express.js", "MongoDB"],
      "filterCategory": "Full-Stack & AI",
      "featured": true,
    },
    {
      "title": "Hello Dost: Calling App",
      "platform": "Android & Web",
      "category": "Real-Time Calling • 10K+ Downloads",
      "description":
          "Built a low-latency audio/video calling app (10K+ Play Store downloads) using Agora and Firebase Signaling, managing state with Riverpod. Integrated Razorpay payments and built a Flutter Web Admin Panel (Cloud Firestore).",
      "link": "https://play.google.com/store/apps/details?id=org.hellodost",
      "icon": Icons.video_call_rounded,
      "tags": ["Flutter", "Riverpod", "Agora", "Firebase", "Razorpay", "Web Admin"],
      "filterCategory": "E-Commerce & Social",
      "featured": true,
    },
    {
      "title": "Dhanda App: AI Local SEO SaaS",
      "platform": "Android",
      "category": "AI SaaS & Google Business Profile",
      "description":
          "Built a bilingual (English & Hindi) SaaS app for local businesses to automate Google Business Profile growth, marketing posters, and profile audits. Integrated OpenAI API for 1-click AI review replies, SEO keywords, and local posts via Google OAuth 2.0.",
      "link": "",
      "icon": Icons.auto_awesome_rounded,
      "tags": ["Flutter", "BLoC/Cubit", "Firebase", "OpenAI API", "Google OAuth 2.0"],
      "filterCategory": "Full-Stack & AI",
      "featured": true,
    },
    {
      "title": "Pencil AI",
      "platform": "Android",
      "category": "AI Digital Whiteboard & EdTech",
      "description":
          "Developed a digital whiteboard with freehand pen drawing, geometric shapes, rulers, a periodic table, and image import. Integrated Gemini API for homework assistance, quick summaries, and quiz generation alongside PPT/PDF viewing via LibreOffice.",
      "link": "",
      "icon": Icons.draw_rounded,
      "tags": ["Flutter", "Kotlin", "Firebase", "Gemini API", "LibreOffice"],
      "filterCategory": "Full-Stack & AI",
      "featured": true,
    },
    {
      "title": "AyuVeda Care",
      "platform": "Android",
      "category": "Healthcare & Appointments",
      "description":
          "Developed a multi-role healthcare appointment platform where patients discover providers and book in-person visits. Built management workflows for doctors, hospitals, clinics, and receptionists with real-time notifications.",
      "link": "https://play.google.com/store/apps/details?id=com.ayuvedacare.appcare",
      "icon": Icons.medical_services_rounded,
      "tags": ["Flutter", "GetX", "Firebase Auth", "FCM", "Cloud Functions"],
      "filterCategory": "E-Commerce & Social",
      "featured": true,
    },
    {
      "title": "Cherry On Top",
      "platform": "Android",
      "category": "EdTech & Language Learning",
      "description":
          "Spoken English learning app with structured practical lessons, interactive conversation practice, cloud-synced user progress, and push notifications.",
      "link": "https://play.google.com/store/apps/details?id=in.co.cherryontop.app",
      "icon": Icons.record_voice_over_rounded,
      "tags": ["Flutter", "Riverpod", "Firebase", "Cloud Functions", "FCM"],
      "filterCategory": "E-Commerce & Social",
      "featured": true,
    },
    {
      "title": "VKart",
      "platform": "Android",
      "category": "Shopping & E-Commerce • 1K+ Downloads",
      "description":
          "E-commerce shopping app (1K+ Play Store downloads) with product browsing, cart management, order placement, and real-time catalog updates using Firestore, Cloud Functions, and FCM.",
      "link": "https://play.google.com/store/apps/details?id=com.vkart.app",
      "icon": Icons.shopping_cart_rounded,
      "tags": ["Flutter", "Riverpod", "Firestore", "Cloud Functions", "FCM"],
      "filterCategory": "E-Commerce & Social",
      "featured": true,
    },
    {
      "title": "IndoCraft World",
      "platform": "Android & iOS",
      "category": "Artisan Marketplace & E-Commerce",
      "description":
          "E-commerce app with product browsing, cart management, checkout, Razorpay payments, real-time order tracking, and FCM order status notifications.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.indo_craft_world",
      "image": "assets/icons/indo.png",
      "icon": Icons.storefront_rounded,
      "tags": ["Flutter", "Razorpay", "Firebase (FCM)", "E-Commerce"],
      "filterCategory": "E-Commerce & Social",
      "featured": true,
    },
    {
      "title": "Absstem Clan",
      "platform": "Android & iOS",
      "category": "Enterprise ERP & Inventory",
      "description":
          "Engineered a cross-platform ERP app to streamline inventory control, order processing, and operational workflows. Connected enterprise modules through RESTful APIs and added instant workflow alerts with Firebase FCM.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.absstemclan",
      "icon": Icons.inventory_2_rounded,
      "tags": ["Flutter", "RESTful APIs", "Firebase (FCM)", "Clean Architecture"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Arcos Gig",
      "platform": "Android & iOS",
      "category": "Gig Worker Platform",
      "description":
          "A seamless mobile platform designed to connect gig workers with job opportunities across registered branches in India. Features real-time job matching, location-based shift tracking, and payout processing.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.arcos.gig.app&pcampaignid=web_share",
      "image": "assets/icons/gig.png",
      "tags": ["Flutter", "REST API", "Firebase", "Geolocation"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Starline Express",
      "platform": "Android",
      "category": "Enterprise Logistics",
      "description":
          "High-performance logistics app that simplifies shipment booking, real-time package tracking, automated dispatch, arrival entries, and delivery run sheets with offline printing support.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.starline_express.starline_express&pcampaignid=web_share",
      "image": "assets/icons/starline.png",
      "tags": ["Flutter", "Bluetooth Thermal Print", "SQLite", "Offline Sync"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Karbi Tea",
      "platform": "Android",
      "category": "Agri-Tech & E-Commerce",
      "description":
          "Developed for Grassroots Tea Corporation to empower Rural Women Entrepreneurs (RWEs) in Assam processing chemical-free handcrafted green tea. Handles inventory, distribution, and direct sales.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.grassroots.grassroots_tea_corporation&pcampaignid=web_share",
      "image": "assets/icons/karbi.png",
      "tags": ["Flutter", "E-Commerce", "REST API", "Razorpay"],
      "filterCategory": "E-Commerce & Social",
      "featured": false,
    },
    {
      "title": "Lesken Enterprises",
      "platform": "Android",
      "category": "B2B Sales Distribution",
      "description":
          "Sales distribution app utilized by field agents to manage inventory allocation, assign stock to retailers, process daily sales orders, and manage stock returns in real time.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.lesken_enterprises&pcampaignid=web_share",
      "image": "assets/icons/lesken.png",
      "tags": ["Flutter", "State Management", "SQLite", "REST API"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Astute Ecare",
      "platform": "Android",
      "category": "Enterprise HR & Onboarding",
      "description":
          "Streamlines the candidate selection and recruitment process by capturing candidate details, scanning verification documents, and orchestrating HR approval workflows.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.astute_ecare&pcampaignid=web_share",
      "image": "assets/icons/astute.png",
      "tags": ["Flutter", "Camera SDK", "Firebase Auth", "REST API"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Cost Mitra",
      "platform": "Android",
      "category": "Fintech & Expense Tracking",
      "description":
          "A intuitive expense management app for tracking shared group bills, calculating split ratios, and facilitating smooth peer-to-peer settlements among flatmates and travel groups.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.costmitra&pcampaignid=web_share",
      "image": "assets/icons/cost.png",
      "tags": ["Flutter", "GetX", "Local Storage", "Analytics"],
      "filterCategory": "E-Commerce & Social",
      "featured": false,
    },
    {
      "title": "Courier Mitra",
      "platform": "Android",
      "category": "Courier Operations",
      "description":
          "End-to-end courier operations manager enabling booking entry, real-time shipment status updates, hub arrival logs, and delivery agent run sheet generation.",
      "link": "https://play.google.com/store/apps/details?id=sipl.couriermitra&pcampaignid=web_share",
      "image": "assets/icons/courier.png",
      "tags": ["Flutter", "QR Code Scanner", "Push Notifications"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
    {
      "title": "Vichare Loginext",
      "platform": "Android",
      "category": "Express Delivery Platform",
      "description":
          "Integrated shipping solution for corporate clients and consumers. Features fast order booking, live courier tracking, digital signatures upon delivery, and historical analytics.",
      "link": "https://play.google.com/store/apps/details?id=com.sipl.vichare_loginext&pcampaignid=web_share",
      "image": "assets/icons/vichare.png",
      "tags": ["Flutter", "Google Maps SDK", "REST API", "PDF Reports"],
      "filterCategory": "Enterprise & Logistics",
      "featured": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    final selectedFilter = _filters[_selectedFilterIndex];
    final filteredProjects = selectedFilter == "All Projects (15+)"
        ? projects
        : selectedFilter == "Featured (Resume)"
            ? projects.where((p) => p["featured"] == true).toList()
            : projects.where((p) => p["filterCategory"] == selectedFilter).toList();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : (isTablet ? 40 : 80),
        vertical: isMobile ? 40 : 80,
      ),
      child: Column(
        children: [
          // Section Title Header
          _sectionHeader(
            context,
            "Featured Production Projects",
            "Production mobile & web applications delivered across Play Store, App Store and Web",
          ),

          const SizedBox(height: 28),

          // Category Filter Pills
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_filters.length, (index) {
                final filter = _filters[index];
                final isSelected = _selectedFilterIndex == index;

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: InkWell(
                    onTap: () => setState(() => _selectedFilterIndex = index),
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
                              )
                            : null,
                        color: isSelected
                            ? null
                            : (Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF1E293B).withValues(alpha: 0.5)
                                : const Color(0xFFF1F5F9)),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : (Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFF38BDF8).withValues(alpha: 0.2)
                                  : const Color(0xFFCBD5E1)),
                        ),
                      ),
                      child: Text(
                        filter,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : (Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFFCBD5E1)
                                  : const Color(0xFF475569)),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 36),

          // Projects Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProjects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isMobile ? 1 : (isTablet ? 2 : 3),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: isMobile ? 1.25 : (isTablet ? 1.35 : 1.45),
            ),
            itemBuilder: (context, index) {
              final project = filteredProjects[index];
              return _projectCard(context, project, index);
            },
          ),
        ],
      ),
    );
  }

  Widget _projectCard(BuildContext context, Map<String, dynamic> project, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final link = (project["link"] as String?) ?? "";
    final hasLink = link.isNotEmpty;
    final platform = (project["platform"] as String?) ?? "";

    return GlassContainer(
      padding: const EdgeInsets.all(18),
      onTap: hasLink ? () => openWebsite(link) : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card Top Bar: Icon + Category Badge + Link/Play Store Pill
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: isDark ? const Color(0x331E293B) : const Color(0xFFF1F5F9),
                  border: Border.all(
                    color: const Color(0x3338BDF8),
                  ),
                ),
                child: (project["image"] != null && (project["image"] as String).isNotEmpty)
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          project["image"] as String,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            (project["icon"] as IconData?) ?? Icons.smartphone_rounded,
                            color: const Color(0xFF38BDF8),
                            size: 22,
                          ),
                        ),
                      )
                    : Icon(
                        (project["icon"] as IconData?) ?? Icons.smartphone_rounded,
                        color: const Color(0xFF38BDF8),
                        size: 22,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      project["title"] as String,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4,
                      children: [
                        Text(
                          project["category"] as String,
                          style: const TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF38BDF8),
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (platform.isNotEmpty)
                          Text(
                            "• $platform",
                            style: TextStyle(
                              fontSize: 10.5,
                              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              if (hasLink)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.35),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.shop_rounded,
                        size: 13,
                        color: Color(0xFF10B981),
                      ),
                      SizedBox(width: 4),
                      Text(
                        "Play Store",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF10B981),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF94A3B8).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF94A3B8).withValues(alpha: 0.3),
                    ),
                  ),
                  child: const Text(
                    "Showcase",
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            project["description"] as String,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  height: 1.45,
                ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          const Spacer(),

          const Divider(height: 16),

          // Tech Stack Tags
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: (project["tags"] as List<String>)
                .map(
                  (tag) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0x261E293B) : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isDark ? const Color(0x1A38BDF8) : const Color(0x1A000000),
                      ),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    ).animate().fadeIn(delay: (index * 80).ms, duration: 500.ms).slideY(begin: 0.1, end: 0);
  }

  Widget _sectionHeader(BuildContext context, String title, String subtitle) {
    return Column(
      children: [
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
          ).createShader(bounds),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 16,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        Container(
          width: 60,
          height: 3,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(2),
            gradient: const LinearGradient(
              colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
            ),
          ),
        ),
      ],
    );
  }
}
