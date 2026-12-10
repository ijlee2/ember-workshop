import { action } from '@ember/object';
import Route from '@ember/routing/route';
import { type Registry as Services, service } from '@ember/service';
import type { Product } from 'my-app/utils/routes/products';

export type Model = Product;

type Params = {
  id: string;
};

export default class ProductsProductRoute extends Route {
  @service declare api: Services['api'];
  @service declare router: Services['router'];

  model(params: Params): Promise<Model> {
    const { id } = params;

    return this.api.get<Product>(`/products/${id}`);
  }

  @action error(/* error, transition */): void {
    this.router.replaceWith('products');
  }
}
