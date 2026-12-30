#!/usr/bin/env bash
# نشر الموقع على GitHub Pages.
# الاستخدام:  GITHUB_TOKEN=xxxx ./deploy.sh
# التوكن يحتاج صلاحية "Contents: Read and write" على مستودع hossam-elmasry.github.io
set -euo pipefail
REPO="hossam-elmasry/hossam-elmasry.github.io"
TOKEN="${GITHUB_TOKEN:?ضع توكن GitHub في المتغير GITHUB_TOKEN}"
cd "$(dirname "$0")"

git init -q
git add -A
git -c user.name="Hossam Elmasry" -c user.email="hossam.elmasry033@gmail.com" \
    commit -m "علم ينتفع به: إعادة بناء الصفحة" || echo "لا تغييرات جديدة"
git branch -M main

# الدفع بالتوكن دون تخزينه في إعدادات المستودع
git push --force "https://x-access-token:${TOKEN}@github.com/${REPO}.git" main:main

echo "تم الدفع. الصفحة تتحدث عادة خلال دقيقة: https://hossam-elmasry.github.io/"
