from philh_myftp_biz.terminal import cls, pause
from ctypes import windll
from . import glob, utils

windll.kernel32.SetConsoleTitleW(f"Slot {glob.SLOT}")

while True:

    cls()

    utils.cmd("pnputil.exe", "/scan-devices")
    utils.ps('print_disks.ps1')

    glob.NUMBER = int(input("Number: "))

    cls()

    try:

        utils.ps(
            "mk_volume.ps1",
            "-Number", glob.NUMBER,
            "-Letter", glob.LETTER,
        )

        # Stream stressdisk.exe live to console while capturing output
        proc = utils.cmd(
            "stressdisk.exe",
            "-statsfile", glob.STATSFILE.as_posix(),
            "run", f"{glob.LETTER}:",
        )

        device_missing = "A device which does not exist was specified" in proc
        utils.print_success(not device_missing)
    
    finally:
        glob.STATSFILE.unlink(True)

    utils.ps('print_disks.ps1')

    pause()

