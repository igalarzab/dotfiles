import runpy
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch


class CleanRawTest(unittest.TestCase):
    def test_only_trashes_unpaired_files(self):
        script = Path(__file__).resolve().parents[1] / "bin/clean-raw"
        clean = runpy.run_path(str(script))["delete_raw_files"]
        with TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "album.ARW").mkdir()
            (root / "paired.CR2").touch()
            (root / "paired.JPG").touch()
            orphan = root / "orphan.ARW"
            orphan.touch()
            with patch("subprocess.run") as trash:
                clean(directory)
            trash.assert_called_once_with(["trash", str(orphan)], check=True)
