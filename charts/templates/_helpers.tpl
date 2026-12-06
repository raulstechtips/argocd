{{/* Active profile: global.activeProfile wins over activeProfile. */}}
{{- define "argocd-wrapper.activeProfile" -}}
{{- dig "activeProfile" "" (.Values.global | default dict) | default .Values.activeProfile -}}
{{- end -}}

{{/* Pod selector for one Argo CD component, for example argocd-server. */}}
{{- define "argocd-wrapper.component" -}}
podSelector:
  matchLabels:
    app.kubernetes.io/name: {{ .name }}
    app.kubernetes.io/instance: {{ .root.Release.Name }}
{{- end -}}

{{/* Pod selector for the redis-ha pods: app redis-ha (servers) or redis-ha-haproxy. */}}
{{- define "argocd-wrapper.redis" -}}
podSelector:
  matchLabels:
    app: {{ .app }}
    release: {{ .root.Release.Name }}
{{- end -}}

{{/*
Egress rule to the Kubernetes API server.
The policy sees the API server node IPs on port 6443, not the kubernetes Service IP.
global.apiServerCidrs wins over networkPolicy.apiServer.cidrs. Both empty -> any address on this port.
*/}}
{{- define "argocd-wrapper.apiServerEgress" -}}
{{- $api := .Values.networkPolicy.apiServer -}}
{{- $cidrs := dig "apiServerCidrs" list (.Values.global | default dict) | default $api.cidrs -}}
- {{- if $cidrs }}
  to:
    {{- range $cidrs }}
    - ipBlock:
        cidr: {{ . }}
    {{- end }}
  {{- end }}
  ports:
    - { port: {{ $api.port }}, protocol: TCP }
{{- end -}}

{{/* Egress rule to public internet addresses only. */}}
{{- define "argocd-wrapper.publicEgress" -}}
- to:
    - ipBlock:
        cidr: 0.0.0.0/0
        except:
          {{- toYaml .Values.networkPolicy.publicEgress.except | nindent 10 }}
{{- end -}}
