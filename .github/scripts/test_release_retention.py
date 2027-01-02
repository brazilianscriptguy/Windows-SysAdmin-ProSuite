import unittest
from release_retention import MANAGED_PREFIXES, LEGACY_PREFIXES, plan

SUFFIX = "20270102-799a76d"


def released(release_id, tag, draft=False, published_at="2027-01-01T00:00:00Z"):
    return {"id": release_id, "tag_name": tag, "draft": draft, "published_at": published_at}


class RetentionTests(unittest.TestCase):
    def test_all_older_managed_and_legacy_releases(self):
        old = [released(i, f"{prefix}-20261228-7c6bd3d")
               for i, prefix in enumerate(MANAGED_PREFIXES + LEGACY_PREFIXES, 1)]
        previous = [released(i, f"{prefix}-20270102-d5bdecf-preview")
                    for i, prefix in enumerate(MANAGED_PREFIXES, 20)]
        current = [released(i, f"{prefix}-{SUFFIX}-preview")
                   for i, prefix in enumerate(MANAGED_PREFIXES, 40)]
        unrelated = [released(100, "v1.8.8"), released(101, "Other-20261228-7c6bd3d"),
                     released(102, "ADCS-Management-Tools-special-20261228-7c6bd3d"),
                     released(103, "ADCS-Management-Tools-20261228-7c6bd3d-preview-extra"),
                     released(104, "ADCS-Management-Tools-20261101-abcdef1", True),
                     released(105, "ADCS-Management-Tools-20261101-abcdef2", published_at=None)]
        result = plan([current, old, previous, unrelated], SUFFIX)
        self.assertEqual(result, sorted((i["id"], i["tag_name"]) for i in old + previous))

    def test_invalid_suffix_and_duplicate_id_fail_closed(self):
        with self.assertRaises(ValueError):
            plan([], "bad-suffix")
        item = released(1, "ADCS-Management-Tools-20261228-7c6bd3d")
        with self.assertRaises(ValueError):
            plan([[item], [item]], SUFFIX)

    def test_empty_snapshot(self):
        self.assertEqual(plan([[]], SUFFIX), [])


if __name__ == "__main__":
    unittest.main()
