{{/*
Expand the name of the chart.
*/}}
{{- define "dify.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "dify.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "dify.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "dify.labels" -}}
helm.sh/chart: {{ include "dify.chart" . }}
{{ include "dify.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "dify.selectorLabels" -}}
app.kubernetes.io/name: {{ include "dify.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "dify.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "dify.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create API image name
*/}}
{{- define "dify.api.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.api.image.registry -}}
{{- $repositoryName := .Values.api.image.repository -}}
{{- $tag := .Values.api.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Web image name
*/}}
{{- define "dify.web.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.web.image.registry -}}
{{- $repositoryName := .Values.web.image.repository -}}
{{- $tag := .Values.web.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Worker image name
*/}}
{{- define "dify.worker.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.worker.image.registry -}}
{{- $repositoryName := .Values.worker.image.repository -}}
{{- $tag := .Values.worker.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create PostgreSQL image name
*/}}
{{- define "dify.postgresql.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.database.postgresql.image.registry -}}
{{- $repositoryName := .Values.database.postgresql.image.repository -}}
{{- $tag := .Values.database.postgresql.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Redis image name
*/}}
{{- define "dify.redis.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.redis.image.registry -}}
{{- $repositoryName := .Values.redis.image.repository -}}
{{- $tag := .Values.redis.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Weaviate image name
*/}}
{{- define "dify.weaviate.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.weaviate.image.registry -}}
{{- $repositoryName := .Values.weaviate.image.repository -}}
{{- $tag := .Values.weaviate.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Nginx image name
*/}}
{{- define "dify.nginx.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.nginx.image.registry -}}
{{- $repositoryName := .Values.nginx.image.repository -}}
{{- $tag := .Values.nginx.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Plugin Daemon image name
*/}}
{{- define "dify.pluginDaemon.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.pluginDaemon.image.registry -}}
{{- $repositoryName := .Values.pluginDaemon.image.repository -}}
{{- $tag := .Values.pluginDaemon.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create Sandbox image name
*/}}
{{- define "dify.sandbox.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.sandbox.image.registry -}}
{{- $repositoryName := .Values.sandbox.image.repository -}}
{{- $tag := .Values.sandbox.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create SSRF Proxy image name
*/}}
{{- define "dify.ssrfProxy.image" -}}
{{- $registryName := .Values.global.imageRegistry | default .Values.ssrfProxy.image.registry -}}
{{- $repositoryName := .Values.ssrfProxy.image.repository -}}
{{- $tag := .Values.ssrfProxy.image.tag | toString -}}
{{- if $registryName }}
{{- printf "%s/%s:%s" $registryName $repositoryName $tag -}}
{{- else -}}
{{- printf "%s:%s" $repositoryName $tag -}}
{{- end -}}
{{- end -}}

{{/*
Create storage class name
*/}}
{{- define "dify.storageClass" -}}
{{- if .Values.global.storageClass }}
{{- .Values.global.storageClass }}
{{- else if .Values.persistence.storageClass }}
{{- .Values.persistence.storageClass }}
{{- else }}
{{- "default" }}
{{- end }}
{{- end -}}
