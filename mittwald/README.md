# mittwald

Deploys a container stack to mittwald, like
[mittwald/deploy-container-action](https://github.com/mittwald/deploy-container-action),
on a runner without a Docker daemon. The original is a Docker action; this
one takes its program out of the image with skopeo and runs it in the job.
The program is built for amd64 only, so the job names an `X64` runner:

```yaml
jobs:
  deploy:
    runs-on: [self-hosted, buildah, X64]
    env:
      APP_IMAGE: ghcr.io/hueske-digital/kunde:latest
    steps:
      - uses: actions/checkout@v7
      - uses: hueske-digital/workflows/mittwald@v1
        with:
          api_token: ${{ secrets.MITTWALD_API_TOKEN }}
          stack_id: ${{ vars.MITTWALD_STACK_ID }}
          stack_file: deploy/mittwald-stack.yaml
```

`stack_file` takes the job's environment as `{{ .Env.APP_IMAGE }}`.
`skip_recreation` names services that are not recreated, separated by
commas. The other inputs of the original are not passed on.

The version is `IMAGE` in `action.yml`, by tag and digest.
