#!/bin/bash
> all.md

# 按顺序合并所有 md
for i in {16644..16736}; do
  if [ -f "docs/$i.md" ]; then
    #echo "=== 合并 $i.md ===" >> all.md
    cat "docs/$i.md" >> all.md
    echo -e "\n\n----\n\n" >> all.md
  fi
done

echo "✅ 合并完成！所有内容已保存到 all.md"