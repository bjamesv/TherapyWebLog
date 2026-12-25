# Script to host a simple copy of TherapyWebLog for offline local use.
sudo sh -c 'curl -fsSL https://raw.githubusercontent.com/bjamesv/TherapyWebLog/refs/heads/main/ledger.html -o /tmp/ledger.html && cd /tmp && python3 -m http.server 9999 --bind 0.0.0.0'
