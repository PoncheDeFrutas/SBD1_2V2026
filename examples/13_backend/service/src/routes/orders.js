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

router.post("/", async (req, res) => {
    const {
        id_pedido, id_cliente, id_producto, 
        cantidad, precio
    } = req.body ?? {}

    if (
        !id_pedido || !id_cliente || !id_producto ||
        !cantidad || !precio
    ) {
        return res.status(400).json({
            error: "Invalid Data"
        });
    }

    const connection = await getConnection();

    try {
        await connection.execute(
            `BEGIN
                sp_backend_venta(:id_pedido, :id_cliente, :id_producto, :cantidad, :precio);
            END;`,
            { id_pedido, id_cliente, id_producto, cantidad, precio },
        );

        await connection.commit();

        res.status(201).json({ 
            message: "Order created successfully",
            order: { id_pedido, id_cliente, id_producto, cantidad, precio }
        });
    } catch (error) {
        await connection.rollback();
        throw error;
    } finally {
        await connection.close();
    }
});


export default router;