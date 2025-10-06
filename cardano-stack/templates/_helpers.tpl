
{{- define "cardano.name" -}}cardano-stack{{- end -}}
{{- define "cardano.ns" -}}{{- default "cardano" .Values.namespace -}}{{- end -}}
{{- define "cardano.labels" -}}
app.kubernetes.io/name: {{ include "cardano.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}
