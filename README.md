# BCPFilesRepo

A repository of SQL Server BCP (Bulk Copy Program) data files and format files for bulk import/export operations.

## Overview

This repository contains:

- **`data/`** — BCP data files (`.bcp`) containing tab-delimited or native-format bulk data
- **`format/`** — BCP format files (`.fmt` and `.xml`) describing the structure of data files
- **`scripts/`** — Example shell and SQL scripts for running `bcp` import/export commands

## Prerequisites

- SQL Server (2016 or later) or Azure SQL Database
- `bcp` utility installed (ships with SQL Server or available via [mssql-tools](https://docs.microsoft.com/en-us/sql/linux/sql-server-linux-setup-tools))

## Usage

### Export data to a BCP file

```bash
bcp <database>.<schema>.<table> out data/<table>.bcp \
    -S <server> -U <username> -P <password> \
    -f format/<table>.fmt
```

### Import data from a BCP file

```bash
bcp <database>.<schema>.<table> in data/<table>.bcp \
    -S <server> -U <username> -P <password> \
    -f format/<table>.fmt
```

### Use an XML format file

```bash
bcp <database>.<schema>.<table> in data/<table>.bcp \
    -S <server> -U <username> -P <password> \
    -f format/<table>.xml
```

## File Structure

```
BCPFilesRepo/
├── data/
│   ├── customers.bcp        # Sample Customers table data
│   └── orders.bcp           # Sample Orders table data
├── format/
│   ├── customers.fmt        # Non-XML format file for Customers
│   ├── customers.xml        # XML format file for Customers
│   ├── orders.fmt           # Non-XML format file for Orders
│   └── orders.xml           # XML format file for Orders
└── scripts/
    ├── export.sh            # Example export script
    └── import.sh            # Example import script
```

## Format File Reference

- **Non-XML format files** (`.fmt`): Traditional format supported by all `bcp` versions.
- **XML format files** (`.xml`): Recommended for new deployments; supports more data type options.

For more information see the [Microsoft BCP documentation](https://docs.microsoft.com/en-us/sql/tools/bcp-utility).
