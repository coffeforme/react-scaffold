# Define the project structure
$directories = @(
    "src/redux",
    
    "src/hooks/api",
    "src/hooks/data",
    "src/hooks/pages",

    "src/components/atoms/Button",
    "src/components/molecules/FormField",
    "src/components/organisms/Header",

    "src/pages/authenticated/Dashboard/components",
    "src/pages/authenticated/Profile/components",

    "src/pages/static/Home",
    "src/pages/static/About",

    "src/pages/passthrough",

    "src/contexts/global",
    "src/contexts/pages",

    "src/infrastructure/api",
    "src/infrastructure/persistence",

    "src/routes",
    "src/styles",
    "src/types",
    "src/utils",
    "src/config"
)

$files = @{

    # App Entry
    "src/App.tsx" = ""
    "src/main.tsx" = ""

    # Config
    "src/config/env.ts" = ""

    # Redux
    "src/redux/store.ts" = ""
    "src/redux/selectors.ts" = ""
    "src/redux/exampleSlice.ts" = ""

    # Hooks
    "src/hooks/api/useAuthApi.ts" = ""
    "src/hooks/api/useUserApi.ts" = ""
    "src/hooks/data/useUserData.ts" = ""
    "src/hooks/pages/useProfilePage.ts" = ""

    # Components
    "src/components/atoms/Button/Button.tsx" = ""
    "src/components/atoms/Button/Button.module.css" = ""

    "src/components/molecules/FormField/FormField.tsx" = ""
    "src/components/molecules/FormField/FormField.module.css" = ""

    "src/components/organisms/Header/Header.tsx" = ""
    "src/components/organisms/Header/Header.module.css" = ""

    # Pages - Authenticated
    "src/pages/authenticated/Dashboard/Dashboard.tsx" = ""
    "src/pages/authenticated/Dashboard/useDashboardLogic.ts" = ""
    "src/pages/authenticated/Dashboard/components/Chart.tsx" = ""
    "src/pages/authenticated/Dashboard/components/Chart.module.css" = ""

    "src/pages/authenticated/Profile/Profile.tsx" = ""
    "src/pages/authenticated/Profile/useProfileLogic.ts" = ""

    # Pages - Static
    "src/pages/static/Home/Home.tsx" = ""
    "src/pages/static/Home/useHomeLogic.ts" = ""

    "src/pages/static/About/About.tsx" = ""
    "src/pages/static/About/useAboutLogic.ts" = ""

    # Pages - Passthrough
    "src/pages/passthrough/ExternalRedirect.tsx" = ""

    # Contexts
    "src/contexts/global/AuthContext.tsx" = ""
    "src/contexts/pages/ProfileContext.tsx" = ""

    # Infrastructure
    "src/infrastructure/api/axiosInstance.ts" = ""
    "src/infrastructure/api/authService.ts" = ""
    "src/infrastructure/api/userService.ts" = ""

    "src/infrastructure/persistence/authStorage.ts" = ""

    # Routes
    "src/routes/AppRouter.tsx" = ""
    "src/routes/AuthenticatedRoutes.tsx" = ""
    "src/routes/StaticRoutes.tsx" = ""
    "src/routes/ProtectedRoute.tsx" = ""

    # Styles
    "src/styles/global.css" = ""
    "src/styles/variables.css" = ""
    "src/styles/mixins.css" = ""

    # Types
    "src/types/User.ts" = ""
    "src/types/ApiResponse.ts" = ""

    # Utils
    "src/utils/formatDate.ts" = ""
    "src/utils/formatDate.test.ts" = ""
}

# Create directories
foreach ($directory in $directories) {
    if (!(Test-Path -Path $directory)) {
        New-Item -ItemType Directory -Path $directory -Force
        Write-Output "Created directory: $directory"
    } else {
        Write-Output "Directory already exists: $directory"
    }
}

# Create files
foreach ($file in $files.Keys) {
    if (!(Test-Path -Path $file)) {
        New-Item -ItemType File -Path $file -Force | Out-Null
        Set-Content -Path $file -Value $files[$file]
        Write-Output "Created file: $file"
    } else {
        Write-Output "File already exists: $file"
    }
}

Write-Output "Project structure created successfully."