#!/bin/bash

docker run -v `pwd`:/wiki -v ~/.ssh:/home/user/.ssh:ro -p 4567:2000 gollum