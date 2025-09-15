package com.stclab.sample_android_single_activity.ui.fragments

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.lifecycle.lifecycleScope
import com.stclab.sample_android_single_activity.R
import com.stclab.sample_android_single_activity.databinding.FragmentSectionControlSection2Binding
import com.stclab.sample_android_single_activity.ui.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch

@AndroidEntryPoint
class SectionControlSection2Fragment : BaseFragment<FragmentSectionControlSection2Binding>() {
    
    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View {
        return inflater.inflate(R.layout.fragment_section_control_section2, container, false)
    }
    
    override fun getViewBinding(): FragmentSectionControlSection2Binding {
        return FragmentSectionControlSection2Binding.bind(requireView())
    }
    
    override fun setupViews() {
        binding.btnToEnd.setOnClickListener {
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_sectionControlSection2Fragment_to_sectionControlEndFragment
                )
            }
        }
        
        binding.btnBackToMain.setOnClickListener {
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_sectionControlSection2Fragment_to_mainFragment
                )
            }
        }
    }
    
    override fun setupObservers() {
        // No observers needed for this fragment
    }
} 