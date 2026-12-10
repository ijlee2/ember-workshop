import { action } from '@ember/object';
import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
import { UiForm, UiPage } from 'my-addon';
import type { Model } from 'my-app/routes/form';

interface FormSignature {
  Args: {
    controller: undefined;
    model: Model;
  };
}

export default class FormRoute extends Component<FormSignature> {
  get initialData(): Record<string, unknown> {
    return {
      email: undefined,
      message: 'I 🧡 container queries!',
      name: undefined,
      subscribe: true,
    };
  }

  @action submitData(data: Record<string, unknown>): void {
    console.table(data);
  }

  <template>
    {{pageTitle (t "routes.form.title")}}

    <UiPage @title={{t "routes.form.title"}}>
      <UiForm
        @data={{this.initialData}}
        @instructions={{t "routes.form.contact-me-form.instructions"}}
        @onSubmit={{this.submitData}}
        @title={{t "routes.form.contact-me-form.title"}}
      />
    </UiPage>
  </template>
}
