from philh_myftp_biz.pc import Path
from sys import argv
import sys

ROOT = Path(__file__).parent
if hasattr(sys, "_MEIPASS"):
    ROOT = Path(sys._MEIPASS)

LETTER: str = argv[1]
NUMBER: int = -1

MNT = Path(f"{LETTER}:/")
MARKER = MNT / f"{LETTER}-{NUMBER}.txt"

