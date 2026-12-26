#!/bin/bash
set -e

mongosh --quiet \
  --username "$MONGO_INITDB_ROOT_USERNAME" \
  --password "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase "admin" <<EOF
const catalogDb = db.getSiblingDB('catalog');
catalogDb.createUser({
  user: '$CATALOG_MONGO_USERNAME',
  pwd: '$CATALOG_MONGO_PASSWORD',
  roles: [{ role: 'readWrite', db: 'catalog' }]
});
EOF
