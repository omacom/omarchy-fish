function iso2sd --description 'Write ISO file to SD card'
  if test (count $argv) -lt 1
    echo "Usage: iso2sd <input_file> [output_device]"
    echo "Example: iso2sd ~/Downloads/ubuntu-25.04-desktop-amd64.iso /dev/sda"
    return 1
  end

  set -l iso $argv[1]
  set -l drive $argv[2]

  if not test -f "$iso" -a -r "$iso"
    echo "Error: $iso does not exist or is not a readable file."
    return 1
  end

  if test -z "$drive"
    set -l available_sds (lsblk -dpno NAME | grep -E '/dev/sd')

    if test -z "$available_sds"
      echo "No SD drives found and no drive specified"
      return 1
    end

    # One drive per line: quoting the list would join them all into one choice.
    set drive (omarchy-drive-select (string join \n -- $available_sds | string collect))

    if test -z "$drive"
      echo "No drive selected"
      return 1
    end
  end

  if not test -b "$drive"
    echo "Error: $drive is not a block device."
    return 1
  end

  sudo dd bs=4M status=progress oflag=sync if="$iso" of="$drive"
  sudo eject "$drive"
end
