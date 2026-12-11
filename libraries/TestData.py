"""Technical helper library: reads test data from CSV files and generates unique data."""
import csv
import random
import string
import time
from pathlib import Path

from robot.api.deco import keyword, library


@library(scope="GLOBAL", auto_keywords=False)
class TestData:
    """Reads test data from CSV files in the ``data`` directory and generates unique values.

    Every CSV file has a ``data_id`` column. Business keywords refer to a data set only by
    this id, so testers can add or change data without touching any technical code.
    """

    def __init__(self, data_dir=None):
        default = Path(__file__).resolve().parent.parent / "data"
        self.data_dir = Path(data_dir) if data_dir else default

    def _load(self, file_name):
        path = self.data_dir / file_name
        if not path.exists():
            raise AssertionError(f"Test data file not found: {path}")
        with open(path, newline="", encoding="utf-8-sig") as handle:
            return list(csv.DictReader(handle))

    @keyword
    def read_csv_rows(self, file_name, data_id):
        """Returns all rows (list of dictionaries) of ``file_name`` whose ``data_id`` matches.

        Rows are sorted by the ``position`` column if the file has one.
        """
        rows = [r for r in self._load(file_name) if r.get("data_id") == data_id]
        if not rows:
            raise AssertionError(f"No row with data_id '{data_id}' in {file_name}")
        if "position" in rows[0]:
            rows.sort(key=lambda r: int(r["position"]))
        return rows

    @keyword
    def read_csv_row(self, file_name, data_id):
        """Returns the first row of ``file_name`` for ``data_id`` as a dictionary."""
        return self.read_csv_rows(file_name, data_id)[0]

    @keyword
    def generate_unique_username(self, prefix="rf"):
        """Returns a new user name (max. 15 characters, letters and digits only).

        Combines a millisecond timestamp with random letters so that every run is unique.
        """
        stamp = str(int(time.time() * 1000))[-9:]
        suffix = "".join(random.choices(string.ascii_lowercase, k=2))
        return f"{prefix}{stamp}{suffix}"[:15]

    @keyword
    def generate_unique_email(self, username):
        """Returns an e-mail address derived from ``username``."""
        return f"{username}@example.com"
