#!/bin/bash
echo "Vérification de la disponibilité du service..."
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8085/students)
if [ "$RESPONSE" == "200" ]; then
  echo "Service disponible - HTTP $RESPONSE"
else
  echo "Service indisponible - HTTP $RESPONSE"
fi
