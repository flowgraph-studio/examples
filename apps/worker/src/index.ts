import type { OrderStatus } from '@bookshop/shared';

export async function handleOrder(orderId: string, status: OrderStatus) {
  // Send the order email and update stock.
  console.log(`order ${orderId} is ${status}`);
}
