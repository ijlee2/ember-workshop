import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';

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

    <div>
      <h1>
        {{t "routes.form.title"}}
      </h1>

      <div>
        {{outlet}}
      </div>
    </div>
  </template>
}
