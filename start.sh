#!/bin/bash
# Starts the payment service. Run inside a screen session:
#   screen -S payment-service
#   ./start.sh
# If the service stops on its own (a crash), it is started again after 60 s.
# Stop it for good by quitting the screen session (screen -S payment-service -X quit).
cd "$(dirname "$0")"
while true; do
    ./PaymentService 2>&1 | tee -a payment-service.log
    echo "$(date '+%Y-%m-%d %H:%M:%S') PaymentService stopped - starting again in 60 s" | tee -a payment-service.log
    sleep 60
done
