import {
  click,
  render,
  type TestContext as BaseTestContext,
  triggerEvent,
} from '@ember/test-helpers';
import { UiFormCheckbox } from 'my-addon';
import { UiForm } from 'my-addon/test-support';
import { setupRenderingTest } from 'my-app/tests/helpers';
import { module, test } from 'qunit';

interface TestContext extends BaseTestContext {
  parent: UiForm;
}

module('Integration | Component | ui/form/checkbox', function (hooks) {
  setupRenderingTest(hooks);

  hooks.beforeEach(function (this: TestContext) {
    this.parent = new UiForm();
  });

  test('it renders', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    assert.dom('[data-test-label]').hasText('Subscribe to The Ember Times?');

    assert
      .dom('[data-test-field]')
      .isChecked()
      .isEnabled()
      .doesNotHaveAttribute('readonly')
      .isNotRequired()
      .hasAttribute('type', 'checkbox')
      .hasTagName('input');

    assert.dom('[data-test-error-message]').doesNotExist();
  });

  test('We can pass @isDisabled to disable the checkbox', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @isDisabled={{true}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    assert
      .dom('[data-test-field]')
      .isDisabled()
      .hasStyle({ cursor: 'not-allowed' });
  });

  test('We can pass @isReadOnly to display the value', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @isReadOnly={{true}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    assert.dom('[data-test-field]').isChecked().hasAttribute('readonly');
  });

  test('We can pass @isRequired to require a value', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @isRequired={{true}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    assert.dom('[data-test-label]').hasText('Subscribe to The Ember Times? *');

    assert.dom('[data-test-field]').isRequired();
  });

  test('We can click on the checkbox to toggle the value', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @isRequired={{true}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    // Click the checkbox
    await click('[data-test-field]');

    assert.dom('[data-test-field]').isNotChecked();

    assert
      .dom('[data-test-error-message]')
      .hasText('Please select the checkbox.');

    assert.false(parent.data['subscribe']);

    // Click the checkbox again
    await click('[data-test-field]');

    assert.dom('[data-test-field]').isChecked();

    assert.dom('[data-test-error-message]').doesNotExist();

    assert.true(parent.data['subscribe']);
  });

  test('We can press the Space key to toggle the value', async function (this: TestContext, assert) {
    const { parent } = this;

    await render(
      <template>
        <UiFormCheckbox
          @data={{parent.data}}
          @isRequired={{true}}
          @key="subscribe"
          @label="Subscribe to The Ember Times?"
          @onUpdate={{parent.updateData}}
        />
      </template>,
    );

    // Press the Space key
    await triggerEvent('[data-test-field]', 'change');

    assert.dom('[data-test-field]').isNotChecked();

    assert
      .dom('[data-test-error-message]')
      .hasText('Please select the checkbox.');

    assert.false(parent.data['subscribe']);

    // Press the Space key again
    await triggerEvent('[data-test-field]', 'change');

    assert.dom('[data-test-field]').isChecked();

    assert.dom('[data-test-error-message]').doesNotExist();

    assert.true(parent.data['subscribe']);
  });
});
