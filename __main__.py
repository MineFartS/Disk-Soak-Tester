from philh_myftp_biz.terminal import cls, pause
from . import glob, utils

err_strs = [
    "A device which does not exist was specified",
    "Error while writing",
    "The system cannot find the path specified",
    "The file or directory is corrupted and unreadable"
]

while True:

    cls()

    utils.cmd("pnputil.exe", "/scan-devices")
    utils.ps('print_disks.ps1')

    try:
        glob.NUMBER = int(input("Number: "))
    except ValueError:
        continue

    cls()

    if not glob.MARKER.exists():
        utils.ps(
            "mk_volume.ps1",
            "-Number", glob.NUMBER,
            "-Letter", glob.LETTER,
        )
        glob.MARKER.touch()

    proc = utils.ps(
        "stressdisk.ps1",
        "-Letter", glob.LETTER,
    )

    errored = any(map(proc.__contains__, err_strs))
    utils.print_success(not errored)

    utils.ps(
        'print_disks.ps1',
        '-Number', glob.NUMBER,
    )

    pause()

