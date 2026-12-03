      - name: Executar testes de integridade
        run: psql -v ON_ERROR_STOP=1 -f 07-Testes/testes_integridade.sql
