# Task_Scheduler


Worker Management: Abidlity to add or remove the worker nodes from the pool.
Task Lifecycle: Support task states such as Pending, Running , completed, and failed
Load Balancing: Distribute taks such that worker noders are not overwhelmed while other are idle
Concurrency: The scheduler must handle multiple taks being subumitted simultaneously


Bonus Requirements: 

Retry Mechanism: Automatically retry failed tasks up to a maximum number of attempts


Function Requirements:
1. The system should schedule one-time tasks to run at a specific future time.
2. The system should schedule recurring tasks to run repeatedly at a fixed interval 
3. The system should execute tasks concurrently using a conigureable number of threads,
// there should be a way to configure multiple threads
4. The system should allow cancelling a scheduled taks before it excutes 
5. The system shoudl track task status through it lifecycle


T1 5 sec
T2 10 Sec
T3 0 3, 6, 9
T4 5 sec



Entities

Task needs to be excuted
Scheduler

There should be some stratedy for all the task where it is described one time or recurrring 

There can be interface Task 

Task Interface:
name 
excute()

EmailNotification  Can be Recurring
DataBackUp at a particular interval of time one time


ScheduleTask Class
Task
id
taskStatus as Enum Class
nextExcutionTime
lastExecutionTime
taskStrategy
SequenceNumber, suppose we have less worker, then we can assign the sequence Number and highestPriority

// Priorty Enum class can be created and compareTo. logic can be changed 

compareTo() Method, There should be an order which should be executed first

There should be priority to get executed

Task Status

Completed, Running, Failed, Pending, Cancelled

ScheduleStrategy 

LocalDateTime 
GetnextExcutiionTime(lastExecutionTime)


OneTimeSechudilingStartegy(Time)
RecurringSechudingStrategy(Duration)


===================
TaskReposittory

Save
findId()
FindStatusByid()


===================

Imp : TaskSechudlerService

delayQueue // PriorityQueue
taskRepository
Workers
dispatcherThread
Running


Methods
Initialize()
addWorker
RemoveWorker
SechuduleTask
CancelTask







Task
 +
ScheduleStrategy
        ↓
TaskSchedulerService
        ↓
ScheduledTask
        ↓
Repository
        ↓
DelayQueue
        ↓
Dispatcher
        ↓
Worker Pool
        ↓
Execution
        ↓
Repository update



                    FUTURE TASKS
                         |
                         v
                    DelayQueue
                         |
              scheduled time reached
                         |
                         v
                  Dispatcher Thread
                         |
                         | workers.submit()
                         v
                ThreadPoolExecutor
                         |
              +----------+----------+
              |                     |
        Worker available?      All workers busy?
              |                     |
             YES                   YES
              |                     |
              v                     v
        execute immediately   LinkedBlockingQueue
                                    |
                              wait for worker
                                    |
                                    v
                                 execute
