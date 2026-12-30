import json, os, platform, shutil, urllib.request
import streamlit as st

def get_mem():
    try:
        for line in open("/proc/meminfo"):
            if line.startswith("MemTotal:"):
                return int(line.split()[1]) // 1024
    except Exception:
        return 0

try:
    geo = json.loads(urllib.request.urlopen("https://ipinfo.io/json", timeout=8).read().decode())
except Exception as e:
    geo = {"err": str(e)}

d = shutil.disk_usage("/")
info = {
    "ok": True,
    "platform": "streamlit-cloud",
    "uname": " ".join(platform.uname()[:3]),
    "cpus": os.cpu_count(),
    "ram_mb": get_mem(),
    "disk_gb": round(d.total / (1024**3), 1),
    "geo": geo,
}
st.title("KVK Wave 5 Probe")
st.json(info)
st.code("STREAMLIT_PROBE_JSON:" + json.dumps(info))
