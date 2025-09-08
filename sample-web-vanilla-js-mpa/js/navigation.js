/**
 * Navigation utilities
 */
import { NAVIGATION_DELAY } from '../config/env.js';

/**
 * Creates and shows a loading spinner
 */
const showLoadingSpinner = () => {
  // Create spinner element if it doesn't exist
  if (!document.getElementById('loading-spinner')) {
    const spinner = document.createElement('div');
    spinner.id = 'loading-spinner';
    spinner.innerHTML = `
      <div class="spinner-backdrop"></div>
      <div class="spinner-border text-primary" role="status">
        <span class="visually-hidden">Loading...</span>
      </div>
    `;

    // Add styles
    const style = document.createElement('style');
    style.textContent = `
      #loading-spinner {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        display: flex;
        justify-content: center;
        align-items: center;
        z-index: 9999;
      }
      .spinner-backdrop {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background-color: rgba(255, 255, 255, 0.7);
      }
      .spinner-border {
        width: 3rem;
        height: 3rem;
      }
    `;

    document.head.appendChild(style);
    document.body.appendChild(spinner);
  } else {
    document.getElementById('loading-spinner').style.display = 'flex';
  }
};

/**
 * Navigate to a new page with a delay
 * @param {string} url - The URL to navigate to
 * @param {number|null} customDelay - Optional custom delay (ms)
 */
export const navigateWithDelay = (url, customDelay = null) => {
  const delay = customDelay !== null ? customDelay : NAVIGATION_DELAY;

  console.log(`Navigating to ${url} with delay ${delay}ms`);

  // Show loading indicator
  showLoadingSpinner();

  setTimeout(() => {
    window.location.href = url;
  }, delay);
};

/**
 * Setup navigation button event listeners
 * @param {string} buttonId - The ID of the button element
 * @param {string} targetUrl - The URL to navigate to when clicked
 */
// export const setupNavButton = (buttonId, targetUrl) => {
//   const button = document.getElementById(buttonId);
//   if (button) {
//     console.log(`Setting up button ${buttonId} to navigate to ${targetUrl}`);
//     button.addEventListener('click', () => {
//       navigateWithDelay(targetUrl);
//     });
//   } else {
//     console.error(`Button with ID ${buttonId} not found`);
//   }
// }; 


export const setupNavButton = (buttonId, targetUrl) => {
  const button = document.getElementById(buttonId);
  if (button) {
    console.log(`Setting up button ${buttonId} to navigate to ${targetUrl}`);
    button.addEventListener('click', () => {
      if (buttonId === 'btn-basic-control-function') {
        if (typeof window.nfStart === 'function') {
          console.log(`Navigating to ${targetUrl} with NetFunnel`);
          nfStart({
            projectKey: 'service_1',
            segmentKey: 'segKey_8612'
          }, function (response) {
            if (response.status === 'Success') {
              navigateWithDelay(targetUrl);
            } else if (response.status === 'NetworkError') {
              console.log(`NetFunnel network error: ${response.message}`);
            } else if (response.status === 'Error') {
              console.log(`NetFunnel error: ${response.message}`);
            }
          });
        } else {
          console.log(`Navigating to ${targetUrl} without NetFunnel`);
          navigateWithDelay(targetUrl);
        }
      } else {
        navigateWithDelay(targetUrl);
      }
    });
  } else {
    console.error(`Button with ID ${buttonId} not found`);
  }
}; 