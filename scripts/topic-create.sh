#!/bin/bash
export KAFKA_HEAP_OPTS="-Xmx512M -Xms512M"
export KAFKA_JVM_PERFORMANCE_OPTS="-XX:+UnlockExperimentalVMOptions -XX:+UseG1GC -XX:MaxGCPauseMillis=20 -XX:InitiatingHeapOccupancyPercent=35"

# Delete existing topic (if exists)
$KAFKA_HOME/bin/kafka-topics.sh --delete --topic hello-from-producer --bootstrap-server localhost:9092,localhost:9093,localhost:9094

# Wait a moment for deletion
sleep 3

# Create topic with 3-broker setup
$KAFKA_HOME/bin/kafka-topics.sh --create --topic hello-from-producer --bootstrap-server localhost:9092,localhost:9093,localhost:9094 --partitions 5 --replication-factor 3 --config min.insync.replicas=2

