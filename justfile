thumbnail:
    typst compile --root . --pages 1 template/main.typ thumbnail.png

install namespace="local":
    #!/usr/bin/env python3
    import subprocess
    import json
    import tomllib
    with open("typst.toml", "rb") as f:
        conf = tomllib.load(f)
    name = (conf["package"]["name"])
    version = (conf["package"]["version"])
    info = json.loads(subprocess.check_output(
        ["typst", "info", "-f", "json"]
    ))
    dest = info["packages"]["package-path"]
    full_dest = f"{dest}/{{namespace}}/{name}/{version}"
    subprocess.call([
        "rclone", "sync", "-v",
        "--exclude", ".git/**",
        "--exclude", "fonts/**",
        "--exclude", ".git*",
        "--exclude", "justfile",
        "--delete-excluded",
        ".", full_dest])

uninstall namespace="local":
    #!/usr/bin/env python3
    import subprocess
    import json
    import tomllib
    namespace="local"
    from shutil import rmtree
    with open("typst.toml", "rb") as f:
        conf = tomllib.load(f)
    name = (conf["package"]["name"])
    version = (conf["package"]["version"])
    info = json.loads(subprocess.check_output(
        ["typst", "info", "-f", "json"]
    ))
    dest = info["packages"]["package-path"]
    full_dest = f"{dest}/{{namespace}}/{name}/{version}"
    subprocess.call(["rclone", "purge", "-v", "-i", full_dest])
