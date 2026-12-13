#!/bin/bash

FW_IP=$1

SSH_OPTS="-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null"

echo "========== ADDRESS =========="

ssh ${SSH_OPTS} admin@${FW_IP} \
"show firewall address"

echo ""
echo "========== POLICY =========="

ssh ${SSH_OPTS} admin@${FW_IP} \
"show firewall policy"

echo ""
echo "========== VIP =========="

ssh ${SSH_OPTS} admin@${FW_IP} \
"show firewall vip"

echo ""
echo "========== CENTRAL SNAT =========="

ssh ${SSH_OPTS} admin@${FW_IP} \
"show firewall central-snat-map"