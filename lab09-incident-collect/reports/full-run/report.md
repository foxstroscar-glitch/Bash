# Incident collection report

- Collected at: 2026-11-25T16:55:21+03:00
- Window requested: 5m
- Service: https://example.com
- Status: complete

## Summary

All collectors completed.

## filesystem

```text
/usr/lib/modules/6.18.58.1-microsoft-standard-WSL2 none overlay rw,nosuid,nodev,noatime,lowerdir=/modules/6.18.58.1-microsoft-standard-WSL2/modules,upperdir=/lib/modules/6.18.58.1-microsoft-standard-WSL2/rw/upper,workdir=/lib/modules/6.18.58.1-microsoft-standard-WSL2/rw/work,uuid=on
/usr/src/linux-headers-6.18.58.1-microsoft-standard-WSL2 /dev/sdb[/6.18.58.1-microsoft-standard-WSL2/linux-headers] ext4 ro,relatime
/mnt/wsl none tmpfs rw,relatime
/usr/lib/wsl/drivers drivers 9p ro,nosuid,nodev,noatime,aname=drivers;fmask=222;dmask=222,cache=0x5,access=client,msize=65536,trans=fd,rfd=8,wfd=8
/ /dev/sdd ext4 rw,relatime,discard,errors=remount-ro,data=ordered
/mnt/wslg none tmpfs rw,relatime
/mnt/wslg/distro /dev/sdd ext4 ro,relatime,discard,errors=remount-ro,data=ordered
/usr/lib/wsl/lib none overlay rw,nosuid,nodev,noatime,lowerdir=/gpu_lib_packaged:/gpu_lib_inbox,upperdir=/gpu_lib/rw/upper,workdir=/gpu_lib/rw/work,uuid=on
/init rootfs[/init] rootfs ro,size=4041096k,nr_inodes=1010274
/dev none devtmpfs rw,nosuid,relatime,size=4041096k,nr_inodes=1010274,mode=755
/sys sysfs sysfs rw,nosuid,nodev,noexec,noatime
/proc proc proc rw,nosuid,nodev,noexec,noatime
/dev/pts devpts devpts rw,nosuid,noexec,noatime,gid=5,mode=620,ptmxmode=000
/run none tmpfs rw,nosuid,nodev,mode=755
/run/lock none tmpfs rw,nosuid,nodev,noexec,noatime
/run/shm none tmpfs rw,nosuid,nodev,noatime
/dev/shm none tmpfs rw,nosuid,nodev,noatime
/run/user none tmpfs rw,nosuid,nodev,noexec,noatime,mode=755
/proc/sys/fs/binfmt_misc binfmt_misc binfmt_misc rw,relatime
/sys/fs/cgroup cgroup2 cgroup2 rw,nosuid,nodev,noexec,relatime,nsdelegate
/mnt/wslg/versions.txt none[/etc/versions.txt] overlay rw,relatime,lowerdir=/systemvhd,upperdir=/system/rw/upper,workdir=/system/rw/work,uuid=on
/mnt/wslg/doc none[/usr/share/doc] overlay rw,relatime,lowerdir=/systemvhd,upperdir=/system/rw/upper,workdir=/system/rw/work,uuid=on
/tmp/.X11-unix none[/.X11-unix] tmpfs ro,relatime
/mnt/c C:\x5c 9p rw,noatime,aname=drvfs;path=C:\x5c;uid=1000;gid=1000;symlinkroot=/mnt/,cache=0x5,access=client,msize=65536,trans=fd,rfd=6,wfd=6
/mnt/d D:\x5c 9p rw,noatime,aname=drvfs;path=D:\x5c;uid=1000;gid=1000;symlinkroot=/mnt/,cache=0x5,access=client,msize=65536,trans=fd,rfd=6,wfd=6
/run/user none[/run/user] tmpfs rw,relatime
/proc/sys/fs/binfmt_misc/status none[/wsl/binfmt-status-lock] tmpfs rw,nosuid,nodev,mode=755
/run/credentials/systemd-journald.service none tmpfs ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap
/dev/mqueue mqueue mqueue rw,nosuid,nodev,noexec,relatime
/sys/fs/fuse/connections fusectl fusectl rw,nosuid,nodev,noexec,relatime
/dev/hugepages hugetlbfs hugetlbfs rw,nosuid,nodev,relatime,pagesize=2M
/sys/kernel/tracing tracefs tracefs rw,nosuid,nodev,noexec,relatime
/sys/kernel/config configfs configfs rw,nosuid,nodev,noexec,relatime
/sys/kernel/debug debugfs debugfs rw,nosuid,nodev,noexec,relatime
/tmp tmpfs tmpfs rw,nosuid,nodev,nr_inodes=1048576
/run/credentials/systemd-resolved.service none tmpfs ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap
/tmp/.X11-unix none[/.X11-unix] tmpfs ro,relatime
/run/credentials/[REDACTED_EMAIL] none tmpfs ro,nosuid,nodev,noexec,relatime,nosymfollow,size=1024k,nr_inodes=1024,mode=700,noswap
/run/user/1000 tmpfs tmpfs rw,nosuid,nodev,relatime,size=809240k,nr_inodes=202310,mode=700,uid=1000,gid=1000
/mnt/wslg/run/user/1000 tmpfs tmpfs rw,nosuid,nodev,relatime,size=809240k,nr_inodes=202310,mode=700,uid=1000,gid=1000

```

## http

```text
url: https://example.com/
http_code: 200
time_total_seconds: 0.831904
remote_ip: 104.20.23.154

```

## log

```text
2026-11-25T16:49:47.928599+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: Attached scsi generic sg0 type 0
2026-11-25T16:49:47.928599+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: [sda] 1480544 512-byte logical blocks: (758 MB/723 MiB)
2026-11-25T16:49:47.928643+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: Attached scsi generic sg1 type 0
2026-11-25T16:49:47.928649+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: [sdb] 199456 512-byte logical blocks: (102 MB/97.4 MiB)
2026-11-25T16:49:47.928650+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: [sdb] Write Protect is on
2026-11-25T16:49:47.928650+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: [sda] Write Protect is on
2026-11-25T16:49:47.928651+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: [sda] Mode Sense: 0f 00 80 00
2026-11-25T16:49:47.928651+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: [sda] Write cache: disabled, read cache: enabled, doesn't support DPO or FUA
2026-11-25T16:49:47.928651+03:00 DESKTOP-ANAHPTO kernel: drop_monitor: Initializing network drop monitor service
2026-11-25T16:49:47.928654+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: [sdb] Mode Sense: 0f 00 80 00
2026-11-25T16:49:47.928655+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: [sdb] Write cache: disabled, read cache: enabled, doesn't support DPO or FUA
2026-11-25T16:49:47.928655+03:00 DESKTOP-ANAHPTO kernel: NET: Registered PF_INET6 protocol family
2026-11-25T16:49:47.928656+03:00 DESKTOP-ANAHPTO kernel: Segment Routing with IPv6
2026-11-25T16:49:47.928656+03:00 DESKTOP-ANAHPTO kernel: In-situ OAM (IOAM) with IPv6
2026-11-25T16:49:47.928656+03:00 DESKTOP-ANAHPTO kernel: NET: Registered PF_PACKET protocol family
2026-11-25T16:49:47.928659+03:00 DESKTOP-ANAHPTO kernel: 9pnet: Installing 9P2000 support
2026-11-25T16:49:47.928660+03:00 DESKTOP-ANAHPTO kernel: NET: Registered PF_VSOCK protocol family
2026-11-25T16:49:47.928660+03:00 DESKTOP-ANAHPTO kernel: hv_vmbus: registering driver hv_sock
2026-11-25T16:49:47.928661+03:00 DESKTOP-ANAHPTO kernel: IPI shorthand broadcast: enabled
2026-11-25T16:49:47.928661+03:00 DESKTOP-ANAHPTO kernel: sched_clock: Marking stable (1164633800, 2300600)->(1194764500, -27830100)
2026-11-25T16:49:47.928661+03:00 DESKTOP-ANAHPTO kernel: registered taskstats version 1
2026-11-25T16:49:47.928662+03:00 DESKTOP-ANAHPTO kernel: Loading compiled-in X.509 certificates
2026-11-25T16:49:47.928665+03:00 DESKTOP-ANAHPTO kernel: Demotion targets for Node 0: null
2026-11-25T16:49:47.928665+03:00 DESKTOP-ANAHPTO kernel: ima: No TPM chip found, activating TPM-bypass!
2026-11-25T16:49:47.928666+03:00 DESKTOP-ANAHPTO kernel: ima: Allocated hash algorithm: sha256
2026-11-25T16:49:47.928666+03:00 DESKTOP-ANAHPTO kernel: ima: No architecture policies found
2026-11-25T16:49:47.928666+03:00 DESKTOP-ANAHPTO kernel: RAS: Correctable Errors collector initialized.
2026-11-25T16:49:47.928667+03:00 DESKTOP-ANAHPTO kernel: clk: Disabling unused clocks
2026-11-25T16:49:47.928670+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:0: [sda] Attached SCSI disk
2026-11-25T16:49:47.928670+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:1: [sdb] Attached SCSI disk
2026-11-25T16:49:47.928671+03:00 DESKTOP-ANAHPTO kernel: Freeing unused kernel image (initmem) memory: 4120K
2026-11-25T16:49:47.928671+03:00 DESKTOP-ANAHPTO kernel: Write protecting the kernel read-only data: 34816k
2026-11-25T16:49:47.928671+03:00 DESKTOP-ANAHPTO kernel: Freeing unused kernel image (text/rodata gap) memory: 1684K
2026-11-25T16:49:47.928671+03:00 DESKTOP-ANAHPTO kernel: Freeing unused kernel image (rodata/data gap) memory: 1024K
2026-11-25T16:49:47.928672+03:00 DESKTOP-ANAHPTO kernel: Run /init as init process
2026-11-25T16:49:47.928675+03:00 DESKTOP-ANAHPTO kernel:   with arguments:
2026-11-25T16:49:47.928675+03:00 DESKTOP-ANAHPTO kernel:     /init
2026-11-25T16:49:47.928676+03:00 DESKTOP-ANAHPTO kernel:   with environment:
2026-11-25T16:49:47.928676+03:00 DESKTOP-ANAHPTO kernel:     HOME=/
2026-11-25T16:49:47.928676+03:00 DESKTOP-ANAHPTO kernel:     TERM=linux
2026-11-25T16:49:47.928677+03:00 DESKTOP-ANAHPTO kernel:     WSL_ROOT_INIT=1
2026-11-25T16:49:47.928717+03:00 DESKTOP-ANAHPTO kernel:     WSL_ENABLE_CRASH_DUMP=1
2026-11-25T16:49:47.928720+03:00 DESKTOP-ANAHPTO kernel: WSL (1 - ): WSL version 3.0.5.0
2026-11-25T16:49:47.928720+03:00 DESKTOP-ANAHPTO kernel: scsi 0:0:0:2: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
2026-11-25T16:49:47.928721+03:00 DESKTOP-ANAHPTO kernel: WSL (1 - mini_init): WSL user cgroup created with memory.max=8253095936 (totalram=8286650368, reserved=33554432)
2026-11-25T16:49:47.928721+03:00 DESKTOP-ANAHPTO kernel: WSL (1 - mini_init): WSL user cgroup cpu.max=1199000 100000 (nproc=12, reserved=1000us)
2026-11-25T16:49:47.928721+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: Attached scsi generic sg2 type 0
2026-11-25T16:49:47.928728+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] 4194312 512-byte logical blocks: (2.15 GB/2.00 GiB)
2026-11-25T16:49:47.928729+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] 4096-byte physical blocks
2026-11-25T16:49:47.928729+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] Write Protect is off
2026-11-25T16:49:47.928729+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] Mode Sense: 0f 00 00 00
2026-11-25T16:49:47.928730+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
2026-11-25T16:49:47.928730+03:00 DESKTOP-ANAHPTO kernel: EXT4-fs (sda): mounted filesystem 00000000-0000-0000-0000-000000000000 ro without journal. Quota mode: none.
2026-11-25T16:49:47.928733+03:00 DESKTOP-ANAHPTO kernel: EXT4-fs (sdb): mounted filesystem 00000000-0000-0000-0000-000000000000 ro without journal. Quota mode: none.
2026-11-25T16:49:47.928734+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:2: [sdc] Attached SCSI disk
2026-11-25T16:49:47.928734+03:00 DESKTOP-ANAHPTO kernel: tun: Universal TUN/TAP device driver, 1.6
2026-11-25T16:49:47.928734+03:00 DESKTOP-ANAHPTO kernel: bridge: filtering via arp/ip/ip6tables is no longer available by default. Update your scripts to load br_netfilter if you need this.
2026-11-25T16:49:47.928735+03:00 DESKTOP-ANAHPTO kernel: Adding 2097152k swap on /dev/sdc.  Priority:-2 extents:1 across:2097152k 
2026-11-25T16:49:47.928735+03:00 DESKTOP-ANAHPTO kernel: Bridge firewalling registered
2026-11-25T16:49:47.928738+03:00 DESKTOP-ANAHPTO kernel: hv_pci 84e694be-dd5a-4eb0-b60a-b859d2e23271: PCI VMBus probing: Using version 0x10003
2026-11-25T16:49:47.928739+03:00 DESKTOP-ANAHPTO kernel: hv_pci 84e694be-dd5a-4eb0-b60a-b859d2e23271: PCI host bridge to bus dd5a:00
2026-11-25T16:49:47.928739+03:00 DESKTOP-ANAHPTO kernel: pci_bus dd5a:00: root bus resource [mem 0xc00000000-0xe00001fff window]
2026-11-25T16:49:47.928739+03:00 DESKTOP-ANAHPTO kernel: pci_bus dd5a:00: No busn resource found for root bus, will use [bus 00-ff]
2026-11-25T16:49:47.928740+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: [1af4:105a] type 00 class 0x088000 conventional PCI endpoint
2026-11-25T16:49:47.928740+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 0 [mem 0xe00000000-0xe00000fff 64bit pref]
2026-11-25T16:49:47.928740+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 2 [mem 0xe00001000-0xe00001fff 64bit pref]
2026-11-25T16:49:47.928744+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 4 [mem 0xc00000000-0xdffffffff 64bit pref]
2026-11-25T16:49:47.928744+03:00 DESKTOP-ANAHPTO kernel: pci_bus dd5a:00: busn_res: [bus 00-ff] end is updated to 00
2026-11-25T16:49:47.928745+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 4 [mem 0xc00000000-0xdffffffff 64bit pref]: assigned
2026-11-25T16:49:47.928745+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 0 [mem 0xe00000000-0xe00000fff 64bit pref]: assigned
2026-11-25T16:49:47.928745+03:00 DESKTOP-ANAHPTO kernel: pci dd5a:00:00.0: BAR 2 [mem 0xe00001000-0xe00001fff 64bit pref]: assigned
2026-11-25T16:49:47.928745+03:00 DESKTOP-ANAHPTO kernel: virtio-pci dd5a:00:00.0: enabling device (0000 -> 0002)
2026-11-25T16:49:47.928750+03:00 DESKTOP-ANAHPTO kernel: virtiofs virtio1: discovered new tag: wslg
2026-11-25T16:49:47.928751+03:00 DESKTOP-ANAHPTO kernel: virtiofs virtio1: Cache len: 0x200000000 @ 0xc00000000
2026-11-25T16:49:47.928751+03:00 DESKTOP-ANAHPTO kernel: scsi 0:0:0:3: Direct-Access     Msft     Virtual Disk     1.0  PQ: 0 ANSI: 5
2026-11-25T16:49:47.928751+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: Attached scsi generic sg3 type 0
2026-11-25T16:49:47.928752+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] 2147483648 512-byte logical blocks: (1.10 TB/1.00 TiB)
2026-11-25T16:49:47.928752+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] 4096-byte physical blocks
2026-11-25T16:49:47.928752+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] Write Protect is off
2026-11-25T16:49:47.928756+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] Mode Sense: 0f 00 00 00
2026-11-25T16:49:47.928756+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] Write cache: enabled, read cache: enabled, doesn't support DPO or FUA
2026-11-25T16:49:47.928756+03:00 DESKTOP-ANAHPTO kernel: sd 0:0:0:3: [sdd] Attached SCSI disk
2026-11-25T16:49:47.928757+03:00 DESKTOP-ANAHPTO kernel: EXT4-fs (sdd): mounted filesystem 196717c5-c42e-4181-ba03-d1b8375a993d r/w with ordered data mode. Quota mode: none.
2026-11-25T16:49:47.928757+03:00 DESKTOP-ANAHPTO kernel: misc dxg: dxgk: dxgkio_is_feature_enabled: Ioctl failed: -22
2026-11-25T16:49:47.928757+03:00 DESKTOP-ANAHPTO kernel: misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -22
2026-11-25T16:49:47.928762+03:00 DESKTOP-ANAHPTO kernel: message repeated 2 times: [ misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -22]
2026-11-25T16:49:47.928763+03:00 DESKTOP-ANAHPTO kernel: misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -2
2026-11-25T16:49:47.928765+03:00 DESKTOP-ANAHPTO kernel: hv_balloon: Cold memory discard hypercall failed with status 1400000005
2026-11-25T16:49:47.928765+03:00 DESKTOP-ANAHPTO kernel: hv_balloon: Underlying Hyper-V does not support order less than 9. Hypercall failed
2026-11-25T16:49:47.928765+03:00 DESKTOP-ANAHPTO kernel: hv_balloon: Defaulting to page_reporting_order 9
2026-11-25T16:49:47.928769+03:00 DESKTOP-ANAHPTO kernel: systemd-journald[48]: Collecting audit messages is disabled.
2026-11-25T16:49:47.928769+03:00 DESKTOP-ANAHPTO kernel: systemd-journald[48]: Received client request to flush runtime journal.
2026-11-25T16:49:47.939752+03:00 DESKTOP-ANAHPTO systemd[1]: Started dbus.service - D-Bus System Message Bus.
2026-11-25T16:49:47.940217+03:00 DESKTOP-ANAHPTO chronyd[236]: chronyd version 4.8 starting (+CMDMON +REFCLOCK +RTC +PRIVDROP +SCFILTER +SIGND +NTS +SECHASH +IPV6 -DEBUG)
2026-11-25T16:49:47.942634+03:00 DESKTOP-ANAHPTO dbus-daemon[155]: [system] Successfully activated service 'org.freedesktop.systemd1'
2026-11-25T16:49:47.942765+03:00 DESKTOP-ANAHPTO chronyd[236]: Disabled control of system clock
2026-11-25T16:49:47.942971+03:00 DESKTOP-ANAHPTO chronyd[236]: Loaded 0 symmetric keys
2026-11-25T16:49:47.943553+03:00 DESKTOP-ANAHPTO chronyd[236]: Using leap second list /usr/share/zoneinfo/leap-seconds.list
2026-11-25T16:49:47.944105+03:00 DESKTOP-ANAHPTO chronyd[236]: Frequency -73.835 +/- 41.251 ppm read from /var/lib/chrony/chrony.drift
2026-11-25T16:49:47.944839+03:00 DESKTOP-ANAHPTO kernel: misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -2
2026-11-25T16:49:47.945253+03:00 DESKTOP-ANAHPTO chronyd[236]: Loaded seccomp filter (level 1)
2026-11-25T16:49:47.945472+03:00 DESKTOP-ANAHPTO systemd[1]: Started chrony.service - chrony, an NTP client/server.
2026-11-25T16:49:47.946255+03:00 DESKTOP-ANAHPTO chronyd[236]: Added pool 1.ntp.ubuntu.com
2026-11-25T16:49:47.946343+03:00 DESKTOP-ANAHPTO chronyd[236]: Added pool 2.ntp.ubuntu.com
2026-11-25T16:49:47.946387+03:00 DESKTOP-ANAHPTO chronyd[236]: Added pool 3.ntp.ubuntu.com
2026-11-25T16:49:47.946425+03:00 DESKTOP-ANAHPTO chronyd[236]: Added pool 4.ntp.ubuntu.com
2026-11-25T16:49:47.946477+03:00 DESKTOP-ANAHPTO chronyd[236]: Added pool ntp-bootstrap.ubuntu.com
2026-11-25T16:49:47.955463+03:00 DESKTOP-ANAHPTO snapd[164]: seclog.go:174: security logger enabled
2026-11-25T16:49:47.955584+03:00 DESKTOP-ANAHPTO snapd[164]: overlord.go:313: Acquiring state lock file
2026-11-25T16:49:47.955633+03:00 DESKTOP-ANAHPTO snapd[164]: overlord.go:318: Acquired state lock file
2026-11-25T16:49:47.955957+03:00 DESKTOP-ANAHPTO systemd[1]: Started wsl-pro.service - Bridge to Ubuntu Pro agent on Windows.
2026-11-25T16:49:47.968844+03:00 DESKTOP-ANAHPTO snapd[164]: daemon.go:277: started snapd/2.76.3 (series 16; classic; devmode; wsl) ubuntu/26.04 (amd64) linux/6.18.58.1-microsoft-stand.
2026-11-25T16:49:47.989605+03:00 DESKTOP-ANAHPTO snapd[164]: daemon.go:371: adjusting startup timeout by 30s (pessimistic estimate of 30s plus 5s per snap)
2026-11-25T16:49:47.990987+03:00 DESKTOP-ANAHPTO snapd[164]: backends.go:70: AppArmor status: apparmor not enabled
2026-11-25T16:49:48.017325+03:00 DESKTOP-ANAHPTO snapd[164]: standby.go:95: will consider standby after: 5s
2026-11-25T16:49:48.018435+03:00 DESKTOP-ANAHPTO systemd[1]: Started snapd.service - Snap Daemon.
2026-11-25T16:49:48.019127+03:00 DESKTOP-ANAHPTO dbus-daemon[155]: [system] Activating via systemd: service name='org.freedesktop.timedate1' unit='dbus-org.freedesktop.timedate1.service' requested by ':1.3' (uid=0 pid=164 comm="/usr/lib/snapd/snapd" label="kernel")
2026-11-25T16:49:48.023225+03:00 DESKTOP-ANAHPTO systemd[1]: Starting systemd-timedated.service - Time & Date Service...
2026-11-25T16:49:48.083650+03:00 DESKTOP-ANAHPTO networkd-dispatcher[160]: No valid path found for iwconfig
2026-11-25T16:49:48.083748+03:00 DESKTOP-ANAHPTO networkd-dispatcher[160]: No valid path found for iw
2026-11-25T16:49:48.097453+03:00 DESKTOP-ANAHPTO systemd[1]: Started networkd-dispatcher.service - Dispatcher daemon for systemd-networkd.
2026-11-25T16:49:48.102548+03:00 DESKTOP-ANAHPTO systemd[1]: Started systemd-timedated.service - Time & Date Service.
2026-11-25T16:49:48.102730+03:00 DESKTOP-ANAHPTO dbus-daemon[155]: [system] Successfully activated service 'org.freedesktop.timedate1'
2026-11-25T16:49:48.115739+03:00 DESKTOP-ANAHPTO systemd[1]: Finished snapd.seeded.service - Wait until snapd is fully seeded.
2026-11-25T16:49:48.116616+03:00 DESKTOP-ANAHPTO systemd[1]: snapd.autoimport.service - Auto import assertions from block devices skipped, no trigger condition checks were met.
2026-11-25T16:49:48.118684+03:00 DESKTOP-ANAHPTO unattended-upgrade-shutdown[234]: /usr/share/unattended-upgrades/unattended-upgrade-shutdown:250: PyGIDeprecationWarning: GLib.unix_signal_add is deprecated; use GLibUnix.signal_add instead
2026-11-25T16:49:48.118753+03:00 DESKTOP-ANAHPTO unattended-upgrade-shutdown[234]:   GLib.unix_signal_add(GLib.PRIORITY_DEFAULT, sig,
2026-11-25T16:49:48.419294+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:49:48.527123+03:00 DESKTOP-ANAHPTO landscape-config[158]: Registered:    False
2026-11-25T16:49:48.527213+03:00 DESKTOP-ANAHPTO landscape-config[158]: Config Path:   /etc/landscape/client.conf
2026-11-25T16:49:48.527255+03:00 DESKTOP-ANAHPTO landscape-config[158]: Data Path      /var/lib/landscape/client
2026-11-25T16:49:48.566385+03:00 DESKTOP-ANAHPTO systemd[1]: landscape-client.service: Skipped due to 'exec-condition'.
2026-11-25T16:49:48.566482+03:00 DESKTOP-ANAHPTO systemd[1]: Condition check resulted in landscape-client.service - Landscape client daemons being skipped.
2026-11-25T16:49:48.566639+03:00 DESKTOP-ANAHPTO systemd[1]: landscape-client.service: Consumed 361ms CPU time over 862ms wall clock time, 70.7M memory peak.
2026-11-25T16:49:48.566927+03:00 DESKTOP-ANAHPTO systemd[1]: Reached target multi-user.target - Multi-User System.
2026-11-25T16:49:48.567306+03:00 DESKTOP-ANAHPTO systemd[1]: Reached target graphical.target - Graphical Interface.
2026-11-25T16:49:48.567892+03:00 DESKTOP-ANAHPTO systemd[1]: Startup finished in 1.596s.
2026-11-25T16:49:48.681227+03:00 DESKTOP-ANAHPTO systemd[1]: dmesg.service: Deactivated successfully.
2026-11-25T16:49:49.068700+03:00 DESKTOP-ANAHPTO systemd[1]: Created slice user-1000.slice - User Slice of UID 1000.
2026-11-25T16:49:49.069529+03:00 DESKTOP-ANAHPTO systemd[1]: Starting [REDACTED_EMAIL] - User Runtime Directory /run/user/1000...
2026-11-25T16:49:49.095622+03:00 DESKTOP-ANAHPTO systemd[1]: Finished [REDACTED_EMAIL] - User Runtime Directory /run/user/1000.
2026-11-25T16:49:49.097865+03:00 DESKTOP-ANAHPTO systemd[1]: Starting [REDACTED_EMAIL] - User Manager for UID 1000...
2026-11-25T16:49:49.205014+03:00 DESKTOP-ANAHPTO systemd[375]: Queued start job for default target default.target.
2026-11-25T16:49:49.221989+03:00 DESKTOP-ANAHPTO systemd[375]: Created slice app.slice - User Application Slice.
2026-11-25T16:49:49.222118+03:00 DESKTOP-ANAHPTO systemd[375]: Started launchpadlib-cache-clean.timer - Clean up old files in the Launchpadlib cache.
2026-11-25T16:49:49.222199+03:00 DESKTOP-ANAHPTO systemd[375]: Started ubuntu-insights-collect.timer - "Run Ubuntu-Insights collect 5 mins after boot and every month relative to the activation time".
2026-11-25T16:49:49.222263+03:00 DESKTOP-ANAHPTO systemd[375]: Started ubuntu-insights-upload.timer - "Run Ubuntu-Insights upload 8 mins after boot and every week relative to the activation time".
2026-11-25T16:49:49.222334+03:00 DESKTOP-ANAHPTO systemd[375]: Reached target paths.target - Paths.
2026-11-25T16:49:49.222397+03:00 DESKTOP-ANAHPTO systemd[375]: Reached target timers.target - Timers.
2026-11-25T16:49:49.222734+03:00 DESKTOP-ANAHPTO systemd[375]: Starting dbus.socket - D-Bus User Message Bus Socket...
2026-11-25T16:49:49.222816+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on dirmngr.socket - GnuPG network certificate management daemon.
2026-11-25T16:49:49.222889+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on gpg-agent-browser.socket - GnuPG cryptographic agent and passphrase cache (access for web browsers).
2026-11-25T16:49:49.222954+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on gpg-agent-extra.socket - GnuPG cryptographic agent and passphrase cache (restricted).
2026-11-25T16:49:49.223551+03:00 DESKTOP-ANAHPTO systemd[375]: Starting gpg-agent-ssh.socket - GnuPG cryptographic agent (ssh-agent emulation)...
2026-11-25T16:49:49.224220+03:00 DESKTOP-ANAHPTO systemd[375]: Starting gpg-agent.socket - GnuPG cryptographic agent and passphrase cache...
2026-11-25T16:49:49.224285+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on keyboxd.socket - GnuPG public key management service.
2026-11-25T16:49:49.224355+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on pk-debconf-helper.socket - debconf communication socket.
2026-11-25T16:49:49.224421+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on snapd.session-agent.socket - REST API socket for snapd user session agent.
2026-11-25T16:49:49.224960+03:00 DESKTOP-ANAHPTO systemd[375]: Starting ssh-agent.socket - OpenSSH Agent socket...
2026-11-25T16:49:49.225971+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on systemd-ask-password.socket - Query the User Interactively for a Password.
2026-11-25T16:49:49.226725+03:00 DESKTOP-ANAHPTO systemd[375]: Starting wslg-session.service - WSLg user service...
2026-11-25T16:49:49.233270+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on dbus.socket - D-Bus User Message Bus Socket.
2026-11-25T16:49:49.233429+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on gpg-agent.socket - GnuPG cryptographic agent and passphrase cache.
2026-11-25T16:49:49.233567+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on ssh-agent.socket - OpenSSH Agent socket.
2026-11-25T16:49:49.246881+03:00 DESKTOP-ANAHPTO systemd[375]: Listening on gpg-agent-ssh.socket - GnuPG cryptographic agent (ssh-agent emulation).
2026-11-25T16:49:49.247015+03:00 DESKTOP-ANAHPTO systemd[375]: Reached target sockets.target - Sockets.
2026-11-25T16:49:49.247080+03:00 DESKTOP-ANAHPTO systemd[375]: Reached target basic.target - Basic System.
2026-11-25T16:49:49.247160+03:00 DESKTOP-ANAHPTO systemd[375]: Reached target default.target - Main User Target.
2026-11-25T16:49:49.247226+03:00 DESKTOP-ANAHPTO systemd[1]: Started [REDACTED_EMAIL] - User Manager for UID 1000.
2026-11-25T16:49:49.248318+03:00 DESKTOP-ANAHPTO systemd[1]: Started session-c1.scope - Session c1 of User coold.
2026-11-25T16:49:49.260043+03:00 DESKTOP-ANAHPTO systemd[375]: Finished wslg-session.service - WSLg user service.
2026-11-25T16:49:49.260126+03:00 DESKTOP-ANAHPTO systemd[375]: Startup finished in 132ms.
2026-11-25T16:49:49.420647+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:49:51.384114+03:00 DESKTOP-ANAHPTO snapd[164]: snapmgr.go:1675: performing periodic snap downloads cache cleanup
2026-11-25T16:49:51.384183+03:00 DESKTOP-ANAHPTO snapd[164]: snapmgr.go:1685: cannot clean store downloads cache: open /var/lib/snapd/cache: no such file or directory
2026-11-25T16:49:51.384225+03:00 DESKTOP-ANAHPTO snapd[164]: autorepair.go:177: WARNING: the system booted with an old initrd without unlocked status reporting
2026-11-25T16:49:51.422932+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:49:53.018111+03:00 DESKTOP-ANAHPTO snapd[164]: standby.go:101: standby conditions met, initiating standby...
2026-11-25T16:49:53.021545+03:00 DESKTOP-ANAHPTO snapd[164]: daemon.go:569: gracefully waiting for running hooks
2026-11-25T16:49:53.021604+03:00 DESKTOP-ANAHPTO snapd[164]: daemon.go:571: done waiting for running hooks
2026-11-25T16:49:55.427251+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:49:56.022551+03:00 DESKTOP-ANAHPTO snapd[164]: standby.go:121: standby monitoring stop requested
2026-11-25T16:49:56.022639+03:00 DESKTOP-ANAHPTO snapd[164]: overlord.go:568: Released state lock file
2026-11-25T16:49:56.022684+03:00 DESKTOP-ANAHPTO snapd[164]: seclog.go:189: security logger disabled
2026-11-25T16:49:56.022718+03:00 DESKTOP-ANAHPTO snapd[164]: daemon stop requested to wait for socket activation
2026-11-25T16:49:56.024719+03:00 DESKTOP-ANAHPTO systemd[1]: snapd.service: Deactivated successfully.
2026-11-25T16:49:59.478522+03:00 DESKTOP-ANAHPTO chronyd[236]: Selected source 185.125.190.123 (2.ntp.ubuntu.com)
2026-11-25T16:50:03.435538+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:50:18.144943+03:00 DESKTOP-ANAHPTO systemd[1]: Starting sysstat-collect.service - system activity accounting tool...
2026-11-25T16:50:18.145081+03:00 DESKTOP-ANAHPTO systemd[1]: systemd-timedated.service: Deactivated successfully.
2026-11-25T16:50:18.177610+03:00 DESKTOP-ANAHPTO systemd[1]: sysstat-collect.service: Deactivated successfully.
2026-11-25T16:50:18.177817+03:00 DESKTOP-ANAHPTO systemd[1]: Finished sysstat-collect.service - system activity accounting tool.
2026-11-25T16:50:19.451865+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:49:48.436845+03:00 DESKTOP-ANAHPTO kernel: message repeated 17 times: [ misc dxg: dxgk: dxgkio_query_adapter_info: Ioctl failed: -2]
2026-11-25T16:50:33.417913+03:00 DESKTOP-ANAHPTO kernel: WSL (157) ERROR: CheckConnection: getaddrinfo() failed: -5
2026-11-25T16:50:33.417953+03:00 DESKTOP-ANAHPTO kernel: hv_balloon: Max. dynamic memory size: 8152 MB
2026-11-25T16:50:51.484110+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:51:05.275419+03:00 DESKTOP-ANAHPTO chronyd[236]: Selected source 91.189.91.112 (3.ntp.ubuntu.com)
2026-11-25T16:51:51.544284+03:00 DESKTOP-ANAHPTO wsl-pro-service[181]: #033[33mWARNING#033[0m Daemon: could not connect to Windows Agent: could not get address: could not read agent port file "/mnt/c/Users/coold/.ubuntupro/.address": open /mnt/c/Users/coold/.ubuntupro/.address: no such file or directory
2026-11-25T16:51:55.548836+03:00 DESKTOP-ANAHPTO kernel: MemoryReclaim (158): drop_caches: 3

```

## memory

```text
               total        used        free      shared  buff/cache   available
Mem:           7.7Gi       528Mi       7.1Gi       4.1Mi       231Mi       7.2Gi
Swap:          2.0Gi          0B       2.0Gi

```

## os

```text
OS: Ubuntu 26.04
Linux DESKTOP-ANAHPTO 6.18.58.1-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Tue Oct 27 00:24:11 UTC 2026 x86_64 GNU/Linux

Tool versions:
GNU bash, version 5.3.9(1)-release (x86_64-pc-linux-gnu)
curl 8.18.0 (x86_64-pc-linux-gnu) libcurl/8.18.0 OpenSSL/3.5.5 zlib/1.3.1 brotli/1.2.0 zstd/1.5.7 libidn2/2.3.8 libpsl/0.21.2 libssh2/1.11.1 nghttp2/1.68.0 librtmp/2.3 mit-krb5/1.22.1 OpenLDAP/2.6.10
jq-1.8.1

```

## processes

```text
 16:55:20 up 5 min,  1 user,  load average: 0.02, 0.02, 0.00
    PID    PPID STAT %CPU %MEM COMMAND
   1042      83 S     1.4  0.0 (udev-worker)
      1       0 Ss    0.1  0.1 systemd
     83       1 Ss    0.0  0.1 systemd-udevd
     48       1 S<s   0.0  0.2 systemd-journal
    234       1 Ssl   0.0  0.4 unattended-upgr
    160       1 Ss    0.0  0.3 networkd-dispat
    375       1 Ss    0.0  0.1 systemd
     65       1 Ss    0.0  0.1 systemd-resolve
    181       1 Ssl   0.0  0.1 wsl-pro-service
    332     331 Ss    0.0  0.0 bash
    171       1 Ss    0.0  0.1 systemd-logind
    213       1 Ssl   0.0  0.0 rsyslogd
    155       1 Ss    0.0  0.0 dbus-daemon
    406     333 Ss+   0.0  0.0 bash
    236     153 S     0.0  0.0 chronyd
    153       1 Ss    0.0  0.0 chronyd-starter
    154       1 Ss    0.0  0.0 cron
      2       1 Sl+   0.0  0.0 init-systemd(Ub
      3       2 S+    0.0  0.0 init-watcher
      8       2 Sl+   0.0  0.0 init
    205       1 Ss+   0.0  0.0 agetty
    249     236 S     0.0  0.0 chronyd
    330       2 Ss    0.0  0.0 SessionLeader
    331     330 S     0.0  0.0 Relay(332)

```

## storage

```text
Filesystem     Type     Size  Used Avail Use% Mounted on
none           overlay  3.9G     0  3.9G   0% /usr/lib/modules/6.18.58.1-microsoft-standard-WSL2
/dev/sdb       ext4      97M   97M     0 100% /usr/src/linux-headers-6.18.58.1-microsoft-standard-WSL2
none           tmpfs    3.9G  4.0K  3.9G   1% /mnt/wsl
drivers        9p       112G  104G  7.7G  94% /usr/lib/wsl/drivers
/dev/sdd       ext4    1007G  2.5G  954G   1% /
none           tmpfs    3.9G   36K  3.9G   1% /mnt/wslg
none           overlay  3.9G     0  3.9G   0% /usr/lib/wsl/lib
rootfs         rootfs   3.9G  3.4M  3.9G   1% /init
none           tmpfs    3.9G  512K  3.9G   1% /run
none           tmpfs    3.9G     0  3.9G   0% /run/lock
none           tmpfs    3.9G     0  3.9G   0% /run/shm
none           overlay  3.9G   80K  3.9G   1% /mnt/wslg/versions.txt
none           overlay  3.9G   80K  3.9G   1% /mnt/wslg/doc
C:\            9p       112G  104G  7.7G  94% /mnt/c
D:\            9p       932G  851G   81G  92% /mnt/d
none           tmpfs    1.0M     0  1.0M   0% /run/credentials/systemd-journald.service
tmpfs          tmpfs    3.9G     0  3.9G   0% /tmp
none           tmpfs    1.0M     0  1.0M   0% /run/credentials/systemd-resolved.service
none           tmpfs    1.0M     0  1.0M   0% /run/credentials/[REDACTED_EMAIL]
tmpfs          tmpfs    791M   12K  791M   1% /run/user/1000

Inodes:
Filesystem       Inodes   IUsed    IFree IUse% Mounted on
none            1011554       6  1011548    1% /usr/lib/modules/6.18.58.1-microsoft-standard-WSL2
/dev/sdb           2256    2247        9  100% /usr/src/linux-headers-6.18.58.1-microsoft-standard-WSL2
none            1011554       2  1011552    1% /mnt/wsl
drivers             999 -999001  1000000     - /usr/lib/wsl/drivers
/dev/sdd       67108864   56652 67052212    1% /
none            1011554      23  1011531    1% /mnt/wslg
none            1011554       7  1011547    1% /usr/lib/wsl/lib
rootfs          1010274      12  1010262    1% /init
none            1011554     555  1010999    1% /run
none            1011554       2  1011552    1% /run/lock
none            1011554       1  1011553    1% /run/shm
none            1011554      55  1011499    1% /mnt/wslg/versions.txt
none            1011554      55  1011499    1% /mnt/wslg/doc
C:\                 999 -999001  1000000     - /mnt/c
D:\                 999 -999001  1000000     - /mnt/d
none               1024       1     1023    1% /run/credentials/systemd-journald.service
tmpfs           1048576       9  1048567    1% /tmp
none               1024       1     1023    1% /run/credentials/systemd-resolved.service
none               1024       1     1023    1% /run/credentials/[REDACTED_EMAIL]
tmpfs            202310      44   202266    1% /run/user/1000

```

## Checksums

```text
b2bd43605ed2aa1715e1ad2ab566311f99ce5643a9ed2d758c662d722098aecf  ./filesystem.txt
a2e53378e643d082d9b7170063f63ef7f9cd54822c0cbd6398c269caca2f5346  ./http.txt
2930db640a82f7c9710143e0cc43e7016aa4b1d52b75c51c0e1b7a7b3d3fe493  ./log.txt
e9642e1c4b6eab6df35e5593b9eb890fbb789d09ee0dcb3b2beb611b9e6c3937  ./memory.txt
a94f33c31134c2afcb9094882b7f89719844b4467c964f375c74ebc59c892a4e  ./os.txt
4506c848d71f341b8b703dd1040de834cb5cb550b7fcc76636da500af9d6aa40  ./processes.txt
b908a1be46753aa86715c99822c294cb6be77e331d1ad4e658280c6ec04522fe  ./storage.txt
```
