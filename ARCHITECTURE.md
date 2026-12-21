# Architecture

## Overview

Data Removal Tracker is distributed through a self-contained Windows batch launcher.

The repository's primary application distribution file is:

`DataRemovalTracker-SelfContained.bat`

## Main components

### 1. Windows launcher

The BAT file is the primary entry point.

It is responsible for starting the application's setup and launch processes.

### 2. Application installation

The launcher contains application distribution and installation logic.

The installed application is separate from the repository source file.

### 3. Runtime environment

The application may use a local Python environment and installed dependencies.

The launcher is responsible for the relevant setup and maintenance operations.

### 4. Local application interface

The application provides a local dashboard.

The documented local address is:

`http://127.0.0.1:8765`

### 5. Local data

Application data and backups are stored locally according to the application's implementation.

Do not assume that every file in the installation directory is safe to delete.

## Design principles

- Preserve the self-contained launcher distribution.
- Avoid unnecessary external runtime dependencies.
- Keep application data separate from distributable source files.
- Make installation and repair repeatable.
- Provide useful diagnostics.
- Avoid exposing sensitive information.
- Maintain compatibility with supported Windows systems.

## Repository structure

The repository contains the main launcher, documentation, licensing information, and GitHub automation.

## Implementation accuracy

This document describes the intended high-level architecture. Exact internal modules, data formats, dependency versions, and network behavior should be documented only after inspecting the corresponding application source code.
