# PROGRAM2 - Multiple Records to File

## What It Does
PROGRAM2 writes 5 customer records to a sequential file. Each record contains an account ID, account number, name, and balance.

## Execution Order
1. **TSTCOMP2.jcl** - Compiles and link-edits PROGRAM2.cob into the loadlib
2. **TSTJOB2.jcl** - Runs PROGRAM2 to write 5 records to WEEK3.DEV.FILE

## Source Files
- **PROGRAM2.cob** - COBOL program that creates and writes the records
- **TSTCOMP2.jcl** - Compilation JCL
- **TSTJOB2.jcl** - Execution JCL with toggle to start fresh or append

## Output
Records are written to: `WEEK3.DEV.FILE`

Record format (88 characters):
- Columns 1-2: Record ID (AA)
- Columns 3-12: Account Number (1-5)
- Columns 13-37: First Name
- Columns 38-62: Last Name
- Columns 63-88: Account Balance

## SOURCE:
- https://youtu.be/qtxqq8LxS1A