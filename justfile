iot:
    typst compile --root . iot/main.typ
    typst compile --root . iot/prof_sheets.typ
    typst compile --root . iot/consigne.typ iot/consigne.pdf
    echo 'IoT oral exam compiled to iot/main.pdf, iot/prof_sheets.pdf and iot/consigne.pdf'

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
