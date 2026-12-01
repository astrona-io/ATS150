# Welcome To The Course

Welcome, and thank you for joining. This course answers the questions that come up as soon as more than one person, or more than one program, uses a Linux server: who is allowed to do what, how do I become the administrator for one command, and how do I share files with a team without sharing them with everybody? You will run every command yourself on a practice machine, and you will see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who are new to Linux. You do not need to be a programmer or a system administrator. You only need to know how to use a web browser and a keyboard. The course explains every Linux term the first time it appears.

The course is part of the Linux Fundamentals track. At the end of the whole track, you can work in a Linux shell, manage files, users and permissions, read logs, control processes and services, install software and log in to other machines. These are the skills you need before you learn containers and Kubernetes.

## What you will be able to do

When you finish this course, you will be able to:

- Read the account files, explain what makes `root` special and run commands as `root` with `sudo`.
- Create a user with a home folder and a password, and allow it to use `sudo`.
- Read file permissions in `ls -l` and change them with `chmod` in symbolic and numeric form.
- Change the owner and the group of a file, set the umask and build a shared folder with the setgid bit.

## Words you will see

A few words come back on almost every page. The course uses the real Linux terms, because these are the words you meet in command output, in the manual pages and in other people's guides.

- **User:** an account that runs programs and owns files. Linux knows each user by a number, the user ID.
- **Group:** a named list of users. A file belongs to one group, and the members share the group's permissions on it.
- **root:** the administrator account, with the user ID 0. The kernel skips the permission checks for it.
- **sudo:** a program that runs one command as `root` for a user who is allowed to use it.
- **Permissions:** the read, write and execute bits of a file or folder, for its owner, its group and everybody else.
- **Umask:** the bits the system takes away from the mode of every new file and folder.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a practice machine whose host name is `starport`, logged in as the user `student`. A second user, `vega-150`, plays a colleague. Users, groups, files and folders have short, made-up names such as `nova-150`, `pilots-150`, `route.txt` and `/srv/flight-plans-150`. The names have no technical meaning. The number `150` keeps them apart from names in other courses.

In a lab, the work folder gets a number at the end, for example `shared-150-010-03-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) running Ubuntu 24.04. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Linux handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

The commands on the pages are for Ubuntu, which belongs to the Debian family of distributions. Where Fedora or Red Hat Enterprise Linux (RHEL) work differently, a short note shows the command for them.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
