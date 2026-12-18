<#
.SYNOPSIS
PowerShell runner for standalone skill repository pro-networking-warm-intro-followups.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/pro-networking-warm-intro-followups'
)

$ErrorActionPreference = 'Stop'
$SkillId = '489'
$SkillSlug = 'pro-networking-warm-intro-followups'
$RepoUrl = 'https://github.com/vbc-official/pro-networking-warm-intro-followups.git'

$RequiredInputs = @(
    @{ Field = 'Networking Objective'; Detail = 'Goal (e.g., career exploration, industry peers, mentorship, advisory, client referrals).' },
    @{ Field = 'Target Contacts / Tiers'; Detail = 'Key people or archetypes (dormant ties, 2nd-degree intros, cold industry leaders).' },
    @{ Field = 'User Background & Value'; Detail = 'Relevant experience, shared communities/alumni links, or helpful insights you can offer.' },
    @{ Field = 'Weekly Time Budget'; Detail = 'Realistic weekly minutes available for outreach and relationship maintenance.' }
)
$Checklist = @(
    'Lightweight personal CRM tracking template.',
    '4 outreach templates (dormant tie, cold peer, warm intro request, forwardable blurb).',
    '20-minute informational interview question bank.',
    '24-hour thank-you and 30-day closed-loop follow-up templates.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Building Authentic Professional Relationships and Warm Follow-Ups'
            Category = 'Career, Productivity & Creator'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
