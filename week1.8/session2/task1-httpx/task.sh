#!/bin/sh
# Run with sh task.sh after installing 'httpx[cli]'.
# The CLI shows the status line, headers and response body.
httpx https://httpbin.io/json
# HTTP 200, Content-Type application/json, with a slideshow object in the body.

# This missing resource returns HTTP 404. The response body describes the error.
httpx https://httpbin.io/jsoon
