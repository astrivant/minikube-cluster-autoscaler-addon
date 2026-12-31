<!-- witful-work-graph:begin -->

```mermaid
---
config: {"flowchart": {"rankSpacing": 90, "subGraphTitleMargin": {"bottom": 24, "top": 0}}, "layout": "dagre", "theme": "base", "themeVariables": {"edgeLabelBackground": "#F8F9F4", "lineColor": "#647D8B", "primaryTextColor": "#243746"}}
---
flowchart TB
    subgraph n46760ae341ec3f7cbe4f84e23e12c9426d06ed9d293f20be8554078b79014ec2["`project: Minikube cluster autoscaler addon`"]
        na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3["branch: Align Kubernetes clients and gRPC without lowering security floors (in-progress#59; active)"]
        n0d6e4079e36703ebd37c00722f5891d28b0e2811dc114b129215123adcce3605["branch: Accepted main"]
        nb50df2dbe0edd946797c1013b2dee9eff6e75d43f9ac2b32efc8dbf6a60a6427["review #35;16: Older x/sys update#59; main already selects 0.51.0 (open#59; active)"]
        n76267c74474aa8567eb5918c0a9edcdb71a51d8bc48ed410c743ef9340f8cb5b["review #35;22: Kubernetes API machinery 0.37.2 (open#59; active)"]
        nc99bd8066b0659eab4ca1c6b80067ae1761d7cc18579735d45322dabcccd69f4["review #35;23: Kubernetes API 0.37.2 (open#59; active)"]
        n9bf08c353449d2a3ac1f66d3c7153c0e229f2ce08f8e32616f94d0b85b951d75["review #35;24: gRPC 1.85.0 (open#59; active)"]
        n8ccee7ad2efa57ae4d27b7528d444898ad54a78b567e38364567e9d574dc3990["review #35;25: Kubernetes component helpers 0.37.2 (open#59; active)"]
        nb5b4f9fee8f6be97522fc5beee180b2ee2996b689cdf29dd937adc8b3ddcb510["review #35;30: Accepted security fixes and minor-aware autoscaler images (merged#59; done)"]
    end
    na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 -->|based on| n0d6e4079e36703ebd37c00722f5891d28b0e2811dc114b129215123adcce3605
    na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 ---|correlates| n76267c74474aa8567eb5918c0a9edcdb71a51d8bc48ed410c743ef9340f8cb5b
    na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 ---|correlates| nc99bd8066b0659eab4ca1c6b80067ae1761d7cc18579735d45322dabcccd69f4
    na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 ---|correlates| n9bf08c353449d2a3ac1f66d3c7153c0e229f2ce08f8e32616f94d0b85b951d75
    na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 ---|correlates| n8ccee7ad2efa57ae4d27b7528d444898ad54a78b567e38364567e9d574dc3990
    nb50df2dbe0edd946797c1013b2dee9eff6e75d43f9ac2b32efc8dbf6a60a6427 ---|correlates| nb5b4f9fee8f6be97522fc5beee180b2ee2996b689cdf29dd937adc8b3ddcb510
    click na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/tree/maintenance/go-dependency-cohort-20261220" "Open recorded work" _blank
    click n0d6e4079e36703ebd37c00722f5891d28b0e2811dc114b129215123adcce3605 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/tree/main" "Open recorded work" _blank
    click nb50df2dbe0edd946797c1013b2dee9eff6e75d43f9ac2b32efc8dbf6a60a6427 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/16" "Open recorded work" _blank
    click n76267c74474aa8567eb5918c0a9edcdb71a51d8bc48ed410c743ef9340f8cb5b href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/22" "Open recorded work" _blank
    click nc99bd8066b0659eab4ca1c6b80067ae1761d7cc18579735d45322dabcccd69f4 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/23" "Open recorded work" _blank
    click n9bf08c353449d2a3ac1f66d3c7153c0e229f2ce08f8e32616f94d0b85b951d75 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/24" "Open recorded work" _blank
    click n8ccee7ad2efa57ae4d27b7528d444898ad54a78b567e38364567e9d574dc3990 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/25" "Open recorded work" _blank
    click nb5b4f9fee8f6be97522fc5beee180b2ee2996b689cdf29dd937adc8b3ddcb510 href "https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/30" "Open recorded work" _blank
    classDef work fill:#F8F9F4,stroke:#647D8B,color:#243746
    style n46760ae341ec3f7cbe4f84e23e12c9426d06ed9d293f20be8554078b79014ec2 fill:#F8F9F4,stroke:#829B85,color:#243746
    class na58956eab4ee857108814f9777e9eb6de3aa55351cf9939f3b6c08a27a7a41d3 work
    class n0d6e4079e36703ebd37c00722f5891d28b0e2811dc114b129215123adcce3605 work
    class nb50df2dbe0edd946797c1013b2dee9eff6e75d43f9ac2b32efc8dbf6a60a6427 work
    class n76267c74474aa8567eb5918c0a9edcdb71a51d8bc48ed410c743ef9340f8cb5b work
    class nc99bd8066b0659eab4ca1c6b80067ae1761d7cc18579735d45322dabcccd69f4 work
    class n9bf08c353449d2a3ac1f66d3c7153c0e229f2ce08f8e32616f94d0b85b951d75 work
    class n8ccee7ad2efa57ae4d27b7528d444898ad54a78b567e38364567e9d574dc3990 work
    class nb5b4f9fee8f6be97522fc5beee180b2ee2996b689cdf29dd937adc8b3ddcb510 work
    linkStyle 0 stroke:#829B85,color:#243746
    linkStyle 1 stroke:#B77E79,color:#243746
    linkStyle 2 stroke:#B77E79,color:#243746
    linkStyle 3 stroke:#B77E79,color:#243746
    linkStyle 4 stroke:#B77E79,color:#243746
    linkStyle 5 stroke:#B77E79,color:#243746
```

Containment shows ownership; arrows name recorded relationships.

Associated work:

- [project: Minikube cluster autoscaler addon](<https://github.com/astrivant/minikube-cluster-autoscaler-addon>)
- [branch: Align Kubernetes clients and gRPC without lowering security floors](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/tree/maintenance/go-dependency-cohort-20261220>)
- [branch: Accepted main](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/tree/main>)
- [review \#16: Older x/sys update; main already selects 0\.51\.0](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/16>)
- [review \#22: Kubernetes API machinery 0\.37\.2](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/22>)
- [review \#23: Kubernetes API 0\.37\.2](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/23>)
- [review \#24: gRPC 1\.85\.0](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/24>)
- [review \#25: Kubernetes component helpers 0\.37\.2](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/25>)
- [review \#30: Accepted security fixes and minor\-aware autoscaler images](<https://github.com/astrivant/minikube-cluster-autoscaler-addon/pull/30>)

<!-- witful-work-graph:end -->
