import express from "express";
import "dotenv/config";

import { initDB, execute } from "./db.js";

import products from "./routes/products.js";

const app = express();

app.use(express.json());

// Health check endpoint
app.get("/health", (req, res) => {
    res.status(200).json({ status: "yep i'm alive" });
});

// Health check endpoint for database connection
app.get("/health/db", async (req, res) => {
    const result = await execute("SELECT 1 FROM dual");
    res.status(200).json({ status: "Database connection successful", data: result.rows });
});

app.use("/products", products);

// Catch-all route for undefined endpoints
app.use((req, res) => {
    res.status(404).json({ error: "Route not found" });
});


// Initialize the database connection pool before starting the server
await initDB(); 

app.listen(3000, () => {
    console.log("Server is running on port 3000");
});