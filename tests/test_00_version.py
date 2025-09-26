import my_test_package_ll


def test_version() -> None:
    assert my_test_package_ll.__version__ != "999"
