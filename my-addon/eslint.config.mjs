import baseConfiguration from '@ijlee2-frontend-configs/eslint-ember/v2-addon';
import { defineConfig } from 'eslint/config';

export default defineConfig([
  ...baseConfiguration,
  {
    files: ['**/*.{gjs,gts}'],
    rules: {
      'ember/no-legacy-helper-imports': 'error',
    },
  },
]);
