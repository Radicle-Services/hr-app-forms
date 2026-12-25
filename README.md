# HR Forms Application

This repository contains an Oracle Forms application built on the Oracle HR sample schema.

The application serves as a practical demonstration of how to design, implement, and deploy modernized Oracle Forms for HR
management tasks. It also contains the database objects used to open the companion APEX application,
[hr-app-apex](https://github.com/radicle-it/hr-app-apex), with a signed token.

## Content

| Path | Content |
|---|---|
| `src/` | Forms modules: `login`, `console`, `employees` |
| `sql/` | Additional objects for the `HR` schema: tables, views, functions, procedures, triggers, privileges |
| `usr/cmp.sh` | Compiles the modules into `bin/` |
| `bsh/`, `win/` | Launchers for Linux/macOS and Windows |
| `lib/frmsal.jar` | Oracle Forms Stand Alone Launcher (FSAL) |

## Build

`usr/cmp.sh` reads its settings from `usr/env.sh`, which is not in the repository. Create it with:

```bash
export FORMS_INSTANCE=<path of the Forms instance>
export DB_CONNECT_STRING=<user>/<password>@<service>
```

The script ends with `git restore` on `src/*.fmb`: commit your changes to the modules before running it.

## Oracle Forms Stand Alone Launcher (FSAL)

Add the following parameters to application configuration section.

    baseSAAfile=webutilsaa.txt
    fsalcheck=true

## Run

The launchers expect a Forms configuration named `hr-app`. Those in the table use HTTP on port 9001; `win\run.bat <hostname>` uses
FSAL over HTTPS on the default port.

| Platform | FSAL | Java Web Start (JDK 8) |
|---|---|---|
| Linux/macOS | `bsh/fsal.sh` (localhost) | `bsh/jws.sh` (localhost) |
| Windows | `win\fsal.bat <hostname>` | `win\jws.bat <hostname>` |

## License

See [LICENSE](LICENSE).
