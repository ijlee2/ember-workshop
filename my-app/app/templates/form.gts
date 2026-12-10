import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
import { UiPage } from 'my-addon';
import type { Model } from 'my-app/routes/form';

interface FormSignature {
  Args: {
    controller: undefined;
    model: Model;
  };
}

export default class FormRoute extends Component<FormSignature> {
  <template>
    {{pageTitle (t "routes.form.title")}}

    <UiPage @title={{t "routes.form.title"}}>
      {{outlet}}
    </UiPage>
  </template>
}
