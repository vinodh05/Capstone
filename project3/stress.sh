sudo yum install -y stress-ng
stress-ng --cpu 0 --timeout 300s --metrics-brief
