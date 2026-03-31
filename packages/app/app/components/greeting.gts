import Component from '@glimmer/component';
import { TrackedArray } from 'tracked-built-ins';

/**
 * Component that uses tracked-built-ins — a third-party package
 * outside the built-in noExternal patterns that imports @glimmer/tracking.
 *
 * The SSG child build bundles @glimmer/* and @ember/* via built-in patterns,
 * but leaves tracked-built-ins external. At runtime, Node loads
 * tracked-built-ins which imports @glimmer/tracking. Under pnpm's strict
 * hoisting, @glimmer/tracking can't be resolved from tracked-built-ins'
 * location in the pnpm store.
 */
export default class Greeting extends Component<{ Args: { name: string } }> {
  items = new TrackedArray(['Hello', this.args.name]);

  get message() {
    return this.items.join(', ');
  }

  <template>
    <p>{{this.message}}</p>
  </template>
}
