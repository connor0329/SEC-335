if ($args.Count -ne 2) {
   Write-Host "Usage: .\dns-resolver.ps1 <Network Prefix> <DnsServer>"
   exit 1
}

$Networkprefix = $args[0]
$DnsServer = $args[1]

for ($i = 1; $i -le 254; $i++) {
   Resolve-DnsName -DnsOnly "$Networkprefix.$i" -Server $DnsServer -ErrorAction Ignore | `
   Select-Object @{Name='IP'; Expression={$_.Name.Split('.')[3,2,1,0] -join '.'}}, NameHost
}

