package com.voxo.hrms

import android.app.Application
import android.app.NotificationChannel
import android.app.NotificationManager
import android.os.Build
import androidx.hilt.work.HiltWorkerFactory
import androidx.work.Configuration
import dagger.hilt.android.HiltAndroidApp
import javax.inject.Inject

@HiltAndroidApp
class VoxoApplication : Application(), Configuration.Provider {
    
    @Inject
    lateinit var workerFactory: HiltWorkerFactory
    
    override val workManagerConfiguration: Configuration
        get() = Configuration.Builder()
            .setWorkerFactory(workerFactory)
            .build()
    
    override fun onCreate() {
        super.onCreate()
        createNotificationChannels()
    }
    
    private fun createNotificationChannels() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val notificationManager = getSystemService(NotificationManager::class.java)
            
            // HRMS Notifications Channel
            val hrmsChannel = NotificationChannel(
                "voxo_hrms_notifications",
                "Voxo HRMS Notifications",
                NotificationManager.IMPORTANCE_DEFAULT
            ).apply {
                description = "General HRMS notifications"
                enableVibration(true)
                setShowBadge(true)
            }
            
            // Attendance Reminders Channel
            val attendanceChannel = NotificationChannel(
                "attendance_reminders",
                "Attendance Reminders", 
                NotificationManager.IMPORTANCE_HIGH
            ).apply {
                description = "Attendance check-in/out reminders"
                enableVibration(true)
                setShowBadge(true)
            }
            
            // Leave Notifications Channel
            val leaveChannel = NotificationChannel(
                "leave_notifications",
                "Leave Notifications",
                NotificationManager.IMPORTANCE_DEFAULT
            ).apply {
                description = "Leave request updates"
                enableVibration(false)
                setShowBadge(true)
            }
            
            // Payroll Notifications Channel
            val payrollChannel = NotificationChannel(
                "payroll_notifications",
                "Payroll Notifications",
                NotificationManager.IMPORTANCE_LOW
            ).apply {
                description = "Payslip and salary notifications"
                enableVibration(false)
                setShowBadge(true)
            }
            
            notificationManager.createNotificationChannels(
                listOf(hrmsChannel, attendanceChannel, leaveChannel, payrollChannel)
            )
        }
    }
}
