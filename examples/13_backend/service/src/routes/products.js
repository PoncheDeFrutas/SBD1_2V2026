import { Router } from "express";

import { getConnection } from "../db.js";

const router = Router();

router.get("/", async (req, res) => {
    let connection;
    try {
        connection = await getConnection();
        const result = await connection.execute("SELECT * FROM producto");
        res.status(200).json(result.rows);
    } catch (error) {
        console.error("Error fetching products:", error);
        res.status(500).json({ error: "Failed to fetch products" });
    } finally {
        if (connection) await connection.close();
    }
});

// Get a product by ID
router.get("/:id", async (req, res) => {
    let connection;

    try {
        connection = await getConnection();

        const result = await connection.execute(
            ` 
            SELECT * 
            FROM producto 
            WHERE id_producto = :id`,
            { id: req.params.id }
        );

        if (result.rows.length === 0) {
            return res.status(404).json({ error: "Product not found" });
        }

        res.status(200).json(result.rows[0]);
    } catch (error) {
        console.error("Error fetching product by ID:", error);
        res.status(500).json({ error: "Failed to fetch product" });        
    } finally {
        if (connection) await connection.close();
    }
});

export default router;