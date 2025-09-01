from startup import _Startup

try:
    start = _Startup()
    start.start()
except Exception as e:
    print(f"Program crashed : {e}")