#!/bin/bash
export KAFKA_HEAP_OPTS="-Xmx512M -Xms512M"
export KAFKA_JVM_PERFORMANCE_OPTS="-XX:+UnlockExperimentalVMOptions -XX:+UseG1GC -XX:MaxGCPauseMillis=20 -XX:InitiatingHeapOccupancyPercent=35"
$KAFKA_HOME/bin/kafka-server-start.sh $KAFKA_HOME/config/server-1.properties
