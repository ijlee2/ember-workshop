import { or } from '@ember/helper';
import { action, get } from '@ember/object';
import Component from '@glimmer/component';
import { local } from 'embroider-css-modules';

import UiFormField from './field.gts';
import styles from './input.module.css';

type SupportedType =
  'date' | 'email' | 'number' | 'password' | 'search' | 'text';

interface UiFormInputSignature {
  Args: {
    data: Record<string, unknown>;
    isDisabled?: boolean;
    isReadOnly?: boolean;
    isRequired?: boolean;
    isWide?: boolean;
    key: string;
    label: string;
    maxValue?: number;
    minValue?: number;
    onUpdate: ({ key, value }: { key: string; value: unknown }) => void;
    placeholder?: string;
    step?: 'any' | number;
    type?: SupportedType;
  };
}

export default class UiFormInput extends Component<UiFormInputSignature> {
  get errorMessage(): string | undefined {
    const { isRequired } = this.args;

    if (!isRequired) {
      return undefined;
    }

    if (!this.value) {
      return 'Please provide a value.';
    }

    return undefined;
  }

  get type(): SupportedType {
    const { type } = this.args;

    return type ?? 'text';
  }

  get value(): string {
    const { data, key } = this.args;

    return ((get(data, key) as string) ?? '').toString();
  }

  @action updateValue(event: Event): void {
    const { key, onUpdate, type } = this.args;
    const { value } = event.target as HTMLInputElement;

    if (type === 'number') {
      const valueAsNumber = Number.parseFloat(value);

      if (Number.isNaN(valueAsNumber)) {
        onUpdate({ key, value: undefined });
        return;
      }

      onUpdate({ key, value: valueAsNumber });
      return;
    }

    onUpdate({ key, value });
  }

  <template>
    <UiFormField @errorMessage={{this.errorMessage}} @isWide={{@isWide}}>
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
          class={{local
            styles
            "input"
            (if (or @isDisabled @isReadOnly) "is-disabled")
          }}
          data-test-field={{@label}}
          disabled={{@isDisabled}}
          id={{f.inputId}}
          max={{@maxValue}}
          min={{@minValue}}
          placeholder={{@placeholder}}
          readonly={{@isReadOnly}}
          required={{@isRequired}}
          step={{if @step @step "any"}}
          type={{this.type}}
          value={{this.value}}
          {{on "input" this.updateValue}}
        />
      </:field>
    </UiFormField>
  </template>
}
