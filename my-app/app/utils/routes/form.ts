import { action } from '@ember/object';
import type Owner from '@ember/owner';
import { setOwner } from '@ember/owner';
import { type Registry as Services, service } from '@ember/service';

export class ContactMe {
  @service declare api: Services['api'];

  get initialData(): Record<string, unknown> {
    return {
      donation: undefined,
      email: undefined,
      message: 'I 🧡 container queries!',
      name: undefined,
      subscribe: true,
    };
  }

  constructor(owner: Owner) {
    setOwner(this, owner);
  }

  @action async submitData(data: Record<string, unknown>): Promise<void> {
    await this.api.post('/contact-me', {
      data,
      type: 'contact-form',
    });
  }
}
