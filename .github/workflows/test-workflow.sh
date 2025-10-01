#!/bin/bash
# Script de test du workflow CI/CD en local
# Simule les jobs GitHub Actions

set -e  # Exit on error

echo "╔════════════════════════════════════════════════════════════╗"
echo "║   🧪 Test CI/CD Workflow - RugbyPrep3                     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Track failures
FAILURES=0

# Job 1: Lint & Type Check
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔍 Job 1: Lint & Type Check"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo -n "  → ESLint: "
if npm run lint > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASSED${NC}"
else
  echo -e "${RED}❌ FAILED${NC}"
  FAILURES=$((FAILURES + 1))
fi

echo -n "  → TypeScript: "
if npm run typecheck > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASSED${NC}"
else
  echo -e "${RED}❌ FAILED${NC}"
  FAILURES=$((FAILURES + 1))
fi

echo -n "  → Prettier: "
if npm run format:check > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASSED${NC}"
else
  echo -e "${RED}❌ FAILED${NC}"
  FAILURES=$((FAILURES + 1))
fi

echo ""

# Job 2: Tests
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🧪 Job 2: Unit Tests & Coverage"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo -n "  → Jest Tests: "
if npm test -- --passWithNoTests > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASSED${NC}"
  
  # Count tests
  TEST_OUTPUT=$(npm test -- --passWithNoTests 2>&1)
  TESTS_PASSED=$(echo "$TEST_OUTPUT" | grep -oE '[0-9]+ passed' | grep -oE '[0-9]+' || echo "0")
  echo "    Tests passed: $TESTS_PASSED"
else
  echo -e "${RED}❌ FAILED${NC}"
  FAILURES=$((FAILURES + 1))
fi

echo ""

# Job 3: Build Check (simplifié - skip export complet)
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🏗️  Job 3: Build Check"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo -n "  → Compilation check: "
if npm run typecheck > /dev/null 2>&1; then
  echo -e "${GREEN}✅ PASSED${NC}"
  echo -e "    ${YELLOW}Note: Full Expo export skipped in local test${NC}"
else
  echo -e "${RED}❌ FAILED${NC}"
  FAILURES=$((FAILURES + 1))
fi

echo ""

# Job 4: Quality Gates Summary
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ Job 4: Quality Gates Summary"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if [ $FAILURES -eq 0 ]; then
  echo ""
  echo "╔════════════════════════════════════════════════════════════╗"
  echo "║                                                            ║"
  echo "║   ✅  ALL QUALITY GATES PASSED  ✅                         ║"
  echo "║                                                            ║"
  echo "║   • Linting: ✅                                            ║"
  echo "║   • Type Check: ✅                                         ║"
  echo "║   • Tests: ✅                                              ║"
  echo "║   • Build: ✅                                              ║"
  echo "║                                                            ║"
  echo "║   Ready to merge! 🚀                                       ║"
  echo "║                                                            ║"
  echo "╚════════════════════════════════════════════════════════════╝"
  echo ""
  exit 0
else
  echo ""
  echo -e "${RED}╔════════════════════════════════════════════════════════════╗${NC}"
  echo -e "${RED}║                                                            ║${NC}"
  echo -e "${RED}║   ❌  QUALITY GATES FAILED  ❌                             ║${NC}"
  echo -e "${RED}║                                                            ║${NC}"
  echo -e "${RED}║   $FAILURES job(s) failed                                        ║${NC}"
  echo -e "${RED}║                                                            ║${NC}"
  echo -e "${RED}║   Fix errors before pushing! 🛑                            ║${NC}"
  echo -e "${RED}║                                                            ║${NC}"
  echo -e "${RED}╚════════════════════════════════════════════════════════════╝${NC}"
  echo ""
  exit 1
fi

