cat semgrep-report.json | jq '.results[] | {check_id, path, start, extra}'

cat leaks.txt

docker run opensecurity/njsscan .