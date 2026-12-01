import os
import sys
import unittest
from argparse import Namespace
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

DOTBOT = Path(__file__).resolve().parents[1] / "dotbot"
sys.path.insert(0, str(DOTBOT / "dotbot/src"))
sys.path.insert(0, str(DOTBOT / "dotbot/lib/pyyaml/lib"))
sys.path.insert(0, str(DOTBOT / "plugins"))

from dotbot.context import Context
from regexlink import RegexLink


class RegexLinkTest(unittest.TestCase):
    def test_skip_preserves_stale_symlink_with_relink_enabled(self):
        with TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "config.symlink").touch()
            other = root / "other"
            other.touch()
            dest = root / "config"
            dest.symlink_to(other)
            context = Context(directory, Namespace(dry_run=False))
            context.set_defaults({"regexlink": {"relink": True}})
            plugin = RegexLink(context)
            with patch.dict(os.environ, REGEXLINK_EXISTING="skip"):
                self.assertTrue(plugin.handle("regexlink", {r"config\.symlink": str(dest)}))
            self.assertEqual(dest.readlink(), other)
