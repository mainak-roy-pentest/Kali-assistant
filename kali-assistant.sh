#!/bin/bash
# Kali Assistant: A simple menu-driven helper tool for common tasks on Kali Linux

while true; do
  clear
  echo "====== Kali Assistant ======"
  echo "Select an option:"
  echo "1. Update & upgrade system"
  echo "2. List installed Kali tools"
  echo "3. Search for a tool"
  echo "4. Basic Nmap scan"
  echo "5. Show useful commands"
  echo "6. Exit"
  read -p "Enter choice [1-6]: " opt

  case $opt in
    1)
      echo "Updating system..."
      sudo apt update && sudo apt upgrade -y
      read -p "Press Enter to continue..."
      ;;
    2)
      echo "Listing installed Kali tools..."
      dpkg --get-selections | grep kali
      read -p "Press Enter to continue..."
      ;;
    3)
      read -p "Enter tool name to search: " tool
      apt search "$tool"
      read -p "Press Enter to continue..."
      ;;
    4)
      read -p "Enter target IP (or range): " target
      nmap -A -T4 "$target"
      read -p "Press Enter to continue..."
      ;;
    5)
      echo "Useful commands:"
      echo "  whoami          # Show your username"
      echo "  passwd          # Change your password"
      echo "  sudo ufw enable # Enable the firewall"
      echo "  history         # Show command history"
      echo "  man <tool>      # Read manual page for tool"
      read -p "Press Enter to continue..."
      ;;
    6)
      echo "Goodbye!"
      exit 0
      ;;
    *)
      echo "Invalid option."
      read -p "Press Enter to continue..."
      ;;
  esac
done
