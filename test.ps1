cls;

$project = "$PSScriptRoot\TestProject1\TestProject1.csproj"

dotnet tool restore    
dotnet build -c Release    
dotnet test $project --no-build --no-restore --configuration Release --blame-hang-timeout 1m

Write-Host "Run dotcover" -ForegroundColor Red
dotnet dotcover cover-dotnet --Output="$PSScriptRoot\res\TestProject1.dotCover.dcvr" `
    --Filters="+:DotCoverTest;+:DotCoverTest.*;-:TestProject1;" `
    --AttributeFilters="System.Diagnostics.CodeAnalysis.ExcludeFromCodeCoverageAttribute;System.CodeDom.Compiler.GeneratedCodeAttribute" `
    -- test "$project" --no-build --no-restore --configuration Release --blame-hang-timeout 1m

    