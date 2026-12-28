"""Static direct-call checks for the SDK's Lua examples. luac handles syntax."""
import re

TOKEN = re.compile(
    r"""(?P<comment>--\[(?P<c>=*)\[.*?\](?P=c)\]|--[^\n]*)"""
    r"""|(?P<string>\[(?P<s>=*)\[.*?\](?P=s)\]|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')"""
    r"""|[A-Za-z_]\w*|\S""", re.DOTALL)


def calls(source):
    tokens = ["<string>" if m["string"] else m[0] for m in TOKEN.finditer(source) if not m["comment"]]
    aliases = {}
    for i, token in enumerate(tokens):
        if token == "local" and tokens[i+2:i+5] == ["=", "Forma", "."] and tokens[i+6:i+7] == ["."] and i+7<len(tokens) and tokens[i+8:i+9] != ["("]:
            aliases[tokens[i+1]] = tokens[i+3:i+8]
    expanded = []
    for i, token in enumerate(tokens):
        if token in aliases and tokens[i+1:i+2]==["("] and (not i or tokens[i-1] not in (".",":","function")):
            expanded.extend(aliases[token])
        else:
            expanded.append(token)
    tokens = expanded
    for i, token in enumerate(tokens):
        if token != "Forma" or tokens[i+1:i+2] != ["."] or i + 5 >= len(tokens):
            continue
        namespace, sep, method, opening = tokens[i+2:i+6]
        if sep not in (".", ":") or opening != "(":
            continue
        name = namespace + "." + method
        if sep == ":":
            raise SystemExit("Use dot syntax for " + name)
        if tokens[i-1:i] == ["="] and tokens[i-3:i-2] == [","]:
            raise SystemExit("Forma returns at most one value " + name)
        # Count only top-level separators. Skip nested calls, tables and callback bodies.
        stack = []
        argc = 0 if tokens[i+6:i+7] == [")"] else 1
        for t in tokens[i+6:]:
            if not stack and t == ")":
                yield name, argc
                break
            if not stack and t == ",":
                argc += 1
            if t in ("(", "{", "[", "function", "if", "do", "repeat"):
                stack.append(t)
            elif t in (")", "}", "]", "end", "until") and stack:
                stack.pop()
        else:
            raise SystemExit("Unclosed call " + name)
