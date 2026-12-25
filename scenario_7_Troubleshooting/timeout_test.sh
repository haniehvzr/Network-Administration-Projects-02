#!/bin/bash

echo "SSH Timeout Simulation"

echo "Simulating SSH Timeout..."

timeout 5 bash -c 'sleep 10'
rc=$?

if [ $rc -eq 124 ]; then
    echo "Connection timed out after 5 seconds."
elif [ $rc -ne 0 ]; then
    echo "Connection failed or server is unreachable."
else
    echo "Connection successful."
fi