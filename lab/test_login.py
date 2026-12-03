"""
Valida no laboratório que a falha existe no app.py e foi mitigada no app_seguro.py.
Rode: python lab/test_login.py
"""
import app
import app_seguro

PAYLOAD = "' OR '1'='1"


def checar(nome, cond):
    print(f"[{'OK' if cond else 'FALHOU'}] {nome}")
    return cond


def main():
    conn = app.criar_banco()
    resultados = [
        checar("app.py: login legítimo funciona", app.login(conn, "maria", "maria2026") is not None),
        checar("app.py: senha errada é recusada", app.login(conn, "maria", "errada") is None),
        checar("app.py: SQL Injection ENTRA sem senha (falha confirmada)", app.login(conn, PAYLOAD, PAYLOAD) is not None),
        checar("app_seguro.py: login legítimo funciona", app_seguro.login(conn, "maria", "maria2026") is not None),
        checar("app_seguro.py: senha errada é recusada", app_seguro.login(conn, "maria", "errada") is None),
        checar("app_seguro.py: SQL Injection é bloqueado (mitigado)", app_seguro.login(conn, PAYLOAD, PAYLOAD) is None),
    ]
    print("\nTodos os testes passaram." if all(resultados) else "\nAlgum teste falhou.")
    raise SystemExit(0 if all(resultados) else 1)


if __name__ == "__main__":
    main()
