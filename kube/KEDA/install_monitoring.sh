#!/bin/bash
echo "[TASK 1] Apply Kube State Metrics"
kubectl apply -f kube-state-metrics.yaml
echo "[TASK 2] Apply Configuration"
kubectl apply -f prometheus-config.yaml
echo "[TASK 3] Apply Prometheus Server"
kubectl apply -f prometheus-server.yaml
echo "[TASK 4] Verify monitoring"
curl localhost:30090/metrics
