import baseConfiguration from '@ijlee2-frontend-configs/eslint-ember/v2-app';
import { defineConfig } from 'eslint/config';

export default defineConfig([
  ...baseConfiguration,
  {
    files: ['**/*.{gjs,gts}'],
    rules: {
      'ember/no-legacy-helper-imports': 'error',
    },
  },
  {
    files: ['**/*.{gts,ts}'],
    rules: {
      '@typescript-eslint/no-explicit-any': 'off',
      '@typescript-eslint/no-unsafe-argument': 'off',
      '@typescript-eslint/no-unsafe-assignment': 'off',
      '@typescript-eslint/no-unsafe-member-access': 'off',
      '@typescript-eslint/no-unsafe-return': 'off',
    },
  },
]);
