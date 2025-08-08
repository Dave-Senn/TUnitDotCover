cls;

$project1 = "$PSScriptRoot\TestProject1\TestProject1.csproj"
$project2 = "$PSScriptRoot\TestProject2\TestProject2.csproj"

dotnet tool restore    
dotnet build -c Release    
dotnet test $project1 --no-build --no-restore --configuration Release --blame-hang-timeout 1m
dotnet test $project2 --no-build --no-restore --configuration Release --blame-hang-timeout 1m

write-Host "------------------------------------------------------------------------------"
Write-Host "Run dotcover xUnit" -ForegroundColor Green
dotnet dotcover cover-dotnet --Output="$PSScriptRoot\res\TestProject2.dotCover.dcvr" `
    --Filters="+:DotCoverTest;+:DotCoverTest.*;-:TestProject2;" `
    --AttributeFilters="System.Diagnostics.CodeAnalysis.ExcludeFromCodeCoverageAttribute;System.CodeDom.Compiler.GeneratedCodeAttribute" `
    -- test "$project2" --no-build --no-restore --configuration Release --blame-hang-timeout 1m

write-Host "------------------------------------------------------------------------------"
Write-Host "Run dotcover TUnit" -ForegroundColor Red
dotnet dotcover cover-dotnet --Output="$PSScriptRoot\res\TestProject1.dotCover.dcvr" `
    --Filters="+:DotCoverTest;+:DotCoverTest.*;-:TestProject1;" `
    --AttributeFilters="System.Diagnostics.CodeAnalysis.ExcludeFromCodeCoverageAttribute;System.CodeDom.Compiler.GeneratedCodeAttribute" `
    -- test "$project1" --no-build --no-restore --configuration Release --blame-hang-timeout 1m

    