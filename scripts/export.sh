#!/usr/bin/env bash
# export.sh — Export SQL Server tables to BCP data files
#
# Usage:
#   ./scripts/export.sh <server> <database> <username> <pass>
#
# Example:
#   ./scripts/export.sh localhost SampleDB sa MyP@ssw0rd

set -euo pipefail

SERVER="${1:?Usage: $0 <server> <database> <username> <pass>}"
DATABASE="${2:?}"
USERNAME="${3:?}"
DB_PASS="${4:?}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DATA_DIR="$SCRIPT_DIR/../data"
FORMAT_DIR="$SCRIPT_DIR/../format"

echo "Exporting Customers..."
bcp "${DATABASE}.dbo.Customers" out "${DATA_DIR}/customers.bcp" \
    -S "$SERVER" -U "$USERNAME" -P "$DB_PASS" \
    -f "${FORMAT_DIR}/customers.fmt"

echo "Exporting Orders..."
bcp "${DATABASE}.dbo.Orders" out "${DATA_DIR}/orders.bcp" \
    -S "$SERVER" -U "$USERNAME" -P "$DB_PASS" \
    -f "${FORMAT_DIR}/orders.fmt"

echo "Export complete. Files written to: $DATA_DIR"
