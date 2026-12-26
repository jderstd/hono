import type { JsonResponse } from "@jderstd/hono/response";

import { createJsonResponse } from "@jderstd/hono/response";
import {
    getResponseErrorMessage,
    ResponseErrorCode,
} from "@jderstd/hono/response/error";
import { timeLimit } from "@jderstd/hono/time-limit";
import { Hono } from "hono";
import { testClient } from "hono/testing";
import { describe, expect, it } from "vitest";

const app = new Hono()
    .use(
        timeLimit({
            max: 500,
        }),
    )
    .get("/ok", (): Response => {
        return createJsonResponse();
    })
    .get("/timeout", async (): Promise<Response> => {
        await new Promise<void>(
            (resolve: (value: void | PromiseLike<void>) => void): void => {
                setTimeout((): void => {
                    resolve();
                }, 1000);
            },
        );

        return createJsonResponse();
    });

const client = testClient(app);

describe("Time limit test", (): void => {
    it("should work", async (): Promise<void> => {
        const res = await client.ok.$get();

        expect(res.status).toBe(200);

        expect(await res.json()).toStrictEqual({
            success: true,
            data: null,
            errors: [],
        } satisfies JsonResponse);
    });

    it("should timeout", async (): Promise<void> => {
        const res = await client.timeout.$get();

        expect(res.status).toBe(504);

        const code: ResponseErrorCode = ResponseErrorCode.Timeout;

        expect(await res.json()).toStrictEqual({
            success: false,
            data: null,
            errors: [
                {
                    code,
                    path: [],
                    message: getResponseErrorMessage(code),
                },
            ],
        } satisfies JsonResponse);
    });
});
