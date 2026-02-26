import { createServer } from "http";
import express from "express";

const app = express();
const httpServer = createServer(app);

const { setupVite } = await import("./vite");
await setupVite(httpServer, app);

const port = parseInt(process.env.PORT || "5000", 10);
httpServer.listen({ port, host: "0.0.0.0" }, () => {
  console.log(`serving on port ${port}`);
});
