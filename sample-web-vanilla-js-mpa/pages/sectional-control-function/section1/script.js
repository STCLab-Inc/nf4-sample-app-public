/**
 * JavaScript for sectional-control-function section 1 page
 */
import { setupNavButton } from '../../../js/navigation.js';

document.addEventListener('DOMContentLoaded', () => {
  console.log('Sectional control function section 1 page loaded');
  
  // Setup navigation buttons
  setupNavButton('btn-to-section2', '../section2/index.html');
  setupNavButton('btn-back-to-main', '../../../index.html');
}); 