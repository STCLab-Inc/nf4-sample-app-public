package com.stclab.sample_android_single_activity.navigation

import androidx.navigation.NavController
import androidx.navigation.NavDirections
import com.stclab.sample_android_single_activity.utils.AppPreferences
import com.stclab.sample_android_single_activity.utils.LoadingDialogManager
import kotlinx.coroutines.delay
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class NavigationManager @Inject constructor(
    private val appPreferences: AppPreferences,
    private val loadingDialogManager: LoadingDialogManager
) {
    
    private var navController: NavController? = null
    
    fun setNavController(navController: NavController) {
        this.navController = navController
    }
    
    suspend fun navigateWithDelay(
        directions: NavDirections,
        customDelay: Long? = null
    ) {
        val delay = customDelay ?: appPreferences.getNavigationDelay()
        
        showLoadingIndicator()
        delay(delay)
        hideLoadingIndicator()
        
        navController?.navigate(directions)
    }
    
    suspend fun navigateWithDelay(
        resId: Int,
        customDelay: Long? = null
    ) {
        val delay = customDelay ?: appPreferences.getNavigationDelay()
        
        showLoadingIndicator()
        delay(delay)
        hideLoadingIndicator()
        
        navController?.navigate(resId)
    }
    
    fun navigateBack() {
        navController?.popBackStack()
    }
    
    private fun showLoadingIndicator() {
        loadingDialogManager.showLoading()
    }
    
    private fun hideLoadingIndicator() {
        loadingDialogManager.hideLoading()
    }
} 