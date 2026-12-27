import OracleDB from "oracledb";
import "dotenv/config";

OracleDB.outFormat = OracleDB.OUT_FORMAT_OBJECT;

// Initialize the OracleDB connection pool
export async function initDB() {
    await OracleDB.createPool({
        user: process.env.DB_USER,
        password: process.env.DB_PASSWORD,
        connectString: process.env.DB_CONNECT_STRING,
        poolMin: 1,
        poolMax: 5
    });

    console.log("Database connection pool created.");
}

// Function to get a connection from the pool and set the schema
export async function getConnection() {
    const connection = await OracleDB.getConnection();

    try {
        await connection.execute(
            `ALTER SESSION SET CURRENT_SCHEMA = ${process.env.DB_SCHEMA}`
        );
        
        return connection;
    } catch (error) {
        await connection.close();
        throw error;
    }
}

// Function to execute a SQL query with optional binds and options
export async function execute(sql, binds = {}, options = {}) {
    const connection = await getConnection();

    try {
        return await connection.execute(sql, binds, options);
    } finally {
        await connection.close();
    }
}