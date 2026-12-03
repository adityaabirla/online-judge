import sys

import oj


def test_python_version():
    assert sys.version_info >= (3, 12)


def test_package_imports():
    assert oj.__version__ == "0.1.0"
