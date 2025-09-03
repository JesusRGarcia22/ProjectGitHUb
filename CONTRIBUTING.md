# Guía de Contribución

¡Gracias por querer contribuir! Para mantener el orden:

1. **Issue primero:** Abre un *issue* describiendo el cambio o bug.
2. **Ramas:** Usa ramas con prefijo descriptivo, por ejemplo `feat/…`, `fix/…`, `docs/…`.
3. **Commits:** Mensajes en imperativo y concisos. Ej: `fix: corregir cálculo cuando T es decimal`.
4. **Formato:** Sigue shellcheck y buenas prácticas de Bash.
5. **PRs:** Incluye descripción clara, pasos para probar y *checklist*.

## Configuración local

```bash
git clone https://github.com/<tu-usuario>/<tu-repo>.git
cd <tu-repo>
chmod +x simple-interest.sh
```

## Pruebas rápidas

```bash
./simple-interest.sh 1000 5 2   # 100.00
./simple-interest.sh 2000 7.5 3 # 450.00
```

## Código de conducta
Al contribuir aceptas el `CODE_OF_CONDUCT.md`.
