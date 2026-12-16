from tempfile import gettempdir
from ctypes import windll
from pathlib import Path
from uuid import uuid4
from sys import argv

from philh_myftp_biz.terminal import cls, pause, print as _print
from philh_myftp_biz.process.popen import Popen2, STDOUT
from philh_myftp_biz.db import Color

SLOT:   int = int(argv[1])
LETTER: str = argv[2]
NUMBER: int = -1

stats_file = Path(gettempdir()) / f"{uuid4().hex}.json"

def cmd(*args:str) -> str:
    p = Popen2(
        args = args,
        cwd = Path(__file__).parent,
        stderr = STDOUT,
    )
    p.wait()
    return p.out.read()

def ps(*args:str) -> str:
    return cmd('powershell', '-File', *args)

def write_success_msg(success: bool) -> None:
    if success:
        color = Color.GREEN
        word = "Successfully"
    else:
        color = Color.RED
        word = "Unsuccessfully"
    _print("Disk", NUMBER, "in Slot", SLOT, "Cleared", word, color=color)

windll.kernel32.SetConsoleTitleW(f"Slot {SLOT}")

while True:

    cls()

    cmd("pnputil.exe", "/scan-devices")
    ps('print_disks.ps1')

    NUMBER = int(input("Number: "))

    cls()

    try:

        ps(
            "mk_volume.ps1",
            "-Number", NUMBER,
            "-Letter", LETTER,
        )

        # Stream stressdisk.exe live to console while capturing output
        proc = cmd(
            "stressdisk.exe",
            "-statsfile", stats_file.as_posix(),
            "run", f"{LETTER}:",
        )

        device_missing = "A device which does not exist was specified" in proc
        write_success_msg(not device_missing)
    
    finally:
        stats_file.unlink(True)

    ps('print_disks.ps1')

    pause()

