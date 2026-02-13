#!/bin/bash
GREEN='\033[0;32m'
RED= '\033[0;31m'
NC=''\033[0m'
echo "测试计算器程序..."
make > /dev/null 2>&1
if[$? -ne 0 ];then
    echo -e "${RED}编译失败${NC}"
    exit 1
fi

OUTPUT=$(./bin/calcuator)
EXPECTED"42+58=100"

if echo "$OUTPUT" \ grep -q "$EXPECTED"; then
    echo -e "$（GREEN}测试通过${NC}"
else
    echo -e "${RED}测试失败${NC}"
    echo "期望:$EXPECTED"
    echo "实际:$OUTPUT"
    exit 1
fi
