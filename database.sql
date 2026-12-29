create table rooms(id serial primary key,room_no text unique,sharing int check(sharing in(3,4)),is_ac boolean default false,floor text);
create table beds(id serial primary key,room_id int references rooms(id),bed_name text,is_free boolean default true,tenant_name text);
create table enquiries(id serial primary key,name text,mobile text,college text,sharing int,is_ac boolean,joining_date date,duration text,message text,status text default 'New',created_at timestamptz default now());
create table menu(id serial primary key,week int,day text,breakfast text,lunch text,dinner text);
