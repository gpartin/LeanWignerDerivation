"""Build the owner modules and audit every compiled declaration."""

from pathlib import Path
import subprocess
import sys


def main() -> None:
    root = Path(__file__).resolve().parent
    package = "LeanWignerDerivation"
    modules = {package} | {
        ".".join(source.relative_to(root).with_suffix("").parts)
        for source in (root / package).rglob("*.lean")
    }
    lake = ["lake", *sys.argv[1:]]
    subprocess.run([*lake, "build", *sorted(modules)], cwd=root, check=True)
    result = subprocess.run(
        [*lake, "env", "lean", "Audit.lean"],
        cwd=root,
        encoding="utf-8",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )
    print(result.stdout, end="")
    result.check_returncode()
    audited = {
        line.split()[-1]
        for line in result.stdout.splitlines()
        if "AUDITED_MODULE " in line
    }
    if audited != modules or "C19_WIGNER_AUDIT_PASS" not in result.stdout:
        raise SystemExit(f"Incomplete declaration coverage: {sorted(modules ^ audited)}")


if __name__ == "__main__":
    main()
