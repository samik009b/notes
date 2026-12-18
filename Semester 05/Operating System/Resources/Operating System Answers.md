
# Introduction
## **System Booting**

**Booting** is the process of starting a computer by loading the operating system kernel into main memory and initializing the system for use.

### **Steps of booting**

1. **Power on:** When the computer is switched on, the BIOS or UEFI firmware starts executing.
    
2. **Hardware diagnostics:** The firmware performs POST (Power-On Self-Test) to check the CPU, memory and other hardware devices.
    
3. **Loading boot loader:** The firmware locates and executes the bootstrap program or boot loader, such as GRUB.
    
4. **Loading kernel:** The boot loader locates the operating system kernel, loads it into RAM and transfers control to it.
    
5. **Hardware initialization:** The kernel initializes hardware, device drivers, memory management and other system resources.
    
6. **Mounting root file system:** The kernel mounts the root file system to access essential system files.
    
7. **Starting system services:** The kernel starts the initial process (such as `systemd` in Linux), which launches necessary system services.
    
8. **User interface:** The system displays the login screen or desktop, making the computer ready for use.

```mermaid
flowchart TD
    A[Power On] --> B[BIOS / UEFI]
    B --> C[Hardware Diagnostics]
    C --> D[Boot Loader]
    D --> E[Load Kernel into RAM]
    E --> F[Initialize Hardware]
    F --> G[Mount Root File System]
    G --> H[Start System Services]
    H --> I[Login Screen]
```
### **Types of booting**

- **Cold booting:** Starting a computer from a completely powered-off state.
    
- **Warm booting:** Restarting a computer without completely switching off its power.
