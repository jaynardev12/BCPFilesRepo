#!/usr/bin/env bash
# import.sh — Import BCP data files into SQL Server tables
#
# Usage:
#   ./scripts/import.sh <server> <database> <username> <pass>
#
# Example:
#   ./scripts/import.sh localhost SampleDB sa MyP@ssw0rd

set -euo pipefail

SERVER="${1:?Usage: $0 <server> <database> <username> <pass>}"
DATABASE="${2:?}"
USERNAME="${3:?}"
DB_PASS="${4:?}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$SCRIPT_DIR/../data"
FORMAT_DIR="$SCRIPT_DIR/../format"

echo "Importing Customers..."
bcp "${DATABASE}.dbo.Customers" in "${DATA_DIR}/customers.bcp" \
    -S "$SERVER" -U "$USERNAME" -P "$DB_PASS" \
    -f "${FORMAT_DIR}/customers.fmt"

echo "Importing Orders..."
bcp "${DATABASE}.dbo.Orders" in "${DATA_DIR}/orders.bcp" \
    -S "$SERVER" -U "$USERNAME" -P "$DB_PASS" \
    -f "${FORMAT_DIR}/orders.fmt"

echo "Import complete."
