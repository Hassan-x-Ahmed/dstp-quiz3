import 'package:material_ui/material_ui.dart';
import 'package:practice/constants/app_colors.dart';
import 'package:practice/data/dummy_sessions.dart';
import 'package:practice/models/study_session.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        
        body: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: const BoxDecoration(color: AppColors.primary),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Hi Hassan",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.surface,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      "You have 3 sessions left",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.primaryLight,
                      ),
                    ),
                    SizedBox(height: 25),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 85,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '4',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text('Total Sessions'),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 85,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '1.',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text('Completed'),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 85,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '2',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                                Text('Pending'),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(child: ListView.builder(itemCount:studySessions.length,itemBuilder: (context,index){ final session = studySessions[index];
                return  ListTile(
        title: Text(session.subjects),
        subtitle: Text('${session.date} • ${session.time}'),
        trailing: Text(session.status),
      );
              }))
            ],
          ),
        ),
        
        
        floatingActionButton: FloatingActionButton(onPressed: (){},backgroundColor: AppColors.secondary,foregroundColor: AppColors.surface,child: Icon(Icons.add_a_photo_outlined),),
        
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          backgroundColor: AppColors.primary,
          selectedItemColor: AppColors.secondary,
          unselectedItemColor: AppColors.primaryLight,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_max_outlined),
              label: "Home",
              
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_2_outlined),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}
