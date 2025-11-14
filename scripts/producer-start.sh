#!/bin/bash
export KAFKA_HEAP_OPTS="-Xmx256M -Xms256M"
export KAFKA_JVM_PERFORMANCE_OPTS="-XX:+UnlockExperimentalVMOptions -XX:+UseG1GC -XX:MaxGCPauseMillis=20 -XX:InitiatingHeapOccupancyPercent=35"
$KAFKA_HOME/bin/kafka-console-producer.sh --bootstrap-server localhost:9092,localhost:9093,localhost:9094  --topic hello-from-producer
