from contextlib import redirect_stdout
from io import StringIO
import unittest

import httpx
from fetch_post import fetch_post


class FetchPostTests(unittest.TestCase):
    def output_for(self, response):
        output = StringIO()
        with redirect_stdout(output):
            fetch_post("https://example.test/post", get=lambda url: response)
        return output.getvalue()

    def test_success_prints_status_and_json(self):
        output = self.output_for(httpx.Response(200, json={"title": "Hello"}))
        self.assertEqual(output.splitlines(), ["200", "{'title': 'Hello'}"])

    def test_missing_post_reports_status_without_parsing_html(self):
        output = self.output_for(httpx.Response(404, text="<html>Not found</html>"))
        self.assertIn("HTTP 404", output)
