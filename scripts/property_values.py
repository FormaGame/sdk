"""Proposal-only local value checks. Cooked compatibility and authorization stay native."""
import math
import re


def finite(value):
    return type(value) in (int, float) and -1.7976931348623157e308 <= value <= 1.7976931348623157e308


def matches(kind, value, api, depth=0):
    if depth > 8:
        return False
    if kind.endswith("[]"):
        return type(value) is list and len(value)<=64 and all(matches(kind[:-2], v, api, depth+1) for v in value)
    if kind in ("number","integer"):
        return finite(value) and (kind=="number" or type(value) is int and -(2**63)<=value<2**63)
    if kind=="boolean":
        return type(value) is bool
    if kind=="FormaPayload":
        if type(value) is dict:
            return all(type(k) is str and matches(kind,v,api,depth+1) for k,v in value.items())
        if type(value) is list:
            return all(matches(kind,v,api,depth+1) for v in value)
        return type(value) in (bool,str) or finite(value)
    if kind=="table<string,number>":
        return type(value) is dict and 1<=len(value)<=64 and all(
            type(k) is str and k and finite(v) and -1<=v<=1 for k,v in value.items())
    if kind in api["enums"]:
        return value in api["enums"][kind]
    if kind in api["handles"]:
        return type(value) is dict and set(value)=={"fixtureHandle"} and value["fixtureHandle"]==kind
    if kind in api["types"]:
        if type(value) is not dict:
            return False
        schema=api["types"][kind]
        fields={k.rstrip("?"):v for k,v in schema.items()}
        return (value.keys()<=fields.keys() and all(k in value or k.endswith("?") for k in schema)
                and all(matches(fields[k],v,api,depth+1) for k,v in value.items()))
    return (kind=="string" or kind=="FormaAssetId") and type(value) is str and "\0" not in value


def valid(prop, value, api, state):
    """Check one encoded property against a snapshot of the final candidate record."""
    if not matches(prop["type"],value,api):
        return False
    name, kind = prop["name"], prop["type"]
    if kind in ("integer","number"):
        if prop["id"]=="Camera.fov":
            return 1 < value < 179
        limits=re.search(r"\[([^,]+), ([^\]]+)\]",prop["range"])
        if not limits:
            return False
        def bound(text):
            return state.get(text) if text.isalpha() else float(text)
        lo, hi = map(bound,limits.groups())
        if not finite(lo) or not finite(hi) or not lo<=value<=hi:
            return False
        if prop["group"]=="VehicleHandling":
            if name=="maxRpm" and value<=state["idleRpm"]:
                return False
            if name=="idleRpm" and value>=state["maxRpm"]:
                return False
        if prop["id"]=="Movement.walkSpeed":
            return value<=state["run"]
    if kind=="FormaCurve":
        keys=value["keys"]
        if value["easing"]!="linear" or not 2<=len(keys)<=16:
            return False
        maximum={"torqueCurve":state.get("torque"), "inductionCurve":4}.get(name,1)
        end=state.get("maxRpm") if name in ("torqueCurve","inductionCurve") else 1000 if name=="steeringCurve" else 1
        return (finite(maximum) and finite(end) and all(set(k)=={"time","value"} and
                0<=k["time"]<=end and 0<=k["value"]<=maximum for k in keys)
                and all(a["time"]<b["time"] for a,b in zip(keys,keys[1:])))
    if kind=="FormaColor":
        return all(0<=v<=1 for v in value.values())
    if kind=="FormaAssetId":
        return bool(re.fullmatch(r"[a-zA-Z0-9_.-]{1,128}",value))
    if kind=="string":
        if name in ("plateText","visualPlateText"):
            return bool(re.fullmatch("[A-Za-z0-9 ]{1,8}",value))
        if name=="labelText":
            return len(value)<=32 and value.isprintable()
        return 1<=len(value.encode())<=64 and value.isprintable()
    if name=="gearRatios":
        return 1<=len(value)<=10 and value[-1]>0 and all(a>b for a,b in zip(value,value[1:]))
    if kind=="FormaVector2":
        if name=="resolution":
            return 64<=value["x"]<=3840 and 64<=value["y"]<=2160
        if name=="size":
            return min(value.values())>0 and (not prop["group"].startswith("HUD") or max(value.values())<=1)
        if name in ("position","offset"):
            return all(0<=n<=1 for n in value.values())
    if kind.endswith("[]"):
        if name in ("openDoors","windows"):
            return len(set(value))==len(value)<=16 and all(i>=1 for i in value)
        return len(value)<=(32 if name=="decals" else 16)
    return True
