# pdsreader.py
"""Python reader for PDS files"""

import pdr  
import json
from multidict import MultiDict

def read(file_path):
    
    out = pdr.read(file_path)
    metadata = metadata2json(out.read_metadata())
    if getattr(out, 'IMAGE', None) is None:
        return None, metadata
    else:
        img = out.IMAGE
        return img, metadata

def metadata2json(md):
    return json.dumps(multiDict2dict(dict(md)))

def multiDict2dict(obj):
    if isinstance(obj, MultiDict):
        out = {}
        for k in obj.keys():
            values = obj.getall(k)
            if len(values) == 1:
                out[k] = values[0]
            else:
                out[k] = values
        return out
    elif isinstance(obj, dict):
        return {k: multiDict2dict(v) for k, v in obj.items()}
    elif isinstance(obj, list):
        return [multiDict2dict(v) for v in obj]
    elif isinstance(obj, pdr.Metadata):
        return multiDict2dict(dict(obj))
    else:
        return obj
