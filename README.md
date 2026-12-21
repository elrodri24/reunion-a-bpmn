# Reunión a BPMN en GitHub Codespaces

Convierte la transcripción de una reunión en un proceso en texto, espera tu aprobación y luego dibuja el `.bpmn`.

## Primera vez

1. En GitHub: **Code > Codespaces > Create codespace on main**. Espera a que termine la instalación.
2. En la terminal, comprueba que todo funciona:

   ```bash
   bash scripts/probar.sh
   ```

3. Ejecuta `claude` e inicia sesión. Si el navegador muestra un error de `localhost`, copia el enlace que aparece en la terminal, inicia sesión y pega el código.

## Uso

Arrastra tu `.vtt` a la carpeta `reuniones/`, ejecuta `claude` y escribe:

```
Procesa reuniones/ejemplo-pago-proveedores.vtt
```

Claude muestra la tabla y se detiene. Cuando respondas "aprobado", dibuja y valida. Los resultados quedan en `salidas/`; haz clic derecho y elige **Download** para llevarlos a Signavio.

## Qué se instala

| Componente | Origen | Versión |
|---|---|---|
| `reunion-a-proceso-texto` | Este repositorio, en `.claude/skills/` | - |
| `bpmn-generator` | [Stieges/bpmn-generator](https://github.com/Stieges/bpmn-generator) (MIT) | v4.0.0 |
| `human-gate` | [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) (MIT) | commit fijo |
| `summarize-meeting` | [phuryn/pm-skills](https://github.com/phuryn/pm-skills) (MIT) | commit fijo |
| `bpmnlint` | [bpmn-io/bpmnlint](https://github.com/bpmn-io/bpmnlint) (MIT) | 12.2.0 |

Las versiones se cambian al inicio de `.devcontainer/setup.sh`.

## Cuidado con los datos

`.gitignore` evita subir transcripciones y resultados al repositorio, pero los archivos sí quedan en el Codespace y Claude los lee. Usa datos ficticios mientras no tengas autorización de tu empresa.
