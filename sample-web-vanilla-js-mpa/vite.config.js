import { defineConfig } from 'vite';
import { resolve } from 'path';

// Define page entries
const pages = {
  main: resolve(__dirname, 'index.html'),
  'basic-control-function': resolve(__dirname, 'pages/basic-control-function/index.html'),
  'sectional-control-function-section1': resolve(__dirname, 'pages/sectional-control-function/section1/index.html'),
  'sectional-control-function-section2': resolve(__dirname, 'pages/sectional-control-function/section2/index.html'),
  'sectional-control-function-end': resolve(__dirname, 'pages/sectional-control-function/end/index.html'),
  'basic-control-dynamic': resolve(__dirname, 'pages/basic-control-dynamic/index.html'),
};

// https://vitejs.dev/config/
export default defineConfig({
  define: {
    'process.env': {
      NAVIGATION_DELAY: JSON.stringify(process.env.NAVIGATION_DELAY || '1000'),
      NODE_ENV: JSON.stringify(process.env.NODE_ENV || 'development')
    }
  },
  build: {
    rollupOptions: {
      input: pages,
    },
    cssCodeSplit: false, // Create a single CSS file for all pages
    cssMinify: true,
    target: 'esnext', // Ensure modern JS features are supported
    minify: 'esbuild',
  },
  server: {
    open: true,
    host: true, // Allow external connections
    port: 5173,
    allowedHosts: ['example.com', 'localhost', '.localhost'],
  },
  resolve: {
    alias: {
      '/node_modules': resolve(__dirname, 'node_modules'),
    }
  },
  css: {
    devSourcemap: true,
  },
  // Ensure compatibility with different environments
  optimizeDeps: {
    include: ['bootstrap'],
  },
}); 