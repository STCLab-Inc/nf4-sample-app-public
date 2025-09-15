package com.stclab.sample_android_single_activity.utils

import android.app.Activity
import android.content.Context
import android.view.LayoutInflater
import androidx.appcompat.app.AlertDialog
import com.google.android.material.dialog.MaterialAlertDialogBuilder
import com.stclab.sample_android_single_activity.R
import com.stclab.sample_android_single_activity.databinding.DialogLoadingBinding
import dagger.hilt.android.qualifiers.ApplicationContext
import javax.inject.Inject
import javax.inject.Singleton

@Singleton
class LoadingDialogManager @Inject constructor(
    @ApplicationContext private val applicationContext: Context
) {
    
    private var loadingDialog: AlertDialog? = null
    private var currentActivity: Activity? = null
    
    fun setCurrentActivity(activity: Activity) {
        currentActivity = activity
    }
    
    fun showLoading() {
        val activity = currentActivity ?: return
        
        if (loadingDialog?.isShowing == true) {
            return
        }
        
        val binding = DialogLoadingBinding.inflate(LayoutInflater.from(activity))
        
        loadingDialog = MaterialAlertDialogBuilder(activity)
            .setView(binding.root)
            .setCancelable(false)
            .create()
            
        loadingDialog?.window?.setBackgroundDrawableResource(android.R.color.transparent)
        loadingDialog?.show()
    }
    
    fun hideLoading() {
        loadingDialog?.dismiss()
        loadingDialog = null
    }
} 