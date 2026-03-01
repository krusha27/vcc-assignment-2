# Configurations
## Start server on your VM
- Execute command: sudo sh server.sh (This will install node and start server at port 80)

## Test Autoscaling
NOTE: These commands are to be run on the VM where your server is running
- Step 1: Execute command: sudo apt-get install stress -y
- Step 2: Execute command: stress -c 2 -t 600
