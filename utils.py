from philh_myftp_biz.process.popen import Popen2, STDOUT
from philh_myftp_biz.terminal import print as _print
from philh_myftp_biz.db import Color
from pathlib import Path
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

def print_success(success: bool) -> None:
    
    if success:
        color = Color.GREEN
        word = "Successfully"
    else:
        color = Color.RED
        word = "Unsuccessfully"
    
    _print("Disk", str(glob.NUMBER), "in Slot", str(glob.SLOT), "Cleared", word, color=color)


