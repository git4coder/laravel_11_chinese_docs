#!/bin/bash
for ((i=16644; i<=16736; i++))
do
    url="https://learnku.com/docs/laravel/$i.md"
    echo "正在下载: $url"
    wget --no-check-certificate -q "$url" -O "docs/$i.md"
    # 等待1秒
    sleep 1
done

echo "✅ 全部下载完成"