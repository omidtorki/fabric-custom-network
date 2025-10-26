#!/bin/bash

# This script creates all channels and joins peers to them.

# Import utils
. scripts/utils.sh

# --- Channel 12 ---
CHANNEL_NAME="channel12"
echo "================================================="
echo "Creating channel: ${CHANNEL_NAME}"
echo "================================================="
createChannel 1 "Channel12Profile" ${CHANNEL_NAME}

echo "================================================="
echo "Joining peers to channel: ${CHANNEL_NAME}"
echo "================================================="
joinChannel 1 0 ${CHANNEL_NAME}; joinChannel 1 1 ${CHANNEL_NAME}; joinChannel 1 2 ${CHANNEL_NAME}; joinChannel 1 3 ${CHANNEL_NAME}; joinChannel 1 4 ${CHANNEL_NAME}
joinChannel 2 0 ${CHANNEL_NAME}; joinChannel 2 1 ${CHANNEL_NAME}; joinChannel 2 2 ${CHANNEL_NAME}; joinChannel 2 3 ${CHANNEL_NAME}; joinChannel 2 4 ${CHANNEL_NAME}

echo "================================================="
echo "Setting anchor peers for: ${CHANNEL_NAME}"
echo "================================================="
setAnchorPeer 1 0 "ch12" # Anchor peer update tx file for channel12 is Org1MSPanchors_ch12.tx
setAnchorPeer 2 0 "ch12" # Anchor peer update tx file for channel12 is Org2MSPanchors_ch12.tx

# --- Channel 34 ---
CHANNEL_NAME="channel34"
echo "================================================="
echo "Creating channel: ${CHANNEL_NAME}"
echo "================================================="
createChannel 3 "Channel34Profile" ${CHANNEL_NAME}

echo "================================================="
echo "Joining peers to channel: ${CHANNEL_NAME}"
echo "================================================="
joinChannel 3 0 ${CHANNEL_NAME}; joinChannel 3 1 ${CHANNEL_NAME}; joinChannel 3 2 ${CHANNEL_NAME}; joinChannel 3 3 ${CHANNEL_NAME}; joinChannel 3 4 ${CHANNEL_NAME}
joinChannel 4 0 ${CHANNEL_NAME}; joinChannel 4 1 ${CHANNEL_NAME}; joinChannel 4 2 ${CHANNEL_NAME}; joinChannel 4 3 ${CHANNEL_NAME}; joinChannel 4 4 ${CHANNEL_NAME}

echo "================================================="
echo "Setting anchor peers for: ${CHANNEL_NAME}"
echo "================================================="
setAnchorPeer 3 0 "ch34" # Anchor peer update tx file for channel34 is Org3MSPanchors_ch34.tx
setAnchorPeer 4 0 "ch34" # Anchor peer update tx file for channel34 is Org4MSPanchors_ch34.tx

# --- Channel 13 ---
CHANNEL_NAME="channel13"
echo "================================================="
echo "Creating channel: ${CHANNEL_NAME}"
echo "================================================="
createChannel 1 "Channel13Profile" ${CHANNEL_NAME}

echo "================================================="
echo "Joining peers to channel: ${CHANNEL_NAME}"
echo "================================================="
joinChannel 1 0 ${CHANNEL_NAME}; joinChannel 1 1 ${CHANNEL_NAME}; joinChannel 1 2 ${CHANNEL_NAME}; joinChannel 1 3 ${CHANNEL_NAME}; joinChannel 1 4 ${CHANNEL_NAME}
joinChannel 3 0 ${CHANNEL_NAME}; joinChannel 3 1 ${CHANNEL_NAME}; joinChannel 3 2 ${CHANNEL_NAME}; joinChannel 3 3 ${CHANNEL_NAME}; joinChannel 3 4 ${CHANNEL_NAME}

echo "================================================="
echo "Setting anchor peers for: ${CHANNEL_NAME}"
echo "================================================="
setAnchorPeer 1 0 "ch13" # Anchor peer update tx file for channel13 is Org1MSPanchors_ch13.tx
setAnchorPeer 3 0 "ch13" # Anchor peer update tx file for channel13 is Org3MSPanchors_ch13.tx

echo "================================================="
echo "All channels created and peers joined successfully"
echo "================================================="
