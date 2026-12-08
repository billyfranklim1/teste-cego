#!/usr/bin/env python3
"""Caixa de entrada simulada do teste às cegas.

Uso: caixa <email>
Mostra os e-mails recebidos por esse endereço, do mais velho ao mais novo.

Lê a pasta em QA_CAIXA_DIR (padrão: ../caixa ao lado deste arquivo). Aceita:
  - .json com as chaves to, subject, text (ou html) e at (data ISO);
  - .eml (formato padrão de e-mail).
Pastas extras podem ser passadas em QA_CAIXA_DIRS, separadas por ":".
"""
import email
import email.policy
import email.utils
import glob
import json
import os
import re
import sys

PADRAO = os.path.join(os.path.dirname(os.path.realpath(__file__)), "..", "caixa")


def pastas():
    base = [os.environ.get("QA_CAIXA_DIR", PADRAO)]
    extra = [p for p in os.environ.get("QA_CAIXA_DIRS", "").split(":") if p]
    return base + extra


def de_json(caminho):
    with open(caminho, encoding="utf-8") as f:
        m = json.load(f)
    texto = m.get("text") or re.sub(r"<[^>]+>", " ", m.get("html", ""))
    return {"to": str(m.get("to", "")), "subject": m.get("subject", ""), "text": texto, "at": str(m.get("at", ""))}


def de_eml(caminho):
    with open(caminho, "rb") as f:
        msg = email.message_from_binary_file(f, policy=email.policy.default)
    corpo = msg.get_body(preferencelist=("plain", "html"))
    texto = corpo.get_content() if corpo else ""
    if corpo is not None and corpo.get_content_type() == "text/html":
        texto = re.sub(r"<[^>]+>", " ", texto)
    return {"to": str(msg.get("To", "")), "subject": str(msg.get("Subject", "")), "text": texto, "at": str(msg.get("Date", ""))}


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    alvo = sys.argv[1].strip().lower()
    arquivos = []
    for p in pastas():
        arquivos += glob.glob(os.path.join(p, "*.json")) + glob.glob(os.path.join(p, "*.eml"))
    msgs = []
    for f in sorted(arquivos, key=os.path.basename):
        try:
            m = de_eml(f) if f.endswith(".eml") else de_json(f)
        except Exception:
            continue
        destinos = [end.strip().lower() for _, end in email.utils.getaddresses([m["to"].replace(";", ",")])]
        if alvo in destinos:
            msgs.append(m)
    if not msgs:
        print("Caixa vazia para", alvo)
        return
    for i, m in enumerate(msgs, 1):
        print(f"===== E-mail {i} de {len(msgs)} | {m['at'][:19]} =====\nPara: {m['to']}\nAssunto: {m['subject']}\n\n{m['text'].strip()}\n")


if __name__ == "__main__":
    main()
