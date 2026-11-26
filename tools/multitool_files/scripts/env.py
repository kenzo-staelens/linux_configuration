from __future__ import annotations
from argparse import Namespace
from dataclasses import dataclass
from dateutil import parser
import docker

import humanize

@dataclass
class ContainerInfo:
    name: str
    created: str
    ports: dict

    @property
    def up(self):
        created_dt = parser.isoparse(self.created)
        return humanize.naturaltime(created_dt)

    @property
    def port(self):
        # best effort main port
        for data in self.ports.values():
            if not data:
                continue
            return data[0]['HostPort']
        return ''

    @property
    def url(self):
        return f'http://localhost:{self.port}'


def docker_info() -> list[ContainerInfo]:
    cli = docker.DockerClient()
    containers = []
    for container in cli.containers.list():
        # if container.name.startswith('...')
        c = ContainerInfo(
            container.name,
            container.attrs['Created'],
            container.ports
        )
        containers.append(c)
    return containers

def run(args: Namespace, ctx: dict):
    ctx['containerinfo'] = docker_info()
