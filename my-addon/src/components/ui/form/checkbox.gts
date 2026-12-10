import { on } from '@ember/modifier';
import { action, get } from '@ember/object';
import Component from '@glimmer/component';
import { local } from 'embroider-css-modules';

import { generateErrorMessage } from '../../../utils/components/ui/form.ts';
import styles from './checkbox.module.css';
import UiFormField from './field.gts';

interface UiFormCheckboxSignature {
  Args: {
    data: Record<string, unknown>;
    isDisabled?: boolean;
    isInline?: boolean;
    isReadOnly?: boolean;
    isRequired?: boolean;
    isWide?: boolean;
    key: string;
    label: string;
    onUpdate: ({ key, value }: { key: string; value: unknown }) => void;
  };
}

export default class UiFormCheckbox extends Component<UiFormCheckboxSignature> {
  get errorMessage(): string | undefined {
    const { isRequired } = this.args;

    return generateErrorMessage({
      isRequired,
      value: this.isChecked,
      valueType: 'boolean',
    });
  }

  get isChecked(): boolean {
    const { data, key } = this.args;

    return (get(data, key) as boolean) ?? false;
  }

  @action updateValue(): void {
    const { isDisabled, isReadOnly, key, onUpdate } = this.args;

    if (isDisabled || isReadOnly) {
      return;
    }

    const value = !this.isChecked;

    onUpdate({ key, value });
  }

  <template>
    <UiFormField
      @errorMessage={{this.errorMessage}}
      @isInline={{@isInline}}
      @isWide={{@isWide}}
    >
      <:label as |l|>
        <label data-test-label for={{l.inputId}}>
          {{@label}}

          {{#if @isRequired}}
            <span aria-hidden="true">
              *
            </span>
          {{/if}}
        </label>
      </:label>

      <:field as |f|>
        <input
          checked={{this.isChecked}}
          class={{local
            styles
            "checkbox"
            (if (or @isDisabled @isReadOnly) "is-disabled")
          }}
          data-test-field={{@label}}
          disabled={{@isDisabled}}
          id={{f.inputId}}
          readonly={{@isReadOnly}}
          required={{@isRequired}}
          type="checkbox"
          {{on "change" this.updateValue}}
        />
      </:field>
    </UiFormField>
  </template>
}
