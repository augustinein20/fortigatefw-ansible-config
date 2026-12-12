#!/bin/bash

FW_IP=$1

echo "========== ADDRESS =========="

ssh admin@${FW_IP} "show firewall address"

echo "========== POLICY =========="

ssh admin@${FW_IP} "show firewall policy"

echo "========== VIP =========="

ssh admin@${FW_IP} "show firewall vip"

echo "========== CENTRAL SNAT =========="

ssh admin@${FW_IP} "show firewall central-snat-map"