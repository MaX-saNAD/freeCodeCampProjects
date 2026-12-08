import express from "express";
import helmet from "helmet";

import watchlistRoutes from "./routes/watchlist.js";
import { authenticate } from "./middleware/authenticate.js";
import authRoutes from "./routes/auth.js"
// import { authorizeModification } from "./middleware/authorize";

const PORT = process.env.PORT;
const app = express();

app.use(helmet());
app.use(express.json());

app.get("/", (req, res) => {
  res.send("Family Movie Watchlist API");
});

app.use("/api/watchlist", authenticate, watchlistRoutes);

app.use("/api/auth",authRoutes)

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}...`);
});
