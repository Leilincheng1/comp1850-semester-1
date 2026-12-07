"""Run the shared Leeds Eats exercise against this session's database."""
from pathlib import Path
from runpy import run_path


if __name__ == "__main__":
    program = Path(__file__).resolve().parents[3] / "week1.9" / "session1" / "advanced" / "explore.py"
    explore = run_path(str(program))["explore"]
    explore(Path(__file__).with_name("leeds_eats.db"))
