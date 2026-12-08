# Lab 14 Sockets: TCP Socket Client/Server Simulated Banking

**Author:** Joey Hernandez  
**Date:** December 8, 2026  

## Overview
This project implements a basic TCP/IP client-server banking application in C using sockets (`AF_INET`, `SOCK_STREAM`). The server stores accounts in memory initialized with a starting balance of `$1,000.00`. And processes banking transactions over the sockets between client and server. It then logs all activity with date and time to `lab14transactions.log`.

## Files
* `Server.c` — TCP server - Handles account initialization, deposits, withdrawals, balance inquiries, and logging transactions.
* `Client.c` — TCP client - Connects to the server, asks user for an account number to initialize, shows usage, and waits for input from user
* `lab14transactions.log` — log of transactions made by Server.c

## Compilation
Compile both programs using Makefile

Make clean
make

./Server

./Client "server ip"