package com.stclab.sample_android_single_activity.ui.fragments

import android.os.Bundle
import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import androidx.lifecycle.lifecycleScope
import com.stclab.sample_android_single_activity.R
import com.stclab.sample_android_single_activity.databinding.FragmentSectionControlEndBinding
import com.stclab.sample_android_single_activity.ui.BaseFragment
import dagger.hilt.android.AndroidEntryPoint
import kotlinx.coroutines.launch

@AndroidEntryPoint
class SectionControlEndFragment : BaseFragment<FragmentSectionControlEndBinding>() {
    
    override fun onCreateView(
        inflater: LayoutInflater,
        container: ViewGroup?,
        savedInstanceState: Bundle?
    ): View {
        return inflater.inflate(R.layout.fragment_section_control_end, container, false)
    }
    
    override fun getViewBinding(): FragmentSectionControlEndBinding {
        return FragmentSectionControlEndBinding.bind(requireView())
    }
    
    override fun setupViews() {
        binding.fabBackToMain.setOnClickListener {
            lifecycleScope.launch {
                navigationManager.navigateWithDelay(
                    R.id.action_sectionControlEndFragment_to_mainFragment
                )
            }
        }
    }
    
    override fun setupObservers() {
        // No observers needed for this fragment
    }
} 