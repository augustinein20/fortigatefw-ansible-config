#!/bin/bash

FW_IP=$1

echo "Testing ICMP"

ping -c 3 ${FW_IP}

echo "Testing HTTPS"

curl -sk https://${FW_IP} >/dev/null

if [ $? -ne 0 ]
then
    echo "HTTPS connectivity failed"
    exit 1
fi

echo "Precheck successful"