#!/bin/bash
set -e

# Update system and install Nginx
yum update -y && yum install -y nginx

# Enable and start Nginx
systemctl enable nginx
systemctl start nginx

# Function to fetch EC2 metadata (supports IMDSv2 and fallback to IMDSv1)
get_metadata() {
    local path=$1
    TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" \
        -H "X-aws-ec2-metadata-token-ttl-seconds: 21600" 2>/dev/null)
    
    if [ -n "$TOKEN" ]; then
        # IMDSv2
        curl -s -H "X-aws-ec2-metadata-token: $TOKEN" "http://169.254.169.254/latest/meta-data/$path"
    else
        # Fallback to IMDSv1
        curl -s "http://169.254.169.254/latest/meta-data/$path"
    fi
}

# Fetch instance metadata
PRIVATE_IP=$(get_metadata local-ipv4)
AZ=$(get_metadata placement/availability-zone)
INSTANCE_ID=$(get_metadata instance-id)
REGION=$(echo $AZ | sed 's/[a-z]$//')

# Generate HTML page
cat <<EOF > /usr/share/nginx/html/index.html
<html>
<head><meta http-equiv="refresh" content="5"><title>Instance Information</title></head>
<body>
<h1>Instance Information</h1>
<p><strong>Private IP:</strong> $PRIVATE_IP</p>
<p><strong>Availability Zone:</strong> $AZ</p>
<p><strong>Instance ID:</strong> $INSTANCE_ID</p>
<p><strong>Region:</strong> $REGION</p>
</body>
</html>
EOF

# Reload Nginx to apply changes
systemctl reload nginx
