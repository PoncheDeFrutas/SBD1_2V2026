import { Router } from "express";

import { execute } from "../db.js";

const router = Router();

// Get all products
router.get("/", async (req, res) => {
    const result = await execute(
        "SELECT * FROM producto"
    );
    
    res.json(result.rows);
});

router.get("/catalog", async (req, res) => {
    const result = await execute(
        `SELECT * from vw_backend_productos`
    );

    res.json(result.rows);
});

router.get("/:id", async (req, res) => {
    const result = await execute(
        `SELECT * FROM producto WHERE id_producto = :id`,
        { id: req.params.id }
    );

    if (result.rows.length === 0) {
        return res.status(404).json({ error: "Product not found" });
    }

    res.json(result.rows[0]);
});


export default router;