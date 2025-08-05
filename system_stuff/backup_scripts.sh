#!/bin/bash



find $1 -name "*.sh" | xargs echo tar -cJf archive2.tar.xz 

exit 0
