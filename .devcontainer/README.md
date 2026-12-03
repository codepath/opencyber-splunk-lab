# Run the Splunk Lab in GitHub Codespaces

GitHub Codespaces runs the lab on a cloud computer and shows it in your browser. Use it if the lab does not run well on your own computer. You do not need to install Docker.

The steps in [Part 0](../instructions/lab_part0.md) still describe how to run the lab on your own computer. In a Codespace, follow the steps below instead of Part 0, then continue with [Part 1](../instructions/lab_part1.md).

## Steps

- [ ] Open the lab in a Codespace: <https://codespaces.new/codepath/opencyber-splunk-lab?quickstart=1>. Sign in to GitHub if asked, then click **Create new codespace**. The first start takes a few minutes.

- [ ] In the terminal at the bottom of the Codespace, start the lab:

  ```bash
  bash .devcontainer/start-lab.sh
  ```

- [ ] Type `y` and press Enter when the lab asks if you are ready.

- [ ] Wait for the "Splunk is ready!" message. The first start takes about 2 minutes. Later starts take 60 to 90 seconds.

- [ ] Open Splunk Web. The message in the terminal says `http://localhost:8000`, but in a Codespace you use a different address. The start script prints it before the lab starts. It looks like `https://<your-codespace-name>-8000.app.github.dev`. You can also open the **Ports** tab, find **Splunk Web (8000)**, and click the globe icon.

- [ ] Log in with:
  - **Username:** `admin`
  - **Password:** `codepath`

## Notes

- Keep the terminal open while you work. Closing it stops Splunk.
- A Codespace stops after 30 minutes without activity. Your saved searches, dashboards, and data are kept. Open the Codespace again from <https://github.com/codespaces> and run the start command again.
- Use the same Codespace for the whole lab. Your work is stored inside it. If you delete the Codespace, your work is deleted too. GitHub also deletes a Codespace that has not been used for 30 days.
- Stop the Codespace when you finish for the day. Go to <https://github.com/codespaces>, open the menu next to the Codespace, and click **Stop codespace**. A personal GitHub account includes a set number of free Codespaces hours each month, and a running Codespace uses them.
- Keep port 8000 **Private**, which is the default. Only you can open a private port.
