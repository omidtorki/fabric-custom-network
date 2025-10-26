#!/bin/bash

# This script contains utility functions for channel operations.

# Set global variables
ORDERER_CA=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/ordererOrganizations/example.com/ca-cert.pem
ORDERER_ADMIN_TLS_SIGN_CERT=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/ordererOrganizations/example.com/orderers/orderer0.example.com/tls/server.crt
ORDERER_ADMIN_TLS_PRIVATE_KEY=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/ordererOrganizations/example.com/orderers/orderer0.example.com/tls/server.key

# Function to set environment variables for a specific peer
setGlobals() {
  local USING_ORG=$1
  local PEER_NUM=$2
  echo "Using organization ${USING_ORG} and peer ${PEER_NUM}"

  # Calculate the port based on ORG and PEER_NUM
  local ORG1_BASE_PORT=7051
  local ORG2_BASE_PORT=9051
  local ORG3_BASE_PORT=11051
  local ORG4_BASE_PORT=13051
  
  if [ $USING_ORG -eq 1 ]; then
    local PEER_PORT=$((ORG1_BASE_PORT + PEER_NUM * 100))
    export CORE_PEER_LOCALMSPID="Org1MSP"
    export CORE_PEER_TLS_ROOTCERT_FILE=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org1.example.com/peers/peer${PEER_NUM}.org1.example.com/tls/ca.crt
    export CORE_PEER_MSPCONFIGPATH=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org1.example.com/users/Admin@org1.example.com/msp
    export CORE_PEER_ADDRESS="peer${PEER_NUM}.org1.example.com:${PEER_PORT}"
  elif [ $USING_ORG -eq 2 ]; then
    local PEER_PORT=$((ORG2_BASE_PORT + PEER_NUM * 100))
    export CORE_PEER_LOCALMSPID="Org2MSP"
    export CORE_PEER_TLS_ROOTCERT_FILE=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org2.example.com/peers/peer${PEER_NUM}.org2.example.com/tls/ca.crt
    export CORE_PEER_MSPCONFIGPATH=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org2.example.com/users/Admin@org2.example.com/msp
    export CORE_PEER_ADDRESS="peer${PEER_NUM}.org2.example.com:${PEER_PORT}"
  elif [ $USING_ORG -eq 3 ]; then
    local PEER_PORT=$((ORG3_BASE_PORT + PEER_NUM * 100))
    export CORE_PEER_LOCALMSPID="Org3MSP"
    export CORE_PEER_TLS_ROOTCERT_FILE=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org3.example.com/peers/peer${PEER_NUM}.org3.example.com/tls/ca.crt
    export CORE_PEER_MSPCONFIGPATH=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org3.example.com/users/Admin@org3.example.com/msp
    export CORE_PEER_ADDRESS="peer${PEER_NUM}.org3.example.com:${PEER_PORT}"
  elif [ $USING_ORG -eq 4 ]; then
    local PEER_PORT=$((ORG4_BASE_PORT + PEER_NUM * 100))
    export CORE_PEER_LOCALMSPID="Org4MSP"
    export CORE_PEER_TLS_ROOTCERT_FILE=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org4.example.com/peers/peer${PEER_NUM}.org4.example.com/tls/ca.crt
    export CORE_PEER_MSPCONFIGPATH=/opt/gopath/src/github.com/hyperledger/fabric/peer/organizations/peerOrganizations/org4.example.com/users/Admin@org4.example.com/msp
    export CORE_PEER_ADDRESS="peer${PEER_NUM}.org4.example.com:${PEER_PORT}"
  else
    echo "================== ERROR !!! ORG Unknown =================="
  fi
}
# Function to create a channel
createChannel() {
  local ORG=$1
  local PROFILE=$2
  local CHANNEL_NAME=$3
  
  setGlobals $ORG 0
  
  peer channel create -o orderer0.example.com:7050 -c $CHANNEL_NAME \
  --ordererTLSHostnameOverride orderer0.example.com \
  -f ./channel-artifacts/${CHANNEL_NAME}.tx --outputBlock ./channel-artifacts/${CHANNEL_NAME}.block \
  --tls --cafile $ORDERER_CA
}

# Function to join a peer to a channel
joinChannel() {
  local ORG=$1
  local PEER_NUM=$2
  local CHANNEL_NAME=$3
  
  setGlobals $ORG $PEER_NUM
  
  peer channel join -b ./channel-artifacts/${CHANNEL_NAME}.block
}

# Function to set an anchor peer
setAnchorPeer() {
  local ORG=$1
  local PEER_NUM=$2
  local CHANNEL_NAME=$3
  
  setGlobals $ORG $PEER_NUM
  
  peer channel update -o orderer0.example.com:7050 --ordererTLSHostnameOverride orderer0.example.com \
  -c $CHANNEL_NAME -f ./channel-artifacts/Org${ORG}MSPanchors_${CHANNEL_NAME}.tx \
  --tls --cafile $ORDERER_CA
}