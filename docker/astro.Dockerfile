# The image of an Astro site that brings no Dockerfile of its own: Node and
# dist/, which holds the server with its dependencies bundled
# (docs/dockerfile.md, "Bundled"). `build` is no stage in here but the
# dist/ astro.yml built on the runner, which it passes as a build context
# of that name.
FROM docker.io/library/node:26-alpine
# ASTRO_NODE_LOGGING: the node adapter's multi-line "Server listening on"
# banner would break the log's one JSON object a line.
ENV NODE_ENV=production HOST=0.0.0.0 PORT=4321 ASTRO_NODE_LOGGING=disabled
WORKDIR /app
USER node
EXPOSE 4321
# Node is PID 1 and ignores SIGTERM without a handler: a stop would wait
# out its timeout and end in a kill.
CMD ["node", "--import", "data:text/javascript,process.on('SIGTERM',()=>process.exit(0))", "./dist/server/entry.mjs"]

COPY --from=build /app/dist ./dist
