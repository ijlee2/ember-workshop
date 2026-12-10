import type { TOC } from '@ember/component/template-only';
import { LinkTo } from '@ember/routing';

import styles from './navigation-menu.module.css';

type MenuItem = {
  label: string;
  route: string;
};

interface UiNavigationMenuSignature {
  Args: {
    menuItems: MenuItem[];
    name?: string;
  };
}

const UiNavigationMenu: TOC<UiNavigationMenuSignature> = <template>
  <nav aria-label={{@name}} data-test-nav={{@name}}>
    <ul class={{styles.list}}>
      {{#each @menuItems as |menuItem|}}
        <li>
          <LinkTo
            @route={{menuItem.route}}
            class={{styles.link}}
            data-test-link={{menuItem.label}}
          >
            {{menuItem.label}}
          </LinkTo>
        </li>
      {{/each}}
    </ul>
  </nav>
</template>;

export default UiNavigationMenu;
