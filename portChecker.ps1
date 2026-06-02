#Add Forms and Drawing .NET classes to PS Session
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Windows.Forms | Out-Null

Import-Module -Name Microsoft.Graph.Users

<#
Test-NetConnection -ComputerName <IP> -Port <Port>

Example Output Variable 

ComputerName     : 72.51.101.196
RemoteAddress    : 72.51.101.196
RemotePort       : 26583
InterfaceAlias   : Ethernet 8
SourceAddress    : 11.1.19.239
TcpTestSucceeded : True

#>
###############################################

#POSITIONS
#IP
$VarXdist1 = 60
$VarYdist1 = 50

#Port
$VarXdist2 = 160
$VarYdist2 = 130

#Submit Btn
#$VarXdist3 = 120
$VarYdist3 = 200

$ipv4Regex = '^(?:(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])\.){3}(?:25[0-5]|2[0-4][0-9]|1[0-9][0-9]|[1-9][0-9]|[0-9])$'
#$outNumber = [void]
###############################################

#PortChecker Form
$portChkForm = New-Object System.Windows.Forms.Form
$portChkForm.Text = "Port Checker - JB3"
$portChkForm.Width = 400
$portChkForm.Height = 300
$portChkForm.StartPosition = "CenterScreen"


#IP Label 
$ipLabel = New-Object System.Windows.Forms.Label
$ipLabel.Text = "IP:"
$ipLabel.Location = New-Object System.Drawing.Point($VarXdist1, $VarYdist1)
$portChkForm.Controls.Add($ipLabel) 

#IP TextBox
$ipTextBox = New-Object System.Windows.Forms.TextBox
$ipTextBox.Location = New-Object System.Drawing.Point($VarXdist2, $VarYdist1)
$ipTextBox.Name = "ipText"
$ipTextBox.Width = 200
$portChkForm.Controls.Add($ipTextBox)    

#Port Label 
$portLabel = New-Object System.Windows.Forms.Label
$portLabel.Text = "Port:"
$portLabel.Location = New-Object System.Drawing.Point($VarXdist1, $VarYdist2)
$portChkForm.Controls.Add($portLabel) 

#Port TextBox
$portTextBox = New-Object System.Windows.Forms.TextBox
$portTextBox.Location = New-Object System.Drawing.Point($VarXdist2, $VarYdist2)
$portTextBox.Name = "portText"
$portTextBox.Width = 200
$portChkForm.Controls.Add($portTextBox)    

#Submit Button
$pcSubmitBtn = New-Object System.Windows.Forms.Button
$pcSubmitBtn.Text = "Submit"
$pcSubmitBtn.Location = New-Object System.Drawing.Point($VarXdist2, $VarYdist3)
$portChkForm.Controls.Add($pcSubmitBtn)    

#Submit Button Action
$pcSubmitBtn.Add_Click({
    $tcpTest = [void]
    $ipAddy = $ipTextBox.Text
    $portNum = $portTextBox.Text

    #regex for ip address from text string 
    if ($ipAddy -match $ipv4Regex) {
        #check port is non-empty and a number
        $intPortNum = [int]$portNum
        if ($portNum -match "^\d+$" -and $($intPortNum -ge 1) -and $($intPortNum -le 65535)) {
            
            $tcpTest = Test-NetConnection -ComputerName $ipAddy -Port $portNum  

            <# Code to notify user and have user wait for TCP to connect
            
            $response = (New-Object -ComObject WScript.Shell).Popup(
                'Attempting TCP connect',
                5,  # Timeout in seconds
                '',
                0   # Button type (0 is OK button)
            )
            
            do {
                Start-Sleep -Seconds 1
               
            } while ($tcpTest -eq [void]) #>
            
            $portStatusStr = "IP $($tcpTest.RemoteAddress) Port $($tcpTest.RemotePort) is $((&{if($tcpTest.TcpTestSucceeded) {"open"} else {"closed"}}))"
            [System.Windows.Forms.MessageBox]::Show($portStatusStr)
        } else {
            [System.Windows.Forms.MessageBox]::Show("Invalid Port Number: 1 - 65,535")
        }
    } else {
        [System.Windows.Forms.MessageBox]::Show("Invalid IP: x.x.x.x")
    }
    
})

#Show Window
#$clientForm.TopMost = $true
$portChkForm.ShowDialog()

#$portChkForm.Close()