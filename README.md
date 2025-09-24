Original App Design Project - README Template
===

# FitFormation

## Table of Contents

1. [Overview](#Overview)
2. [Milestone 2](#Milestone-2)
3. [Milestone 3](#Milestone-3)
4. [Video Submission](#Video-Submission)
5. [Product Spec](#Product-Spec)
6. [Wireframes](#Wireframes)
7. [Schema](#Schema)

## Overview

### Description

This app is for fitness instructors to tracker their clients workout routine, create workout plans, and schedule workout sesssions.
Clients are able to review their workouts, previous sessions, and monitor their effort.

### App Evaluation

- **Category:** Health and Fitness
- **Mobile:** 
    - While a client is working out they will easily able to record and track their progress on their phones. 
    - Instructors are able to see their progess and adjust to their client's needs.
- **Story:** I initially thought about crateing an app just for people to self track their own progress, with the app offering basic advice and workout routines. Then I thought how to better fit to client's need would be to add instructors, who can adjust to clients needs.
- **Market:** 
    - The market for this app would be for fitness instructors looking to better organize thier clients workout routine by creating workout templates, review workout performance, and adjust clients routine.
    - For clients, it would just be a place to connect with an instructor, track their progress and get new routines
- **Habit:** 
    - The more clients a fitness instructor has, the more they'll use it. If they see their clients progress is plateaued, they can adjust the workout or add more exercises
    - Clients will need to logg their workout sessions
- **Scope:** [Is it a broad or narrow app in terms of features?]
    - This app will be for organizing clients' workout routine, tracking progress all in one place.
    - This is **NOT** a have a calorie tracker or a diet planner

## Product Spec

### 1. User Stories (Required and Optional)

**Required Must-have Stories**

- [x] [User can [specific action, e.g., register an account]]
- [x] Instructor users, and client users are able to sign up and login to the appropriate screens
- [x] Instructors are able to create templates for workout routines
- [x] Instructor users are able to see a list of clients they have.
- [x] Instructor users will be able to click on clients and to be to add workout routine.
- [x] Client users are able to see the routine the have for the weekly sessions.

## Milestone 2

![Milestone2Complete](https://github.com/user-attachments/assets/363de130-53a8-4672-abc7-1480d8704e4d)

<img width="1107" alt="Database" src="https://github.com/user-attachments/assets/48ec4264-7a56-4d86-be51-c07a7ad72b7f">
<img width="953" alt="Users" src="https://github.com/user-attachments/assets/6559c666-7025-404e-b5d9-99ee8fe42184">

completed milestone 2!

## Milestone 3

![Milstone3Completed](https://github.com/user-attachments/assets/b61c865f-c294-49cf-845a-0617f5b63147)

Milestone 3 Complete 3!

Instructor users are able to create templates by adding exercies, setting the sets and reps and pressing the create template button.

Instructor users are able to see a list of all their clients and after one, can view more details about that client and add a template workout to them.

Client users are able so see a list of all their assigned template workouts.

Client users are able to look at the assigned templates and review it, such as the name of the template, description. all the assigned exercises, the number of sets and reps, and the instructions to do the exercise correctly

All of this is done in real time using database lisenters.

I am getting the list of exercises from API ninjas' exercises page. https://api-ninjas.com/api/exercises

Working on adding more features and improves some UI throught the app.

## Video Submission

[COP4655 FitFormation project by Raul Chavez](https://www.youtube.com/watch?v=2tynZ6FAQqU)

Here is the link to the video submission. If there are any questions or concerns, please email me at: rchavez2022@fau.edu

Here is a demonstration of navigating through the app:

![appDemo](https://github.com/user-attachments/assets/7ef6e338-e82e-4d6a-9338-bafb53dd3b13)




**Optional Nice-to-have Stories**

* [User can [specific action, e.g., persist user information across working sessions]]
* Client users will be able to take a photo of themselves before a work out session, these photos will be used to see monthly progress review.
* Instructor users are able to send a notification to clients of their next workout sessions, or updated routine.
* During a working out session, after a set or exercise, client users can press a button to start a rest timer. 
* ...

### 2. Screen Archetypes

- [ ] **Login Screen**
* Required User Feature: instructor/client can log in or sign up.
- [ ] **home Screen**
* instructor can see who is scheduled to work out today. client users can see their weekly scedule
- [ ] **profile screen**
* instructor and client users can see their own infomation
- [ ] **Client list**
* instructor user can see list of clients and click on them to see their next workout session, and they can adjust workout
- [ ] **Template screen**
* Instructor user can see their workout templates and create a new template

### 3. Navigation

**Tab Navigation** (Tab to Screen)


- [x] Profile Tab, see users infomation
- [x] Clients Tab, see a list of clients
- [x] Home Tab, see the todays scheduel
- [x] Template tab, see your own templates


**Flow Navigation** (Screen to Screen)

- [ ] [**Login**]
  * Leads to [**Home tab**]
- [ ] [**Client list tab**]
  * Leads to [**Client Schedule**]
      * leads to [**Add workout**] 
- [ ] [**Template tab]
    * Leads to [**Create new workout template**]



## Wireframes

[Add picture of your hand sketched wireframes in this section]
![Screenshot 2024-11-19 195415](https://github.com/user-attachments/assets/356db039-9e03-4697-bfe5-8e66eb735dd1)


## Schema 


### Models

[Model Name:**Instructor User**]
| Property | Type   | Description                                  |
|----------|--------|----------------------------------------------|
| email | String | unique id for the user post (default field)   |
| password | String | user's password for login authentication      |
| clients  | [clients]| array of clients|
| phone Number | String  | Phone number for clients to get in touch|
| Workout template | [template]  | Array of workout templates |



[Model Name:**Client User**]
| Property | Type   | Description                                  |
|----------|--------|----------------------------------------------|
| email | String | unique id for the user post (default field)   |
| password | String | user's password for login authentication      |
| instructor  | instructor user| this clients instructor|
| phone Number | String  | Phone number for instructor to get in touch|


[Model Name:**Template**]
| Property | Type   | Description                                  |
|----------|--------|----------------------------------------------|
| template name | String | name of the workout template   |
| exercise  |String    | name of the exercise|
| description | String  | description of the exercise|


### Networking

- [List of network requests by screen]
- [Example: `[GET] /users` - to retrieve user data]
- ...
- [Add list of network requests by screen ]
- [Create basic snippets for each Parse network request]
- [OPTIONAL: List endpoints if using existing API such as Yelp]
- [GET] /InstructorUser/Clients
