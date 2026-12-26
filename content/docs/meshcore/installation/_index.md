---
title: openHop Repeater Installation Guide
description: Installing a MeshCore repeater on a Raspberry Pi with openHop Repeater and its built-in web dashboard.
nav_weight: 4
authors:
  - beanfield
  - Json_18
series:
  - Guide
date: 2026-07-31T00:00:00-04:00
nav_icon:
  vendor: bs
  name: wrench
  color: green
---

Setting up a MeshCore repeater on a Raspberry Pi using **openHop Repeater**. Checked against openHop Repeater `1.1.5`.

<!--more-->

## What it is

openHop Repeater turns a Raspberry Pi and a LoRa HAT into an always-on MeshCore repeater. On the air it relays packets like any other MeshCore repeater. On your network it adds a web dashboard with packet history, signal graphs, and forwarding rules. A Pi draws far more power than a microcontroller board, so it suits sites with steady power and a network connection.

<figure style="max-width: 600px; margin: 1.5rem auto;">
<svg viewBox="0 0 520 520" role="img" aria-label="openHop Repeater on a Raspberry Pi. MeshCore radios reach the LoRa HAT over LoRa. The HAT connects over SPI to openHop Core, which passes packets to the repeater engine. Your browser reaches the dashboard on port 8000. Settings and data, and optional plugins, sit outside the openHop Repeater package." text-anchor="middle" font-family="inherit" style="display: block; width: 100%; height: auto;">
<defs><marker id="oh-arrow" viewBox="0 0 8 8" refX="7" refY="4" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M0,0.5 L8,4 L0,7.5 z" style="fill:var(--hb-secondary-color)"/></marker></defs>
<rect x="8" y="100" width="504" height="416" rx="12" stroke-width="1" style="fill:var(--hb-tertiary-bg);stroke:var(--hb-border-color)"/>
<text x="260" y="121" font-size="13.5" font-weight="600" style="fill:var(--hb-body-color)">Raspberry Pi</text>
<rect x="24" y="216" width="472" height="192" rx="12" stroke-width="2" style="fill:var(--hb-body-bg);stroke:var(--hb-primary)"/>
<text x="260" y="237" font-size="13.5" font-weight="600" style="fill:var(--hb-body-color)">openHop Repeater</text>
<rect x="40" y="4" width="204" height="56" rx="8" style="fill:var(--hb-body-bg);stroke:var(--hb-border-color)"/>
<text x="142" y="28" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">MeshCore radios</text>
<text x="142" y="46" font-size="12.5" style="fill:var(--hb-secondary-color)">companions and repeaters</text>
<rect x="276" y="4" width="204" height="56" rx="8" style="fill:var(--hb-body-bg);stroke:var(--hb-border-color)"/>
<text x="378" y="28" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">Your browser</text>
<text x="378" y="46" font-size="12.5" style="fill:var(--hb-secondary-color)">setup and dashboard</text>
<rect x="40" y="134" width="204" height="56" rx="8" style="fill:var(--hb-body-bg);stroke:var(--hb-border-color)"/>
<text x="142" y="158" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">LoRa HAT</text>
<text x="142" y="176" font-size="12.5" style="fill:var(--hb-secondary-color)">SX1262 radio</text>
<rect x="40" y="250" width="204" height="56" rx="8" style="fill:var(--hb-tertiary-bg);stroke:var(--hb-border-color)"/>
<text x="142" y="274" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">openHop Core</text>
<text x="142" y="292" font-size="12.5" style="fill:var(--hb-secondary-color)">radio driver and protocol</text>
<rect x="40" y="338" width="204" height="56" rx="8" style="fill:var(--hb-tertiary-bg);stroke:var(--hb-border-color)"/>
<text x="142" y="362" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">Repeater engine</text>
<text x="142" y="380" font-size="12.5" style="fill:var(--hb-secondary-color)">relays, filters, records</text>
<rect x="276" y="250" width="204" height="144" rx="8" style="fill:var(--hb-tertiary-bg);stroke:var(--hb-border-color)"/>
<text x="378" y="300" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">Dashboard and API</text>
<text x="378" y="318" font-size="12.5" style="fill:var(--hb-secondary-color)">settings</text>
<text x="378" y="336" font-size="12.5" style="fill:var(--hb-secondary-color)">packet history</text>
<text x="378" y="354" font-size="12.5" style="fill:var(--hb-secondary-color)">signal graphs</text>
<rect x="40" y="446" width="204" height="56" rx="8" style="fill:var(--hb-body-bg);stroke:var(--hb-border-color)"/>
<text x="142" y="470" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">Settings and data</text>
<text x="142" y="488" font-size="12.5" style="fill:var(--hb-secondary-color)">config, history, identity key</text>
<rect x="276" y="446" width="204" height="56" rx="8" style="fill:var(--hb-body-bg);stroke:var(--hb-border-color);stroke-dasharray:5 4"/>
<text x="378" y="470" font-size="15" font-weight="600" style="fill:var(--hb-body-color)">Plugins</text>
<text x="378" y="488" font-size="12.5" style="fill:var(--hb-secondary-color)">optional, own versions</text>
<line x1="142" y1="63" x2="142" y2="131" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="152" y="86" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">LoRa</text>
<line x1="142" y1="193" x2="142" y2="247" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="152" y="208" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">SPI</text>
<line x1="142" y1="309" x2="142" y2="335" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="152" y="326" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">packets</text>
<line x1="378" y1="63" x2="378" y2="247" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="388" y="86" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">HTTP, port 8000</text>
<line x1="247" y1="366" x2="273" y2="366" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<line x1="142" y1="397" x2="142" y2="443" stroke-width="1.5" marker-start="url(#oh-arrow)" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="152" y="431" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">reads and writes</text>
<line x1="378" y1="443" x2="378" y2="397" stroke-width="1.5" marker-end="url(#oh-arrow)" style="stroke:var(--hb-secondary-color)"/>
<text x="388" y="431" font-size="12.5" text-anchor="start" style="fill:var(--hb-secondary-color)">adds pages</text>
</svg>
<figcaption>Everything inside the blue outline is one package and upgrades together.</figcaption>
</figure>

{{< figure src="openhop-dashboard.webp" link="openhop-dashboard.webp" alt="openHop dashboard: packet counters, airtime over the last 24 hours, and packet types" caption="The dashboard after most of a day of Florida traffic. This test node was set to No TX, so it counts every packet as dropped." width="100%" >}}

## Requirements

- A Raspberry Pi with a 40-pin header, running Raspberry Pi OS Bookworm or later, 32- or 64-bit. openHop needs Python 3.10 or newer.
- A supported SX1262 LoRa HAT on SPI. UART-only HATs and SX1302/SX1303 concentrator boards are not supported.
- An antenna, connected before you start. The radio comes up as soon as setup finishes.
- A network connection.

openHop Repeater also supports USB and network modems, [Docker](https://docs.openhop.dev/projects/openhop-repeater/docker/), and [Proxmox](https://docs.openhop.dev/projects/openhop-repeater/proxmox-lxc/).

## 1. Install the repeater

`main` is upstream's stable branch.

```bash {linenos=false}
sudo apt update && sudo apt install -y git
cd ~
git clone --branch main https://github.com/openhop-dev/openhop_repeater.git
cd openhop_repeater
sudo bash ./manage.sh install
```

If SPI is off, the installer offers to enable it and then **reboots the Pi**. Once it is back up, start the install again:

```bash {linenos=false}
cd ~/openhop_repeater
sudo bash ./manage.sh install
```

The installer creates a `repeater` service user with hardware access, installs to `/opt/openhop_repeater` in its own venv, creates config and data directories, and starts the service. Logs go to the journal. The radio stays off until you finish step 2.

| Path | Contents |
|---|---|
| `/opt/openhop_repeater/` | venv and application files |
| `/etc/openhop_repeater/config.yaml` | configuration |
| `/var/lib/openhop_repeater/` | `repeater.db`, metrics, radio presets, plugins, and the node's identity key |
| `openhop-repeater.service` | the repeater |
| `openhop-plugin-manager.service` | optional plugins |

## 2. Set up in the browser

Open `http://<pi-ip>:8000/setup` right after installing. Until setup is finished, anyone who can reach port `8000` can complete it. Never expose that port to the internet.

1. **Repeater name.**
2. **Connection type and hardware board.** Pick **HAT GPIO Based Device**, then your exact board. The board sets the GPIO pins and TX power.
3. **Radio preset.** Pick `USA`, which matches [Regional Settings]({{< relref "/docs/meshcore/regional-settings/index.md" >}}). The preset card also shows the TX power that will be used. Check it before you continue. The notice that follows says `14 dBm` whatever your board is; the card is the correct value.
4. **Admin password**, 8 to 15 characters.

The service restarts and the radio starts with these settings.

{{< figure src="openhop-setup-board.webp" alt="openHop setup, step 4: the hardware board list with NebraHat-2W selected" caption="Pick your exact board." width="75%" >}}

{{< figure src="openhop-setup-preset.webp" alt="openHop setup, step 5: the USA preset selected, showing 910.525 MHz, SF7, BW62.5, CR5 and 8 dBm TX power" caption="The USA preset with a NebraHat-2W. The TX power comes from the board." width="75%" >}}

Boards with their own power amplifier need a lower TX power than a bare SX1262: the NebraHat-2W preset is `8` dBm, for example. If you have one, check that the number on the card is within the manufacturer's limit before you finish. A board with no stored value, such as the ZebraHatDuo, gets `14`. If your board is not listed, do not pick a similar one, because a preset with nearly the same pins can still run at `18` to `22` dBm.

## 3. Verify TX power

Do this after setup, after any config change, and after every upgrade.

```bash {linenos=false}
sudo grep -nE '^ +tx_power:' /etc/openhop_repeater/config.yaml
sudo journalctl -u openhop-repeater -b | grep 'Setting TX power'
```

The first command shows the configured value. Expect one line, under the `radio:` section. The pattern skips the commented examples that an upgrade adds to the file. The second shows what the radio was actually set to at its last start.

To change it, use **System → Radio Settings**. The dashboard accepts up to `22` dBm on every board and does not know your board's limit.

If you edit `config.yaml` by hand, `tx_power` belongs under `radio:`. A value under `sx1262:` is silently ignored.

## 4. Apply the Florida settings

- **Path hash:** openHop defaults to 1-byte and Florida uses [2-byte]({{< relref "/docs/meshcore/configuration/index.md" >}}#path-hash-size). Under **System → Repeater**, press **Edit Settings** and set **Path hash length** to 2 bytes, or run `set path.hash.mode 1` under **System → Terminal**.
- **Default region scope:** leave it unset. See [Region scopes]({{< relref "/docs/meshcore/regional-settings/index.md" >}}#region-scopes).

{{< figure src="openhop-path-hash.webp" alt="openHop dashboard, System then Repeater: Path hash length set to 2 bytes" caption="System → Repeater with the path hash set to 2 bytes." width="100%" >}}

## 5. Check that it works

Give it an hour, then open **Analytics → Statistics**. **Total RX** should climb while **CRC errors** stay low. To check that other nodes can hear it, press **Send Advert** in the menu and look for your repeater in the MeshCore app.

{{< figure src="openhop-statistics.webp" link="openhop-statistics.webp" alt="openHop Statistics page: packets per hour, noise floor over time, and flood and direct packet counts" caption="Analytics → Statistics over twelve hours. Total TX is zero because of No TX." width="100%" >}}

**RF Health Correlation** lines up noise, traffic, and CRC errors, which helps when reception drops. **System → System Stats** covers the Pi itself.

<div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 0 1rem;">
{{< figure src="openhop-rf-health.webp" link="openhop-rf-health.webp" alt="openHop RF Health Correlation page: noise floor, packet count, and CRC errors on one timeline" caption="Analytics → RF Health Correlation" width="100%" >}}
{{< figure src="openhop-system-stats.webp" link="openhop-system-stats.webp" alt="openHop System Statistics page: CPU, memory, disk, and uptime" caption="System → System Stats" width="100%" >}}
</div>

## 6. Optional: send packets to Florida Mesh over MQTT

{{< notice note "Not live yet" >}}
The Florida Mesh MQTT server does not accept MeshCore traffic yet. The settings below take effect once it does.
{{< /notice >}}

This makes your repeater an observer. It uploads the MeshCore packets it hears to `mqtt.areyoumeshingwith.us`, which feeds the [MeshCore Analyzer](https://analyzer.areyoumeshingwith.us). It signs in with its own node key, so there is no account to request.

1. Open **System → Observer** and press **Edit Settings**.
2. Set **IATA Code** to your nearest airport, for example `SRQ`.
3. Under **Broker Settings**, press **Add** and fill in the form as shown. **TLS** starts switched off, so turn it on.

   | Field | Value |
   |---|---|
   | Format | Meshcoretomqtt |
   | Transport | TCP |
   | Use JWT Auth | on |
   | Host and Audience | `mqtt.areyoumeshingwith.us` |
   | Port | `8883` |
   | TLS | on |
   | Insecure, Publish Neighbours | off |

4. Press **Done**, then **Save Settings**, then **Validate & Restart**.
5. Back on the same page, **Observer Status** should show the broker as **Connected**.

{{< figure src="openhop-mqtt-broker.webp" link="openhop-mqtt-broker.webp" alt="openHop Add Broker form filled in for mqtt.areyoumeshingwith.us" caption="The finished broker form." width="60%" >}}

Everything the repeater hears is uploaded, along with its name, public key, and signal readings. **Owner** and **Email** are optional; leave them blank to keep them private.

## 7. Optional dashboard: waev:outpost

The built-in dashboard needs nothing else. waev:outpost, the successor to the openHop Console, is an alternative interface that installs as a plugin:

1. Open **System → Plugins → Catalogue**, find **waev:outpost**, and press **Install**.
2. On the **Installed** tab, confirm it shows **RUNNING**, then open `http://<pi-ip>:8000/plugins/waev.outpost/`.
3. To make it the default, open **System → Web Options** and select the waev:outpost plugin under **Web Frontend**.

An existing standalone Console keeps working but gets no more updates. Follow the [migration steps](https://github.com/Treehouse-00/pymc_console-dist#move-to-the-plugin) to move to the plugin.

## 8. Managing the service

```bash {linenos=false}
sudo systemctl status openhop-repeater
sudo systemctl restart openhop-repeater
sudo journalctl -u openhop-repeater -f
```

`/setup` works only once. To change the board later, use **System → Radio Hardware**, restart the service, and repeat [step 3](#3-verify-tx-power).

## Upgrading

Everything inside the blue outline in the [diagram](#what-it-is) is one package. Never upgrade its parts on their own.

| Component | How to upgrade |
|---|---|
| Repeater, openHop Core, built-in dashboard, board and preset lists | Together, with the commands below. Each Repeater release requires one exact Core version, so do not upgrade Core with `pip`. |
| `config.yaml` | Your settings are kept and new options are added. |
| Plugins | Separately, after the Repeater. Open **System → Plugins → Catalogue**, press **Refresh**, then **Update**. |
| Raspberry Pi OS | With `apt`, as usual. After moving to a new major release, run `manage.sh upgrade` again, because openHop's Python environment is tied to the old Python version. |

The menu shows the running versions as `R:` for the Repeater and `Core:` for Core. Read the [release notes](https://github.com/openhop-dev/openhop_repeater/releases) before you upgrade, and stay on `main`; `dev` is for testing.

**1. Back up.** There is no rollback command, and database migrations are forward-only. The identity key is what other nodes know your repeater by, so losing it means starting over as a new node.

```bash {linenos=false}
sudo systemctl stop openhop-repeater
sudo cp -a /etc/openhop_repeater /root/openhop-etc-$(date +%F)
sudo cp -a /var/lib/openhop_repeater /root/openhop-lib-$(date +%F)
```

**2. Upgrade.** `manage.sh upgrade` installs whatever is in your checkout and fetches nothing, so pull first. It starts the service again when it is done.

```bash {linenos=false}
cd ~/openhop_repeater
git switch main
git pull --ff-only
sudo bash ./manage.sh upgrade
```

**3. Verify.** Repeat [step 3](#3-verify-tx-power), then update your plugins.

- The dashboard can also upgrade the Repeater, but only `manage.sh` refreshes the service file, system packages, and new config options. An existing install must run `manage.sh upgrade` once before the dashboard's upgrade works.
- Upgrading overwrites `/var/lib/openhop_repeater/radio-presets.json` and `radio-settings.json`. Local edits there are lost, including any board you added.
- Coming from `pyMC_Repeater`, follow [upstream's migration notes](https://docs.openhop.dev/projects/openhop-repeater/installation/#upgrading-an-older-pymc-installation).

## References

- openHop Repeater: <https://github.com/openhop-dev/openhop_repeater> · documentation: <https://docs.openhop.dev/projects/openhop-repeater/>
- waev:outpost plugin: <https://github.com/Treehouse-00/waev-outpost-plugin>
- MeshCore firmware: <https://github.com/meshcore-dev/MeshCore>
- NebraHat / ZebraHAT hardware: <https://github.com/wehooper4/Meshtastic-Hardware>
