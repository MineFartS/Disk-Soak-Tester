from philh_myftp_biz.terminal import cls, pause
import utils, var

err_strs = [
    "A device which does not exist was specified",
    "The system cannot find the path specified",
    "The file or directory is corrupted and unreadable",
    "Data error (cyclic redundancy check)",
]

while True:

    cls()

    utils.cmd("pnputil.exe", "/scan-devices")
    utils.ps('print_disks.ps1')

    try:
        var.NUMBER = int(input("Number: "))
    except ValueError:
        continue

    cls()

    if not var.MARKER.exists:
        utils.ps(
            "mk_volume.ps1",
            "-Number", var.NUMBER,
            "-Letter", var.LETTER,
        )
        var.MARKER.open('w').close()

    proc = utils.ps(
        "stressdisk.ps1",
        "-Letter", var.LETTER,
    )

    errored = any(map(proc.__contains__, err_strs))
    utils.print_success(not errored)

    utils.ps(
        'print_disks.ps1',
        '-Number', var.NUMBER,
    )

    pause()

