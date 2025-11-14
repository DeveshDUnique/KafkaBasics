#!/bin/bash
export KAFKA_HEAP_OPTS="-Xmx512M -Xms512M"
export KAFKA_JVM_PERFORMANCE_OPTS="-XX:+UnlockExperimentalVMOptions -XX:+UseG1GC -XX:MaxGCPauseMillis=20 -XX:InitiatingHeapOccupancyPercent=35"
$KAFKA_HOME/bin/kafka-console-consumer.sh --bootstrap-server localhost:9092,localhost:9093,localhost:9094 --topic hello-from-producer --from-beginning --consumer-property metadata.max.age.ms=10000 --consumer-property session.timeout.ms=10000 --consumer-property heartbeat.interval.ms=3000 --consumer-property reconnect.backoff.ms=500 --consumer-property request.timeout.ms=15000
