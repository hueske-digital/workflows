# The stage build writes who built; image.yml's test puts a directory of the
# runner in its place.
FROM docker.io/library/alpine:3.22 AS build
RUN mkdir /out && echo "the Dockerfile" > /out/built-by

FROM docker.io/library/alpine:3.22
COPY --from=build /out/ /app/
CMD ["cat", "/app/built-by"]
