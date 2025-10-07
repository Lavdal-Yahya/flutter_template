#!/bin/bash

# Flutter Template Project Creator
# This script helps you create a new Flutter project from this template

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    print_error "Flutter is not installed or not in PATH"
    exit 1
fi

# Get project name
if [ -z "$1" ]; then
    echo "Usage: ./create_project.sh <project_name> [destination_directory]"
    echo "Example: ./create_project.sh my_awesome_app ~/Projects"
    exit 1
fi

PROJECT_NAME=$1
DESTINATION=${2:-"."}
PROJECT_PATH="$DESTINATION/$PROJECT_NAME"

print_status "Creating Flutter project: $PROJECT_NAME"
print_status "Destination: $PROJECT_PATH"

# Check if destination directory exists
if [ -d "$PROJECT_PATH" ]; then
    print_error "Directory $PROJECT_PATH already exists!"
    exit 1
fi

# Create project directory
mkdir -p "$PROJECT_PATH"

# Copy template files
print_status "Copying template files..."
cp -r . "$PROJECT_PATH/"

# Remove the creation script from the new project
rm -f "$PROJECT_PATH/create_project.sh"

# Navigate to project directory
cd "$PROJECT_PATH"

# Update pubspec.yaml with new project name
print_status "Updating project configuration..."
sed -i.bak "s/name: flutter_template/name: $PROJECT_NAME/g" pubspec.yaml
rm -f pubspec.yaml.bak

# Update app title in localization files
print_status "Updating localization files..."
# You can customize these titles as needed
sed -i.bak 's/"Flutter Template"/"'$PROJECT_NAME'"/g' lib/l10n/app_en.arb
sed -i.bak 's/"Modèle Flutter"/"'$PROJECT_NAME'"/g' lib/l10n/app_fr.arb
sed -i.bak 's/"قالب فلاتر"/"'$PROJECT_NAME'"/g' lib/l10n/app_ar.arb

# Clean up backup files
rm -f lib/l10n/*.bak

# Install dependencies
print_status "Installing dependencies..."
flutter pub get

# Generate localization files
print_status "Generating localization files..."
flutter gen-l10n

# Initialize git repository
print_status "Initializing git repository..."
git init
git add .
git commit -m "Initial commit: Flutter template project setup"

print_success "Project created successfully!"
print_status "Next steps:"
echo "  1. cd $PROJECT_PATH"
echo "  2. Add your custom fonts to assets/fonts/"
echo "  3. Add your images to assets/images/"
echo "  4. Customize colors in lib/core/theme/app_colors.dart"
echo "  5. Update app icon and splash screen"
echo "  6. Run: flutter run"

print_warning "Don't forget to:"
echo "  - Update Android app name in android/app/src/main/AndroidManifest.xml"
echo "  - Update iOS app name in ios/Runner/Info.plist"
echo "  - Add your custom fonts (Nunito and Poppins) to assets/fonts/"
echo "  - Review and customize the README.md"

print_success "Happy coding! 🚀"
