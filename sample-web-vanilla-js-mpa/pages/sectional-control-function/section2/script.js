/**
 * JavaScript for sectional-control-function section 2 page
 */
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import { setupNavButton } from '../../../js/navigation.js';

document.addEventListener('DOMContentLoaded', () => {
  console.log('Sectional control function section 2 page loaded');
  
  // Setup navigation buttons
  setupNavButton('btn-to-end', '../end/index.html');
  setupNavButton('btn-back-to-main', '../../../index.html');
}); 