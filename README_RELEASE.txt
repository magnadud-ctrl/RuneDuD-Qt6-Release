RuneDuD Qt6 - Windows x64

1. Extract the complete folder to a location where your Windows account can write files (for example, Documents or Desktop; avoid Program Files).
2. Keep monsters.db in the same folder as RuneDuD_Qt6.exe.
3. Keep the complete skins folder beside the executable.
4. For the first launch, double-click Run RuneDuD.cmd. It installs the official Microsoft Visual C++ x64 runtime if needed, then starts RuneDuD_Qt6.exe. Windows may ask for permission to install the runtime.
5. RuneDuD.ini is created automatically beside the executable. Use Open SWEX Export to select your own SWEX JSON file. Personal SWEX exports and RuneDuD.ini settings are not included in this package.

The application reads monsters.db in read-only mode. Do not move the database
into the skins folder or rename it. If the database is absent, monster names
may fall back to the built-in catalog.

This package includes the Qt runtime, SQLite Qt SQL driver, skin image assets,
and the official Microsoft Visual C++ x64 Redistributable installer. The
launcher installs that runtime once when needed. It does not include developer
tools or a SWEX export. The database
contains the public SWARFARM Bestiary snapshot used when this release was built.
