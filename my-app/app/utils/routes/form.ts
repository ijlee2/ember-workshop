import type Owner from '@ember/owner';
import { setOwner } from '@ember/owner';

export class ContactMe {
  constructor(owner: Owner) {
    setOwner(this, owner);
  }
}
