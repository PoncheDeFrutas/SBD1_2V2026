import { Router } from "express";
import { execute, getConnection } from "../db.js"

const router = Router();

router.get("/:id/total", async (req, res) => {
    const result = await execute(
        `SELECT fn_backend_total_pedido(id_pedido) AS total
        FROM pedido
        WHERE id_pedido = :id`,
        { id: req.params.id }
    );

    if (result.length === 0) {
        return res.status(404).json({ 
            error: "Order not found" 
        });
    }

    res.json(result.rows[0]);
});

export default router;