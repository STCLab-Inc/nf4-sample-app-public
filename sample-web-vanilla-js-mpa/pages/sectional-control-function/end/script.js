/**
 * JavaScript for sectional-control-function end page
 */
import 'bootstrap/dist/css/bootstrap.min.css';
import 'bootstrap/dist/js/bootstrap.bundle.min.js';
import { setupNavButton } from '../../../js/navigation.js';

document.addEventListener('DOMContentLoaded', () => {
  console.log('Sectional control function end page loaded');
  
  // Setup back button
  setupNavButton('btn-back-to-main', '../../../index.html');
}); 