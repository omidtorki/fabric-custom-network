#!/bin/bash

# --- Create Org1 Identities ---
function createOrg1() {
  echo "--- Creating Identities for Org1 ---"
  mkdir -p organizations/peerOrganizations/org1.example.com/

  export FABRIC_CA_CLIENT_HOME=${PWD}/organizations/peerOrganizations/org1.example.com/

  fabric-ca-client enroll -u https://admin:adminpw@localhost:7054 --caname ca-org1 -M "${PWD}/organizations/peerOrganizations/org1.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"

  echo 'NodeOUs:
  Enable: true
  ClientOUIdentifier:
    Certificate: cacerts/localhost-7054-ca-org1.pem
    OrganizationalUnitIdentifier: client
  PeerOUIdentifier:
    Certificate: cacerts/localhost-7054-ca-org1.pem
    OrganizationalUnitIdentifier: peer
  AdminOUIdentifier:
    Certificate: cacerts/localhost-7054-ca-org1.pem
    OrganizationalUnitIdentifier: admin
  OrdererOUIdentifier:
    Certificate: cacerts/localhost-7054-ca-org1.pem
    OrganizationalUnitIdentifier: orderer' > "${PWD}/organizations/peerOrganizations/org1.example.com/msp/config.yaml"

  # Register Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client register --caname ca-org1 --id.name "peer${i}" --id.secret "peer${i}pw" --id.type peer --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
  done
  fabric-ca-client register --caname ca-org1 --id.name user1 --id.secret user1pw --id.type client --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
  fabric-ca-client register --caname ca-org1 --id.name org1admin --id.secret org1adminpw --id.type admin --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"

  # Enroll Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:7054" --caname ca-org1 -M "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org1.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/msp/config.yaml"
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:7054" --caname ca-org1 -M "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls" --enrollment.profile tls --csr.hosts "peer${i}.org1.example.com" --csr.hosts localhost --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/tlscacerts/"* "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/ca.crt"
    cp "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/signcerts/"* "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/server.crt"
    cp "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/keystore/"* "${PWD}/organizations/peerOrganizations/org1.example.com/peers/peer${i}.org1.example.com/tls/server.key"
  done
  fabric-ca-client enroll -u https://user1:user1pw@localhost:7054 --caname ca-org1 -M "${PWD}/organizations/peerOrganizations/org1.example.com/users/User1@org1.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org1.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org1.example.com/users/User1@org1.example.com/msp/config.yaml"
  fabric-ca-client enroll -u https://org1admin:org1adminpw@localhost:7054 --caname ca-org1 -M "${PWD}/organizations/peerOrganizations/org1.example.com/users/Admin@org1.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org1.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org1.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org1.example.com/users/Admin@org1.example.com/msp/config.yaml"
  # Copy the admin's signing cert to the org's MSP admincerts folder
  mkdir -p "${PWD}/organizations/peerOrganizations/org1.example.com/msp/admincerts"
  cp "${PWD}/organizations/peerOrganizations/org1.example.com/users/Admin@org1.example.com/msp/signcerts/cert.pem" "${PWD}/organizations/peerOrganizations/org1.example.com/msp/admincerts/org1-admin-cert.pem"
}

# --- Create Org2 Identities ---
function createOrg2() {
  echo "--- Creating Identities for Org2 ---"
  mkdir -p organizations/peerOrganizations/org2.example.com/

  export FABRIC_CA_CLIENT_HOME=${PWD}/organizations/peerOrganizations/org2.example.com/

  fabric-ca-client enroll -u https://admin:adminpw@localhost:8054 --caname ca-org2 -M "${PWD}/organizations/peerOrganizations/org2.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"

  echo 'NodeOUs:
  Enable: true
  ClientOUIdentifier:
    Certificate: cacerts/localhost-8054-ca-org2.pem
    OrganizationalUnitIdentifier: client
  PeerOUIdentifier:
    Certificate: cacerts/localhost-8054-ca-org2.pem
    OrganizationalUnitIdentifier: peer
  AdminOUIdentifier:
    Certificate: cacerts/localhost-8054-ca-org2.pem
    OrganizationalUnitIdentifier: admin
  OrdererOUIdentifier:
    Certificate: cacerts/localhost-8054-ca-org2.pem
    OrganizationalUnitIdentifier: orderer' > "${PWD}/organizations/peerOrganizations/org2.example.com/msp/config.yaml"

  # Register Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client register --caname ca-org2 --id.name "peer${i}" --id.secret "peer${i}pw" --id.type peer --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
  done
  fabric-ca-client register --caname ca-org2 --id.name user1 --id.secret user1pw --id.type client --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
  fabric-ca-client register --caname ca-org2 --id.name org2admin --id.secret org2adminpw --id.type admin --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"

  # Enroll Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:8054" --caname ca-org2 -M "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org2.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/msp/config.yaml"
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:8054" --caname ca-org2 -M "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls" --enrollment.profile tls --csr.hosts "peer${i}.org2.example.com" --csr.hosts localhost --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/tlscacerts/"* "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/ca.crt"
    cp "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/signcerts/"* "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/server.crt"
    cp "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/keystore/"* "${PWD}/organizations/peerOrganizations/org2.example.com/peers/peer${i}.org2.example.com/tls/server.key"
  done
  fabric-ca-client enroll -u https://user1:user1pw@localhost:8054 --caname ca-org2 -M "${PWD}/organizations/peerOrganizations/org2.example.com/users/User1@org2.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org2.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org2.example.com/users/User1@org2.example.com/msp/config.yaml"
  fabric-ca-client enroll -u https://org2admin:org2adminpw@localhost:8054 --caname ca-org2 -M "${PWD}/organizations/peerOrganizations/org2.example.com/users/Admin@org2.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org2.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org2.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org2.example.com/users/Admin@org2.example.com/msp/config.yaml"
  # Copy the admin's signing cert to the org's MSP admincerts folder
  mkdir -p "${PWD}/organizations/peerOrganizations/org2.example.com/msp/admincerts"
  cp "${PWD}/organizations/peerOrganizations/org2.example.com/users/Admin@org2.example.com/msp/signcerts/cert.pem" "${PWD}/organizations/peerOrganizations/org2.example.com/msp/admincerts/org2-admin-cert.pem"
}


# --- Create Org3 Identities ---
function createOrg3() {
  echo "--- Creating Identities for Org3 ---"
  mkdir -p organizations/peerOrganizations/org3.example.com/

  export FABRIC_CA_CLIENT_HOME=${PWD}/organizations/peerOrganizations/org3.example.com/

  fabric-ca-client enroll -u https://admin:adminpw@localhost:9054 --caname ca-org3 -M "${PWD}/organizations/peerOrganizations/org3.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"

  echo 'NodeOUs:
  Enable: true
  ClientOUIdentifier:
    Certificate: cacerts/localhost-9054-ca-org3.pem
    OrganizationalUnitIdentifier: client
  PeerOUIdentifier:
    Certificate: cacerts/localhost-9054-ca-org3.pem
    OrganizationalUnitIdentifier: peer
  AdminOUIdentifier:
    Certificate: cacerts/localhost-9054-ca-org3.pem
    OrganizationalUnitIdentifier: admin
  OrdererOUIdentifier:
    Certificate: cacerts/localhost-9054-ca-org3.pem
    OrganizationalUnitIdentifier: orderer' > "${PWD}/organizations/peerOrganizations/org3.example.com/msp/config.yaml"

  # Register Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client register --caname ca-org3 --id.name "peer${i}" --id.secret "peer${i}pw" --id.type peer --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
  done
  fabric-ca-client register --caname ca-org3 --id.name user1 --id.secret user1pw --id.type client --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
  fabric-ca-client register --caname ca-org3 --id.name org3admin --id.secret org3adminpw --id.type admin --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"

  # Enroll Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:9054" --caname ca-org3 -M "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org3.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/msp/config.yaml"
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:9054" --caname ca-org3 -M "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls" --enrollment.profile tls --csr.hosts "peer${i}.org3.example.com" --csr.hosts localhost --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/tlscacerts/"* "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/ca.crt"
    cp "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/signcerts/"* "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/server.crt"
    cp "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/keystore/"* "${PWD}/organizations/peerOrganizations/org3.example.com/peers/peer${i}.org3.example.com/tls/server.key"
  done
  fabric-ca-client enroll -u https://user1:user1pw@localhost:9054 --caname ca-org3 -M "${PWD}/organizations/peerOrganizations/org3.example.com/users/User1@org3.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org3.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org3.example.com/users/User1@org3.example.com/msp/config.yaml"
  fabric-ca-client enroll -u https://org3admin:org3adminpw@localhost:9054 --caname ca-org3 -M "${PWD}/organizations/peerOrganizations/org3.example.com/users/Admin@org3.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org3.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org3.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org3.example.com/users/Admin@org3.example.com/msp/config.yaml"
  # Copy the admin's signing cert to the org's MSP admincerts folder
  mkdir -p "${PWD}/organizations/peerOrganizations/org3.example.com/msp/admincerts"
  cp "${PWD}/organizations/peerOrganizations/org3.example.com/users/Admin@org3.example.com/msp/signcerts/cert.pem" "${PWD}/organizations/peerOrganizations/org3.example.com/msp/admincerts/org3-admin-cert.pem"
}

# --- Create Org4 Identities ---
function createOrg4() {
  echo "--- Creating Identities for Org4 ---"
  mkdir -p organizations/peerOrganizations/org4.example.com/

  export FABRIC_CA_CLIENT_HOME=${PWD}/organizations/peerOrganizations/org4.example.com/

  fabric-ca-client enroll -u https://admin:adminpw@localhost:10054 --caname ca-org4 -M "${PWD}/organizations/peerOrganizations/org4.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"

  echo 'NodeOUs:
  Enable: true
  ClientOUIdentifier:
    Certificate: cacerts/localhost-10054-ca-org4.pem
    OrganizationalUnitIdentifier: client
  PeerOUIdentifier:
    Certificate: cacerts/localhost-10054-ca-org4.pem
    OrganizationalUnitIdentifier: peer
  AdminOUIdentifier:
    Certificate: cacerts/localhost-10054-ca-org4.pem
    OrganizationalUnitIdentifier: admin
  OrdererOUIdentifier:
    Certificate: cacerts/localhost-10054-ca-org4.pem
    OrganizationalUnitIdentifier: orderer' > "${PWD}/organizations/peerOrganizations/org4.example.com/msp/config.yaml"

  # Register Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client register --caname ca-org4 --id.name "peer${i}" --id.secret "peer${i}pw" --id.type peer --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
  done
  fabric-ca-client register --caname ca-org4 --id.name user1 --id.secret user1pw --id.type client --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
  fabric-ca-client register --caname ca-org4 --id.name org4admin --id.secret org4adminpw --id.type admin --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"

  # Enroll Peers, User, and Admin
  for i in {0..4}; do
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:10054" --caname ca-org4 -M "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org4.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/msp/config.yaml"
    fabric-ca-client enroll -u "https://peer${i}:peer${i}pw@localhost:10054" --caname ca-org4 -M "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls" --enrollment.profile tls --csr.hosts "peer${i}.org4.example.com" --csr.hosts localhost --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
    cp "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/tlscacerts/"* "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/ca.crt"
    cp "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/signcerts/"* "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/server.crt"
    cp "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/keystore/"* "${PWD}/organizations/peerOrganizations/org4.example.com/peers/peer${i}.org4.example.com/tls/server.key"
  done
  fabric-ca-client enroll -u https://user1:user1pw@localhost:10054 --caname ca-org4 -M "${PWD}/organizations/peerOrganizations/org4.example.com/users/User1@org4.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org4.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org4.example.com/users/User1@org4.example.com/msp/config.yaml"
  fabric-ca-client enroll -u https://org4admin:org4adminpw@localhost:10054 --caname ca-org4 -M "${PWD}/organizations/peerOrganizations/org4.example.com/users/Admin@org4.example.com/msp" --tls.certfiles "${PWD}/organizations/peerOrganizations/org4.example.com/ca-cert.pem"
  cp "${PWD}/organizations/peerOrganizations/org4.example.com/msp/config.yaml" "${PWD}/organizations/peerOrganizations/org4.example.com/users/Admin@org4.example.com/msp/config.yaml"
  # Copy the admin's signing cert to the org's MSP admincerts folder
  mkdir -p "${PWD}/organizations/peerOrganizations/org4.example.com/msp/admincerts"
  cp "${PWD}/organizations/peerOrganizations/org4.example.com/users/Admin@org4.example.com/msp/signcerts/cert.pem" "${PWD}/organizations/peerOrganizations/org4.example.com/msp/admincerts/org4-admin-cert.pem"
}


# --- Create Orderer Org Identities ---
function createOrderer() {
  echo "--- Creating Identities for Orderer Org ---"
  mkdir -p organizations/ordererOrganizations/example.com/

  export FABRIC_CA_CLIENT_HOME=${PWD}/organizations/ordererOrganizations/example.com/

  fabric-ca-client enroll -u https://admin:adminpw@localhost:11054 --caname ca-orderer -M "${PWD}/organizations/ordererOrganizations/example.com/msp" --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"

  echo 'NodeOUs:
  Enable: true
  ClientOUIdentifier:
    Certificate: cacerts/localhost-11054-ca-orderer.pem
    OrganizationalUnitIdentifier: client
  PeerOUIdentifier:
    Certificate: cacerts/localhost-11054-ca-orderer.pem
    OrganizationalUnitIdentifier: peer
  AdminOUIdentifier:
    Certificate: cacerts/localhost-11054-ca-orderer.pem
    OrganizationalUnitIdentifier: admin
  OrdererOUIdentifier:
    Certificate: cacerts/localhost-11054-ca-orderer.pem
    OrganizationalUnitIdentifier: orderer' > "${PWD}/organizations/ordererOrganizations/example.com/msp/config.yaml"

  # Register Orderers and Admin
  for i in {0..3}; do
    fabric-ca-client register --caname ca-orderer --id.name "orderer${i}" --id.secret "orderer${i}pw" --id.type orderer --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"
  done
  fabric-ca-client register --caname ca-orderer --id.name ordererAdmin --id.secret ordererAdminpw --id.type admin --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"

  # Enroll Orderers and Admin
  for i in {0..3}; do
    fabric-ca-client enroll -u "https://orderer${i}:orderer${i}pw@localhost:11054" --caname ca-orderer -M "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/msp" --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"
    cp "${PWD}/organizations/ordererOrganizations/example.com/msp/config.yaml" "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/msp/config.yaml"
    fabric-ca-client enroll -u "https://orderer${i}:orderer${i}pw@localhost:11054" --caname ca-orderer -M "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls" --enrollment.profile tls --csr.hosts "orderer${i}.example.com" --csr.hosts localhost --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"
    cp "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/tlscacerts/"* "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/ca.crt"
    cp "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/signcerts/"* "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/server.crt"
    cp "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/keystore/"* "${PWD}/organizations/ordererOrganizations/example.com/orderers/orderer${i}.example.com/tls/server.key"
  done
  fabric-ca-client enroll -u https://ordererAdmin:ordererAdminpw@localhost:11054 --caname ca-orderer -M "${PWD}/organizations/ordererOrganizations/example.com/users/Admin@example.com/msp" --tls.certfiles "${PWD}/organizations/ordererOrganizations/example.com/ca-cert.pem"
  cp "${PWD}/organizations/ordererOrganizations/example.com/msp/config.yaml" "${PWD}/organizations/ordererOrganizations/example.com/users/Admin@example.com/msp/config.yaml"
  # Copy the admin's signing cert to the orderer org's MSP admincerts folder
  mkdir -p "${PWD}/organizations/ordererOrganizations/example.com/msp/admincerts"
  cp "${PWD}/organizations/ordererOrganizations/example.com/users/Admin@example.com/msp/signcerts/cert.pem" "${PWD}/organizations/ordererOrganizations/example.com/msp/admincerts/orderer-admin-cert.pem"
}

# --- Main script execution ---
echo "--- Creating Org1 identities ---"
createOrg1

echo "--- Creating Org2 identities ---"
createOrg2

echo "--- Creating Org3 identities ---"
createOrg3

echo "--- Creating Org4 identities ---"
createOrg4

echo "--- Creating Orderer Org identities ---"
createOrderer

echo "--- All identities created successfully ---"