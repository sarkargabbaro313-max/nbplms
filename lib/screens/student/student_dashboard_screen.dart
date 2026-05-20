import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/providers/auth_provider.dart';
import '../../../widgets/dashboard_tile.dart';
import '../../../widgets/side_menu_item.dart';

class StudentDashboardScreen extends StatelessWidget {
  const StudentDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;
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
                            title: "Dashboard",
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
                            arrow: true,
                            onTap: () => context.push('/courses'),
                          ),
                          SideMenuItem(
                            icon: Icons.calendar_today,
                            title: "Timetable",
                            arrow: true,
                            onTap: () => context.push('/timetable'),
                          ),
                          SideMenuItem(
                            icon: Icons.remove_red_eye,
                            title: "Finance",
                            arrow: true,
                            onTap: () => context.push('/fee'),
                          ),
                          SideMenuItem(
                            icon: Icons.folder,
                            title: "Examination",
                            arrow: true,
                            onTap: () => context.push('/exams'),
                          ),
                          SideMenuItem(
                            icon: Icons.map,
                            title: "Surveys",
                            arrow: true,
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
                            arrow: true,
                            onTap: () => context.push('/projects'),
                          ),
                          SideMenuItem(
                            icon: Icons.info,
                            title: "About Us",
                            onTap: () => context.push('/about'),
                          ),
                          const SizedBox(height: 18),
                          SideMenuItem(
                            icon: Icons.logout,
                            title: "Logout",
                            onTap: () => authProvider.signOut(),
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
                      Text(
                        'Welcome, ${(user?.email ?? 'Student').split('@')[0]}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(width: 20),
                      InkWell(
                        onTap: () => context.push('/profile'),
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.black,
                          child: const Icon(
                            Icons.person,
                            size: 18,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ================= BODY =================
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      // GREEN NOTICE BAR
                      Container(
                        height: 60,
                        width: double.infinity,
                        color: const Color(0xff34a853),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Icon(
                                Icons.workspace_premium,
                                color: Colors.white,
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: Text(
                                  "Education is the most powerful weapon which you can use to change the world. - Nelson Mandela",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              Icon(Icons.close, color: Colors.white54),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),

                      // ================= GRID =================
                      Expanded(
                        child: GridView.count(
                          crossAxisCount: 5,
                          crossAxisSpacing: 30,
                          mainAxisSpacing: 30,
                          childAspectRatio: 1.3,
                          children: [
                            DashboardTile(
                              icon: Icons.attach_money,
                              title: "Generate Fee Challan",
                              color: const Color(0xff0d47a1),
                              onTap: () => context.push('/fee-challan'),
                            ),
                            DashboardTile(
                              icon: Icons.directions_bus,
                              title: "Transport Application",
                              color: const Color(0xffe91e63),
                              onTap: () => context.push('/transport'),
                            ),
                            DashboardTile(
                              icon: Icons.badge,
                              title: "Print Admit Card",
                              color: const Color(0xff34a853),
                              onTap: () => context.push('/admit-card'),
                            ),
                            DashboardTile(
                              icon: Icons.shopping_bag_outlined,
                              title: "Noticeboard",
                              color: const Color(0xffe91e63),
                              onTap: () => context.push('/noticeboard'),
                            ),
                            DashboardTile(
                              icon: Icons.calendar_month,
                              title: "Academic calendar",
                              color: const Color(0xffffa500),
                              onTap: () => context.push('/calendar'),
                            ),
                            DashboardTile(
                              icon: Icons.menu_book,
                              title: "Active Courses",
                              color: const Color(0xff34a853),
                              onTap: () => context.push('/courses'),
                            ),
                            DashboardTile(
                              icon: Icons.calendar_today,
                              title: "Timetable",
                              color: const Color(0xff0d47a1),
                              onTap: () => context.push('/timetable'),
                            ),
                            DashboardTile(
                              icon: Icons.timer,
                              title: "Arrange Classes",
                              color: const Color(0xff673ab7),
                              onTap: () => context.push('/arrange-classes'),
                            ),
                            DashboardTile(
                              icon: Icons.book,
                              title: "Library Resources",
                              color: const Color(0xff8bc34a),
                              onTap: () => context.push('/library'),
                            ),
                            DashboardTile(
                              icon: Icons.person,
                              title: "Profile",
                              color: const Color(0xffffa500),
                              onTap: () => context.push('/profile'),
                            ),
                            DashboardTile(
                              icon: Icons.flight,
                              title: "Logout",
                              color: const Color(0xfff44336),
                              onTap: () => authProvider.signOut(),
                            ),
                          ],
                        ),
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
