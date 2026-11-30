{{- define "helloworld.fullname" -}}
{{- default .Release.Name .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "helloworld.labels" -}}
app.kubernetes.io/name: {{ include "helloworld.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end -}}

{{- define "helloworld.selector" -}}
app.kubernetes.io/name: {{ include "helloworld.fullname" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
