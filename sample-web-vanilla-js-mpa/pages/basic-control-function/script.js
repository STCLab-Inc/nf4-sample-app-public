/**
 * JavaScript for basic-control-function end page
 */
import { setupNavButton } from '../../js/navigation.js';

document.addEventListener('DOMContentLoaded', () => {
  console.log('Basic control function end page loaded');
  
  // Setup back button
  setupNavButton('btn-back-to-main', '../../index.html');
}); 