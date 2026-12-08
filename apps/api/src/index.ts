import express from 'express';
import type { Book } from '@bookshop/shared';

const app = express();
app.use(express.json());

app.get('/books', async (_req, res) => {
  const books: Book[] = [];
  res.json(books);
});

app.post('/orders', async (_req, res) => {
  res.status(201).json({ status: 'placed' });
});

app.listen(4000);
