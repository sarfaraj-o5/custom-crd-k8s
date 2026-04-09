kubeconfig := filepath.Join(os.Getenv("HOME"),".kube", "config",)
config.err := clientcmd.BuildConfigFromFlags("",kubeconfig)
if err != nil {log.Fatal(err)}