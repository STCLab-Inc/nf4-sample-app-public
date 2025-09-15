package com.stclab.sample_android_single_activity.ui.fragments

import android.os.Bundle
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.lifecycle.lifecycleScope
import com.stclab.sample_android_single_activity.R
import com.stclab.sample_android_single_activity.databinding.FragmentBasicControlBinding
import com.stclab.sample_android_single_activity.ui.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch

@AndroidEntryPoint
class BasicControlFragment : BaseFragment<FragmentBasicControlBinding>() {
    
    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View {
        Log.d("MainActivity", "BasicControlFragment onCreateView")
        return inflater.inflate(R.layout.fragment_basic_control, container, false)
    }
    
    override fun getViewBinding(): FragmentBasicControlBinding {
        return FragmentBasicControlBinding.bind(requireView())
    }
    
    override fun setupViews() {
        Log.d("MainActivity", "BasicControlFragment setupViews")

        binding.fabBackToMain.setOnClickListener {
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_basicControlFragment_to_mainFragment
                )
            }
        }
    }
    
    override fun setupObservers() {
        // No observers needed for this fragment
    }
} 