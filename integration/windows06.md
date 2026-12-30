# Repeat the preserved Win64 milestone

This replay measures only SDK 01 and the 06 executables. Do not substitute the 07 builds, the workspace's new ZIP, a launcher, or a convenience report from gate.py. The latter contains no trusted lock. Work from this reviewed SDK checkout with LF files, the signed 01 fixture directory and the unchanged Windows package. Use a private temporary profile. No global SDK installation is necessary.

Use Windows PowerShell with Python 3.11+ x64, Git and Node on PATH. Set FORMA_ROOT to Forma at a48c91958ef0bc8a97aee77f6165d226830229cd with preserved PackagedTest files, CLI06 to the 06 forma.exe, SDK01 to the folder containing exactly the original four assets, and RECORDS06 to the original seven devsession recordings. Pin the adapter bytes from Git, including gate06.cmd CRLF and devsession.py LF. If line endings differ, extract Tools from a trusted git archive of that revision. See windows06.json for SHA-256 values and the receipt's actual dirty source identity. Review the recorded patch hash separately.

```powershell
$ErrorActionPreference = 'Stop'
function Invoke-SdkPython { py -3 @args; if ($LASTEXITCODE -ne 0) { throw "SDK check failed" } }
Invoke-SdkPython scripts/preflight.py windows
$root = $env:FORMA_ROOT
$base = Join-Path $root 'PackagedTest/Forma-1.0.0-06'
$native = "$base/Development/Windows/Forma/Binaries/Win64/Forma.exe"
$ship = "$base/Shipping/Windows/Forma/Binaries/Win64/Forma-Win64-Shipping.exe"
$dir = "dist/replay-$([guid]::NewGuid())"
New-Item -ItemType Directory -Path $dir -Force | Out-Null
Invoke-SdkPython scripts/integration.py lock --assets $env:SDK01 --replay06 --profiles integration/windows06.json --out "$dir/lock.json"
Invoke-SdkPython scripts/shipping.py $env:RECORDS06
```

Compare the two printed hashes on a trusted review channel. Set LOCK06_SHA and RECORDS06_SHA to independently approved lowercase values. The recording digest covers a sorted compact JSON map from file names to SHA-256 with a final LF. Results and transcripts may contain project data. Keep them private.

```powershell
$common = @('--gate','06','--lock',"$dir/lock.json",'--lock-sha',$env:LOCK06_SHA)
Invoke-SdkPython scripts/integration.py run @common --assets $env:SDK01 --build Win64-cli --binary $env:CLI06 --out "$dir/cli.json"
Invoke-SdkPython scripts/integration.py run @common --assets $env:SDK01 --build Win64-native --binary $native --runner "$root/Tools/gate06.cmd" --receipt "$base/evidence/client-development.json" --out "$dir/native.json"
Invoke-SdkPython scripts/integration.py run @common --assets $env:SDK01 --build Win64-shipping --binary $ship --runner "$root/Tools/devsession.py" --receipt "$base/evidence/client-shipping.json" --records $env:RECORDS06 --records-sha $env:RECORDS06_SHA --out "$dir/shipping.json"
```

Have reviewers approve the result digests independently, then supply CLI_RESULT_SHA, NATIVE_RESULT_SHA and SHIPPING_RESULT_SHA.

```powershell
Invoke-SdkPython scripts/integration.py validate @common --platform Win64 --result "$dir/cli.json" $env:CLI_RESULT_SHA --result "$dir/native.json" $env:NATIVE_RESULT_SHA --result "$dir/shipping.json" $env:SHIPPING_RESULT_SHA --out "$dir/report.json" --gaps "$dir/gaps.json"
```

Expect 21 passed and zero blocked or failed in milestones.06.byPlatform.Win64 only. Network, Mac, editor, release eligibility and the current SDK remain unverified. A failed producer can still write a result for diagnosis. Missing or malformed evidence stops verification.

## Recording a fresh external run

If recordings are missing, use the reviewed packs checkout at 7ee110885e7068f84d76c2f3d4bf222eda8c25f7. Set PACKS_ROOT. Use a fresh non-profile workspace with trusted paths without spaces or shell metacharacters. These commands launch the inner game with consent UI. Set up a disposable profile as in Forma Docs/WindowsIntegration.md. Do not run forma dev during the recorder session. The operator handles all prompts. Verify executable and adapter hashes against windows06.json before launch.

```powershell
$kit = "$env:PACKS_ROOT/scripts/shop-test.ps1"
$work = "C:/FormaDev/Work/record-$([guid]::NewGuid())"
$project = "$work/experience"
$rec = "$dir/records"
New-Item -ItemType Directory -Path $rec | Out-Null
$env:RECORDS06 = (Resolve-Path $rec).Path
$env:FORMA_DATA_DIR = "$dir/profile"
powershell -NoProfile -File $kit -Action setup -WorkDir $work -Cli $env:CLI06
$env:FORMA_TEST_OPERATOR_DIR = "$work/operator"
$recorder = "$root/Tools/devsession.py"
# With consent pending, wait for expiry. For the next launch refuse consent.
Invoke-SdkPython -B $recorder $project --expect timeout --record "$rec/timeout.json" -- $ship
Invoke-SdkPython -B $recorder $project --expect denied:consent --record "$rec/denied.json" -- $ship
Invoke-SdkPython -B $recorder $project --expect failure:wrong_experience --lock ('0' * 64) --record "$rec/failure.json" -- $ship
# Approve, then turn Developer Mode off within 30 seconds. Re-enable for the remaining runs.
Invoke-SdkPython -B $recorder $project --then revoked:disabled --stay 30 --record "$rec/revocation.json" -- $ship
Invoke-SdkPython -B $recorder $project --record "$rec/stop.json" -- $ship
Invoke-SdkPython -B $recorder $project --reload demo.catalog --record "$rec/reload.json" -- $ship
$change = "powershell -NoProfile -File $kit -Action startup-failure -WorkDir $work -Cli $env:CLI06"
Invoke-SdkPython -B $recorder $project --reload demo.catalog --change $change --failed reload_failed --record "$rec/rollback.json" -- $ship
Invoke-SdkPython scripts/shipping.py $rec
```

Reset test consent through the UI when necessary. Never bypass approval. The final change intentionally breaks the disposable catalog on disk. Use the kit's cleanup on that workspace when finished. External recordings prove the observed protocol and process liveness, not disk rollback by a real CLI. Also run the live watcher and startup-failure with -SkipCliSync separately for S5.
