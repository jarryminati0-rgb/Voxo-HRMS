package com.voxo.hrms.navigation

import androidx.compose.foundation.layout.padding
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.*
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.navigation.NavDestination.Companion.hierarchy
import androidx.navigation.NavGraph.Companion.findStartDestination
import androidx.navigation.NavHostController
import androidx.navigation.compose.NavHost
import androidx.navigation.compose.composable
import androidx.navigation.compose.currentBackStackEntryAsState
import com.voxo.hrms.ui.screens.attendance.AttendanceScreen
import com.voxo.hrms.ui.screens.auth.LoginScreen
import com.voxo.hrms.ui.screens.home.HomeScreen
import com.voxo.hrms.ui.screens.leave.LeaveScreen
import com.voxo.hrms.ui.screens.payroll.PayrollScreen
import com.voxo.hrms.ui.screens.profile.ProfileScreen

sealed class Screen(val route: String, val title: String, val icon: ImageVector) {
    object Login : Screen("login", "Login", Icons.Default.Login)
    object Home : Screen("home", "Home", Icons.Default.Home)
    object Attendance : Screen("attendance", "Attendance", Icons.Default.AccessTime)
    object Leave : Screen("leave", "Leave", Icons.Default.EventBusy)
    object Payroll : Screen("payroll", "Payslip", Icons.Default.Payment)
    object Profile : Screen("profile", "Profile", Icons.Default.Person)
}

val bottomNavItems = listOf(
    Screen.Home,
    Screen.Attendance,
    Screen.Leave,
    Screen.Payroll,
    Screen.Profile
)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun VoxoNavigation(navController: NavHostController) {
    val navBackStackEntry by navController.currentBackStackEntryAsState()
    val currentDestination = navBackStackEntry?.destination
    val currentRoute = currentDestination?.route
    
    // Check if current route should show bottom navigation
    val showBottomBar = bottomNavItems.any { it.route == currentRoute }
    
    Scaffold(
        bottomBar = {
            if (showBottomBar) {
                NavigationBar {
                    bottomNavItems.forEach { screen ->
                        NavigationBarItem(
                            icon = { Icon(screen.icon, contentDescription = screen.title) },
                            label = { Text(screen.title) },
                            selected = currentDestination?.hierarchy?.any { it.route == screen.route } == true,
                            onClick = {
                                navController.navigate(screen.route) {
                                    // Pop up to the start destination and save state
                                    popUpTo(navController.graph.findStartDestination().id) {
                                        saveState = true
                                    }
                                    // Avoid multiple copies of the same destination
                                    launchSingleTop = true
                                    // Restore state when reselecting a previously selected item
                                    restoreState = true
                                }
                            }
                        )
                    }
                }
            }
        }
    ) { innerPadding ->
        NavHost(
            navController = navController,
            startDestination = Screen.Login.route,
            modifier = Modifier.padding(innerPadding)
        ) {
            composable(Screen.Login.route) {
                LoginScreen(
                    onLoginSuccess = {
                        navController.navigate(Screen.Home.route) {
                            // Clear the back stack so user can't go back to login
                            popUpTo(Screen.Login.route) { inclusive = true }
                        }
                    }
                )
            }
            
            composable(Screen.Home.route) {
                HomeScreen(
                    onNavigateToAttendance = {
                        navController.navigate(Screen.Attendance.route)
                    },
                    onNavigateToLeave = {
                        navController.navigate(Screen.Leave.route)
                    },
                    onNavigateToPayroll = {
                        navController.navigate(Screen.Payroll.route)
                    }
                )
            }
            
            composable(Screen.Attendance.route) {
                AttendanceScreen()
            }
            
            composable(Screen.Leave.route) {
                LeaveScreen()
            }
            
            composable(Screen.Payroll.route) {
                PayrollScreen()
            }
            
            composable(Screen.Profile.route) {
                ProfileScreen(
                    onLogout = {
                        navController.navigate(Screen.Login.route) {
                            // Clear entire back stack
                            popUpTo(0) { inclusive = true }
                        }
                    }
                )
            }
        }
    }
}
