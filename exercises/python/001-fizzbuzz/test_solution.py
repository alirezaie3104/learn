import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(__file__))
from solution import fizzbuzz  # noqa: E402


class TestFizzBuzz(unittest.TestCase):
    def test_first_five(self):
        self.assertEqual(fizzbuzz(5), ["1", "2", "Fizz", "4", "Buzz"])

    def test_fifteen(self):
        self.assertEqual(fizzbuzz(15)[-1], "FizzBuzz")

    def test_zero(self):
        self.assertEqual(fizzbuzz(0), [])


if __name__ == "__main__":
    unittest.main()
