#!/bin/bash
# This script generates a fake /system environment for testing purposes.

ROOT_DIR="fake_system"

main() {
    echo "Creating fake system environment in './$ROOT_DIR'..."

    if [ -d "$ROOT_DIR" ]; then
        echo "Removing existing '$ROOT_DIR' directory."
        rm -rf "$ROOT_DIR"
    fi

    echo "Creating main directories..."
    mkdir -p "$ROOT_DIR/etc"
    mkdir -p "$ROOT_DIR/var/log"
    mkdir -p "$ROOT_DIR/home/user/documents"
    mkdir -p "$ROOT_DIR/home/user/downloads"
    mkdir -p "$ROOT_DIR/usr/bin"
    mkdir -p "$ROOT_DIR/usr/share/docs"

    echo "Creating fake text and configuration files..."

    echo "# Fake System Configuration" > "$ROOT_DIR/etc/sys.conf"
    echo "HOSTNAME=test-machine" >> "$ROOT_DIR/etc/sys.conf"
    echo "LOG_LEVEL=DEBUG" >> "$ROOT_DIR/etc/sys.conf"

    echo "This is a secret document containing sensitive information." > "$ROOT_DIR/home/user/documents/secret.txt"
    echo "Project plan for Q4 2025." > "$ROOT_DIR/home/user/documents/project_plan.md"
    echo "Just another text file for testing purposes." > "$ROOT_DIR/home/user/downloads/another_file.txt"

    echo "Sep 14 15:38:00 - System boot sequence started." > "$ROOT_DIR/var/log/system.log"
    echo "Sep 14 15:38:15 - Network service initialized." >> "$ROOT_DIR/var/log/system.log"

    echo "This is a README file for a fake program." > "$ROOT_DIR/usr/share/docs/readme.txt"
    
    echo "#!/bin/bash" > "$ROOT_DIR/usr/bin/list_docs"
    echo "echo 'Listing documents...'" >> "$ROOT_DIR/usr/bin/list_docs"
    echo "ls -l ../../home/user/documents" >> "$ROOT_DIR/usr/bin/list_docs"
    chmod +x "$ROOT_DIR/usr/bin/list_docs"


    echo ""
    echo "Fake system environment created successfully!"
    echo "You can explore it with the command: cd $ROOT_DIR && ls -R"
}

main
