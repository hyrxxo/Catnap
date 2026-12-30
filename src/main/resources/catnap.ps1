param([int]$ProcId)
Add-Type @"
using System;
using System.Runtime.InteropServices;
public static class N {
  [DllImport("psapi.dll")] public static extern bool EmptyWorkingSet(IntPtr h);
}
"@
$p = [Diagnostics.Process]::GetProcessById($ProcId)
while (($line = [Console]::In.ReadLine()) -ne $null) {
  switch ($line.Trim()) {
    'sleep' { $p.PriorityClass = 'BelowNormal'; [void][N]::EmptyWorkingSet($p.Handle) }
    'trim'  { [void][N]::EmptyWorkingSet($p.Handle) }
    'wake'  { $p.PriorityClass = 'Normal' }
  }
}
