import type { TOC } from '@ember/component/template-only';
import { t } from 'ember-intl';
import { pageTitle } from 'ember-page-title';
import type ProductsController from 'my-app/controllers/products';

interface ProductsSignature {
  Args: {
    controller: ProductsController;
    model: unknown;
  };
}

<template>
  {{pageTitle (t "routes.products.title")}}

  <div>
    <h1>
      {{t "routes.products.title"}}
    </h1>

    <div>
      {{outlet}}
    </div>
  </div>
</template> satisfies TOC<ProductsSignature>;
