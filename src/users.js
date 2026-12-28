// Intentionally vulnerable lab code. Do not deploy.
const { exec } = require("child_process");
module.exports = (app) => {
  app.get("/lookup", (req, res) => {
    exec("nslookup " + req.query.name, (err, out) => res.send(out));
  });
};
