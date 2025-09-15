/**
 * Environment configuration
 * Simple and robust configuration that works across different environments
 */

// Default configuration values
let NAVIGATION_DELAY = 1000;

// Try to load environment variables if available
try {
  // Check if we're in a Node.js environment with process.env available
  if (typeof process !== 'undefined' && process.env && process.env.NAVIGATION_DELAY) {
    const envDelay = parseInt(process.env.NAVIGATION_DELAY, 10);
    if (!isNaN(envDelay) && envDelay > 0) {
      NAVIGATION_DELAY = envDelay;
    }
  }
} catch (error) {
  // Silently fall back to default if there are any issues
  console.warn('Using default navigation delay:', NAVIGATION_DELAY);
}

export { NAVIGATION_DELAY };

// Other environment variables can be added here 