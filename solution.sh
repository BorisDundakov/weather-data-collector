# The sequence of commands to bring up our environment and application for the kubernetes cluster

# 0.1 authenticate to the cluster using the kubeconfig file
kubectl --kubeconfig=kubernetes/kubeconfig.yaml config use-context kubernetes-admin@kubernetes
# 0.2 kubeconfig set-context --current --namespace=app-namespace


# 1. Create the namespace for the application
kubectl apply -f kubernetes/namespaces/app-namespace.yaml

# 2. Create the secrets for the application
kubectl apply -f kubernetes/secrets/mongo-secrets.yaml
kubectl apply -f kubernetes/secrets/weather-secrets.yaml

# 3. Create the configmap for the application
kubectl apply -f kubernetes/configmaps/mongo-config.yaml
# 4. Create the storage class for the application
kubectl apply -f kubernetes/storage/mongo-storageClass.yaml
# 5. Create the persistent volume for the application
kubectl apply -f kubernetes/storage/mongo-pv.yaml
# 6. Create the persistent volume claim for the application
kubectl apply -f kubernetes/storage/mongo-pvc.yaml
# 7. Create the deployment for the application
kubectl apply -f kubernetes/deployments/weather-app-deployment.yaml
# 8. Create the service for the application --> ONLY FOR DEVELOPMENT PURPOSES, IN PRODUCTION WE WILL USE INGRESS
# makes the application accessible on the Kubernetes cluster IP and port 8080
kubectl apply -f kubernetes/services/weather-app-service.yaml
# 9. Create the headless service for the MongoDB database
kubectl apply -f kubernetes/services/mongo-headless-service.yaml
# 10. Create the statefulset for the MongoDB database
kubectl apply -f kubernetes/deployments/mongo-statefulSet.yaml