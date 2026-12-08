import { createRoot } from 'react-dom/client';
import { formatPrice } from '@bookshop/shared';

function App() {
  return <h1>Bookshop · from {formatPrice(499)}</h1>;
}

createRoot(document.getElementById('root')!).render(<App />);
