from ctypes import windll
from pathlib import Path

from philh_myftp_biz.terminal import cls, pause, print as _print
from philh_myftp_biz.process.popen import Popen2, STDOUT
from philh_myftp_biz.db import Color

from . import glob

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
    _print("Disk", glob.NUMBER, "in Slot", glob.SLOT, "Cleared", word, color=color)

windll.kernel32.SetConsoleTitleW(f"Slot {glob.SLOT}")

while True:

    cls()

    cmd("pnputil.exe", "/scan-devices")
    ps('print_disks.ps1')

    glob.NUMBER = int(input("Number: "))

    cls()

    try:

        ps(
            "mk_volume.ps1",
            "-Number", glob.NUMBER,
            "-Letter", glob.LETTER,
        )

        # Stream stressdisk.exe live to console while capturing output
        proc = cmd(
            "stressdisk.exe",
            "-statsfile", glob.STATSFILE.as_posix(),
            "run", f"{glob.LETTER}:",
        )

        device_missing = "A device which does not exist was specified" in proc
        write_success_msg(not device_missing)
    
    finally:
        glob.STATSFILE.unlink(True)

    ps('print_disks.ps1')

    pause()

