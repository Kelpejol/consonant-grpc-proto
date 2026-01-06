#!/bin/bash
# scripts/generate.sh - Generate TypeScript code from proto files
# This script uses ts-proto to generate type-safe TypeScript code

set -e

echo "🔧 Generating TypeScript code from proto files..."

# Colors for output
GREEN='\033[0.32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Check if protoc is installed
if ! command -v protoc &> /dev/null; then
    echo -e "${RED}❌ Error: protoc not found${NC}"
    echo ""
    echo "Install protoc:"
    echo "  macOS:   brew install protobuf"
    echo "  Linux:   apt install -y protobuf-compiler"
    echo "  Windows: choco install protoc"
    echo ""
    echo "Or download from: https://github.com/protocolbuffers/protobuf/releases"
    exit 1
fi

# Check protoc version
PROTOC_VERSION=$(protoc --version | grep -oE '[0-9]+\.[0-9]+' | head -1)
REQUIRED_VERSION="3.0"
if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PROTOC_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
    echo -e "${RED}❌ Error: protoc version must be >= $REQUIRED_VERSION${NC}"
    echo "Current version: $(protoc --version)"
    exit 1
fi

echo -e "${GREEN}✓${NC} Found protoc $(protoc --version)"

# Clean previous generated code
echo "🧹 Cleaning previous generated code..."
rm -rf src/generated
mkdir -p src/generated

# Generate TypeScript code using ts-proto
echo "⚡ Generating TypeScript code with ts-proto..."

# Note: ts-proto is run via protoc plugin
# The plugin is automatically installed with ts-proto npm package
npx protoc \
  --plugin=node_modules/.bin/protoc-gen-ts_proto \
  --ts_proto_out=src/generated \
  --ts_proto_opt=esModuleInterop=true \
  --ts_proto_opt=importSuffix=.js \
  --ts_proto_opt=outputServices=grpc-js \
  --ts_proto_opt=useOptionals=messages \
  --ts_proto_opt=useDate=timestamp \
  --ts_proto_opt=forceLong=bigint \
  --ts_proto_opt=useExactTypes=false \
  --ts_proto_opt=stringEnums=true \
  --ts_proto_opt=exportCommonSymbols=false \
  --ts_proto_opt=outputClientImpl=false \
  --ts_proto_opt=addGrpcMetadata=true \
  --proto_path=proto \
  proto/v1/*.proto

if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Code generation failed${NC}"
    exit 1
fi

echo -e "${GREEN}✓${NC} TypeScript code generated successfully"

# Count generated files
FILE_COUNT=$(find src/generated -name "*.ts" | wc -l)
echo "📝 Generated $FILE_COUNT TypeScript files"

# List generated files
echo ""
echo "Generated files:"
find src/generated -name "*.ts" | sed 's|^|  - |'

echo ""
echo -e "${GREEN}✅ Code generation complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Run 'npm run build' to compile TypeScript"
echo "  2. Run 'npm publish' to publish to npm"