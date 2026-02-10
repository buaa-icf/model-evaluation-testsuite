const fs = require('fs');
const path = require('path');

const modules = [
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
  const stringFile = path.join(__dirname, module, 'src/main/resources/base/element/string.json');
  const moduleName = module.replace('feature', '');

  console.log(`Processing ${module}...`);

  const abilityName = moduleName.charAt(0).toUpperCase() + moduleName.slice(1) + 'FeatureAbility';

  const newStrings = [
    { name: 'module_desc', value: moduleName + ' Feature Module' },
    { name: abilityName + '_desc', value: abilityName + ' Description' },
    { name: abilityName + '_label', value: moduleName }
  ];

  let data;
  try {
    data = JSON.parse(fs.readFileSync(stringFile, 'utf8'));
  } catch (e) {
    data = { string: [] };
  }

  if (!data.string) data.string = [];

  const existingNames = new Set(data.string.map(s => s.name));
  newStrings.forEach(ns => {
    if (!existingNames.has(ns.name)) {
      data.string.push(ns);
    }
  });

  fs.writeFileSync(stringFile, JSON.stringify(data, null, 2));
  console.log(`Updated ${module}`);
});

console.log('Done!');
