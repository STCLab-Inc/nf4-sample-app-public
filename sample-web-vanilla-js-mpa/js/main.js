/**
 * Main JavaScript file for the home page
 */
import { setupNavButton } from './navigation.js';

// DOM Content Loaded Event
document.addEventListener('DOMContentLoaded', () => {
  console.log('Main page loaded');
  
  // Setup navigation buttons
  setupNavButton('btn-basic-control-function', './pages/basic-control-function/index.html');
  setupNavButton('btn-sectional-control-function', './pages/sectional-control-function/section1/index.html');
  setupNavButton('btn-basic-control-dynamic', './pages/basic-control-dynamic/index.html');
}); 