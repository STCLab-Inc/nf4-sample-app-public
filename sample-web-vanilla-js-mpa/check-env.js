#!/usr/bin/env node

/**
 * Environment Check Script
 * Helps diagnose cross-environment compatibility issues
 */

import { existsSync, readFileSync } from 'fs';
import { resolve } from 'path';

console.log('🔍 Environment Check for Sample Web Vanilla JS MPA');
console.log('='.repeat(50));

// Check Node.js version
const nodeVersion = process.version;
const majorVersion = parseInt(nodeVersion.slice(1).split('.')[0]);
console.log(`📦 Node.js version: ${nodeVersion}`);

if (majorVersion < 18) {
  console.error('❌ Node.js version is too old. Please upgrade to >= 18.19.0');
  console.log('   Visit https://nodejs.org/ to download the latest LTS version');
} else {
  console.log('✅ Node.js version is compatible');
}

// Check if ES modules are supported
try {
  console.log('🧪 Testing ES module support...');
  // This should work in Node.js >= 14 with "type": "module"
  eval('import.meta.url');
  console.log('✅ ES modules are supported');
} catch (error) {
  console.error('❌ ES modules may not be fully supported');
  console.log('   Make sure package.json has "type": "module"');
}

// Check for required files
const requiredFiles = [
  'package.json',
  'index.html',
  'vite.config.js',
  'js/main.js',
  'js/navigation.js',
  'config/env.js'
];

console.log('📁 Checking required files...');
let allFilesExist = true;

for (const file of requiredFiles) {
  const filePath = resolve(file);
  if (existsSync(filePath)) {
    console.log(`✅ ${file}`);
  } else {
    console.error(`❌ ${file} - MISSING`);
    allFilesExist = false;
  }
}

if (allFilesExist) {
  console.log('✅ All required files are present');
} else {
  console.error('❌ Some required files are missing');
}

// Check package.json configuration
try {
  const pkgContent = readFileSync('./package.json', 'utf8');
  const pkg = JSON.parse(pkgContent);
  
  console.log('📋 Package.json configuration:');
  console.log(`   Type: ${pkg.type || 'commonjs'}`);
  console.log(`   Name: ${pkg.name}`);
  console.log(`   Version: ${pkg.version}`);
  
  if (pkg.type === 'module') {
    console.log('✅ Package type is set to "module"');
  } else {
    console.warn('⚠️  Package type is not set to "module"');
  }
  
  if (pkg.engines && pkg.engines.node) {
    console.log(`   Node.js requirement: ${pkg.engines.node}`);
  }
  
} catch (error) {
  console.error('❌ Could not read package.json:', error.message);
}

console.log('\n🏁 Environment check complete!');
console.log('\nIf you encounter issues:');
console.log('1. Ensure Node.js >= 18.19.0');
console.log('2. Run: yarn cache clean && rm -rf node_modules yarn.lock && yarn install');
console.log('3. Check the README.md for more troubleshooting steps'); 