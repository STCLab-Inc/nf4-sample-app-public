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

// NetFUNNEL configuration
const NETFUNNEL_CONFIG = {
  projectKey: 'service_1',
  segmentKey: 'test_liam_01'
};

// Handle NetFUNNEL response for any business logic
function handleNetFunnelResponse(response, businessLogic, retryCount = 0) {
  const MAX_RETRIES = 1; // Only retry once
  
  // Log detailed response information for examination
  console.log('NetFUNNEL Response Details:', {
    status: response.status,
    // statusCode: response.statusCode,
    // message: response.message,
    // retryCount: retryCount,
    // timestamp: new Date().toISOString(),
    fullResponse: response
  });
  
  switch (response.status) {
    case 'Success':
      // Entry or bypass received - execute the original service logic
      // This is the normal flow: user passed the queue and can proceed
      console.log('NetFUNNEL: Entry granted');
      // businessLogic(); // Execute the passed business logic
      break;
      
    case 'Error':
      // System error occurred - log for examination only
      // NetFUNNEL server error (500) - do not proceed to business logic
      console.log(`NetFUNNEL system error: ${response.message}`);
      console.log('NetFUNNEL: System error - not proceeding to business logic');
      break;
      
    case 'NetworkError':
      // Network error occurred - log for examination only
      // Temporary network issues (1001, 1002) - do not proceed to business logic
      console.log(`NetFUNNEL network error: ${response.message}`);
      console.log('NetFUNNEL: Network error - not proceeding to business logic');
      break;
      
    case 'Block':
      // Entry state is blocked - notify user
      // Segment is in block state (301) - inform user, don't proceed
      console.log('NetFUNNEL: Entry blocked');
      alert("This page is currently blocked for entry.");
      break;
      
    case 'IpBlock':
      // Blocked due to repeated requests - notify user
      // IP blocked by BotManager or blacklist (302) - inform user, don't proceed
      console.log('NetFUNNEL: IP blocked');
      alert("You have been blocked due to repeated requests.");
      break;
      
    case 'Close':
      // User clicked close/cancel in waiting room
      // User manually canceled waiting (499) - inform user, don't proceed
      console.log('NetFUNNEL: Waiting canceled by user');
      alert("Waiting has been canceled.");
      break;
      
    // Additional status codes for comprehensive logging
    case 'Bypass':
      // Subscription/license expired, project/segment deactivated, data-nf-error-bypass=true
      console.log('NetFUNNEL: Bypass entry (300) - Subscription/license expired or segment deactivated');
      businessLogic(); // Execute business logic as this is a valid entry
      break;
      
    case 'Express':
      // Express entry succeeded
      console.log('NetFUNNEL: Express entry succeeded (303)');
      businessLogic(); // Execute business logic
      break;
      
    case 'ClosedBlockingRoom':
      // Closed the blocking room (498)
      console.log('NetFUNNEL: Closed blocking room (498)');
      alert("Blocking room has been closed.");
      break;
      
    case 'ClosedMacroBlockingRoom':
      // Closed the macro blocking room (497)
      console.log('NetFUNNEL: Closed macro blocking room (497)');
      alert("Macro blocking room has been closed.");
      break;
      
    case 'ClosedPreWaitingRoom':
      // Closed the pre-waiting room (496)
      console.log('NetFUNNEL: Closed pre-waiting room (496)');
      alert("Pre-waiting room has been closed.");
      break;
      
    case 'ClosedPostWaitingRoom':
      // Closed the post-waiting room (495)
      console.log('NetFUNNEL: Closed post-waiting room (495)');
      alert("Post-waiting room has been closed.");
      break;
      
    default:
      // Unknown status - log for examination
      console.warn('NetFUNNEL: Unknown status received:', response.status, response);
      businessLogic(); // Proceed with business logic for unknown cases
      break;
  }
}

// Updated wrapWithNfStart with complete callback handling
function wrapWithNfStart(businessLogic, retryCount = 0) {
  if (typeof window.nfStart === 'function') {
    console.log(`Executing with NetFunnel`);
    nfStart(NETFUNNEL_CONFIG, (response) => {
      handleNetFunnelResponse(response, businessLogic, retryCount);
    });
  } else {
    console.log(`Executing without NetFunnel`);
    businessLogic();
  }
}

// Clean, modular setupNavButton
export const setupNavButton = (buttonId, targetUrl) => {
  const button = document.getElementById(buttonId);
  if (button) {
    console.log(`Setting up button ${buttonId} to navigate to ${targetUrl}`);
    button.addEventListener('click', () => {
      if (buttonId === 'btn-basic-control-function') {
        // This function handles all buttons, but only wrap this specific one
        wrapWithNfStart(() => navigateWithDelay(targetUrl));
      } else {
        navigateWithDelay(targetUrl); // No protection needed
      }
    });
  } else {
    console.error(`Button with ID ${buttonId} not found`);
  }
}; 