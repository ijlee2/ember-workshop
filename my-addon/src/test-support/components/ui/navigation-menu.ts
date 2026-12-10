import styles from '../../../components/ui/navigation-menu.module.css';

type LocalClass = keyof typeof styles;

export function getClassForUiNavigationMenu(localClass: LocalClass): string {
  return styles[localClass];
}
