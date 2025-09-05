#!/bin/bash

retrieve_sales(){
echo "$(date)" >> sales.txt
cards=("rtx3060" "rtx3070" "rtx3080" "rtx3090" "rx6700")

for card in "${cards[@]}"; do
    sales=$(curl -s "http://0.0.0.0:5000/$card")
    echo "$card:$sales" >> sales.txt
done

}

retrieve_sales
