import { Router } from "express";
import { execute } from "../db.js";

const router = Router();

// Get all categories
router.get("/", async (req, res) => {
    const result = await execute(
        "SELECT * FROM categoria"
    );

    res.json(result.rows);
});

// Get all categories
router.get("/:id", async (req, res) => {
    const result = await execute (
        `SELECT * FROM categoria WHERE id_categoria = :id`,
        { id: req.params.id }
    );

    if (result.rows.length === 0) {
        return res.status(404).json({ 
            error: "Category not found" 
        });
    }

    res.json(result.rows[0]);
});



// Create a category using a procedure
router.post("/", async (req, res) => {
    const { id, nombre } = req.body ?? {};

    if (!id || !nombre) {
        return res.status(400).json({ 
            error: "Missing required fields: id and nombre"
         });
    }

    await execute(
        "BEGIN sp_backend_categoria(:id, :nombre); END;",
        { id, nombre },
        { autoCommit: true }
    );

    res.status(201).json({ id, nombre });
});

// Update a category
router.put("/:id", async (req, res) => {
    const { nombre } = req.body ?? {};

    if (!nombre) {
        return res.status(400).json({ 
            error: "Missing required field: nombre"
         });
    }

    const result = await execute(
        `UPDATE categoria 
        SET nombre = :nombre
        WHERE id_categoria = :id`,
        { nombre, id: req.params.id },
        { autoCommit: true }
    );

    if (result.rowsAffected === 0) {
        return res.status(404).json({ 
            error: "Category not found" 
        });
    }

    res.json({ id: req.params.id, nombre });
});

// Delete a category
router.delete("/:id", async (req, res) => {
    const result = await execute(
        `DELETE FROM categoria 
        WHERE id_categoria = :id`,
        { id: req.params.id },
        { autoCommit: true }
    );

    if (result.rowsAffected === 0) {
        return res.status(404).json({ 
            error: "Category not found" 
        });
    }

    res.status(204).end();
});

export default router;