package com.stclab.sample_android_single_activity.ui.fragments

import android.os.Bundle
import android.util.Log
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.lifecycle.lifecycleScope
import com.stclab.sample_android_single_activity.R
import com.stclab.sample_android_single_activity.databinding.FragmentMainBinding
import com.stclab.sample_android_single_activity.ui.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch

@AndroidEntryPoint
class MainFragment : BaseFragment<FragmentMainBinding>() {
    
    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View {
        return inflater.inflate(R.layout.fragment_main, container, false)
    }
    
    override fun getViewBinding(): FragmentMainBinding {
        return FragmentMainBinding.bind(requireView())
    }
    
    override fun setupViews() {
        binding.cardBasicControlFunction.setOnClickListener {
            Log.d("MainActivity", "Basic Control Function button clicked")
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_mainFragment_to_basicControlFragment
                )
            }
        }
        
        binding.cardSectionControlFunction.setOnClickListener {
            Log.d("MainActivity", "Section Control Function button clicked")
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_mainFragment_to_sectionControlSection1Fragment
                )
            }
        }
        
    }

    override fun setupObservers() {
        // No observers needed for this fragment
    }
} 