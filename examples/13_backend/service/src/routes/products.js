import { Router } from "express";

import { execute } from "../db.js";

const router = Router();

router.get("/", async (req, res) => {
    const result = await execute("SELECT * FROM products");
    res.json(result.rows);
});

export default router;