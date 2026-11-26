from argparse import Namespace
from typing import Any, NamedTuple


class InstanceInfo(NamedTuple):
    instance: str
    env: str
    scenario: str
    url: str
    db: str
    up: str
    _FMT = '%-26s %-12s %-10s %-23s %-38s %s'
    header = _FMT % ('INSTANCE', 'ENV', 'SCENARIO', 'URL', 'DB', 'UP')

    def format(self):
        return self._FMT % self

def run(args: Namespace, ctx: dict[str, Any]):
    rows = [
        InstanceInfo(
            container.name,
            env='',
            scenario='-',
            url=container.url,
            db='',
            up=container.up
        )
        for container in ctx['containerinfo']
    ]
    print(InstanceInfo.header)
    for r in rows:
        print(r.format())
