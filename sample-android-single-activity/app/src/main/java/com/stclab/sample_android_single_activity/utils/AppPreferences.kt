package com.stclab.sample_android_single_activity.utils

import android.content.Context
import android.content.SharedPreferences
import dagger.hilt.android.qualifiers.ApplicationContext
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class AppPreferences @Inject constructor(
    @ApplicationContext context: Context
) {
    
    private val sharedPreferences: SharedPreferences = 
        context.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE)
    
    companion object {
        private const val PREF_NAME = "sample_app_preferences"
        private const val KEY_NAVIGATION_DELAY = "navigation_delay"
        private const val DEFAULT_NAVIGATION_DELAY = 1000L
    }
    
    fun getNavigationDelay(): Long {
        return sharedPreferences.getLong(KEY_NAVIGATION_DELAY, DEFAULT_NAVIGATION_DELAY)
    }
    
    fun setNavigationDelay(delay: Long) {
        sharedPreferences.edit()
            .putLong(KEY_NAVIGATION_DELAY, delay)
            .apply()
    }
} 