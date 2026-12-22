// სურვილისამებრ: Node.js სერვერი ლოკალური გაშვებისთვის ან Node ჰოსტინგისთვის.
// Netlify-ზე სტატიკური საიტის გამოსაქვეყნებლად ეს ფაილი აუცილებელი არ არის.
const express = require("express");
const path = require("path");
const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.static(__dirname));
app.get("/health", (_req, res) => res.json({ status: "ok", app: "QuizLab" }));
app.get("*", (_req, res) => res.sendFile(path.join(__dirname, "index.html")));

app.listen(PORT, () => console.log(`QuizLab running on port ${PORT}`));