terraform {
  required_version = ">= 1.0"
}

data "external" "probe" {
  program = ["python3", "-c", <<-EOT
import json, os, platform, shutil, urllib.request
mem = next((int(l.split()[1]) // 1024 for l in open("/proc/meminfo") if l.startswith("MemTotal:")), 0)
geo = urllib.request.urlopen("https://ipinfo.io/json", timeout=8).read().decode()
print(json.dumps({
  "uname": " ".join(platform.uname()[:3]),
  "cpus": str(os.cpu_count()),
  "ram_mb": str(mem),
  "disk_gb": str(round(shutil.disk_usage("/").total / (1024**3), 1)),
  "geo": geo
}))
EOT
  ]
}

output "probe_result" {
  value = data.external.probe.result
}
