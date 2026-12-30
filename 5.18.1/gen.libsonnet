{
  agent: {
    garbageCollection: {
      // When enabled, Jenkins will periodically check for orphan pods that have not been touched for the given timeout period and delete them.
      //
      // Default: `false`
      withEnabled(enabled): { agent+: { garbageCollection+: { enabled: enabled } } },
      // Namespaces to look at for garbage collection, in addition to the default namespace defined for the cloud. One namespace per line.
      //
      // Default: `""`
      withNamespaces(namespaces): { agent+: { garbageCollection+: { namespaces: namespaces } } },
      // Timeout value for orphaned pods
      //
      // Default: `300`
      withTimeout(timeout): { agent+: { garbageCollection+: { timeout: timeout } } },
    },
    image: {
      // Registry to pull the agent jnlp image from
      //
      // Default: `""`
      withRegistry(registry): { agent+: { image+: { registry: registry } } },
      // Repository to pull the agent jnlp image from
      //
      // Default: `"jenkins/inbound-agent"`
      withRepository(repository): { agent+: { image+: { repository: repository } } },
      // Tag of the image to pull
      //
      // Default: `"3398.v6017b_7079644-2-jdk25"`
      withTag(tag): { agent+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapAdditionalContainers(f): { agent+: { additionalContainers: std.map(f, super.additionalContainers) } },
    // Transforms each element using the function f.
    mapCustomJenkinsLabels(f): { agent+: { customJenkinsLabels: std.map(f, super.customJenkinsLabels) } },
    // Transforms each element using the function f.
    mapEnvVars(f): { agent+: { envVars: std.map(f, super.envVars) } },
    // Transforms each element using the function f.
    mapSecretEnvVars(f): { agent+: { secretEnvVars: std.map(f, super.secretEnvVars) } },
    // Transforms each element using the function f.
    mapVolumes(f): { agent+: { volumes: std.map(f, super.volumes) } },
    // Resources allocation (Requests and Limits)
    resources: {
      limits: {
        // Default: `"512m"`
        withCpu(cpu): { agent+: { resources+: { limits+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { agent+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        // Default: `"512m"`
        withCpu(cpu): { agent+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { agent+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { agent+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { agent+: { resources+: { limits+: limits } } },
      withRequests(requests): { agent+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { agent+: { resources+: { requests+: requests } } },
    },
    // Switch `container` steps (on Linux nodes) to use an active listener over the Remoting channel instead of WebSocket exec via the Kubernetes API server. This flag corresponds to the "Use active containers" flag in kubernetes plugin UI
    //
    // Default: `true`
    withActiveContainers(activeContainers): { agent+: { activeContainers: activeContainers } },
    // Add the environment proxy settings form jenkins controller to the agents.
    //
    // Default: `false`
    withAddMasterProxyEnvVars(addMasterProxyEnvVars): { agent+: { addMasterProxyEnvVars: addMasterProxyEnvVars } },
    // Add additional containers to the agents
    withAdditionalContainers(additionalContainers): { agent+: { additionalContainers: if std.isArray(v=additionalContainers) then additionalContainers else [additionalContainers] } },
    // Add additional containers to the agents
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalContainersMixin(additionalContainers): { agent+: { additionalContainers+: if std.isArray(v=additionalContainers) then additionalContainers else [additionalContainers] } },
    // Inject the agent into the pod at runtime instead of running a dedicated jnlp container. This flag corresponds to the "Inject Jenkins agent in agent container" flag of the pod template in kubernetes plugin UI
    //
    // Default: `false`
    withAgentInjection(agentInjection): { agent+: { agentInjection: agentInjection } },
    // Always pull agent container image before build
    //
    // Default: `false`
    withAlwaysPullImage(alwaysPullImage): { agent+: { alwaysPullImage: alwaysPullImage } },
    // Annotations to apply to the pod
    withAnnotations(annotations): { agent+: { annotations: annotations } },
    // Annotations to apply to the pod
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { agent+: { annotations+: annotations } },
    // Arguments passed to command to execute
    //
    // Default: `"${computer.jnlpmac} ${computer.name}"`
    withArgs(args): { agent+: { args: args } },
    // Command to execute when side container starts
    withCommand(command): { agent+: { command: command } },
    // Default: `"jenkins-agent"`
    withComponentName(componentName): { agent+: { componentName: componentName } },
    // Timeout in seconds for an agent to be online
    //
    // Default: `100`
    withConnectTimeout(connectTimeout): { agent+: { connectTimeout: connectTimeout } },
    // Max number of agents to launch for a whole cluster.
    //
    // Default: `10`
    withContainerCap(containerCap): { agent+: { containerCap: containerCap } },
    // Append Jenkins labels to the agent
    withCustomJenkinsLabels(customJenkinsLabels): { agent+: { customJenkinsLabels: if std.isArray(v=customJenkinsLabels) then customJenkinsLabels else [customJenkinsLabels] } },
    // Append Jenkins labels to the agent
    //
    // **Note:** This function appends passed data to existing values
    withCustomJenkinsLabelsMixin(customJenkinsLabels): { agent+: { customJenkinsLabels+: if std.isArray(v=customJenkinsLabels) then customJenkinsLabels else [customJenkinsLabels] } },
    // The name of the pod template to use for providing default values
    //
    // Default: `""`
    withDefaultsProviderTemplate(defaultsProviderTemplate): { agent+: { defaultsProviderTemplate: defaultsProviderTemplate } },
    // Default: `false`
    withDirectConnection(directConnection): { agent+: { directConnection: directConnection } },
    // Disable the default Jenkins Agent configuration
    //
    // Default: `false`
    withDisableDefaultAgent(disableDefaultAgent): { agent+: { disableDefaultAgent: disableDefaultAgent } },
    // Enable Kubernetes plugin jnlp-agent podTemplate
    //
    // Default: `true`
    withEnabled(enabled): { agent+: { enabled: enabled } },
    // Environment variables for the agent Pod
    withEnvVars(envVars): { agent+: { envVars: if std.isArray(v=envVars) then envVars else [envVars] } },
    // Environment variables for the agent Pod
    //
    // **Note:** This function appends passed data to existing values
    withEnvVarsMixin(envVars): { agent+: { envVars+: if std.isArray(v=envVars) then envVars else [envVars] } },
    withGarbageCollection(garbageCollection): { agent+: { garbageCollection: garbageCollection } },
    // **Note:** This function merges passed data with existing values
    withGarbageCollectionMixin(garbageCollection): { agent+: { garbageCollection+: garbageCollection } },
    // Enables the agent to use the host network
    //
    // Default: `false`
    withHostNetworking(hostNetworking): { agent+: { hostNetworking: hostNetworking } },
    // Allows the Pod to remain active for reuse until the configured number of minutes has passed since the last step was executed on it
    //
    // Default: `0`
    withIdleMinutes(idleMinutes): { agent+: { idleMinutes: idleMinutes } },
    withImage(image): { agent+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { agent+: { image+: image } },
    // Name of the secret to be used to pull the image
    withImagePullSecretName(imagePullSecretName): { agent+: { imagePullSecretName: imagePullSecretName } },
    // Controls whether the defined yaml merge strategy will be inherited if another defined pod template is configured to inherit from the current one
    //
    // Default: `false`
    withInheritYamlMergeStrategy(inheritYamlMergeStrategy): { agent+: { inheritYamlMergeStrategy: inheritYamlMergeStrategy } },
    // Max number of agents to launch for this type of agent
    //
    // Default: `2147483647`
    withInstanceCap(instanceCap): { agent+: { instanceCap: instanceCap } },
    // Override the entire Jenkins agent label, including the generated label and customJenkinsLabels. Leave empty to use both.
    //
    // Default: `""`
    withJenkinsLabelOverride(jenkinsLabelOverride): { agent+: { jenkinsLabelOverride: jenkinsLabelOverride } },
    // Overrides the Kubernetes Jenkins tunnel
    withJenkinsTunnel(jenkinsTunnel): { agent+: { jenkinsTunnel: jenkinsTunnel } },
    // Overrides the Kubernetes Jenkins URL
    withJenkinsUrl(jenkinsUrl): { agent+: { jenkinsUrl: jenkinsUrl } },
    // Custom registry used to pull the agent jnlp image from
    withJnlpregistry(jnlpregistry): { agent+: { jnlpregistry: jnlpregistry } },
    // The connection timeout in seconds for connections to Kubernetes API. The minimum value is 5
    //
    // Default: `5`
    withKubernetesConnectTimeout(kubernetesConnectTimeout): { agent+: { kubernetesConnectTimeout: kubernetesConnectTimeout } },
    // The read timeout in seconds for connections to Kubernetes API. The minimum value is 15
    //
    // Default: `15`
    withKubernetesReadTimeout(kubernetesReadTimeout): { agent+: { kubernetesReadTimeout: kubernetesReadTimeout } },
    withLivenessProbe(livenessProbe): { agent+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { agent+: { livenessProbe+: livenessProbe } },
    // The maximum concurrent connections to Kubernetes API
    //
    // Default: `"32"`
    withMaxRequestsPerHostStr(maxRequestsPerHostStr): { agent+: { maxRequestsPerHostStr: maxRequestsPerHostStr } },
    // Namespace in which the Kubernetes agents should be launched
    withNamespace(namespace): { agent+: { namespace: namespace } },
    // Node labels for pod assignment
    withNodeSelector(nodeSelector): { agent+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { agent+: { nodeSelector+: nodeSelector } },
    // Default: `"NORMAL"`
    withNodeUsageMode(nodeUsageMode): { agent+: { nodeUsageMode: nodeUsageMode } },
    // Custom Pod labels (an object with `label-key: label-value` pairs)
    withPodLabels(podLabels): { agent+: { podLabels: podLabels } },
    // Custom Pod labels (an object with `label-key: label-value` pairs)
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { agent+: { podLabels+: podLabels } },
    // Agent Pod base name
    //
    // Default: `"default"`
    withPodName(podName): { agent+: { podName: podName } },
    // Default: `"Never"`
    withPodRetention(podRetention): { agent+: { podRetention: podRetention } },
    // Configures extra pod templates for the default kubernetes cloud
    withPodTemplates(podTemplates): { agent+: { podTemplates: podTemplates } },
    // Configures extra pod templates for the default kubernetes cloud
    //
    // **Note:** This function merges passed data with existing values
    withPodTemplatesMixin(podTemplates): { agent+: { podTemplates+: podTemplates } },
    // Agent privileged container
    //
    // Default: `false`
    withPrivileged(privileged): { agent+: { privileged: privileged } },
    // Resources allocation (Requests and Limits)
    withResources(resources): { agent+: { resources: resources } },
    // Resources allocation (Requests and Limits)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { agent+: { resources+: resources } },
    // Set a restricted securityContext on jnlp containers
    //
    // Default: `false`
    withRestrictedPssSecurityContext(restrictedPssSecurityContext): { agent+: { restrictedPssSecurityContext: restrictedPssSecurityContext } },
    // Time in minutes after which the Kubernetes cloud plugin will clean up an idle worker that has not already terminated
    //
    // Default: `5`
    withRetentionTimeout(retentionTimeout): { agent+: { retentionTimeout: retentionTimeout } },
    // Configure container group
    withRunAsGroup(runAsGroup): { agent+: { runAsGroup: runAsGroup } },
    // Configure container user
    withRunAsUser(runAsUser): { agent+: { runAsUser: runAsUser } },
    // Mount a secret as environment variable
    withSecretEnvVars(secretEnvVars): { agent+: { secretEnvVars: if std.isArray(v=secretEnvVars) then secretEnvVars else [secretEnvVars] } },
    // Mount a secret as environment variable
    //
    // **Note:** This function appends passed data to existing values
    withSecretEnvVarsMixin(secretEnvVars): { agent+: { secretEnvVars+: if std.isArray(v=secretEnvVars) then secretEnvVars else [secretEnvVars] } },
    // Override the default service account (default: `serviceAccountAgent.name` if `agent.useDefaultServiceAccount` is `true`)
    withServiceAccount(serviceAccount): { agent+: { serviceAccount: serviceAccount } },
    // Default: `true`
    withShowRawYaml(showRawYaml): { agent+: { showRawYaml: showRawYaml } },
    // Side container name
    //
    // Default: `"jnlp"`
    withSideContainerName(sideContainerName): { agent+: { sideContainerName: sideContainerName } },
    // Disables the verification of the controller certificate on remote connection. This flag correspond to the "Disable https certificate check" flag in kubernetes plugin UI
    //
    // Default: `false`
    withSkipTlsVerify(skipTlsVerify): { agent+: { skipTlsVerify: skipTlsVerify } },
    // Allocate pseudo tty to the side container
    //
    // Default: `false`
    withTTYEnabled(ttyEnabled): { agent+: { TTYEnabled: ttyEnabled } },
    // Enable the possibility to restrict the usage of this agent to specific folder. This flag correspond to the "Restrict pipeline support to authorized folders" flag in kubernetes plugin UI
    //
    // Default: `false`
    withUsageRestricted(usageRestricted): { agent+: { usageRestricted: usageRestricted } },
    // Use `serviceAccountAgent.name` as the default value for defaults template `serviceAccount`
    //
    // Default: `true`
    withUseDefaultServiceAccount(useDefaultServiceAccount): { agent+: { useDefaultServiceAccount: useDefaultServiceAccount } },
    // Connect to the Kubernetes API through the proxy configured in Jenkins (Manage Jenkins > System > HTTP Proxy). This flag corresponds to the "Use Jenkins Proxy" flag in kubernetes plugin UI
    //
    // Default: `false`
    withUseJenkinsProxy(useJenkinsProxy): { agent+: { useJenkinsProxy: useJenkinsProxy } },
    // Additional volumes
    withVolumes(volumes): { agent+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { agent+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Seconds to wait for pod to be running
    //
    // Default: `600`
    withWaitForPodSec(waitForPodSec): { agent+: { waitForPodSec: waitForPodSec } },
    // Enables agent communication via websockets
    //
    // Default: `false`
    withWebsocket(websocket): { agent+: { websocket: websocket } },
    // Configure working directory for default agent
    //
    // Default: `"/home/jenkins/agent"`
    withWorkingDir(workingDir): { agent+: { workingDir: workingDir } },
    // Workspace volume (defaults to EmptyDir)
    withWorkspaceVolume(workspaceVolume): { agent+: { workspaceVolume: workspaceVolume } },
    // Workspace volume (defaults to EmptyDir)
    //
    // **Note:** This function merges passed data with existing values
    withWorkspaceVolumeMixin(workspaceVolume): { agent+: { workspaceVolume+: workspaceVolume } },
    // Defines how the raw yaml field gets merged with yaml definitions from inherited pod templates. Possible values: "merge" or "override"
    //
    // Default: `"override"`
    withYamlMergeStrategy(yamlMergeStrategy): { agent+: { yamlMergeStrategy: yamlMergeStrategy } },
    // The raw yaml of a Pod API Object to merge into the agent spec
    //
    // Default: `""`
    withYamlTemplate(yamlTemplate): { agent+: { yamlTemplate: yamlTemplate } },
  },
  awsSecurityGroupPolicies: {
    // Transforms each element using the function f.
    mapPolicies(f): { awsSecurityGroupPolicies+: { policies: std.map(f, super.policies) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapPoliciesByName(name, transformFunc): { awsSecurityGroupPolicies+: { policies: [if c.name == name then transformFunc(c) else c for c in super.policies] } },
    // Helpers to construct a single item of `policies`.
    policies: {
      // Transforms each element using the function f.
      mapSecurityGroupIds(f): { securityGroupIds: std.map(f, super.securityGroupIds) },
      // Default: `""`
      withName(name): { name: name },
      withPodSelector(podSelector): { podSelector: podSelector },
      // **Note:** This function merges passed data with existing values
      withPodSelectorMixin(podSelector): { podSelector+: podSelector },
      withSecurityGroupIds(securityGroupIds): { securityGroupIds: if std.isArray(v=securityGroupIds) then securityGroupIds else [securityGroupIds] },
      // **Note:** This function appends passed data to existing values
      withSecurityGroupIdsMixin(securityGroupIds): { securityGroupIds+: if std.isArray(v=securityGroupIds) then securityGroupIds else [securityGroupIds] },
    },
    // Default: `false`
    withEnabled(enabled): { awsSecurityGroupPolicies+: { enabled: enabled } },
    withPolicies(policies): { awsSecurityGroupPolicies+: { policies: if std.isArray(v=policies) then policies else [policies] } },
    // **Note:** This function appends passed data to existing values
    withPoliciesMixin(policies): { awsSecurityGroupPolicies+: { policies+: if std.isArray(v=policies) then policies else [policies] } },
  },
  controller: {
    admin: {
      // Create secret for admin user
      //
      // Default: `true`
      withCreateSecret(createSecret): { controller+: { admin+: { createSecret: createSecret } } },
      // The name of an existing secret containing the admin credentials
      //
      // Default: `""`
      withExistingSecret(existingSecret): { controller+: { admin+: { existingSecret: existingSecret } } },
      // Admin password created as a secret if `controller.admin.createSecret` is true (default: <random password>)
      withPassword(password): { controller+: { admin+: { password: password } } },
      // The key in the existing admin secret containing the password
      //
      // Default: `"jenkins-admin-password"`
      withPasswordKey(passwordKey): { controller+: { admin+: { passwordKey: passwordKey } } },
      // The key in the existing admin secret containing the username
      //
      // Default: `"jenkins-admin-user"`
      withUserKey(userKey): { controller+: { admin+: { userKey: userKey } } },
      // Admin username created as a secret if `controller.admin.createSecret` is true
      //
      // Default: `"admin"`
      withUsername(username): { controller+: { admin+: { username: username } } },
    },
    backendconfig: {
      // backendconfig annotations
      withAnnotations(annotations): { controller+: { backendconfig+: { annotations: annotations } } },
      // backendconfig annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { backendconfig+: { annotations+: annotations } } },
      // backendconfig API version
      //
      // Default: `"cloud.google.com/v1"`
      withApiVersion(apiVersion): { controller+: { backendconfig+: { apiVersion: apiVersion } } },
      // Enables backendconfig
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { backendconfig+: { enabled: enabled } } },
      // backendconfig labels
      withLabels(labels): { controller+: { backendconfig+: { labels: labels } } },
      // backendconfig labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { backendconfig+: { labels+: labels } } },
      // backendconfig name, the name of the controller Service when empty
      withName(name): { controller+: { backendconfig+: { name: name } } },
      // backendconfig spec
      withSpec(spec): { controller+: { backendconfig+: { spec: spec } } },
      // backendconfig spec
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { controller+: { backendconfig+: { spec+: spec } } },
    },
    // Allow controlling the securityContext for the jenkins container
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { controller+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { controller+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { controller+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { controller+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { controller+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { controller+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { controller+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { controller+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `1000`
      withRunAsGroup(runAsGroup): { controller+: { containerSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `1000`
      withRunAsUser(runAsUser): { controller+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { controller+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { controller+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    csrf: {
      defaultCrumbIssuer: {
        // Enable the default CSRF Crumb issuer
        //
        // Default: `true`
        withEnabled(enabled): { controller+: { csrf+: { defaultCrumbIssuer+: { enabled: enabled } } } },
        // Enable proxy compatibility. This setting is ignored if you are not on the current LTS release and will be dropped with the next LTS.
        //
        // Default: `true`
        withProxyCompatability(proxyCompatability): { controller+: { csrf+: { defaultCrumbIssuer+: { proxyCompatability: proxyCompatability } } } },
      },
      withDefaultCrumbIssuer(defaultCrumbIssuer): { controller+: { csrf+: { defaultCrumbIssuer: defaultCrumbIssuer } } },
      // **Note:** This function merges passed data with existing values
      withDefaultCrumbIssuerMixin(defaultCrumbIssuer): { controller+: { csrf+: { defaultCrumbIssuer+: defaultCrumbIssuer } } },
    },
    googlePodMonitor: {
      // Default: `false`
      withEnabled(enabled): { controller+: { googlePodMonitor+: { enabled: enabled } } },
      // Default: `"/prometheus"`
      withScrapeEndpoint(scrapeEndpoint): { controller+: { googlePodMonitor+: { scrapeEndpoint: scrapeEndpoint } } },
      // Default: `"60s"`
      withScrapeInterval(scrapeInterval): { controller+: { googlePodMonitor+: { scrapeInterval: scrapeInterval } } },
    },
    httpRoute: {
      // Transforms each element using the function f.
      mapExtraRules(f): { controller+: { httpRoute+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { controller+: { httpRoute+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { controller+: { httpRoute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { controller+: { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // HTTPRoute annotations
      withAnnotations(annotations): { controller+: { httpRoute+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { httpRoute+: { annotations+: annotations } } },
      // Default: `"gateway.networking.k8s.io/v1"`
      withApiVersion(apiVersion): { controller+: { httpRoute+: { apiVersion: apiVersion } } },
      // Default: `false`
      withEnabled(enabled): { controller+: { httpRoute+: { enabled: enabled } } },
      withExtraRules(extraRules): { controller+: { httpRoute+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { controller+: { httpRoute+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters applied to the default HTTPRoute rule
      withFilters(filters): { controller+: { httpRoute+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters applied to the default HTTPRoute rule
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { controller+: { httpRoute+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Hostnames to use for the http route, only used if reuseIngressConfiguration is false. They can use templates, such as `{{ .Release.Name }}`.
      withHostnames(hostnames): { controller+: { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Hostnames to use for the http route, only used if reuseIngressConfiguration is false. They can use templates, such as `{{ .Release.Name }}`.
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { controller+: { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Default: `"HTTPRoute"`
      withKind(kind): { controller+: { httpRoute+: { kind: kind } } },
      withParentRefs(parentRefs): { controller+: { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { controller+: { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Default: `false`
      withReuseIngressConfiguration(reuseIngressConfiguration): { controller+: { httpRoute+: { reuseIngressConfiguration: reuseIngressConfiguration } } },
      // Timeouts applied to the default HTTPRoute rule. Requires Gateway API v1.2+ and controller support
      withTimeouts(timeouts): { controller+: { httpRoute+: { timeouts: timeouts } } },
      // Timeouts applied to the default HTTPRoute rule. Requires Gateway API v1.2+ and controller support
      //
      // **Note:** This function merges passed data with existing values
      withTimeoutsMixin(timeouts): { controller+: { httpRoute+: { timeouts+: timeouts } } },
    },
    httpsKeyStore: {
      // Default: `false`
      withDisableSecretMount(disableSecretMount): { controller+: { httpsKeyStore+: { disableSecretMount: disableSecretMount } } },
      // Enables HTTPS keystore on jenkins controller
      //
      // Default: `false`
      withEnable(enable): { controller+: { httpsKeyStore+: { enable: enable } } },
      // Jenkins keystore filename which will appear under controller.httpsKeyStore.path
      //
      // Default: `"keystore.jks"`
      withFileName(fileName): { controller+: { httpsKeyStore+: { fileName: fileName } } },
      // HTTP Port that Jenkins should listen to along with HTTPS, it also serves as the liveness and readiness probes port.
      //
      // Default: `8081`
      withHttpPort(httpPort): { controller+: { httpsKeyStore+: { httpPort: httpPort } } },
      // Name of the key in the secret that contains the JKS password
      //
      // Default: `"https-jks-password"`
      withJenkinsHttpsJksPasswordSecretKey(jenkinsHttpsJksPasswordSecretKey): { controller+: { httpsKeyStore+: { jenkinsHttpsJksPasswordSecretKey: jenkinsHttpsJksPasswordSecretKey } } },
      // Name of the secret that contains the JKS password, if it is not in the same secret as the JKS file
      //
      // Default: `""`
      withJenkinsHttpsJksPasswordSecretName(jenkinsHttpsJksPasswordSecretName): { controller+: { httpsKeyStore+: { jenkinsHttpsJksPasswordSecretName: jenkinsHttpsJksPasswordSecretName } } },
      // Name of the key in the secret that already has SSL keystore
      //
      // Default: `"jenkins-jks-file"`
      withJenkinsHttpsJksSecretKey(jenkinsHttpsJksSecretKey): { controller+: { httpsKeyStore+: { jenkinsHttpsJksSecretKey: jenkinsHttpsJksSecretKey } } },
      // Name of the secret that already has SSL keystore
      //
      // Default: `""`
      withJenkinsHttpsJksSecretName(jenkinsHttpsJksSecretName): { controller+: { httpsKeyStore+: { jenkinsHttpsJksSecretName: jenkinsHttpsJksSecretName } } },
      // Base64 encoded Keystore content. Keystore must be converted to base64 then being pasted here
      withJenkinsKeyStoreBase64Encoded(jenkinsKeyStoreBase64Encoded): { controller+: { httpsKeyStore+: { jenkinsKeyStoreBase64Encoded: jenkinsKeyStoreBase64Encoded } } },
      // Jenkins keystore password
      //
      // Default: `"password"`
      withPassword(password): { controller+: { httpsKeyStore+: { password: password } } },
      // Path of HTTPS keystore file
      //
      // Default: `"/var/jenkins_keystore"`
      withPath(path): { controller+: { httpsKeyStore+: { path: path } } },
    },
    image: {
      // Controller image pull policy
      //
      // Default: `"Always"`
      withPullPolicy(pullPolicy): { controller+: { image+: { pullPolicy: pullPolicy } } },
      // Controller image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { controller+: { image+: { registry: registry } } },
      // Controller image repository
      //
      // Default: `"jenkins/jenkins"`
      withRepository(repository): { controller+: { image+: { repository: repository } } },
      // Controller image tag override; i.e., tag: "2.440.1-jdk21"
      withTag(tag): { controller+: { image+: { tag: tag } } },
      // Controller image tag label
      //
      // Default: `"jdk25"`
      withTagLabel(tagLabel): { controller+: { image+: { tagLabel: tagLabel } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapPaths(f): { controller+: { ingress+: { paths: std.map(f, super.paths) } } },
      // Transforms each element using the function f.
      mapTls(f): { controller+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Primary Ingress annotations
      withAnnotations(annotations): { controller+: { ingress+: { annotations: annotations } } },
      // Primary Ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { ingress+: { annotations+: annotations } } },
      // Primary Ingress API version
      //
      // Default: `"networking.k8s.io/v1"`
      withApiVersion(apiVersion): { controller+: { ingress+: { apiVersion: apiVersion } } },
      // Enables the Primary ingress
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { ingress+: { enabled: enabled } } },
      // Primary Ingress hostname
      withHostName(hostName): { controller+: { ingress+: { hostName: hostName } } },
      // Primary Ingress ingressClassName
      withIngressClassName(ingressClassName): { controller+: { ingress+: { ingressClassName: ingressClassName } } },
      // Primary Ingress labels
      withLabels(labels): { controller+: { ingress+: { labels: labels } } },
      // Primary Ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { ingress+: { labels+: labels } } },
      // Primary Ingress path
      withPath(path): { controller+: { ingress+: { path: path } } },
      // Primary Ingress rule pathType, choices are: Exact, ImplementationSpecific, Prefix
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { controller+: { ingress+: { pathType: pathType } } },
      // Override for the default Primary Ingress paths
      withPaths(paths): { controller+: { ingress+: { paths: if std.isArray(v=paths) then paths else [paths] } } },
      // Override for the default Primary Ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { controller+: { ingress+: { paths+: if std.isArray(v=paths) then paths else [paths] } } },
      // Primary Hostname to serve assets from
      withResourceRootUrl(resourceRootUrl): { controller+: { ingress+: { resourceRootUrl: resourceRootUrl } } },
      // Primary Ingress TLS configuration
      withTls(tls): { controller+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Primary Ingress TLS configuration
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { controller+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    jCasC: {
      // Transforms each element using the function f.
      mapConfigUrls(f): { controller+: { JCasC+: { configUrls: std.map(f, super.configUrls) } } },
      // Jenkins Config as Code security-section
      security: {
        apiToken: {
          // Default: `false`
          withCreationOfLegacyTokenEnabled(creationOfLegacyTokenEnabled): { controller+: { JCasC+: { security+: { apiToken+: { creationOfLegacyTokenEnabled: creationOfLegacyTokenEnabled } } } } },
          // Default: `false`
          withTokenGenerationOnCreationEnabled(tokenGenerationOnCreationEnabled): { controller+: { JCasC+: { security+: { apiToken+: { tokenGenerationOnCreationEnabled: tokenGenerationOnCreationEnabled } } } } },
          // Default: `true`
          withUsageStatisticsEnabled(usageStatisticsEnabled): { controller+: { JCasC+: { security+: { apiToken+: { usageStatisticsEnabled: usageStatisticsEnabled } } } } },
        },
        withApiToken(apiToken): { controller+: { JCasC+: { security+: { apiToken: apiToken } } } },
        // **Note:** This function merges passed data with existing values
        withApiTokenMixin(apiToken): { controller+: { JCasC+: { security+: { apiToken+: apiToken } } } },
      },
      // Jenkins Config as Code Authorization Strategy-section
      withAuthorizationStrategy(authorizationStrategy): { controller+: { JCasC+: { authorizationStrategy: authorizationStrategy } } },
      // Annotations for the JCasC ConfigMap
      withConfigMapAnnotations(configMapAnnotations): { controller+: { JCasC+: { configMapAnnotations: configMapAnnotations } } },
      // Annotations for the JCasC ConfigMap
      //
      // **Note:** This function merges passed data with existing values
      withConfigMapAnnotationsMixin(configMapAnnotations): { controller+: { JCasC+: { configMapAnnotations+: configMapAnnotations } } },
      // List of Jenkins Config as Code scripts
      withConfigScripts(configScripts): { controller+: { JCasC+: { configScripts: configScripts } } },
      // List of Jenkins Config as Code scripts
      //
      // **Note:** This function merges passed data with existing values
      withConfigScriptsMixin(configScripts): { controller+: { JCasC+: { configScripts+: configScripts } } },
      // Remote URLs for configuration files.
      withConfigUrls(configUrls): { controller+: { JCasC+: { configUrls: if std.isArray(v=configUrls) then configUrls else [configUrls] } } },
      // Remote URLs for configuration files.
      //
      // **Note:** This function appends passed data to existing values
      withConfigUrlsMixin(configUrls): { controller+: { JCasC+: { configUrls+: if std.isArray(v=configUrls) then configUrls else [configUrls] } } },
      // Enables default Jenkins configuration via configuration as code plugin
      //
      // Default: `true`
      withDefaultConfig(defaultConfig): { controller+: { JCasC+: { defaultConfig: defaultConfig } } },
      // Whether Jenkins Config as Code should overwrite any existing configuration
      //
      // Default: `false`
      withOverwriteConfiguration(overwriteConfiguration): { controller+: { JCasC+: { overwriteConfiguration: overwriteConfiguration } } },
      // Jenkins Config as Code security-section
      withSecurity(security): { controller+: { JCasC+: { security: security } } },
      // Jenkins Config as Code security-section
      //
      // **Note:** This function merges passed data with existing values
      withSecurityMixin(security): { controller+: { JCasC+: { security+: security } } },
      // Jenkins Config as Code Security Realm-section
      withSecurityRealm(securityRealm): { controller+: { JCasC+: { securityRealm: securityRealm } } },
    },
    // Transforms each element using the function f.
    mapAdditionalExistingSecrets(f): { controller+: { additionalExistingSecrets: std.map(f, super.additionalExistingSecrets) } },
    // Transforms each element using the function f.
    mapAdditionalPlugins(f): { controller+: { additionalPlugins: std.map(f, super.additionalPlugins) } },
    // Transforms each element using the function f.
    mapAdditionalSecrets(f): { controller+: { additionalSecrets: std.map(f, super.additionalSecrets) } },
    // Transforms each element using the function f.
    mapAgentListenerLoadBalancerSourceRanges(f): { controller+: { agentListenerLoadBalancerSourceRanges: std.map(f, super.agentListenerLoadBalancerSourceRanges) } },
    // Transforms each element using the function f.
    mapCloudTraits(f): { controller+: { cloudTraits: std.map(f, super.cloudTraits) } },
    // Transforms each element using the function f.
    mapContainerEnv(f): { controller+: { containerEnv: std.map(f, super.containerEnv) } },
    // Transforms each element using the function f.
    mapContainerEnvFrom(f): { controller+: { containerEnvFrom: std.map(f, super.containerEnvFrom) } },
    // Transforms each element using the function f.
    mapCustomInitContainers(f): { controller+: { customInitContainers: std.map(f, super.customInitContainers) } },
    // Transforms each element using the function f.
    mapCustomJenkinsLabels(f): { controller+: { customJenkinsLabels: std.map(f, super.customJenkinsLabels) } },
    // Transforms each element using the function f.
    mapDisabledAgentProtocols(f): { controller+: { disabledAgentProtocols: std.map(f, super.disabledAgentProtocols) } },
    // Transforms each element using the function f.
    mapExtraPorts(f): { controller+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { controller+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapInitContainerEnv(f): { controller+: { initContainerEnv: std.map(f, super.initContainerEnv) } },
    // Transforms each element using the function f.
    mapInitContainerEnvFrom(f): { controller+: { initContainerEnvFrom: std.map(f, super.initContainerEnvFrom) } },
    // Transforms each element using the function f.
    mapInstallPlugins(f): { controller+: { installPlugins: std.map(f, super.installPlugins) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { controller+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // Transforms each element using the function f.
    mapScriptApproval(f): { controller+: { scriptApproval: std.map(f, super.scriptApproval) } },
    // Transforms each element using the function f.
    mapSecretClaims(f): { controller+: { secretClaims: std.map(f, super.secretClaims) } },
    // Transforms each element using the function f.
    mapTolerations(f): { controller+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { controller+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    podDisruptionBudget: {
      withAnnotations(annotations): { controller+: { podDisruptionBudget+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { podDisruptionBudget+: { annotations+: annotations } } },
      // Policy API version
      //
      // Default: `"policy/v1beta1"`
      withApiVersion(apiVersion): { controller+: { podDisruptionBudget+: { apiVersion: apiVersion } } },
      // Enable Kubernetes Pod Disruption Budget configuration
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { podDisruptionBudget+: { enabled: enabled } } },
      withLabels(labels): { controller+: { podDisruptionBudget+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { podDisruptionBudget+: { labels+: labels } } },
      // Number of pods that can be unavailable. Either an absolute number or a percentage
      //
      // Default: `"0"`
      withMaxUnavailable(maxUnavailable): { controller+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    probes: {
      livenessProbe: {
        httpGet: {
          // Set the Pod's HTTP path for the liveness probe
          //
          // Default: `"{{ default \"\" .Values.controller.jenkinsUriPrefix }}/login"`
          withPath(path): { controller+: { probes+: { livenessProbe+: { httpGet+: { path: path } } } } },
          // Set the Pod's HTTP port to use for the liveness probe
          //
          // Default: `"http"`
          withPort(port): { controller+: { probes+: { livenessProbe+: { httpGet+: { port: port } } } } },
        },
        // Set the failure threshold for the liveness probe
        //
        // Default: `5`
        withFailureThreshold(failureThreshold): { controller+: { probes+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        withHttpGet(httpGet): { controller+: { probes+: { livenessProbe+: { httpGet: httpGet } } } },
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { controller+: { probes+: { livenessProbe+: { httpGet+: httpGet } } } },
        // Set the initial delay for the liveness probe in seconds
        withInitialDelaySeconds(initialDelaySeconds): { controller+: { probes+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // Set the time interval between two liveness probes executions in seconds
        //
        // Default: `10`
        withPeriodSeconds(periodSeconds): { controller+: { probes+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        // Set the timeout for the liveness probe in seconds
        //
        // Default: `5`
        withTimeoutSeconds(timeoutSeconds): { controller+: { probes+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      readinessProbe: {
        httpGet: {
          // Set the Pod's HTTP path for the liveness probe
          //
          // Default: `"{{ default \"\" .Values.controller.jenkinsUriPrefix }}/login"`
          withPath(path): { controller+: { probes+: { readinessProbe+: { httpGet+: { path: path } } } } },
          // Set the Pod's HTTP port to use for the readiness probe
          //
          // Default: `"http"`
          withPort(port): { controller+: { probes+: { readinessProbe+: { httpGet+: { port: port } } } } },
        },
        // Set the failure threshold for the readiness probe
        //
        // Default: `3`
        withFailureThreshold(failureThreshold): { controller+: { probes+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        withHttpGet(httpGet): { controller+: { probes+: { readinessProbe+: { httpGet: httpGet } } } },
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { controller+: { probes+: { readinessProbe+: { httpGet+: httpGet } } } },
        // Set the initial delay for the readiness probe in seconds
        withInitialDelaySeconds(initialDelaySeconds): { controller+: { probes+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // Set the time interval between two readiness probes executions in seconds
        //
        // Default: `10`
        withPeriodSeconds(periodSeconds): { controller+: { probes+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        // Set the timeout for the readiness probe in seconds
        //
        // Default: `5`
        withTimeoutSeconds(timeoutSeconds): { controller+: { probes+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      startupProbe: {
        httpGet: {
          // Set the Pod's HTTP path for the startup probe
          //
          // Default: `"{{ default \"\" .Values.controller.jenkinsUriPrefix }}/login"`
          withPath(path): { controller+: { probes+: { startupProbe+: { httpGet+: { path: path } } } } },
          // Set the Pod's HTTP port to use for the startup probe
          //
          // Default: `"http"`
          withPort(port): { controller+: { probes+: { startupProbe+: { httpGet+: { port: port } } } } },
        },
        // Set the failure threshold for the startup probe
        //
        // Default: `12`
        withFailureThreshold(failureThreshold): { controller+: { probes+: { startupProbe+: { failureThreshold: failureThreshold } } } },
        withHttpGet(httpGet): { controller+: { probes+: { startupProbe+: { httpGet: httpGet } } } },
        // **Note:** This function merges passed data with existing values
        withHttpGetMixin(httpGet): { controller+: { probes+: { startupProbe+: { httpGet+: httpGet } } } },
        // Set the time interval between two startup probes executions in seconds
        //
        // Default: `10`
        withPeriodSeconds(periodSeconds): { controller+: { probes+: { startupProbe+: { periodSeconds: periodSeconds } } } },
        // Set the timeout for the startup probe in seconds
        //
        // Default: `5`
        withTimeoutSeconds(timeoutSeconds): { controller+: { probes+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      withLivenessProbe(livenessProbe): { controller+: { probes+: { livenessProbe: livenessProbe } } },
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { controller+: { probes+: { livenessProbe+: livenessProbe } } },
      withReadinessProbe(readinessProbe): { controller+: { probes+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { controller+: { probes+: { readinessProbe+: readinessProbe } } },
      withStartupProbe(startupProbe): { controller+: { probes+: { startupProbe: startupProbe } } },
      // **Note:** This function merges passed data with existing values
      withStartupProbeMixin(startupProbe): { controller+: { probes+: { startupProbe+: startupProbe } } },
    },
    prometheus: {
      // Transforms each element using the function f.
      mapAlertingrules(f): { controller+: { prometheus+: { alertingrules: std.map(f, super.alertingrules) } } },
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { controller+: { prometheus+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { controller+: { prometheus+: { relabelings: std.map(f, super.relabelings) } } },
      // Additional labels to add to the PrometheusRule object
      withAlertingRulesAdditionalLabels(alertingRulesAdditionalLabels): { controller+: { prometheus+: { alertingRulesAdditionalLabels: alertingRulesAdditionalLabels } } },
      // Additional labels to add to the PrometheusRule object
      //
      // **Note:** This function merges passed data with existing values
      withAlertingRulesAdditionalLabelsMixin(alertingRulesAdditionalLabels): { controller+: { prometheus+: { alertingRulesAdditionalLabels+: alertingRulesAdditionalLabels } } },
      // Array of prometheus alerting rules
      withAlertingrules(alertingrules): { controller+: { prometheus+: { alertingrules: if std.isArray(v=alertingrules) then alertingrules else [alertingrules] } } },
      // Array of prometheus alerting rules
      //
      // **Note:** This function appends passed data to existing values
      withAlertingrulesMixin(alertingrules): { controller+: { prometheus+: { alertingrules+: if std.isArray(v=alertingrules) then alertingrules else [alertingrules] } } },
      // Enables prometheus service monitor
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { prometheus+: { enabled: enabled } } },
      withMetricRelabelings(metricRelabelings): { controller+: { prometheus+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { controller+: { prometheus+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Set a custom namespace where to deploy PrometheusRule resource
      //
      // Default: `""`
      withPrometheusRuleNamespace(prometheusRuleNamespace): { controller+: { prometheus+: { prometheusRuleNamespace: prometheusRuleNamespace } } },
      withRelabelings(relabelings): { controller+: { prometheus+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { controller+: { prometheus+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // The endpoint prometheus should get metrics from
      //
      // Default: `"/prometheus"`
      withScrapeEndpoint(scrapeEndpoint): { controller+: { prometheus+: { scrapeEndpoint: scrapeEndpoint } } },
      // How often prometheus should scrape metrics
      //
      // Default: `"60s"`
      withScrapeInterval(scrapeInterval): { controller+: { prometheus+: { scrapeInterval: scrapeInterval } } },
      // Additional labels to add to the service monitor object
      withServiceMonitorAdditionalLabels(serviceMonitorAdditionalLabels): { controller+: { prometheus+: { serviceMonitorAdditionalLabels: serviceMonitorAdditionalLabels } } },
      // Additional labels to add to the service monitor object
      //
      // **Note:** This function merges passed data with existing values
      withServiceMonitorAdditionalLabelsMixin(serviceMonitorAdditionalLabels): { controller+: { prometheus+: { serviceMonitorAdditionalLabels+: serviceMonitorAdditionalLabels } } },
      // Set a custom namespace where to deploy ServiceMonitor resource
      withServiceMonitorNamespace(serviceMonitorNamespace): { controller+: { prometheus+: { serviceMonitorNamespace: serviceMonitorNamespace } } },
      // ServiceMonitor TLS settings, such as serverName and a CA reference. A non-empty map enables HTTPS scraping.
      withTlsConfig(tlsConfig): { controller+: { prometheus+: { tlsConfig: tlsConfig } } },
      // ServiceMonitor TLS settings, such as serverName and a CA reference. A non-empty map enables HTTPS scraping.
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { controller+: { prometheus+: { tlsConfig+: tlsConfig } } },
    },
    // Resource allocation (Requests and Limits)
    resources: {
      limits: {
        // Default: `"2000m"`
        withCpu(cpu): { controller+: { resources+: { limits+: { cpu: cpu } } } },
        // Default: `"4096Mi"`
        withMemory(memory): { controller+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { controller+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"256Mi"`
        withMemory(memory): { controller+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { controller+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { controller+: { resources+: { limits+: limits } } },
      withRequests(requests): { controller+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { controller+: { resources+: { requests+: requests } } },
    },
    route: {
      // Route annotations
      withAnnotations(annotations): { controller+: { route+: { annotations: annotations } } },
      // Route annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { route+: { annotations+: annotations } } },
      // Enables openshift route
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { route+: { enabled: enabled } } },
      // Route labels
      withLabels(labels): { controller+: { route+: { labels: labels } } },
      // Route labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { route+: { labels+: labels } } },
      // Route host. When `controller.ingress.hostName` and `controller.jenkinsUrl` are not set, it is also used for the Jenkins URL (`https://<path>`, the Route terminates TLS at the edge)
      withPath(path): { controller+: { route+: { path: path } } },
    },
    secondaryingress: {
      // Transforms each element using the function f.
      mapPaths(f): { controller+: { secondaryingress+: { paths: std.map(f, super.paths) } } },
      // Secondary Ingress annotations
      withAnnotations(annotations): { controller+: { secondaryingress+: { annotations: annotations } } },
      // Secondary Ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { secondaryingress+: { annotations+: annotations } } },
      // Secondary Ingress API version
      //
      // Default: `"networking.k8s.io/v1"`
      withApiVersion(apiVersion): { controller+: { secondaryingress+: { apiVersion: apiVersion } } },
      // Enables the Secondary Ingress
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { secondaryingress+: { enabled: enabled } } },
      // Secondary Ingress hostname
      withHostName(hostName): { controller+: { secondaryingress+: { hostName: hostName } } },
      // Secondary Ingress ingressClassName
      withIngressClassName(ingressClassName): { controller+: { secondaryingress+: { ingressClassName: ingressClassName } } },
      // Secondary Ingress labels
      withLabels(labels): { controller+: { secondaryingress+: { labels: labels } } },
      // Secondary Ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { secondaryingress+: { labels+: labels } } },
      // Secondary Ingress rule pathType, choices are: Exact, ImplementationSpecific, Prefix
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { controller+: { secondaryingress+: { pathType: pathType } } },
      // Secondary Ingress paths
      withPaths(paths): { controller+: { secondaryingress+: { paths: if std.isArray(v=paths) then paths else [paths] } } },
      // Secondary Ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { controller+: { secondaryingress+: { paths+: if std.isArray(v=paths) then paths else [paths] } } },
      // Secondary Ingress TLS configuration
      withTls(tls): { controller+: { secondaryingress+: { tls: tls } } },
    },
    sidecars: {
      configAutoReload: {
        // Enable container security context
        containerSecurityContext: {
          capabilities: {
            // Transforms each element using the function f.
            mapDrop(f): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } } },
            withDrop(drop): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } } },
            // **Note:** This function appends passed data to existing values
            withDropMixin(drop): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } } },
          },
          seccompProfile: {
            // Default: `"RuntimeDefault"`
            withType(type): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } } },
          },
          // Default: `false`
          withAllowPrivilegeEscalation(allowPrivilegeEscalation): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } } },
          withCapabilities(capabilities): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { capabilities: capabilities } } } } },
          // **Note:** This function merges passed data with existing values
          withCapabilitiesMixin(capabilities): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { capabilities+: capabilities } } } } },
          // Default: `true`
          withReadOnlyRootFilesystem(readOnlyRootFilesystem): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } } },
          withSeccompProfile(seccompProfile): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } } },
          // **Note:** This function merges passed data with existing values
          withSeccompProfileMixin(seccompProfile): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } } },
        },
        image: {
          // Registry for the image that triggers the reload
          //
          // Default: `"docker.io"`
          withRegistry(registry): { controller+: { sidecars+: { configAutoReload+: { image+: { registry: registry } } } } },
          // Repository of the image that triggers the reload
          //
          // Default: `"kiwigrid/k8s-sidecar"`
          withRepository(repository): { controller+: { sidecars+: { configAutoReload+: { image+: { repository: repository } } } } },
          // Tag for the image that triggers the reload
          //
          // Default: `"2.20.1"`
          withTag(tag): { controller+: { sidecars+: { configAutoReload+: { image+: { tag: tag } } } } },
        },
        // Config auto-reload logging settings
        logging: {
          configuration: {
            // Default: `3`
            withBackupCount(backupCount): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { backupCount: backupCount } } } } } },
            // Default: `"JSON"`
            withFormatter(formatter): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { formatter: formatter } } } } } },
            // Default: `"INFO"`
            withLogLevel(logLevel): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { logLevel: logLevel } } } } } },
            // Default: `true`
            withLogToConsole(logToConsole): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { logToConsole: logToConsole } } } } } },
            // Default: `false`
            withLogToFile(logToFile): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { logToFile: logToFile } } } } } },
            // Default: `1024`
            withMaxBytes(maxBytes): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { maxBytes: maxBytes } } } } } },
            // Enables custom log config utilizing using the settings below.
            //
            // Default: `false`
            withOverride(override): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: { override: override } } } } } },
          },
          withConfiguration(configuration): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration: configuration } } } } },
          // **Note:** This function merges passed data with existing values
          withConfigurationMixin(configuration): { controller+: { sidecars+: { configAutoReload+: { logging+: { configuration+: configuration } } } } },
        },
        // Transforms each element using the function f.
        mapAdditionalVolumeMounts(f): { controller+: { sidecars+: { configAutoReload+: { additionalVolumeMounts: std.map(f, super.additionalVolumeMounts) } } } },
        // Transforms each element using the function f.
        mapEnv(f): { controller+: { sidecars+: { configAutoReload+: { env: std.map(f, super.env) } } } },
        // Transforms each element using the function f.
        mapEnvFrom(f): { controller+: { sidecars+: { configAutoReload+: { envFrom: std.map(f, super.envFrom) } } } },
        // Enables additional volume mounts for the config auto-reload container
        withAdditionalVolumeMounts(additionalVolumeMounts): { controller+: { sidecars+: { configAutoReload+: { additionalVolumeMounts: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] } } } },
        // Enables additional volume mounts for the config auto-reload container
        //
        // **Note:** This function appends passed data to existing values
        withAdditionalVolumeMountsMixin(additionalVolumeMounts): { controller+: { sidecars+: { configAutoReload+: { additionalVolumeMounts+: if std.isArray(v=additionalVolumeMounts) then additionalVolumeMounts else [additionalVolumeMounts] } } } },
        // Enable container security context
        withContainerSecurityContext(containerSecurityContext): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext: containerSecurityContext } } } },
        // Enable container security context
        //
        // **Note:** This function merges passed data with existing values
        withContainerSecurityContextMixin(containerSecurityContext): { controller+: { sidecars+: { configAutoReload+: { containerSecurityContext+: containerSecurityContext } } } },
        // Enable Jenkins Config as Code auto-reload
        //
        // Default: `true`
        withEnabled(enabled): { controller+: { sidecars+: { configAutoReload+: { enabled: enabled } } } },
        // Environment variables for the Jenkins Config as Code auto-reload container
        withEnv(env): { controller+: { sidecars+: { configAutoReload+: { env: if std.isArray(v=env) then env else [env] } } } },
        // Environment variable sources for the Jenkins Config as Code auto-reload container
        withEnvFrom(envFrom): { controller+: { sidecars+: { configAutoReload+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } } } },
        // Environment variable sources for the Jenkins Config as Code auto-reload container
        //
        // **Note:** This function appends passed data to existing values
        withEnvFromMixin(envFrom): { controller+: { sidecars+: { configAutoReload+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } } } },
        // Environment variables for the Jenkins Config as Code auto-reload container
        //
        // **Note:** This function appends passed data to existing values
        withEnvMixin(env): { controller+: { sidecars+: { configAutoReload+: { env+: if std.isArray(v=env) then env else [env] } } } },
        // Default: `"/var/jenkins_home/casc_configs"`
        withFolder(folder): { controller+: { sidecars+: { configAutoReload+: { folder: folder } } } },
        // Port for sidecar health probes
        //
        // Default: `8060`
        withHealthPort(healthPort): { controller+: { sidecars+: { configAutoReload+: { healthPort: healthPort } } } },
        withImage(image): { controller+: { sidecars+: { configAutoReload+: { image: image } } } },
        // **Note:** This function merges passed data with existing values
        withImageMixin(image): { controller+: { sidecars+: { configAutoReload+: { image+: image } } } },
        // Default: `"IfNotPresent"`
        withImagePullPolicy(imagePullPolicy): { controller+: { sidecars+: { configAutoReload+: { imagePullPolicy: imagePullPolicy } } } },
        // Config auto-reload logging settings
        withLogging(logging): { controller+: { sidecars+: { configAutoReload+: { logging: logging } } } },
        // Config auto-reload logging settings
        //
        // **Note:** This function merges passed data with existing values
        withLoggingMixin(logging): { controller+: { sidecars+: { configAutoReload+: { logging+: logging } } } },
        // How many connection-related errors to retry on
        //
        // Default: `10`
        withReqRetryConnect(reqRetryConnect): { controller+: { sidecars+: { configAutoReload+: { reqRetryConnect: reqRetryConnect } } } },
        withResources(resources): { controller+: { sidecars+: { configAutoReload+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { controller+: { sidecars+: { configAutoReload+: { resources+: resources } } } },
        // The scheme to use when connecting to the Jenkins configuration as code endpoint
        //
        // Default: `"http"`
        withScheme(scheme): { controller+: { sidecars+: { configAutoReload+: { scheme: scheme } } } },
        // Skip TLS verification when connecting to the Jenkins configuration as code endpoint
        //
        // Default: `false`
        withSkipTlsVerify(skipTlsVerify): { controller+: { sidecars+: { configAutoReload+: { skipTlsVerify: skipTlsVerify } } } },
        // How many seconds to wait before updating config-maps/secrets (sets METHOD=SLEEP on the sidecar)
        withSleepTime(sleepTime): { controller+: { sidecars+: { configAutoReload+: { sleepTime: sleepTime } } } },
      },
      // Transforms each element using the function f.
      mapAdditionalSidecarContainers(f): { controller+: { sidecars+: { additionalSidecarContainers: std.map(f, super.additionalSidecarContainers) } } },
      // Configures additional sidecar container(s) for the Jenkins controller
      withAdditionalSidecarContainers(additionalSidecarContainers): { controller+: { sidecars+: { additionalSidecarContainers: if std.isArray(v=additionalSidecarContainers) then additionalSidecarContainers else [additionalSidecarContainers] } } },
      // Configures additional sidecar container(s) for the Jenkins controller
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalSidecarContainersMixin(additionalSidecarContainers): { controller+: { sidecars+: { additionalSidecarContainers+: if std.isArray(v=additionalSidecarContainers) then additionalSidecarContainers else [additionalSidecarContainers] } } },
      withConfigAutoReload(configAutoReload): { controller+: { sidecars+: { configAutoReload: configAutoReload } } },
      // **Note:** This function merges passed data with existing values
      withConfigAutoReloadMixin(configAutoReload): { controller+: { sidecars+: { configAutoReload+: configAutoReload } } },
    },
    // List of additional existing secrets to mount
    withAdditionalExistingSecrets(additionalExistingSecrets): { controller+: { additionalExistingSecrets: if std.isArray(v=additionalExistingSecrets) then additionalExistingSecrets else [additionalExistingSecrets] } },
    // List of additional existing secrets to mount
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalExistingSecretsMixin(additionalExistingSecrets): { controller+: { additionalExistingSecrets+: if std.isArray(v=additionalExistingSecrets) then additionalExistingSecrets else [additionalExistingSecrets] } },
    // List of plugins to install in addition to those listed in controller.installPlugins
    withAdditionalPlugins(additionalPlugins): { controller+: { additionalPlugins: if std.isArray(v=additionalPlugins) then additionalPlugins else [additionalPlugins] } },
    // List of plugins to install in addition to those listed in controller.installPlugins
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalPluginsMixin(additionalPlugins): { controller+: { additionalPlugins+: if std.isArray(v=additionalPlugins) then additionalPlugins else [additionalPlugins] } },
    // List of additional secrets to create and mount
    withAdditionalSecrets(additionalSecrets): { controller+: { additionalSecrets: if std.isArray(v=additionalSecrets) then additionalSecrets else [additionalSecrets] } },
    // List of additional secrets to create and mount
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalSecretsMixin(additionalSecrets): { controller+: { additionalSecrets+: if std.isArray(v=additionalSecrets) then additionalSecrets else [additionalSecrets] } },
    withAdmin(admin): { controller+: { admin: admin } },
    // **Note:** This function merges passed data with existing values
    withAdminMixin(admin): { controller+: { admin+: admin } },
    // Affinity settings
    withAffinity(affinity): { controller+: { affinity: affinity } },
    // Affinity settings
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { controller+: { affinity+: affinity } },
    // Create Agent listener service
    //
    // Default: `true`
    withAgentListenerEnabled(agentListenerEnabled): { controller+: { agentListenerEnabled: agentListenerEnabled } },
    // Traffic Policy of for the agentListener service
    withAgentListenerExternalTrafficPolicy(agentListenerExternalTrafficPolicy): { controller+: { agentListenerExternalTrafficPolicy: agentListenerExternalTrafficPolicy } },
    // Host port to listen for agents
    withAgentListenerHostPort(agentListenerHostPort): { controller+: { agentListenerHostPort: agentListenerHostPort } },
    // Static IP for the agentListener LoadBalancer
    withAgentListenerLoadBalancerIP(agentListenerLoadBalancerIP): { controller+: { agentListenerLoadBalancerIP: agentListenerLoadBalancerIP } },
    // Allowed inbound IP for the agentListener service
    withAgentListenerLoadBalancerSourceRanges(agentListenerLoadBalancerSourceRanges): { controller+: { agentListenerLoadBalancerSourceRanges: if std.isArray(v=agentListenerLoadBalancerSourceRanges) then agentListenerLoadBalancerSourceRanges else [agentListenerLoadBalancerSourceRanges] } },
    // Allowed inbound IP for the agentListener service
    //
    // **Note:** This function appends passed data to existing values
    withAgentListenerLoadBalancerSourceRangesMixin(agentListenerLoadBalancerSourceRanges): { controller+: { agentListenerLoadBalancerSourceRanges+: if std.isArray(v=agentListenerLoadBalancerSourceRanges) then agentListenerLoadBalancerSourceRanges else [agentListenerLoadBalancerSourceRanges] } },
    // Node port to listen for agents
    withAgentListenerNodePort(agentListenerNodePort): { controller+: { agentListenerNodePort: agentListenerNodePort } },
    // Listening port for agents
    //
    // Default: `50000`
    withAgentListenerPort(agentListenerPort): { controller+: { agentListenerPort: agentListenerPort } },
    // Annotations for the agentListener service
    withAgentListenerServiceAnnotations(agentListenerServiceAnnotations): { controller+: { agentListenerServiceAnnotations: agentListenerServiceAnnotations } },
    // Annotations for the agentListener service
    //
    // **Note:** This function merges passed data with existing values
    withAgentListenerServiceAnnotationsMixin(agentListenerServiceAnnotations): { controller+: { agentListenerServiceAnnotations+: agentListenerServiceAnnotations } },
    // Defines how to expose the agentListener service
    //
    // Default: `"ClusterIP"`
    withAgentListenerServiceType(agentListenerServiceType): { controller+: { agentListenerServiceType: agentListenerServiceType } },
    withBackendconfig(backendconfig): { controller+: { backendconfig: backendconfig } },
    // **Note:** This function merges passed data with existing values
    withBackendconfigMixin(backendconfig): { controller+: { backendconfig+: backendconfig } },
    // Name of default cloud configuration.
    //
    // Default: `"kubernetes"`
    withCloudName(cloudName): { controller+: { cloudName: cloudName } },
    // Traits for the chart-generated Kubernetes cloud (for example, `ephemeralContainer`). Additional clouds inherit these unless overridden by `additionalClouds.<name>.controller.cloudTraits`.
    withCloudTraits(cloudTraits): { controller+: { cloudTraits: if std.isArray(v=cloudTraits) then cloudTraits else [cloudTraits] } },
    // Traits for the chart-generated Kubernetes cloud (for example, `ephemeralContainer`). Additional clouds inherit these unless overridden by `additionalClouds.<name>.controller.cloudTraits`.
    //
    // **Note:** This function appends passed data to existing values
    withCloudTraitsMixin(cloudTraits): { controller+: { cloudTraits+: if std.isArray(v=cloudTraits) then cloudTraits else [cloudTraits] } },
    // k8s service clusterIP. Only used if serviceType is ClusterIP
    withClusterIP(clusterIP): { controller+: { clusterIP: clusterIP } },
    // Used for label app.kubernetes.io/component
    //
    // Default: `"jenkins-controller"`
    withComponentName(componentName): { controller+: { componentName: componentName } },
    // Environment variables for Jenkins Container
    withContainerEnv(containerEnv): { controller+: { containerEnv: if std.isArray(v=containerEnv) then containerEnv else [containerEnv] } },
    // Environment variable sources for Jenkins Container
    withContainerEnvFrom(containerEnvFrom): { controller+: { containerEnvFrom: if std.isArray(v=containerEnvFrom) then containerEnvFrom else [containerEnvFrom] } },
    // Environment variable sources for Jenkins Container
    //
    // **Note:** This function appends passed data to existing values
    withContainerEnvFromMixin(containerEnvFrom): { controller+: { containerEnvFrom+: if std.isArray(v=containerEnvFrom) then containerEnvFrom else [containerEnvFrom] } },
    // Environment variables for Jenkins Container
    //
    // **Note:** This function appends passed data to existing values
    withContainerEnvMixin(containerEnv): { controller+: { containerEnv+: if std.isArray(v=containerEnv) then containerEnv else [containerEnv] } },
    // Allow controlling the securityContext for the jenkins container
    withContainerSecurityContext(containerSecurityContext): { controller+: { containerSecurityContext: containerSecurityContext } },
    // Allow controlling the securityContext for the jenkins container
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { controller+: { containerSecurityContext+: containerSecurityContext } },
    withCsrf(csrf): { controller+: { csrf: csrf } },
    // **Note:** This function merges passed data with existing values
    withCsrfMixin(csrf): { controller+: { csrf+: csrf } },
    // Custom init-container specification in raw-yaml format
    withCustomInitContainers(customInitContainers): { controller+: { customInitContainers: if std.isArray(v=customInitContainers) then customInitContainers else [customInitContainers] } },
    // Custom init-container specification in raw-yaml format
    //
    // **Note:** This function appends passed data to existing values
    withCustomInitContainersMixin(customInitContainers): { controller+: { customInitContainers+: if std.isArray(v=customInitContainers) then customInitContainers else [customInitContainers] } },
    // Append Jenkins labels to the controller
    withCustomJenkinsLabels(customJenkinsLabels): { controller+: { customJenkinsLabels: if std.isArray(v=customJenkinsLabels) then customJenkinsLabels else [customJenkinsLabels] } },
    // Append Jenkins labels to the controller
    //
    // **Note:** This function appends passed data to existing values
    withCustomJenkinsLabelsMixin(customJenkinsLabels): { controller+: { customJenkinsLabels+: if std.isArray(v=customJenkinsLabels) then customJenkinsLabels else [customJenkinsLabels] } },
    // Disable use of remember me
    //
    // Default: `false`
    withDisableRememberMe(disableRememberMe): { controller+: { disableRememberMe: disableRememberMe } },
    // Disabled agent protocols
    withDisabledAgentProtocols(disabledAgentProtocols): { controller+: { disabledAgentProtocols: if std.isArray(v=disabledAgentProtocols) then disabledAgentProtocols else [disabledAgentProtocols] } },
    // Disabled agent protocols
    //
    // **Note:** This function appends passed data to existing values
    withDisabledAgentProtocolsMixin(disabledAgentProtocols): { controller+: { disabledAgentProtocols+: if std.isArray(v=disabledAgentProtocols) then disabledAgentProtocols else [disabledAgentProtocols] } },
    // DNS config for the pod
    withDnsConfig(dnsConfig): { controller+: { dnsConfig: dnsConfig } },
    // DNS config for the pod
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { controller+: { dnsConfig+: dnsConfig } },
    // Enable HTML parsing using OWASP Markup Formatter Plugin (antisamy-markup-formatter)
    //
    // Default: `false`
    withEnableRawHtmlMarkupFormatter(enableRawHtmlMarkupFormatter): { controller+: { enableRawHtmlMarkupFormatter: enableRawHtmlMarkupFormatter } },
    // Default: `false`
    withEnableServiceLinks(enableServiceLinks): { controller+: { enableServiceLinks: enableServiceLinks } },
    // Sets the executor mode of the Jenkins node. Possible values are "NORMAL" or "EXCLUSIVE"
    //
    // Default: `"NORMAL"`
    withExecutorMode(executorMode): { controller+: { executorMode: executorMode } },
    withExistingSecret(existingSecret): { controller+: { existingSecret: existingSecret } },
    // Optionally configure other ports to expose in the controller container
    withExtraPorts(extraPorts): { controller+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Optionally configure other ports to expose in the controller container
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { controller+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Deprecated in favor of `controller.podSecurityContextOverride`. uid that will be used for persistent volume.
    //
    // Default: `1000`
    withFsGroup(fsGroup): { controller+: { fsGroup: fsGroup } },
    // Deprecated in favor of `controller.podSecurityContextOverride`. fsGroupChangePolicy for the pod security context
    //
    // Default: `"OnRootMismatch"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { controller+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    withGooglePodMonitor(googlePodMonitor): { controller+: { googlePodMonitor: googlePodMonitor } },
    // **Note:** This function merges passed data with existing values
    withGooglePodMonitorMixin(googlePodMonitor): { controller+: { googlePodMonitor+: googlePodMonitor } },
    // Enable Kubernetes Probes configuration configured in `controller.probes`
    //
    // Default: `true`
    withHealthProbes(healthProbes): { controller+: { healthProbes: healthProbes } },
    // Allows for adding entries to Pod /etc/hosts
    withHostAliases(hostAliases): { controller+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Allows for adding entries to Pod /etc/hosts
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { controller+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Default: `false`
    withHostNetworking(hostNetworking): { controller+: { hostNetworking: hostNetworking } },
    withHttpRoute(httpRoute): { controller+: { httpRoute: httpRoute } },
    // **Note:** This function merges passed data with existing values
    withHttpRouteMixin(httpRoute): { controller+: { httpRoute+: httpRoute } },
    withHttpsKeyStore(httpsKeyStore): { controller+: { httpsKeyStore: httpsKeyStore } },
    // **Note:** This function merges passed data with existing values
    withHttpsKeyStoreMixin(httpsKeyStore): { controller+: { httpsKeyStore+: httpsKeyStore } },
    withImage(image): { controller+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { controller+: { image+: image } },
    // Controller image pull secret
    withImagePullSecretName(imagePullSecretName): { controller+: { imagePullSecretName: imagePullSecretName } },
    withIngress(ingress): { controller+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { controller+: { ingress+: ingress } },
    // Name of the existing ConfigMap that contains init scripts
    withInitConfigMap(initConfigMap): { controller+: { initConfigMap: initConfigMap } },
    // Environment variables for Init Container
    withInitContainerEnv(initContainerEnv): { controller+: { initContainerEnv: if std.isArray(v=initContainerEnv) then initContainerEnv else [initContainerEnv] } },
    // Environment variable sources for Init Container
    withInitContainerEnvFrom(initContainerEnvFrom): { controller+: { initContainerEnvFrom: if std.isArray(v=initContainerEnvFrom) then initContainerEnvFrom else [initContainerEnvFrom] } },
    // Environment variable sources for Init Container
    //
    // **Note:** This function appends passed data to existing values
    withInitContainerEnvFromMixin(initContainerEnvFrom): { controller+: { initContainerEnvFrom+: if std.isArray(v=initContainerEnvFrom) then initContainerEnvFrom else [initContainerEnvFrom] } },
    // Environment variables for Init Container
    //
    // **Note:** This function appends passed data to existing values
    withInitContainerEnvMixin(initContainerEnv): { controller+: { initContainerEnv+: if std.isArray(v=initContainerEnv) then initContainerEnv else [initContainerEnv] } },
    // Resources allocation (Requests and Limits) for Init Container
    withInitContainerResources(initContainerResources): { controller+: { initContainerResources: initContainerResources } },
    // Resources allocation (Requests and Limits) for Init Container
    //
    // **Note:** This function merges passed data with existing values
    withInitContainerResourcesMixin(initContainerResources): { controller+: { initContainerResources+: initContainerResources } },
    // Map of groovy init scripts to be executed during Jenkins controller start
    withInitScripts(initScripts): { controller+: { initScripts: initScripts } },
    // Map of groovy init scripts to be executed during Jenkins controller start
    //
    // **Note:** This function merges passed data with existing values
    withInitScriptsMixin(initScripts): { controller+: { initScripts+: initScripts } },
    // Initialize only on first installation. Ensures plugins do not get updated inadvertently. Requires `persistence.enabled` to be set to `true`
    //
    // Default: `false`
    withInitializeOnce(initializeOnce): { controller+: { initializeOnce: initializeOnce } },
    // Download the minimum required version or latest version of all dependencies
    //
    // Default: `true`
    withInstallLatestPlugins(installLatestPlugins): { controller+: { installLatestPlugins: installLatestPlugins } },
    // Set to true to download the latest version of any plugin that is requested to have the latest version
    //
    // Default: `false`
    withInstallLatestSpecifiedPlugins(installLatestSpecifiedPlugins): { controller+: { installLatestSpecifiedPlugins: installLatestSpecifiedPlugins } },
    // List of Jenkins plugins to install. If you don't want to install plugins, set it to `false`
    withInstallPlugins(installPlugins): { controller+: { installPlugins: if std.isArray(v=installPlugins) then installPlugins else [installPlugins] } },
    // List of Jenkins plugins to install. If you don't want to install plugins, set it to `false`
    //
    // **Note:** This function appends passed data to existing values
    withInstallPluginsMixin(installPlugins): { controller+: { installPlugins+: if std.isArray(v=installPlugins) then installPlugins else [installPlugins] } },
    withJCasC(jCasC): { controller+: { JCasC: jCasC } },
    // **Note:** This function merges passed data with existing values
    withJCasCMixin(jCasC): { controller+: { JCasC+: jCasC } },
    // Append to `JAVA_OPTS` env var. Put JVM options and system properties (`-D...`) here. Line breaks are replaced with spaces
    withJavaOpts(javaOpts): { controller+: { javaOpts: javaOpts } },
    // Email address for the administrator of the Jenkins instance
    withJenkinsAdminEmail(jenkinsAdminEmail): { controller+: { jenkinsAdminEmail: jenkinsAdminEmail } },
    // Custom Jenkins home path
    //
    // Default: `"/var/jenkins_home"`
    withJenkinsHome(jenkinsHome): { controller+: { jenkinsHome: jenkinsHome } },
    // Append to `JENKINS_OPTS` env var. These are Jenkins command line arguments (`--...`), so system properties (`-D...`) belong in `javaOpts`. Line breaks are replaced with spaces
    withJenkinsOpts(jenkinsOpts): { controller+: { jenkinsOpts: jenkinsOpts } },
    // Custom Jenkins reference path
    //
    // Default: `"/usr/share/jenkins/ref"`
    withJenkinsRef(jenkinsRef): { controller+: { jenkinsRef: jenkinsRef } },
    // Root URI Jenkins will be served on
    withJenkinsUriPrefix(jenkinsUriPrefix): { controller+: { jenkinsUriPrefix: jenkinsUriPrefix } },
    // Set Jenkins URL if you are not using the ingress definitions provided by the chart
    withJenkinsUrl(jenkinsUrl): { controller+: { jenkinsUrl: jenkinsUrl } },
    // Set protocol for Jenkins URL; `https` if `controller.ingress.tls`, `http` otherwise
    withJenkinsUrlProtocol(jenkinsUrlProtocol): { controller+: { jenkinsUrlProtocol: jenkinsUrlProtocol } },
    // Default: `"/usr/share/jenkins/jenkins.war"`
    withJenkinsWar(jenkinsWar): { controller+: { jenkinsWar: jenkinsWar } },
    // Open a port, for JMX stats
    withJmxPort(jmxPort): { controller+: { jmxPort: jmxPort } },
    // Whether legacy remoting security should be enabled
    //
    // Default: `false`
    withLegacyRemotingSecurityEnabled(legacyRemotingSecurityEnabled): { controller+: { legacyRemotingSecurityEnabled: legacyRemotingSecurityEnabled } },
    // Lifecycle specification for controller-container
    withLifecycle(lifecycle): { controller+: { lifecycle: lifecycle } },
    // Lifecycle specification for controller-container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { controller+: { lifecycle+: lifecycle } },
    // Optionally assign a known public LB IP
    withLoadBalancerIP(loadBalancerIP): { controller+: { loadBalancerIP: loadBalancerIP } },
    // Allowed inbound IP addresses
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { controller+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Allowed inbound IP addresses
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { controller+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Yaml of the markup formatter to use
    //
    // Default: `"plainText"`
    withMarkupFormatter(markupFormatter): { controller+: { markupFormatter: markupFormatter } },
    // k8s node port. Only used if serviceType is NodePort
    withNodePort(nodePort): { controller+: { nodePort: nodePort } },
    // Node labels for pod assignment
    withNodeSelector(nodeSelector): { controller+: { nodeSelector: nodeSelector } },
    // Node labels for pod assignment
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { controller+: { nodeSelector+: nodeSelector } },
    // Set Number of executors
    //
    // Default: `0`
    withNumExecutors(numExecutors): { controller+: { numExecutors: numExecutors } },
    // Overwrite installed plugins on start
    //
    // Default: `false`
    withOverwritePlugins(overwritePlugins): { controller+: { overwritePlugins: overwritePlugins } },
    // Overwrite plugins that are already installed in the controller image
    //
    // Default: `true`
    withOverwritePluginsFromImage(overwritePluginsFromImage): { controller+: { overwritePluginsFromImage: overwritePluginsFromImage } },
    // Annotations for controller pod
    withPodAnnotations(podAnnotations): { controller+: { podAnnotations: podAnnotations } },
    // Annotations for controller pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { controller+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { controller+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { controller+: { podDisruptionBudget+: podDisruptionBudget } },
    // Custom Pod labels (an object with `label-key: label-value` pairs)
    withPodLabels(podLabels): { controller+: { podLabels: podLabels } },
    // Custom Pod labels (an object with `label-key: label-value` pairs)
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { controller+: { podLabels+: podLabels } },
    // Completely overwrites the contents of the pod security context, ignoring the values provided for `runAsUser` and `fsGroup`
    withPodSecurityContextOverride(podSecurityContextOverride): { controller+: { podSecurityContextOverride: podSecurityContextOverride } },
    // The name of a `priorityClass` to apply to the controller pod
    withPriorityClassName(priorityClassName): { controller+: { priorityClassName: priorityClassName } },
    withProbes(probes): { controller+: { probes: probes } },
    // **Note:** This function merges passed data with existing values
    withProbesMixin(probes): { controller+: { probes+: probes } },
    // Default: `"standard"`
    withProjectNamingStrategy(projectNamingStrategy): { controller+: { projectNamingStrategy: projectNamingStrategy } },
    withPrometheus(prometheus): { controller+: { prometheus: prometheus } },
    // **Note:** This function merges passed data with existing values
    withPrometheusMixin(prometheus): { controller+: { prometheus+: prometheus } },
    withPublishNotReadyAddresses(publishNotReadyAddresses): { controller+: { publishNotReadyAddresses: publishNotReadyAddresses } },
    // Number of replicas. Max 1. Can be set to 0 for maintenance scenarios.
    //
    // Default: `1`
    withReplicas(replicas): { controller+: { replicas: replicas } },
    // Resource allocation (Requests and Limits)
    withResources(resources): { controller+: { resources: resources } },
    // Resource allocation (Requests and Limits)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { controller+: { resources+: resources } },
    // Maximum number of revisions that will be maintained in the StatefulSet's revision history
    withRevisionHistoryLimit(revisionHistoryLimit): { controller+: { revisionHistoryLimit: revisionHistoryLimit } },
    withRoute(route): { controller+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { controller+: { route+: route } },
    // Deprecated in favor of `controller.podSecurityContextOverride`. uid that jenkins runs with.
    //
    // Default: `1000`
    withRunAsUser(runAsUser): { controller+: { runAsUser: runAsUser } },
    // Name of the Kubernetes scheduler to use
    //
    // Default: `""`
    withSchedulerName(schedulerName): { controller+: { schedulerName: schedulerName } },
    // List of groovy functions to approve
    withScriptApproval(scriptApproval): { controller+: { scriptApproval: if std.isArray(v=scriptApproval) then scriptApproval else [scriptApproval] } },
    // List of groovy functions to approve
    //
    // **Note:** This function appends passed data to existing values
    withScriptApprovalMixin(scriptApproval): { controller+: { scriptApproval+: if std.isArray(v=scriptApproval) then scriptApproval else [scriptApproval] } },
    withSecondaryingress(secondaryingress): { controller+: { secondaryingress: secondaryingress } },
    // **Note:** This function merges passed data with existing values
    withSecondaryingressMixin(secondaryingress): { controller+: { secondaryingress+: secondaryingress } },
    // List of `SecretClaim` resources to create
    withSecretClaims(secretClaims): { controller+: { secretClaims: if std.isArray(v=secretClaims) then secretClaims else [secretClaims] } },
    // List of `SecretClaim` resources to create
    //
    // **Note:** This function appends passed data to existing values
    withSecretClaimsMixin(secretClaims): { controller+: { secretClaims+: if std.isArray(v=secretClaims) then secretClaims else [secretClaims] } },
    // Deprecated and ignored, because Kubernetes does not allow `capabilities` in the pod security context. Set capabilities with `controller.containerSecurityContext.capabilities` instead.
    withSecurityContextCapabilities(securityContextCapabilities): { controller+: { securityContextCapabilities: securityContextCapabilities } },
    // Deprecated and ignored, because Kubernetes does not allow `capabilities` in the pod security context. Set capabilities with `controller.containerSecurityContext.capabilities` instead.
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextCapabilitiesMixin(securityContextCapabilities): { controller+: { securityContextCapabilities+: securityContextCapabilities } },
    // Jenkins controller service annotations
    withServiceAnnotations(serviceAnnotations): { controller+: { serviceAnnotations: serviceAnnotations } },
    // Jenkins controller service annotations
    //
    // **Note:** This function merges passed data with existing values
    withServiceAnnotationsMixin(serviceAnnotations): { controller+: { serviceAnnotations+: serviceAnnotations } },
    // enable or disable the controller k8s service
    //
    // Default: `true`
    withServiceEnabled(serviceEnabled): { controller+: { serviceEnabled: serviceEnabled } },
    withServiceExternalTrafficPolicy(serviceExternalTrafficPolicy): { controller+: { serviceExternalTrafficPolicy: serviceExternalTrafficPolicy } },
    // Labels for the Jenkins controller-service
    withServiceLabels(serviceLabels): { controller+: { serviceLabels: serviceLabels } },
    // Labels for the Jenkins controller-service
    //
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { controller+: { serviceLabels+: serviceLabels } },
    // k8s service port
    //
    // Default: `8080`
    withServicePort(servicePort): { controller+: { servicePort: servicePort } },
    // k8s service type
    //
    // Default: `"ClusterIP"`
    withServiceType(serviceType): { controller+: { serviceType: serviceType } },
    // Default: `false`
    withShareProcessNamespace(shareProcessNamespace): { controller+: { shareProcessNamespace: shareProcessNamespace } },
    withSidecars(sidecars): { controller+: { sidecars: sidecars } },
    // **Note:** This function merges passed data with existing values
    withSidecarsMixin(sidecars): { controller+: { sidecars+: sidecars } },
    // Annotations for controller StatefulSet
    withStatefulSetAnnotations(statefulSetAnnotations): { controller+: { statefulSetAnnotations: statefulSetAnnotations } },
    // Annotations for controller StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withStatefulSetAnnotationsMixin(statefulSetAnnotations): { controller+: { statefulSetAnnotations+: statefulSetAnnotations } },
    // Jenkins controller custom labels for the StatefulSet
    withStatefulSetLabels(statefulSetLabels): { controller+: { statefulSetLabels: statefulSetLabels } },
    // Jenkins controller custom labels for the StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withStatefulSetLabelsMixin(statefulSetLabels): { controller+: { statefulSetLabels+: statefulSetLabels } },
    // k8s target port
    //
    // Default: `8080`
    withTargetPort(targetPort): { controller+: { targetPort: targetPort } },
    // Set TerminationGracePeriodSeconds
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { controller+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Set the termination message path
    withTerminationMessagePath(terminationMessagePath): { controller+: { terminationMessagePath: terminationMessagePath } },
    // Set the termination message policy
    withTerminationMessagePolicy(terminationMessagePolicy): { controller+: { terminationMessagePolicy: terminationMessagePolicy } },
    // Can be used to disable rendering controller test resources when using helm template
    //
    // Default: `true`
    withTestEnabled(testEnabled): { controller+: { testEnabled: testEnabled } },
    // Toleration labels for pod assignment
    withTolerations(tolerations): { controller+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Toleration labels for pod assignment
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { controller+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Topology spread constraints
    withTopologySpreadConstraints(topologySpreadConstraints): { controller+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Topology spread constraints
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { controller+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Update strategy for StatefulSet
    withUpdateStrategy(updateStrategy): { controller+: { updateStrategy: updateStrategy } },
    // Update strategy for StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withUpdateStrategyMixin(updateStrategy): { controller+: { updateStrategy+: updateStrategy } },
    // Enable pod security context (must be `true` if podSecurityContextOverride, runAsUser or fsGroup are set)
    //
    // Default: `true`
    withUsePodSecurityContext(usePodSecurityContext): { controller+: { usePodSecurityContext: usePodSecurityContext } },
  },
  helmtest: {
    bats: {
      image: {
        // Registry of the image used to test the framework
        //
        // Default: `"docker.io"`
        withRegistry(registry): { helmtest+: { bats+: { image+: { registry: registry } } } },
        // Repository of the image used to test the framework
        //
        // Default: `"bats/bats"`
        withRepository(repository): { helmtest+: { bats+: { image+: { repository: repository } } } },
        // Tag of the image to test the framework
        //
        // Default: `"1.14.0"`
        withTag(tag): { helmtest+: { bats+: { image+: { tag: tag } } } },
      },
      withImage(image): { helmtest+: { bats+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { helmtest+: { bats+: { image+: image } } },
      // Name of the secret to be used to pull the image
      //
      // Default: `""`
      withImagePullSecretName(imagePullSecretName): { helmtest+: { bats+: { imagePullSecretName: imagePullSecretName } } },
    },
    withBats(bats): { helmtest+: { bats: bats } },
    // **Note:** This function merges passed data with existing values
    withBatsMixin(bats): { helmtest+: { bats+: bats } },
  },
  networkPolicy: {
    externalAgents: {
      // Transforms each element using the function f.
      mapExcept(f): { networkPolicy+: { externalAgents+: { except: std.map(f, super.except) } } },
      // A list of IP sub-ranges to be excluded from the allowlisted IP range
      withExcept(except): { networkPolicy+: { externalAgents+: { except: if std.isArray(v=except) then except else [except] } } },
      // A list of IP sub-ranges to be excluded from the allowlisted IP range
      //
      // **Note:** This function appends passed data to existing values
      withExceptMixin(except): { networkPolicy+: { externalAgents+: { except+: if std.isArray(v=except) then except else [except] } } },
      // The IP range from which external agents are allowed to connect to controller, i.e., 172.17.0.0/16
      withIpCIDR(ipCIDR): { networkPolicy+: { externalAgents+: { ipCIDR: ipCIDR } } },
    },
    internalAgents: {
      // Allow internal agents (from the same cluster) to connect to controller. Agent pods will be filtered based on PodLabels
      //
      // Default: `true`
      withAllowed(allowed): { networkPolicy+: { internalAgents+: { allowed: allowed } } },
      // A map of labels (keys/values) that agents namespaces must have to be able to connect to controller. Quote values such as `010`, `1.10` or `yes`
      withNamespaceLabels(namespaceLabels): { networkPolicy+: { internalAgents+: { namespaceLabels: namespaceLabels } } },
      // A map of labels (keys/values) that agents namespaces must have to be able to connect to controller. Quote values such as `010`, `1.10` or `yes`
      //
      // **Note:** This function merges passed data with existing values
      withNamespaceLabelsMixin(namespaceLabels): { networkPolicy+: { internalAgents+: { namespaceLabels+: namespaceLabels } } },
      // A map of labels (keys/values) that agent pods must have to be able to connect to controller. Quote values such as `010`, `1.10` or `yes`
      withPodLabels(podLabels): { networkPolicy+: { internalAgents+: { podLabels: podLabels } } },
      // A map of labels (keys/values) that agent pods must have to be able to connect to controller. Quote values such as `010`, `1.10` or `yes`
      //
      // **Note:** This function merges passed data with existing values
      withPodLabelsMixin(podLabels): { networkPolicy+: { internalAgents+: { podLabels+: podLabels } } },
    },
    // NetworkPolicy ApiVersion
    //
    // Default: `"networking.k8s.io/v1"`
    withApiVersion(apiVersion): { networkPolicy+: { apiVersion: apiVersion } },
    // Enable the creation of NetworkPolicy resources
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    withExternalAgents(externalAgents): { networkPolicy+: { externalAgents: externalAgents } },
    // **Note:** This function merges passed data with existing values
    withExternalAgentsMixin(externalAgents): { networkPolicy+: { externalAgents+: externalAgents } },
    withInternalAgents(internalAgents): { networkPolicy+: { internalAgents: internalAgents } },
    // **Note:** This function merges passed data with existing values
    withInternalAgentsMixin(internalAgents): { networkPolicy+: { internalAgents+: internalAgents } },
  },
  persistence: {
    // Transforms each element using the function f.
    mapMounts(f): { persistence+: { mounts: std.map(f, super.mounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { persistence+: { volumes: std.map(f, super.volumes) } },
    // The PVC access mode
    //
    // Default: `"ReadWriteOnce"`
    withAccessMode(accessMode): { persistence+: { accessMode: accessMode } },
    // Annotations for the PVC
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // Annotations for the PVC
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Existing data source to clone PVC from
    withDataSource(dataSource): { persistence+: { dataSource: dataSource } },
    // Existing data source to clone PVC from
    //
    // **Note:** This function merges passed data with existing values
    withDataSourceMixin(dataSource): { persistence+: { dataSource+: dataSource } },
    // Enable the use of a Jenkins PVC
    //
    // Default: `true`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
    // Provide the name of a PVC
    withExistingClaim(existingClaim): { persistence+: { existingClaim: existingClaim } },
    // Labels for the PVC
    withLabels(labels): { persistence+: { labels: labels } },
    // Labels for the PVC
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { persistence+: { labels+: labels } },
    // Additional mounts
    withMounts(mounts): { persistence+: { mounts: if std.isArray(v=mounts) then mounts else [mounts] } },
    // Additional mounts
    //
    // **Note:** This function appends passed data to existing values
    withMountsMixin(mounts): { persistence+: { mounts+: if std.isArray(v=mounts) then mounts else [mounts] } },
    // The size of the PVC
    //
    // Default: `"8Gi"`
    withSize(size): { persistence+: { size: size } },
    // Storage class for the PVC
    withStorageClass(storageClass): { persistence+: { storageClass: storageClass } },
    // SubPath for jenkins-home mount
    withSubPath(subPath): { persistence+: { subPath: subPath } },
    // Additional volumes
    withVolumes(volumes): { persistence+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { persistence+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  rbac: {
    // Transforms each element using the function f.
    mapAgentNamespaces(f): { rbac+: { agentNamespaces: std.map(f, super.agentNamespaces) } },
    // Additional namespaces, besides `agent.namespace`, in which the Jenkins service account may launch agents. The namespaces must already exist
    withAgentNamespaces(agentNamespaces): { rbac+: { agentNamespaces: if std.isArray(v=agentNamespaces) then agentNamespaces else [agentNamespaces] } },
    // Additional namespaces, besides `agent.namespace`, in which the Jenkins service account may launch agents. The namespaces must already exist
    //
    // **Note:** This function appends passed data to existing values
    withAgentNamespacesMixin(agentNamespaces): { rbac+: { agentNamespaces+: if std.isArray(v=agentNamespaces) then agentNamespaces else [agentNamespaces] } },
    // Whether RBAC resources are created
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    // Whether the Jenkins service account should be able to read Kubernetes secrets
    //
    // Default: `false`
    withReadSecrets(readSecrets): { rbac+: { readSecrets: readSecrets } },
    // Whether the Jenkins service account should be able to use the OpenShift "nonroot" Security Context Constraints
    //
    // Default: `false`
    withUseOpenShiftNonRootSCC(useOpenShiftNonRootSCC): { rbac+: { useOpenShiftNonRootSCC: useOpenShiftNonRootSCC } },
  },
  serviceAccount: {
    // Configures annotations for the ServiceAccount
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Configures annotations for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Auto-mount ServiceAccount token
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Configures if a ServiceAccount with this name should be created
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Configures extra labels for the ServiceAccount
    withExtraLabels(extraLabels): { serviceAccount+: { extraLabels: extraLabels } },
    // Configures extra labels for the ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceAccount+: { extraLabels+: extraLabels } },
    // Controller ServiceAccount image pull secret
    withImagePullSecretName(imagePullSecretName): { serviceAccount+: { imagePullSecretName: imagePullSecretName } },
    // The name of the ServiceAccount to be used by access-controlled resources
    withName(name): { serviceAccount+: { name: name } },
  },
  serviceAccountAgent: {
    // Configures annotations for the agent ServiceAccount
    withAnnotations(annotations): { serviceAccountAgent+: { annotations: annotations } },
    // Configures annotations for the agent ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccountAgent+: { annotations+: annotations } },
    // Auto-mount ServiceAccount token
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccountAgent+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Configures if an agent ServiceAccount should be created
    //
    // Default: `false`
    withCreate(create): { serviceAccountAgent+: { create: create } },
    // Configures extra labels for the agent ServiceAccount
    withExtraLabels(extraLabels): { serviceAccountAgent+: { extraLabels: extraLabels } },
    // Configures extra labels for the agent ServiceAccount
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { serviceAccountAgent+: { extraLabels+: extraLabels } },
    // Agent ServiceAccount image pull secret
    withImagePullSecretName(imagePullSecretName): { serviceAccountAgent+: { imagePullSecretName: imagePullSecretName } },
    // The name of the agent ServiceAccount to be used by access-controlled resources
    withName(name): { serviceAccountAgent+: { name: name } },
  },
  // Configure additional
  withAdditionalAgents(additionalAgents): { additionalAgents: additionalAgents },
  // Configure additional
  //
  // **Note:** This function merges passed data with existing values
  withAdditionalAgentsMixin(additionalAgents): { additionalAgents+: additionalAgents },
  withAdditionalClouds(additionalClouds): { additionalClouds: additionalClouds },
  // **Note:** This function merges passed data with existing values
  withAdditionalCloudsMixin(additionalClouds): { additionalClouds+: additionalClouds },
  withAgent(agent): { agent: agent },
  // **Note:** This function merges passed data with existing values
  withAgentMixin(agent): { agent+: agent },
  withAwsSecurityGroupPolicies(awsSecurityGroupPolicies): { awsSecurityGroupPolicies: awsSecurityGroupPolicies },
  // **Note:** This function merges passed data with existing values
  withAwsSecurityGroupPoliciesMixin(awsSecurityGroupPolicies): { awsSecurityGroupPolicies+: awsSecurityGroupPolicies },
  // Checks if any deprecated values are used
  //
  // Default: `true`
  withCheckDeprecation(checkDeprecation): { checkDeprecation: checkDeprecation },
  // Override the cluster name for FQDN resolving
  //
  // Default: `"cluster.local"`
  withClusterZone(clusterZone): { clusterZone: clusterZone },
  withController(controller): { controller: controller },
  // **Note:** This function merges passed data with existing values
  withControllerMixin(controller): { controller+: controller },
  // The Jenkins credentials to access the Kubernetes API server. For the default cluster it is not needed.
  withCredentialsId(credentialsId): { credentialsId: credentialsId },
  // Configures extra labels for the agent all objects
  withExtraLabels(extraLabels): { extraLabels: extraLabels },
  // Configures extra labels for the agent all objects
  //
  // **Note:** This function merges passed data with existing values
  withExtraLabelsMixin(extraLabels): { extraLabels+: extraLabels },
  // Configures extra manifests
  withExtraObjects(extraObjects): { extraObjects: extraObjects },
  // Override the full resource names (default: `jenkins-(release-name)` or `jenkins` if the release-name is `jenkins`)
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHelmtest(helmtest): { helmtest: helmtest },
  // **Note:** This function merges passed data with existing values
  withHelmtestMixin(helmtest): { helmtest+: helmtest },
  // PEM encoded CA certificate used to verify the Kubernetes API server, for example a remote cluster signed by a private CA. This corresponds to the "Kubernetes server certificate key" field in the kubernetes plugin UI. It is ignored when `agent.skipTlsVerify` is `true`. Never put a private key here.
  withKubernetesServerCertificate(kubernetesServerCertificate): { kubernetesServerCertificate: kubernetesServerCertificate },
  // The URL of the Kubernetes API server
  //
  // Default: `"https://kubernetes.default"`
  withKubernetesURL(kubernetesURL): { kubernetesURL: kubernetesURL },
  // Override the resource name prefix (default: `Chart.Name`)
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the deployment namespace (default: `Release.Namespace`)
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  // Enables rendering of the helm.sh/chart label to the annotations
  //
  // Default: `true`
  withRenderHelmLabels(renderHelmLabels): { renderHelmLabels: renderHelmLabels },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  withServiceAccountAgent(serviceAccountAgent): { serviceAccountAgent: serviceAccountAgent },
  // **Note:** This function merges passed data with existing values
  withServiceAccountAgentMixin(serviceAccountAgent): { serviceAccountAgent+: serviceAccountAgent },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
}
