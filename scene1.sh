#!/bin/bash
# 实验1 场景1：仓库创建与提交 (R0~R7)
# 每步执行后暂停，等截图后再按回车继续

set -e

echo "╔══════════════════════════════════════════════════════════╗"
echo "║    软件过程与项目管理A - 实验1 Git实战                  ║"
echo "║    场景1：仓库创建与提交 (R0~R7)                        ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "【提示】每一步执行完后请截图，再按 Enter 继续下一步。"
echo ""

read -p "准备好了吗？按 Enter 开始实验..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R0：查看工作区初始状态（Git初始化前）"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "当前目录文件列表："
ls -la
echo ""
echo "--- 截图R0：项目文件初始状态 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R1：初始化本地Git仓库 (git init)"
echo "════════════════════════════════════════════════════════════"
echo ""
git init
echo ""
echo "--- 截图R1(上)：git init 执行结果 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R0：查看初始化后状态 (git status)"
echo "════════════════════════════════════════════════════════════"
echo ""
git status
echo ""
echo "--- 截图R1(下)：git status 显示 Untracked 文件 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R2：将文件加入暂存区 (git add .)"
echo "════════════════════════════════════════════════════════════"
echo ""
git add .
echo ""
echo "R0检查：git status (add后)"
git status
echo ""
echo "--- 截图R2(上)：git add 后文件变为待提交状态 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R2：首次提交 (git commit)"
echo "════════════════════════════════════════════════════════════"
echo ""
git commit -m "feat: initial commit - simple calculator project"
echo ""
echo "R0检查：git status (commit后)"
git status
echo ""
echo "--- 截图R2(下)：首次提交成功，工作区干净 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  手工修改文件：修改 main.c"
echo "════════════════════════════════════════════════════════════"
echo ""
cat > main.c << 'EOF'
#include <stdio.h>
#include "calc.h"
#include "io.h"
#include "utils.h"

int main(void) {
    show_version();
    printf("=== Simple Calculator ===\n");
    printf("Addition: %d + %d = %d\n", 20, 8, add(20, 8));
    printf("Subtraction: %d - %d = %d\n", 20, 8, subtract(20, 8));
    printf("Multiplication: %d * %d = %d\n", 20, 8, multiply(20, 8));
    printf("Division: %d / %d = %.2f\n", 20, 8, divide(20, 8));
    print_greeting();
    return 0;
}
EOF
echo "已修改 main.c（添加了 utils.h 引用、show_version() 调用、修改了计算数值）"
read -p ">>> 确认修改完成，按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R3：查看修改内容 (git status + git diff)"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "--- git status ---"
git status
echo ""
echo "--- git diff (查看具体修改内容) ---"
git diff
echo ""
echo "--- 截图R3：git status 显示 modified + git diff 显示差异 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R4：重新提交修改 (git add + git commit)"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "--- git add main.c ---"
git add main.c
echo ""
echo "R0检查：git status"
git status
echo ""
read -p ">>> 按 Enter 继续 git commit..."
echo ""
echo "--- git commit ---"
git commit -m "feat: add utils.h include and show_version, update test values"
echo ""
echo "R0检查：git status (提交后)"
git status
echo ""
echo "--- 截图R4：第二次提交成功 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  再次手工修改文件：修改 calc.c 添加注释"
echo "════════════════════════════════════════════════════════════"
echo ""
cat > calc.c << 'EOF'
#include "calc.h"

// Basic arithmetic operations
int add(int a, int b) {
    return a + b;
}

int subtract(int a, int b) {
    return a - b;
}

int multiply(int a, int b) {
    return a * b;
}

double divide(int a, int b) {
    if (b == 0) {
        return 0;  // return 0 for division by zero
    }
    return (double)a / b;
}
EOF
echo "已修改 calc.c（添加了注释）"
read -p ">>> 确认修改完成，按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R5：重新提交 (git add + git commit)"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "--- git add calc.c ---"
git add calc.c
echo ""
echo "--- git commit ---"
git commit -m "docs: add comments to calc.c"
echo ""
echo "R0检查：git status"
git status
echo ""
echo "--- 截图R5：第三次提交成功 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R6：撤销最后一次提交 (git revert)"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "--- 先查看提交记录 ---"
git log --oneline -3
echo ""
echo "--- git revert HEAD (撤销最后一次提交) ---"
echo "注意：这会打开编辑器，如果是vim按 :wq 保存退出"
git revert HEAD --no-edit
echo ""
echo "R0检查：git status"
git status
echo ""
echo "--- 截图R6：使用 git revert 撤销最后一次提交 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "════════════════════════════════════════════════════════════"
echo "  R7：查询提交记录 (git log)"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "--- git log (完整提交历史) ---"
git log
echo ""
echo "--- git log --oneline --graph (简洁版) ---"
git log --oneline --graph --all
echo ""
echo "--- 截图R7：git log 显示所有提交记录 ---"
read -p ">>> 截图完成后按 Enter 继续..."

# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  🎉 场景1 (R0~R7) 全部完成！                            ║"
echo "║  请确认已保存所有截图。                                 ║"
echo "╚══════════════════════════════════════════════════════════╝"
