import { action } from '@ember/object';
import { type Registry as Services, service } from '@ember/service';
import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
import { UiForm, UiPage } from 'my-addon';
import type { Model } from 'my-app/routes/form';

import styles from './form.module.css';

interface FormSignature {
  Args: {
    controller: undefined;
    model: Model;
  };
}

export default class FormRoute extends Component<FormSignature> {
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

  @action async submitData(data: Record<string, unknown>): Promise<void> {
    await this.api.post('/contact-me', {
      data,
      type: 'contact-form',
    });
  }

  <template>
    {{pageTitle (t "routes.form.title")}}

    <UiPage @title={{t "routes.form.title"}}>
      <UiForm
        @data={{this.initialData}}
        @instructions={{t "routes.form.contact-me-form.instructions"}}
        @onSubmit={{this.submitData}}
        @title={{t "routes.form.contact-me-form.title"}}
        as |F|
      >
        <div class={{styles.field}}>
          <F.Input
            @isRequired={{true}}
            @key="name"
            @label={{t "routes.form.contact-me-form.fields.name.label"}}
            @placeholder={{t
              "routes.form.contact-me-form.fields.name.placeholder"
            }}
          />
        </div>

        <div class={{styles.field}}>
          <F.Input
            @isRequired={{true}}
            @key="email"
            @label={{t "routes.form.contact-me-form.fields.email.label"}}
            @placeholder={{t
              "routes.form.contact-me-form.fields.email.placeholder"
            }}
            @type="email"
          />
        </div>

        <div class={{styles.field}}>
          <F.Textarea
            @key="message"
            @label={{t "routes.form.contact-me-form.fields.message.label"}}
          />
        </div>

        <div class={{styles.field}}>
          <F.Checkbox
            @key="subscribe"
            @label={{t "routes.form.contact-me-form.fields.subscribe.label"}}
          />
        </div>

        <div class={{styles.field}}>
          <F.Number
            @key="donation"
            @label={{t "routes.form.contact-me-form.fields.donation.label"}}
            @minValue={{0}}
            @placeholder={{t
              "routes.form.contact-me-form.fields.donation.placeholder"
            }}
            @step={{10}}
          />
        </div>
      </UiForm>
    </UiPage>
  </template>
}
