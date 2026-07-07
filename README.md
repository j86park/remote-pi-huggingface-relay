# Remote Pi Relay - Hugging Face Space Edition

This repository contains a lightweight, self-hosted WebSocket relay server for the [Remote Pi](https://github.com/jacobaraujo7/remote_pi) project. It is customized to run on a free Hugging Face Space to bypass ISP blocks (such as Rogers Ignite Advanced Security) on the default domain.

## Why This Exists

1. **Bypassing ISP Blocks:** Rogers Ignite blocks the default relay domain (`relay-rp1.jacobmoura.work`) at the router level. Self-hosting a private relay on Hugging Face serves as a neutral proxy outside your ISP's block list.
2. **20-Second Heartbeat:** Hugging Face automatically terminates idle connections after 60 seconds. This relay is modified to send ping signals back and forth every 20 seconds, keeping the connection alive indefinitely.
3. **Port 7860 Support:** Configured out-of-the-box to use port 7860 as required by Hugging Face Spaces.

## Quick Start: Deploy to Hugging Face Spaces

1. Create a free account on [Hugging Face](https://huggingface.co/).
2. Create a new **Space**:
   - **Name:** Any name you like (e.g., `remote-pi-relay`).
   - **SDK:** `Docker` (Blank template).
   - **Visibility:** `Public` (so your phone app can access it).
3. Clone your Space repository locally, copy these repository files into it, commit, and push. Hugging Face will automatically compile the Rust code and start the container.
4. Verify the deployment by visiting:
   ```
   https://<your-username>-<your-space-name>.hf.space/health
   ```
   It should respond with `OK`.

## Client Configuration

### 1. Configure the Desktop Agent (OMP)
Set the relay URL using the `remote-pi` CLI:
```bash
npx remote-pi set-relay https://<your-username>-<your-space-name>.hf.space
```

### 2. Configure the Mobile App
Open the **Remote Pi** mobile app on your phone, go to **Preferences / Settings**, and set the Relay URL to:
```
https://<your-username>-<your-space-name>.hf.space
```
*Note: Do not append a port number (like :7860). Hugging Face terminates TLS on port 443 automatically.*

## License

This project is licensed under the MIT License.
