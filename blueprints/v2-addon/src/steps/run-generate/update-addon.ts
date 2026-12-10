import type { Options } from '../../types/run-generate.js';
import { createEntity, updateBarrelFile } from './update-addon/index.js';

export function updateAddon(options: Options): void {
  createEntity(options);
  updateBarrelFile(options);
}
