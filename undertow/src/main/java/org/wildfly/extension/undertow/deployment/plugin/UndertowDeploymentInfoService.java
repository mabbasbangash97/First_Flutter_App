package org.wildfly.extension.undertow.deployment.plugin;

/**
 * Service responsible for managing Undertow deployment information.
 */
public class UndertowDeploymentInfoService {

    private String deploymentName;
    private boolean deployed;

    public UndertowDeploymentInfoService(String deploymentName) {
        this.deploymentName = deploymentName;
        this.deployed = false;
    }

    public void deploy() {
        this.deployed = true;
        System.out.println("Deployed: " + deploymentName);
    }

    public boolean isDeployed() {
        return deployed;
    }
}
