## alpine

Alpine is a nice, low-bloat, base image and especially since I'm using a M1 chip Macbook (which is arm64), by default, the image will be an [arm64v8 image](https://hub.docker.com/r/arm64v8/alpine/).

However, I ran issues with nodenv as it will [pull node builds with glibc instead of musl](https://github.com/nodejs/build/issues/1140), the node binaries do not work. See a hacky workaround in this commit [76c1b63](https://github.com/WCGPR0/workspace/commit/76c1b6342da83d4ecb673d9dbf69674dfbfcb11a).

While I could [force Docker to build for x86_64](https://github.com/WCGPR0/workspace/commit/76c1b6342da83d4ecb673d9dbf69674dfbfcb11a) or [install glib but I would rather keep Alpine pristine and install node binaries buitl for musl-libc](https://stackoverflow.com/questions/45973481/alpine-linux-in-docker-container-env-cant-execute-node-no-such-file-or). As such, I have lost interest in using this base image for my development, because of how necessary they are in my current workspace.

I removed nodenv (and to be consistent, rbenv and pyenv), and would use this environment more for microservices development or when I don't have to swap between versions of ruby, python, or node.

My current preferred base OS for development is [Arch](../../tree/arch).


### Features
* ~~rbenv, nodenv, rbenv _-(removed in [c972cfe](https://github.com/WCGPR0/workspace/commit/c972cfe2016f4a47acd568e9851475318fa4fc7e))_~~
* nvim
