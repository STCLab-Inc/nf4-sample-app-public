package com.stclab.sample_android_single_activity.ui

import android.os.Bundle
import android.view.View
import androidx.fragment.app.Fragment
import androidx.viewbinding.ViewBinding
import com.stclab.sample_android_single_activity.navigation.NavigationManager
import com.stclab.sample_android_single_activity.utils.LoadingDialogManager
import javax.inject.Inject

abstract class BaseFragment<T : ViewBinding> : Fragment() {
    
    @Inject
    lateinit var navigationManager: NavigationManager
    
    @Inject
    lateinit var loadingDialogManager: LoadingDialogManager
    
    private var _binding: T? = null
    protected val binding get() = _binding!!
    
    protected abstract fun getViewBinding(): T
    protected abstract fun setupViews()
    protected abstract fun setupObservers()
    
    override fun onViewCreated(view: View, savedInstanceState: Bundle?) {
        super.onViewCreated(view, savedInstanceState)
        _binding = getViewBinding()
        setupViews()
        setupObservers()
        
        // Add fade-in animation to prevent FOUC
        view.alpha = 0f
        view.animate()
            .alpha(1f)
            .setDuration(300)
            .start()
    }
    
    override fun onDestroyView() {
        super.onDestroyView()
        _binding = null
    }
} 