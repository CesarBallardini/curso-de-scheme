// Lets plain tsc accept `.vue` imports; vue-tsc checks the components themselves.
declare module "*.vue" {
  import type { DefineComponent } from "vue";
  const component: DefineComponent;
  export default component;
}
