import Route from '@ember/routing/route';
import { type Registry as Services, service } from '@ember/service';
import type { Product } from 'my-app/utils/routes/products';

export type Model = Product[];

export default class ProductsRoute extends Route {
  @service declare api: Services['api'];

  model(): Promise<Model> {
    return this.api.get<Product[]>('/products');
  }
}
