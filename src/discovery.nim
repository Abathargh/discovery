## discovery implements some useful stuff for device discovery on various
## platforms.
## One thing I always wanted with this kind of libraries, was to automate
## everything regarding the loading and discovery process, so that's what this
## is about, a generic mechanism for device and pid/vid retrieval.
## A target must define ‘enumerate_serial_devices‘ and ‘get_vid_pid‘

when defined(linux):
  include discovery_linux
elif defined(macosx):
  include discovery_macosx
elif defined(windows):
  include discovery_windows
else:
  type UnsupportedException = object of Exception
  iterator enumerate_serial_devices(): seq[string] =
    raise new_exception(UnsupportedException, "unsupported platform")

  proc get_vid_pid(dev: string): tuple[vid: uint16, pid: uint16] =
    raise new_exception(UnsupportedException, "unsupported platform")

