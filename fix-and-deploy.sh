#!/bin/bash
echo "🔧 Correction et déploiement Kubernetes..."
echo ""

# Corrige le fichier
if grep -n "namespace: devops" k8s/mysql-deployment.yaml | wc -l | grep -q "2"; then
  echo "Correction du fichier mysql-deployment.yaml..."
  sed -i '/metadata:/{n;n;s/.*namespace: devops.*//}' k8s/mysql-deployment.yaml
fi

# Vérifie la syntaxe
echo "Vérification syntaxe..."
kubectl apply -f k8s/ --dry-run=client && echo "✅ Syntaxe OK" || echo "❌ Erreur de syntaxe"

# Déploie
echo -e "\n🚀 Déploiement..."
kubectl apply -f k8s/

# Attend
echo -e "\n⏳ Attente démarrage..."
sleep 20

# Résultat
echo -e "\n📊 RÉSULTAT :"
kubectl get all -n devops

echo -e "\n✅ Terminé !"
