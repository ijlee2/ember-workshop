import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
import { UiPage } from 'my-addon';

interface FormSignature {
  Args: {
    controller: unknown;
    model: unknown;
  };
}

// eslint-disable-next-line ember/no-empty-glimmer-component-classes
export default class FormRoute extends Component<FormSignature> {
  <template>
    {{pageTitle (t "routes.form.title")}}

    <UiPage @title={{t "routes.form.title"}}>
      {{outlet}}
    </UiPage>
  </template>
}
