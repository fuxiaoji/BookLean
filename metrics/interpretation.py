"""Align scenarios by an explicit shared argument identifier."""


def stability(aligned):
    """Conflicts must reproduce in every resolved interpretation to be stable."""
    return [{"id": key, "scenarios": scenarios,
             "stable": (all(outcome == "conflict" for outcome in scenarios.values())
                        if len(scenarios) > 1 and "unknown" not in scenarios.values() else None)}
            for key, scenarios in sorted(aligned.items())]
