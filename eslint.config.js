const tsParser = require('@typescript-eslint/parser');

module.exports = [
  {
    ignores: [
      '.next/**',
      'node_modules/**',
      '_legacy_modernize_reference/**',
      'docs/frontend-foundation/**'
    ],
  },
  {
    files: ['**/*.{js,jsx,ts,tsx}'],
    languageOptions: {
      parser: tsParser,
      parserOptions: {
        ecmaVersion: 'latest',
        sourceType: 'module',
        ecmaFeatures: {
          jsx: true,
        },
      },
    },
    rules: {
      'no-unused-vars': 'off',
      'no-undef': 'off',
    },
  },
];
