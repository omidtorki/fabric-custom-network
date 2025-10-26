#!/bin/bash

# This script generates all the necessary configuration artifacts for the network.
# It uses the 'configtxgen' tool to create the genesis block and channel transactions.

# Set the path to the configtx.yaml file
export FABRIC_CFG_PATH=${PWD}

# Create a folder for the channel artifacts if it doesn't exist
mkdir -p channel-artifacts

# --- Generate Genesis Block ---
echo "##########################################################"
echo "#########  Generating Orderer Genesis Block ##############"
echo "##########################################################"
configtxgen -profile FourOrgsOrdererGenesis -channelID system-channel -outputBlock ./channel-artifacts/genesis.block


# --- Generate Channel Creation Transactions ---
echo "##########################################################"
echo "#######  Generating Channel Creation Transactions  #######"
echo "##########################################################"

# Channel 12 (Org1 and Org2)
configtxgen -profile Channel12Profile -outputCreateChannelTx ./channel-artifacts/channel12.tx -channelID channel12

# Channel 34 (Org3 and Org4)
configtxgen -profile Channel34Profile -outputCreateChannelTx ./channel-artifacts/channel34.tx -channelID channel34

# Channel 13 (Org1 and Org3)
configtxgen -profile Channel13Profile -outputCreateChannelTx ./channel-artifacts/channel13.tx -channelID channel13


# --- Generate Anchor Peer Update Transactions ---
echo "##########################################################"
echo "#########  Generating Anchor Peer Updates  ###############"
echo "##########################################################"

# Anchor Peer for Org1 on channel12
configtxgen -profile Channel12Profile -outputAnchorPeersUpdate ./channel-artifacts/Org1MSPanchors_ch12.tx -channelID channel12 -asOrg Org1MSP

# Anchor Peer for Org2 on channel12
configtxgen -profile Channel12Profile -outputAnchorPeersUpdate ./channel-artifacts/Org2MSPanchors_ch12.tx -channelID channel12 -asOrg Org2MSP

# Anchor Peer for Org3 on channel34
configtxgen -profile Channel34Profile -outputAnchorPeersUpdate ./channel-artifacts/Org3MSPanchors_ch34.tx -channelID channel34 -asOrg Org3MSP

# Anchor Peer for Org4 on channel34
configtxgen -profile Channel34Profile -outputAnchorPeersUpdate ./channel-artifacts/Org4MSPanchors_ch34.tx -channelID channel34 -asOrg Org4MSP

# Anchor Peer for Org1 on channel13
configtxgen -profile Channel13Profile -outputAnchorPeersUpdate ./channel-artifacts/Org1MSPanchors_ch13.tx -channelID channel13 -asOrg Org1MSP

# Anchor Peer for Org3 on channel13
configtxgen -profile Channel13Profile -outputAnchorPeersUpdate ./channel-artifacts/Org3MSPanchors_ch13.tx -channelID channel13 -asOrg Org3MSP

echo "##########################################################"
echo "#######    All artifacts generated successfully    #######"
echo "##########################################################"
