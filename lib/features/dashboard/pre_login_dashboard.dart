import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/dashboard_tile.dart';
import '../../widgets/side_menu_item.dart';

class PreLoginDashboard extends StatelessWidget {
  const PreLoginDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 900;

    // Desktop-style layout that scales on mobile
    final desktopLayout = Row(
      children: [
        // ================= SIDEBAR =================
        LayoutBuilder(
          builder: (context, constraints) {
            final sidebarWidth = screenWidth >= 1200
                ? 240.0
                : screenWidth >= 900
                ? 220.0
                : 200.0;

            return Container(
              width: sidebarWidth,
              color: const Color(0xff082f63),
              child: Column(
                children: [
                  // Logo Area
                  Container(
                    height: 60,
                    color: Colors.white,
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.school,
                            color: Colors.blue.shade700,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            "New Beacon Higher\nSecondary School and\nDegree College Gilgit",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Scrollable menu items section
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SideMenuItem(
                            icon: Icons.home,
                            title: "Home",
                            active: true,
                          ),
                          SideMenuItem(
                            icon: Icons.inventory_2_outlined,
                            title: "Noticeboard",
                            onTap: () => context.push('/noticeboard'),
                          ),
                          SideMenuItem(
                            icon: Icons.book,
                            title: "Courses",
                            onTap: () => context.push('/courses'),
                          ),
                          SideMenuItem(
                            icon: Icons.calendar_today,
                            title: "Timetable",
                            onTap: () => context.push('/timetable'),
                          ),
                          SideMenuItem(
                            icon: Icons.account_balance_wallet,
                            title: "Finance",
                            onTap: () => context.push('/fee'),
                          ),
                          SideMenuItem(
                            icon: Icons.folder,
                            title: "Examination",
                            onTap: () => context.push('/exams'),
                          ),
                          SideMenuItem(
                            icon: Icons.map,
                            title: "Surveys",
                            onTap: () => context.push('/surveys'),
                          ),
                          SideMenuItem(
                            icon: Icons.settings,
                            title: "e-Services",
                            onTap: () => context.push('/services'),
                          ),
                          SideMenuItem(
                            icon: Icons.local_offer,
                            title: "Project",
                            onTap: () => context.push('/projects'),
                          ),
                          SideMenuItem(
                            icon: Icons.info,
                            title: "About Us",
                            onTap: () => context.push('/about'),
                          ),
                          SideMenuItem(
                            icon: Icons.contact_mail,
                            title: "Contact",
                            onTap: () => context.push('/contact'),
                          ),
                          SideMenuItem(
                            icon: Icons.help,
                            title: "Help & Support",
                            onTap: () => context.push('/help'),
                          ),
                          SideMenuItem(
                            icon: Icons.policy,
                            title: "Policies",
                            onTap: () => context.push('/policies'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),

        // ================= MAIN CONTENT =================
        Expanded(
          child: Column(
            children: [
              // ================= TOP BAR =================
              Container(
                height: 60,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      const Text(
                        "Learning Management System (LMS)",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),

              // ================= BODY =================
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(30),
                  child: Column(
                    children: [
                      // ================= TITLE =================
                      const Text(
                        "Learning Management System",
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff23395d),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Access your academic portal, courses, and student services",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 50),

                      // ================= GRID =================
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 1200
                              ? 4
                              : constraints.maxWidth >= 900
                              ? 3
                              : constraints.maxWidth >= 600
                              ? 2
                              : 1;
                          return GridView.count(
                            crossAxisCount: columns,
                            crossAxisSpacing: 30,
                            mainAxisSpacing: 30,
                            childAspectRatio: 1.2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: [
                              DashboardTile(
                                icon: Icons.admin_panel_settings,
                                color: Colors.deepOrange,
                                title: "Admin Login",
                                onTap: () => context.push('/admin-login'),
                              ),
                              DashboardTile(
                                icon: Icons.person,
                                color: Colors.red,
                                title: "Faculty Login",
                                onTap: () => context.push('/login'),
                              ),
                              DashboardTile(
                                icon: Icons.school,
                                color: Colors.blue,
                                title: "Student Login",
                                onTap: () => context.push('/login'),
                              ),
                              DashboardTile(
                                icon: Icons.credit_card,
                                color: Colors.purple,
                                title: "Print Admit Card",
                                onTap: () => context.push('/admit-card'),
                              ),
                              DashboardTile(
                                icon: Icons.person_outline,
                                color: Colors.teal,
                                title: "Alumni Record Update",
                                onTap: () => context.push('/alumni'),
                              ),
                              DashboardTile(
                                icon: Icons.attach_money,
                                color: Colors.orange,
                                title: "Generate Fee Challan",
                                onTap: () => context.push('/fee-challan'),
                              ),
                              DashboardTile(
                                icon: Icons.verified,
                                color: Colors.green,
                                title: "Fee Clearance Form",
                                onTap: () => context.push('/fee-clearance'),
                              ),
                              DashboardTile(
                                icon: Icons.message,
                                color: Colors.redAccent,
                                title: "Student Complaint",
                                onTap: () => context.push('/complaints'),
                              ),
                              DashboardTile(
                                icon: Icons.search,
                                color: Colors.blueGrey,
                                title: "Track Complaint",
                                onTap: () => context.push('/track-complaint'),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: const Color(0xffececec),
      body: isMobile
          ? SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SizedBox(
                  width: 1400,
                  height: MediaQuery.of(context).size.height,
                  child: desktopLayout,
                ),
              ),
            )
          : desktopLayout,
    );
  }
}
