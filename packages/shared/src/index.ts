export interface Book {
  id: string;
  title: string;
  author: string;
  priceCents: number;
  stock: number;
}

export type OrderStatus = 'placed' | 'paid' | 'shipped' | 'cancelled';

export const formatPrice = (cents: number) => `£${(cents / 100).toFixed(2)}`;
