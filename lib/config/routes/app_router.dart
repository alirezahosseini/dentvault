import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/bloc/auth_state.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/dashboard/screens/admin_dashboard_screen.dart';
import '../../features/dashboard/screens/patient_dashboard_screen.dart';
import '../../features/patients/screens/patients_list_screen.dart';
import '../../features/patients/screens/patient_detail_screen.dart';
import '../../features/patients/screens/add_edit_patient_screen.dart';
import '../../features/dental_chart/screens/dental_chart_screen.dart';
import '../../features/treatments/screens/treatments_list_screen.dart';
import '../../features/treatments/screens/add_edit_treatment_screen.dart';
import '../../features/appointments/screens/appointments_screen.dart';
import '../../features/appointments/screens/add_edit_appointment_screen.dart';
import '../../features/invoices/screens/invoices_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../navigation/main_navigation_screen.dart';
import '../../core/enums/user_role.dart';

class AppRouter {
  static GoRouter router(AuthState authState) {
    return GoRouter(
      initialLocation: '/splash',
      redirect: (context, state) {
        final isAuthenticated = authState is AuthAuthenticated;
        final isAuthRoute = state.matchedLocation == '/login' ||
            state.matchedLocation == '/register' ||
            state.matchedLocation == '/forgot-password' ||
            state.matchedLocation == '/splash' ||
            state.matchedLocation == '/onboarding';

        if (!isAuthenticated && !isAuthRoute) {
          return '/login';
        }

        if (isAuthenticated && isAuthRoute) {
          final user = (authState as AuthAuthenticated).user;
          if (user.role.isStaff) {
            return '/admin';
          }
          return '/patient';
        }

        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, state) => const LoginScreen(),
        ),
        GoRoute(
          path: '/register',
          builder: (context, state) => const RegisterScreen(),
        ),
        GoRoute(
          path: '/forgot-password',
          builder: (context, state) => const ForgotPasswordScreen(),
        ),

        // Admin Shell
        ShellRoute(
          builder: (context, state, child) => MainNavigationScreen(
            isAdmin: true,
            child: child,
          ),
          routes: [
            GoRoute(
              path: '/admin',
              builder: (context, state) => const AdminDashboardScreen(),
            ),
            GoRoute(
              path: '/patients',
              builder: (context, state) => const PatientsListScreen(),
            ),
            GoRoute(
              path: '/appointments',
              builder: (context, state) => const AppointmentsScreen(),
            ),
            GoRoute(
              path: '/invoices',
              builder: (context, state) => const InvoicesScreen(),
            ),
            GoRoute(
              path: '/admin-profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),

        // Patient Shell
        ShellRoute(
          builder: (context, state, child) => MainNavigationScreen(
            isAdmin: false,
            child: child,
          ),
          routes: [
            GoRoute(
              path: '/patient',
              builder: (context, state) => const PatientDashboardScreen(),
            ),
            GoRoute(
              path: '/my-dental-chart',
              builder: (context, state) => const DentalChartScreen(),
            ),
            GoRoute(
              path: '/my-appointments',
              builder: (context, state) => const AppointmentsScreen(),
            ),
            GoRoute(
              path: '/patient-profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),

        // Detail Routes
        GoRoute(
          path: '/patient/:id',
          builder: (context, state) => PatientDetailScreen(
            patientId: state.pathParameters['id']!,
          ),
        ),
        GoRoute(
          path: '/patient/:id/dental-chart',
          builder: (context, state) => DentalChartScreen(
            patientId: state.pathParameters['id'],
          ),
        ),
        GoRoute(
          path: '/add-patient',
          builder: (context, state) => const AddEditPatientScreen(),
        ),
        GoRoute(
          path: '/edit-patient/:id',
          builder: (context, state) => AddEditPatientScreen(
            patientId: state.pathParameters['id'],
          ),
        ),
        GoRoute(
          path: '/add-treatment/:patientId',
          builder: (context, state) => AddEditTreatmentScreen(
            patientId: state.pathParameters['patientId']!,
          ),
        ),
        GoRoute(
          path: '/add-appointment',
          builder: (context, state) => const AddEditAppointmentScreen(),
        ),
        GoRoute(
          path: '/treatments',
          builder: (context, state) => const TreatmentsListScreen(),
        ),
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationsScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    );
  }
}