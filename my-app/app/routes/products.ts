import Route from '@ember/routing/route';
import { type Registry as Services, service } from '@ember/service';
import type { Product } from 'my-app/utils/routes/products';

export type Model = Product[];

type Params = {
  name: null | string;
};

export default class ProductsRoute extends Route {
  queryParams = {
    name: {
      refreshModel: true,
    },
  };

  @service declare api: Services['api'];

  model(params: Params): Promise<Model> {
    const { name } = params;

    if (name) {
      return this.api.get<Product[]>(`/products?name=${name}`);
    }

    return this.api.get<Product[]>('/products');
  }
}
