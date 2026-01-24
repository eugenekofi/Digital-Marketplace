import React, { useState } from "react";

// ---------------- IMAGES ----------------
import perfumeImg from "./images/perfume.jpg";
import shampooImg from "./images/shampoo.jpg";
import lipstickImg from "./images/lipstick.jpg";
import cupsImg from "./images/cups.jpg";
import burgerImg from "./images/burger.jpg";

// ---------------- PRODUCTS ----------------
const products = [
  {
    id: 1,
    name: "Perfume",
    price: 120,
    description: "A long-lasting, signature fragrance that exudes elegance and charm.",
    image: perfumeImg,
  },
  {
    id: 2,
    name: "Shampoo Gel",
    price: 10,
    description: "Cleanses and nourishes your hair, leaving it smooth and refreshed.",
    image: shampooImg,
  },
  {
    id: 3,
    name: "Lipstick",
    price: 15,
    description: "Richly pigmented lipstick that provides vibrant color and a smooth finish.",
    image: lipstickImg,
  },
  {
    id: 4,
    name: "Disposable Cups",
    price: 10.99,
    description: "Eco-friendly, sturdy cups perfect for parties, events, or everyday use.",
    image: cupsImg,
  },
  {
    id: 5,
    name: "Burger",
    price: 4.99,
    description: "Juicy, freshly prepared burger with your choice of toppings and sauces.",
    image: burgerImg,
  },
];

// ---------------- APP ----------------
export default function App() {
  const [user, setUser] = useState(null);
  const [isSignup, setIsSignup] = useState(false);
  const [cart, setCart] = useState([]);
  const [form, setForm] = useState({ email: "", password: "" });

  const handleAuth = () => {
    setUser({ email: form.email });
    setForm({ email: "", password: "" });
  };

  const logout = () => {
    setUser(null);
    setCart([]);
  };

  const addToCart = (product) => {
    setCart((prev) => {
      const existing = prev.find((item) => item.id === product.id);
      if (existing) return prev.map((item) => item.id === product.id ? { ...item, qty: item.qty + 1 } : item);
      return [...prev, { ...product, qty: 1 }];
    });
  };

  const removeFromCart = (id) => setCart(prev => prev.filter(item => item.id !== id));
  const total = cart.reduce((sum, item) => sum + item.price * item.qty, 0);

  // ---------------- AUTH SCREEN ----------------
  if (!user) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gray-100">
        <div className="bg-white p-8 rounded-2xl shadow w-full max-w-md">
          <h1 className="text-2xl font-bold mb-4 text-center">{isSignup ? "Create Account" : "Login"}</h1>
          <input
            type="email"
            placeholder="Email"
            value={form.email}
            onChange={(e) => setForm({ ...form, email: e.target.value })}
            className="w-full mb-3 p-2 border rounded"
          />
          <input
            type="password"
            placeholder="Password"
            value={form.password}
            onChange={(e) => setForm({ ...form, password: e.target.value })}
            className="w-full mb-4 p-2 border rounded"
          />
          <button
            onClick={handleAuth}
            className="w-full bg-black text-white py-2 rounded-xl"
          >
            {isSignup ? "Sign Up" : "Login"}
          </button>
          <p className="text-sm text-center mt-4">
            {isSignup ? "Already have an account?" : "No account yet?"}{" "}
            <button
              onClick={() => setIsSignup(!isSignup)}
              className="text-blue-600"
            >
              {isSignup ? "Login" : "Sign up"}
            </button>
          </p>
        </div>
      </div>
    );
  }

  // ---------------- MAIN APP ----------------
  return (
    <div className="min-h-screen w-full relative bg-white flex flex-col items-center">
      {/* Content */}
      <div className="relative z-10 w-full max-w-7xl px-6 flex flex-col items-center">
        {/* Logout in top left */}
        <div className="fixed left-0 top-0 p-6 text-black z-50">
          <div className="text-sm">
            <span className="mr-4">👤 {user.email}</span>
            <button onClick={logout} className="text-red-600">Logout</button>
          </div>
        </div>

        {/* Right Sidebar */}
        <div className="fixed right-0 top-0 h-full flex flex-col justify-start items-end p-6 text-black z-50">
          <div className="flex flex-col items-end gap-2">
            {/* Cart */}
            <div className="bg-white rounded-2xl shadow p-4 w-80 text-black">
              <h2 className="text-lg font-bold mb-2">Cart ({cart.length})</h2>
              {cart.length === 0 && <p className="text-gray-500 text-sm">Empty</p>}
              {cart.slice(0, 3).map(item => (
                <div key={item.id} className="flex justify-between items-center mb-2 text-sm">
                  <span>{item.name} × {item.qty}</span>
                  <button
                    onClick={() => removeFromCart(item.id)}
                    className="text-red-500 text-xs"
                  >
                    Remove
                  </button>
                </div>
              ))}
              {cart.length > 3 && <p className="text-xs text-gray-500">+{cart.length - 3} more items</p>}
              <div className="border-t pt-2 mt-2 flex justify-between font-bold text-sm">
                <span>Total: ${total.toFixed(2)}</span>
              </div>
            </div>
            {/* Checkout below cart */}
            <button
              className="w-80 bg-green-600 text-white py-2 rounded-xl text-sm"
              disabled={cart.length === 0}
            >
              Checkout
            </button>
          </div>
        </div>

        {/* Hero Section */}
        <div className="text-center my-8 w-full">
          <h1 className="text-5xl font-bold">Welcome to Mini E-Commerce</h1>
          <p className="mt-4 text-lg">Find the best products at amazing prices!</p>
        </div>

        {/* Products */}
        <div className="w-full h-screen flex justify-center items-center">
          <div className="flex flex-col items-center justify-center gap-8">
            {/* First row - 3 products */}
            <div className="flex justify-center items-center gap-8">
              {products.slice(0, 3).map(product => (
                <div
                  key={product.id}
                  className="bg-white rounded-2xl shadow p-4 flex flex-col items-center justify-center w-64"
                >
                  <div className="w-40 h-40 flex items-center justify-center bg-gray-100 rounded-xl overflow-hidden mb-4">
                    <img
                      src={product.image}
                      alt={product.name}
                      className="max-w-full max-h-full object-cover"
                    />
                  </div>
                  <h2 className="text-xl font-semibold text-center">{product.name}</h2>
                  <p className="text-gray-600 text-sm text-center">{product.description}</p>
                  <p className="mt-2 font-bold">${product.price}</p>
                  <button
                    onClick={() => addToCart(product)}
                    className="mt-4 w-full bg-black text-white py-2 rounded-xl"
                  >
                    Add to Cart
                  </button>
                </div>
              ))}
            </div>
            {/* Second row - 2 products */}
            <div className="flex justify-center items-center gap-8">
              {products.slice(3, 5).map(product => (
                <div
                  key={product.id}
                  className="bg-white rounded-2xl shadow p-4 flex flex-col items-center justify-center w-64"
                >
                  <div className="w-40 h-40 flex items-center justify-center bg-gray-100 rounded-xl overflow-hidden mb-4">
                    <img
                      src={product.image}
                      alt={product.name}
                      className="max-w-full max-h-full object-cover"
                    />
                  </div>
                  <h2 className="text-xl font-semibold text-center">{product.name}</h2>
                  <p className="text-gray-600 text-sm text-center">{product.description}</p>
                  <p className="mt-2 font-bold">${product.price}</p>
                  <button
                    onClick={() => addToCart(product)}
                    className="mt-4 w-full bg-black text-white py-2 rounded-xl"
                  >
                    Add to Cart
                  </button>
                </div>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
