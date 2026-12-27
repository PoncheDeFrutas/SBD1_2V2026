import express from "express";
import "dotenv/config";

import { initDB, getConnection } from "./db.js";
import products from "./routes/products.js";

const app = express();
app.use(express.json());
app.use("/products", products);


// Health check endpoint
app.get("/health", (req, res) => {
    res.status(200).json({ status: "yep i'm alive" });
});

// Health check endpoint for database connection
app.get("/health/db", async (req, res) => {
    let connection;
    try {
        connection = await getConnection();
        res.status(200).json({ status: "Database connection successful" });
    } catch (error) {
        console.error("Database connection error:", error);
        res.status(500).json({ status: "Database connection failed", error: error.message });
    } finally {
        if (connection) {
            await connection.close();
        }
    }
});


// Initialize the database connection pool before starting the server
await initDB(); 

app.listen(3000, () => {
    console.log("Server is running on port 3000");
});