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

export default router;