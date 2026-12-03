"""
LABORATÓRIO - versão corrigida do lab/app.py.

Correção: consulta parametrizada. O banco recebe o comando SQL e os dados
separados, então o que a pessoa digita nunca é interpretado como SQL.
Rode: python lab/app_seguro.py
"""
import sqlite3

from app import criar_banco


def login(conn, usuario, senha):
    # SEGURO: placeholders (?) e dados passados à parte
    sql = "SELECT id, usuario FROM usuarios WHERE usuario = ? AND senha = ?"
    return conn.execute(sql, (usuario, senha)).fetchone()


if __name__ == "__main__":
    conn = criar_banco()
    u = input("Usuário: ")
    s = input("Senha: ")
    resultado = login(conn, u, s)
    print(f"Bem-vindo, {resultado[1]}!" if resultado else "Usuário ou senha inválidos.")
