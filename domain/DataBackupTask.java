package org.lld.taskscheduler.domain;

import java.time.LocalTime;

public class DataBackupTask implements Task {
    private final String sourceDirectory;
    private final String backupDirectory;

    public DataBackupTask(String sourceDirectory, String backupDirectory) {
        this.sourceDirectory = sourceDirectory;
        this.backupDirectory = backupDirectory;
    }

    @Override
    public void execute() {
        System.out.printf("[%s] Executing DataBackupTask: backing up from %s to %s%n",
                LocalTime.now(), sourceDirectory, backupDirectory);
        // Simulate backup operation
        try {
            Thread.sleep(500); // Simulate some work
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
        System.out.printf("[%s] DataBackupTask: backup completed successfully.%n", LocalTime.now());
    }

    @Override
    public String getName() {
        return "DataBackupTask";
    }
}
