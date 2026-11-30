import os
import unittest
from app.main import health, index

class AppTests(unittest.TestCase):
    def setUp(self):
        os.environ["APP_VERSION"] = "test"

    def test_health(self):
        self.assertEqual(health()["status"], "ok")
    def test_version(self):
        self.assertEqual(health()["version"], "test")
    def test_home(self):
        self.assertEqual(index()["message"], "Rolling Update demo")

if __name__ == "__main__":
    unittest.main()
