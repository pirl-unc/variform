import pytest

from variform.cli import main


def test_version():
    with pytest.raises(SystemExit) as pytest_wrapped_e:
         main("--version")
    assert pytest_wrapped_e.type == SystemExit
    assert pytest_wrapped_e.value.code == 0
   