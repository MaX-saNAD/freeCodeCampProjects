import express from "express";
import cors from "cors";
import morgan from "morgan"

const app = express();

app.use(cors({ optionsSuccessStatus: 200 }));
app.use(morgan("dev"))
app.use(express.static("public"));

app.get("/", (_req, res) => {
  res.sendFile(import.meta.dirname + "/views/index.html");
});

// Do not change code above this line
app.get("/api{/:date}", (req, res) => {
  let { date } = req.params
  const validDate = Number.isNaN(Number(date)) ? new Date(date) : new Date(Number(date))

  if (!date) {
    const now = new Date()
    return res.json({
      unix: now.getTime(),
      utc: now.toUTCString()
    })
  }
  if (validDate.toString() === "Invalid Date") {
    return res.json({ error: "Invalid Date" })
  }

  res.json({
    unix: validDate.getTime(),
    utc: validDate.toUTCString()
  })

})
// Do not change code below this line

const PORT = 8000;
const listener = app.listen(PORT, function () {
  console.log("Your app is listening on port " + listener.address().port);
});
