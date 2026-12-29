# Builds GDShare for GD 2.2091 with the local Geode SDK & CLI in .geode-sdk, so
# the global SDK (GEODE_SDK) and CLI are left alone. Doesn't install the mod, as
# the CLI would put it in whichever profile is current
$env:GEODE_SDK = "$PSScriptRoot\.geode-sdk"
# Keep local folder paths out of the built mod
$env:CL = "/d1trimfile:$PSScriptRoot\"
$env:_LINK_ = "/PDBALTPATH:%_PDB%"

cmake -S $PSScriptRoot -B "$PSScriptRoot\build" -G "Visual Studio 18 2026" -A x64 `
    "-DGEODE_CLI=$PSScriptRoot\.geode-sdk\cli\geode.exe" -DGEODE_DONT_INSTALL_MODS=ON
if ($LASTEXITCODE) { exit $LASTEXITCODE }
cmake --build "$PSScriptRoot\build" --config RelWithDebInfo --parallel 12 -- "-v:m" "-clp:NoSummary"
exit $LASTEXITCODE
