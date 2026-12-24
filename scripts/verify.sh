#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p .build/cache
swiftc -module-cache-path .build/cache TihiHeroj/Models/ReportViolence.swift \
  TihiHeroj/Models/ReporterContact.swift Tests/main.swift -o .build/report-tests
.build/report-tests
