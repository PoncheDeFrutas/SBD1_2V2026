import express from "express";

const app = express();

app.use(express.json());

// Health check endpoint
app.get("/health", (req, res) => {
    res.status(200).json({ status: "yep i'm alive" });
});

app.listen(3000, () => {
    console.log("Server is running on port 3000");
});