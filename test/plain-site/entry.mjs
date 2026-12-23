// Stands in for the server of a site without a Dockerfile.
import { createServer } from "node:http";

createServer((_, response) => response.end("the shared Dockerfile\n")).listen(Number(process.env.PORT), process.env.HOST);
