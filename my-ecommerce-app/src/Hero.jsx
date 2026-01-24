import React from "react";
import bgImg from "./images/background.jpg"; // make sure this path matches your project structure

export default function Hero() {
  return (
    <div
      className="relative text-center text-white p-20"
      style={{
        backgroundImage: `url(${bgImg})`,
        backgroundSize: "cover",
        backgroundPosition: "center",
      }}
    >
      {/* Overlay */}
      <div className="absolute inset-0 bg-black opacity-50"></div>

      <h1 className="relative text-4xl font-bold">Welcome to Mini E-Commerce</h1>
      <p className="relative mt-2 text-lg">Find the best products at amazing prices!</p>
    </div>
  );
}
