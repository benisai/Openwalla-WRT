# Openwalla-WRT Privacy Policy

Last updated: October 25, 2026

Openwalla-WRT is an open-source mobile application for managing OpenWrt routers. This policy explains what information the app handles, where it is stored, and the choices available to you.

## 1. Information Openwalla-WRT Handles

### Router connection information

- Openwalla-WRT uses the router address, username, password, and connection preferences that you provide to connect to your router.
- Saved credentials and API tokens are stored on your device using platform-provided secure storage through `flutter_secure_storage`.
- Access-point Wi-Fi passwords are also saved in platform secure storage for viewing and QR sharing while offline. They remain separate from the unencrypted display snapshots and are deleted when you remove the router profile.
- The Openwalla-WRT project does not operate a service that receives or stores your router credentials.

### Router and network data

- Openwalla-WRT reads router status, interfaces, connected devices, traffic information, logs, and configuration data to provide the features you request.
- This information normally travels directly between your device and your OpenWrt router.
- The app keeps per-router JSON snapshots of recently fetched dashboard, device, network, Wi-Fi, and network-performance display data in its private local storage for offline viewing. Snapshots exclude credential fields such as Wi-Fi passwords and session tokens; the cached display data is not separately encrypted.
- Some optional Openwalla-WRT components store monitoring data on your router, including SQLite databases created by the router helper scripts.

### Optional self-hosted Openwalla-WRT Server

- You may configure the app to connect to an Openwalla-WRT Server that you or your administrator operates, including a server hosted on a LAN or VPS.
- When enabled, the app sends requests to the server address you configure. The server may process or store network-flow and tunnel-status data according to that deployment's configuration.
- Openwalla-WRT does not provide or control that server. The server operator is responsible for its security, retention, access, and deletion policies.

### Internet requests

- Openwalla-WRT may request public files from the project's GitHub repository to check published app or router-component versions, open documentation, or install router components that you select.
- Router setup may download packages from OpenWrt or package-provider repositories selected by the router.
- These providers may receive ordinary connection metadata, such as an IP address, under their own privacy policies. Openwalla-WRT does not include router credentials or router data in its GitHub version and documentation requests.
- Openwalla-WRT does not include advertising, analytics SDKs, or third-party tracking.

## 2. How Information Is Used

Openwalla-WRT uses this information only to:

- authenticate with and manage routers you configure;
- display router, device, traffic, and system information;
- run actions that you request, such as changing settings or installing components;
- connect to an optional self-hosted Openwalla-WRT Server; and
- save your app preferences and connection profiles.

## 3. Sharing and Sale of Data

- The Openwalla-WRT project does not sell personal information.
- The Openwalla-WRT project does not receive or share your router credentials, router data, or network-flow data.
- Data may be handled by a router, server, VPN, proxy, or other infrastructure that you or your administrator configures. Those systems are outside the Openwalla-WRT project's control.

## 4. Data Retention and Deletion

- Removing a router profile deletes that profile's locally stored app credentials, settings, and offline snapshot.
- Openwalla-WRT does not create an Openwalla-WRT cloud account, so there is no developer-hosted account to delete.
- Uninstalling Openwalla-WRT removes app data according to the mobile operating system's normal behavior.
- Data stored by router helper components remains on the router until you remove it or uninstall those components.
- Data stored by an optional Openwalla-WRT Server must be deleted from that self-hosted deployment by its operator.

## 5. Security

- Sensitive saved values use platform secure storage where supported.
- Openwalla-WRT supports HTTPS and SSH connections. HTTP may also be used for local routers when you configure it.
- You are responsible for securing your router, mobile device, and any optional Openwalla-WRT Server. Strong passwords, current OpenWrt software, HTTPS, and restricted network access are recommended.
- No method of storage or transmission can be guaranteed to be completely secure.

## 6. Children's Privacy

Openwalla-WRT is not directed to children under 13, and the project does not knowingly collect personal information from children.

## 7. Changes to This Policy

This policy may be updated when Openwalla-WRT's functionality or data practices change. The current version will be published in the project repository and linked from the app.

## 8. Contact

Questions or concerns may be submitted through the [Openwalla-WRT issue tracker](https://github.com/benisai/Openwalla-WRT/issues).
