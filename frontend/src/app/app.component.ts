/*import { Component } from '@angular/core';
import { ProductListComponent } from './product-list/product-list.component';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [ProductListComponent],
  template: `<app-product-list></app-product-list>`
})
export class AppComponent {
  title = 'product-frontend';
}*/

import { Component } from '@angular/core';
import { UserListComponent } from './product-list/user-list.component';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [UserListComponent],
  template: `<app-user-list></app-user-list>`
})
export class AppComponent {
  title = 'user-frontend';
}