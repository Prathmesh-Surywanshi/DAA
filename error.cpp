address.sin_addr.s_addr = inet_addr(ip.c_str());

if (address.sin_addr.s_addr == INADDR_NONE)




Remove-Item (Get-PSReadLineOption).HistorySavePath