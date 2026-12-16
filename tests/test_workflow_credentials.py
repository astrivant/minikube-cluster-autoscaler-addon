"""
Preserve one Git credential owner when the coverage badge action checks out its branch.
"""

from __future__ import annotations

import logging
import unittest
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parents[1]


class WorkflowCredentialTests(unittest.TestCase):
    """
    Guard the badge checkout handoff and its authorized publication boundary.
    """

    def test_badge_action_owns_persisted_credentials(self) -> None:
        """
        Reject an outer checkout that leaves authentication for the nested checkout.

        Returns:
            None: The immutable source checkout finishes without persisted credentials.
        """
        workflow = yaml.load((ROOT / ".github/workflows/ci.yml").read_text(), Loader=yaml.BaseLoader)
        steps = workflow["jobs"]["coverage-badge"]["steps"]
        checkouts = [(index, step) for index, step in enumerate(steps) if step.get("uses", "").startswith("actions/checkout@")]
        self.assertEqual(len(checkouts), 1)
        index, checkout = checkouts[0]
        badge = next(index for index, step in enumerate(steps) if step.get("uses", "").startswith("we-cli/coverage-badge-action@"))
        self.assertLess(index, badge)
        self.assertEqual(checkout["with"]["ref"], "${{ needs.source.outputs.sha }}")
        self.assertEqual(checkout["with"].get("persist-credentials", "true"), "false")

    def test_badge_publication_stays_on_verified_default_branch_pushes(self) -> None:
        """
        Preserve the main-push admission condition and serialized coverage writer.

        Returns:
            None: Candidate events cannot publish badges and tests remain prerequisites.
        """
        workflow = yaml.load((ROOT / ".github/workflows/ci.yml").read_text(), Loader=yaml.BaseLoader)
        job = workflow["jobs"]["coverage-badge"]
        self.assertEqual(job["needs"], ["source", "test"])
        self.assertEqual(
            job["if"],
            "${{ github.event_name == 'push' && github.ref == format('refs/heads/{0}', github.event.repository.default_branch) }}",
        )
        self.assertEqual(job["permissions"], {"contents": "write"})
        self.assertEqual(job["concurrency"], {"group": "coverage-badge", "cancel-in-progress": "false"})


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO, format="%(levelname)s %(message)s")
    logging.info("Checking coverage workflow credentials and publication admission")
    unittest.main(verbosity=2)
