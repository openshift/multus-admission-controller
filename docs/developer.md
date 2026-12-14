# Developer Guide

## Building the admission controller

To build the container image:

```
make
```

To build just the `bin/webhook` binary:

```
./hack/build.sh
```

## Running the tests

```
make test
```

`./hack/test.sh` runs the same suite with coverage enabled and writes the profile to `coverage.out`.

## Vendored packages

Dependencies are managed with Go modules, and the `vendor/` directory is checked in so that builds which cannot reach the network.

After changing a dependency in `go.mod`, refresh the vendored tree and commit the result alongside it:

```
go mod tidy
go mod vendor
```
