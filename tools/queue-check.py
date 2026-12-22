"""Toy rules for exercising the merge queue.
1. vals/*.txt each hold one integer; the total must stay <= 10 (two changes can pass alone and fail together).
2. A file named queue-red-* fails only on merge_group events (a change that goes red inside the queue)."""
import glob, os, sys
total = sum(int(open(f).read()) for f in glob.glob("vals/*.txt"))
print("total", total)
bad = total > 10
if os.environ.get("GITHUB_EVENT_NAME") == "merge_group" and glob.glob("queue-red-*"):
    print("queue-only failure:", glob.glob("queue-red-*")); bad = True
sys.exit(bad)
