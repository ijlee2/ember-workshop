import Component from '@glimmer/component';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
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
