#!/bin/bash
# Pre-Push Checklist Script
# Run this before pushing to GitHub

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║          PRE-PUSH VERIFICATION CHECKLIST                      ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

PASS=0
FAIL=0

# Test 1: Structure
echo "🔍 Test 1: Project Structure"
if [ -d "src" ] && [ -d "infra" ] && [ -d "scripts" ] && [ -d "tests" ]; then
    echo "   ✅ All directories exist"
    ((PASS++))
else
    echo "   ❌ Missing directories"
    ((FAIL++))
fi
echo ""

# Test 2: Source files
echo "🔍 Test 2: Source Code Files"
FILES=("src/config.py" "src/producer/main.py" "src/consumer/main.py" "src/model/train.py" "src/dashboard/app.py")
MISSING=0
for file in "${FILES[@]}"; do
    if [ -f "$file" ]; then
        echo "   ✅ $file"
    else
        echo "   ❌ Missing: $file"
        ((MISSING++))
    fi
done
if [ $MISSING -eq 0 ]; then
    ((PASS++))
else
    ((FAIL++))
fi
echo ""

# Test 3: Documentation
echo "🔍 Test 3: Documentation Files"
DOCS=("README.md" "CONTRIBUTING.md" "STRUCTURE.md" "COMMANDS.md" "CHANGELOG.md" "LICENSE")
MISSING=0
for doc in "${DOCS[@]}"; do
    if [ -f "$doc" ]; then
        echo "   ✅ $doc"
    else
        echo "   ❌ Missing: $doc"
        ((MISSING++))
    fi
done
if [ $MISSING -eq 0 ]; then
    ((PASS++))
else
    ((FAIL++))
fi
echo ""

# Test 4: Configuration
echo "🔍 Test 4: Configuration Files"
if [ -f "setup.py" ] && [ -f "requirements.txt" ] && [ -f ".gitignore" ]; then
    echo "   ✅ setup.py"
    echo "   ✅ requirements.txt"
    echo "   ✅ .gitignore"
    ((PASS++))
else
    echo "   ❌ Missing configuration files"
    ((FAIL++))
fi
echo ""

# Test 5: Scripts
echo "🔍 Test 5: Scripts"
if [ -f "scripts/setup.sh" ] && [ -f "scripts/run.sh" ]; then
    echo "   ✅ scripts/setup.sh"
    echo "   ✅ scripts/run.sh"
    ((PASS++))
else
    echo "   ❌ Missing scripts"
    ((FAIL++))
fi
echo ""

# Test 6: Python imports
echo "🔍 Test 6: Python Imports"
if python -c "import sys; sys.path.insert(0, 'src'); from config import KAFKA_BOOTSTRAP_SERVERS" 2>/dev/null; then
    echo "   ✅ Config module"
else
    echo "   ❌ Config module import failed"
    ((FAIL++))
fi

if python -c "import sys; sys.path.insert(0, 'src'); from producer.pattern_generator import generate_pattern" 2>/dev/null; then
    echo "   ✅ Producer module"
else
    echo "   ❌ Producer module import failed"
    ((FAIL++))
fi

if python -c "import sys; sys.path.insert(0, 'src'); from model.data_generator import generate_training_data" 2>/dev/null; then
    echo "   ✅ Model module"
    ((PASS++))
else
    echo "   ❌ Model module import failed"
    ((FAIL++))
fi
echo ""

# Test 7: No old files
echo "🔍 Test 7: No Old Files"
OLD_FILES=("producer.py" "ml_consumer.py" "streamlit_dashboard.py" "training_data_generator.py" "train_model.py")
FOUND=0
for old_file in "${OLD_FILES[@]}"; do
    if [ -f "$old_file" ]; then
        echo "   ❌ Found old file: $old_file"
        ((FOUND++))
    fi
done
if [ $FOUND -eq 0 ]; then
    echo "   ✅ No old files found"
    ((PASS++))
else
    echo "   ❌ Please remove old files"
    ((FAIL++))
fi
echo ""

# Test 8: Git ready
echo "🔍 Test 8: Git Configuration"
if [ -d ".git" ]; then
    echo "   ℹ️  Git repository already initialized"
else
    echo "   ⚠️  Git not initialized yet (run: git init)"
fi
echo ""

# Summary
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                        SUMMARY                                ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""
echo "Passed:  $PASS"
echo "Failed:  $FAIL"
echo ""

if [ $FAIL -eq 0 ]; then
    echo "🎉 All checks passed! Ready for GitHub!"
    echo ""
    echo "Next steps:"
    echo "  1. Update author info in setup.py"
    echo "  2. Update repository URL in README.md"
    echo "  3. Run: git init"
    echo "  4. Run: git add ."
    echo "  5. Run: git commit -m 'Initial commit: Production-ready ML pipeline'"
    echo "  6. Add remote: git remote add origin https://github.com/yourusername/ml_realtime_patternrec_kafka.git"
    echo "  7. Run: git push -u origin main"
    exit 0
else
    echo "❌ Some checks failed. Please fix the issues above before pushing."
    exit 1
fi
