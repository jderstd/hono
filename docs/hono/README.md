[< Back](./../../README.md)

# JDER Hono

A response builder for Hono.

## Installation

Install this package as a dependency in the project:

> This package requires `hono` to be installed.

```sh
# npm
npm i @jderstd/hono

# Yarn
yarn add @jderstd/hono

# pnpm
pnpm add @jderstd/hono

# Deno
deno add npm:@jderstd/hono

# Bun
bun add @jderstd/hono
```

## Functions

For core response functions,
please refer to the [Core Documentation](https://github.com/jderstd/javascript/blob/main/docs/README.md).

This package extends the response functions by adding the context to the response.

```ts
import type { Context } from "hono";

import { createJsonResponse } from "@jderstd/hono/response";

const route = (c: Context): Response => {
    return createJsonResponse(c);
};
```

## Request IP Restriction

The `ipLimit` middleware restricts access based on the client's IP address.

It supports multiple runtime environments via the `getConnInfo` helper.

See [ConnInfo helper](https://hono.dev/docs/helpers/conninfo) for more details.

```ts
import { getConnInfo } from "@hono/node-server/conninfo";
import { ipLimit } from "@jderstd/hono/ip-limit";
import { Hono } from "hono";

const app: Hono = new Hono();

app.use(
    ipLimit({
        getConnInfo,
        allowList: ["127.0.0.1"],
    }),
);
```

## Request Body Size Limiting

Use the `bodyLimit` middleware to restrict the maximum size of incoming request bodies:

```ts
import { bodyLimit } from "@jderstd/hono/body-limit";
import { Hono } from "hono";

const app: Hono = new Hono();

app.use(
    bodyLimit({
        max: 10 * 1024 * 1024, // 10MiB
    }),
);
```

## Request Timeout

The `timeLimit` middleware enforces a maximum processing time per request:

```ts
import { timeLimit } from "@jderstd/hono/time-limit";
import { Hono } from "hono";

const app: Hono = new Hono();

app.use(
    timeLimit({
        max: 10 * 1000, // 10s
    }),
);
```

## Not Found Handler

The `notFoundHandler` return JSON response when the content is not found.

```ts
import { notFoundHandler } from "@jderstd/hono/not-found";
import { Hono } from "hono";

const app: Hono = new Hono();

app.notFound(notFoundHandler());
```

## On Error Handler

The `onErrorHandler` return JSON response when an error occurs.

```ts
import { onErrorHandler } from "@jderstd/hono/on-error";
import { Hono } from "hono";

const app: Hono = new Hono();

app.onError(onErrorHandler());
```
