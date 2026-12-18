from pathlib import Path
from sys import argv

SLOT:   int = int(argv[1])
LETTER: str = argv[2]
NUMBER: int = -1

MNT = Path(f"{LETTER}:/")
MARKER = MNT / f"{SLOT}-{LETTER}-{NUMBER}.txt"

