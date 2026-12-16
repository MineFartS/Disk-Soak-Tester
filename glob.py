from tempfile import gettempdir
from pathlib import Path
from uuid import uuid4
from sys import argv

SLOT:   int = int(argv[1])
LETTER: str = argv[2]
NUMBER: int = -1

TEMPDIR = Path(gettempdir())
STATSFILE = (TEMPDIR / f"{uuid4().hex}.json")

