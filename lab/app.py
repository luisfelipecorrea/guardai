"""
LABORATÓRIO - CÓDIGO PROPOSITALMENTE VULNERÁVEL.
Não use em produção. Serve só para testar o GuardAI.

Login que monta o SQL juntando o que a pessoa digitou (SQL Injection).
Rode: python lab/app.py
"""
import sqlite3

DB = ":memory:"


def criar_banco():
    conn = sqlite3.connect(DB)
    conn.execute("CREATE TABLE usuarios (id INTEGER PRIMARY KEY, usuario TEXT, senha TEXT)")
    conn.execute("INSERT INTO usuarios (usuario, senha) VALUES ('admin', 'S3nhaF0rte!')")
    conn.execute("INSERT INTO usuarios (usuario, senha) VALUES ('maria', 'maria2026')")
    conn.commit()
    return conn


def login(conn, usuario, senha):
    # VULNERÁVEL: o texto digitado vira parte do comando SQL
    sql = "SELECT id, usuario FROM usuarios WHERE usuario = '" + usuario + "' AND senha = '" + senha + "'"
    return conn.execute(sql).fetchone()


if __name__ == "__main__":
    conn = criar_banco()
    u = input("Usuário: ")
    s = input("Senha: ")
    resultado = login(conn, u, s)
    print(f"Bem-vindo, {resultado[1]}!" if resultado else "Usuário ou senha inválidos.")
