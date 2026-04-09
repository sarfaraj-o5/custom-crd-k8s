var (
    # set during build
    version string

    proxyURL = flag.String("proxy","",
    `if specified, it assumed that a kubectl proxy server is running on the given url and creates a proxy client. In case it is not given InCluster kubernetes setup will be used`)
)
if *proxyURL !=""{
config, err = clientcmd.NewNonInteractiveDeferredLoadingClientConfig(
    &clientcmd.ClientConfigLoadingRules{},
    &clientcmd.ConfigOverrides{
    ClusterInfo: clientcmdapi.Cluster{
    Server: *proxyURL,
    },
)}.ClientConfig()
if err != nil {
glog.Fatalf{"error creating client configuration: %v",err}}
