const fs = require('fs');
const path = require('path');

const modules = [
  'educationfeature',
  'multishoppingfeature',
  'foodfeature',
  'mydemofeature',
  'harmonymusicfeature',
  'newssolutionfeature',
  'picturefeature',
  'insurancedemofeature',
  'sportshealthfeature',
  'integratofficefeature',
  'touristparkfeature',
  'lifefeature',
  'travelsolutionfeature'
];

modules.forEach(module => {
  const moduleFile = path.join(__dirname, module, 'src/main/module.json5');

  console.log(`Processing ${module}...`);

  if (!fs.existsSync(moduleFile)) {
    console.log(`  Skipping - module.json5 not found`);
    return;
  }

  let content;
  try {
    content = fs.readFileSync(moduleFile, 'utf8');
  } catch (e) {
    console.error(`  Error reading file:`, e.message);
    return;
  }

  let fixed = false;

  // 修复 "exported": true -> "exported": true
  if (content.includes('"exported": true')) {
    content = content.replace(/"exported": true/g, '"exported": true');
    fixed = true;
  }

  if (fixed) {
    fs.writeFileSync(moduleFile, content, 'utf8');
    console.log(`  Fixed ${module}`);
  } else {
    console.log(`  No changes needed for ${module}`);
  }
});

console.log('Done!');
