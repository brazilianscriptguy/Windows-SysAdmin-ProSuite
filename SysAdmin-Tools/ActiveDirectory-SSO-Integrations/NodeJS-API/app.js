const express = require("express");
const authRoutes = require("./routes/authRoutes");
const userRoutes = require("./routes/userRoutes");
const app = express();
app.disable("x-powered-by");
app.use(express.json({ limit: "8kb" }));
app.use((req, res, next) => { res.set("Cache-Control", "no-store"); next(); });
app.use("/api/auth", authRoutes);
app.use("/api/users", userRoutes);
app.use("/api/user", userRoutes);
app.use((err, req, res, next) => {
  if (res.headersSent) return next(err);
  return res.status(err.status === 413 ? 413 : 400).json({ error: "Invalid request" });
});
if (require.main === module) app.listen(Number(process.env.PORT || 3000), "127.0.0.1");
module.exports = app;
