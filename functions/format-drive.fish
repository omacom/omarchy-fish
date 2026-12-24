function format-drive
  if test (count $argv) -ne 2
    echo "Usage: format-drive <device> <name>"
    echo "Example: format-drive /dev/sda 'My Stuff'"
    printf "\nAvailable drives:\n"
    lsblk -d -o NAME -n | awk '{print "/dev/"$1}'
  else if not test -b "$argv[1]"
    echo "Error: $argv[1] is not a block device."
    return 1
  else
    set device $argv[1]
    set label $argv[2]
    echo "WARNING: This will completely erase all data on $device and label it '$label'."
    read -P "Are you sure you want to continue? (y/N): " confirm
    if string match -qr '^[Yy]$' -- $confirm
      sudo wipefs -a $device
      or begin; echo "Error: failed to wipe $device."; return 1; end
      sudo dd if=/dev/zero of="$device" bs=1M count=100 status=progress
      or begin; echo "Error: failed to zero $device."; return 1; end
      sudo parted -s $device mklabel gpt mkpart primary 1MiB 100% set 1 msftdata on
      or begin; echo "Error: failed to partition $device."; return 1; end

      # nvme0n1 and mmcblk0 end in a digit, so their partitions start with a p.
      if string match -qr '[0-9]$' -- $device
        set partition "$device"p1
      else
        set partition "$device"1
      end

      sudo partprobe $device; or true
      sudo udevadm settle; or true

      if sudo mkfs.exfat -n "$label" "$partition"
        echo "Drive $device formatted as exFAT and labeled '$label'."
      else
        echo "Error: failed to format $partition as exFAT."
        return 1
      end
    end
  end
end
