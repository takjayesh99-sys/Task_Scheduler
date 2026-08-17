#!/bin/bash

# Task Scheduler Run Script
# This script compiles and runs the Task Scheduler application

set -e

PROJECT_DIR="/workspaces/Task_Scheduler"
BUILD_DIR="$PROJECT_DIR/build"
SRC_DIR="$PROJECT_DIR"

echo "=================================="
echo "Task Scheduler - Build & Run Script"
echo "=================================="
echo ""

# Create build directory if it doesn't exist
if [ ! -d "$BUILD_DIR" ]; then
    echo "📁 Creating build directory..."
    mkdir -p "$BUILD_DIR"
fi

# Clean build directory
echo "🧹 Cleaning build directory..."
rm -rf "$BUILD_DIR"/*

# Compile all Java files
echo "🔨 Compiling Java files..."
javac -d "$BUILD_DIR" \
    "$SRC_DIR/domain/Task.java" \
    "$SRC_DIR/domain/TaskStatus.java" \
    "$SRC_DIR/domain/ScheduledTask.java" \
    "$SRC_DIR/domain/EmailNotificationTask.java" \
    "$SRC_DIR/domain/PrintMessageTask.java" \
    "$SRC_DIR/domain/DataBackupTask.java" \
    "$SRC_DIR/repository/TaskRepository.java" \
    "$SRC_DIR/repository/InMemoryTaskRepository.java" \
    "$SRC_DIR/strategy/ScheduleStrategy.java" \
    "$SRC_DIR/strategy/OneTimeScheduleStrategy.java" \
    "$SRC_DIR/strategy/RecurringSchedulingStrategy.java" \
    "$SRC_DIR/service/TaskSchedulerService.java" \
    "$SRC_DIR/TaskSchedulerDemo.java"

if [ $? -eq 0 ]; then
    echo "✅ Compilation successful!"
else
    echo "❌ Compilation failed!"
    exit 1
fi

echo ""
echo "🚀 Running Task Scheduler Demo..."
echo "=================================="
echo ""

# Run the application
cd "$BUILD_DIR"
java -cp . org.lld.taskscheduler.TaskSchedulerDemo

echo ""
echo "=================================="
echo "✅ Task Scheduler Demo Completed!"
echo "=================================="
