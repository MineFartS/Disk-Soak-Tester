from philh_myftp_biz.pc import Path
from sys import argv
import sys

ROOT = Path(__file__).parent
if hasattr(sys, "_MEIPASS"):
    ROOT = Path(sys._MEIPASS)

SLOT:   int = int(argv[1])
LETTER: str = argv[2]
NUMBER: int = -1

MNT = Path(f"{LETTER}:/")
MARKER = MNT / f"{SLOT}-{LETTER}-{NUMBER}.txt"

