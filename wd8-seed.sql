-- WD8 draft seed (run after supabase.sql). No real attendance or signups.
-- Keep draft until staff confirms switchover from the current Command Center.
BEGIN;
INSERT INTO public.events (id,name,event_date,start_time,end_time,location,description,published)
VALUES ('7d800000-2027-4000-8000-000000000009'::uuid,'Wiggle Days #8 — New Year, New Wiggles!','2027-01-09','12:30','15:00','Montgomery Public Library, 507 Ferry St, Montgomery, WV','Free family program 1–3 PM; 12:30 check-in. THINK • POWER-UP • MOVE. My Amazing 2027 · It’s My Time to Shine!',false)
ON CONFLICT (id) DO NOTHING;
INSERT INTO public.roles (id,event_id,title,capacity,shift_time,instructions) VALUES
('7d800000-2027-4000-8000-000000000100'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Event Lead / backup',1,'10 AM–4 PM','Adult coordinator or approved backup; confirm with Colin before serving.
Location: Home Base / all rooms
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: 10:00 set up; 11:30 walk routes, check access, room capacity, first aid, food labels, mic and runway. 11:45 sign-ins; noon staff briefing.
Instructions: Fill gaps and name backups. Keep desk staffed until 3; hand off by 2:05 if supervising MOVE. Confirm youth clearance, venue and photo rules. 3:00 collect trackers; 3:30 debrief; clear by 4.
Supplies: Master folder, coverage sheet, event lead card, trackers
Reporting: Verify signed station trackers, desk totals, volunteer hours, supplies, receipts, follow-up and AAR.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000101'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'CHECK-IN / Home Base relief',1,'12:30–3:00 PM','Keep desk staffed continuously; adult relief needed by 2:05.
Location: Front desk
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Set out orange sheets, family log, pens, coloring, comic, parent handout, optional feedback/text/interest slips; arrange relief.
Instructions: Ask new or returning; find or start orange sheet, update WD8 line and permissions, record family ID, ZIP and counts privately; escort late arrivals with helper. At 3 collect THINK, MOVE and POWER-UP forms; check signatures and sign-outs.
Supplies: Orange sheets, logs, volunteer sign-in, handouts
Reporting: Use unique desk counts only (families, children, caregivers); keep actual records private. Verify hours, collect papers, note missing forms.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000102'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'THINK — crowns lead',1,'1:05–1:40 PM','Guide children making confidence crowns; one adult per room.
Location: Main Craft Room
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Prepare 25 crown kits, markers, glue, child-safe scissors; verify actual crown fitting materials with lead (paper strips vs string).
Instructions: 1:05 show crowns and help color, cut and decorate. Fit loosely with caregiver; no staples. 1:22 swap groups, keep families together. 1:35 warn, 1:38 tidy, 1:40 wash hands and bring crowns. If only one helper, do both crafts in one room.
Supplies: Crown kits, goal sheets, glue, scissors, decorations
Reporting: Record actual start/end time; count children, caregivers and helpers separately once per station; record activities, supplies, what worked, challenges, and ideas; sign tracker and return to CHECK-IN. Station counts are not event attendance. Record crowns made and contributions separately.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000103'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'POWER-UP — food lead',1,'1:45–2:10 PM','Adult food lead; verify approved items and allergy information.
Location: Power-Up Room
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Clean tables, prepare labeled approved snacks and drinks, handwash, name recorder. Check labels and safe handling; hold unclear items.
Instructions: 1:45 seated lesson (Dr. J if confirmed; otherwise assigned adult). Serve at 1:55; offer fruit, pretzels, green juice/water and approved chocolates. 2:00 storytime if covered. 2:10 tidy and transition. No meal assumed; no skewers.
Supplies: Pineapple stars on pretzel rods, fruit tray, chocolates if approved, individual pretzels, green punch, water, labels, napkins, tongs
Reporting: Record actual start/end time; count children, caregivers and helpers separately once per station; record activities, supplies, what worked, challenges, and ideas; sign tracker and return to CHECK-IN. Station counts are not event attendance. Record unique people served by type, separate servings/drinks, leftovers, lesson delivered, food safety notes; hand in food grant tracker.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000104'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'MOVE — adult lead / backup',1,'2:10–2:55 PM','Oversee approved teen-led movement and runway.
Location: Clear open activity area
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Clear aisles; verify two adults and youth permission per master plan; name recorder and backup. If not safely staffed use adult-led simplified activity or skip.
Instructions: 2:15 warm-up; 2:20 animal charades; 2:30 Flower and Candle breathing; 2:35 Confidence Walk; 2:50 Big Wiggle; 2:55 optional consented photo. Offer seated versions. Ensure desk relief first.
Supplies: Animal cards, mic/music if approved, crowns, tracker
Reporting: Record actual start/end time; count children, caregivers and helpers separately once per station; record activities, supplies, what worked, challenges, and ideas; sign tracker and return to CHECK-IN. Station counts are not event attendance. Report warm-up, charades, breathing and runway completion; count runway turns separately.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000105'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Floater / break relief',1,'11:45 AM–3:30 PM','Adult relief, helper escort and transitions.
Location: Home Base / all rooms
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Confirm backup and coverage assignments at noon.
Instructions: Give five-minute warnings; confirm next room ready, escort late arrivals, never leave desk unstaffed. Avoid overlapping with MOVE lead. Help reset after 3.
Supplies: Coverage list, map, pens
Reporting: Record hours, posts covered, gaps and any follow-up.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000106'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'THINK — group affirmation board',1,'1:05–1:40 PM','Guide the shared board activity.
Location: Group Craft Room
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: White trifold, 30 affirmation cutouts, glue, markers, scissors.
Instructions: Help each child pick, color and add kind message; keep names off board. 1:22 swap; 1:38 tidy; 1:40 wash hands. Save board flat.
Supplies: Trifold, affirmations, supplies
Reporting: Record actual start/end time; count children, caregivers and helpers separately once per station; record activities, supplies, what worked, challenges, and ideas; sign tracker and return to CHECK-IN. Station counts are not event attendance. Coordinate one THINK recorder; note board storage.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000107'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'POWER-UP — serving & tally',1,'1:45–2:10 PM','Help approved adult food lead tally, refill and clean.
Location: Power-Up Room
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Prepare tray, cups, labels, napkins and tracker.
Instructions: Follow adult lead; adults handle allergens. Count unique children, adults and staff separately; count servings separately including seconds. Keep wrappers; hold unverified food.
Supplies: Food tracker, serving supplies
Reporting: Return food tracker with counts, leftovers, lesson and safety notes.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000108'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Story reader',1,'2:00 PM','Library reader or approved backup.
Location: Power-Up / Color Room
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Confirm book and room with event lead.
Instructions: Read The Dot if available; backup WD8 comic. Ask who helped someone try something new. Transition by 2:10.
Supplies: Book or approved comic
Reporting: Record title, reader, actual time and attendance observations.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000109'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'MOVE — Little Leader 1',1,'2:10–2:55 PM','Approved youth leads the moves with adult supervision.
Location: MOVE area
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Meet adult MOVE lead, check space and permission; review read-aloud guide.
Instructions: 2:15 march/tap knees, reach, wiggle, shoulders, hug/star, freeze. 2:20 act animal silently, invite guesses then copy eight counts. 2:30 smell flower/blow candle gently. 2:35 support walk and cheers; 2:50 affirmations.
Supplies: Read-aloud guide and animal cards
Reporting: Log own time, tasks and notes; station lead submits station totals once.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000110'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'MOVE — Little Leader 2',1,'2:10–2:55 PM','Approved youth helps with cards, music and runway finish.
Location: MOVE area
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Meet adult MOVE lead; set out cards, test music if used.
Instructions: Support warm-up; show animal cards and stop music for breathing. At runway finish guide participants back when path clear; pack at 2:55.
Supplies: Animal cards, music if approved
Reporting: Log own time, tasks and observations; no duplicate station totals.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000111'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Confidence Walk announcer',1,'2:35–2:55 PM','Host the finale after coverage is confirmed.
Location: Runway
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Check mic and path; agree quiet waves option.
Instructions: Invite children to walk, roll, dance or wave with caregiver; ask preferred cheer. 2:50 say I am brave! I am kind! I can be me! I belong here! Finish with EVERYBODY WIGGLES!
Supplies: MOVE script, mic if available
Reporting: Record completion, observations and own hours.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000112'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Designated photographer',1,'Program / 2:55 PM group photo','Document event only with confirmed permission.
Location: All rooms
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Check permission with Home Base; confirm approved photo storage.
Instructions: No clear permission, no photo. Capture approved activity evidence and optional group photo; do not expose private forms.
Supplies: Approved camera and storage
Reporting: Record approved file location and permission check; deliver privately to admin.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000113'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Wiggle Monster helper',1,'As assigned','Support mascot appearance if approved; confirm performer and escort.
Location: MOVE / finale
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Check costume, ventilation, rest and clear walking route.
Instructions: Follow adult escort; offer waves and photos only with permission. Take breaks and avoid blocking corridors.
Supplies: Mascot costume and water
Reporting: Record time, coverage and any issues.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.'),
('7d800000-2027-4000-8000-000000000114'::uuid,'7d800000-2027-4000-8000-000000000009'::uuid,'Cleanup / reset lead',1,'3:00–4:00 PM','Restore library and return supplies.
Location: All rooms
Arrival: 11:45 AM at CHECK-IN; noon briefing in Color Room
Set up: Confirm room reset with library staff.
Instructions: Pack supplies by station, check trash/lost items, secure forms and receipts, report damages, confirm reset; sign out.
Supplies: Totes, trash bags, inventory checklist
Reporting: Log actual finish time and supply return/needs.
Accessibility: Offer a seat, buddy, quiet break, or option to watch/pass. Ask before helping.')
ON CONFLICT (id) DO NOTHING;
COMMIT;
