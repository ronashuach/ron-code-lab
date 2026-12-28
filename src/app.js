// Intentionally vulnerable lab code. Do not deploy.
const express = require("express");
const { exec } = require("child_process");
const app = express();

app.get("/health", (req, res) => res.send("ok"));

app.get("/ping", (req, res) => {
  exec("ping -c 1 " + req.query.host, (err, stdout) => res.send(stdout));
});

app.listen(3000);
