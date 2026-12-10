import Route from '@ember/routing/route';

export type Model = {
  id: string;
};

type Params = {
  id: string;
};

export default class ProductsProductRoute extends Route {
  model(params: Params): Model {
    const { id } = params;

    return { id };
  }
}
