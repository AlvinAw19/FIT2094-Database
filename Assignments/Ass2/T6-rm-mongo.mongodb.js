// *****PLEASE ENTER YOUR DETAILS BELOW*****
// T6-rm-mongo.mongodb.js

// Student ID: 33520089
// Student Name: Aw Shen Yang

// Comments for your marker:

// ===================================================================================
// DO NOT modify or remove any of the comments below (items marked with //)
// ===================================================================================

// Use (connect to) your database - you MUST update xyz001
// with your authcate username

use("saww0003");

// (b)
// PLEASE PLACE REQUIRED MONGODB COMMAND TO CREATE THE COLLECTION HERE
// YOU MAY PICK ANY COLLECTION NAME
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer

// Drop collection
db.getCollectionNames();

db.run_teams.drop();

// Create collection and insert documents
db.createCollection("run_teams");
db.run_teams.insertMany([{
    "_id": 1,
    "carn_name": "RM Spring Series Clayton 2024",
    "carn_date": "22-Sep-2024",
    "team_name": "Thunderbolts",
    "team_leader": "Alice Smith",
    "team_no_of_member": 3,
    "team_members": [
        {
            "competitor_name": "Alice Smith",
            "competitor_phone": "0411111111",
            "event_type": "5 Km Run",
            "entry_no": 1,
            "starttime": "09:30:00",
            "finishtime": "09:45:12",
            "elapsedtime": "00:15:12"
        },
        {
            "competitor_name": "Ivy Taylor",
            "competitor_phone": "0499999999",
            "event_type": "5 Km Run",
            "entry_no": 3,
            "starttime": "09:30:00",
            "finishtime": "09:46:30",
            "elapsedtime": "00:16:30"
        },
        {
            "competitor_name": "Bob Johnson",
            "competitor_phone": "0422222222",
            "event_type": "5 Km Run",
            "entry_no": 2,
            "starttime": "09:30:00",
            "finishtime": "09:44:30",
            "elapsedtime": "00:14:30"
        }
    ]
},
{
    "_id": 2,
    "carn_name": "RM Spring Series Caulfield 2024",
    "carn_date": "05-Oct-2024",
    "team_name": "Coyotes",
    "team_leader": "Ivy Taylor",
    "team_no_of_member": 6,
    "team_members": [
        {
            "competitor_name": "Carol Williams",
            "competitor_phone": "0433333333",
            "event_type": "5 Km Run",
            "entry_no": 6,
            "starttime": "08:30:00",
            "finishtime": "08:55:25",
            "elapsedtime": "00:25:25"
        },
        {
            "competitor_name": "Noah Harris",
            "competitor_phone": "0445678901",
            "event_type": "5 Km Run",
            "entry_no": 5,
            "starttime": "09:30:00",
            "finishtime": "09:42:50",
            "elapsedtime": "00:12:50"
        },
        {
            "competitor_name": "Mia White",
            "competitor_phone": "0434567890",
            "event_type": "5 Km Run",
            "entry_no": 4,
            "starttime": "09:30:00",
            "finishtime": "09:48:15",
            "elapsedtime": "00:18:15"
        },
        {
            "competitor_name": "Leo Jackson",
            "competitor_phone": "0423456789",
            "event_type": "21.1 Km Half Marathon",
            "entry_no": 3,
            "starttime": "08:00:00",
            "finishtime": "09:08:30",
            "elapsedtime": "01:08:30"
        },
        {
            "competitor_name": "Karen Thomas",
            "competitor_phone": "0412345678",
            "event_type": "21.1 Km Half Marathon",
            "entry_no": 2,
            "starttime": "-",
            "finishtime": "-",
            "elapsedtime": "-"
        },
        {
            "competitor_name": "Ivy Taylor",
            "competitor_phone": "0499999999",
            "event_type": "21.1 Km Half Marathon",
            "entry_no": 1,
            "starttime": "08:00:00",
            "finishtime": "09:05:30",
            "elapsedtime": "01:05:30"
        }
    ]
},
{
    "_id": 3,
    "carn_name": "RM Summer Series Caulfield 2025",
    "carn_date": "02-Feb-2025",
    "team_name": "Coyotes",
    "team_leader": "Eve Davis",
    "team_no_of_member": 1,
    "team_members": [
        {
            "competitor_name": "Eve Davis",
            "competitor_phone": "0455555555",
            "event_type": "10 Km Run",
            "entry_no": 1,
            "starttime": "08:00:00",
            "finishtime": "08:25:10",
            "elapsedtime": "00:25:10"
        }
    ]
},
{
    "_id": 4,
    "carn_name": "RM Autumn Series Clayton 2025",
    "carn_date": "15-Mar-2025",
    "team_name": "Lone Wolves",
    "team_leader": "Ivy Taylor",
    "team_no_of_member": 1,
    "team_members": [
        {
            "competitor_name": "Ivy Taylor",
            "competitor_phone": "0499999999",
            "event_type": "3 Km Community Run/Walk",
            "entry_no": 1,
            "starttime": "08:00:00",
            "finishtime": "08:15:20",
            "elapsedtime": "00:15:20"
        }
    ]
},
{
    "_id": 5,
    "carn_name": "RM Winter Series Caulfield 2025",
    "carn_date": "29-Jun-2025",
    "team_name": "Solo Flyers",
    "team_leader": "Eve Davis",
    "team_no_of_member": 1,
    "team_members": [
        {
            "competitor_name": "Eve Davis",
            "competitor_phone": "0455555555",
            "event_type": "10 Km Run",
            "entry_no": 1,
            "starttime": "08:30:00",
            "finishtime": "08:55:20",
            "elapsedtime": "00:25:20"
        }
    ]
}]);

// db.run_teams.find({});

db.run_teams.find();



// List all documents you added



// (c)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer
// 6(c)
db.run_teams.find(
    { "team_members.event_type": { $in: ["5 Km Run", "10 Km Run"] } },
    {
        _id: 0,
        carn_date: 1,
        carn_name: 1,
        team_name: 1,
        team_leader: 1
    }
);




// (d)
// PLEASE PLACE REQUIRED MONGODB COMMAND/S FOR THIS PART HERE
// ENSURE that your query is formatted and has a semicolon
// (;) at the end of this answer


// (i) Add new team
db.run_teams.insertOne({
    _id: 66,
    carn_name: "RM WINTER SERIES CAULFIELD 2025",
    carn_date: "29-Jun-2025",
    team_name: "The Great Runners",
    team_leader: "Jackson Bull",
    team_no_of_member: 1,
    team_members: [
        {
            competitor_name: "Jackson Bull",
            competitor_phone: "0422412524",
            event_type: "5 Km Run",
            entry_no: 99,
            starttime: "09:00:00",
            finishtime: "09:30:00",
            elapsedtime: "00:30:00"
        }
    ]
});




// Illustrate/confirm changes made
db.run_teams.find({ team_name: "The Great Runners" });





// (ii) Add new team member
db.run_teams.updateOne(
    { team_name: "The Great Runners" },
    {
        $push: {
            team_members: {
                competitor_name: "Steve Bull",
                competitor_phone: "0422251427",
                event_type: "10 Km Run",
                entry_no: 100,
                starttime: "10:00:00",
                finishtime: "10:50:00",
                elapsedtime: "00:50:00"
            }
        },
        $inc: { team_no_of_member: 1 }
    }
);


// Illustrate/confirm changes made
db.run_teams.find({ team_name: "The Great Runners" });
