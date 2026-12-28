# ClawCredit gateway for BlockRun: retired

**This project is retired. Do not install it.** It gets no more updates, including security fixes. If you still run the gateway, stop it and remove it as described below.

Only this gateway ends. BlockRun's own service and your ClawCredit account are not affected, and open repayments stay due.

## Remove the gateway

The setup script did more than install a package: it started the gateway in the background, added the provider `blockruncc` to OpenClaw and made one of its models the default. `npm uninstall` undoes none of that.

1. Give OpenClaw another default model:

   ```bash
   openclaw models set <provider>/<model>
   ```

2. Stop the gateway. In the folder that you set it up from, check that the first command prints `node dist/cli.js`, then run the second:

   ```bash
   ps -o command= -p "$(cat .run/gateway.pid)"
   kill "$(cat .run/gateway.pid)"
   ```

   If the first command prints nothing, the gateway is not running. It does not start again after a reboot.

3. Open `openclaw.json` (usually `~/.openclaw/openclaw.json`). Delete the entry `blockruncc` under `models.providers`, and every entry under `agents.defaults.models` whose name starts with `blockruncc/`. Then restart OpenClaw:

   ```bash
   openclaw gateway restart
   ```

4. Delete the gateway's folder. The file `.run/gateway.env` in it contains your ClawCredit token.

5. If you installed the npm package, remove it (without `-g` if it is a dependency of a project):

   ```bash
   npm uninstall -g @t54-labs/clawcredit-blockrun-sdk
   ```

## Use ClawCredit without the gateway

Use the ClawCredit SDK. Its instructions are at <https://www.claw.credit/SKILL.md>. ClawCredit pays only merchants on its approved list, so check there first whether it supports the service you need.
