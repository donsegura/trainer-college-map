-- Campus, offices and places around the world. Everything here is fictional.
-- Phone numbers use the reserved 555-01xx range and emails use .example.

INSERT INTO needs VALUES
 ('shelter','A place to stay',1),('berries','Berries and meals',2),('gear','Clothes and gear',3),('money','Prize money',4),
 ('healing','Healing',5),('rocket','Villain trouble',6),('eggs','Eggs and day care',7);

-- x, y, w, h are map pixels on an 8-pixel tile grid.
INSERT INTO buildings VALUES
 ('center','Pokémon Center','Center',152,136,88,56,'#d8322c',0),
 ('mart','Poké Mart','Mart',272,136,72,56,'#2f6fc4',0),
 ('library','Pokédex Library','Library',384,128,112,64,'#80642c',0),
 ('gym','Gym Hall','Gym',152,240,120,72,'#c98a12',0),
 ('lab','Oak Laboratory','Lab',312,248,80,64,'#7b8794',0),
 ('silph','Silph Tower','Silph',432,224,64,88,'#23798a',0),
 ('fanclub','Fan Club House','Fan Club',152,376,80,48,'#c2508a',0),
 ('lodge','Trainer Lodge','Lodge',272,376,96,48,'#8a4b2a',0),
 ('bikes','Bike Shop','Bikes',416,376,80,48,'#d0601c',0),
 ('daycare','Day Care House','Day Care',24,40,80,56,'#c98a12',1),
 ('tower','Memory Tower','Tower',552,32,56,96,'#5f4b8b',1),
 ('power','Power Plant','Power',528,480,88,64,'#58687a',1),
 ('safari','Safari Zone Gate','Safari',24,488,96,56,'#8a4b2a',1);

-- color is the chip beside a department's name. The last value is trainer_visible.
INSERT INTO offices (id,name,kind,summary,building_id,room,phone,email,hours,color,trainer_visible) VALUES
 ('pantry','Berry Pantry and Supply Closet','service','Free berries and packed lunches, clean clothes and capes for League interviews, Potions, travel vouchers, and help finding a bed.','mart','M-2','555-0101','pantry@gtc.example','Monday to Thursday, 10 AM to 4 PM',NULL,1),
 ('calm','Healing and Calm Mind Counseling','service','Heal your team, then talk things through after a hard loss or any other day.','center','C-1','555-0102','calm@gtc.example','24 hours, every day',NULL,1),
 ('advising','Badge Advising','service','Plan the order of your gyms, change your specialty, or transfer to another region''s League.','library','B-4','555-0103','advising@gtc.example','Monday to Friday, 9 AM to 5 PM',NULL,1),
 ('adaptive','Adaptive Training Center','service','Set up the equipment, extra time or battle rules you need to take part.','bikes','R-2','555-0104','adaptive@gtc.example','Monday to Friday, 8:30 AM to 5 PM',NULL,1),
 ('prize','Prize Money Office','service','Scholarships, starter grants, and what to do when you black out and lose half your cash.','mart','M-10','555-0105','prize@gtc.example','Monday to Friday, 9 AM to 5 PM',NULL,1),
 ('starter','Starter Office','service','Register, choose your first partner, pick up a Pokédex, and ask for transcripts.','lab','L-1','555-0106','starter@gtc.example','Monday to Friday, 8:30 AM to 5 PM',NULL,1),
 ('accounts','Trainer Accounts','service','Pay your bill or ask about a balance, in the currency of any region.','mart','M-11','555-0107','accounts@gtc.example',NULL,NULL,1),
 ('tutor','Move Tutor Center','service','Free tutoring in moves your team forgot or never learned, with some evening times.','library','B-20','555-0108','tutor@gtc.example','Monday to Saturday, 11 AM to 7 PM',NULL,1),
 ('testing','Gym Challenge Testing','service','Placement battles and supervised gym tests.','gym','G-13','555-0109','testing@gtc.example','Monday to Saturday, 8:30 AM to 6 PM',NULL,1),
 ('dex','Pokédex Library','service','Habitat maps, field guides, study rooms, and help finding the ones you are missing.','library','B-1','555-0110','dex@gtc.example',NULL,NULL,1),
 ('careers','Career and Internship Office','service','Placements with Leagues, laboratories and Ranger bases, plus interview practice.','silph','S-3','555-0111','careers@gtc.example','Monday to Friday, 9 AM to 5 PM',NULL,1),
 ('volunteers','Ranger Volunteers','service','Earn course credit helping wild Pokémon and the people who live near them.','safari','Z-1','555-0112','volunteers@gtc.example','Saturday and Sunday, 9 AM to 4 PM',NULL,1),
 ('journey','First Journey Fund','service','Coaching and money for trainers who are the first in their family to set out.','lodge','T-4','555-0113','journey@gtc.example',NULL,NULL,1),
 ('clubs','Fan Club and Student Life','service','Clubs, contests, and an audience for any story about your favorite Pokémon.','fanclub','F-1','555-0114','clubs@gtc.example',NULL,NULL,1),
 ('travelers','Veterans and World Travelers','service','Help for veterans and for students who came here from another region.','lodge','T-1','555-0115','travelers@gtc.example','Every day, 7 AM to 9 PM',NULL,1),
 ('affairs','Trainer Affairs','service','The office behind every service for students.','silph','S-30','555-0116','affairs@gtc.example',NULL,NULL,1),
 ('safety','Campus Safety','service','Report a stolen Pokémon or anyone in a matching villain uniform. Someone always answers.','gym','G-1','555-0117','safety@gtc.example','24 hours, every day',NULL,1),
 ('fair','Fair Battle Office','service','Report cheating, threats or unfair treatment, and ask about your options.','gym','G-20','555-0118','fair@gtc.example',NULL,NULL,1),
 ('pc','PC Storage Help Desk','service','Locked boxes, lost passwords, and Pokémon you are sure you deposited.','power','P-3','555-0119','pc@gtc.example','Every day, 8 AM to 8 PM',NULL,1),
 ('champions','Champions Program','service','Advanced classes and mentoring for trainers with eight badges.','library','B-40','555-0120','champions@gtc.example',NULL,NULL,1),
 ('mart','Poké Mart','service','Poké Balls, textbooks and college gear.','mart','M-1','555-0121','mart@gtc.example','Every day, 7 AM to 9 PM',NULL,1),
 ('lens','Scope Lens Clinic','service','Eye exams and glasses, for trainers and for Watchog.','center','C-8','555-0122','lens@gtc.example',NULL,NULL,1),
 ('daycare','Pokémon Day Care','service','Leave up to two Pokémon while you are in class. We will call you if there is an Egg.','daycare','D-1','555-0123','daycare@gtc.example','Every day, 6 AM to 8 PM',NULL,1),
 ('welcome','All Regions Welcome Center','service','Works on belonging for people and Pokémon from everywhere.','fanclub','F-6','555-0124','welcome@gtc.example',NULL,NULL,1),
 ('personnel','Gym Leader Personnel','service','Contracts, substitutes and badge-day leave.','silph','S-5','555-0125','personnel@gtc.example',NULL,NULL,0),
 ('council','League Council','service','Curriculum, gym schedules and League rules.',NULL,NULL,'555-0126','council@gtc.example',NULL,NULL,0),
 ('mailroom','Pidgey Mail Room','service','Campus mail and supplies.','silph','S-020','555-0127','mailroom@gtc.example',NULL,NULL,0),
 ('vault','Purchasing and Master Ball Vault','service','Orders, vendors, and the sign-out sheet for the prototype.','library','B-28','555-0128','vault@gtc.example',NULL,NULL,0),
 -- Departments
 ('d-arts','Arts and Design','department','Academic department.','fanclub','F-10',NULL,NULL,NULL,'#c2326a',1),
 ('d-business','Business and Public Service','department','Academic department.','silph','S-50',NULL,NULL,NULL,'#58687a',1),
 ('d-comm','Communication and Languages','department','Academic department.','mart','M-30',NULL,NULL,NULL,'#8a6a00',1),
 ('d-english','English','department','Academic department.','library','B-60',NULL,NULL,NULL,'#5f4b8b',1),
 ('d-health','Health and Battle Science','department','Academic department.','gym','G-30',NULL,NULL,NULL,'#a32a24',1),
 ('d-humanities','Humanities, Social Science and Education','department','Academic department.','tower','W-10',NULL,NULL,NULL,'#80642c',1),
 ('d-math','Mathematics and Computer Science','department','Academic department.','power','P-10',NULL,NULL,NULL,'#2f6fc4',1),
 ('d-science','Science and Engineering','department','Academic department.','lab','L-20',NULL,NULL,NULL,'#3a7d2c',1);

INSERT INTO office_needs VALUES
 ('pantry','berries'), ('pantry','gear'), ('pantry','money'), ('pantry','shelter'), ('calm','healing'),
 ('calm','rocket'), ('adaptive','gear'), ('prize','money'), ('careers','money'), ('journey','money'),
 ('journey','shelter'), ('travelers','shelter'), ('safety','rocket'), ('fair','rocket'), ('mart','gear'),
 ('daycare','eggs');

INSERT INTO community (id,name,summary,town,region,phone,welcomes,confirmed,published) VALUES
 ('anne','S.S. Anne Crew Cabins','Bunks for traveling trainers between voyages.','Vermilion City','Kanto','555-0140',NULL,1,1),
 ('forest','Viridian Forest Berry Stand','Pick-your-own berries, free for anyone with a hungry team.','Viridian City','Kanto','555-0141','New trainers',1,1),
 ('volunteer','Lavender Volunteer House','Shelter for orphaned Pokémon and for trainers who need a night indoors.','Lavender Town','Kanto','555-0142','Trainers with orphaned Pokémon',1,1),
 ('goldenrod','Goldenrod Department Store','Secondhand gear and a monthly bargain sale.','Goldenrod City','Johto','555-0143',NULL,1,1),
 ('moomoo','Moomoo Farm','Fresh milk for trainers and tired Pokémon.','Route 39','Johto','555-0144',NULL,1,1),
 ('lavaridge','Lavaridge Hot Springs','Hot sand and herbal medicine, bitter but effective.','Lavaridge Town','Hoenn','555-0145',NULL,1,1),
 ('trick','Trick House Escape Room','Odd jobs that pay in useful items.','Route 110','Hoenn',NULL,'Puzzle solvers',0,1),
 ('solaceon','Solaceon Day Care','Raises two Pokémon while you travel.','Solaceon Town','Sinnoh','555-0147',NULL,1,1),
 ('police','International Police Tip Line','Report theft, blackmail, or a team with a logo and a plan.','Every region',NULL,'555-0148',NULL,1,1),
 ('castelia','Castelia Street Kitchen','Hot meals after five, pay what you can.','Castelia City','Unova',NULL,NULL,0,1),
 ('lumiose','Lumiose Style Exchange','Swap coats, hats and bags.','Lumiose City','Kalos',NULL,NULL,0,1),
 ('aether','Aether House','Care for young people and Pokémon with nowhere to go.','Route 15','Alola','555-0151','Children',1,1),
 ('wyndon','Galar Challenger Fund','Pays the way for trainers with an endorsement letter.','Wyndon','Galar',NULL,'Endorsed challengers',0,1),
 ('mesagoza','Mesagoza Listening Line','Someone to talk to when training stops being fun.','Mesagoza','Paldea',NULL,NULL,0,1),
 ('dojo','Saffron Fighting Dojo','Free self-defense classes for you and your partner.','Saffron City','Kanto','555-0154','Beginners',1,1),
 ('corner','Celadon Game Corner','Prize exchange.','Celadon City','Kanto',NULL,NULL,0,0);

INSERT INTO community_needs VALUES
 ('anne','shelter'), ('forest','berries'), ('volunteer','shelter'), ('volunteer','eggs'), ('goldenrod','gear'),
 ('moomoo','berries'), ('moomoo','healing'), ('lavaridge','healing'), ('trick','money'), ('solaceon','eggs'),
 ('police','rocket'), ('castelia','berries'), ('lumiose','gear'), ('aether','shelter'), ('wyndon','money'),
 ('mesagoza','healing'), ('dojo','rocket'), ('corner','money');
